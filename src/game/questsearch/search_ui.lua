local Constants = require("src/game/questsearch/constants")
local Geometry = require("src/game/questsearch/geometry")

---@class QuestSearchUI
---@field buttons table[]
local SearchUI = {}
SearchUI.__index = SearchUI

local SEARCH_HINT = "Search the quests in this list"
local HELPER_HINT = "Show only the quests Quest Helper can guide you through"

---prettyui's own button sprite set, which renders at this button size.
---@param on boolean
---@return integer
local function helperIcon(on)
  local star = prettyui.Sprites.SPRITE_BUTTONS.STAR
  return on and star.active or star.neutral
end

---A control button in the journal's filter row, styled after the native filters button.
---@param controls ui.Component
---@param template ui.Component
---@param templateIcon ui.Component
---@param spriteID integer
---@param hint string Shown in the list's status line while the button is hovered
---@param onPress fun()
---@return table
function SearchUI:_AddButton(controls, template, templateIcon, spriteID, hint, onPress)
  local layer = ui.Layer.new(controls)
  layer:SetSize(Constants.SEARCH_BUTTON_SIZE, Constants.SEARCH_BUTTON_SIZE)

  local button = ui.Button.new(layer)
  button:SetSize(Constants.SEARCH_BUTTON_SIZE, Constants.SEARCH_BUTTON_SIZE)
  button.stylesheetID, button.label = template.stylesheetID, ""
  button:Subscribe(ui.Hook.ONBUTTONPRESSED, onPress)
  -- the journal's own interface breaks if we add components to it, so no floating tooltip
  button:Subscribe(ui.Hook.ONMOUSEOVER, function() self.filter:SetHint(hint) end)
  button:Subscribe(ui.Hook.ONMOUSELEAVE, function() self.filter:SetHint(nil) end)

  local icon = ui.Sprite.new(layer)
  icon.position, icon.size = Geometry.CopyPosition(templateIcon.position), Geometry.CopySize(templateIcon.size)
  icon.spriteID, icon.clickthrough = spriteID, true

  local control = { layer = layer, button = button, icon = icon }
  self.buttons[#self.buttons + 1] = control
  return control
end

---@param layout QuestSearchLayout
---@param filter NativeQuestFilter
---@return QuestSearchUI?
---@return string?
function SearchUI.new(layout, filter)
  local host = layout.components:GetHost()
  local controls = layout.components:Get("CONTROLS_LAYER")
  local filterButton = layout.components:Get("CONTROLS_FILTERS_BUTTON")
  local filterIcon = layout.components:Get("CONTROLS_FILTERS_BUTTON_GRAPHIC")
  if host == nil or controls == nil or filterButton == nil or filterIcon == nil then
    return nil, "quest-list window content is unavailable"
  end

  local self = setmetatable({
    layout = layout,
    filter = filter,
    expanded = false,
    helperOnly = false,
    buttons = {},
  }, SearchUI)

  self.searchControl = self:_AddButton(
    controls,
    filterButton,
    filterIcon,
    id.Sprite.TRH_ICON_SEARCH_QUERY_0,
    SEARCH_HINT,
    function() self:SetExpanded(not self.expanded) end
  )
  self.helperControl = self:_AddButton(
    controls,
    filterButton,
    filterIcon,
    helperIcon(false),
    HELPER_HINT,
    function() self:SetHelperOnly(not self.helperOnly) end
  )

  self.field = prettyui.TextField.new(host, {
    x = 4,
    y = Constants.SEARCH_Y,
    width = layout:GetSearchWidth(),
    height = Constants.SEARCH_HEIGHT,
    placeholder = "Search quests",
    inputMode = ui.InputFieldKeyHandlingMode.DEFAULT,
    disabled = true,
    onChange = function(_, _, value) filter:SetQuery(value) end,
  })
  self:Update()
  return self
end

---@param expanded boolean
---@return nil
function SearchUI:SetExpanded(expanded)
  self.expanded, self.layout.expanded = expanded, expanded
  if not expanded then
    self.field:SetText("")
    self.filter:SetQuery("")
  end
  self.field:SetDisabled(not expanded)
  self.searchControl.icon.spriteID = expanded and id.Sprite.TRH_ICON_SEARCH_QUERY_1 or id.Sprite.TRH_ICON_SEARCH_QUERY_0
  self.layout:Apply()
  self:Update()
end

---Show only the quests Quest Helper has a helper for.
---@param helperOnly boolean
---@return nil
function SearchUI:SetHelperOnly(helperOnly)
  self.helperOnly = helperOnly
  self.helperControl.icon.spriteID = helperIcon(helperOnly)
  self.filter:SetHelperOnly(helperOnly)
end

---@return nil
function SearchUI:Update()
  if self.field == nil or self.field.root == nil then return end

  for index, control in ipairs(self.buttons) do
    local buttonPosition = self.layout:GetButtonPosition(index)
    if not Geometry.SameProperties(control.layer.position, buttonPosition, Geometry.POSITION_PROPERTIES) then
      control.layer.position = buttonPosition
      control.layer:UpdateLayout()
    end
  end
  local root = self.field.root
  local desiredPosition = self.layout:GetSearchPosition()
  local desiredWidth = self.layout:GetSearchWidth()
  local changed = false

  if not Geometry.SameProperties(root.position, desiredPosition, Geometry.POSITION_PROPERTIES) then
    root.position = desiredPosition
    changed = true
  end
  if root.width ~= desiredWidth or root.height ~= Constants.SEARCH_HEIGHT then
    root:SetSize(desiredWidth, Constants.SEARCH_HEIGHT)
    changed = true
  end
  if changed then root:UpdateLayout() end
  root.hidden, root.alpha = not self.expanded, 1
  root:MoveToFront()
end

---@return nil
function SearchUI:Destroy()
  for _, control in ipairs(self.buttons) do
    control.layer:Destroy()
  end
  self.buttons, self.searchControl, self.helperControl = {}, nil, nil
  if self.field ~= nil then
    self.field:Destroy()
    self.field = nil
  end
end

return SearchUI
