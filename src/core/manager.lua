-- QuestManager: top-level controller wiring quests to client events.
local FreeInvSlot = require("src/requirements/freeinvslot")
local FreeSlots = require("src/requirements/freeslots")
local InvHighlight = require("src/render/invhighlight")
local MakeHighlight = require("src/render/makehighlight")
local Overlay = require("src/render/overlay")
local QuestHelper = require("src/core/helpers/quest")
local QuestMenu = require("src/game/questmenu")
local QuestSearch = require("src/game/questsearch")
local SpellHighlight = require("src/render/spellhighlight")
local Subquests = require("src/game/subquests")
local UI = require("src/ui/main")
local WidgetHighlight = require("src/render/widgethighlight")

local BankReq = require("src/requirements/bank")
local CategoryIcons = require("src/game/category_icons")
local Container = require("src/game/container")
local Cutscene = require("src/game/cutscene")
local FrameGate = require("src/core/frame_gate")
local Here = require("src/game/here")
local IfaceWalk = require("src/render/ifacewalk")
local ItemReq = require("src/requirements/item")
local MaterialStorage = require("src/game/materialstorage")
local Nearby = require("src/game/nearby")
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")
local ShapePool = require("src/render/shape_pool")
local UpdateBudget = require("src/core/update_budget")

local Settings = require("src/core/settings")
local Types = require("src/types")
local Util = require("src/util")

local TICK_SECONDS = 0.02
local SAVE_KEY_NAME = "activeEntry"
local SAVE_KEY_TYPE = "activeEntryType"
local RESUME_EVENT = "questhelper:resume"
local HINT_WORLD_EVENTS = { "WorldCreated", "WorldUpdated", "RegionCreated", "RegionUpdated" }

---@class Manager
---@field entries table<EntryType, Entry[]>
---@field activeHelper Helper?
---@field started boolean
---@field overlay Overlay
---@field widgethl WidgetHighlight
---@field invhl InvHighlight
---@field makehl MakeHighlight
---@field spellhl SpellHighlight
---@field questMenu QuestMenu
---@field questSearch QuestSearch
---@field surveyor any?
---@field debug boolean
---@field inventory Container
---@field worn Container
---@field bank Container
---@field metalBank Container
---@field private _resumePending boolean whether the saved quest still has to open
---@field private _drawTick integer ticks since the last draw
---@field private _frames FrameGate
---@field private _stepReqs Requirement[] the active steps', refilled each frame
---@field private _wanted table<integer, boolean> backpack items to light, refilled each frame
---@field private _questInfos table<string, HelperInfo>
---@field private _questStateVars table<string, boolean>
---@field private _questConfigs table<string, QuestTypeConfig>
---@field private _questStatesDirty boolean
---@field private _questStatesReady boolean
---@field private _questStateTicks integer
---@field private _lastWarning string?
local Manager = {}
Manager.__index = Manager

---@generic T
---@param self T
---@return T
function Manager:new()
  local m = setmetatable({ spellhl = SpellHighlight:new() }, self) ---@type Manager

  m.entries = {}
  m.activeHelper = nil
  m.started = false
  m.overlay = Overlay:new()

  m.widgethl = WidgetHighlight:new({
    interfaceIds = {
      id.Interface.MODAL_CHOICE,
    },
    componentIds = {
      [id.Interface.CHOICE_V2] = {
        id.Component.CHOICE_V2__OPTION_TEXT_1 & 0xFFFF,
        id.Component.CHOICE_V2__OPTION_TEXT_2 & 0xFFFF,
        id.Component.CHOICE_V2__OPTION_TEXT_3 & 0xFFFF,
        id.Component.CHOICE_V2__OPTION_TEXT_4 & 0xFFFF,
        id.Component.CHOICE_V2__OPTION_TEXT_5 & 0xFFFF,
      },
      [id.Interface.CHAT_V3_CHOICE] = {
        id.Component.CHAT_V3_CHOICE__CHOICE_BUTTONS_DRAW & 0xFFFF,
      },
    },
    acceptButton = true,
  })
  m.invhl = InvHighlight:new()
  m.makehl = MakeHighlight:new()
  m.questMenu = QuestMenu:new()
  m.questSearch = QuestSearch.new()

  m.inventory = Container:new("INV")
  m.worn = Container:new("WORN")
  m.bank = Container:new("BANK")
  m.metalBank = Container:new("METAL_BANK")

  m._drawTick = 0
  m._frames = FrameGate.new()
  m._stepReqs = {}
  m._wanted = {}

  m:_setupProviders()

  return m
end

---@param type EntryType
---@param entry Entry
---@return nil
function Manager:register(type, entry)
  -- an unfinished helper stays out of the UI list and the journal menu entirely
  if not entry.complete then return end

  local typed = self.entries[type]
  if not typed then
    typed = {}
    self.entries[type] = typed
  end

  typed[#typed + 1] = entry
end

---@param entries Entry[]
---@param kind EntryType
function Manager:registerMultiple(entries, kind)
  for _, q in ipairs(entries) do
    self:register(kind or "quest", q)
  end
end

---@param entry Entry
---@return Helper?
function Manager:instantiate(entry)
  if not entry.path then return nil end
  if entry._helper then return entry._helper end

  local helper = require(entry.path)
  log(formatStr("[manager] class-based implementation started: {}", helper.name))

  entry._helper = helper
  return helper
end

---Return the names of all possible entries
---@return table<EntryType, string[]>
function Manager:names()
  local names = {}
  for eType, entries in pairs(self.entries) do
    names[eType] = {}
    for i, e in ipairs(entries) do
      names[eType][i] = e.name or (formatStr("{}{}", eType, tostring(i)))
    end
  end
  return names
end

---Select the entry to be started
---@param type EntryType
---@param idx integer
---@return boolean
function Manager:selectEntry(type, idx)
  local entries = self.entries[type]
  if not entries then
    log(formatStr("[manager] the selected entry type {} does not exist", type))
    return false
  end

  local entry = entries[idx]
  if not entry then
    log(formatStr("[manager] the selected index {} does not exist on type {}", idx, type))
    return false
  end

  local h = self:instantiate(entry)
  if not h then return false end

  self:stopActive()
  self.activeHelper = h
  self.started = false
  self:startActive()

  PersistentDB:SetString(SAVE_KEY_NAME, h.name)
  PersistentDB:SetString(SAVE_KEY_TYPE, type)
  UI:selectHelper(h)
  return true
end

function Manager:start()
  self._detectionBudget = UpdateBudget.new()
  self.questSearch:setHelperNames(self:questNames())
  self.questSearch:start()

  -- Add achievement diaries, sagas, ... here
  local infoMapping = {
    quest = self._trackQuests,
  }

  self:_resetQuestStates()
  self:_startUI(self:_buildInfos(infoMapping))

  self:_registerEvents()

  -- next tick, with its own time limit
  self._resumePending = true
  Event.Logic.Subscribe(RESUME_EVENT, function() self:_restartPreviousActive() end)
end

---The list and journal show the config.Quest name, the roster can differ; match either.
---@param entry Entry
---@param name string
---@return boolean
local function entryMatchesName(entry, name)
  if entry.name == name then return true end

  local q = config.Quest[
    (entry --[[@as Quest]]).configName or ""
  ]
  return (q ~= nil and q.name == name)
end

---Select the named entry and tell the UI it started.
---@param type EntryType
---@param name string
---@return boolean
function Manager:pick(type, name)
  if not self:selectByNameAndType(type, name) then return false end
  UI:onHelperStarted()
  return true
end

---The registered quest whose config.Quest id is questId.
---@param questId integer
---@return Quest?
---@return integer? index The quest's index in self.entries.quest
function Manager:findQuest(questId)
  for i, e in
    ipairs(self.entries.quest --[[@as Quest[] ]] or {})
  do
    local cfg = config.Quest[e.configName or ""] --[[@as QuestTypeConfig?]]
    if cfg and cfg.id == questId then return e, i end
  end
  return nil
end

---Start the quest with this config.Quest id; one already running keeps its progress.
---@param questId integer
---@return boolean false when no registered quest has this id or it failed to start
function Manager:openQuest(questId)
  local e, i = self:findQuest(questId)
  if not e or not i then return false end
  if e._helper ~= nil and e._helper == self.activeHelper then return true end
  if not self:selectEntry("quest", i) then return false end
  UI:onHelperStarted()
  return true
end

---Select an entry to start by the name and type. Useful when we are
---booting up again and the names were saved to PersistentDB
---@param name string
---@param type EntryType
---@return boolean
function Manager:selectByNameAndType(type, name)
  local entries = self.entries[type]
  if not entries then
    log(formatStr("[manager] no entries found for type {}", type))
    return false
  end

  for i, e in ipairs(entries) do
    if entryMatchesName(e, name) then return self:selectEntry(type, i) end
  end

  log(formatStr("[manager] no named entry '{}' found for type {}", name, type))
  return false
end

---Every name a registered quest can show under in the game's own quest lists.
---@return string[]
function Manager:questNames()
  local names = {}
  for _, e in
    ipairs(self.entries.quest --[[@as Quest[] ]] or {})
  do
    names[#names + 1] = e.name

    local q = config.Quest[e.configName or ""] --[[@as QuestTypeConfig?]]
    if q ~= nil and q.name then names[#names + 1] = q.name end
    if q ~= nil and q.sortName then names[#names + 1] = q.sortName end
  end
  -- series with a part here
  for _, name in ipairs(Subquests.new(self.entries.quest or {}, config.Quest):seriesNames()) do
    names[#names + 1] = name
  end
  return names
end

---Whether the named entry is the helper currently running.
---@param type EntryType
---@param name string
---@return boolean
function Manager:isActiveEntry(type, name)
  if not self.activeHelper then return false end

  local entries = self.entries[type]
  if not entries then return false end

  for _, e in ipairs(entries) do
    if e._helper == self.activeHelper then return entryMatchesName(e, name) end
  end

  return false
end

function Manager:startActive()
  local helper = self.activeHelper
  if not helper or self.started then return end

  -- none is active if this one errors
  self.activeHelper = nil
  local success = helper:start()
  self.activeHelper = helper
  if not success then
    log(formatStr("[manager] failed to start entry {}", helper.name))
    return
  end

  self.started = true
end

---@param keepSelection boolean? Preserve the helper while outside the game.
function Manager:stopActive(keepSelection)
  if self._detectionBudget then self._detectionBudget:reset() end
  self.invhl:hideAll()
  self.makehl:hideAll()
  self.spellhl:hideAll()
  self.widgethl:resetCache()
  self.overlay:beginFrame(0)
  self.overlay:endFrame()
  self._drewLastFrame = false
  if self.activeHelper and self.started then self.activeHelper:stop() end
  self.started = false
  self._lastLeaf = nil
  if not keepSelection then self.activeHelper = nil end
end

---The user explicitly deactivating the helper forgets the saved selection;
---plugin shutdown/reload must NOT, so boot can restore it.
function Manager:clearSelection()
  self:stopActive()
  PersistentDB:Delete(SAVE_KEY_NAME)
  PersistentDB:Delete(SAVE_KEY_TYPE)
end

---@private
function Manager:_resetQuestStates()
  self._questInfos, self._questStateVars, self._questConfigs = {}, {}, {}
  self._questStatesDirty = false
  self._questStatesReady, self._questStateTicks = Player.IsAvailable(), 0
end

---@param infos table<string, HelperInfo[]>
---@private
function Manager:_startUI(infos)
  local function select(kind, name) self:pick(kind, name) end
  local function deactivate() self:clearSelection() end

  -- before the UI, so a failure building that doesn't take the menu options down with it
  self.questMenu:start(self.entries, {
    onSelect = select,
    onStop = function()
      deactivate()
      UI:drawList() -- the UI's own deactivate button redraws itself; the menu doesn't
    end,
    isActive = function(kind, name) return self:isActiveEntry(kind, name) end,
  })

  UI:init(infos, select, deactivate)
end

function Manager:_setupProviders()
  ItemReq.setInventoryProvider({
    byId = function(objId) return self.inventory:count(objId) end,
    byCategory = function(id) return self.inventory:countCategory(id) end,
  })
  ItemReq.setWornProvider({
    byId = function(objId) return self.worn:count(objId) end,
    byCategory = function(id) return self.worn:countCategory(id) end,
  })

  -- the bank only answers while it is open
  local bankSeen = { ids = {}, categories = {} }
  local metalBankSeen = { ids = {}, categories = {} }
  ItemReq.setBankProvider({
    byId = function(objId)
      local c = self.bank:count(objId)
      if c ~= nil then
        bankSeen.ids[objId] = c
        BankReq.setSeen(config.Inv.BANK)
      end
      return bankSeen.ids[objId]
    end,
    byCategory = function(id)
      local c = self.bank:countCategory(id)
      if c ~= nil then
        bankSeen.categories[id] = c
        BankReq.setSeen(config.Inv.BANK)
      end
      return bankSeen.categories[id]
    end,
  })
  ItemReq.setMetalBankProvider({
    byId = function(objId)
      local c = self.metalBank:count(objId)
      if c ~= nil then
        metalBankSeen.ids[objId] = c
        BankReq.setSeen(config.Inv.METAL_BANK)
      end
      return metalBankSeen.ids[objId]
    end,
    byCategory = function(id)
      local c = self.metalBank:countCategory(id)
      if c ~= nil then
        metalBankSeen.categories[id] = c
        BankReq.setSeen(config.Inv.METAL_BANK)
      end
      return metalBankSeen.categories[id]
    end,
  })

  FreeInvSlot.setProvider(function() return self.inventory:emptySlots() end)
  FreeSlots.setStackProvider(function(objId)
    local obj = config.Obj.FromID(objId)
    return obj ~= nil and obj.stackType == ObjStackType.ALWAYS
  end)

  ItemReq.setGroundProvider(function(objId, coord)
    if not coord then return nil end

    local n = 0
    for _, pile in ipairs(Nearby.piles(objId)) do
      if pile.x == coord.x and pile.z == coord.z and pile.level == coord.level then n = n + 1 end
    end
    return n
  end)
end

---Restart the quest that the player was doing last time, if applicable
---@private
function Manager:_restartPreviousActive()
  if not self._resumePending then return end
  self._resumePending = false
  Event.Logic.Unsubscribe(RESUME_EVENT)
  if self.activeHelper then return end

  local savedName = PersistentDB:GetString(SAVE_KEY_NAME)
  local savedType = PersistentDB:GetString(SAVE_KEY_TYPE)
  if savedName and savedType then self:selectByNameAndType(savedType, savedName) end
end

---Check which vars we have to check for in a VarTransmit, taking into
---account var bits
---@param quest QuestTypeConfig?
---@param out table<string, boolean>
---@private
function Manager:_collectStateVars(quest, out)
  for _, progress in ipairs(quest and quest.masterQuestVars or {}) do
    local v = progress.varPlayer
    out[v.configName] = true
    if v.isVarBit and v.baseVar then out[v.baseVar.configName] = true end
  end
end

---Check the progress of the registered quests and collect their vars to be checked for
---in VarTransmits
---@param entries Quest[]
---@return HelperInfo[]
---@private
function Manager:_trackQuests(entries)
  local infos = {}
  for _, e in ipairs(entries) do
    local info = QuestHelper.getHelperInfo(e.configName, e.name)
    infos[#infos + 1] = info
    if e.configName then
      local q = config.Quest[e.configName] --[[@as QuestTypeConfig?]]
      self._questInfos[e.configName] = info
      self._questConfigs[e.configName] = q
      self:_collectStateVars(q, self._questStateVars)
    end
  end
  return infos
end

---Asks every one, so each refreshes
---@param reqs Requirement[]
---@return boolean
local function anyDirty(reqs)
  local dirty = false
  for _, req in ipairs(reqs) do
    if req:isDirty() then dirty = true end
  end
  return dirty
end

---Check if any reqs have refreshed their state, we only consider those that can often change, such as item reqs
---@private
function Manager:_checkRequirementsRefresh()
  local helper = self.activeHelper --[[@as Helper]]
  local stepReqs = self._stepReqs
  Util.trim(stepReqs, 0)
  if self.started and helper.topStep then helper.topStep:collectActiveReqs(stepReqs) end

  local dirty = anyDirty(helper:getAllRequirements())
  dirty = anyDirty(helper:getSectionRequirements()) or dirty
  dirty = anyDirty(stepReqs) or dirty
  if dirty then UI:onRequirementsChanged() end

  -- a row coming or going only changes the sidebar
  if anyDirty(helper:getRowRequirements()) then UI:onRowsChanged() end
end

---For each type of helper, build the info to be displayed in the overview page
---@param infoMapping table<string, fun(self: Manager, entries: Helper[])>
function Manager:_buildInfos(infoMapping)
  local infos = {}
  for kind, entries in pairs(self.entries) do
    local build = infoMapping[kind]
    if build then
      infos[kind] = build(self, entries)
    else
      infos[kind] = {}
      log(formatStr("[manager] could not provide helper info for type {} - will not be available in UI", kind))
    end
  end
  return infos
end

---Subscribe to generic events that the QH needs
---This is not a complete list, there are more events that are subscribed to, e.g. in certain Requirements
function Manager:_registerEvents()
  MaterialStorage.start()
  Event.GameStateChanged.Subscribe("questhelper:gamestate", function(e)
    if e.newState == GameState.LOBBY or e.newState == GameState.LOGINSCREEN then MaterialStorage.forget() end
    if e.newState == GameState.GAME then
      self._questStatesDirty = true
      self:_restartPreviousActive()
      local resuming = self.activeHelper ~= nil and not self.started
      self:startActive()
      if resuming and self.started then UI:selectHelper(self.activeHelper) end
    elseif e.oldState == GameState.GAME then
      self._questStatesReady = false
      self:stopActive(true)
    end
  end)

  Event.VarTransmit.Subscribe("questhelper:quest-states", function(e)
    if self._questStateVars[e.var.configName] then self._questStatesDirty = true end
  end)

  Event.ServerLogic.Subscribe("questhelper:tick", function()
    if not Player.IsAvailable() then return end
    self._questStateTicks = self._questStateTicks + 1
    if self._questStateTicks >= 5 then
      self._questStatesDirty, self._questStateTicks = true, 0
    end
    self:_refreshQuestStates()
    RegionMap.tick()
    MaterialStorage.tick()
    UI:refreshLodestone()
  end)

  local function clearWorldHints()
    self.overlay:clearHints()
    RegionMap.invalidate()
  end
  for _, name in ipairs(HINT_WORLD_EVENTS) do
    local event = Event[name]
    if event then event.Subscribe("questhelper:hints", clearWorldHints) end
  end

  -- Don't draw arrows or other unintended things on world map
  Event.VarTransmit.Subscribe("questhelper:check-worldmap", function(e)
    if e.var.configName == "WORLDMAP_FOCUS" then Overlay:setInWorldmap(e.newValue ~= -1) end
  end)

  Event.Logic.Subscribe("questhelper:fasttick", function(e)
    IfaceWalk.beginTick(e.logicTick)
    if self.activeHelper and self.started then self.activeHelper:tick() end
    local leaf = self:_currentLeaf()
    -- the map draws under the bottom layer
    local underMap = Overlay.inWorldmap and not Settings.get("windowsOnTop")
    UI:setCutsceneHidden(Cutscene.hides(leaf) or underMap)
    if not leaf then
      self.widgethl:hideAll()
      return
    end

    if self._detectionBudget:due("interface-detection", e.logicTick, UpdateBudget.INTERFACE_TICKS, leaf) then
      leaf:updateDetection()
      if Settings.get("dialogue") then
        local style = Settings.get("dialogueStyle")
        self.widgethl:highlightDialogue(leaf:openDialogSteps(), 0, leaf.dialogComponentIds, leaf.dialogInterfaceIds, style)
      else
        self.widgethl:hideAll()
      end
    end
  end)

  Event.Draw.Subscribe("questhelper:frame", function() self._frames:drawn() end)

  --TODO (maybe):  originally this was a `Draw` event, but since we
  --are doing `ShapeInstance:SetShapeData` regularly, it will prevent
  --the shape from being drawn that frame. Using Logic works, but
  --might be less pretty/smooth.
  --This is also the reason why this is currently split up from the above 'fasttick' event
  Event.Logic.Subscribe("questhelper:draw", function(e)
    IfaceWalk.beginTick(e.logicTick)
    local leaf = Cutscene.isActive() and self:_currentLeaf() or nil
    local inCutscene = Cutscene.hides(leaf)
    if inCutscene then
      if leaf then leaf:clearRender() end
      self.overlay:beginFrame(0)
      self.overlay:endFrame()
      self.overlay:clearHints()
      self.invhl:hideAll()
      self.makehl:hideAll()
      self.spellhl:hideAll()
      self._drewLastFrame = false
    end
    local tickrate = Settings.get("tickRate")

    self._drawTick = self._drawTick + 1
    if self._drawTick < tickrate or not self._frames:open() then return end

    Requirement.beginTick()
    ShapePool.beginFrame()
    local dt = self._drawTick * TICK_SECONDS
    self._drawTick = 0
    if CategoryIcons.search() then UI:onRequirementsChanged() end

    if not Player.IsAvailable() or not self.activeHelper then
      if self._drewLastFrame then
        self.overlay:beginFrame(0)
        self.overlay:endFrame()
        self._drewLastFrame = false
      end
      UI:redrawStep()
      return
    end
    if inCutscene then
      -- Hidden guidance still needs fresh conditions, including transient and latched quest state.
      self:_checkRequirementsRefresh()
      UI:redrawStep()
      return
    end
    self._drewLastFrame = true

    self:_drawFrame(dt)
    UI:redrawStep()
  end)
end

function Manager:_refreshQuestStates()
  if not self._questStatesDirty then return end
  self._questStatesDirty = false

  local changed, newlyStarted = false, {}
  for name, info in pairs(self._questInfos) do
    local q = self._questConfigs[name]
    local state = q and QuestHelper.stateOf(q) or Types.HelperState.UNKNOWN
    local canStart = not q or q.canStartQuest ~= false
    if state ~= info.state then
      if self._questStatesReady and info.state == Types.HelperState.NOT_STARTED and state == Types.HelperState.IN_PROGRESS then
        newlyStarted[#newlyStarted + 1] = info.name
      end
      info.state = state
      changed = true
    end
    if canStart ~= info.canStart then
      info.canStart = canStart
      changed = true
    end
  end
  self._questStatesReady = true
  if changed then UI:onQuestStatesChanged() end
  if Settings.get("autoStartQuests") and #newlyStarted == 1 and not self:isActiveEntry("quest", newlyStarted[1]) then
    self:pick("quest", newlyStarted[1])
  end
end

---@return Step?
function Manager:_currentLeaf() return self.activeHelper and self.started and self.activeHelper:getCurrentLeaf() or nil end

---@param dt number seconds since the last one
function Manager:_drawFrame(dt)
  self.overlay:beginFrame(dt)
  self.overlay:setOrigin(Here.tile() --[[@as CoordGrid]])

  local wanted -- needed for goto

  -- reqs can change even though we don't have an active leaf
  self:_checkRequirementsRefresh()
  -- start the step before drawing it
  if self.started then self.activeHelper:tick() end
  local leaf = self:_currentLeaf()
  local warning = self.activeHelper:getWarning()
  if warning ~= self._lastWarning then
    self._lastWarning = warning
    UI:refreshDetail()
  end
  if not leaf then
    self.invhl:hideAll()
    self.makehl:hideAll()
    self.spellhl:hideAll()
    goto endDraw
  end

  if leaf ~= self._lastLeaf then
    self._lastLeaf = leaf
    UI:onStepChanged()
  end

  self.overlay:setIconItem(leaf.iconSprite or leaf.iconItemId)
  self.overlay:setArrowRange((leaf --[[@as DetailedStep]]).arrowRange)
  self.activeHelper:render(self.overlay)

  self.widgethl:animate(dt)

  wanted = InvHighlight.wantedFor(leaf, self.activeHelper:getActiveRequirements(), self._wanted)
  self.invhl:highlight(self.overlay, id.Interface.TOPLEVEL_V2_INVENTORY, wanted, dt)
  -- an open production window replaces the spell's box
  do
    local products = leaf:productsNow()
    if self.makehl:highlight(products, products and MakeHighlight.materialsOf(leaf), dt, leaf:amountToMake()) then
      self.spellhl:hideAll()
    else
      self.spellhl:highlight(leaf.cast and leaf.cast.spell, dt)
    end
  end

  ::endDraw::
  self.overlay:endFrame()
end

-- So stopping logic actually matters here on teardown.,
function Manager:stop()
  self.questSearch:stop()
  MaterialStorage.stop()
  Event.GameStateChanged.Unsubscribe("questhelper:gamestate")
  Event.ServerLogic.Unsubscribe("questhelper:tick")
  Event.VarTransmit.Unsubscribe("questhelper:quest-states")
  Event.VarTransmit.Unsubscribe("questhelper:check-worldmap")
  Event.Logic.Unsubscribe(RESUME_EVENT)
  Event.Logic.Unsubscribe("questhelper:fasttick")
  Event.Draw.Unsubscribe("questhelper:frame")
  Event.Logic.Unsubscribe("questhelper:draw") -- TODO: In case we move the 'draw' event back to a real Draw event, move this also back
  for _, name in ipairs(HINT_WORLD_EVENTS) do
    if Event[name] then Event[name].Unsubscribe("questhelper:hints") end
  end
  self:stopActive()
  self.questMenu:stop()
  UI:destroy()
  self.overlay:destroy()
  self.invhl:destroy()
  self.makehl:hideAll()
  self.spellhl:hideAll()
  ShapePool.clear()
end

return Manager
