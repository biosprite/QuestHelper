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
---@field sprites Sprite[]
local SkillRequirementRow = setmetatable({}, Node)
SkillRequirementRow.__index = SkillRequirementRow

---@param parent ui.ComponentCollection
---@return SkillRequirementRow
function SkillRequirementRow:new(parent)
  local r = Node.new(self, parent)
  r.sprites = {}
  return r
end

---@param data {label: string, rows: SkillRequirementRowData}
function SkillRequirementRow:build(data)
  -- clear() already deleted the last ones
  self.sprites = {}
  if not data.rows or #data.rows == 0 then
    self.height = 0
    return
  end

  local availableW = self.layer.width

  local label = Label:new(self.layer)
  label:rebuild({ text = data.label, cfg = Layout.subHeaderTxtCfg })

  local x = 0
  local y = label.height + Style.HEADER_MARGIN_Y

  local line = ui.Line.new(self.layer)
  line.colour = Vector4.new(1, 1, 1, 0.3)
  line:SetPos(0, label.height - 1)
  line:SetSize(0, 0, 1)
  line.width = 1

  for _, skill in ipairs(data.rows) do
    local lines = TextLayout.measureWrapped(Layout.txtCfg.font, skill.text, availableW - x - Style.SPRITE_SIZE - 2) -- 2 = margin
    if lines > 1 then
      x = 0
      y = y + Style.SPRITE_SIZE
    end

    local s = ui.Sprite.new(self.layer)
    s.spriteID = skill.icon
    s:SetSize(Style.SPRITE_SIZE, Style.SPRITE_SIZE)
    s:SetPos(x, y)
    self.sprites[#self.sprites + 1] = s

    x = x + Style.SPRITE_SIZE + 2

    local _, w =
      TextLayout.drawWrapped(self.layer, Layout.txtCfg, x, y, availableW - x, skill.text, Style.metColour(skill.met), Style.SPRITE_SIZE)

    x = x + w + 16 -- + margin
  end

  self.height = y + Style.SPRITE_SIZE + Style.HEADER_MARGIN_Y
end

function SkillRequirementRow:destroy()
  Node.destroy(self)
  for i, s in ipairs(self.sprites) do
    s:Destroy()
    self.sprites[i] = nil
  end
end

return SkillRequirementRow
