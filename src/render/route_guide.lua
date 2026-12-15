-- World-space membership and clipping for authored route guides.
local RouteGuide = {}

-- Return distance along a leg when point lies on it (including either endpoint).
function RouteGuide.onLeg(point, a, b)
  if point.level ~= a.level or a.level ~= b.level then return nil end
  local dx, dz = b.x - a.x, b.z - a.z
  local px, pz = point.x - a.x, point.z - a.z
  local squared = dx * dx + dz * dz
  if squared == 0 then return (px == 0 and pz == 0) and 0 or nil end
  if math.abs(px * dz - pz * dx) > 0.000001 then return nil end
  local t = (px * dx + pz * dz) / squared
  if t < 0 or t > 1 then return nil end
  return t * math.sqrt(squared)
end

function RouteGuide.section(route, first, last)
  local function locate(point)
    local distance = 0
    for i = 1, #route - 1 do
      local a, b = route[i], route[i + 1]
      local offset = RouteGuide.onLeg(point, a, b)
      if offset then return distance + offset, i end
      distance = distance + math.sqrt((b.x - a.x) ^ 2 + (b.z - a.z) ^ 2)
    end
  end
  local startDistance, startLeg = locate(first)
  local endDistance, endLeg = locate(last)
  assert(startDistance and endDistance, "addPathGuide(): both coordinates must lie on the route")
  assert(endDistance > startDistance, "addPathGuide(): end must follow start along the route")
  local points = { first }
  for i = startLeg + 1, endLeg do
    points[#points + 1] = route[i]
  end
  points[#points + 1] = last
  return points
end

return RouteGuide
