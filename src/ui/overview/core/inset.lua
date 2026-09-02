local ContainerUI = require("src/ui/overview/core/container")

---@class Inset: ContainerUI
---@field private _parent ui.ComponentCollection
---@field private _marginLeft integer
---@field private _marginRight integer
local Inset = setmetatable({}, ContainerUI)
Inset.__index = Inset

---@param parent ui.ComponentCollection
---@param marginLeft integer
---@param marginRight integer? defaults to 0
---@return Inset
function Inset:new(parent, marginLeft, marginRight)
  local n = ContainerUI.new(self, parent)
  n._parent = parent
  n._marginLeft = marginLeft
  n._marginRight = marginRight or 0
  n.layer:SetPos(marginLeft, 0)
  n:_syncWidth()
  return n
end

---@private
function Inset:_syncWidth() self.layer:SetWidth(self._parent.width - self._marginLeft - self._marginRight) end

---@param x integer
---@param y integer
function Inset:setPos(x, y)
  self:_syncWidth()
  self.layer:SetPos(x + self._marginLeft, y)
end

return Inset
