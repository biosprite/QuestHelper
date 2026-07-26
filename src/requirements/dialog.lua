local WidgetTextRequirement = require("src/requirements/widgettext")

---@class DialogRequirement: WidgetTextRequirement
---@field substrings string[]
local DialogRequirement = setmetatable({}, WidgetTextRequirement)
DialogRequirement.__index = DialogRequirement

local DIALOG_IDS = {
  id.Component.CHAT_V2_LEFT__CHAT_TEXT,
  id.Component.CHAT_V2_RIGHT__CHAT_TEXT,
}

---@generic T
---@param self T
---@param substrings string | string[]
---@param onlyVisible boolean?
---@param latch boolean?
---@return T
function DialogRequirement:new(substrings, onlyVisible, latch)
  substrings = type(substrings) == "table" and substrings or { substrings }

  local w = WidgetTextRequirement.new(self, "static", DIALOG_IDS, substrings, onlyVisible, latch)

  return w
end

return DialogRequirement
