local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")

---@class OpenButton: Node
local OpenButton = setmetatable({}, Node)
OpenButton.__index = OpenButton

---@param parent ui.ComponentCollection
---@return OpenButton
function OpenButton:new(parent)
  local t = Node.new(self, parent)
  return t
end

---@param onClick fun()
function OpenButton:build(onClick)
  local btn = ui.Button.new(self.layer)
  btn:SetPos(0, Style.HEADER_MARGIN_Y)
  btn.label = "Open"
  btn:Subscribe(ui.Hook.ONBUTTONPRESSED, onClick)
  btn.stylesheetID = id.StyleSheet.BUTTON_DEFAULT
  btn:SetSize(utils.CalcTextWidth(btn.text.font, btn.label) + Style.BUTTON_PAD_X * 2, Style.BUTTON_H)

  self.height = Style.BUTTON_H + Style.HEADER_MARGIN_Y * 2
end

return OpenButton
