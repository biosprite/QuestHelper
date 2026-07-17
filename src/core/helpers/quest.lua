-- QuestHelper: base class a quest extends (≈ BasicQuestHelper).
local Helper = require("src/core/helper")

---@class QuestHelper: Helper
---@field eventRequirements Requirement[]
---
---@field questConfigName string?
---@field questConfig QuestType?
---@field currentVarValue integer? The master var value, changed upon Event.VarTransmit
---@field masterQuestVar MasterQuestVarPlayer?
---
---@field private _varQuestEndState integer
---@field private _initialized boolean
---@field private _stepKeys integer[] The step keys sorted, so we can iterate over them
---@field private _keyIndex table<integer, integer> A reverse lookup for _stepKeys
---@field private _saveKey string? We save the current step. Top-level steps are boudn to vars, but substeps are not
---@field private _overrideIdx integer? If set, will always advance to this step
---@field private _pendingDeltas string[]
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
  q.currentVarValue = 0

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
  q.currentVarValue = q.masterQuestVar.varPlayer.value
  q._varQuestEndState = q.masterQuestVar.endState
  log(formatStr("-- [debug] val: {}, end: {}, name: {}", q.currentVarValue, q._varQuestEndState, q.masterQuestVar.varPlayer.configName))

  Event.VarTransmit.Subscribe("var-" .. name, function(e)
    if e.var.configName == q.masterQuestVar.varPlayer.configName then
      q.currentVarValue = e.newValue
      q:syncToVar()
    end
  end)

  return q
end

function QuestHelper:setupZones() end
function QuestHelper:setupRequirements() end
function QuestHelper:setupConditions() end
function QuestHelper:setupSteps() end

---@return Step[]
function QuestHelper:loadSteps() return {} end

---Gets the var to currently track. Falls back to the master quest var
---@return nil
function QuestHelper:getVar() return self.currentVarValue end

---@return Reward[]
function QuestHelper:getRewards() return {} end

function QuestHelper:track(req)
  self.eventRequirements[#self.eventRequirements + 1] = req
  return req
end

function QuestHelper:initializeRequirements()
  if self._initialized then return end
  self:setupZones()
  self:setupRequirements()
  self:setupConditions()
  self._initialized = true
end

function QuestHelper:setupConfig()
  if self.questConfig then return end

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
  self._saveKey = "mq_" .. self.name:gsub("%W", ""):lower()

  self.steps = self:loadSteps()
  log("loaded steps")

  -- make a list of all our steps keys and sort
  self._stepKeys = {}
  for k in pairs(self.steps) do
    self._stepKeys[#self._stepKeys + 1] = k
  end
  table.sort(self._stepKeys)

  for k, v in pairs(self._stepKeys) do
    log(formatStr("SK: {} -> {}", k, v))
  end

  -- make a reverse list to quickly go from var -> step
  self._keyIndex = {}
  for i, k in ipairs(self._stepKeys) do
    self._keyIndex[k] = i
  end

  --TODO: figure what this is for
  -- local seen = {}
  -- local distinct = 0
  -- for _, k in ipairs(self._stepKeys) do
  --   local step = self.steps[k]
  --   if not seen[step] then
  --     seen[step] = true
  --     distinct = distinct + 1
  --   end
  -- end
  --
  -- self.manualNav = distinct > 1

  -- check if we have an override
  -- TODO: why would we? Vars are source of truth when booting up?
  -- local ov = PersistentDB:GetInt(self._saveKey)
  -- if ov and ov >= 1 and ov <= #self._stepKeys then self._overrideIdx = ov end
  -- if self._overrideIdx then
  --   self:activateTopStep(self.steps[self._stepKeys[self._overrideIdx]])
  -- else
  --   self:activateTopStep(self:_topFor(self.currentVarValue))
  -- end
  --
  -- self:discoverEventRequirements()
  -- for i, req in ipairs(self.eventRequirements) do
  --   if req.register then req:register(self.name .. ":evt:" .. i) end
  -- end
  -- self:_collectStart()

  self:tick() -- faster startup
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

  if not self._overrideIdx and self._varQuestEndState and (self.currentVarValue >= self._varQuestEndState) then
    log("[quest-helper] Quest Complete!")
    return
  end

  -- default the variable 'source of truth', use override if given
  local v = self.currentVarValue
  if self._overrideIdx then v = self._stepKeys[self._overrideIdx] or v end

  self.topStep = self.steps[v]
  if self.topStep then
    self.topStep:startUp()
  else
    log(formatStr("[quest-helper] invalid top step {}", self.currentVarValue))
  end
end

local DQVARLOG_KEY = "dqvarlog"
local DQVARLOG_CAP = 60000
local DELTA_CAP = 60

function QuestHelper:_collectStart()
  self._pendingDeltas = {}

  Event.VarTransmit.Subscribe("questhelper:dqcollect", function(e)
    local pending = self._pendingDeltas
    local id = e and e.var and e.var.id
    if pending and id and #pending < DELTA_CAP then
      pending[#pending + 1] = tostring(id) .. ":" .. tostring(e.oldValue) .. ">" .. tostring(e.newValue)
    end
  end)
end

function QuestHelper:_collectStop()
  Event.VarTransmit.Unsubscribe("questhelper:dqcollect")
  self._pendingDeltas = nil
end

function QuestHelper:_collectFlush(fromLabel, toLabel, dir)
  local pending = self._pendingDeltas
  if pending == nil then return end
  local line = table.concat({
    self.name,
    fromLabel,
    toLabel,
    tostring(dir),
    table.concat(pending, ";"),
  }, "|")
  self._pendingDeltas = {}

  local prev = PersistentDB:GetString(DQVARLOG_KEY) or ""
  PersistentDB:SetString(DQVARLOG_KEY, (prev .. line .. "\n"):sub(-DQVARLOG_CAP))
end

---Advance the current quest
---@param delta integer How many steps to go forwards (positive) or backwards (negative). Defaults to +1
function QuestHelper:advance(delta)
  local keys = self._stepKeys
  if #keys == 0 then return end

  delta = delta or 1

  -- current step is either the overridden index, or the reverse lookup of current var value
  local cur = self._overrideIdx or self._keyIndex[self:getVar()] or 0
  -- i is the desired index, clamping between 1 and #steps
  local i = math.max(1, math.min(#keys, cur + delta))
  if i == cur then return end

  self:_collectFlush("k" .. tostring(keys[math.max(cur, 1)]), "k" .. tostring(keys[i]), delta)
  self._overrideIdx = i
  self:activateTopStep()
  PersistentDB:SetInt(self._saveKey, i)
end

---Get the current step index
---@return integer currentStepIndex
---@return integer amountSteps
function QuestHelper:stepPos()
  local keys = self._stepKeys
  return self._overrideIdx or self._keyIndex[self:getVar()] or 0, #keys
end

---Sync the top step with the master variable
---Called when this variable changes, and thus discards the manual
---substep tracking
function QuestHelper:syncToVar()
  if not self.steps then return end
  self._overrideIdx = nil
  self:activateTopStep()
end

---A tick for a Quest should only cause the active step to check for updates,
---since the automatic var detection checks for top-level changes
function QuestHelper:tick()
  -- check if the override, if given, would result in a different top step
  if self._overrideIdx and self.topStep ~= self.steps[self._stepKeys[self._overrideIdx]] then
    self:activateTopStep()
    return
  end

  if self.topStep then self.topStep:refresh() end
end

function QuestHelper:isComplete()
  return self.currentVarValue and self._varQuestEndState and (self.currentVarValue >= self._varQuestEndState)
end

function QuestHelper:stop()
  self:_collectStop()
  if self.topStep then self.topStep:shutDown() end
  self.topStep = nil
  for i, req in ipairs(self.eventRequirements) do
    if req.unregister then req:unregister(self.name .. ":evt:" .. i) end
    if req.reset then req:reset() end
  end
end

return QuestHelper
