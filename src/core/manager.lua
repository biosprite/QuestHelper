-- QuestManager: top-level controller wiring quests to client events.
local FreeInvSlot = require("src/requirements/freeinvslot")
local InvHighlight = require("src/render/invhighlight")
local Overlay = require("src/render/overlay")
local QuestHelper = require("src/core/helpers/quest")
local QuestMenu = require("src/game/questmenu")
local UI = require("src/ui/main")
local WidgetHighlight = require("src/render/widgethighlight")

local Container = require("src/game/container")
local ItemReq = require("src/requirements/item")
local RegionMap = require("src/game/regionmap")

local SAVE_KEY_NAME = "activeEntry"
local SAVE_KEY_TYPE = "activeEntryType"

---@class Manager
---@field entries table<EntryType, Entry[]>
---@field activeHelper Helper?
---@field started boolean
---@field overlay Overlay
---@field widget WidgetHighlight
---@field invhl InvHighlight
---@field questMenu QuestMenu
---@field surveyor any?
---@field debug boolean
---@field loaders table<ImplementationType, Helper>
---@field private _drawTickRate integer Configurable value to only perform the draw tick every tickRate times
---@field private _drawTick integer
local Manager = {}
Manager.__index = Manager

---@generic T
---@param self T
---@return T
function Manager:new()
  local m = setmetatable({}, self)

  m.entries = {}
  m.activeHelper = nil
  m.started = false
  m.overlay = Overlay:new()

  -- MODAL_CHOICE is the numbered "Select an Option" list, the statues in You Are It for one
  m.widget = WidgetHighlight:new({
    interfaceIds = { id.Interface.CHOICE_V2, id.Interface.CHAT_V2_LEFT, id.Interface.CHAT_V2_RIGHT, id.Interface.MODAL_CHOICE },
  })
  m.invhl = InvHighlight:new()
  m.questMenu = QuestMenu:new()

  m.loaders = {
    table = require("src/core/tablespec"),
    data = require("src/core/dataspec"),
  }

  m.inventory = Container:new("INV")
  m.worn = Container:new("WORN")
  m.bank = Container:new("BANK")
  m.metalBank = Container:new("METAL_BANK")

  -- TODO: if needed make this configurable option
  m._drawTickRate = 1
  m._drawTick = 0

  ItemReq.setInventoryProvider({
    byId = function(objId) return m.inventory:count(objId) end,
    byCategory = function(id) return m.inventory:countCategory(id) end,
  })
  ItemReq.setWornProvider({
    byId = function(objId) return m.worn:count(objId) end,
    byCategory = function(id) return m.worn:countCategory(id) end,
  })
  -- the bank only answers while it is open, so remember what was there the last time we looked
  local bankSeen = {}
  ItemReq.setBankProvider({
    byId = function(objId)
      local c = m.bank:count(objId)
      if c ~= nil then bankSeen[objId] = c end
      return bankSeen[objId]
    end,
    byCategory = function(id) return m.bank:countCategory(id) end,
  })
  ItemReq.setMetalBankProvider({
    byId = function(objId) return m.metalBank:count(objId) end,
    byCategory = function(id) return m.metalBank:countCategory(id) end,
  })

  FreeInvSlot.setProvider(function() return m.inventory:emptySlots() end)

  ItemReq.setGroundProvider(function(objId, coord)
    if not coord then return nil end

    local found = ObjStackList.ByConfigID(objId)
    if not found then return nil end

    local n = 0
    for _, e in ipairs(found) do
      if e.isValid then
        local c = e.coordGrid
        if c and c.x == coord.x and c.z == coord.z and c.level == coord.level then n = n + 1 end
      end
    end
    return n
  end)

  return m
end

---@param type EntryType
---@param entry Entry
function Manager:register(type, entry)
  local typed = self.entries[type]
  if not typed then
    typed = {}
    self.entries[type] = typed
  end

  typed[#typed + 1] = entry
end

---@param entries Entry[]
function Manager:registerQuests(entries)
  for _, q in ipairs(entries) do
    self:register("quest", q)
  end
end

---@param entry Entry
---@return Helper?
function Manager:instantiate(entry)
  if not entry.path and not entry.data then return nil end
  log(formatStr("[manager] instantiating {}", entry.name))

  -- already instantiated
  if entry._helper then return entry._helper end

  ---@type Helper
  local helper
  if entry.implementation == "class" then
    helper = require(entry.path)
    log(formatStr("[manager] class-based implementation started: {}", helper.name))
  else
    local loader = self.loaders[entry.implementation]
    if not loader then
      log(formatStr("[manager] invalid implementation type {} specified ({})", entry.implementation, entry.name))
      return nil
    end

    local input = entry.implementation == "data" and entry.data or entry.path
    if not input then
      log(
        formatStr(
          "[manager] implementation {} requires {} to be present",
          entry.implementation,
          entry.implementation == "data" and "data" or "path"
        )
      )
      return nil
    end

    --let's wrap the actual loader in a pcall since we're planning to let people share their helpers
    --even though it's not yet functioning
    local ok, h = pcall(function() return loader:new(entry.name, entry.configName, require(input)) end)
    if not ok then
      log(formatStr("[manager] failed to load {}: {}", entry.name, h))
      return nil
    end

    helper = h
  end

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
  if not self.activeHelper or self.started then return end

  local success = self.activeHelper:start()
  if not success then
    log(formatStr("[manager] failed to start entry {}", self.activeHelper.name))
    return
  end

  self.started = true
end

function Manager:stopActive()
  if self.activeHelper and self.started then
    self.activeHelper:stop()
    self.activeHelper = nil
    self.started = false
  end
end

---The user explicitly deactivating the helper forgets the saved selection;
---plugin shutdown/reload must NOT, so boot can restore it.
function Manager:clearSelection()
  self:stopActive()
  PersistentDB:Delete(SAVE_KEY_NAME)
  PersistentDB:Delete(SAVE_KEY_TYPE)
end

function Manager:start()
  local infos = {}
  for type, entries in pairs(self.entries) do
    infos[type] = {}

    if type == "quest" then
      for _, e in
        ipairs(entries --[[@as Quest[] ]] or {})
      do
        table.insert(infos[type], QuestHelper.getHelperInfo(e.configName, e.name))
      end
      goto continue
    end

    -- Implement area tasks etc here

    log(formatStr("[manager] could not provide helper info for type {} - will not be available in UI", type))

    ::continue::
  end

  -- before the UI, so a failure building that doesn't take the menu options down with it
  self.questMenu:start(self.entries, {
    onSelect = function(type, name)
      if self:selectByNameAndType(type, name) then UI:revealWindows() end
    end,
    -- as the UI's own deactivate button does
    onStop = function()
      self:clearSelection()
      UI:drawList()
    end,
    isActive = function(type, name) return self:isActiveEntry(type, name) end,
  })

  UI:init(infos, function(type, name) self:selectByNameAndType(type, name) end, function() self:clearSelection() end)

  local savedName = PersistentDB:GetString(SAVE_KEY_NAME)
  local savedType = PersistentDB:GetString(SAVE_KEY_TYPE)
  if savedName and savedType then self:selectByNameAndType(savedType, savedName) end

  -- QH is only active in the 'Game' state
  Event.GameStateChanged.Subscribe("questhelper:gamestate", function(e)
    if e.newState == GameState.GAME then
      self:startActive()
    elseif e.oldState == GameState.GAME then
      self:stopActive()
    end
  end)

  Event.ServerLogic.Subscribe("questhelper:tick", function()
    if not Player.IsAvailable() then return end
    RegionMap.tick()
  end)
  Event.Logic.Subscribe("questhelper:fasttick", function()
    if self.activeHelper and self.started then self.activeHelper:tick() end
  end)

  -- Cutscenes are not exposed to the plugin API; this client var reads false only while one plays.
  local function inCutscene()
    local v = var.VarClient["CUTSCENE_SUBTITLE_HIDE"]
    return v ~= nil and v.value == false
  end

  --TODO: after bug is fixed; replace 0.02 back to e.timeDeltaSecs
  --and the Logic event to Draw event
  local function drawFrame(e)
    self.overlay:beginFrame(0.02)
    local pe = Player.GetEntity()
    self.overlay:setOrigin(pe.coordGrid)

    local leaf = self.started and self.activeHelper:getCurrentLeaf() or nil

    local wanted -- needed for goto
    -- reqs can change even though we don't have an active leaf
    self:checkRequirementsRefresh(leaf)
    if not leaf then goto endDraw end

    if leaf ~= self._lastLeaf then
      self._lastLeaf = leaf
      UI:onStepChanged()
    end

    -- only the world comes down: a cutscene can stop on an option box, so its options stay lit
    if inCutscene() and not leaf._allowInCutscene then
      leaf:clearRender()
      self.widget:highlightMatching(leaf:openDialogSteps(), 0.02)
      self.invhl:highlight(id.Interface.TOPLEVEL_V2_INVENTORY, {}, 0.02)
      goto endDraw
    end

    self.overlay:setIconItem(leaf.iconItemId)
    self.activeHelper:render(self.overlay)

    self.widget:highlightMatching(leaf:openDialogSteps(), 0.02 or nil)

    wanted = InvHighlight.wantedFor(leaf)
    self.invhl:highlight(id.Interface.TOPLEVEL_V2_INVENTORY, wanted, 0.02 or nil)

    ::endDraw::
    self.overlay:endFrame()
  end

  Event.Logic.Subscribe("questhelper:draw", function(e)
    -- Limit draw events to the tickrate
    self._drawTick = self._drawTick + 1
    if self._drawTick ~= self._drawTickRate then return end
    self._drawTick = 0

    if not Player.IsAvailable() then return end
    if not self.activeHelper then
      -- an empty frame still hides last frame's arrows, labels and icons
      if self._drewLastFrame then
        self.overlay:beginFrame(0.02)
        self.overlay:endFrame()
        self._drewLastFrame = false
      end
      return
    end
    self._drewLastFrame = true

    -- cutscenes rebuild the game UI under us; a dead component raises mid-frame
    drawFrame(e)
    -- local ok, err = pcall(drawFrame, e)
    -- if not ok then
    --   log("[questhelper] draw failed, rebuilding overlay:", err)
    --   self.overlay:destroy()
    --   self.invhl:destroy()
    -- end
  end)
end

---Check if any reqs have refreshed their state, we only consider those that can often change, such as item reqs
---@param leaf Step?
function Manager:checkRequirementsRefresh(leaf)
  local skillReqs = self.activeHelper:getSkillRequirements()
  local itemReqs = self.activeHelper:getRequiredItems()
  local recommendedReqs = self.activeHelper:getRecommendedItems()
  local generalReqs = self.activeHelper:getGeneralRequirements()
  local leafReqs = leaf and leaf:getRequirements() or {}
  local leafRecommended = leaf and leaf:getRecommended() or {}

  local dirty = false

  -- we want to iterate all reqs and not short circuit cause this is also a trigger
  -- for them to update their status
  for _, t in ipairs({ skillReqs, itemReqs, recommendedReqs, generalReqs, leafReqs, leafRecommended }) do
    for _, req in ipairs(t) do
      if req:isDirty() then
        dirty = true
        goto checkdirty
      end
    end
  end

  ::checkdirty::
  if dirty then UI:onRequirementsChanged() end
end

function Manager:stop()
  self:stopActive()
  self.questMenu:stop()
  UI:destroy()
  self.overlay:destroy()
  self.invhl:destroy()
  Event.GameStateChanged.Unsubscribe("questhelper:gamestate")
  Event.ServerLogic.Unsubscribe("questhelper:tick")
  -- both sit on Logic; move the draw one back with the TODO above
  Event.Logic.Unsubscribe("questhelper:fasttick")
  Event.Logic.Unsubscribe("questhelper:draw")
end

return Manager
