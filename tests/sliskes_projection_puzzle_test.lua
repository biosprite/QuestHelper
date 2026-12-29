local test = require("tests/harness")

test("viewing panel mode keeps projection controls visible in a cutscene", function(t)
  t:boot()
  t:login()
  local puzzle = t.env.require("quests/sliskes-endgame/projection-puzzle").new({})
  local Cutscene = t.env.require("src/game/cutscene")
  local Requirement = t.env.require("src/requirements/requirement")
  puzzle.usingPanel:register()
  t:setVar("QUEST_ENDGAME_PUZZLE_USING_PANEL", 0)
  puzzle.usingPanel:reset()
  t:expect(puzzle.step:getActiveStep() == puzzle.panel, "must start at viewing panel")
  t:setVar("CUTSCENE_STATUS", 1)
  t:setVar("QUEST_ENDGAME_PUZZLE_USING_PANEL", 1)
  Requirement.beginTick()
  puzzle.usingPanel:reset()
  t:expect(puzzle.step:getActiveStep() == puzzle.casters.sw, "panel mode did not select controls")
  t:expect(not Cutscene.hides(puzzle.casters.sw), "interactive projection view hid helper")
  t:expect(Cutscene.hides(puzzle.panel), "ordinary panel step bypassed cutscene hiding")
  t:setVar("QUEST_ENDGAME_PUZZLE_USING_PANEL", 0)
  puzzle.usingPanel:reset()
  t:expect(puzzle.step:getActiveStep() == puzzle.panel, "leaving view did not restore panel guidance")
  puzzle.usingPanel:unregister()
end)

test("O12 routes to the projection puzzle while viewing the panel", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    branch.req.check = function() return false end
  end
  q.inM1O12.check = function() return true end
  t:setVar("QUEST_ENDGAME_PUZZLE_USING_PANEL", 1)
  q.O12Puzzle:startUp()
  local active = q.mazeOneSteps:getActiveStep()
  t:expect(active:allowsInCutscene(), "O12 did not select projection controls")
  t.env.LocList.Filter = function() error("scanned inactive puzzle scenery in viewing mode") end
  for _ = 1, 5 do
    t.env.require("src/requirements/requirement").beginTick()
    local requirements = {}
    q.O12Puzzle:collectActiveReqs(requirements)
    for _, req in ipairs(requirements) do
      req:isDirty()
    end
    q.O12Puzzle:refresh()
  end
  q.O12Puzzle:shutDown()
end)

test("projection rotates only the first mismatched caster clockwise", function(t)
  t:boot()
  t:login()
  local puzzle = t.env.require("quests/sliskes-endgame/projection-puzzle").new({})
  puzzle.controls:startUp()
  local order = { { "sw", "BOTTOMLEFT", 1 }, { "nw", "TOPLEFT", 2 }, { "ne", "TOPRIGHT", 3 }, { "se", "BOTTOMRIGHT", 1 } }
  local function refresh()
    t.env.require("src/requirements/requirement").beginTick()
    for _, req in pairs(puzzle.requirements) do
      req:reset()
    end
    return puzzle.controls:refresh()
  end
  for _, caster in ipairs(order) do
    t:setVar("QUEST_ENDGAME_PUZZLE_" .. caster[2] .. "_ROTATION", 0)
  end
  for _, caster in ipairs(order) do
    local target = refresh()
    t:expect(target == puzzle.casters[caster[1]], "wrong clockwise caster")
    local ids = 0
    for _ in pairs(target.locIdMap) do
      ids = ids + 1
    end
    t:expect(ids == 1 and not target._allowMultipleHighlights, "highlighting multiple caster controls")
    t:setVar("QUEST_ENDGAME_PUZZLE_" .. caster[2] .. "_ROTATION", caster[3])
  end
  t:expect(refresh() == puzzle.finished, "did not finish when all rotations matched")
  t:setVar("QUEST_ENDGAME_PUZZLE_BOTTOMLEFT_ROTATION", 2)
  t:expect(refresh() == puzzle.casters.sw, "did not recheck changed caster")
  puzzle.controls:shutDown()
end)

test:run()
