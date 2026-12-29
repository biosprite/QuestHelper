-- Free-inventory-slot requirement: passes when the backpack has at least N empty slots.
local Requirement = require("src/requirements/requirement")

---@class FreeInventorySlotRequirement: Requirement
---@field needed integer
---@field super Requirement
local FreeInventorySlotRequirement = setmetatable({}, Requirement)
FreeInventorySlotRequirement.__index = FreeInventorySlotRequirement

local provider = function() return nil end
function FreeInventorySlotRequirement.setProvider(fn) provider = fn end

---@generic T
---@param self T
---@param n integer
---@return T
function FreeInventorySlotRequirement:new(n)
  local f = Requirement.new(self, tostring(n or 0) .. " free inventory slot" .. (n == 1 and "" or "s"))
  f.needed = n or 0

  return f
end

function FreeInventorySlotRequirement:indeterminate() return provider() == nil end

function FreeInventorySlotRequirement:_check()
  local f = provider()

  return f ~= nil and f >= self.needed
end

return FreeInventorySlotRequirement
