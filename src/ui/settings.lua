local Layout = require("src/ui/layout")
local Settings = require("src/core/settings")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")
local Util = require("src/ui/util")

-- Persist which tab we were on
local PAGE_KEY = "ui-settings-page"
local GEAR_TAB = "gear"
local WELCOME_TAB = "welcome"
local lastTab ---@type string?

local PAD_X = 10
local COL_GAP = 10
local TAB_GAP = 4
local BUTTON_PAD_X = 18
local DROPDOWN_CHROME_W = 38
local SCROLL_HOOK = "questhelper:settings-scroll"

local TABS = {
  { id = "general", label = "General", groups = { "windows", "ui", "behaviour" }, presets = true },
  { id = "hints", label = "Hints", groups = { "hints" } },
  { id = "style", label = "Style", groups = { "highlights", "colours" } },
  { id = GEAR_TAB, label = "Gear" },
}

local PRESET_SHORT = {
  full = "Full",
  medium = "Medium",
  minimum = "Min",
}

local COL_LABEL = Vector4.new(231 / 255, 215 / 255, 176 / 255, 1)
local COL_HEADING = Vector4.new(0.96, 0.82, 0.46, 1)
local COL_MUTED = Vector4.new(0.72, 0.76, 0.80, 1)
local COL_TAB_BG = Vector4.new(1, 1, 1, 0.1)
local COL_TAB_HOVER = Vector4.new(1, 1, 1, 0.2)
local COL_TAB_TEXT = Vector4.new(0.76, 0.80, 0.84, 1)
local COL_CARD_BG = Vector4.new(1, 1, 1, 0.1)

local groupsById = {}
for _, group in ipairs(Settings.groups) do
  groupsById[group.id] = group
end

---@param id string?
---@return table?
local function findTab(id)
  for _, tab in ipairs(TABS) do
    if tab.id == id then return tab end
  end
  return nil
end

---@return string
local function savedTab()
  local page = lastTab
  if not page then
    local saved = PersistentDB:GetStructuredData(PAGE_KEY)
    page = type(saved) == "table" and type(saved.page) == "string" and saved.page or nil
  end
  if page and findTab(page) then return page end
  return TABS[1].id
end

---@param tabId string
local function rememberTab(tabId)
  if tabId == WELCOME_TAB then return end
  lastTab = tabId
  PersistentDB:SetStructuredData(PAGE_KEY, { page = tabId })
end

---@param entry table
---@return "colour"|"choices"|"integer"|"checkbox"
local function entryKind(entry)
  if entry.colour then return "colour" end
  if entry.choices then return "choices" end
  if entry.integer then return "integer" end
  return "checkbox"
end

---@param font integer
---@param text string
---@return number
local function textWidth(font, text) return math.ceil(utils.CalcTextWidth(font, text)) end

---@param font integer
---@param entry table
---@return number
local function choicesMinWidth(font, entry)
  local maxW = 0
  for _, choice in ipairs(entry.choices) do
    maxW = math.max(maxW, textWidth(font, choice[2]))
  end
  return maxW + DROPDOWN_CHROME_W
end

---@param parent ui.ComponentCollection
---@param x number
---@param y number
---@param width number
---@param colour Vector4?
local function drawDivider(parent, x, y, width, colour)
  local line = ui.Rectangle.new(parent)
  line:SetPos(x, y)
  line:SetSize(math.max(1, width), 1)
  line.fill = true
  line.colour = colour or Style.Col.divider
  line.clickthrough = true
end

---@param parent ui.ComponentCollection
---@param text string
---@param x number
---@param y number
---@param width number
---@param height number
---@param onPress fun()
---@return ui.Button
local function makeButton(parent, text, x, y, width, height, onPress)
  local button = ui.Button.new(parent)
  button:SetPos(x, y)
  button:SetSize(width, height)
  button.stylesheetID = id.StyleSheet.BUTTON_DEFAULT
  button.label = text
  button.text:SetConfig(Layout.detailCfg)
  button.text.alignHorizontal = ui.AlignMode.CENTRE
  button:Subscribe(ui.Hook.ONBUTTONPRESSED, onPress)
  return button
end

---@class SettingsUI
---@field root ui.Layer
---@field onBack fun()?
---@field popupParent ui.Layer?
---@field onShowWindow fun(which: string)?
---@field tab string
---@field controls table
---@field colourPickers table
---@field onAssistance fun(lvl: string)?
---@field private _openCombo table?
---@field private _comboBackdrop ui.Layer?
---@field private _comboBackdropParent ui.ComponentCollection?
---@field private _confirmResetAll boolean?
---@field private _preserveScroll boolean?
---@field private _renderedPreset string?
---@field private _onScrollWheel fun(_: any, delta: number): boolean
local SettingsUI = {}
SettingsUI.__index = SettingsUI

---@param root ui.Layer
---@param onBack fun()?
---@param popupParent ui.Layer?
---@param onShowWindow fun(which: string)?
---@param onAssistance fun(level: string)?
---@return SettingsUI
function SettingsUI.new(root, onBack, popupParent, onShowWindow, onAssistance)
  local self = setmetatable({
    root = root,
    onBack = onBack,
    popupParent = popupParent,
    onShowWindow = onShowWindow,
    tab = Settings.needsAssistanceChoice() and WELCOME_TAB or savedTab(),
    onAssistance = onAssistance,
    controls = {},
    colourPickers = {},
    scrollClipControls = {},
  }, SettingsUI)
  self._onScrollWheel = function(_, delta)
    if not self.view then return true end
    self.view:ScrollBy(delta * self.view.scrollStep)
    return false
  end
  self:build()
  return self
end

---@param control table
local function closeControl(control)
  if type(control._Close) == "function" then
    control:_Close()
  elseif type(control.Close) == "function" then
    control:Close()
  end
end

---@param comp ui.Component?
---@return boolean
local function isComponentAlive(comp)
  if not comp then return false end
  local ifaceId = comp.interfaceID
  return ifaceId == nil or ui.Interfaces:GetInterface(ifaceId) ~= nil
end

---@return ui.Layer?
function SettingsUI:liveComboBackdrop()
  local backdrop = self._comboBackdrop
  if not backdrop then return nil end
  if not isComponentAlive(backdrop) then
    self._comboBackdrop = nil
    self._comboBackdropParent = nil
    return nil
  end
  return backdrop
end

---@return nil
function SettingsUI:hideComboBackdrop()
  local backdrop = self:liveComboBackdrop()
  if backdrop and not backdrop.hidden then backdrop.hidden = true end
end

---@return nil
function SettingsUI:destroyComboBackdrop()
  local backdrop = self:liveComboBackdrop()
  if backdrop then backdrop:Destroy() end
  self._comboBackdrop = nil
  self._comboBackdropParent = nil
end

---@param parent ui.ComponentCollection?
---@return ui.Layer?
function SettingsUI:ensureComboBackdrop(parent)
  if not parent then return nil end
  local existing = self:liveComboBackdrop()
  if existing and self._comboBackdropParent == parent then return existing end
  self:destroyComboBackdrop()
  local backdrop = ui.Layer.new(parent)
  backdrop:SetPos(0, 0)
  backdrop:SetSize(0, 0, 1, 1)
  backdrop.clickthrough = false
  backdrop.hidden = true
  backdrop:Subscribe(ui.Hook.ONCLICK, function()
    self:closeOpenCombo()
    return false
  end)
  backdrop:Subscribe(ui.Hook.ONSCROLLWHEEL, function()
    self:closeOpenCombo()
    return false
  end)
  self._comboBackdrop = backdrop
  self._comboBackdropParent = parent
  return backdrop
end

---@param skipHide boolean?
---@return nil
function SettingsUI:closeOpenCombo(skipHide)
  local combo = self._openCombo
  self._openCombo = nil
  if not skipHide then self:hideComboBackdrop() end
  if combo and combo.open and isComponentAlive(combo.dropdown and combo.dropdown.root) then combo:_Close() end
end

-- Hooks a few internal prettyui.ComboBox fields for click-outside dismissal and non-editable dropdowns.
-- Guarded against missing fields and can be removed if prettyui adds native support later.
---@param control table
function SettingsUI:attachComboDismiss(control)
  if type(control._Open) ~= "function" or type(control._Close) ~= "function" then return end
  if not (control.dropdown and control.dropdown.root) then return end
  -- Predefined option lists shouldn't focus the filter input or blank the selected label.
  if control.input and control.button then
    control.input.clickthrough = true
    control.button:SetPos(0, 0, 0, 0)
    control.button:SetSize(0, 0, 1, 1)
    control.button:MoveToFront()
  end
  local origOpen = control._Open
  local origClose = control._Close
  control._Open = function(cb, _)
    if self._openCombo and self._openCombo ~= cb then self:closeOpenCombo() end
    origOpen(cb, false)
    if cb.open then
      if type(cb._Filter) == "function" then cb:_Filter("") end
      self._openCombo = cb
      local backdrop = self:ensureComboBackdrop(cb.overlayParent)
      if backdrop then
        backdrop.hidden = false
        backdrop:MoveToFront()
      end
      cb.dropdown.root:MoveToFront()
    end
  end
  control._Close = function(cb)
    origClose(cb)
    if self._openCombo == cb then
      self._openCombo = nil
      self:hideComboBackdrop()
    end
  end
end

---@return nil
function SettingsUI:clear()
  self:closeOpenCombo(true)
  self:destroyComboBackdrop()
  for _, picker in ipairs(self.colourPickers) do
    picker:Close()
  end
  if self.gearPage then
    self.gearPage:Destroy()
    self.gearPage = nil
  end
  for _, control in ipairs(self.controls) do
    control:Destroy()
  end
  self.controls = {}
  self.colourPickers = {}
  self.scrollClipControls = {}
  if self.view then
    self.view:Destroy()
    self.view = nil
  end
  self.root:DeleteAll()
end

---@param comp any
function SettingsUI:bindScroll(comp)
  if not (comp and self.view) or comp.clickthrough then return end
  if type(comp.Subscribe) == "function" then comp:Subscribe(ui.Hook.ONSCROLLWHEEL, SCROLL_HOOK, self._onScrollWheel) end
end

---@return nil
function SettingsUI:onSettingChanged()
  if self._renderedPreset and Settings.assistanceLevel() ~= self._renderedPreset then
    self._preserveScroll = true
    self.rebuild = true
  end
end

---@param parent ui.ComponentCollection
---@param label string
---@param x number
---@param y number
---@param width number
---@param height number
---@param active boolean
---@param onClick fun()
---@param onHover fun(hovering: boolean)?
function SettingsUI:addTabPill(parent, label, x, y, width, height, active, onClick, onHover)
  local layer = ui.Layer.new(parent)
  layer:SetPos(x, y)
  layer:SetSize(width, height)
  layer.clickthrough = false

  local bg = ui.Rectangle.new(layer)
  bg:SetSize(width, height)
  bg.fill = true
  bg.colour = active and Style.StepPalette[Style.StepStatus.CURRENT].bg or COL_TAB_BG
  bg.clickthrough = true

  if active then
    local accent = ui.Rectangle.new(layer)
    accent:SetPos(0, height - 2)
    accent:SetSize(width, 2)
    accent.fill = true
    accent.colour = COL_HEADING
    accent.clickthrough = true
  end

  local text = ui.Text.new(layer)
  text:SetConfig(Layout.detailCfg)
  text:SetPos(3, 0)
  text:SetSize(math.max(1, width - 6), height - (active and 2 or 0))
  text.alignHorizontal = ui.AlignMode.CENTRE
  text.content = TextLayout.truncate(Layout.detailCfg.font, label, math.max(1, width - 6))
  text.colour = active and COL_HEADING or COL_TAB_TEXT
  text.maxLines = 1
  text.clickthrough = true

  if self.view and parent == self.view.content then self:bindScroll(layer) end

  if not active or onHover then
    layer:Subscribe(ui.Hook.ONMOUSEOVER, function()
      if not active then bg.colour = COL_TAB_HOVER end
      if onHover then onHover(true) end
    end)
    layer:Subscribe(ui.Hook.ONMOUSELEAVE, function()
      if not active then bg.colour = COL_TAB_BG end
      if onHover then onHover(false) end
    end)
  end

  if not active then layer:Subscribe(ui.Hook.ONCLICK, function()
    onClick()
    return false
  end) end
end

---@param width number
---@return number contentY
function SettingsUI:buildTopBar(width)
  local y = 6
  local font = Layout.detailCfg.font
  local barH = math.max(24, Layout.txtHeight + 8)
  local tabX = PAD_X
  local tabAreaW = width

  if self.onBack then
    local backSize = barH
    local back
    back = prettyui.SpriteButton.new(self.root, "BACK", function()
      if back.tooltip then back.tooltip:Hide() end
      self.finish = true
    end, { size = backSize, x = PAD_X, y = y, tooltip = "Back" })
    self.controls[#self.controls + 1] = back
    tabX = PAD_X + backSize + 6
    tabAreaW = math.max(1, width - backSize - 6)
  end

  local function selectTab(tabId)
    return function()
      self._confirmResetAll = false
      self.tab = tabId
      rememberTab(tabId)
      self.rebuild = true
    end
  end

  -- Measure proportional widths so all 4 tabs fit on a single row whenever possible.
  local labelWidths, totalMinW = {}, 0
  for i, tab in ipairs(TABS) do
    local w = textWidth(font, tab.label) + 12
    labelWidths[i] = w
    totalMinW = totalMinW + w
  end
  local singleRowMinW = totalMinW + (#TABS - 1) * TAB_GAP

  if tabAreaW >= singleRowMinW then
    local extra = tabAreaW - singleRowMinW
    local cx = tabX
    for i, tab in ipairs(TABS) do
      local share = math.floor(extra / (#TABS - i + 1))
      extra = extra - share
      local w = labelWidths[i] + share
      local active = self.tab == tab.id
      self:addTabPill(self.root, tab.label, cx, y, w, barH, active, selectTab(tab.id))
      cx = cx + w + TAB_GAP
    end
    y = y + barH + 5
  else
    -- Very narrow window or large font: fall back to a compact 2x2 grid.
    local cols = 2
    local rows = math.ceil(#TABS / cols)
    local gridX = PAD_X
    local gridW = width
    if self.onBack then y = y + barH + 4 end
    for i, tab in ipairs(TABS) do
      local row = (i - 1) // cols
      local col = (i - 1) % cols
      local x1 = gridX + math.floor(col * (gridW + TAB_GAP) / cols)
      local x2 = gridX + math.floor((col + 1) * (gridW + TAB_GAP) / cols) - TAB_GAP
      local tabW = math.max(1, x2 - x1)
      local tabY = y + row * (barH + TAB_GAP)
      local active = self.tab == tab.id
      self:addTabPill(self.root, tab.label, x1, tabY, tabW, barH, active, selectTab(tab.id))
    end
    y = y + rows * barH + (rows - 1) * TAB_GAP + 5
  end

  drawDivider(self.root, PAD_X, y, width)
  return y + 4
end

---@param title string
---@param y number
---@param contentWidth number
---@param lineH number
---@return number nextY
function SettingsUI:addSectionHeader(title, y, contentWidth, lineH)
  local h = TextLayout.drawWrapped(self.view.content, Layout.subHeaderTxtCfg, PAD_X, y, contentWidth, title, COL_HEADING, lineH)
  drawDivider(self.view.content, PAD_X, y + h + 2, contentWidth)
  return y + h + 8
end

---@param y number
---@param contentWidth number
---@param cfg ui.TextDataConfig
---@param lineH number
---@return number nextY
function SettingsUI:addPresetBar(y, contentWidth, cfg, lineH)
  local font = cfg.font
  local current = Settings.assistanceLevel()
  self._renderedPreset = current
  local pillH = math.max(24, Layout.txtHeight + 7)
  local labelText = "Preset:"
  local labelW = textWidth(font, labelText) + 8
  local inlinePills = contentWidth - labelW >= 150

  local pillX, pillY, pillAreaW
  if inlinePills then
    local label = ui.Text.new(self.view.content)
    label:SetConfig(cfg)
    label:SetPos(PAD_X, y)
    label:SetSize(labelW, pillH)
    label.content = labelText
    label.colour = COL_HEADING
    label.maxLines = 1
    label.clickthrough = true
    pillX, pillY, pillAreaW = PAD_X + labelW, y, contentWidth - labelW
  else
    local h = TextLayout.drawWrapped(self.view.content, cfg, PAD_X, y, contentWidth, "Assistance preset", COL_HEADING, lineH)
    pillX, pillY, pillAreaW = PAD_X, y + h + 4, contentWidth
  end

  local count = #Settings.assistanceLevels
  local activeDescription
  local maxLines = 1
  for _, level in ipairs(Settings.assistanceLevels) do
    if current == level.id then activeDescription = level.description end
    local lines = TextLayout.measureWrapped(font, level.description, contentWidth)
    maxLines = math.max(maxLines, lines)
  end

  local defaultSummary = activeDescription or "Customised - hover a preset to preview."
  local defaultLines = TextLayout.measureWrapped(font, defaultSummary, contentWidth)
  maxLines = math.max(maxLines, defaultLines)

  local summaryY = pillY + pillH + 6
  local summaryH = maxLines * lineH
  local summary = ui.Text.new(self.view.content)
  summary:SetConfig(cfg)
  summary:SetPos(PAD_X, summaryY)
  summary:SetSize(contentWidth, summaryH)
  summary.alignVertical = ui.AlignMode.TOPLEFT
  summary.maxLines = 0
  summary.content = defaultSummary
  summary.colour = COL_MUTED
  summary.clickthrough = true

  for i, level in ipairs(Settings.assistanceLevels) do
    local x1 = pillX + math.floor((i - 1) * (pillAreaW + TAB_GAP) / count)
    local x2 = pillX + math.floor(i * (pillAreaW + TAB_GAP) / count) - TAB_GAP
    local w = math.max(1, x2 - x1)
    local active = current == level.id
    local short = PRESET_SHORT[level.id] or level.name
    self:addTabPill(self.view.content, short, x1, pillY, w, pillH, active, function()
      self._confirmResetAll = false
      Settings.applyAssistanceLevel(level.id)
      self.pendingAssistance = level.id
      self.rebuild = true
    end, function(hovering)
      summary.content = hovering and level.description or defaultSummary
      summary.colour = hovering and COL_LABEL or COL_MUTED
    end)
  end

  return summaryY + summaryH + 6
end

---@param entry table
---@param x number
---@param y number
---@param width number
---@param cfg ui.TextDataConfig
---@param lineH number
---@return number height
function SettingsUI:addCheckbox(entry, x, y, width, cfg, lineH)
  local value = Settings.get(entry.key)
  local control = prettyui.CheckboxButton.new(self.view.content, {
    { text = entry.name, value = entry.key, selected = value },
  }, {
    x = x,
    y = y,
    width = width,
    onChange = function(_, _, key, checked)
      Settings.set(key, checked)
      self:onSettingChanged()
    end,
  })
  local lines = TextLayout.measureWrapped(cfg.font, entry.name, math.max(1, width - 22))
  local height = math.max(22, lines * lineH + 2)
  local item = control.items[1]
  item.label:SetConfig(cfg)
  item.label.maxLines = 0
  item.label.alignVertical = ui.AlignMode.TOPLEFT
  item.label:SetSize(-22, height, 1)
  item.row:SetSize(0, height, 1)
  control.root:SetSize(width, height)
  self:bindScroll(control.root)
  self:bindScroll(item.row)
  self:bindScroll(item.button)
  self.controls[#self.controls + 1] = control
  return height
end

---@param entry table
---@param x number
---@param y number
---@param width number
---@param cfg ui.TextDataConfig
---@param lineH number
---@return number height
function SettingsUI:addColour(entry, x, y, width, cfg, lineH)
  local value = Settings.get(entry.key)
  local swatchSize = math.max(22, Layout.txtHeight + 4)
  local control = prettyui.ColourPicker.new(self.view.content, {
    x = x,
    y = y,
    size = swatchSize,
    value = value,
    windowTitle = entry.name,
    windowParent = self.popupParent,
    windowWidth = 220,
    windowHeight = 300,
    windowX = self.popupParent and math.max(0, math.floor((self.popupParent.width - 220) / 2)),
    windowY = self.popupParent and math.max(0, math.floor((self.popupParent.height - 300) / 2)),
    onChange = function(_, colour) Settings.set(entry.key, colour) end,
  })
  self.colourPickers[#self.colourPickers + 1] = control
  self.controls[#self.controls + 1] = control
  self:bindScroll(control.root)
  self:bindScroll(control.button)
  self:bindScroll(type(control.button) == "table" and control.button.root or nil)
  local labelW = math.max(1, width - swatchSize - 7)
  local lines = TextLayout.measureWrapped(cfg.font, entry.name, labelW)
  local labelOffsetY = lines == 1 and math.max(0, math.floor((swatchSize - lineH) / 2)) or 1
  local labelH = TextLayout.drawWrapped(self.view.content, cfg, x + swatchSize + 7, y + labelOffsetY, labelW, entry.name, COL_LABEL, lineH)
  return math.max(swatchSize, labelOffsetY + labelH)
end

---@param entry table
---@param x number
---@param y number
---@param width number
---@param height number
---@param font integer
function SettingsUI:addComboBox(entry, x, y, width, height, font)
  local value = Settings.get(entry.key)
  local choices, selected = {}, 1
  for i, choice in ipairs(entry.choices) do
    choices[i] = { id = i, label = choice[2], order = i }
    if value == choice[1] then selected = i end
  end
  local control = prettyui.ComboBox.new(self.view.content, {
    x = x,
    y = y,
    width = width,
    height = height,
    entries = choices,
    font = font,
    selectedID = selected,
    onChange = function(_, index, _, isSelected)
      if isSelected ~= nil and isSelected ~= ui.SelectionChangeEvent.SELECTED then return end
      local choice = entry.choices[index]
      if choice then
        Settings.set(entry.key, choice[1])
        self:onSettingChanged()
      end
    end,
  })
  self:attachComboDismiss(control)
  self.controls[#self.controls + 1] = control
  self.scrollClipControls[#self.scrollClipControls + 1] = { control = control, y = y, height = height }
  self:bindScroll(control.root)
  self:bindScroll(control.shell)
  self:bindScroll(control.button)
end

---@param entry table
---@param x number
---@param y number
---@param width number
---@param comboH number
---@param cfg ui.TextDataConfig
---@param lineH number
---@return number height
function SettingsUI:addChoicesInline(entry, x, y, width, comboH, cfg, lineH)
  local minComboW = choicesMinWidth(cfg.font, entry)
  local comboW = math.max(minComboW, math.min(140, math.floor(width * 0.48)))
  local labelW = width - comboW - 8

  if labelW >= 70 then
    local lines = TextLayout.measureWrapped(cfg.font, entry.name, labelW)
    local labelOffsetY = lines == 1 and math.max(0, math.floor((comboH - lineH) / 2)) or 1
    local labelH = TextLayout.drawWrapped(self.view.content, cfg, x, y + labelOffsetY, labelW, entry.name, COL_LABEL, lineH)
    self:addComboBox(entry, x + width - comboW, y, comboW, comboH, cfg.font)
    return math.max(comboH, labelOffsetY + labelH)
  end

  local labelH = TextLayout.drawWrapped(self.view.content, cfg, x, y, width, entry.name, COL_LABEL, lineH)
  self:addComboBox(entry, x, y + labelH + 2, width, comboH, cfg.font)
  return labelH + 2 + comboH
end

---@param entry table
---@param x number
---@param y number
---@param width number
---@param comboY number
---@param comboH number
---@param cfg ui.TextDataConfig
---@param lineH number
function SettingsUI:addChoicesStacked(entry, x, y, width, comboY, comboH, cfg, lineH)
  TextLayout.drawWrapped(self.view.content, cfg, x, y, width, entry.name, COL_LABEL, lineH)
  self:addComboBox(entry, x, comboY, width, comboH, cfg.font)
end

---@param entry table
---@param x number
---@param y number
---@param width number
---@param cfg ui.TextDataConfig
---@param lineH number
---@return number height
function SettingsUI:addInteger(entry, x, y, width, cfg, lineH)
  local value = Settings.get(entry.key)
  local fieldH = math.max(26, Layout.txtHeight + 9)
  local fieldW = math.min(width, math.min(84, math.max(54, math.floor(width / 3))))
  local labelW = math.max(1, width - fieldW - 8)
  local lines = TextLayout.measureWrapped(cfg.font, entry.name, labelW)
  local labelOffsetY = lines == 1 and math.max(0, math.floor((fieldH - lineH) / 2)) or 1
  local labelH = TextLayout.drawWrapped(self.view.content, cfg, x, y + labelOffsetY, labelW, entry.name, COL_LABEL, lineH)
  local control = prettyui.TextField.new(self.view.content, {
    x = x + width - fieldW,
    y = y,
    width = fieldW,
    height = fieldH,
    text = tostring(value),
    placeholder = "1",
    filterMode = ui.InputFieldFilterMode.NUMERIC,
    onChange = function(_, _, txt)
      Settings.set(entry.key, math.tointeger(txt))
      self:onSettingChanged()
    end,
  })
  self.controls[#self.controls + 1] = control
  self.scrollClipControls[#self.scrollClipControls + 1] = { control = control, y = y, height = fieldH }
  self:bindScroll(control.root)
  self:bindScroll(control.input)
  self:bindScroll(control.field)
  return math.max(fieldH, labelOffsetY + labelH)
end

---@param buttons { label: string, onPress: fun() }[]
---@param y number
---@param contentWidth number
---@param btnH number
---@param font integer
---@return number nextY
function SettingsUI:addButtonPair(buttons, y, contentWidth, btnH, font)
  local halfW = math.floor((contentWidth - COL_GAP) / 2)
  local fitsSideBySide = #buttons == 2 and halfW >= 60
  if fitsSideBySide then
    for _, b in ipairs(buttons) do
      if textWidth(font, b.label) + BUTTON_PAD_X > halfW then
        fitsSideBySide = false
        break
      end
    end
  end

  if fitsSideBySide then
    self:bindScroll(makeButton(self.view.content, buttons[1].label, PAD_X, y, halfW, btnH, buttons[1].onPress))
    self:bindScroll(
      makeButton(self.view.content, buttons[2].label, PAD_X + halfW + COL_GAP, y, contentWidth - halfW - COL_GAP, btnH, buttons[2].onPress)
    )
    return y + btnH + 8
  end

  for _, b in ipairs(buttons) do
    self:bindScroll(makeButton(self.view.content, b.label, PAD_X, y, contentWidth, btnH, b.onPress))
    y = y + btnH + 6
  end
  return y
end

---@param group table
---@param y number
---@param showHeader boolean
---@param contentWidth number
---@param twoCol boolean
---@param colW number
---@param col2X number
---@param cfg ui.TextDataConfig
---@param lineH number
---@param btnH number
---@param comboH number
---@return number nextY
function SettingsUI:buildGroup(group, y, showHeader, contentWidth, twoCol, colW, col2X, cfg, lineH, btnH, comboH)
  local font = cfg.font
  if showHeader then y = self:addSectionHeader(group.name, y, contentWidth, lineH) end

  if group.id == "windows" and self.onShowWindow then
    y = self:addButtonPair({
      { label = "Show Quest Helper", onPress = function() self.onShowWindow("main") end },
      { label = "Show current step", onPress = function() self.onShowWindow("detail") end },
    }, y, contentWidth, btnH, font)
  end

  local entries = group.entries
  local i = 1
  while i <= #entries do
    local entry = entries[i]
    local kind = entryKind(entry)
    local nextEntry = entries[i + 1]
    local pair = twoCol and kind ~= "integer" and nextEntry ~= nil and entryKind(nextEntry) == kind

    if kind == "checkbox" then
      local h1 = self:addCheckbox(entry, PAD_X, y, pair and colW or contentWidth, cfg, lineH)
      local h2 = pair and self:addCheckbox(nextEntry, col2X, y, colW, cfg, lineH) or 0
      y = y + math.max(h1, h2) + 6
      i = i + (pair and 2 or 1)
    elseif kind == "colour" then
      local h1 = self:addColour(entry, PAD_X, y, pair and colW or contentWidth, cfg, lineH)
      local h2 = pair and self:addColour(nextEntry, col2X, y, colW, cfg, lineH) or 0
      y = y + math.max(h1, h2) + 8
      i = i + (pair and 2 or 1)
    elseif kind == "choices" then
      local minW1 = choicesMinWidth(font, entry)
      local minW2 = pair and choicesMinWidth(font, nextEntry) or 0
      if pair and minW1 <= colW and minW2 <= colW then
        local l1 = TextLayout.measureWrapped(font, entry.name, colW) * lineH
        local l2 = TextLayout.measureWrapped(font, nextEntry.name, colW) * lineH
        local comboY = y + math.max(l1, l2) + 2
        self:addChoicesStacked(entry, PAD_X, y, colW, comboY, comboH, cfg, lineH)
        self:addChoicesStacked(nextEntry, col2X, y, colW, comboY, comboH, cfg, lineH)
        y = comboY + comboH + 8
        i = i + 2
      else
        local h = self:addChoicesInline(entry, PAD_X, y, contentWidth, comboH, cfg, lineH)
        y = y + h + 8
        i = i + 1
      end
    else
      local h = self:addInteger(entry, PAD_X, y, contentWidth, cfg, lineH)
      y = y + h + 8
      i = i + 1
    end
  end

  return y + 4
end

---@return nil
function SettingsUI:build()
  local prevScroll = self._preserveScroll and self.view and self.view.scrollY or nil
  self._preserveScroll = false
  self._renderedPreset = nil
  self:clear()
  self.width, self.height = self.root.width, self.root.height
  local viewW = math.max(1, self.width)
  local width = math.max(1, self.width - PAD_X * 2)

  if self.tab == WELCOME_TAB and not Settings.needsAssistanceChoice() then self.tab = savedTab() end

  if self.tab == WELCOME_TAB then
    local viewH = math.max(1, self.height - 8)
    self.view = prettyui.SimpleView.new(self.root, {
      x = 0,
      y = 4,
      width = viewW,
      height = viewH,
      scrollStep = 36,
      contentHeight = viewH + 1,
    })
    self:buildWelcome()
    self.rebuild = false
    return
  end

  local contentY = self:buildTopBar(width)

  if self.tab == GEAR_TAB then
    self.gearState = self.gearState or {}
    self.gearPage = require("src/ui/gear_settings").new(self.root, self.gearState, { topOffset = contentY })
    self.rebuild = false
    return
  end

  local viewH = math.max(1, self.height - contentY - 6)
  self.view = prettyui.SimpleView.new(self.root, {
    x = 0,
    y = contentY,
    width = viewW,
    height = viewH,
    scrollStep = 36,
    contentHeight = viewH + 1,
  })
  self.view.onLayout = function() self:updateScrollClip() end

  local tab = findTab(self.tab) or TABS[1]
  local cfg = Layout.detailCfg
  local font = cfg.font
  local lineH = Layout.txtHeight + 3
  local btnH = math.max(26, Layout.txtHeight + 9)
  local comboH = math.max(26, Layout.txtHeight + 9)
  local contentWidth = math.max(1, self.view.content.width - PAD_X * 2)
  local minColW = math.max(145, Layout.txtHeight * 8)
  local twoCol = contentWidth >= minColW * 2 + COL_GAP
  local colW = twoCol and math.floor((contentWidth - COL_GAP) / 2) or contentWidth
  local col2X = PAD_X + colW + COL_GAP

  local y = 4
  if tab.presets then y = self:addPresetBar(y, contentWidth, cfg, lineH) end

  local multiGroup = #tab.groups > 1
  for _, groupId in ipairs(tab.groups) do
    local group = groupsById[groupId]
    if group then y = self:buildGroup(group, y, multiGroup, contentWidth, twoCol, colW, col2X, cfg, lineH, btnH, comboH) end
  end

  drawDivider(self.view.content, PAD_X, y, contentWidth)
  y = y + 8

  if self._confirmResetAll then
    local titleH =
      TextLayout.drawWrapped(self.view.content, Layout.subHeaderTxtCfg, PAD_X, y, contentWidth, "Reset all settings?", COL_HEADING, lineH)
    local subH = TextLayout.drawWrapped(
      self.view.content,
      cfg,
      PAD_X,
      y + titleH + 2,
      contentWidth,
      "Resets General, Hints, and Style to defaults.",
      COL_MUTED,
      lineH
    )
    y = y + titleH + 2 + subH + 8
    y = self:addButtonPair({
      {
        label = "Reset all",
        onPress = function()
          self._confirmResetAll = false
          Settings.reset(nil)
          self.rebuild = true
        end,
      },
      {
        label = "Cancel",
        onPress = function()
          self._confirmResetAll = false
          self._preserveScroll = true
          self.rebuild = true
        end,
      },
    }, y, contentWidth, btnH, font)
  else
    y = self:addButtonPair({
      {
        label = "Reset tab",
        onPress = function()
          Settings.reset(tab.groups)
          self.rebuild = true
        end,
      },
      {
        label = "Reset all",
        onPress = function()
          self._confirmResetAll = true
          self.rebuild = true
        end,
      },
    }, y, contentWidth, btnH, font)
  end

  local contentH = y + 6
  self.view:SetContentHeight(contentH)
  if self._confirmResetAll then
    self.view:SetScrollPosition(math.max(0, contentH - viewH))
  elseif prevScroll and prevScroll > 0 then
    self.view:SetScrollPosition(math.min(prevScroll, math.max(0, contentH - viewH)))
  end
  self:updateScrollClip()
  self.rebuild = false
end

---@return nil
function SettingsUI:updateScrollClip()
  Util.updateScrollClip(self.view, self.scrollClipControls, function(control)
    if control == self._openCombo then
      self:closeOpenCombo()
    else
      closeControl(control)
    end
  end)
end

---@return nil
function SettingsUI:buildWelcome()
  local width = math.max(1, self.view.content.width - PAD_X * 2)
  local cfg = Layout.detailCfg
  local font = cfg.font
  local lineH = Layout.txtHeight + 3
  local titleLineH = Layout.txtHeight + 4
  local btnH = math.max(26, Layout.txtHeight + 8)
  local cardPad = 10
  local innerW = math.max(1, width - cardPad * 2)
  local btnW = math.min(innerW, math.max(64, textWidth(font, "Use") + BUTTON_PAD_X))
  local y = 4

  y = y
    + TextLayout.drawWrapped(self.view.content, Layout.subHeaderTxtCfg, PAD_X, y, width, "Welcome to Quest Helper", COL_HEADING, titleLineH)
    + 4
  y = y
    + TextLayout.drawWrapped(
      self.view.content,
      cfg,
      PAD_X,
      y,
      width,
      "Pick a starting preset - you can fine-tune any setting afterwards.",
      COL_MUTED,
      lineH
    )
    + 10

  local titleW = math.max(1, innerW - btnW - 8)

  for _, level in ipairs(Settings.assistanceLevels) do
    local titleLines = TextLayout.measureWrapped(Layout.subHeaderTxtCfg.font, level.name, titleW)
    local titleH = titleLines * titleLineH
    local headerH = math.max(btnH, titleH)
    local descLines = TextLayout.measureWrapped(font, level.description, innerW)
    local cardH = cardPad + headerH + 6 + descLines * lineH + cardPad

    local bg = ui.Rectangle.new(self.view.content)
    bg:SetPos(PAD_X, y)
    bg:SetSize(width, cardH)
    bg.fill = true
    bg.colour = COL_CARD_BG
    bg.clickthrough = true

    local border = ui.Rectangle.new(self.view.content)
    border:SetPos(PAD_X, y)
    border:SetSize(width, cardH)
    border.fill = false
    border.outlineThickness = 1
    border.colour = Style.Col.divider
    border.clickthrough = true

    local titleOffsetY = math.max(0, math.floor((headerH - titleH) / 2))
    TextLayout.drawWrapped(
      self.view.content,
      Layout.subHeaderTxtCfg,
      PAD_X + cardPad,
      y + cardPad + titleOffsetY,
      titleW,
      level.name,
      COL_LABEL,
      titleLineH
    )

    self:bindScroll(makeButton(self.view.content, "Use", PAD_X + width - cardPad - btnW, y + cardPad, btnW, btnH, function()
      Settings.applyAssistanceLevel(level.id)
      self.pendingAssistance = level.id
      self.tab = savedTab()
      self.finish = self.onBack ~= nil
      self.rebuild = true
    end))

    TextLayout.drawWrapped(self.view.content, cfg, PAD_X + cardPad, y + cardPad + headerH + 6, innerW, level.description, COL_MUTED, lineH)
    y = y + cardH + 8
  end

  local keepBtnH = math.max(28, Layout.txtHeight + 10)
  self:bindScroll(makeButton(self.view.content, "Keep current settings", PAD_X, y, width, keepBtnH, function()
    Settings.keepAssistanceSettings()
    self.tab = savedTab()
    self.finish = self.onBack ~= nil
    self.rebuild = true
  end))
  y = y + keepBtnH + 8

  self.view:SetContentHeight(y + 6)
end

---@return nil
function SettingsUI:closePopups()
  self:closeOpenCombo()
  for _, picker in ipairs(self.colourPickers) do
    picker:Close()
  end
end

---@return nil
function SettingsUI:refresh()
  local combo = self._openCombo
  if combo then
    local root = combo.dropdown and combo.dropdown.root
    if not combo.open or not isComponentAlive(root) or root.hidden then self:closeOpenCombo() end
  end
  if self.pendingAssistance then
    local level = self.pendingAssistance
    self.pendingAssistance = nil
    if self.onAssistance then self.onAssistance(level) end
  end
  if self.finish then
    self.finish = false
    if self.onBack then self.onBack() end
    return
  end
  if self.tab == WELCOME_TAB and not Settings.needsAssistanceChoice() then
    self.tab = savedTab()
    self.rebuild = true
  end
  if self.rebuild or self.width ~= self.root.width or self.height ~= self.root.height then self:build() end
  if self.gearPage then self.gearPage:refresh() end
end

---@return nil
function SettingsUI:destroy()
  self._confirmResetAll = false
  self._preserveScroll = false
  self:clear()
end

return SettingsUI
