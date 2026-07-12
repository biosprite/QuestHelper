-- Inventory item highlighter — the "use THIS item" cue.
local Class = loadfile("lib/class")
local IfaceWalk = loadfile("lib/render/ifacewalk")

local InvHighlight = Class()

local CREATE_CAP = 64
local function safe(fn) local ok, v = pcall(fn); if ok then return v end end

function InvHighlight:init(opts)
    opts = opts or {}
    self.maxComps = opts.maxComps or 600

    self.maxStatic = opts.maxStatic or 200
    self.byKey = {}
    self.time = 0
    self.disabled = false
    self._created = 0
    self._warned = nil
    self._diagN = 0
    self._lastSig = nil
end

function InvHighlight:warnOnce(msg)
    self._warned = self._warned or {}
    if not self._warned[msg] and log then
        self._warned[msg] = true
        log("[invhl] warn: " .. tostring(msg))
    end
end

function InvHighlight:ensureHl(parent, comp, key, x, y, w, h)
    local rec = self.byKey[key]
    if rec == nil then
        if self._created >= CREATE_CAP then
            self:warnOnce("highlight-creation cap hit")
            return nil
        end
        local host = parent or comp
        local layer = safe(function() return ui.Layer.new(host) end)
        if layer == nil then self:warnOnce("slot host cannot host a layer"); return nil end
        local rect = safe(function() return ui.Rectangle.new(layer) end)
        if rect == nil then self:warnOnce("layer cannot host a rectangle"); return nil end
        pcall(function() rect.fill = true end)
        pcall(function() rect:SetPos(0, 0) end)
        pcall(function() rect:SetSize(0, 0, 1.0, 1.0) end)
        rec = { layer = layer, rect = rect }
        self.byKey[key] = rec
        self._created = self._created + 1
    end

    pcall(function() rec.layer:SetPos(x or 0, y or 0) end)
    pcall(function() rec.layer:SetSize(w or 36, h or 32) end)
    pcall(function() rec.layer:MoveToFront() end)
    return rec
end

function InvHighlight:highlight(interfaceId, wanted, dt)
    if self.disabled then return 0 end
    if interfaceId == nil or wanted == nil or next(wanted) == nil then
        self:hideAll(); return 0
    end
    self.time = self.time + (dt or 0.016)
    local p = 0.5 + 0.5 * math.sin(self.time * 5)
    local alpha = 0.08 + 0.06 * p

    local want, shown, slot, filled = {}, 0, 0, 0
    local loaded = IfaceWalk.walk(interfaceId, function(comp, parent)
        local oid = safe(function() return comp.associatedObjectID end)
        if type(oid) ~= "number" or oid < 0 then return end
        slot = slot + 1
        filled = filled + 1
        if wanted[oid] then
            local x = safe(function() return comp.x end)
            local y = safe(function() return comp.y end)
            local w = safe(function() return comp.width end)
            local h = safe(function() return comp.height end)
            local key = "slot:" .. slot .. ":" .. oid
            local rec = self:ensureHl(parent, comp, key, x, y, w, h)
            if rec then
                pcall(function() rec.rect.colour = Vector4.new(0.0, 1.0, 1.0, alpha) end)
                pcall(function() rec.layer.hidden = false end)
                want[key] = true
                shown = shown + 1
            end
        end
    end, { maxComps = self.maxComps, maxStatic = self.maxStatic })

    for key, rec in pairs(self.byKey) do
        if not want[key] then pcall(function() rec.layer.hidden = true end) end
    end

    if log then
        local nWanted = 0; for _ in pairs(wanted) do nWanted = nWanted + 1 end
        local sig = tostring(loaded) .. "/" .. filled .. "/" .. nWanted .. "/" .. shown
        if sig ~= self._lastSig and self._diagN < 16 then
            self._lastSig = sig
            self._diagN = self._diagN + 1
            log(string.format("[invhl] iface=%s loaded=%s filledSlots=%d wanted=%d shown=%d created=%d",
                tostring(interfaceId), tostring(loaded), filled, nWanted, shown, self._created))
        end
    end
    return shown
end

function InvHighlight:hideAll()
    for _, rec in pairs(self.byKey) do pcall(function() rec.layer.hidden = true end) end
end

function InvHighlight.wantedFor(step)
    local wanted = {}
    local function scan(s)
        if type(s) ~= "table" then return end
        for _, r in ipairs(s.requirements or {}) do
            if type(r) == "table" and r.highlightInv and type(r.ids) == "table" then
                for _, oid in ipairs(r.ids) do
                    if type(oid) == "number" then wanted[oid] = true end
                end
            end
        end
    end
    scan(step)

    for _, sub in ipairs((step and step.substeps) or {}) do scan(sub) end
    return wanted
end

return InvHighlight
