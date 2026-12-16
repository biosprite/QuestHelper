local Container = require("src/ui/overview/core/container")
local Inset = require("src/ui/overview/core/inset")
local RequirementSubsection = require("src/ui/overview/nodes/requirement_subsection")
local SectionHeader = require("src/ui/overview/nodes/section_header")
local StepList = require("src/ui/overview/nodes/step_list")
local Style = require("src/ui/style")

---@class SectionNodeData
---@field header string
---@field status SectionStatus
---@field showRequirements boolean false when there's only one section total, then we don't want to repeat reqs again
---@field itemsNeeded ReqRow[]
---@field recommended ReqRow[]
---@field steps StepRowData[]
---@field sectionActive boolean

---The combination of a section title with a section list
---@class SectionNode: ContainerUI
---@field lastData SectionNodeData
---@field opened boolean Whether the user has manually clicked to open the section
---@field private _header SectionHeader
---@field private _itemsNeeded RequirementSubsection
---@field private _recommended RequirementSubsection
---@field private _stepList StepList
local SectionNode = setmetatable({}, Container)
SectionNode.__index = SectionNode

---@param parent ui.ComponentCollection
---@return SectionNode
function SectionNode:new(parent)
  local c = Container.new(self, parent)

  c._itemsNeeded = RequirementSubsection:new(c.layer, nil, { alwaysOpen = true, isSection = true })
  c._recommended = RequirementSubsection:new(c.layer, nil, { alwaysOpen = true, isSection = true })
  c.opened = false
  c._header = SectionHeader:new(c.layer, function()
    c.opened = not c.opened
    if c.lastData then c:rebuild(c.lastData) end
  end)

  c:addChild(c._header)
  c:addChild(c._itemsNeeded)
  c:addChild(c._recommended)
  local inset = Inset:new(c.layer, Style.STEP_MARGIN_X)
  c._stepList = StepList:new(inset.layer)
  inset:addChild(c._stepList)
  c:addChild(inset)

  return c
end

---@param data SectionNodeData
---@param changedOnly boolean?
function SectionNode:build(data, changedOnly)
  self.lastData = data

  self._header:rebuild({ text = data.header, status = data.status }, changedOnly)

  local open = self.opened or data.sectionActive

  if data.showRequirements then
    self._itemsNeeded:setVisible(open)
    self._itemsNeeded:rebuild({ label = "Items needed:", rows = data.itemsNeeded, bg = true }, changedOnly)
    self._recommended:setVisible(open)
    self._recommended:rebuild({ label = "Recommended:", rows = data.recommended, bg = true }, changedOnly)
  else
    self._itemsNeeded:setVisible(false)
    self._recommended:setVisible(false)
  end

  self._stepList:setVisible(open)
  self._stepList:rebuild(data.steps, changedOnly)

  self:restack()
end

---@param scroll table
---@param y integer
---@param height integer
---@return nil
function SectionNode:scrollToActive(scroll, y, height) self._header:scrollToActive(scroll, y + self.layer.y, height) end

return SectionNode
