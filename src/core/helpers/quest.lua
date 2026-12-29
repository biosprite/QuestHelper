local Helper = require("src/core/helper")
local Progress = require("src/core/progress")
local QuestRequirement = require("src/requirements/quest")
local RuneRequirement = require("src/requirements/rune")
local SavedRequirement = require("src/requirements/saved")
local SpellRequirement = require("src/requirements/spell")
local Types = require("src/types")
local UI = require("src/ui/main")

---@class QuestHelper: Helper
---@field eventRequirements Requirement[]
---@field questConfigName string?
---@field questConfig QuestTypeConfig?
---@field masterQuestVar MasterQuestVarPlayer?
---
---@field protected _currentVarValue integer? The master var value, changed upon Event.VarTransmit
---@field protected _varQuestEndState integer
---@field private _savePoints {value: integer, req: Requirement}[]? Step values for a quest with no var
---@field private _running boolean
---@field private _remembered SavedRequirement[]? Made by remember since the last start, reset with the quest
---@field private _rowReqs Requirement[]? Every sidebar row's setVisibleWhen requirement, from the last start
---@field private _rowOnlyReqs Requirement[]? The ones of those the quest's own list does not hold, so they register here
---@field private _sectionReqs Requirement[]? Every section's required and recommended items, from the last start
---@field private _sectionOnlyReqs Requirement[]? The ones of those no other list registers
---@field private _stepKeys integer[] The step keys sorted, so we can iterate over them
---@field private _keyIndex table<integer, integer> A reverse lookup for _stepKeys
---@field private _totalWeight integer The total 'weight' of all the steps, used for showing percentage completion
---@field private _cumWeight table<integer, integer> Cumulative weight of all steps before a given key
---@field private _marked table<ItemListName, Requirement[]>? What requireRunes and recommendRunes marked
---@field private _markedFor table? The steps _marked was collected from
local QuestHelper = setmetatable({}, Helper)
QuestHelper.__index = QuestHelper

---@param mask integer
---@return integer
local function getShift(mask) return mask ~= 0 and math.floor(math.log(mask & -mask, 2)) or 0 end

---The items of list that are not in other
---@param list Requirement[]
---@param other Requirement[]
---@return Requirement[]
local function without(list, other)
  local skip, out = {}, {}
  for _, r in ipairs(other) do
    skip[r] = true
  end
  for _, r in ipairs(list) do
    if not skip[r] then out[#out + 1] = r end
  end
  return out
end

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

---Wraps a requirement so it stays met for this quest once met.
---@param name string Unique within the quest: it is the save's key.
---@param requirement Requirement
---@param value any?
---@return SavedRequirement
function QuestHelper:remember(name, requirement, value)
  local saved = SavedRequirement:new(name, requirement, self.questConfigName, value)
  self._remembered = self._remembered or {}
  self._remembered[#self._remembered + 1] = saved
  return saved
end

---Necessary to reset the save states when a quest is reset (probably only useful in dev environments)
---@param value integer
---@protected
function QuestHelper:reconcileSave(value)
  if value ~= 0 then return end
  Progress.forget(self.questConfigName)
  for _, saved in ipairs(self._remembered or {}) do
    saved:reset()
  end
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

    self:reconcileSave(value)

    if value == self._currentVarValue then return end
    self._currentVarValue = value
    self:syncToVar()
  end)
end

---Reads a quest config parameter, returning nil if the client or param does not support it.
---@param q QuestTypeConfig
---@param param ParamType?
---@return any
local function readQuestParam(q, param)
  if not param then return nil end
  local ok, val = pcall(function()
    return (q --[[@as table]]):GetParamValue(param)
  end)
  if ok then return val end
  return nil
end

---Matches the native quest journal's sublist grouping (0 = quest, 1 = miniquest, >= 2 = seasonal).
---@param q QuestTypeConfig
---@return integer
local function questSublist(q)
  local val = readQuestParam(q, config.Param and config.Param.QUEST_SUBLIST)
  return type(val) == "number" and val or 0
end

---Seasonal/holiday quests use sublist >= 2 or carry holiday hub signposting text.
---@param q QuestTypeConfig
---@param sublist integer
---@return boolean
local function isSeasonalConfig(q, sublist)
  if sublist >= 2 then return true end
  local val = readQuestParam(q, config.Param and config.Param.QUEST_HOLIDAY_HUB_SIGNPOSTING)
  return type(val) == "string" and val ~= ""
end

local activeQuestList

---Cached set of quest config names currently listed in the native quest journal enum (QL4_QUESTS),
---used below to hide off-season holiday quests from Quest Helper's own list.
---@return table<string, boolean>?
local function getActiveQuestList()
  if activeQuestList ~= nil then return activeQuestList or nil end
  local enum = config.Enum and config.Enum.QL4_QUESTS
  if not (enum and enum.values) then return nil end
  local set = {}
  for _, vs in ipairs(enum.values) do
    local quest = vs[2]
    if quest and quest.configName then set[quest.configName] = true end
  end
  activeQuestList = next(set) ~= nil and set or false
  return activeQuestList or nil
end

---Hides inactive seasonal/holiday quests (already registered in questroster.lua) when the game
---hides them via QUEST_HIDDEN or omits them from QL4_QUESTS, matching the native quest journal.
---@param q QuestTypeConfig
---@param configName string?
---@return boolean
local function isHiddenSeasonal(q, configName)
  local hidden = readQuestParam(q, config.Param and config.Param.QUEST_HIDDEN)
  if hidden and hidden ~= 0 then return true end
  local active = getActiveQuestList()
  local key = q.configName or configName
  if active and key and not active[key] then return true end
  return false
end

---@param configName string?
---@param fallbackName string? Shown when the quest has no config entry (e.g. miniquests/activities)
---@return HelperInfo
function QuestHelper.getHelperInfo(configName, fallbackName)
  local fallbackMini = (fallbackName or ""):lower():find("miniquest", 1, true) ~= nil
  ---@type HelperInfo
  local info = {
    name = fallbackName or "Unknown",
    alphabeticName = fallbackName or "Unknown",
    state = Types.HelperState.UNKNOWN,
    members = false,
    miniquest = fallbackMini,
    seasonal = false,
    hidden = false,
    canStart = true,
  }

  local q = config.Quest[configName or ""] --[[@as QuestTypeConfig?]]
  if not q then return info end

  local sublist = questSublist(q)
  info.alphabeticName = q.sortName or "alphabeticName error"
  info.name = q.name or "name error"
  info.canStart = q.canStartQuest ~= false
  info.members = q.isMembers == true
  info.seasonal = isSeasonalConfig(q, sublist)
  info.hidden = info.seasonal and isHiddenSeasonal(q, configName)
  info.miniquest = not info.seasonal and (sublist == 1 or fallbackMini or info.name:lower():find("miniquest", 1, true) ~= nil)

  info.state = QuestHelper.stateOf(q)
  return info
end

---@param q QuestTypeConfig
---@return HelperState
function QuestHelper.stateOf(q)
  if q.hasFinishedQuest then return Types.HelperState.COMPLETED end
  if q.hasStartedQuest then return Types.HelperState.IN_PROGRESS end
  return Types.HelperState.NOT_STARTED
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

---@class MarkedLists
---@field seen table<table, true>
---@field lists table<ItemListName, Requirement[]>
---@field runes table<ItemListName, table<string, integer>>
---@field casts table<ItemListName, { spell: Spell, times: integer }[]> spells with a tablet, first seen first

---Adds casts to the spell's tally
---@param casts { spell: Spell, times: integer }[]
---@param spell Spell
---@param times integer
local function addCasts(casts, spell, times)
  for _, cast in ipairs(casts) do
    if cast.spell == spell then
      cast.times = cast.times + times
      return
    end
  end
  casts[#casts + 1] = { spell = spell, times = times }
end

---Sorts one requirement into its marked list
---@param state MarkedLists
---@param req Requirement
local function visitMarked(state, req)
  if state.seen[req] then return end
  state.seen[req] = true
  local list, spell = req.listIn, req --[[@as SpellRequirement]]
  if not list then
    for _, part in
      ipairs((req --[[@as Composite]]).parts or {})
    do
      visitMarked(state, part)
    end
  elseif spell.tablet then
    addCasts(state.casts[list], spell.spell, req.listCasts or spell.times)
  elseif spell.spell then
    local runes = state.runes[list]
    for rune, count in pairs(spell.runes or {}) do
      runes[rune] = (runes[rune] or 0) + count * (req.listCasts or spell.times)
    end
  else
    local out = state.lists[list]
    out[#out + 1] = req
  end
end

---@param state MarkedLists
---@param reqs Requirement[]?
local function visitAll(state, reqs)
  for _, req in ipairs(reqs or {}) do
    visitMarked(state, req)
  end
end

---A step's requirements, then its children's
---@param state MarkedLists
---@param step Step
local function walkMarked(state, step)
  if state.seen[step] then return end
  state.seen[step] = true
  visitAll(state, step:getRequirements())
  visitAll(state, step:getRecommended())
  for _, child in ipairs(step:getChildSteps()) do
    walkMarked(state, child)
  end
end

---Marked requirements, tablet spells, then runes
---@param which ItemListName
---@return Requirement[]
function QuestHelper:getMarkedItems(which)
  if not self.steps then return {} end
  local marked = self._markedFor == self.steps and self._marked or nil
  if not marked then
    marked = self:_collectMarked()
    self._marked, self._markedFor = marked, self.steps
  end
  return marked[which]
end

---Walks sections, then the steps left
---@return table<ItemListName, Requirement[]>
---@private
function QuestHelper:_collectMarked()
  ---@type MarkedLists
  local state = {
    seen = {},
    lists = { required = {}, recommended = {} },
    runes = { required = {}, recommended = {} },
    casts = { required = {}, recommended = {} },
  }
  for _, section in ipairs(self:getSections()) do
    visitAll(state, section.requirements)
    visitAll(state, section.recommended)
    for _, step in ipairs(section.steps) do
      walkMarked(state, step)
    end
  end
  local keys = {}
  for k in pairs(self.steps) do
    keys[#keys + 1] = k
  end
  table.sort(keys)
  for _, k in ipairs(keys) do
    walkMarked(state, self.steps[k])
  end

  for which, out in pairs(state.lists) do
    for _, cast in ipairs(state.casts[which]) do
      out[#out + 1] = SpellRequirement:new(cast.spell, cast.times)
    end
    for _, rune in ipairs(RuneRequirement.forSpell({ runes = state.runes[which] })) do
      out[#out + 1] = rune
    end
  end
  return state.lists
end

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
  if progress then
    self._currentVarValue = progress.value--[[@as integer]]
  end

  self._remembered = {}
  self:initializeRequirements()
  self:setupConfig()
  self:setupSteps()

  local hidden = self:_hiddenMethod()
  if hidden then
    log(formatStr("[quest-helper] {}: self.{} hides QuestHelper:{}, give it another name", self.name, hidden, hidden))
    self[hidden] = nil
    return false
  end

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

  self._cumWeight = {}
  local running = 0
  for _, k in ipairs(self._stepKeys) do
    self._cumWeight[k] = running
    running = running + (self.steps[k]:getWeight())
  end
  self._totalWeight = running

  self._allReqs = nil
  local all = self:getAllRequirements()
  self._rowReqs = self:_collectRowRequirements()
  self._rowOnlyReqs = without(self._rowReqs, all)
  self._sectionReqs = self:_collectSectionRequirements()
  self._sectionOnlyReqs = without(without(self._sectionReqs, all), self._rowOnlyReqs)
  for _, list in ipairs({ all, self._rowOnlyReqs, self._sectionOnlyReqs }) do
    for _, req in ipairs(list) do
      req:register()
    end
  end

  self._running = true
  self:subscribeProgress()
  self:activateTopStep()
  return true
end

---A field set up on the quest under the name of a QuestHelper method
---@return string?
---@private
function QuestHelper:_hiddenMethod()
  for k, v in pairs(self) do
    if type(k) == "string" and type(v) ~= "function" and type(QuestHelper[k]) == "function" then return k end
  end
  return nil
end

---Each sidebar row's setVisibleWhen requirement, once
---@return Requirement[]
---@private
function QuestHelper:_collectRowRequirements()
  local seen, rows = {}, {}
  for _, section in ipairs(self:getSections()) do
    for _, step in ipairs(section.steps) do
      local r = step.visibleWhen
      if r and not seen[r] then
        seen[r] = true
        rows[#rows + 1] = r
      end
    end
  end
  return rows
end

---Requirements that only show or hide sidebar rows
---@return Requirement[]
function QuestHelper:getRowRequirements() return self._rowReqs or {} end

---Each section's required and recommended items, once
---@return Requirement[]
---@private
function QuestHelper:_collectSectionRequirements()
  local seen, reqs = {}, {}
  for _, section in ipairs(self:getSections()) do
    for _, list in ipairs({ section.requirements or {}, section.recommended or {} }) do
      for _, r in ipairs(list) do
        if not seen[r] then
          seen[r] = true
          reqs[#reqs + 1] = r
        end
      end
    end
  end
  return reqs
end

---Requirements listed on the sidebar's sections, watched for the whole quest
---@return Requirement[]
function QuestHelper:getSectionRequirements() return self._sectionReqs or {} end

function QuestHelper:getPercentComplete()
  if self:isComplete() then return 100 end
  if not self._totalWeight or self._totalWeight == 0 then return 0 end

  local v = self._currentVarValue
  local done = self._cumWeight[v]

  if not done then return 0 end

  return math.floor(done / self._totalWeight * 100)
end

---@return Step?
function QuestHelper:resolveTopStep()
  if QuestHelper.isComplete(self) then return nil end

  local v = self._currentVarValue
  local step = self.steps[v]
  if not step then log(formatStr("[quest-helper] invalid top step {}", v)) end
  return step
end

function QuestHelper:activateTopStep()
  if self.topStep then self.topStep:shutDown() end
  self.topStep = self:resolveTopStep()
  if self.topStep then self.topStep:startUp() end
  UI:onStepChanged()
end

---Sync the top step with the master variable
function QuestHelper:syncToVar()
  if not self._running then return end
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

---@return nil
function QuestHelper:stop()
  if not self._running then return end
  self._running = false
  Event.VarTransmit.Unsubscribe("var-" .. self.name)
  if self.topStep then self.topStep:shutDown() end
  self.topStep = nil

  for _, list in ipairs({ self:getAllRequirements(), self._rowOnlyReqs or {}, self._sectionOnlyReqs or {} }) do
    for _, req in ipairs(list) do
      req:unregister()
    end
  end
end

return QuestHelper
