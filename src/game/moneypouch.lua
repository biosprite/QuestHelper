local CurrencyVars = require("src/data/currencyvars")

-- kept as items in the pouch inventory
local HELD = { [id.Obj.ARCH_CURRENCY_CHRONOTES] = true, [id.Obj.STAR_DUST] = true }

local MoneyPouch = { amount = nil, ready = false }

---@return boolean
function MoneyPouch.refresh()
  MoneyPouch.amount, MoneyPouch.ready = nil, false
  local invType = config.Inv.MONEY_POUCH
  if not invType then return false end

  local inventory = Inventory.Find(invType)
  if not inventory or not inventory.isValid then return false end

  MoneyPouch.amount = inventory:GetTotal(id.Obj.COINS)
  MoneyPouch.ready = MoneyPouch.amount ~= nil
  return MoneyPouch.ready
end

---@param objId integer
---@return integer?
function MoneyPouch.count(objId)
  if objId ~= id.Obj.COINS or not MoneyPouch.refresh() then return nil end
  return MoneyPouch.amount
end

---An item's currency pouch total.
---@param objId integer
---@return integer? nil for an item the pouch does not hold
function MoneyPouch.currency(objId)
  local name = CurrencyVars[objId]
  if name then
    local v = var.VarPlayer[name]
    return v and v.value --[[@as integer]]
  end
  if not HELD[objId] then return nil end

  local inventory = Inventory.Find(config.Inv.CURRENCY_POUCH)
  if not inventory or not inventory.isValid then return nil end
  return inventory:GetTotal(objId)
end

---@return integer
function MoneyPouch.signature() return MoneyPouch.ready and MoneyPouch.amount or -1 end

return MoneyPouch
