-- Base Requirement type.
local Class = require("src/class")

---@class (exact) Requirement
---@field text string
---@field tooltip string
---@field conditionToHide any?
---@field considerForFilter boolean
---@field register fun(self: Requirement,ref: string?)?
---@field private _mustBeActive boolean?
---@field private _talkerName string?
---@field private _showConds any[]? -- TODO: figure these out
---@field private _hideConds any[]?
local Requirement = Class()

function Requirement:init(text)
  self.text = text or ""

  self.conditionToHide = nil
  self.considerForFilter = true
end

function Requirement:register(_) end
function Requirement:unregister(_) end
function Requirement:reset() end

function Requirement:check() return true end

function Requirement:getDisplayText() return self.text end

function Requirement:shouldDisplay()
  if self.conditionToHide ~= nil and self.conditionToHide:check() then return false end
  return true
end

function Requirement:setConditionToHide(req)
  self.conditionToHide = req
  return self
end

function Requirement:getName() return self.text or "" end
function Requirement:getTooltip() return self.tooltip or "" end
function Requirement:setName(name)
  if name then self.text = name end
  return self
end
function Requirement:named(name)
  if name then self.text = name end
  return self
end
function Requirement:setTooltip(t)
  self.tooltip = t
  return self
end
function Requirement:withTooltip(t)
  self.tooltip = t
  return self
end
function Requirement:appendToTooltip(t)
  self.tooltip = (self.tooltip or "") .. (t or "")
  return self
end
function Requirement:setMustBeActive(v)
  self._mustBeActive = (v ~= false)
  return self
end

function Requirement:setTalkerName(name)
  self._talkerName = name
  return self
end
function Requirement:showConditioned(...)
  self._showConds = { ... }
  return self
end

function Requirement:hideConditioned(...)
  self._hideConds = { ... }
  return self
end

return Requirement
