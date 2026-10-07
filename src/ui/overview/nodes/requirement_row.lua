local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---@alias RequirementRowVariant "requirement" | "combat" | "reward"

---A row for requirements/rewards that automatically colours
---in case the requirement is met.
---Not suitable for skill requirements as those are usually rendered on a singular line
---@class RequirementRowData
---@field text string
---@field icon integer? Sprite
---@field rightAlign string? For items
---@field met boolean?
---@field banked boolean?
---@field variant RequirementRowVariant? defaults to "requirement"
---@field onSelect fun(data: any)?
---@field onSelectData any
---@see SkillRequirementRow

---@class RequirementRow: Node
---@field private _sprite Sprite?
local RequirementRow = setmetatable({}, Node)
RequirementRow.__index = RequirementRow

---@param parent ui.ComponentCollection
---@return RequirementRow
function RequirementRow:new(parent)
  local r = Node.new(self, parent)
  return r
end

---@param data RequirementRowData
function RequirementRow:build(data)
  local variant = data.variant or "requirement"
  local colour, swatchSize
  if variant == "combat" then
    colour, swatchSize = Style.Col.unknown, Style.SWATCH
  elseif variant == "reward" then
    colour, swatchSize = Style.Col.reward, 4
  else
    colour, swatchSize = data.banked and Style.NOTE or Style.metColour(data.met), Style.SWATCH
  end

  local swatch = ui.Rectangle.new(self.layer)
  swatch:SetSize(swatchSize, swatchSize)
  swatch:SetPos(0, Style.LINE_H / 2 - swatchSize / 2)
  swatch.fill = true
  swatch.colour = colour

  local rightAlignW = Style.RIGHTALIGN_W
  if data.rightAlign then
    rightAlignW = math.max(rightAlignW, TextLayout.measureWrapped(Layout.detailCfg.font, data.rightAlign, math.huge))
    local rightAlign = ui.Text.new(self.layer)
    rightAlign:SetConfig(Layout.detailCfg)
    rightAlign:SetPos(self.layer.width - rightAlignW, 0)
    rightAlign:SetSize(rightAlignW, Style.LINE_H)
    rightAlign.content = data.rightAlign
    rightAlign.maxLines = 1
    rightAlign.colour = colour
    rightAlign.alignVertical = ui.AlignMode.BOTTOMRIGHT
  end

  local x = Style.X_BULLET
  if data.icon then
    if not self._sprite then
      local s = ui.Sprite.new(self.layer)
      s:SetSize(Style.SPRITE_SIZE, Style.SPRITE_SIZE)
      s:SetX(x)
      s.spriteID = data.icon
      x = x + Style.SPRITE_SIZE + 2
      self._sprite = s
    else
      self._sprite:SetX(x)
    end
  end

  local availableW = self.layer.width - Style.X_BULLET - rightAlignW - 20 -- the 20 here is such that there is always a gap between text and right align
  local height = TextLayout.drawWrapped(
    self.layer,
    Layout.detailCfg,
    x,
    0,
    availableW,
    data.text,
    colour,
    Style.LINE_H,
    data.onSelect,
    data.onSelectData
  )
  self.height = height + Style.MARGIN_Y_GENERAL
end

function RequirementRow:destroy()
  Node.destroy(self)

  if self._sprite then
    self._sprite:Destroy()
    self._sprite = nil
  end
end

return RequirementRow
