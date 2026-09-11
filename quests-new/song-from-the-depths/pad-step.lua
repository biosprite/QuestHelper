local DetailedStep = require("src/steps/detailed")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")

---The symbols to stand on in a room, each with the var that says it is done. A pad is invisible
---until it is found and every found one turns into the same loc, so neither state can be
---highlighted: the step marks the tiles instead and drops each as its var goes up.
---@class PadStep: DetailedStep
---@field private _pads { at: CoordGrid, var: string }[]
local PadStep = setmetatable({}, DetailedStep)
PadStep.__index = PadStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param pads { at: CoordGrid, var: string }[]
---@return T
function PadStep:new(helper, text, pads)
  local s = DetailedStep.new(self, helper, text, pads[1].at)
  s._pads = pads
  for _, pad in ipairs(pads) do
    s.tileMarkers[#s.tileMarkers + 1] = pad.at
  end
  return s
end

---The tiles still to stand on, read live: a requirement caches its var and these change mid-step.
---@return CoordGrid[]
function PadStep:outstanding()
  local left = {}
  for _, pad in ipairs(self._pads) do
    local v = var.VarPlayer[pad.var]
    if v == nil or v.value ~= 1 then left[#left + 1] = pad.at end
  end
  return left
end

---Met once every symbol in the room is lit.
---@return Requirement
function PadStep:allFound()
  local parts = {}
  for i, pad in ipairs(self._pads) do
    parts[i] = VarRequirement:new(pad.var, 1, "==", "VarPlayer", "symbol " .. i)
  end
  return Logic.AND(parts)
end

function PadStep:_renderContent(overlay)
  local all = self.tileMarkers
  self.tileMarkers = self:outstanding()
  self.coord = self.tileMarkers[1]
  DetailedStep._renderContent(self, overlay)
  self.tileMarkers = all
end

return PadStep
