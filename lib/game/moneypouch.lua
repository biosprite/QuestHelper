-- Money-pouch (coin) reader.
local MoneyPouch = { amount = nil, ready = false }

local function safe(fn) local ok, v = pcall(fn); if ok then return v end end

local CANDIDATES = {
    { id = 96534538,  name = "TOPLEVEL_V2_INVENTORY__MONEY_POUCH_ANIM_TEXT" },
    { id = 125829134, name = "TOPLEVEL_V2_MINIMAP_LEGACY__MONEY_POUCH_ANIM_TEXT" },
}

local function parseAmount(s)
    if type(s) ~= "string" then return nil end
    s = s:gsub("<[^>]+>", "")
    s = s:gsub("%s", ""):gsub(",", "")
    local num, suf = s:match("^(%-?[%d%.]+)([KkMmBb]?)")
    local n = num and tonumber(num)
    if n == nil then return nil end
    local mult = ({ k = 1e3, m = 1e6, b = 1e9 })[suf:lower()] or 1
    return math.floor(n * mult)
end
MoneyPouch.parseAmount = parseAmount

local function readComponent(c)
    local comp = safe(function() return ui.Interfaces:GetComponent(c.id) end)
    if comp == nil and c.name then
        comp = safe(function() return ui.Interfaces:GetComponent(id.Component[c.name]) end)
    end
    return comp and safe(function() return comp.content end)
end

function MoneyPouch.refresh()
    for _, c in ipairs(CANDIDATES) do
        local n = parseAmount(readComponent(c))
        if n ~= nil then
            MoneyPouch.amount = n
            MoneyPouch.ready = true
            return true
        end
    end
    return false
end

local coinsId
local function isCoins(objId)
    if coinsId == nil then coinsId = safe(function() return id.Obj.COINS end) or false end
    return coinsId ~= false and objId == coinsId
end

function MoneyPouch.count(objId)
    if not MoneyPouch.ready or not isCoins(objId) then return nil end
    return MoneyPouch.amount
end

function MoneyPouch.signature()
    return MoneyPouch.ready and (MoneyPouch.amount or 0) or -1
end

return MoneyPouch
