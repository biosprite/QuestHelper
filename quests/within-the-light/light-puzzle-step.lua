-- The light puzzle of Within the Light: which crystal core to rotate next, worked out live.
--
-- The four receivers (one per colour) hang at four places on the west wall, shuffled on every visit.
-- The wiki (Within the Light, "Light puzzle 2.0") draws one solution per colour and place. Those drawings are
-- stored below as core rotations: WTL_LIGHTMAZE_PILLARa_b counts clockwise quarter turns from the start position.
-- a is the column of the core from west to east, b its row from south to north; place 1 is the northernmost
-- receiver.
--
-- The tests follow every beam through these solutions with the rules measured in the plugin beta (see
-- tests/within_the_light_test.lua). That showed three drawings that do not work (marked below), and cores the
-- drawings leave out that can still send a stray beam in when a visit starts with them turned: the cores leave
-- the room as you left them. Those are added at 0, the start position, so a first visit costs no extra turns.
local NpcStep = require("src/steps/npc")
local TextWatch = require("quests/within-the-light/text-watch")

---@type table<string, table<integer, table<string, integer>>>
local SOLUTIONS = {
  yellow = {
    [1] = { PILLAR2_2 = 0, PILLAR2_4 = 3, PILLAR3_2 = 0, PILLAR5_2 = 1, PILLAR5_3 = 3 },
    [2] = { PILLAR2_2 = 0, PILLAR2_3 = 3, PILLAR3_1 = 1, PILLAR3_2 = 3, PILLAR4_2 = 1, PILLAR5_2 = 0 },
    [3] = { PILLAR1_2 = 0, PILLAR1_3 = 0, PILLAR2_4 = 0, PILLAR3_1 = 3, PILLAR5_2 = 0 },
    [4] = { PILLAR1_1 = 3, PILLAR2_1 = 0, PILLAR2_2 = 0, PILLAR5_1 = 0, PILLAR5_2 = 2 },
  },
  green = {
    [1] = { PILLAR1_1 = 0, PILLAR2_2 = 1, PILLAR2_3 = 0, PILLAR2_4 = 3, PILLAR4_1 = 3, PILLAR5_2 = 1, PILLAR5_3 = 3 },
    -- the drawing leaves out PILLAR4_2, but at 0 it adds the green beam (white, not magenta)
    [2] = { PILLAR2_2 = 1, PILLAR2_3 = 3, PILLAR3_1 = 1, PILLAR3_2 = 3, PILLAR4_1 = 3, PILLAR4_2 = 1, PILLAR5_2 = 0 },
    [3] = { PILLAR1_2 = 0, PILLAR1_3 = 2, PILLAR2_2 = 3, PILLAR2_3 = 0, PILLAR3_1 = 3, PILLAR4_1 = 3, PILLAR5_2 = 0 },
    [4] = { PILLAR1_1 = 0, PILLAR1_2 = 3, PILLAR1_3 = 2, PILLAR2_1 = 1, PILLAR2_2 = 3, PILLAR4_1 = 3, PILLAR5_1 = 0, PILLAR5_2 = 2 },
  },
  red = {
    [1] = { PILLAR2_3 = 1, PILLAR2_4 = 3, PILLAR3_2 = 3, PILLAR4_1 = 0, PILLAR4_2 = 0, PILLAR5_2 = 1, PILLAR5_3 = 3 },
    [2] = { PILLAR2_3 = 3, PILLAR3_1 = 1, PILLAR3_2 = 3, PILLAR4_1 = 0, PILLAR4_2 = 0, PILLAR5_2 = 0 },
    [3] = { PILLAR1_2 = 0, PILLAR1_3 = 2, PILLAR2_2 = 3, PILLAR3_1 = 3, PILLAR4_1 = 0, PILLAR4_2 = 2, PILLAR5_2 = 0 },
    [4] = {
      PILLAR1_1 = 3,
      PILLAR2_1 = 0,
      PILLAR2_2 = 2,
      -- the wiki drawing has 3 here, but that sends the beam on west to place 2 (measured in the plugin beta:
      -- PILLAR2_2 stayed dark); 2 turns it south, as in the colourless solution for this place
      PILLAR2_3 = 2,
      PILLAR3_2 = 3,
      PILLAR4_1 = 0,
      PILLAR4_2 = 0,
      PILLAR5_1 = 0,
      PILLAR5_2 = 2,
    },
  },
  colourless = {
    -- the wiki drawing has PILLAR2_2 = 2 and PILLAR4_1 = 1, which sends the red beam into a closed side (measured in
    -- the plugin beta: only cyan arrived); 1 and 3 bring it in, as in the other colourless solutions
    [1] = {
      PILLAR1_1 = 1,
      PILLAR1_2 = 2,
      PILLAR2_1 = 2,
      PILLAR2_2 = 1,
      PILLAR2_3 = 0,
      PILLAR2_4 = 3,
      PILLAR3_1 = 0,
      PILLAR3_2 = 2,
      PILLAR4_1 = 3,
      PILLAR4_2 = 0,
      PILLAR5_1 = 0,
      PILLAR5_2 = 1,
      PILLAR5_3 = 3,
    },
    [2] = { PILLAR2_2 = 1, PILLAR2_3 = 3, PILLAR3_1 = 1, PILLAR3_2 = 3, PILLAR4_1 = 3, PILLAR4_2 = 0, PILLAR5_2 = 0 },
    [3] = {
      PILLAR1_2 = 0,
      PILLAR1_3 = 2,
      PILLAR2_1 = 1,
      PILLAR2_2 = 3,
      PILLAR3_1 = 0,
      PILLAR3_2 = 2,
      PILLAR4_1 = 3,
      PILLAR4_2 = 0,
      PILLAR5_1 = 0,
      PILLAR5_2 = 2,
    },
    [4] = {
      PILLAR1_1 = 3,
      PILLAR2_1 = 0,
      PILLAR2_2 = 2,
      PILLAR2_3 = 2,
      PILLAR3_2 = 3,
      PILLAR4_1 = 3,
      PILLAR4_2 = 0,
      PILLAR5_1 = 0,
      PILLAR5_2 = 2,
    },
  },
}

local CORE_COUNT = 14
local COLUMN_COUNT = 5
local RECEIVER_COUNT = 4
-- the room is about 20 by 20 tiles; this reaches every core and receiver from anywhere inside it
local SEARCH_RANGE = 30

---@class LightPuzzleCoord
---@field x integer
---@field z integer
---@field level integer

---@class LightPuzzleTurn
---@field name string Core name, e.g. "PILLAR2_4"
---@field turns integer Clockwise quarter turns still needed (1-3)

---@class LightPuzzleStep: NpcStep
---@field colour string "yellow" | "green" | "red" | "colourless"
---@field private _baseText string
---@field private _target LightPuzzleCoord? The core to highlight
---@field private _textWatch TextWatch
local LightPuzzleStep = setmetatable({}, { __index = NpcStep })
LightPuzzleStep.__index = LightPuzzleStep

LightPuzzleStep.SOLUTIONS = SOLUTIONS

---Name every core from its tile: columns by x (west to east), rows within a column by z (south to north).
---@param coords LightPuzzleCoord[]
---@return table<string, LightPuzzleCoord>? names nil unless all 14 cores in 5 columns are there
function LightPuzzleStep.namesFromCores(coords)
  if #coords ~= CORE_COUNT then return nil end

  local columns, xs = {}, {}
  for _, c in ipairs(coords) do
    if not columns[c.x] then
      columns[c.x] = {}
      xs[#xs + 1] = c.x
    end
    table.insert(columns[c.x], c)
  end
  if #xs ~= COLUMN_COUNT then return nil end
  table.sort(xs)

  local names = {}
  for col, x in ipairs(xs) do
    local column = columns[x]
    table.sort(column, function(a, b) return a.z < b.z end)
    for row, c in ipairs(column) do
      names[("PILLAR%d_%d"):format(col, row)] = c
    end
  end
  return names
end

---Which place (1 = northernmost) the receiver of a colour hangs at.
---@param receivers table<string, integer> colour -> z of its receiver
---@param colour string
---@return integer?
function LightPuzzleStep.placeOf(receivers, colour)
  local mine = receivers[colour]
  if not mine then return nil end

  local count, north = 0, 0
  for _, z in pairs(receivers) do
    count = count + 1
    if z > mine then north = north + 1 end
  end
  if count ~= RECEIVER_COUNT then return nil end
  return north + 1
end

---The cores that still need turning for a solution, in a stable order.
---@param solution table<string, integer>
---@param current table<string, integer> core name -> current quarter turns
---@return LightPuzzleTurn[]
function LightPuzzleStep.turnsNeeded(solution, current)
  local out = {}
  for name, wanted in pairs(solution) do
    local turns = (wanted - (current[name] or 0)) % 4
    if turns > 0 then out[#out + 1] = { name = name, turns = turns } end
  end
  table.sort(out, function(a, b) return a.name < b.name end)
  return out
end

---@param helper Helper
---@param colour string "yellow" | "green" | "red" | "colourless"
---@param text string What this receiver needs, shown before the live instruction
---@return LightPuzzleStep
function LightPuzzleStep:new(helper, colour, text)
  local cores = {
    id.NPC.WTL_ACTIVE_PILLAR,
    id.NPC.WTL_ACTIVE_PILLAR_BOTHLIGHT,
    id.NPC.WTL_ACTIVE_PILLAR_PIPELIGHT,
    id.NPC.WTL_ACTIVE_PILLAR2,
    id.NPC.WTL_ACTIVE_PILLAR2_BOTHLIGHT,
    id.NPC.WTL_ACTIVE_PILLAR2_PIPELIGHT,
  }
  local s = NpcStep.new(self, helper, text, cores) --[[@as LightPuzzleStep]]
  s.colour = colour
  s._baseText = text
  s._target = nil
  s._textWatch = TextWatch:new(s)
  return s
end

---The text watch makes the step list follow the live instruction.
---@param out Requirement[]
function LightPuzzleStep:collectActiveReqs(out)
  NpcStep.collectActiveReqs(self, out)
  out[#out + 1] = self._textWatch
end

---@return CoordGrid?
local function playerCoord()
  if not Player.IsAvailable() then return nil end
  local entity = Player.GetEntity()
  return entity and entity.coordGrid or nil
end

---@param here CoordGrid
---@param cores integer[]
---@return LightPuzzleCoord[]
local function liveCores(here, cores)
  local out = {}
  for _, npcId in ipairs(cores) do
    for _, npc in ipairs(NPCList.ByConfigID(npcId) or {}) do
      local c = npc.coordGrid
      if c.level == here.level and math.abs(c.x - here.x) <= SEARCH_RANGE and math.abs(c.z - here.z) <= SEARCH_RANGE then
        out[#out + 1] = { x = c.x, z = c.z, level = c.level }
      end
    end
  end
  return out
end

---@param here CoordGrid
---@return table<string, integer> colour -> z
local function liveReceivers(here)
  local parents = {
    [id.Loc.WTL_YELLOW_SWITCH_MULTI] = "yellow",
    [id.Loc.WTL_GREEN_SWITCH_MULTI] = "green",
    [id.Loc.WTL_RED_SWITCH_MULTI] = "red",
    [id.Loc.WTL_BLACK_SWITCH_MULTI] = "colourless",
  }
  local out = {}
  for _, loc in ipairs(LocList.ByDistance(here, SEARCH_RANGE, true) or {}) do
    local colour = parents[loc.parentConfigID] or parents[loc.configID]
    if colour then out[colour] = loc.coordGrid.z end
  end
  return out
end

---@param name string
---@return integer
local function currentTurns(name)
  local v = var.VarPlayer["WTL_LIGHTMAZE_" .. name]
  local value = v and v.value
  return type(value) == "number" and value or 0
end

---The live plan: what to turn, and where that core stands.
---@return LightPuzzleTurn[]? turns nil when the room can't be read (yet)
---@return table<string, LightPuzzleCoord>? names
function LightPuzzleStep:plan()
  local here = playerCoord()
  if not here then return nil, nil end

  local names = LightPuzzleStep.namesFromCores(liveCores(here, self.npcIds))
  local place = LightPuzzleStep.placeOf(liveReceivers(here), self.colour)
  local solution = place and SOLUTIONS[self.colour] and SOLUTIONS[self.colour][place]
  if not names or not solution then return nil, nil end

  local current = {}
  for name in pairs(names) do
    current[name] = currentTurns(name)
  end
  return LightPuzzleStep.turnsNeeded(solution, current), names
end

---@param n integer
---@return string
local function times(n) return n == 1 and "once" or (tostring(n) .. " times") end

function LightPuzzleStep:refresh()
  NpcStep.refresh(self)

  local ok, turns, names = pcall(self.plan, self)
  if not ok or not turns or not names then
    self._target = nil
    self.text = { self._baseText }
    return
  end

  if #turns == 0 then
    self._target = nil
    self.text = { self._baseText .. " All crystal cores are set: the beam should now reach the receiver." }
    return
  end

  -- point at the nearest core that still needs turning
  local here = playerCoord()
  local best, bestDistance = turns[1], math.huge
  for _, t in ipairs(turns) do
    local c = names[t.name]
    local d = here and (math.abs(c.x - here.x) + math.abs(c.z - here.z)) or 0
    if d < bestDistance then
      best, bestDistance = t, d
    end
  end
  self._target = names[best.name]

  local left = #turns - 1
  local rest = left == 0 and "That is the last one."
    or (tostring(left) .. (left == 1 and " more core after this one." or " more cores after this one."))
  self.text = { ("%s Rotate the highlighted crystal core %s (clockwise). %s"):format(self._baseText, times(best.turns), rest) }
end

---Only the core we point at is highlighted. Live NPC tiles are already instance tiles, so they are compared as is
---(the base class would translate authored coordinates first).
---@param coord CoordGrid
---@return boolean
function LightPuzzleStep:_onCoords(coord)
  local t = self._target
  if not t then return false end
  return coord.level == t.level and coord.x == t.x and coord.z == t.z
end

return LightPuzzleStep
