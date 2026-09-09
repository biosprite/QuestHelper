local LocStep = require("src/steps/loc")

---@param spot table
---@param pending integer
---@return boolean
local function stillPending(spot, pending)
  local v = var.VarPlayer[spot.var]
  return v ~= nil and v.value == pending
end

---One step for a job spread over the whole town: every spot still waiting is marked and the line
---counts them. A spot is its own var, so the marks come and go in whatever order the town is done.
---@class TownStep: LocStep
---@field private _rounds { spots: table[], pending: integer, label: string }[]
local TownStep = setmetatable({}, { __index = LocStep })
TownStep.__index = TownStep

---@param spots table[]
---@param pending integer
---@param label string
---@return self
function TownStep:wanting(spots, pending, label)
  self._rounds = self._rounds or {}
  self._rounds[#self._rounds + 1] = { spots = spots, pending = pending, label = label }
  return self
end

function TownStep:getActiveStep()
  local marks = {}
  for _, round in ipairs(self._rounds or {}) do
    for _, spot in ipairs(round.spots) do
      if stillPending(spot, round.pending) then marks[#marks + 1] = spot.at end
    end
  end
  self.tileMarkers = marks
  return self
end

function TownStep:getActiveText()
  local base = LocStep.getActiveText(self)
  if base == nil or self._rounds == nil then return base end

  local counts = {}
  for _, round in ipairs(self._rounds) do
    local done = 0
    for _, spot in ipairs(round.spots) do
      if not stillPending(spot, round.pending) then done = done + 1 end
    end
    counts[#counts + 1] = done .. "/" .. #round.spots .. " " .. round.label
  end
  return base .. " (" .. table.concat(counts, ", ") .. ")"
end

return TownStep
