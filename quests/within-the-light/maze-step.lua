-- The sharp-shooter maze of Within the Light: platforms joined by gaps you jump across, with floor spikes.
--
-- The maze is read live from the gaps ("Gap" locs): every gap is a straight run of tiles between two platforms,
-- and a platform's centre lies PLATFORM_OFFSET tiles either side of it. From that the shortest route to the goal
-- (the ballista, or the ladder on the way back) is found, the next gap is pointed at, the route is drawn and the
-- floor spikes are marked red.
local Coords = require("src/coords")
local LocStep = require("src/steps/loc")
local RegionMap = require("src/game/regionmap")
local TextWatch = require("quests/within-the-light/text-watch")

-- platforms are 3 tiles wide with a 1-tile gap, so a platform centre is 2 tiles from the gap line
local PLATFORM_OFFSET = 2
local SEARCH_RANGE = 25
-- a spike tile is filled red with a warning sign over it: careful, but still a platform you can cross
local SPIKE_COLOUR = 0xFF3030

---@class MazeTile
---@field x integer
---@field z integer

---@class MazeEdge
---@field a string Platform key
---@field b string Platform key
---@field gap MazeTile Middle tile of the gap

---@class Maze
---@field platforms table<string, MazeTile> Platform centres by key
---@field edges MazeEdge[]

---@class MazeHop
---@field from string
---@field to string
---@field gap MazeTile

---@param x integer
---@param z integer
---@return string
local function key(x, z) return tostring(x) .. "," .. tostring(z) end

---@class MazeStep: LocStep
---@field goal "ballista" | "ladder"
---@field private _baseText string
---@field private _goalLocIdMap table<integer, boolean>
---@field private _lastPlatform string?
---@field private _textWatch TextWatch
local MazeStep = setmetatable({}, { __index = LocStep })
MazeStep.__index = MazeStep

---Join the gap tiles into gaps and the gaps into a platform graph.
---@param tiles MazeTile[]
---@return Maze
function MazeStep.buildMaze(tiles)
  local set = {}
  for _, t in ipairs(tiles) do
    set[key(t.x, t.z)] = t
  end

  local seen, maze = {}, { platforms = {}, edges = {} }
  local function platform(x, z)
    local k = key(x, z)
    maze.platforms[k] = maze.platforms[k] or { x = x, z = z }
    return k
  end

  -- go through the tiles in a fixed order, so the result does not depend on the order they came in
  local ordered = {}
  for _, t in pairs(set) do
    ordered[#ordered + 1] = t
  end
  table.sort(ordered, function(p, q) return p.z < q.z or (p.z == q.z and p.x < q.x) end)

  for _, t in ipairs(ordered) do
    if not seen[key(t.x, t.z)] then
      -- a run along x lies between platforms to the north and south, a run along z between west and east
      local alongX = set[key(t.x + 1, t.z)] ~= nil or set[key(t.x - 1, t.z)] ~= nil
      local run, x, z = {}, t.x, t.z
      while set[key(x, z)] and not seen[key(x, z)] do
        seen[key(x, z)] = true
        run[#run + 1] = { x = x, z = z }
        if alongX then
          x = x + 1
        else
          z = z + 1
        end
      end
      local mid = run[(#run + 1) // 2]
      local a, b
      if alongX then
        a, b = platform(mid.x, mid.z - PLATFORM_OFFSET), platform(mid.x, mid.z + PLATFORM_OFFSET)
      else
        a, b = platform(mid.x - PLATFORM_OFFSET, mid.z), platform(mid.x + PLATFORM_OFFSET, mid.z)
      end
      maze.edges[#maze.edges + 1] = { a = a, b = b, gap = mid }
    end
  end
  return maze
end

---The platform a tile stands on (within one tile of its centre).
---@param maze Maze
---@param c MazeTile|CoordGrid
---@return string?
function MazeStep.platformAt(maze, c)
  for k, p in pairs(maze.platforms) do
    if math.abs(p.x - c.x) <= 1 and math.abs(p.z - c.z) <= 1 then return k end
  end
  return nil
end

---The platform closest to a tile, such as the one the ballista or the ladder stands at.
---@param maze Maze
---@param c MazeTile|CoordGrid
---@return string?
function MazeStep.nearestPlatform(maze, c)
  local best, bestDistance = nil, math.huge
  for k, p in pairs(maze.platforms) do
    local d = math.abs(p.x - c.x) + math.abs(p.z - c.z)
    if d < bestDistance or (d == bestDistance and k < best) then
      best, bestDistance = k, d
    end
  end
  return best
end

---Shortest list of jumps between two platforms (breadth-first).
---@param maze Maze
---@param from string
---@param to string
---@return MazeHop[]? nil when there is no way through
function MazeStep.route(maze, from, to)
  if from == to then return {} end

  local neighbours = {}
  for _, e in ipairs(maze.edges) do
    neighbours[e.a] = neighbours[e.a] or {}
    neighbours[e.b] = neighbours[e.b] or {}
    table.insert(neighbours[e.a], { to = e.b, gap = e.gap })
    table.insert(neighbours[e.b], { to = e.a, gap = e.gap })
  end

  -- platform -> how it was reached; false marks the start
  ---@type table<string, { from: string, gap: MazeTile }|false>
  local came = { [from] = false }
  local queue, head = { from }, 1
  while queue[head] do
    local at = queue[head]
    head = head + 1
    if at == to then break end
    for _, n in ipairs(neighbours[at] or {}) do
      if came[n.to] == nil then
        came[n.to] = { from = at, gap = n.gap }
        queue[#queue + 1] = n.to
      end
    end
  end
  if came[to] == nil then return nil end

  local hops, at = {}, to
  while at ~= from do
    local c = came[at] --[[@as { from: string, gap: MazeTile }]]
    table.insert(hops, 1, { from = c.from, to = at, gap = c.gap })
    at = c.from
  end
  return hops
end

---@param helper Helper
---@param goal "ballista" | "ladder"
---@param text string Shown when the maze cannot be read, and in front of the live instruction
---@return MazeStep
function MazeStep:new(helper, goal, text)
  local goalIds = goal == "ballista" and { id.Loc.WTL_CATABOW }
    or { id.Loc.WTL_LIGHTPUZZLE_LADDER_TOP, id.Loc.WTL_LIGHTPUZZLE_LADDER, id.Loc.WTL_LADDER_MULTI_PARENT }
  local s = LocStep.new(self, helper, text, goalIds) --[[@as MazeStep]]
  s.goal = goal
  s._baseText = text
  s._goalLocIdMap = s.locIdMap
  s.locIdMap = {}
  s._lastPlatform = nil
  s._textWatch = TextWatch:new(s)
  return s
end

---The text watch makes the step list follow the live jump count.
---@param out Requirement[]
function MazeStep:collectActiveReqs(out)
  LocStep.collectActiveReqs(self, out)
  out[#out + 1] = self._textWatch
end

---@param c CoordGrid
---@return CoordGrid
local function toSource(c) return RegionMap.toSource(c) or c end

---@param x integer
---@param z integer
---@param level integer
---@return CoordGrid
local function source(x, z, level) return toSource(Coords.worldPoint(x, z, level)) end

---@param here CoordGrid
---@param goalIds table<integer, boolean>
---@return MazeTile[] gaps
---@return CoordGrid? goalCoord
local function liveMaze(here, goalIds)
  local gaps, goalCoord = {}, nil
  for _, loc in ipairs(LocList.ByDistance(here, SEARCH_RANGE, true) or {}) do
    local c = loc.coordGrid
    if loc.configID == id.Loc.WTL_JUMP_GAP then
      gaps[#gaps + 1] = { x = c.x, z = c.z }
    elseif goalIds[loc.configID] then
      goalCoord = c
    end
  end
  return gaps, goalCoord
end

---@param here CoordGrid
---@return CoordGrid[]
local function liveSpikes(here)
  local out = {}
  local ids = {
    id.NPC.WTL_FLOOR_SPIKES_PATROL,
    id.NPC.WTL_FLOOR_SPIKES_FLASHNORM,
    id.NPC.WTL_FLOOR_SPIKES_FLASHDIAGS,
    id.NPC.WTL_FLOOR_SPIKES_FLASHSWITCH,
  }
  for _, npcId in ipairs(ids) do
    for _, npc in ipairs(NPCList.ByConfigID(npcId) or {}) do
      local c = npc.coordGrid
      if c.level == here.level and math.abs(c.x - here.x) <= SEARCH_RANGE and math.abs(c.z - here.z) <= SEARCH_RANGE then
        out[#out + 1] = c
      end
    end
  end
  return out
end

---@private
function MazeStep:_clearGuidance()
  self.coord = nil
  self.locIdMap = {}
  self.tileMarkers = {}
  self.markedTiles = {}
  self.iconMarkers = {}
  self.routes = {}
end

function MazeStep:refresh()
  LocStep.refresh(self)

  local ok, err = pcall(self._update, self)
  if not ok then
    self:_clearGuidance()
    self.text = { self._baseText }
    log("[within-the-light] maze: " .. tostring(err))
  end
end

---@private
function MazeStep:_update()
  if not Player.IsAvailable() then return end
  local here = Player.GetEntity().coordGrid
  local gaps, goalCoord = liveMaze(here, self._goalLocIdMap)
  local maze = MazeStep.buildMaze(gaps)
  local goal = goalCoord and MazeStep.nearestPlatform(maze, goalCoord)

  -- mid-jump you are over a gap: keep the platform you jumped from until you land
  local at = MazeStep.platformAt(maze, here) or self._lastPlatform
  self._lastPlatform = at

  self:_clearGuidance()

  local hops = at and goal and MazeStep.route(maze, at, goal)
  if not hops or not goalCoord then
    self.text = { self._baseText }
    return
  end

  -- mark only the spikes on platforms still ahead (including this one), so the crosses say where to watch out
  local ahead = { [at] = true }
  for _, h in ipairs(hops) do
    ahead[h.to] = true
  end
  for _, s in ipairs(liveSpikes(here)) do
    local on = MazeStep.platformAt(maze, s)
    if on and ahead[on] then
      self.markedTiles[#self.markedTiles + 1] = {
        coord = toSource(s),
        opts = { colour = SPIKE_COLOUR, fill = SPIKE_COLOUR, sprite = id.Sprite.SEPT16_ICON_EMPTY_WARNING_52PX },
      }
    end
  end

  local level = here.level

  if #hops == 0 then
    self.coord = toSource(goalCoord)
    self.locIdMap = self._goalLocIdMap
    self.text = {
      self.goal == "ballista" and "Shoot the ballista when the target lines up. You can try as often as you need."
        or "Climb down the ladder.",
    }
    return
  end

  local route = { source(maze.platforms[at].x, maze.platforms[at].z, level) }
  for _, h in ipairs(hops) do
    route[#route + 1] = source(h.gap.x, h.gap.z, level)
    route[#route + 1] = source(maze.platforms[h.to].x, maze.platforms[h.to].z, level)
  end
  self.routes = { route }

  local nextGap = source(hops[1].gap.x, hops[1].gap.z, level)
  self.coord = nextGap
  self.tileMarkers = { nextGap }

  local target = self.goal == "ballista" and "the ballista" or "the ladder"
  local jumps = #hops == 1 and "1 jump" or (tostring(#hops) .. " jumps")
  self.text = {
    ("%s Jump across the highlighted gap: %s to %s. Warning signs mark floor spikes on your route: wait until they drop, then go on."):format(
      self._baseText,
      jumps,
      target
    ),
  }
end

return MazeStep
