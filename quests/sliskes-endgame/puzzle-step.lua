local ConditionalStep = require("src/steps/conditional")
local MaskPuzzle = require("quests/sliskes-endgame/mask-puzzle")
local ProjectionPuzzle = require("quests/sliskes-endgame/projection-puzzle")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local RotationPuzzle = require("quests/sliskes-endgame/rotation-puzzle")

---@class SliskesPuzzleStep: ConditionalStep
local PuzzleStep = setmetatable({}, ConditionalStep)
PuzzleStep.__index = PuzzleStep

-- Puzzle assignments are fixed by room. Only construct the assigned solver;
-- scene objects and panel mode must never select a different puzzle type.
local puzzles = {
  C05 = function(helper) return { step = helper.spotLightPuzzle } end,
  A13 = RotationPuzzle.new,
  O05 = MaskPuzzle.new,
  O12 = ProjectionPuzzle.new,
  M2C10 = RotationPuzzle.new,
  M2K12 = MaskPuzzle.new,
}

---@param helper SliskesEndgame
---@param roomId string
---@return SliskesPuzzleStep
---@return table
function PuzzleStep.new(helper, roomId)
  local create = assert(puzzles[roomId], "Missing puzzle assignment for room " .. tostring(roomId))
  local puzzle = create(helper)
  -- Completion branches added by the caller take priority over the solver.
  local optionalSolver = PuzzleWrapperStep:new(helper, puzzle.step)
  return ConditionalStep.new(PuzzleStep, helper, optionalSolver), puzzle
end

return PuzzleStep
