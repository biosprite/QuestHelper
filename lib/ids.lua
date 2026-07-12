-- ID resolution helper with miss-tracking.
local Ids = { unresolved = {} }

local function lookup(domain, name)

    local okCfg, cfg = pcall(function()
        return config[domain] and config[domain][name]
    end)
    if not okCfg or cfg == nil then
        Ids.unresolved[domain .. ":" .. name] = true
        return nil
    end
    local okId, value = pcall(function() return id[domain][name] end)
    if not okId then
        Ids.unresolved[domain .. ":" .. name] = true
        return nil
    end
    return value
end

local FALLBACK = { Obj = nil, NPC = nil }
local FALLBACK_MODULE = { Obj = "lib/data/objids", NPC = "lib/data/npcids" }

local function fallback(domain, name)
    if FALLBACK[domain] == nil then
        local ok, t = pcall(function() return loadfile(FALLBACK_MODULE[domain]) end)
        FALLBACK[domain] = (ok and type(t) == "table") and t or false
    end
    return FALLBACK[domain] and FALLBACK[domain][name] or nil
end

local OBSERVED = { Obj = nil }
local OBSERVED_MODULE = { Obj = "lib/data/obj_observed" }
local function observed(domain, name)
    if OBSERVED_MODULE[domain] == nil then return nil end
    if OBSERVED[domain] == nil then
        local ok, t = pcall(function() return loadfile(OBSERVED_MODULE[domain]) end)
        OBSERVED[domain] = (ok and type(t) == "table") and t or false
    end
    return OBSERVED[domain] and OBSERVED[domain][name] or nil
end

local NPC_SUFFIXES = {
    "_VIS_NOATTACK", "_VIS_NOOP", "_NOATTACK", "_PRECRAWL", "_DISGUISED",
    "_VIS", "_NOOP", "_NOP", "_2OPS", "_1OPS", "_2OP", "_1OP", "_MULTI", "_ALT", "_CS",
}
local function stripNpcSuffix(name)
    for _, s in ipairs(NPC_SUFFIXES) do
        if #name > #s and name:sub(-#s) == s then return name:sub(1, #name - #s) end
    end
    return nil
end

local function resolveWithFallback(domain, name)
    local v = lookup(domain, name)
    if v ~= nil then return v end
    local obs = observed(domain, name)
    if obs ~= nil then
        Ids.unresolved[domain .. ":" .. name] = nil
        return obs
    end
    if domain == "NPC" then
        local base = stripNpcSuffix(name)
        if base then
            local okId, bv = pcall(function()
                return (config.NPC and config.NPC[base]) and id.NPC[base] or nil
            end)
            if okId and bv ~= nil then
                Ids.unresolved["NPC:" .. name] = nil
                return bv
            end
        end
    end
    local fb = fallback(domain, name)
    if fb ~= nil then
        Ids.unresolved[domain .. ":" .. name] = nil
        return fb
    end
    return nil
end

function Ids.resolve(domain, name) return lookup(domain, name) end
function Ids.obj(name)   return resolveWithFallback("Obj", name) end
function Ids.npc(name)   return resolveWithFallback("NPC", name) end
function Ids.loc(name)   return lookup("Loc", name) end
function Ids.varp(name)  return lookup("VarPlayer", name) end
function Ids.quest(name) return lookup("Quest", name) end
function Ids.inv(name)   return lookup("Inv", name) end

function Ids.report()
    local out = {}
    for k in pairs(Ids.unresolved) do out[#out + 1] = k end
    table.sort(out)
    return out
end

function Ids.logReport()
    local r = Ids.report()
    if #r > 0 and log then
        log("[quest-helper] " .. #r .. " UNRESOLVED id(s): " .. table.concat(r, ", "))
    end
    return r
end

return Ids
