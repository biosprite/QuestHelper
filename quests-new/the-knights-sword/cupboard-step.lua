local LocStep = require("src/steps/loc")

---Sir Vyvin catches you at the cupboard unless he is walking away from it. Which way he faces is
---not readable, so the step keeps his last tile and works out which way he walked into this one.
local LOOKS_AWAY = { west = true, south = true }
local lastSeen = {}

---@param c CoordGrid
---@return string? # "north" | "east" | "south" | "west", nil until he has taken a step
local function vyvinWay(c)
  if lastSeen.x ~= nil and (c.x ~= lastSeen.x or c.z ~= lastSeen.z) then
    local dx, dz = c.x - lastSeen.x, c.z - lastSeen.z
    if math.abs(dx) >= math.abs(dz) then
      lastSeen.way = dx > 0 and "east" or "west"
    else
      lastSeen.way = dz > 0 and "north" or "south"
    end
  end
  lastSeen.x, lastSeen.z = c.x, c.z
  return lastSeen.way
end

---The cupboard in Sir Vyvin's room, with a running report of whether he is looking.
---@class CupboardStep: LocStep
---@field private _room Zone
---@field private _door CoordGrid
local CupboardStep = setmetatable({}, { __index = LocStep })
CupboardStep.__index = CupboardStep

---@param room Zone
---@param door CoordGrid
---@return self
function CupboardStep:watchedBy(room, door)
  self._room = room
  self._door = door
  return self
end

---@return NPCEntity?
function CupboardStep:vyvin()
  local best, bestD
  for _, npc in ipairs(NPCList.ByName("Sir Vyvin") or {}) do
    local c = npc.coordGrid
    if c.level == self._room.level then
      local d = math.max(math.abs(c.x - self._door.x), math.abs(c.z - self._door.z))
      if bestD == nil or d < bestD then
        best, bestD = npc, d
      end
    end
  end
  return best
end

---@return string # The report gotten from vyvinWay()
function CupboardStep:vyvinReport()
  local npc = self:vyvin()
  if npc == nil then return "Sir Vyvin is nowhere near. Search it now." end
  local c = npc.coordGrid
  if not self._room:contains(c) then return "Sir Vyvin is out of his room. Search it now." end
  if c.x == self._door.x and c.z == self._door.z then return "Sir Vyvin is behind the door. Search it now." end
  local way = vyvinWay(c)
  if way == nil then return "Wait, Sir Vyvin has not moved yet. Search once he walks west or south, or leaves the room." end
  if LOOKS_AWAY[way] then return "Sir Vyvin is walking " .. way .. ". Search it now." end
  return "Wait, Sir Vyvin is walking " .. way .. ". Search once he walks west or south, or leaves the room."
end

function CupboardStep:getActiveText()
  local base = LocStep.getActiveText(self)
  if base == nil then return nil end
  return base .. " " .. self:vyvinReport()
end

return CupboardStep
