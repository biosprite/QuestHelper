-- Free-inventory-slot requirement: passes when the backpack has at least N empty slots.
local Requirement = require("src/requirements/requirement")

local BACKPACK_SLOTS = 28

---@class (exact) FreeInventorySlotRequirement: Requirement
---@field needed integer
---@field super Requirement
local FreeInventorySlotRequirement = setmetatable({}, Requirement)
FreeInventorySlotRequirement.__index = FreeInventorySlotRequirement

local occupiedProvider = function() return nil end
function FreeInventorySlotRequirement.setBackpackProvider(fn) occupiedProvider = fn end

---@generic T
---@param self T
---@param n integer
---@return T
function FreeInventorySlotRequirement:new(n)
  local f = Requirement.new(self, tostring(n or 0) .. " free inventory slots")
  f.needed = tonumber(n) or 0

  return f
end

local function free()
  local occ = occupiedProvider()
  if type(occ) ~= "number" then return nil end
  local f = BACKPACK_SLOTS - occ
  return f < 0 and 0 or f
end

function FreeInventorySlotRequirement:indeterminate() return free() == nil end

function FreeInventorySlotRequirement:check()
  local f = free()
  return f ~= nil and f >= self.needed
end

return FreeInventorySlotRequirement
