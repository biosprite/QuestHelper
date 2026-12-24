--[[To reset:
!setvar UPASS 0
!setvar IBANMULTI 0
!setvar REGICIDE_QUEST 0
!setvar ROVING_ELVES_QUEST 0
!setvar MOURNING_QUEST 0
!setvar MOURNING_QUEST_PART2 0
!setvar CATCON_1 0
!setvar WTL_VARP1 0
!setvar ME3_BASE 0
!setvar ME3_BASE2 0
!setvar ME3_BASE3 0
!setvar GLO3_VAR1 0
!setvar SEREN_PERM 0
!setvar FOTG2_PERM 0

if you wish to reset the 5x5 fall trap:
!setvar UPASSGRILLAREA 0
]]
local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone
local npc = {
  kingLathas = { id = { id.NPC.KINGLATHAS, id.NPC.KINGLATHAS_APPEARANCE }, loc = wp(2576, 3296, 1) },
  chadwell = { id = id.NPC.CHADWELL, loc = wp(2464, 3285, 0) },
  koftik = {
    id = {
      id.NPC.CAVEGUIDE1,
      id.NPC.CAVEGUIDE1_VIS,
      id.NPC.CAVEGUIDE2,
      id.NPC.CAVEGUIDE3,
      id.NPC.CAVEGUIDE5,
      id.NPC.CAVEGUIDE6,
      id.NPC.CAVEGUIDE7,
    },
    loc = wp(2435, 3314, 0),
  },
  koftikAtBridge = { loc = wp(2452, 9715, 0) },
  boulder = { id = id.NPC.BOULDER_UPASS, loc = wp(2396, 9595, 0) },
  sirJerro = { id = id.NPC.UPASS_PALADIN1, loc = wp(2425, 9720, 0) },
  sirCarl = { id = id.NPC.UPASS_PALADIN2, loc = wp(2425, 9720, 0) },
  sirHarry = { id = id.NPC.UPASS_PALADIN3, loc = wp(2425, 9720, 0) },
  niloof = { id = id.NPC.UPASSDWARF1, loc = wp(2313, 9806, 0) },
  witchsCat = { id = id.NPC.CAVEWITCHCAT, loc = wp(2131, 4602, 1) },
  klank = { id = id.NPC.UPASSDWARF2, loc = wp(2323, 9804, 0) },
  disciple = { id = id.NPC.IBANMONK, loc = wp(2163, 4648, 1) },
  kalrag = { id = id.NPC.KALRAG, loc = wp(2356, 9913, 0) },
  othainian = { id = id.NPC.OTHAINIAN, loc = wp(2123, 4563, 1) },
  doomion = { id = id.NPC.DOOMION, loc = wp(2135, 4566, 1) },
  holthion = { id = id.NPC.HOLTHION, loc = wp(2133, 4555, 1) },
}

local loc = {
  castleStairsBottom = { id = id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_BOTTOM, loc = wp(2571, 3285, 0) },
  castleStairsMiddle = { id = id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_MIDDLE, loc = wp(2571, 3285, 1) },
  westArdougneDoor = { id = { id.Loc.ARDOUGNEDOOR_L, id.Loc.ARDOUGNEDOOR_R }, loc = wp(2558, 3300, 0) },
  fallAreaObstacles = {
    id = { id.Loc.CAVEROCKPILE, id.Loc.ROCKSLIDE2_OBSTACLE_UPASS },
    locs = {
      wp(2479, 9629, 0),
      wp(2467, 9646, 0),
      wp(2456, 9633, 0),
      wp(2455, 9647, 0),
      wp(2448, 9650, 0),
      wp(2442, 9651, 0),
    },
  },
  northernRockslide1 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2478, 9721, 0) },
  northernRockslide2 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2478, 9724, 0) },
  northernRockslide3 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2467, 9723, 0) },
  northernRockslide4 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2460, 9720, 0) },
  southernRockslide2 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2471, 9706, 0) },
  southernRockslide3 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2458, 9712, 0) },
  guideRope = { id = id.Loc.OLDBRIDGE_GUIDEROPE, loc = wp(2443, 9718, 0) },
  bridgeShootingSpot = { loc = wp(2451, 9723, 0) },
  caveEntrance = { id = id.Loc.UPASS_CAVEENTRANCE2, loc = wp(2433, 3313, 0) },
  plankSpawn = { loc = wp(2435, 9726, 0) },
  oldSpike = { id = id.Loc.DI2_TIGHTROPE_ANCHOR1, loc = wp(2462, 9699, 0) },
  rockslideAfterPit = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2491, 9691, 0) },
  rockslideToGrid = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2482, 9679, 0) },
  gridLever = { id = id.Loc.PORTCULLIS_LEVER_UP },
  gridPitRocks = { id = id.Loc.UPASS_GRILLTRAP_HAND_HOLDS, loc = wp(2395, 9560, 0) },
  well = { id = id.Loc.DI2_CAVE_WELL, loc = wp(2416, 9674, 0) },
  furnace = { id = id.Loc.FURNACE_UPASS, loc = wp(2454, 9683, 0) },
  logTrap = { id = id.Loc.UPASS_LOGTRAP_TRIGGER, loc = wp(2382, 9668, 0) },
  firstOrb = { loc = wp(2416, 9698, 0) },
  secondOrb = { loc = wp(2385, 9685, 0) },
  flatRock1 = { id = id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER, loc = wp(2418, 9681, 0) },
  flatRock2 = { id = id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER, loc = wp(2418, 9685, 0) },
  flatRock3 = { id = id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER, loc = wp(2416, 9689, 0) },
  flatRock4 = { id = id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER, loc = wp(2406, 9719, 0) },
  thirdOrbFlatRocks = {
    id = id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER,
    locs = { wp(2408, 9674, 0), wp(2404, 9675, 0), wp(2401, 9675, 0), wp(2396, 9677, 0), wp(2393, 9676, 0) },
  },
  spearTrap1 = { id = id.Loc.UPASS_SPEARTRAP, loc = wp(2443, 9677, 0) },
  spearTrap2 = { id = id.Loc.UPASS_SPEARTRAP, loc = wp(2440, 9677, 0) },
  spearTrap3 = { id = id.Loc.UPASS_SPEARTRAP, loc = wp(2435, 9675, 0) },
  spearTrap4 = { id = id.Loc.UPASS_SPEARTRAP, loc = wp(2432, 9675, 0) },
  spearTrap5 = { id = id.Loc.UPASS_SPEARTRAP, loc = wp(2430, 9675, 0) },
  pipe = { id = id.Loc.UPASS_PIPE6, loc = wp(2418, 9605, 0) },
  ledge = { id = id.Loc.UPASS_LEDGE, loc = wp(2374, 9644, 0) },
  swampCage1 = { id = id.Loc.CAVE_RAILINGS5, loc = wp(2380, 9619, 0) },
  swampCage2 = { id = id.Loc.CAVE_RAILINGS5, loc = wp(2404, 9620, 0) },
  mazeBridge1 = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2380, 9634, 0) },
  mazeBridge2 = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2387, 9631, 0) },
  mazeBridge3 = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2392, 9627, 0) },
  mazeBridge4 = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2399, 9632, 0) },
  mazeBridge5 = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2406, 9637, 0) },
  mazeBridgeBack = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2406, 9632, 0) },
  mud = { id = id.Loc.UPASS_MUD, loc = wp(2393, 9650, 0) },
  unicornCage = { id = id.Loc.CAVE_RAILINGS3, loc = wp(2397, 9605, 0) },
  cellLock = { id = id.Loc.CAVE_RAILINGS2, loc = wp(2393, 9655, 0) },
  ibansDoor = { id = { id.Loc.CAVETEMPLEDOOR2L, id.Loc.CAVETEMPLEDOOR2R }, loc = wp(2368, 9718, 0) },
  bloodWell = { id = id.Loc.DI2_BLOOD_WELL, loc = wp(2373, 9718, 0) },
  knightsTunnel = { loc = wp(2424, 9715, 0) },
  unicornTunnel = { id = id.Loc.UPASS_UNICORN_DOORR, loc = wp(2375, 9611, 0) },
  smashedCage = { id = id.Loc.UNICORNCAGE_DESTROYED_UPASS, loc = wp(2371, 9603, 0) },
  cavernStairsDown = { id = id.Loc.CAVEWALLTUNNEL_UPASS_DOWN, loc = wp(2150, 4545, 1) },
  witchChest = { id = id.Loc.CAVEWITCHCHEST, loc = wp(2157, 4564, 1) },
  witchDoor = { id = id.Loc.CAVEWITCH_DOOR, loc = wp(2158, 4566, 1) },
  cavernStairsUp = { id = id.Loc.CAVEWALLTUNNEL_UPASS_UP, loc = wp(2336, 9793, 0) },
  templeDoor = {
    id = { id.Loc.UPASS_TEMPLEDOOR_CLOSED_RIGHT, id.Loc.UPASS_TEMPLEDOOR_CLOSED_LEFT },
    loc = wp(2143, 4648, 1),
  },
  doveCage = { id = id.Loc.UPASS_CAGE_DUMMY, loc = wp(2134, 4702, 1) },
  cavernStairsUpNorthWest = { id = id.Loc.CAVEWALLTUNNEL_UPASS_UP, loc = wp(2304, 9915, 0) },
  burntTomb = { id = { id.Loc.IBANTOMB_LEFT, id.Loc.IBANTOMB_BURNING, id.Loc.IBANTOMB_BURNT }, loc = wp(2356, 9800, 0) },
  tombToLight = { id = { id.Loc.IBANTOMB_LEFT, id.Loc.IBANTOMB_LIGHTABLE }, loc = wp(2356, 9800, 0) },
  tombForBrew = { id = { id.Loc.IBANTOMB_LEFT, id.Loc.IBANTOMB_SEARCHABLE }, loc = wp(2356, 9800, 0) },
  brewBarrel = { id = id.Loc.UPASSDWARFBREWBARREL, loc = wp(2327, 9799, 0) },
  spadeSpawn = { loc = wp(2566, 3330, 0) },
  bucketSpawn = { loc = wp(2309, 9801, 0) },
  doomionsChest = { id = id.Loc.UPASSSHUTCHEST1, loc = wp(2136, 4578, 1) },
  templeWell = { id = id.Loc.CAVE_TEMPLE_ALTAR, loc = wp(2136, 4647, 1) },
  cavernBridge1 = { id = id.Loc.BRIDGECOLLAPSED2, loc = wp(2156, 4582, 1) },
  cavernBridge2 = { id = id.Loc.BRIDGECOLLAPSED2, loc = wp(2147, 4583, 1) },
  cavernBridge3 = { id = id.Loc.BRIDGECOLLAPSED1, loc = wp(2142, 4562, 1) },
  cavernBridge4 = { id = id.Loc.BRIDGECOLLAPSED2, loc = wp(2126, 4566, 1) },
  cavernBridge5 = { id = id.Loc.BRIDGECOLLAPSED2, loc = wp(2121, 4686, 1) },
  cavernBridge6 = { id = id.Loc.BRIDGECOLLAPSED1, loc = wp(2162, 4663, 1) },
  cavernBridge7 = { id = id.Loc.BRIDGECOLLAPSED2, loc = wp(2161, 4654, 1) },
}

---@class GridPuzzleStep: DetailedStep
local GridPuzzleStep = setmetatable({}, DetailedStep)
GridPuzzleStep.__index = GridPuzzleStep

function GridPuzzleStep:startUp()
  DetailedStep.startUp(self)
  self._highlightZones = {}
  for i = 0, 24 do
    if var.VarPlayer["UPASS_GRILL_" .. i + 1].value == 1 then
      local x, z = 2475 - i // 5 * 2, 9681 - i % 5 * 2
      self:addHighlightZones(Zone:new(wp(x, z, 0), wp(x + 1, z + 1, 0)))
    end
  end
end

---@class UndergroundPass: QuestHelper
local UndergroundPass = QuestHelper:new("Underground Pass", "UNDERGROUND_PASS")

---@return nil
function UndergroundPass:setupZones()
  self.castleFloor2 = Zone:new(wp(2568, 3283, 1), wp(2591, 3310, 1))
  self.westArdougne0 = Zone:new(wp(2433, 3264, 0), wp(2557, 3337, 0))
  self.westArdougne1 = Zone:new(wp(2433, 3264, 1), wp(2557, 3337, 1))
  self.westArdougne2 = Zone:new(wp(2433, 3264, 2), wp(2557, 3337, 2))
  self.inFallArea = Zone:new(wp(2440, 9628, 0), wp(2486, 9657, 0))
  self.eastOfBridge = Zone:new(wp(2445, 9704, 0), wp(2500, 9728, 0))
  self.entranceTunnel = Zone:new(wp(2473, 9713, 0), wp(2500, 9718, 0))
  self.northernRouteEntrance = Zone:new(wp(2478, 9719, 0), wp(2500, 9721, 0))
  self.northernEastPassage = Zone:new(wp(2479, 9722, 0), wp(2490, 9728, 0))
  self.northernMiddlePassage = Zone:new(wp(2468, 9719, 0), wp(2478, 9728, 0))
  self.northernWestPassage = Zone:new(wp(2457, 9720, 0), wp(2467, 9728, 0))
  self.bridgeNorthernLanding = Zone:new(wp(2457, 9719, 0), wp(2467, 9719, 0))
  self.firstRockslidePassage = Zone:new(wp(2471, 9705, 0), wp(2481, 9712, 0))
  self.secondRockslidePassage = Zone:new(wp(2457, 9704, 0), wp(2470, 9712, 0))
  self.bridgeShootingRoom = Zone:new(wp(2445, 9719, 0), wp(2456, 9727, 0))
  self.bridgeLedge = Zone:new(wp(2447, 9722, 0), wp(2454, 9724, 0))
  self.bridgeCamp = Zone:new(wp(2445, 9713, 0), wp(2472, 9718, 0))
  self.plankRoom = Zone:new(wp(2431, 9719, 0), wp(2443, 9728, 0))
  self.bridgeWestPath = Zone:new(wp(2431, 9691, 0), wp(2443, 9718, 0))
  self.bridgeWestAlcove = Zone:new(wp(2431, 9684, 0), wp(2442, 9690, 0))
  self.pitWestApproach = Zone:new(wp(2444, 9691, 0), wp(2462, 9703, 0))
  self.pitEastApproach = Zone:new(wp(2463, 9691, 0), wp(2484, 9703, 0))
  self.pitSouthernLedge = Zone:new(wp(2463, 9690, 0), wp(2481, 9690, 0))
  self.pitEastPassage = Zone:new(wp(2485, 9691, 0), wp(2494, 9709, 0))
  self.easternRockslidePassage = Zone:new(wp(2482, 9668, 0), wp(2494, 9690, 0))
  self.gridRoom = Zone:new(wp(2467, 9668, 0), wp(2481, 9689, 0))
  self.gridExit = Zone:new(wp(2466, 9668, 0), wp(2466, 9689, 0))
  self.gridPit = Zone:new(wp(2394, 9558, 0), wp(2397, 9561, 0))
  self.furnaceRoom = Zone:new(wp(2443, 9668, 0), wp(2465, 9689, 0))
  self.firstSpearTrapPassage = Zone:new(wp(2440, 9676, 0), wp(2442, 9678, 0))
  self.secondSpearTrapPassage = Zone:new(wp(2435, 9675, 0), wp(2439, 9683, 0))
  self.thirdSpearTrapPassage = Zone:new(wp(2432, 9675, 0), wp(2434, 9677, 0))
  self.fourthSpearTrapPassage = Zone:new(wp(2430, 9675, 0), wp(2431, 9677, 0))
  self.wellChamber = Zone:new(wp(2409, 9663, 0), wp(2429, 9681, 0))
  self.firstPlankTrapPassage = Zone:new(wp(2416, 9682, 0), wp(2420, 9685, 0))
  self.secondPlankTrapPassage = Zone:new(wp(2414, 9686, 0), wp(2420, 9689, 0))
  self.northernOrbRoom = Zone:new(wp(2412, 9690, 0), wp(2422, 9698, 0))
  self.westernOrbCaves = Zone:new(wp(2380, 9663, 0), wp(2408, 9692, 0))
  self.thirdOrbPassage = Zone:new(wp(2386, 9673, 0), wp(2408, 9679, 0))
  self.afterMaze = Zone:new(wp(2416, 9597, 0), wp(2432, 9645, 0))
  self.afterMazeShortcut = Zone:new(wp(2404, 9615, 0), wp(2420, 9624, 0))
  self.afterLedge = Zone:new(wp(2369, 9616, 0), wp(2380, 9638, 0))
  self.swampBetweenCages = Zone:new(wp(2381, 9617, 0), wp(2403, 9621, 0))
  self.inMaze1 = Zone:new(wp(2369, 9616, 0), wp(2415, 9638, 0))
  self.inMaze2 = Zone:new(wp(2398, 9639, 0), wp(2404, 9646, 0))
  self.mazeDeadEnd = Zone:new(wp(2406, 9632, 0), wp(2410, 9635, 0))
  self.beforeLedge = Zone:new(wp(2374, 9639, 0), wp(2395, 9647, 0))
  self.insideCell = Zone:new(wp(2392, 9650, 0), wp(2394, 9654, 0))
  self.ledgeFallPassage = Zone:new(wp(2369, 9640, 0), wp(2373, 9648, 0))
  self.westOfCell = Zone:new(wp(2369, 9649, 0), wp(2391, 9661, 0))
  self.inUnicornArea = Zone:new(wp(2391, 9586, 0), wp(2415, 9612, 0))
  self.inUndergroundSection3 = Zone:new(wp(2365, 9590, 0), wp(2430, 9661, 0))
  self.inKnightsArea1 = Zone:new(wp(2369, 9666, 0), wp(2379, 9728, 0))
  self.inKnightsArea2 = Zone:new(wp(2379, 9693, 0), wp(2413, 9728, 0))
  self.inKnightsArea3 = Zone:new(wp(2414, 9705, 0), wp(2429, 9728, 0))
  self.beforeIbansDoor = Zone:new(wp(2367, 9709, 0), wp(2386, 9727, 0))
  self.beforeFlatRock4 = Zone:new(wp(2407, 9716, 0), wp(2429, 9727, 0))
  self.inUnicornArea2 = Zone:new(wp(2366, 9586, 0), wp(2390, 9612, 0))
  self.inDwarfCavern = Zone:new(wp(2304, 9789, 0), wp(2365, 9921, 0))
  self.inFinalArea = Zone:new(wp(2110, 4544, 1), wp(2177, 4739, 1))
  self.inTemple = Zone:new(wp(2132, 4641, 1), wp(2143, 4654, 1))
  self.nearCat = Zone:new(wp(2119, 4565, 1), wp(2146, 4607, 1))
  self.nearWitch1 = Zone:new(wp(2147, 4553, 1), wp(2165, 4581, 1))
  self.nearWitch2 = Zone:new(wp(2147, 4582, 1), wp(2155, 4584, 1))
  self.inWitchsHouse1 = Zone:new(wp(2151, 4565, 1), wp(2152, 4569, 1))
  self.inWitchsHouse2 = Zone:new(wp(2153, 4564, 1), wp(2157, 4567, 1))
  self.nearHolthion = Zone:new(wp(2129, 4552, 1), wp(2141, 4579, 1))
  self.nearOthainian = Zone:new(wp(2119, 4559, 1), wp(2125, 4581, 1))
  self.nearDisciples = Zone:new(wp(2145, 4640, 1), wp(2163, 4653, 1))
  self.cavernFallArea = Zone:new(wp(2304, 9820, 0), wp(2365, 9921, 0))
  self.cavernEastSide1 = Zone:new(wp(2147, 4544, 1), wp(2177, 4552, 1))
  self.cavernEastSide2 = Zone:new(wp(2166, 4553, 1), wp(2177, 4581, 1))
  self.cavernEastSide3 = Zone:new(wp(2156, 4582, 1), wp(2177, 4600, 1))
  self.demonPlatforms = Zone:new(wp(2119, 4552, 1), wp(2141, 4581, 1))
  self.cavernNorthWest = Zone:new(wp(2110, 4680, 1), wp(2123, 4734, 1))
  self.bridgeFallLanding = Zone:new(wp(2331, 9864, 0), wp(2335, 9868, 0))
end

---@return nil
function UndergroundPass:setupRequirements()
  self.questAccepted = VarRequirement:new("UPASS_STARTED_QUEST", 1, "==")
  self.checkInCastleFloor2 = ZoneRequirement:new(self.castleFloor2)
  self.checkInWestArdougne =
    Logic.OR(ZoneRequirement:new(self.westArdougne0), ZoneRequirement:new(self.westArdougne1), ZoneRequirement:new(self.westArdougne2))
  self.checkIsInFallArea = ZoneRequirement:new(self.inFallArea)
  self.checkIsEastOfBridge = ZoneRequirement:new(self.eastOfBridge)
  self.checkIsInFirstRoom = ZoneRequirement:new({ self.entranceTunnel, self.northernRouteEntrance })
  self.checkIsInNorthernEastPassage = ZoneRequirement:new(self.northernEastPassage)
  self.checkIsInNorthernMiddlePassage = ZoneRequirement:new(self.northernMiddlePassage)
  self.checkIsInNorthernWestPassage = ZoneRequirement:new(self.northernWestPassage)
  self.checkIsBeforeRockslide2 = ZoneRequirement:new(self.firstRockslidePassage)
  self.checkIsBeforeRockslide3 = ZoneRequirement:new(self.secondRockslidePassage)
  self.bowNotCrossbowEquipped = ItemRequirement:category("Shortbow or longbow", id.Category.WEAPON_BOW):equipped()
  self.litArrowEquipped = ItemRequirement:new("Lit arrow", {
    id.Obj.LITARROW,
    id.Obj.IRON_LITARROW,
    id.Obj.STEEL_LITARROW,
    id.Obj.MITHRIL_LITARROW,
    id.Obj.ADAMANT_LITARROW,
    id.Obj.RUNE_LITARROW,
    id.Obj.DRAGON_LITARROW,
  }, 1):equipped()
  self.checkIsNorthEastOfBridge = ZoneRequirement:new(self.bridgeShootingRoom)
  self.checkIsOnBridgeLedge = ZoneRequirement:new(self.bridgeLedge)
  self.checkIsBeforeBridge = ZoneRequirement:new({ self.bridgeCamp, self.bridgeNorthernLanding })
  self.checkLitArrow = ItemRequirement:new("Lit Arrow", {
    id.Obj.LITARROW,
    id.Obj.IRON_LITARROW,
    id.Obj.STEEL_LITARROW,
    id.Obj.MITHRIL_LITARROW,
    id.Obj.ADAMANT_LITARROW,
    id.Obj.RUNE_LITARROW,
    id.Obj.DRAGON_LITARROW,
  }, 1):includeWorn()
  self.fireArrow = ItemRequirement:new("Fire Arrow", {
    id.Obj.UNLITARROW,
    id.Obj.IRON_UNLITARROW,
    id.Obj.STEEL_UNLITARROW,
    id.Obj.MITHRIL_UNLITARROW,
    id.Obj.ADAMANT_UNLITARROW,
    id.Obj.RUNE_UNLITARROW,
    id.Obj.DRAGON_UNLITARROW,
  }, 1)
    :setHighlightInInventory(true)
    :setRightClick()
  self.tinderbox = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX, 1):setHighlightInInventory(true):includeToolBelt("TOOLBELT_TINDERBOX")
  self.checkFireArrow = ItemRequirement:new("Fire Arrow", {
    id.Obj.UNLITARROW,
    id.Obj.IRON_UNLITARROW,
    id.Obj.STEEL_UNLITARROW,
    id.Obj.MITHRIL_UNLITARROW,
    id.Obj.ADAMANT_UNLITARROW,
    id.Obj.RUNE_UNLITARROW,
    id.Obj.DRAGON_UNLITARROW,
  }, 1):includeWorn()
  self.oilyCloth = ItemRequirement:new("Damp cloth", id.Obj.DAMP_CLOTH, 1):setHighlightInInventory(true)
  self.arrowsMetalUnpoisoned = ItemRequirement:new("Arrows (metal)", {
    id.Obj.BRONZE_ARROW,
    id.Obj.IRON_ARROW,
    id.Obj.STEEL_ARROW,
    id.Obj.MITHRIL_ARROW,
    id.Obj.ADAMANT_ARROW,
    id.Obj.RUNE_ARROW,
    id.Obj.DRAGON_ARROW,
  }, 1)
    :setHighlightInInventory(true)
    :setRightClick()
  self.checkOilyCloth = ItemRequirement:new("Oily Cloth", { id.Obj.DAMP_CLOTH }, 1):includeWorn()
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE, 1)
  self.needsRope = Logic.NOR(self.rope)
  self.arrows = ItemRequirement:new("Arrows (metal)", {
    id.Obj.BRONZE_ARROW,
    id.Obj.IRON_ARROW,
    id.Obj.STEEL_ARROW,
    id.Obj.MITHRIL_ARROW,
    id.Obj.ADAMANT_ARROW,
    id.Obj.RUNE_ARROW,
    id.Obj.DRAGON_ARROW,
  }, 10)
    :costs(7)
    :includeWorn()
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE, 1):includeToolBelt("TOOLBELT_SPADE")
  self.needsSpade = Logic.NOT(self.spade)
  self.plank = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 1)
  self.bucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY, 1)
  self.tinderboxTinderbox = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX, 1):includeToolBelt("TOOLBELT_TINDERBOX"):costs(1)
  self.checkPlank = ItemRequirement:new("Plank", { id.Obj.WOODPLANK }, 1):includeWorn()
  self.ropeRope = ItemRequirement:new("Rope", id.Obj.ROPE, 1):setHighlightInInventory(true)
  self.checkIsBeforeThePit = ZoneRequirement:new({ self.plankRoom, self.bridgeWestPath, self.bridgeWestAlcove, self.pitWestApproach })
  self.checkIsAfterThePit = ZoneRequirement:new({ self.pitEastApproach, self.pitSouthernLedge, self.pitEastPassage })
  self.checkIsBeforeTheGrid = ZoneRequirement:new(self.easternRockslidePassage)
  self.checkIsAtTheGrid = ZoneRequirement:new(self.gridRoom)
  self.checkIsAfterTheGrid = ZoneRequirement:new(self.gridExit)
  self.checkIsInGridPit = ZoneRequirement:new(self.gridPit)
  self.checkUsedOrb1 = VarRequirement:new("UPASS_ORB_4", 1, "==")
  self.checkUsedOrb2 = VarRequirement:new("UPASS_ORB_3", 1, "==")
  self.checkUsedOrb3 = VarRequirement:new("UPASS_ORB_2", 1, "==")
  self.checkUsedOrb4 = VarRequirement:new("UPASS_ORB_1", 1, "==")
  self.checkDestroyedAllOrbs = Logic.AND(self.checkUsedOrb1, self.checkUsedOrb2, self.checkUsedOrb3, self.checkUsedOrb4)
  self.checkOrb1 = ItemRequirement:new("Orb of light", { id.Obj.CAVEORB4 }, 1):includeWorn()
  self.checkHaveOrb1 = Logic.OR(self.checkUsedOrb1, self.checkOrb1)
  self.checkOrb2 = ItemRequirement:new("Orb of light", { id.Obj.CAVEORB3 }, 1):includeWorn()
  self.checkHaveOrb2 = Logic.OR(self.checkUsedOrb2, self.checkOrb2)
  self.checkOrb3 = ItemRequirement:new("Orb of light", { id.Obj.CAVEORB2 }, 1):includeWorn()
  self.checkHaveOrb3 = Logic.OR(self.checkUsedOrb3, self.checkOrb3)
  self.checkOrb4 = ItemRequirement:new("Orb of light", { id.Obj.CAVEORB1 }, 1):includeWorn()
  self.checkHaveOrb4 = Logic.OR(self.checkUsedOrb4, self.checkOrb4)
  self.checkHasOrbsToBurn =
    Logic.AND(self.checkHaveOrb1, self.checkHaveOrb2, self.checkHaveOrb3, self.checkHaveOrb4, Logic.NOT(self.checkDestroyedAllOrbs))
  self.plankWoodplank = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 1):setHighlightInInventory(true)
  self.checkIsInWellArea = ZoneRequirement:new(self.wellChamber)
  self.checkIsBeforePlank2 = ZoneRequirement:new(self.firstPlankTrapPassage)
  self.checkIsBeforePlank3 = ZoneRequirement:new(self.secondPlankTrapPassage)
  self.checkIsAtOrb1 = ZoneRequirement:new(self.northernOrbRoom)
  self.checkIsInThirdOrbPassage = ZoneRequirement:new(self.thirdOrbPassage)
  self.checkIsBeforeTrap1 = ZoneRequirement:new(self.furnaceRoom)
  self.checkIsBeforeTrap2 = ZoneRequirement:new(self.firstSpearTrapPassage)
  self.checkIsBeforeTrap3 = ZoneRequirement:new(self.secondSpearTrapPassage)
  self.checkIsBeforeTrap4 = ZoneRequirement:new(self.thirdSpearTrapPassage)
  self.checkIsBeforeTrap5 = ZoneRequirement:new(self.fourthSpearTrapPassage)
  self.checkIsBeforeAnyTrap =
    Logic.OR(self.checkIsBeforeTrap1, self.checkIsBeforeTrap2, self.checkIsBeforeTrap3, self.checkIsBeforeTrap4, self.checkIsBeforeTrap5)
  self.checkIsInUpperPass = ZoneRequirement:new({
    self.plankRoom,
    self.bridgeWestPath,
    self.bridgeWestAlcove,
    self.pitWestApproach,
    self.pitEastApproach,
    self.pitSouthernLedge,
    self.pitEastPassage,
    self.easternRockslidePassage,
    self.gridRoom,
    self.gridExit,
    self.furnaceRoom,
    self.firstSpearTrapPassage,
    self.secondSpearTrapPassage,
    self.thirdSpearTrapPassage,
    self.fourthSpearTrapPassage,
    self.wellChamber,
    self.firstPlankTrapPassage,
    self.secondPlankTrapPassage,
    self.northernOrbRoom,
    self.westernOrbCaves,
  })
  self.checkIsAfterMaze = ZoneRequirement:new(self.afterMaze)
  self.checkIsAfterShortcut = ZoneRequirement:new(self.afterMazeShortcut)
  self.thieving50 = SkillRequirement:new(SkillType.THIEVING, 50, true, "50 Thieving")
  self.canTakeShortcut = Logic.AND(ZoneRequirement:new(self.afterLedge), self.thieving50)
  self.checkIsInShortcut = ZoneRequirement:new(self.swampBetweenCages)
  self.checkIsInMaze = Logic.OR(ZoneRequirement:new(self.inMaze1), ZoneRequirement:new(self.inMaze2))
  self.checkIsInMazeDeadEnd = ZoneRequirement:new(self.mazeDeadEnd)
  self.checkIsBeforeLedge = ZoneRequirement:new(self.beforeLedge)
  self.checkIsInsideCell = ZoneRequirement:new(self.insideCell)
  self.checkFellOffLedge = ZoneRequirement:new({ self.ledgeFallPassage, self.westOfCell })
  self.railing = ItemRequirement:new("Railing", id.Obj.CAVERAILING, 1):setHighlightInInventory(true)
  self.checkIsInUnicornArea = ZoneRequirement:new(self.inUnicornArea)
  self.checkRailing = ItemRequirement:new("Railing", { id.Obj.CAVERAILING }, 1):includeWorn()
  self.checkIsInUndergroundSection3 = ZoneRequirement:new(self.inUndergroundSection3)
  self.checkIsInKnightsArea = ZoneRequirement:new({ self.inKnightsArea1, self.inKnightsArea2, self.inKnightsArea3, self.beforeIbansDoor })
  self.checkIsBeforeFlatRock4 = ZoneRequirement:new(self.beforeFlatRock4)
  self.checkUsedHorn = VarRequirement:new("UPASS_UNICORN_HORN", 1, "==")
  self.checkUsedBadgeCarl = VarRequirement:new("UPASS_PALADIN_BADGE_2", 1, "==")
  self.checkUsedBadgeHarry = VarRequirement:new("UPASS_PALADIN_BADGE_3", 1, "==")
  self.checkUsedBadgeJerro = VarRequirement:new("UPASS_PALADIN_BADGE_1", 1, "==")
  self.badgeSirJerro = ItemRequirement:new("Badge (Sir Jerro)", id.Obj.PALADINBADGE1, 1)
    :setHighlightInInventory(true)
    :hideConditioned(self.checkUsedBadgeJerro)
  self.checkIsBeforeIbansDoor = Logic.OR(ZoneRequirement:new(self.inKnightsArea3), ZoneRequirement:new(self.beforeIbansDoor))
  self.checkBadgeJerro = ItemRequirement:new("Badge (Sir Jerro)", { id.Obj.PALADINBADGE1 }, 1):includeWorn()
  self.checkHaveBadgeJerro = Logic.OR(self.checkBadgeJerro, self.checkUsedBadgeJerro)
  self.badgeSirHarry = ItemRequirement:new("Badge (Sir Harry)", id.Obj.PALADINBADGE3, 1)
    :setHighlightInInventory(true)
    :hideConditioned(self.checkUsedBadgeHarry)
  self.checkBadgeHarry = ItemRequirement:new("Badge (Sir Harry)", { id.Obj.PALADINBADGE3 }, 1):includeWorn()
  self.checkHaveBadgeHarry = Logic.OR(self.checkBadgeHarry, self.checkUsedBadgeHarry)
  self.badgeSirCarl =
    ItemRequirement:new("Badge (Sir Carl)", id.Obj.PALADINBADGE2, 1):setHighlightInInventory(true):hideConditioned(self.checkUsedBadgeCarl)
  self.checkBadgeCarl = ItemRequirement:new("Badge (Sir Carl)", { id.Obj.PALADINBADGE2 }, 1):includeWorn()
  self.checkHaveBadgeCarl = Logic.OR(self.checkBadgeCarl, self.checkUsedBadgeCarl)
  self.unicornHorn =
    ItemRequirement:new("Unicorn Horn", id.Obj.CAVE_UNICORN_HORN, 1):setHighlightInInventory(true):hideConditioned(self.checkUsedHorn)
  self.checkUnicornHorn = ItemRequirement:new("Unicorn Horn", { id.Obj.CAVE_UNICORN_HORN }, 1):includeWorn()
  self.checkHaveUnicornHorn = Logic.OR(self.checkUnicornHorn, self.checkUsedHorn)
  self.checkIsInUnicornArea2 = ZoneRequirement:new(self.inUnicornArea2)
  self.checkIsInDwarfCavern = ZoneRequirement:new(self.inDwarfCavern)
  self.checkIsInFinalArea = ZoneRequirement:new(self.inFinalArea)
  self.checkGivenWitchCat = VarRequirement:new("UPASS_GAVE_CAT", 1, "==")
  self.witchSCat = ItemRequirement:new("Witch's Cat", id.Obj.CAVEWITCHCAT, 1):setHighlightInInventory(true)
  self.checkWitchsCat = ItemRequirement:new("Witch's Cat", { id.Obj.CAVEWITCHCAT }, 1):includeWorn()
  self.checkKlanksGauntlets = ItemRequirement:new("Klank's gauntlets", { id.Obj.KLANKS_GAUNTLETS }, 1):includeWorn()
  self.zamorakMonkTopEquipped = ItemRequirement:new("Zamorak monk top", id.Obj.ZAMROBETOP, 1):equipped()
  self.zamorakMonkBottomEquipped = ItemRequirement:new("Zamorak monk bottom", id.Obj.ZAMROBEBOTTOM, 1):equipped()
  self.nothingElseEquipped = WornRequirement:only("Nothing else equipped", { id.Obj.ZAMROBETOP, id.Obj.ZAMROBEBOTTOM })
  self.checkDollImbued = VarRequirement:new("UPASS_IBAN_SHADOW", 1, "==")
  self.checkDollAshed = VarRequirement:new("UPASS_IBAN_FLESH", 1, "==")
  self.checkKalragKilled = VarRequirement:new("UPASS_IBAN_BLOOD", 1, "==")
  self.checkDoveSmeared = VarRequirement:new("UPASS_IBAN_CONSCIENCE", 1, "==")
  self.checkRobeBottom = ItemRequirement:new("Zamorak monk bottom", { id.Obj.ZAMROBEBOTTOM }, 1):includeWorn()
  self.checkRobeTop = ItemRequirement:new("Zamorak monk top", { id.Obj.ZAMROBETOP }, 1):includeWorn()
  self.dollOfIban = ItemRequirement:new("Doll of Iban", id.Obj.IBANDOLL, 1)
  self.needsDoll = Logic.NOT(self.dollOfIban)
  self.ibanSDove = ItemRequirement:new("Iban's dove", id.Obj.IBANSDOVE, 1):setHighlightInInventory(true)
  self.dollToUse = self.dollOfIban:copy():setHighlightInInventory():setRightClick()
  self.checkIbansDove = ItemRequirement:new("Iban's dove", { id.Obj.IBANSDOVE }, 1):includeWorn()
  self.klankSGauntletsEquipped = ItemRequirement:new("Klank's gauntlets", id.Obj.KLANKS_GAUNTLETS, 1):equipped()
  self.ibanSAshes = ItemRequirement:new("Iban's ashes", id.Obj.IBANS_ASHES, 1):setHighlightInInventory(true)
  self.checkPouredBrew = VarRequirement:new("UPASS_TOMB_BREW", 1, "==")
  self.checkBurntTomb = VarRequirement:new("UPASS_IGNITEDTOMB", 1, "==")
  self.checkIbansAshes = ItemRequirement:new("Iban's ashes", { id.Obj.IBANS_ASHES }, 1):includeWorn()
  self.checkTinderbox = ItemRequirement:new("Tinderbox", { id.Obj.TINDERBOX }, 1):includeWorn():includeToolBelt("TOOLBELT_TINDERBOX")
  self.dwarfBrew = ItemRequirement:new("Dwarf brew", id.Obj.UPASSDWARFBREW, 1):setHighlightInInventory(true)
  self.checkBrew = ItemRequirement:new("Dwarf brew", { id.Obj.UPASSDWARFBREW }, 1):includeWorn()
  self.bucketBucketEMPTY = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY, 1):setHighlightInInventory(true)
  self.checkBucket = ItemRequirement:new("Bucket", { id.Obj.BUCKET_EMPTY }, 1):includeWorn()
  self.ibanSShadow = ItemRequirement:new("Iban's shadow", id.Obj.IBANSSHADOW, 1):setHighlightInInventory(true)
  self.checkIbansShadow = ItemRequirement:new("Iban's shadow", { id.Obj.IBANSSHADOW }, 1):includeWorn()
  self.checkAmuletHolthion = ItemRequirement:new("Amulet of Holthion", { id.Obj.HOLTHION_AMULET }, 1):includeWorn()
  self.checkAmuletDoomion = ItemRequirement:new("Amulet of Doomion", { id.Obj.DOOMION_AMULET }, 1):includeWorn()
  self.checkAmuletOthanian = ItemRequirement:new("Amulet of Othanian", { id.Obj.OTHAINIAN_AMULET }, 1):includeWorn()
  self.checkIsInTemple = ZoneRequirement:new(self.inTemple)
  self.checkIsNearCat = ZoneRequirement:new(self.nearCat)
  self.checkIsNearWitch = ZoneRequirement:new({ self.nearWitch1, self.nearWitch2 })
  self.checkIsInWitchsHouse = ZoneRequirement:new({ self.inWitchsHouse1, self.inWitchsHouse2 })
  self.checkIsNearHolthion = ZoneRequirement:new(self.nearHolthion)
  self.checkIsNearOthainian = ZoneRequirement:new(self.nearOthainian)
  self.checkIsNearDisciples = ZoneRequirement:new(self.nearDisciples)
  self.checkFellIntoDwarfCavern = ZoneRequirement:new(self.cavernFallArea)
  self.checkIsOnEastSide = ZoneRequirement:new({ self.cavernEastSide1, self.cavernEastSide2, self.cavernEastSide3 })
  self.checkIsOnDemonPlatforms = ZoneRequirement:new(self.demonPlatforms)
  self.checkIsInCavernNorthWest = ZoneRequirement:new(self.cavernNorthWest)
  self.checkFellOffBridge = Logic.ONCEAND(ZoneRequirement:new(self.bridgeFallLanding))
  self.rope2 = ItemRequirement:new("Rope", id.Obj.ROPE, 1):costs(18)
  self.spareRopes = ItemRequirement:new("Rope", id.Obj.ROPE, 3):costs(18):setNote("Spares in case you fall at the spike")
  self.bowNotCrossbow = ItemRequirement:category("Shortbow or longbow", id.Category.WEAPON_BOW):costs(80)
  self.combatEquipment = Requirement:new("Combat gear"):setGearPreference("combat")
  self.bowNotCrossbow:includeWorn()
  self.food = Requirement:new("Food")
  self.agilityPotions = ItemRequirement:new("Agility potions", {
    id.Obj._4DOSE1AGILITY,
    id.Obj._3DOSE1AGILITY,
    id.Obj._2DOSE1AGILITY,
    id.Obj._1DOSE1AGILITY,
  })
  self.suppliesCost = CostRequirement:new({ self.rope2, self.bowNotCrossbow, self.tinderboxTinderbox, self.arrows })
  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.rewardSlots = FreeInventorySlotRequirement:new(2):setNote("Without them you lose the rune reward")
  self.chestSlots = FreeInventorySlotRequirement:new(4)
  self.dungeonSlots = FreeInventorySlotRequirement:new(6)
  self.supplySlots = FreeSlotsRequirement:new({ self.rope2, self.bowNotCrossbow, self.tinderboxTinderbox, self.arrows, self.spade })
  self.badgeSlots = FreeSlotsRequirement:new({ self.checkBadgeJerro, self.checkBadgeCarl, self.checkBadgeHarry })
  self.amuletSlots = FreeSlotsRequirement:new({ self.checkAmuletHolthion, self.checkAmuletDoomion, self.checkAmuletOthanian })
  self.robeSlots = FreeSlotsRequirement:new({ self.checkRobeTop, self.checkRobeBottom })
  self.orbSlots = FreeSlotsRequirement:new({ self.checkOrb1, self.checkOrb2, self.checkOrb3, self.checkOrb4 })
  self.klankSlots = FreeSlotsRequirement:new({ self.checkKlanksGauntlets, self.checkTinderbox })
  self.shopOpen = WidgetRequirement:new("interface", id.Interface.SHOP_MAIN, true, false)
  self.oneArrow = self.arrows:copy():setQuantity(1)
  self.needsSupplies = Logic.NAND(self.rope2, self.bowNotCrossbow, self.tinderboxTinderbox, self.oneArrow)
  self.missingBridgeSupplies = Logic.NAND(
    self.rope2,
    self.bowNotCrossbow,
    Logic.OR(self.checkLitArrow, Logic.AND(self.tinderboxTinderbox, Logic.OR(self.oneArrow, self.checkFireArrow)))
  )
  self.ropeToBring = self.rope2:copy():setObtainableDuringQuest()
  self.bowToBring = self.bowNotCrossbow:copy():setObtainableDuringQuest()
  self.arrowsToBring = self.oneArrow:copy():setObtainableDuringQuest()
  self.spareArrows = self.arrows:copy():setNote("Spares in case you need to redo.")
  self.spadeToBring = self.spade:copy():setObtainableDuringQuest()
  self.plankToBring = self.plank:copy():setObtainableDuringQuest()
  self.bucketToBring = self.bucket:copy():setObtainableDuringQuest()
  self.tinderboxToBring = self.tinderboxTinderbox:copy():setObtainableDuringQuest()
  self.itemReqs = {
    self.ropeToBring,
    self.bowToBring,
    self.arrowsToBring,
    self.spadeToBring,
    self.plankToBring,
    self.bucketToBring,
    self.tinderboxToBring,
  }
  self.itemRecs = { self.combatEquipment, self.spareRopes, self.spareArrows, self.food, self.agilityPotions }
end

---@return nil
function UndergroundPass:setupSteps()
  self.talkToKingLathas = NpcStep:new(self, "Talk to King Lathas.", npc.kingLathas.id, npc.kingLathas.loc):addDialogStep("Accept quest")
  self.goToArdougneCastleFloor2 =
    LocStep:new(self, "Climb the stairs in Ardougne Castle to reach King Lathas.", loc.castleStairsBottom.id, loc.castleStairsBottom.loc)
      :addCoords({ loc.castleStairsBottom.loc })
  self.beginWithLathas = ConditionalStep:new(self, self.goToArdougneCastleFloor2):addStep(self.checkInCastleFloor2, self.talkToKingLathas)
  self.goDownCastleStairs = LocStep:new(self, "Climb down the castle stairs.", loc.castleStairsMiddle.id, loc.castleStairsMiddle.loc)
    :setRightClick()
    :addCoords({ loc.castleStairsMiddle.loc })
    :addDialogStep("Climb down the stairs.")
  self.talkToKoftik = NpcStep:new(self, "Talk to Koftik outside the West Ardougne cave.", npc.koftik.id, npc.koftik.loc, self.dungeonSlots)
    :addDialogStep("I'll take my chances.")
    :addRecommended(self.spareRopes)
  self.enterWestArdougne = LocStep
    :new(self, "Open the wall door to enter West Ardougne.", loc.westArdougneDoor.id, loc.westArdougneDoor.loc)
    :allowMultipleHighlights()
  self.tradeChadwell = NpcStep:new(
    self,
    "Trade Chadwell at the general store in the south-west of West Ardougne.",
    npc.chadwell.id,
    npc.chadwell.loc,
    self.suppliesCost,
    self.freeSlot
  )
    :setRightClick()
    :addTele()
  self.buyRope = ShopStep:new(self, "Buy a rope.", id.Obj.ROPE, npc.chadwell.loc, self.suppliesCost, self.freeSlot)
  self.buyLongbow = ShopStep:new(self, "Buy a longbow.", id.Obj.LONGBOW, npc.chadwell.loc, self.suppliesCost, self.freeSlot)
  self.buyTinderbox = ShopStep:new(self, "Buy a tinderbox.", id.Obj.TINDERBOX, npc.chadwell.loc, self.suppliesCost, self.freeSlot)
  self.buyArrows = ShopStep:new(
    self,
    "Buy bronze arrows until you have 10 arrows.",
    id.Obj.BRONZE_ARROW,
    npc.chadwell.loc,
    self.suppliesCost,
    self.freeSlot
  )
  self.getSupplies = ConditionalStep:new(self, self.tradeChadwell, "Buy the missing supplies from Chadwell in West Ardougne.")
    :addRecommended(self.spareRopes)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.rope2)), self.buyRope)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.bowNotCrossbow)), self.buyLongbow)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.tinderboxTinderbox)), self.buyTinderbox)
    :addStep(self.shopOpen, self.buyArrows)
  self.takeSpade = ObjStep:new(
    self,
    "Take the spade in Edmond's garden in East Ardougne.<br><br>You can add it to your tool belt.",
    id.Obj.SPADE,
    loc.spadeSpawn.loc,
    self.freeSlot
  ):addTele()
  self.startDungeon = ConditionalStep:new(self, self.enterWestArdougne)
    :addStep(self.checkInCastleFloor2, self.goDownCastleStairs)
    :addStep(self.needsSpade, self.takeSpade)
    :addStep(Logic.AND(self.checkInWestArdougne, self.needsSupplies), self.getSupplies)
    :addStep(self.checkInWestArdougne, self.talkToKoftik)
  self.beginQuest = ConditionalStep:new(self, self.beginWithLathas):addStep(self.questAccepted, self.startDungeon)
  self.leaveFallArea = LocStep:new(self, "Climb west over the rockslides, then climb the pile of rocks to leave.", loc.fallAreaObstacles.id)
    :addCoords(loc.fallAreaObstacles.locs)
    :hideArrow()
    :addRoute({
      wp(2485, 9649, 0),
      wp(2485, 9646, 0),
      wp(2483, 9643, 0),
      wp(2483, 9637, 0),
      wp(2481, 9629, 0),
      wp(2477, 9629, 0),
      wp(2476, 9635, 0),
      wp(2474, 9637, 0),
      wp(2471, 9635, 0),
      wp(2467, 9636, 0),
      wp(2467, 9639, 0),
      wp(2471, 9642, 0),
      wp(2471, 9645, 0),
      wp(2468, 9646, 0),
      wp(2465, 9646, 0),
      wp(2460, 9640, 0),
      wp(2460, 9634, 0),
      wp(2457, 9633, 0),
      wp(2455, 9633, 0),
      wp(2452, 9636, 0),
      wp(2452, 9640, 0),
      wp(2454, 9641, 0),
      wp(2459, 9645, 0),
      wp(2459, 9647, 0),
      wp(2454, 9647, 0),
      wp(2449, 9650, 0),
      wp(2446, 9650, 0),
      wp(2443, 9651, 0),
    }, true)
  self.climbNorthernRockslide1 =
    LocStep
      :new(self, "Climb over the rockslide in the north-west corner of the room.", loc.northernRockslide1.id, loc.northernRockslide1.loc)
      :addCoords({ loc.northernRockslide1.loc })
  self.climbNorthernRockslide2 =
    LocStep:new(self, "Climb west over the rockslide along the northern passage.", loc.northernRockslide2.id, loc.northernRockslide2.loc)
      :addCoords({ loc.northernRockslide2.loc })
  self.climbNorthernRockslide3 = LocStep
    :new(self, "Continue west over the next rockslide.", loc.northernRockslide3.id, loc.northernRockslide3.loc)
    :addCoords({ loc.northernRockslide3.loc })
  self.climbNorthernRockslide4 = LocStep:new(
    self,
    "Climb south over the rockslide to reach Koftik's camp by the bridge.",
    loc.northernRockslide4.id,
    loc.northernRockslide4.loc
  ):addCoords({ loc.northernRockslide4.loc })
  self.climbOverRockslide2 = LocStep:new(
    self,
    "Follow the path south, then climb over the next rockslide to the west.",
    loc.southernRockslide2.id,
    loc.southernRockslide2.loc
  ):addCoords({ loc.southernRockslide2.loc })
  self.climbOverRockslide3 = LocStep:new(
    self,
    "Follow the path west, then climb over the rockslide to the north to reach Koftik's camp.",
    loc.southernRockslide3.id,
    loc.southernRockslide3.loc
  ):addCoords({ loc.southernRockslide3.loc })
  self.shootBridgeRope =
    LocStep:new(self, "Shoot the guide-rope.", loc.guideRope.id, loc.guideRope.loc, self.bowNotCrossbowEquipped, self.litArrowEquipped)
  self.walkNorthEastOfBridge = DetailedStep:new(self, "Walk to the ledge north of Koftik.", loc.bridgeShootingSpot.loc, self.checkLitArrow)
    :addHighlightZones(self.bridgeLedge)
  self.lightArrow = DetailedStep:new(self, "Right-click light the fire arrow.", nil, self.fireArrow, self.tinderbox)
  self.useClothOnArrow = DetailedStep:new(self, "Use the damp cloth on an arrow.", nil, self.oilyCloth, self.arrowsMetalUnpoisoned)
    :addDialogStep("Not to worry, probably just litter.")
  self.talkToKoftikAtBridge =
    NpcStep:new(self, "Talk to Koftik at the bridge for a damp cloth.", npc.koftik.id, npc.koftikAtBridge.loc, self.freeSlot)
  self.enterTheDungeon = LocStep:new(
    self,
    "Enter the dungeon.",
    loc.caveEntrance.id,
    loc.caveEntrance.loc,
    self.rope,
    self.bowNotCrossbow,
    self.oneArrow,
    self.spade,
    self.plankToBring,
    self.bucketToBring,
    self.tinderboxTinderbox,
    self.dungeonSlots
  )
    :addCoords({ loc.caveEntrance.loc })
    :addDialogStep("I'll take my chances.")
    :addRecommended(self.spareRopes)
    :addTele(Lodestones.Ardougne)
  self.lowerTheBridge = ConditionalStep:new(self, self.talkToKoftikAtBridge, "Lower the bridge.")
    :addStep(Logic.AND(self.checkIsOnBridgeLedge, self.checkLitArrow), self.shootBridgeRope)
    :addStep(self.checkLitArrow, self.walkNorthEastOfBridge)
    :addStep(self.checkFireArrow, self.lightArrow)
    :addStep(self.checkOilyCloth, self.useClothOnArrow)
  self.bridgePuzzle = PuzzleWrapperStep:new(self, self.lowerTheBridge, "Figure out how to lower the bridge.")
  self.climbOutOfGridPit = LocStep:new(self, "Climb the protruding rocks to get out of the pit.", loc.gridPitRocks.id, loc.gridPitRocks.loc)
  self.crossTheBridge = ConditionalStep:new(self, self.enterTheDungeon)
    :addStep(self.checkIsInFallArea, self.leaveFallArea)
    :addStep(self.checkIsInGridPit, self.climbOutOfGridPit)
    :addStep(self.needsSpade, self.takeSpade)
    :addStep(Logic.AND(self.checkIsEastOfBridge, self.missingBridgeSupplies), self.getSupplies)
    :addStep(self.checkIsInFirstRoom, self.climbNorthernRockslide1)
    :addStep(self.checkIsInNorthernEastPassage, self.climbNorthernRockslide2)
    :addStep(self.checkIsInNorthernMiddlePassage, self.climbNorthernRockslide3)
    :addStep(self.checkIsInNorthernWestPassage, self.climbNorthernRockslide4)
    :addStep(self.checkIsBeforeRockslide2, self.climbOverRockslide2)
    :addStep(self.checkIsBeforeRockslide3, self.climbOverRockslide3)
    :addStep(Logic.OR(self.checkIsBeforeBridge, self.checkIsNorthEastOfBridge), self.bridgePuzzle)
    :addStep(self.needsSupplies, self.getSupplies)
  self.collectPlank = DetailedStep:new(self, "Pick up the plank in the north room.", loc.plankSpawn.loc, self.freeSlot)
    :addGroundItems(id.Obj.WOODPLANK)
  self.crossThePit = LocStep:new(self, "Use the rope on the old spike to cross the pit.", loc.oldSpike.id, loc.oldSpike.loc, self.ropeRope)
    :addCoords({ loc.oldSpike.loc })
    :addIcon(id.Obj.ROPE)
  self.climbOverRockslide4 = LocStep:new(
    self,
    "Follow the path east and climb over the rockslide at the end of the path.",
    loc.rockslideAfterPit.id,
    loc.rockslideAfterPit.loc
  ):addCoords({ loc.rockslideAfterPit.loc })
  self.climbOverRockslide5 = LocStep:new(
    self,
    "Follow the passage south, then climb over the rockslide to the west to reach the grid.",
    loc.rockslideToGrid.id,
    loc.rockslideToGrid.loc
  ):addCoords({ loc.rockslideToGrid.loc })
  self.crossTheGrid = GridPuzzleStep:new(self, "Cross the grid over the safe squares.")
  self.pullLeverAfterGrid = LocStep:new(self, "Pull the lever to raise the gate.", loc.gridLever.id, nil)
  self.climbDownWell = LocStep:new(self, "Climb down the well.", loc.well.id, loc.well.loc):addCoords({ loc.well.loc })
  self.orbsToFurnace = LocStep:new(
    self,
    "Use the orbs of light on the furnace.",
    loc.furnace.id,
    loc.furnace.loc,
    self.checkOrb1:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb1),
    self.checkOrb2:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb2),
    self.checkOrb3:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb3),
    self.checkOrb4:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb4)
  )
    :addCoords({ loc.furnace.loc })
    :addIcon(id.Obj.CAVEORB4)
  self.passTrapsToFurnace =
    LocStep
      :new(self, "Head back east to the furnace. Search the odd markings on the wall to disarm the traps on the way.", loc.spearTrap1.id)
      :addCoords({ loc.spearTrap1.loc, loc.spearTrap2.loc, loc.spearTrap3.loc, loc.spearTrap4.loc, loc.spearTrap5.loc })
      :hideArrow()
      :addDialogStep("Try to disarm it.")
  self.collectOrb4 = LocStep:new(
    self,
    "Search the flat rock to remove the trap and take the fourth orb to the south west of the well.",
    loc.logTrap.id,
    loc.logTrap.loc,
    self.orbSlots
  )
    :setRightClick()
    :addCoords({ loc.logTrap.loc })
    :addDialogStep("Try to disarm it.")
  self.collectOrb3 = LocStep:new(
    self,
    "Use a plank on the flat rocks to cross them, then take the third orb of light west of the well.",
    loc.thirdOrbFlatRocks.id,
    nil,
    self.plankWoodplank,
    self.orbSlots
  )
    :addCoords(loc.thirdOrbFlatRocks.locs)
    :singleArrow(false)
    :addGroundItems(id.Obj.CAVEORB2)
    :addIcon(id.Obj.WOODPLANK)
  self.leaveThirdOrb =
    LocStep:new(self, "Use a plank on the flat rocks to get back to the well.", loc.thirdOrbFlatRocks.id, nil, self.plankWoodplank)
      :addCoords(loc.thirdOrbFlatRocks.locs)
      :singleArrow(false)
      :addRoute({ wp(2386, 9677, 0), wp(2392, 9676, 0), wp(2396, 9677, 0), wp(2399, 9675, 0), wp(2410, 9674, 0) }, true)
      :addIcon(id.Obj.WOODPLANK)
  self.collectOrb2 =
    ObjStep:new(self, "Take the second orb of light north west of the well.", id.Obj.CAVEORB3, loc.secondOrb.loc, self.orbSlots)
  self.plankRock1 = LocStep:new(
    self,
    "Take the narrow passage north of the well and use a plank on the flat rock to cross it.",
    loc.flatRock1.id,
    loc.flatRock1.loc,
    self.plankWoodplank
  )
    :addCoords({ loc.flatRock1.loc })
    :addIcon(id.Obj.WOODPLANK)
  self.plankRock2 = LocStep:new(self, "Use a plank on the flat rock to cross it.", loc.flatRock2.id, loc.flatRock2.loc, self.plankWoodplank)
    :addCoords({ loc.flatRock2.loc })
    :addIcon(id.Obj.WOODPLANK)
  self.plankRock3 = LocStep:new(self, "Use a plank on the flat rock to cross it.", loc.flatRock3.id, loc.flatRock3.loc, self.plankWoodplank)
    :addCoords({ loc.flatRock3.loc })
    :addIcon(id.Obj.WOODPLANK)
  self.collectOrb1 = ObjStep:new(
    self,
    "Take the first orb of light beyond the plank traps north of the well.",
    id.Obj.CAVEORB4,
    loc.firstOrb.loc,
    self.orbSlots
  )
  self.passTrap1 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    loc.spearTrap1.id,
    loc.spearTrap1.loc
  )
    :addCoords({ loc.spearTrap1.loc })
    :addDialogStep("Try to disarm it.")
  self.passTrap2 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    loc.spearTrap2.id,
    loc.spearTrap2.loc
  )
    :addCoords({ loc.spearTrap2.loc })
    :addDialogStep("Try to disarm it.")
  self.passTrap3 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    loc.spearTrap3.id,
    loc.spearTrap3.loc
  )
    :addCoords({ loc.spearTrap3.loc })
    :addDialogStep("Try to disarm it.")
  self.passTrap4 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    loc.spearTrap4.id,
    loc.spearTrap4.loc
  )
    :addCoords({ loc.spearTrap4.loc })
    :addDialogStep("Try to disarm it.")
  self.passTrap5 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    loc.spearTrap5.id,
    loc.spearTrap5.loc
  )
    :addCoords({ loc.spearTrap5.loc })
    :addDialogStep("Try to disarm it.")
  self.passTrapsAgain = LocStep:new(self, "Search the odd markings on the wall to disarm the traps, then continue west.", loc.spearTrap1.id)
    :addCoords({ loc.spearTrap1.loc, loc.spearTrap2.loc, loc.spearTrap3.loc, loc.spearTrap4.loc, loc.spearTrap5.loc })
    :hideArrow()
    :addDialogStep("Try to disarm it.")
  self.gridPuzzle = PuzzleWrapperStep:new(self, self.crossTheGrid, LocStep:new(self, "Find a way across the grid.", loc.gridLever.id, nil))
  self.plankRock1Back = LocStep
    :new(self, "Use a plank on the flat rock to cross it.", loc.flatRock1.id, loc.flatRock1.loc, self.plankWoodplank)
    :addCoords({ loc.flatRock1.loc })
    :addIcon(id.Obj.WOODPLANK)
  self.collectTheOrbs = ConditionalStep:new(self, self.collectOrb1, "Collect the four orbs of light.")
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkIsAtOrb1), self.plankRock3)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkIsBeforePlank3), self.plankRock2)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkIsBeforePlank2), self.plankRock1Back)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkHaveOrb2, self.checkHaveOrb3, self.checkIsInThirdOrbPassage), self.leaveThirdOrb)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkHaveOrb2, self.checkHaveOrb3), self.collectOrb4)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkHaveOrb2), self.collectOrb3)
    :addStep(self.checkHaveOrb1, self.collectOrb2)
    :addStep(self.checkIsInWellArea, self.plankRock1)
    :addStep(self.checkIsBeforePlank2, self.plankRock2)
    :addStep(self.checkIsBeforePlank3, self.plankRock3)
  self.orbPuzzle = PuzzleWrapperStep:new(self, self.collectTheOrbs, "Collect the four orbs of light.")
  self.theUndergroundPass = ConditionalStep:new(self, self.climbDownWell)
    :addStep(Logic.AND(self.needsRope, self.checkIsBeforeThePit), self.getSupplies)
    :addStep(Logic.AND(Logic.NOR(self.checkPlank), self.checkIsBeforeThePit), self.collectPlank)
    :addStep(self.checkIsBeforeThePit, self.crossThePit)
    :addStep(self.checkIsAfterThePit, self.climbOverRockslide4)
    :addStep(self.checkIsBeforeTheGrid, self.climbOverRockslide5)
    :addStep(self.checkIsAtTheGrid, self.gridPuzzle)
    :addStep(self.checkIsAfterTheGrid, self.pullLeverAfterGrid)
    :addStep(Logic.AND(self.checkHasOrbsToBurn, self.checkIsBeforeTrap1), self.orbsToFurnace)
    :addStep(self.checkHasOrbsToBurn, self.passTrapsToFurnace)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkIsBeforeAnyTrap), self.passTrapsAgain)
    :addStep(self.checkIsBeforeTrap1, self.passTrap1)
    :addStep(self.checkIsBeforeTrap2, self.passTrap2)
    :addStep(self.checkIsBeforeTrap3, self.passTrap3)
    :addStep(self.checkIsBeforeTrap4, self.passTrap4)
    :addStep(self.checkIsBeforeTrap5, self.passTrap5)
    :addStep(self.checkDestroyedAllOrbs, self.climbDownWell)
    :addStep(
      Logic.OR(self.checkHaveOrb1, self.checkIsInWellArea, self.checkIsBeforePlank2, self.checkIsBeforePlank3, self.checkIsAtOrb1),
      self.orbPuzzle
    )
  self.travelThroughUpperPass = ConditionalStep:new(self, self.crossTheBridge):addStep(self.checkIsInUpperPass, self.theUndergroundPass)
  self.goThroughPipe = LocStep:new(self, "Head south and enter the pipe to the next section.", loc.pipe.id, loc.pipe.loc)
    :addCoords({ loc.pipe.loc })
  self.goThroughPipeAfterShortcut = LocStep
    :new(self, "Head east, then south and enter the pipe to the next section.", loc.pipe.id, loc.pipe.loc)
    :addCoords({ loc.pipe.loc })
  self.navigateMaze = LocStep
    :new(self, "Cross the bridges east. Go south at the first junction, then north at the next two.", loc.mazeBridge1.id)
    :addCoords({ loc.mazeBridge1.loc, loc.mazeBridge2.loc, loc.mazeBridge3.loc, loc.mazeBridge4.loc, loc.mazeBridge5.loc })
    :hideArrow()
  self.crossBackToMaze = LocStep:new(self, "Cross the wooden bridge back to the maze.", loc.mazeBridgeBack.id, loc.mazeBridgeBack.loc)
    :addCoords({ loc.mazeBridgeBack.loc })
  self.getThroughMaze = ConditionalStep:new(self, self.navigateMaze):addStep(self.checkIsInMazeDeadEnd, self.crossBackToMaze)
  self.mazePuzzle = PuzzleWrapperStep:new(self, self.getThroughMaze, "Find a way through the maze.")
  self.pickShortcutLock = LocStep
    :new(self, "Pick the lock on the cage to the south.", loc.swampCage1.id, loc.swampCage1.loc, self.thieving50)
    :addCoords({ loc.swampCage1.loc })
  self.crossShortcutSwamp = LocStep:new(
    self,
    "Pick the lock on the cage across the swamp.<br><br>Avoid clicking on the bubbles, they send you back to the start of the dungeon.",
    loc.swampCage2.id,
    loc.swampCage2.loc,
    self.thieving50
  ):addCoords({ loc.swampCage2.loc })
  self.crossLedge = LocStep:new(self, "Head west and cross the ledge.", loc.ledge.id, loc.ledge.loc):addCoords({ loc.ledge.loc })
  self.digMud = LocStep:new(self, "Dig the loose mud.", loc.mud.id, loc.mud.loc, self.spade):addCoords({ loc.mud.loc })
  self.useRailingOnBoulder =
    NpcStep:new(self, "Follow the winding path and use the railing on the boulder.", npc.boulder.id, npc.boulder.loc, self.railing)
      :addIcon(id.Obj.CAVERAILING)
  self.searchUnicornCage =
    LocStep:new(self, "Search the unicorn cage for a loose railing.", loc.unicornCage.id, loc.unicornCage.loc, self.freeSlot)
      :addCoords({ loc.unicornCage.loc })
  self.pickCellLock = LocStep:new(self, "Head west and pick the lock to enter the cell.", loc.cellLock.id, loc.cellLock.loc)
    :addCoords({ loc.cellLock.loc })
  self.pickCellLockAgain = LocStep:new(self, "Head back to the cell and pick the lock.", loc.cellLock.id, loc.cellLock.loc)
    :addCoords({ loc.cellLock.loc })
  self.descendingDeeper = ConditionalStep:new(self, self.pickCellLock)
    :addStep(self.checkIsAfterShortcut, self.goThroughPipeAfterShortcut)
    :addStep(self.checkIsAfterMaze, self.goThroughPipe)
    :addStep(self.checkIsInShortcut, self.crossShortcutSwamp)
    :addStep(self.canTakeShortcut, self.pickShortcutLock)
    :addStep(self.checkIsInMaze, self.mazePuzzle)
    :addStep(self.checkIsBeforeLedge, self.crossLedge)
    :addStep(Logic.AND(self.checkIsInsideCell, self.needsSpade), self.takeSpade)
    :addStep(self.checkIsInsideCell, self.digMud)
    :addStep(Logic.AND(self.checkIsInUnicornArea, self.checkRailing), self.useRailingOnBoulder)
    :addStep(self.checkIsInUnicornArea, self.searchUnicornCage)
    :addStep(self.checkFellOffLedge, self.pickCellLockAgain)
  self.travelThroughPassSection3 = ConditionalStep:new(self, self.crossTheBridge)
    :addStep(self.checkIsInUndergroundSection3, self.descendingDeeper)
    :addStep(self.checkIsInUpperPass, self.theUndergroundPass)
  self.openIbansDoor = LocStep:new(self, "Open the door at the end of the path.", loc.ibansDoor.id, loc.ibansDoor.loc)
    :allowMultipleHighlights()
  self.plankRock4 =
    LocStep:new(self, "Head west and use a plank on the flat rock to cross it.", loc.flatRock4.id, loc.flatRock4.loc, self.plankWoodplank)
      :addCoords({ loc.flatRock4.loc })
      :addIcon(id.Obj.WOODPLANK)
  self.useItemsOnWell = LocStep:new(
    self,
    "Use the badges and unicorn horn on the well.",
    loc.bloodWell.id,
    loc.bloodWell.loc,
    self.badgeSirJerro,
    self.badgeSirCarl,
    self.badgeSirHarry,
    self.unicornHorn
  )
    :addCoords({ loc.bloodWell.loc })
    :addLocIcon(loc.bloodWell.id, { id.Obj.PALADINBADGE1, id.Obj.PALADINBADGE2, id.Obj.PALADINBADGE3, id.Obj.CAVE_UNICORN_HORN })
  self.killPaladins = NpcStep:new(
    self,
    "Kill the three paladins and take their badges.<br><br>Optional: talk to one of the knights first to receive food and potions.",
    { npc.sirJerro.id, npc.sirCarl.id, npc.sirHarry.id },
    npc.sirJerro.loc,
    self.badgeSlots
  )
    :setVarRequirements({
      [npc.sirJerro.id] = self.checkHaveBadgeJerro,
      [npc.sirCarl.id] = self.checkHaveBadgeCarl,
      [npc.sirHarry.id] = self.checkHaveBadgeHarry,
    })
    :addGroundItems(id.Obj.PALADINBADGE1, id.Obj.PALADINBADGE2, id.Obj.PALADINBADGE3)
  self.walkToKnights = DetailedStep:new(self, "Travel through the tunnel to find some knights.", loc.knightsTunnel.loc)
    :addTileMarkers(loc.knightsTunnel.loc)
  self.leaveUnicornArea = LocStep
    :new(self, "Enter the tunnel to the north to reach the knights.", loc.unicornTunnel.id, loc.unicornTunnel.loc)
    :addCoords({ loc.unicornTunnel.loc })
  self.searchUnicornCageAgain =
    LocStep:new(self, "Search the smashed cage for the unicorn horn.", loc.smashedCage.id, loc.smashedCage.loc, self.freeSlot)
      :addCoords({ loc.smashedCage.loc })
  self.killedAUnicorn = ConditionalStep:new(self, self.travelThroughPassSection3)
    :addStep(
      Logic.AND(self.checkIsInKnightsArea, self.checkUsedHorn, self.checkUsedBadgeCarl, self.checkUsedBadgeHarry, self.checkUsedBadgeJerro),
      self.openIbansDoor
    )
    :addStep(
      Logic.AND(self.checkIsBeforeFlatRock4, self.checkPlank, self.checkHaveBadgeCarl, self.checkHaveBadgeHarry, self.checkHaveBadgeJerro),
      self.plankRock4
    )
    :addStep(
      Logic.AND(self.checkIsInKnightsArea, self.checkHaveBadgeCarl, self.checkHaveBadgeHarry, self.checkHaveBadgeJerro),
      self.useItemsOnWell
    )
    :addStep(self.checkIsBeforeIbansDoor, self.killPaladins)
    :addStep(self.checkIsInKnightsArea, self.walkToKnights)
    :addStep(Logic.AND(self.checkHaveUnicornHorn, self.checkIsInUnicornArea2), self.leaveUnicornArea)
    :addStep(self.checkIsInUnicornArea2, self.searchUnicornCageAgain)
  self.talkToNiloof = NpcStep:new(self, "Talk to Niloof in the dwarf camp to the west.", npc.niloof.id, npc.niloof.loc)
  self.descendCave =
    LocStep
      :new(self, "Follow the edge of the cavern down to enter a cave on the south wall.", loc.cavernStairsDown.id, loc.cavernStairsDown.loc)
      :addCoords({ loc.cavernStairsDown.loc })
  self.gettingToFinalSection = ConditionalStep:new(self, self.travelThroughPassSection3)
    :addStep(self.checkIsInKnightsArea, self.openIbansDoor)
    :addStep(self.checkIsInUnicornArea2, self.leaveUnicornArea)
  self.talkingToNiloof = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(self.checkIsInDwarfCavern, self.talkToNiloof)
    :addStep(self.checkIsInFinalArea, self.descendCave)
  self.searchWitchsChest = LocStep:new(
    self,
    "Search the witch's chest.<br><br>If you click away, wait for the chest to close and search it again.",
    loc.witchChest.id,
    loc.witchChest.loc,
    self.chestSlots
  ):addCoords({ loc.witchChest.loc })
  self.useCatOnDoor = LocStep
    :new(self, "Use the cat on the witch's door to distract her.", loc.witchDoor.id, loc.witchDoor.loc, self.witchSCat)
    :addCoords({ loc.witchDoor.loc })
    :addIcon(id.Obj.CAVEWITCHCAT)
  self.crossToWitch =
    LocStep:new(self, "Cross the bridge east to the witch's house.", loc.cavernBridge2.id):addCoords({ loc.cavernBridge2.loc }):hideArrow()
  self.crossEastBridge = LocStep:new(self, "Go up the east side and cross the bridge west.", loc.cavernBridge1.id)
    :addCoords({ loc.cavernBridge1.loc })
    :hideArrow()
  self.distractWitch = ConditionalStep:new(self, self.crossToWitch)
    :addStep(self.checkIsOnEastSide, self.crossEastBridge)
    :addStep(self.checkIsNearWitch, self.useCatOnDoor)
  self.enterWitchsHouse = LocStep:new(self, "Open the witch's door and go inside.", loc.witchDoor.id, loc.witchDoor.loc)
    :addCoords({ loc.witchDoor.loc })
  self.lootWitchsChest = ConditionalStep:new(self, self.crossToWitch)
    :addStep(self.checkIsOnEastSide, self.crossEastBridge)
    :addStep(self.checkIsInWitchsHouse, self.searchWitchsChest)
    :addStep(self.checkIsNearWitch, self.enterWitchsHouse)
  self.pickUpWitchsCat = NpcStep:new(self, "Pick up the witch's cat.", npc.witchsCat.id, npc.witchsCat.loc, self.freeSlot)
  self.crossToCat = LocStep:new(self, "Go up the east side, then cross the bridges west to the witch's cat.", loc.cavernBridge1.id)
    :addCoords({ loc.cavernBridge1.loc, loc.cavernBridge2.loc })
    :hideArrow()
  self.getCat = ConditionalStep:new(self, self.crossToCat):addStep(self.checkIsNearCat, self.pickUpWitchsCat)
  self.climbUpFromCamp =
    LocStep:new(self, "Take the cave on the south wall back up to Iban's Cavern.", loc.cavernStairsUp.id, loc.cavernStairsUp.loc)
      :addCoords({ loc.cavernStairsUp.loc })
  self.climbUpAfterFall =
    LocStep:new(self, "Take the cave on the south wall back up to Iban's Cavern.", loc.cavernStairsUp.id, loc.cavernStairsUp.loc)
      :addCoords({ loc.cavernStairsUp.loc })
  self.goBackUpToIbansCavern = ConditionalStep:new(self, self.climbUpFromCamp):addStep(self.checkFellIntoDwarfCavern, self.climbUpAfterFall)
  self.talkToKlankForGauntlets =
    NpcStep:new(self, "Talk to Klank in the dwarf camp for his gauntlets.", npc.klank.id, npc.klank.loc, self.klankSlots)
      :addDialogStep("What happened to them?")
  self.returnToDwarfs = LocStep:new(
    self,
    "Head back east over the bridges, then take the cave on the south wall down to the dwarves.",
    { loc.cavernStairsDown.id, loc.cavernBridge1.id, loc.cavernBridge3.id },
    loc.cavernStairsDown.loc
  )
    :addCoords({ loc.cavernStairsDown.loc, loc.cavernBridge1.loc, loc.cavernBridge2.loc, loc.cavernBridge3.loc })
    :hideArrow()
  self.talkToKlankAfterFall = NpcStep
    :new(self, "Talk to Klank in the dwarf camp for his gauntlets.", npc.klank.id, npc.klank.loc, self.klankSlots)
    :addDialogStep("What happened to them?")
  self.goTalkToKlankForGauntlets = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(self.checkFellIntoDwarfCavern, self.talkToKlankAfterFall)
    :addStep(self.checkIsInDwarfCavern, self.talkToKlankForGauntlets)
    :addStep(self.checkIsInFinalArea, self.returnToDwarfs)
  self.theWitch = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkGivenWitchCat), self.lootWitchsChest)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkWitchsCat), self.distractWitch)
    :addStep(self.checkIsInFinalArea, self.getCat)
    :addStep(self.checkIsInDwarfCavern, self.goBackUpToIbansCavern)
  self.enterTemple = LocStep:new(
    self,
    "Enter Iban's temple.<br><br>You can drop the railing, bucket, rope, plank, book, gauntlets, bow and arrows.",
    loc.templeDoor.id,
    loc.templeDoor.loc,
    self.zamorakMonkTopEquipped,
    self.zamorakMonkBottomEquipped,
    self.nothingElseEquipped,
    self.dollOfIban
  )
    :allowMultipleHighlights()
    :addRecommended(self.rewardSlots)
  self.killDisciple =
    NpcStep:new(self, "Kill a disciple of Iban and take their robes.", npc.disciple.id, npc.disciple.loc, self.dollOfIban, self.robeSlots)
  self.crossToDisciples = LocStep:new(
    self,
    "Head south-east and cross the bridges to the disciples of Iban.",
    { loc.cavernBridge6.id, loc.cavernBridge7.id },
    nil,
    self.dollOfIban
  )
    :addCoords({ loc.cavernBridge6.loc, loc.cavernBridge7.loc })
    :hideArrow()
  self.crossNorthWestBridge =
    LocStep:new(self, "Go south and cross the bridge east.", loc.cavernBridge5.id):addCoords({ loc.cavernBridge5.loc }):hideArrow()
  self.getRobes = ConditionalStep:new(self, self.crossToDisciples)
    :addStep(self.checkIsInCavernNorthWest, self.crossNorthWestBridge)
    :addStep(self.checkIsNearDisciples, self.killDisciple)
  self.useDoveOnDoll = DetailedStep:new(self, "Use the dove on the doll.", nil, self.ibanSDove, self.dollToUse)
  self.searchCage = LocStep:new(
    self,
    "Follow the walkway north and east, then loop back west to the lowest platform in the middle and search the cage there.",
    loc.doveCage.id,
    loc.doveCage.loc,
    self.klankSGauntletsEquipped,
    self.freeSlot
  ):addCoords({ loc.doveCage.loc })
  self.takeDove = ConditionalStep:new(self, self.searchCage):addStep(self.checkIsInCavernNorthWest, self.crossNorthWestBridge)
  self.ascendToHalfSoulless = LocStep:new(
    self,
    "Ascend to the upper level of the cave again via the north west exit.",
    loc.cavernStairsUpNorthWest.id,
    loc.cavernStairsUpNorthWest.loc
  ):addCoords({ loc.cavernStairsUpNorthWest.loc })
  self.ascendAfterFall = LocStep:new(
    self,
    "Ascend to the upper level of the cave again via the north west exit.",
    loc.cavernStairsUpNorthWest.id,
    loc.cavernStairsUpNorthWest.loc
  ):addCoords({ loc.cavernStairsUpNorthWest.loc })
  self.goUpNorthWest = ConditionalStep:new(self, self.ascendToHalfSoulless):addStep(self.checkFellOffBridge, self.ascendAfterFall)
  self.killKalrag = NpcStep:new(
    self,
    "Kill Kalrag the spider in the north-east corner.<br><br>Use Protect from Melee for the fight, then Protect from Ranged as you leave the other spiders.",
    npc.kalrag.id,
    npc.kalrag.loc,
    self.dollOfIban
  )
  self.useAshOnDoll = DetailedStep:new(self, "Use the ashes on the doll.", nil, self.ibanSAshes, self.dollToUse)
  self.searchBurntTomb = LocStep:new(
    self,
    "Search the scorched tomb for Iban's ashes. If it is still burning, wait for the fire to die down.",
    loc.burntTomb.id,
    loc.burntTomb.loc,
    self.freeSlot
  ):addCoords({ loc.burntTomb.loc })
  self.useTinderboxOnTomb = LocStep
    :new(self, "Light the tomb.", loc.tombToLight.id, loc.tombToLight.loc, self.tinderboxTinderbox, self.freeSlot)
    :addCoords({ loc.tombToLight.loc })
  self.useBrewOnTomb = LocStep:new(
    self,
    "Use the bucket of brew on the tomb in the south east corner of the area.",
    loc.tombForBrew.id,
    loc.tombForBrew.loc,
    self.dwarfBrew
  )
    :addCoords({ loc.tombForBrew.loc })
    :addIcon(id.Obj.UPASSDWARFBREW)
  self.useBucketOnBrew = LocStep:new(
    self,
    "Use a bucket on the brew barrel in the dwarf encampment on the south west.",
    loc.brewBarrel.id,
    loc.brewBarrel.loc,
    self.bucketBucketEMPTY
  )
    :addCoords({ loc.brewBarrel.loc })
    :addIcon(id.Obj.BUCKET_EMPTY)
  self.askKlankForTinderbox =
    NpcStep:new(self, "Talk to Klank in the dwarf camp for a tinderbox.", npc.klank.id, npc.klank.loc, self.freeSlot)
  self.pickUpBucket =
    ObjStep:new(self, "Pick up a bucket in the large dwarf encampment building.", id.Obj.BUCKET_EMPTY, loc.bucketSpawn.loc, self.freeSlot)
  self.useShadowOnDoll = DetailedStep:new(self, "Use the shadow on the doll.", nil, self.ibanSShadow, self.dollToUse)
  self.searchDoomionsChest = LocStep:new(self, "Search the chest north of Doomion.", loc.doomionsChest.id, loc.doomionsChest.loc)
    :addCoords({ loc.doomionsChest.loc })
  self.crossBackToChest =
    LocStep:new(self, "Cross the bridge back east to the chest.", loc.cavernBridge4.id):addCoords({ loc.cavernBridge4.loc }):hideArrow()
  self.killOthainian = NpcStep:new(self, "Kill Othainian and pick up his amulet.", npc.othainian.id, npc.othainian.loc, self.amuletSlots)
    :addGroundItems(id.Obj.OTHAINIAN_AMULET)
  self.killDoomion = NpcStep:new(self, "Kill Doomion and pick up his amulet.", npc.doomion.id, npc.doomion.loc, self.amuletSlots)
    :addGroundItems(id.Obj.DOOMION_AMULET)
  self.killHolthion = NpcStep:new(self, "Kill Holthion and pick up his amulet.", npc.holthion.id, npc.holthion.loc, self.amuletSlots)
    :addGroundItems(id.Obj.HOLTHION_AMULET)
  self.crossToDemons =
    LocStep:new(self, "Cross the bridges west, then south to Holthion and Doomion.", { loc.cavernBridge2.id, loc.cavernBridge3.id })
      :addCoords({ loc.cavernBridge2.loc, loc.cavernBridge3.loc })
      :hideArrow()
  self.killFirstDemons = ConditionalStep:new(self, self.crossToDemons)
    :addStep(self.checkIsOnEastSide, self.crossEastBridge)
    :addStep(Logic.AND(self.checkIsNearHolthion, self.checkAmuletHolthion), self.killDoomion)
    :addStep(self.checkIsNearHolthion, self.killHolthion)
  self.crossToOthainian =
    LocStep:new(self, "Cross the bridge west to Othainian.", loc.cavernBridge4.id):addCoords({ loc.cavernBridge4.loc }):hideArrow()
  self.getLastAmulet = ConditionalStep:new(self, self.crossToDemons)
    :addStep(self.checkIsOnEastSide, self.crossEastBridge)
    :addStep(self.checkIsNearOthainian, self.killOthainian)
    :addStep(self.checkIsOnDemonPlatforms, self.crossToOthainian)
  self.takeIbansShadow = ConditionalStep:new(self, self.crossToDemons)
    :addStep(self.checkIsOnEastSide, self.crossEastBridge)
    :addStep(self.checkIsNearOthainian, self.crossBackToChest)
    :addStep(self.checkIsOnDemonPlatforms, self.searchDoomionsChest)
  self.returnForDoll = LocStep:new(
    self,
    "Take the cave on the south wall down to Niloof for another Doll of Iban.",
    { loc.cavernStairsDown.id, loc.cavernBridge1.id, loc.cavernBridge3.id },
    loc.cavernStairsDown.loc
  )
    :addCoords({ loc.cavernStairsDown.loc, loc.cavernBridge1.loc, loc.cavernBridge2.loc, loc.cavernBridge3.loc, loc.cavernBridge4.loc })
    :hideArrow()
    :addGroundItems(id.Obj.IBANDOLL)
  self.askNiloofForDoll =
    NpcStep:new(self, "Talk to Niloof in the dwarf camp for another Doll of Iban.", npc.niloof.id, npc.niloof.loc, self.freeSlot)
  self.askNiloofAfterFall =
    NpcStep:new(self, "Talk to Niloof in the dwarf camp for another Doll of Iban.", npc.niloof.id, npc.niloof.loc, self.freeSlot)
  self.replaceDoll = ConditionalStep:new(self, self.returnForDoll)
    :addStep(self.checkFellIntoDwarfCavern, self.askNiloofAfterFall)
    :addStep(self.checkIsInDwarfCavern, self.askNiloofForDoll)
  self.imbuingTheDoll = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(
      Logic.AND(
        self.needsDoll,
        Logic.OR(self.checkIbansShadow, self.checkDollImbued),
        Logic.OR(self.checkIsInFinalArea, self.checkIsInDwarfCavern)
      ),
      self.replaceDoll
    )
    :addStep(
      Logic.AND(
        self.checkIsInFinalArea,
        self.checkDollImbued,
        self.checkDollAshed,
        self.checkKalragKilled,
        self.checkDoveSmeared,
        self.checkRobeBottom,
        self.checkRobeTop
      ),
      self.enterTemple
    )
    :addStep(
      Logic.AND(self.checkIsInFinalArea, self.checkDollImbued, self.checkDollAshed, self.checkKalragKilled, self.checkDoveSmeared),
      self.getRobes
    )
    :addStep(Logic.AND(self.checkDollImbued, self.checkDollAshed, self.checkKalragKilled, self.checkIbansDove), self.useDoveOnDoll)
    :addStep(
      Logic.AND(self.checkIsInFinalArea, self.checkDollImbued, self.checkDollAshed, self.checkKalragKilled, self.checkKlanksGauntlets),
      self.takeDove
    )
    :addStep(
      Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkDollAshed, self.checkKalragKilled, self.checkKlanksGauntlets),
      self.goUpNorthWest
    )
    :addStep(Logic.AND(self.checkDollImbued, Logic.NOR(self.checkKlanksGauntlets, self.checkDoveSmeared)), self.goTalkToKlankForGauntlets)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkDollAshed), self.killKalrag)
    :addStep(Logic.AND(self.checkDollImbued, self.checkPouredBrew, self.checkIbansAshes), self.useAshOnDoll)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkBurntTomb), self.searchBurntTomb)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkPouredBrew, self.checkTinderbox), self.useTinderboxOnTomb)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkBrew, self.checkTinderbox), self.useBrewOnTomb)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkBucket, self.checkTinderbox), self.useBucketOnBrew)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, Logic.NOT(self.checkTinderbox)), self.askKlankForTinderbox)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued), self.pickUpBucket)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkDollImbued), self.returnToDwarfs)
    :addStep(Logic.AND(self.checkIbansShadow), self.useShadowOnDoll)
    :addStep(
      Logic.AND(self.checkIsInFinalArea, self.checkAmuletHolthion, self.checkAmuletDoomion, self.checkAmuletOthanian),
      self.takeIbansShadow
    )
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkAmuletHolthion, self.checkAmuletDoomion), self.getLastAmulet)
    :addStep(self.checkIsInFinalArea, self.killFirstDemons)
    :addStep(Logic.AND(self.checkIsInDwarfCavern), self.goBackUpToIbansCavern)
  self.useDollOnWell = LocStep:new(self, "Right-click USE the doll on the well.", loc.templeWell.id, loc.templeWell.loc, self.dollToUse)
    :addCoords({ loc.templeWell.loc })
    :addIcon(id.Obj.IBANDOLL)
    :addRecommended(self.rewardSlots)
  self.goDestroyDoll = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(Logic.AND(self.checkIsInTemple), self.useDollOnWell)
    :addStep(Logic.AND(self.needsDoll, Logic.OR(self.checkIsInFinalArea, self.checkIsInDwarfCavern)), self.replaceDoll)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkRobeBottom, self.checkRobeTop), self.enterTemple)
    :addStep(self.checkIsInFinalArea, self.getRobes)
    :addStep(self.checkIsInDwarfCavern, self.goUpNorthWest)
  self.talkToKingLathasAfterTemple = NpcStep:new(self, "Return to King Lathas to finish the quest.", npc.kingLathas.id, npc.kingLathas.loc)
  self.goUpToLathasToFinish =
    LocStep
      :new(self, "Return to Ardougne Castle and climb the stairs to King Lathas.", loc.castleStairsBottom.id, loc.castleStairsBottom.loc)
      :addCoords({ loc.castleStairsBottom.loc })
      :addTele()
  self.wrappingUp = ConditionalStep:new(self, self.goUpToLathasToFinish):addStep(self.checkInCastleFloor2, self.talkToKingLathasAfterTemple)
  self.descendCave:addRoute({
    wp(2174, 4725, 1),
    wp(2172, 4722, 1),
    wp(2171, 4614, 1),
    wp(2173, 4598, 1),
    wp(2173, 4556, 1),
    wp(2165, 4548, 1),
    wp(2150, 4546, 1),
  }, true)
  local niloofRoute = {
    wp(2336, 9794, 0),
    wp(2336, 9803, 0),
    wp(2329, 9810, 0),
    wp(2328, 9813, 0),
    wp(2320, 9813, 0),
    wp(2315, 9817, 0),
    wp(2313, 9817, 0),
    wp(2313, 9807, 0),
  }
  self.talkToNiloof:addRoute(niloofRoute, true)
  self.askNiloofForDoll:addRoute(niloofRoute, true)
  self.askNiloofAfterFall:addRoute({
    wp(2333, 9866, 0),
    wp(2331, 9861, 0),
    wp(2323, 9853, 0),
    wp(2320, 9824, 0),
    wp(2313, 9817, 0),
    wp(2313, 9807, 0),
  }, true)
  self.climbUpAfterFall:addRoute({ wp(2333, 9866, 0), wp(2335, 9833, 0), wp(2337, 9831, 0), wp(2336, 9794, 0) }, true)
  self.climbUpFromCamp:addRoute({
    wp(2313, 9807, 0),
    wp(2313, 9817, 0),
    wp(2316, 9817, 0),
    wp(2323, 9813, 0),
    wp(2328, 9813, 0),
    wp(2330, 9809, 0),
    wp(2336, 9801, 0),
    wp(2336, 9794, 0),
  }, true)
  local catRoute = {
    wp(2150, 4546, 1),
    wp(2165, 4548, 1),
    wp(2171, 4555, 1),
    wp(2173, 4563, 1),
    wp(2172, 4580, 1),
    wp(2169, 4582, 1),
    wp(2159, 4582, 1),
    wp(2155, 4582, 1),
    wp(2150, 4583, 1),
    wp(2146, 4583, 1),
    wp(2144, 4583, 1),
    wp(2143, 4587, 1),
    wp(2143, 4593, 1),
    wp(2142, 4593, 1),
    wp(2142, 4595, 1),
    wp(2136, 4595, 1),
    wp(2136, 4592, 1),
    wp(2133, 4592, 1),
    wp(2131, 4602, 1),
  }
  self.crossToCat:addRoute(catRoute, true)
  self.pickUpWitchsCat:addRoute(catRoute, true)
  local witchRoute = {
    wp(2131, 4602, 1),
    wp(2133, 4592, 1),
    wp(2136, 4592, 1),
    wp(2136, 4595, 1),
    wp(2142, 4595, 1),
    wp(2143, 4591, 1),
    wp(2143, 4585, 1),
    wp(2144, 4585, 1),
    wp(2144, 4583, 1),
    wp(2146, 4583, 1),
    wp(2150, 4583, 1),
    wp(2151, 4583, 1),
    wp(2152, 4579, 1),
    wp(2149, 4579, 1),
    wp(2149, 4575, 1),
    wp(2154, 4571, 1),
    wp(2159, 4570, 1),
    wp(2159, 4566, 1),
    wp(2158, 4566, 1),
  }
  self.crossEastBridge:addRoute({
    wp(2150, 4546, 1),
    wp(2165, 4548, 1),
    wp(2171, 4555, 1),
    wp(2173, 4563, 1),
    wp(2172, 4580, 1),
    wp(2169, 4582, 1),
    wp(2159, 4582, 1),
    wp(2155, 4582, 1),
  }, true)
  self.crossToWitch:addRoute(witchRoute, true)
  self.useCatOnDoor:addRoute(witchRoute, true)
  self.crossToDemons:addRoute({
    wp(2158, 4566, 1),
    wp(2159, 4566, 1),
    wp(2159, 4570, 1),
    wp(2152, 4572, 1),
    wp(2149, 4575, 1),
    wp(2149, 4579, 1),
    wp(2152, 4579, 1),
    wp(2151, 4583, 1),
    wp(2150, 4583, 1),
    wp(2146, 4583, 1),
    wp(2142, 4582, 1),
    wp(2142, 4565, 1),
    wp(2142, 4561, 1),
    wp(2142, 4556, 1),
    wp(2134, 4556, 1),
    wp(2133, 4555, 1),
  }, true)
  self.crossToOthainian:addRoute({ wp(2135, 4566, 1), wp(2129, 4566, 1), wp(2125, 4566, 1), wp(2124, 4565, 1), wp(2124, 4563, 1) }, true)
  local chestRoute = {
    wp(2124, 4563, 1),
    wp(2124, 4566, 1),
    wp(2125, 4566, 1),
    wp(2129, 4566, 1),
    wp(2134, 4567, 1),
    wp(2136, 4570, 1),
    wp(2136, 4577, 1),
  }
  self.crossBackToChest:addRoute(chestRoute, true)
  self.searchDoomionsChest:addRoute(chestRoute, true)
  local dwarfsRoute = {
    wp(2136, 4577, 1),
    wp(2135, 4557, 1),
    wp(2138, 4556, 1),
    wp(2142, 4556, 1),
    wp(2142, 4561, 1),
    wp(2142, 4565, 1),
    wp(2142, 4582, 1),
    wp(2146, 4583, 1),
    wp(2150, 4583, 1),
    wp(2155, 4582, 1),
    wp(2159, 4582, 1),
    wp(2170, 4582, 1),
    wp(2171, 4580, 1),
    wp(2173, 4566, 1),
    wp(2172, 4555, 1),
    wp(2165, 4548, 1),
    wp(2150, 4546, 1),
  }
  self.returnToDwarfs:addRoute(dwarfsRoute, true)
  self.returnForDoll:addRoute(dwarfsRoute, true)
  self.talkToKlankAfterFall:addRoute({
    wp(2333, 9866, 0),
    wp(2331, 9861, 0),
    wp(2323, 9853, 0),
    wp(2320, 9824, 0),
    wp(2313, 9817, 0),
    wp(2313, 9811, 0),
    wp(2315, 9809, 0),
    wp(2322, 9805, 0),
  }, true)
  self.talkToKlankForGauntlets:addRoute({
    wp(2336, 9794, 0),
    wp(2336, 9803, 0),
    wp(2329, 9810, 0),
    wp(2328, 9813, 0),
    wp(2320, 9813, 0),
    wp(2315, 9817, 0),
    wp(2313, 9817, 0),
    wp(2313, 9811, 0),
    wp(2315, 9809, 0),
    wp(2322, 9805, 0),
  }, true)
  self.pickUpBucket:addRoute({ wp(2322, 9805, 0), wp(2313, 9803, 0), wp(2312, 9801, 0), wp(2309, 9801, 0) }, true)
  self.useBucketOnBrew:addRoute({
    wp(2309, 9801, 0),
    wp(2312, 9801, 0),
    wp(2313, 9803, 0),
    wp(2325, 9801, 0),
    wp(2325, 9800, 0),
    wp(2326, 9800, 0),
  }, true)
  local tombRoute = {
    wp(2326, 9800, 0),
    wp(2320, 9804, 0),
    wp(2313, 9812, 0),
    wp(2313, 9817, 0),
    wp(2316, 9817, 0),
    wp(2323, 9813, 0),
    wp(2344, 9813, 0),
    wp(2347, 9810, 0),
    wp(2357, 9804, 0),
  }
  self.useBrewOnTomb:addRoute(tombRoute, true)
  self.useTinderboxOnTomb:addRoute(tombRoute, true)
  self.searchBurntTomb:addRoute(tombRoute, true)
  self.killKalrag:addRoute({
    wp(2357, 9804, 0),
    wp(2348, 9817, 0),
    wp(2347, 9821, 0),
    wp(2346, 9845, 0),
    wp(2345, 9847, 0),
    wp(2345, 9857, 0),
    wp(2343, 9859, 0),
    wp(2346, 9889, 0),
    wp(2348, 9892, 0),
    wp(2354, 9904, 0),
    wp(2356, 9912, 0),
  }, true)
  self.ascendAfterFall:addRoute({ wp(2333, 9866, 0), wp(2312, 9907, 0), wp(2309, 9908, 0), wp(2309, 9915, 0), wp(2305, 9915, 0) }, true)
  self.ascendToHalfSoulless:addRoute({
    wp(2356, 9912, 0),
    wp(2352, 9898, 0),
    wp(2346, 9886, 0),
    wp(2345, 9880, 0),
    wp(2337, 9881, 0),
    wp(2317, 9898, 0),
    wp(2312, 9907, 0),
    wp(2309, 9908, 0),
    wp(2309, 9915, 0),
    wp(2305, 9915, 0),
  }, true)
  self.searchCage:addRoute({
    wp(2113, 4729, 1),
    wp(2114, 4729, 1),
    wp(2116, 4708, 1),
    wp(2116, 4687, 1),
    wp(2118, 4686, 1),
    wp(2120, 4686, 1),
    wp(2124, 4686, 1),
    wp(2128, 4687, 1),
    wp(2129, 4695, 1),
    wp(2129, 4697, 1),
    wp(2133, 4698, 1),
    wp(2138, 4698, 1),
    wp(2138, 4699, 1),
    wp(2140, 4699, 1),
    wp(2140, 4702, 1),
    wp(2136, 4702, 1),
  }, true)
  self.crossNorthWestBridge:addRoute({
    wp(2113, 4729, 1),
    wp(2114, 4729, 1),
    wp(2116, 4708, 1),
    wp(2116, 4687, 1),
    wp(2118, 4686, 1),
    wp(2120, 4686, 1),
    wp(2124, 4686, 1),
  }, true)
  self.crossToDisciples:addRoute({
    wp(2136, 4702, 1),
    wp(2140, 4702, 1),
    wp(2140, 4699, 1),
    wp(2135, 4698, 1),
    wp(2131, 4698, 1),
    wp(2131, 4697, 1),
    wp(2129, 4697, 1),
    wp(2129, 4691, 1),
    wp(2128, 4691, 1),
    wp(2128, 4686, 1),
    wp(2130, 4685, 1),
    wp(2132, 4686, 1),
    wp(2134, 4686, 1),
    wp(2134, 4689, 1),
    wp(2140, 4689, 1),
    wp(2140, 4685, 1),
    wp(2152, 4685, 1),
    wp(2153, 4681, 1),
    wp(2153, 4678, 1),
    wp(2155, 4676, 1),
    wp(2160, 4676, 1),
    wp(2160, 4670, 1),
    wp(2165, 4670, 1),
    wp(2165, 4667, 1),
    wp(2162, 4667, 1),
    wp(2162, 4666, 1),
    wp(2162, 4662, 1),
    wp(2161, 4657, 1),
    wp(2161, 4653, 1),
    wp(2163, 4653, 1),
    wp(2163, 4649, 1),
  }, true)
  self.enterTemple:addRoute({ wp(2163, 4649, 1), wp(2163, 4653, 1), wp(2159, 4653, 1), wp(2159, 4649, 1), wp(2145, 4648, 1) }, true)
  self.climbNorthernRockslide1:addRoute({ wp(2496, 9715, 0), wp(2486, 9719, 0), wp(2480, 9719, 0), wp(2479, 9721, 0) }, true)
  self.climbNorthernRockslide2:addRoute({ wp(2485, 9722, 0), wp(2484, 9724, 0), wp(2479, 9724, 0) }, true)
  self.climbNorthernRockslide3:addRoute({ wp(2477, 9721, 0), wp(2475, 9723, 0), wp(2468, 9723, 0) }, true)
  self.climbNorthernRockslide4:addRoute({ wp(2466, 9723, 0), wp(2464, 9722, 0), wp(2460, 9721, 0) }, true)
  self.climbOverRockslide2:addRoute({ wp(2480, 9712, 0), wp(2480, 9710, 0), wp(2472, 9706, 0) }, true)
  self.climbOverRockslide3:addRoute({ wp(2470, 9706, 0), wp(2466, 9706, 0), wp(2458, 9709, 0), wp(2458, 9711, 0) }, true)
  self.collectPlank:addRoute({ wp(2442, 9716, 0), wp(2438, 9715, 0), wp(2435, 9715, 0), wp(2434, 9717, 0), wp(2435, 9725, 0) }, true)
  self.crossThePit:addRoute({ wp(2441, 9716, 0), wp(2435, 9713, 0), wp(2435, 9703, 0), wp(2440, 9699, 0), wp(2462, 9699, 0) }, true)
  self.climbOverRockslide4:addRoute({
    wp(2466, 9699, 0),
    wp(2471, 9696, 0),
    wp(2478, 9700, 0),
    wp(2485, 9702, 0),
    wp(2488, 9701, 0),
    wp(2491, 9692, 0),
  }, true)
  self.climbOverRockslide5:addRoute({ wp(2491, 9690, 0), wp(2491, 9689, 0), wp(2487, 9679, 0), wp(2483, 9679, 0) }, true)
  self.passTrap1:addRoute({ wp(2464, 9675, 0), wp(2457, 9674, 0), wp(2453, 9677, 0), wp(2446, 9678, 0), wp(2444, 9677, 0) }, true)
  self.passTrapsAgain:addRoute({
    wp(2464, 9675, 0),
    wp(2457, 9674, 0),
    wp(2453, 9677, 0),
    wp(2449, 9678, 0),
    wp(2434, 9676, 0),
    wp(2429, 9676, 0),
  }, true)
  self.plankRock1:addRoute({ wp(2429, 9676, 0), wp(2420, 9674, 0), wp(2418, 9680, 0) }, true)
  self.collectOrb2:addRoute({
    wp(2416, 9698, 0),
    wp(2416, 9689, 0),
    wp(2418, 9686, 0),
    wp(2418, 9681, 0),
    wp(2417, 9679, 0),
    wp(2404, 9680, 0),
    wp(2402, 9681, 0),
    wp(2385, 9685, 0),
  }, true)
  self.collectOrb3:addRoute({
    wp(2385, 9685, 0),
    wp(2394, 9684, 0),
    wp(2403, 9680, 0),
    wp(2409, 9680, 0),
    wp(2412, 9678, 0),
    wp(2410, 9674, 0),
    wp(2399, 9675, 0),
    wp(2396, 9677, 0),
    wp(2394, 9676, 0),
    wp(2386, 9677, 0),
  }, true)
  self.collectOrb4:addRoute({
    wp(2386, 9677, 0),
    wp(2392, 9676, 0),
    wp(2396, 9677, 0),
    wp(2399, 9675, 0),
    wp(2410, 9674, 0),
    wp(2414, 9671, 0),
    wp(2411, 9666, 0),
    wp(2392, 9668, 0),
    wp(2382, 9668, 0),
  }, true)
  self.passTrapsToFurnace:addRoute({
    wp(2382, 9668, 0),
    wp(2392, 9668, 0),
    wp(2411, 9666, 0),
    wp(2414, 9670, 0),
    wp(2428, 9676, 0),
    wp(2433, 9676, 0),
    wp(2449, 9678, 0),
    wp(2453, 9681, 0),
    wp(2453, 9683, 0),
  }, true)
  self.climbDownWell:addRoute({ wp(2429, 9676, 0), wp(2421, 9674, 0), wp(2419, 9675, 0) }, true)
  self.pickCellLock:addRoute(
    { wp(2423, 9660, 0), wp(2423, 9657, 0), wp(2420, 9653, 0), wp(2403, 9652, 0), wp(2397, 9655, 0), wp(2393, 9655, 0) },
    true
  )
  self.pickCellLockAgain:addRoute({ wp(2373, 9642, 0), wp(2372, 9647, 0), wp(2373, 9653, 0), wp(2379, 9655, 0), wp(2393, 9655, 0) }, true)
  self.crossLedge:addRoute({
    wp(2392, 9646, 0),
    wp(2392, 9645, 0),
    wp(2387, 9645, 0),
    wp(2381, 9646, 0),
    wp(2377, 9644, 0),
    wp(2375, 9644, 0),
  }, true)
  self.navigateMaze:addRoute({
    wp(2374, 9638, 0),
    wp(2374, 9634, 0),
    wp(2384, 9634, 0),
    wp(2384, 9631, 0),
    wp(2389, 9631, 0),
    wp(2389, 9627, 0),
    wp(2395, 9627, 0),
    wp(2395, 9632, 0),
    wp(2403, 9632, 0),
    wp(2403, 9637, 0),
    wp(2418, 9637, 0),
  }, true)
  self.pickShortcutLock:addRoute({ wp(2374, 9638, 0), wp(2372, 9626, 0), wp(2375, 9624, 0), wp(2376, 9620, 0), wp(2379, 9619, 0) }, true)
  self.crossShortcutSwamp:addRoute({
    wp(2381, 9619, 0),
    wp(2393, 9619, 0),
    wp(2393, 9618, 0),
    wp(2395, 9618, 0),
    wp(2396, 9619, 0),
    wp(2400, 9619, 0),
    wp(2400, 9620, 0),
    wp(2403, 9620, 0),
  }, true)
  self.crossBackToMaze:addRoute({ wp(2406, 9635, 0), wp(2406, 9634, 0), wp(2410, 9634, 0), wp(2410, 9632, 0), wp(2407, 9632, 0) }, true)
  self.goThroughPipe:addRoute({ wp(2418, 9637, 0), wp(2422, 9630, 0), wp(2422, 9607, 0), wp(2419, 9605, 0) }, true)
  self.goThroughPipeAfterShortcut:addRoute(
    { wp(2405, 9620, 0), wp(2419, 9620, 0), wp(2422, 9617, 0), wp(2422, 9607, 0), wp(2419, 9605, 0) },
    true
  )
  self.searchUnicornCage:addRoute({ wp(2412, 9605, 0), wp(2403, 9607, 0), wp(2400, 9607, 0), wp(2397, 9605, 0) }, true)
  self.useRailingOnBoulder:addRoute({
    wp(2397, 9605, 0),
    wp(2400, 9607, 0),
    wp(2403, 9607, 0),
    wp(2405, 9606, 0),
    wp(2408, 9603, 0),
    wp(2408, 9599, 0),
    wp(2405, 9595, 0),
    wp(2398, 9595, 0),
  }, true)
  self.searchUnicornCageAgain:addRoute({
    wp(2373, 9595, 0),
    wp(2378, 9594, 0),
    wp(2383, 9598, 0),
    wp(2383, 9603, 0),
    wp(2381, 9605, 0),
    wp(2375, 9604, 0),
    wp(2374, 9605, 0),
  }, true)
  self.leaveUnicornArea:addRoute({ wp(2387, 9605, 0), wp(2381, 9605, 0), wp(2378, 9607, 0), wp(2376, 9610, 0) }, true)
  self.walkToKnights:addRoute({
    wp(2371, 9666, 0),
    wp(2371, 9667, 0),
    wp(2375, 9689, 0),
    wp(2387, 9703, 0),
    wp(2387, 9704, 0),
    wp(2392, 9706, 0),
    wp(2401, 9703, 0),
    wp(2414, 9707, 0),
    wp(2420, 9706, 0),
    wp(2423, 9710, 0),
    wp(2424, 9714, 0),
  }, true)
  self.plankRock4:addRoute({ wp(2425, 9719, 0), wp(2425, 9721, 0), wp(2421, 9722, 0), wp(2409, 9721, 0), wp(2407, 9719, 0) }, true)
  self.useItemsOnWell:addRoute({
    wp(2425, 9719, 0),
    wp(2424, 9722, 0),
    wp(2410, 9721, 0),
    wp(2406, 9719, 0),
    wp(2403, 9721, 0),
    wp(2397, 9722, 0),
    wp(2393, 9720, 0),
    wp(2375, 9718, 0),
  }, true)
  self.lathasRow = DetailedStep:new(self, "Talk to King Lathas in Ardougne Castle.")
    :addSubSteps(self.goToArdougneCastleFloor2, self.talkToKingLathas)
  self.suppliesRow = DetailedStep:new(self, "Head to West Ardougne and buy any missing supplies from Chadwell."):addSubSteps(
    self.goDownCastleStairs,
    self.takeSpade,
    self.enterWestArdougne,
    self.tradeChadwell,
    self.buyRope,
    self.buyLongbow,
    self.buyTinderbox,
    self.buyArrows
  )
  self.toBridgeRow = DetailedStep:new(self, "Make your way to Koftik at the bridge."):addSubSteps(
    self.enterTheDungeon,
    self.leaveFallArea,
    self.climbNorthernRockslide1,
    self.climbNorthernRockslide2,
    self.climbNorthernRockslide3,
    self.climbNorthernRockslide4,
    self.climbOverRockslide2,
    self.climbOverRockslide3
  )
  self.bridgeRow = DetailedStep:new(self, "Lower the bridge."):addSubSteps(self.bridgePuzzle)
  self.pitRow = DetailedStep:new(self, "Cross the pit with a rope."):addSubSteps(self.collectPlank, self.crossThePit)
  self.gridRow =
    DetailedStep:new(self, "Cross the grid.")
      :addSubSteps(self.climbOverRockslide4, self.climbOverRockslide5, self.gridPuzzle, self.climbOutOfGridPit, self.pullLeverAfterGrid)
  self.trapsRow = DetailedStep:new(self, "Get past the spear traps.")
    :addSubSteps(self.passTrap1, self.passTrap2, self.passTrap3, self.passTrap4, self.passTrap5, self.passTrapsAgain)
  self.orbsRow = DetailedStep:new(self, "Collect the four orbs of light."):addSubSteps(self.orbPuzzle)
  self.furnaceRow = DetailedStep:new(self, "Destroy the orbs in the furnace."):addSubSteps(self.passTrapsToFurnace, self.orbsToFurnace)
  self.cellRow = DetailedStep:new(self, "Dig your way through the cell.")
    :addSubSteps(self.pickCellLock, self.pickCellLockAgain, self.digMud)
  self.ledgeRow = DetailedStep:new(self, "Cross the ledge and the bridges."):addSubSteps(
    self.crossLedge,
    self.mazePuzzle,
    self.pickShortcutLock,
    self.crossShortcutSwamp,
    self.goThroughPipe,
    self.goThroughPipeAfterShortcut
  )
  self.unicornRow = DetailedStep:new(self, "Destroy something innocent and pure.")
    :addSubSteps(self.searchUnicornCage, self.useRailingOnBoulder)
  self.hornRow = DetailedStep:new(self, "Take the unicorn horn."):addSubSteps(self.searchUnicornCageAgain)
  self.paladinsRow = DetailedStep:new(self, "Kill the three paladins for their badges.")
    :addSubSteps(self.leaveUnicornArea, self.walkToKnights, self.killPaladins)
  self.wellRow = DetailedStep:new(self, "Use the badges and horn on the well, then open the door.")
    :addSubSteps(self.plankRock4, self.useItemsOnWell, self.openIbansDoor)
  self.niloofRow = DetailedStep:new(self, "Talk to Niloof."):addSubSteps(self.descendCave, self.talkToNiloof)
  self.witchRow = DetailedStep:new(self, "Get the cat and search the witch's chest.")
    :addSubSteps(self.goBackUpToIbansCavern, self.getCat, self.distractWitch, self.lootWitchsChest)
  self.demonsRow = DetailedStep:new(self, "Kill the demons and take Iban's shadow.")
    :addSubSteps(self.killFirstDemons, self.getLastAmulet, self.takeIbansShadow, self.useShadowOnDoll, self.replaceDoll)
  self.gauntletsRow = DetailedStep:new(self, "Get Klank's gauntlets.")
    :addSubSteps(self.returnToDwarfs, self.talkToKlankForGauntlets, self.talkToKlankAfterFall)
  self.tombRow = DetailedStep:new(self, "Burn Iban's tomb for his ashes."):addSubSteps(
    self.askKlankForTinderbox,
    self.pickUpBucket,
    self.useBucketOnBrew,
    self.useBrewOnTomb,
    self.useTinderboxOnTomb,
    self.searchBurntTomb,
    self.useAshOnDoll
  )
  self.kalragRow = DetailedStep:new(self, "Kill Kalrag."):addSubSteps(self.killKalrag)
  self.doveRow = DetailedStep:new(self, "Take Iban's dove."):addSubSteps(self.goUpNorthWest, self.takeDove, self.useDoveOnDoll)
  self.templeRow = DetailedStep:new(self, "Use the doll on the well in the temple.")
    :addSubSteps(self.getRobes, self.enterTemple, self.useDollOnWell)
  self.finishRow = DetailedStep:new(self, "Report to King Lathas."):addSubSteps(self.goUpToLathasToFinish, self.talkToKingLathasAfterTemple)
end

---@return table<integer, Step>
function UndergroundPass:loadSteps()
  return {
    [0] = self.beginQuest,
    [1] = self.crossTheBridge,
    [2] = self.travelThroughUpperPass,
    [3] = self.travelThroughPassSection3,
    [4] = self.killedAUnicorn,
    [5] = self.talkingToNiloof,
    [6] = self.theWitch,
    [7] = self.imbuingTheDoll,
    [8] = self.goDestroyDoll,
    [9] = self.wrappingUp,
  }
end

---@return Requirement[]
function UndergroundPass:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function UndergroundPass:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function UndergroundPass:getSkillRequirements() return { SkillRequirement:new(SkillType.RANGED, 25, false) } end

function UndergroundPass:getCombatRequirements()
  return {
    Combat:new("Sir Jerro", npc.sirJerro.id, 81),
    Combat:new("Sir Carl", npc.sirCarl.id, 81),
    Combat:new("Sir Harry", npc.sirHarry.id, 81),
    Combat:new("Holthion", npc.holthion.id, 78),
    Combat:new("Doomion", npc.doomion.id, 78),
    Combat:new("Othainian", npc.othainian.id, 78),
    Combat:new("Kalrag", npc.kalrag.id, 81),
    Combat:new("Disciple of Iban", npc.disciple.id, 44),
  }
end

---@return Section[]
function UndergroundPass:getSections()
  return {
    Section:new("Starting out", { self.lathasRow, self.suppliesRow, self.talkToKoftik }, { self.supplySlots }, { self.spareRopes }),
    Section:new("The bridge", { self.toBridgeRow, self.bridgeRow }, {
      self.rope,
      self.bowNotCrossbow,
      self.oneArrow,
      self.spade,
      self.plankToBring,
      self.bucketToBring,
      self.tinderboxTinderbox,
      self.dungeonSlots,
    }, { self.combatEquipment, self.spareRopes }),
    Section:new("The expedition", {
      self.pitRow,
      self.gridRow,
      self.trapsRow,
      self.orbsRow,
      self.furnaceRow,
      self.climbDownWell,
    }, { self.rope, self.plankToBring, self.orbSlots }, { self.spareRopes }),
    Section:new("Descent into madness", { self.cellRow, self.ledgeRow, self.unicornRow, self.hornRow }, { self.spade, self.freeSlot }, {}),
    Section:new(
      "The paladins",
      { self.paladinsRow, self.wellRow },
      { self.plank, self.unicornHorn, self.badgeSlots },
      { self.combatEquipment }
    ),
    Section:new("Iban's cavern", {
      self.niloofRow,
      self.witchRow,
      self.demonsRow,
      self.gauntletsRow,
      self.tombRow,
      self.kalragRow,
      self.doveRow,
    }, { self.bucketToBring, self.tinderboxToBring, self.dungeonSlots }, { self.combatEquipment }),
    Section:new("Iban's temple", { self.templeRow, self.finishRow }, { self.dollOfIban }, { self.combatEquipment, self.rewardSlots }),
  }
end

---@return Reward[]
function UndergroundPass:getRewards()
  return {
    Reward:questPoints(5),
    Reward:experience(SkillType.AGILITY, 3000),
    Reward:experience(SkillType.ATTACK, 3000),
    Reward:item("Iban's Staff", 1, id.Obj.IBANSTAFF),
    Reward:item("Death runes", 15, id.Obj.DEATHRUNE),
    Reward:item("Fire runes", 30, id.Obj.FIRERUNE),
  }
end

return UndergroundPass
