local SpriteShowing = require("quests/theres-no-place-like-home/sprite-showing")
local WidgetStep = require("src/steps/widget")

---Boxes the entry of a list that shows a given sprite. The entry's ids are only known once the list
---is built, so the step looks it up every frame.
---@class SpriteStep: WidgetStep
---@field private _list integer
---@field private _sprite integer
local SpriteStep = setmetatable({}, { __index = WidgetStep })
SpriteStep.__index = SpriteStep

---@param helper Helper
---@param text string
---@param list integer Packed component id of the list holding the entries
---@param sprite integer
---@return SpriteStep
function SpriteStep:new(helper, text, list, sprite)
  local s = WidgetStep.new(self, helper, text, {}, "dynamic")
  s._list = list
  s._sprite = sprite
  return s
end

---@protected
function SpriteStep:_renderContent()
  local entry = SpriteShowing.find(self._list, self._sprite)
  if entry then
    self.dynamicPairs = {
      { interfaceId = self._list >> 16, staticId = self._list & 0xFFFF, categoryId = entry.categoryID, dynamicId = entry.dynamicID },
    }
  else
    self.dynamicPairs = {}
    self:clear()
  end
  WidgetStep._renderContent(self)
end

return SpriteStep
