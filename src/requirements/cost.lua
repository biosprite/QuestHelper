-- Coins, or another currency, for the priced items still to buy.
local Crafting = require("src/requirements/crafting")
local ItemRequirement = require("src/requirements/item")
local Requirement = require("src/requirements/requirement")

---@class CostRequirement: ItemRequirement
---@field currencyId integer
---@field private _source Helper | Requirement[]
---@field private _cost integer?
---@field private _costTick integer?
---@field private _extras {amount: integer, paid: Requirement?}[]?
local CostRequirement = setmetatable({}, ItemRequirement)
CostRequirement.__index = CostRequirement

---@generic T
---@param self T
---@param source Helper | Requirement[] a helper prices the items on its active path
---@param currency integer? obj id, coins by default
---@param name string? the row's name, "Coins" or the currency's
---@return T
function CostRequirement:new(source, currency, name)
  currency = currency or id.Obj.COINS
  local coins = currency == id.Obj.COINS
  local r = ItemRequirement.new(self, name or (coins and "Coins" or config.Obj.FromID(currency).name), currency, 0)
  ---@cast r CostRequirement
  r._source = source
  r.currencyId = currency
  if coins then
    r:includeMoneyPouch()
  else
    r:includeCurrencyPouch()
  end
  return r
end

---@param entry StillNeeded
---@param currency integer
---@return integer?
local function priceOf(entry, currency)
  for _, item in ipairs(entry.items) do
    if item.price and item.currency == currency then return item.price end
  end
  return nil
end

---@param source Helper | Requirement[]
---@param currency integer
---@return integer
local function totalCost(source, currency)
  local total = 0
  for _, entry in ipairs(Crafting.neededFor(source)) do
    local price = priceOf(entry, currency)
    if price and not entry.belt then
      local owned = 0
      for _, item in ipairs(entry.items) do
        owned = math.max(owned, item:totalCount(true) or 0)
      end
      total = total + math.max(0, entry.needed - owned) * price
    end
  end
  return total
end

---A fixed amount on top of the shop prices, like coins handed over in a dialogue
---@generic T: CostRequirement
---@param self T
---@param amount integer
---@param paid Requirement? once this passes the amount stops counting
---@return T
function CostRequirement:add(amount, paid)
  ---@cast self CostRequirement
  self._extras = self._extras or {}
  self._extras[#self._extras + 1] = { amount = amount, paid = paid }
  return self
end

---The fixed amounts not paid yet
---@return integer
---@private
function CostRequirement:_unpaid()
  local total = 0
  for _, extra in ipairs(self._extras or {}) do
    if not (extra.paid and extra.paid:check()) then total = total + extra.amount end
  end
  return total
end

---Price of what is left to buy, and what is left to hand over
---@return integer
function CostRequirement:cost()
  local tick = Requirement.tick()
  if self._costTick ~= tick then
    self._costTick, self._cost = tick, totalCost(self._source, self.currencyId) + self:_unpaid()
  end
  return self._cost
end

function CostRequirement:register()
  ItemRequirement.register(self)
  for _, extra in ipairs(self._extras or {}) do
    if extra.paid then extra.paid:register() end
  end
end

function CostRequirement:unregister()
  ItemRequirement.unregister(self)
  for _, extra in ipairs(self._extras or {}) do
    if extra.paid then extra.paid:unregister() end
  end
end

---@private
function CostRequirement:_refresh()
  local total = self:cost()
  if total ~= self.qty then self:setQuantity(total) end
end

-- not gathered, so not counted
function CostRequirement:asItem() return nil end

function CostRequirement:_check()
  self:_refresh()
  return ItemRequirement._check(self)
end

---@return boolean
function CostRequirement:isDirty()
  -- the paid checks are nobody else's, so they refresh here
  for _, extra in ipairs(self._extras or {}) do
    if extra.paid then extra.paid:isDirty() end
  end
  self:_refresh()
  return ItemRequirement.isDirty(self)
end

function CostRequirement:shouldDisplay()
  self:_refresh()
  return self.qty > 0 and ItemRequirement.shouldDisplay(self)
end

return CostRequirement
