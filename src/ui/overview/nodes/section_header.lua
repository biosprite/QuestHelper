local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")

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
  local innerW = self.layer.width - Style.SCROLLBAR_MARGIN_X

  self:addOnClick(self._onClick, Style.SECTION_H)
  -- local bg = ui.Rectangle.new(self.layer)
  -- bg:SetSize(innerW, Style.SECTION_H)
  -- bg:SetPos(0, 0)
  -- bg.fill = true
  -- bg.colour = palette.bg

  local accent = ui.Rectangle.new(self.layer)
  accent:SetSize(Style.SECTION_ACCENT_W, Style.SECTION_H)
  accent:SetPos(0, 0)
  accent.fill = true
  accent.colour = palette.text

  local label = ui.Text.new(self.layer)
  label:SetConfig(Layout.txtCfg)
  label:SetPos(Style.X_SECTX, 3)
  label:SetSize(innerW - Style.X_SECTX, Style.LINE_H)
  label.content = data.text:upper()
  label.colour = palette.text

  self.height = Style.SECTION_H + Style.HEADER_MARGIN_Y
end

return SectionHeader
