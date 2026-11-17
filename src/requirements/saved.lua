-- Keeps a requirement met after the game stops saying so.

local Progress = require("src/core/progress")
local Requirement = require("src/requirements/requirement")

---@class SavedRequirement: Requirement
---@field name string
---@field requirement Requirement
---@field value any The value that is stored in PersistentDB, usually just true
---@field quest string?
---@field private _checked boolean We only have to check it at boot as we update our value on any change anyway
local SavedRequirement = setmetatable({}, Requirement)
SavedRequirement.__index = SavedRequirement

---@generic T
---@param self T
---@param name string Unique within the quest: it is the save's key.
---@param requirement Requirement
---@param quest string? The quest config name the save belongs to.
---@param value any? The value to store in the PersistentDB, defaulting to true
---@return T
function SavedRequirement:new(name, requirement, quest, value)
  local r = Requirement.new(self, name)
  r.name = name
  r.requirement = requirement
  r.quest = quest
  r.value = value == nil and true or value

  --means this step was already performed
  if Progress.get(r.quest, r:key()) == r.value then r._checked = true end

  return r
end

---@return string
---@private
function SavedRequirement:key() return "saved:" .. self.name end

---@return boolean
---@protected
function SavedRequirement:_check()
  if self._checked then return true end

  local res = self.requirement:check()
  if res then
    Progress.save(self.quest, self:key(), self.value)
    self._checked = true
  end

  return res
end

---Unmet again until its requirement is next met
---@return nil
function SavedRequirement:reset()
  Requirement.reset(self)
  self._checked = false
end

---@return boolean
function SavedRequirement:isDirty() return Requirement.isDirty(self) or self.requirement:isDirty() end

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
