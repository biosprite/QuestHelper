local Label = require("src/ui/overview/nodes/label")
local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")

---The small subsection that is visible at the start of a new section
---@class RequirementHeader: Node
---@field onClick fun()
---@field alwaysOpen boolean
---@field isSection boolean
local RequirementHeader = setmetatable({}, Node)
RequirementHeader.__index = RequirementHeader

---@param parent ui.ComponentCollection
---@param onClick fun()
---@param alwaysOpen boolean
---@param isSection boolean
---@return RequirementHeader
function RequirementHeader:new(parent, onClick, alwaysOpen, isSection)
  local c = Node.new(self, parent)
  c.alwaysOpen = alwaysOpen
  c.isSection = isSection
  c.onClick = onClick
  return c
end

---@param data { label: string, bg: boolean?, opened: boolean }
function RequirementHeader:build(data)
  local label = Label:new(self.layer)
  label:rebuild({ text = data.label, cfg = Layout.subHeaderTxtCfg, x = self.isSection and Style.PAD_X or 0 })
  self.height = label.height

  if not self.isSection then
    local line = ui.Line.new(self.layer)
    line.colour = Vector4.new(1, 1, 1, 0.5)
    line:SetPos(0, label.height + 1)
    line:SetSize(0, 0, 1)
    line.width = 1
    self.height = self.height + 2
  end

  if not self.alwaysOpen and data.opened then self:_buildTitleClick(data, label) end

  local margin = (self.alwaysOpen or data.opened) and Style.HEADER_MARGIN_Y or 0
  self.height = self.height + margin
end

---@param data { label: string, bg: boolean? }
---@param label Label
function RequirementHeader:_buildTitleClick(data, label)
  if data.bg then return end

  local bg = ui.Rectangle.new(self.layer)
  bg:SetSize(0, label.height, 1)
  bg.fill = true
  bg.colour = Vector4.new(1, 1, 1, 0.1)
  bg.hidden = true

  label.layer:Subscribe(ui.Hook.ONMOUSEOVER, function() bg.hidden = false end)
  label.layer:Subscribe(ui.Hook.ONMOUSELEAVE, function() bg.hidden = true end)
  label.layer:Subscribe(ui.Hook.ONCLICK, function() self.onClick() end)
end

return RequirementHeader
