-- Quest-prerequisite requirement: "player has completed <quest>".
local Requirement = require("src/requirements/requirement")

---@class QuestRequirement: Requirement
---@field questConfigName string
local QuestRequirement = setmetatable({}, Requirement)
QuestRequirement.__index = QuestRequirement

---@generic T
---@param self T
---@param questConfigName string
---@param text string
---@return T
function QuestRequirement:new(questConfigName, text)
  local q = Requirement.new(self, text or questConfigName)
  q.questConfigName = questConfigName or ""

  local c = config.Quest[questConfigName or ""]
  if not c then log("[quest-req] invalid quest config name passed") end

  return q
end

--TODO: improve perf
function QuestRequirement:fromName(name)
  local configName
  for i = 0, 1000 do
    local idFromNum = id.Quest.FromID(i)
    local passed, specificQuest = pcall(function(id) return config.Quest[id] end, idFromNum)
    if not passed then goto loopend end

    if specificQuest.name == name then
      configName = specificQuest.configName
      break
    end
    ::loopend::
  end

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

function QuestRequirement:check() return self:state() == "completed" end

function QuestRequirement:indeterminate() return self:state() == "unknown" end

return QuestRequirement
