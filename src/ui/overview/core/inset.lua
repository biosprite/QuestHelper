local ContainerUI = require("src/ui/overview/core/container")

---@class Inset: ContainerUI
---@field private _marginLeft integer
local Inset = setmetatable({}, ContainerUI)
Inset.__index = Inset

---@param parent ui.ComponentCollection
---@param marginLeft integer
---@param marginRight integer? defaults to 0
---@return Inset
function Inset:new(parent, marginLeft, marginRight)
  local n = ContainerUI.new(self, parent)
  n._marginLeft = marginLeft
  n.layer:SetPos(marginLeft, 0)
  n.layer:SetWidth(-marginLeft - (marginRight or 0), 1)
  return n
end

---@param x integer
---@param y integer
function Inset:setPos(x, y) self.layer:SetPos(x + self._marginLeft, y) end

return Inset
