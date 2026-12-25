-- ConditionalStep: the branch/state-machine step.
local MaterialCheck = require("src/steps/materialcheck")
local Step = require("src/steps/step")

---@class ConditionalStep: Step
---@field super Step
---@field branches {req: Requirement, step: Step}[]
---@field defaultStep Step
local ConditionalStep = setmetatable({}, Step)
ConditionalStep.__index = ConditionalStep

---@generic T
---@param self T
---@param helper Helper
---@param defaultStep Step
---@param text string?
---@return T
function ConditionalStep:new(helper, defaultStep, text)
  local c = Step.new(self, helper, text or "")
  c.defaultStep = defaultStep
  c.branches = {}
  c._current = nil

  return c
end

---Shorthand for a gated step. This constructs a function to be re-used which:
---when req is met, fix will be active. If req is not met, the returned function's argument
---will be active.
---@param helper Helper
---@param req Requirement
---@param fix Step
---@return fun(s: Step, text: string?): ConditionalStep
function ConditionalStep:gated(helper, req, fix)
  return function(step, text) return ConditionalStep:new(helper, step, text):addStep(req, fix) end
end

---Add a branch to the step. The (chronologically) first step that has the requirement met will be active.
---@param req Requirement
---@param step Step
---@return ConditionalStep
function ConditionalStep:addStep(req, step)
  for _, task in ipairs(MaterialCheck.before(self.helper, req)) do
    self:addStep(task.req, task.step)
    step:addSubSteps(task.step)
  end
  self.branches[#self.branches + 1] = { req = req, step = step }
  self._allReqs[#self._allReqs + 1] = req
  return self
end

function ConditionalStep:setBlocker(v)
  self._blocker = (v ~= false)
  return self
end

---Iterate the branches, returning the first step where the condition is met.
---@return Step
function ConditionalStep:getActiveStep()
  for _, b in ipairs(self.branches) do
    if b.req:check() then return b.step:getActiveStep() end
  end
  return self.defaultStep:getActiveStep()
end

---Get the text belonging to the active step
---@return string|unknown
function ConditionalStep:getActiveText()
  local child = nil
  for _, b in ipairs(self.branches) do
    if b.req ~= nil and b.step ~= nil and b.req:check() then
      child = b.step
      break
    end
  end
  child = child or self.defaultStep
  if not child then return nil end

  local sub = child:getActiveText()
  if sub and sub ~= "" then return sub end

  local own = (type(self.text) == "table") and self.text[1] or nil
  if own and own ~= "" then return own end
  return nil
end

function ConditionalStep:getWeight() return #self.branches end

function ConditionalStep:collectActiveReqs(out)
  local reqs = self._allReqs
  table.move(reqs, 1, #reqs, #out + 1, out)

  for _, b in ipairs(self.branches) do
    if b.req:check() then
      b.step:collectActiveReqs(out)
      return
    end
  end
  self.defaultStep:collectActiveReqs(out)
end

function ConditionalStep:startUp()
  Step.startUp(self)
  for _, b in ipairs(self.branches) do
    b.req:register()
  end
  self:refresh()
end

---The branch step itself, not the leaf under it. A ConditionalStep nested in a branch has to be
---started up to register its own branch requirements, or a var it reads never moves.
---@return Step
function ConditionalStep:_activeBranch()
  for _, b in ipairs(self.branches) do
    if b.req:check() then return b.step end
  end
  return self.defaultStep
end

---@return Step
function ConditionalStep:getActiveChild() return self:_activeBranch() end

---@return Step[]
function ConditionalStep:getChildSteps()
  local out = { self.defaultStep }
  for _, b in ipairs(self.branches) do
    out[#out + 1] = b.step
  end
  return table.move(self.substeps, 1, #self.substeps, #out + 1, out)
end

function ConditionalStep:refresh()
  local active = self:_activeBranch()
  if active ~= self._current then
    if self._current then self._current:shutDown() end
    self._current = active
    if active then active:startUp() end
  elseif active then
    active:refresh()
  end
  return self:getActiveStep()
end

function ConditionalStep:shutDown()
  Step.shutDown(self)

  for _, b in ipairs(self.branches) do
    b.req:unregister()
  end

  local cur = self._current
  self._current = nil
  if cur and cur ~= self then cur:shutDown() end
end

function ConditionalStep:_renderContent(overlay)
  local active = self._current or self:getActiveStep()
  if active and active ~= self then active:_renderContent(overlay) end
end

return ConditionalStep
