local Scroll = {}
Scroll.__index = Scroll
local HOOK_ID = "questhelper:bank-scroll"

---@param viewport ui.ComponentCollection
---@return table?
function Scroll.new(viewport)
  local parent = viewport.parent
  if not parent then return nil end
  local native
  parent:IterateStaticComponents(function(child)
    if
      child ~= viewport
      and child.x == viewport.x + viewport.width
      and child.y == viewport.y
      and child.height == viewport.height
      and child.width > 0
      and child.width < viewport.width
    then
      native = child
      return true
    end
    return false
  end)
  if not native then return nil end
  local self = setmetatable({ viewport = viewport, native = native, hidden = native.hidden }, Scroll)
  self.view = prettyui.SimpleView.new(parent, {
    x = native.x,
    y = native.y,
    width = native.width,
    height = viewport.height,
    contentHeight = viewport.scrollHeight,
  })
  self.view.onLayout = function(view) viewport:SetScrollPos(viewport.scrollX, view.scrollY) end
  self.onWheel = function(_, delta)
    self.view:SetScrollPosition(viewport.scrollY + delta * 32)
    return false
  end
  self:Bind(viewport)
  return self
end

---@param component ui.Component
---@return nil
function Scroll:Bind(component) component:Subscribe(ui.Hook.ONSCROLLWHEEL, HOOK_ID, self.onWheel) end

---@param component ui.Component
---@return nil
function Scroll:Unbind(component) component:Unsubscribe(ui.Hook.ONSCROLLWHEEL, HOOK_ID) end

---@return nil
function Scroll:Update()
  local y = self.viewport.scrollY
  self.native.hidden = true
  self.view.root:SetPos(self.native.x, self.native.y)
  self.view:SetSize(self.native.width, self.viewport.height)
  self.view:SetContentHeight(self.viewport.scrollHeight)
  self.view:SetScrollPosition(y)
end

---@return nil
function Scroll:Sync()
  if self.view.scrollY ~= self.viewport.scrollY then self.view:SetScrollPosition(self.viewport.scrollY) end
end

---@return nil
function Scroll:Destroy()
  self:Unbind(self.viewport)
  self.view:Destroy()
  local current = ui.Interfaces:GetComponent(self.native.interfaceID, self.native.staticID)
  if current == self.native and self.native.hidden then self.native.hidden = self.hidden end
end

return Scroll
