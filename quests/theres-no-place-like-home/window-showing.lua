local Requirement = require("src/requirements/requirement")

---Met while a window is on screen. The workbench window stays loaded while closed, so being there
---and visible is not enough.
---@class WindowShowing: Requirement
---@field private _window integer
local WindowShowing = setmetatable({}, { __index = Requirement })
WindowShowing.__index = WindowShowing

---@param text string
---@param window integer
---@return WindowShowing
function WindowShowing:new(text, window)
  local r = Requirement.new(self, text)
  r._window = window
  return r
end

function WindowShowing:_check()
  local c = ui.Interfaces:GetComponent(self._window)
  return c ~= nil and c.visibleGlobal and c.width > 0 and c.height > 0
end

return WindowShowing
