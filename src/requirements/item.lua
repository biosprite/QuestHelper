-- Item possession requirement.
local Class = require("src/class")
local Requirement = require("src/requirements/requirement")

local unpack = table.unpack

---@class (exact) ItemRequirement: Requirement
---@field super Requirement
---@field new fun(name: string, ids: integer[], quantity: integer?): ItemRequirement
---@field notConsumed boolean
---@field equippedOnly boolean
---@field qty integer
---@field ids integer[]
---@field tooltip string?
---@field name string?
---@field checkBank boolean?
---@field highlightInv boolean?
---@field displayItemId boolean?
---@field private _noAggregate boolean?
---@field private _indeterminate boolean
local ItemRequirement = Class(Requirement)

local inventoryProvider = function(_objId) return nil end

function ItemRequirement.setInventoryProvider(fn) inventoryProvider = fn end

function ItemRequirement.getInventoryProvider() return inventoryProvider end

function ItemRequirement:init(name, ids, quantity)
  ItemRequirement.super.init(self, name or "")
  if type(ids) == "table" then
    self.ids = ids
  else
    self.ids = { ids }
  end
  self.qty = quantity or 1
  self.notConsumed = false
  self.equippedOnly = false
  self.tooltip = nil
  self._indeterminate = false
end

function ItemRequirement:addAlternates(...)
  for _, id in ipairs({ ... }) do
    self.ids[#self.ids + 1] = id
  end
  return self
end

function ItemRequirement:isNotConsumed()
  self.notConsumed = true
  return self
end

function ItemRequirement:alsoCheckBank(v)
  self.checkBank = (v ~= false)
  return self
end
function ItemRequirement:setHighlightInInventory(v)
  self.highlightInv = (v ~= false)
  return self
end
function ItemRequirement:equipped()
  self.equippedOnly = true
  return self
end
function ItemRequirement:named(name)
  if name then self.name = name end
  return self
end
function ItemRequirement:doNotAggregate()
  self._noAggregate = true
  return self
end
function ItemRequirement:setDisplayItemId(id)
  self.displayItemId = id
  return self
end

function ItemRequirement:setDisplayMatchedItemName(v)
  self._displayMatchedName = (v ~= false)
  return self
end
function ItemRequirement:setChargedItem(v)
  self._chargedItem = (v ~= false)
  return self
end
function ItemRequirement:setUrlSuffix(s)
  self._urlSuffix = s
  return self
end

function ItemRequirement:copy()
  local c = setmetatable({}, getmetatable(self))
  for k, v in pairs(self) do
    c[k] = v
  end
  c.ids = {}
  for i, id in ipairs(self.ids) do
    c.ids[i] = id
  end
  return c
end
function ItemRequirement:hideConditioned(...)
  self._hideConds = { ... }
  return self
end
function ItemRequirement:showConditioned(...)
  self._showConds = { ... }
  return self
end
function ItemRequirement:withTooltip(t)
  self.tooltip = t
  return self
end
function ItemRequirement:appendToTooltip(t)
  self.tooltip = (self.tooltip or "") .. (t or "")
  return self
end

function ItemRequirement:setQuantity(n)
  self.qty = n
  return self
end

function ItemRequirement:setTooltip(t)
  self.tooltip = t
  return self
end

function ItemRequirement:quantity(n)
  local copy = ItemRequirement.new(self.text, { unpack(self.ids) }, n)
  copy.notConsumed = self.notConsumed
  copy.equippedOnly = self.equippedOnly
  copy.tooltip = self.tooltip
  copy.conditionToHide = self.conditionToHide
  return copy
end

function ItemRequirement:totalCount()
  local total, anyKnown = 0, false
  for _, id in ipairs(self.ids) do
    if not (type(id) == "number" and id < 0) then
      local c = inventoryProvider(id)
      if c ~= nil then
        anyKnown = true
        total = total + c
      end
    end
  end
  if not anyKnown then return nil end
  return total
end

function ItemRequirement:indeterminate() return self._indeterminate end

function ItemRequirement:check()
  local count = self:totalCount()
  if count == nil then
    self._indeterminate = true
    return false
  end
  self._indeterminate = false
  return count >= self.qty
end

function ItemRequirement:getDisplayText()
  if self.qty and self.qty > 1 then return self.qty .. " x " .. self.text end
  return self.text
end

return ItemRequirement
