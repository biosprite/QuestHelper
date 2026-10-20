local TextLayout = require("src/ui/text_layout")

---@class Toast
---@field parent ui.ComponentCollection
---@field eventID string
local Toast = {}
Toast.__index = Toast

local nextID = 0
local HOLD_SECONDS, FADE_SECONDS = 4, 0.75

---@param parent ui.Layer
---@return table
function Toast.new(parent)
  nextID = nextID + 1
  return setmetatable({ parent = parent, eventID = "questhelper-toast-" .. nextID }, Toast)
end

---@param bringToFront boolean?
---@return nil
function Toast:layout(bringToFront)
  if not self.root then return end
  if not bringToFront and self.parentWidth == self.parent.width and self.parentHeight == self.parent.height then return end
  self.parentWidth, self.parentHeight = self.parent.width, self.parent.height
  local width = math.max(1, math.min(320, self.parent.width - 24))
  if width ~= self.width then
    self.width = width
    local textWidth = math.max(1, width - 20)
    self.height = TextLayout.measureWrapped(id.Font.MUSEO_SANS_15PT_REGULAR, self.text, textWidth) * 19 + 20
    self.root:SetSize(width, self.height)
    self.background:SetSize(width, self.height)
    self.border:SetSize(width, self.height)
    self.label:SetSize(textWidth, self.height - 20)
  end
  self.root:SetPos(math.floor((self.parent.width - width) / 2), math.max(0, self.parent.height - self.height - 12))
  self.root:MoveToFront()
end

---@param text string
---@return nil
function Toast:show(text)
  self:Destroy()
  self.text, self.elapsed = text, 0
  self.root = ui.Layer.new(self.parent)
  self.root.clickthrough = true
  self.background = ui.Rectangle.new(self.root)
  self.background.fill, self.background.rgba, self.background.clickthrough = true, 0x080808F2, true
  self.border = ui.Rectangle.new(self.root)
  self.border.fill, self.border.outlineThickness, self.border.rgba, self.border.clickthrough = false, 1, 0xCEC4A4FF, true
  self.label = ui.Text.new(self.root)
  self.label:SetPos(10, 10)
  self.label.font, self.label.content, self.label.rgba = id.Font.MUSEO_SANS_15PT_REGULAR, text, 0xE7D7B0FF
  self.label.maxLines, self.label.clickthrough = 0, true
  self:layout()
  Event.Draw.Subscribe(self.eventID, function(event)
    self.elapsed = self.elapsed + event.timeDeltaSecs
    if self.elapsed >= HOLD_SECONDS + FADE_SECONDS then
      self:Destroy()
      return
    end
    local alpha = math.min(1, (HOLD_SECONDS + FADE_SECONDS - self.elapsed) / FADE_SECONDS)
    self.background.alpha, self.border.alpha, self.label.alpha = alpha * 0.95, alpha, alpha
  end)
end

---@return nil
function Toast:Destroy()
  Event.Draw.Unsubscribe(self.eventID)
  if self.root then self.root:Destroy() end
  self.root, self.background, self.border, self.label, self.width = nil, nil, nil, nil, nil
  self.parentWidth, self.parentHeight = nil, nil
end

return Toast
