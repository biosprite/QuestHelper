local Node = require("src/ui/overview/core/node")

---A Node that owns a sequence of child Nodes and stacks them vertically.
---@class ContainerUI : Node
---@field protected _children Node[]
---@field private _batch boolean
local ContainerUI = setmetatable({}, Node)
ContainerUI.__index = ContainerUI

---@generic T
---@param self T
---@param parent ui.ComponentCollection
---@return T
function ContainerUI:new(parent)
  local c = Node.new(self, parent)
  c._children = {}
  c._batch = false
  return c
end

function ContainerUI:clear() end

---@param child Node
function ContainerUI:addChild(child)
  self._children[#self._children + 1] = child
  child.onHeightChanged = function() self:restack() end
end

function ContainerUI:clearChildren()
  for _, child in ipairs(self._children) do
    child:destroy()
  end
  self._children = {}
end

---@param child Node
function ContainerUI:removeChild(child)
  for i, c in ipairs(self._children) do
    if c == child then
      c.onHeightChanged = nil
      c:destroy()
      table.remove(self._children, i)
      return
    end
  end
end

function ContainerUI:beginBatch()
  self._batch = true
  self._heightAtBatchStart = self.height
end

function ContainerUI:endBatch()
  self._batch = false
  self:restack()
end

---Positions all (non-hidden) children self.height to the total.
function ContainerUI:restack()
  if self._batch then return end

  local prevHeight = self.height
  local y = 0
  for _, child in ipairs(self._children) do
    child:setPos(0, y)
    y = y + child:stackHeight()
  end
  self.height = y
  self:_syncLayerHeight()

  if self.height ~= prevHeight and self.onHeightChanged then self:onHeightChanged() end
end

return ContainerUI
