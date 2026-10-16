local Layout = require("src/ui/layout")
local Settings = require("src/core/settings")
local TextLayout = require("src/ui/text_layout")

-- Persist which page we were on
local PAGE_KEY = "ui-settings-page"
local GEAR_PAGE = "gear"
local ASSISTANCE_PAGE = "assistance"
local ASSISTANCE_INDEX = 0
local lastPage ---@type string?

---@return integer
local function pageIndex()
  local page = lastPage
  if not page then
    local saved = PersistentDB:GetStructuredData(PAGE_KEY)
    page = saved and saved.page or nil
  end
  if page == ASSISTANCE_PAGE then return ASSISTANCE_INDEX end
  if page == GEAR_PAGE then return #Settings.groups + 1 end
  for i, group in ipairs(Settings.groups) do
    if group.id == page then return i end
  end
  return 1
end

---@param index integer
local function rememberPage(index)
  if index == ASSISTANCE_INDEX then
    lastPage = ASSISTANCE_PAGE
  else
    lastPage = index == #Settings.groups + 1 and GEAR_PAGE or Settings.groups[index].id
  end
  PersistentDB:SetStructuredData(PAGE_KEY, { page = lastPage })
end

---@class SettingsUI
---@field root ui.Layer
---@field onBack fun()?
---@field popupParent ui.Layer?
---@field onShowWindow fun(which: string)?
---@field group integer
---@field controls table
---@field onAssistance fun(lvl: string)?
---@field onShowWindow fun(which: string)?
local SettingsUI = {}
SettingsUI.__index = SettingsUI

---@param parent ui.Layer
---@param options table
---@return table
local function comboBox(parent, options)
  options.font = options.font or Layout.txtCfg.font

  local entries, selected = options.entries, options.selectedID
  options.entries, options.selectedID = {}, nil
  local control = prettyui.ComboBox.new(parent, options)
  control._suppressCallbacks = true
  control:SetEntries(entries, selected)
  control._suppressCallbacks = false
  return control
end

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
    group = Settings.needsAssistanceChoice() and ASSISTANCE_INDEX or pageIndex(),
    onAssistance = onAssistance,
    controls = {},
  }, SettingsUI)
  self:build()
  return self
end

---@param text string
---@param x number
---@param y number
---@param width number
---@return ui.Text
function SettingsUI:label(text, x, y, width)
  local lines = TextLayout.measureWrapped(Layout.txtCfg.font, text, width)

  local label = ui.Text.new(self.view.content)
  label:SetPos(x, y)
  label:SetSize(width, 28 * lines)
  label:SetConfig(Layout.txtCfg)
  label.maxLines = 0
  label.content, label.rgba, label.clickthrough = text, 0xE7D7B0FF, true
  return label
end

---@return nil
function SettingsUI:clear()
  if self.gearPage then
    self.gearPage:Destroy()
    self.gearPage = nil
  end
  for _, control in ipairs(self.controls) do
    control:Destroy()
  end
  self.controls = {}
  self.colourPickers = {}
  if self.view then
    self.view:Destroy()
    self.view = nil
  end
  self.root:DeleteAll()
end

---@return nil
function SettingsUI:build()
  self:clear()
  self.width, self.height = self.root.width, self.root.height
  local width = self.width - 24
  if self.onBack then
    local back = ui.Button.new(self.root)
    back:SetPos(12, 10)
    back:SetSize(60, 30)
    back.stylesheetID = id.StyleSheet.BUTTON_DEFAULT
    back.label = "Back"
    back.text:SetConfig(Layout.txtCfg)
    back:Subscribe(ui.Hook.ONBUTTONPRESSED, function() self.onBack() end)
  end

  local tabsX = self.onBack and 80 or 12
  local entries = { { id = ASSISTANCE_INDEX, label = "Assistance level", order = 1 } }
  for i, group in ipairs(Settings.groups) do
    entries[#entries + 1] = { id = i, label = group.name, order = i + 1 }
  end

  entries[#entries + 1] = { id = #Settings.groups + 1, label = "Gear & food", order = #Settings.groups + 2 }

  self.controls[#self.controls + 1] = prettyui.ComboBox.new(self.root, {
    x = tabsX,
    y = 10,
    width = width - tabsX + 12,
    height = 30,
    entries = entries,
    font = Layout.txtCfg.font,
    selectedID = self.group,
    onChange = function(_, id, _, selected)
      if selected ~= 1 then return end -- ignore deselects
      if self.group == id then return end -- prevent useless rebuilds
      self.group = id
      rememberPage(id)
      self.rebuild = true
    end,
  })

  if self.group == #Settings.groups + 1 then
    self.gearState = self.gearState or {}
    self.gearPage = require("src/ui/gear_settings").new(self.root, self.gearState)
    self.rebuild = false
    return
  end

  self.view = prettyui.SimpleView.new(self.root, {
    x = 0,
    y = 50,
    width = self.width,
    height = math.max(1, self.height - 62),
    scrollStep = 36,
    contentHeight = math.max(1, self.height - 62) + 1,
  })

  if self.group == ASSISTANCE_INDEX then
    self:buildAssistance()
    self.rebuild = false
    return
  end

  local group = Settings.groups[self.group]
  local contentWidth = self.view.content.width - 24
  local y = 8
    + TextLayout.drawWrapped(
      self.view.content,
      Layout.txtCfg,
      12,
      0,
      contentWidth,
      group.description,
      Vector4.new(0.72, 0.76, 0.80, 1),
      Layout.txtHeight + 3
    )

  if group.id == "windows" and self.onShowWindow then
    for _, window in ipairs({ { "main", "Show Quest Helper" }, { "detail", "Show current step" } }) do
      local button = ui.Button.new(self.view.content)
      button:SetPos(12, y)
      button:SetSize(contentWidth, 30)
      button.stylesheetID, button.label = id.StyleSheet.BUTTON_DEFAULT, window[2]
      button:Subscribe(ui.Hook.ONBUTTONPRESSED, function() self.onShowWindow(window[1]) end)
      button.text:SetConfig(Layout.txtCfg)
      y = y + 38
    end
  end

  for _, entry in ipairs(group.entries) do
    local value = Settings.get(entry.key)
    local control
    if entry.colour then
      local labelHeight = TextLayout.drawWrapped(
        self.view.content,
        Layout.txtCfg,
        12,
        y + 3,
        contentWidth - 44,
        entry.name,
        Vector4.new(231 / 255, 215 / 255, 176 / 255, 1),
        Layout.txtHeight + 3
      )
      control = prettyui.ColourPicker.new(self.view.content, {
        x = contentWidth - 18,
        y = y,
        size = 30,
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
      y = y + math.max(30, labelHeight + 3) + 12
    elseif entry.choices then
      self:label(entry.name, 12, y, contentWidth)
      local choices, selected = {}, 1
      for i, choice in ipairs(entry.choices) do
        choices[i] = { id = i, label = choice[2], order = i }
        if value == choice[1] then selected = i end
      end
      control = comboBox(self.view.content, {
        x = 12,
        y = y + 26,
        width = contentWidth * 4 / 5,
        height = 30,
        entries = choices,
        selectedID = selected,
        onChange = function(_, index) Settings.set(entry.key, entry.choices[index][1]) end,
      })
      y = y + 68
    elseif entry.integer then
      local label = self:label(entry.name, 12, y, contentWidth * 2 / 3 - 10)
      label.alignVertical = ui.AlignMode.TOPLEFT
      control = prettyui.TextField.new(self.view.content, {
        x = 12 + contentWidth * 2 / 3,
        y = y,
        width = contentWidth / 3,
        height = 30,
        text = tostring(value),
        placeholder = "1",
        filterMode = ui.InputFieldFilterMode.NUMERIC,
        onChange = function(_, _, txt) Settings.set(entry.key, math.tointeger(txt)) end,
      })
      y = y + label.height + 4
    else
      control = prettyui.CheckboxButton.new(self.view.content, {
        { text = entry.name, value = entry.key, selected = value },
      }, { x = 12, y = y, width = contentWidth, onChange = function(_, _, key, checked) Settings.set(key, checked) end })
      local lines = TextLayout.measureWrapped(Layout.txtCfg.font, entry.name, contentWidth - 22)
      local height = math.max(22, lines * (Layout.txtHeight + 3))
      local item = control.items[1]
      item.label.maxLines = 0
      item.label.alignVertical = ui.AlignMode.TOPLEFT
      item.label:SetSize(-22, height, 1)
      item.label:SetConfig(Layout.txtCfg)
      item.row:SetSize(0, height, 1)
      control.root:SetSize(contentWidth, height)
      y = y + height + 12
    end
    self.controls[#self.controls + 1] = control
  end
  for _, reset in ipairs({ { "Reset this section", group.id }, { "Reset all settings" } }) do
    local button = ui.Button.new(self.view.content)
    button:SetPos(12, y)
    button:SetSize(contentWidth, 30)
    button.stylesheetID = id.StyleSheet.BUTTON_DEFAULT
    button.label = reset[1]
    button.text:SetConfig(Layout.txtCfg)
    button:Subscribe(ui.Hook.ONBUTTONPRESSED, function()
      Settings.reset(reset[2])
      self.rebuild = true
    end)
    y = y + 38
  end
  self.view:SetContentHeight(y + 8)
  self.rebuild = false
end

---@return nil
function SettingsUI:buildAssistance()
  local width = math.max(1, self.view.content.width - 24)
  local y = 0
  ---@param content string
  ---@param colour Vector4
  ---@return nil
  local function text(content, colour)
    y = y + TextLayout.drawWrapped(self.view.content, Layout.txtCfg, 12, y, width, content, colour, Layout.txtHeight + 3) + 10
  end
  local heading = Vector4.new(0.96, 0.82, 0.46, 1)
  local body = Vector4.new(0.72, 0.76, 0.80, 1)
  local first = Settings.needsAssistanceChoice()
  text(first and "Welcome to Quest Helper" or "Choose your assistance level", heading)
  text("How much help would you like? Choose a starting point, then fine-tune it in settings at any time.", body)
  local current = Settings.assistanceLevel()
  if not first then text("Current level: " .. current, body) end
  ---@param label string
  ---@param action fun()
  ---@return nil
  local function button(label, action)
    local control = ui.Button.new(self.view.content)
    control:SetPos(12, y)
    control:SetSize(width, 32)
    control.stylesheetID, control.label = id.StyleSheet.BUTTON_DEFAULT, label
    control:Subscribe(ui.Hook.ONBUTTONPRESSED, action)
    y = y + 48
  end
  for _, level in ipairs(Settings.assistanceLevels) do
    text(level.name, heading)
    text(level.description, body)
    button("Use " .. level.name:lower(), function()
      Settings.applyAssistanceLevel(level.id)
      self.pendingAssistance = level.id
      self.finish = first and self.onBack ~= nil
      self.rebuild = true
    end)
  end
  if first then
    button("Keep current settings", function()
      Settings.keepAssistanceSettings()
      self.finish = self.onBack ~= nil
      self.rebuild = true
    end)
  end
  self.view:SetContentHeight(y + 8)
end

---@return nil
function SettingsUI:closePopups()
  for _, picker in ipairs(self.colourPickers) do
    picker:Close()
  end
end

---@return nil
function SettingsUI:refresh()
  if self.pendingAssistance then
    local level = self.pendingAssistance
    self.pendingAssistance = nil
    if self.onAssistance then self.onAssistance(level) end
  end
  if self.finish then
    self.finish = false
    self.onBack()
    return
  end
  if self.rebuild or self.width ~= self.root.width or self.height ~= self.root.height then self:build() end
  if self.gearPage then self.gearPage:refresh() end
end

---@return nil
function SettingsUI:destroy() self:clear() end

return SettingsUI
