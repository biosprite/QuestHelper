local LocStep = require("src/steps/loc")

local BOIL_SECONDS = 12
local TICKS_PER_SECOND = 50
local BOIL_CLOCK = "ragandboneman:boil"

---The boil has no var and no animation to read, so the step counts the logic ticks it has been on
---screen and says how many seconds are left.
---@class BoilStep: LocStep
---@field private _lit integer? the tick the step came up
---@field private _now integer? the tick the clock last reported
local BoilStep = setmetatable({}, LocStep)
BoilStep.__index = BoilStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param ids integer | integer[]
---@param at CoordGrid
---@return T
function BoilStep:new(helper, text, ids, at) return LocStep.new(self, helper, text, ids, at) end

function BoilStep:startUp()
  self._lit, self._now = nil, nil
  Event.Logic.Unsubscribe(BOIL_CLOCK)
  Event.Logic.Subscribe(BOIL_CLOCK, function(e)
    self._lit = self._lit or e.logicTick
    self._now = e.logicTick
  end)
  LocStep.startUp(self)
end

function BoilStep:shutDown()
  Event.Logic.Unsubscribe(BOIL_CLOCK)
  LocStep.shutDown(self)
end

function BoilStep:getActiveText()
  local left = BOIL_SECONDS
  if self._lit ~= nil then left = BOIL_SECONDS - (self._now - self._lit) // TICKS_PER_SECOND end
  if left <= 0 then return "The vinegar should have boiled away by now. Hopping worlds forces it." end
  return string.format("Wait for the vinegar to boil away, about %d seconds. Hopping worlds skips the wait.", left)
end

return BoilStep
