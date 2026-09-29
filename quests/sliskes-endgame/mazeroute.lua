-- Sliske's Endgame labyrinth routing. 16x16-tile rooms copied (maybe rotated) from a small
-- template set; archways are wall-centered, so a template = its door sides. Unknown sides
-- are walls, and an edge needs doors on both sides.
local MazeData = require("quests/sliskes-endgame/mazedata")
local RegionMap = require("src/game/regionmap")

local ROOM = 16
local SUBDIV = 4 -- max tiles between polyline vertices (smoother projection over distance)

local MazeRoute = {}

---Assignable so tests can swap the map data.
MazeRoute.doors = MazeData.doors

-- Sides are indices in clockwise order, so rotating a room k quarter-turns shifts every
-- door k places: doors are a 4-bit mask and rotation is a bit-rotate.
local SIDES = {
  { key = "N", dx = 0, dz = 1 },
  { key = "E", dx = 1, dz = 0 },
  { key = "S", dx = 0, dz = -1 },
  { key = "W", dx = -1, dz = 0 },
}
local SIDE_BY_KEY = {}
for i, s in ipairs(SIDES) do
  SIDE_BY_KEY[s.key] = i
end

local function opposite(side) return (side + 1) % 4 + 1 end
local function sideBit(side) return 1 << (side - 1) end
local function rotateMask(mask, k)
  k = k % 4
  return ((mask << k) | (mask >> (4 - k))) & 0xF
end

local function hasDoor(cell, side) return cell ~= nil and (cell.doors & sideBit(side)) ~= 0 end

---Side index leading from cell (ax,az) to its neighbour (bx,bz); nil if not adjacent.
local function sideBetween(ax, az, bx, bz)
  for side, s in ipairs(SIDES) do
    if ax + s.dx == bx and az + s.dz == bz then return side end
  end
end

---Mid-tile of cell (cx,cz)'s doorway on `side`; the door sits centred in that wall.
local function doorCentre(baseX, baseZ, cx, cz, side)
  local s, half = SIDES[side], ROOM // 2
  return baseX + cx * ROOM + half + s.dx * half, baseZ + cz * ROOM + half + s.dz * half
end

-- Door strings are authored (and mined) per template, so parse lazily and memoize by
-- literal; a bad side letter is an authoring error, not a silently door-less room.
local maskCache = {}
local function maskOf(sides)
  local mask = maskCache[sides]
  if mask == nil then
    mask = 0
    for key in sides:gmatch("%a") do
      local side = SIDE_BY_KEY[key]
      if side == nil then error(("mazeroute: unknown door side %q in %q"):format(key, sides)) end
      mask = mask | sideBit(side)
    end
    maskCache[sides] = mask
  end
  return mask
end

local function coordOf(level, x, z) return CoordGrid.new((level << 28) | (x << 14) | z) end

---Room at cell (cx,cz): template id, rotation, region-space doors; nil if incoherent.
local function cellInfo(baseX, baseZ, cx, cz)
  local rx, rz = baseX + cx * ROOM, baseZ + cz * ROOM
  local zs = {
    RegionMap.zoneInfo(0, rx, rz),
    RegionMap.zoneInfo(0, rx + 8, rz),
    RegionMap.zoneInfo(0, rx, rz + 8),
    RegionMap.zoneInfo(0, rx + 8, rz + 8),
  }
  local minX, minZ = math.huge, math.huge
  for _, z in ipairs(zs) do
    if z == nil or z.srcLevel ~= zs[1].srcLevel or z.rot ~= zs[1].rot then return nil end
    if z.srcX < minX then minX = z.srcX end
    if z.srcZ < minZ then minZ = z.srcZ end
  end
  local block = 0
  for _, z in ipairs(zs) do
    local ox, oz = z.srcX - minX, z.srcZ - minZ
    if ox % 8 ~= 0 or oz % 8 ~= 0 or ox > 8 or oz > 8 then return nil end
    block = block | (1 << ((ox // 8) + 2 * (oz // 8)))
  end
  if block ~= 0xF then return nil end

  local rot = zs[1].rot
  local sides = MazeRoute.doors[minX .. "," .. minZ]
  local doors = sides ~= nil and rotateMask(maskOf(sides), rot) or 0
  return { tid = minX .. "," .. minZ, tx = minX, tz = minZ, rot = rot, doors = doors, known = sides ~= nil }
end

-- ocean filler ms(60,103); a door facing filler/absent = section-boundary passage
local function isFillerCell(cell)
  if cell == nil then return true end
  return cell.tx >= 3840 and cell.tx <= 3896 and cell.tz >= 6592 and cell.tz <= 6648
end

---Room grid over the full bounds (border hosts special rooms).
local function gridBase()
  local b = RegionMap.tileBounds()
  if b == nil then return nil end
  if b.w < ROOM or b.h < ROOM then return nil end
  return b.x, b.z, b.w // ROOM, b.h // ROOM
end

---BFS flood from the player's cell; returns distance and predecessor maps.
local function flood(cells, gw, gh, fcx, fcz)
  local fkey = fcx + fcz * gw
  local dist, prev = { [fkey] = 0 }, { [fkey] = false }
  local queue, head = { { fcx, fcz } }, 1
  while queue[head] do
    local cx, cz = queue[head][1], queue[head][2]
    head = head + 1
    local k = cx + cz * gw
    local cell = cells[k]
    if cell ~= nil then
      for side, s in ipairs(SIDES) do
        local nx, nz = cx + s.dx, cz + s.dz
        local nk = nx + nz * gw
        if nx >= 0 and nx < gw and nz >= 0 and nz < gh and dist[nk] == nil then
          local n = cells[nk]
          if hasDoor(cell, side) and hasDoor(n, opposite(side)) then
            dist[nk] = dist[k] + 1
            prev[nk] = { cx, cz }
            queue[#queue + 1] = { nx, nz }
          end
        end
      end
    end
  end
  return dist, prev
end

local cellCache = nil -- { epoch, cells, baseX, baseZ, gw, gh }
local cache = nil -- { epoch, fkey, cells, dist, prev, baseX, baseZ, gw, gh }

---Cells cached per epoch.
local function ensureCells()
  local baseX, baseZ, gw, gh = gridBase()
  if baseX == nil then return nil end
  if cellCache == nil or cellCache.epoch ~= RegionMap.epoch then
    local cells = {}
    for cz = 0, gh - 1 do
      for cx = 0, gw - 1 do
        cells[cx + cz * gw] = cellInfo(baseX, baseZ, cx, cz)
      end
    end
    cellCache = { epoch = RegionMap.epoch, cells = cells, baseX = baseX, baseZ = baseZ, gw = gw, gh = gh }
  end
  return cellCache
end

---Flood cached per epoch + player room.
local function ensureFlood()
  local cc = ensureCells()
  if cc == nil then return nil end
  local pc
  local ok = pcall(function() pc = Player.GetEntity().coordGrid end)
  if not ok or pc == nil or pc.level ~= 0 then return nil end
  local fcx, fcz = (pc.x - cc.baseX) // ROOM, (pc.z - cc.baseZ) // ROOM
  if fcx < 0 or fcz < 0 or fcx >= cc.gw or fcz >= cc.gh then return nil end
  local fkey = fcx + fcz * cc.gw
  if cache == nil or cache.epoch ~= RegionMap.epoch or cache.fkey ~= fkey then
    local dist, prev = flood(cc.cells, cc.gw, cc.gh, fcx, fcz)
    cache = {
      epoch = RegionMap.epoch,
      fkey = fkey,
      cells = cc.cells,
      dist = dist,
      prev = prev,
      baseX = cc.baseX,
      baseZ = cc.baseZ,
      gw = cc.gw,
      gh = cc.gh,
    }
  end
  return cache, pc
end

---Match the section against a layout fingerprint ("cx,cz" -> "tx,tz", cells from bounds
---SW). Fuzzy: ~one lore-portal room varies per visit; rotation-insensitive.
---@param fp table<string, string>
---@param threshold number? matching fraction required, default 0.85
---@return boolean
function MazeRoute.sectionMatches(fp, threshold)
  local cc = ensureCells()
  if cc == nil then return false end
  local total, same = 0, 0
  for key, tid in pairs(fp) do
    total = total + 1
    local cxs, czs = key:match("^(%d+),(%d+)$")
    local cx, cz = tonumber(cxs), tonumber(czs)
    if cx ~= nil and cz ~= nil and cx < cc.gw and cz < cc.gh then
      local cell = cc.cells[cx + cz * cc.gw]
      if cell ~= nil and cell.tid == tid then same = same + 1 end
    end
  end
  return total > 0 and (same / total) >= (threshold or 0.85)
end

---Best reachable candidate + room distance.
local function bestCandidate(c, candidates)
  local target, bestD = nil, nil
  for _, t in ipairs(candidates) do
    if t ~= nil and t.level == 0 then
      local tcx, tcz = (t.x - c.baseX) // ROOM, (t.z - c.baseZ) // ROOM
      if tcx >= 0 and tcz >= 0 and tcx < c.gw and tcz < c.gh then
        local d = c.dist[tcx + tcz * c.gw]
        if d ~= nil and (bestD == nil or d < bestD) then
          target, bestD = t, d
        end
      end
    end
  end
  return target, bestD
end

---Polyline player -> door centers along the flood path -> (endX,endZ), subdivided.
local function buildRoute(c, pc, tcx, tcz, endX, endZ)
  local path = {}
  local k = { tcx, tcz }
  while k do
    table.insert(path, 1, k)
    k = c.prev[k[1] + k[2] * c.gw]
  end

  local pts = { { pc.x, pc.z } }
  for i = 1, #path - 1 do
    local a, b = path[i], path[i + 1]
    local wx, wz = doorCentre(c.baseX, c.baseZ, a[1], a[2], sideBetween(a[1], a[2], b[1], b[2]))
    pts[#pts + 1] = { wx, wz }
  end
  pts[#pts + 1] = { endX, endZ }

  local out = {}
  for i = 1, #pts - 1 do
    local ax, az = pts[i][1], pts[i][2]
    local bx, bz = pts[i + 1][1], pts[i + 1][2]
    local steps = math.max(1, math.ceil(math.max(math.abs(bx - ax), math.abs(bz - az)) / SUBDIV))
    for s = 0, steps - 1 do
      out[#out + 1] = coordOf(0, math.floor(ax + (bx - ax) * s / steps + 0.5), math.floor(az + (bz - az) * s / steps + 0.5))
    end
  end
  out[#out + 1] = coordOf(0, pts[#pts][1], pts[#pts][2])
  return out
end

---Room distance to the best reachable candidate.
---@param candidates CoordGrid[]?
---@return integer?
function MazeRoute.distanceTo(candidates)
  if candidates == nil or #candidates == 0 then return nil end
  local c = ensureFlood()
  if c == nil then return nil end
  local _, d = bestCandidate(c, candidates)
  return d
end

---Route to the best REACHABLE candidate (duplicate placements allowed).
---@param candidates CoordGrid[]? region-space target candidates
---@return CoordGrid[]?
function MazeRoute.routeToAny(candidates)
  if candidates == nil or #candidates == 0 then return nil end
  local c, pc = ensureFlood()
  if c == nil then return nil end
  local target = bestCandidate(c, candidates)
  if target == nil then return nil end
  return buildRoute(c, pc, (target.x - c.baseX) // ROOM, (target.z - c.baseZ) // ROOM, target.x, target.z)
end

---Route to the nearest reachable boundary passage (barrier); nearest wins.
---@return CoordGrid[]?
function MazeRoute.routeToBoundary()
  local c, pc = ensureFlood()
  if c == nil then return nil end

  local best = nil -- { d, cx, cz, doorX, doorZ }
  for k, d in pairs(c.dist) do
    local cell = c.cells[k]
    if cell ~= nil and cell.known then
      local cx, cz = k % c.gw, k // c.gw
      for side, s in ipairs(SIDES) do
        if hasDoor(cell, side) and (best == nil or d < best.d) then
          local nx, nz = cx + s.dx, cz + s.dz
          local outside = nx < 0 or nz < 0 or nx >= c.gw or nz >= c.gh
          if outside or isFillerCell(c.cells[nx + nz * c.gw]) then
            local doorX, doorZ = doorCentre(c.baseX, c.baseZ, cx, cz, side)
            best = { d = d, cx = cx, cz = cz, doorX = doorX, doorZ = doorZ }
          end
        end
      end
    end
  end
  if best == nil then return nil end
  return buildRoute(c, pc, best.cx, best.cz, best.doorX, best.doorZ)
end

---Single-target wrapper.
---@param target CoordGrid? region-space target (a resolved step coord)
---@return CoordGrid[]?
function MazeRoute.routeTo(target)
  if target == nil then return nil end
  return MazeRoute.routeToAny({ target })
end

return MazeRoute
