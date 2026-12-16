-- Locs by id through ByConfigID, ranged here instead of a Lua callback per loc
local LocLookup = {}

---Square tile range, as LocList.Filter tests it
---@param c CoordGrid
---@param near { coordGrid: CoordGrid?, range: integer?, sameLevel: boolean? }?
---@return boolean
local function inRange(c, near)
  if not near then return true end
  local at = near.coordGrid
  if not at then return true end
  if near.sameLevel and c.level ~= at.level then return false end
  local r = near.range or 0
  return math.abs(c.x - at.x) <= r and math.abs(c.z - at.z) <= r
end

---Every visible loc with one of the ids
---@param ids table<integer, boolean>
---@param idKey "configID"|"parentConfigID"
---@param near { coordGrid: CoordGrid?, range: integer?, sameLevel: boolean? }?
---@return LocEntity[]
function LocLookup.find(ids, idKey, near)
  local method = idKey == "configID" and "ByConfigID" or "ByParentConfigID"
  local found = {}
  for locId in pairs(ids) do
    for _, l in ipairs(LocList[method](locId)) do
      if not l.isHidden and inRange(l.coordGrid, near) then found[#found + 1] = l end
    end
  end
  return found
end

return LocLookup
