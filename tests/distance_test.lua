local test = require("tests/harness")

-- start tile, far tile
---@param t TestContext
local function points(t)
  t:boot()
  t:login()
  local wp = t.env.require("src/coords").worldPoint
  return t.env.require("src/requirements/distance"), wp(3232, 3232, 0), wp(3300, 3300, 0)
end

-- the player is read once a tick
---@param t TestContext
local function nextTick(t) t.env.require("src/requirements/requirement").beginTick() end

-- an instance not mapped yet
---@param t TestContext
local function enterUnmappedInstance(t)
  nextTick(t)
  t.world.region = true
  rawset(t.env.World, "GetRegionSourceForCoordGrid", function() return nil end)
  t.player.coord = t.env.CoordGrid.new(0, 100, 100, 32, 32)
end

test("an instance still loading keeps a reach check's answer", function(t)
  local Distance, here = points(t)
  local near = Distance:new("Near", here, 10)
  t:expect(near:_check(), "the player starts in reach")

  enterUnmappedInstance(t)
  t:expect(near:_check(), "reach was lost while the instance loaded")
end)

test("an instance still loading keeps a met comparison", function(t)
  local Distance, here, far = points(t)
  local nearer = Distance:nearer("Nearer", here, far)
  t:expect(nearer:_check(), "the player starts nearer here")

  enterUnmappedInstance(t)
  t:expect(nearer:_check(), "the comparison flipped off while the instance loaded")
end)

test("an instance still loading keeps an unmet comparison", function(t)
  local Distance, here, far = points(t)
  local nearer = Distance:nearer("Nearer", far, here)
  t:expect(not nearer:_check(), "the player starts further from the first point")

  enterUnmappedInstance(t)
  t:expect(not nearer:_check(), "the raw instance tile answered the comparison")
end)

test("with no answer yet, an unplaced player is not in reach", function(t)
  local Distance, here = points(t)
  local near = Distance:new("Near", here, 10)
  enterUnmappedInstance(t)
  t:expect(not near:_check(), "a check never run read as met")
end)

test("a point in instance tiles still matches before the map is placed", function(t)
  local Distance = points(t)
  local raw = Distance:new("Near", t.env.require("src/coords").worldPoint(6432, 6432, 0), 10)
  enterUnmappedInstance(t)
  t:expect(raw:_check(), "a point in instance tiles lost its match")
end)

test("a placed player always gets a fresh answer", function(t)
  local Distance, here, far = points(t)
  local near = Distance:new("Near", here, 10)
  t:expect(near:_check(), "the player starts in reach")

  t.player.coord = far
  nextTick(t)
  t:expect(not near:_check(), "still in reach after walking away")
end)

test:run()
