local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local StatueLayout = require("quests/broken-home/statue-layout")

local wp = Coords.worldPoint

---@class BrokenHomeStatuePuzzleStep: ConditionalStep
local StatuePuzzleStep = setmetatable({}, ConditionalStep)
StatuePuzzleStep.__index = StatuePuzzleStep

---@param helper BrokenHome
---@return BrokenHomeStatuePuzzleStep
function StatuePuzzleStep:new(helper)
  local statueCoords = {
    wp(2979, 6235, 0),
    wp(2981, 6235, 0),
    wp(2978, 6234, 0),
    wp(2980, 6234, 0),
    wp(2981, 6234, 0),
    wp(2978, 6233, 0),
    wp(2980, 6233, 0),
    wp(2979, 6232, 0),
    wp(2981, 6232, 0),
    wp(2978, 6231, 0),
    wp(2980, 6231, 0),
    wp(2981, 6231, 0),
    wp(2980, 6230, 0),
    wp(2978, 6229, 0),
    wp(2979, 6229, 0),
    wp(2980, 6229, 0),
    wp(2981, 6229, 0),
  }
  local pushes = {
    { 1, -1, 0, "west" },
    { 7, 1, 0, "east" },
    { 8, -1, 0, "west" },
    { 14, 0, -1, "south" },
    { 13, 1, 0, "east" },
    { 16, 0, -1, "south" },
    { 15, -1, 0, "west" },
  }
  helper.statueLayout0 = StatueLayout:new(statueCoords)
  for i, push in ipairs(pushes) do
    local target = statueCoords[push[1]]
    local stand = wp(target.x - push[2], target.z - push[3], target.level)
    helper["pushStatue" .. i] =
      NpcStep:new(helper, "Stand on the marked tile and push the highlighted statue " .. push[4] .. ".", id.NPC.HOUSE_PUZZLE_STATUE, target)
        :addCoords(target)
        :addTileMarkers(stand)
    statueCoords[push[1]] = wp(target.x + push[2], target.z + push[3], target.level)
    helper["statueLayout" .. i] = StatueLayout:new(statueCoords)
  end
  helper.resetTheStatues = NpcStep:new(
    helper,
    "Right-click a statue and choose 'Reset puzzle', then follow the marked standing tiles.",
    id.NPC.HOUSE_PUZZLE_STATUE,
    wp(2980, 6235, 0)
  ):setAllowMultipleHighlights(false)
  helper.takeTheFourthEye = LocStep:new(
    helper,
    "Take the fourth eye gem from the table.",
    { id.Loc.HOUSE_GAMESROOM_PUZZLE, id.Loc.HOUSE_GAMESROOM_PUZZLE_GEM },
    wp(2979, 6228, 0)
  ):addCoords(wp(2979, 6228, 0))
  local solver = ConditionalStep:new(helper, helper.resetTheStatues)
  for i = 0, 6 do
    solver:addStep(helper["statueLayout" .. i], helper["pushStatue" .. (i + 1)])
  end

  local hint = DetailedStep:new(helper, "Solve the statue puzzle to reveal an eye gem.", wp(2980, 6235, 0))
  local puzzle = PuzzleWrapperStep:new(helper, solver, hint)
  local step = ConditionalStep.new(self, helper, puzzle)
  step:addStep(helper.statueLayout7, helper.takeTheFourthEye)
  return step
end

return StatuePuzzleStep
