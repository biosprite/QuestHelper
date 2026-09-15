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
      if item.isValid and (not self.zone or self.zone:contains(item.coordGrid)) then return true end
    end
  end
  return false
end

return GroundItemRequirement
