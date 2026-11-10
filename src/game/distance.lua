local Distance = {}

---Walking distance on an unobstructed grid; a diagonal move costs one tile.
---@param a { x: integer, z: integer }
---@param b { x: integer, z: integer }
---@return integer
function Distance.chebyshev(a, b) return math.max(math.abs(a.x - b.x), math.abs(a.z - b.z)) end

local SQRT2 = math.sqrt(2)

---Octile is 'kind of' the same as chebyshev with the exception that diagonal is more expensive
---While not true in RS, it's often more desired to, e.g. highlight something right next to you instead of diagonally of you
---@param a CoordGrid
---@param b CoordGrid
function Distance.octile(a, b)
  local dx = math.abs(a.x - b.x)
  local dz = math.abs(a.z - b.z)
  return (dx + dz) + (SQRT2 - 2) * math.min(dx, dz)
end

---Squared straight-line distance, for comparing visual target positions.
---@param a CoordGrid
---@param b CoordGrid
---@return number
function Distance.squared(a, b) return (a.x - b.x) ^ 2 + (a.z - b.z) ^ 2 end

return Distance
