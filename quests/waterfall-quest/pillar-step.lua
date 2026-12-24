-- Tracks elemental runes placed on the six Baxtorian Falls pillars.
-- The game exposes no pillar vars, so we correlate MiniMenu "Use -> Pillar" clicks with
-- InventoryUpdated (-1 rune) while adjacent to that pillar, persisted per character via Progress.
-- A rune that went in unseen is learnt from the game's message when it is used there again.

local Coords = require("src/coords")
local Distance = require("src/game/distance")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Progress = require("src/core/progress")
local Requirement = require("src/requirements/requirement")

local PILLAR_LOC = id.Loc.STONEPILLAR_SMALL_WATERFALL_QUEST
local STORAGE_KEY = "pillar-runes"
local PILLAR_COUNT = 6
-- the client can still show you a tile short when the rune lands
local INTERACT_RANGE = 2
local ALREADY_PLACED = "remember putting that type of rune"
local STEP_TEXT =
  "Use an air, a water and an earth rune on each of the six pillars (%d/%d pillars done). Glarial's amulet before all eighteen runes floods the room."

---@class WaterfallRuneSpec
---@field key "air"|"water"|"earth"
---@field name string
---@field id integer

---@type WaterfallRuneSpec[]
local RUNES = {
  { key = "air", name = "Air runes", id = id.Obj.AIRRUNE },
  { key = "water", name = "Water runes", id = id.Obj.WATERRUNE },
  { key = "earth", name = "Earth runes", id = id.Obj.EARTHRUNE },
}

local ALL_RUNE_IDS = { id.Obj.AIRRUNE, id.Obj.WATERRUNE, id.Obj.EARTHRUNE }

-- Actions that do not cancel walking to or placing a rune on a pillar (including queueing Use on the next rune).
local KEEP_PENDING_VERBS = {
  [""] = true,
  cancel = true,
  continue = true,
  examine = true,
  select = true,
  use = true,
}

---@param s any
---@return string
local function cleanText(s) return tostring(s or ""):gsub("<[^>]+>", ""):match("^%s*(.-)%s*$"):lower() end

---@param text string
---@return WaterfallRuneSpec?
local function runeNamed(text)
  for _, rune in ipairs(RUNES) do
    if text:find(rune.key .. " rune", 1, true) then return rune end
  end
end

---@param x integer
---@param z integer
---@param level integer
---@return string
local function pillarKey(x, z, level) return ("%d:%d:%d"):format(x, z, level) end

---@param placed table<string, boolean>?
---@return boolean
local function isPillarComplete(placed) return placed ~= nil and placed.air == true and placed.water == true and placed.earth == true end

---@param inv Inv?
---@return table<string, integer>?
local function getRuneCounts(inv)
  inv = inv or Inventory.Find(config.Inv.INV)
  if not inv then return nil end

  local counts = {}
  for _, rune in ipairs(RUNES) do
    counts[rune.key] = inv:GetTotal(rune.id)
  end
  return counts
end

---@param raw any
---@return table<string, table<string, boolean>>
local function copyPillarMap(raw)
  local out = {}
  if type(raw) ~= "table" then return out end
  for key, runes in pairs(raw) do
    if type(key) == "string" and type(runes) == "table" then
      local entry = {}
      for _, rune in ipairs(RUNES) do
        if runes[rune.key] == true then entry[rune.key] = true end
      end
      if next(entry) ~= nil then out[key] = entry end
    end
  end
  return out
end

---@class TrackerRequirement: Requirement
---@field tracker WaterfallPillarTracker
---@field test fun(tracker: WaterfallPillarTracker): boolean
---@field private _seenVersion integer
local TrackerRequirement = setmetatable({}, Requirement)
TrackerRequirement.__index = TrackerRequirement

---@param text string
---@param tracker WaterfallPillarTracker
---@param test fun(tracker: WaterfallPillarTracker): boolean
---@return TrackerRequirement
function TrackerRequirement:new(text, tracker, test)
  local r = Requirement.new(self, text)
  r.tracker = tracker
  r.test = test
  r._seenVersion = -1
  return r
end

---@return boolean
function TrackerRequirement:_check() return self.test(self.tracker) end

---@return boolean
function TrackerRequirement:isDirty()
  local dirty = Requirement.isDirty(self)
  local version = self.tracker:version()
  if version ~= self._seenVersion then
    self._seenVersion = version
    dirty = true
  end
  self._dirtyResult = dirty
  return dirty
end

---@class RemainingRuneRequirement: ItemRequirement
---@field tracker WaterfallPillarTracker
---@field runeKey "air"|"water"|"earth"
local RemainingRuneRequirement = setmetatable({}, ItemRequirement)
RemainingRuneRequirement.__index = RemainingRuneRequirement

---@param spec WaterfallRuneSpec
---@param tracker WaterfallPillarTracker
---@return RemainingRuneRequirement
function RemainingRuneRequirement:new(spec, tracker)
  local r = ItemRequirement.new(self, spec.name, spec.id, PILLAR_COUNT)
  r:setHighlightInInventory(true)
  r.tracker = tracker
  r.runeKey = spec.key
  return r
end

---@return nil
---@private
function RemainingRuneRequirement:_syncQty() self:setQuantity(self.tracker:remainingFor(self.runeKey)) end

---@return boolean
---@protected
function RemainingRuneRequirement:_check()
  self:_syncQty()
  return ItemRequirement._check(self)
end

---@return boolean
function RemainingRuneRequirement:isDirty()
  self:_syncQty()
  return ItemRequirement.isDirty(self)
end

---@return boolean
function RemainingRuneRequirement:shouldDisplay()
  self:_syncQty()
  return self.qty > 0 and ItemRequirement.shouldDisplay(self)
end

---@class WaterfallPillarClick
---@field key string
---@field x integer
---@field z integer
---@field level integer
---@field rune WaterfallRuneSpec? in hand at the click, nil when not seen

---@class WaterfallPillarTracker
---@field questConfigName string
---@field pillarRoom Zone
---@field private _pillars table<string, table<string, boolean>>
---@field private _loadedFor string?
---@field private _hasSaved boolean
---@field private _clicks WaterfallPillarClick[] a rune may still land from these, oldest first
---@field private _inHand WaterfallRuneSpec?
---@field private _prevCounts table<string, integer>?
---@field private _version integer
---@field private _allDoneReq TrackerRequirement?
---@field private _runeReqs RemainingRuneRequirement[]?
local PillarTracker = {}
PillarTracker.__index = PillarTracker

---@param questConfigName string
---@param pillarRoom Zone
---@return WaterfallPillarTracker
function PillarTracker:new(questConfigName, pillarRoom)
  local t = setmetatable({}, self)
  t.questConfigName = questConfigName
  t.pillarRoom = pillarRoom
  t._pillars = {}
  t._loadedFor = nil
  t._hasSaved = false
  t._clicks = {}
  t._prevCounts = nil
  t._version = 0
  return t
end

---@return TrackerRequirement
function PillarTracker:allDoneRequirement()
  if not self._allDoneReq then
    self._allDoneReq = TrackerRequirement:new("All six pillars charged with runes", self, function(t) return t:allDone() end)
  end
  return self._allDoneReq
end

---@return RemainingRuneRequirement[]
function PillarTracker:runeRequirements()
  if not self._runeReqs then
    self._runeReqs = {}
    for i, spec in ipairs(RUNES) do
      self._runeReqs[i] = RemainingRuneRequirement:new(spec, self)
    end
  end
  return self._runeReqs
end

---@param pillars table<string, table<string, boolean>>
---@param loadedFor string?
---@param hasSaved boolean
---@private
function PillarTracker:_resetState(pillars, loadedFor, hasSaved)
  self._pillars = pillars
  self._loadedFor = loadedFor
  self._hasSaved = hasSaved
  self._clicks = {}
  self._version = self._version + 1
end

---Keep in-memory state aligned with the logged-in character and PersistentDB
---(login transitions, account switches, and dev quest resets via Progress.forget).
---@return nil
function PillarTracker:sync()
  local who = Progress.character()
  if who == nil then
    if self._loadedFor ~= nil or next(self._pillars) ~= nil then
      self._prevCounts = nil
      self:_resetState({}, nil, false)
    end
    return
  end

  if who ~= self._loadedFor then
    local saved = Progress.get(self.questConfigName, STORAGE_KEY)
    self:_resetState(copyPillarMap(saved), who, saved ~= nil)
  elseif self._hasSaved and Progress.get(self.questConfigName, STORAGE_KEY) == nil then
    self:_resetState({}, who, false)
  end
end

---@return integer
function PillarTracker:version()
  self:sync()
  return self._version
end

---@param predicate fun(placed: table<string, boolean>): boolean
---@return integer
---@private
function PillarTracker:_countPillars(predicate)
  self:sync()
  local count = 0
  for _, placed in pairs(self._pillars) do
    if predicate(placed) then count = count + 1 end
  end
  return math.min(count, PILLAR_COUNT)
end

---@param key string
---@return boolean
function PillarTracker:isPillarDone(key)
  self:sync()
  return isPillarComplete(self._pillars[key])
end

---@param key string
---@return integer[]
function PillarTracker:missingRuneIds(key)
  self:sync()
  local placed = self._pillars[key]
  local missing = {}
  for _, rune in ipairs(RUNES) do
    if not (placed and placed[rune.key]) then missing[#missing + 1] = rune.id end
  end
  return missing
end

---@return integer
function PillarTracker:completedPillars() return self:_countPillars(isPillarComplete) end

---@param runeKey "air"|"water"|"earth"
---@return integer
function PillarTracker:remainingFor(runeKey)
  return math.max(0, PILLAR_COUNT - self:_countPillars(function(p) return p[runeKey] == true end))
end

---@return boolean
function PillarTracker:allDone() return self:completedPillars() >= PILLAR_COUNT end

---@return nil
function PillarTracker:snapshotInventory()
  self:sync()
  self._prevCounts = getRuneCounts()
end

---@return nil
function PillarTracker:clearPending()
  self._clicks, self._inHand = {}, nil
  self._prevCounts = nil
end

---A rune can still land from the pillar you are next to as you click away.
---@return nil
---@private
function PillarTracker:_clickAway()
  local last = self._clicks[#self._clicks]
  self._clicks = {}
  if not last or not Player.IsAvailable() then return end
  local playerCoord = Player.GetEntity().coordGrid
  if playerCoord.level == last.level and Distance.chebyshev(playerCoord, last) <= 1 then self._clicks[1] = last end
end

---The click a rune landed from, nil when two pillars fit. A missed rune can be
---used again to put it right, a wrong one would send you to the statue early.
---@param rune WaterfallRuneSpec? nil for any
---@return WaterfallPillarClick?
---@private
function PillarTracker:_takeClick(rune)
  if not Player.IsAvailable() then return nil end
  local playerCoord = Player.GetEntity().coordGrid
  local found, foundAt, nearest, unsure = nil, 0, INTERACT_RANGE + 1, false
  for i, click in ipairs(self._clicks) do
    local fits = click.level == playerCoord.level and (not rune or not click.rune or click.rune == rune)
    local away = Distance.chebyshev(playerCoord, click)
    if fits and away < nearest then
      found, foundAt, nearest, unsure = click, i, away, false
    elseif fits and found and away == nearest and click.key ~= found.key then
      unsure = true
    end
  end
  if not found or unsure then return nil end

  self._clicks = { table.unpack(self._clicks, foundAt + 1) }
  return found
end

---@param key string
---@param runeKey "air"|"water"|"earth"
---@return nil
---@private
function PillarTracker:_markPlaced(key, runeKey)
  local placed = self._pillars[key] or {}
  if placed[runeKey] then return end

  placed[runeKey] = true
  self._pillars[key] = placed
  self._version = self._version + 1
  -- Fresh copy so Progress.save always sees a change and writes to PersistentDB.
  Progress.save(self.questConfigName, STORAGE_KEY, copyPillarMap(self._pillars))
  self._hasSaved = Progress.ready()
end

---@param event table?
---@return nil
function PillarTracker:onMenuEntrySelected(event)
  self:sync()
  local entry = event and event.entry
  if not entry then return end

  local verb, named = cleanText(entry.verbText), runeNamed(cleanText(entry.fullText))
  local locData = entry.locData
  if not locData then
    if verb == "use" then
      self._inHand = named
    elseif verb == "drop" then
      self._clicks = {}
    elseif not KEEP_PENDING_VERBS[verb] then
      self:_clickAway()
    end
    return
  end

  local locId = (locData.config and locData.config.id) or locData.configID
  local x, z = locData.coordGridX, locData.coordGridZ
  local level = Player.IsAvailable() and Player.GetEntity().coordGrid.level or 0

  self:_clickAway()
  if verb == "use" and locId == PILLAR_LOC and x and z and self.pillarRoom:contains(Coords.worldPoint(x, z, level)) then
    self._clicks[#self._clicks + 1] = { key = pillarKey(x, z, level), x = x, z = z, level = level, rune = named or self._inHand }
    if self._prevCounts == nil then self._prevCounts = getRuneCounts() end
  end
end

---@param event table?
---@return nil
function PillarTracker:onInventoryUpdated(event)
  self:sync()
  if not event or not event.inv or event.inv.id ~= config.Inv.INV.id then return end

  local after = getRuneCounts(Inventory.Find(event.inv))
  local before = self._prevCounts
  self._prevCounts = after
  if not before or not after or #self._clicks == 0 then return end

  local changedRune, changedCount = nil, 0
  for _, rune in ipairs(RUNES) do
    local delta = after[rune.key] - before[rune.key]
    if delta ~= 0 then
      changedCount = changedCount + 1
      if delta == -1 then changedRune = rune end
    end
  end
  if changedCount ~= 1 or not changedRune then return end

  local click = self:_takeClick(changedRune)
  if click then self:_markPlaced(click.key, changedRune.key) end
end

---@param event ChatMessageEventPayload
---@return nil
function PillarTracker:onChatMessage(event)
  if not event.chatMessage:lower():find(ALREADY_PLACED, 1, true) then return end
  self:sync()
  local click = self:_takeClick()
  if click and click.rune then self:_markPlaced(click.key, click.rune.key) end
end

---@class WaterfallPillarStep: LocStep
---@field tracker WaterfallPillarTracker
---@field private _eventPrefix string
local PillarStep = setmetatable({}, LocStep)
PillarStep.__index = PillarStep

---@param helper Helper
---@param tracker WaterfallPillarTracker
---@param coord CoordGrid
---@return WaterfallPillarStep
function PillarStep:new(helper, tracker, coord)
  local s = LocStep.new(self, helper, STEP_TEXT:format(0, PILLAR_COUNT), PILLAR_LOC, coord, table.unpack(tracker:runeRequirements())) --[[@as WaterfallPillarStep]]
  s:allowMultipleHighlights(true)
  s:addLocIcon(PILLAR_LOC, ALL_RUNE_IDS)
  s.tracker = tracker
  s._eventPrefix = "waterfall-pillars-" .. tostring(s)
  return s
end

---@return nil
---@private
function PillarStep:_updateText() self.text = { STEP_TEXT:format(self.tracker:completedPillars(), PILLAR_COUNT) } end

---@return nil
function PillarStep:startUp()
  LocStep.startUp(self)
  self.tracker:snapshotInventory()
  Event.MiniMenuEntrySelected.Subscribe(self._eventPrefix .. ":menu", function(e) self.tracker:onMenuEntrySelected(e) end)
  Event.InventoryUpdated.Subscribe(self._eventPrefix .. ":inv", function(e)
    self.tracker:onInventoryUpdated(e)
    self:_updateText()
  end)
  Event.ChatMessage.Subscribe(self._eventPrefix .. ":chat", function(e)
    self.tracker:onChatMessage(e)
    self:_updateText()
  end)
  self:_updateText()
end

---@return nil
function PillarStep:shutDown()
  Event.MiniMenuEntrySelected.Unsubscribe(self._eventPrefix .. ":menu")
  Event.InventoryUpdated.Unsubscribe(self._eventPrefix .. ":inv")
  Event.ChatMessage.Unsubscribe(self._eventPrefix .. ":chat")
  self.tracker:clearPending()
  LocStep.shutDown(self)
end

---@param out Requirement[]
---@return nil
function PillarStep:collectActiveReqs(out)
  LocStep.collectActiveReqs(self, out)
  out[#out + 1] = self.tracker:allDoneRequirement()
end

---@return nil
function PillarStep:refresh()
  LocStep.refresh(self)
  self:_updateText()
end

---@return LocEntity[]
---@protected
function PillarStep:resolve()
  local locs = LocStep.resolve(self)
  if #locs == 0 then return locs end

  local playerCoord = Player.IsAvailable() and Player.GetEntity().coordGrid or nil
  local remaining, nearestKey, nearestDist = {}, nil, math.huge

  for _, loc in ipairs(locs) do
    local c = loc.coordGrid
    if c and self.tracker.pillarRoom:contains(c) then
      local key = pillarKey(c.x, c.z, c.level)
      if not self.tracker:isPillarDone(key) then
        remaining[#remaining + 1] = loc
        if playerCoord then
          local d = Distance.squared(c, playerCoord)
          if d < nearestDist then
            nearestDist, nearestKey = d, key
          end
        end
      end
    end
  end

  if nearestKey then self:addLocIcon(PILLAR_LOC, self.tracker:missingRuneIds(nearestKey)) end
  return remaining
end

return {
  PillarStep = PillarStep,
  PillarTracker = PillarTracker,
}
