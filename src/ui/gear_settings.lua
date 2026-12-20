local Catalogue = require("src/game/gear_catalogue")
local Gear = require("src/core/gear_preferences")
local Layout = require("src/ui/layout")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")
local Toast = require("src/ui/toast")
local Util = require("src/ui/util")

---@alias GearUIState {scrollPositions: table<string, integer>, showUnknown: boolean, rebuild: boolean, query: string, editing: string, undo: table?, style: string}

---@class GearUI
---@field toast Toast
---@field catalogue Catalogue
---@field state GearUIState
---@field parent ui.ComponentCollection
---@field options table
local GearUI = {}
GearUI.__index = GearUI
local GOLD = Style.Col.gearTitle
local MUTED = Style.Col.gearMuted
local STYLE_TABS_H = 34
local STYLE_ICONS = {
  melee = id.Sprite.STATICONS_HIGH_RES_CLEAN_0,
  ranged = id.Sprite.STATICONS_HIGH_RES_CLEAN_3,
  magic = id.Sprite.STATICONS_HIGH_RES_CLEAN_5,
  necromancy = id.Sprite.SKILL_ICON_NECROMANCY_52PX_0,
}

---@param parent ui.Layer
---@param state table
---@param options table?
---@return table
function GearUI.new(parent, state, options)
  local self = setmetatable(
    { parent = parent, state = state, options = options or {}, controls = {}, resultControls = {}, scrollClipControls = {} },
    GearUI
  )
  self.toast = Toast.new(parent)
  self.catalogue = Catalogue.new()
  self.catalogue:refresh()
  state.style = state.style or Gear.getDefaultStyle()
  self:build()
  return self
end

---@param parent ui.Layer
---@param text string
---@param x number
---@param y number
---@param width number
---@param callback function
---@param height number?
---@return ui.Button
local function button(parent, text, x, y, width, callback, height)
  local control = ui.Button.new(parent)
  control:SetPos(x, y)
  control:SetSize(width, height or 30)
  control.stylesheetID, control.label = id.StyleSheet.BUTTON_DEFAULT, text
  control:Subscribe(ui.Hook.ONBUTTONPRESSED, callback)
  return control
end

---@param text string
---@param y number
---@param colour Vector4?
---@return number
function GearUI:paragraph(text, y, colour)
  return y + TextLayout.drawWrapped(self.view.content, Layout.detailCfg, 12, y, self.width, text, colour or MUTED, Layout.txtHeight) + 8
end

---@param controls table[]
---@return nil
local function destroyControls(controls)
  for _, control in ipairs(controls) do
    control:Destroy()
  end
end

---@return nil
function GearUI:clear()
  if self.view and self.pageKey then
    self.state.scrollPositions = self.state.scrollPositions or {}
    self.state.scrollPositions[self.pageKey] = self.view.scrollY
  end
  destroyControls(self.resultControls)
  self.resultControls = {}
  destroyControls(self.controls)
  self.controls = {}
  self.scrollClipControls = {}
  if self.view then
    self.view:Destroy()
    self.view = nil
  end
end

---@param slot table
---@param objectID integer?
---@param x number
---@param y number
---@return nil
function GearUI:slot(slot, objectID, x, y)
  local item = self.catalogue:get(objectID)
  local text = ui.Text.new(self.view.content)
  text:SetConfig(Layout.detailCfg)
  text:SetPos(x - 26, y)
  text:SetSize(92, Layout.txtHeight)
  text.alignHorizontal, text.content, text.colour, text.clickthrough = ui.AlignMode.CENTRE, slot.name, GOLD, true
  local control = prettyui.ItemSlot.new(self.view.content, item and item.obj, {
    x = x,
    y = y + 21,
    clickthrough = false,
    tooltip = item and (item.name .. "<br>Click to change") or nil,
  })
  if not item then
    local plus = ui.Text.new(control.root)
    plus:SetConfig(Layout.txtCfg)
    plus:SetSize(40, 40)
    plus.content, plus.alignHorizontal, plus.colour, plus.clickthrough = "+", ui.AlignMode.CENTRE, MUTED, true
  end
  control.root:Subscribe(ui.Hook.ONCLICK, function()
    self.state.scrollPositions = self.state.scrollPositions or {}
    self.state.scrollPositions[slot.key] = 0
    self.state.showUnknown = false
    self.state.editing, self.state.query, self.rebuild = slot.key, "", true
  end)
  self.controls[#self.controls + 1] = control
end

---@return nil
function GearUI:build()
  self:clear()
  self.pageKey = self.state.editing or "setup"
  self.parentWidth, self.parentHeight = self.parent.width, self.parent.height
  local compact = self.options.compact
  local topOffset = self.options.topOffset or (compact and 0 or 50)
  local bottomPad = compact and 0 or 12
  local viewTop = topOffset
  if not compact and not self.state.editing then viewTop = self:buildStyleTabs(topOffset) end
  self.view = prettyui.SimpleView.new(self.parent, {
    x = 0,
    y = viewTop,
    width = math.max(1, self.parent.width),
    height = math.max(1, self.parent.height - viewTop - bottomPad),
    contentHeight = math.max(1, self.parent.height),
    scrollStep = 36,
  })
  self.width = math.max(120, self.view.content.width - 24)
  self.rebuild = false
  if self.state.editing then
    self.view.onLayout = function() self:updateScrollClip() end
    self:picker()
    self.view:SetScrollPosition((self.state.scrollPositions or {})[self.pageKey] or 0)
    self:updateScrollClip()
    return
  end
  local content, width, y = self.view.content, self.width, 8
  if not compact then y = self:styleSelector() end
  if not compact or self.options.kind ~= "food" then y = self:gear(y, compact) end
  if not compact or self.options.kind == "food" then y = self:food(y) end
  if not compact then
    y = self:paragraph(
      self.catalogue.bankAvailable and "Using bank, backpack and worn items." or "Open your bank to include bank items, then refresh.",
      y
    )
  end
  button(content, "Refresh owned items", 12, y, width, function()
    self.catalogue:refresh()
    self.rebuild = true
  end)
  y = y + 38
  self.view:SetContentHeight(y + (compact and 0 or 8))
  self.view:SetScrollPosition((self.state.scrollPositions or {}).setup or 0)
end

---@return nil
function GearUI:updateScrollClip() Util.updateScrollClip(self.view, self.scrollClipControls) end

---@param styleId string
---@return string
local function styleName(styleId)
  for _, entry in ipairs(Gear.styles) do
    if entry[1] == styleId then return entry[2] end
  end
  return styleId
end

---@param topOffset number
---@return number viewTop
function GearUI:buildStyleTabs(topOffset)
  local style = self.state.style
  local defaultStyle = Gear.getDefaultStyle()
  local tabs, selected = {}, 1
  for index, entry in ipairs(Gear.styles) do
    local tip = entry[1] == defaultStyle and (entry[2] .. " (Default)") or entry[2]
    tabs[index] = { kind = "icon", icon = STYLE_ICONS[entry[1]], tooltip = tip, value = entry[1] }
    if entry[1] == style then selected = index end
  end
  local control = prettyui.Tabs.new(self.parent, tabs, {
    x = 10,
    y = topOffset + 2,
    width = math.max(1, self.parent.width - 20),
    height = STYLE_TABS_H,
    activeIndex = selected,
    scrollable = false,
    onChange = function(_, index)
      local entry = Gear.styles[index]
      if not entry or entry[1] == self.state.style then return end
      self.state.style = entry[1]
      self.state.undo = nil
      self.toast:Destroy()
      self.rebuild = true
    end,
  })
  self.controls[#self.controls + 1] = control
  return topOffset + STYLE_TABS_H + 12
end

---@return number
function GearUI:styleSelector()
  local content, width, style = self.view.content, self.width, self.state.style
  local defaultStyle = Gear.getDefaultStyle()
  local y = 6
  if style == defaultStyle then
    local h = TextLayout.drawWrapped(content, Layout.detailCfg, 12, y, width, "Default for generic combat gear", GOLD, Layout.txtHeight)
    y = y + h + 8
  else
    local btnH = math.max(24, Layout.txtHeight + 7)
    local btnW = math.min(width, math.max(82, math.ceil(utils.CalcTextWidth(Layout.detailCfg.font, "Set default")) + 18))
    local labelText = "Generic combat: " .. styleName(defaultStyle)
    local labelW = width - btnW - 8
    local btnX, btnY
    if labelW >= 60 then
      local lines = TextLayout.measureWrapped(Layout.detailCfg.font, labelText, labelW)
      local offsetY = lines == 1 and math.max(0, math.floor((btnH - Layout.txtHeight) / 2)) or 1
      local labelH = TextLayout.drawWrapped(content, Layout.detailCfg, 12, y + offsetY, labelW, labelText, MUTED, Layout.txtHeight)
      btnX, btnY = 12 + width - btnW, y
      y = y + math.max(btnH, offsetY + labelH) + 8
    else
      local labelH = TextLayout.drawWrapped(content, Layout.detailCfg, 12, y, width, labelText, MUTED, Layout.txtHeight)
      btnX, btnY, btnW = 12, y + labelH + 4, width
      y = btnY + btnH + 8
    end
    local control = button(content, "Set default", btnX, btnY, btnW, function()
      Gear.setDefaultStyle(style)
      self.rebuild = true
    end, btnH)
    control.text:SetConfig(Layout.detailCfg)
    control.text.alignHorizontal = ui.AlignMode.CENTRE
  end
  return self:paragraph("Click a slot to choose your preferred item. Choices are saved automatically.", y)
end

---@param y number
---@param compact boolean?
---@return number
function GearUI:gear(y, compact)
  local content, width, style = self.view.content, self.width, self.state.style
  local slots = Gear.getProfile(style)
  ---@return nil
  local function best_fn()
    self.catalogue:refresh()
    local best, skipped = self.catalogue:best(style)
    if next(best) then
      self.state.undo = slots
      Gear.setProfile(style, best)
      local message = "Saved best known gear."
      if skipped > 0 then
        message = message
          .. " "
          .. skipped
          .. (skipped == 1 and " item" or " items")
          .. " with unknown slots or unmet equip requirements skipped."
      end
      self.toast:show(message)
    else
      self.toast:show("No suitable gear found. Open your bank and try again, or choose items manually.")
    end
    self.rebuild = true
  end
  if compact then
    button(content, "Use best owned gear", 12, y, width, best_fn)
    y = y + 38
  end
  local cellWidth = math.min(105, width / 3)
  local startX = 12 + (width - cellWidth * 3) / 2
  local pitch = compact and 64 or 68
  for _, slot in ipairs(Gear.slots) do
    self:slot(slot, slots[slot.key], startX + (slot.col - 1) * cellWidth + (cellWidth - 40) / 2, y + (slot.row - 1) * pitch)
  end
  y = y + pitch * 5 + 10
  if not compact then
    button(content, "Use best owned gear", 12, y, width, best_fn)
    y = self:paragraph("Highest tier first; offensive stats break ties. Special effects and perks are not ranked.", y + 36)
  end
  button(content, "Use worn gear", 12, y, (width - 8) / 2, function()
    self.catalogue:refresh()
    local worn = self.catalogue:worn()
    if next(worn) then
      self.state.undo = slots
      Gear.setProfile(style, worn)
      self.toast:show("Saved your worn equipment.")
    else
      self.toast:show("No worn equipment found.")
    end
    self.rebuild = true
  end)
  button(content, "Clear setup", 20 + (width - 8) / 2, y, (width - 8) / 2, function()
    self.state.undo = slots
    Gear.setProfile(style, {})
    self.toast:show("Setup cleared.")
    self.rebuild = true
  end)
  y = y + 38
  if self.state.undo then
    button(content, "Undo last setup change", 12, y, width, function()
      Gear.setProfile(style, self.state.undo)
      self.state.undo = nil
      self.toast:show("Previous setup restored.")
      self.rebuild = true
    end)
    y = y + 38
  end
  return y
end

---@param y number
---@return number
function GearUI:food(y)
  local content, width = self.view.content, self.width
  local foodID, quantity = Gear.getFood()
  self:slot({ key = "food", name = "Food" }, foodID, 22, y)
  local foodItem = self.catalogue:get(foodID)
  local h = TextLayout.drawWrapped(
    content,
    Layout.detailCfg,
    82,
    y + 2,
    width - 70,
    foodItem and foodItem.name or "Choose your usual food",
    GOLD,
    19
  )
  button(content, "-", 82, y + h + 8, 30, function()
    Gear.setFood(foodID, math.max(1, quantity - 1))
    self.rebuild = true
  end)
  local count = ui.Text.new(content)
  count:SetConfig(Layout.detailCfg)
  count:SetPos(118, y + h + 8)
  count:SetSize(44, 30)
  count.content, count.colour, count.alignHorizontal = tostring(quantity), GOLD, ui.AlignMode.CENTRE
  button(content, "+", 168, y + h + 8, 30, function()
    Gear.setFood(foodID, math.min(28, quantity + 1))
    self.rebuild = true
  end)
  return self:paragraph("Food is shared across styles. A quest's stated quantity takes priority.", y + math.max(72, h + 46))
end

---@param objectID integer?
---@return nil
function GearUI:select(objectID)
  local slot = self.state.editing
  if slot == "food" then
    local _, quantity = Gear.getFood()
    Gear.setFood(objectID, quantity)
  else
    local slots = Gear.getProfile(self.state.style)
    self.state.undo = Gear.getProfile(self.state.style)
    slots[slot] = objectID
    local selected = self.catalogue:get(objectID)
    if slot == "mainhand" and selected and selected.twoHanded then slots.offhand = nil end
    if slot == "offhand" and objectID then
      local mainhand = self.catalogue:get(slots.mainhand)
      if mainhand and mainhand.twoHanded then slots.mainhand = nil end
    end
    Gear.setProfile(self.state.style, slots)
  end
  self.state.editing, self.rebuild = nil, true
  self.toast:Destroy()
end

---@return nil
function GearUI:picker()
  local content, width = self.view.content, self.width
  button(content, "Cancel", 12, 8, (width - 8) / 2, function()
    self.state.editing = nil
    self.rebuild = true
  end)
  button(content, "Leave empty", 20 + (width - 8) / 2, 8, (width - 8) / 2, function() self:select(nil) end)
  local name = "Food"
  for _, slot in ipairs(Gear.slots) do
    if slot.key == self.state.editing then name = slot.name end
  end
  local y = self:paragraph("Choose " .. name:lower() .. " from your owned items", 46, GOLD)
  local field = prettyui.TextField.new(content, {
    x = 12,
    y = y,
    width = width,
    height = 30,
    text = self.state.query or "",
    placeholder = "Search items...",
    onChange = function(_, _, text)
      self.state.query = text
      self.resultsDirty = true
    end,
  })
  self.controls[#self.controls + 1] = field
  self.scrollClipControls[#self.scrollClipControls + 1] = { control = field, y = y, height = 30 }
  y = y + 38
  local unknownCount = self.catalogue:unknownSlotCount()
  if self.state.editing ~= "food" and unknownCount > 0 then
    local toggle
    local suffix = " unclassified items (" .. unknownCount .. ")"
    toggle = button(content, (self.state.showUnknown and "Hide" or "Show") .. suffix, 12, y, width, function()
      self.state.showUnknown = not self.state.showUnknown
      toggle.label = (self.state.showUnknown and "Hide" or "Show") .. suffix
      self.resultsDirty = true
    end)
    y = y + 38
  end
  if not self.catalogue.bankAvailable then y = self:paragraph("Open your bank and refresh to see more items.", y) end
  self.resultsY = y
  self.results = ui.Layer.new(content)
  self.results:SetPos(12, y)
  self.results:SetSize(width, 1)
  self:drawResults()
end

---@return nil
function GearUI:drawResults()
  destroyControls(self.resultControls)
  self.resultControls = {}
  self.results:DeleteAll()
  local y, matches = 0, self.catalogue:search(self.state.editing, self.state.query or "", self.state.showUnknown)
  for index, item in ipairs(matches) do
    if index > 80 then break end
    local slot = prettyui.ItemSlot.new(self.results, item.obj, { x = 0, y = y + 2, tooltip = item.name })
    self.resultControls[#self.resultControls + 1] = slot
    local nameHeight = TextLayout.drawWrapped(self.results, Layout.detailCfg, 48, y, self.width - 110, item.name, GOLD, 19)
    local eligible, reason = Catalogue.canEquip(item)
    local details = "Owned: " .. item.count
    if item.food then
      details = details .. " | Heals " .. item.healing
    else
      details = details .. " | Tier " .. Catalogue.tier(item, item.style or self.state.style)
      if not item.slot then details = details .. " | Assign slot manually" end
      if not eligible then details = details .. " | " .. reason end
    end
    local detailHeight = TextLayout.drawWrapped(self.results, Layout.detailCfg, 48, y + nameHeight, self.width - 110, details, MUTED, 19)
    button(self.results, "Use", self.width - 54, y + 5, 54, function() self:select(item.id) end)
    y = y + math.max(48, nameHeight + detailHeight + 10)
  end
  if #matches == 0 or #matches > 80 then
    y = y
      + TextLayout.drawWrapped(
        self.results,
        Layout.detailCfg,
        0,
        y,
        self.width,
        #matches == 0 and "No matching items. Open the bank and refresh owned items to include its contents."
          or "Showing the first 80 matches. Refine your search to see more.",
        MUTED,
        19
      )
  end
  self.results:SetSize(self.width, math.max(1, y))
  self.view:SetContentHeight(self.resultsY + y + 12)
  self.resultsDirty = false
end

---@return nil
function GearUI:refresh()
  local rebuild = self.rebuild or self.parent.width ~= self.parentWidth or self.parent.height ~= self.parentHeight
  if rebuild then
    self:build()
  elseif self.resultsDirty then
    self:drawResults()
  end
  self.toast:layout(rebuild)
end

---@return nil
function GearUI:Destroy()
  self.toast:Destroy()
  self:clear()
end

return GearUI
