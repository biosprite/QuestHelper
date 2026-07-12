-- Sidebar: THREE independent draggable/resizable on-screen windows —
local Class = loadfile("lib/class")
local DR = loadfile("lib/ui/dragresize")
local QuestView = loadfile("lib/ui/questview")
local Lodestones = loadfile("lib/data/lodestones")

local Sidebar = Class()

local KIND = {
    TITLE = "title", STEP = "step", HEADER = "header", ITEM = "item", BLANK = "blank",

    SECTION      = "section",
    SECTION_CUR  = "section_cur",
    SECTION_DONE = "section_done",
    SUBHEAD      = "subhead",
    RULE         = "rule",
    REWARD       = "reward",
    DONE    = "done",
    CURRENT = "current",
    TODO    = "todo",
}
Sidebar.KIND = KIND

local function metState(req)
    local ok, met = pcall(function() return req:check() end)
    if not ok then return nil end
    if req.indeterminate and req:indeterminate() then return nil end
    return met and true or false
end

local function isReq(x)
    return type(x) == "table" and type(x.getDisplayText) == "function"
end

local function visibility(req)
    if req.shouldDisplay == nil then return "show" end
    local ok, v = pcall(function() return req:shouldDisplay() end)
    if not ok then return "uncertain" end
    return (v and "show") or "hide"
end

local function reqRows(reqs, dim)
    local rows = {}
    local function consider(req)
        if not isReq(req) then return end
        local vis = visibility(req)
        if vis == "hide" then return end
        local ok, txt = pcall(function() return req:getDisplayText() end)
        local met
        if not dim and vis ~= "uncertain" then met = metState(req) end
        rows[#rows + 1] = { text = ok and tostring(txt) or "(unavailable)", met = met }
    end
    for _, r in ipairs(reqs or {}) do
        if isReq(r) then consider(r)
        elseif type(r) == "table" then for _, rr in ipairs(r) do consider(rr) end end
    end
    return rows
end

local function addReqSection(add, header, reqs)
    local rows = reqRows(reqs)
    if #rows == 0 then return end
    add(KIND.BLANK, "")
    add(KIND.HEADER, header)

    for _, r in ipairs(rows) do add(KIND.ITEM, r.text, r.met) end
end

local function addInfoSection(add, header, items)
    local shown = {}
    for _, it in ipairs(items or {}) do
        if type(it) == "table" and type(it.getDisplayText) == "function" then
            local ok, txt = pcall(function() return it:getDisplayText() end)
            shown[#shown + 1] = (ok and tostring(txt)) or "(unavailable)"
        end
    end
    if #shown == 0 then return end
    add(KIND.BLANK, "")
    add(KIND.HEADER, header)
    for _, txt in ipairs(shown) do add(KIND.REWARD, txt) end
end

local addOverview

function Sidebar.buildCurrentLines(quest)
    local lines = {}
    local function add(kind, text, met) lines[#lines + 1] = { kind = kind, text = text, met = met } end

    add(KIND.TITLE, quest.name or "Quest")

    local leaf = quest.getCurrentLeaf and quest:getCurrentLeaf() or nil
    if leaf and leaf.getText then
        local shown = false
        for _, t in ipairs(leaf:getText()) do
            if t and t ~= "" then add(KIND.STEP, t); shown = true end
        end

        if not shown and quest.topStep and quest.topStep.getActiveText then
            local t
            pcall(function() t = quest.topStep:getActiveText() end)
            if t and t ~= "" then add(KIND.STEP, t) end
        end
    elseif leaf == nil then
        add(KIND.STEP, "Quest complete, or not started.")
    end

    if leaf and leaf.coord then
        local lode, dist = Lodestones.nearestTo(leaf.coord)
        if lode then
            local suffix = (type(dist) == "number") and string.format(" (~%d tiles away)", dist) or ""
            add(KIND.REWARD, "Nearest lodestone: " .. lode.name .. suffix)
        end
    end

    if leaf then
        addReqSection(add, "Items needed", leaf.requirements)
        addReqSection(add, "Recommended", leaf.recommended)
    end

    return lines
end

function Sidebar.buildOverviewLines(quest)
    local lines = {}
    local function add(kind, text, met) lines[#lines + 1] = { kind = kind, text = text, met = met } end

    addReqSection(add, "General requirements",
        quest.getGeneralRequirements and quest:getGeneralRequirements() or {})
    addReqSection(add, "Required items",
        quest.getItemRequirements and quest:getItemRequirements() or {})
    addReqSection(add, "Recommended",
        quest.getItemRecommended and quest:getItemRecommended() or {})

    addInfoSection(add, "Enemies to defeat",
        quest.getCombatRequirements and quest:getCombatRequirements() or {})
    addInfoSection(add, "Rewards",
        quest.getRewards and quest:getRewards() or {})

    local leaf = quest.getCurrentLeaf and quest:getCurrentLeaf() or nil
    addOverview(add, quest, leaf)

    while lines[1] and lines[1].kind == KIND.BLANK do table.remove(lines, 1) end
    return lines
end

local function stepText(step)
    local txt = ""
    pcall(function()
        local t = step.getText and step:getText()
        if type(t) == "table" then
            for _, line in ipairs(t) do if line and line ~= "" then txt = line; break end end
        end
    end)
    return txt
end

local function stepIsCurrent(step, leaf)
    if step == nil or leaf == nil then return false end
    if step == leaf then return true end
    local active
    local ok = pcall(function() active = step.getActiveStep and step:getActiveStep() end)
    return ok and active == leaf
end

addOverview = function(add, quest, leaf)
    local panels = quest.getPanels and quest:getPanels() or {}
    if type(panels) ~= "table" or #panels == 0 then return end

    local stepNo, curIdx, curSection = 0, nil, nil
    for si, p in ipairs(panels) do
        for _, s in ipairs(p.steps or {}) do
            stepNo = stepNo + 1
            if curIdx == nil and stepIsCurrent(s, leaf) then curIdx = stepNo; curSection = si end
        end
    end

    local multi = #panels > 1
    local idx = 0
    for si, p in ipairs(panels) do
        local isDone    = curSection ~= nil and si < curSection
        local isCurrent = curSection ~= nil and si == curSection

        local secKind = KIND.SECTION
        if isCurrent then secKind = KIND.SECTION_CUR
        elseif isDone then secKind = KIND.SECTION_DONE end

        add(KIND.BLANK, "")
        add(secKind, p.header or "")

        if multi then
            local dim = false
            local need = reqRows(p.requirements, dim)
            if #need > 0 then
                add(KIND.SUBHEAD, "Items needed:")
                for _, r in ipairs(need) do add(KIND.ITEM, r.text, r.met) end
            end
            local rec = reqRows(p.recommended, dim)
            if #rec > 0 then
                add(KIND.SUBHEAD, "Recommended:")
                for _, r in ipairs(rec) do add(KIND.ITEM, r.text, r.met) end
            end
        end

        add(KIND.BLANK, "")
        for _, s in ipairs(p.steps or {}) do
            idx = idx + 1
            local txt = stepText(s)
            if txt ~= "" then
                local kind = KIND.TODO
                if curIdx and idx < curIdx then kind = KIND.DONE
                elseif idx == curIdx then kind = KIND.CURRENT end
                add(kind, txt)
            end
        end
    end
end

function Sidebar.currentLines(quest)
    if quest == nil then
        return {
            { kind = KIND.TITLE, text = "Quest Helper" },
            { kind = KIND.STEP,  text = "Select a quest to begin." },
        }
    end
    return Sidebar.buildCurrentLines(quest)
end

function Sidebar.overviewLines(quest)
    if quest == nil then
        return { { kind = KIND.ITEM, text = "No quest selected.", met = nil } }
    end
    return Sidebar.buildOverviewLines(quest)
end

local VarCache
pcall(function() VarCache = loadfile("lib/game/varcache") end)

Sidebar.STATE_COLOURS = {
    unstarted = "FF3535", started = "FFFF00", complete = "3BCB3B", unknown = "9F9F9F",
}
local STATE_RANK = { started = 1, unstarted = 2, complete = 3, unknown = 4 }

function Sidebar.questState(q)
    if type(q) ~= "table" or q.questVarName == nil then return "unknown" end
    local v
    pcall(function() if VarCache then v = VarCache.valueByName(q.questVarName) end end)
    if v == nil then return "unknown" end

    if type(q.questCompleteValue) == "number" and q.questCompleteValue > 0
        and v >= q.questCompleteValue then return "complete" end
    if v > 0 then return "started" end
    return "unstarted"
end

function Sidebar.stripArticle(name)
    local s = tostring(name or "")
    local low = s:lower()
    for _, art in ipairs({ "the ", "an ", "a " }) do
        if low:sub(1, #art) == art then return s:sub(#art + 1) end
    end
    return s
end

function Sidebar.stateSignature(quests)
    local parts = {}
    for i, q in ipairs(quests or {}) do parts[i] = Sidebar.questState(q):sub(1, 1) end
    return table.concat(parts)
end

function Sidebar.matchesSearch(name, query)
    if query == nil or query == "" then return true end
    local n = tostring(name or ""):lower()
    for tok in tostring(query):lower():gmatch("%S+") do
        if n:find(tok, 1, true) == nil then return false end
    end
    return true
end

Sidebar.FILTERS = { "all", "started", "unstarted", "complete" }
Sidebar.FILTER_LABEL = { all = "All", started = "Active", unstarted = "New", complete = "Done" }
Sidebar.ORDERS = { "az", "za", "status" }
Sidebar.ORDER_LABEL = { az = "A-Z", za = "Z-A", status = "Status" }

function Sidebar.pickerRows(quests, query, filter, order)
    local rows = {}
    for i, q in ipairs(quests or {}) do
        local name = (type(q) == "table") and (q.name or "?") or tostring(q)
        local state = Sidebar.questState(q)
        if Sidebar.matchesSearch(name, query)
            and (filter == nil or filter == "all" or state == filter) then
            rows[#rows + 1] = { id = i, name = name, state = state }
        end
    end
    local function az(r) return Sidebar.stripArticle(r.name):lower() end
    if order == "za" then
        table.sort(rows, function(a, b) return az(a) > az(b) end)
    elseif order == "status" then
        table.sort(rows, function(a, b)
            local ra, rb = STATE_RANK[a.state] or 9, STATE_RANK[b.state] or 9
            if ra ~= rb then return ra < rb end
            return az(a) < az(b)
        end)
    else
        table.sort(rows, function(a, b) return az(a) < az(b) end)
    end
    for _, r in ipairs(rows) do
        r.label = "<col=" .. (Sidebar.STATE_COLOURS[r.state] or "FFFFFF") .. ">" .. r.name .. "</col>"
    end
    return rows
end

function Sidebar:init()
    self.disabled = false
    self.built = false
    self.questNames = {}
    self.quests = {}
    self.onSelect = nil
    self.listWin = nil
    self.guideWin = nil
    self.stepsWin = nil
    self._guideSig = nil
    self._stepsSig = nil
    self._warned = false

    self.query = ""
    self.filterIdx, self.orderIdx = 1, 1
    pcall(function()
        local f = PersistentDB:GetInt("ql_filter2"); if f and Sidebar.FILTERS[f] then self.filterIdx = f end
        local o = PersistentDB:GetInt("ql_order2"); if o and Sidebar.ORDERS[o] then self.orderIdx = o end
    end)
end

function Sidebar:setQuests(names, onSelect, quests)
    self.questNames = names or {}
    self.quests = quests or names or {}
    self.onSelect = onSelect
    if self.built then pcall(function() self:populateQuestList() end) end
end

function Sidebar:warnOnce(msg)
    if not self._warned then
        self._warned = true
        if log then log("[quest-helper] sidebar disabled: " .. tostring(msg)) end
    end
end

local NAVY_HEADER = { 0.10, 0.13, 0.24, 0.96 }
local GOLD_ACCENT = { 0.78, 0.62, 0.25, 1.0 }

local function makeWindow(parent, idp, title, dx, dy, dw, dh)
    local gb = ui.GroupBox.new(parent)
    pcall(function() gb.stylesheetID = id.StyleSheet.GROUPBOX_CONTENT_PANEL end)

    local header = ui.Rectangle.new(gb)
    header:SetSize(-8, 18, 1.0)
    header:SetPos(4, 4)
    pcall(function() header.colour = Vector4.new(NAVY_HEADER[1], NAVY_HEADER[2], NAVY_HEADER[3], NAVY_HEADER[4]) end)
    pcall(function() header.clickthrough = false end)
    local accent = ui.Rectangle.new(gb)
    accent:SetSize(-8, 1, 1.0)
    accent:SetPos(4, 22)
    pcall(function() accent.colour = Vector4.new(GOLD_ACCENT[1], GOLD_ACCENT[2], GOLD_ACCENT[3], 0.8) end)
    pcall(function() accent.clickthrough = true end)
    local htext = ui.Text.new(gb)
    htext:SetSize(-16, 15, 1.0)
    htext:SetPos(8, 5)
    pcall(function() htext.clickthrough = true end)
    pcall(function() htext.content = tostring(title):upper() end)
    pcall(function() htext.font = id.Font.MUSEO_SANS_15PT_REGULAR end)
    pcall(function() htext.colour = Vector4.new(GOLD_ACCENT[1] + 0.15, GOLD_ACCENT[2] + 0.2, GOLD_ACCENT[3] + 0.2, 1.0) end)

    local ftext = ui.Text.new(gb)
    ftext:SetSize(-30, 14, 1.0)
    ftext:SetPos(6, -18, 0, 1.0)
    pcall(function() ftext.clickthrough = true end)
    pcall(function() ftext.font = id.Font.MUSEO_SANS_15PT_REGULAR end)
    pcall(function() ftext.colour = Vector4.new(GOLD_ACCENT[1], GOLD_ACCENT[2], GOLD_ACCENT[3], 0.9) end)
    pcall(function() ftext:AlignTo(ui.AlignMode.BOTTOMRIGHT, ui.AlignMode.CENTRE) end)

    local resize = ui.Rectangle.new(gb)
    resize:SetSize(16, 16)
    resize:SetPos(-18, -18, 1.0, 1.0)
    pcall(function() resize.colour = Vector4.new(GOLD_ACCENT[1], GOLD_ACCENT[2], GOLD_ACCENT[3], 0.9) end)
    pcall(function() resize.clickthrough = false end)
    pcall(function() resize:MoveToFront() end)
    pcall(function() header:MoveToFront() end)

    DR.restore(gb, idp, dx, dy, dw, dh, 160, 120)
    DR.attachDrag(gb, header, idp)
    DR.attachResize(gb, resize, 160, 120, idp)
    return { container = gb, header = header, resize = resize, htext = htext, ftext = ftext }
end

local function makeList(parent, topOffset)
    local top = 24 + (topOffset or 0)
    local list = ui.List.new(parent)
    list:SetSize(-12, -(top + 22), 1.0, 1.0)
    list:SetPos(6, top)
    pcall(function() list.stylesheetID = id.StyleSheet.DROPDOWN_DEFAULT end)
    pcall(function() list.dropdownMaxVisibleEntries = 0 end)
    pcall(function() list.entryHeight = 20 end)
    return list
end

function Sidebar:makePickerControls(win)
    local sb = self
    local ok, err = pcall(function()
        local search = ui.InputField.new(win.container)
        search:SetSize(-12, 24, 1.0)
        search:SetPos(6, 25)

        pcall(function() search.stylesheetID = id.StyleSheet.INPUT_DEFAULT end)

        search:Setup(ui.TextContentVisibilityMode.VISIBLE, ui.InputFieldFilterMode.NONE, 40)

        pcall(function() search.enabled = true end)
        pcall(function() search.clickthrough = false end)
        pcall(function() search.inputMode = ui.InputFieldKeyHandlingMode.DEFAULT end)
        pcall(function() search.caretRGBA = 0xFFCC66FF end)
        pcall(function() search:MoveToFront() end)
        pcall(function() search.emptyText = "Search..." end)

        local function applyQuery()
            local q = ""
            pcall(function() q = search.content or "" end)
            if type(q) ~= "string" or q == "Search..." then q = "" end
            if q ~= sb.query then
                sb.query = q
                sb:populateQuestList()
            end
        end
        search:Subscribe(ui.Hook.ONCONTENTCHANGED, applyQuery)
        pcall(function()
            search:Subscribe(ui.Hook.ONKEY, function()
                if not sb._searchKeyLogged and log then
                    sb._searchKeyLogged = true
                    log("[questlist] search field received a key")
                end
                applyQuery()
            end)
        end)
        win.search = search
    end)
    if log then
        local en = "?"
        pcall(function() en = tostring((win.search or {}).enabled) end)
        log("[questlist] search box built=" .. tostring(win.search ~= nil)
            .. " enabled=" .. en .. (ok and "" or (" err=" .. tostring(err))))
    end

    local function makeDropdown(x, xAlign, width, options, selected1, onPick)
        local dd
        local okd, errd = pcall(function()
            dd = ui.List.new(win.container)
            dd:SetSize(width, 20)
            dd:SetPos(x, 54, xAlign)
            pcall(function() dd.stylesheetID = id.StyleSheet.DROPDOWN_DEFAULT end)
            pcall(function() dd.dropdownMaxVisibleEntries = #options end)
            pcall(function() dd.entryHeight = 18 end)
            for i, label in ipairs(options) do dd:Add(label, i - 1) end
            pcall(function() dd:SetEntrySelected(selected1 - 1, true, false) end)
            dd:Subscribe(ui.Hook.ONSELECTIONCHANGED, function(_c, entryID, evt)
                local deselected = false
                pcall(function() deselected = (evt == ui.SelectionChangeEvent.DESELECTED) end)
                local idx1 = (type(entryID) == "number") and (entryID + 1) or nil
                if not deselected and idx1 and options[idx1] then onPick(idx1) end
            end)
        end)
        if not okd and log then log("[questlist] dropdown failed: " .. tostring(errd)) end
        return okd and dd or nil
    end

    local filterOpts, orderOpts = {}, {}
    for _, f in ipairs(Sidebar.FILTERS) do filterOpts[#filterOpts + 1] = "Filter: " .. Sidebar.FILTER_LABEL[f] end
    for _, o in ipairs(Sidebar.ORDERS) do orderOpts[#orderOpts + 1] = "Sort: " .. Sidebar.ORDER_LABEL[o] end
    win.filterDD = makeDropdown(6, nil, 100, filterOpts, self.filterIdx, function(i)
        sb.filterIdx = i
        pcall(function() PersistentDB:SetInt("ql_filter2", i) end)
        sb:populateQuestList()
    end)
    win.orderDD = makeDropdown(-106, 1.0, 100, orderOpts, self.orderIdx, function(i)
        sb.orderIdx = i
        pcall(function() PersistentDB:SetInt("ql_order2", i) end)
        sb:populateQuestList()
    end)
end

function Sidebar:populateQuestList()
    local list = self.listWin and self.listWin.list
    if not list then return end
    local rows = Sidebar.pickerRows(self.quests, self.query,
        Sidebar.FILTERS[self.filterIdx], Sidebar.ORDERS[self.orderIdx])
    self._rowQuest = {}
    for pos, r in ipairs(rows) do self._rowQuest[pos] = r.id end

    local function fill(plain)
        pcall(function() list:Clear() end)
        for pos, r in ipairs(rows) do
            local label = plain and r.name or r.label
            pcall(function() list:Add(label, pos) end)
        end
    end
    local function listedCount()
        local n = -1
        pcall(function()
            local es = list.entries
            if type(es) == "table" then n = #es end
        end)
        return n
    end

    fill(self._plainMode)
    local listed = listedCount()
    if not self._plainMode and listed >= 0 and listed < #rows then
        if log then
            log(("[questlist] %d/%d rows survived tagged fill -> plain-label mode")
                :format(listed, #rows))
        end
        self._plainMode = true
        fill(true)
    end
    if log then
        log(("[questlist] filter=%s order=%s query=%q rows=%d listed=%d plain=%s")
            :format(Sidebar.FILTERS[self.filterIdx], Sidebar.ORDERS[self.orderIdx],
                    tostring(self.query), #rows, listedCount(), tostring(self._plainMode or false)))
    end

    pcall(function()
        self.listWin.ftext.content = ("%d / %d"):format(#rows, #self.quests)
    end)
end

function Sidebar:ensureBuilt()
    if self.built then return true end
    if self.disabled then return false end

    local parent
    local ok0, err0 = pcall(function()
        parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA)
        if parent == nil then error("game area component not loaded") end
    end)
    if not ok0 or parent == nil then
        self.disabled = true; self:warnOnce(err0 or "no game area"); return false
    end

    local ok1, err1 = pcall(function()
        self.listWin = makeWindow(parent, "questlist", "Quests", 12, 12, 220, 240)
        self:makePickerControls(self.listWin)
        self.listWin.list = makeList(self.listWin.container, 54)
        self.listWin.list:Subscribe(ui.Hook.ONSELECTIONCHANGED, function(_s, entryID, evt)

            local deselected = false
            pcall(function() deselected = (evt == ui.SelectionChangeEvent.DESELECTED) end)
            local questIdx = self._rowQuest and self._rowQuest[entryID]
            if not deselected and questIdx and self.onSelect then self.onSelect(questIdx) end
        end)
        self:populateQuestList()
    end)
    if not ok1 then self.listWin = nil; self:warnOnce("quest list: " .. tostring(err1)) end

    local ok2, err2 = pcall(function()
        self.guideWin = makeWindow(parent, "guidance", "Current Step", 12, 260, 300, 200)
        self.guideWin.panel = QuestView.ScrollPanel.new(self.guideWin.container, 2)

        self.guideWin.navPrev = self:makeNavChip(self.guideWin, "< PREV", 6, -1)
        self.guideWin.navNext = self:makeNavChip(self.guideWin, "NEXT >", 64, 1)
    end)
    if not ok2 then self.guideWin = nil; self:warnOnce("current step: " .. tostring(err2)) end

    local ok3, err3 = pcall(function()
        self.stepsWin = makeWindow(parent, "queststeps", "Quest Steps", 320, 12, 320, 480)
        self.stepsWin.panel = QuestView.ScrollPanel.new(self.stepsWin.container, 2)
    end)
    if not ok3 then self.stepsWin = nil; self:warnOnce("quest steps: " .. tostring(err3)) end

    if not self.listWin and not self.guideWin and not self.stepsWin then
        self.disabled = true
        return false
    end
    self.built = true
    return true
end

function Sidebar:makeNavChip(win, label, x, delta)
    local sb = self
    local chip = {}
    local rect = ui.Rectangle.new(win.container)
    rect:SetSize(54, 14)
    rect:SetPos(x, -18, 0, 1.0)
    pcall(function() rect.colour = Vector4.new(NAVY_HEADER[1], NAVY_HEADER[2], NAVY_HEADER[3], NAVY_HEADER[4]) end)
    pcall(function() rect.clickthrough = false end)
    pcall(function() rect.hidden = true end)
    rect:Subscribe(ui.Hook.ONCLICK, function()
        if sb.onStepNav then sb.onStepNav(delta) end
    end)
    local text = ui.Text.new(win.container)
    text:SetSize(54, 14)
    text:SetPos(x + 6, -18, 0, 1.0)
    pcall(function() text.clickthrough = true end)
    pcall(function() text.content = label end)
    pcall(function() text.font = id.Font.MUSEO_SANS_15PT_REGULAR end)
    pcall(function() text.colour = Vector4.new(GOLD_ACCENT[1] + 0.15, GOLD_ACCENT[2] + 0.2, GOLD_ACCENT[3] + 0.2, 1.0) end)
    pcall(function() text.hidden = true end)
    pcall(function() rect:MoveToFront() end)
    pcall(function() text:MoveToFront() end)
    chip.rect, chip.text = rect, text
    return chip
end

function Sidebar:updateStepNav(quest)
    local win = self.guideWin
    if not win then return end
    local nav = quest ~= nil and quest.manualNav == true and self.onStepNav ~= nil
    for _, chip in ipairs({ win.navPrev, win.navNext }) do
        if chip then
            pcall(function() chip.rect.hidden = not nav end)
            pcall(function() chip.text.hidden = not nav end)
        end
    end
    pcall(function()
        if nav and quest.stepPos then
            local i, n = quest:stepPos()
            win.ftext.content = ("step %d / %d"):format(i, n)
        else
            win.ftext.content = ""
        end
    end)
end

function Sidebar:refreshPanel(win, sigKey, linesFn, quest)
    if not (win and win.panel) then return end

    local width = 0
    pcall(function() width = win.panel:viewW() or 0 end)
    if not (width and width > 40) then
        pcall(function() width = (win.container.width or 0) - (18 + 6) end)
    end
    local lines = linesFn(quest)
    local parts = {}
    for _, l in ipairs(lines) do parts[#parts + 1] = (l.kind or "") .. (l.text or "") .. tostring(l.met) end
    local sig = table.concat(parts, "\30") .. "|" .. tostring(math.floor(width / 4))
    if sig ~= self[sigKey] then
        local ops, height = QuestView.planLayout(lines, width)

        local ok = pcall(function() win.panel:render(ops, height) end)
        if ok then self[sigKey] = sig end
    end

    pcall(function() win.panel:updateThumb() end)
    pcall(function() win.container.hidden = false end)
end

function Sidebar:update(quest)
    if not self:ensureBuilt() then return end
    self:refreshPanel(self.guideWin, "_guideSig", Sidebar.currentLines, quest)
    self:refreshPanel(self.stepsWin, "_stepsSig", Sidebar.overviewLines, quest)
    pcall(function() self:updateStepNav(quest) end)
    if self.listWin then

        local sig = Sidebar.stateSignature(self.quests)
        if sig ~= self._stateSig then
            self._stateSig = sig
            pcall(function() self:populateQuestList() end)
        end
        pcall(function() self.listWin.container.hidden = false end)
    end
end

function Sidebar:setVisible(v)
    pcall(function() if self.listWin then self.listWin.container.hidden = not v end end)
    pcall(function() if self.guideWin then self.guideWin.container.hidden = not v end end)
    pcall(function() if self.stepsWin then self.stepsWin.container.hidden = not v end end)
end

function Sidebar:destroy()
    pcall(function() if self.listWin then self.listWin.container:Destroy() end end)
    pcall(function() if self.guideWin then self.guideWin.container:Destroy() end end)
    pcall(function() if self.stepsWin then self.stepsWin.container:Destroy() end end)
    self.built = false
    self.listWin = nil
    self.guideWin = nil
    self.stepsWin = nil
    self._guideSig = nil
    self._stepsSig = nil
end

return Sidebar
