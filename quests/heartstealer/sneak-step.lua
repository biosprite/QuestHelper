-- Basement solver: points at the next safe tile, then counts down to a gap in the guards'
-- patrols and says when to go. Guard positions are read live every server tick.
-- I made this by creating a tracker that recorded the guards full rotations, then
-- determined which guards mattered for each leg and what their 'windows of opportunity' were

local DetailedStep = require("src/steps/detailed")
local RegionMap = require("src/game/regionmap")
local Settings = require("src/core/settings")
local UI = require("src/ui/main")
local basement = require("quests/heartstealer/basement") --this has the guard routes, legs and windows

local MOVE_DELAY = 2 -- ticks from a click until the player starts moving, rough estimate
local CRATE_DELAY = 4 -- climbing out of a crate costs at least 2 more -.-
local MIN_GAP = 6 -- shortest gap worth calling, so "Go!" stays up for at least four ticks
local SEARCH_TICKS = 1500
local GO_COLOUR = "metColour" -- the player's "Requirements met" colour from the settings
local caughtSpot = { x = 1311, z = 6747 }

local guardNames = {
  [id.NPC.HEARTSTEALER_GUARD_BASEMENT_WEST_1] = "WEST_1",
  [id.NPC.HEARTSTEALER_GUARD_BASEMENT_EAST_1] = "EAST_1",
  [id.NPC.HEARTSTEALER_GUARD_BASEMENT_EAST_2] = "EAST_2",
  [id.NPC.HEARTSTEALER_GUARD_BASEMENT_EAST_3] = "EAST_3",
  [id.NPC.HEARTSTEALER_GUARD_BASEMENT_NORTH_1] = "NORTH_1",
  [id.NPC.HEARTSTEALER_GUARD_BASEMENT_NORTH_2] = "NORTH_2",
  [id.NPC.HEARTSTEALER_GUARD_BASEMENT_NORTH_3] = "NORTH_3",
}

local function stateKey(x, z, facing) return x .. "," .. z .. "," .. facing end

-- makes a lookup table of all the guard routes based on server ticks. table is keyed on x,z,facing
local loops = {}
for name, runs in pairs(basement.routes) do
  local loop = { length = 0, first = {}, last = {} }
  for _, r in ipairs(runs) do
    local k = stateKey(r[1], r[2], r[3])
    loop.first[k] = loop.length
    loop.length = loop.length + r[4]
    loop.last[k] = loop.length - 1
  end
  loops[name] = loop
end

-- used to check if player is on the waiting tile
local function playerTile()
  if not Player.IsAvailable() then return nil end
  local me = Player.GetEntity()
  return me and RegionMap.toSource(me.coordGrid)
end

--a var changes when the player is in the box, used to make reaction time slower
local function hiding()
  local v = var.VarPlayer.HEARTSTEALER_TEMP_PLAYER
  return v ~= nil and (v.value >> 8) & 1 == 1
end

---@class HeartstealerSneakStep: DetailedStep
---@field room string
---@field legs table[]
local SneakStep = setmetatable({}, DetailedStep)
SneakStep.__index = SneakStep

---@param helper Helper
---@param room string key in basement.rooms
function SneakStep:new(helper, room)
  local s = DetailedStep.new(self, helper, "Go to the marked tile and wait there.")
  s.room = room
  s.legs = {}
  for i, leg in ipairs(basement.rooms[room]) do --adding all the legs in, along with windows
    local windows = {}
    for _, w in ipairs(leg.windows) do
      local loop = loops[w.guard]
      windows[#windows + 1] = {
        guard = w.guard,
        loop = loop,
        from = loop.first[stateKey(w.from[1], w.from[2], w.from[3])],
        to = loop.last[stateKey(w.to[1], w.to[2], w.to[3])],
      }
    end
    s.legs[i] = { start = leg.start, crate = leg.crate, target = leg.target, targetText = leg.targetText, windows = windows }
  end
  return s
end

function SneakStep:startUp()
  DetailedStep.startUp(self)
  self.tick, self.legIndex, self.guards = 0, 1, {}
  self.armed, self.skipUntil, self.running, self.goLeg = nil, nil, nil, nil
  Event.ServerLogic.Subscribe("heartstealer:sneak:" .. self.room, function() self:_update() end)
end

function SneakStep:shutDown()
  Event.ServerLogic.Unsubscribe("heartstealer:sneak:" .. self.room)
  DetailedStep.shutDown(self)
end

-- A guard's phase is exact once he has stepped into a new state; while he stands still it counts up.
function SneakStep:_readGuards()
  for _, npc in ipairs(NPCList.ByName("Museum guard")) do
    local name = guardNames[npc.configID] --skips guards we don't care about
    local src = name and RegionMap.toSource(npc.coordGrid)
    if src then
      local loop, g = loops[name], self.guards[name] or {}
      local k = stateKey(src.x, src.z, npc.facingTarget)
      if k ~= g.key then --guard moved
        if g.key and loop.first[k] then g.synced = true end --synced, so all good
        g.phase = loop.first[k] or ((g.phase or 0) + 1) % loop.length --not really synced, count up
        g.key = k --remember
      else
        g.phase = math.min(g.phase + 1, loop.last[k] or g.phase + 1) % loop.length --guard didn't move, also catches lag
      end
      self.guards[name] = g
    end
  end
end

--accounts for stops in guard routes, since sync can only happen upon movement. Only guards listed matter
function SneakStep:_ready(leg)
  for _, w in ipairs(leg.windows) do
    local g = self.guards[w.guard]
    if not (g and g.synced) then return false end
  end
  return true
end

--little helper that checks whether a gap is safe between now and k ticks from now
function SneakStep:_safeAt(leg, k)
  for _, w in ipairs(leg.windows) do
    local p = (self.guards[w.guard].phase + k) % w.loop.length
    local inside
    if w.from <= w.to then
      inside = p >= w.from and p <= w.to
    else
      inside = p >= w.from or p <= w.to --window wraps past the end of the loop
    end
    if not inside then return false end
  end
  return true
end

-- next gap where starting to move is safe, as tick offsets from now; it must still have minLength ticks to spare
function SneakStep:_nextGap(leg, delay, from, minLength)
  local gapStart
  for k = from, SEARCH_TICKS do
    if self:_safeAt(leg, k) then
      gapStart = gapStart or k
    elseif gapStart then
      if k - gapStart >= minLength and k - 2 >= delay then return gapStart, k - 1 end
      gapStart = nil
    end
  end
end

function SneakStep:_atStart(leg, here)
  if leg.crate then return hiding() and here.x == leg.start.x and here.z == leg.start.z end
  return here.x == leg.start.x and here.z == leg.start.z
end

function SneakStep:_show(text, tile, colour, standing)
  self.markedTiles = { { coord = tile, opts = { colour = colour and Settings.get(colour) >> 8 } } } --marks target tile
  if standing then self.markedTiles[2] = { coord = standing, opts = {} } end --marks the waiting tile
  self:setWorldPoint(tile)
  if text ~= self._shownText then
    self._shownText = text
    self:setText(text)
    UI:refreshDetail()
  end
end

function SneakStep:_update()
  self.tick = self.tick + 1 --increment tick
  self:_readGuards() --check guard positions
  local here = playerTile() --update player loc
  if not here then return end --if player location is not available, stop to avoid crash

  if math.abs(here.x - caughtSpot.x) <= 2 and math.abs(here.z - caughtSpot.z) <= 2 then --player gets dumped to specific spot if caught
    self.legIndex, self.running = 1, nil --reset leg, not running
  end

  --checks what leg you're on
  local atIndex
  for i = #self.legs, 1, -1 do
    if self:_atStart(self.legs[i], here) then
      atIndex = i
      break
    end
  end
  if atIndex then self.legIndex = atIndex end

  --checks if player started running on Go
  if self.goLeg and atIndex ~= self.goLeg then
    self.running = { leg = self.goLeg, since = self.tick }
    self.armed, self.skipUntil = nil, nil
  end
  self.goLeg = nil
  if self.running and (atIndex or self.tick - self.running.since > 40) then self.running = nil end

  --checks if player is currently running
  if self.running then
    local leg = self.legs[self.running.leg]
    return self:_show("Keep going to " .. leg.targetText .. ".", leg.target, GO_COLOUR)
  end

  --checking if player is at the waiting tile
  local leg = self.legs[self.legIndex]
  if not atIndex then
    self.armed, self.skipUntil = nil, nil
    return self:_show(leg.crate and "Hide in the marked crate." or "Go to the marked tile and wait there.", leg.crate or leg.start) --this is the start OR if player hops out of crate randomly
  end
  if not self:_ready(leg) then return self:_show("Wait here.", leg.start) end --don't go if guards are not synced

  local delay = leg.crate and CRATE_DELAY or MOVE_DELAY
  local from = self.skipUntil and math.max(0, self.skipUntil - self.tick + 1) or 0 --skips if arrived mid-countdown
  local gapStart, gapEnd = self:_nextGap(leg, delay, from, MIN_GAP)
  --it kept flickering between two different gaps, if the calculation detemined it to be too short on some odd steps
  if self.armed then
    local s, e = self:_nextGap(leg, delay, from, MIN_GAP - 2)
    if s and math.abs(self.tick + s + 1 - delay - self.armed) <= 2 then
      gapStart, gapEnd = s, e
    end
  end
  --if I mathed it right, this should technically NEVER happen, but just in case, we handle it gracefully
  if not gapStart then return self:_show("Can't find a safe moment to go. Go up and down the stairs to reset the guards.", leg.start) end
  local goIn = gapStart + 1 - delay

  local goAt = self.tick + goIn
  local sameGap = self.armed and (math.abs(self.armed - goAt) <= 2 or (goIn <= 0 and self.armed <= self.tick))
  if not sameGap then
    if goIn < 3 then --skip if it's less than 3 ticks away, so we don't show an immediate GO
      self.skipUntil = self.tick + gapEnd
      gapStart = self:_nextGap(leg, delay, gapEnd + 1, MIN_GAP)
      if not gapStart then --again, should never happen, but juuuuuuuuust in case
        return self:_show("Can't find a safe moment to go. Go up and down the stairs to reset the guards.", leg.start)
      end
      goIn = gapStart + 1 - delay
      goAt = self.tick + goIn
    end
    self.armed = goAt
  elseif goIn > 0 then
    self.armed = goAt
  end

  --the northern room can technically have quite a long wait, so didn't want it to seem like the helper is frozen
  if goIn > 3 then
    local seconds = math.max(10, math.ceil(goIn * 0.6 / 10) * 10)
    local text = formatStr("Wait here, then click {}. Next chance in about {} seconds.", leg.targetText, seconds)
    return self:_show(text, leg.target, nil, leg.start)
  end
  if goIn > 0 then return self:_show("Get ready to click " .. leg.targetText .. "... " .. goIn, leg.target, nil, leg.start) end

  self.goLeg = self.legIndex
  local click = leg.crate and "Go! Climb out of the crate and click " or "Go! Click "
  self:_show(click .. leg.targetText .. ".", leg.target, GO_COLOUR)
end

return SneakStep
