local test = require("tests/harness")

-- around the starting tile
---@param t TestContext
local function studyZone(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local ZoneRequirement = t.env.require("src/requirements/zone")
  local study = Coords.Zone:new(Coords.worldPoint(3228, 3228, 0), Coords.worldPoint(3236, 3236, 0))
  return ZoneRequirement:new(study), ZoneRequirement:new(study, true)
end

-- an instance not mapped yet
---@param t TestContext
local function enterUnmappedInstance(t)
  t.world.region = true
  rawset(t.env.World, "GetRegionSourceForCoordGrid", function() return nil end)
  t.player.coord = t.env.CoordGrid.new(0, 100, 100, 32, 32)
end

test("an instance still loading keeps the zone's last answer", function(t)
  local inStudy, notInStudy = studyZone(t)
  t:expect(inStudy:_check(), "the player starts inside the study")

  enterUnmappedInstance(t)
  t:expect(inStudy:_check(), "the study read empty while the instance loaded")
  t:expect(not notInStudy:_check(), "the inverse flipped while the instance loaded")
end)

test("with no answer yet, an unplaced player is outside", function(t)
  local inStudy = studyZone(t)
  enterUnmappedInstance(t)
  t:expect(not inStudy:_check(), "a zone never checked read as inside")
end)

test("a zone drawn in instance tiles still matches before the map is placed", function(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local ZoneRequirement = t.env.require("src/requirements/zone")
  local raw = ZoneRequirement:new(Coords.Zone:new(Coords.worldPoint(6428, 6428, 0), Coords.worldPoint(6436, 6436, 0)))
  enterUnmappedInstance(t)
  t:expect(raw:_check(), "a zone in instance tiles lost its match")
end)

test:run()
