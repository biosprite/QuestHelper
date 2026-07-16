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
local Zone = {}
Zone.__index = Zone

local function regionBounds(rid)
  local rx, ry = math.floor(rid / 256), rid % 256
  return rx * 64, ry * 64, rx * 64 + 63, ry * 64 + 63
end

function Zone.new(corner1, corner2)
  local self = setmetatable({}, Zone)

  if type(corner1) == "number" then
    local x1, z1, x2, z2 = regionBounds(corner1)
    if type(corner2) == "number" then
      local bx1, bz1, bx2, bz2 = regionBounds(corner2)
      x1, z1, x2, z2 = math.min(x1, bx1), math.min(z1, bz1), math.max(x2, bx2), math.max(z2, bz2)
    end
    self.minX, self.minZ, self.maxX, self.maxZ, self.level = x1, z1, x2, z2, 0
    return self
  end
  corner2 = corner2 or corner1
  self.minX = math.min(corner1.x, corner2.x)
  self.maxX = math.max(corner1.x, corner2.x)
  self.minZ = math.min(corner1.z, corner2.z)
  self.maxZ = math.max(corner1.z, corner2.z)
  self.level = corner1.level
  return self
end

function Zone:contains(coord)
  if coord == nil then return false end
  return coord.level == self.level and coord.x >= self.minX and coord.x <= self.maxX and coord.z >= self.minZ and coord.z <= self.maxZ
end

Coords.Zone = Zone
return Coords
