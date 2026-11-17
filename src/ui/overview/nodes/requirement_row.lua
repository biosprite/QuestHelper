local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Settings = require("src/core/settings")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---@alias RequirementRowVariant "requirement" | "combat" | "reward"

---A row for requirements/rewards that automatically colours
---in case the requirement is met.
---Not suitable for skill requirements as those are usually rendered on a singular line
---@class RequirementRowData
---@field text string
---@field icon integer? Sprite
---@field item integer? Object, drawn as its inventory icon
---@field itemQty integer? Picks the icon of a stack, like a coin pile
---@field rightAlign string? For items
---@field met boolean?
---@field banked boolean?
---@field note string? drawn under the text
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
  local item = Settings.get("requirementIcons") and data.item or nil
  local s = (data.icon or item) and (self._sprite or ui.Sprite.new(self.layer)) or nil
  if s then
    self._sprite = s
    s:SetSize(Style.SPRITE_SIZE, Style.SPRITE_SIZE)
    s:SetX(x)
    if item then
      s:SetAssociatedObject(item)
      s.associatedObjectQuantity = data.itemQty or 1
      s.associatedObjectQuantityMode = ui.ObjectQuantityDisplayMode.NEVER
    else
      s.spriteID = data.icon
    end
    x = x + Style.SPRITE_SIZE + 2
  elseif self._sprite then
    self._sprite:Destroy()
    self._sprite = nil
  end

  local availableW = self.layer.width - x - rightAlignW - 20 -- the 20 here is such that there is always a gap between text and right align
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
  if data.note then
    height = height
      + TextLayout.drawWrapped(self.layer, Layout.detailCfg, x, height, self.layer.width - x, data.note, Style.Col.subhead, Style.LINE_H)
  end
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
