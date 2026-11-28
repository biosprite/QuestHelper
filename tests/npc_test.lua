local test = require("tests/harness")

local NPC_ID = 1234

-- zone round source tile 32,34
---@param t TestContext
local function zoneRequirement(t)
  t:boot()
  t:login()
  local Coords = t.env.require("src/coords")
  local NpcRequirement = t.env.require("src/requirements/npc")
  local zone = Coords.Zone:new(Coords.worldPoint(28, 30, 0), Coords.worldPoint(36, 38, 0))
  return NpcRequirement:new("The npc", NPC_ID, zone), Coords
end

-- npc and player on one tile
---@param t TestContext
---@param coord CoordGrid
local function npcAt(t, coord)
  t.player.coord = coord
  rawset(t.env.NPCList, "ByParentConfigID", function(id) return id == NPC_ID and { { coordGrid = coord } } or {} end)
end

-- instance tile 6432,6434 maps back to 32,34
---@param t TestContext
local function npcInInstance(t)
  t.world.region = true
  npcAt(t, t.env.CoordGrid.new(0, 100, 100, 32, 34))
end

test("an npc in an instance matches a zone in source tiles", function(t)
  local npc = zoneRequirement(t)
  npcInInstance(t)
  t:expect(npc:_check(), "the npc in the instance missed the zone")
end)

test("an npc in an instance still loading doesn't count", function(t)
  local npc = zoneRequirement(t)
  npcInInstance(t)
  rawset(t.env.World, "GetRegionSourceForCoordGrid", function() return nil end)
  t:expect(not npc:_check(), "an unmapped npc counted as inside")
end)

test("outside an instance the npc's own tile is checked", function(t)
  local npc, Coords = zoneRequirement(t)
  npcAt(t, Coords.worldPoint(32, 34, 0))
  t:expect(npc:_check(), "the npc on its own tile missed the zone")

  npcAt(t, Coords.worldPoint(6432, 6434, 0))
  t:expect(not npc:_check(), "an npc far outside matched the zone")
end)

test:run()
