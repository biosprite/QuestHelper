local ContentRoot = require("src/ui/overview/nodes/root")
local Style = require("src/ui/style")
local TitleBar = require("src/ui/overview/nodes/title")

---@class OverviewUI
---@field root ui.Layer
---@field helper Helper
---@field unloadHelper fun()
---@field selectHelper fun(name: string)
---@field showCurrentStep fun()?
---@field titleBar TitleBar
---@field scroll table # prettyui.Scrollbar
---@field contentRoot ContentRoot
---@field private _showMeta boolean
---@field private _gutter integer
local OverviewUI = {}
OverviewUI.__index = OverviewUI

---@param root ui.Layer
---@param helper Helper
---@param unloadHelper fun()
---@param selectHelper fun(name: string)
---@param showCurrentStep fun()?
---@return OverviewUI
function OverviewUI.new(root, helper, unloadHelper, selectHelper, showCurrentStep)
  local o = setmetatable({}, OverviewUI)
  o.root = root
  o.helper = helper
  o.unloadHelper = unloadHelper
  o.selectHelper = selectHelper
  o.showCurrentStep = showCurrentStep
  o._showMeta = helper:isComplete() or not helper:isStarted()

  o.titleBar = TitleBar:new(root)
  o.titleBar:setPos(0, 0)
  o.titleBar:rebuild(o:_titleBarData())

  o.scroll = prettyui.SimpleView.new(root, {
    x = Style.PAD_X,
    y = Style.HEADER_H + Style.HEADER_MARGIN_Y,
    width = -Style.PAD_X,
    widthAnchor = 1,
    height = -Style.HEADER_H - Style.HEADER_MARGIN_Y,
    heightAnchor = 1,
    contentHeight = root.height - Style.HEADER_H - Style.HEADER_MARGIN_Y + 1,
    scrollStep = 40,
  })

  o.contentRoot = ContentRoot:new(o.scroll.content, selectHelper)
  -- The scroll view starts 1px taller than its viewport, so the scrollbar is showing here.
  -- Measure its gutter now and keep it reserved while sections expand and collapse.
  o._gutter = o.scroll.width - o.scroll.content.width
  o.contentRoot.layer:SetWidth(o.scroll.content.width)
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
    onShowCurrentStep = self.showCurrentStep,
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
  local position = self.scroll.scrollY
  if self.contentRoot:onStepChanged() then
    self.contentRoot:scrollToActive(self.scroll)
  else
    self.scroll:SetScrollPosition(position)
  end

  self.titleBar:updatePercentage(self.helper:getPercentComplete())
end

---@param refreshText boolean?
function OverviewUI:onRequirementsChanged(refreshText)
  local position = self.scroll.scrollY
  self.contentRoot:onRequirementsChanged(refreshText)
  self.scroll:SetScrollPosition(position)
end

function OverviewUI:onRowsChanged()
  local position = self.scroll.scrollY
  self.contentRoot:onRowsChanged()
  self.scroll:SetScrollPosition(position)
end

function OverviewUI:relayout()
  self.scroll:Refresh()
  local width = self.scroll.width - self._gutter
  if width == self.contentRoot.layer.width then return end
  self.titleBar:fitTitle()
  self.contentRoot.layer:SetWidth(width)
  self:onRequirementsChanged(true)
end

function OverviewUI:onSettingsChanged()
  self.titleBar:updatePercentage(self.helper:getPercentComplete())
  self:onRequirementsChanged(true)
end

function OverviewUI:destroy()
  self.titleBar:destroy()
  self.contentRoot:destroy()
  self.scroll:Destroy()
end

return OverviewUI
