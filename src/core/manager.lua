-- QuestManager: top-level controller wiring quests to client events.
local FreeInvSlot = require("src/requirements/freeinvslot")
local InvFinder = require("src/dev/invfinder")
local InvHighlight = require("src/render/invhighlight")
local Overlay = require("src/render/overlay")
local QuestHelper = require("src/core/helpers/quest")
local UI = require("src/ui-new/main")
local WidgetHighlight = require("src/render/widgethighlight")

local Containers = require("src/game/containers")
local ItemReq = require("src/requirements/item")

local SAVE_KEY_NAME = "activeEntry"
local SAVE_KEY_TYPE = "activeEntryType"

---@class Manager
---@field entries table<EntryType, Entry[]>
---@field activeHelper Helper?
---@field started boolean
---@field overlay Overlay
---@field widget WidgetHighlight
---@field invhl InvHighlight
---@field surveyor any?
---@field sidebar Sidebar
---@field debug boolean
---@field loaders table<ImplementationType, Helper>
---
---@field private _dwellTile any?
---@field private _dwellHeld number
---@field private _dwellSeen any[]
---@field private _dwellCount number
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
  m.overlay = Overlay.new()

  -- RS3 dialogue interfaces: 1188 = "Choose an option" list, 1184 = NPC chat, 1191 = player chat.
  -- Colon call: :new is defined with an implicit self, so opts must be the 2nd arg.
  m.widget = WidgetHighlight:new({ interfaceIds = { 1188, 1184, 1191 } })

  m.invhl = InvHighlight.new()

  m._dwellTile, m._dwellHeld, m._dwellSeen, m._dwellCount = nil, 0, {}, 0

  m.surveyor = nil

  m.loaders = {
    table = require("src/core/tablespec"),
    data = require("src/core/dataspec"),
  }

  local prevProvider = ItemReq.getInventoryProvider()
  ItemReq.setInventoryProvider(function(objId)
    local c = Containers.count(objId)
    if c ~= nil then return c end
    if prevProvider then return prevProvider(objId) end
    return nil
  end)

  FreeInvSlot.setBackpackProvider(function() return Containers.backpack:occupiedSlots() end)

  m.debug = false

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
  --self.sidebar:update(self.activeHelper)
  UI:selectHelper(h)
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
    if e.name == name then return self:selectEntry(type, i) end
    -- The list shows the config.Quest display name (see getHelperInfo), which can differ from the
    -- roster entry name; match that too so clicking a quest still resolves.
    local q = config.Quest[e.configName or ""]
    if q and q.name == name then return self:selectEntry(type, i) end
  end

  log(formatStr("[manager] no named entry '{}' found for type {}", name, type))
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
  PersistentDB:Delete(SAVE_KEY_NAME)
  PersistentDB:Delete(SAVE_KEY_TYPE)
end

-- A cheap signature of the active helper's skill-requirement met-states, so the overlay refreshes
-- exactly when one flips (a skill-up crossing a required level) rather than only on var/inventory.
function Manager:reqStateSig(h)
  local parts = {}
  local ok, reqs = pcall(function() return h.getSkillRequirements and h:getSkillRequirements() end)
  if ok and type(reqs) == "table" then
    for _, r in ipairs(reqs) do
      local okc, met = pcall(function() return r.check and r:check() end)
      parts[#parts + 1] = okc and tostring(met) or "?"
    end
  end
  return table.concat(parts, ",")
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

  UI:init(infos, function(type, name) self:selectByNameAndType(type, name) end, function() self:stopActive() end)

  -- init sidebar
  -- self.sidebar.onStepNav = function(delta)
  --   local h = self.activeHelper
  --   if h and self.started then
  --     h:advance(delta)
  --     self.sidebar:update(h)
  --   end
  -- end

  local savedName = PersistentDB:GetString(SAVE_KEY_NAME)
  local savedType = PersistentDB:GetString(SAVE_KEY_TYPE)
  if savedName and savedType then self:selectByNameAndType(savedType, savedName) end

  Containers.restoreAll()
  Containers.refreshCarried()

  if self.debug or not Containers.carriedWired() then self.invFinder = InvFinder.new({ autowire = not Containers.carriedWired() }) end

  -- QH is only active in the 'Game' state
  Event.GameStateChanged.Subscribe("questhelper:gamestate", function(e)
    if e.newState == GameState.GAME then
      self:startActive()
    elseif e.oldState == GameState.GAME then
      self:stopActive()
    end
  end)

  --
  Event.ServerLogic.Subscribe("questhelper:tick", function()
    if not Player.IsAvailable() then return end
    if self.activeHelper and self.started then self.activeHelper:tick() end
    if self.invFinder then self.invFinder:tick() end

    Containers.refreshCarried()
    Containers.refreshBank()
    --self.sidebar:update(self.activeHelper)

    -- TODO: should extract this into subfucntion of inv
    local bp = Containers.backpack
    if self.invFinder == nil and bp.interfaceId ~= nil and not bp.everReady then
      self._invMiss = (self._invMiss or 0) + 1
      if self._invMiss > 20 then
        self._invMiss = 0
        bp:setInterfaceId(nil)
        self.invFinder = InvFinder.new()
      end
    elseif self.invFinder and self.invFinder.done and bp.interfaceId == nil then
      self._invMiss = (self._invMiss or 0) + 1
      if self._invMiss > 20 then
        self._invMiss = 0
        self.invFinder = InvFinder.new({ autowire = true })
      end
    end
  end)

  Event.Draw.Subscribe("questhelper:draw", function(e)
    if not Player.IsAvailable() then return end

    self._invFrame = (self._invFrame or 0) + 1
    if self._invFrame >= 6 then -- TODO: why 6?
      self._invFrame = 0
      local before = Containers.carriedSignature()
      Containers.refreshCarried()
      -- Refresh on inventory change OR when a skill req flips (skill-ups don't touch inventory/vars).
      local reqSig = (self.activeHelper and self.started) and self:reqStateSig(self.activeHelper) or ""
      if Containers.carriedSignature() ~= before or reqSig ~= self._reqSig then
        self._reqSig = reqSig
        UI:refresh()
      end
    end

    self.overlay:beginFrame(e.timeDeltaSecs)

    local pe = Player.GetEntity()
    self.overlay:setOrigin(pe.coordGrid)
    self:noteDwell(pe.coordGrid, e.timeDeltaSecs or 0.016)

    -- Draw the current leaf's targets when there is one. endFrame() runs every frame regardless, so
    -- pooled arrows/labels/icons that weren't drawn this frame get hidden -- otherwise the world
    -- arrow sticks at its last position once its target moves off-screen (or the step/quest ends).
    local leaf = (self.activeHelper and self.started) and self.activeHelper:getCurrentLeaf() or nil

    if leaf ~= self._lastLeaf then
      self._lastLeaf = leaf
      UI:refresh()
    end

    if leaf then
      self.overlay:setIconItem(leaf.iconItemId)
      self.activeHelper:render(self.overlay)

      local texts = leaf.dialogSteps
      if self.widget.debugTexts then texts = self.widget.debugTexts end
      self.widget:highlightMatching(texts, e.timeDeltaSecs or nil)

      local wanted = InvHighlight.wantedFor(leaf)
      self.invhl:highlight(Containers.backpack and Containers.backpack.interfaceId, wanted, e and e.timeDeltaSecs or nil)
    end

    self.overlay:endFrame()
  end)
end

---I think this is a 'dev' function to help us see where the player stood still?
function Manager:noteDwell(coord, dt)
  if type(coord) ~= "table" then return end
  local x, z, lvl = coord.x, coord.z, (coord.level or 0)
  if type(x) ~= "number" or type(z) ~= "number" then return end
  local key = x .. "," .. z .. "," .. lvl
  if key == self._dwellTile then
    self._dwellHeld = self._dwellHeld + (dt or 0.016)
  else
    self._dwellTile, self._dwellHeld = key, 0
    return
  end
  if self._dwellHeld < 1.2 or self._dwellSeen[key] then return end
  self._dwellSeen[key] = true
  if self._dwellCount >= 40 then return end
  self._dwellCount = self._dwellCount + 1
  if log then
    local stepText = "-"
    if self.activeHelper and self.started then
      local leaf = self.activeHelper:getCurrentLeaf()
      if leaf and type(leaf.text) == "table" then stepText = tostring(leaf.text[1]) end
    end
    log(string.format("[dwell] tile=%s | step: %s", key, stepText))
  end
end

function Manager:stop()
  self:stopActive()
  UI:destroy()
  -- if self.inspector then self.inspector:unregister() end
  -- TODO: shouldn't we just destroy?
  --self.sidebar:setVisible(false)
  Event.GameStateChanged.Unsubscribe("questhelper:gamestate")
  Event.ServerLogic.Unsubscribe("questhelper:tick")
  Event.Draw.Unsubscribe("questhelper:draw")
end

return Manager
