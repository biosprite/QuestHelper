-- ConditionalStep: the branch/state-machine step.
local Step = require("src/steps/step")

---@class ConditionalStep: Step
---@field super Step
---@field branches {req: Requirement, step: Step}[]
---@field defaultStep Step?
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

---@param req Requirement
---@param step Step
---@return ConditionalStep
function ConditionalStep:addStep(req, step)
  self.branches[#self.branches + 1] = { req = req, step = step }
  return self
end

function ConditionalStep:setBlocker(v)
  self._blocker = (v ~= false)
  return self
end

function ConditionalStep:allSteps()
  local out = {}
  local function add(s)
    if s == nil then return end
    out[#out + 1] = s
    if s.branches then
      if s.defaultStep then add(s.defaultStep) end
      for _, b in ipairs(s.branches) do
        add(b.step)
      end
    end
  end
  add(self.defaultStep)
  for _, b in ipairs(self.branches) do
    add(b.step)
  end
  return out
end

function ConditionalStep:getActiveStep()
  for _, b in ipairs(self.branches) do
    if b.req and b.step and b.req:check() then return b.step:getActiveStep() end
  end
  if self.defaultStep then return self.defaultStep:getActiveStep() end
  return self
end

function ConditionalStep:getActiveText()
  local child
  for _, b in ipairs(self.branches) do
    if b.req ~= nil and b.step ~= nil and b.req:check() then
      child = b.step
      break
    end
  end
  child = child or self.defaultStep
  local sub
  if child ~= nil and child.getActiveText then
    local ok, v = pcall(function() return child:getActiveText() end)
    if ok then sub = v end
  end
  if sub ~= nil and sub ~= "" then return sub end
  local own = (type(self.text) == "table") and self.text[1] or nil
  if own ~= nil and own ~= "" then return own end
  return nil
end

function ConditionalStep:startUp() self:refresh() end

function ConditionalStep:refresh()
  local active = self:getActiveStep()
  if active ~= self._current then
    if self._current then self._current:shutDown() end
    self._current = active
    if active then active:startUp() end
  end
  return active
end

function ConditionalStep:shutDown()
  local cur = self._current
  self._current = nil
  if cur and cur ~= self then cur:shutDown() end
end

function ConditionalStep:render(overlay)
  local active = self._current or self:getActiveStep()
  if active and active ~= self then active:render(overlay) end
end

return ConditionalStep
