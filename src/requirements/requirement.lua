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
---@field private _showConds any[]?
---@field private _hideConds Requirement[]? Met conditions hide this from the panels
---@field protected _dirtyResult boolean A subclass that widens what counts as a change writes it back
---@field private _lastResult boolean
---@field private _newResult boolean?
local Requirement = {}
Requirement.__index = Requirement

local currentTick = 0

---@generic T
---@param self T
---@param text string
---@return T
function Requirement:new(text)
  local r = setmetatable({}, self)
  r.text = text or ""

  r.conditionToHide = nil
  r.considerForFilter = true
  r._lastResult = false
  r._dirtyResult = true
  return r
end

function Requirement:register() end
function Requirement:unregister() end
function Requirement:reset() self._lastResult = false end

-- Subclasses should override this method
---@protected
function Requirement:_check() return false end

--- Subclasses should NOT override this method
--- with the exception of Composite
---@see Composite.check
function Requirement:check()
  if self._newResult == nil then self._newResult = self:_check() end
  return self._newResult
end

function Requirement.beginTick() currentTick = currentTick + 1 end

---We need to cache the result cause some reqs are shared (such as var requirement)
---and otherwise we'd be calling isDirty twice
function Requirement:isDirty()
  if self._dirtyTick == currentTick then return self._dirtyResult end

  local newResult = self:check()
  local dirty = newResult ~= self._lastResult
  self._lastResult = newResult
  self._newResult = nil

  self._dirtyTick = currentTick
  self._dirtyResult = dirty

  return dirty
end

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
function Requirement:showConditioned(...)
  self._showConds = { ... }
  return self
end

function Requirement:hideConditioned(...)
  self._hideConds = { ... }
  return self
end

return Requirement
