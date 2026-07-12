-- WidgetRequirement — "is this text showing on an interface?" — READY PER CASE.
local Class = loadfile("lib/class")
local Requirement = loadfile("lib/requirements/requirement")
local IfaceWalk = loadfile("lib/render/ifacewalk")

local WidgetRequirement = Class(Requirement)
loadfile("lib/requirements/tolerant").apply(WidgetRequirement, Requirement)

local safe = function(fn) local ok, v = pcall(fn); if ok then return v end end

local SOURCES, restored = {}, false
local KEY = "widget_scan_ifaces"
local function ensure()
    if restored then return end
    restored = true
    local s = safe(function() return PersistentDB:GetString(KEY) end)
    if type(s) == "string" then
        for n in s:gmatch("(-?%d+)") do SOURCES[#SOURCES + 1] = tonumber(n) end
    end
end
function WidgetRequirement.addSource(interfaceId)
    ensure()
    for _, x in ipairs(SOURCES) do if x == interfaceId then return end end
    SOURCES[#SOURCES + 1] = interfaceId
    pcall(function() PersistentDB:SetString(KEY, table.concat(SOURCES, ",")) end)
end
function WidgetRequirement.sources() ensure(); return SOURCES end

WidgetRequirement.pending = {}

local function norm(s)
    if type(s) ~= "string" then return "" end
    s = s:gsub("<[^>]*>", " ")
    s = s:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
    return s:lower()
end
WidgetRequirement.norm = norm

local function matches(content, wanted)
    local c = norm(content)
    if c == "" then return false end
    for _, w in ipairs(wanted) do
        if w ~= "" then
            if c == w then return true end
            if #w >= 12 and c:find(w, 1, true) ~= nil then return true end
        end
    end
    return false
end
WidgetRequirement.matches = matches

local function stringsOf(args)
    local out = {}
    for _, a in ipairs(args) do
        if type(a) == "string" then
            local n = norm(a)
            if n ~= "" then out[#out + 1] = n end
        end
    end
    return out
end

local function seenKey(texts)
    return "wtxt_" .. tostring(texts[1] or ""):sub(1, 64):gsub("%W", "_")
end

function WidgetRequirement:init(...)
    self.expected = stringsOf({ ... })
    WidgetRequirement.super.init(self, self.expected[1] or "(widget)")
    if #self.expected > 0 then
        self._seenKey = seenKey(self.expected)
        local v = safe(function() return PersistentDB:GetInt(self._seenKey) end)
        self._verified = (v == 1)
    end
    WidgetRequirement.pending[#WidgetRequirement.pending + 1] = self
end

function WidgetRequirement:indeterminate()
    ensure()
    return #self.expected == 0 or #SOURCES == 0 or not self._verified
end

function WidgetRequirement:getDisplayText()
    ensure()
    if #self.expected == 0 then
        return "[widget: presence-only check — needs per-case porting]"
    end
    if #SOURCES == 0 then
        return "[widget: source an interface to verify — expects: " .. self.expected[1] .. "]"
    end
    if not self._verified then
        return "[widget: OSRS wording unverified in RS3 — expects: " .. self.expected[1] .. "]"
    end
    return self.text
end

function WidgetRequirement:check()
    ensure()
    if #self.expected == 0 or #SOURCES == 0 then return false end
    for _, iface in ipairs(SOURCES) do
        local hit = false
        IfaceWalk.walk(iface, function(comp)
            if hit then return end
            if matches(safe(function() return comp.content end), self.expected) then
                hit = true
            end
        end, { maxComps = 400 })
        if hit then
            if not self._verified then
                self._verified = true
                pcall(function() PersistentDB:SetInt(self._seenKey, 1) end)
            end
            return true
        end
    end
    return false
end

return WidgetRequirement
