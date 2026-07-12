-- Event-sourced var values — the SAFE, confirmed way to read vars in this build.
local VarCache = {
    byId = {},
    metaCache = {},
    started = false, transmits = 0, lastChanged = nil, dirty = false,
}

local SAVE_KEY = "varcache_map"

local function safe(fn) local ok, v = pcall(fn); if ok then return v end end

local function unsigned32(v)
    if type(v) ~= "number" then return v end
    if v < 0 then return v + 4294967296 end
    return v
end

local function shiftOf(mask)
    local s = 0
    while mask > 0 and mask % 2 == 0 do mask = math.floor(mask / 2); s = s + 1 end
    return s
end

local function widthOf(mask)
    while mask > 0 and mask % 2 == 0 do mask = math.floor(mask / 2) end
    local w = 0
    while mask % 2 == 1 do w = w + 1; mask = math.floor(mask / 2) end
    return w
end

function VarCache.derive(baseVal, mask)
    if baseVal == nil or mask == nil or mask == 0 then return nil end
    local u = unsigned32(baseVal)
    local shift, width = shiftOf(mask), widthOf(mask)

    return math.floor(math.floor(u / (2 ^ shift)) % (2 ^ width))
end

function VarCache.setField(baseVal, mask, value)
    if mask == nil or mask == 0 then return baseVal end
    local u = unsigned32(baseVal or 0)
    local shift, width = shiftOf(mask), widthOf(mask)
    local block = 2 ^ (shift + width)
    local below = u % (2 ^ shift)
    local above = math.floor(u / block) * block
    local field = (value % (2 ^ width)) * (2 ^ shift)
    return math.floor(above + field + below)
end

function VarCache.start()
    if VarCache.started then return end
    VarCache.started = true
    Event.VarTransmit.Subscribe("questhelper:varcache", function(e)
        VarCache.transmits = VarCache.transmits + 1
        local vid = safe(function() return e.var and e.var.id end)
        if vid == nil then return end
        local nv = safe(function() return e.newValue end)
        if VarCache.byId[vid] ~= nv then VarCache.lastChanged = vid; VarCache.dirty = true end
        VarCache.byId[vid] = nv

        if type(nv) == "number" and safe(function() return e.var.isVarBit end) then
            local base = safe(function() return e.var.baseVar and e.var.baseVar.id end)
            local mask = safe(function() return e.var.varBitMask end)
            if base and mask then
                VarCache.byId[base] = VarCache.setField(VarCache.byId[base], mask, nv)
            end
        end
    end)
end

function VarCache.save()
    if not VarCache.dirty then return end
    VarCache.dirty = false
    local parts = {}
    for id, v in pairs(VarCache.byId) do
        if type(v) == "number" then parts[#parts + 1] = id .. ":" .. v end
    end
    pcall(function() PersistentDB:SetString(SAVE_KEY, table.concat(parts, ",")) end)
end

function VarCache.restore()
    local s = safe(function() return PersistentDB:GetString(SAVE_KEY) end)
    if type(s) ~= "string" or s == "" then return end
    for id, v in s:gmatch("(-?%d+):(-?%d+)") do

        if VarCache.byId[tonumber(id)] == nil then VarCache.byId[tonumber(id)] = tonumber(v) end
    end
end

function VarCache.get(id)
    return VarCache.byId[id]
end

function VarCache.idOf(name)
    return safe(function()
        local p = var.VarPlayer[name]
        return p and p.id
    end)
end

function VarCache.metaByName(name)
    local cached = VarCache.metaCache[name]
    if cached ~= nil then return cached end
    local m = safe(function()
        local p = var.VarPlayer[name]
        if not p then return nil end
        return {
            id = p.id,
            isVarBit = p.isVarBit and true or false,
            base = p.baseVar and p.baseVar.id or nil,
            mask = p.varBitMask,
        }
    end)

    if m and m.id ~= nil then VarCache.metaCache[name] = m end
    return m
end

function VarCache.meta(name)
    return safe(function()
        local p = var.VarPlayer[name]
        if not p then return nil end
        return { id = p.id, valueType = p.valueType, isVarBit = p.isVarBit,
                 baseVar = p.baseVar and p.baseVar.id or nil, varBitMask = p.varBitMask }
    end)
end

function VarCache.valueByName(name)
    if not VARS_DISABLED then
        local ok, v = pcall(function() return var.VarPlayer[name].value end)
        if ok and v ~= nil then return v end
    end
    local m = VarCache.metaByName(name)
    if not m then return nil end
    local direct = VarCache.byId[m.id]
    if direct ~= nil then return direct end
    if m.isVarBit and m.base ~= nil then
        local baseVal = VarCache.byId[m.base]
        if baseVal ~= nil then return VarCache.derive(baseVal, m.mask) end
    end
    return nil
end

function VarCache.clientValue(name)
    if not VARCLIENT_VALUE_ENABLED then return nil end
    return safe(function()
        local p = var.VarClient[name]
        return p and p.value
    end)
end

function VarCache.bit(id, bit)
    local v = VarCache.byId[id]
    if type(v) ~= "number" then return nil end
    return (math.floor(unsigned32(v) / (2 ^ bit)) % 2) == 1 and 1 or 0
end

function VarCache.size()
    local n = 0
    for _ in pairs(VarCache.byId) do n = n + 1 end
    return n
end

return VarCache
