local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local VarRequirement = require("src/requirements/var")

local wp = Coords.worldPoint
local MIDDLE_PLATE = { id.Loc.HOUSE_BASEMENT3_PLATE_C_OFF, id.Loc.HOUSE_BASEMENT3_PLATE_C_ON }

---@class BrokenHomeStreamPuzzleStep: PuzzleWrapperStep
local StreamPuzzleStep = setmetatable({}, PuzzleWrapperStep)
StreamPuzzleStep.__index = StreamPuzzleStep

---@param helper BrokenHome
---@return BrokenHomeStreamPuzzleStep
function StreamPuzzleStep:new(helper)
  helper.pushedStreamA = VarRequirement:new("HOUSE_PUZZLES_STREAM_A", 1)
  helper.pushedStreamB = VarRequirement:new("HOUSE_PUZZLES_STREAM_D", 1)
  helper.pushedStreamC = VarRequirement:new("HOUSE_PUZZLES_STREAM_E", 1)
  helper.pushStreamStatueA = NpcStep
    :new(helper, "Push the statue onto its pressure plate.", id.NPC.HOUSE_BASEMENT3_STATUE, wp(2953, 6204, 1))
    :addCoords(wp(2953, 6204, 1))
  helper.pushStreamStatueB = NpcStep
    :new(helper, "Push the statue onto its pressure plate.", id.NPC.HOUSE_BASEMENT3_STATUE, wp(2953, 6200, 1))
    :addCoords(wp(2953, 6200, 1))
  helper.pushStreamStatueC = NpcStep
    :new(helper, "Push the statue onto its pressure plate.", id.NPC.HOUSE_BASEMENT3_STATUE, wp(2953, 6198, 1))
    :addCoords(wp(2953, 6198, 1))
  helper.standOnTheMiddlePlate = LocStep:new(helper, "Stand on the MIDDLE yellow pressure plate.", MIDDLE_PLATE, wp(2954, 6202, 1))
    :addCoords(wp(2954, 6202, 1))
  local solver = ConditionalStep:new(helper, helper.pushStreamStatueA)
  solver:addStep(Logic.AND(helper.pushedStreamA, helper.pushedStreamB, helper.pushedStreamC), helper.standOnTheMiddlePlate)
  solver:addStep(Logic.AND(helper.pushedStreamA, helper.pushedStreamB), helper.pushStreamStatueC)
  solver:addStep(helper.pushedStreamA, helper.pushStreamStatueB)
  local hint = DetailedStep:new(helper, "Solve the statue and pressure-plate puzzle to open the ancient door.", wp(2954, 6202, 1))
  return PuzzleWrapperStep.new(self, helper, solver, hint)
end

return StreamPuzzleStep
