local Filter = require("src/ui-new/filter")
local Layout = require("src/ui-new/layout")
local Types = require("src/types")

local MARGIN_X = 14
local MARGIN_Y = 5
local HEADER_OFFSET = 2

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
local SortOption = { "az", "za", "status" }
local SortLabel = { az = "A-Z", za = "Z-A", status = "Status" }

---ListUI is the UI containing the list of quests
---@class ListUI
---@field root ui.GroupBox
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
local ListUI = {}

---@param root ui.GroupBox
---@param helpers table<string, HelperInfo[]>
---@param onSelectHelper fun(type: string, name: string)
function ListUI:init(root, helpers, onSelectHelper)
  self.root = root
  self.helpers = helpers
  self.title = "Quest Helper"
  self.onSelectHelper = onSelectHelper

  self._searchQuery = ""
  self._categoryFilter = PersistentDB:GetString("ui-categoryfilter") or "quest"
  self._sortIdx = PersistentDB:GetInt("ui-list-sort") or 1
  self._filterIdx = PersistentDB:GetInt("ui-list-filter") or 1
  self._hideMini = PersistentDB:GetBool("ui-list-hidemini") or false
  self._currY = 0

  self:initHeader()
  self:initSearch()
  self:initList()
  self:initCount()

  self:populateHelperList()
end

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
  local search = ui.InputField.new(self.root)
  search:SetSize(-MARGIN_X, 24, 1.0)
  search:SetPos(MARGIN_X / 2, self._currY)
  search.stylesheetID = id.StyleSheet.INPUT_DEFAULT
  search:Setup(ui.TextContentVisibilityMode.VISIBLE, ui.InputFieldFilterMode.NONE, 40)
  search.clickthrough = false
  search.caretColour = Layout.goldAccent
  search.emptyText = "Search..."
  search:Subscribe(ui.Hook.ONCONTENTCHANGED, function(_, _, new)
    if new ~= "" then
      self._searchQuery = new
      self:populateHelperList()
    end
  end)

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
  local function makeDropdown(x, xAlign, width, options, selected, onPick)
    local dd = ui.List.new(self.root)
    dd:SetSize(width, Layout.ddHeight)
    dd:SetPos(x, self._currY, xAlign)
    dd.stylesheetID = id.StyleSheet.DROPDOWN_DEFAULT
    dd.dropdownMaxVisibleEntries = #options
    dd.entryHeight = Layout.ddHeight - 2
    for i, label in ipairs(options) do
      dd:Add(label, i - 1)
    end
    dd:SetEntrySelected(selected - 1, true, false)
    dd:Subscribe(ui.Hook.ONSELECTIONCHANGED, function(_, entryID, evt)
      local deselected = (evt == ui.SelectionChangeEvent.DESELECTED)
      local idx = (entryID + 1)
      if not deselected and idx and options[idx] then onPick(idx) end
    end)
  end

  local filterOpts, orderOpts = {}, {}
  for _, f in ipairs(FilterOption) do
    filterOpts[#filterOpts + 1] = "Filter: " .. FilterLabel[f]
  end
  for _, o in ipairs(SortOption) do
    orderOpts[#orderOpts + 1] = "Sort: " .. SortLabel[o]
  end

  local dropdownWidth = (self.root.width - MARGIN_X * 2) / 2 - MARGIN_X

  makeDropdown(MARGIN_X / 2, nil, dropdownWidth, filterOpts, self._filterIdx, function(i)
    self._filterIdx = i
    PersistentDB:SetInt("ui-list-filter", i)
    self:populateHelperList()
  end)

  makeDropdown(-MARGIN_X / 2 - dropdownWidth, 1, dropdownWidth, orderOpts, self._sortIdx, function(i)
    self._sortIdx = i
    PersistentDB:SetInt("ui-list-order", i)
    self:populateHelperList()
  end)
  self._currY = self._currY + Layout.ddHeight + MARGIN_Y

  local list = ui.List.new(self.root)
  list:SetSize(-MARGIN_X, -Layout.txtHeight - MARGIN_Y - self._currY, 1, 1)
  list:SetPos(MARGIN_X / 2, self._currY)
  list.stylesheetID = id.StyleSheet.DROPDOWN_DEFAULT
  list.maxSelected = 1
  list.dropdownMaxVisibleEntries = 0
  self.list = list
end

---@param helpers HelperInfo[]
---@param query string
---@param filterIdx integer
---@param hideMini boolean
local function filterHelpers(helpers, query, filterIdx, hideMini)
  local filter = FilterOption[filterIdx]
  helpers = Filter["byStatus"](helpers, filter)

  --TODO: add hide miniquest (perhaps also locked) to UI
  helpers = Filter["byMiniquest"](helpers, hideMini)

  -- query filter
  helpers = Filter["byName"](helpers, query)

  return helpers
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
  end
end

function ListUI:populateHelperList()
  if not self.list then return end

  local helpers = self.helpers[self._categoryFilter] or {}

  local res = filterHelpers(helpers, self._searchQuery, self._filterIdx, self._hideMini)
  sortHelpers(res, self._sortIdx)

  self.list:Clear()
  for i, h in ipairs(res) do
    self.list:Add("<col=" .. (Layout.StateColour[h.state] or "FFFFFF") .. ">" .. h.name .. "</col>", i)
  end

  self.list:Subscribe(ui.Hook.ONSELECTIONCHANGED, function(_, id, e)
    if e == ui.SelectionChangeEvent.DESELECTED then return end
    local helper = (res)[id]
    if not helper then
      log("[ui-list] no helper found with idx " .. id)
      return
    end

    self.onSelectHelper(self._categoryFilter, helper.name)
  end)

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
