local Requirement = require("src/requirements/requirement")
local ZoneRequirement = require("src/requirements/zone")

---@class GoebieTilePair
---@field tunks GoebieAt
---@field lunch GoebieAt

---@alias TilePhase "tunks"|"lunch"

---@class TileSequence
---@field room Zone
---@field pairs GoebieTilePair[]
---@field index integer
---@field phase TilePhase
---@field lunchLeft boolean
local TileSequence = {}
TileSequence.__index = TileSequence

---@param room Zone
---@param tilePairs GoebieTilePair[]
---@return TileSequence
function TileSequence.new(room, tilePairs)
  return setmetatable({ room = room, pairs = tilePairs, index = 1, phase = "tunks", lunchLeft = false }, TileSequence)
end

function TileSequence:update()
  local coord, placed = ZoneRequirement:playerCoord()
  if not placed then return end
  if not self.room:contains(coord) then
    self.index, self.phase, self.lunchLeft = 1, "tunks", false
    return
  end

  local pair = self.pairs[self.index]
  local tunksHere = pair and pair.tunks:here()
  if not tunksHere then
    self.lunchLeft = false
  elseif not pair.lunch:here() then
    self.lunchLeft = true
  elseif self.lunchLeft then
    self.index, self.lunchLeft = self.index + 1, false
    pair = self.pairs[self.index]
    tunksHere = pair and pair.tunks:here()
  end
  self.phase = tunksHere and "lunch" or "tunks"
end

---@class TileSequenceStep: Requirement
---@field sequence TileSequence
---@field index integer
---@field phase TilePhase
local TileSequenceStep = setmetatable({}, Requirement)
TileSequenceStep.__index = TileSequenceStep

function TileSequenceStep:_check() return self.sequence.index == self.index and self.sequence.phase == self.phase end

---@param index integer
---@param phase TilePhase
---@param text string?
---@return Requirement
function TileSequence:at(index, phase, text)
  local r = Requirement.new(TileSequenceStep, text or ("Tile pair %d, %s"):format(index, phase))
  r.sequence, r.index, r.phase = self, index, phase
  return r
end

---@return Requirement
function TileSequence:done() return self:at(#self.pairs + 1, "tunks", "Tile pattern complete") end

return TileSequence
