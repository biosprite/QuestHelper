local test = require("tests/harness")

local function setCheck(req, met)
  req.check = function() return met end
end

test("second maze wires every mapped room using its own data", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local data = t.env.require("quests/sliskes-endgame/maze-two-data")
  local count = 0
  for id, room in pairs(data.rooms) do
    count = count + 1
    local req = q["inM2" .. id]
    local step = q["m2" .. id .. "RoomRoute"]
    -- Puzzle rooms have dedicated solver and completion-branch tests below.
    if not step then goto continue end
    t:expect(req ~= nil and req.section == room.section, "wrong second-maze requirement for " .. id)
    if step.mazeData then
      t:expect(step.mazeData == data, "wrong second-maze route data for " .. id)
      if step.mazeGridRoom then t:expect(step.mazeGridRoom.section == room.section, "wrong second-maze binding for " .. id) end
    else
      t:expect(#step.routes[1] == #room.route, "wrong door route length for " .. id)
      for i, point in ipairs(room.route) do
        t:expect(step.routes[1][i] == point, "wrong door waypoint for " .. id)
      end
    end
    local found = false
    for _, branch in ipairs(q.mazeTwoSteps.branches) do
      if branch.req == req and branch.step == step then found = true end
    end
    t:expect(found, "missing second-maze conditional branch for " .. id)
    ::continue::
  end
  t:expect(count == 85, "expected the currently mapped second-maze rooms")
end)

test("K12 selects an independent mask puzzle using room coordinates", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local Requirement = t.env.require("src/requirements/requirement")
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", 32)
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", 48)
  t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", 2)
  q.inM2K12:register()
  Requirement.beginTick()
  t:expect(q.mazeTwoSteps:getActiveChild() == q.m2K12Puzzle, "K12 did not select its mask puzzle")
  t:expect(q.mazeTwoSteps:getActiveStep() == q.m2K12MaskPuzzle.readPanel, "K12 did not start with its clue")
  t:expect(q.m2K12MaskPuzzle ~= q.o05MaskPuzzle, "mask collection state is shared between mazes")
  t:expect(q.m2K12MaskPuzzle.clues[1] ~= q.o05MaskPuzzle.clues[1], "mask clue state is shared between mazes")
  local substeps = q.navigateThroughMazeTwo.substeps
  local found = false
  for i, step in ipairs(substeps) do
    if step == q.m2K12Puzzle then found = substeps[i + 1] == q.m2K12AfterPuzzleRoute end
  end
  t:expect(found, "K12 puzzle does not precede its return route")
  q.inM2K12:unregister()
end)

test("K12 completion switches return routes and preserves the final maze travel order", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local data = t.env.require("quests/sliskes-endgame/maze-two-data")
  local rooms = {
    "J09",
    "J08",
    "K08",
    "L08",
    "L09",
    "L10",
    "L11",
    "L12",
    "L13",
    "K13",
    "K14",
    "L14",
    "M14",
    "M13",
    "M12",
    "M11",
    "N11",
    "N12",
    "N13",
    "O13",
    "O14",
    "O15",
    "N15",
    "N16",
    "O16",
    "P16",
  }
  local sequence = { q.m2K12AfterPuzzleRoute, q.m2K11AfterPuzzleRoute, q.m2K10AfterPuzzleRoute, q.m2J10AfterPuzzleRoute }
  for _, room in ipairs(rooms) do
    sequence[#sequence + 1] = q["m2" .. room .. "RoomRoute"]
  end
  local substeps = q.navigateThroughMazeTwo.substeps
  for i, step in ipairs(sequence) do
    t:expect(substeps[#substeps - #sequence + i] == step, "wrong final travel order at " .. i)
    t:expect(q.mazeTwoSteps.branches[#sequence - i + 1].step == step, "wrong final conditional priority at " .. i)
  end
  for _, room in ipairs({ "J08", "K08", "L08" }) do
    t:expect(data.rooms[room].section == 3, "wrong lower-right maze section for " .. room)
  end
  local returned = { K12 = true, K11 = true, K10 = true, J10 = true }
  for id in pairs(data.rooms) do
    if not returned[id] then q["inM2" .. id].check = function() return false end end
  end
  for id in pairs(returned) do
    q["inM2" .. id].check = function() return false end
  end
  q.sixthPuzzleSolved:register()
  for _, room in ipairs({ "K12", "K11", "K10", "J10" }) do
    local req = q["inM2" .. room]
    setCheck(req, true)
    t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 1039)
    q.sixthPuzzleSolved:reset()
    local before = room == "K12" and q.m2K12Puzzle or q["m2" .. room .. "RoomRoute"]
    t:expect(q.mazeTwoSteps:getActiveChild() == before, "return route activated before completion in " .. room)
    t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 1551)
    q.sixthPuzzleSolved:reset()
    t:expect(q.mazeTwoSteps:getActiveStep() == q["m2" .. room .. "AfterPuzzleRoute"], "completion missed return route in " .. room)
    setCheck(req, false)
  end
  q.sixthPuzzleSolved:unregister()
end)

test("god invitations preserve suggested order for every completion combination", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()

  -- Isolate invitation routing from maze, combat and live location detection.
  for _, branch in ipairs(q.speakToGods.branches) do
    branch.req.check = function() return false end
  end
  local gods = {
    { q.serenInvited, q.inTowerOfVoicesZone, q.speakToSeren, q.goToTowerOfVoices },
    { q.saradominInvited, q.inFaladorSecondFloor, q.speakToSaradomin, q.climbFirstLadder },
    { q.armadylInvited, q.inArmadylSecondFloor, q.speakToArmadyl, q.enterArmadylTower },
    { q.zamorakInvited, q.inZamorakHideoutZone, q.speakToZamorakHideout, q.reclaimCommDevice },
    { q.icthlarinInvited, q.inDeathsOffice, q.speakToIcthlarin, q.enterDeathsOffice },
  }
  -- Restore the actual compound invitation conditions.
  local first
  for i, branch in ipairs(q.speakToGods.branches) do
    if branch.step == q.speakToRelomia then first = i end
    if first then branch.req.check = nil end
  end
  for mask = 0, 31 do
    for i, god in ipairs(gods) do
      local complete = mask & (1 << (i - 1)) ~= 0
      god[1].check = function() return complete end
      god[2].check = function() return false end
    end
    local suggested = q.speakToRelomia
    for i, god in ipairs(gods) do
      if mask & (1 << (i - 1)) == 0 then
        suggested = god[4]
        break
      end
    end
    t:expect(q.speakToGods:getActiveStep() == suggested, "wrong fallback for invitation mask " .. mask)
    for i, god in ipairs(gods) do
      god[2].check = function() return true end
      local expected = mask == 31 and q.speakToRelomia or (mask & (1 << (i - 1)) == 0 and god[3] or suggested)
      t:expect(q.speakToGods:getActiveStep() == expected, "wrong god routing for mask " .. mask .. ", god " .. i)
      god[2].check = function() return false end
    end
  end
end)

test("god visits do not poll maze requirements", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  q.inMazeOne.check = function() return false end

  -- Fail on both selection and dirty-state polling of inactive maze branches.
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    branch.req.check = function() error("polled an inactive maze condition") end
    branch.req.isDirty = function() error("refreshed an inactive maze condition") end
  end
  q.speakToGods:startUp()
  for tick = 1, 20 do
    -- Progress from Seren's travel step to Armadyl's travel step.
    if tick == 11 then
      t:setVar("QUEST_ENDGAME_INVITATION_SEREN", 1)
      t:setVar("QUEST_ENDGAME_INVITATION_SARADOMIN", 1)
    end
    t.env.require("src/requirements/requirement").beginTick()
    local reqs = {}
    q.speakToGods:collectActiveReqs(reqs)
    for _, req in ipairs(reqs) do
      req:isDirty()
    end
    q.speakToGods:refresh()
    local expected = tick <= 10 and q.goToTowerOfVoices or q.enterArmadylTower
    t:expect(q.speakToGods:getActiveStep() == expected, "lost the god route")
  end
  q.speakToGods:shutDown()
end)

test("maze stage still activates room routing", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  q.inMazeOne.check = function() return true end
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    branch.req.check = function() return false end
  end
  q.inM1A01.check = function() return true end
  t:expect(q.speakToGods:getActiveStep() == q.m1A01RoomRoute, "maze route did not activate")
end)

test("maze coordinates gate scene checks across every mapped room", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  local rooms = {}
  for name, req in pairs(q) do
    if type(name) == "string" and name:match("^inM1[A-P]%d%d$") and req.x ~= nil then rooms[#rooms + 1] = req end
  end
  t:expect(#rooms > 70, "did not cover the maze")
  local active, checks, dirtyChecks
  for _, room in ipairs(rooms) do
    room.source = {
      check = function()
        t:expect(room == active, "scanned an inactive room")
        checks = checks + 1
        return true
      end,
      isDirty = function()
        t:expect(room == active, "dirty traversal scanned an inactive room")
        dirtyChecks = dirtyChecks + 1
        return false
      end,
    }
  end
  local Requirement = t.env.require("src/requirements/requirement")
  for _, room in ipairs(rooms) do
    active = room
    -- Both ends of the 16-tile room belong to the same room.
    for _, offset in ipairs({ 0, 15 }) do
      t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", room.x + offset)
      t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", room.y + offset)
      t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", room.section)
      Requirement.beginTick()
      checks, dirtyChecks = 0, 0
      for _, candidate in ipairs(rooms) do
        candidate:isDirty()
        t:expect(candidate:check() == (candidate == active), "wrong coordinate match")
      end
      t:expect(checks <= 2 and dirtyChecks == 1, "scene checks grew with room count")
    end
  end
  -- Unknown coordinates must not leave the previous room active.
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", -1)
  Requirement.beginTick()
  active = nil
  for _, candidate in ipairs(rooms) do
    candidate:isDirty()
    t:expect(not candidate:check(), "retained stale room")
  end
end)

test("first puzzle exits when puzzles solved becomes two", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  q.firstPuzzleSolved:register()
  for _, value in ipairs({ 0, 1, 2, 10, 14, 15, 1039, 2 }) do
    t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", value)
    q.firstPuzzleSolved:reset()
    t:expect(q.firstPuzzleSolved:check() == ((value & 2) ~= 0), "wrong completion at " .. value)
  end
  q.inM1C05.check = function() return true end
  q.spotlightPresent.check = function() return true end
  t:expect(q.mazeOneSteps:getActiveStep() == q.m1C05AfterPuzzleRoute, "did not select puzzle exit")
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    if branch.step ~= q.m1B05AfterPuzzleRoute then branch.req.check = function() return false end end
  end
  q.inM1B05.check = function() return true end
  t:expect(q.mazeOneSteps:getActiveStep() == q.m1B05AfterPuzzleRoute, "did not select return route")
  q.firstPuzzleSolved:unregister()
end)

test("puzzle rooms keep their assigned solvers regardless of scene detection", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    if branch.step ~= q.c05Puzzle then branch.req.check = function() return false end end
  end
  q.inM1C05.check = function() return true end
  setCheck(q.spotlightPresent, false)
  q.rotationPresent.check = function() return false end
  q.wightsPresent.check = function() return false end
  t:expect(q.mazeOneSteps:getActiveStep() == q.spotLightPuzzle, "C05 needs no spotlight NPC detection")
  t:expect(q.a13Puzzle.defaultStep.solvingStep == q.a13ShadowPuzzle.step, "A13 must use rotation")
  t:expect(q.o05Puzzle.defaultStep.solvingStep == q.o05MaskPuzzle.step, "O05 must use masks")
  t:expect(q.O12Puzzle.defaultStep.solvingStep == q.o12ProjectionPuzzle.step, "O12 must use projection")
  t:setVar("QUEST_ENDGAME_PUZZLE_USING_PANEL", 1)
  t:expect(q.c05Puzzle:getActiveStep() == q.spotLightPuzzle, "panel mode changed C05 puzzle")
  t:expect(q.a13Puzzle:getActiveStep() == q.a13ShadowPuzzle.readPanel, "panel mode changed A13 puzzle")
  t:expect(q.o05Puzzle:getActiveStep() == q.o05MaskPuzzle.readPanel, "panel mode changed O05 puzzle")
  setCheck(q.spotlightPresent, true)
  t:expect(q.mazeOneSteps:getActiveStep() == q.spotLightPuzzle, "spotlight NPC did not select spotlight module")
end)

test("second puzzle exits when puzzles solved changes from two to ten", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  q.secondPuzzleSolved:register()
  t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 2)
  q.secondPuzzleSolved:reset()
  t:expect(not q.secondPuzzleSolved:check(), "second puzzle completed too early")
  t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 10)
  q.secondPuzzleSolved:reset()
  t:expect(q.a13Puzzle:getActiveStep() == q.m1A13AfterPuzzleRoute, "did not select second puzzle exit")
  local routes = {
    { q.inM1A12, q.m1A12AfterPuzzleRoute },
    { q.inM1A11, q.m1A11AfterPuzzleRoute },
    { q.inM1B11, q.m1B11AfterPuzzleRoute },
  }
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    local keep = false
    for _, route in ipairs(routes) do
      if branch.step == route[2] then keep = true end
    end
    if not keep then branch.req.check = function() return false end end
  end
  for _, route in ipairs(routes) do
    for _, other in ipairs(routes) do
      other[1].check = function() return other == route end
    end
    t:expect(q.mazeOneSteps:getActiveStep() == route[2], "wrong return route after second puzzle")
  end
  q.secondPuzzleSolved:unregister()
end)

test("maze routes recover mid-room after region reload", function(t)
  t:boot()
  t:login()
  local data = t.env.require("quests/sliskes-endgame/maze-one-data")
  local routes = t.env.require("quests/sliskes-endgame/maze-route-step")
  local region = t.env.require("src/game/regionmap")
  t.env.require("src/steps/detailed")._renderContent = function() end
  local step = routes:new({}, "Route", data.rooms.A02):bindToGridRoom("A02")
  local source = step.mazeSources[1]
  local tile = { x = 1000 + 11, z = 2000 + 9, level = 0 }
  t.env.Player.IsAvailable = function() return true end
  t.env.Player.GetEntity = function() return { coordGrid = tile } end
  region.isRegion = function() return true end
  region.zoneInfo = function(_, x, z) return { srcLevel = source.level, srcX = source.x + x - 1000, srcZ = source.z + z - 2000 } end
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", 7)
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", 17)
  t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", 0)
  local count = 0
  local overlay = {
    drawMinimapTile = function() end,
    drawRoute = function(_, points)
      count = count + 1
      t:expect(points[1].x == 1008 and points[1].z == 2000, "misplaced route")
    end,
  }
  step:_renderContent(overlay)
  region.epoch = region.epoch + 1
  step:_renderContent(overlay)
  t:expect(count == 2, "mid-room reload lost route")
  region.epoch = region.epoch + 1
  t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", 1)
  step:_renderContent(overlay)
  t:expect(count == 2, "placed route in wrong section")
end)

test("C05 selected exit renders both puzzle templates after completion and reload", function(t)
  t:boot()
  t:login()
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local data = t.env.require("quests/sliskes-endgame/maze-one-data")
  local region = t.env.require("src/game/regionmap")
  local Requirement = t.env.require("src/requirements/requirement")
  t.env.require("src/steps/detailed")._renderContent = function() end
  t.env.Player.IsAvailable = function() return true end
  t.env.Player.GetEntity = function() return { coordGrid = { x = 1007, z = 2003, level = 0 } } end
  region.isRegion = function() return true end
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", 32)
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", 64)
  t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", 0)
  t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 2)
  q.inM1C05:register()
  q.firstPuzzleSolved:register()
  Requirement.beginTick()
  local step = q.mazeOneSteps:getActiveStep()
  t:expect(step == q.m1C05AfterPuzzleRoute, "named C05 route is inactive")
  t:expect(step.mazeGridRoom ~= nil, "C05 exit lacks its grid binding")
  local function rotate(x, z, edge)
    local rotation = data.rooms.C05.orientation
    if rotation == 1 then return z, edge - x end
    if rotation == 2 then return edge - x, edge - z end
    if rotation == 3 then return edge - z, x end
    return x, z
  end
  local startX, startZ = rotate(7, 3, 15)
  local endX, endZ = rotate(7, 0, 15)
  local count = 0
  local overlay = {
    drawMinimapTile = function() end,
    drawRoute = function(_, points, _, guides)
      count = count + 1
      t:expect(#points == 2 and points[1].x == 1000 + startX and points[1].z == 2000 + startZ, "wrong C05 exit start")
      t:expect(points[2].x == 1000 + endX and points[2].z == 2000 + endZ, "wrong C05 exit end")
      t:expect(#guides == 1 and guides[1].last.z == 2000 + endZ, "missing C05 exit guide")
    end,
  }
  for _, source in ipairs(data.templateSources(data.templates.T10)) do
    local zones = {}
    for x = 0, 8, 8 do
      for z = 0, 8, 8 do
        local dx, dz = rotate(x, z, 8)
        zones[(1000 + dx) .. ":" .. (2000 + dz)] = { srcLevel = 0, srcX = source.x + x, srcZ = source.z + z }
      end
    end
    region.zoneInfo = function(_, x, z) return zones[x .. ":" .. z] end
    region.epoch = region.epoch + 1
    step:_renderContent(overlay)
    region.epoch = region.epoch + 1
    step:_renderContent(overlay)
  end
  t:expect(count == 4, "C05 exit disappeared on a template variant or reload")
  q.inM1C05:unregister()
  q.firstPuzzleSolved:unregister()
end)

test("puzzle room identity needs only LASTROOM coordinates and section", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  local data = t.env.require("quests/sliskes-endgame/maze-one-data")
  for _, name in ipairs({ "C05", "A13", "O05" }) do
    data.rooms[name].template, data.rooms[name].orientation = nil, nil
  end
  q:setupZones()
  q:setupRequirements()
  local Requirement = t.env.require("src/requirements/requirement")
  for _, name in ipairs({ "C05", "A13", "O05" }) do
    local room = q["inM1" .. name]
    t:expect(room.source == nil, "puzzle room still depends on scene geometry")
    room:register()
    for _, offset in ipairs({ 0, 15 }) do
      t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", room.x + offset)
      t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", room.y + offset)
      t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", room.section)
      Requirement.beginTick()
      room:isDirty()
      t:expect(room:check(), "failed coordinate-only room " .. name)
    end
    t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", (room.section + 1) % 4)
    Requirement.beginTick()
    room:isDirty()
    t:expect(not room:check(), "puzzle matched the wrong section")
    room:unregister()
  end
end)

test("third puzzle exits when puzzles solved changes from ten to fourteen", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  q.thirdPuzzleSolved:register()
  for _, value in ipairs({ 10, 14 }) do
    t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", value)
    q.thirdPuzzleSolved:reset()
    t:expect(q.thirdPuzzleSolved:check() == (value == 14), "wrong third puzzle completion at " .. value)
  end
  q.spotlightPresent.check = function() return true end
  t:expect(q.o05Puzzle:getActiveStep() == q.m1O05AfterPuzzleRoute, "puzzle objects overrode third puzzle exit")
  q.thirdPuzzleSolved:unregister()
end)

test("interaction rooms keep floor routes active while optional dialogue is open", function(t)
  t:boot()
  t:login()
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    branch.req.check = function() return false end
  end
  local iface = t.env.id.Interface.CHOICE_V2
  t.ui:open(iface, { { staticID = 3, content = "Goodbye" } })
  for _, room in ipairs({ { q.inM1A07, q.m1A07RoomRoute }, { q.inM1C15, q.m1C15RoomRoute } }) do
    room[1].check = function() return true end
    t:expect(q.mazeOneSteps:getActiveStep() == room[2], "dialogue blocked floor route")
    t:expect(#room[2].dialogSteps == 0 and room[2].npcIds == nil, "interaction still highlights dialogue or NPCs")
    t:expect(room[2]:getActiveText():find("skip the interaction", 1, true) ~= nil, "missing skip instruction")
    room[1].check = function() return false end
  end
end)

test("post-puzzle routes use their alternate waypoints and stay inside their source template", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  local data = t.env.require("quests/sliskes-endgame/maze-one-data")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local count = 0
  for roomId, room in pairs(data.rooms) do
    -- Puzzle-room exits are separate from the named return routes through maze rooms.
    if room.routeAfterPuzzle and not room.positionOnly then
      count = count + 1
      local step = q["m1" .. roomId .. "AfterPuzzleRoute"]
      t:expect(step ~= nil, "alternate route not wired for " .. roomId)
      t:expect(step.mazeRoute == room.routeAfterPuzzle, "using pre-puzzle waypoints for " .. roomId)
      t:expect(step.mazeGridRoom ~= nil, "return route missing room binding for " .. roomId)
      local fits = false
      for _, source in ipairs(data.templateSources(data.templates[room.template])) do
        local allInside = true
        for _, point in ipairs(room.routeAfterPuzzle) do
          if
            point.level ~= source.level
            or point.x < source.x
            or point.x >= source.x + 16
            or point.z < source.z
            or point.z >= source.z + 16
          then
            allInside = false
          end
        end
        fits = fits or allInside
      end
      t:expect(fits, "post-puzzle waypoints cross source template bounds for " .. roomId)
    end
  end
  t:expect(count == 14, "unexpected set of post-puzzle routes: " .. count)
end)

test("outside maze reentry overrides stale puzzle room coordinates", function(t)
  t:boot()
  t:login()
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  t.env.World.IsAvailable = function() return true end
  t.env.World.IsRegion = function() return false end
  t:setVar("QUEST_ENDGAME", 40)
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", q.inM1O12.x)
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", q.inM1O12.y)
  t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", q.inM1O12.section)
  q.mazeOverlayVisible.check = function() return false end
  q.speakToGods:startUp()
  t:expect(q.inM1O12:check(), "test did not retain stale O12 coordinates")
  t:expect(q.speakToGods:getActiveStep() == q.reenterMaze, "stale puzzle room overrode Relomia reentry")
  -- Outside selection must never descend into the stale puzzle's scene checks.
  q.mazeOneSteps.getActiveStep = function() error("selected maze while outside") end
  t:expect(q.speakToGods:getActiveStep() == q.reenterMaze, "lost reentry guidance")
  q.speakToGods:shutDown()
end)

test("second maze offers Relomia reentry on the surface", function(t)
  t:boot()
  t:login()
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  t.env.World.IsAvailable = function() return true end
  local onSurface = true
  t.env.World.IsRegion = function() return not onSurface end
  t:setVar("QUEST_ENDGAME", 45)
  q.mazeOverlayVisible.check = function() return false end
  q.mazeTwoSteps.getActiveStep = function() return q.navigateThroughMazeTwo end
  q.speakToGods:startUp()
  t:expect(q.speakToGods:getActiveStep() == q.reenterMazeTwo, "second maze did not offer Relomia reentry")
  onSurface = false
  local Requirement = t.env.require("src/requirements/requirement")
  Requirement.beginTick()
  local function reset(req)
    req:reset()
    for _, part in ipairs(req.parts or {}) do
      reset(part)
    end
  end
  reset(q.needsMazeReentry)
  reset(q.needsMazeTwoReentry)
  t:expect(q.speakToGods:getActiveStep() == q.navigateThroughMazeTwo, "reentry overrode second maze routing inside")
  q.speakToGods:shutDown()
end)

test("O12 completion selects its exit before its puzzle branch", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  local data = t.env.require("quests/sliskes-endgame/maze-one-data")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  -- Keep the actual O12 completion and room branches, isolating other rooms.
  for _, branch in ipairs(q.mazeOneSteps.branches) do
    if branch.step ~= q.O12Puzzle and branch.step ~= q.m1O12AfterPuzzleRoute then branch.req.check = function() return false end end
  end
  q.inM1O12.check = function() return true end
  q.fourthPuzzleSolved:register()
  t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 14)
  q.fourthPuzzleSolved:reset()
  t:expect(q.mazeOneSteps:getActiveChild() == q.O12Puzzle, "exited before fourth completion")
  t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 15)
  q.fourthPuzzleSolved:reset()
  t:expect(q.mazeOneSteps:getActiveStep() == q.m1O12AfterPuzzleRoute, "puzzle branch overrode completed exit")
  t:expect(q.m1O12AfterPuzzleRoute.mazeRoute == data.rooms.O12.routeAfterPuzzle, "wrong O12 exit waypoints")
  q.fourthPuzzleSolved:unregister()
end)

test("travel-ordered branches switch revisited rooms to their return route", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  for name, req in pairs(q) do
    if type(name) == "string" and name:match("^inM1[A-P]%d%d$") then req.check = function() return false end end
  end
  local groups = {
    { q.firstPuzzleSolved, 0, 2, { "B05" } },
    { q.secondPuzzleSolved, 2, 10, { "B11", "A11", "A12" } },
    { q.thirdPuzzleSolved, 10, 14, { "N06", "N07", "O07", "O06" } },
  }
  for _, group in ipairs(groups) do
    local solved, before, after, rooms = table.unpack(group)
    ---@cast rooms string[]
    solved:register()
    for _, room in ipairs(rooms) do
      local location = q["inM1" .. room]
      setCheck(location, true)
      for _, value in ipairs({ before, after }) do
        t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", value)
        solved:reset()
        local suffix = value == before and "RoomRoute" or "AfterPuzzleRoute"
        t:expect(q.mazeOneSteps:getActiveChild() == q["m1" .. room .. suffix], "wrong travel-stage route for " .. room)
      end
      setCheck(location, false)
    end
    solved:unregister()
  end
end)

test:run()

test("M2C10 selects its own rotation solver using room coordinates alone", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local Requirement = t.env.require("src/requirements/requirement")
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", q.inM2C10.x)
  t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", q.inM2C10.y)
  t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", q.inM2C10.section)
  q.inM2C10:register()
  Requirement.beginTick()
  t:expect(q.inM2C10.source == nil, "puzzle identity depends on scene geometry")
  t:expect(q.inM2C10:check(), "C10 coordinates did not match")
  t:expect(q.mazeTwoSteps:getActiveChild() == q.m2C10Puzzle, "C10 did not select its puzzle")
  t:expect(q.mazeTwoSteps:getActiveStep() == q.m2C10ShadowPuzzle.readPanel, "C10 did not start at solution panel")
  t:expect(q.m2C10ShadowPuzzle ~= q.a13ShadowPuzzle, "rotation state shared across mazes")
  t:expect(q.m2C10ShadowPuzzle.clues[1] ~= q.a13ShadowPuzzle.clues[1], "clue state shared across mazes")
  t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", 0)
  Requirement.beginTick()
  q.inM2C10:reset()
  t:expect(not q.inM2C10:check(), "C10 matched the wrong maze section")
  q.inM2C10:unregister()
end)

test("M2C10 completion selects the authored exit before the rotation puzzle", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local data = t.env.require("quests/sliskes-endgame/maze-two-data")
  setCheck(q.inM2C10, true)
  q.fifthPuzzleSolved:register()
  t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 15)
  q.fifthPuzzleSolved:reset()
  t:expect(q.mazeTwoSteps:getActiveChild() == q.m2C10Puzzle, "left C10 before completion")
  t:setVar("QUEST_ENDGAME_PUZZLES_SOLVED", 1039)
  q.fifthPuzzleSolved:reset()
  t:expect(q.mazeTwoSteps:getActiveStep() == q.m2C10AfterPuzzleRoute, "completed puzzle did not select exit")
  t:expect(q.m2C10AfterPuzzleRoute.mazeData == data, "C10 exit uses wrong maze data")
  t:expect(q.m2C10AfterPuzzleRoute.mazeRoute == data.rooms.C10.routeAfterPuzzle, "C10 exit uses wrong waypoints")
  setCheck(q.inM2C10, false)
  for _, branch in ipairs(q.mazeTwoSteps.branches) do
    if branch.req ~= q.inM2C09 then branch.req.check = function() return false end end
  end
  q.inM2C09.check = function() return true end
  t:expect(q.mazeTwoSteps:getActiveStep() == q.m2C09RoomRoute, "exit branch masks next room")
  q.fifthPuzzleSolved:unregister()
end)

test("Jas conversation stays visible throughout stages 110 to 115", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  t:setVar("CUTSCENE_STATUS", 1)
  local Cutscene = t.env.require("src/game/cutscene")
  for _, stage in ipairs({ 110, 115 }) do
    t:setVar("QUEST_ENDGAME", stage)
    t.env.require("src/requirements/requirement").beginTick()
    q.speakToGods:startUp()
    local active = q.speakToGods:getActiveStep()
    t:expect(active == q.speakToJas, "stage " .. stage .. " did not select Jas")
    t:expect(not Cutscene.hides(active), "Jas dialogue hid the helper")
    q.speakToGods:shutDown()
  end
  for _, stage in ipairs({ 109, 116 }) do
    t:setVar("QUEST_ENDGAME", stage)
    t.env.require("src/requirements/requirement").beginTick()
    q.jasConversationPhase:register()
    for _, part in ipairs(q.jasConversationPhase.parts) do
      part:reset()
    end
    t:expect(not q.jasConversationPhase:check(), "Jas phase included stage " .. stage)
    q.jasConversationPhase:unregister()
  end
  t:expect(Cutscene.hides(q.phase3Fight), "combat step bypassed cutscene hiding")
end)
test("Relomia returns the player to Jas after being sent outside", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  t:login()
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  t.world.region = false
  t:setVar("QUEST_ENDGAME", 115)
  t:setVar("CUTSCENE_STATUS", 0)
  q.speakToGods:startUp()
  t:expect(q.speakToGods:getActiveStep() == q.returnToJas, "outside stage 115 did not select Relomia")
  q.speakToGods:shutDown()
end)
test("leaving the race selects its own Relomia reentry step", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  t:login()
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  t.world.region = false
  t:setVar("QUEST_ENDGAME", 60)
  q.speakToGods:startUp()
  t:expect(q.speakToGods:getActiveStep() == q.reenterRace, "leaving the race did not select its own Relomia step")
  t:expect(q.race:getSubSteps()[1] == q.reenterRace, "race reentry is missing from the race section")
  t:expect(not q.needsMazeReentry:check(), "race still selected maze reentry")
  q.speakToGods:shutDown()
end)
for _, stage in ipairs({ 60, 65 }) do
  test("Sliske's finish square respects race stage " .. stage, function(t)
    local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
    t:login()
    q:setupZones()
    q:setupRequirements()
    q:setupSteps()
    t.world.region = true
    t:setVar("QUEST_ENDGAME", stage)
    q.inPostRace.check = function() return true end
    for _, zone in ipairs(q.inRaceObstacleZones) do
      zone.check = function() return false end
    end
    q.speakToGods:startUp()
    local expected = stage == 60 and q.touchStoneOfJas or q.postRace
    t:expect(q.speakToGods:getActiveStep() == expected, "wrong step in finish square at stage " .. stage)
    q.speakToGods:shutDown()
  end)
end
for _, phase in ipairs({
  { 35, "reenterMaze" },
  { 45, "reenterMazeTwo" },
  { 60, "reenterRace" },
  { 65, "returnToPostRace" },
  { 85, "reenterFight" },
  { 90, "reenterFight" },
  { 95, "reenterFight" },
  { 100, "reenterFight" },
  { 110, "returnToJas" },
  { 115, "returnToJas" },
  { 120, "returnToEpilogue" },
  { 125, "finishQuest" },
}) do
  test("overworld guidance matches quest stage " .. phase[1], function(t)
    local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
    t:login()
    q:setupZones()
    q:setupRequirements()
    q:setupSteps()
    t.world.region = false
    t:setVar("CUTSCENE_STATUS", 0)
    t:setVar("QUEST_ENDGAME", phase[1])
    q.speakToGods:startUp()
    t:expect(q.speakToGods:getActiveStep() == q[phase[2]], "wrong overworld step for stage " .. phase[1])
    q.speakToGods:shutDown()
  end)
end
test("stone guidance starts on the bridge after the last race obstacle", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  t:login()
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  t.world.region = true
  t:setVar("QUEST_ENDGAME", 60)
  q.inPostRace.check = function() return false end
  q.inRaceFinalStretch.check = function() return true end
  q.speakToGods:startUp()
  t:expect(q.speakToGods:getActiveStep() == q.touchStoneOfJas, "stone waited for the finish square")
  t:expect(q.raceFinalStretch.maxX == 3850, "final stretch starts before the last obstacle is passed")
  q.speakToGods:shutDown()
end)
for mask = 0, 7 do
  for active = 0, 1 do
    test("Sliske mechanics respect completed mask " .. mask .. " with activation " .. active, function(t)
      local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
      q:setupZones()
      q:setupRequirements()
      q:setupSteps()
      t:setVar("QUEST_ENDGAME", 95)
      local count = 0
      for i = 1, 3 do
        local done = (mask >> (i - 1)) & 1
        count = count + done
        t:setVar("QUEST_ENDGAME_SLISKE_MECHANIC_" .. i .. "_DONE", done)
      end
      for _, name in ipairs({ "ACTIVATE_PORTAL", "FIGHT_LOCAL_POWER", "FIGHT_ROCKS" }) do
        t:setVar("QUEST_ENDGAME_SLISKE_" .. name, active)
      end
      local expected
      if active == 1 and mask ~= 7 then
        if mask & 2 == 0 then
          expected = q.destroyPowerSource
        elseif mask & 4 == 0 then
          expected = q.enterSliskeRift
        else
          expected = q.climbSliskeRock
        end
      else
        local combat = { q.phase3Fight, q.fightSliskeAfterPowerSource, q.fightSliskeAfterRift, q.fightSliskeAfterRock }
        expected = active == 1 and q.phase3Fight or combat[count + 1]
      end
      q.finalBattleSteps:startUp()
      t:expect(q.finalBattleSteps:getActiveStep() == expected, "completed mechanics blocked the next action")
      q.finalBattleSteps:shutDown()
    end)
  end
end

test("stepping stones rotate, clear on the exit bank, and reset on reentry", function(t)
  t:boot()
  t:login()
  local routes = t.env.require("quests/sliskes-endgame/maze-route-step")
  local region = t.env.require("src/game/regionmap")
  t.env.require("src/steps/detailed")._renderContent = function() end
  t.env.Player.IsAvailable = function() return true end
  local tile
  t.env.Player.GetEntity = function() return { coordGrid = tile } end
  region.isRegion = function() return true end
  local function rotate(x, z, r, edge)
    if r == 1 then return z, edge - x end
    if r == 2 then return edge - x, edge - z end
    if r == 3 then return edge - z, x end
    return x, z
  end
  local count = 0
  for _, file in ipairs({ "maze-one-data", "maze-two-data" }) do
    local data = t.env.require("quests/sliskes-endgame/" .. file)
    for name, room in pairs(data.rooms) do
      if room.template == "T04" then
        count = count + 1
        local step = routes:new({}, "Stones", room, room.route, data)
        local highlights = 0
        step._renderLocs = function(self)
          highlights = highlights + 1
          local expected = room.steppingStone == "N" and t.env.id.Loc.QUEST_ENDGAME_STEPSTONE_NORTH
            or t.env.id.Loc.QUEST_ENDGAME_STEPSTONE_SOUTH
          t:expect(self.locIdMap[expected], name .. " wrong scenery id")
          t:expect(self.coords[1] == self._stoneMarker, name .. " scenery lookup is not restricted to this room")
        end
        local source, rotation = step.mazeSources[1], room.orientation
        local zones = {}
        for x = 0, 8, 8 do
          for z = 0, 8, 8 do
            local dx, dz = rotate(x, z, rotation, 8)
            zones[(1000 + dx) .. ":" .. (2000 + dz)] = { srcLevel = 0, srcX = source.x + x, srcZ = source.z + z }
          end
        end
        region.zoneInfo = function(_, x, z) return zones[x .. ":" .. z] end
        region.epoch = region.epoch + 1
        local function at(x, z)
          local dx, dz = rotate(x, z, rotation, 15)
          tile = { x = 1000 + dx, z = 2000 + dz, level = 0 }
          step:_renderContent({ drawMinimapTile = function() end, drawRoute = function() end })
        end
        local north = room.steppingStone == "N"
        t:expect(north == (room.route[1].z - source.z >= 8), name .. " wrong starting bank")
        at(8, north and 14 or 0)
        local dx, dz = rotate(8, north and 11 or 3, rotation, 15)
        t:expect(step._stoneMarker and step._stoneMarker.x == 1000 + dx and step._stoneMarker.z == 2000 + dz, name .. " wrong marker")
        at(6, 7)
        t:expect(step._stoneMarker ~= nil, name .. " cleared during crossing")
        t:expect(highlights == 2, name .. " did not render scenery during approach and crossing")
        at(9, north and 1 or 13)
        t:expect(step._stoneMarker == nil, name .. " exit bank did not clear marker")
        at(8, north and 3 or 11)
        t:expect(step._stoneMarker == nil, name .. " marker returned after leaving exit tile")
        t:expect(highlights == 2, name .. " continued highlighting scenery after crossing")
        at(6, 7)
        t:expect(step._stoneMarker == nil, name .. " restored marker before returning to starting bank")
        at(8, north and 13 or 1)
        t:expect(
          step._stoneMarker and step._stoneMarker.x == 1000 + dx and step._stoneMarker.z == 2000 + dz,
          name .. " accidental return did not restore original stone"
        )
        t:expect(highlights == 3, name .. " did not rehighlight scenery on starting bank")
        at(8, north and 1 or 13)
        t:expect(step._stoneMarker == nil, name .. " second crossing did not clear marker")
        tile = { x = 3000, z = 4000, level = 0 }
        step:_renderContent({ drawMinimapTile = function() end, drawRoute = function() end })
        at(8, north and 14 or 0)
        t:expect(step._stoneMarker ~= nil, name .. " reentry did not reset marker")
        at(8, north and 1 or 13)
        region.epoch = region.epoch + 1
        at(8, north and 1 or 13)
        t:expect(step._stoneMarker == nil, name .. " reload on exit bank restored marker")
      end
    end
  end
  t:expect(count == 14, "missing stepping stone rooms")
end)

test("maze previews follow travel order and stop at special rooms", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  t:expect(q.m1A02RoomRoute.mazeNext == q.m1A03RoomRoute, "missing forward preview")
  t:expect(q.m1A06RoomRoute.mazeNext == nil, "previewed interaction room")
  t:expect(q.m1B05RoomRoute.mazeNext == nil, "previewed unsolved puzzle")
  t:expect(q.m1D07RoomRoute.mazeNext == q.m1D08RoomRoute.mazePreview, "D07 did not preview the D08 crossing")
  t:expect(q.m1D07RoomRoute.mazeNext.mazeStoneSide == "S", "D08 preview has the wrong starting stone")
  t:expect(q.m1D08RoomRoute.mazePreview.mazeNext == nil, "D08 preview crossed the door into D09")
  t:expect(q.m2F07RoomRoute.mazeNext == q.m2F08RoomRoute.mazePreview, "missing route up to second maze door")
  t:expect(q.m1E10RoomRoute.mazeNext == q.m1E09RoomRoute.mazePreview, "E10 did not preview E09")
  t:expect(q.m1E09RoomRoute.mazePreview.mazeNext == nil, "E09 preview went through the door")
  t:expect(q.m1O16RoomRoute.mazeNext == q.m1P16RoomRoute.mazePreview, "penultimate room did not preview the final room")
  t:expect(q.m1P16RoomRoute.mazePreview.mazeNext == nil, "final-room preview continued through the portal")
  t:expect(q.m2O16RoomRoute.mazeNext == q.m2P16RoomRoute.mazePreview, "second maze penultimate room did not preview the final room")
  t:expect(q.m2P16RoomRoute.mazePreview.mazeNext == nil, "second maze final-room preview continued beyond the steps")
  t:expect(q.m1C05AfterPuzzleRoute.mazeNext == q.m1B05AfterPuzzleRoute, "puzzle exit preview uses outbound route")
  t:expect(q.m1A13AfterPuzzleRoute.mazeNext == q.m1A12AfterPuzzleRoute, "nested puzzle exit has no preview")
  t:expect(q.m1O05AfterPuzzleRoute.mazeNext == q.m1O06AfterPuzzleRoute, "nested mask exit has no preview")
  t:expect(q.m2K12AfterPuzzleRoute.mazeNext == q.m2K11AfterPuzzleRoute, "second maze puzzle exit has no preview")
  t:expect(q.m2C10AfterPuzzleRoute.mazeNext == q.m2C09AfterPuzzleRoute.mazePreview, "puzzle exit did not preview return route up to door")
  t:expect(
    q.m2C09AfterPuzzleRoute.mazePreview.mazeRoute == t.env.require("quests/sliskes-endgame/maze-two-data").rooms.C09.routeAfterPuzzle,
    "door preview used outbound route"
  )
  for _, step in pairs(q) do
    if type(step) == "table" and rawget(step, "mazePreview") then
      t:expect(step.mazePreview.mazeNext == nil, "door preview linked beyond its interaction")
    end
  end
  for _, summary in ipairs({ q.navigateThroughMaze, q.navigateThroughMazeTwo }) do
    for _, step in ipairs(summary:getSubSteps()) do
      local nextStep = step.mazeNext
      if nextStep then
        t:expect(nextStep.mazeRoom.template ~= "T06" and nextStep.mazeRoom.template ~= "T10", "preview enters a special template")
        t:expect(step.mazeRoom.section == nextStep.mazeRoom.section, "preview crosses section")
      end
    end
  end
end)

test("maze previews transform both rooms and persist across the room seam", function(t)
  t:boot()
  t:login()
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local region = t.env.require("src/game/regionmap")
  local detailed = t.env.require("src/steps/detailed")
  local baseRender = detailed._renderContent
  detailed._renderContent = function() end
  local tile
  t.env.Player.IsAvailable = function() return true end
  t.env.Player.GetEntity = function() return { coordGrid = tile } end
  region.isRegion = function() return true end
  local function rotate(x, z, r, edge)
    if r == 1 then return z, edge - x end
    if r == 2 then return edge - x, edge - z end
    if r == 3 then return edge - z, x end
    return x, z
  end
  local count = 0
  for _, summary in ipairs({ q.navigateThroughMaze, q.navigateThroughMazeTwo }) do
    for _, step in ipairs(summary:getSubSteps()) do
      if step.mazeNext then
        count = count + 1
        local following, offset = step.mazeNext, step.mazeNextOffset
        local zones = {}
        local function place(s, ox, oz)
          local source = s.mazeSources[1]
          for x = 0, 8, 8 do
            for z = 0, 8, 8 do
              local dx, dz = rotate(x, z, s.mazeRotation, 8)
              zones[(ox + dx) .. ":" .. (oz + dz)] = { srcLevel = source.level, srcX = source.x + x, srcZ = source.z + z }
            end
          end
        end
        place(step, 1000, 2000)
        place(following, 1000 + offset.x, 2000 + offset.z)
        region.zoneInfo = function(_, x, z) return zones[x .. ":" .. z] end
        region.epoch = region.epoch + 1
        t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", step.mazeGridRoom.x)
        t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", step.mazeGridRoom.z)
        t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", step.mazeRoom.section)
        tile = { x = 1008, z = 2008, level = 0 }
        local sceneryDraws = 0
        step._renderLocs = function(self)
          sceneryDraws = sceneryDraws + 1
          t:expect(self._hideArrow == true, "stone preview has an arrow")
          if self._previewStoneMarker then
            t:expect(self.locIdMap[following.mazeStone.loc], "preview uses the wrong stone loc")
            local matched = false
            for _, coord in ipairs(self.coords) do
              if coord == self._previewStoneMarker then matched = true end
            end
            t:expect(matched, "preview stone lookup is not restricted to its room")
          end
        end
        local draws = 0
        local points, guides
        local endpoints = {}
        local overlay = {
          drawMinimapTile = function(_, key, coord) endpoints[key] = coord end,
          drawRoute = function(_, p, _, g)
            draws = draws + 1
            points, guides = p, g
          end,
        }
        step:_renderContent(overlay)
        if following.mazeStone then
          local stone = following.mazeStone
          local sx, sz = rotate(stone.x, stone.z, following.mazeRotation, 15)
          local marker = step._previewStoneMarker
          t:expect(
            marker and marker.x == 1000 + offset.x + sx and marker.z == 2000 + offset.z + sz,
            "next room stone was not highlighted in advance"
          )
          t:expect(sceneryDraws == 1, "preview stone scenery was not rendered")
        end
        t:expect(draws == 1, "current room route missing")
        t:expect(#points >= #step.mazeRoute + #following.mazeRoute, "next room route missing")
        t:expect(endpoints["maze-room-end"] ~= nil, "current route endpoint missing from minimap")
        t:expect(endpoints["maze-next-room-end"] == points[#points], "next endpoint is not the preview route's final tile")
        local source = following.mazeSources[1]
        local last = following.mazeRoute[#following.mazeRoute]
        local dx, dz = rotate(last.x - source.x, last.z - source.z, following.mazeRotation, 15)
        t:expect(
          points[#points].x == 1000 + offset.x + dx and points[#points].z == 2000 + offset.z + dz,
          "next route has wrong placement or rotation"
        )
        t:expect(#guides >= #step.mazePathGuides + #following.mazePathGuides, "preview lost directional guides")
        local loadedZones = zones
        zones = {}
        place(step, 1000, 2000)
        step:_renderContent(overlay)
        t:expect(#points == #step.mazeRoute, "preview rendered an unloaded next room")
        t:expect(step._previewStoneMarker == nil, "unloaded next room retained a stone highlight")
        zones = loadedZones
        draws = draws - 1
        tile = { x = 1008 + offset.x, z = 2008 + offset.z, level = 0 }
        -- The default step bridges the interval before LASTROOM catches up.
        summary:_renderContent(overlay)
        t:expect(draws == 2, "route disappeared at room seam")
        t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", (step.mazeRoom.section + 1) % 4)
        summary:_renderContent(overlay)
        t:expect(draws == 2, "stale preview crossed a section transition")
        t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", step.mazeRoom.section)
        tile = { x = 3000, z = 4000, level = 0 }
        summary:_renderContent(overlay)
        t:expect(draws == 2, "stale preview rendered outside both rooms")
        tile = { x = 1008 + offset.x, z = 2008 + offset.z, level = 0 }
        region.epoch = region.epoch + 1
        summary:_renderContent(overlay)
        t:expect(draws == 2, "stale preview survived a scene reload")
      end
    end
  end
  t:expect(count > 100, "too few maze routes linked")
  detailed._renderContent = baseRender
end)

test("individual maze solvers respect the puzzle toggle without hiding exit routes", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local settings = t.env.require("src/core/settings")
  local rooms = { q.c05Puzzle, q.a13Puzzle, q.o05Puzzle, q.O12Puzzle, q.m2C10Puzzle, q.m2K12Puzzle }
  for _, room in ipairs(rooms) do
    local wrapper = room.defaultStep
    t:expect(wrapper.solvingStep ~= nil and wrapper.noSolvingStep ~= nil, "puzzle has no optional solver wrapper")
    for _, branch in ipairs(room.branches) do
      branch.req.check = function() return false end
    end
    settings.set("solvePuzzles", false)
    t:expect(room:getActiveStep() == wrapper.noSolvingStep, "disabled solver still exposes a solution")
    settings.set("solvePuzzles", true)
    t:expect(room:getActiveStep() == wrapper.solvingStep:getActiveStep(), "enabled solver did not resume")
    settings.set("solvePuzzles", false)
    for _, branch in ipairs(room.branches) do
      setCheck(branch.req, true)
      t:expect(room:getActiveStep() == branch.step:getActiveStep(), "disabled solver hid a completed puzzle exit")
      setCheck(branch.req, false)
    end
  end
  for _, case in ipairs({
    { q.mazeOneSteps, q.m1C05AfterPuzzleRoute },
    { q.mazeOneSteps, q.m1O12AfterPuzzleRoute },
    { q.mazeTwoSteps, q.m2C10AfterPuzzleRoute },
    { q.mazeTwoSteps, q.m2K12AfterPuzzleRoute },
    { q.mazeOneSteps, q.m1A02RoomRoute },
  }) do
    for _, branch in ipairs(case[1].branches) do
      local selected = branch.step == case[2]
      branch.req.check = function() return selected end
    end
    t:expect(case[1]:getActiveStep() == case[2], "puzzle toggle hid navigation or an exit route")
  end
end)

test("stone previews include the onward room even when entry tiles are skipped", function(t)
  t:boot()
  t:login()
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local region = t.env.require("src/game/regionmap")
  t.env.require("src/steps/detailed")._renderContent = function() end
  local tile = { x = 1008, z = 2008, level = 0 }
  t.env.Player.IsAvailable = function() return true end
  t.env.Player.GetEntity = function() return { coordGrid = tile } end
  region.isRegion = function() return true end
  local function rotate(x, z, r, edge)
    if r == 1 then return z, edge - x end
    if r == 2 then return edge - x, edge - z end
    if r == 3 then return edge - z, x end
    return x, z
  end
  local tested = 0
  for _, summary in ipairs({ q.navigateThroughMaze, q.navigateThroughMazeTwo }) do
    for _, current in ipairs(summary:getSubSteps()) do
      local stone = current.mazeNext
      if stone and stone.mazeRoom.template == "T04" and stone.mazeNext then
        tested = tested + 1
        local onward = stone.mazeNext
        local sx, sz = 1000 + current.mazeNextOffset.x, 2000 + current.mazeNextOffset.z
        local ox, oz = sx + stone.mazeNextOffset.x, sz + stone.mazeNextOffset.z
        local zones = {}
        local function place(step, x, z)
          local source = step.mazeSources[1]
          for dx = 0, 8, 8 do
            for dz = 0, 8, 8 do
              local rx, rz = rotate(dx, dz, step.mazeRotation, 8)
              zones[(x + rx) .. ":" .. (z + rz)] = { srcLevel = source.level, srcX = source.x + dx, srcZ = source.z + dz }
            end
          end
        end
        place(current, 1000, 2000)
        place(stone, sx, sz)
        place(onward, ox, oz)
        region.zoneInfo = function(_, x, z) return zones[x .. ":" .. z] end
        region.epoch = region.epoch + 1
        t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_X", current.mazeGridRoom.x)
        t:setVar("QUEST_ENDGAME_LABYRINTH_LASTROOM_Y", current.mazeGridRoom.z)
        t:setVar("QUEST_ENDGAME_LABYRINTH_STAGE_SECTION", current.mazeRoom.section)
        current._renderLocs = function() end
        local draws = 0
        local points, endpoint
        local overlay = {
          drawRoute = function(_, p)
            draws = draws + 1
            points = p
          end,
          drawMinimapTile = function(_, key, coord)
            if key == "maze-after-stones-end" then endpoint = coord end
          end,
        }
        tile = { x = 1008, z = 2008, level = 0 }
        current:_renderContent(overlay)
        t:expect(endpoint == points[#points], "missing onward room endpoint")
        t:expect(#points >= #current.mazeRoute + #stone.mazeRoute + #onward.mazeRoute, "missing route beyond stones")
        -- Jump directly to the far bank, without changing LASTROOM.
        local dx, dz = rotate(8, stone.mazeStoneSide == "N" and 1 or 13, stone.mazeRotation, 15)
        tile = { x = sx + dx, z = sz + dz, level = 0 }
        summary:_renderContent(overlay)
        t:expect(draws == 2 and endpoint == points[#points], "far-bank landing lost onward route")
        tile = { x = ox + 8, z = oz + 8, level = 0 }
        summary:_renderContent(overlay)
        t:expect(draws == 3, "skipping the entrance trigger lost onward route")
        local savedNext = stone.mazeNext
        stone.mazeNext = nil
        endpoint = nil
        tile = { x = 1008, z = 2008, level = 0 }
        current:_renderContent(overlay)
        t:expect(endpoint == nil, "preview ignored a special-room boundary")
        stone.mazeNext = savedNext
      end
    end
  end
  t:expect(tested >= 8, "too few stone crossings tested")
end)

test("maze preview setup does not opt ordinary routes into minimap endpoints", function(t)
  local q = t:quest("quests/sliskes-endgame/sliskes-endgame")
  q:setupZones()
  q:setupRequirements()
  q:setupSteps()
  local coords = t.env.require("src/coords")
  q.reenterMaze:addRoute(coords.worldPoint(3333, 2878, 0), coords.worldPoint(3333, 2889, 0))
  t.env.require("quests/sliskes-endgame/maze-route-step").linkPreviews(q.navigateThroughMaze)
  t:expect(not q.reenterMaze._routeEndsOnMinimap, "adding a route to Relomia implicitly enabled its endpoint")
  t:expect(q.m1E09RoomRoute._routeEndsOnMinimap == true, "door route lost its explicit endpoint marker")
  t:expect(q.m1P16RoomRoute._routeEndsOnMinimap == true, "exit route lost its explicit endpoint marker")
  q.reenterMaze:showRouteEndsOnMinimap()
  t:expect(q.reenterMaze._routeEndsOnMinimap == true, "explicit opt-in did not enable endpoint")
end)
