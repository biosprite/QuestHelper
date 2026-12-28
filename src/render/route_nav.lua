local RegionMap = require("src/game/regionmap")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")

local FINE = 512
local HALF = FINE / 2

-- 3D ground route ribbon & filled chevrons (distances in fine units; 512 = 1 tile)
local HALF_WIDTH = 30
local CORNER_RADIUS = 240
local ARC_STEPS = 4
local CHEVRON_TIP = 120
local CHEVRON_NOTCH = -20
local CHEVRON_BACK = -100
local CHEVRON_HALF_W = 130
-- Subdivide legs longer than 8 tiles (1 map zone) so routes crossing unloaded chunks draw up to the edge.
local SAMPLE_STEP_TILES = 8
-- Re-probe one unloaded sample every 10 draw ticks (~0.2s) so routes appear as soon as a new area finishes loading.
local RETRY_FRAMES = 10
-- Flush with the ground (0 overrides InstanceSet's default 78); ignoreDepth prevents clipping on slopes.
local ROUTE_OPTS = { heightOffset = 0, ignoreDepth = true }

---@param a (CoordGrid|false)[]?
---@param b (CoordGrid|false)[]
---@return boolean
local function sameCoords(a, b)
  if a == b then return true end
  if not a or #a ~= #b then return false end
  for i = 1, #a do
    local pa, pb = a[i], b[i]
    if pa ~= pb and (not pa or not pb or pa.x ~= pb.x or pa.z ~= pb.z or pa.level ~= pb.level) then return false end
  end
  return true
end

---@param v number
---@return integer
local function byte(v) return math.floor(math.max(0, math.min(1, v)) * 255 + 0.5) end

---@param colour number[]? {r,g,b} in 0..1
---@param alpha number in 0..1
---@return integer
local function routeRgba(colour, alpha)
  if colour then return (byte(colour[1]) << 24) | (byte(colour[2]) << 16) | (byte(colour[3]) << 8) | byte(alpha) end
  return Settings.rgba("routeColour", math.max(0, math.min(1, alpha)))
end

---@param level integer
---@param x number
---@param z number
---@return number?
local function sampleGround(level, x, z)
  local h, available = World.GetGroundHeight(level, x, z, HeightOffsetType.GROUND_DECOR)
  return available ~= false and h or nil
end

---Round corners of a 3D world-space polyline with short quadratic arcs.
---@param pts { x: number, y: number, z: number }[]
---@return { x: number, y: number, z: number }[]
local function roundWorldCorners(pts)
  if #pts < 3 then return pts end
  local out = { pts[1] }
  for i = 2, #pts - 1 do
    local a, b, c = pts[i - 1], pts[i], pts[i + 1]
    local ax, az, cx, cz = a.x - b.x, a.z - b.z, c.x - b.x, c.z - b.z
    local back, fwd = math.sqrt(ax * ax + az * az), math.sqrt(cx * cx + cz * cz)
    -- Cap corner cut at 40% of either neighbouring leg so short legs stay intact.
    local r = math.min(CORNER_RADIUS, back * 0.4, fwd * 0.4)

    if r < 16 or math.abs(ax * cz - az * cx) < 1 then
      out[#out + 1] = b
    else
      -- Quadratic Bezier from b + d0 through corner b to b + d2 simplifies to b + (1-t)^2*d0 + t^2*d2.
      local f0, f2 = r / back, r / fwd
      local ay, cy = (a.y - b.y) * f0, (c.y - b.y) * f2
      ax, az, cx, cz = ax * f0, az * f0, cx * f2, cz * f2
      for s = 0, ARC_STEPS do
        local t = s / ARC_STEPS
        local u2, t2 = (1 - t) ^ 2, t ^ 2
        out[#out + 1] = { x = b.x + u2 * ax + t2 * cx, y = b.y + u2 * ay + t2 * cy, z = b.z + u2 * az + t2 * cz }
      end
    end
  end
  out[#out + 1] = pts[#pts]
  return out
end

---@alias RouteMiss { level: integer, x: number, z: number }
---@alias BuiltRoute { origin: { x: number, y: number, z: number }?, ribbon: ShapeData?, chevrons: ShapeData?, guides: RouteGuides?, epoch: integer?, bucket: integer, miss: RouteMiss?, checkedAt: integer }

---Check whether a cached route mesh is still fresh (or its closest unloaded sample is still unloaded).
---@param cached BuiltRoute
---@param bucket integer
---@param frame integer
---@return boolean
local function isFresh(cached, bucket, frame)
  local miss = cached.miss
  if not miss then return true end
  if cached.bucket ~= bucket then return false end
  if frame - cached.checkedAt < RETRY_FRAMES then return true end
  cached.checkedAt = frame
  return sampleGround(miss.level, miss.x, miss.z) == nil
end

---Sample ground heights along one route run, subdividing long legs and placing chevrons on loaded sub-segments.
---@param entry { coords: CoordGrid[], spots: table<integer, number[]> }
---@param strips { x: number, y: number, z: number }[][]
---@param chevrons { x: number, y: number, z: number, fwdX: number, fwdZ: number }[]
---@param recordMiss fun(level: integer, x: number, z: number)
local function sampleRun(entry, strips, chevrons, recordMiss)
  local run = entry.coords
  local level = run[1].level
  local strip = {}
  local prevX, prevZ = run[1].x * FINE + HALF, run[1].z * FINE + HALF
  local prevY = sampleGround(level, prevX, prevZ)
  if prevY then
    strip[1] = { x = prevX, y = prevY, z = prevZ }
  else
    recordMiss(level, prevX, prevZ)
  end

  -- Subdivide long legs so routes crossing unloaded chunks still render up to the loaded edge.
  for leg = 1, #run - 1 do
    local a, b = run[leg], run[leg + 1]
    local nextX, nextZ = b.x * FINE + HALF, b.z * FINE + HALF
    local dx, dz = nextX - prevX, nextZ - prevZ
    local steps = math.max(1, math.ceil(math.max(math.abs(b.x - a.x), math.abs(b.z - a.z)) / SAMPLE_STEP_TILES))
    local ts = entry.spots[leg]
    local legY = ts and { [0] = prevY } or nil
    local y

    for s = 1, steps do
      local frac = s / steps
      local x, z = prevX + dx * frac, prevZ + dz * frac
      y = sampleGround(level, x, z)
      if legY then legY[s] = y end
      if y then
        strip[#strip + 1] = { x = x, y = y, z = z }
      else
        recordMiss(level, x, z)
        if #strip >= 2 then strips[#strips + 1] = roundWorldCorners(strip) end
        strip = {}
      end
    end

    -- Place flat horizontal directional chevrons on each loaded sub-segment of this leg.
    local len = ts and math.sqrt(dx * dx + dz * dz) or 0
    if ts and legY and len > 1e-4 then
      local fwdX, fwdZ = dx / len, dz / len
      for _, t in ipairs(ts) do
        local u = t * steps
        local idx = math.min(steps - 1, math.floor(u))
        local y0, y1 = legY[idx], legY[idx + 1]
        if y0 and y1 then
          chevrons[#chevrons + 1] = {
            x = prevX + dx * t,
            y = y0 + (y1 - y0) * (u - idx),
            z = prevZ + dz * t,
            fwdX = fwdX,
            fwdZ = fwdZ,
          }
        end
      end
    end

    prevX, prevZ, prevY = nextX, nextZ, y
  end
  if #strip >= 2 then strips[#strips + 1] = roundWorldCorners(strip) end
end

---@param slot table
---@param coords (CoordGrid|false)[]
---@param guides RouteGuides?
---@param planFn fun(coords: (CoordGrid|false)[], guides: RouteGuides?): { coords: CoordGrid[], spots: table<integer, number[]> }[]
---@param origin CoordGrid?
---@param frame integer
---@return BuiltRoute
local function cachedRouteMesh(slot, coords, guides, planFn, origin, frame)
  local bucket = origin and ((origin.level or 0) << 28 | (origin.x // 8) << 14 | (origin.z // 8)) or 0
  local cached = slot.built
  if
    cached
    and cached.guides == guides
    and cached.epoch == RegionMap.epoch
    and sameCoords(slot.coords, coords)
    and isFresh(cached, bucket, frame)
  then
    slot.coords = coords
    return cached
  end

  local strips, chevrons = {}, {}
  local ox, oz = origin and (origin.x * FINE + HALF) or 0, origin and (origin.z * FINE + HALF) or 0
  local missDist, miss = math.huge, nil
  local function recordMiss(level, x, z)
    local dx, dz = x - ox, z - oz
    local d = dx * dx + dz * dz
    if d < missDist then
      missDist = d
      miss = { level = level, x = x, z = z }
    end
  end

  for _, entry in ipairs(planFn(coords, guides)) do
    sampleRun(entry, strips, chevrons, recordMiss)
  end

  local anchor = strips[1] and strips[1][1]
  local ribbon = anchor and Shapes.buildRouteRibbon(strips, anchor, HALF_WIDTH) or nil
  local chevShape = anchor
      and #chevrons > 0
      and Shapes.buildChevrons(chevrons, anchor, CHEVRON_BACK, CHEVRON_NOTCH, CHEVRON_TIP, CHEVRON_HALF_W)
    or nil

  local built = {
    origin = anchor,
    ribbon = ribbon,
    chevrons = chevShape,
    guides = guides,
    epoch = RegionMap.epoch,
    bucket = bucket,
    miss = miss,
    checkedAt = frame,
  }
  slot.coords = coords
  slot.built = built
  return built
end

---@class RouteNav
---@field private _shapes InstanceSet
---@field private _index integer
---@field private _frame integer
---@field private _slots table<integer, table>
local RouteNav = {}
RouteNav.__index = RouteNav

---@param shapes InstanceSet
---@return RouteNav
function RouteNav.new(shapes) return setmetatable({ _shapes = shapes, _index = 0, _frame = 0, _slots = {} }, RouteNav) end

function RouteNav:beginFrame()
  self._index = 0
  self._frame = self._frame + 1
end

function RouteNav:clear()
  self._index = 0
  self._slots = {}
end

---Render one 3D ground route (ribbon + optional directional chevrons), reusing cached meshes.
---@param coords (CoordGrid|false)[]
---@param colour number[]? {r,g,b}
---@param guides RouteGuides?
---@param planFn fun(coords: (CoordGrid|false)[], guides: RouteGuides?): { coords: CoordGrid[], spots: table<integer, number[]> }[]
---@param origin CoordGrid?
---@param pulse number
function RouteNav:draw(coords, colour, guides, planFn, origin, pulse)
  self._index = self._index + 1
  local idx = self._index
  local slot = self._slots[idx]
  if not slot then
    slot = { ribbonKey = "route-ribbon:" .. idx, chevronKey = "route-chevrons:" .. idx }
    self._slots[idx] = slot
  end

  local built = cachedRouteMesh(slot, coords, guides, planFn, origin, self._frame)
  if not built.origin then return end

  local ribbonAlpha = 0.45 + 0.25 * pulse
  local chevronAlpha = 0.55 + 0.45 * pulse

  if built.ribbon then
    self._shapes:update(slot.ribbonKey, built, built.ribbon, built.origin, routeRgba(colour, ribbonAlpha), ROUTE_OPTS)
  end
  if built.chevrons then
    self._shapes:update(slot.chevronKey, built, built.chevrons, built.origin, routeRgba(colour, chevronAlpha), ROUTE_OPTS)
  end
end

return RouteNav
