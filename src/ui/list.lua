--- List is the quest list window
local Filter = require("src/ui/filter")
local Layout = require("src/ui/layout")
local OptimalOrder = require("src/data/optimalorder")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")
local Types = require("src/types")

local MARGIN_X = 14
local MARGIN_Y = 5
local HEADER_OFFSET = 2
local DROPDOWN_FONT = id.Font.MUSEO_SANS_15PT_REGULAR --[[@as integer]]
local DROPDOWN_TRIM = MARGIN_X * 3 / 4
local DROPDOWN_CHROME_W = 40 -- the width a dropdown's side margins and arrow take from its label

local HelperState = Types.HelperState
---@enum StateRank
local StateRank = {
  [HelperState.IN_PROGRESS] = 1,
  [HelperState.NOT_STARTED] = 2,
  [HelperState.COMPLETED] = 3,
  [HelperState.UNKNOWN] = 4,
}

---@enum (key) FilterOption
local FilterOption = { "ALL", HelperState.IN_PROGRESS, HelperState.NOT_STARTED, HelperState.COMPLETED }
local FilterLabel = {
  ALL = "All",
  [HelperState.IN_PROGRESS] = "Active",
  [HelperState.NOT_STARTED] = "Not Started",
  [HelperState.COMPLETED] = "Done",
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
---@field list ui.List?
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
  -- The window title bar (prettyui.Window) now supplies the "Quest Helper" header,
  -- so the list content starts straight at the search field.
  self._currY = MARGIN_Y

  self:initSearch()
  self:initList()
  self:initCount()

  self:populateHelperList()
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
      self:populateHelperList()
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
  for _, f in ipairs(FilterOption) do
    filterLabels[#filterLabels + 1] = FilterLabel[f]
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

  local list = ui.List.new(self.root)
  list:SetSize(-MARGIN_X, -Layout.txtHeight - MARGIN_Y - self._currY, 1, 1)
  list:SetPos(MARGIN_X / 2, self._currY)
  list.stylesheetID = id.StyleSheet.DROPDOWN_DEFAULT
  list.maxSelected = 1
  list.dropdownMaxVisibleEntries = 0
  self.list = list

  list:Subscribe(ui.Hook.ONSELECTIONCHANGED, function(_, entryId, e)
    -- Rebuilding the list moves the selection about: Clear and Add both make the client fire this,
    -- and it cannot be told apart from a real click. Acting on those picks quests nobody asked for.
    if self._populating then return end
    if e ~= ui.SelectionChangeEvent.SELECTED then return end
    local helper = self._res and self._res[entryId]
    if not helper then
      log("[ui-list] no helper found with idx " .. entryId)
      return
    end
    self.onSelectHelper(self._categoryFilter, helper.name)
  end)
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
      self:populateHelperList()
    end,
  })
end

function ListUI:relayout()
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
  self.controls, self._dropdowns = {}, {}
  self.list, self.count, self._res = nil, nil, nil
end

---@param helpers HelperInfo[]
---@param query string
---@param filterIdx integer
---@param hideMini boolean
local function filterHelpers(helpers, query, filterIdx, hideMini)
  local filter = FilterOption[filterIdx]
  helpers = Filter.byStatus(helpers, filter)

  --TODO: add hide miniquest (perhaps also locked) to UI
  helpers = Filter.byMiniquest(helpers, hideMini)

  -- query filter
  helpers = Filter.byName(helpers, query)

  return helpers
end

---@param v Vector4?
local function vectorToString(v)
  if not v then return "FFFFFF" end
  local function c(n) return math.floor(n * 255 + 0.5) end
  return string.format("%02x%02x%02x", c(v.x), c(v.y), c(v.z))
end

---@param helpers HelperInfo[]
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
      local ra, rb = OptimalOrder[a.name], OptimalOrder[b.name]
      if not ra and not rb then return a.alphabeticName < b.alphabeticName end
      if not ra then return false end
      if not rb then return true end
      return ra < rb
    end)
  end
end

function ListUI:populateHelperList()
  if not self.list then return end

  self._populating = true
  local ok, err = pcall(self._populate, self)
  self._populating = false
  if not ok then log("[ui-list] the list could not be filled: " .. tostring(err)) end
end

---@private
function ListUI:_populate()
  local helpers = self.helpers[self._categoryFilter] or {}

  local res = filterHelpers(helpers, self._searchQuery, self._filterIdx, self._hideMini)
  sortHelpers(res, self._sortIdx)
  self._res = res

  self.list:Clear()
  for i, h in ipairs(res) do
    self.list:Add("<col=" .. vectorToString(Style.Col[h.state]) .. ">" .. h.name .. "</col>", i)
  end
  local park = #res + 1
  self.list:Add("", park)
  self.list:SetEntrySelected(park - 1, true, false)
  self.list:SetEntryVisible(park - 1, false)

  self:updateCount(#helpers, #res)
end

function ListUI:updateCount(total, curr)
  local txt = formatStr("{} / {}", curr, total)
  self.count.content = txt
  local w = utils.CalcTextWidth(Layout.accentCfg.font, txt)
  self.count:SetWidth(w)
  self.count:SetX(-MARGIN_X - w, 1)
end

return ListUI
