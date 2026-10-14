--- List is the quest list window
local Filter = require("src/ui/filter")
local Layout = require("src/ui/layout")
local OptimalOrder = require("src/data/optimalorder")
local Style = require("src/ui/style")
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
local SortOption = { "az", "za", "status", "optimal" }
local SortLabel = { az = "A-Z", za = "Z-A", status = "Status", optimal = "Optimal" }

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
  local function makeDropdown(x, xAnchor, width, options, selected, onPick)
    local entries = {}
    for i, label in ipairs(options) do
      entries[i] = { label = label, id = i }
    end
    self.controls[#self.controls + 1] = prettyui.ComboBox.new(self.root, {
      x = x,
      y = self._currY,
      xAnchor = xAnchor,
      width = width,
      height = Layout.ddHeight,
      entryHeight = Layout.ddHeight - 2,
      maxVisibleEntries = #options,
      entries = entries,
      selectedID = selected,
      onChange = function(_, entryID, _, eventType)
        if eventType == ui.SelectionChangeEvent.SELECTED and options[entryID] then onPick(entryID) end
      end,
    })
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
    PersistentDB:SetInt("ui-list-sort", i)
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

function ListUI:destroy()
  for _, control in ipairs(self.controls or {}) do
    control:Destroy()
  end
  self.controls = {}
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
