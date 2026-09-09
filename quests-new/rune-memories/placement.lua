local LocStep = require("src/steps/loc")

---A loc step that puts one glowing rune on one spot, carrying the requirement that says it is
---already there, so the ladder walking the eight spots needs no second list beside it.
---@class Placement: LocStep
---@field placed VarRequirement the spot's multi, read at the value this rune writes
local Placement = setmetatable({}, LocStep)
Placement.__index = Placement

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param ids integer | integer[]
---@param at StepCoord
---@param placed VarRequirement
---@param has Requirement # the glowing rune this spot takes
---@return T
function Placement:new(helper, text, ids, at, placed, has)
  local s = LocStep.new(self, helper, text, ids, at, has)
  s.placed = placed
  return s
end

return Placement
