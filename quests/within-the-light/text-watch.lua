-- Keeps the step list up to date for a step that works out its instruction live (the light puzzle, the maze).
-- The step list only redraws when an active requirement turns dirty, so this hidden requirement turns dirty
-- whenever the step's text has changed.
local Requirement = require("src/requirements/requirement")

---@class TextWatch: Requirement
---@field step Step
---@field private _seen string?
local TextWatch = setmetatable({}, Requirement)
TextWatch.__index = TextWatch

---@param step Step
---@return TextWatch
function TextWatch:new(step)
  local r = Requirement.new(self, "") --[[@as TextWatch]]
  r.step = step
  r._seen = nil
  return r
end

---@return boolean
function TextWatch:_check() return true end

---@return boolean
function TextWatch:isDirty()
  local text = self.step:getText()
  local now = type(text) == "table" and text[1] or nil
  if now == self._seen then return false end
  self._seen = now
  return true
end

---@return boolean
function TextWatch:shouldDisplay() return false end

return TextWatch
