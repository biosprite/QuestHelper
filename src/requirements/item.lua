-- Item possession requirement.
local Requirement = require("src/requirements/requirement")

local unpack = table.unpack

---@class ItemRequirement: Requirement
---@field notConsumed boolean
---@field equippedOnly boolean
---@field qty integer
---@field ids integer[]
---@field tooltip string?
---@field name string?
---@field checkBank boolean?
---@field tiles CoordGrid[]?
---@field highlightInv boolean?
---@field displayItemId boolean?
---@field private _noAggregate boolean?
---@field private _indeterminate boolean
local ItemRequirement = setmetatable({}, Requirement)
ItemRequirement.__index = ItemRequirement

local inventoryProvider = function(_objId) return nil end

function ItemRequirement.setInventoryProvider(fn) inventoryProvider = fn end

function ItemRequirement.getInventoryProvider() return inventoryProvider end

-- how many of an obj are lying on a given tile, nil when the scene cannot answer
local groundProvider = function(_objId, _coord) return nil end

function ItemRequirement.setGroundProvider(fn) groundProvider = fn end

---@generic T
---@param self T
---@param name string
---@param ids integer|integer[]
---@param quantity integer?
---@return T
function ItemRequirement:new(name, ids, quantity)
  local i = Requirement.new(self, name)

  if type(ids) == "table" then
    i.ids = ids
  else
    i.ids = { ids }
  end

  i.qty = quantity or 1
  i.notConsumed = false
  i.equippedOnly = false
  i.tooltip = nil
  i._indeterminate = false

  return i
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

-- Count the item where it lies as well as where it is carried, the same "also look here" idea
-- as alsoCheckBank. Quests use it for the ground spawn a step sends you to, so the step is
-- satisfied whether the item is still on the floor or already picked up.
---@param coord CoordGrid
function ItemRequirement:addTile(coord)
  if coord == nil then return self end
  self.tiles = self.tiles or {}
  self.tiles[#self.tiles + 1] = coord
  return self
end

function ItemRequirement:addTiles(...)
  for _, c in ipairs({ ... }) do
    self:addTile(c)
  end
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

---@return ItemRequirement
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

---@param n integer
---@return ItemRequirement
function ItemRequirement:quantity(n)
  local copy = ItemRequirement:new(self.text, self.ids, n)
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
      for _, coord in ipairs(self.tiles or {}) do
        local g = groundProvider(id, coord)
        if g ~= nil then
          anyKnown = true
          total = total + g
        end
      end
    end
  end
  if not anyKnown then return nil end
  return total
end

function ItemRequirement:indeterminate() return self._indeterminate end

function ItemRequirement:check()
  local count = self:totalCount()
  if self.ids[1] and self.ids[1] == 2347 then log(count) end
  if not count then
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
