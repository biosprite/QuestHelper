-- Quest-prerequisite requirement: "player has completed <quest>".
local Requirement = require("src/requirements/requirement")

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
for i = 0, 1000 do
  local idFromNum = id.Quest.FromID(i)
  local passed, specificQuest = pcall(function(id) return config.Quest[id] end, idFromNum)
  if not passed then goto continue end

  FROM_NAME[specificQuest.name] = specificQuest.configName
  ::continue::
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
