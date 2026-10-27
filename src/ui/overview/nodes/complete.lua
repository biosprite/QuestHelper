local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---Quest complete banner

---@class CompleteBanner: Node
---@field onClick fun() When clicked, should show the helper regardless of completion state
local CompleteBanner = setmetatable({}, Node)
CompleteBanner.__index = CompleteBanner

---@param parent ui.ComponentCollection
---@return CompleteBanner
function CompleteBanner:new(parent, onClick)
  local c = Node.new(self, parent)
  c.onClick = onClick
  return c
end

function CompleteBanner:build()
  local y = 0

  local label = ui.Text.new(self.layer)
  label:SetConfig(Layout.txtCfg)
  label:SetPos(0, y)
  label:SetSize(0, Style.LINE_H, 1)
  label:AlignTo(ui.AlignMode.CENTRE)
  label.content = "QUEST COMPLETE!"
  label.colour = Style.Col.title

  y = y + Style.LINE_H * 2

  local text = "Click to see the helper regardless."
  local height = Style.LINE_H * TextLayout.measureWrapped(Layout.txtCfg.font, text, self.layer.width)

  local c = ui.Text.new(self.layer)
  c:SetConfig(Layout.txtCfg)
  c:SetSize(0, height, 1)
  c:SetPos(0, y)
  c:AlignTo(ui.AlignMode.CENTRE)
  c.maxLines = 0
  c.content = text
  c:Subscribe(ui.Hook.ONCLICK, self.onClick)

  local bg = ui.Rectangle.new(self.layer)
  bg:SetSize(0, height, 1)
  bg:SetPos(0, y)
  bg.colour = Vector4.new(1, 1, 1, 0.2)
  bg.fill = true
  bg.hidden = true

  c:Subscribe(ui.Hook.ONMOUSEOVER, function() bg.hidden = false end)
  c:Subscribe(ui.Hook.ONMOUSELEAVE, function() bg.hidden = true end)

  y = y + height

  self.height = y
end

---@param refreshText boolean?
function CompleteBanner:onRequirementsChanged(refreshText)
  -- refreshText also marks a width change, which the wrapped text has to follow.
  if refreshText then self:rebuild() end
end

return CompleteBanner
