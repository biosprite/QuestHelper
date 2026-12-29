local test = require("tests/harness")

test("shadow clues select their solution and remain isolated by room", function(t)
  t:boot()
  t:login()
  local module = t.env.require("quests/sliskes-endgame/rotation-puzzle")
  local component = t.env.id.Component.CHAT_V3__CHAT_TEXT
  local iface, sid = component >> 16, component & 0xffff
  for i, clue in ipairs(module.clues) do
    local first, second = module.new({}), module.new({})
    t:expect(first.step:getActiveStep() == first.readPanel, "did not start at solution panel")
    t.ui:open(iface, { { staticID = sid, content = clue.text .. "." } })
    t.env.require("src/render/ifacewalk").beginTick(i * 2)
    t.env.require("src/requirements/requirement").beginTick()
    for _, req in ipairs(first.clues) do
      req:isDirty()
    end
    t:expect(first.step:getActiveStep() == first.solutions[i]:getActiveStep(), "wrong solution for clue " .. i)
    t.ui:close(iface)
    t.env.require("src/render/ifacewalk").beginTick(i * 2 + 1)
    t.env.require("src/requirements/requirement").beginTick()
    for _, req in ipairs(first.clues) do
      req:isDirty()
    end
    t:expect(first.step:getActiveStep() == first.solutions[i]:getActiveStep(), "clue lost after dialogue closed")
    t:expect(second.step:getActiveStep() == second.readPanel, "clue leaked into another room")
    t:expect(first.rotate.coord == nil and first.readPanel.coord == nil, "targets tied to a fixed orientation")
    t:expect(first.masks.sad.locIdMap[t.env.id.Loc.QUEST_ENDGAME_SHADOWCORNER_SAD], "missing sad mask target")
  end
end)

test("rotation casters advance clockwise and recheck earlier projections", function(t)
  t:boot()
  t:login()
  local module = t.env.require("quests/sliskes-endgame/rotation-puzzle")
  local Requirement = t.env.require("src/requirements/requirement")
  local loc = t.env.id.Loc
  local actors, projections = {}, {}
  local order = { "sw", "nw", "ne", "se" }
  local positions = {
    sw = { x = 100, z = 100, level = 0 },
    nw = { x = 100, z = 110, level = 0 },
    ne = { x = 110, z = 110, level = 0 },
    se = { x = 110, z = 100, level = 0 },
  }
  t.env.Player.GetEntity = function() return { coordGrid = positions.sw } end
  t.env.LocList.Filter = function() return actors end
  for _, corner in ipairs(order) do
    actors[#actors + 1] = { configID = loc.QUEST_ENDGAME_SHADOWCASTER_ROTATE, coordGrid = positions[corner] }
    local projection = { configID = loc.QUEST_ENDGAME_SHADOWCORNER_NEUTRAL, coordGrid = positions[corner] }
    projections[corner] = projection
    actors[#actors + 1] = projection
  end
  local puzzle = module.new({})
  local solution = puzzle.solutions[1] -- All sad.
  local function refresh()
    Requirement.beginTick()
    for _, branch in ipairs(solution.branches) do
      branch.req:isDirty()
    end
  end
  for _, corner in ipairs(order) do
    refresh()
    local target = puzzle.casters[1][corner]
    t:expect(solution:getActiveStep() == target, "wrong clockwise caster: " .. corner)
    t:expect(target.coords[1] == positions[corner], "highlight not restricted to selected caster")
    projections[corner].configID = loc.QUEST_ENDGAME_SHADOWCORNER_SAD
  end
  refresh()
  t:expect(solution:getActiveStep() == solution.defaultStep, "did not wait for server completion")
  projections.sw.configID = loc.QUEST_ENDGAME_SHADOWCORNER_HAPPY
  refresh()
  t:expect(solution:getActiveStep() == puzzle.casters[1].sw, "failed to revisit changed projection")
  projections.nw.configID = -1
  refresh()
  t:expect(solution:getActiveStep() == solution.defaultStep, "advanced with incomplete scene")
end)

test:run()
