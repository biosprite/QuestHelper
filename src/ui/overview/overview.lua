local ContentRoot = require("src/ui/overview/nodes/root")
local Style = require("src/ui/style")
local TitleBar = require("src/ui/overview/nodes/title")

---@class OverviewUI
---@field root ui.Layer
---@field helper Helper
---@field unloadHelper fun()
---@field selectHelper fun(name: string)
---@field titleBar TitleBar
---@field scroll table # prettyui.Scrollbar
---@field contentRoot ContentRoot
---@field private _showMeta boolean
local OverviewUI = {}
OverviewUI.__index = OverviewUI

---@param root ui.Layer
---@param helper Helper
---@param unloadHelper fun()
---@param selectHelper fun(name: string)
---@return OverviewUI
function OverviewUI.new(root, helper, unloadHelper, selectHelper)
  local o = setmetatable({}, OverviewUI)
  o.root = root
  o.helper = helper
  o.unloadHelper = unloadHelper
  o.selectHelper = selectHelper
  o._showMeta = helper:isComplete() or not helper:isStarted()

  o.titleBar = TitleBar:new(root)
  o.titleBar:setPos(0, 0)
  o.titleBar:rebuild(o:_titleBarData())

  o.scroll = prettyui.SimpleView.new(root, {
    x = Style.PAD_X,
    y = Style.HEADER_H + Style.HEADER_MARGIN_Y,
    width = root.width - Style.PAD_X * 2,
    height = root.height - Style.HEADER_H - Style.HEADER_MARGIN_Y,
    contentHeight = root.height - Style.HEADER_H - Style.HEADER_MARGIN_Y + 1,
    scrollStep = 40,
  })

  --TODO: scroll bar uses its own width as available so we must substract scrollbar margin
  --everywhere where we need the 'available width'
  o.contentRoot = ContentRoot:new(o.scroll.content, selectHelper)
  o.contentRoot.onHeightChanged = function(node) o.scroll:SetContentHeight(node.height) end

  o.contentRoot:setMetaVisible(o._showMeta)
  o.contentRoot:setHelper(o.helper)

  o.titleBar.layer:MoveToFront()

  return o
end

---@return TitleBarData
function OverviewUI:_titleBarData()
  return {
    text = self.helper.name,
    metaExpanded = self._showMeta,
    onBack = function() self.unloadHelper() end,
    onToggleMeta = function() self:_onMetaToggleClicked() end,
  }
end

function OverviewUI:_onMetaToggleClicked()
  self._showMeta = not self._showMeta
  self.titleBar:setMetaExpanded(self._showMeta)
  self.contentRoot:setMetaVisible(self._showMeta)
end

---@param helper Helper
function OverviewUI:onHelperChanged(helper)
  self.helper = helper
  self._showMeta = helper:isComplete() or not helper:isStarted()

  self.titleBar:rebuild(self:_titleBarData())
  self.contentRoot:setHelper(helper)
  self.contentRoot:setMetaVisible(self._showMeta)
end

---Current leaf/step advanced.
function OverviewUI:onStepChanged()
  self.contentRoot:onStepChanged()
  self.contentRoot:scrollToActive(self.scroll)
end

function OverviewUI:onRequirementsChanged() self.contentRoot:onRequirementsChanged() end

function OverviewUI:destroy()
  self.titleBar:destroy()
  self.contentRoot:destroy()
  self.scroll:Destroy()
end

return OverviewUI
