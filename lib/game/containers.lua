-- Local item-container registry — the RS3 analogue of RuneLite's cached
local Container = loadfile("lib/game/container")
local MoneyPouch = loadfile("lib/game/moneypouch")

local M = {}

M.backpack  = Container.new("backpack", "invInterfaceId")
M.equipment = Container.new("equipment")
M.toolbelt  = Container.new("toolbelt")
M.toolbelt.additive = true
M.equipment.persist = true
M.bank      = Container.new("bank")
M.bank.maxComps = 2000
M.bank.persist = true

M.carried = { M.backpack, M.equipment, M.toolbelt }
M.all     = { M.backpack, M.equipment, M.toolbelt, M.bank }

function M.refreshCarried()
    for _, c in ipairs(M.carried) do c:refresh() end
    MoneyPouch.refresh()
end

function M.refreshBank() M.bank:refresh() end

function M.restoreAll()
    for _, c in ipairs(M.all) do
        c:restore()

        if c.additive or c.persist then c:restoreMap() end
    end
end

function M.carriedSignature()
    local s = 0
    for _, c in ipairs(M.carried) do s = s * 31 + c:signature() end
    return s * 31 + MoneyPouch.signature()
end

function M.count(objId, scope)
    scope = scope or M.carried
    local total, anyReady, pendingUnread = 0, false, false
    for _, c in ipairs(scope) do
        if c.ready then
            anyReady = true
            total = total + (c.map[objId] or 0)
        elseif c.interfaceId ~= nil then
            pendingUnread = true
        end
    end

    if scope == M.carried then
        local pouch = MoneyPouch.count(objId)
        if pouch ~= nil then total = total + pouch; anyReady = true end
    end
    if total > 0 then return total end
    if not anyReady then return nil end
    if pendingUnread then return nil end
    return 0
end

function M.carriedWired()
    for _, c in ipairs(M.carried) do
        if c.interfaceId ~= nil then return true end
    end
    return false
end

return M
