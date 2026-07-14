-- QuestHelper: base class a quest extends (≈ BasicQuestHelper).
local Class = require("lib/class")
local VarCache = require("lib/game/varcache")

---@class (exact) QuestHelper
---@field name string
---@field steps table<integer, QuestStep>
---@field topStep QuestStep
---@field currentVar var
---@field tickCallbacks fun()[]
---@field eventRequirements any[] -- TODO
---@field questVarName string?
---@field questVarId string?
---@field questVar var?
---@field varEventSourced boolean?
---@field manualNav boolean?
---@field private _initialized boolean
---@field private _stepKeys integer[] The step keys sorted, so we can iterate over them
---@field private _keyIndex integer[] A reverse lookup for _stepKeys
---@field private _saveKey string?
---@field private _overrideIdx integer? If set, will always advance to this step
---@field private _pendingDeltas any[]
local QuestHelper = Class()

function QuestHelper:init()
  self.name = "Quest"
  self.steps = nil
  self.currentVar = nil
  self.topStep = nil
  self.eventRequirements = {}
  self.tickCallbacks = {}
  self._initialized = false
end

function QuestHelper:onTick(fn)
  self.tickCallbacks[#self.tickCallbacks + 1] = fn
  return self
end

function QuestHelper:setupZones() end
function QuestHelper:setupRequirements() end
function QuestHelper:setupConditions() end
function QuestHelper:setupSteps() end
function QuestHelper:loadSteps() return {} end
function QuestHelper:loadStep() return nil end
function QuestHelper:getPanels() return {} end

function QuestHelper:getVar()
  if self.questVarName then
    local v = VarCache.valueByName(self.questVarName)
    if v then return v end
  end

  if self.questVarId then
    local v = VarCache.get(self.questVarId)
    if v then return v end
  end

  if self.questVar and (self.varEventSourced or not VARS_DISABLED) then return self.questVar end
  return 0
end

function QuestHelper:getItemRequirements() return {} end
function QuestHelper:getItemRecommended() return {} end

function QuestHelper:getGeneralRequirements() return {} end

function QuestHelper:getCombatRequirements() return {} end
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

function QuestHelper:start()
  self:initializeRequirements()
  self:setupSteps()

  self.currentVar = self:getVar()
  local single = self:loadStep()
  if single then
    self.singleStep = single
    self.steps = nil
    self:activateTopStep(single)
  else
    self.steps = self:loadSteps()

    -- make a list of all our steps keys and sort
    self._stepKeys = {}
    for k in pairs(self.steps) do
      self._stepKeys[#self._stepKeys + 1] = k
    end
    table.sort(self._stepKeys)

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
    self._saveKey = "mq_" .. self.name:gsub("%W", ""):lower()

    -- check if we have an override
    -- TODO: why would we? Vars are source of truth when booting up?
    local ov = PersistentDB:GetInt(self._saveKey)
    if ov and ov >= 1 and ov <= #self._stepKeys then self._overrideIdx = ov end
    if self._overrideIdx then
      self:activateTopStep(self.steps[self._stepKeys[self._overrideIdx]])
    else
      self:activateTopStep(self:_topFor(self.currentVar))
    end
  end

  self:discoverEventRequirements()
  for i, req in ipairs(self.eventRequirements) do
    if req.register then req:register(self.name .. ":evt:" .. i) end
  end
  self:_collectStart()
end

function QuestHelper:discoverEventRequirements()
  local reqSeen, stepSeen, tracked = {}, {}, {}

  local initial = {}
  for _, r in ipairs(self.eventRequirements) do
    tracked[r] = true
    initial[#initial + 1] = r
  end

  local addReq
  addReq = function(req)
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
    -- if type(r.parts) == "table" then
    --   for _, p in ipairs(r.parts) do
    addReq(r)
    --   end
    -- end
  end

  local walkStep
  walkStep = function(s)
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

  if self.singleStep then walkStep(self.singleStep) end
  if type(self.steps) == "table" then
    for _, s in pairs(self.steps) do
      walkStep(s)
    end
  end
end

function QuestHelper:activateTopStep(step)
  if self.topStep then self.topStep:shutDown() end
  self.topStep = step
  if step then step:startUp() end
end

local DQVARLOG_KEY = "dqvarlog"
local DQVARLOG_CAP = 60000
local DELTA_CAP = 60

function QuestHelper:_collectStart()
  self._pendingDeltas = {}
  local sq = self

  Event.VarTransmit.Subscribe("questhelper:dqcollect", function(e)
    local pending = sq._pendingDeltas
    local id = e and e.var and e.var.id
    if pending and id and #pending < DELTA_CAP then
      pending[#pending + 1] = tostring(id)
        .. ":"
        .. tostring(e.oldValue)
        .. ">"
        .. tostring(e.newValue)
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

function QuestHelper:_topFor(v)
  local steps, keys = self.steps, self._stepKeys
  if type(steps) ~= "table" then return nil end
  local exact = steps[v]
  if exact ~= nil then return exact end
  if type(v) == "number" and keys and keys[1] ~= nil and v < keys[1] then return steps[keys[1]] end
  return nil
end

function QuestHelper:_idxForVar(v)
  for i, k in ipairs(self._stepKeys or {}) do
    if k == v then return i end
  end
  return nil
end

function QuestHelper:advance(delta)
  local keys = self._stepKeys
  if not keys or #keys == 0 then return end
  local cur = self._overrideIdx or self:_idxForVar(self:getVar()) or 0
  local i = math.max(1, math.min(#keys, cur + (delta or 1)))
  if i == cur then return end
  self:_collectFlush("k" .. tostring(keys[math.max(cur, 1)]), "k" .. tostring(keys[i]), delta or 1)
  self._overrideIdx = i
  self:activateTopStep(self.steps[keys[i]])
  PersistentDB:SetInt(self._saveKey, i)
end

function QuestHelper:stepPos()
  local keys = self._stepKeys or {}
  return self._overrideIdx or self:_idxForVar(self:getVar()) or 0, #keys
end

function QuestHelper:tick()
  for _, fn in ipairs(self.tickCallbacks) do
    pcall(fn)
  end
  if self.singleStep then
    if self.topStep and self.topStep.refresh then self.topStep:refresh() end
    return
  end
  if self.steps == nil then return end
  local v = self:getVar()
  if v ~= self.currentVar then
    self.currentVar = v

    self._overrideIdx = nil
    PersistentDB:Delete(self._saveKey)
    self:activateTopStep(self:_topFor(v))
  elseif self.topStep and self.topStep.refresh then
    self.topStep:refresh()
  end
end

function QuestHelper:getCurrentLeaf()
  if self.topStep == nil then return nil end
  return self.topStep:getActiveStep()
end

function QuestHelper:render(overlay)
  local leaf = self:getCurrentLeaf()
  if leaf then leaf:render(overlay) end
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
