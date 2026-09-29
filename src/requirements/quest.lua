-- Quest-prerequisite requirement: "player has completed <quest>".
local Requirement = require("src/requirements/requirement")
local enum = config.Enum.QL4_QUESTS

---@class QuestRequirement: Requirement
---@field name string
---@field questConfigName string
local QuestRequirement = setmetatable({}, Requirement)
QuestRequirement.__index = QuestRequirement

---@generic T
---@param self T
---@param questConfigName string
---@param name string
---@return T
function QuestRequirement:new(questConfigName, name)
  questConfigName = questConfigName or ""
  local q = Requirement.new(self, name or questConfigName)
  q.questConfigName = questConfigName
  q.name = name or questConfigName

  local c = config.Quest[questConfigName]
  if not c then
    log("[quest-req] invalid quest config name passed: " .. questConfigName)
  else
    q.name = c.name
  end

  return q
end

local FROM_NAME = {}
for _, vs in ipairs(enum.values) do
  local quest = vs[2]
  FROM_NAME[quest.name] = quest.configName
end

function QuestRequirement:fromName(name)
  local configName = FROM_NAME[name]
  return self:new(configName, name)
end

---@return "completed" | "in_progress" | "not_started" | "unknown"
function QuestRequirement:state()
  local q = config.Quest[self.questConfigName]
  if not q then return "unknown" end

  if q.hasFinishedQuest then return "completed" end
  if q.hasStartedQuest then return "in_progress" end
  return "not_started"
end

function QuestRequirement:_check() return self:state() == "completed" end

function QuestRequirement:indeterminate() return self:state() == "unknown" end

return QuestRequirement
