local RegionMap = require("src/game/regionmap")
-- Coordinate helpers bridging RuneLite's WorldPoint to RS3's CoordGrid.

---@class Coords
local Coords = {}

---@param x integer?
---@param z integer?
---@param plane integer?
---@return CoordGrid
function Coords.worldPoint(x, z, plane) return CoordGrid.new((plane or 0) << 28 | (x or 0) << 14 | (z or 0)) end

function Coords.dx(c, n) return Coords.worldPoint(c.x + (n or 0), c.z, c.level) end
function Coords.dy(c, n) return Coords.worldPoint(c.x, c.z + (n or 0), c.level) end
function Coords.dz(c, n) return Coords.worldPoint(c.x, c.z, c.level + (n or 0)) end

function Coords.full(x, z, level)
  if x == nil or z == nil then return "?" end
  return string.format("%d,%d,%d,%d,%d", level or 0, math.floor(x / 64), math.floor(z / 64), x % 64, z % 64)
end

function Coords.fullOf(c)
  if c == nil then return "?" end
  return Coords.full(c.x, c.z, c.level)
end

---@class Zone
---@field minX integer
---@field minZ integer
---@field maxX integer
---@field maxZ integer
---@field level integer
---@field drawArrow boolean Whether to draw an arrow pointing to the zone when far away
local Zone = {}
Zone.__index = Zone

local function regionBounds(rid)
  local rx, ry = math.floor(rid / 256), rid % 256
  return rx * 64, ry * 64, rx * 64 + 63, ry * 64 + 63
end

function Zone:new(corner1, corner2)
  local z = setmetatable({}, self)

  if type(corner1) == "number" then
    local x1, z1, x2, z2 = regionBounds(corner1)
    if type(corner2) == "number" then
      local bx1, bz1, bx2, bz2 = regionBounds(corner2)
      x1, z1, x2, z2 = math.min(x1, bx1), math.min(z1, bz1), math.max(x2, bx2), math.max(z2, bz2)
    end
    z.minX, z.minZ, z.maxX, z.maxZ, z.level = x1, z1, x2, z2, 0
    return z
  end
  corner2 = corner2 or corner1
  z.minX = math.min(corner1.x, corner2.x)
  z.maxX = math.max(corner1.x, corner2.x)
  z.minZ = math.min(corner1.z, corner2.z)
  z.maxZ = math.max(corner1.z, corner2.z)
  z.level = corner1.level
  z.drawArrow = false
  return z
end

---Enables the drawing of the arrow pointing towards the zone when far away
---@param v boolean?
---@return Zone
function Zone:showArrow(v)
  self.drawArrow = v ~= false
  return self
end

function Zone:contains(coord)
  if coord == nil then return false end
  return coord.level == self.level and coord.x >= self.minX and coord.x <= self.maxX and coord.z >= self.minZ and coord.z <= self.maxZ
end

---Centre tile of the zone, in authored (source) space.
---@return CoordGrid
function Zone:centre()
  local cx = math.floor((self.minX + self.maxX) / 2)
  local cz = math.floor((self.minZ + self.maxZ) / 2)
  return Coords.worldPoint(cx, cz, self.level)
end

function Zone:SW() return Coords.worldPoint(self.minX, self.minZ, self.level) end

function Zone:dimensions() return self.maxX - self.minX + 1, self.maxZ - self.minZ + 1 end

---Closest tile inside the zone to the given coord (on the zone's level).
---@param coord CoordGrid
---@return CoordGrid
function Zone:closest(coord)
  local x = math.max(self.minX, math.min(self.maxX, coord.x))
  local z = math.max(self.minZ, math.min(self.maxZ, coord.z))
  return Coords.worldPoint(x, z, self.level)
end

-- Authored coords are source-world tiles — the same numbers whether or not the area is
-- instanced. Coords.resolve maps one into the loaded world, picking the nearest placement
-- when a source tile is copied more than once, and nil when it isn't loaded at all.
-- RegionRelativePoint is the exception: an offset from the loaded world's south-west tile,
-- which has no source-space meaning of its own.

---@class RegionRelativePoint
---@field relX integer
---@field relZ integer
---@field level integer
local RegionRelativePoint = {}
RegionRelativePoint.__index = RegionRelativePoint

---@param map RegionMap
function RegionRelativePoint:resolveAll(map)
  local sw = map.southWest(self.level)
  if not sw then return {} end
  return { Coords.worldPoint(sw.x + self.relX, sw.z + self.relZ, self.level) }
end

---@param relX integer offset east of the loaded world's south-west tile
---@param relZ integer offset north of the loaded world's south-west tile
---@param plane integer?
---@return RegionRelativePoint
function Coords.regionRelativePoint(relX, relZ, plane)
  return setmetatable({ relX = relX, relZ = relZ, level = plane or 0, __regionPoint = true }, RegionRelativePoint)
end

function Coords.isRegionPoint(c) return type(c) == "table" and c.__regionPoint == true end

---What a quest may hand a step as a place. Either is fine: a region-relative one is resolved
---against whatever world is loaded when the step draws, a overworld tile is used where it stands.
---@alias StepCoord CoordGrid | RegionRelativePoint

-- Candidate lists are cached per RegionMap epoch; which candidate wins is re-picked on every
-- call, since that depends on where the player is standing.
local cache, cacheEpoch = {}, -1

---Every placement of an authored coordinate in the loaded world.
---@param c CoordGrid | RegionRelativePoint | nil
---@return CoordGrid[]
function Coords.resolveAll(c)
  if not c then return {} end
  if cacheEpoch ~= RegionMap.epoch then
    cache, cacheEpoch = {}, RegionMap.epoch
  end

  local isRegion, key
  if Coords.isRegionPoint(c) then
    isRegion = true
    key = c
  else
    isRegion = false
    key = ((c.level or 0) << 28 | c.x << 14 | c.z)
  end

  local all = cache[key]
  if all then return all end

  if isRegion then
    all = c:resolveAll(RegionMap)
  else
    ---@cast c CoordGrid
    all = RegionMap.resolveAll(c)
  end
  cache[key] = all
  return all
end

---Resolve an authored coordinate into the loaded world; nil when it isn't loaded.
---@param c CoordGrid | RegionRelativePoint | nil
---@return CoordGrid?
function Coords.resolve(c)
  if not c then return nil end
  return RegionMap.pickNearest(Coords.resolveAll(c))
end

Coords.Zone = Zone
return Coords
