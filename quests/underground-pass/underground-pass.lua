local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone
local KOFTIKS = {
  id.NPC.CAVEGUIDE1,
  id.NPC.CAVEGUIDE1_VIS,
  id.NPC.CAVEGUIDE2,
  id.NPC.CAVEGUIDE3,
  id.NPC.CAVEGUIDE5,
  id.NPC.CAVEGUIDE6,
  id.NPC.CAVEGUIDE7,
}

---@class UndergroundPass: QuestHelper
local UndergroundPass = QuestHelper:new("Underground Pass", "UNDERGROUND_PASS")

---@return nil
function UndergroundPass:setupZones()
  self.castleFloor2 = Zone:new(wp(2568, 3283, 1), wp(2591, 3310, 1))
  self.westArdougne0 = Zone:new(wp(2433, 3264, 0), wp(2557, 3337, 0))
  self.westArdougne1 = Zone:new(wp(2433, 3264, 1), wp(2557, 3337, 1))
  self.westArdougne2 = Zone:new(wp(2433, 3264, 2), wp(2557, 3337, 2))
  self.inFallArea = Zone:new(wp(2440, 9628, 0), wp(2486, 9657, 0))
  self.entranceTunnel = Zone:new(wp(2473, 9713, 0), wp(2500, 9718, 0))
  self.northernRouteEntrance = Zone:new(wp(2479, 9719, 0), wp(2500, 9721, 0))
  self.northernEastPassage = Zone:new(wp(2479, 9722, 0), wp(2490, 9728, 0))
  self.northernMiddlePassage = Zone:new(wp(2468, 9719, 0), wp(2478, 9728, 0))
  self.northernWestPassage = Zone:new(wp(2457, 9720, 0), wp(2467, 9728, 0))
  self.bridgeNorthernLanding = Zone:new(wp(2457, 9719, 0), wp(2467, 9719, 0))
  self.firstRockslidePassage = Zone:new(wp(2471, 9705, 0), wp(2481, 9712, 0))
  self.secondRockslidePassage = Zone:new(wp(2457, 9704, 0), wp(2470, 9712, 0))
  self.bridgeShootingRoom = Zone:new(wp(2445, 9719, 0), wp(2456, 9727, 0))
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
  self.afterMaze = Zone:new(wp(2416, 9597, 0), wp(2432, 9645, 0))
  self.afterMazeShortcut = Zone:new(wp(2404, 9615, 0), wp(2420, 9624, 0))
  self.inMaze1 = Zone:new(wp(2369, 9616, 0), wp(2415, 9638, 0))
  self.inMaze2 = Zone:new(wp(2398, 9639, 0), wp(2404, 9646, 0))
  self.beforeLedge = Zone:new(wp(2374, 9639, 0), wp(2395, 9647, 0))
  self.insideCell = Zone:new(wp(2392, 9650, 0), wp(2394, 9654, 0))
  self.inUnicornArea = Zone:new(wp(2391, 9586, 0), wp(2415, 9612, 0))
  self.inUndergroundSection3 = Zone:new(wp(2365, 9590, 0), wp(2430, 9661, 0))
  self.inKnightsArea1 = Zone:new(wp(2369, 9666, 0), wp(2379, 9728, 0))
  self.inKnightsArea2 = Zone:new(wp(2379, 9693, 0), wp(2413, 9728, 0))
  self.inKnightsArea3 = Zone:new(wp(2414, 9705, 0), wp(2429, 9728, 0))
  self.beforeIbansDoor = Zone:new(wp(2367, 9709, 0), wp(2386, 9727, 0))
  self.inUnicornArea2 = Zone:new(wp(2366, 9586, 0), wp(2390, 9612, 0))
  self.inDwarfCavern = Zone:new(wp(2304, 9789, 0), wp(2365, 9921, 0))
  self.inFinalArea = Zone:new(wp(2110, 4544, 1), wp(2177, 4739, 1))
  self.inTemple = Zone:new(wp(2132, 4641, 1), wp(2143, 4654, 1))
  self.inPostIbanArea = Zone:new(wp(2439, 9603, 0), wp(2491, 9615, 0))
end

---@return nil
function UndergroundPass:setupRequirements()
  self.questAccepted = VarRequirement:new("UPASS_STARTED_QUEST", 1, "==")
  self.checkInCastleFloor2 = ZoneRequirement:new(self.castleFloor2)
  self.checkInWestArdougne =
    Logic.OR(ZoneRequirement:new(self.westArdougne0), ZoneRequirement:new(self.westArdougne1), ZoneRequirement:new(self.westArdougne2))
  self.checkIsInFallArea = ZoneRequirement:new(self.inFallArea)
  self.checkIsAtNorthernEntrance = ZoneRequirement:new(self.northernRouteEntrance)
  self.checkIsInNorthernEastPassage = ZoneRequirement:new(self.northernEastPassage)
  self.checkIsInNorthernMiddlePassage = ZoneRequirement:new(self.northernMiddlePassage)
  self.checkIsInNorthernWestPassage = ZoneRequirement:new(self.northernWestPassage)
  self.checkIsBeforeRockslide1 = ZoneRequirement:new(self.entranceTunnel)
  self.checkIsBeforeRockslide2 = ZoneRequirement:new(self.firstRockslidePassage)
  self.checkIsBeforeRockslide3 = ZoneRequirement:new(self.secondRockslidePassage)
  self.bowNotCrossbowEquipped = ItemRequirement:new("Bow (not crossbow)", {
    id.Obj.SHORTBOW,
    id.Obj.LONGBOW,
    id.Obj.OAK_SHORTBOW,
    id.Obj.OAK_LONGBOW,
    id.Obj.WILLOW_SHORTBOW,
    id.Obj.WILLOW_LONGBOW,
    id.Obj.MAPLE_SHORTBOW,
    id.Obj.MAPLE_LONGBOW,
    id.Obj.YEW_SHORTBOW,
    id.Obj.YEW_LONGBOW,
    id.Obj.MAGIC_SHORTBOW,
    id.Obj.MAGIC_LONGBOW,
  }, 1):equipped()
  self.litArrowEquipped = ItemRequirement:new("Lit arrow", {
    id.Obj.LITARROW,
    id.Obj.IRON_LITARROW,
    id.Obj.STEEL_LITARROW,
    id.Obj.MITHRIL_LITARROW,
    id.Obj.ADAMANT_LITARROW,
    id.Obj.RUNE_LITARROW,
  }, 1):equipped()
  self.checkIsNorthEastOfBridge = ZoneRequirement:new(self.bridgeShootingRoom)
  self.checkIsBeforeBridge = ZoneRequirement:new({ self.bridgeCamp, self.bridgeNorthernLanding })
  self.checkLitArrow = ItemRequirement:new("Lit Arrow", {
    id.Obj.LITARROW,
    id.Obj.IRON_LITARROW,
    id.Obj.STEEL_LITARROW,
    id.Obj.MITHRIL_LITARROW,
    id.Obj.ADAMANT_LITARROW,
    id.Obj.RUNE_LITARROW,
  }, 1):includeWorn()
  self.fireArrow = ItemRequirement:new("Fire Arrow", {
    id.Obj.UNLITARROW,
    id.Obj.IRON_UNLITARROW,
    id.Obj.STEEL_UNLITARROW,
    id.Obj.MITHRIL_UNLITARROW,
    id.Obj.ADAMANT_UNLITARROW,
    id.Obj.RUNE_UNLITARROW,
  }, 1):setHighlightInInventory(true)
  self.tinderbox = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX, 1):setHighlightInInventory(true):includeToolBelt("TOOLBELT_TINDERBOX")
  self.checkFireArrow = ItemRequirement:new("Fire Arrow", {
    id.Obj.UNLITARROW,
    id.Obj.IRON_UNLITARROW,
    id.Obj.STEEL_UNLITARROW,
    id.Obj.MITHRIL_UNLITARROW,
    id.Obj.ADAMANT_UNLITARROW,
    id.Obj.RUNE_UNLITARROW,
  }, 1):includeWorn()
  self.oilyCloth = ItemRequirement:new("Oily Cloth", id.Obj.DAMP_CLOTH, 1):setHighlightInInventory(true)
  self.arrowsMetalUnpoisoned = ItemRequirement:new(
    "Arrows (metal)",
    { id.Obj.BRONZE_ARROW, id.Obj.IRON_ARROW, id.Obj.STEEL_ARROW, id.Obj.MITHRIL_ARROW, id.Obj.ADAMANT_ARROW, id.Obj.RUNE_ARROW },
    1
  ):setHighlightInInventory(true)
  self.checkOilyCloth = ItemRequirement:new("Oily Cloth", { id.Obj.DAMP_CLOTH }, 1):includeWorn()
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE, 1)
  self.needsRope = Logic.NOR(self.rope)
  self.arrows = ItemRequirement:new(
    "Arrows (metal)",
    { id.Obj.BRONZE_ARROW, id.Obj.IRON_ARROW, id.Obj.STEEL_ARROW, id.Obj.MITHRIL_ARROW, id.Obj.ADAMANT_ARROW, id.Obj.RUNE_ARROW },
    1
  )
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE, 1):includeToolBelt("TOOLBELT_SPADE")
  self.plank = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 1)
  self.bucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY, 1)
  self.tinderboxTinderbox = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX, 1):includeToolBelt("TOOLBELT_TINDERBOX")
  self.checkPlank = ItemRequirement:new("Plank", { id.Obj.WOODPLANK }, 1):includeWorn()
  self.ropeRope = ItemRequirement:new("Rope", id.Obj.ROPE, 1):setHighlightInInventory(true)
  self.checkIsBeforeThePit = ZoneRequirement:new({ self.plankRoom, self.bridgeWestPath, self.bridgeWestAlcove, self.pitWestApproach })
  self.checkIsAfterThePit = ZoneRequirement:new({ self.pitEastApproach, self.pitSouthernLedge, self.pitEastPassage })
  self.checkIsBeforeTheGrid = ZoneRequirement:new(self.easternRockslidePassage)
  self.checkIsAtTheGrid = ZoneRequirement:new(self.gridRoom)
  self.checkIsAfterTheGrid = ZoneRequirement:new(self.gridExit)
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
  self.plankWoodplank = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 1):setHighlightInInventory(true)
  self.checkIsInWellArea = ZoneRequirement:new(self.wellChamber)
  self.checkIsBeforePlank2 = ZoneRequirement:new(self.firstPlankTrapPassage)
  self.checkIsBeforePlank3 = ZoneRequirement:new(self.secondPlankTrapPassage)
  self.checkIsAtOrb1 = ZoneRequirement:new(self.northernOrbRoom)
  self.checkIsBeforeTrap1 = ZoneRequirement:new(self.furnaceRoom)
  self.checkIsBeforeTrap2 = ZoneRequirement:new(self.firstSpearTrapPassage)
  self.checkIsBeforeTrap3 = ZoneRequirement:new(self.secondSpearTrapPassage)
  self.checkIsBeforeTrap4 = ZoneRequirement:new(self.thirdSpearTrapPassage)
  self.checkIsBeforeTrap5 = ZoneRequirement:new(self.fourthSpearTrapPassage)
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
  self.checkIsAfterMaze = Logic.OR(ZoneRequirement:new(self.afterMaze), ZoneRequirement:new(self.afterMazeShortcut))
  self.checkIsInMaze = Logic.OR(ZoneRequirement:new(self.inMaze1), ZoneRequirement:new(self.inMaze2))
  self.checkIsBeforeLedge = ZoneRequirement:new(self.beforeLedge)
  self.spadeSpade = ItemRequirement:new("Spade", id.Obj.SPADE, 1):setHighlightInInventory(true):includeToolBelt("TOOLBELT_SPADE")
  self.checkIsInsideCell = ZoneRequirement:new(self.insideCell)
  self.railing = ItemRequirement:new("Railing", id.Obj.CAVERAILING, 1):setHighlightInInventory(true)
  self.checkIsInUnicornArea = ZoneRequirement:new(self.inUnicornArea)
  self.checkRailing = ItemRequirement:new("Railing", { id.Obj.CAVERAILING }, 1):includeWorn()
  self.checkIsInUndergroundSection3 = ZoneRequirement:new(self.inUndergroundSection3)
  self.checkIsInKnightsArea = ZoneRequirement:new({ self.inKnightsArea1, self.inKnightsArea2, self.inKnightsArea3, self.beforeIbansDoor })
  self.checkUsedHorn = VarRequirement:new("UPASS_UNICORN_HORN", 1, "==")
  self.checkUsedBadgeCarl = VarRequirement:new("UPASS_PALADIN_BADGE_2", 1, "==")
  self.checkUsedBadgeHarry = VarRequirement:new("UPASS_PALADIN_BADGE_3", 1, "==")
  self.checkUsedBadgeJerro = VarRequirement:new("UPASS_PALADIN_BADGE_1", 1, "==")
  self.badgeSirJerro = ItemRequirement:new("Badge (Sir Jerro)", id.Obj.PALADINBADGE1, 1):setHighlightInInventory(true)
  self.checkIsBeforeIbansDoor = Logic.OR(ZoneRequirement:new(self.inKnightsArea3), ZoneRequirement:new(self.beforeIbansDoor))
  self.checkBadgeJerro = ItemRequirement:new("Badge (Sir Jerro)", { id.Obj.PALADINBADGE1 }, 1):includeWorn()
  self.checkHaveBadgeJerro = Logic.OR(self.checkBadgeJerro, self.checkUsedBadgeJerro)
  self.badgeSirHarry = ItemRequirement:new("Badge (Sir Harry)", id.Obj.PALADINBADGE3, 1):setHighlightInInventory(true)
  self.checkBadgeHarry = ItemRequirement:new("Badge (Sir Harry)", { id.Obj.PALADINBADGE3 }, 1):includeWorn()
  self.checkHaveBadgeHarry = Logic.OR(self.checkBadgeHarry, self.checkUsedBadgeHarry)
  self.badgeSirCarl = ItemRequirement:new("Badge (Sir Carl)", id.Obj.PALADINBADGE2, 1):setHighlightInInventory(true)
  self.checkBadgeCarl = ItemRequirement:new("Badge (Sir Carl)", { id.Obj.PALADINBADGE2 }, 1):includeWorn()
  self.checkHaveBadgeCarl = Logic.OR(self.checkBadgeCarl, self.checkUsedBadgeCarl)
  self.unicornHorn = ItemRequirement:new("Unicorn Horn", id.Obj.CAVE_UNICORN_HORN, 1):setHighlightInInventory(true)
  self.badgeSirJerroPaladinbadge1 = ItemRequirement:new("Badge (Sir Jerro)", id.Obj.PALADINBADGE1, 1)
  self.badgeSirCarlPaladinbadge2 = ItemRequirement:new("Badge (Sir Carl)", id.Obj.PALADINBADGE2, 1)
  self.badgeSirHarryPaladinbadge3 = ItemRequirement:new("Badge (Sir Harry)", id.Obj.PALADINBADGE3, 1)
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
    :setTooltip("If lost, ask Niloof in the dwarf camp beneath Iban's cavern for another doll.")
  self.ibanSDove = ItemRequirement:new("Iban's dove", id.Obj.IBANSDOVE, 1):setHighlightInInventory(true)
  self.dollOfIbanIbandoll = self.dollOfIban:copy():setHighlightInInventory(true)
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
  self.amuletOfOthanian = ItemRequirement:new("Amulet of Othanian", id.Obj.OTHAINIAN_AMULET, 1)
  self.amuletOfDoomion = ItemRequirement:new("Amulet of Doomion", id.Obj.DOOMION_AMULET, 1)
  self.amuletOfHolthion = ItemRequirement:new("Amulet of Holthion", id.Obj.HOLTHION_AMULET, 1)
  self.checkIsInTemple = ZoneRequirement:new(self.inTemple)
  self.checkIsInPostIbanArea = ZoneRequirement:new(self.inPostIbanArea)
  self.rope2 = ItemRequirement:new("Rope, multiple in case you fail an agility check", id.Obj.ROPE, 1)
  self.bowNotCrossbow = ItemRequirement:new("Bow (not crossbow)", {
    id.Obj.SHORTBOW,
    id.Obj.LONGBOW,
    id.Obj.OAK_SHORTBOW,
    id.Obj.OAK_LONGBOW,
    id.Obj.WILLOW_SHORTBOW,
    id.Obj.WILLOW_LONGBOW,
    id.Obj.MAPLE_SHORTBOW,
    id.Obj.MAPLE_LONGBOW,
    id.Obj.YEW_SHORTBOW,
    id.Obj.YEW_LONGBOW,
    id.Obj.MAGIC_SHORTBOW,
    id.Obj.MAGIC_LONGBOW,
  }, 1)
  self.combatEquipment = Requirement:new("Combat Equipment")
  self.bowNotCrossbow:includeWorn()
  self.food = Requirement:new("Food")
  self.energyPotions = Requirement:new("Energy or super energy potions")
  self.coins = ItemRequirement:new("Coins (food costs 75 each)", id.Obj.COINS, 750):includeMoneyPouch()
  self.agilityPotions = ItemRequirement:new("Agility potions", {
    id.Obj._4DOSEAGILITYSTAMINA,
    id.Obj._3DOSEAGILITYSTAMINA,
    id.Obj._2DOSEAGILITYSTAMINA,
    id.Obj._1DOSEAGILITYSTAMINA,
  })
  self.telegrabRunes =
    Logic.AND("Telekinetic Grab runes", ItemRequirement:new("Air rune", id.Obj.AIRRUNE), ItemRequirement:new("Law rune", id.Obj.LAWRUNE))
  self.itemReqs =
    { self.rope2, self.bowNotCrossbow, self.arrows, self.spade, self.plank, self.bucket, self.tinderboxTinderbox, self.combatEquipment }
  self.itemRecs = { self.food, self.energyPotions, self.coins, self.agilityPotions, self.telegrabRunes }
end

---@return nil
function UndergroundPass:setupSteps()
  self.talkToKingLathas = NpcStep:new(self, "Talk to King Lathas.", { id.NPC.KINGLATHAS, id.NPC.KINGLATHAS_APPEARANCE }, wp(2576, 3296, 1))
    :addDialogStep("I am. What's our plan?", "I'm ready.", "Yes.")
  self.goToArdougneCastleFloor2 = LocStep:new(
    self,
    "Climb the stairs in Ardougne Castle to reach King Lathas.",
    id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_BOTTOM,
    wp(2571, 3285, 0)
  ):addCoords({ wp(2571, 3285, 0) })
  self.beginWithLathas = ConditionalStep:new(self, self.goToArdougneCastleFloor2):addStep(self.checkInCastleFloor2, self.talkToKingLathas)
  self.goDownCastleStairs = LocStep:new(
    self,
    "Climb down the stairs, then head to Koftik in West Ardougne.",
    id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_MIDDLE,
    wp(2571, 3285, 1)
  )
    :addCoords({ wp(2571, 3285, 1) })
    :addDialogStep("Climb down the stairs.")
  self.talkToKoftik = NpcStep:new(self, "Talk to Koftik outside the West Ardougne cave.", KOFTIKS, wp(2435, 3314, 0))
    :addDialogStep("I'll take my chances.")
    :addTileMarkers(wp(2435, 3314, 0))
  self.enterWestArdougne =
    LocStep
      :new(self, "Open the wall door to enter West Ardougne, then talk to Koftik by the cave.", id.Loc.ARDOUGNEDOOR_L, wp(2558, 3300, 0))
      :addCoords({ wp(2558, 3300, 0) })
  self.startDungeon = ConditionalStep:new(self, self.enterWestArdougne)
    :addStep(self.checkInCastleFloor2, self.goDownCastleStairs)
    :addStep(self.checkInWestArdougne, self.talkToKoftik)
  self.beginQuest = ConditionalStep:new(self, self.beginWithLathas):addStep(self.questAccepted, self.startDungeon)
  self.leaveFallArea = LocStep
    :new(self, "Follow the path west and climb the pile of rocks to leave.", id.Loc.CAVEROCKPILE, wp(2442, 9651, 0))
    :addCoords({ wp(2442, 9651, 0) })
  self.climbNorthernRockslide1 = LocStep:new(
    self,
    "Take the northern route: climb over the rockslide north of the entrance.",
    id.Loc.ROCKSLIDE2_OBSTACLE_UPASS,
    wp(2485, 9721, 0)
  ):addCoords({ wp(2485, 9721, 0) })
  self.climbNorthernRockslide2 =
    LocStep:new(self, "Climb west over the rockslide along the northern passage.", id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, wp(2478, 9724, 0))
      :addCoords({ wp(2478, 9724, 0) })
  self.climbNorthernRockslide3 = LocStep
    :new(self, "Continue west over the next rockslide.", id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, wp(2467, 9723, 0))
    :addCoords({ wp(2467, 9723, 0) })
  self.climbNorthernRockslide4 = LocStep:new(
    self,
    "Climb south over the rockslide to reach Koftik's camp by the bridge.",
    id.Loc.ROCKSLIDE2_OBSTACLE_UPASS,
    wp(2460, 9720, 0)
  ):addCoords({ wp(2460, 9720, 0) })
  self.climbOverRockslide1 = LocStep:new(
    self,
    "Follow the path west and climb over the rockslide to take the southern route.",
    id.Loc.ROCKSLIDE2_OBSTACLE_UPASS,
    wp(2480, 9713, 0)
  ):addCoords({ wp(2480, 9713, 0) })
  self.climbOverRockslide2 = LocStep:new(
    self,
    "Follow the path south, then climb over the next rockslide to the west.",
    id.Loc.ROCKSLIDE2_OBSTACLE_UPASS,
    wp(2471, 9706, 0)
  ):addCoords({ wp(2471, 9706, 0) })
  self.climbOverRockslide3 = LocStep:new(
    self,
    "Follow the path west, then climb over the rockslide to the north to reach Koftik's camp.",
    id.Loc.ROCKSLIDE2_OBSTACLE_UPASS,
    wp(2458, 9712, 0)
  ):addCoords({ wp(2458, 9712, 0) })
  self.shootBridgeRope = LocStep:new(
    self,
    "Equip a bow and a lit arrow, then shoot the guide-rope.",
    id.Loc.OLDBRIDGE_GUIDEROPE,
    wp(2443, 9718, 0),
    self.bowNotCrossbowEquipped,
    self.litArrowEquipped
  )
  self.walkNorthEastOfBridge = DetailedStep:new(self, "Walk to the room north of Koftik.", wp(2447, 9722, 0), self.checkLitArrow)
    :addTileMarkers(wp(2447, 9722, 0))
  self.lightArrow = DetailedStep:new(self, "Right-click light the fire arrow.", nil, self.fireArrow, self.tinderbox)
  self.useClothOnArrow = DetailedStep:new(self, "Use the oily cloth on an arrow.", nil, self.oilyCloth, self.arrowsMetalUnpoisoned)
  self.searchBagForCloth = DetailedStep:new(self, "Search the abandoned equipment for an oily cloth.", wp(2452, 9715, 0))
    :addTileMarkers(wp(2452, 9715, 0))
  self.talkToKoftikAtBridge = NpcStep:new(
    self,
    "Talk to Koftik at the bridge for a damp cloth. If he has already left it for you, search his abandoned equipment beside the bridge.",
    KOFTIKS,
    wp(2452, 9715, 0)
  )
  self.enterTheDungeon = LocStep:new(
    self,
    "Enter the dungeon.",
    id.Loc.UPASS_CAVEENTRANCE2,
    wp(2433, 3313, 0),
    self.rope,
    self.bowNotCrossbow,
    self.arrows,
    self.spade,
    self.plank,
    self.bucket,
    self.tinderboxTinderbox
  )
    :addCoords({ wp(2433, 3313, 0) })
    :addDialogStep("I'll take my chances.")
  self.crossTheBridge = ConditionalStep:new(self, self.enterTheDungeon)
    :addStep(self.checkIsInFallArea, self.leaveFallArea)
    :addStep(self.checkIsAtNorthernEntrance, self.climbNorthernRockslide1)
    :addStep(self.checkIsInNorthernEastPassage, self.climbNorthernRockslide2)
    :addStep(self.checkIsInNorthernMiddlePassage, self.climbNorthernRockslide3)
    :addStep(self.checkIsInNorthernWestPassage, self.climbNorthernRockslide4)
    :addStep(self.checkIsBeforeRockslide1, self.climbOverRockslide1)
    :addStep(self.checkIsBeforeRockslide2, self.climbOverRockslide2)
    :addStep(self.checkIsBeforeRockslide3, self.climbOverRockslide3)
    :addStep(Logic.AND(self.checkIsNorthEastOfBridge, self.checkLitArrow), self.shootBridgeRope)
    :addStep(Logic.AND(Logic.OR(self.checkIsBeforeBridge, self.checkIsNorthEastOfBridge), self.checkLitArrow), self.walkNorthEastOfBridge)
    :addStep(Logic.AND(Logic.OR(self.checkIsBeforeBridge, self.checkIsNorthEastOfBridge), self.checkFireArrow), self.lightArrow)
    :addStep(Logic.AND(Logic.OR(self.checkIsBeforeBridge, self.checkIsNorthEastOfBridge), self.checkOilyCloth), self.useClothOnArrow)
    :addStep(Logic.OR(self.checkIsBeforeBridge, self.checkIsNorthEastOfBridge), self.talkToKoftikAtBridge)
  self.collectPlank = DetailedStep:new(self, "Pick up the plank in the north room.", wp(2435, 9726, 0), self.plank)
    :addTileMarkers(wp(2435, 9726, 0))
  self.crossThePit =
    LocStep:new(self, "Use the rope on the old spike to cross the pit.", id.Loc.DI2_TIGHTROPE_ANCHOR1, wp(2462, 9699, 0), self.ropeRope)
      :addCoords({ wp(2462, 9699, 0) })
      :addIcon(id.Obj.ROPE)
  self.climbOverRockslide4 = LocStep:new(
    self,
    "Follow the path east and climb over the rockslide at the end of the path.",
    id.Loc.ROCKSLIDE2_OBSTACLE_UPASS,
    wp(2491, 9691, 0)
  ):addCoords({ wp(2491, 9691, 0) })
  self.climbOverRockslide5 = LocStep:new(
    self,
    "Follow the passage south, then climb over the rockslide to the west to reach the grid.",
    id.Loc.ROCKSLIDE2_OBSTACLE_UPASS,
    wp(2482, 9679, 0)
  ):addCoords({ wp(2482, 9679, 0) })
  self.crossTheGrid =
    DetailedStep:new(self, "Cross the grid by trial and error. Keep your life points high and remember the path for Regicide.", nil)
  self.pullLeverAfterGrid = LocStep:new(self, "Pull the lever to raise the gate.", id.Loc.PORTCULLIS_LEVER_UP, nil)
  self.climbDownWell = LocStep:new(self, "Climb down the well.", id.Loc.DI2_CAVE_WELL, wp(2416, 9674, 0)):addCoords({ wp(2416, 9674, 0) })
  self.orbsToFurnace = LocStep:new(
    self,
    "Return to the furnace to the east and use each remaining orb of light on it.",
    id.Loc.FURNACE_UPASS,
    wp(2454, 9683, 0),
    self.checkOrb1:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb1),
    self.checkOrb2:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb2),
    self.checkOrb3:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb3),
    self.checkOrb4:copy():setHighlightInInventory(true):hideConditioned(self.checkUsedOrb4)
  )
    :addCoords({ wp(2454, 9683, 0) })
    :addIcon(id.Obj.CAVEORB4)
  self.collectOrb4 = LocStep:new(
    self,
    "Search the flat rock to remove the trap and take the fourth orb to the south west of the well.",
    id.Loc.UPASS_LOGTRAP_TRIGGER,
    wp(2382, 9668, 0)
  )
    :addCoords({ wp(2382, 9668, 0) })
    :addDialogStep("Yes, I'll give it a go.")
  self.collectOrb3 = DetailedStep:new(
    self,
    "Take the third orb of light west of the well. Remember to use a plank on the flat rocks to cross them.",
    wp(2386, 9677, 0)
  ):addTileMarkers(wp(2386, 9677, 0))
  self.collectOrb2 = DetailedStep:new(self, "Take the second orb of light north west of the well.", wp(2385, 9685, 0))
    :addTileMarkers(wp(2385, 9685, 0))
  self.plankRock1 = LocStep:new(
    self,
    "Use a plank on the flat rock to cross it.",
    id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER,
    wp(2418, 9681, 0),
    self.plankWoodplank
  )
    :addCoords({ wp(2418, 9681, 0) })
    :addIcon(id.Obj.WOODPLANK)
  self.plankRock2 = LocStep:new(
    self,
    "Use a plank on the flat rock to cross it.",
    id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER,
    wp(2418, 9685, 0),
    self.plankWoodplank
  )
    :addCoords({ wp(2418, 9685, 0) })
    :addIcon(id.Obj.WOODPLANK)
  self.plankRock3 = LocStep:new(
    self,
    "Use a plank on the flat rock to cross it.",
    id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER,
    wp(2416, 9689, 0),
    self.plankWoodplank
  )
    :addCoords({ wp(2416, 9689, 0) })
    :addIcon(id.Obj.WOODPLANK)
  self.collectOrb1 = DetailedStep:new(self, "Take the first orb of light beyond the plank traps north of the well.", nil, self.checkOrb1)
  self.passTrap1 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    id.Loc.UPASS_SPEARTRAP,
    wp(2443, 9677, 0)
  )
    :addCoords({ wp(2443, 9677, 0) })
    :addDialogStep("Try to disarm it.")
  self.passTrap2 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    id.Loc.UPASS_SPEARTRAP,
    wp(2440, 9677, 0)
  )
    :addCoords({ wp(2440, 9677, 0) })
    :addDialogStep("Try to disarm it.")
  self.passTrap3 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    id.Loc.UPASS_SPEARTRAP,
    wp(2435, 9675, 0)
  )
    :addCoords({ wp(2435, 9675, 0) })
    :addDialogStep("Try to disarm it.")
  self.passTrap4 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    id.Loc.UPASS_SPEARTRAP,
    wp(2432, 9675, 0)
  )
    :addCoords({ wp(2432, 9675, 0) })
    :addDialogStep("Try to disarm it.")
  self.passTrap5 = LocStep:new(
    self,
    "Search the odd markings on the wall and try to disarm the trap, then continue west.",
    id.Loc.UPASS_SPEARTRAP,
    wp(2430, 9675, 0)
  )
    :addCoords({ wp(2430, 9675, 0) })
    :addDialogStep("Try to disarm it.")
  self.theUndergroundPass = ConditionalStep:new(self, self.climbDownWell)
    :addStep(Logic.NOR(self.checkPlank), self.collectPlank)
    :addStep(self.checkIsBeforeThePit, self.crossThePit)
    :addStep(self.checkIsAfterThePit, self.climbOverRockslide4)
    :addStep(self.checkIsBeforeTheGrid, self.climbOverRockslide5)
    :addStep(self.checkIsAtTheGrid, self.crossTheGrid)
    :addStep(self.checkIsAfterTheGrid, self.pullLeverAfterGrid)
    :addStep(self.checkDestroyedAllOrbs, self.climbDownWell)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkHaveOrb2, self.checkHaveOrb3, self.checkHaveOrb4), self.orbsToFurnace)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkHaveOrb2, self.checkHaveOrb3), self.collectOrb4)
    :addStep(Logic.AND(self.checkHaveOrb1, self.checkHaveOrb2), self.collectOrb3)
    :addStep(Logic.AND(self.checkHaveOrb1), self.collectOrb2)
    :addStep(self.checkIsInWellArea, self.plankRock1)
    :addStep(self.checkIsBeforePlank2, self.plankRock2)
    :addStep(self.checkIsBeforePlank3, self.plankRock3)
    :addStep(self.checkIsAtOrb1, self.collectOrb1)
    :addStep(self.checkIsBeforeTrap1, self.passTrap1)
    :addStep(self.checkIsBeforeTrap2, self.passTrap2)
    :addStep(self.checkIsBeforeTrap3, self.passTrap3)
    :addStep(self.checkIsBeforeTrap4, self.passTrap4)
    :addStep(self.checkIsBeforeTrap5, self.passTrap5)
  self.travelThroughUpperPass = ConditionalStep:new(self, self.crossTheBridge):addStep(self.checkIsInUpperPass, self.theUndergroundPass)
  self.goThroughPipe = LocStep:new(self, "Enter the pipe to the next section.", id.Loc.UPASS_PIPE6, wp(2418, 9605, 0))
    :addCoords({ wp(2418, 9605, 0) })
  self.navigateMaze = DetailedStep:new(self, "Navigate the maze, or use the shortcut to the south with 50 Thieving.", nil)
  self.crossLedge = LocStep:new(self, "Cross the ledge.", id.Loc.UPASS_LEDGE, wp(2374, 9644, 0)):addCoords({ wp(2374, 9644, 0) })
  self.digMud = LocStep:new(self, "Dig the loose mud.", id.Loc.UPASS_MUD, wp(2393, 9650, 0), self.spadeSpade)
    :addCoords({ wp(2393, 9650, 0) })
    :addIcon(id.Obj.SPADE)
  self.useRailingOnBoulder = NpcStep:new(self, "Use the railing on the boulder.", id.NPC.BOULDER_UPASS, wp(2396, 9595, 0), self.railing)
    :addIcon(id.Obj.CAVERAILING)
  self.searchUnicornCage = LocStep:new(self, "Search the unicorn cage for a loose railing.", id.Loc.CAVE_RAILINGS3, wp(2397, 9605, 0))
    :addCoords({ wp(2397, 9605, 0) })
  self.collectRope = DetailedStep:new(self, "Pick up the rope on the floor near the bottom of the well.", wp(2403, 9660, 0), self.rope)
    :setVisibleWhen(self.needsRope)
  self.pickCellLock = LocStep:new(self, "Head west and pick the lock to enter the cell.", id.Loc.CAVE_RAILINGS2, wp(2393, 9655, 0))
    :addCoords({ wp(2393, 9655, 0) })
  self.descendingDeeper = ConditionalStep:new(self, self.pickCellLock)
    :addStep(self.checkIsAfterMaze, self.goThroughPipe)
    :addStep(self.checkIsInMaze, self.navigateMaze)
    :addStep(self.checkIsBeforeLedge, self.crossLedge)
    :addStep(self.checkIsInsideCell, self.digMud)
    :addStep(Logic.AND(self.checkIsInUnicornArea, self.checkRailing), self.useRailingOnBoulder)
    :addStep(self.checkIsInUnicornArea, self.searchUnicornCage)
    :addStep(self.needsRope, self.collectRope)
  self.travelThroughPassSection3 = ConditionalStep:new(self, self.crossTheBridge)
    :addStep(self.checkIsInUndergroundSection3, self.descendingDeeper)
    :addStep(self.checkIsInUpperPass, self.theUndergroundPass)
  self.openIbansDoor = LocStep:new(self, "Open the door at the end of the path.", id.Loc.CAVETEMPLEDOOR2L, wp(2368, 9718, 0))
    :addCoords({ wp(2368, 9718, 0) })
  self.useBadgeJerroOnWell =
    LocStep:new(self, "Use the badges and unicorn horn on the well.", id.Loc.DI2_BLOOD_WELL, wp(2373, 9718, 0), self.badgeSirJerro)
      :addIcon(id.Obj.PALADINBADGE1)
      :addCoords({ wp(2373, 9718, 0) })
  self.useBadgeHarryOnWell =
    LocStep:new(self, "Use the badges and unicorn horn on the well.", id.Loc.DI2_BLOOD_WELL, wp(2373, 9718, 0), self.badgeSirHarry)
      :addIcon(id.Obj.PALADINBADGE3)
      :addCoords({ wp(2373, 9718, 0) })
  self.useBadgeCarlOnWell =
    LocStep:new(self, "Use the badges and unicorn horn on the well.", id.Loc.DI2_BLOOD_WELL, wp(2373, 9718, 0), self.badgeSirCarl)
      :addIcon(id.Obj.PALADINBADGE2)
      :addCoords({ wp(2373, 9718, 0) })
  self.useUnicornHornOnWell =
    LocStep:new(self, "Use the badges and unicorn horn on the well.", id.Loc.DI2_BLOOD_WELL, wp(2373, 9718, 0), self.unicornHorn)
      :addIcon(id.Obj.CAVE_UNICORN_HORN)
      :addCoords({ wp(2373, 9718, 0) })
  self.killJerro = NpcStep:new(
    self,
    "Kill Sir Jerro and take his badge. Optionally: talk to one of the knights first to receive food and potions.",
    id.NPC.UPASS_PALADIN1,
    wp(2425, 9720, 0),
    self.badgeSirJerroPaladinbadge1
  )
  self.killCarl =
    NpcStep:new(self, "Kill Sir Carl and take his badge.", id.NPC.UPASS_PALADIN2, wp(2425, 9720, 0), self.badgeSirCarlPaladinbadge2)
  self.killHarry =
    NpcStep:new(self, "Kill Sir Harry and take his badge.", id.NPC.UPASS_PALADIN3, wp(2425, 9720, 0), self.badgeSirHarryPaladinbadge3)
  self.walkToKnights = DetailedStep:new(self, "Travel through the tunnel to find some knights.", wp(2424, 9715, 0))
    :addTileMarkers(wp(2424, 9715, 0))
  self.leaveUnicornArea = LocStep
    :new(self, "Enter the tunnel to the north to reach the knights.", id.Loc.UPASS_UNICORN_DOORR, wp(2375, 9611, 0))
    :addCoords({ wp(2375, 9611, 0) })
  self.searchUnicornCageAgain =
    LocStep:new(self, "Search the smashed cage for the unicorn horn.", id.Loc.UNICORNCAGE_DESTROYED_UPASS, wp(2371, 9603, 0))
      :addCoords({ wp(2371, 9603, 0) })
  self.killedAUnicorn = ConditionalStep:new(self, self.travelThroughPassSection3)
    :addStep(
      Logic.AND(self.checkIsInKnightsArea, self.checkUsedHorn, self.checkUsedBadgeCarl, self.checkUsedBadgeHarry, self.checkUsedBadgeJerro),
      self.openIbansDoor
    )
    :addStep(
      Logic.AND(self.checkIsInKnightsArea, self.checkUsedHorn, self.checkUsedBadgeCarl, self.checkUsedBadgeHarry, self.checkHaveBadgeJerro),
      self.useBadgeJerroOnWell
    )
    :addStep(
      Logic.AND(self.checkIsInKnightsArea, self.checkUsedHorn, self.checkUsedBadgeCarl, self.checkHaveBadgeHarry, self.checkHaveBadgeJerro),
      self.useBadgeHarryOnWell
    )
    :addStep(
      Logic.AND(self.checkIsInKnightsArea, self.checkUsedHorn, self.checkHaveBadgeCarl, self.checkHaveBadgeHarry, self.checkHaveBadgeJerro),
      self.useBadgeCarlOnWell
    )
    :addStep(
      Logic.AND(self.checkIsInKnightsArea, self.checkHaveBadgeCarl, self.checkHaveBadgeHarry, self.checkHaveBadgeJerro),
      self.useUnicornHornOnWell
    )
    :addStep(Logic.AND(self.checkIsBeforeIbansDoor, Logic.NOR(self.checkHaveBadgeJerro)), self.killJerro)
    :addStep(Logic.AND(self.checkIsBeforeIbansDoor, Logic.NOR(self.checkHaveBadgeCarl)), self.killCarl)
    :addStep(Logic.AND(self.checkIsBeforeIbansDoor, Logic.NOR(self.checkHaveBadgeHarry)), self.killHarry)
    :addStep(self.checkIsInKnightsArea, self.walkToKnights)
    :addStep(Logic.AND(self.checkHaveUnicornHorn, self.checkIsInUnicornArea2), self.leaveUnicornArea)
    :addStep(self.checkIsInUnicornArea2, self.searchUnicornCageAgain)
  self.talkToNiloof = NpcStep:new(self, "Talk to Niloof.", id.NPC.UPASSDWARF1, wp(2313, 9806, 0))
  self.descendCave = LocStep:new(
    self,
    "Follow the edge of the cavern down to enter a cave on the south wall.",
    id.Loc.CAVEWALLTUNNEL_UPASS_DOWN,
    wp(2150, 4545, 1)
  ):addCoords({ wp(2150, 4545, 1) })
  self.gettingToFinalSection = ConditionalStep:new(self, self.travelThroughPassSection3)
    :addStep(self.checkIsInKnightsArea, self.openIbansDoor)
    :addStep(self.checkIsInUnicornArea2, self.leaveUnicornArea)
  self.talkingToNiloof = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(self.checkIsInDwarfCavern, self.talkToNiloof)
    :addStep(self.checkIsInFinalArea, self.descendCave)
  self.searchWitchsChest =
    LocStep
      :new(self, "Search the chest in the witch's house. You'll need 4 empty inventory slots.", id.Loc.CAVEWITCHCHEST, wp(2157, 4564, 1))
      :addCoords({ wp(2157, 4564, 1) })
  self.useCatOnDoor = LocStep:new(
    self,
    "Use the cat on the witch's door in the south east corner of the area to distract her.",
    id.Loc.CAVEWITCH_DOOR,
    wp(2158, 4566, 1),
    self.witchSCat
  )
    :addCoords({ wp(2158, 4566, 1) })
    :addIcon(id.Obj.CAVEWITCHCAT)
  self.pickUpWitchsCat = NpcStep:new(
    self,
    "Start from the south east corner of the bridges, and go northwest along them and retrieve the witch's cat.",
    id.NPC.CAVEWITCHCAT,
    wp(2131, 4602, 1)
  )
  self.goBackUpToIbansCavern = LocStep:new(self, "Return up to Iban's Cavern.", id.Loc.CAVEWALLTUNNEL_UPASS_UP, wp(2336, 9793, 0))
    :addCoords({ wp(2336, 9793, 0) })
  self.talkToKlankForGauntlets = NpcStep
    :new(self, "Talk to Klank in the dwarf camp for his gauntlets.", id.NPC.UPASSDWARF2, wp(2323, 9804, 0))
    :addDialogStep("What happened to them?")
  self.goTalkToKlankForGauntlets = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(self.checkIsInDwarfCavern, self.talkToKlankForGauntlets)
    :addStep(self.checkIsInFinalArea, self.descendCave)
  self.theWitch = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkGivenWitchCat), self.searchWitchsChest)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkWitchsCat), self.useCatOnDoor)
    :addStep(self.checkIsInFinalArea, self.pickUpWitchsCat)
    :addStep(self.checkIsInDwarfCavern, self.goBackUpToIbansCavern)
  self.enterTemple = LocStep:new(
    self,
    "Unequip your other gear, equip the Zamorak monk robes, and enter Iban's temple. Be ready to use the doll on the well.",
    id.Loc.UPASS_TEMPLEDOOR_CLOSED_RIGHT,
    wp(2143, 4648, 1),
    self.zamorakMonkTopEquipped,
    self.zamorakMonkBottomEquipped,
    self.nothingElseEquipped,
    self.dollOfIban
  ):addCoords({ wp(2143, 4648, 1) })
  self.killDisciple = NpcStep:new(
    self,
    "Travel along the pathways from the north west corner of the area to the middle. Kill a disciple of Iban and take their robes.",
    id.NPC.IBANMONK,
    wp(2163, 4648, 1),
    self.dollOfIban
  )
  self.useDoveOnDoll = DetailedStep:new(self, "Use the dove on the doll.", nil, self.ibanSDove, self.dollOfIbanIbandoll)
  self.searchCage = LocStep:new(
    self,
    "Search the marked cage in the north west of the area while wearing Klank's gauntlets.",
    id.Loc.UPASS_CAGE_DUMMY,
    wp(2134, 4702, 1),
    self.klankSGauntletsEquipped
  ):addCoords({ wp(2134, 4702, 1) })
  self.ascendToHalfSoulless =
    LocStep
      :new(self, "Ascend to the upper level of the cave again via the north west exit.", id.Loc.CAVEWALLTUNNEL_UPASS_UP, wp(2304, 9915, 0))
      :addCoords({ wp(2304, 9915, 0) })
  self.killKalrag = NpcStep:new(
    self,
    "Kill Kalrag the spider. Use Protect from Melee for the fight, then Protect from Ranged as you leave the other spiders.",
    id.NPC.KALRAG,
    wp(2356, 9913, 0),
    self.dollOfIban
  )
  self.useAshOnDoll = DetailedStep:new(self, "Use the ashes on the doll.", nil, self.ibanSAshes, self.dollOfIbanIbandoll)
  self.searchBurntTomb = LocStep:new(
    self,
    "Search the scorched tomb for Iban's ashes. If it is still burning, wait for the fire to die down.",
    { id.Loc.IBANTOMB_LEFT, id.Loc.IBANTOMB_BURNING, id.Loc.IBANTOMB_BURNT },
    wp(2356, 9800, 0)
  ):addCoords({ wp(2356, 9800, 0) })
  self.useTinderboxOnTomb =
    LocStep
      :new(self, "Light the tomb with a tinderbox.", { id.Loc.IBANTOMB_LEFT, id.Loc.IBANTOMB_LIGHTABLE }, wp(2356, 9800, 0), self.tinderbox)
      :addCoords({ wp(2356, 9800, 0) })
      :addIcon(id.Obj.TINDERBOX)
  self.useBrewOnTomb = LocStep:new(
    self,
    "Use the bucket of brew on the tomb in the south east corner of the area.",
    { id.Loc.IBANTOMB_LEFT, id.Loc.IBANTOMB_SEARCHABLE },
    wp(2356, 9800, 0),
    self.dwarfBrew
  )
    :addCoords({ wp(2356, 9800, 0) })
    :addIcon(id.Obj.UPASSDWARFBREW)
  self.useBucketOnBrew = LocStep:new(
    self,
    "Use a bucket on the brew barrel in the dwarf encampment on the south west.",
    id.Loc.UPASSDWARFBREWBARREL,
    wp(2327, 9799, 0),
    self.bucketBucketEMPTY
  )
    :addCoords({ wp(2327, 9799, 0) })
    :addIcon(id.Obj.BUCKET_EMPTY)
  self.pickUpTinderbox = ObjStep:new(
    self,
    "Pick up a tinderbox in the small dwarf encampment building.",
    id.Obj.TINDERBOX,
    wp(2324, 9800, 0),
    self.tinderboxTinderbox
  )
  self.pickUpBucket =
    ObjStep:new(self, "Pick up a bucket in the large dwarf encampment building.", id.Obj.BUCKET_EMPTY, wp(2309, 9798, 0), self.bucket)
  self.returnToDwarfs =
    LocStep:new(self, "Return to the dwarf encampment on the lower level.", id.Loc.CAVEWALLTUNNEL_UPASS_DOWN, wp(2150, 4545, 1))
      :addCoords({ wp(2150, 4545, 1) })
  self.useShadowOnDoll = DetailedStep:new(self, "Use the shadow on the doll.", nil, self.ibanSShadow, self.dollOfIbanIbandoll)
  self.searchDoomionsChest = LocStep:new(self, "Search the chest north of Doomion.", id.Loc.UPASSSHUTCHEST1, wp(2136, 4578, 1))
    :addCoords({ wp(2136, 4578, 1) })
  self.killOthainian =
    NpcStep:new(self, "Kill Othainian and pick up his amulet.", id.NPC.OTHAINIAN, wp(2123, 4563, 1), self.amuletOfOthanian)
  self.killDoomion = NpcStep:new(self, "Kill Doomion and pick up his amulet.", id.NPC.DOOMION, wp(2135, 4566, 1), self.amuletOfDoomion)
  self.killHolthion = NpcStep:new(
    self,
    "From the south east corner of the area, head west then south along the pathways. Kill Holthion and pick up his amulet.",
    id.NPC.HOLTHION,
    wp(2133, 4555, 1),
    self.amuletOfHolthion
  )
  self.imbuingTheDoll = ConditionalStep:new(self, self.gettingToFinalSection)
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
      self.killDisciple
    )
    :addStep(Logic.AND(self.checkDollImbued, self.checkDollAshed, self.checkKalragKilled, self.checkIbansDove), self.useDoveOnDoll)
    :addStep(
      Logic.AND(self.checkIsInFinalArea, self.checkDollImbued, self.checkDollAshed, self.checkKalragKilled, self.checkKlanksGauntlets),
      self.searchCage
    )
    :addStep(
      Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkDollAshed, self.checkKalragKilled, self.checkKlanksGauntlets),
      self.ascendToHalfSoulless
    )
    :addStep(Logic.AND(self.checkDollImbued, Logic.NOR(self.checkKlanksGauntlets, self.checkDoveSmeared)), self.goTalkToKlankForGauntlets)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkDollAshed), self.killKalrag)
    :addStep(Logic.AND(self.checkDollImbued, self.checkPouredBrew, self.checkIbansAshes), self.useAshOnDoll)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkBurntTomb), self.searchBurntTomb)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkPouredBrew, self.checkTinderbox), self.useTinderboxOnTomb)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkBrew, self.checkTinderbox), self.useBrewOnTomb)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkBucket, self.checkTinderbox), self.useBucketOnBrew)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued, self.checkBucket), self.pickUpTinderbox)
    :addStep(Logic.AND(self.checkIsInDwarfCavern, self.checkDollImbued), self.pickUpBucket)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkDollImbued), self.returnToDwarfs)
    :addStep(Logic.AND(self.checkIbansShadow), self.useShadowOnDoll)
    :addStep(
      Logic.AND(self.checkIsInFinalArea, self.checkAmuletHolthion, self.checkAmuletDoomion, self.checkAmuletOthanian),
      self.searchDoomionsChest
    )
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkAmuletHolthion, self.checkAmuletDoomion), self.killOthainian)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkAmuletHolthion), self.killDoomion)
    :addStep(Logic.AND(self.checkIsInFinalArea), self.killHolthion)
    :addStep(Logic.AND(self.checkIsInDwarfCavern), self.goBackUpToIbansCavern)
  self.useDollOnWell = LocStep:new(
    self,
    "Right-click USE the doll on the well. Standing north of the well can prevent Iban from hitting.",
    id.Loc.CAVE_TEMPLE_ALTAR,
    wp(2136, 4647, 1),
    self.dollOfIbanIbandoll
  )
    :addCoords({ wp(2136, 4647, 1) })
    :addIcon(id.Obj.IBANDOLL)
  self.goDestroyDoll = ConditionalStep:new(self, self.gettingToFinalSection)
    :addStep(Logic.AND(self.checkIsInTemple), self.useDollOnWell)
    :addStep(Logic.AND(self.checkIsInFinalArea, self.checkRobeBottom, self.checkRobeTop), self.enterTemple)
    :addStep(self.checkIsInFinalArea, self.killDisciple)
    :addStep(self.checkIsInDwarfCavern, self.ascendToHalfSoulless)
  self.talkToKoftikAfterTemple = NpcStep:new(self, "Talk to Koftik.", KOFTIKS, wp(2444, 9607, 0)):addTileMarkers(wp(2444, 9607, 0))
  self.talkToKingLathasAfterTemple =
    NpcStep:new(self, "Return to King Lathas to finish the quest.", { id.NPC.KINGLATHAS, id.NPC.KINGLATHAS_APPEARANCE }, wp(2576, 3296, 1))
  self.leaveDungeonToFinish = LocStep:new(self, "Leave the cave to return to West Ardougne.", id.Loc.CAVE_EXIT_UPASS, wp(2497, 9714, 0))
    :addCoords({ wp(2497, 9714, 0) })
  self.leaveWestArdougneToFinish = LocStep:new(self, "Leave West Ardougne through the east gate.", id.Loc.ARDOUGNEDOOR_R, wp(2558, 3299, 0))
    :addCoords({ wp(2558, 3299, 0) })
  self.goUpToLathasToFinish =
    LocStep
      :new(self, "Climb up the castle stairs to reach King Lathas.", id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_BOTTOM, wp(2571, 3285, 0))
      :addCoords({ wp(2571, 3285, 0) })
  self.wrappingUp = ConditionalStep:new(self, self.goUpToLathasToFinish)
    :addStep(self.checkIsInPostIbanArea, self.talkToKoftikAfterTemple)
    :addStep(self.checkIsBeforeRockslide1, self.leaveDungeonToFinish)
    :addStep(self.checkInWestArdougne, self.leaveWestArdougneToFinish)
    :addStep(self.checkInCastleFloor2, self.talkToKingLathasAfterTemple)
  local dwarfCampRoute = {
    wp(2336, 9794, 0),
    wp(2336, 9801, 0),
    wp(2334, 9805, 0),
    wp(2330, 9809, 0),
    wp(2328, 9813, 0),
    wp(2322, 9813, 0),
    wp(2318, 9815, 0),
    wp(2316, 9817, 0),
    wp(2314, 9817, 0),
    wp(2313, 9816, 0),
    wp(2313, 9812, 0),
    wp(2314, 9810, 0),
    wp(2318, 9808, 0),
    wp(2320, 9808, 0),
    wp(2324, 9806, 0),
  }
  self.talkToNiloof:addRoute(table.unpack(dwarfCampRoute))
  self.talkToKlankForGauntlets:addRoute(table.unpack(dwarfCampRoute))
  local cavernStairsRoute = {}
  for i = #dwarfCampRoute, 1, -1 do
    cavernStairsRoute[#cavernStairsRoute + 1] = dwarfCampRoute[i]
  end
  self.goBackUpToIbansCavern:addRoute(table.unpack(cavernStairsRoute))
  local tombRoute = {
    wp(2325, 9801, 0),
    wp(2324, 9801, 0),
    wp(2322, 9802, 0),
    wp(2314, 9810, 0),
    wp(2313, 9812, 0),
    wp(2313, 9816, 0),
    wp(2314, 9817, 0),
    wp(2322, 9813, 0),
    wp(2344, 9813, 0),
    wp(2346, 9812, 0),
    wp(2348, 9812, 0),
    wp(2350, 9811, 0),
    wp(2356, 9805, 0),
    wp(2356, 9804, 0),
  }
  self.useBrewOnTomb:addRoute(table.unpack(tombRoute))
  self.useTinderboxOnTomb:addRoute(table.unpack(tombRoute))
  self.searchBurntTomb:addRoute(table.unpack(tombRoute))
  self.enterTemple:addRoute(wp(2159, 4653, 1), wp(2159, 4649, 1), wp(2149, 4649, 1), wp(2147, 4648, 1), wp(2145, 4648, 1))
  self.talkToKingLathas:addSubSteps(self.goToArdougneCastleFloor2)
  self.talkToKoftik:addSubSteps(self.goDownCastleStairs, self.enterWestArdougne)
  self.shootBridgeRope:addSubSteps(self.searchBagForCloth, self.useClothOnArrow, self.lightArrow, self.walkNorthEastOfBridge)
  self.talkToKoftikAtBridge:addSubSteps(
    self.enterTheDungeon,
    self.climbOverRockslide1,
    self.climbOverRockslide2,
    self.climbOverRockslide3,
    self.climbNorthernRockslide1,
    self.climbNorthernRockslide2,
    self.climbNorthernRockslide3,
    self.climbNorthernRockslide4
  )
  self.crossThePit:addSubSteps(self.collectPlank)
  self.crossTheGrid:addSubSteps(self.climbOverRockslide4, self.climbOverRockslide5, self.pullLeverAfterGrid)
  self.collectOrb1:addSubSteps(self.plankRock1, self.plankRock2, self.plankRock3)
  self.passTrap1:addSubSteps(self.passTrap2, self.passTrap3, self.passTrap4, self.passTrap5)
  self.useBadgeJerroOnWell:addSubSteps(self.useBadgeHarryOnWell, self.useBadgeCarlOnWell, self.useUnicornHornOnWell)
  self.walkToKnights:addSubSteps(self.leaveUnicornArea)
  self.talkToNiloof:addSubSteps(self.descendCave)
  self.pickUpWitchsCat:addSubSteps(self.goBackUpToIbansCavern)
  self.searchCage:addSubSteps(self.ascendToHalfSoulless, self.useDoveOnDoll)
  self.useTinderboxOnTomb:addSubSteps(self.searchBurntTomb, self.useAshOnDoll)
  self.useBucketOnBrew:addSubSteps(self.pickUpBucket, self.pickUpTinderbox)
  self.searchDoomionsChest:addSubSteps(self.useShadowOnDoll)
  self.talkToKingLathasAfterTemple:addSubSteps(self.leaveDungeonToFinish, self.leaveWestArdougneToFinish, self.goUpToLathasToFinish)
  self.beginWithLathas:setText(self.goToArdougneCastleFloor2:getText())
  self.beginWithLathas:addSubSteps(self.goToArdougneCastleFloor2, self.talkToKingLathas)
  self.startDungeon:setText(self.enterWestArdougne:getText())
  self.startDungeon:addSubSteps(self.enterWestArdougne, self.goDownCastleStairs, self.talkToKoftik)
  self.crossTheBridge:setText(self.enterTheDungeon:getText())
  self.crossTheBridge:addSubSteps(
    self.enterTheDungeon,
    self.leaveFallArea,
    self.climbNorthernRockslide1,
    self.climbNorthernRockslide2,
    self.climbNorthernRockslide3,
    self.climbNorthernRockslide4,
    self.climbOverRockslide1,
    self.climbOverRockslide2,
    self.climbOverRockslide3,
    self.shootBridgeRope,
    self.walkNorthEastOfBridge,
    self.lightArrow,
    self.useClothOnArrow,
    self.searchBagForCloth,
    self.talkToKoftikAtBridge
  )
  self.theUndergroundPass:setText(self.climbDownWell:getText())
  self.theUndergroundPass:addSubSteps(
    self.climbDownWell,
    self.collectPlank,
    self.crossThePit,
    self.climbOverRockslide4,
    self.climbOverRockslide5,
    self.crossTheGrid,
    self.pullLeverAfterGrid,
    self.orbsToFurnace,
    self.collectOrb4,
    self.collectOrb3,
    self.collectOrb2,
    self.plankRock1,
    self.plankRock2,
    self.plankRock3,
    self.collectOrb1,
    self.passTrap1,
    self.passTrap2,
    self.passTrap3,
    self.passTrap4,
    self.passTrap5
  )
  self.travelThroughUpperPass:setText(self.crossTheBridge:getText())
  self.travelThroughUpperPass:addSubSteps(self.crossTheBridge, self.theUndergroundPass)
  self.descendingDeeper:setText(self.pickCellLock:getText())
  self.descendingDeeper:addSubSteps(
    self.collectRope,
    self.pickCellLock,
    self.goThroughPipe,
    self.navigateMaze,
    self.crossLedge,
    self.digMud,
    self.useRailingOnBoulder,
    self.searchUnicornCage
  )
  self.travelThroughPassSection3:setText(self.crossTheBridge:getText())
  self.travelThroughPassSection3:addSubSteps(self.crossTheBridge, self.descendingDeeper, self.theUndergroundPass)
  self.killedAUnicorn:setText(self.travelThroughPassSection3:getText())
  self.killedAUnicorn:addSubSteps(
    self.travelThroughPassSection3,
    self.openIbansDoor,
    self.useBadgeJerroOnWell,
    self.useBadgeHarryOnWell,
    self.useBadgeCarlOnWell,
    self.useUnicornHornOnWell,
    self.killJerro,
    self.killCarl,
    self.killHarry,
    self.walkToKnights,
    self.leaveUnicornArea,
    self.searchUnicornCageAgain
  )
  self.gettingToFinalSection:setText(self.travelThroughPassSection3:getText())
  self.gettingToFinalSection:addSubSteps(self.travelThroughPassSection3, self.openIbansDoor, self.leaveUnicornArea)
  self.talkingToNiloof:setText(self.gettingToFinalSection:getText())
  self.talkingToNiloof:addSubSteps(self.gettingToFinalSection, self.talkToNiloof, self.descendCave)
  self.goTalkToKlankForGauntlets:setText(
    "Talk to Klank to obtain his gauntlets. If you've done so before, you may need to pay 5,000gp for them."
  )
  self.goTalkToKlankForGauntlets:addSubSteps(self.gettingToFinalSection, self.talkToKlankForGauntlets, self.descendCave)
  self.theWitch:setText(self.gettingToFinalSection:getText())
  self.theWitch:addSubSteps(
    self.gettingToFinalSection,
    self.searchWitchsChest,
    self.useCatOnDoor,
    self.pickUpWitchsCat,
    self.goBackUpToIbansCavern
  )
  self.imbuingTheDoll:setText(self.gettingToFinalSection:getText())
  self.imbuingTheDoll:addSubSteps(
    self.gettingToFinalSection,
    self.enterTemple,
    self.killDisciple,
    self.useDoveOnDoll,
    self.searchCage,
    self.ascendToHalfSoulless,
    self.goTalkToKlankForGauntlets,
    self.killKalrag,
    self.useAshOnDoll,
    self.searchBurntTomb,
    self.useTinderboxOnTomb,
    self.useBrewOnTomb,
    self.useBucketOnBrew,
    self.pickUpTinderbox,
    self.pickUpBucket,
    self.returnToDwarfs,
    self.useShadowOnDoll,
    self.searchDoomionsChest,
    self.killOthainian,
    self.killDoomion,
    self.killHolthion,
    self.goBackUpToIbansCavern
  )
  self.goDestroyDoll:setText(self.gettingToFinalSection:getText())
  self.goDestroyDoll:addSubSteps(
    self.gettingToFinalSection,
    self.useDollOnWell,
    self.enterTemple,
    self.killDisciple,
    self.ascendToHalfSoulless
  )
  self.wrappingUp:setText(self.talkToKingLathasAfterTemple:getText())
  self.wrappingUp:addSubSteps(
    self.talkToKingLathasAfterTemple,
    self.talkToKoftikAfterTemple,
    self.leaveDungeonToFinish,
    self.leaveWestArdougneToFinish,
    self.goUpToLathasToFinish
  )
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

---@return Section[]
function UndergroundPass:getSections()
  return {
    Section:new("Starting out", { self.talkToKingLathas, self.talkToKoftik }, {}, {}),
    Section:new("The Underground Pass", {
      self.talkToKoftikAtBridge,
      self.shootBridgeRope,
      self.crossThePit,
      self.crossTheGrid,
      self.passTrap1,
      self.collectOrb1,
      self.collectOrb2,
      self.collectOrb3,
      self.collectOrb4,
      self.orbsToFurnace,
      self.climbDownWell,
    }, {
      self.ropeMultipleInCaseYouFailAnAgilityCheck,
      self.bowNotCrossbow,
      self.arrowsMetalUnpoisonedBronzeARROWIRONARROWSTEELARROWMITHRILARROWADAMANTARROWRUNEARROW,
      self.spade,
      self.plank,
      self.bucket,
      self.tinderboxTinderbox,
      self.combatEquipment,
    }, {}),
    Section:new("Descending Deeper", {
      self.collectRope,
      self.pickCellLock,
      self.digMud,
      self.crossLedge,
      self.navigateMaze,
      self.goThroughPipe,
      self.searchUnicornCage,
      self.useRailingOnBoulder,
    }, {}, {}),
    Section:new("Cold-blooded Killing", {
      self.searchUnicornCageAgain,
      self.walkToKnights,
      self.killJerro,
      self.killHarry,
      self.killCarl,
      self.useBadgeJerroOnWell,
      self.openIbansDoor,
    }, {}, {}),
    Section:new("The Witch Kardia", { self.talkToNiloof, self.pickUpWitchsCat, self.useCatOnDoor, self.searchWitchsChest }, {}, {}),
    Section:new("Imbuing the Doll", {
      self.killHolthion,
      self.killDoomion,
      self.killOthainian,
      self.searchDoomionsChest,
      self.returnToDwarfs,
      self.goTalkToKlankForGauntlets,
      self.useBucketOnBrew,
      self.useBrewOnTomb,
      self.useTinderboxOnTomb,
      self.killKalrag,
      self.searchCage,
    }, {}, {}),
    Section:new("Entering the Temple", { self.killDisciple, self.enterTemple, self.useDollOnWell }, {}, {}),
    Section:new("Foggy Memories", { self.talkToKoftikAfterTemple, self.talkToKingLathasAfterTemple }, {}, {}),
  }
end

---@return Reward[]
function UndergroundPass:getRewards()
  return {
    Reward:questPoints(5),
    Reward:experience(SkillType.AGILITY, 3000),
    Reward:experience(SkillType.ATTACK, 3000),
    Reward:item("Iban's Staff", 1, id.Obj.IBANSTAFF),
  }
end

return UndergroundPass
