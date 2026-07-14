-- Free-inventory-slot requirement: passes when the backpack has at least N empty slots.
local Class = require("lib/class")
local Requirement = require("lib/requirements/requirement")

local BACKPACK_SLOTS = 28

---@class (exact) FreeInventorySlotRequirement: Requirement
---@field needed integer
---@field super Requirement
local FreeInventorySlotRequirement = Class(Requirement)
require("lib/requirements/tolerant").apply(FreeInventorySlotRequirement, Requirement)

local occupiedProvider = function() return nil end
function FreeInventorySlotRequirement.setBackpackProvider(fn) occupiedProvider = fn end

function FreeInventorySlotRequirement:init(n)
  FreeInventorySlotRequirement.super.init(self, tostring(n or 0) .. " free inventory slots")
  self.needed = tonumber(n) or 0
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
