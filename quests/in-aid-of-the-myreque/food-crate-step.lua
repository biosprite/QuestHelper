local DetailedStep = require("src/steps/detailed")
local UI = require("src/ui/main")

---@class IAMFoodCrateStep: DetailedStep
---@field foodTypeRequirement IAMFoodType
local IAMFoodCrateStep = setmetatable({}, DetailedStep)
IAMFoodCrateStep.__index = IAMFoodCrateStep

---@param initializing boolean?
function IAMFoodCrateStep:refresh(initializing)
  local foodType = self.foodTypeRequirement.value
  local food = ({ [0] = "raw snails", [1] = "raw mackerel" })[foodType] or "raw food requested by Aurel"

  local text = formatStr(
    "Use the crate's Fill option with un-noted supplies: 10 bronze hatchets, 3 tinderboxes and 10 {}. You can fill it over several trips. Bring 5 planks, 20 nails and swamp paste for the bank repairs when returning.",
    food
  )

  if self:getText()[1] == text then return end

  self:setText(text)
  if not initializing then UI:onStepChanged() end
end

return IAMFoodCrateStep
