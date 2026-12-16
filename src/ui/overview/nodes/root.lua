local CompleteBanner = require("src/ui/overview/nodes/complete")
local Container = require("src/ui/overview/core/container")
local MetaPanel = require("src/ui/overview/nodes/meta_panel")
local SectionsList = require("src/ui/overview/nodes/section_list")

---Bears the responsibility of drawing the meta section, content and the 'complete' view
---@class ContentRoot: ContainerUI
---@field private _overrideComplete boolean Whether to show the helper regardless if it's already completed
---@field private _metaPanel MetaPanel
---@field private _body SectionsList|CompleteBanner|nil
---@field private _bodyIsComplete boolean?
---@field private _helper Helper?
---@field private _inset Inset
local ContentRoot = setmetatable({}, Container)
ContentRoot.__index = ContentRoot

---@param parent ui.ComponentCollection
---@param onSelect fun(name: string)
---@return ContentRoot
function ContentRoot:new(parent, onSelect)
  local c = Container.new(self, parent)

  c._metaPanel = MetaPanel:new(c.layer, onSelect)
  c:addChild(c._metaPanel)
  c._overrideComplete = false

  return c
end

---@param helper Helper
function ContentRoot:setHelper(helper)
  self._helper = helper
  self._metaPanel:rebuild(helper)
  self:_rebuildBody()
end

---@private
---@return boolean
function ContentRoot:_showsBanner() return not self._overrideComplete and self._helper:isComplete() end

---@private
function ContentRoot:_rebuildBody()
  local showBanner = self:_showsBanner()

  if self._body then self:removeChild(self._body) end
  if showBanner then
    local helper = self._helper --[[@as Helper]]
    local label = helper:getReplayAction()
    local replay = label and { label = label, onClick = function() helper:startReplay() end } or nil
    self._body = CompleteBanner:new(self.layer, function()
      self._overrideComplete = true
      self:_rebuildBody()
    end, helper:getCompletionNote(), replay)
  else
    self._body = SectionsList:new(self.layer)
  end
  self:addChild(self._body)
  self._bodyIsComplete = showBanner

  self._body:rebuild(self._helper)
  self:restack()
end

---@param visible boolean
function ContentRoot:setMetaVisible(visible)
  self._metaPanel:setVisible(visible)
  self:restack()
end

---@return boolean sectionChanged
function ContentRoot:onStepChanged()
  if self:_showsBanner() or self._bodyIsComplete then
    self:_rebuildBody()
    return false
  end

  return self._body and self._body:onStepChanged() or false
end

---@param refreshText boolean?
function ContentRoot:onRequirementsChanged(refreshText)
  self:beginBatch()
  self._metaPanel:onRequirementsChanged(refreshText)
  if self._body then self._body:onRequirementsChanged(refreshText) end
  self:endBatch()
end

---Rebuilds the section rows only, leaving the requirement panels alone
function ContentRoot:onRowsChanged()
  if not self._body then return end
  self:beginBatch()
  self._body:onRequirementsChanged(true)
  self:endBatch()
end

---@param scroll table
function ContentRoot:scrollToActive(scroll) self._body:scrollToActive(scroll, self.layer.y, self.layer.height) end

return ContentRoot
