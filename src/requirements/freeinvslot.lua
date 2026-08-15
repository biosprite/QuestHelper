-- Free-inventory-slot requirement: passes when the backpack has at least N empty slots.
local Requirement = require("src/requirements/requirement")

---@class FreeInventorySlotRequirement: Requirement
---@field needed integer
---@field super Requirement
---@field private _dirty boolean?
---@field private _lastCount integer?
---@field private _checkedThisFrame boolean?
local FreeInventorySlotRequirement = setmetatable({}, Requirement)
FreeInventorySlotRequirement.__index = FreeInventorySlotRequirement

local provider = function() return nil end
function FreeInventorySlotRequirement.setProvider(fn) provider = fn end

---@generic T
---@param self T
---@param n integer
---@return T
function FreeInventorySlotRequirement:new(n)
  local f = Requirement.new(self, tostring(n or 0) .. " free inventory slots")
  f.needed = n or 0

  return f
end

function FreeInventorySlotRequirement:isDirty()
  if not self._checkedThisFrame then self:check() end
  self._checkedThisFrame = false
  local d = self._dirty
  self._dirty = false

  return d
end

function FreeInventorySlotRequirement:indeterminate() return provider() == nil end

function FreeInventorySlotRequirement:check()
  self._checkedThisFrame = true

  local f = provider()

  if not self._lastCount or self._lastCount ~= f then self._dirty = true end

  self._lastCount = f
  return f ~= nil and f >= self.needed
end

return FreeInventorySlotRequirement
