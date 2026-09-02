local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---@class StepRowData
---@field text string
---@field status StepStatus

---A singular step entry, taking care of styling in case it's a step in the future, past or current
---@class StepRow: Node
local StepRow = setmetatable({}, Node)
StepRow.__index = StepRow

---@param parent ui.ComponentCollection
---@return StepRow
function StepRow:new(parent)
  local s = Node.new(self, parent)
  return s
end

---@param data StepRowData
function StepRow:build(data)
  local palette = Style.StepPalette[data.status]
  local innerW = self.layer.width
  local y = 0

  if data.status == Style.StepStatus.CURRENT then
    local wrapLines = TextLayout.measureWrapped(Layout.txtCfg.font, data.text, innerW)
    local bgHeight = Style.LINE_H * wrapLines + Style.CURR_STEP_PAD

    local bg = ui.Rectangle.new(self.layer)
    bg:SetSize(innerW, bgHeight)
    bg:SetPos(0, y)
    bg.fill = true
    bg.colour = palette.bg

    local textHeight = TextLayout.drawWrapped(
      self.layer,
      Layout.txtCfg,
      Style.CURR_STEP_PAD / 2,
      y + Style.CURR_STEP_PAD / 2,
      innerW - Style.CURR_STEP_PAD,
      data.text,
      palette.text,
      Style.LINE_H
    )
    y = y + textHeight + Style.STEP_GAP / 2 + Style.CURR_STEP_PAD
  elseif data.status == Style.StepStatus.DONE then
    local textHeight = TextLayout.drawWrapped(self.layer, Layout.txtCfg, 0, y, innerW, data.text, palette.text, Style.LINE_H)
    y = y + textHeight + Style.STEP_GAP / 2
  else
    local textHeight = TextLayout.drawWrapped(self.layer, Layout.txtCfg, 0, y, innerW, data.text, palette.text, Style.LINE_H)
    y = y + textHeight + Style.STEP_GAP
  end

  local divider = ui.Line.new(self.layer)
  divider:SetSize(innerW, 0)
  divider:SetPos(0, y)
  divider.width = 1
  divider.colour = Style.Col.divider
  y = y + 1 + Style.STEP_GAP / 2

  self.height = y
end

return StepRow
