-- Keeps a requirement met after the game stops saying so.
--
-- Searching a window gives one line of chat. It scrolls away and no var
-- records it. The next login asks again. The first pass is saved here.

local Progress = require("src/core/progress")
local Requirement = require("src/requirements/requirement")

---@class SavedRequirement: Requirement
---@field name string
---@field requirement Requirement
---@field value any
---@field quest string?
local SavedRequirement = setmetatable({}, Requirement)
SavedRequirement.__index = SavedRequirement

---@generic T
---@param self T
---@param name string Unique within the quest: it is the save's key.
---@param requirement Requirement
---@param quest string? The quest config name the save belongs to.
---@param value any?
---@return T
function SavedRequirement:new(name, requirement, quest, value)
  local r = Requirement.new(self, name)
  r.name = name
  r.requirement = requirement
  r.quest = quest
  r.value = value == nil and true or value
  return r
end

---@return string
---@private
function SavedRequirement:key() return "saved:" .. self.name end

---@return boolean
---@protected
function SavedRequirement:_check()
  if Progress.get(self.quest, self:key()) ~= self.value and self.requirement:check() then
    Progress.save(self.quest, self:key(), self.value)
  end
  return Progress.get(self.quest, self:key()) == self.value
end

---@return boolean
function SavedRequirement:isDirty()
  self.requirement:isDirty()
  return Requirement.isDirty(self)
end

---@return nil
function SavedRequirement:register()
  Requirement.register(self)
  self.requirement:register()
end

---@return nil
function SavedRequirement:unregister()
  Requirement.unregister(self)
  self.requirement:unregister()
end

---@return string
function SavedRequirement:getDisplayText() return self.requirement:getDisplayText() end

return SavedRequirement
