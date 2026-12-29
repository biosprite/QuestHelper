local test = require("tests/harness")

test("masks are collected clockwise and placed counter-clockwise without recollecting", function(t)
  t:boot()
  t:login()
  local module = t.env.require("quests/sliskes-endgame/mask-puzzle")
  local Requirement = t.env.require("src/requirements/requirement")
  local loc = t.env.id.Loc
  local positions = {
    sw = { x = 100, z = 100, level = 0 },
    nw = { x = 100, z = 110, level = 0 },
    ne = { x = 110, z = 110, level = 0 },
    se = { x = 110, z = 100, level = 0 },
  }
  local actors, projections = {}, {}
  t.env.Player.GetEntity = function() return { coordGrid = positions.sw } end
  t.env.LocList.Filter = function() return actors end
  for corner, coord in pairs(positions) do
    actors[#actors + 1] = { configID = loc.QUEST_ENDGAME_SHADOWCASTER_TAKE, coordGrid = coord }
    local projection = { configID = loc.QUEST_ENDGAME_SHADOWCORNER_NEUTRAL, coordGrid = coord }
    projections[corner] = projection
    actors[#actors + 1] = projection
  end
  local puzzle = module.new({})
  local count = 0
  puzzle.fourMasks.check = function() return count >= 4 end
  local solution = puzzle.solutions[4]
  local function refresh()
    Requirement.beginTick()
    for _, branch in ipairs(solution.branches) do
      branch.req:isDirty()
    end
    return solution:getActiveStep()
  end
  t:expect(puzzle.step:getActiveStep() == puzzle.readPanel, "must read clue before collecting")
  for _, corner in ipairs({ "sw", "nw", "ne", "se" }) do
    local target = refresh()
    t:expect(target == puzzle.take[4][corner], "wrong collection corner: " .. corner)
    t:expect(target.coords[1] == positions[corner], "wrong caster highlight")
    projections[corner].configID = loc.QUEST_ENDGAME_SHADOWCORNER_EMPTY
    count = count + 1
  end
  local faces = {
    se = loc.QUEST_ENDGAME_SHADOWCORNER_SAD,
    ne = loc.QUEST_ENDGAME_SHADOWCORNER_HAPPY,
    nw = loc.QUEST_ENDGAME_SHADOWCORNER_NEUTRAL,
    sw = loc.QUEST_ENDGAME_SHADOWCORNER_BROKEN,
  }
  for _, corner in ipairs({ "se", "ne", "nw", "sw" }) do
    t:expect(refresh() == puzzle.place[4][corner], "wrong placement corner or phase reset: " .. corner)
    projections[corner].configID = faces[corner]
    count = count - 1
  end
  t:expect(refresh() == solution.defaultStep, "did not wait for server completion")
end)

test("an empty south-west caster and loose masks are collected before placement", function(t)
  t:boot()
  t:login()
  local module = t.env.require("quests/sliskes-endgame/mask-puzzle")
  local Requirement = t.env.require("src/requirements/requirement")
  local loc, obj = t.env.id.Loc, t.env.id.Obj
  local positions = {
    sw = { x = 100, z = 100, level = 0 },
    nw = { x = 100, z = 110, level = 0 },
    ne = { x = 110, z = 110, level = 0 },
    se = { x = 110, z = 100, level = 0 },
  }
  local actors, projections = {}, {}
  t.env.Player.GetEntity = function() return { coordGrid = positions.sw } end
  t.env.LocList.Filter = function() return actors end
  for corner, coord in pairs(positions) do
    actors[#actors + 1] = { configID = loc.QUEST_ENDGAME_SHADOWCASTER_TAKE, coordGrid = coord }
    local projection = {
      configID = corner == "sw" and loc.QUEST_ENDGAME_SHADOWCORNER_EMPTY or loc.QUEST_ENDGAME_SHADOWCORNER_NEUTRAL,
      coordGrid = coord,
    }
    projections[corner] = projection
    actors[#actors + 1] = projection
  end
  local ground = {
    [obj.QUEST_ENDGAME_PUZZLE_MASK_HAPPY] = { { isValid = true, coordGrid = positions.nw } },
    [obj.QUEST_ENDGAME_PUZZLE_MASK_SAD] = { { isValid = true, coordGrid = positions.ne } },
    [obj.QUEST_ENDGAME_PUZZLE_MASK_BROKEN] = { { isValid = true, coordGrid = positions.se } },
    [obj.QUEST_ENDGAME_PUZZLE_MASK_NEUTRAL] = {
      { isValid = true, coordGrid = { x = 130, z = 110, level = 0 } },
      { isValid = true, coordGrid = { x = 110, z = 110, level = 1 } },
      { isValid = false, coordGrid = positions.ne },
    },
  }
  rawset(t.env.ObjStackList, "ByConfigID", function(id) return ground[id] or {} end)
  local puzzle = module.new({})
  local count = 0
  puzzle.fourMasks.check = function() return count >= 4 end
  local solution = puzzle.solutions[4]
  local function refresh()
    Requirement.beginTick()
    for _, branch in ipairs(solution.branches) do
      branch.req:isDirty()
    end
    return solution:getActiveStep()
  end
  for _, corner in ipairs({ "nw", "ne", "se" }) do
    t:expect(refresh() == puzzle.take[4][corner], "did not skip empty south-west caster")
    projections[corner].configID = loc.QUEST_ENDGAME_SHADOWCORNER_EMPTY
    count = count + 1
  end
  for _, face in ipairs({ "happy", "sad", "broken" }) do
    local target = refresh()
    t:expect(target == puzzle.ground[face], "started placement before picking up " .. face)
    local id = ({
      happy = obj.QUEST_ENDGAME_PUZZLE_MASK_HAPPY,
      sad = obj.QUEST_ENDGAME_PUZZLE_MASK_SAD,
      broken = obj.QUEST_ENDGAME_PUZZLE_MASK_BROKEN,
    })[face]
    t:expect(target:findObjects()[1] == ground[id][1], "ground highlight differs from selected mask")
    ground[id] = {}
    count = count + 1
  end
  t:expect(refresh() == puzzle.place[4].se, "did not proceed to solution after loose masks were collected")
  projections.se.configID = loc.QUEST_ENDGAME_SHADOWCORNER_SAD
  count = count - 1
  t:expect(refresh() == puzzle.place[4].ne, "placement restarted collection")
end)

test("the observed morning-person dialogue selects and retains the empty-west solution", function(t)
  t:boot()
  t:login()
  local component = t.env.id.Component.CHAT_V2_LEFT__CHAT_TEXT
  local iface, sid = component >> 16, component & 0xffff
  local puzzle = t.env.require("quests/sliskes-endgame/mask-puzzle").new({})
  local Requirement = t.env.require("src/requirements/requirement")
  local ifacewalk = t.env.require("src/render/ifacewalk")
  t.ui:open(iface, { { staticID = sid, content = "I am not a morning person. Nor am I a morning person." } })
  ifacewalk.beginTick(1)
  Requirement.beginTick()
  for _, req in ipairs(puzzle.clues) do
    req:isDirty()
  end
  t:expect(puzzle.step:getActiveChild() == puzzle.solutions[5], "screenshot wording was not recognised")
  t.ui:close(iface)
  ifacewalk.beginTick(2)
  Requirement.beginTick()
  for _, req in ipairs(puzzle.clues) do
    req:isDirty()
  end
  t:expect(puzzle.step:getActiveChild() == puzzle.solutions[5], "clue was lost after closing dialogue")
  t:expect(puzzle.place[5].sw:getActiveText():find("must stay empty", 1, true) ~= nil, "wrong west-side solution")
end)

test:run()
