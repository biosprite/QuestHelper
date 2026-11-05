local Settings = require("src/core/settings")
local WidgetStep = require("src/steps/widget")

---Highlights a deduction-notes dropdown and ticks the option to pick. The open list is drawn by the
---client, so the tick goes on the list's own entry rather than over it.
---@class AmberfellDropdownStep: WidgetStep
---@field private _dropdown integer
---@field private _option integer
---@field private _ticked boolean
local AmberfellDropdownStep = setmetatable({}, WidgetStep)
AmberfellDropdownStep.__index = AmberfellDropdownStep

---@param helper Helper
---@param text string
---@param dropdown integer The dropdown's static component
---@param option integer The entry to tick, by its position in the list
---@return AmberfellDropdownStep
function AmberfellDropdownStep:new(helper, text, dropdown, option)
  local s = WidgetStep.new(self, helper, text, dropdown, "static")
  s._dropdown = dropdown
  s._option = option
  s._ticked = false
  return s
end

---The list is the dropdown's only dynamic child, and is rebuilt each time the notes open.
---@return ui.List?
function AmberfellDropdownStep:_list()
  return ui.Interfaces:GetComponent(self._dropdown, 0, 0) --[[@as ui.List?]]
end

---@protected
function AmberfellDropdownStep:_renderContent()
  WidgetStep._renderContent(self)
  local list = Settings.get("widgets") and self:_list()
  if not list then
    self._ticked = false
  elseif not self._ticked then
    self._ticked = list:SetEntryIcon(self._option, id.Sprite.RS3_ICON_QUEST_LIST)
  end
end

function AmberfellDropdownStep:shutDown()
  local list = self:_list()
  if list then list:SetEntryIcon(self._option, -1) end
  self._ticked = false
  WidgetStep.shutDown(self)
end

return AmberfellDropdownStep
