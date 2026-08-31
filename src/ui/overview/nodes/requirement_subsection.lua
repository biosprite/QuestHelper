local Container = require("src/ui/overview/core/container")
local Label = require("src/ui/overview/nodes/label")
local Layout = require("src/ui/layout")
local RequirementRow = require("src/ui/overview/nodes/requirement_row")
local Style = require("src/ui/style")

---The small subsection that is visible at the start of a new section
---@class RequirementSubsection: ContainerUI
---@field onSelect fun(name: string)?
---@field private _bg ui.Rectangle
local RequirementSubsection = setmetatable({}, Container)
RequirementSubsection.__index = RequirementSubsection

---@param parent ui.ComponentCollection
---@param onSelect fun(name: string)?
---@return RequirementSubsection
function RequirementSubsection:new(parent, onSelect)
  local c = Container.new(self, parent)
  c.onSelect = onSelect
  return c
end

---@param data { label: string, rows: ReqRow[], bg: boolean? }
function RequirementSubsection:build(data)
  self:clearChildren()
  if self.bg then self.bg:Destroy() end

  if #data.rows == 0 then
    self.height = 0
    return
  end

  if data.bg then
    self.bg = ui.Rectangle.new(self.layer)
    self.bg:SetSize(0, 0, 1)
    self.bg.fill = true
    self.bg.colour = Vector4.new(1, 1, 1, 0.1)
  end

  local label = Label:new(self.layer)
  self:addChild(label)
  label:rebuild({ text = data.label, cfg = Layout.subHeaderTxtCfg })

  local line = ui.Line.new(self.layer)
  line.colour = Vector4.new(1, 1, 1, 0.3)
  line:SetPos(0, label.height - 1)
  line:SetSize(0, 0, 1)
  line.width = 1

  for _, row in ipairs(data.rows) do
    local node = RequirementRow:new(self.layer)
    self:addChild(node)
    node:rebuild({ text = row.text, met = row.met })
    if self.onSelect then node:addOnClick(function() self.onSelect(row.text) end) end
  end

  self:restack()
  if data.bg then self.bg:SetHeight(self.height) end

  --TODO: handle normally instead of this hardcode
  self.height = self.height + Style.HEADER_MARGIN_Y
end

return RequirementSubsection
