local DetailedStep = require("src/steps/detailed")

---The tree's state var counts up from wonky, one per launch, so how many have flown is the distance
---from where it started rather than a count of its own.
local TREE_WONKY = 1
local LAUNCHES = 3

---@class LaunchStep: DetailedStep
local LaunchStep = setmetatable({}, { __index = DetailedStep })
LaunchStep.__index = LaunchStep

function LaunchStep:getActiveText()
  local base = DetailedStep.getActiveText(self)
  local v = var.VarPlayer.VIB2_YETI_TOWN_FIXUP_CHRISTMAS_TREE_STATE
  if base == nil or v == nil or type(v.value) ~= "number" then return base end

  local flown = math.max(0, math.min(LAUNCHES, v.value - TREE_WONKY))
  return base .. " (" .. flown .. "/" .. LAUNCHES .. ")"
end

return LaunchStep
