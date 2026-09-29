local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local wp = Coords.worldPoint

---The route across the ice, one click at a time. Standing on a tile is what advances it, so a slide
---that overshoots is walked back rather than skipped.
local MAZE_PATH = {
  wp(5216, 9576, 0),
  wp(5221, 9576, 0),
  wp(5221, 9577, 0),
  wp(5217, 9577, 0),
  wp(5214, 9574, 0),
  wp(5211, 9574, 0),
  wp(5211, 9576, 0),
  wp(5212, 9577, 0),
  wp(5210, 9579, 0),
  wp(5210, 9582, 0),
  wp(5218, 9582, 0),
  wp(5218, 9579, 0),
  wp(5221, 9579, 0),
  wp(5219, 9581, 0),
  wp(5219, 9584, 0),
  wp(5220, 9584, 0),
  wp(5220, 9587, 0),
  wp(5224, 9587, 0),
  wp(5222, 9585, 0),
  wp(5220, 9585, 0),
  wp(5224, 9585, 0),
  wp(5224, 9587, 0),
  wp(5222, 9585, 0),
  wp(5222, 9580, 0),
  wp(5216, 9580, 0),
  wp(5216, 9584, 0),
  wp(5216, 9591, 0),
}

---@class IceMaze: DetailedStep
---@field private _i integer
local IceMaze = setmetatable({}, { __index = DetailedStep })
IceMaze.__index = IceMaze

---@return CoordGrid|integer|nil
function IceMaze:target()
  self._i = self._i or 1
  local want = MAZE_PATH[self._i]
  if want == nil or not Player.IsAvailable() then return want end

  local me = Player.GetEntity().coordGrid
  local there = Coords.resolve(want)
  if me ~= nil and there ~= nil and me.x == there.x and me.z == there.z and me.level == there.level then
    self._i = self._i + 1
    want = MAZE_PATH[self._i]
  end
  return want
end

function IceMaze:getActiveStep()
  local want = self:target()
  self.tileMarkers = want ~= nil and { want } or {}
  return self
end

function IceMaze:getActiveText()
  local want = self:target()
  if want == nil then return "Push Violet onto the last platform." end
  return "Click the marked tile, pushing Violet ahead of you. (" .. self._i .. "/" .. #MAZE_PATH .. ")"
end

return IceMaze
