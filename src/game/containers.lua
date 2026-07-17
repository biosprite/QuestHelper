-- Local item-container registry — the RS3 analogue of RuneLite's cached
local Container = require("src/game/container")
local MoneyPouch = require("src/game/moneypouch")

local Containers = {}

Containers.backpack = Container:new("backpack", "invInterfaceId")
Containers.equipment = Container:new("equipment")
Containers.toolbelt = Container:new("toolbelt")
Containers.toolbelt.additive = true
Containers.equipment.persist = true
Containers.bank = Container:new("bank")
Containers.bank.maxComps = 2000
Containers.bank.persist = true

Containers.carried = { Containers.backpack, Containers.equipment, Containers.toolbelt }
Containers.all = { Containers.backpack, Containers.equipment, Containers.toolbelt, Containers.bank }

function Containers.refreshCarried()
  for _, c in ipairs(Containers.carried) do
    c:refresh()
  end
  MoneyPouch.refresh()
end

function Containers.refreshBank() Containers.bank:refresh() end

function Containers.restoreAll()
  for _, c in ipairs(Containers.all) do
    c:restore()

    if c.additive or c.persist then c:restoreMap() end
  end
end

function Containers.carriedSignature()
  local s = 0
  for _, c in ipairs(Containers.carried) do
    s = s * 31 + c:signature()
  end
  return s * 31 + MoneyPouch.signature()
end

function Containers.count(objId, scope)
  scope = scope or Containers.carried
  local total, anyReady, pendingUnread = 0, false, false
  for _, c in ipairs(scope) do
    if c.ready then
      anyReady = true
      total = total + (c.map[objId] or 0)
    elseif c.interfaceId ~= nil then
      pendingUnread = true
    end
  end

  if scope == Containers.carried then
    local pouch = MoneyPouch.count(objId)
    if pouch ~= nil then
      total = total + pouch
      anyReady = true
    end
  end
  if total > 0 then return total end
  if not anyReady then return nil end
  if pendingUnread then return nil end
  return 0
end

function Containers.carriedWired()
  for _, c in ipairs(Containers.carried) do
    if c.interfaceId ~= nil then return true end
  end
  return false
end

return Containers
