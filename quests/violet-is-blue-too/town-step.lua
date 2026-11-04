local LocStep = require("src/steps/loc")
local VarRequirement = require("src/requirements/var")

---One step for a job spread over the whole town: every spot still waiting is marked and the line
---counts them. A spot is its own var, so the marks come and go in whatever order the town is done.
---@class TownStep: LocStep
---@field private _rounds { spots: { at: CoordGrid, waiting: VarRequirement }[], label: string }[]
local TownStep = setmetatable({}, { __index = LocStep })
TownStep.__index = TownStep

---@param spots table[]
---@param pending integer
---@param label string
---@return self
function TownStep:wanting(spots, pending, label)
  local round = { spots = {}, label = label }
  for i, spot in ipairs(spots) do
    local waiting = VarRequirement:new(spot.var, pending, "==")
    round.spots[i] = { at = spot.at, waiting = waiting }
    self._allReqs[#self._allReqs + 1] = waiting
  end
  self._rounds = self._rounds or {}
  self._rounds[#self._rounds + 1] = round
  return self
end

function TownStep:getActiveStep()
  local marks = {}
  for _, round in ipairs(self._rounds or {}) do
    for _, spot in ipairs(round.spots) do
      if spot.waiting:check() then marks[#marks + 1] = spot.at end
    end
  end
  self.tileMarkers = marks
  self.coords = marks
  return self
end

function TownStep:getActiveText()
  local base = LocStep.getActiveText(self)
  if base == nil or self._rounds == nil then return base end

  local counts = {}
  for _, round in ipairs(self._rounds) do
    local done = 0
    for _, spot in ipairs(round.spots) do
      if not spot.waiting:check() then done = done + 1 end
    end
    counts[#counts + 1] = done .. "/" .. #round.spots .. " " .. round.label
  end
  return base .. " (" .. table.concat(counts, ", ") .. ")"
end

return TownStep
