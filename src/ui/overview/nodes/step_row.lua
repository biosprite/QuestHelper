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
  local innerW = self.layer.width - Style.SCROLLBAR_MARGIN_X
  local y = 0

  if data.status == Style.StepStatus.CURRENT then
    local wrapLines = TextLayout.measureWrapped(Layout.txtCfg.font, data.text, innerW - Style.X_STEPTX)
    local bgHeight = Style.LINE_H * wrapLines

    local bg = ui.Rectangle.new(self.layer)
    bg:SetSize(innerW, bgHeight)
    bg:SetPos(Style.X_STEP, y)
    bg.fill = true
    bg.colour = palette.bg

    --TextLayout.drawWrapped(self.layer, Layout.txtCfg, Style.X_STEP, y, Style.X_STEPTX - Style.X_STEP, ">", palette.marker, Style.LINE_H)

    local textHeight =
      TextLayout.drawWrapped(self.layer, Layout.txtCfg, Style.X_STEPTX, y, innerW - Style.X_STEPTX, data.text, palette.text, Style.LINE_H)
    y = y + textHeight + Style.STEP_GAP
  elseif data.status == Style.StepStatus.DONE then
    local textHeight =
      TextLayout.drawWrapped(self.layer, Layout.txtCfg, Style.X_STEPTX, y, innerW - Style.X_STEPTX, data.text, palette.text, Style.LINE_H)
    y = y + textHeight + Style.STEP_GAP / 2
  else -- todo
    local textHeight =
      TextLayout.drawWrapped(self.layer, Layout.txtCfg, Style.X_STEPTX, y, innerW - Style.X_STEPTX, data.text, palette.text, Style.LINE_H)
    y = y + textHeight + Style.STEP_GAP
  end

  local divider = ui.Line.new(self.layer)
  divider:SetSize(innerW - Style.X_STEPTX, 0)
  divider:SetPos(Style.X_STEPTX, y)
  divider.width = 1
  divider.colour = Style.Col.divider
  y = y + 1 + Style.STEP_GAP / 2

  self.height = y
end

return StepRow
