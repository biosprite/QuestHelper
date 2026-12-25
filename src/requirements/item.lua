-- Item possession requirement.
local KeyringRequirement = require("src/requirements/keyring")
local MaterialStorage = require("src/game/materialstorage")
local MoneyPouch = require("src/game/moneypouch")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")

local QUANTITY_SUFFIXES = { "", "k", "m", "b" } -- first one deliberately empty
local ABBREVIATE_FROM = 10000
local NONE = {}

---@class ItemRequirement: Requirement
---@field notConsumed boolean
---@field obtainableDuringQuest boolean?
---@field qty integer
---@field ids integer[]
---@field categoryId integer?
---@field tooltip string?
---@field name string?
---@field checkBank boolean?
---@field checkWorn boolean?
---@field checkMetalBank boolean?
---@field checkMaterialStorage boolean?
---@field checkMoneyPouch boolean?
---@field checkCurrencyPouch boolean?
---@field toolBeltRequirement VarRequirement?
---@field tiles CoordGrid[]?
---@field highlightInv boolean?
---@field price integer? what one costs, for CostRequirement
---@field currency integer? the obj id it is paid in
---@field countOfOne boolean? shows [n/1] when only one is needed
---@field lastCount integer?
---@field lastBankCount integer?
---@field lastIndeterminate boolean
---@field rightClick boolean
---@field private _dirty boolean?
---@field private _shownCount integer? the count isDirty last reported
---@field private _shownBankCount integer?
---@field private _noAggregate boolean?
---@field private _keychainValue integer?
local ItemRequirement = setmetatable({}, Requirement)
ItemRequirement.__index = ItemRequirement

local inventoryProvider = {
  byId = function(_) return nil end,
  byCategory = function(_) return nil end,
}
local wornProvider = {
  byId = function(_) return nil end,
  byCategory = function(_) return nil end,
}
local bankProvider = {
  byId = function(_) return nil end,
  byCategory = function(_) return nil end,
}
local metalBankProvider = {
  byId = function(_) return nil end,
  byCategory = function(_) return nil end,
}

function ItemRequirement.setInventoryProvider(fn) inventoryProvider = fn end
function ItemRequirement.setWornProvider(fn) wornProvider = fn end
function ItemRequirement.setBankProvider(fn) bankProvider = fn end
function ItemRequirement.setMetalBankProvider(fn) metalBankProvider = fn end

-- how many of an obj are lying on a given tile, nil when the scene cannot answer
local groundProvider = function(_objId, _coord) return nil end

function ItemRequirement.setGroundProvider(fn) groundProvider = fn end

---@generic T: ItemRequirement
---@param self T
---@param name string
---@param ids integer|integer[]|nil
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
  i.lastIndeterminate = false
  i.rightClick = false

  return i
end

---@generic T: ItemRequirement
---@param self T
---@param name string
---@param categoryId integer
---@param quantity integer?
---@return T
function ItemRequirement:category(name, categoryId, quantity)
  local i = Requirement.new(self, name)

  i.categoryId = categoryId
  i.qty = quantity or 1
  i.ids = {}
  i.notConsumed = false
  i.equippedOnly = false
  i.tooltip = nil
  i.lastIndeterminate = false

  return i
end

---@generic T: ItemRequirement
---@param self T
---@param ... integer
---@return T
function ItemRequirement:addAlternates(...)
  for _, id in ipairs({ ... }) do
    self.ids[#self.ids + 1] = id
  end
  return self
end

---@generic T: ItemRequirement
---@param self T
---@param v boolean?
---@return T
function ItemRequirement:includeWorn(v)
  self.checkWorn = (v ~= false)
  return self
end

---@generic T: ItemRequirement
---@param self T
---@param v boolean?
---@return T
function ItemRequirement:includeMoneyPouch(v)
  self.checkMoneyPouch = (v ~= false)
  return self
end

---@generic T: ItemRequirement
---@param self T
---@param v boolean?
---@return T
function ItemRequirement:includeCurrencyPouch(v)
  self.checkCurrencyPouch = (v ~= false)
  return self
end

---@param configName string
---@return ItemRequirement
function ItemRequirement:includeToolBelt(configName)
  self.toolBeltRequirement = VarRequirement:new(configName, 1)
  return self
end

---@generic T: ItemRequirement
---@param self T
---@param name KeyChainKey
---@return T
function ItemRequirement:includeKeyring(name)
  self.keyChainRequirement = KeyringRequirement:new(name)
  return self
end

---@return nil
function ItemRequirement:register()
  Requirement.register(self)
  if self.toolBeltRequirement then self.toolBeltRequirement:register() end
  if self.keyChainRequirement then self.keyChainRequirement:register() end
end

---@return nil
function ItemRequirement:unregister()
  Requirement.unregister(self)
  if self.toolBeltRequirement then self.toolBeltRequirement:unregister() end
  if self.keyChainRequirement then self.keyChainRequirement:unregister() end
end

-- Count the item where it lies as well as where it is carried, the same "also look here" idea
-- as alsoCheckBank. Quests use it for the ground spawn a step sends you to, so the step is
-- satisfied whether the item is still on the floor or already picked up.
---Count the item in the bank as well as on the player. The bank only reports while it is open,
---so this answers from the last time it was seen.
---@generic T: ItemRequirement
---@param self T
---@return T
function ItemRequirement:alsoCheckBank()
  self.checkBank = true
  return self
end

---Archaeology materials count the storage, false for the backpack alone
---@generic T: ItemRequirement
---@param self T
---@param v boolean?
---@return T
function ItemRequirement:includeMaterialStorage(v)
  self.checkMaterialStorage = (v ~= false)
  return self
end

---@return boolean
function ItemRequirement:usesMaterialStorage()
  if self.checkMaterialStorage == false or self.equippedOnly then return false end
  for _, objId in ipairs(self.ids) do
    if MaterialStorage.holds(objId) then return true end
  end
  return false
end

---@return boolean
function ItemRequirement:materialsUnseen()
  if not self:usesMaterialStorage() then return false end
  for _, objId in ipairs(self.ids) do
    if MaterialStorage.holds(objId) and not MaterialStorage.count(objId) then return true end
  end
  return false
end

---Short of materials with the notes left out
---@return boolean
function ItemRequirement:materialsShort()
  local noted = 0
  for _, objId in ipairs(self.ids) do
    noted = noted + MaterialStorage.noted(objId)
  end
  return (self:totalCount() or 0) - noted < self.qty
end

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

---@param a integer[]?
---@param b integer[]?
local function sameIds(a, b)
  a, b = a or {}, b or {}
  if #a ~= #b then return false end
  for i = 1, #a do
    if a[i] ~= b[i] then return false end
  end
  return true
end

---@param ids integer[]
---@param wanted integer?
---@return boolean
local function hasId(ids, wanted)
  for _, objId in ipairs(ids) do
    if objId == wanted then return true end
  end
  return false
end

---@param ids integer[]
function ItemRequirement:setObjectIds(ids)
  if not sameIds(self.ids, ids) then self._dirty = true end
  self.ids = ids
end

---Renaming changes what the row says, so the panel has to rebuild even when the count has not moved.
---A quest that recomputes its rows on a tick calls these with the same values most ticks, so only a
---real change counts: flagging every call is a redraw every frame.
---@param name string
---@return ItemRequirement
function ItemRequirement:setName(name)
  if name ~= nil and name ~= self.text then self._dirty = true end
  Requirement.setName(self, name)
  return self
end

---@generic T: ItemRequirement
---@param self T
---@param v boolean?
---@return T
function ItemRequirement:setRightClick(v)
  self.rightClick = v ~= false
  return self
end

function ItemRequirement:equipped()
  self.equippedOnly = true
  return self
end

---@return string
function ItemRequirement:getDisplayText()
  local text = Requirement.getDisplayText(self)
  if self.equippedOnly then text = text .. " (equipped)" end
  if self.obtainableDuringQuest then text = text .. " (obtainable during quest)" end
  return text
end

---@param value boolean?
---@return ItemRequirement
function ItemRequirement:setObtainableDuringQuest(value)
  local obtainable = value ~= false
  if self.obtainableDuringQuest ~= obtainable then self._dirty = true end
  self.obtainableDuringQuest = obtainable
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
  for i, id in ipairs(self.ids or {}) do
    c.ids[i] = id
  end
  c.tiles = {}
  for i, tile in ipairs(self.tiles or {}) do
    c.tiles[i] = tile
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
  if n ~= self.qty then self._dirty = true end
  self.qty = n
  return self
end

---What one costs, for CostRequirement.
---@generic T: ItemRequirement
---@param self T
---@param price integer
---@param currency integer? obj id it is paid in, coins by default
---@return T
function ItemRequirement:costs(price, currency)
  ---@cast self ItemRequirement
  self.price, self.currency = price, currency or id.Obj.COINS
  return self
end

function ItemRequirement:setTooltip(t)
  self.tooltip = t
  return self
end

---@param n integer
---@return ItemRequirement
function ItemRequirement:quantity(n)
  local copy = self:copy()
  copy.qty = n

  return copy
end

---@return integer? Count in the last observed bank, or nil when unknown
function ItemRequirement:bankCount()
  if self.categoryId then return bankProvider.byCategory(self.categoryId) end
  local total = 0
  for _, objId in ipairs(self.ids) do
    local count = bankProvider.byId(objId)
    if count == nil then return nil end
    total = total + count
  end
  return total
end

---@return integer? Count in the backpack, or nil when unavailable
function ItemRequirement:inventoryCount()
  if self.categoryId then return inventoryProvider.byCategory(self.categoryId) end
  local total = 0
  for _, objId in ipairs(self.ids) do
    local count = inventoryProvider.byId(objId)
    if count == nil then return nil end
    total = total + count
  end
  return total
end

---@param includeInventory boolean? Count carried items even for an equipped requirement
---@param sources table? Override count providers; false excludes bank or ground items
---@return integer?
---@return boolean toolbelt
function ItemRequirement:totalCount(includeInventory, sources)
  sources = sources or NONE
  local inventory = sources.inventory or inventoryProvider
  local worn = sources.worn or wornProvider
  local bank = sources.bank == nil and bankProvider or sources.bank
  local ground = sources.ground == nil and groundProvider or sources.ground
  local total, anyKnown = 0, false
  local countInv = includeInventory or not self.equippedOnly
  local countWorn = self.checkWorn ~= false or self.equippedOnly

  for _, id in ipairs(self.ids or NONE) do
    local c = countInv and inventory.byId(id) or nil
    if c then
      anyKnown = true
      total = total + c
    end

    if countWorn then
      c = worn.byId(id)
      if c then
        anyKnown = true
        total = total + c
      end
    end

    if self.checkBank and bank then
      c = bank.byId(id)
      if c then
        anyKnown = true
        total = total + c
      end
    end

    if self.checkMaterialStorage ~= false and countInv then
      c = MaterialStorage.count(id)
      if c then
        anyKnown = true
        total = total + c
      end
      -- a listed note is counted already
      local note = MaterialStorage.note(id)
      if note and not hasId(self.ids, note) then total = total + MaterialStorage.noted(id) end
    end

    if self.checkMoneyPouch and countInv then
      c = MoneyPouch.count(id)
      if c ~= nil then
        anyKnown = true
        total = total + c
      end
    end

    if self.checkCurrencyPouch and countInv then
      c = MoneyPouch.currency(id)
      if c ~= nil then
        anyKnown = true
        total = total + c
      end
    end

    if countInv and ground then
      for _, coord in ipairs(self.tiles or NONE) do
        local g = ground(id, coord)
        if g then
          anyKnown = true
          total = total + g
        end
      end
    end

    if self.keyChainRequirement and self.keyChainRequirement:check() then
      anyKnown = true
      total = math.max(total, 1)
    end
  end

  if self.categoryId then
    local c = countInv and inventory.byCategory(self.categoryId) or nil
    if c then
      anyKnown = true
      total = total + c
    end

    if countWorn then
      c = worn.byCategory(self.categoryId)
      if c then
        anyKnown = true
        total = total + c
      end
    end
  end

  local toolbelt = countInv and self.toolBeltRequirement ~= nil and self.toolBeltRequirement:check() or false
  if toolbelt then
    anyKnown = true
    total = math.max(total, 1)
  end

  if not anyKnown then return nil, false end
  return total, toolbelt
end

function ItemRequirement:indeterminate() return self.lastIndeterminate end

function ItemRequirement:_check()
  self.lastBankCount = self:bankCount()
  local count = self:totalCount()
  if count and count < self.qty and self:materialsUnseen() then
    count, self.lastCount = nil, nil
  end
  if not count then
    self.lastIndeterminate = true
    return false
  end
  self.lastIndeterminate = false
  self.lastCount = count

  return count >= self.qty
end

---A row can change without the answer changing: the count moves inside the same [n/qty], or one of
---the setters rewrites the name, amount or ids. The base only compares the answer, so it sees
---neither, and _dirty had no reader at all.
function ItemRequirement:isDirty()
  if self.toolBeltRequirement then self.toolBeltRequirement:isDirty() end
  if self.keyChainRequirement then self.keyChainRequirement:isDirty() end
  local dirty = Requirement.isDirty(self)

  -- since the last report
  if self._dirty or self.lastCount ~= self._shownCount or self.lastBankCount ~= self._shownBankCount then dirty = true end
  self._shownCount, self._shownBankCount = self.lastCount, self.lastBankCount
  self._dirty = false
  self._dirtyResult = dirty

  return dirty
end

---TODO: atm unused since bank counts only work when bank is open
---@return integer count Total count including banks
---@return integer origCount Count in inventory and worn (if set)
function ItemRequirement:totalCountWithBank()
  local origCount = self:totalCount() or 0
  local count = origCount

  for _, id in ipairs(self.ids) do
    local c = bankProvider.byId(id)
    if c then count = count + c end

    c = metalBankProvider.byId(id)
    if c then count = count + c end
  end

  return count, origCount
end

---@param n integer
---@return string
local function abbreviate(n)
  local i, last = 1, #QUANTITY_SUFFIXES
  while n >= ABBREVIATE_FROM and i < last do
    n = n // 1000
    i = i + 1
  end
  return formatStr("{}{}", n, QUANTITY_SUFFIXES[i])
end

ItemRequirement.abbreviate = abbreviate

function ItemRequirement:getQuantityText()
  if self.qty == 1 and not self.countOfOne then return nil end
  if not self.lastCount then return formatStr("[?/{}]", abbreviate(self.qty)) end
  return formatStr("[{}/{}]", abbreviate(self.lastCount), abbreviate(self.qty))
end

-- category to its lowest item id
local categoryIcons = {} ---@type table<integer, integer|false>
local highestObj ---@type integer?

---@param categoryId integer
---@return integer?
local function categoryIcon(categoryId)
  local found = categoryIcons[categoryId]
  if found == nil then
    if not highestObj then
      highestObj = 0
      for objectID in pairs(id.Obj) do
        if objectID > highestObj then highestObj = objectID end
      end
    end
    found = false
    -- first match counting up
    for objectID = 0, highestObj do
      local obj = config.Obj.FromID(objectID)
      if obj and obj.category == categoryId then
        found = objectID
        break
      end
    end
    categoryIcons[categoryId] = found
  end
  return found or nil
end

---@return integer?
function ItemRequirement:getDisplayItemId()
  if self.displayItemId then return self.displayItemId end
  if self.categoryId then return categoryIcon(self.categoryId) end
  return self.ids[1]
end

function ItemRequirement:asItem() return self end

return ItemRequirement
