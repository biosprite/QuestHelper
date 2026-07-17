-- Sidebar: three independent draggable/resizable on-screen windows —
-- a helper picker list, a "current step" panel, and a "helper steps" overview panel.
local HelperView = require("src/ui/helperview")
local Lodestones = require("src/data/lodestones")
local Resize = require("src/ui/resize")
local Util = require("src/ui/util")

---@enum Kind
local Kind = {
  TITLE = "title",
  STEP = "step",
  HEADER = "header",
  ITEM = "item",
  SKILL = "skill",
  BLANK = "blank",

  SECTION = "section",
  SECTION_CUR = "section_cur",
  SECTION_DONE = "section_done",
  SUBHEAD = "subhead",
  RULE = "rule",
  REWARD = "reward",
  DONE = "done",
  CURRENT = "current",
  TODO = "todo",
}

---@class SidebarLine
---@field kind Kind
---@field text string
---@field met boolean? # true/false if a requirement's met-state is known, nil if unknown/not applicable

---@alias HelperStateKind
---| "not_started"
---| "in_progress"
---| "completed"
---| "unknown"

---@enum QUEST_STATE
local QUEST_STATE = {
  NOT_STARTED = "not_started",
  IN_PROGRESS = "in_progress",
  COMPLETED = "completed",
  UNKNOWN = "unknown",
}

---@alias HelperStateProvider fun(helper: any): HelperStateKind

---@type HelperStateProvider
local function defaultStateProvider(_helper) return QUEST_STATE.NOT_STARTED end

local STATE_COLOURS = {
  [QUEST_STATE.NOT_STARTED] = "FF3535",
  [QUEST_STATE.IN_PROGRESS] = "FFFF00",
  [QUEST_STATE.COMPLETED] = "3BCB3B",
  [QUEST_STATE.UNKNOWN] = "9F9F9F",
}
local STATE_RANK = {
  [QUEST_STATE.IN_PROGRESS] = 1,
  [QUEST_STATE.NOT_STARTED] = 2,
  [QUEST_STATE.COMPLETED] = 3,
  [QUEST_STATE.UNKNOWN] = 4,
}

--------------------------------------------------------------------------
-- Requirement helpers
--------------------------------------------------------------------------

---@class Requirement
---@field check fun(self: Requirement): boolean
---@field indeterminate (fun(self: Requirement): boolean)?
---@field shouldDisplay (fun(self: Requirement): boolean)?
---@field getDisplayText fun(self: Requirement): string

---@param req any
---@return boolean
local function isReq(req) return type(req) == "table" and type(req.getDisplayText) == "function" end

---@param req Requirement
---@return boolean? met # nil if indeterminate
local function metState(req)
  if req.indeterminate and req:indeterminate() then return nil end
  return req:check()
end

---@param req Requirement
---@return boolean
local function isVisible(req)
  if not req.shouldDisplay then return true end
  return req:shouldDisplay() and true or false
end

---@class ReqRow
---@field text string
---@field icon integer?
---@field met boolean?

---@param reqs (Requirement|Requirement[])[]
---@param dim boolean? # if true, never resolve met-state (compact "recommended" rows)
---@return ReqRow[]
local function reqRows(reqs, dim)
  local rows = {}

  ---@param req Requirement
  local function consider(req)
    if not isReq(req) or not isVisible(req) then return end

    local met = dim and nil or metState(req)

    local skillIcon = Util.skillToSpriteId(req.skillType)
    rows[#rows + 1] = { text = tostring(req:getDisplayText()), met = met, icon = skillIcon }
  end

  for _, r in ipairs(reqs or {}) do
    if isReq(r) then
      consider(r --[[@as Requirement]])
    elseif type(r) == "table" then
      for _, rr in ipairs(r) do
        consider(rr)
      end
    end
  end
  return rows
end

---@param add fun(kind: Kind, text: string, met: boolean?)
---@param header string
---@param reqs (Requirement|Requirement[])[]
local function addReqSection(add, header, reqs)
  local rows = reqRows(reqs)
  if #rows == 0 then return end
  add(Kind.BLANK, "")
  add(Kind.HEADER, header)
  for _, r in ipairs(rows) do
    add(Kind.ITEM, r.text, r.met)
  end
end

---@param add fun(kind: Kind, text: string, met: boolean?)
---@param addIcon fun(kind: Kind, text: string, icon: integer, met: boolean?)
---@param header string
---@param reqs (Requirement|Requirement[])[]
local function addSkillReqSection(add, addIcon, header, reqs)
  local rows = reqRows(reqs, false)
  if #rows == 0 then return end
  add(Kind.BLANK, "")
  add(Kind.HEADER, header)
  for _, r in ipairs(rows) do
    addIcon(Kind.SKILL, r.text, r.icon, r.met)
  end
end

---@param add fun(kind: Kind, text: string, met: boolean?)
---@param header string
---@param items Requirement[]
local function addInfoSection(add, header, items)
  local shown = {}
  for _, it in ipairs(items or {}) do
    if isReq(it) then shown[#shown + 1] = tostring(it:getDisplayText()) end
  end
  if #shown == 0 then return end
  add(Kind.BLANK, "")
  add(Kind.HEADER, header)
  for _, txt in ipairs(shown) do
    add(Kind.REWARD, txt)
  end
end

local addOverview

---@param helper Helper
---@return SidebarLine[]
local function buildCurrentLines(helper)
  local lines = {}
  ---@param kind Kind
  ---@param text string
  ---@param met boolean?
  local function add(kind, text, met) lines[#lines + 1] = { kind = kind, text = text, met = met } end

  add(Kind.TITLE, helper.name or "Helper")

  local leaf = helper:getCurrentLeaf()
  if leaf then
    local shown = false
    for _, t in ipairs(leaf:getText()) do
      if t and t ~= "" then
        add(Kind.STEP, t)
        shown = true
      end
    end

    if not shown and helper.topStep and helper.topStep.getActiveText then
      local t = helper.topStep:getActiveText()
      if t and t ~= "" then add(Kind.STEP, t) end
    end
  else
    add(Kind.STEP, "Helper complete, or not started.")
  end

  if leaf and leaf.coord then
    local lode, dist = Lodestones.nearestTo(leaf.coord)
    if lode then
      local suffix = (type(dist) == "number") and string.format(" (~%d tiles away)", dist) or ""
      add(Kind.REWARD, "Nearest lodestone: " .. lode.name .. suffix)
    end
  end

  if leaf then
    addReqSection(add, "Items needed", leaf.requirements or {})
    addReqSection(add, "Recommended", leaf.recommended or {})
  end

  return lines
end

---@param helper Helper
---@return SidebarLine[]
local function buildOverviewLines(helper)
  local lines = {}
  ---@param kind Kind
  ---@param text string
  ---@param met boolean?
  local function add(kind, text, met) lines[#lines + 1] = { kind = kind, text = text, met = met } end
  local function addIcon(kind, text, icon, met) lines[#lines + 1] = { kind = kind, text = text, icon = icon, met = met } end

  addReqSection(add, "General requirements", helper:getGeneralRequirements())
  addSkillReqSection(add, addIcon, "Skill Requirements", helper:getSkillRequirements())
  addReqSection(add, "Required items", helper:getRequiredItems())
  addReqSection(add, "Recommended", helper:getRecommendedItems())

  addInfoSection(add, "Enemies to defeat", helper:getCombatRequirements())
  addInfoSection(add, "Rewards", helper:getRewards())

  if helper:isComplete() then
    add(Kind.SECTION_DONE, "Quest complete!")
  else
    local leaf = helper:getCurrentLeaf()
    addOverview(add, helper, leaf)
  end

  while lines[1] and lines[1].kind == Kind.BLANK do
    table.remove(lines, 1)
  end

  return lines
end

---@param step Step
---@return string
local function stepText(step)
  for _, line in ipairs(step:getText()) do
    if line ~= "" then return line end
  end
  return ""
end

---@param step Step?
---@param leaf Step?
---@return boolean
local function stepIsCurrent(step, leaf)
  if not step or not leaf then return false end
  if step == leaf then return true end

  return (step:getActiveStep()) == leaf
end

---@param add fun(kind: Kind, text: string, met: boolean?)
---@param helper Helper
---@param leaf Step?
addOverview = function(add, helper, leaf)
  local sections = helper:getSections()
  if #sections == 0 then return end

  local stepNo, curIdx, curSection = 0, nil, nil
  for si, p in ipairs(sections) do
    for _, s in pairs(p.steps) do
      stepNo = stepNo + 1
      if stepIsCurrent(s, leaf) then
        curIdx = stepNo
        curSection = si
        goto currFound
      end
    end
  end
  ::currFound::

  local multi = #sections > 1
  local idx = 0
  for si, p in ipairs(sections) do
    local isDone = curSection ~= nil and si < curSection
    local isCurrent = curSection ~= nil and si == curSection

    local secKind = Kind.SECTION
    if isCurrent then
      secKind = Kind.SECTION_CUR
    elseif isDone then
      secKind = Kind.SECTION_DONE
    end

    add(Kind.BLANK, "")
    add(secKind, p.header or "")

    if multi then
      local needed = reqRows(p.requirements or {})
      if #needed > 0 then
        add(Kind.SUBHEAD, "Items needed:")
        for _, r in ipairs(needed) do
          add(Kind.ITEM, r.text, r.met)
        end
      end
      local recommended = reqRows(p.recommended or {})
      if #recommended > 0 then
        add(Kind.SUBHEAD, "Recommended:")
        for _, r in ipairs(recommended) do
          add(Kind.ITEM, r.text, r.met)
        end
      end
    end

    add(Kind.BLANK, "")
    for _, s in ipairs(p.steps or {}) do
      idx = idx + 1
      local txt = stepText(s)
      if txt ~= "" then
        local kind = Kind.TODO
        if curIdx and idx < curIdx then
          kind = Kind.DONE
        elseif idx == curIdx then
          kind = Kind.CURRENT
        end
        add(kind, txt)
      end
    end
  end
end

---@param name any
---@return string
local function stripArticle(name)
  local s = tostring(name or "")
  local low = s:lower()
  for _, art in ipairs({ "the ", "an ", "a " }) do
    if low:sub(1, #art) == art then return s:sub(#art + 1) end
  end
  return s
end

---@param name string?
---@param query string?
---@return boolean
local function matchesSearch(name, query)
  if query == nil or query == "" then return true end
  local n = tostring(name or ""):lower()
  for tok in tostring(query):lower():gmatch("%S+") do
    if n:find(tok, 1, true) == nil then return false end
  end
  return true
end

local FILTERS = { "all", QUEST_STATE.IN_PROGRESS, QUEST_STATE.NOT_STARTED, QUEST_STATE.COMPLETED }
local FILTER_LABEL = {
  all = "All",
  [QUEST_STATE.IN_PROGRESS] = "Active",
  [QUEST_STATE.NOT_STARTED] = "New",
  [QUEST_STATE.COMPLETED] = "Done",
}
local ORDERS = { "az", "za", "status" }
local ORDER_LABEL = { az = "A-Z", za = "Z-A", status = "Status" }

---@param helper any
---@param stateProvider HelperStateProvider?
---@return HelperStateKind
local function helperState(helper, stateProvider)
  local provider = stateProvider or defaultStateProvider
  return provider(helper)
end

---@param helpers any[]
---@param stateProvider HelperStateProvider?
---@return string
local function stateSignature(helpers, stateProvider)
  local parts = {}
  for i, q in ipairs(helpers or {}) do
    parts[i] = helperState(q, stateProvider):sub(1, 1)
  end
  return table.concat(parts)
end

---@class PickerRow
---@field id integer # index into the `helpers` array passed in
---@field name string
---@field state HelperStateKind
---@field label string # coloured markup label for the list widget

---@param helpers any[]
---@param query string?
---@param filter string?
---@param order string?
---@param stateProvider HelperStateProvider?
---@return PickerRow[]
local function pickerRows(helpers, query, filter, order, stateProvider)
  local rows = {}
  for i, q in ipairs(helpers or {}) do
    local name = (type(q) == "table") and (q.name or "?") or tostring(q)
    local state = helperState(q, stateProvider)
    if matchesSearch(name, query) and (filter == nil or filter == "all" or state == filter) then
      rows[#rows + 1] = { id = i, name = name, state = state }
    end
  end

  local function az(r) return stripArticle(r.name):lower() end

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
    r.label = "<col=" .. (STATE_COLOURS[r.state] or "FFFFFF") .. ">" .. r.name .. "</col>"
  end
  return rows
end

--------------------------------------------------------------------------
-- Window chrome helpers
--------------------------------------------------------------------------

---@class NavChip
---@field rect ui.Rectangle
---@field text ui.Text

---@class SidebarWindow
---@field container ui.GroupBox
---@field header ui.Rectangle
---@field resize ui.Rectangle
---@field htext ui.Text
---@field ftext ui.Text
---@field list ui.List?
---@field search ui.InputField?
---@field filterDD ui.List?
---@field orderDD ui.List?
---@field panel HelperView.ScrollPanel?
---@field navPrev NavChip?
---@field navNext NavChip?

local NAVY_HEADER = { 0.10, 0.13, 0.24, 0.96 }
local GOLD_ACCENT = { 0.78, 0.62, 0.25, 1.0 }

---@param parent ui.ComponentCollection
---@param idp string
---@param title string
---@param dx number
---@param dy number
---@param dw number
---@param dh number
---@return SidebarWindow
local function makeWindow(parent, idp, title, dx, dy, dw, dh)
  local gb = ui.GroupBox.new(parent)
  gb.stylesheetID = id.StyleSheet.GROUPBOX_MAIN_MODAL
  gb.clickthrough = false
  local pos = PersistentDB:GetStructuredData("wd" .. title or "" .. "pos") or { x = 0, y = 0 }
  gb:SetPos(pos.x, pos.y)

  local header = ui.Rectangle.new(gb)
  header:SetSize(-8, 18, 1.0)
  header:SetPos(4, 4)
  header.dragConfig.draggedComponent = parent
  header:Subscribe(ui.Hook.ONDRAGCOMPLETE, function(_, _, x, y)
    gb:SetPos(x, y)
    PersistentDB:SetStructuredData("wd" .. title or "" .. "pos", { x = x, y = y })
  end)
  header.clickthrough = false

  local accent = ui.Rectangle.new(gb)
  accent:SetSize(-8, 1, 1.0)
  accent:SetPos(4, 22)
  accent.colour = Vector4.new(GOLD_ACCENT[1], GOLD_ACCENT[2], GOLD_ACCENT[3], 0.8)
  accent.clickthrough = true

  local htext = ui.Text.new(gb)
  htext:SetSize(-16, 15, 1.0)
  htext:SetPos(8, 5)
  htext.content = tostring(title):upper()
  htext.font = id.Font.MUSEO_SANS_15PT_REGULAR
  htext.colour = Vector4.new(GOLD_ACCENT[1] + 0.15, GOLD_ACCENT[2] + 0.2, GOLD_ACCENT[3] + 0.2, 1.0)
  htext.clickthrough = true

  local ftext = ui.Text.new(gb)
  ftext:SetSize(-30, 14, 1.0)
  ftext:SetPos(6, -18, 0, 1.0)
  ftext.font = id.Font.MUSEO_SANS_15PT_REGULAR
  ftext.colour = Vector4.new(GOLD_ACCENT[1], GOLD_ACCENT[2], GOLD_ACCENT[3], 0.9)
  ftext:AlignTo(ui.AlignMode.BOTTOMRIGHT, ui.AlignMode.CENTRE)
  ftext.clickthrough = true

  local resize = ui.Rectangle.new(gb)
  resize:SetSize(16, 16)
  resize:SetPos(-18, -18, 1.0, 1.0)
  resize.colour = Vector4.new(GOLD_ACCENT[1], GOLD_ACCENT[2], GOLD_ACCENT[3], 0.9)
  resize.clickthrough = true
  resize:MoveToFront()
  header:MoveToFront()

  Resize.restore(gb, idp, dw, dh, 160, 120)
  Resize.attachResize(gb, resize, 160, 120, idp)

  return { container = gb, header = header, resize = resize, htext = htext, ftext = ftext }
end

---@param parent ui.ComponentCollection
---@param topOffset number?
---@return ui.List
local function makeList(parent, topOffset)
  local top = 24 + (topOffset or 0)
  local list = ui.List.new(parent)
  list:SetSize(-12, -(top + 22), 1.0, 1.0)
  list:SetPos(6, top)
  list.stylesheetID = id.StyleSheet.DROPDOWN_DEFAULT
  list.dropdownMaxVisibleEntries = 0
  list.entryHeight = 20
  list.maxSelected = 1
  list:UnselectAll()
  return list
end

--------------------------------------------------------------------------
-- Sidebar
--------------------------------------------------------------------------

---@class Sidebar
---@field disabled boolean
---@field built boolean
---@field helperNames string[]
---@field helpers any[]
---@field onSelect (fun(helperIdx: integer))?
---@field onStepNav (fun(delta: integer))?
---@field stateProvider HelperStateProvider
---@field listWin SidebarWindow?
---@field guideWin SidebarWindow?
---@field stepsWin SidebarWindow?
---@field query string
---@field filterIdx integer
---@field orderIdx integer
---@field _rowHelper table<integer, integer>?
---@field _stateSig string?
---@field _guideSig string?
---@field _stepsSig string?
---@field _plainMode boolean?
---@field _warned boolean
local Sidebar = {}
Sidebar.__index = Sidebar

Sidebar.KIND = Kind
Sidebar.QUEST_STATE = QUEST_STATE
Sidebar.STATE_COLOURS = STATE_COLOURS
Sidebar.FILTERS = FILTERS
Sidebar.FILTER_LABEL = FILTER_LABEL
Sidebar.ORDERS = ORDERS
Sidebar.ORDER_LABEL = ORDER_LABEL

Sidebar.buildCurrentLines = buildCurrentLines
Sidebar.buildOverviewLines = buildOverviewLines
Sidebar.stripArticle = stripArticle
Sidebar.matchesSearch = matchesSearch
Sidebar.pickerRows = pickerRows
Sidebar.helperState = helperState
Sidebar.stateSignature = stateSignature

---@param helper Helper?
---@return SidebarLine[]
function Sidebar.currentLines(helper)
  if not helper then
    return {
      { kind = Kind.TITLE, text = "Helper Helper" },
      { kind = Kind.STEP, text = "Select a helper to begin." },
    }
  end
  return buildCurrentLines(helper)
end

---@param helper Helper?
---@return SidebarLine[]
function Sidebar.overviewLines(helper)
  if not helper then return { { kind = Kind.ITEM, text = "No helper selected." } } end

  if helper:isComplete() then return { { kind = Kind.SECTION_CUR, text = "Quest completed!" } } end
  return buildOverviewLines(helper)
end

---@generic T
---@param self T
---@return T
function Sidebar:new()
  local s = setmetatable({}, self)
  s.disabled = false
  s.built = false
  s.helperNames = {}
  s.helpers = {}
  s.onSelect = nil
  s.onStepNav = nil
  s.stateProvider = defaultStateProvider
  s.listWin = nil
  s.guideWin = nil
  s.stepsWin = nil
  s._guideSig = nil
  s._stepsSig = nil
  s._warned = false

  s.query = ""
  s.filterIdx, s.orderIdx = 1, 1

  local f = PersistentDB:GetInt("ql_filter2")
  if f and Sidebar.FILTERS[f] then s.filterIdx = f end
  local o = PersistentDB:GetInt("ql_order2")
  if o and Sidebar.ORDERS[o] then s.orderIdx = o end

  return s
end

---@param names string[]
---@param onSelect fun(helperIdx: integer)
---@param helpers any[]?
function Sidebar:setHelpers(names, onSelect, helpers)
  self.helperNames = names or {}
  self.helpers = helpers or names or {}
  self.onSelect = onSelect
  if self.built then self:populateHelperList() end
end

--- Inject the real helper-state lookup. See the TODO above `defaultStateProvider`.
---@param provider HelperStateProvider
function Sidebar:setStateProvider(provider) self.stateProvider = provider end

---@param msg string
function Sidebar:warnOnce(msg)
  if self._warned then return end
  self._warned = true
  log("[helper-helper] sidebar disabled: " .. tostring(msg))
end

---@param win SidebarWindow
function Sidebar:makePickerControls(win)
  local sb = self

  local search = ui.InputField.new(win.container)
  search:SetSize(-12, 24, 1.0)
  search:SetPos(6, 25)
  search.stylesheetID = id.StyleSheet.INPUT_DEFAULT
  search:Setup(ui.TextContentVisibilityMode.VISIBLE, ui.InputFieldFilterMode.NONE, 40)
  search.enabled = true
  search.clickthrough = false
  search.inputMode = ui.InputFieldKeyHandlingMode.DEFAULT
  search.caretRGBA = 0xFFCC66FF
  search.emptyText = "Search..."
  search:MoveToFront()

  local function applyQuery()
    local q = search.content or ""
    if q == "Search..." then q = "" end
    if q ~= sb.query then
      sb.query = q
      sb:populateHelperList()
    end
  end
  search:Subscribe(ui.Hook.ONCONTENTCHANGED, applyQuery)
  win.search = search

  ---@param x number
  ---@param xAlign number?
  ---@param width number
  ---@param options string[]
  ---@param selected1 integer
  ---@param onPick fun(idx1: integer)
  ---@return ui.List
  local function makeDropdown(x, xAlign, width, options, selected1, onPick)
    local dd = ui.List.new(win.container)
    dd:SetSize(width, 20)
    dd:SetPos(x, 54, xAlign)
    dd.stylesheetID = id.StyleSheet.DROPDOWN_DEFAULT
    dd.dropdownMaxVisibleEntries = #options
    dd.entryHeight = 18
    for i, label in ipairs(options) do
      dd:Add(label, i - 1)
    end
    dd:SetEntrySelected(selected1 - 1, true, false)
    dd:Subscribe(ui.Hook.ONSELECTIONCHANGED, function(_c, entryID, evt)
      local deselected = (evt == ui.SelectionChangeEvent.DESELECTED)
      local idx1 = (type(entryID) == "number") and (entryID + 1) or nil
      if not deselected and idx1 and options[idx1] then onPick(idx1) end
    end)
    return dd
  end

  local filterOpts, orderOpts = {}, {}
  for _, f in ipairs(Sidebar.FILTERS) do
    filterOpts[#filterOpts + 1] = "Filter: " .. Sidebar.FILTER_LABEL[f]
  end
  for _, o in ipairs(Sidebar.ORDERS) do
    orderOpts[#orderOpts + 1] = "Sort: " .. Sidebar.ORDER_LABEL[o]
  end

  win.filterDD = makeDropdown(6, nil, 100, filterOpts, self.filterIdx, function(i)
    sb.filterIdx = i
    PersistentDB:SetInt("ql_filter2", i)
    sb:populateHelperList()
  end)
  win.orderDD = makeDropdown(-106, 1.0, 100, orderOpts, self.orderIdx, function(i)
    sb.orderIdx = i
    PersistentDB:SetInt("ql_order2", i)
    sb:populateHelperList()
  end)
end

function Sidebar:populateHelperList()
  local list = self.listWin and self.listWin.list
  if not list then return end

  local rows = pickerRows(self.helpers, self.query, Sidebar.FILTERS[self.filterIdx], Sidebar.ORDERS[self.orderIdx], self.stateProvider)
  self._rowHelper = {}
  for pos, r in ipairs(rows) do
    self._rowHelper[pos] = r.id
  end

  ---@param plain boolean?
  local function fill(plain)
    list:Clear()
    for pos, r in ipairs(rows) do
      list:Add(plain and r.name or r.label, pos)
    end
  end

  ---@return integer
  local function listedCount()
    local entries = list.entries
    return type(entries) == "table" and #entries or -1
  end

  fill(self._plainMode)
  local listed = listedCount()
  if not self._plainMode and listed >= 0 and listed < #rows then
    log(("[helperlist] %d/%d rows survived tagged fill -> plain-label mode"):format(listed, #rows))
    self._plainMode = true
    fill(true)
  end

  self.listWin.ftext.content = ("%d / %d"):format(#rows, #self.helpers)
end

---@return boolean
function Sidebar:ensureBuilt()
  if self.built then return true end
  if self.disabled then return false end

  local parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) --[[@as ui.ComponentCollection?]]
  if not parent then
    self.disabled = true
    self:warnOnce("game area component not loaded")
    return false
  end

  self.listWin = makeWindow(parent, "helperlist", "Helpers", 12, 12, 220, 240)
  self:makePickerControls(self.listWin)
  self.listWin.list = makeList(self.listWin.container, 54)
  self.listWin.list:Subscribe(ui.Hook.ONSELECTIONCHANGED, function(_s, entryID, evt)
    local deselected = (evt == ui.SelectionChangeEvent.DESELECTED)
    local helperIdx = self._rowHelper and self._rowHelper[entryID]
    if not deselected and helperIdx and self.onSelect then self.onSelect(helperIdx) end
  end)
  self:populateHelperList()

  self.guideWin = makeWindow(parent, "guidance", "Current Step", 12, 260, 300, 200)
  self.guideWin.panel = HelperView.ScrollPanel.new(self.guideWin.container, 2)
  self.guideWin.navPrev = self:makeNavChip(self.guideWin, "< PREV", 6, -1)
  self.guideWin.navNext = self:makeNavChip(self.guideWin, "NEXT >", 64, 1)

  self.stepsWin = makeWindow(parent, "helpersteps", "Helper Steps", 320, 12, 320, 480)
  self.stepsWin.panel = HelperView.ScrollPanel.new(self.stepsWin.container, 2)

  self.built = true
  return true
end

---@param win SidebarWindow
---@param label string
---@param x number
---@param delta integer
---@return NavChip
function Sidebar:makeNavChip(win, label, x, delta)
  local sb = self

  local rect = ui.Rectangle.new(win.container)
  rect:SetSize(54, 14)
  rect:SetPos(x, -18, 0, 1.0)
  rect.colour = Vector4.new(NAVY_HEADER[1], NAVY_HEADER[2], NAVY_HEADER[3], NAVY_HEADER[4])
  rect.clickthrough = false
  rect.hidden = true
  rect:Subscribe(ui.Hook.ONCLICK, function()
    if sb.onStepNav then sb.onStepNav(delta) end
  end)

  local text = ui.Text.new(win.container)
  text:SetSize(54, 14)
  text:SetPos(x + 6, -18, 0, 1.0)
  text.clickthrough = true
  text.content = label
  text.font = id.Font.MUSEO_SANS_15PT_REGULAR
  text.colour = Vector4.new(GOLD_ACCENT[1] + 0.15, GOLD_ACCENT[2] + 0.2, GOLD_ACCENT[3] + 0.2, 1.0)
  text.hidden = true

  rect:MoveToFront()
  text:MoveToFront()

  return { rect = rect, text = text }
end

---@param helper Helper?
function Sidebar:updateStepNav(helper)
  local win = self.guideWin
  if not win then return end

  local nav = helper and helper.manualNav and self.onStepNav ~= nil
  for _, chip in ipairs({ win.navPrev, win.navNext }) do
    if chip then
      chip.rect.hidden = not nav
      chip.text.hidden = not nav
    end
  end

  if nav and helper and helper.stepPos then
    local i, n = helper:stepPos()
    win.ftext.content = ("step %d / %d"):format(i, n)
  else
    win.ftext.content = ""
  end
end

---@param win SidebarWindow?
---@param sigKey "_guideSig"|"_stepsSig"
---@param linesFn fun(helper: Helper?): SidebarLine[]
---@param helper Helper?
function Sidebar:refreshPanel(win, sigKey, linesFn, helper)
  if not (win and win.panel) then return end

  local width = win.panel:viewW() or 0
  if not (width and width > 40) then width = (win.container.width or 0) - (18 + 6) end

  local lines = linesFn(helper)
  local parts = {}
  for _, l in ipairs(lines) do
    if not type(l.text) == "table" and not type(l.met) == "table" then
      parts[#parts + 1] = (l.kind or "") .. (l.text or "") .. tostring(l.met)
    end
  end
  local sig = table.concat(parts, "\30") .. "|" .. tostring(math.floor(width / 4))

  --TODO: make key for overview
  -- if sig ~= self[sigKey] then
  local ops, height = HelperView.planLayout(lines, width)
  win.panel:render(ops, height)
  self[sigKey] = sig
  -- end

  win.panel:updateThumb()
  win.container.hidden = false
end

---@param helper Helper?
function Sidebar:update(helper)
  if not self:ensureBuilt() then return end

  self:refreshPanel(self.guideWin, "_guideSig", Sidebar.currentLines, helper)
  self:refreshPanel(self.stepsWin, "_stepsSig", Sidebar.overviewLines, helper)
  self:updateStepNav(helper)

  if self.listWin then
    local sig = stateSignature(self.helpers, self.stateProvider)
    if sig ~= self._stateSig then
      self._stateSig = sig
      self:populateHelperList()
    end
    self.listWin.container.hidden = false
  end
end

---@param v boolean
function Sidebar:setVisible(v)
  if self.listWin then self.listWin.container.hidden = not v end
  if self.guideWin then self.guideWin.container.hidden = not v end
  if self.stepsWin then self.stepsWin.container.hidden = not v end
end

function Sidebar:destroy()
  if self.listWin then self.listWin.container:Destroy() end
  if self.guideWin then self.guideWin.container:Destroy() end
  if self.stepsWin then self.stepsWin.container:Destroy() end

  self.built = false
  self.listWin = nil
  self.guideWin = nil
  self.stepsWin = nil
  self._guideSig = nil
  self._stepsSig = nil
end

return Sidebar
