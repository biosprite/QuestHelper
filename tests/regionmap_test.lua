local test = require("tests/harness")

test("an empty square in an instance has no source", function(t)
  t:boot()
  t:login()
  t.world.region = true
  -- live answer for an empty square
  rawset(t.env.World, "GetRegionSourceForCoordGrid", function() return { level = -1, x = 0, z = 0 } end)
  rawset(t.env.World, "GetMapSquareBounds", function() return { x = 49, y = 49, width = 3, height = 3 } end)
  local RegionMap = t.env.require("src/game/regionmap")
  RegionMap.invalidate()
  t:expect(RegionMap.toSource(t.player.coord) == nil, "a level -1 answer was taken as a copy")
end)

test:run()
