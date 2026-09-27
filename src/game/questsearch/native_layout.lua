local Constants = require("src/game/questsearch/constants")
local Geometry = require("src/game/questsearch/geometry")

---@class QuestSearchLayout
---@field components QuestSearchComponents
local NativeLayout = {}
NativeLayout.__index = NativeLayout

local POSITION_PROPERTIES = Geometry.POSITION_PROPERTIES
local SIZE_PROPERTIES = Geometry.SIZE_PROPERTIES
local BUTTON_SLOT = Constants.SEARCH_BUTTON_SIZE + Constants.SEARCH_BUTTON_GAP
local BUTTON_STRIP = BUTTON_SLOT * Constants.BUTTON_COUNT

---@param components QuestSearchComponents
---@param targets table
---@return table?
local function capture(components, targets)
  local snapshot = {}
  for name, target in pairs(targets) do
    local component = components:Get(target.componentName)
    if component == nil then
      return nil
    end
    snapshot[name] = {
      position = Geometry.CopyPosition(component.position),
      size = Geometry.CopySize(component.size),
      appliedPosition = nil,
      appliedSize = nil,
    }
  end
  return snapshot
end

---@param saved table
---@param filterButton ui.Component
---@return nil
local function alignSorting(saved, filterButton)
  local x = filterButton.width + Constants.SEARCH_BUTTON_GAP
  saved.size.width = saved.size.width + saved.position.x - x
  saved.position.x = x
end

---@param components QuestSearchComponents
---@return QuestSearchLayout?
function NativeLayout.new(components)
  local targets = {
    content = {
      componentName = components.embedded and "CONTENT" or "LIST_MAIN",
      positionOffset = Constants.SEARCH_GAP,
      sizeOffset = -Constants.SEARCH_GAP,
      searchOnly = true,
    },
    sorting = {
      componentName = "CONTROLS_STATIC_DROPDOWN",
      xOffset = BUTTON_STRIP,
      widthOffset = -BUTTON_STRIP,
    },
  }
  if components.embedded then
    targets.topLine = { componentName = "TOP_LINE", positionOffset = Constants.SEARCH_GAP, searchOnly = true }
  end
  local snapshot = capture(components, targets)
  local filterButton = components:Get("CONTROLS_FILTERS_BUTTON")
  if snapshot == nil or filterButton == nil then
    return nil
  end
  alignSorting(snapshot.sorting, filterButton)
  return setmetatable({ snapshot = snapshot, targets = targets, components = components, expanded = false }, NativeLayout)
end

---@param index integer Button slot, counted from the native filter button
---@return ui.Pos
function NativeLayout:GetButtonPosition(index)
  local position = Geometry.CopyPosition(self.snapshot.sorting.position)
  position.x = position.x + (index - 1) * BUTTON_SLOT
  return position
end

---@return ui.Pos
function NativeLayout:GetSearchPosition()
  if self.components.embedded then
    local position = Geometry.CopyPosition(self.snapshot.content.position)
    local inset = math.floor((Constants.SEARCH_GAP - Constants.SEARCH_HEIGHT) / 2)
    position.x, position.y = position.x + inset, position.y + inset
    return position
  end
  local controls = self.components:Get("CONTROLS_LAYER")
  local x = controls ~= nil and controls.x or 4
  return ui.Pos.new(x, Constants.SEARCH_Y)
end

---@return number
function NativeLayout:GetSearchWidth()
  if self.components.embedded then
    local content = self.components:Get("CONTENT")
    local inset = math.floor((Constants.SEARCH_GAP - Constants.SEARCH_HEIGHT) / 2)
    return content and math.max(0, content.width - inset * 2) or 0
  end
  local controls = self.components:Get("CONTROLS_LAYER")
  return controls ~= nil and controls.width or 363
end

---@return boolean
function NativeLayout:Apply()
  local filterButton = self.components:Get("CONTROLS_FILTERS_BUTTON")
  if filterButton == nil then return false end
  for name, target in pairs(self.targets) do
    local component = self.components:Get(target.componentName)
    if component == nil then return false end

    local saved = self.snapshot[name]
    Geometry.RefreshBaseline(component.position, saved.position, saved.appliedPosition, POSITION_PROPERTIES)
    Geometry.RefreshBaseline(component.size, saved.size, saved.appliedSize, SIZE_PROPERTIES)
    if name == "sorting" then alignSorting(saved, filterButton) end

    local desiredPosition = Geometry.CopyPosition(saved.position)
    local desiredSize = Geometry.CopySize(saved.size)
    if not target.searchOnly or self.expanded then
      desiredPosition.x = desiredPosition.x + (target.xOffset or 0)
      desiredPosition.y = desiredPosition.y + (target.positionOffset or 0)
      desiredSize.width = desiredSize.width + (target.widthOffset or 0)
      desiredSize.height = desiredSize.height + (target.sizeOffset or 0)
    end

    local changed = false
    if not Geometry.SameProperties(component.position, desiredPosition, POSITION_PROPERTIES) then
      component.position = desiredPosition
      changed = true
    end
    if not Geometry.SameProperties(component.size, desiredSize, SIZE_PROPERTIES) then
      component.size = desiredSize
      changed = true
    end
    if changed then component:UpdateLayout() end
    saved.appliedPosition = Geometry.CopyPosition(desiredPosition)
    saved.appliedSize = Geometry.CopySize(desiredSize)
  end
  return true
end

---@return nil
function NativeLayout:Restore()
  for name, target in pairs(self.targets) do
    local component = self.components:Get(target.componentName)
    local saved = self.snapshot[name]
    if component ~= nil and saved ~= nil then
      component.position = Geometry.CopyPosition(saved.position)
      component.size = Geometry.CopySize(saved.size)
      component:UpdateLayout()
      saved.appliedPosition = nil
      saved.appliedSize = nil
    end
  end
end

return NativeLayout
