local ConditionalStep = require("src/steps/conditional")

---@class PortalGate: ConditionalStep
---@field portal Step
---@field private _out boolean
---@field private _span integer
local PortalGate = setmetatable({}, { __index = ConditionalStep })
PortalGate.__index = PortalGate

---@param portal Step
---@param span integer?
---@return PortalGate
function PortalGate:through(portal, span)
  self.portal = portal
  self._span = span or 1
  self._out = false
  return self
end

---@return Step
function PortalGate:_shown() return self._out and self.portal or self.defaultStep end

function PortalGate:getActiveStep() return self:_shown():getActiveStep() end

function PortalGate:getActiveText() return self:_shown():getActiveText() end

function PortalGate:getWeight() return self.defaultStep:getWeight() / self._span end

function PortalGate:refresh()
  local out = World.IsAvailable() and not World.IsRegion()
  if out ~= self._out then
    if out then
      self.portal:startUp()
    else
      self.portal:shutDown()
    end
    self._out = out
  end

  return ConditionalStep.refresh(self)
end

function PortalGate:shutDown()
  if self._out then self.portal:shutDown() end
  self._out = false
  ConditionalStep.shutDown(self)
end

return PortalGate
