local Coords = require("src/coords")
local LocStep = require("src/steps/loc")
local RegionMap = require("src/game/regionmap")

local wp = Coords.worldPoint

local FINISH = wp(1787, 5107, 2)

---Highlights the hurdles still ahead of you on the track, which runs north. The arrow goes to the
---nearest of them, the next one to jump; past the last one it points at the finish.
---@class LunarHurdlesStep: LocStep
local HurdlesStep = setmetatable({}, LocStep)
HurdlesStep.__index = HurdlesStep

---@generic T
---@param self T
---@param helper Helper
---@return T
function HurdlesStep:new(helper)
  return LocStep.new(
    self,
    helper,
    "The hurdles: jump the highlighted hurdles. Three failed jumps lose the race.",
    id.Loc.LUNAR_DREAM_HURDLES,
    FINISH
  )
    :addTiles({ FINISH })
end

---@return LocEntity[]
---@protected
function HurdlesStep:resolve()
  if not Player.IsAvailable() then return {} end
  local player = RegionMap.toSource(Player.GetEntity().coordGrid)
  if not player then return {} end
  local ahead = {}
  for _, hurdle in ipairs(LocStep.resolve(self)) do
    local at = RegionMap.toSource(hurdle.coordGrid)
    if at and at.z > player.z then ahead[#ahead + 1] = hurdle end
  end
  return ahead
end

---@return string?
function HurdlesStep:getActiveText()
  if #self:resolve() == 0 then return "The hurdles: run to the marked tile at the end of the track to finish the race." end
  return LocStep.getActiveText(self)
end

return HurdlesStep
