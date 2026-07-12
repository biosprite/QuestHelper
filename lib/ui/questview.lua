-- Composed, scrollable renderer for the quest guidance panels.
local Class  = loadfile("lib/class")
local UIUtil = loadfile("lib/ui/util")
local DR     = loadfile("lib/ui/dragresize")

local QuestView = {}

local PAD      = 8
local LINE_H   = 18
local BAR_H    = 23
local ACCENT_W = 3
local RULE_H   = 2
local SWATCH   = 6
local STEP_GAP = 8
local X_HEADER = PAD + 2
local X_SUB    = PAD + 12
local X_SWATCH = PAD + 14
local X_ITEM   = PAD + 26
local X_STEP   = PAD + 14
local X_STEPTX = PAD + 24
local X_SECTX  = PAD + 12

local C = {
    title       = { 1.0, 0.85, 0.30, 1.0 },
    header      = { 1.0, 0.62, 0.22, 1.0 },
    subhead     = { 0.60, 0.64, 0.72, 1.0 },
    rule        = { 0.36, 0.40, 0.48, 0.85 },
    met         = { 0.42, 0.85, 0.42, 1.0 },
    unmet       = { 0.95, 0.42, 0.42, 1.0 },
    unknown     = { 0.72, 0.74, 0.78, 1.0 },
    reward      = { 0.86, 0.80, 0.52, 1.0 },
    step        = { 0.86, 0.88, 0.92, 1.0 },
    step_done   = { 0.50, 0.52, 0.50, 1.0 },
    step_cur    = { 1.0, 0.90, 0.50, 1.0 },
    cur_step_bg = { 0.37, 0.31, 0.15, 0.55 },
    cur_marker  = { 1.0, 0.82, 0.34, 1.0 },

    sec_bg = { 0.14, 0.17, 0.26, 0.92 }, sec_ac = { 0.80, 0.64, 0.30, 0.90 }, sec_tx = { 0.98, 0.72, 0.35, 1.0 },
    cur_bg = { 0.30, 0.25, 0.10, 0.95 }, cur_ac = { 1.0, 0.82, 0.34, 1.00 }, cur_tx = { 1.0, 0.86, 0.42, 1.0 },
    dn_bg  = { 0.13, 0.14, 0.17, 0.85 }, dn_ac  = { 0.45, 0.41, 0.32, 0.80 }, dn_tx  = { 0.56, 0.51, 0.44, 1.0 },
}
QuestView.COLOURS = C

local function metColour(met)
    if met == true then return C.met end
    if met == false then return C.unmet end
    return C.unknown
end

local function charsAfter(width, x)
    return math.max(8, math.floor((width - x - PAD) / 7))
end

function QuestView.planLayout(lines, width)
    local W = (width and width > 60) and width or 220
    local innerW = W - 2 * PAD
    local ops = {}
    local y = PAD

    local function rect(x, ry, w, h, rgba) ops[#ops + 1] = { t = "rect", x = x, y = ry, w = w, h = h, rgba = rgba } end
    local function text(x, ry, s, rgba) ops[#ops + 1] = { t = "text", x = x, y = ry, w = W - x - PAD, h = LINE_H, s = s, rgba = rgba } end

    local function run(x, s, rgba)
        for _, ln in ipairs(UIUtil.wrap(s, charsAfter(W, x))) do
            text(x, y, ln, rgba); y = y + LINE_H
        end
    end

    for _, line in ipairs(lines or {}) do
        local k, s = line.kind, line.text or ""

        if k == "blank" then
            y = y + 6

        elseif k == "rule" then
            y = y + 8
            rect(PAD, y, innerW, RULE_H, C.rule)
            y = y + RULE_H + 8

        elseif k == "title" then
            text(PAD, y, s:upper(), C.title); y = y + LINE_H + 2
            rect(PAD, y, innerW, RULE_H, C.rule); y = y + RULE_H + 6

        elseif k == "header" then
            y = y + 2
            text(X_HEADER, y, s:upper(), C.header); y = y + LINE_H + 2

        elseif k == "section" or k == "section_cur" or k == "section_done" then
            local bg, ac, tx = C.sec_bg, C.sec_ac, C.sec_tx
            if k == "section_cur" then bg, ac, tx = C.cur_bg, C.cur_ac, C.cur_tx
            elseif k == "section_done" then bg, ac, tx = C.dn_bg, C.dn_ac, C.dn_tx end
            rect(PAD, y, innerW, BAR_H, bg)
            rect(PAD, y, ACCENT_W, BAR_H, ac)
            text(X_SECTX, y + 3, s:upper(), tx)
            y = y + BAR_H + 5

        elseif k == "subhead" then
            text(X_SUB, y, s, C.subhead); y = y + LINE_H

        elseif k == "item" then
            local col = metColour(line.met)
            rect(X_SWATCH, y + 6, SWATCH, SWATCH, col)
            run(X_ITEM, s, col)

        elseif k == "reward" then

            rect(X_SWATCH + 1, y + 7, 4, 4, C.reward)
            run(X_ITEM, s, C.reward)

        elseif k == "current" then
            local wrapped = UIUtil.wrap(s, charsAfter(W, X_STEPTX))
            rect(PAD, y - 2, innerW, #wrapped * LINE_H + 4, C.cur_step_bg)
            text(X_STEP, y, ">", C.cur_marker)
            for _, ln in ipairs(wrapped) do
                text(X_STEPTX, y, ln, C.step_cur); y = y + LINE_H
            end
            y = y + STEP_GAP

        elseif k == "done" then
            run(X_STEPTX, s, C.step_done); y = y + STEP_GAP

        else
            run(X_STEPTX, s, C.step); y = y + STEP_GAP
        end
    end

    return ops, y + PAD
end

local ScrollPanel = Class()

local TRACK_W   = 6
local TRACK_PAD = 6
local MIN_THUMB = 24

local function V4(c) return Vector4.new(c[1], c[2], c[3], c[4] or 1.0) end

function ScrollPanel:init(parent, topOffset)
    local top = 24 + (topOffset or 0)
    self.top = top
    local view = ui.Layer.new(parent)
    view:SetSize(-(18 + TRACK_W), -(top + 24), 1.0, 1.0)
    view:SetPos(6, top)
    pcall(function() view.clickthrough = false end)
    self.view = view
    self.children = {}
    self.offset = 0
    self.contentH = 0
    local sp = self
    pcall(function()
        view:Subscribe(ui.Hook.ONSCROLLWHEEL, function(_c, delta) sp:wheel(delta) end)
    end)

    pcall(function()
        local track = ui.Rectangle.new(parent)
        track:SetSize(TRACK_W, -(top + 24), 0.0, 1.0)
        track:SetPos(-(TRACK_W + TRACK_PAD), top, 1.0, 0.0)
        pcall(function() track.fill = true end)
        pcall(function() track.colour = V4({ 0.16, 0.18, 0.24, 0.55 }) end)
        pcall(function() track.clickthrough = true end)
        self.track = track

        local thumb = ui.Rectangle.new(parent)
        thumb:SetSize(TRACK_W, MIN_THUMB)
        thumb:SetPos(-(TRACK_W + TRACK_PAD), top, 1.0, 0.0)
        pcall(function() thumb.fill = true end)
        pcall(function() thumb.colour = V4({ 0.62, 0.52, 0.30, 0.95 }) end)
        pcall(function() thumb.clickthrough = false end)
        self.thumb = thumb

        DR.attachCustomDrag(thumb,
            function(_x, y) return { y0 = y, off0 = sp.offset } end,
            function(_x, y, grab)
                local vh, ch = sp:viewH(), sp.contentH
                local maxOff = math.max(0, ch - vh)
                if maxOff <= 0 then return end
                local thumbH = math.max(MIN_THUMB, math.floor(vh * vh / ch))
                local travel = vh - thumbH
                if travel <= 0 then return end
                sp.offset = grab.off0 + (y - grab.y0) * (maxOff / travel)
                sp:clampAndApply()
            end)
    end)
end

function ScrollPanel:viewH() local h = 0; pcall(function() h = self.view.height or 0 end); return h end
function ScrollPanel:viewW() local w = 0; pcall(function() w = self.view.width or 0 end); return w end

function ScrollPanel:clampAndApply()
    local maxOff = math.max(0, self.contentH - self:viewH())
    if self.offset > maxOff then self.offset = maxOff end
    if self.offset < 0 then self.offset = 0 end
    pcall(function() self.view:SetScrollPos(0, self.offset) end)
    self:updateThumb()
end

function ScrollPanel:updateThumb()
    if not (self.track and self.thumb) then return end
    local vh, ch = self:viewH(), self.contentH
    local scrollable = ch > vh + 1 and vh > 0
    pcall(function() self.track.hidden = not scrollable end)
    pcall(function() self.thumb.hidden = not scrollable end)
    if not scrollable then return end
    local thumbH = math.max(MIN_THUMB, math.floor(vh * vh / ch))
    if thumbH > vh then thumbH = vh end
    local maxOff = ch - vh
    local travel = vh - thumbH
    local ty = self.top + (travel > 0 and math.floor((self.offset / maxOff) * travel) or 0)
    pcall(function() self.thumb:SetSize(TRACK_W, thumbH) end)
    pcall(function() self.thumb:SetPos(-(TRACK_W + TRACK_PAD), ty, 1.0, 0.0) end)
end

function ScrollPanel:wheel(delta)
    local d = tonumber(delta) or 0
    self.offset = self.offset - d * 40
    self:clampAndApply()
end

function ScrollPanel:clear()
    for _, c in ipairs(self.children) do pcall(function() c:Destroy() end) end
    self.children = {}
end

function ScrollPanel:render(ops, contentH)
    self:clear()
    for _, op in ipairs(ops or {}) do
        if op.t == "rect" then
            local r = ui.Rectangle.new(self.view)
            r:SetSize(op.w, op.h); r:SetPos(op.x, op.y)

            pcall(function() r.fill = true end)
            pcall(function() r.colour = V4(op.rgba) end)
            pcall(function() r.clickthrough = true end)
            self.children[#self.children + 1] = r
        elseif op.t == "text" then
            local t = ui.Text.new(self.view)
            t:SetSize(op.w, op.h); t:SetPos(op.x, op.y)
            pcall(function() t.content = op.s end)
            pcall(function() t.font = id.Font.MUSEO_SANS_15PT_REGULAR end)
            pcall(function() t.colour = V4(op.rgba) end)
            pcall(function() t.clickthrough = true end)
            self.children[#self.children + 1] = t
        end
    end
    self.contentH = contentH or 0
    pcall(function() self.view:SetScrollSize(self:viewW(), self.contentH) end)
    self:clampAndApply()
end

QuestView.ScrollPanel = ScrollPanel
return QuestView
