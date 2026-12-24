local Nearby = require("src/game/nearby")
local Requirement = require("src/requirements/requirement")

---@class GroundItemRequirement: Requirement
---@field ids integer[]
---@field zone Zone?
---@field latch boolean Whether the requirement stays met after it's seen once
---@field protected _seen boolean
local GroundItemRequirement = setmetatable({}, Requirement)
GroundItemRequirement.__index = GroundItemRequirement

---@param ids integer|integer[]
---@param zone Zone?
---@param latch boolean?
---@return GroundItemRequirement
function GroundItemRequirement:new(ids, zone, latch)
  local r = Requirement.new(self, "Item on the ground")
  r.ids = type(ids) == "table" and ids or { ids }
  r.zone = zone
  r.latch = latch == true
  r._seen = false
  return r
end

---@return boolean
function GroundItemRequirement:_check()
  if self.latch and self._seen then return true end
  local piles = Nearby.piles(self.ids)
  if not self.zone then
    local isFound = #piles > 0
    if isFound then self._seen = true end
    return isFound
  end

  for _, pile in ipairs(piles) do
    if self.zone:contains(Nearby.written(pile)) then
      self._seen = true
      return true
    end
  end
  return false
end

return GroundItemRequirement
