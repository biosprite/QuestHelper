local Label = require("src/ui/overview/nodes/label")
local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---@class SkillRequirementData
---@field text string
---@field icon integer
---@field met boolean?

---@alias SkillRequirementRowData SkillRequirementData[]

---A row that automatically colours the skill requirement. Positions
---the different elements horizontally rather than vertically
---@class SkillRequirementRow: Node
local SkillRequirementRow = setmetatable({}, Node)
SkillRequirementRow.__index = SkillRequirementRow

---@param parent ui.ComponentCollection
---@return SkillRequirementRow
function SkillRequirementRow:new(parent)
  local r = Node.new(self, parent)
  return r
end

---@param data {label: string, rows: SkillRequirementRowData}
function SkillRequirementRow:build(data)
  if not data.rows or #data.rows == 0 then
    self.height = 0
    return
  end

  local availableW = self.layer.width - Style.SCROLLBAR_MARGIN_X

  local label = Label:new(self.layer)
  label:rebuild({ text = data.label, cfg = Layout.subHeaderTxtCfg })

  local x = Style.X_BULLET
  local y = label.height

  for _, skill in ipairs(data.rows) do
    local lines = TextLayout.measureWrapped(Layout.txtCfg.font, skill.text, availableW - x - Style.SPRITE_SIZE - 2) -- 2 = margin
    if lines > 1 then
      x = Style.X_BULLET
      y = y + Style.SPRITE_SIZE
    end

    local s = ui.Sprite.new(self.layer)
    s.spriteID = skill.icon
    s:SetSize(Style.SPRITE_SIZE, Style.SPRITE_SIZE)
    s:SetPos(x, y)

    x = x + Style.SPRITE_SIZE + 2

    local _, w =
      TextLayout.drawWrapped(self.layer, Layout.txtCfg, x, y, availableW - x, skill.text, Style.metColour(skill.met), Style.SPRITE_SIZE)

    x = x + w + 16 -- + margin
  end

  self.height = y + Style.SPRITE_SIZE + Style.HEADER_MARGIN_Y
end

return SkillRequirementRow
