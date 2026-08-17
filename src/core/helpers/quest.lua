local Helper = require("src/core/helper")
local QuestRequirement = require("src/requirements/quest")
local Types = require("src/types")
local UI = require("src/ui/main")

---@class QuestHelper: Helper
---@field eventRequirements Requirement[]
---@field questConfigName string?
---@field questConfig QuestType?
---@field masterQuestVar MasterQuestVarPlayer?
---
---@field private _currentVarValue integer? The master var value, changed upon Event.VarTransmit
---@field private _varQuestEndState integer
---@field private _initialized boolean
---@field private _stepKeys integer[] The step keys sorted, so we can iterate over them
---@field private _keyIndex table<integer, integer> A reverse lookup for _stepKeys
local QuestHelper = setmetatable({}, Helper)
QuestHelper.__index = QuestHelper

---@generic T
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
  q._initialized = false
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

  log(formatStr("-- [debug] val: {}, end: {}, name: {}", q._currentVarValue, q._varQuestEndState, q.masterQuestVar.varPlayer.configName))

  Event.VarTransmit.Subscribe("var-" .. name, function(e)
    if e.var.configName == v.configName then
      q._currentVarValue = e.newValue
      q:syncToVar()
      log(e.var.configName, e.oldValue, e.newValue)
      return
    end
    if v.baseVar and e.var.configName == v.baseVar.configName then
      log(v.configName) -- > necessray for temporary crash
      q._currentVarValue = v.value
      q:syncToVar()
    end
  end)

  -- Prime with the live var value so a mid-quest (re)load lands on the correct step -- VarTransmit
  -- only fires on subsequent changes, so without this a reload resets to the first step.
  pcall(function()
    local live = v.value
    if type(live) == "number" then q._currentVarValue = live end
  end)

  return q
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
  for _, q in
    ipairs(self.questConfig.preReqQuests --[[@as QuestType[] ]])
  do
    names[#names + 1] = QuestRequirement:new(q.configName, q.name)
  end

  return names
end

function QuestHelper:track(req)
  self.eventRequirements[#self.eventRequirements + 1] = req
  return req
end

function QuestHelper:initializeRequirements()
  self:setupZones()
  self:setupRequirements()
  self:setupConditions()
end

function QuestHelper:setupConfig()
  if self.questConfig then
    for _, p in ipairs(self.questConfig.params) do
      log(formatStr("{} -> {} ({})", p.configName, p.typeName, p.valueType))
    end
    return
  end

  self.questConfig = config.Quest[self.questConfigName]
  if not self.questConfig then log(formatStr("[questhelper] no quest config found for {}", self.questConfigName)) end
end

---@return boolean
function QuestHelper:start()
  if self._initialized then
    self:tick()
    return true
  end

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

  self:activateTopStep()
  return true
end

function QuestHelper:discoverEventRequirements()
  local reqSeen, stepSeen, tracked = {}, {}, {}

  local initial = {}
  for _, r in ipairs(self.eventRequirements) do
    tracked[r] = true
    initial[#initial + 1] = r
  end

  local function addReq(req)
    if type(req) ~= "table" or reqSeen[req] then return end
    reqSeen[req] = true
    if type(req.parts) == "table" then
      for _, p in ipairs(req.parts) do
        addReq(p)
      end
    end
    if type(req.register) == "function" and not tracked[req] then
      tracked[req] = true
      self.eventRequirements[#self.eventRequirements + 1] = req
    end
  end

  for _, r in ipairs(initial) do
    if type(r.parts) == "table" then
      for _, p in ipairs(r.parts) do
        addReq(p)
      end
    end
  end

  local function walkStep(s)
    if type(s) ~= "table" or stepSeen[s] then return end
    stepSeen[s] = true
    if type(s.requirements) == "table" then
      for _, r in ipairs(s.requirements) do
        addReq(r)
      end
    end
    if type(s.branches) == "table" then
      for _, b in ipairs(s.branches) do
        addReq(b.req)
        walkStep(b.step)
      end
      walkStep(s.defaultStep)
    end
  end

  if type(self.steps) == "table" then
    for _, s in pairs(self.steps) do
      walkStep(s)
    end
  end
end

function QuestHelper:activateTopStep()
  if self.topStep then self.topStep:shutDown() end

  local v = self._currentVarValue

  -- the config endState is not a reliable completion value; past the last mapped step counts too
  if v >= self._varQuestEndState or (self._maxStepValue and v > self._maxStepValue) then
    log("[quest-helper] Quest Complete!")
    self.topStep = nil
    UI:onStepChanged()
    return
  end

  self.topStep = self.steps[v]
  if not self.topStep then
    log(formatStr("[quest-helper] invalid top step {}", self._currentVarValue))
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
  if self.topStep then self.topStep:refresh() end
end

function QuestHelper:isComplete()
  if not self._currentVarValue then return false end
  if self._varQuestEndState and self._currentVarValue >= self._varQuestEndState then return true end
  return (self._maxStepValue and self._currentVarValue > self._maxStepValue) == true
end

function QuestHelper:isStarted() return self._currentVarValue > 0 end

function QuestHelper:stop()
  if self.topStep then self.topStep:shutDown() end
  self.topStep = nil

  for i, req in ipairs(self.eventRequirements) do
    if req.unregister then req:unregister(self.name .. ":evt:" .. i) end
    if req.reset then req:reset() end
  end
end

return QuestHelper
