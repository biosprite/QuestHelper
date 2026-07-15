-- Quest-prerequisite requirement: "player has completed <quest>".
local Class = require("src/class")
local Requirement = require("src/requirements/requirement")

---@class (exact) QuestRequirement: Requirement
---@field super Requirement
---@field new fun(...): QuestRequirement
---@field questConfigName string
local QuestRequirement = Class(Requirement)

function QuestRequirement:init(questConfigName, text)
  QuestRequirement.super.init(self, text or questConfigName)
  self.questConfigName = questConfigName
end

---@return "completed" | "in_progress" | "not_started" | "unknown"
function QuestRequirement:state()
  local q = config.Quest[self.questConfigName]
  if not q then return "unknown" end

  if q.hasFinishedQuest then return "completed" end
  if q.hasStartedQuest then return "in_progress" end
  return "not_started"
end

function QuestRequirement:check() return self:state() == "completed" end

function QuestRequirement:indeterminate() return self:state() == "unknown" end

return QuestRequirement
