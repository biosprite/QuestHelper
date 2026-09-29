local Distance = {}

---Walking distance on an unobstructed grid; a diagonal move costs one tile.
---@param a CoordGrid
---@param b CoordGrid
---@return integer
function Distance.chebyshev(a, b)
  return math.max(math.abs(a.x - b.x), math.abs(a.z - b.z))
end

---Squared straight-line distance, for comparing visual target positions.
---@param a CoordGrid
---@param b CoordGrid
---@return number
function Distance.squared(a, b)
  return (a.x - b.x)^2 + (a.z - b.z)^2
end

return Distance
