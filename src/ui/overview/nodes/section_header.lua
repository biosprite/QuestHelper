local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---@class SectionHeaderData
---@field text string
---@field status SectionStatus

---The title of each section with its background
---@class SectionHeader: Node
---@field private _onClick fun()
local SectionHeader = setmetatable({}, Node)
SectionHeader.__index = SectionHeader

---@param parent ui.ComponentCollection
---@param onClick fun()
---@return SectionHeader
function SectionHeader:new(parent, onClick)
  local s = Node.new(self, parent)
  s._onClick = onClick
  return s
end

---@param data SectionHeaderData
function SectionHeader:build(data)
  local palette = Style.SectionPalette[data.status]
  local text = data.text:upper()
  local textX = Style.SECTION_ACCENT_W + 4
  local textW = self.layer.width - textX
  local lines = TextLayout.measureWrapped(Layout.txtCfg.font, text, textW)
  local height = Style.SECTION_H + (lines - 1) * Style.LINE_H

  self:addOnClick(self._onClick, height)

  local accent = ui.Rectangle.new(self.layer)
  accent:SetSize(Style.SECTION_ACCENT_W, height)
  accent:SetPos(0, 0)
  accent.fill = true
  accent.colour = palette.text

  TextLayout.drawWrapped(self.layer, Layout.txtCfg, textX, 3, textW, text, palette.text, Style.LINE_H)

  local line = ui.Line.new(self.layer)
  line:SetSize(-Style.SECTION_ACCENT_W, 0, 1)
  line.width = 1
  line.colour = Layout.goldAccent
  line:SetPos(textX, height + 2)

  self.height = height + Style.HEADER_MARGIN_Y
end

return SectionHeader
