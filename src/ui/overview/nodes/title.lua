local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")

local SPRITE_SIZE = 16

---@class TitleBarData
---@field text string
---@field metaExpanded boolean
---@field onBack fun()
---@field onToggleMeta fun()

---@class TitleBar: Node
---@field private _metaSprite ui.Sprite?
local TitleBar = setmetatable({}, Node)
TitleBar.__index = TitleBar

---@param parent ui.ComponentCollection
---@return TitleBar
function TitleBar:new(parent)
  local t = Node.new(self, parent)
  return t
end

---@param data TitleBarData
function TitleBar:build(data)
  local back = ui.Sprite.new(self.layer)
  back:SetSize(SPRITE_SIZE, SPRITE_SIZE)
  back:SetPos(0, -SPRITE_SIZE / 2, 0, 0.5)
  back.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4
  back.clickthrough = false
  back:Subscribe(ui.Hook.ONCLICK, function() data.onBack() end)
  back:Subscribe(ui.Hook.ONMOUSEOVER, function() back.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_3 end)
  back:Subscribe(ui.Hook.ONMOUSELEAVE, function() back.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4 end)

  local meta = ui.Sprite.new(self.layer)
  meta:SetSize(SPRITE_SIZE, SPRITE_SIZE)
  meta:SetPos(-SPRITE_SIZE, -SPRITE_SIZE / 2, 1, 0.5)
  meta.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4
  meta.rotationRadians = data.metaExpanded and 3 * math.pi / 2 or math.pi / 2
  meta.clickthrough = false
  meta:Subscribe(ui.Hook.ONCLICK, function() data.onToggleMeta() end)
  meta:Subscribe(ui.Hook.ONMOUSEOVER, function() meta.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_3 end)
  meta:Subscribe(ui.Hook.ONMOUSELEAVE, function() meta.spriteID = id.Sprite.AIF_PAGINATION_BUTTONS_4 end)
  self._metaSprite = meta

  local title = ui.Text.new(self.layer)
  title:SetConfig(Layout.headerTxtCfg)
  title:SetSize(-2 * (SPRITE_SIZE + 4), Layout.headerTxtHeight, 1)
  title:SetPos(SPRITE_SIZE + 4, -Layout.headerTxtHeight / 2, 0, 0.5)
  title.alignHorizontal = ui.AlignMode.CENTRE
  title.content = data.text:upper():gsub("%s*%(MINIQUEST%)%s*", "")
  title.clickthrough = true

  local line = ui.Line.new(self.layer)
  line:SetSize(0, 0, 1)
  line:SetPos(0, -1, 0, 1)
  line.width = 1
  line.colour = Layout.goldAccent

  self.height = Style.HEADER_H
end

---@param expanded boolean
function TitleBar:setMetaExpanded(expanded)
  if self._metaSprite then self._metaSprite.rotationRadians = expanded and 3 * math.pi / 2 or math.pi / 2 end
end

return TitleBar
