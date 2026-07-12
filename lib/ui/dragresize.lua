-- Make a UI window draggable and resizable, with geometry persisted.
local DR = { debug = false }

local overlay = nil

local function persist(idp, c)
    pcall(function()
        PersistentDB:SetInt(idp .. "_x", c.x)
        PersistentDB:SetInt(idp .. "_y", c.y)
        PersistentDB:SetInt(idp .. "_w", c.width)
        PersistentDB:SetInt(idp .. "_h", c.height)
    end)
end

function DR.restore(c, idp, dx, dy, dw, dh, minW, minH)
    local x, y, w, h
    pcall(function()
        x = PersistentDB:GetInt(idp .. "_x"); y = PersistentDB:GetInt(idp .. "_y")
        w = PersistentDB:GetInt(idp .. "_w"); h = PersistentDB:GetInt(idp .. "_h")
    end)
    if type(w) ~= "number" or w < (minW or 120) then w = dw end
    if type(h) ~= "number" or h < (minH or 80) then h = dh end
    if type(x) ~= "number" or x < 0 then x = dx end
    if type(y) ~= "number" or y < 0 then y = dy end
    c:SetSize(w, h); c:SetPos(x, y)
end

local function dbg(tag, x, y)
    if not DR.debug then return end
    pcall(function()
        local line = string.format("%-8s ev=(%s,%s) target=%s moves=%s", tag,
            tostring(x), tostring(y), tostring(overlay and overlay.id),
            tostring(overlay and overlay.moves))
        if log then log("[dragprobe] " .. line) end
        local prev = PersistentDB:GetString("dragprobe") or ""
        PersistentDB:SetString("dragprobe", (prev .. line .. "\n"):sub(-8000))
    end)
end

local function track(x, y)
    local o = overlay
    if not (o and o.active) then return end
    local c = o.target
    if not o.grab then

        o.moves = 0
        if o.kind == "drag" then o.grab = { ox = x - c.x, oy = y - c.y }
        elseif o.kind == "resize" then o.grab = { x0 = x, y0 = y, w0 = c.width, h0 = c.height }
        elseif o.onGrab then o.grab = o.onGrab(x, y) or {} end
        return
    end
    o.moves = (o.moves or 0) + 1
    if o.kind == "drag" then
        pcall(function() c:SetPos(x - o.grab.ox, y - o.grab.oy) end)
    elseif o.kind == "resize" then
        pcall(function() c:SetSize(math.max(o.minW, o.grab.w0 + (x - o.grab.x0)),
                                   math.max(o.minH, o.grab.h0 + (y - o.grab.y0))) end)
    elseif o.onTrack then
        pcall(function() o.onTrack(x, y, o.grab) end)
    end
    dbg(o.kind, x, y)
end

local function deactivate()
    local o = overlay
    if not o then return end
    if o.active and o.target then persist(o.id, o.target) end
    o.active = false; o.target = nil; o.grab = nil; o.moves = 0
    o.onGrab = nil; o.onTrack = nil
    pcall(function() o.comp.clickthrough = true end)
    pcall(function() o.comp.hidden = true end)
end

local function dropOnRelease()
    if overlay and overlay.active and (overlay.moves or 0) >= 1 then deactivate() end
end

local function dropOnClick()
    if overlay and overlay.active then deactivate() end
end

local function ensureOverlay()
    if overlay and overlay.comp then return overlay end
    local root
    pcall(function() root = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA) end)
    if root == nil then return nil end
    overlay = { active = false, moves = 0 }
    local ok = pcall(function()
        local r = ui.Rectangle.new(root)
        r:SetPos(0, 0)
        r:SetSize(0, 0, 1.0, 1.0)
        pcall(function() r.colour = Vector4.new(0, 0, 0, 0) end)
        pcall(function() r.fill = true end)
        pcall(function() r.clickthrough = true end)
        pcall(function() r.hidden = true end)
        overlay.comp = r
        r:Subscribe(ui.Hook.ONMOUSEREPEAT, function(_s, x, y) track(x, y) end)
        r:Subscribe(ui.Hook.ONCLICK, function() dropOnClick() end)
        r:Subscribe(ui.Hook.ONRELEASE, function() dropOnRelease() end)
    end)
    if not ok or overlay.comp == nil then overlay = nil end
    return overlay
end

local function startDrag(c, kind, idp, minW, minH)
    local o = ensureOverlay()
    if o == nil or o.active then return end
    o.target = c; o.kind = kind; o.id = idp; o.minW = minW or 0; o.minH = minH or 0
    o.grab = nil; o.moves = 0; o.active = true
    pcall(function() o.comp.hidden = false end)
    pcall(function() o.comp.clickthrough = false end)
    pcall(function() o.comp:MoveToFront() end)
    dbg("grab:" .. kind, c.x, c.y)
end

function DR.attachDrag(c, handle, idp)
    pcall(function() handle:Subscribe(ui.Hook.ONHOLD, function() startDrag(c, "drag", idp, 0, 0) end) end)
    pcall(function() handle:Subscribe(ui.Hook.ONCLICK, function() startDrag(c, "drag", idp, 0, 0) end) end)
end

function DR.attachResize(c, handle, minW, minH, idp)
    pcall(function() handle:Subscribe(ui.Hook.ONHOLD, function() startDrag(c, "resize", idp, minW, minH) end) end)
    pcall(function() handle:Subscribe(ui.Hook.ONCLICK, function() startDrag(c, "resize", idp, minW, minH) end) end)
end

function DR.attachCustomDrag(handle, onGrab, onTrack)
    local function start()
        local o = ensureOverlay()
        if o == nil or o.active then return end
        o.target = nil; o.kind = "custom"; o.id = nil
        o.onGrab = onGrab; o.onTrack = onTrack
        o.grab = nil; o.moves = 0; o.active = true
        pcall(function() o.comp.hidden = false end)
        pcall(function() o.comp.clickthrough = false end)
        pcall(function() o.comp:MoveToFront() end)
    end
    pcall(function() handle:Subscribe(ui.Hook.ONHOLD, start) end)
    pcall(function() handle:Subscribe(ui.Hook.ONCLICK, start) end)
end

return DR
