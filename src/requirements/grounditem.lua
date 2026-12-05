local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---@class GroundItemRequirement: Requirement
---@field ids integer[]
---@field zone Zone?
local GroundItemRequirement = setmetatable({}, Requirement)
GroundItemRequirement.__index = GroundItemRequirement

---@param ids integer|integer[]
---@param zone Zone?
---@return GroundItemRequirement
function GroundItemRequirement:new(ids, zone)
  local r = Requirement.new(self, "Item on the ground")
  r.ids = type(ids) == "table" and ids or { ids }
  r.zone = zone
  return r
end

---@return boolean
function GroundItemRequirement:_check()
  for _, itemId in ipairs(self.ids) do
    for _, item in ipairs(ObjStackList.ByConfigID(itemId) or {}) do
      if not item.isValid then goto continue end
      if not self.zone then return true end

      -- instanced items map back to source coords
      ---@type CoordGrid?
      local coord = item.coordGrid
      if RegionMap.isRegion() then coord = RegionMap.toSource(coord) end
      if self.zone:contains(coord) then return true end

      ::continue::
    end
  end
  return false
end

return GroundItemRequirement
