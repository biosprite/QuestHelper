local Nearby = require("src/game/nearby")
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
  local piles = Nearby.piles(self.ids)
  if not self.zone then return #piles > 0 end

  for _, pile in ipairs(piles) do
    if self.zone:contains(Nearby.written(pile)) then return true end
  end
  return false
end

return GroundItemRequirement
