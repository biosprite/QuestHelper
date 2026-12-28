local ConditionalStep = require("src/steps/conditional")
local Settings = require("src/core/settings")
local Step = require("src/steps/step")

---@class PuzzleWrapperStep: ConditionalStep
---@field solvingStep Step
---@field noSolvingStep Step
---@field private _settingsKey string
---@field private _hideHintInSidebar boolean?
local PuzzleWrapperStep = setmetatable({}, ConditionalStep)
PuzzleWrapperStep.__index = PuzzleWrapperStep
PuzzleWrapperStep.DEFAULT_TEXT = "Solve the puzzle. Enable puzzle solvers in Quest Helper settings for the solution."
local nextID = 0

---@param helper Helper
---@param solvingStep Step
---@param hint Step|string? A full hint step, hint text, or the default non-solution prompt
---@return PuzzleWrapperStep
function PuzzleWrapperStep:new(helper, solvingStep, hint)
  local s = ConditionalStep.new(self, helper, solvingStep)
  s.solvingStep = solvingStep
  if type(hint) == "table" then
    ---@cast hint Step
    s.noSolvingStep = hint
  else
    ---@cast hint string
    s.noSolvingStep = Step:new(helper, hint or self.DEFAULT_TEXT)
  end

  nextID = nextID + 1
  s._settingsKey = "puzzle-wrapper:" .. nextID
  return s
end

---@return Step
function PuzzleWrapperStep:_activeBranch() return Settings.get("solvePuzzles") and self.solvingStep or self.noSolvingStep end

---@return Step
function PuzzleWrapperStep:getActiveStep() return self:_activeBranch():getActiveStep() end

---@return Step
function PuzzleWrapperStep:getActiveChild() return self:_activeBranch() end

---@return Step[]
function PuzzleWrapperStep:getChildSteps()
  local out = ConditionalStep.getChildSteps(self)
  out[#out + 1] = self.noSolvingStep
  return out
end

---@return string?
function PuzzleWrapperStep:getActiveText() return self:_activeBranch():getActiveText() end

---@return string[]
function PuzzleWrapperStep:getText()
  local branch = self:_activeBranch()
  local text = branch:getText()
  for _, line in ipairs(text) do
    if line ~= "" then return text end
  end
  return branch:getActiveStep():getText()
end

---@return Step[]
function PuzzleWrapperStep:getSubSteps() return self:_activeBranch():getSubSteps() end

function PuzzleWrapperStep:getWeight() return self:_activeBranch():getWeight() end

---@param ... string|boolean|nil
---@return PuzzleWrapperStep
function PuzzleWrapperStep:addDialogStep(...)
  self.solvingStep:addDialogStep(...)
  return self
end

---@param choices string[]
---@return PuzzleWrapperStep
function PuzzleWrapperStep:setDialogSteps(choices)
  self.solvingStep:setDialogSteps(choices)
  return self
end

---@param ... integer
---@return PuzzleWrapperStep
function PuzzleWrapperStep:addDialogInterfaces(...)
  self.solvingStep:addDialogInterfaces(...)
  return self
end

---@param choice string
---@param ... Requirement
---@return PuzzleWrapperStep
function PuzzleWrapperStep:addDialogStepWithExclusions(choice, ...)
  self.solvingStep:addDialogStepWithExclusions(choice, ...)
  return self
end

---@param out Requirement[]
---@return nil
function PuzzleWrapperStep:collectActiveReqs(out)
  Step.collectActiveReqs(self, out)
  self:_activeBranch():collectActiveReqs(out)
end

---@param hidden boolean
---@return PuzzleWrapperStep
function PuzzleWrapperStep:withNoHelpHiddenInSidebar(hidden)
  self._hideHintInSidebar = hidden
  return self
end

---@return boolean
function PuzzleWrapperStep:isVisible()
  return Step.isVisible(self) and not (self._hideHintInSidebar and not Settings.get("solvePuzzles")) and self:_activeBranch():isVisible()
end

---@return nil
function PuzzleWrapperStep:startUp()
  ConditionalStep.startUp(self)
  Settings.subscribe(self._settingsKey, function()
    if self:_activeBranch() ~= self._current then self:refresh() end
  end, { "solvePuzzles" })
end

---@return nil
function PuzzleWrapperStep:shutDown()
  ConditionalStep.shutDown(self)
  Settings.subscribe(self._settingsKey, nil)
end

---@param overlay Overlay
---@return nil
function PuzzleWrapperStep:render(overlay) self:getActiveStep():render(overlay) end

---@return nil
function PuzzleWrapperStep:clearRender() self:getActiveStep():clearRender() end

return PuzzleWrapperStep
