local Helper = require("src/core/helper")
local Progress = require("src/core/progress")
local QuestRequirement = require("src/requirements/quest")
local SavedRequirement = require("src/requirements/saved")
local Types = require("src/types")
local UI = require("src/ui/main")

---@class QuestHelper: Helper
---@field eventRequirements Requirement[]
---@field questConfigName string?
---@field questConfig QuestTypeConfig?
---@field masterQuestVar MasterQuestVarPlayer?
---
---@field private _currentVarValue integer? The master var value, changed upon Event.VarTransmit
---@field protected _varQuestEndState integer
---@field private _savePoints {value: integer, req: Requirement}[]? Step values for a quest with no var
---@field private _running boolean
---@field private _stepKeys integer[] The step keys sorted, so we can iterate over them
---@field private _keyIndex table<integer, integer> A reverse lookup for _stepKeys
local QuestHelper = setmetatable({}, Helper)
QuestHelper.__index = QuestHelper

local SAVE_POINT = "step"

---@param mask integer
---@return integer
local function getShift(mask) return mask ~= 0 and math.floor(math.log(mask & -mask, 2)) or 0 end

---@generic T: QuestHelper
---@param self T
---@param name string
---@param configName string
---@return T
function QuestHelper:new(name, configName)
  name = name or "Unknown Quest"

  local q = Helper.new(self, name)

  q.name = name
  q.questConfigName = configName
  q.eventRequirements = {}
  q._running = false
  q._currentVarValue = 0
  q._varQuestEndState = math.maxinteger

  if not configName then
    log(formatStr("[quest-helper] WARN: quest {} provided no config, automatic tracking will not work", name))
    return q
  end

  q.questConfig = config.Quest[configName]

  if not q.questConfig then
    log(formatStr("[quest-helper] WARN: quest {} provided invalid config, automatic tracking will not work", name))
    return q
  end

  local vars = q.questConfig.masterQuestVars
  if not vars or #vars ~= 1 then
    log(formatStr("[quest-helper] no vars found for quest {}, automatic tracking will not work", name))
    return q
  end

  q.masterQuestVar = vars[1]

  local v = q.masterQuestVar.varPlayer
  q._varQuestEndState = q.masterQuestVar.endState

  q._currentVarValue = v.value

  return q
end

---@return VarType?
function QuestHelper:getProgressVar() return self.masterQuestVar and self.masterQuestVar.varPlayer or nil end

---@param value integer
---@return integer
function QuestHelper:normalizeProgress(value) return value end

---Evidence the quest has reached one of its step keys, for a quest no var reports on.
---A value above the last step key reads as complete, as a var past its end state does.
---@param value integer
---@param requirement Requirement
---@return QuestHelper
function QuestHelper:addSavePoint(value, requirement)
  self._savePoints = self._savePoints or {}
  self._savePoints[#self._savePoints + 1] = { value = value, req = requirement }
  table.sort(self._savePoints, function(a, b) return a.value < b.value end)
  return self
end

---Wraps a requirement so it stays met for this quest once met.
---@param name string Unique within the quest: it is the save's key.
---@param requirement Requirement
---@param value any?
---@return SavedRequirement
function QuestHelper:remember(name, requirement, value) return SavedRequirement:new(name, requirement, self.questConfigName, value) end

---@return integer
---@private
function QuestHelper:savedProgress() return Progress.get(self.questConfigName, SAVE_POINT) or 0 end

---The var is the authority. Reading zero means the quest was reset, and reading past
---the save means the var now covers that ground on its own.
---@param value integer
---@return nil
---@private
function QuestHelper:reconcileSave(value)
  if not self._savePoints then return end
  local saved = self:savedProgress()
  if saved == 0 then return end
  if value == 0 or value >= saved then Progress.forget(self.questConfigName) end
end

---The furthest save point with its evidence in, written down so a reload keeps it.
---@return nil
---@private
function QuestHelper:readSavePoints()
  if not self._savePoints then return end
  local at = self._currentVarValue
  local reached = math.max(at, self:savedProgress())
  for _, point in ipairs(self._savePoints) do
    if point.value > reached and point.req:check() then reached = point.value end
  end
  if reached == at then return end

  self._currentVarValue = reached
  Progress.save(self.questConfigName, SAVE_POINT, reached)
  self:syncToVar()
end

---@return nil
function QuestHelper:subscribeProgress()
  local v = self:getProgressVar()
  if not v then return end
  local bitShift = v.isVarBit and getShift(v.varBitMask) or nil
  Event.VarTransmit.Subscribe("var-" .. self.name, function(e)
    local value
    if e.var.configName == v.configName then
      value = e.newValue
    elseif bitShift and v.baseVar and e.var.configName == v.baseVar.configName then
      local oldMasked = (e.oldValue & v.varBitMask) >> bitShift
      local newMasked = (e.newValue & v.varBitMask) >> bitShift
      if oldMasked == newMasked then return end
      value = newMasked
    else
      return
    end
    value = self:normalizeProgress(value)
    self:reconcileSave(value)
    if value == self._currentVarValue then return end
    self._currentVarValue = value
    self:syncToVar()
  end)
end

---@param configName string
---@param fallbackName string? Shown when the quest has no config entry (e.g. miniquests/activities)
---@return HelperInfo
function QuestHelper.getHelperInfo(configName, fallbackName)
  ---@type HelperInfo
  local info = {
    name = fallbackName or "Unknown",
    alphabeticName = fallbackName or "Unknown",
    state = Types.HelperState.UNKNOWN,
  }

  local q = config.Quest[configName or ""]
  if not q then return info end

  info.alphabeticName = q.sortName or "alphabeticName error"
  info.name = q.name or "name error"

  if q.hasFinishedQuest then
    info.state = Types.HelperState.COMPLETED
  elseif q.hasStartedQuest then
    info.state = Types.HelperState.IN_PROGRESS
  else
    info.state = Types.HelperState.NOT_STARTED
  end

  return info
end

function QuestHelper:getAlphabeticName()
  if not self.questConfig then return self.name end
  return self.questConfig.sortName
end

function QuestHelper:setupZones() end
function QuestHelper:setupRequirements() end
function QuestHelper:setupConditions() end
function QuestHelper:setupSteps() end

---@return Step[]
function QuestHelper:loadSteps() return {} end

---@return Reward[]
function QuestHelper:getRewards() return {} end

function QuestHelper:getQuestRequirements()
  if not self.questConfig then return {} end

  local names = {}
  for _, q in ipairs(self.questConfig.preReqQuests) do
    names[#names + 1] = QuestRequirement:new(q.configName, q.name)
  end

  return names
end

function QuestHelper:initializeRequirements()
  self:setupZones()
  self:setupRequirements()
  self:setupConditions()
end

function QuestHelper:setupConfig()
  if self.questConfig then return end

  self.questConfig = config.Quest[self.questConfigName]
  if not self.questConfig then log(formatStr("[questhelper] no quest config found for {}", self.questConfigName)) end
end

---@return boolean
function QuestHelper:start()
  if self._running then return true end
  local progress = self:getProgressVar()
  if progress then self._currentVarValue = self:normalizeProgress(progress.value) end

  self:initializeRequirements()
  self:setupConfig()
  self:setupSteps()

  self.steps = self:loadSteps()

  -- make a list of all our steps keys and sort
  self._stepKeys = {}
  self._maxStepValue = nil
  for k in pairs(self.steps) do
    self._stepKeys[#self._stepKeys + 1] = k
    if type(k) == "number" and (self._maxStepValue == nil or k > self._maxStepValue) then self._maxStepValue = k end
  end
  table.sort(self._stepKeys)

  -- make a reverse list to quickly go from var -> step
  self._keyIndex = {}
  for i, k in ipairs(self._stepKeys) do
    self._keyIndex[k] = i
  end

  self._allReqs = nil
  for _, req in ipairs(self:getAllRequirements()) do
    req:register()
  end

  self._running = true
  self:subscribeProgress()
  self:activateTopStep()
  return true
end

function QuestHelper:activateTopStep()
  if self.topStep then self.topStep:shutDown() end

  local v = self._currentVarValue

  -- the config endState is not a reliable completion value; past the last mapped step counts too
  if v >= self._varQuestEndState or (self._maxStepValue and v > self._maxStepValue) then
    self.topStep = nil
    UI:onStepChanged()
    return
  end

  self.topStep = self.steps[v]
  if not self.topStep then
    log(formatStr("[quest-helper] invalid top step {}", self._currentVarValue))
    UI:onStepChanged()
    return
  end

  self.topStep:startUp()

  UI:onStepChanged()
end

---Sync the top step with the master variable
function QuestHelper:syncToVar()
  if not self.steps then return end
  self:activateTopStep()
end

---A tick for a Quest should only cause the active step to check for updates,
---since the automatic var detection checks for top-level changes
function QuestHelper:tick()
  self:readSavePoints()
  if self.topStep then self.topStep:refresh() end
end

function QuestHelper:isComplete()
  if not self._currentVarValue then return false end
  if self._varQuestEndState and self._currentVarValue >= self._varQuestEndState then return true end
  return (self._maxStepValue and self._currentVarValue > self._maxStepValue) == true
end

function QuestHelper:isStarted() return self._currentVarValue > 0 end

---@return nil
function QuestHelper:stop()
  if not self._running then return end
  self._running = false
  Event.VarTransmit.Unsubscribe("var-" .. self.name)
  if self.topStep then self.topStep:shutDown() end
  self.topStep = nil

  for _, req in ipairs(self:getAllRequirements()) do
    req:unregister()
  end
end

return QuestHelper
