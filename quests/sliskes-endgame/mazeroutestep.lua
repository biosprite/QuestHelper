-- Labyrinth step: NpcStep plus a route line to the target (live NPCs and/or authored
-- coord); routes to the best REACHABLE placement.
local Coords = require("src/coords")
local MazeRoute = require("quests/sliskes-endgame/mazeroute")
local NpcStep = require("src/steps/npc")
local Settings = require("src/core/settings")

---@class MazeRouteStep: NpcStep
---@field altTargets (CoordGrid | RegionRelativePoint)[]?
---@field seekBoundary boolean?
local MazeRouteStep = setmetatable({}, { __index = NpcStep })
MazeRouteStep.__index = MazeRouteStep

---Additional route candidates; the route goes to whichever is closest by rooms.
function MazeRouteStep:addAltTargets(...)
  self.altTargets = self.altTargets or {}
  for _, p in ipairs({ ... }) do
    self.altTargets[#self.altTargets + 1] = p
  end
  return self
end

---With no NPC/coord target, route to the nearest section-boundary passage instead.
function MazeRouteStep:setSeekBoundary(v)
  self.seekBoundary = v ~= false
  return self
end

local function appendResolved(candidates, p)
  for _, c in ipairs(Coords.resolveAll(p)) do
    candidates[#candidates + 1] = c
  end
end

function MazeRouteStep:render(overlay)
  NpcStep.render(self, overlay)
  if not Settings.get("routes") then return end

  local candidates = {}
  -- TODO: fix; resolveHighlight does not exist anymore?
  --local _, found = self:_resolveHighlight()
  local found = {}
  for _, e in ipairs(found) do
    candidates[#candidates + 1] = e.npc.coordGrid
  end
  if #candidates > 0 then
    overlay:drawRoute(MazeRoute.routeToAny(candidates))
    return
  end

  appendResolved(candidates, self.coord)
  for _, p in ipairs(self.altTargets or {}) do
    appendResolved(candidates, p)
  end
  if #candidates == 0 then
    if self.seekBoundary then overlay:drawRoute(MazeRoute.routeToBoundary(), { 1.0, 0.75, 0.1 }) end
    return
  end

  overlay:drawRoute(MazeRoute.routeToAny(candidates))
end

return MazeRouteStep
