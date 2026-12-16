local Util = require("src/util")

local SCROLL_OFFSET = 0

---@class Node
---@field layer ui.Layer
---@field height integer
---@field hidden boolean
---@field onHeightChanged fun(self: Node)?
---@field private _bg ui.Rectangle? Only available when there is an onHover or onClick
---@field private _drawn any the data last built
local Node = {}
Node.__index = Node

---@generic T
---@param self T
---@param parent ui.ComponentCollection
---@return T
function Node:new(parent)
  local n = setmetatable({}, self)
  n.layer = ui.Layer.new(parent)
  n.layer:SetSize(0, 0, 1)
  n.height = 0
  n.hidden = false
  return n
end

---@param _data any
---@param _changedOnly boolean? passed on to the children's rebuild
function Node:build(_data, _changedOnly) error("Node:build must be overridden (called on " .. tostring(self) .. ")") end

function Node:clear() self.layer:DeleteAll() end

---Clears this node and rebuilds its content from scratch.
---@param data any
---@param changedOnly boolean? leaves it be when data is what it already shows
---@see Node.clear
---@return boolean heightChanged
function Node:rebuild(data, changedOnly)
  if changedOnly and Util.same(data, self._drawn) then return false end
  self._drawn = data
  local prevHeight = self.height
  self:clear()
  self:build(data, changedOnly)
  self:_syncLayerHeight()
  local changed = self.height ~= prevHeight
  if changed and self.onHeightChanged then self:onHeightChanged() end
  return changed
end

---@param x integer
---@param y integer
function Node:setPos(x, y) self.layer:SetPos(x, y) end

---Show/hide without rebuilding.
---@see Container.restack
---@param visible boolean
function Node:setVisible(visible)
  local wasHidden = self.hidden
  self.hidden = not visible
  self.layer.hidden = self.hidden
  if self.hidden ~= wasHidden and self.onHeightChanged then self:onHeightChanged() end
end

---@return integer
function Node:stackHeight()
  if self.hidden then return 0 end
  return self.height
end

function Node:onRequirementsChanged() end
function Node:onStepChanged() end

function Node:destroy() self.layer:Destroy() end

---@param scroll table prettyui's scroll
---@param y integer The y of the parent, to add on to this component's y
---@param height integer The total height of the content
---@return nil
function Node:scrollToActive(scroll, y, height)
  y = math.max(0, y + self.layer.y - SCROLL_OFFSET)
  scroll:SetScrollPosition(y)
end

---@param height integer?
---@private
function Node:makeHoverable(height)
  local bg = ui.Rectangle.new(self.layer)
  if height then
    bg:SetSize(0, height, 1)
  else
    bg:SetSize(0, 0, 1, 1)
  end
  bg.fill = true
  bg.colour = Vector4.new(1, 1, 1, 0.2)
  bg.hidden = true

  self.layer:Subscribe(ui.Hook.ONMOUSEOVER, function() bg.hidden = false end)
  self.layer:Subscribe(ui.Hook.ONMOUSELEAVE, function() bg.hidden = true end)
end

---@param fun fun()
---@param height integer?
function Node:addOnClick(fun, height)
  self:makeHoverable(height)

  self.layer:Subscribe(ui.Hook.ONCLICK, fun)
end

---@protected
function Node:_syncLayerHeight() self.layer:SetHeight(self.height) end

return Node
