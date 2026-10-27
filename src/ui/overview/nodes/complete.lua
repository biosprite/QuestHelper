local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---Quest complete banner

---@class CompleteBanner: Node
---@field onClick fun() When clicked, should show the helper regardless of completion state
---@field note string?
---@field replay {label: string, onClick: fun()}?
local CompleteBanner = setmetatable({}, Node)
CompleteBanner.__index = CompleteBanner

---@param parent ui.ComponentCollection
---@param note string?
---@param replay {label: string, onClick: fun()}?
---@return CompleteBanner
function CompleteBanner:new(parent, onClick, note, replay)
  local c = Node.new(self, parent)
  c.onClick = onClick
  c.note = note
  c.replay = replay
  return c
end

---@param layer ui.Layer
---@param y number
---@param w number
---@param text string
---@param onClick fun()
---@return integer height
local function clickableLine(layer, y, w, text, onClick)
  local height = Style.LINE_H * TextLayout.measureWrapped(Layout.txtCfg.font, text, w)
  local c = ui.Text.new(layer)
  c:SetConfig(Layout.txtCfg)
  c:SetSize(0, height, 1)
  c:SetPos(0, y)
  c:AlignTo(ui.AlignMode.CENTRE)
  c.maxLines = 0
  c.content = text
  c:Subscribe(ui.Hook.ONCLICK, onClick)

  local bg = ui.Rectangle.new(layer)
  bg:SetSize(0, height, 1)
  bg:SetPos(0, y)
  bg.colour = Vector4.new(1, 1, 1, 0.2)
  bg.fill = true
  bg.hidden = true

  c:Subscribe(ui.Hook.ONMOUSEOVER, function() bg.hidden = false end)
  c:Subscribe(ui.Hook.ONMOUSELEAVE, function() bg.hidden = true end)
  return height
end

function CompleteBanner:build()
  local innerW = self.layer.width
  local y = 0

  local label = ui.Text.new(self.layer)
  label:SetConfig(Layout.txtCfg)
  label:SetPos(0, y)
  label:SetSize(0, Style.LINE_H, 1)
  label:AlignTo(ui.AlignMode.CENTRE)
  label.content = "QUEST COMPLETE!"
  label.colour = Style.Col.title

  y = y + Style.LINE_H * 2

  if self.note then
    y = y + TextLayout.drawWrapped(self.layer, Layout.txtCfg, 0, y, innerW, self.note, Style.Col.unknown, Style.LINE_H)
    y = y + Style.LINE_H
  end

  if self.replay then y = y + clickableLine(self.layer, y, innerW, self.replay.label, self.replay.onClick) end

  y = y + clickableLine(self.layer, y, innerW, "Click to see the helper regardless.", self.onClick)

  self.height = y
end

---@param refreshText boolean?
function CompleteBanner:onRequirementsChanged(refreshText)
  -- refreshText also marks a width change, which the wrapped text has to follow.
  if refreshText then self:rebuild() end
end

return CompleteBanner
