--- List is the quest list window
local Filter = require("src/ui/filter")
local Layout = require("src/ui/layout")
local OptimalOrder = require("src/data/optimalorder")
local QuestGroups = require("src/ui/questgroups")
local QuestRows = require("src/ui/quest_rows")
local Series = require("src/data/series")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")
local Types = require("src/types")

local FilterOption = Filter.FilterOption

local MARGIN_X = 14
local MARGIN_Y = 5
local HEADER_OFFSET = 2
local DROPDOWN_FONT = id.Font.MUSEO_SANS_15PT_REGULAR --[[@as integer]]
local DROPDOWN_TRIM = MARGIN_X * 3 / 4
local DROPDOWN_CHROME_W = 40 -- the width a dropdown's side margins and arrow take from its label

local HelperState = Types.HelperState

-- open series, by name
local open = {}

---@enum StateRank
local StateRank = {
  [HelperState.IN_PROGRESS] = 1,
  [HelperState.NOT_STARTED] = 2,
  [HelperState.COMPLETED] = 3,
  [HelperState.UNKNOWN] = 4,
}

-- list for indexing by nb
---@type {value: FilterOption, label: string}[]
local FILTER_OPTIONS = {
  { value = FilterOption.ALL, label = "All" },
  { value = FilterOption.IN_PROGRESS, label = "Active" },
  { value = FilterOption.NOT_STARTED, label = "Not Started" },
  { value = FilterOption.COMPLETED, label = "Done" },
  { value = FilterOption.CANSTART, label = "Requirements met" },
  { value = FilterOption.MEMBERS, label = "Members" },
  { value = FilterOption.FREE, label = "Free-to-Play" },
}

---@enum SortOption
local SortOption = { "az", "za", "status", "optimal" }
local SortLabel = { az = "A-Z", za = "Z-A", status = "Status", optimal = "Optimal" }

---@class ListDropdown
---@field x number
---@field xAnchor number?
---@field y number
---@field prefix string
---@field labels string[]
---@field tooltip string
---@field field "_filterIdx"|"_sortIdx"
---@field dbKey string
---@field combo table? prettyui.ComboBox
---@field shown string?

---ListUI is the UI containing the list of quests
---@class ListUI
---@field root ui.Layer
---@field list QuestRows?
---@field count ui.Text?
---@field title string
---@field helpers table<string, HelperInfo[]>
---@field onSelectHelper fun(name: string, type: string)
---
---@field private _sortIdx integer
---@field private _filterIdx integer
---@field private _hideMini boolean
---@field private _categoryFilter string
---@field private _searchQuery string?
---@field private _currY integer Used while building the layer
---@field private _orderIdx integer
---@field private _dropdowns ListDropdown[]
---@field private _dropdownRoom number?
---@field private _series Series[]
---@field private _rows (HelperInfo|QuestGroup|QuestPart)[] sorted, before series open
---@field private _isOpen table<string, boolean> by series name
---@field private _res (HelperInfo|QuestGroup|QuestPart)[]? what each shown row is
---@field private _savedScroll number? where the list was scrolled to when it was destroyed
local ListUI = {}

---@param root ui.Layer
---@param helpers table<string, HelperInfo[]>
---@param onSelectHelper fun(type: string, name: string)
---@param query string?
function ListUI:init(root, helpers, onSelectHelper, query)
  self.root = root
  self.helpers = helpers
  self.title = "Quest Helper"
  self.onSelectHelper = onSelectHelper
  self.controls = {}
  self._dropdownRoom = nil

  self._searchQuery = query or ""
  self._categoryFilter = PersistentDB:GetString("ui-categoryfilter") or "quest"
  self._sortIdx = PersistentDB:GetInt("ui-list-sort") or 1
  self._filterIdx = PersistentDB:GetInt("ui-list-filter") or 1
  self._hideMini = PersistentDB:GetBool("ui-list-hidemini") or false
  self._series = QuestGroups.resolve(Series, config.Quest)
  self._currY = MARGIN_Y

  self:initSearch()
  self:initList()
  self:initCount()

  self:populateHelperList()
  if self._savedScroll then
    self.list.view:SetScrollPosition(self._savedScroll)
    self._savedScroll = nil
  end
end

function ListUI:getQuery() return self._searchQuery end

function ListUI:initHeader()
  local header = ui.Text.new(self.root)
  header:SetConfig(Layout.headerTxtCfg)
  header:SetSize(-(MARGIN_X + HEADER_OFFSET), Layout.headerTxtHeight, 1)
  header:SetPos((MARGIN_X + HEADER_OFFSET) / 2, 0)
  header.content = self.title:upper()
  header.clickthrough = true
  self._currY = self._currY + Layout.headerTxtHeight + MARGIN_Y

  local line = ui.Line.new(self.root)
  line:SetSize(0, 0, 1)
  line.colour = Layout.goldAccent
  line.width = 1
  line:SetPos(0, self._currY)

  self._currY = self._currY + MARGIN_Y + 1
end

function ListUI:initSearch()
  self.controls[#self.controls + 1] = prettyui.TextField.new(self.root, {
    x = MARGIN_X / 2,
    y = self._currY,
    width = -MARGIN_X,
    widthAnchor = 1.0,
    height = 24,
    text = self._searchQuery,
    maxLength = 40,
    placeholder = "Search...",
    onChange = function(_, _, new)
      -- Fires on every edit (and on submit); update on empty too so clearing resets the list.
      self._searchQuery = new or ""
      self:populateHelperList(true)
    end,
  })

  self._currY = self._currY + 24 + MARGIN_Y
end

function ListUI:initCount()
  local c = ui.Text.new(self.root)
  c:SetConfig(Layout.accentCfg)
  c:SetPos(0, -Layout.txtHeight, 0.25, 1)
  c:SetSize(0, Layout.txtHeight, 0.75)
  self.count = c
end

function ListUI:initList()
  local filterLabels, sortLabels = {}, {}
  for _, f in ipairs(FILTER_OPTIONS) do
    filterLabels[#filterLabels + 1] = f.label
  end
  for _, o in ipairs(SortOption) do
    sortLabels[#sortLabels + 1] = SortLabel[o]
  end

  self._dropdowns = {
    {
      x = MARGIN_X / 2,
      y = self._currY,
      prefix = "Filter: ",
      labels = filterLabels,
      tooltip = "Filter quests",
      field = "_filterIdx",
      dbKey = "ui-list-filter",
    },
    {
      x = MARGIN_X / 4,
      xAnchor = 0.5,
      y = self._currY,
      prefix = "Sort: ",
      labels = sortLabels,
      tooltip = "Sort quests",
      field = "_sortIdx",
      dbKey = "ui-list-sort",
    },
  }
  self:relayout()
  self._currY = self._currY + Layout.ddHeight + MARGIN_Y

  -- ui.List drops clicks after hiding rows
  self.list = QuestRows.new(self.root, {
    x = MARGIN_X / 2,
    y = self._currY,
    width = -MARGIN_X,
    height = -Layout.txtHeight - MARGIN_Y - self._currY,
    widthAnchor = 1,
    heightAnchor = 1,
  }, function(index) self:_onRowClick(index) end)
end

---@private
---@param index integer
function ListUI:_onRowClick(index)
  local entry = self._res[index]
  if entry.parts then
    -- toggle in place, keeps the scroll
    local isOpen = not self._isOpen[entry.name]
    self._isOpen[entry.name], open[entry.name] = isOpen, isOpen
    self:_draw(true)
    return
  end
  self.onSelectHelper(self._categoryFilter, entry.name)
end

---@param prefix string
---@param labels string[]
---@param room number
---@return string[] labels the prefixed labels if they all fit, else the bare ones cut short to fit
---@return boolean prefixed
local function fitLabels(prefix, labels, room)
  local fits = true
  for _, label in ipairs(labels) do
    if utils.CalcTextWidth(DROPDOWN_FONT, prefix .. label) > room then
      fits = false
      break
    end
  end
  local out = {}
  for i, label in ipairs(labels) do
    out[i] = fits and prefix .. label or TextLayout.truncate(DROPDOWN_FONT, label, room)
  end
  return out, fits
end

---@private
---@param d ListDropdown
---@param labels string[]
---@param prefixed boolean the labels name the dropdown, so it needs no tooltip
---@return table combo prettyui.ComboBox
function ListUI:newDropdown(d, labels, prefixed)
  return prettyui.ComboBox.new(self.root, {
    x = d.x,
    y = d.y,
    xAnchor = d.xAnchor,
    width = -DROPDOWN_TRIM,
    widthAnchor = 0.5,
    height = Layout.ddHeight,
    entryHeight = Layout.ddHeight - 2,
    maxVisibleEntries = #labels,
    entries = labels,
    selectedID = self[d.field],
    font = DROPDOWN_FONT,
    tooltip = not prefixed and d.tooltip or nil,
    onChange = function(_, entryID, _, eventType)
      if eventType ~= ui.SelectionChangeEvent.SELECTED or not labels[entryID] then return end
      self[d.field] = entryID
      PersistentDB:SetInt(d.dbKey, entryID)
      self:populateHelperList(true)
    end,
  })
end

function ListUI:relayout()
  if self.list then self.list:refresh() end
  local room = self.root.width / 2 - DROPDOWN_TRIM - DROPDOWN_CHROME_W
  if room == self._dropdownRoom then return end
  for _, d in ipairs(self._dropdowns) do
    local labels, prefixed = fitLabels(d.prefix, d.labels, room)
    local shown = table.concat(labels, "\n")
    if shown ~= d.shown then
      d.shown = shown
      -- A dropdown already on screen does not redraw when its entries change, so replace it.
      if d.combo then d.combo:Destroy() end
      d.combo = self:newDropdown(d, labels, prefixed)
    end
  end
  self._dropdownRoom = room
end

function ListUI:destroy()
  for _, control in ipairs(self.controls or {}) do
    control:Destroy()
  end
  for _, d in ipairs(self._dropdowns or {}) do
    if d.combo then d.combo:Destroy() end
  end
  if self.list then
    self._savedScroll = self.list.view.scrollY
    self.list:destroy()
  end
  self.controls, self._dropdowns = {}, {}
  self.list, self.count, self._res = nil, nil, nil
end

---@param helpers HelperInfo[]
---@param query string
---@param filterIdx integer
---@param hideMini boolean
local function filterHelpers(helpers, query, filterIdx, hideMini)
  local filter = FILTER_OPTIONS[filterIdx]
  helpers = Filter.byOption(helpers, filter.value)

  --TODO: add hide miniquest (perhaps also locked) to UI
  helpers = Filter.byMiniquest(helpers, hideMini)

  -- query filter
  helpers = Filter.byName(helpers, query)

  return helpers
end

---@param g QuestGroup
---@param isOpen boolean
local function groupLabel(g, isOpen) return ("%s %s (%d/%d)"):format(isOpen and "-" or "+", g.name, g.done, g.total) end

---@param row HelperInfo|QuestGroup|QuestPart
---@return number?
local function optimalSlot(row) return row.rank or OptimalOrder[row.name] end

---@param helpers (HelperInfo|QuestGroup|QuestPart)[]
---@param sortIdx integer
local function sortHelpers(helpers, sortIdx)
  local sort = SortOption[sortIdx]

  if sort == "az" then
    table.sort(helpers, function(a, b) return a.alphabeticName < b.alphabeticName end)
  elseif sort == "za" then
    table.sort(helpers, function(a, b) return a.alphabeticName > b.alphabeticName end)
  elseif sort == "status" then
    table.sort(helpers, function(a, b)
      local ra, rb = StateRank[a.state], StateRank[b.state]
      if ra ~= rb then return ra < rb end
      return a.alphabeticName < b.alphabeticName
    end)
  elseif sort == "optimal" then
    table.sort(helpers, function(a, b)
      local ra, rb = optimalSlot(a), optimalSlot(b)
      if not ra and not rb then return a.alphabeticName < b.alphabeticName end
      if not ra then return false end
      if not rb then return true end
      return ra < rb
    end)
  end
end

---@param fromTop boolean? scroll back up, for a new search, filter or sort
function ListUI:populateHelperList(fromTop)
  if not self.list then return end

  local ok, err = pcall(self._populate, self, fromTop)
  if not ok then log("[ui-list] the list could not be filled: " .. tostring(err)) end
end

---@private
---@param fromTop boolean?
function ListUI:_populate(fromTop)
  local helpers = self.helpers[self._categoryFilter] or {}
  local query = self._searchQuery or ""

  local function pick(list, seriesName)
    -- searching a series' name keeps all its parts
    local q = seriesName and seriesName:lower():find(query:lower(), 1, true) and "" or query
    return filterHelpers(list, q, self._filterIdx, self._hideMini)
  end
  -- optimal order lists parts one by one
  local flat = SortOption[self._sortIdx] == "optimal"
  local rows, shown = QuestGroups.rows(helpers, self._series, OptimalOrder, pick, flat)
  sortHelpers(rows, self._sortIdx)

  self._rows, self._isOpen = rows, {}
  for _, row in ipairs(rows) do
    if row.parts then self._isOpen[row.name] = open[row.name] or query ~= "" end
  end
  self:_draw(not fromTop)
  self:updateCount(#helpers, shown)
end

---Shows the rows, open series with parts
---@private
---@param keepScroll boolean
function ListUI:_draw(keepScroll)
  local res, shown = {}, {}
  local function add(entry, text)
    res[#res + 1] = entry
    shown[#shown + 1] = { text = text, colour = Style.Col[entry.state] }
  end
  for _, row in ipairs(self._rows) do
    if row.parts then
      local g = row --[[@as QuestGroup]]
      local isOpen = self._isOpen[g.name]
      add(g, groupLabel(g, isOpen))
      if isOpen then
        for _, p in ipairs(g.parts) do
          add(p, (p == g.next and "    > " or "      ") .. p.name)
        end
      end
    else
      add(row, row.label or row.name)
    end
  end
  self._res = res
  self.list:set(shown, keepScroll)
end

function ListUI:updateCount(total, curr)
  local txt = formatStr("{} / {}", curr, total)
  self.count.content = txt
  local w = utils.CalcTextWidth(Layout.accentCfg.font, txt)
  self.count:SetWidth(w)
  self.count:SetX(-MARGIN_X - w, 1)
end

return ListUI
