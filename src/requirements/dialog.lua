local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")

---@class DialogRequirement: WidgetTextRequirement
---@field substrings string[]
local DialogRequirement = setmetatable({}, WidgetTextRequirement)
DialogRequirement.__index = DialogRequirement

DialogRequirement.DIALOG_IDS = {
  id.Component.CHAT_V2_LEFT__CHAT_TEXT,
  id.Component.CHAT_V2_RIGHT__CHAT_TEXT,
  id.Component.CHAT_V3__CHAT_TEXT,
  id.Component.CHAT_V3_OVERLAY__CHAT_TEXT,
}

-- message box and item box text
DialogRequirement.MESSAGE_IDS = {
  id.Component.MESBOX_V2__MESBOX_TEXT,
  id.Component.OBJBOX_V2__OBJBOX_TEXT,
}

---@generic T
---@param self T
---@param substrings string | string[]
---@param onlyVisible boolean?
---@param latch boolean?
---@return T
function DialogRequirement:new(substrings, onlyVisible, latch)
  substrings = type(substrings) == "table" and substrings or { substrings }

  local w = WidgetTextRequirement.new(self, "static", DialogRequirement.DIALOG_IDS, substrings, onlyVisible, latch)

  return w
end

---Text in a box nobody speaks in
---@generic T
---@param self T
---@param substrings string | string[]
---@param onlyVisible boolean?
---@param latch boolean?
---@return T
function DialogRequirement:message(substrings, onlyVisible, latch)
  substrings = type(substrings) == "table" and substrings or { substrings }

  return WidgetTextRequirement.new(self, "static", DialogRequirement.MESSAGE_IDS, substrings, onlyVisible, latch)
end

---Use this to just check if a dialog is active, regardless which text is shown
---@generic T
---@param self T
---@param onlyVisible boolean?
---@param latch boolean?
---@return T
function DialogRequirement:active(onlyVisible, latch)
  local w = WidgetRequirement:new("static", DialogRequirement.DIALOG_IDS, onlyVisible, latch)
  return w
end

return DialogRequirement
