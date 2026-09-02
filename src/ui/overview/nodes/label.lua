local Layout = require("src/ui/layout")
local Node = require("src/ui/overview/core/node")
local Style = require("src/ui/style")
local TextLayout = require("src/ui/text_layout")

---A simple Node that is a wrapper for a Text component.
---TODO: we have kind of an unnecessary layer here, since it's always a
---singular text in a layer
---@class LabelData
---@field text string
---@field colour Vector4?
---@field cfg ui.TextDataConfig?
---@field x integer?

---@class Label: Node
local Label = setmetatable({}, Node)
Label.__index = Label

---@param parent ui.ComponentCollection
---@return Label
function Label:new(parent)
  local l = Node.new(self, parent)
  return l
end

---@param data LabelData
function Label:build(data)
  local x = data.x or 0
  local cfg = data.cfg or Layout.txtCfg
  local colour = data.colour or data.cfg.colour or Style.Col.subhead
  self.height = TextLayout.drawWrapped(self.layer, cfg, x, 0, self.layer.width - x, data.text, colour, Style.LINE_H)
end

return Label
