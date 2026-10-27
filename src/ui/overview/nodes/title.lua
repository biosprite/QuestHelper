local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Settings = require("src/core/settings")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

local SPRITE_SIZE = 16

---@class TitleBarData
---@field text string
---@field metaExpanded boolean
---@field onBack fun()
---@field onToggleMeta fun()
---@field onShowCurrentStep fun()?

---@class TitleBar: Node
---@field percentage ui.Text
---@field private _percentageWidth integer
---@field private _metaSprite ui.Sprite?
---@field private _stepButton table?
---@field private _title ui.Text
---@field private _titleText string
local TitleBar = setmetatable({}, Node)
TitleBar.__index = TitleBar

---@param parent ui.ComponentCollection
---@return TitleBar
function TitleBar:new(parent)
  local t = Node.new(self, parent)
  self._percentageWidth = utils.CalcTextWidth(Layout.txtCfg.font, "100%")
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

  local buttonsX = -SPRITE_SIZE
  if data.onShowCurrentStep then
    buttonsX = -2 * SPRITE_SIZE - 4
    self._stepButton = prettyui.SpriteButton.new(self.layer, "EYE", data.onShowCurrentStep, {
      x = buttonsX,
      y = -SPRITE_SIZE / 2,
      xAnchor = 1,
      yAnchor = 0.5,
      size = SPRITE_SIZE,
      tooltip = "Show current step",
    })
  end

  local percentage = ui.Text.new(self.layer)
  percentage:SetConfig(Layout.accentCfg)
  percentage:SetSize(self._percentageWidth, Layout.headerTxtHeight)
  percentage:SetPos(buttonsX - self._percentageWidth - 4, -Layout.txtHeight / 2, 1, 0.5)
  percentage.hidden = Settings.get("progress") == false
  self.percentage = percentage

  local title = ui.Text.new(self.layer)
  title:SetConfig(Layout.headerTxtCfg)
  title:SetSize(-(data.onShowCurrentStep and 3 or 2) * (SPRITE_SIZE + 4), Layout.headerTxtHeight, 1)
  title:SetPos(SPRITE_SIZE + 4, -Layout.headerTxtHeight / 2, 0, 0.5)
  title.alignHorizontal = ui.AlignMode.CENTRE
  title.clickthrough = true
  self._title = title
  self._titleText = data.text:upper():gsub("%s*%(MINIQUEST%)%s*", "")
  self:fitTitle()

  local line = ui.Line.new(self.layer)
  line:SetSize(0, 0, 1)
  line:SetPos(0, -1, 0, 1)
  line.width = 1
  line.colour = Layout.goldAccent

  self.height = Style.HEADER_H
end

---@return nil
function TitleBar:clear()
  if self._stepButton then
    self._stepButton:Destroy()
    self._stepButton = nil
  end
  Node.clear(self)
end

function TitleBar:fitTitle()
  local boxW = self._title.width
  -- The percentage sits inside the right end of the box, so the centred text gives up that much on each side.
  local room = self:percentageShown() and boxW - 2 * (self._percentageWidth + 4) or boxW
  self._title.content = TextLayout.truncate(Layout.headerTxtCfg.font, self._titleText, room)
end

---@private
---@return boolean shown the percentage is drawn; it has no text until the first update
function TitleBar:percentageShown() return not self.percentage.hidden and (self.percentage.content or "") ~= "" end

function TitleBar:updatePercentage(p)
  local wasShown = self:percentageShown()
  self.percentage.content = tostring(p) .. "%"
  self.percentage.hidden = Settings.get("progress") == false
  if self:percentageShown() ~= wasShown then self:fitTitle() end
end

---@return nil
function TitleBar:destroy()
  self:clear()
  Node.destroy(self)
end

---@param expanded boolean
function TitleBar:setMetaExpanded(expanded)
  if self._metaSprite then self._metaSprite.rotationRadians = expanded and 3 * math.pi / 2 or math.pi / 2 end
end

return TitleBar
