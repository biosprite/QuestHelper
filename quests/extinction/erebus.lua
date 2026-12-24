local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

--bit = the object's bit in QUEST_EGW_FINALE_EREBUS_MOTE_COLLECTION_VAR
local npc = {
  mote5 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_5, loc = wp(1424, 533, 1), bit = 4 },
  mote6 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_6, loc = wp(1429, 535, 1), bit = 5 },
  skittishMote1 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_1_FLEETING, loc = wp(1444, 541, 2), bit = 0 },
  skittishMote2 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_2_FLEETING, loc = wp(1427, 523, 2), bit = 1 },
  mote13 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_13, loc = wp(1428, 519, 2), bit = 12 },
  mote7 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_7, loc = wp(1425, 570, 1), bit = 6 },
  skittishMote3 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_3_FLEETING, loc = wp(1431, 580, 1), bit = 2 },
  skittishMote4 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_4_FLEETING, loc = wp(1459, 578, 1), bit = 3 },
  mote14 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_14, loc = wp(1466, 576, 1), bit = 13 },
  mote8 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_8, loc = wp(1460, 568, 1), bit = 7 },
  mote15 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_15, loc = wp(1414, 543, 1), bit = 14 },
  mote9 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_9, loc = wp(1461, 551, 1), bit = 8 },
  mote10 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_10, loc = wp(1466, 528, 1), bit = 9 },
  mote17 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_17, loc = wp(1483, 536, 1), bit = 16 },
  mote18 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_18, loc = wp(1413, 574, 2), bit = 17 },
  mote16 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_16, loc = wp(1417, 580, 2), bit = 15 },
  mote11 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_11, loc = wp(1414, 553, 2), bit = 10 },
  mote19 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_19, loc = wp(1413, 550, 2), bit = 18 },
  mote12 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_MOTE_12, loc = wp(1416, 551, 2), bit = 11 },
  telekineticRemnant = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_SOUL_BOULDER },
  abyssalRemnant = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_SOUL_RIFT, loc = wp(1426, 550, 1) },
  uncoveredRemnant = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_SOUL_RIFT, loc = wp(1444, 581, 1) },
  boulder1 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_1_DISABLED, loc = wp(1426, 539, 1) },
  boulder1Lifted = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_1_ACTIVE, loc = wp(1424, 543, 1) },
  boulder2 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_2_DISABLED, loc = wp(1436, 576, 1) },
  boulder2Lifted = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_2_ACTIVE, loc = wp(1443, 574, 1) },
  boulder3 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_3_DISABLED, loc = wp(1444, 581, 1) },
  boulder3Lifted = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_3_ACTIVE, loc = wp(1454, 575, 1) },
  boulder4 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_4_DISABLED, loc = wp(1469, 572, 1) },
  boulder4Lifted = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_4_ACTIVE, loc = wp(1456, 571, 1) },
  boulder5 = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_5_DISABLED, loc = wp(1470, 519, 1) },
  boulder5Lifted = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_BOULDER_5_ACTIVE, loc = wp(1474, 522, 1) },
  font = { id = id.NPC.QUEST_EGW_FINALE_EREBUS_DIV_FOUNTAIN, loc = wp(1415, 551, 2) },
}

local loc = {
  rockStartWest = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_MINING_ROCK_SMALL_3, loc = wp(1420, 521, 1), bit = 21 },
  rockStartEast = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_MINING_ROCK_SMALL_2, loc = wp(1430, 529, 1), bit = 20 },
  rockBehindBoulder = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_MINING_ROCK_SMALL_1, loc = wp(1424, 549, 1), bit = 19 },
  rockByLodestone = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_MINING_ROCK_LARGE_2, loc = wp(1464, 576, 1), bit = 24 },
  rockOnRelicIsland = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_MINING_ROCK_SMALL_4, loc = wp(1459, 550, 1), bit = 22 },
  rockOnFarIsland = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_MINING_ROCK_LARGE_1, loc = wp(1413, 578, 2), bit = 23 },
  eastRift = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_0A_ACTIVE, loc = wp(1430, 537, 1) },
  eastRiftBack = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_0B_ACTIVE, loc = wp(1445, 535, 2) },
  southRift = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_4A_DISABLED, loc = wp(1427, 529, 1) },
  southRiftOpen = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_4A_ACTIVE, loc = wp(1427, 529, 1) },
  southRiftBack = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_4B_ACTIVE, loc = wp(1430, 523, 2) },
  westRift = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_1A_DISABLED, loc = wp(1415, 528, 1) },
  westRiftOpen = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_1A_ACTIVE, loc = wp(1415, 528, 1) },
  westRiftBack = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_1B_ACTIVE, loc = wp(1423, 574, 1) },
  lodestoneRift = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_2A_DISABLED, loc = wp(1462, 584, 1) },
  lodestoneRiftOpen = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_2A_ACTIVE, loc = wp(1462, 584, 1) },
  lodestoneRiftBack = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_2B_ACTIVE, loc = wp(1414, 544, 1) },
  boilingRiftRift = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_5A_DISABLED, loc = wp(1470, 517, 1) },
  boilingRiftRiftOpen = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_5A_ACTIVE, loc = wp(1470, 517, 1) },
  geyserRift = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_3A_DISABLED, loc = wp(1492, 527, 2) },
  geyserRiftOpen = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT_3A_ACTIVE, loc = wp(1492, 527, 2) },
  lodestone = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_TRI_TELEPORT, loc = wp(1454, 572, 1) },
  firstBridge = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_SLIPSTREAM, loc = wp(1463, 547, 1) },
  secondBridge = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_SLIPSTREAM, loc = wp(1415, 568, 2) },
  boilingRift = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_FISSURE_DISABLED, loc = wp(1479, 525, 1) },
  soulGeyser = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_FISSURE_ACTIVE, loc = wp(1479, 525, 1) },
  idol = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_BEACON, loc = wp(1506, 588, 1) },
  circles = { loc = { wp(1452, 571, 1), wp(1454, 575, 1), wp(1456, 571, 1) } },
}

--detemines where we are on the long goal
local function caught(...)
  local bits = {}
  for _, object in ipairs({ ... }) do
    bits[#bits + 1] = VarRequirement:new("QUEST_EGW_FINALE_EREBUS_MOTE_COLLECTION_VAR", 1 << object.bit, "&")
  end
  return #bits == 1 and bits[1] or Logic.AND(bits)
end

local Erebus = {}

function Erebus.setup(self, atCradle, enterErebus)
  self.erebus = Zone:new(wp(1408, 512, 1), wp(1599, 638, 1))
  self.eastIsland = Zone:new(wp(1436, 530, 2), wp(1449, 545, 2))
  self.southIsland = Zone:new(wp(1423, 515, 2), wp(1434, 527, 2))
  self.westOfLodestone = Zone:new(wp(1420, 566, 1), wp(1436, 587, 1))
  self.aroundLodestone = Zone:new(wp(1437, 546, 1), wp(1482, 595, 1))
  self.lodestoneRiftIsland = Zone:new(wp(1411, 538, 1), wp(1417, 545, 1))
  self.relicIsland = Zone:new(wp(1456, 545, 1), wp(1471, 555, 1))
  self.boilingRiftIsland = Zone:new(wp(1457, 514, 1), wp(1498, 544, 1))
  self.farIsland = Zone:new(wp(1409, 566, 2), wp(1428, 588, 2))
  self.fontIsland = Zone:new(wp(1409, 546, 2), wp(1421, 558, 2))
  self.geyserIsland = Zone:new(wp(1481, 518, 2), wp(1498, 533, 2))
  self.idolIsland = Zone:new(wp(1495, 576, 1), wp(1520, 600, 1))
  self.boulder1Start = Zone:new(npc.boulder1.loc, npc.boulder1.loc)
  self.boulder5Start = Zone:new(npc.boulder5.loc, npc.boulder5.loc)
  self.lodestoneCircles = Zone:new(wp(1452, 571, 1), wp(1456, 575, 1))
  self.lodestoneSide = Zone:new(wp(1420, 566, 1), wp(1482, 595, 1))

  self.inErebus = ZoneRequirement:new({
    self.erebus,
    self.eastIsland,
    self.southIsland,
    self.farIsland,
    self.fontIsland,
    self.geyserIsland,
  })
  self.onEastIsland = ZoneRequirement:new(self.eastIsland)
  self.onSouthIsland = ZoneRequirement:new(self.southIsland)
  self.byLodestone = ZoneRequirement:new({ self.westOfLodestone, self.aroundLodestone })
  self.onLodestoneRiftIsland = ZoneRequirement:new(self.lodestoneRiftIsland)
  self.onRelicIsland = ZoneRequirement:new(self.relicIsland)
  self.onBoilingRiftIsland = ZoneRequirement:new(self.boilingRiftIsland)
  self.onFarIsland = ZoneRequirement:new(self.farIsland)
  self.onFontIsland = ZoneRequirement:new(self.fontIsland)
  self.onGeyserIsland = ZoneRequirement:new(self.geyserIsland)
  self.onIdolIsland = ZoneRequirement:new(self.idolIsland)

  self.startAreaAttuned = caught(loc.rockStartWest, loc.rockStartEast, npc.mote5, npc.mote6)
  self.rockStartWestMined = caught(loc.rockStartWest)
  self.rockStartEastMined = caught(loc.rockStartEast)
  self.eastIslandAttuned = caught(npc.skittishMote1)
  self.rockBehindBoulderMined = caught(loc.rockBehindBoulder)
  self.southIslandAttuned = caught(npc.skittishMote2, npc.mote13)
  self.westOfLodestoneAttuned = caught(npc.mote7, npc.skittishMote3)
  self.rockByLodestoneMined = caught(loc.rockByLodestone)
  self.aroundLodestoneAttuned = caught(loc.rockByLodestone, npc.skittishMote4, npc.mote14, npc.mote8)
  self.mote15Caught = caught(npc.mote15)
  self.rockOnRelicIslandMined = caught(loc.rockOnRelicIsland)
  self.mote9Caught = caught(npc.mote9)
  self.mote5Caught = caught(npc.mote5)
  self.skittishMote2Caught = caught(npc.skittishMote2)
  self.mote7Caught = caught(npc.mote7)
  self.skittishMote4Caught = caught(npc.skittishMote4)
  self.mote14Caught = caught(npc.mote14)
  self.mote10Caught = caught(npc.mote10)
  self.mote16Caught = caught(npc.mote16)
  self.mote11Caught = caught(npc.mote11)
  self.mote19Caught = caught(npc.mote19)
  self.boilingRiftIslandAttuned = caught(npc.mote10, npc.mote17)
  self.rockOnFarIslandMined = caught(loc.rockOnFarIsland)
  self.farIslandAttuned = caught(loc.rockOnFarIsland, npc.mote18, npc.mote16)
  self.fontIslandAttuned = caught(npc.mote11, npc.mote19, npc.mote12)
  self.firstVisitDone = Logic.AND(self.startAreaAttuned, self.eastIslandAttuned, self.rockBehindBoulderMined, self.southIslandAttuned)
  self.secondVisitDone = Logic.AND(self.westOfLodestoneAttuned, self.aroundLodestoneAttuned)
  self.memoryGiven = VarRequirement:new("QUEST_EGW_FINALE_EREBUS_PROGRESS", 9, ">=")

  self.animica = ItemRequirement:new("Shadow animica", id.Obj.QUEST_EGW_FINALE_SHADOW_ANIMICA):setHighlightInInventory()
  self.enduringRemnant = ItemRequirement:new("Enduring soul remnant", id.Obj.QUEST_EGW_FINALE_SOUL_BOULDER)
  self.abyssalRemnant = ItemRequirement:new("Abyssal soul remnant", id.Obj.QUEST_EGW_FINALE_SOUL_RIFT)
  self.relic = ItemRequirement:new("Relic of the titans", id.Obj.QUEST_EGW_FINALE_TRI_LODESTONE)
  self.memory = ItemRequirement:new("Unimaginable memory", id.Obj.QUEST_EGW_FINALE_LOST_MEMORIES)
  self.fontStillNeeded = Logic.NOR(self.memory, self.memoryGiven)
  --there's a few ticks inbetween the memory going in and the geyser activating and since the whole helper relies on quick instant action, I can't have it flicker.
  self.memoryAtRift = Logic.ONCEAND(self.onBoilingRiftIsland, self.memory)

  self.boulder1Lifted = NpcRequirement:new("Boulder levitating", npc.boulder1Lifted.id)
  self.boulder1NotMoved = NpcRequirement:new("Boulder still in the way", npc.boulder1Lifted.id, self.boulder1Start)
  self.boulder2Lifted = NpcRequirement:new("Boulder levitating", npc.boulder2Lifted.id, self.lodestoneSide)
  self.boulder2NotMoved = NpcRequirement:new("Boulder still in the way", npc.boulder2Lifted.id, self.westOfLodestone)
  self.boulder2OnCircle = NpcRequirement:new("Boulder on a circle", npc.boulder2Lifted.id, self.lodestoneCircles)
  self.boulder2BoundForCircle = Logic.ONCEAND(self.secondVisitDone, self.boulder2NotMoved)
  self.boulder3Lifted = NpcRequirement:new("Boulder levitating", npc.boulder3Lifted.id, self.lodestoneSide)
  self.boulder3OnCircle = NpcRequirement:new("Boulder on a circle", npc.boulder3Lifted.id, self.lodestoneCircles)
  self.boulder4Lifted = NpcRequirement:new("Boulder levitating", npc.boulder4Lifted.id, self.lodestoneSide)
  self.boulder4OnCircle = NpcRequirement:new("Boulder on a circle", npc.boulder4Lifted.id, self.lodestoneCircles)
  self.boulder5Lifted = NpcRequirement:new("Boulder levitating", npc.boulder5Lifted.id)
  self.boulder5NotMoved = NpcRequirement:new("Boulder still in the way", npc.boulder5Lifted.id, self.boulder5Start)
  self.southRiftOpen = LocRequirement:new("South rift open", loc.southRiftOpen.id):addCoords(loc.southRiftOpen.loc)
  self.westRiftOpen = LocRequirement:new("West rift open", loc.westRiftOpen.id):addCoords(loc.westRiftOpen.loc)
  self.lodestoneRiftOpen = LocRequirement:new("Rift open", loc.lodestoneRiftOpen.id):addCoords(loc.lodestoneRiftOpen.loc)
  self.boilingRiftRiftOpen = LocRequirement:new("Rift open", loc.boilingRiftRiftOpen.id):addCoords(loc.boilingRiftRiftOpen.loc)
  self.geyserRiftOpen = LocRequirement:new("Rift open", loc.geyserRiftOpen.id):addCoords(loc.geyserRiftOpen.loc)

  --checks if we need a 'setup' run for the 3 stones rush, it's basically impossible otherwise
  self.freshRun = Logic.ONCEAND(atCradle, self.abyssalRemnant)

  self.crushAnimica = DetailedStep:new(self, "Crush the shadow animica.", nil, self.animica)
  self.leaveErebus = WidgetStep:new(
    self,
    "Leave Erebus with the extra action button, then come back in on a full timer.",
    { id.Component.TOPLEVEL_V2_EXTRA_ACTION_BUTTON__CLICK_LAYER }
  )
  self.leaveForRemnant = WidgetStep:new(
    self,
    "Leave Erebus with the extra action button and come back in for another soul remnant.",
    { id.Component.TOPLEVEL_V2_EXTRA_ACTION_BUTTON__CLICK_LAYER }
  )
  self.catchTelekineticRemnant = NpcStep:new(self, "Capture a telekinetic soul remnant.", npc.telekineticRemnant.id)
  self.catchAbyssalRemnant =
    NpcStep:new(self, "Capture the abyssal soul remnant north of the boulder.", npc.abyssalRemnant.id, npc.abyssalRemnant.loc)
  local freshRun = self.freshRun
  function self.catchAbyssalRemnant:startUp()
    freshRun:reset()
    NpcStep.startUp(self)
  end
  self.catchUncoveredRemnant = NpcStep:new(
    self,
    "Capture the abyssal soul remnant south-west of the timeworn lodestone.",
    npc.uncoveredRemnant.id,
    npc.uncoveredRemnant.loc
  )

  self.mineRockStartWest = LocStep:new(self, "Mine the shadow animica rock.", loc.rockStartWest.id, loc.rockStartWest.loc)
  self.mineRockStartEast = LocStep:new(self, "Mine the shadow animica rock.", loc.rockStartEast.id, loc.rockStartEast.loc)
  self.catchMote5 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote5.id }, npc.mote5.loc)
  self.catchMote6 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote6.id }, npc.mote6.loc)
  self.enterEastRift = LocStep:new(self, "Enter the rift in the east.", loc.eastRift.id, loc.eastRift.loc)
  self.catchEastIslandMote = NpcStep:new(self, "Capture the skittish mote of shadow anima.", { npc.skittishMote1.id })
  self.leaveEastIsland = LocStep:new(self, "Go back through the rift.", loc.eastRiftBack.id, loc.eastRiftBack.loc)
  self.levitateBoulder1 =
    NpcStep:new(self, "Levitate the boulder north of the entrance.", npc.boulder1.id, npc.boulder1.loc, self.enduringRemnant)
  self.moveBoulder1 = DetailedStep:new(self, "Move the boulder north, out of the way.", npc.boulder1Lifted.loc)
    :addTiles({ npc.boulder1Lifted.loc })
  self.mineRockBehindBoulder =
    LocStep:new(self, "Mine the shadow animica rock north of the boulder.", loc.rockBehindBoulder.id, loc.rockBehindBoulder.loc)
  self.openSouthRift = LocStep:new(self, "Open the inactive rift in the south.", loc.southRift.id, loc.southRift.loc, self.abyssalRemnant)
  self.enterSouthRift = LocStep:new(self, "Enter the rift in the south.", loc.southRiftOpen.id, loc.southRiftOpen.loc)
  self.catchSkittishMote2 = NpcStep:new(self, "Capture the skittish mote of shadow anima.", { npc.skittishMote2.id }, npc.skittishMote2.loc)
  self.catchMote13 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote13.id }, npc.mote13.loc)
  self.leaveSouthIsland = LocStep:new(self, "Go back through the rift.", loc.southRiftBack.id, loc.southRiftBack.loc)

  self.openWestRift = LocStep:new(self, "Open the inactive rift in the west.", loc.westRift.id, loc.westRift.loc, self.abyssalRemnant)
  self.enterWestRift = LocStep:new(self, "Enter the rift in the west.", loc.westRiftOpen.id, loc.westRiftOpen.loc)
  self.returnToStart =
    LocStep:new(self, "Go back through the rift and capture a telekinetic soul remnant.", loc.westRiftBack.id, loc.westRiftBack.loc)
  self.catchMote7 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote7.id }, npc.mote7.loc)
  self.catchSkittishMote3 = NpcStep:new(self, "Capture the skittish mote of shadow anima.", { npc.skittishMote3.id }, npc.skittishMote3.loc)
  self.levitateBoulder2 =
    NpcStep:new(self, "Levitate the boulder blocking the way east.", npc.boulder2.id, npc.boulder2.loc, self.enduringRemnant)
  self.moveBoulder2 = DetailedStep:new(self, "Move the boulder east, out of the way.", npc.boulder2Lifted.loc)
    :addTiles({ npc.boulder2Lifted.loc })
  self.mineRockByLodestone =
    LocStep:new(self, "Mine the shadow animica rock east of the boulder.", loc.rockByLodestone.id, loc.rockByLodestone.loc)
  self.catchSkittishMote4 = NpcStep:new(self, "Capture the skittish mote of shadow anima.", { npc.skittishMote4.id }, npc.skittishMote4.loc)
  self.catchMote14 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote14.id }, npc.mote14.loc)
  self.catchMote8 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote8.id }, npc.mote8.loc)

  self.levitateBoulder3 =
    NpcStep:new(self, "Levitate the boulder south-west of the timeworn lodestone.", npc.boulder3.id, npc.boulder3.loc, self.enduringRemnant)
  self.levitateBoulder4 =
    NpcStep:new(self, "Levitate the boulder east of the timeworn lodestone.", npc.boulder4.id, npc.boulder4.loc, self.enduringRemnant)
  self.moveBoulderToCircle = DetailedStep:new(self, "Move the boulder onto a free circle of the timeworn lodestone.", loc.lodestone.loc)
    :addTiles(loc.circles.loc)
  self.openLodestoneRift = LocStep:new(
    self,
    "Open the inactive rift south-east of the timeworn lodestone.",
    loc.lodestoneRift.id,
    loc.lodestoneRift.loc,
    self.abyssalRemnant
  )
  self.enterLodestoneRift =
    LocStep:new(self, "Enter the rift south-east of the timeworn lodestone.", loc.lodestoneRiftOpen.id, loc.lodestoneRiftOpen.loc)
  self.catchMote15 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote15.id })
  self.leaveLodestoneRiftIsland = LocStep:new(self, "Go back through the rift.", loc.lodestoneRiftBack.id, loc.lodestoneRiftBack.loc)
  self.useLodestone = LocStep:new(self, "Step onto the timeworn lodestone.", loc.lodestone.id, loc.lodestone.loc)
    :addCoords({ loc.lodestone.loc })

  self.mineRockOnRelicIsland = LocStep:new(self, "Mine the shadow animica rock.", loc.rockOnRelicIsland.id, loc.rockOnRelicIsland.loc)
  self.catchMote9 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote9.id })
  self.crossFirstBridge = LocStep:new(self, "Cross the dark anima bridge.", loc.firstBridge.id, loc.firstBridge.loc)
    :addCoords(loc.firstBridge.loc)
  self.catchMote10 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote10.id }, npc.mote10.loc)
  self.catchMote17 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote17.id }, npc.mote17.loc)
  self.levitateBoulder5 =
    NpcStep:new(self, "Levitate the boulder next to the Boiling Rift.", npc.boulder5.id, npc.boulder5.loc, self.enduringRemnant)
  self.moveBoulder5 = DetailedStep:new(self, "Move the boulder away from the inactive rift.", npc.boulder5Lifted.loc)
    :addTiles({ npc.boulder5Lifted.loc })
  self.openBoilingRiftRift =
    LocStep:new(self, "Open the inactive rift behind the boulder.", loc.boilingRiftRift.id, loc.boilingRiftRift.loc, self.abyssalRemnant)
  self.enterBoilingRiftRift =
    LocStep:new(self, "Enter the rift behind the boulder.", loc.boilingRiftRiftOpen.id, loc.boilingRiftRiftOpen.loc)
  self.mineRockOnFarIsland = LocStep:new(self, "Mine the shadow animica rock.", loc.rockOnFarIsland.id, loc.rockOnFarIsland.loc)
  self.catchMote16 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote16.id }, npc.mote16.loc)
  self.catchMote18 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote18.id }, npc.mote18.loc)
  self.crossSecondBridge = LocStep:new(self, "Cross the dark anima bridge.", loc.secondBridge.id, loc.secondBridge.loc)
    :addCoords(loc.secondBridge.loc)
  self.catchMote11 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote11.id }, npc.mote11.loc)
  self.catchMote19 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote19.id }, npc.mote19.loc)
  self.catchMote12 = NpcStep:new(self, "Capture the mote of shadow anima.", { npc.mote12.id }, npc.mote12.loc)
  self.harvestFont = NpcStep:new(self, "Harvest the font of unimaginable memories.", npc.font.id, npc.font.loc)
  self.giveMemory =
    LocStep:new(self, "Give the unimaginable memory to the Boiling Rift.", loc.boilingRift.id, loc.boilingRift.loc, self.memory)
  self.useSoulGeyser = LocStep:new(self, "Activate the soul geyser.", loc.soulGeyser.id, loc.soulGeyser.loc)
  self.openGeyserRift = LocStep:new(self, "Open the inactive rift.", loc.geyserRift.id, loc.geyserRift.loc, self.abyssalRemnant)
  self.enterGeyserRift = LocStep:new(self, "Enter the rift.", loc.geyserRiftOpen.id, loc.geyserRiftOpen.loc)
  self.activateIdol = LocStep:new(
    self,
    "Activate the Idol of the Leviathan.<br>There is a short break in the dialog, don't click away.",
    loc.idol.id,
    loc.idol.loc
  )

  local boulder1Moved = Logic.AND(self.boulder1Lifted, Logic.NOT(self.boulder1NotMoved))
  local boulder2Moved = Logic.AND(self.boulder2Lifted, Logic.NOT(self.boulder2NotMoved))
  local boulder5Moved = Logic.AND(self.boulder5Lifted, Logic.NOT(self.boulder5NotMoved))

  self.firstVisit = ConditionalStep
    :new(self, self.catchTelekineticRemnant, "First visit: attune to the entrance area and the first two islands.")
    :addStep(Logic.AND(self.onSouthIsland, Logic.NOT(self.skittishMote2Caught)), self.catchSkittishMote2)
    :addStep(Logic.AND(self.onSouthIsland, Logic.NOT(self.southIslandAttuned)), self.catchMote13)
    :addStep(self.onSouthIsland, self.leaveSouthIsland)
    :addStep(Logic.AND(self.onEastIsland, Logic.NOT(self.eastIslandAttuned)), self.catchEastIslandMote)
    :addStep(Logic.AND(self.onEastIsland, self.enduringRemnant), self.leaveEastIsland)
    :addStep(self.onEastIsland, self.catchTelekineticRemnant)
    :addStep(Logic.NOT(self.rockStartWestMined), self.mineRockStartWest)
    :addStep(Logic.NOT(self.mote5Caught), self.catchMote5)
    :addStep(Logic.NOT(self.rockStartEastMined), self.mineRockStartEast)
    :addStep(Logic.NOT(self.startAreaAttuned), self.catchMote6)
    :addStep(Logic.NOT(self.eastIslandAttuned), self.enterEastRift)
    :addStep(Logic.AND(self.southRiftOpen, self.rockBehindBoulderMined), self.enterSouthRift)
    :addStep(Logic.AND(self.abyssalRemnant, self.rockBehindBoulderMined), self.openSouthRift)
    :addStep(Logic.AND(boulder1Moved, Logic.NOT(self.rockBehindBoulderMined)), self.mineRockBehindBoulder)
    :addStep(boulder1Moved, self.catchAbyssalRemnant)
    :addStep(self.boulder1Lifted, self.moveBoulder1)
    :addStep(self.enduringRemnant, self.levitateBoulder1)

  self.goThroughWestRift = ConditionalStep:new(self, self.catchTelekineticRemnant)
    :addStep(Logic.OR(self.onSouthIsland, self.onEastIsland), self.leaveErebus)
    :addStep(Logic.AND(self.westRiftOpen, self.enduringRemnant), self.enterWestRift)
    :addStep(self.westRiftOpen, self.catchTelekineticRemnant)
    :addStep(Logic.AND(self.abyssalRemnant, self.freshRun, self.enduringRemnant), self.openWestRift)
    :addStep(Logic.AND(self.abyssalRemnant, self.freshRun), self.catchTelekineticRemnant)
    :addStep(self.abyssalRemnant, self.leaveErebus)
    :addStep(boulder1Moved, self.catchAbyssalRemnant)
    :addStep(self.boulder1Lifted, self.moveBoulder1)
    :addStep(self.enduringRemnant, self.levitateBoulder1)
  self.goWestWithBothRemnants = ConditionalStep:new(self, self.catchTelekineticRemnant)
    :addStep(Logic.AND(self.onEastIsland, self.abyssalRemnant, self.enduringRemnant), self.leaveErebus)
    :addStep(self.onEastIsland, self.catchTelekineticRemnant)
    :addStep(self.onSouthIsland, self.leaveErebus)
    :addStep(Logic.AND(self.westRiftOpen, self.enduringRemnant), self.enterWestRift)
    :addStep(self.westRiftOpen, self.catchTelekineticRemnant)
    :addStep(Logic.AND(self.abyssalRemnant, self.enduringRemnant, self.freshRun), self.openWestRift)
    :addStep(Logic.AND(self.abyssalRemnant, self.enduringRemnant), self.leaveErebus)
    :addStep(self.abyssalRemnant, self.enterEastRift)
    :addStep(boulder1Moved, self.catchAbyssalRemnant)
    :addStep(self.boulder1Lifted, self.moveBoulder1)
    :addStep(self.enduringRemnant, self.levitateBoulder1)

  self.secondVisit = ConditionalStep:new(self, self.goThroughWestRift, "Second visit: attune to the area around the timeworn lodestone.")
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.mote7Caught)), self.catchMote7)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.westOfLodestoneAttuned)), self.catchSkittishMote3)
    :addStep(Logic.AND(self.byLodestone, boulder2Moved, Logic.NOT(self.skittishMote4Caught)), self.catchSkittishMote4)
    :addStep(Logic.AND(self.byLodestone, boulder2Moved, Logic.NOT(self.rockByLodestoneMined)), self.mineRockByLodestone)
    :addStep(Logic.AND(self.byLodestone, boulder2Moved, Logic.NOT(self.mote14Caught)), self.catchMote14)
    :addStep(Logic.AND(self.byLodestone, boulder2Moved), self.catchMote8)
    :addStep(Logic.AND(self.byLodestone, self.boulder2Lifted), self.moveBoulder2)
    :addStep(Logic.AND(self.byLodestone, self.enduringRemnant), self.levitateBoulder2)
    :addStep(self.byLodestone, self.returnToStart)

  self.thirdVisit = ConditionalStep
    :new(self, self.goWestWithBothRemnants, "Third visit: put the three boulders on the timeworn lodestone's circles.")
    :addStep(Logic.AND(self.onLodestoneRiftIsland, Logic.NOT(self.mote15Caught)), self.catchMote15)
    :addStep(Logic.AND(self.onLodestoneRiftIsland, self.enduringRemnant), self.leaveLodestoneRiftIsland)
    :addStep(self.onLodestoneRiftIsland, self.catchTelekineticRemnant)
    :addStep(Logic.AND(Logic.NOR(self.boulder2BoundForCircle, self.boulder2OnCircle), self.byLodestone, boulder2Moved), self.leaveErebus)
    :addStep(Logic.AND(self.byLodestone, self.boulder2OnCircle, self.boulder3OnCircle, self.boulder4OnCircle), self.useLodestone)
    :addStep(Logic.AND(self.byLodestone, self.boulder2Lifted, Logic.NOT(self.boulder2OnCircle)), self.moveBoulderToCircle)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.boulder2Lifted), self.enduringRemnant), self.levitateBoulder2)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.boulder2Lifted)), self.returnToStart)
    :addStep(Logic.AND(self.byLodestone, self.boulder3Lifted, Logic.NOT(self.boulder3OnCircle)), self.moveBoulderToCircle)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.boulder3Lifted), self.enduringRemnant), self.levitateBoulder3)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.boulder3Lifted)), self.returnToStart)
    :addStep(Logic.AND(self.byLodestone, self.boulder4Lifted), self.moveBoulderToCircle)
    :addStep(Logic.AND(self.byLodestone, self.enduringRemnant), self.levitateBoulder4)
    :addStep(Logic.AND(self.byLodestone, self.lodestoneRiftOpen), self.enterLodestoneRift)
    :addStep(Logic.AND(self.byLodestone, self.abyssalRemnant), self.openLodestoneRift)
    :addStep(self.byLodestone, self.catchUncoveredRemnant)

  self.fourthVisit = ConditionalStep
    :new(self, self.enterWestRift, "Fourth visit: attune to the last islands and activate the Idol of the Leviathan.")
    :addStep(self.onIdolIsland, self.activateIdol)
    :addStep(Logic.AND(self.onGeyserIsland, self.geyserRiftOpen), self.enterGeyserRift)
    :addStep(Logic.AND(self.onGeyserIsland, self.abyssalRemnant), self.openGeyserRift)
    :addStep(self.onGeyserIsland, self.leaveForRemnant)
    :addStep(Logic.AND(self.onFontIsland, Logic.NOT(self.mote11Caught)), self.catchMote11)
    :addStep(Logic.AND(self.onFontIsland, Logic.NOT(self.mote19Caught)), self.catchMote19)
    :addStep(Logic.AND(self.onFontIsland, Logic.NOT(self.fontIslandAttuned)), self.catchMote12)
    :addStep(Logic.AND(self.onFontIsland, self.fontStillNeeded), self.harvestFont)
    :addStep(self.onFontIsland, self.leaveErebus)
    :addStep(Logic.AND(self.onFarIsland, Logic.NOT(self.mote16Caught)), self.catchMote16)
    :addStep(Logic.AND(self.onFarIsland, Logic.NOT(self.rockOnFarIslandMined)), self.mineRockOnFarIsland)
    :addStep(Logic.AND(self.onFarIsland, Logic.NOT(self.farIslandAttuned)), self.catchMote18)
    :addStep(self.onFarIsland, self.crossSecondBridge)
    :addStep(Logic.AND(self.onRelicIsland, Logic.NOT(self.mote9Caught)), self.catchMote9)
    :addStep(Logic.AND(self.onRelicIsland, Logic.NOT(self.rockOnRelicIslandMined)), self.mineRockOnRelicIsland)
    :addStep(self.onRelicIsland, self.crossFirstBridge)
    :addStep(Logic.AND(self.onBoilingRiftIsland, Logic.NOT(self.mote10Caught)), self.catchMote10)
    :addStep(Logic.AND(self.onBoilingRiftIsland, Logic.NOT(self.boilingRiftIslandAttuned)), self.catchMote17)
    :addStep(Logic.AND(self.onBoilingRiftIsland, self.memoryGiven), self.useSoulGeyser)
    :addStep(Logic.AND(self.onBoilingRiftIsland, self.memoryAtRift), self.giveMemory)
    :addStep(Logic.AND(self.onBoilingRiftIsland, self.boilingRiftRiftOpen), self.enterBoilingRiftRift)
    :addStep(Logic.AND(self.onBoilingRiftIsland, boulder5Moved, self.abyssalRemnant), self.openBoilingRiftRift)
    :addStep(Logic.AND(self.onBoilingRiftIsland, self.boulder5Lifted, self.boulder5NotMoved), self.moveBoulder5)
    :addStep(Logic.AND(self.onBoilingRiftIsland, self.enduringRemnant, self.abyssalRemnant), self.levitateBoulder5)
    :addStep(self.onBoilingRiftIsland, self.leaveForRemnant)
    :addStep(Logic.AND(self.onLodestoneRiftIsland, Logic.NOT(self.mote15Caught)), self.catchMote15)
    :addStep(self.onLodestoneRiftIsland, self.leaveLodestoneRiftIsland)
    :addStep(Logic.AND(self.byLodestone, self.fontStillNeeded, Logic.NOT(self.enduringRemnant)), self.returnToStart)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.mote15Caught), self.lodestoneRiftOpen), self.enterLodestoneRift)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.abyssalRemnant)), self.catchUncoveredRemnant)
    :addStep(Logic.AND(self.byLodestone, Logic.NOT(self.mote15Caught)), self.openLodestoneRift)
    :addStep(self.byLodestone, self.useLodestone)
    :addStep(Logic.AND(self.fontStillNeeded, Logic.NOT(self.enduringRemnant)), self.catchTelekineticRemnant)

  self.attuneToErebus = ConditionalStep:new(self, self.fourthVisit, "Attune to Erebus and activate the Idol of the Leviathan.")
    :addStep(Logic.AND(Logic.NOT(self.inErebus), self.freshRun), enterErebus)
    :addStep(Logic.NOT(self.inErebus), enterErebus)
    :addStep(self.animica, self.crushAnimica)
    :addStep(Logic.NOT(self.firstVisitDone), self.firstVisit)
    :addStep(Logic.NOT(self.secondVisitDone), self.secondVisit)
    :addStep(Logic.NOT(self.relic), self.thirdVisit)

  return {
    step = self.attuneToErebus,
    inErebus = self.inErebus,
    visits = { self.firstVisit, self.secondVisit, self.thirdVisit, self.fourthVisit },
  }
end

return Erebus
