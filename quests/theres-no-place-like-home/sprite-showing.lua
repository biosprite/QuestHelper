local Requirement = require("src/requirements/requirement")

---Met while a list holds an entry showing the given sprite. The catalogue panel is up for all of
---build mode, so only its entries say that it is listing rooms.
---@class SpriteShowing: Requirement
---@field private _list integer
---@field private _sprite integer
local SpriteShowing = setmetatable({}, { __index = Requirement })
SpriteShowing.__index = SpriteShowing

---@param text string
---@param list integer
---@param sprite integer
---@return SpriteShowing
function SpriteShowing:new(text, list, sprite)
  local r = Requirement.new(self, text)
  r._list = list
  r._sprite = sprite
  return r
end

---@param listId integer
---@param sprite integer
---@return ui.Sprite?
function SpriteShowing.find(listId, sprite)
  local list = ui.Interfaces:GetComponent(listId) --[[@as ui.ComponentCollection?]]
  if not list or not list.IterateDynamicComponents or not list.visibleGlobal then return nil end

  local match = nil
  list:IterateDynamicComponents(function(c)
    ---@cast c ui.Sprite
    if c.type == ui.ComponentType.SPRITE and c.spriteID == sprite then match = c end
    return match ~= nil
  end)
  return match
end

function SpriteShowing:_check() return SpriteShowing.find(self._list, self._sprite) ~= nil end

return SpriteShowing
