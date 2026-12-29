-- Free backpack slots for the items still to collect.
local Crafting = require("src/requirements/crafting")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local Requirement = require("src/requirements/requirement")

---@class FreeSlotsRequirement: FreeInventorySlotRequirement
---@field private _source Helper | Requirement[]
---@field private _shownNeeded integer? the count isDirty last reported
---@field private _slots integer?
---@field private _slotsTick integer?
local FreeSlotsRequirement = setmetatable({}, FreeInventorySlotRequirement)
FreeSlotsRequirement.__index = FreeSlotsRequirement

-- nothing stacks until told
local stacks = function(_) return false end
---@param fn fun(objId: integer): boolean whether it stacks in the backpack
function FreeSlotsRequirement.setStackProvider(fn) stacks = fn end

---@generic T
---@param self T
---@param source Helper | Requirement[] a helper counts the items on its active path
---@return T
function FreeSlotsRequirement:new(source)
  local r = FreeInventorySlotRequirement.new(self, 0)
  r._source = source
  return r
end

---Slots one item still needs.
---@param entry StillNeeded
---@return integer
local function slotsFor(entry)
  if entry.belt then return 0 end
  for _, item in ipairs(entry.items) do
    if item.checkMoneyPouch or item.checkCurrencyPouch then return 0 end
  end
  local missing = entry.needed - entry.held
  if missing <= 0 then return 0 end
  local first = entry.items[1]
  if first.ids[1] and stacks(first.ids[1]) then return (first:inventoryCount() or 0) > 0 and 0 or 1 end
  return missing
end

---Free slots still needed, once a tick.
---@return integer
function FreeSlotsRequirement:slotsNeeded()
  local tick = Requirement.tick()
  if self._slotsTick ~= tick then
    local n = 0
    for _, entry in ipairs(Crafting.neededFor(self._source)) do
      n = n + slotsFor(entry)
    end
    self._slotsTick, self._slots = tick, n
  end
  return self._slots
end

function FreeSlotsRequirement:_check()
  self.needed = self:slotsNeeded()
  return FreeInventorySlotRequirement._check(self)
end

---Dirty when the count changes too.
---@return boolean
function FreeSlotsRequirement:isDirty()
  local dirty = FreeInventorySlotRequirement.isDirty(self)
  self.needed = self:slotsNeeded()
  -- since the last report
  if self.needed ~= self._shownNeeded then dirty = true end
  self._shownNeeded = self.needed
  self._dirtyResult = dirty
  return dirty
end

function FreeSlotsRequirement:getDisplayText()
  local n = self:slotsNeeded()
  return tostring(n) .. " free inventory slot" .. (n == 1 and "" or "s")
end

function FreeSlotsRequirement:shouldDisplay() return self:slotsNeeded() > 0 and FreeInventorySlotRequirement.shouldDisplay(self) end

return FreeSlotsRequirement
