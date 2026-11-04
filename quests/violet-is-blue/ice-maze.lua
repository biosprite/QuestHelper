local Coords = require("src/coords")
local NpcStep = require("src/steps/npc")
local UI = require("src/ui/main")
local wp = Coords.worldPoint

local BARREL = { id.NPC.XMAS18_QUEST_VIOLET_BARREL }

---The route across the ice, one click at a time. Standing on a tile is what advances it, so a slide
---that overshoots is walked back rather than skipped.
local PUSHES = {
  { dir = "north", route = { wp(5216, 9572, 0) } },
  { dir = "west", route = { wp(5216, 9576, 0), wp(5221, 9576, 0), wp(5221, 9577, 0), wp(5217, 9577, 0) } },
  { dir = "north", route = { wp(5214, 9574, 0), wp(5211, 9574, 0), wp(5211, 9576, 0) } },
  { dir = "east", route = { wp(5212, 9577, 0), wp(5210, 9579, 0), wp(5210, 9582, 0) } },
  { dir = "north", route = { wp(5218, 9582, 0), wp(5218, 9579, 0), wp(5221, 9579, 0), wp(5219, 9581, 0) } },
  {
    dir = "west",
    route = { wp(5219, 9584, 0), wp(5220, 9584, 0), wp(5220, 9587, 0), wp(5224, 9587, 0), wp(5222, 9585, 0), wp(5220, 9585, 0) },
  },
  {
    dir = "north",
    route = { wp(5224, 9585, 0), wp(5224, 9587, 0), wp(5222, 9585, 0), wp(5222, 9580, 0), wp(5216, 9580, 0), wp(5216, 9584, 0) },
  },
}

---@class VioletIceMaze: NpcStep
---@field private _push integer
---@field private _r integer
---@field private _pushing boolean
---@field private _barrelAt CoordGrid?
local IceMaze = setmetatable({}, { __index = NpcStep })
IceMaze.__index = IceMaze

---@param helper Helper
---@param text string
---@return VioletIceMaze
function IceMaze:new(helper, text)
  local s = NpcStep.new(self, helper, text)
  s._push, s._r, s._pushing = 1, 1, false
  return s
end

function IceMaze:refresh()
  NpcStep.refresh(self)
  local push = PUSHES[self._push]
  if push == nil or not Player.IsAvailable() then return end

  local me = Player.GetEntity().coordGrid
  local there = Coords.resolve(push.route[self._r])
  local here = me ~= nil and there ~= nil and me.x == there.x and me.z == there.z and me.level == there.level
  local was = self._pushing
  if not here then
    self._pushing = false
  elseif self._r < #push.route then
    self._r = self._r + 1
  else
    local barrel = NPCList.ByConfigID(BARREL[1])[1]
    local at = barrel and barrel.coordGrid
    if not self._pushing then
      self._pushing, self._barrelAt = true, at
    elseif at and (self._barrelAt == nil or at.x ~= self._barrelAt.x or at.z ~= self._barrelAt.z) then
      self._push, self._r, self._pushing = self._push + 1, 1, false
    end
  end
  if self._pushing ~= was then pcall(function() UI:onStepChanged() end) end
end

function IceMaze:getActiveStep()
  local push = PUSHES[self._push]
  self.tileMarkers = push and not self._pushing and { push.route[self._r] } or {}
  self.npcIds = self._pushing and BARREL or {}
  return self
end

function IceMaze:getActiveText()
  local push = PUSHES[self._push]
  if push == nil then return "Follow Violet off the ice." end
  local count = " (" .. self._push .. "/" .. #PUSHES .. ")"
  if self._pushing then return "Push Violet's barrel " .. push.dir .. "." .. count end
  return "Click the marked tile, then push Violet " .. push.dir .. "." .. count
end

return IceMaze
