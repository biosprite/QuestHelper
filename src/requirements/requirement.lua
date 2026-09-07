-- Base Requirement type.

---@class Requirement
---@field text string
---@field tooltip string
---@field conditionToHide any?
---@field considerForFilter boolean
---@field note string? Advice drawn under the requirement
---@field icon integer?
---@field private _mustBeActive boolean?
---@field private _talkerName string?
---@field private _showConds any[]? -- TODO: figure these out
---@field private _hideConds Requirement[]? Met conditions hide this from the panels
local Requirement = {}
Requirement.__index = Requirement

---@generic T
---@param self T
---@param text string
---@return T
function Requirement:new(text)
  local r = setmetatable({}, self)
  r.text = text or ""

  r.conditionToHide = nil
  r.considerForFilter = true
  return r
end

function Requirement:register(_) end
function Requirement:unregister(_) end
function Requirement:reset() end

function Requirement:check() return false end
function Requirement:isDirty() return false end

function Requirement:indeterminate() return true end

function Requirement:getDisplayText() return self.text end

function Requirement:shouldDisplay()
  if self.conditionToHide ~= nil and self.conditionToHide:check() then return false end
  for _, c in ipairs(self._hideConds or {}) do
    if c and c.check and c:check() then return false end
  end
  return true
end

function Requirement:setConditionToHide(req)
  self.conditionToHide = req
  return self
end

---A line shown under this requirement, for advice that is not part of its name.
---@generic T: Requirement
---@param self T
---@param text string
---@return T
function Requirement:setNote(text)
  self.note = text
  return self
end

---@return string?
function Requirement:getNote() return self.note end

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
