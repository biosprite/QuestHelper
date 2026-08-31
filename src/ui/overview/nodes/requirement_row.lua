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
---@field met boolean?
---@field variant RequirementRowVariant? defaults to "requirement"
---@field onSelect fun(data: any)?
---@field onSelectData any
---@see SkillRequirementRow

---@class RequirementRow: Node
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
    colour, swatchSize = Style.metColour(data.met), Style.SWATCH
  end

  local swatch = ui.Rectangle.new(self.layer)
  swatch:SetSize(swatchSize, swatchSize)
  swatch:SetPos(Style.X_SWATCH, Style.LINE_H / 2 - swatchSize / 2)
  swatch.fill = true
  swatch.colour = colour

  local availableW = self.layer.width - Style.X_BULLET
  local height = TextLayout.drawWrapped(
    self.layer,
    Layout.detailCfg,
    Style.X_BULLET,
    0,
    availableW,
    data.text,
    colour,
    Style.LINE_H,
    data.onSelect,
    data.onSelectData
  )

  self.height = height
end

return RequirementRow
