-- AbilityStep: highlight an ability to press
local Step = require("src/steps/step")

---@class AbilityStep: Step
---@field abilityIds integer[]
local AbilityStep = setmetatable({}, Step)
AbilityStep.__index = AbilityStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param abilityIds integer | integer[]
---@return T
function AbilityStep:new(helper, text, abilityIds)
  local s = Step.new(self, helper, text or "")
  self.abilityIds = type(abilityIds) == "table" and abilityIds or { abilityIds }

  return s
end

function AbilityStep:render(overlay) end

return AbilityStep
