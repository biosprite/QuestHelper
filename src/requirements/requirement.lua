local Util = require("src/util")

---@alias ItemListName "required"|"recommended"

---@class Requirement
---@field text string
---@field tooltip string
---@field conditionToHide any?
---@field considerForFilter boolean
---@field note string? Advice drawn under the requirement
---@field forIronmen boolean? Only ironmen need it
---@field icon integer?
---@field displayItemId integer? Representative item icon; does not satisfy this requirement
---@field gearPreference string? Saved gear or food preference to use for an unspecified item
---@field listIn ItemListName? The quest item list requireRunes or recommendRunes put it in
---@field listCasts integer? A spell's casts counted for that list
---@field private _mustBeActive boolean?
---@field private _talkerName string?
---@field private _showConds any[]?
---@field private _hideConds Requirement[]? Met conditions hide this from the panels
---@field protected _dirtyResult boolean A subclass that widens what counts as a change writes it back
---@field private _lastResult boolean
---@field private _newResult boolean?
---@field private _preferredItems ItemRequirement[]?
local Requirement = {}
Requirement.__index = Requirement
local Gear = require("src/core/gear_preferences")
local Preferred = require("src/requirements/preferred")

local NONE = {}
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
function Requirement:reset()
  self._lastResult, self._newResult = false, nil
end

-- Subclasses should override this method
---@protected
function Requirement:_check() return false end

--- Subclasses should NOT override this method
--- with the exception of Composite
---@see Composite.check
---@return boolean
function Requirement:check()
  local preferred = Preferred.resolve(self)
  if preferred ~= self._preferredItems then
    self._preferredItems, self._newResult = preferred, nil
  end

  if self._newResult == nil then
    if preferred then
      local met = true
      for _, item in ipairs(preferred) do
        if not item:_check() then met = false end
      end
      self._newResult = met
    else
      self._newResult = self:_check()
    end
  end
  return self._newResult
end

function Requirement.beginTick() currentTick = currentTick + 1 end

---@return integer
function Requirement.tick() return currentTick end

---Return an exact copy of this requirement, allowing adjustements without affecting the original
---@generic T: Requirement
---@param self T
---@return T
function Requirement:copy()
  local c = setmetatable({}, getmetatable(self))
  for k, v in pairs(self) do
    c[k] = Util.copy(v)
  end
  return c
end

---True when the result or displayed details changed since the previous tick.
---Cached per tick so every consumer of a shared requirement sees the same change.
---@return boolean
function Requirement:isDirty()
  if self._dirtyTick == currentTick then return self._dirtyResult end

  local newResult = self:check()
  local dirty = newResult ~= self._lastResult
  local preferred = Preferred.resolve(self)

  if preferred then
    local parts = {}
    for _, item in ipairs(preferred) do
      parts[#parts + 1] = tostring(item.lastCount) .. ":" .. tostring(item.lastIndeterminate)
    end
    local signature = table.concat(parts, ",")
    if signature ~= self._gearSignature then
      dirty = true
      self._gearSignature = signature
    end
  end

  if Preferred.kind(self) and self._gearRevision ~= Gear.revision then
    dirty = true
    self._gearRevision = Gear.revision
  end

  self._lastResult = newResult
  self._newResult = nil

  self._dirtyTick = currentTick
  self._dirtyResult = dirty

  return dirty
end

---@return boolean
function Requirement:indeterminate()
  local preferred = Preferred.resolve(self)
  if not preferred then return true end
  self:check()
  for _, item in ipairs(preferred) do
    if item.lastIndeterminate then return true end
  end
  return false
end

---@generic T: Requirement
---@param self T
---@param kind "combat"|"melee"|"ranged"|"magic"|"necromancy"|"food"|"armour"|"combat_food"
---@return T
function Requirement:setGearPreference(kind)
  self.gearPreference = kind
  return self
end

---Puts it in Items Required
---@generic T: Requirement
---@param self T
---@param casts integer? a spell puts in its runes for this many casts
---@return T
function Requirement:requireRunes(casts)
  self.listIn, self.listCasts = "required", casts
  return self
end

---Puts it in Items Recommended
---@generic T: Requirement
---@param self T
---@param casts integer? a spell puts in its runes for this many casts
---@return T
function Requirement:recommendRunes(casts)
  self.listIn, self.listCasts = "recommended", casts
  return self
end

function Requirement:getDisplayText() return self.text end

function Requirement:shouldDisplay()
  if self.conditionToHide ~= nil and self.conditionToHide:check() then return false end
  for _, c in ipairs(self._hideConds or NONE) do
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

---Lists it under Ironman Requirements
---@generic T: Requirement
---@param self T
---@return T
function Requirement:ironman()
  self.forIronmen = true
  return self
end

---@generic T: Requirement
---@param self T
---@param objectID integer?
---@return T
function Requirement:setDisplayItemId(objectID)
  self.displayItemId = objectID
  return self
end

---The item icon drawn beside this requirement.
---@return integer?
function Requirement:getDisplayItemId() return self.displayItemId end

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

---@return ItemRequirement?
function Requirement:asItem() return nil end

return Requirement
