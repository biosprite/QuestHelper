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

---An item's total in the currency pouch.
---@param objId integer
---@return integer?
function MoneyPouch.currency(objId)
  local invType = config.Inv.CURRENCY_POUCH
  if not invType then return nil end

  local inventory = Inventory.Find(invType)
  if not inventory or not inventory.isValid then return nil end
  return inventory:GetTotal(objId)
end

---@return integer
function MoneyPouch.signature() return MoneyPouch.ready and MoneyPouch.amount or -1 end

return MoneyPouch
