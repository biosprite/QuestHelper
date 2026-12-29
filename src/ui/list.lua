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

local MARGIN_X = 14
local MARGIN_Y = 5
local DROPDOWN_CHROME_W = 40 -- the width a dropdown's side margins and arrow take from its label
local FILTER_ICON_SIZE = 16
local FILTER_GAP = 8
local FILTER_CHECK_BOX_SIZE = 14
local FILTER_CHECK_LABEL_X = 20
local FILTER_MENU_PAD_X = 8
local FILTER_MENU_PAD_Y = 6
local FILTER_MENU_GAP = 6
local FILTER_MENU_MIN_W = 132
local FILTER_MENU_BG = 0x221F1BF2
local FILTER_MENU_BORDER = 0x716B61FF
local FILTER_BACKDROP_HOOK = "questhelper:list-filter-backdrop"
local FILTER_MENU_HOOK = "questhelper:list-filter-menu"
local FILTERS_DB_KEY = "ui-list-filters"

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

---@type {key: string, label: string}[]
local FILTER_CHECKS = {
  { key = "locked", label = "Show Locked" },
  { key = "completed", label = "Show Completed" },
  { key = "inProgress", label = "Show Active" },
  { key = "notStarted", label = "Show Not Started" },
  { key = "quests", label = "Show Quests" },
  { key = "miniquests", label = "Show Miniquests" },
  { key = "seasonal", label = "Show Seasonal" },
  { key = "members", label = "Show Members" },
  { key = "free", label = "Show Free-to-Play" },
}

---@type {key: string, label: string}[]
local QUEST_SECTIONS = {
  { key = "seasonal", label = "SEASONAL" },
  { key = "free", label = "FREE" },
  { key = "members", label = "MEMBERS" },
  { key = "miniquests", label = "MINIQUESTS" },
}
local SECTION_INDENT = 8
local SECTION_HEADER_COL = Vector4.new(0.92, 0.84, 0.64, 1.0)

---@enum SortOption
local SortOption = { "az", "za", "status", "optimal" }
local SortLabel = { az = "A-Z", za = "Z-A", status = "Status", optimal = "Optimal" }
---@type string[]
local SORT_LABELS = {}
for i, o in ipairs(SortOption) do
  SORT_LABELS[i] = SortLabel[o]
end

---ListUI is the UI containing the list of quests
---@class ListUI
---@field root ui.Layer
---@field list QuestRows?
---@field count ui.Text?
---@field helpers table<string, HelperInfo[]>
---@field onSelectHelper fun(name: string, type: string)
---
---@field private _sortIdx integer
---@field private _filters table<string, boolean>
---@field private _categoryFilter string
---@field private _searchQuery string?
---@field private _currY integer Used while building the layer
---@field private _sortY integer?
---@field private _sortCombo table? prettyui.ComboBox
---@field private _sortShown string?
---@field private _dropdownRoom number?
---@field private _filterBtn table? prettyui.SimpleButton
---@field private _filterMenu ui.Layer?
---@field private _filterChecks table? prettyui.CheckboxButton
---@field private _filterBackdrop ui.Layer?
---@field private _filterMenuOpen boolean?
---@field private _filterMenuW number?
---@field private _filterMenuH number?
---@field private _filterContext table?
---@field private _overlayParent ui.Layer?
---@field private _ownerWindow table?
---@field private _series Series[]
---@field private _rows (HelperInfo|QuestGroup|QuestPart)[] sorted, before series open
---@field private _isOpen table<string, boolean> by series name
---@field private _res (HelperInfo|QuestGroup|QuestPart|false)[]? what each shown row is
---@field private _savedScroll number? where the list was scrolled to when it was destroyed
local ListUI = {}

---@param root ui.Layer
---@param helpers table<string, HelperInfo[]>
---@param onSelectHelper fun(type: string, name: string)
---@param query string?
function ListUI:init(root, helpers, onSelectHelper, query)
  self.root = root
  self.helpers = helpers
  self.onSelectHelper = onSelectHelper
  self.controls = {}
  self._dropdownRoom = nil

  self._searchQuery = query or ""
  self._categoryFilter = PersistentDB:GetString("ui-categoryfilter") or "quest"
  self._sortIdx = PersistentDB:GetInt("ui-list-sort") or 1
  if not SortOption[self._sortIdx] then self._sortIdx = 1 end
  self._filters = self:_loadFilters()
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

---@return integer
local function sortDropdownHeight() return math.max(Layout.ddHeight, Layout.txtHeight + 4) end

function ListUI:initSearch()
  local height = sortDropdownHeight()
  self.controls[#self.controls + 1] = prettyui.TextField.new(self.root, {
    x = MARGIN_X / 2,
    y = self._currY,
    width = -MARGIN_X,
    widthAnchor = 1.0,
    height = height,
    font = Layout.detailCfg.font,
    text = self._searchQuery,
    maxLength = 40,
    placeholder = "Search...",
    onChange = function(_, _, new)
      -- Fires on every edit (and on submit); update on empty too so clearing resets the list.
      self._searchQuery = new or ""
      self:populateHelperList(true)
    end,
  })

  self._currY = self._currY + height + MARGIN_Y
end

function ListUI:initCount()
  local c = ui.Text.new(self.root)
  c:SetConfig(Layout.accentCfg)
  c:SetPos(0, -Layout.txtHeight, 0.25, 1)
  c:SetSize(0, Layout.txtHeight, 0.75)
  self.count = c
end

---@param context table?
---@return table?
local function findOwnerWindow(context)
  while context do
    if context.ownerWindow then return context.ownerWindow end
    context = context.parentContext
  end
  return nil
end

---@private
---@return table<string, boolean>
function ListUI:_loadFilters()
  local saved = PersistentDB:GetStructuredData(FILTERS_DB_KEY)
  local filters = {}
  local hasSaved = type(saved) == "table"
  for _, item in ipairs(FILTER_CHECKS) do
    if hasSaved and type(saved[item.key]) == "boolean" then
      filters[item.key] = saved[item.key]
    else
      filters[item.key] = true
    end
  end
  return filters
end

---@private
---@return integer
function ListUI:_hiddenFilterCount()
  local hidden = 0
  for _, item in ipairs(FILTER_CHECKS) do
    if not self._filters[item.key] then hidden = hidden + 1 end
  end
  return hidden
end

---@private
---@param hidden integer?
---@return string
function ListUI:_filterTooltip(hidden)
  hidden = hidden or self:_hiddenFilterCount()
  if hidden == 0 then return "Filter quests" end
  return formatStr("Filter quests ({} active)", hidden)
end

---@private
function ListUI:_updateFilterButton()
  local hidden = self:_hiddenFilterCount()
  if self._filterBtn then
    self._filterBtn:SetTooltip(self:_filterTooltip(hidden))
    self._filterBtn:SetActive(hidden > 0)
  end
end

---@return integer
local function sortTrim() return MARGIN_X + sortDropdownHeight() + FILTER_GAP end

---@private
function ListUI:_layoutFilterMenu()
  local menuW, menuH = self._filterMenuW, self._filterMenuH
  if not (self._filterMenu and menuW and menuH and self._filterBtn and self._filterBtn.root) then return end
  local x, y = self._filterBtn.root.x or 0, self._filterBtn.root.y or 0
  if self._filterContext and self._filterContext.active then
    x, y = self._filterContext.position(self._filterBtn.root)
  end

  local parentW = self._overlayParent and (self._overlayParent.width or 0) or 0
  local parentH = self._overlayParent and (self._overlayParent.height or 0) or 0
  local btnSize = sortDropdownHeight()

  local menuY = y + btnSize + FILTER_MENU_GAP
  if parentH > 0 and menuY + menuH > parentH then
    local aboveY = y - menuH - FILTER_MENU_GAP
    menuY = aboveY >= 0 and aboveY or math.max(0, parentH - menuH)
  elseif menuY < 0 then
    menuY = 0
  end
  local menuX = x
  if parentW > 0 then menuX = math.max(0, math.min(menuX, math.max(0, parentW - menuW))) end
  self._filterMenu:SetPos(menuX, menuY)
end

---@private
function ListUI:_raiseFilterMenu()
  if not (self._filterMenuOpen and self._filterBackdrop and self._filterMenu) then return end
  self._filterBackdrop:MoveToFront()
  self._filterMenu:MoveToFront()
end

local function swallowEvent() return false end

function ListUI:openFilterMenu()
  if not (self._filterMenu and self._filterBackdrop) then return end
  if self._sortCombo and self._sortCombo.open and type(self._sortCombo._Close) == "function" then self._sortCombo:_Close() end
  self._filterMenuOpen = true
  if self._filterBtn and self._filterBtn.tooltip then self._filterBtn.tooltip:Hide() end
  self:_layoutFilterMenu()
  self._filterBackdrop.hidden = false
  self._filterMenu.hidden = false
  self:_raiseFilterMenu()
end

function ListUI:closeFilterMenu()
  self._filterMenuOpen = false
  if self._filterBackdrop then self._filterBackdrop.hidden = true end
  if self._filterMenu then self._filterMenu.hidden = true end
end

function ListUI:toggleFilterMenu()
  if self._filterMenuOpen then
    self:closeFilterMenu()
  else
    self:openFilterMenu()
  end
end

---@param parent ui.Layer
---@param x number
---@param y number
---@param width number
---@param height number
---@param widthAnchor number?
---@param xAnchor number?
local function menuBorderEdge(parent, x, y, width, height, widthAnchor, xAnchor)
  local edge = ui.Rectangle.new(parent)
  edge:SetPos(x, y, xAnchor or 0, 0)
  edge:SetSize(width, height, widthAnchor or 0, 0)
  edge.fill = true
  edge.rgba = FILTER_MENU_BORDER
  edge.clickthrough = true
end

---@private
---@param y number
function ListUI:initFilterControl(y)
  self._filterMenuOpen = false
  local btnSize = sortDropdownHeight()
  local filterSprite = prettyui.Sprites.SPRITE_BUTTONS.FILTER
  self._filterBtn = prettyui.SimpleButton.new(self.root, filterSprite.neutral, function() self:toggleFilterMenu() end, {
    x = MARGIN_X / 2,
    y = y,
    size = btnSize,
    iconSize = FILTER_ICON_SIZE,
    active = self:_hiddenFilterCount() > 0,
    tooltip = self:_filterTooltip(),
  })

  local context = prettyui.Tooltip.getContext(self.root)
  local overlayParent = (context and context.parent) or self.root
  local ownerWindow = findOwnerWindow(context)
  self._filterContext = context
  self._overlayParent = overlayParent
  self._ownerWindow = ownerWindow

  -- Transparent dismiss backdrop over the overlay parent; registered alongside the menu below
  -- so hiding or destroying the window can never leave the click-catcher active.
  local backdrop = ui.Layer.new(overlayParent)
  backdrop:SetPos(0, 0)
  backdrop:SetSize(0, 0, 1, 1)
  backdrop.clickthrough = false
  backdrop.hidden = true
  backdrop:Subscribe(ui.Hook.ONCLICK, FILTER_BACKDROP_HOOK, function()
    self:closeFilterMenu()
    return false
  end)
  backdrop:Subscribe(ui.Hook.ONSCROLLWHEEL, FILTER_BACKDROP_HOOK, function()
    self:closeFilterMenu()
    return false
  end)
  self._filterBackdrop = backdrop

  local filterFont = Layout.detailCfg.font
  local rowH = math.max(20, Layout.txtHeight + 4)
  local choices, maxW = {}, 0
  for i, item in ipairs(FILTER_CHECKS) do
    choices[i] = { text = item.label, value = item.key, selected = self._filters[item.key] == true }
    maxW = math.max(maxW, utils.CalcTextWidth(filterFont, item.label))
  end
  local innerW = math.max(FILTER_MENU_MIN_W - FILTER_MENU_PAD_X * 2, FILTER_CHECK_LABEL_X + math.ceil(maxW) + 6)
  local menuW = innerW + FILTER_MENU_PAD_X * 2
  local menuH = #FILTER_CHECKS * rowH + FILTER_MENU_PAD_Y * 2
  self._filterMenuW = menuW
  self._filterMenuH = menuH

  local menu = ui.Layer.new(overlayParent)
  menu:SetSize(menuW, menuH)
  menu.clickthrough = false
  menu.hidden = true
  menu:Subscribe(ui.Hook.ONCLICK, FILTER_MENU_HOOK, swallowEvent)
  menu:Subscribe(ui.Hook.ONSCROLLWHEEL, FILTER_MENU_HOOK, swallowEvent)
  self._filterMenu = menu

  local bg = ui.Rectangle.new(menu)
  bg:SetSize(0, 0, 1, 1)
  bg.fill = true
  bg.rgba = FILTER_MENU_BG
  bg.clickthrough = true

  menuBorderEdge(menu, 0, 0, 0, 1, 1)
  menuBorderEdge(menu, 0, menuH - 1, 0, 1, 1)
  menuBorderEdge(menu, 0, 0, 1, menuH)
  menuBorderEdge(menu, -1, 0, 1, menuH, 0, 1)

  self._filterChecks = prettyui.CheckboxButton.new(menu, choices, {
    x = FILTER_MENU_PAD_X,
    y = FILTER_MENU_PAD_Y,
    width = innerW,
    onChange = function(_, _, changedValue, selected)
      if not changedValue then return end
      self._filters[changedValue] = selected == true
      PersistentDB:SetStructuredData(FILTERS_DB_KEY, self._filters)
      self:_updateFilterButton()
      self:populateHelperList(true)
    end,
  })
  if self._filterChecks.items then
    self._filterChecks.root:SetSize(innerW, #FILTER_CHECKS * rowH)
    local boxY = math.floor((rowH - FILTER_CHECK_BOX_SIZE) / 2)
    for i, item in ipairs(self._filterChecks.items) do
      if item.row then
        item.row:SetPos(0, (i - 1) * rowH)
        item.row:SetSize(0, rowH, 1)
      end
      if item.box then item.box:SetPos(0, boxY) end
      if item.label then
        item.label.font = filterFont
        item.label:SetPos(FILTER_CHECK_LABEL_X, 0)
        item.label:SetSize(-FILTER_CHECK_LABEL_X, 0, 1, 1)
      end
    end
  end

  if ownerWindow and type(ownerWindow._RegisterOverlay) == "function" then
    local function isOverlayVisible() return self._filterMenuOpen == true and self.root ~= nil and not self.root.hidden end
    ownerWindow:_RegisterOverlay(self._filterBackdrop, isOverlayVisible, function() end)
    ownerWindow:_RegisterOverlay(self._filterMenu, isOverlayVisible, function()
      if not self._filterMenuOpen then return end
      self:_layoutFilterMenu()
      self:_raiseFilterMenu()
    end)
  end
end

function ListUI:initList()
  self:initFilterControl(self._currY)
  self._sortY = self._currY
  self._sortShown = nil
  self:relayout()
  -- a little more room before the list
  self._currY = self._currY + sortDropdownHeight() + MARGIN_Y * 2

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
  if not entry then return end
  if entry.parts then
    -- toggle in place, keeps the scroll
    local isOpen = not self._isOpen[entry.name]
    self._isOpen[entry.name], open[entry.name] = isOpen, isOpen
    self:_draw(true)
    return
  end
  self.onSelectHelper(self._categoryFilter, entry.name)
end

---@param font integer
---@param prefix string
---@param labels string[]
---@param room number
---@return string[] labels the prefixed labels if they all fit, else the bare ones cut short to fit
local function fitLabels(font, prefix, labels, room)
  local fits = true
  for _, label in ipairs(labels) do
    if utils.CalcTextWidth(font, prefix .. label) > room then
      fits = false
      break
    end
  end
  local out = {}
  for i, label in ipairs(labels) do
    out[i] = fits and prefix .. label or TextLayout.truncate(font, label, room)
  end
  return out
end

---@private
---@param labels string[]
---@return table combo prettyui.ComboBox
function ListUI:newSortDropdown(labels)
  local height = sortDropdownHeight()
  return prettyui.ComboBox.new(self.root, {
    x = MARGIN_X / 2 + height + FILTER_GAP,
    y = self._sortY,
    width = -sortTrim(),
    widthAnchor = 1,
    height = height,
    entryHeight = height - 2,
    maxVisibleEntries = #labels,
    entries = labels,
    selectedID = self._sortIdx,
    font = Layout.detailCfg.font,
    tooltip = "Sort quests",
    onChange = function(_, entryID, _, eventType)
      if eventType ~= ui.SelectionChangeEvent.SELECTED or not labels[entryID] then return end
      self._sortIdx = entryID
      PersistentDB:SetInt("ui-list-sort", entryID)
      self:populateHelperList(true)
    end,
  })
end

function ListUI:relayout()
  if not self.root then return end
  if self.list then self.list:refresh() end
  local room = self.root.width - sortTrim() - DROPDOWN_CHROME_W
  if room ~= self._dropdownRoom then
    local labels = fitLabels(Layout.detailCfg.font, "Sort: ", SORT_LABELS, room)
    local shown = table.concat(labels, "\n")
    if shown ~= self._sortShown then
      self._sortShown = shown
      -- A dropdown already on screen does not redraw when its entries change, so replace it.
      if self._sortCombo then self._sortCombo:Destroy() end
      self._sortCombo = self:newSortDropdown(labels)
    end
    self._dropdownRoom = room
  end
  if self._filterMenuOpen then
    self:_layoutFilterMenu()
    self:_raiseFilterMenu()
  end
end

function ListUI:destroy()
  self:closeFilterMenu()
  if self._ownerWindow and type(self._ownerWindow._UnregisterOverlay) == "function" then
    if self._filterBackdrop then self._ownerWindow:_UnregisterOverlay(self._filterBackdrop) end
    if self._filterMenu then self._ownerWindow:_UnregisterOverlay(self._filterMenu) end
  end
  if self._filterBtn then
    self._filterBtn:Destroy()
    self._filterBtn = nil
  end
  if self._filterBackdrop then
    self._filterBackdrop:Destroy()
    self._filterBackdrop = nil
  end
  if self._filterChecks then
    self._filterChecks:Destroy()
    self._filterChecks = nil
  end
  if self._filterMenu then
    self._filterMenu:Destroy()
    self._filterMenu = nil
  end
  self._filterContext, self._overlayParent, self._ownerWindow = nil, nil, nil
  self._filterMenuW, self._filterMenuH = nil, nil
  for _, control in ipairs(self.controls or {}) do
    control:Destroy()
  end
  if self._sortCombo then
    self._sortCombo:Destroy()
    self._sortCombo = nil
  end
  self._sortShown, self._sortY, self._dropdownRoom = nil, nil, nil
  if self.list then
    self._savedScroll = self.list.view.scrollY
    self.list:destroy()
  end
  self.controls = {}
  self.root, self.list, self.count, self._res = nil, nil, nil, nil
end

---@param helpers HelperInfo[]
---@param query string
---@param filters table<string, boolean>
local function filterHelpers(helpers, query, filters)
  helpers = Filter.byFilters(helpers, filters)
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
  if self._filterMenuOpen then self:_raiseFilterMenu() end
end

---@private
---@param fromTop boolean?
function ListUI:_populate(fromTop)
  local helpers = self.helpers[self._categoryFilter] or {}
  local query = self._searchQuery or ""

  local function pick(list, seriesName)
    -- searching a series' name keeps all its parts
    local q = seriesName and seriesName:lower():find(query:lower(), 1, true) and "" or query
    return filterHelpers(list, q, self._filters)
  end
  -- optimal order lists parts one by one
  local flat = SortOption[self._sortIdx] == "optimal"
  local rows, shown = QuestGroups.rows(helpers, self._series, OptimalOrder, pick, flat)
  sortHelpers(rows, self._sortIdx)

  self._rows, self._isOpen = rows, {}
  for _, row in ipairs(rows) do
    if row.parts then self._isOpen[row.name] = open[row.name] or query ~= "" end
  end
  local total = 0
  for _, h in ipairs(helpers) do
    if not h.hidden then total = total + 1 end
  end
  self:_draw(not fromTop)
  self:updateCount(total, shown)
end

---@param row HelperInfo|QuestGroup|QuestPart
---@return string
local function questSectionKey(row)
  if row.seasonal then return "seasonal" end
  if row.miniquest then return "miniquests" end
  if row.members then return "members" end
  return "free"
end

---Shows the rows, grouped under quest type headers (except in optimal order)
---@private
---@param keepScroll boolean
function ListUI:_draw(keepScroll)
  local res, shown = {}, {}
  local function add(entry, text, indent)
    res[#res + 1] = entry
    shown[#shown + 1] = { text = text, colour = Style.Col[entry.state], indent = indent }
  end
  local function addRow(row, indent)
    if row.parts then
      local g = row --[[@as QuestGroup]]
      local isOpen = self._isOpen[g.name]
      add(g, groupLabel(g, isOpen), indent)
      if isOpen then
        for _, p in ipairs(g.parts) do
          add(p, (p == g.next and "    > " or "      ") .. p.name, indent)
        end
      end
    else
      add(row, row.label or row.name, indent)
    end
  end

  if SortOption[self._sortIdx] == "optimal" then
    for _, row in ipairs(self._rows) do
      addRow(row)
    end
  else
    local buckets = {}
    for _, row in ipairs(self._rows) do
      local key = questSectionKey(row)
      local list = buckets[key]
      if not list then
        list = {}
        buckets[key] = list
      end
      list[#list + 1] = row
    end
    local firstSection = true
    for _, section in ipairs(QUEST_SECTIONS) do
      local list = buckets[section.key]
      if list and #list > 0 then
        if not firstSection then
          res[#res + 1] = false
          shown[#shown + 1] = { text = "", colour = Layout.goldAccent, spacer = true }
        end
        firstSection = false
        res[#res + 1] = false
        shown[#shown + 1] = { text = section.label, colour = SECTION_HEADER_COL, header = true }
        for _, row in ipairs(list) do
          addRow(row, SECTION_INDENT)
        end
      end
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
