local Requirement = require("src/requirements/requirement")

---@class BurnedFoodRequirement: Requirement
local BurnedFoodRequirement = setmetatable({}, Requirement)
BurnedFoodRequirement.__index = BurnedFoodRequirement

local REQUIRED = 5
local SHIFT = 7
local MASK = 0x7

function BurnedFoodRequirement:new() return Requirement.new(self, "Burned 5 pieces of cooked food at the bonfire in Harvest Hollow") end

--@return integer?
function BurnedFoodRequirement:getCount()
  local progress = var.VarPlayer.QUEST_HALLOWEEN26_BASEVAR1
  if not progress then return nil end

  return (progress.value >> SHIFT) & MASK
end

function BurnedFoodRequirement:indeterminate() return self:getCount() == nil end

function BurnedFoodRequirement:_check()
  local count = self:getCount()
  return count ~= nil and count >= REQUIRED
end

return BurnedFoodRequirement
