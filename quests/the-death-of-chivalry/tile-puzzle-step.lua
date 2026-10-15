local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local wp = Coords.worldPoint

---@alias TilePair { loc: integer, at: CoordGrid[] }
---@type TilePair[]
local TILE_PAIRS = {
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_CENTAUR, at = { wp(94, 842, 0), wp(96, 838, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_LION, at = { wp(95, 842, 0), wp(98, 840, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_OWL, at = { wp(94, 839, 0), wp(96, 842, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_RABBIT, at = { wp(97, 842, 0), wp(98, 838, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_UNICORN, at = { wp(95, 838, 0), wp(98, 842, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_ICYENE, at = { wp(94, 838, 0), wp(94, 841, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_STAR, at = { wp(97, 838, 0), wp(98, 839, 0) } },
  { loc = id.Loc.OWEN1_TOMB_PUZZLE_KNIGHT, at = { wp(94, 840, 0), wp(98, 841, 0) } },
}
local TILE_NAMES = { "centaur", "lion", "owl", "rabbit", "unicorn", "icyene", "star", "knight" }

local TILE_LOCS = {}
for _, pair in ipairs(TILE_PAIRS) do
  TILE_LOCS[pair.loc] = true
end

---@class TilePuzzleStep: DetailedStep
---@field pair integer? the pair to click next, nil once every one is matched
---@field private _wand StepCoord where the step points while no pair is part way through
local TilePuzzleStep = setmetatable({}, DetailedStep)
TilePuzzleStep.__index = TilePuzzleStep

---@generic T
---@param self T
---@param helper Helper
---@param at StepCoord # the wand in the middle of the board
---@return T
function TilePuzzleStep:new(helper, at)
  local s = DetailedStep.new(self, helper, "Match the eight pairs of tiles round the wand to lower the barrier.", at)
  s.pair = 1
  s._wand = at
  return s
end

---The face-up tiles, keyed by their x,z.
---@return table<string, boolean>
function TilePuzzleStep:faceUp()
  local up = {}
  for _, e in ipairs(LocList.Filter({ func = function(e) return TILE_LOCS[e.configID] == true and not e.isHidden end })) do
    up[e.coordGrid.x .. "," .. e.coordGrid.z] = true
  end
  return up
end

---The pair to work on, and the tile to click for it.
---@return integer?, CoordGrid?
function TilePuzzleStep:nextPair()
  local up, bothDown = self:faceUp(), nil
  for n, pair in ipairs(TILE_PAIRS) do
    local down = {}
    for _, tile in ipairs(pair.at) do
      local at = Coords.resolve(tile) or tile
      if not up[at.x .. "," .. at.z] then down[#down + 1] = tile end
    end
    if #down == 1 then return n, down[1] end
    if #down == 2 then bothDown = bothDown or n end
  end
  if bothDown then return bothDown, TILE_PAIRS[bothDown].at[1] end
  return nil
end

---@return nil
function TilePuzzleStep:updateDetection()
  DetailedStep.updateDetection(self)
  local n, tile = self:nextPair()
  self.pair = n
  self.tileMarkers = n and TILE_PAIRS[n].at or {}
  self.coord = tile or self._wand
end

function TilePuzzleStep:getActiveText()
  if self.pair == nil then return "Every pair is matched. Go to the wand." end
  return "Click the two " .. TILE_NAMES[self.pair] .. " tiles round the wand. Eight wrong guesses reset the puzzle."
end

return TilePuzzleStep
