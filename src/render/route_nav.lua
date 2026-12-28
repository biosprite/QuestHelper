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
-- Flush with the ground (0 overrides InstanceSet's default 78); ignoreDepth prevents clipping on slopes.
local ROUTE_OPTS = { heightOffset = 0, ignoreDepth = true }

local buildId = 0
local ribbonKeys, chevronKeys = {}, {}

---@param a (CoordGrid|false)[]?
---@param b (CoordGrid|false)[]
---@return boolean
local function sameCoords(a, b)
  if a == b then return true end
  if not a or #a ~= #b then return false end
  for i = 1, #a do
    local pa, pb = a[i], b[i]
    if pa ~= pb then
      if not pa or not pb then return false end
      if pa.x ~= pb.x or pa.z ~= pb.z or pa.level ~= pb.level then return false end
    end
  end
  return true
end

---@param colour number[]? {r,g,b} in 0..1
---@param alpha number in 0..1
---@return integer
local function routeRgba(colour, alpha)
  local a = math.max(0, math.min(1, alpha))
  if colour then
    local r = math.floor(math.max(0, math.min(1, colour[1])) * 255 + 0.5)
    local g = math.floor(math.max(0, math.min(1, colour[2])) * 255 + 0.5)
    local b = math.floor(math.max(0, math.min(1, colour[3])) * 255 + 0.5)
    return (r << 24) | (g << 16) | (b << 8) | math.floor(a * 255 + 0.5)
  end
  return Settings.rgba("routeColour", a)
end

---@param level integer
---@param x number
---@param z number
---@return number?
local function sampleGround(level, x, z)
  local h, available = World.GetGroundHeight(level, x, z, HeightOffsetType.GROUND_DECOR)
  if not h or available == false then return nil end
  return h
end

---Round corners of a 3D world-space polyline with short quadratic arcs.
---@param pts { x: number, y: number, z: number }[]
---@return { x: number, y: number, z: number }[]
local function roundWorldCorners(pts)
  if #pts < 3 then return pts end
  local out = { pts[1] }
  for i = 2, #pts - 1 do
    local a, b, c = pts[i - 1], pts[i], pts[i + 1]
    local back = math.sqrt((b.x - a.x) ^ 2 + (b.z - a.z) ^ 2)
    local fwd = math.sqrt((c.x - b.x) ^ 2 + (c.z - b.z) ^ 2)
    -- Cap corner cut at 40% of either neighbouring leg so short legs stay intact.
    local r = math.min(CORNER_RADIUS, back * 0.4, fwd * 0.4)
    local turn = math.abs((b.x - a.x) * (c.z - b.z) - (b.z - a.z) * (c.x - b.x))

    if r < 16 or back == 0 or fwd == 0 or turn < 1 then
      out[#out + 1] = b
    else
      -- Quadratic Bezier from incoming leg (p0) through corner (b) onto outgoing leg (p2).
      local backFrac, fwdFrac = r / back, r / fwd
      local p0x, p0y, p0z = b.x + (a.x - b.x) * backFrac, b.y + (a.y - b.y) * backFrac, b.z + (a.z - b.z) * backFrac
      local p2x, p2y, p2z = b.x + (c.x - b.x) * fwdFrac, b.y + (c.y - b.y) * fwdFrac, b.z + (c.z - b.z) * fwdFrac
      for s = 0, ARC_STEPS do
        local t = s / ARC_STEPS
        local u = 1 - t
        out[#out + 1] = {
          x = u * u * p0x + 2 * u * t * b.x + t * t * p2x,
          y = u * u * p0y + 2 * u * t * b.y + t * t * p2y,
          z = u * u * p0z + 2 * u * t * b.z + t * t * p2z,
        }
      end
    end
  end
  out[#out + 1] = pts[#pts]
  return out
end

---@param slot table
---@param coords (CoordGrid|false)[]
---@param guides RouteGuides?
---@param planFn fun(coords: (CoordGrid|false)[], guides: RouteGuides?): { coords: CoordGrid[], spots: table<integer, number[]> }[]
---@param origin CoordGrid?
---@return { sig: integer, origin: { x: number, y: number, z: number }?, ribbon: ShapeData?, chevrons: ShapeData?, guides: RouteGuides?, epoch: integer?, incomplete: boolean, bucketX: integer?, bucketZ: integer? }
local function cachedRouteMesh(slot, coords, guides, planFn, origin)
  local bucketX = origin and (origin.x // 8) or 0
  local bucketZ = origin and (origin.z // 8) or 0
  local cached = slot.built
  if
    cached
    and cached.guides == guides
    and cached.epoch == RegionMap.epoch
    and (not cached.incomplete or (cached.bucketX == bucketX and cached.bucketZ == bucketZ))
    and sameCoords(slot.coords, coords)
  then
    slot.coords = coords
    return cached
  end

  local strips, chevrons = {}, {}
  local incomplete = false

  for _, entry in ipairs(planFn(coords, guides)) do
    local run = entry.coords
    local level = run[1].level

    -- Sample height only at route waypoints (splitting around unloaded tiles), then round corners.
    local waypoints, strip = {}, {}
    for i = 1, #run do
      local x, z = run[i].x * FINE + HALF, run[i].z * FINE + HALF
      local y = sampleGround(level, x, z)
      if y then
        local pt = { x = x, y = y, z = z }
        waypoints[i] = pt
        strip[#strip + 1] = pt
      else
        incomplete = true
        if #strip >= 2 then strips[#strips + 1] = roundWorldCorners(strip) end
        strip = {}
      end
    end
    if #strip >= 2 then strips[#strips + 1] = roundWorldCorners(strip) end

    -- Place flat horizontal directional chevrons along each loaded leg.
    for leg, ts in pairs(entry.spots) do
      local a, b = waypoints[leg], waypoints[leg + 1]
      if a and b then
        local dx, dy, dz = b.x - a.x, b.y - a.y, b.z - a.z
        local len = math.sqrt(dx * dx + dz * dz)
        if len > 1e-4 then
          local fwdX, fwdZ = dx / len, dz / len
          for _, t in ipairs(ts) do
            chevrons[#chevrons + 1] = {
              x = a.x + dx * t,
              y = a.y + dy * t,
              z = a.z + dz * t,
              fwdX = fwdX,
              fwdZ = fwdZ,
            }
          end
        end
      end
    end
  end

  local anchor = (#strips > 0 and strips[1][1]) or (#chevrons > 0 and chevrons[1]) or nil
  local ribbon = anchor and #strips > 0 and Shapes.buildRouteRibbon(strips, anchor, HALF_WIDTH) or nil
  local chevShape = anchor
      and #chevrons > 0
      and Shapes.buildRouteChevrons(chevrons, anchor, CHEVRON_BACK, CHEVRON_NOTCH, CHEVRON_TIP, CHEVRON_HALF_W)
    or nil

  buildId = buildId + 1
  local built = {
    sig = buildId,
    origin = anchor,
    ribbon = ribbon,
    chevrons = chevShape,
    guides = guides,
    epoch = RegionMap.epoch,
    incomplete = incomplete,
    bucketX = bucketX,
    bucketZ = bucketZ,
  }
  slot.coords = coords
  slot.built = built
  return built
end

---@class RouteNav
---@field private _shapes InstanceSet
---@field private _index integer
---@field private _slots table<integer, table>
local RouteNav = {}
RouteNav.__index = RouteNav

---@param shapes InstanceSet
---@return RouteNav
function RouteNav.new(shapes) return setmetatable({ _shapes = shapes, _index = 0, _slots = {} }, RouteNav) end

function RouteNav:beginFrame() self._index = 0 end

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
    slot = {}
    self._slots[idx] = slot
  end

  local built = cachedRouteMesh(slot, coords, guides, planFn, origin)
  if not built.origin then return end

  local ribbonAlpha = 0.45 + 0.25 * pulse
  local chevronAlpha = 0.55 + 0.45 * pulse

  if built.ribbon then
    local key = ribbonKeys[idx]
    if not key then
      key = "route-ribbon:" .. idx
      ribbonKeys[idx] = key
    end
    self._shapes:update(key, built.sig, built.ribbon, built.origin, routeRgba(colour, ribbonAlpha), ROUTE_OPTS)
  end
  if built.chevrons then
    local key = chevronKeys[idx]
    if not key then
      key = "route-chevrons:" .. idx
      chevronKeys[idx] = key
    end
    self._shapes:update(key, built.sig, built.chevrons, built.origin, routeRgba(colour, chevronAlpha), ROUTE_OPTS)
  end
end

return RouteNav
