--[[To reset:
!setvar QUEST_ZAMORAK_PERM 0
!setvar QUEST_ZAMORAK_PERM_2 0
!setvar QUEST_ZAMORAK_DYING_KNIGHT_SENNTISTEN_STATE 1
!setvar QUEST_ZAMORAK_TEMP 0
!setvar QUEST_ZAMORAK_ACT3_EDICTS_CREATED 0
!setvar MINIQUEST_ZAMORAK_CIVIL_WAR 0
!setvar MINIQUEST_AFTERMATH_BASEVAR1 0
To meet the requirements:
!setvar QUEST_EGW_FINALE_MAIN 520
!setvar QUEST_HOUSE 50
!setvar EGWD_NARESSA_MET 1
!setvar ARCH_INFERNALSOURCE_MQ_CULT 6
!setvar ARCH_INFERNALSOURCE_CUTSCENES 1
!setvar ARCH_INFERNALSOURCE_FIREPLACE_DOOR_MULTI 2
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local QuestRequirement = require("src/requirements/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local Ritual = require("quests/twilight-of-the-gods/ritual")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local companionIds = {
  id.NPC.QUEST_ZAMORAK_NARESSA,
  id.NPC.QUEST_ZAMORAK_NARESSA_HOUSE_MULTI,
  id.NPC.QUEST_ZAMORAK_NARESSA_ASYLUM_ENTRANCE_MULTI,
  id.NPC.QUEST_ZAMORAK_NARESSA_ASYLUM_STARTING_ROOM_MULTI,
  id.NPC.QUEST_ZAMORAK_NARESSA_ASYLUM_MAIN_ROOM_MULTI,
  id.NPC.QUEST_ZAMORAK_GREGOROVIC,
  id.NPC.QUEST_ZAMORAK_GREGOROVIC_HOUSE_MULTI,
  id.NPC.QUEST_ZAMORAK_GREGOROVIC_ASYLUM_ENTRANCE_MULTI,
  id.NPC.QUEST_ZAMORAK_GREGOROVIC_ASYLUM_STARTING_ROOM_MULTI,
  id.NPC.QUEST_ZAMORAK_GREGOROVIC_ASYLUM_MAIN_ROOM_MULTI,
  id.NPC.QUEST_ZAMORAK_GREGOROVIC_ASYLUM_CURE_MULTI,
}
local guardianIds = {
  id.NPC.QUEST_ZAMORAK_GUARDIAN_JUNA,
  id.NPC.QUEST_ZAMORAK_GUARDIAN_DEATH,
  id.NPC.QUEST_ZAMORAK_GUARDIAN_FIARA,
  id.NPC.QUEST_ZAMORAK_GUARDIAN_OCELLUS,
  id.NPC.QUEST_ZAMORAK_GUARDIAN_VALLUTA,
}

local npc = {
  naressaAtHome = { id = id.NPC.EGWD_CITY_NARESSA, loc = wp(1688, 1222, 0) },
  sirCadian = {
    id = { id.NPC.QUEST_ZAMORAK_DYING_KNIGHT_SENNTISTEN_MULTI, id.NPC.QUEST_ZAMORAK_DYING_KNIGHT_SENNTISTEN },
    loc = wp(3329, 3446, 0),
  },
  companionsInHouse = { id = companionIds, loc = wp(1688, 1220, 0) },
  companionsAtGate = { id = companionIds, loc = wp(1798, 1336, 0) },
  companionsInAsylum = { id = companionIds, loc = wp(1939, 1497, 0) },
  abyssalSavage = { loc = wp(1969, 1497, 0) },
  demonLords = {
    id = {
      id.NPC.QUEST_ZAMORAK_KALGERION_LEADER_MULTI,
      id.NPC.QUEST_ZAMORAK_KALGERION_LEADER,
      id.NPC.QUEST_ZAMORAK_PREHISTORIC_LEADER_MULTI,
      id.NPC.QUEST_ZAMORAK_PREHISTORIC_LEADER,
      id.NPC.QUEST_ZAMORAK_ABYSSAL_LEADER_MULTI,
      id.NPC.QUEST_ZAMORAK_ABYSSAL_LEADER,
    },
    loc = wp(1989, 1495, 0),
  },
  rowenaInIncinerator = {
    id = { id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_2_MULTI, id.NPC.QUEST_ZAMORAK_SENECIANUS_ROWENA },
    loc = wp(1997, 1458, 0),
  },
  rowenaInCorner = {
    id = { id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_3_MULTI, id.NPC.QUEST_ZAMORAK_SENECIANUS_ROWENA },
    loc = wp(1976, 1466, 0),
  },
  rowenaByChair = {
    id = { id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_4_MULTI, id.NPC.QUEST_ZAMORAK_SENECIANUS_ROWENA },
    loc = wp(1968, 1484, 0),
  },
  rowenaInLargeRoom = {
    id = { id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_5_MULTI, id.NPC.QUEST_ZAMORAK_SENECIANUS_ROWENA },
    loc = wp(1955, 1497, 0),
  },
  rowenaInSmallRoom = {
    id = { id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_6_MULTI, id.NPC.QUEST_ZAMORAK_SENECIANUS_ROWENA },
    loc = wp(1947, 1504, 0),
  },
  senecianus = {
    id = { id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_MULTI, id.NPC.QUEST_ZAMORAK_SENECIANUS },
    loc = wp(1939, 1504, 0),
  },
  patients = {
    id = {
      id.NPC.QUEST_ZAMORAK_GREGOROVIC,
      id.NPC.QUEST_ZAMORAK_GREGOROVIC_ASYLUM_CURE_MULTI,
      id.NPC.QUEST_ZAMORAK_SENECIANUS,
      id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_CURE_MULTI,
    },
    loc = wp(1999, 1499, 0),
  },
  curedDemons = {
    id = {
      id.NPC.QUEST_ZAMORAK_SENECIANUS_DEMON,
      id.NPC.QUEST_ZAMORAK_SENECIANUS_ASYLUM_CURE_MULTI,
      id.NPC.QUEST_ZAMORAK_GREGOROVIC_DEMON,
      id.NPC.QUEST_ZAMORAK_GREGOROVIC_ASYLUM_CURE_MULTI,
      id.NPC.QUEST_ZAMORAK_NARESSA,
      id.NPC.QUEST_ZAMORAK_NARESSA_ASYLUM_MAIN_ROOM_MULTI,
    },
    loc = wp(1999, 1496, 0),
  },
  saradomin = { id = id.NPC.QUEST_ENDGAME_SURFACE_SARADOMIN_VISIBLE_NOCROWN, loc = wp(2980, 3341, 2) },
  saradominInScene = { id = id.NPC.QUEST_ZAMORAK_SARADOMIN, loc = wp(2980, 3341, 2) },
  sirDated = { id = { id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_1_MULTI, id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_1 }, loc = wp(3281, 3504, 0) },
  sirBerus = { id = { id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_2_MULTI, id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_2 }, loc = wp(3280, 3499, 0) },
  sirCull = { id = { id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_3_MULTI, id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_3 }, loc = wp(3275, 3500, 0) },
  sirPlus = { id = { id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_4_MULTI, id.NPC.QUEST_ZAMORAK_WHITE_KNIGHT_4 }, loc = wp(3281, 3489, 0) },
  blythe = { id = { id.NPC.QUEST_ZAMORAK_CULTIST_COLD_FEET_MULTI, id.NPC.QUEST_ZAMORAK_CULTIST_COLD_FEET }, loc = wp(2597, 7326, 0) },
  vala = { id = id.NPC.QUEST_ZAMORAK_CULTIST_1 },
  wilona = { id = id.NPC.QUEST_ZAMORAK_CULTIST_2, loc = wp(2638, 7329, 0) },
  audrey = { id = { id.NPC.QUEST_ZAMORAK_CULTIST_INFO_1 }, loc = wp(2642, 7325, 0) },
  ridley = { id = { id.NPC.QUEST_ZAMORAK_CULTIST_INFO_2 }, loc = wp(2668, 7320, 0) },
  edda = { id = { id.NPC.QUEST_ZAMORAK_CULTIST_INFO_3 }, loc = wp(2673, 7306, 0) },
  pickpocketableCultists = {
    id = {
      id.NPC.QUEST_ZAMORAK_CULTIST_INFO_1,
      id.NPC.QUEST_ZAMORAK_CULTIST_INFO_2,
      id.NPC.QUEST_ZAMORAK_CULTIST_INFO_3,
      id.NPC.QUEST_ZAMORAK_CULTIST_1,
      id.NPC.QUEST_ZAMORAK_CULTIST_2,
      id.NPC.QUEST_ZAMORAK_CULTIST_3,
      id.NPC.QUEST_ZAMORAK_CULTIST_4,
      id.NPC.QUEST_ZAMORAK_CULTIST_5,
      id.NPC.QUEST_ZAMORAK_CULTIST_6,
      id.NPC.QUEST_ZAMORAK_CULTIST_7,
      id.NPC.QUEST_ZAMORAK_CULTIST_8,
      id.NPC.QUEST_ZAMORAK_CULTIST_9,
      id.NPC.QUEST_ZAMORAK_CULTIST_10,
      id.NPC.QUEST_ZAMORAK_CULTIST_11,
      id.NPC.QUEST_ZAMORAK_CULTIST_12,
      id.NPC.QUEST_ZAMORAK_CULTIST_13,
      id.NPC.QUEST_ZAMORAK_CULTIST_14,
    },
  },
  tyne = { id = { id.NPC.QUEST_ZAMORAK_CULTIST_PRISONER_MULTI, id.NPC.QUEST_ZAMORAK_CULTIST_PRISONER }, loc = wp(2658, 7302, 0) },
  adrasteiaInLibrary = { id = { id.NPC.ADRASTEIA_LIBRARY_MULTI, id.NPC.ADRASTEIA }, loc = wp(2977, 3333, 1) },
  adrasteia = { id = { id.NPC.ADRASTEIA_THRONE_ROOM_MULTI, id.NPC.ADRASTEIA }, loc = wp(2981, 3343, 2) },
  adrasteiaInScene = { id = id.NPC.QUEST_ZAMORAK_ADRASTEIA, loc = wp(2981, 3343, 2) },
  guardiansAtTree = { id = guardianIds, loc = wp(3316, 3344, 0) },
  guardiansInGrove = { id = guardianIds, loc = wp(1243, 5656, 0) },
  ocellus = { id = id.NPC.QUEST_ZAMORAK_GUARDIAN_OCELLUS, loc = wp(1238, 5661, 0) },
  archivist = { id = { id.NPC.QUEST_ZAMORAK_ARCHIVIST_MULTI, id.NPC.QUEST_ZAMORAK_ARCHIVIST }, loc = wp(2278, 3553, 0) },
  mysticalWisp = { id = id.NPC.QUEST_ZAMORAK_ACT3_WISP, loc = wp(2892, 3048, 0) },
  automaton = { id = id.NPC.QUEST_ZAMORAK_ACT3_AUTOMATON, loc = wp(5789, 5783, 2) },
  merethiel = { id = id.NPC.NATURE_BOSS_MERETHIEL, loc = wp(1373, 5645, 0) },
  isaura = { id = id.NPC.ARCH_COLLECTOR_ISAURA, loc = wp(2923, 9701, 0) },
  gods = {
    id = {
      id.NPC.QUEST_ZAMORAK_SARADOMIN_STANDING,
      id.NPC.QUEST_ZAMORAK_ARMADYL,
      id.NPC.QUEST_ZAMORAK_AZZANADRA,
      id.NPC.QUEST_ZAMORAK_ICTHLARIN,
    },
    loc = wp(3786, 4383, 1),
  },
}

local loc = {
  ancientDoor = { id = id.Loc.EGWD_SURFACE_ENTRANCE_DOOR, loc = wp(3332, 3452, 0) },
  planningMap = { id = id.Loc.ARCH_PLANNING_MAP, loc = wp(3327, 3373, 0) },
  asylumEntrance = { loc = wp(1796, 1336, 0) },
  craneLever = { id = id.Loc.QUEST_ZAMORAK_SENNTISTEN_LEVER_CORRECT, loc = wp(1794, 1335, 0) },
  stairs = { id = id.Loc.QUEST_SENNTISTEN_BLOOD_BANK_STAIRS, loc = wp(1792, 1335, 0) },
  stairsTop = { id = id.Loc.ZAROSIAN_FURNITURE_STAIRS_TOP_ACTIVE, loc = wp(1792, 1335, 1) },
  drawer = {
    id = {
      id.Loc.QUEST_ZAMORAK_SENNTISTEN_FILINGCABINET_DRAWER_MULTI,
      id.Loc.QUEST_ZAMORAK_SENNTISTEN_FILINGCABINET_DRAWER_CLOSED,
      id.Loc.QUEST_ZAMORAK_SENNTISTEN_FILINGCABINET_DRAWER_OPEN,
    },
    loc = wp(1793, 1333, 1),
  },
  keyNotes = { id = id.Loc.QUEST_ZAMORAK_SENNTISTEN_KEY_NOTES, loc = wp(1800, 1336, 1) },
  gate = {
    id = {
      id.Loc.QUEST_ZAMORAK_SENNTISTEN_GATE_MULTI,
      id.Loc.QUEST_ZAMORAK_SENNTISTEN_GATE_LOCKED,
      id.Loc.QUEST_ZAMORAK_SENNTISTEN_GATE_UNLOCKED,
    },
  },
  elevator = { id = id.Loc.ZAROSIAN_ASYLUM_ELEVATOR_CAGE, loc = wp(1795, 1345, 0) },
  syringeCrate = { id = id.Loc.QUEST_ZAMORAK_ASYLUM_SYRINGES_CRATE, loc = wp(2002, 1449, 0) },
  spikyChair = { id = id.Loc.QUEST_ZAMORAK_ASYLUM_TORTURE_CHAIR, loc = wp(1967, 1483, 0) },
  vialCrate = { id = id.Loc.QUEST_ZAMORAK_ASYLUM_VIALS_CRATE, loc = wp(1954, 1513, 0) },
  sink = { id = id.Loc.QUEST_ZAMORAK_ASYLUM_SINK, loc = wp(1978, 1445, 0) },
  eastLadder = { id = id.Loc.FAI_FALADOR_CASTLE_LADDER_UP, loc = wp(2994, 3341, 0) },
  throneStairs = { id = id.Loc.FAI_FALADOR_CASTLE_STAIRS, loc = wp(2984, 3337, 1) },
  throneStairsTop = { id = id.Loc.FAI_FALADOR_CASTLE_STAIRSTOP_GLOFFSET, loc = wp(2984, 3338, 2) },
  jollyBoarInn = { loc = wp(3280, 3498, 0) },
  lift = { id = id.Loc.ARCH_INFERNALSOURCE_CELLAR_ENTRANCE, loc = wp(3260, 3503, 0) },
  secretPassage = {
    id = {
      id.Loc.ARCH_INFERNALSOURCE_CELLAR_FIREPLACE_MULTI,
      id.Loc.ARCH_INFERNALSOURCE_CELLAR_FIREPLACE_CRESTS_0,
      id.Loc.ARCH_INFERNALSOURCE_CELLAR_FIREPLACE_CRESTS_1,
      id.Loc.ARCH_INFERNALSOURCE_CELLAR_FIREPLACE_CRESTS_2,
      id.Loc.ARCH_INFERNALSOURCE_CELLAR_FIREPLACE_CRESTS_3,
      id.Loc.ARCH_INFERNALSOURCE_CELLAR_FIREPLACE_OPEN,
      id.Loc.ARCH_INFERNALSOURCE_CELLAR_FIREPLACE_OPEN_NO_ICON,
    },
    loc = wp(2591, 7337, 0),
  },
  robesCrate = { id = id.Loc.QUEST_ZAMORAK_DUNGEON_CRATE_2, loc = wp(2674, 7303, 0) },
  treeOfBalance = {
    id = {
      id.Loc.SEASON_GUTHIXIAN_TREE_MULTI,
      id.Loc.SEASON_GUTHIXIAN_TREE_SPRING,
      id.Loc.SEASON_GUTHIXIAN_TREE_SUMMER,
      id.Loc.SEASON_GUTHIXIAN_TREE_AUTUMN,
      id.Loc.SEASON_GUTHIXIAN_TREE_WINTER,
    },
    loc = wp(3315, 3330, 0),
  },
  standstone = { id = id.Loc.NATURE_BEINGS_ISLAND_ENTRANCE_BOAT, loc = wp(2219, 3056, 0) },
  jumpDown = { id = id.Loc.NATURE_BOSS_JUMP_DOWN_SHORTCUT, loc = wp(1361, 5636, 0) },
  taverleyDungeon = { id = id.Loc.OMGE_TAVERLY_DUNGEON_ENTRANCE, loc = wp(2884, 3396, 0) },
  shadowAndLight = { id = id.Loc.QUEST_ZAMORAK_SHADOW_LIGHT_TABLE, loc = wp(3786, 4383, 1) },
}

local knights = {
  { spokenTo = "QUEST_ZAMORAK_WHITE_KNIGHT_1", ids = npc.sirDated.id },
  { spokenTo = "QUEST_ZAMORAK_WHITE_KNIGHT_2", ids = npc.sirBerus.id },
  { spokenTo = "QUEST_ZAMORAK_WHITE_KNIGHT_3", ids = npc.sirCull.id },
  { spokenTo = "QUEST_ZAMORAK_WHITE_KNIGHT_4", ids = npc.sirPlus.id },
}

--Lights only the knights that haven't been talked to yet
---@class KnightStep: NpcStep
local KnightStep = setmetatable({}, { __index = NpcStep })
KnightStep.__index = KnightStep

function KnightStep:getActiveStep()
  self.npcIds = {}
  for _, knight in ipairs(knights) do
    if var.VarPlayer[knight.spokenTo].value == 0 then
      for _, npcId in ipairs(knight.ids) do
        self.npcIds[#self.npcIds + 1] = npcId
      end
    end
  end
  return self
end

---@class Zamorak: QuestHelper
local Zamorak = QuestHelper:new("Twilight of the Gods", "ZAMORAK")

function Zamorak:setupZones()
  self.senntisten = Zone:new(wp(1600, 962, 0), wp(2046, 1408, 0))
  self.journalLanding = Zone:new(wp(3315, 3365, 0), wp(3339, 3391, 0))
  self.asylumEntrance = Zone:new(wp(1792, 1333, 0), wp(1800, 1347, 0))
  self.asylumUpstairs = Zone:new(wp(1792, 1333, 1), wp(1800, 1347, 1))
  self.pastGate = Zone:new(wp(1792, 1339, 0), wp(1800, 1347, 0))
  self.asylum = Zone:new(wp(1920, 1409, 0), wp(2046, 1535, 0))
  self.rowenaCorridor = Zone:new(wp(2016, 1483, 0), wp(2019, 1487, 0))
  self.castleFirst = Zone:new(wp(2953, 3327, 1), wp(2999, 3354, 1))
  self.castleSecond = Zone:new(wp(2953, 3327, 2), wp(2999, 3354, 2))
  self.cellar = Zone:new(wp(2576, 7314, 0), wp(2602, 7340, 0))
  self.dungeon = Zone:new(wp(2624, 7296, 0), wp(2687, 7359, 0))
  self.guardiansMeeting = Zone:new(wp(3295, 3320, 0), wp(3335, 3360, 0))
  self.wispSpot = Zone:new(wp(2884, 3042, 0), wp(2895, 3054, 0))
  self.cache = Zone:new(wp(5760, 5760, 2), wp(5823, 5823, 2))
  self.lostGrove = Zone:new(wp(1280, 5505, 0), wp(1472, 5758, 0))
  self.fairyRingLanding = Zone:new(wp(1357, 5633, 0), wp(1361, 5637, 0))
  self.arena = Zone:new(wp(1216, 5632, 0), wp(1279, 5695, 0))
  self.taverleyDungeon = Zone:new(wp(2816, 9668, 0), wp(2973, 9855, 0))
  self.citadel = Zone:new(wp(3733, 4352, 1), wp(3823, 4439, 1))
end

function Zamorak:setupRequirements()
  self.inInstance = RegionRequirement:new()
  self.inSenntisten = ZoneRequirement:new(self.senntisten)
  self.inQuestSenntisten = Logic.AND(self.inSenntisten, self.inInstance)
  self.inJournalLanding = ZoneRequirement:new(self.journalLanding)
  self.inAsylumEntrance = ZoneRequirement:new({ self.asylumEntrance, self.asylumUpstairs })
  self.upstairs = ZoneRequirement:new(self.asylumUpstairs)
  self.isPastGate = ZoneRequirement:new(self.pastGate)
  self.inAsylum = ZoneRequirement:new(self.asylum)
  self.inCastleFirst = ZoneRequirement:new(self.castleFirst)
  self.inCastleSecond = ZoneRequirement:new(self.castleSecond)
  self.inThroneScene = Logic.AND(self.inCastleSecond, self.inInstance)
  self.atGuardiansMeeting = Logic.AND(ZoneRequirement:new(self.guardiansMeeting), self.inInstance)
  self.inCellar = ZoneRequirement:new(self.cellar)
  self.inDungeon = ZoneRequirement:new(self.dungeon)
  self.inCache = ZoneRequirement:new(self.cache)
  self.inLostGrove = ZoneRequirement:new(self.lostGrove)
  self.atFairyRing = ZoneRequirement:new(self.fairyRingLanding)
  self.inArena = ZoneRequirement:new(self.arena)
  self.inTaverleyDungeon = ZoneRequirement:new(self.taverleyDungeon)
  self.inCitadel = ZoneRequirement:new(self.citadel)
  self.nearAncientDoor = DistanceRequirement:new("Near the ancient door", loc.ancientDoor.loc, 110)
  self.nearTree = DistanceRequirement:new("Near the Tree of Balance", loc.treeOfBalance.loc, 80)
  self.nearMemorial = DistanceRequirement:new("Near the Memorial to Guthix", npc.archivist.loc, 60)

  self.naressaMet = VarRequirement:new("EGWD_NARESSA_MET", 1, "==", "VarPlayer", "Meet Naressa in Senntisten")
  self.eyesInTheirStars =
    VarRequirement:new("ARCH_INFERNALSOURCE_MQ_CULT", 6, "==", "VarPlayer", "Complete the Eyes in Their Stars mystery")
  self.circuitUnlocked = VarRequirement:new("TPR_6TH_AGE_CIRCUIT_UPGRADE", 1)
  self.missingPresumedDeathDone = QuestRequirement:new("SLISKE1", "Missing, Presumed Death")
  self.groveRingRepaired = VarRequirement:new("FAIRYRING_THE_LOST_GROVE_UNLOCKED", 1)
  self.siteMapOpen = WidgetRequirement:new("static", id.Component.ARCH_SITE_MAP__MAINMODAL_WINDOW, true, false)
  self.fastTravelShown = Logic.AND(self.siteMapOpen, WidgetRequirement:new("static", id.Component.ARCH_SITE_MAP__POPUP_WINDOW, true, false))
  self.pouchOpen = WidgetRequirement:new("static", id.Component.CURRENCY__MAINMODAL_WINDOW, true, false)
  self.favouritesOpen = WidgetRequirement:new("static", id.Component.TOPLEVEL_V2_INVENTORY__BONDS_POUCH_LAYER, true, false)
  self.strandsFavourites = {}
  for slot = 1, 8 do
    self.strandsFavourites[slot] = VarRequirement:new("CURRENCY_FAVOURITE_" .. slot, 55)
  end
  self.strandsFavourite = Logic.OR(self.strandsFavourites)
  self.diversionsShown = WidgetRequirement:new("static", id.Component.CURRENCY__ACCORDION_DND_CONTENT_LAYER, true, false)
  self.addRuneOpen = WidgetRequirement:new("static", id.Component.ADD_RUNE__MAINMODAL_WINDOW, true, false)
  self.fakeWindowOpen = WidgetRequirement:new("static", id.Component.QUEST_COMPLETE_INTERFACE_FAKE__MAIN_LAYER, true, false)

  self.drawerUnlocked = VarRequirement:new("QUEST_ZAMORAK_FILINGCABINET_DRAWER", 1)
  self.trailStarted = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 1)
  self.rowenaInIncinerator = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 2)
  self.rowenaInCorner = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 3)
  self.rowenaByChair = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 4)
  self.rowenaInLargeRoom = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 5)
  self.rowenaInSmallRoom = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 6)
  self.reachedIncinerator = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 3, ">=")
  self.reachedChair = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_STATE", 5, ">=")
  self.chairSearched = VarRequirement:new("QUEST_ZAMORAK_ASYLUM_TORTURE_CHAIR_INGREDIENT_FOUND", 1)
  self.cureHandedOver = VarRequirement:new("QUEST_ZAMORAK_SENECIANUS_ASYLUM_CURE_MULTI", 1, ">=")
  self.inCureScene = NpcRequirement:new("Cure scene", npc.patients.id, self.asylum)
  self.blytheDone = VarRequirement:new("QUEST_ZAMORAK_CULTIST_COLD_FEET", 1)
  self.ritualJoined = VarRequirement:new("QUEST_ZAMORAK_DUNGEON_RITUAL_COMPLETE", 1)
  self.audreyTalked = VarRequirement:new("QUEST_ZAMORAK_CULTIST_INFO_1", 1)
  self.ridleyTalked = VarRequirement:new("QUEST_ZAMORAK_CULTIST_INFO_2", 1)
  self.eddaTalked = VarRequirement:new("QUEST_ZAMORAK_CULTIST_INFO_3", 1)
  self.tyneHasRobes = VarRequirement:new("QUEST_ZAMORAK_CULTIST_PRISONER", 1, ">=")
  self.tyneEscaped = VarRequirement:new("QUEST_ZAMORAK_CULTIST_PRISONER", 2, ">=")
  self.askedAboutAssault = VarRequirement:new("QUEST_ZAMORAK_ACT_2_DEFEAT_ZAMORAK_1", 1)
  self.askedAboutPortal = VarRequirement:new("QUEST_ZAMORAK_ACT_2_DEFEAT_ZAMORAK_2", 1)
  self.askedAboutDemons = VarRequirement:new("QUEST_ZAMORAK_ACT_2_DEFEAT_ZAMORAK_3", 1)
  self.wispAppeared = NpcRequirement:new("Mystical wisp", npc.mysticalWisp.id, self.wispSpot)

  self.journal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL):setHighlightInInventory()
  self.journalAway = Logic.AND(self.journal, Logic.NOT(self.nearAncientDoor))
  self.journalAwayFromTree = Logic.AND(self.journal, Logic.NOT(self.nearTree))
  self.shadowRing = ItemRequirement:new("Pontifex shadow ring", { id.Obj.QUEST_SENNTISTEN_RING, id.Obj.QUEST_EGW_FINALE_RING })
    :setHighlightInInventory()
    :hideConditioned(self.naressaMet)
  self.memoryStrands = ItemRequirement:new("Memory strands", id.Obj.HOG_MOTE):includeCurrencyPouch()
  self.sixthAgeCircuit =
    ItemRequirement:new("Sixth-Age circuit", id.Obj.TSD_RING):setHighlightInInventory():hideConditioned(Logic.NOT(self.circuitUnlocked))
  self.memorialTeleport = Logic.OR("Teleport to Guthix Memorial", self.memoryStrands, self.sixthAgeCircuit)
  self.invitationBox = ItemRequirement:new("Invitation box", id.Obj.SLISKE1_INVITATION_BOX)
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.missingPresumedDeathDone))
  self.archaeologyTeleport = ItemRequirement:new("Archaeology teleport", id.Obj.ARCH_TELETAB)
  self.karamjaGloves = ItemRequirement:new("Karamja gloves 3 or 4", { id.Obj.ATJUN_GLOVES_HARD, id.Obj.ATJUN_GLOVES_ELITE })
  self.ringOfRespawn = ItemRequirement:new("Ring of respawn", {
    id.Obj.ENCHANTED_JADE_RING_USED,
    id.Obj.ENCHANTED_JADE_RING_NEW,
    id.Obj.ENCHANTED_JADE_RING_CHARGED,
  })

  self.keys = ItemRequirement:new("Chain of keys", id.Obj.QUEST_ZAMORAK_SENNTISTEN_KEYCHAIN)
  self.keyInstructions = ItemRequirement:new("Key instructions", id.Obj.QUEST_ZAMORAK_SENNTISTEN_KEY_NOTES)
  self.vial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY):setNote("Saves a trip in the asylum")
  self.syringe = ItemRequirement:new("Syringe", id.Obj.QUEST_ZAMORAK_ASYLUM_SYRINGE):setHighlightInInventory()
  self.ashes = ItemRequirement:new("Infernal ashes", id.Obj.INFERNAL_ASHES):setHighlightInInventory():setRightClick()
  self.vileWater = ItemRequirement:new("Vial of vile water", id.Obj.QUEST_ZAMORAK_ASYLUM_RANCID_WATER):setHighlightInInventory()
  self.potion = ItemRequirement:new("Experimental potion #6", id.Obj.QUEST_ZAMORAK_ASYLUM_NABOR_CONCOCTION_6):setHighlightInInventory()
  self.blood = ItemRequirement:new("Syringe of Chthonian blood", id.Obj.QUEST_ZAMORAK_ASYLUM_CHTHONIAN_BLOOD):setHighlightInInventory()
  self.cure = ItemRequirement:new("SIPD cure", id.Obj.QUEST_ZAMORAK_ASYLUM_CURE)
  self.scroll = ItemRequirement:new("Break Curse scroll", id.Obj.QUEST_ZAMORAK_ASYLUM_SCROLL)
  self.syringeTaken = Logic.OR(self.syringe, self.blood, self.cure)
  self.vialTaken = Logic.OR(self.vial, self.vileWater, self.potion, self.cure)
  self.robes = Logic.AND(
    ItemRequirement:new("Cultist robe hood", id.Obj.QUEST_ZAMORAK_DUNGEON_ROBES_HEAD),
    ItemRequirement:new("Cultist robe top", id.Obj.QUEST_ZAMORAK_DUNGEON_ROBES_TOP),
    ItemRequirement:new("Cultist robe bottom", id.Obj.QUEST_ZAMORAK_DUNGEON_ROBES_BOTTOM)
  )
  self.hoodWorn = ItemRequirement:new("Cultist robe hood", id.Obj.QUEST_ZAMORAK_DUNGEON_ROBES_HEAD):equipped()
  self.topWorn = ItemRequirement:new("Cultist robe top", id.Obj.QUEST_ZAMORAK_DUNGEON_ROBES_TOP):equipped()
  self.bottomWorn = ItemRequirement:new("Cultist robe bottom", id.Obj.QUEST_ZAMORAK_DUNGEON_ROBES_BOTTOM):equipped()
  self.robesWorn = Logic.AND(self.hoodWorn, self.topWorn, self.bottomWorn)
  self.castIronKey = ItemRequirement:new("Cast iron key", id.Obj.QUEST_ZAMORAK_DUNGEON_PRISONER_KEY)
  self.spareRobes = ItemRequirement:new("Spare cultist robes", id.Obj.QUEST_ZAMORAK_DUNGEON_PRISONER_ROBES)
  self.readyInDungeon = Logic.AND(self.inDungeon, self.robesWorn)
  self.gettingBackIn = Logic.AND(self.blytheDone, Logic.NOT(self.tyneEscaped), Logic.NOT(self.readyInDungeon))
  self.totallyNotAPenguinScanner = ItemRequirement:new("Energy scanner", id.Obj.QUEST_ZAMORAK_EDICTS_ENERGY_SCANNER)
    :setHighlightInInventory()
  self.crate = ItemRequirement:new("Crate of birds", id.Obj.QUEST_ZAMORAK_EFFIGY_CRATE)
  self.doll = ItemRequirement:new("Me?", id.Obj.QUEST_ZAMORAK_EFFIGY_PLAYER)
  self.crateLost = Logic.NOT(self.crate)
  self.dollLost = Logic.NOT(self.doll)
  self.oneSlot = FreeInventorySlotRequirement:new(1)
  self.threeSlots = FreeInventorySlotRequirement:new(3)
  self.fourSlots = FreeInventorySlotRequirement:new(4)

  self.skillReqs = {
    SkillRequirement:new(SkillType.DIVINATION, 80),
    SkillRequirement:new(SkillType.THIEVING, 60),
  }
  self.combatGear = Requirement:new("Combat gear"):setNote("For the aggressive demons in Senntisten.")
  self.food = Requirement:new("Food")
  self.generalReqs = { self.naressaMet, self.eyesInTheirStars }
  self.itemRecs = {
    self.combatGear,
    self.food,
    self.vial,
    self.journal,
    self.shadowRing,
    self.memorialTeleport,
    self.invitationBox,
    self.archaeologyTeleport,
    self.karamjaGloves,
    self.ringOfRespawn,
  }
end

function Zamorak:setupSteps()
  local function toAsylumEntrance(target, text)
    return ConditionalStep:new(self, self.enterAncientDoor, text)
      :addStep(self.inAsylumEntrance, target)
      :addStep(self.inQuestSenntisten, self.walkToAsylum)
      :addStep(self.journalAway, self.teleportWithJournal)
  end

  local function toAsylum(target, text)
    return ConditionalStep:new(self, self.enterAncientDoor, text)
      :addStep(self.inAsylum, target)
      :addStep(self.isPastGate, self.operateElevator)
      :addStep(self.inAsylumEntrance, self.passGate)
      :addStep(self.inQuestSenntisten, self.walkToAsylum)
      :addStep(self.journalAway, self.teleportWithJournal)
  end

  local function toThroneRoom(outside, inside, text)
    return ConditionalStep:new(self, self.climbEastLadder, text)
      :addStep(self.inThroneScene, inside)
      :addStep(self.inCastleSecond, outside)
      :addStep(self.inCastleFirst, self.climbThroneStairs)
  end

  local function toArena(target, text)
    return ConditionalStep:new(self, self.travelToGrove, text)
      :addStep(self.inArena, target)
      :addStep(self.atFairyRing, self.jumpDown)
      :addStep(self.inLostGrove, self.talkToMerethiel)
  end

  self.teleportWithJournal = DetailedStep:new(self, "Teleport with your Archaeology journal.", nil, self.journal)
  self.teleportWithShadowRing =
    DetailedStep:new(self, "Use your pontifex shadow ring to teleport to the Senntisten cathedral.", nil, self.shadowRing)
  self.walkToAsylum = DetailedStep:new(self, "Go to the asylum entrance, north-east of the crater.", loc.asylumEntrance.loc)
  self.walkEast = DetailedStep:new(self, "Walk east towards the abyssal savages.", npc.abyssalSavage.loc)
  self.followCorridor =
    DetailedStep:new(self, "Leave the demon lords' room to the east and follow the corridor south.", self.rowenaCorridor:centre())
  self.goDownstairs = LocStep:new(self, "Go back downstairs.", loc.stairsTop.id, loc.stairsTop.loc)
  self.wearRobes = DetailedStep:new(self, "Wear the cultist robe hood, top and bottom.", nil, self.hoodWorn, self.topWorn, self.bottomWorn)
  self.useAshes =
    DetailedStep:new(self, "Right-click the infernal ashes, choose Use and click the vial of vile water.", nil, self.ashes, self.vileWater)
      :makes(id.Obj.QUEST_ZAMORAK_ASYLUM_NABOR_CONCOCTION_6)
  self.useBlood = DetailedStep:new(self, "Use the syringe of Chthonian blood on the experimental potion.", nil, self.blood, self.potion)
    :makes(id.Obj.QUEST_ZAMORAK_ASYLUM_CURE)
  self.workOutCure = DetailedStep:new(self, "Work out a cure from the notes around the asylum and make it.")
  self.scan = DetailedStep:new(self, "Scan with the energy scanner.", nil, self.totallyNotAPenguinScanner)
  self.travelByFairyRing = DetailedStep:new(self, "Use fairy ring BJS to travel to the Lost Grove.")
  self.goToWisps = DetailedStep
    :new(self, "Go to the gleaming wisp colony on Karamja and wait for the mystical wisp to appear.", npc.mysticalWisp.loc)
    :addRecommended(self.karamjaGloves)
    :addTele()
  self.teleportToMemorial =
    DetailedStep:new(self, "Use your Sixth-Age circuit to teleport to the Guthix memorial.", nil, self.sixthAgeCircuit)
  self.openInvitationBox = DetailedStep
    :new(self, "Open your invitation box to go to the Empyrean Citadel.", nil, self.invitationBox, self.fourSlots)
    :addDialogStep("Yes")

  self.clickSenntisten =
    WidgetStep:new(self, "Click Senntisten on the map.", { { interfaceId = 667, staticId = 11, categoryId = 0, dynamicId = 6 } }, "dynamic")
  self.fastTravel = WidgetStep:new(self, "Click Fast travel.", { id.Component.ARCH_SITE_MAP__TELEPORT_BUTTON_CONTROL_LAYER })
  self.openFavourites = WidgetStep:new(
    self,
    "Click the currency pouch button.",
    { { interfaceId = 1473, staticId = 10, categoryId = 1, dynamicId = 2 } },
    "dynamic"
  )
  self.teleportFromFavourites = {}
  for slot = 1, 8 do
    self.teleportFromFavourites[slot] = WidgetStep:new(
      self,
      "Right-click the memory strands and choose Teleport.",
      { { interfaceId = 1473, staticId = 21, categoryId = 0, dynamicId = 9 + slot } },
      "dynamic"
    )
  end
  self.openPouch = WidgetStep:new(
    self,
    "Right-click the currency pouch button and choose View All Currency.",
    { { interfaceId = 1473, staticId = 10, categoryId = 1, dynamicId = 2 } },
    "dynamic"
  )
  self.openDiversions = WidgetStep:new(self, "Open Distractions and Diversions.", { id.Component.CURRENCY__ACCORDION_DND_BUTTON_LAYER })
  self.teleportWithStrands = WidgetStep:new(
    self,
    "Right-click the memory strands and choose Teleport.",
    { { interfaceId = 1790, staticId = 38, categoryId = 0, dynamicId = 55 } },
    "dynamic"
  )
  self.closeFakeWindow =
    WidgetStep:new(self, "Close the quest complete window.", { id.Component.QUEST_COMPLETE_INTERFACE_FAKE__CLOSE_BUTTON })

  self.readPlanningMap = LocStep:new(self, "Click the planning map.", loc.planningMap.id, loc.planningMap.loc)
  self.enterAncientDoor = LocStep
    :new(self, "Enter the ancient door north of the Archaeology Guild.", loc.ancientDoor.id, loc.ancientDoor.loc)
    :addDialogStep("Yes.")
    :addRecommended(self.journal)
    :addTele()
  self.pullLever = LocStep:new(self, "Pull the crane lever under the desk.", loc.craneLever.id, loc.craneLever.loc)
  self.climbStairs = LocStep:new(self, "Go upstairs.", loc.stairs.id, loc.stairs.loc)
  self.searchDrawer = LocStep:new(self, "Search the drawer of the filing cabinet.", loc.drawer.id, loc.drawer.loc, self.oneSlot)
  self.searchNotes = LocStep:new(self, "Search the notes on the floor.", loc.keyNotes.id, loc.keyNotes.loc, self.oneSlot)
  self.openGate = LocStep:new(self, "Open the gate.", loc.gate.id, nil, self.keys, self.keyInstructions):addDialogStep("Short purple key")
  self.reopenGate = LocStep:new(self, "Open the gate.", loc.gate.id)
  self.passGate = LocStep:new(self, "Walk through the gate.", loc.gate.id)
  self.operateElevator = LocStep:new(self, "Operate the asylum elevator.", loc.elevator.id, loc.elevator.loc)
  self.takeSyringe = LocStep:new(
    self,
    "Search the crate of syringes in the south-west corner of the incinerator room.",
    loc.syringeCrate.id,
    loc.syringeCrate.loc,
    self.oneSlot
  )
  self.fillVial = LocStep:new(self, "Fill the vial at the sink in the south-west operating room.", loc.sink.id, loc.sink.loc, self.vial)
    :addDialogStep("Yes")
    :makes(id.Obj.QUEST_ZAMORAK_ASYLUM_RANCID_WATER)
  self.searchChair = LocStep:new(self, "Search the spiky chair.", loc.spikyChair.id, loc.spikyChair.loc, self.oneSlot)
  self.takeVial = LocStep:new(
    self,
    "Search the crate of vials in the small room north-east of Senecianus.",
    loc.vialCrate.id,
    loc.vialCrate.loc,
    self.oneSlot
  )
  self.climbEastLadder = LocStep
    :new(self, "Climb the ladder in the east of the White Knights' Castle.", loc.eastLadder.id, loc.eastLadder.loc)
    :addCoords(loc.eastLadder.loc)
    :addRecommended(self.ringOfRespawn)
    :addDialogStep("Falador")
    :addTele()
  self.climbThroneStairs = LocStep:new(self, "Climb the stairs to the throne room.", loc.throneStairs.id, loc.throneStairs.loc)
    :addCoords(loc.throneStairs.loc)
    :addDialogStep("Twilight of the Gods.")
  self.leaveThroneRoom = LocStep:new(self, "Go down the stairs.", loc.throneStairsTop.id, loc.throneStairsTop.loc)
    :addCoords(loc.throneStairsTop.loc)
  self.descendLift = LocStep:new(self, "Descend the lift west of the Jolly Boar Inn.", loc.lift.id, loc.lift.loc, self.threeSlots)
    :addDialogStep("Yes.")
  self.returnDownLift =
    LocStep:new(self, "Descend the lift west of the Jolly Boar Inn.", loc.lift.id, loc.lift.loc):addDialogStep("Yes."):addTele()
  self.climbDownPassage = LocStep:new(
    self,
    "Climb down the secret passage in the fireplace to the north.",
    loc.secretPassage.id,
    loc.secretPassage.loc,
    self.hoodWorn,
    self.topWorn,
    self.bottomWorn
  )
  self.reclaimRobes = LocStep:new(
    self,
    "Click the secret passage in the fireplace to the north for new robes from Vala.",
    loc.secretPassage.id,
    loc.secretPassage.loc
  )
  self.searchCrate =
    LocStep
      :new(self, "Search the crate against the south wall of the south-east room.", loc.robesCrate.id, loc.robesCrate.loc, self.castIronKey)
      :addCoords(loc.robesCrate.loc)
  self.talkToTree = LocStep
    :new(self, "Talk to the Tree of Balance south of the Archaeology Guild.", loc.treeOfBalance.id, loc.treeOfBalance.loc)
    :addDialogStep("Continue Twilight of the Gods.")
    :addRecommended(self.journal)
    :addTele()
  self.travelByStandstone = LocStep:new(
    self,
    "Inspect the standstone west of the incandescent wisp colony (fairy ring BKP) to travel to the Lost Grove.",
    loc.standstone.id,
    loc.standstone.loc
  )
    :addDialogStep("Touch.", "Touch and don't ask again.")
    :addTele(Lodestones.Yanille) --default is elf lands, which is not great
  self.jumpDown = LocStep:new(self, "Jump down the shortcut.", loc.jumpDown.id, loc.jumpDown.loc)
  self.enterTaverleyDungeon =
    LocStep:new(self, "Climb down the steps into Taverley Dungeon.", loc.taverleyDungeon.id, loc.taverleyDungeon.loc, self.oneSlot)
      :addCoords(loc.taverleyDungeon.loc)
      :addRecommended(self.archaeologyTeleport)
      :addDialogStep("Collectors", "Isaura")
      :addTele()
  self.talkToShadowAndLight =
    LocStep:new(self, "Talk to Shadow and Light on the table.", loc.shadowAndLight.id, loc.shadowAndLight.loc, self.fourSlots)

  self.talkToNaressa =
    NpcStep
      :new(self, "Talk to Naressa in her house at the Nodon Front, west of the cathedral.", npc.naressaAtHome.id, npc.naressaAtHome.loc)
      :addDialogStep("Leave")
  self.acceptQuest = NpcStep:new(self, "Talk to Sir Cadian outside the ancient door.", npc.sirCadian.id, npc.sirCadian.loc)
    :addDialogStep("Accept quest")
    :addRecommended(self.journal)
    :addTele()
  self.talkToCadian = NpcStep:new(self, "Talk to Sir Cadian again.", npc.sirCadian.id, npc.sirCadian.loc):addTele()
  self.talkInHouse = NpcStep:new(
    self,
    "Follow the blood trail to Naressa's house at the Nodon Front and talk to Naressa or Gregorovic.",
    npc.companionsInHouse.id,
    npc.companionsInHouse.loc
  ):addDialogStep("Gregorovic? What are you doing here?", "Uh, Naressa, you're still here?", "I'll come with you now.")
  self.talkAtGate = NpcStep:new(self, "Talk to Naressa or Gregorovic.", npc.companionsAtGate.id, npc.companionsAtGate.loc)
  self.talkAtGateAgain = NpcStep:new(self, "Talk to Naressa or Gregorovic again.", npc.companionsAtGate.id, npc.companionsAtGate.loc)
  self.talkInStartingRoom =
    NpcStep:new(self, "Talk to Naressa or Gregorovic north of the elevator.", npc.companionsInAsylum.id, npc.companionsInAsylum.loc)
  self.talkToLords = NpcStep:new(self, "Talk to one of the demon lords.", npc.demonLords.id, npc.demonLords.loc)
    :addDialogStep("I'm sorry. They must have been desperate.", "What they did was horrific.")
  self.followToIncinerator = NpcStep:new(
    self,
    "Follow Rowena into the incinerator room, west of the corridor's south end.",
    npc.rowenaInIncinerator.id,
    npc.rowenaInIncinerator.loc
  )
  self.followToCorner = NpcStep:new(self, "Follow Rowena west into the next room.", npc.rowenaInCorner.id, npc.rowenaInCorner.loc)
  self.followToChair = NpcStep:new(
    self,
    "Follow Rowena up the side hallway to the north, into the first room on the left.",
    npc.rowenaByChair.id,
    npc.rowenaByChair.loc
  )
  self.followToLargeRoom = NpcStep:new(
    self,
    "Follow Rowena out of the north doorway, west along the corridor and into the large room to the north.",
    npc.rowenaInLargeRoom.id,
    npc.rowenaInLargeRoom.loc
  )
  self.followToSmallRoom = NpcStep:new(
    self,
    "Follow Rowena up the stairs to the west and into the small room on the right.",
    npc.rowenaInSmallRoom.id,
    npc.rowenaInSmallRoom.loc
  )
  self.talkToSenecianus =
    NpcStep:new(self, "Talk to Senecianus behind the receptionist counter.", npc.senecianus.id, npc.senecianus.loc, self.oneSlot)
  self.drawBlood = NpcStep:new(self, "Use the syringe on Senecianus.", npc.senecianus.id, npc.senecianus.loc, self.syringe)
    :addIcon(id.Obj.QUEST_ZAMORAK_ASYLUM_SYRINGE)
    :makes(id.Obj.QUEST_ZAMORAK_ASYLUM_CHTHONIAN_BLOOD)
  self.handOverCure = NpcStep:new(
    self,
    "Give the cure to one of the demon lords in the north-east room.",
    npc.demonLords.id,
    npc.demonLords.loc,
    self.cure,
    self.scroll
  )
    :addDialogStep("Yes")
    :addRoute(
      wp(1947, 1504, 0),
      wp(1949, 1502, 0),
      wp(1949, 1498, 0),
      wp(1960, 1496, 0),
      wp(1961, 1490, 0),
      wp(1960, 1490, 0),
      wp(1960, 1487, 0),
      wp(1968, 1487, 0),
      wp(1969, 1480, 0),
      wp(1975, 1480, 0),
      wp(1976, 1475, 0),
      wp(1977, 1466, 0),
      wp(1996, 1458, 0),
      wp(2015, 1462, 0),
      wp(2018, 1467, 0),
      wp(2016, 1485, 0),
      wp(2016, 1497, 0),
      wp(1989, 1495, 0)
    )
  self.startCureScene = NpcStep:new(self, "Talk to Gregorovic or Senecianus.", npc.patients.id, npc.patients.loc)
    :addDialogStep("This is for the best, Greg.", "Die, you monster.")
  self.returnToCureScene = NpcStep:new(self, "Talk to one of the demon lords.", npc.demonLords.id, npc.demonLords.loc):addDialogStep("Yes.")
  self.talkAfterCure = NpcStep:new(self, "Talk to Naressa, Erasinus or Senecianus.", npc.curedDemons.id, npc.curedDemons.loc)
  self.enterThroneRoom = NpcStep:new(self, "Talk to Saradomin in the throne room.", npc.saradomin.id, npc.saradomin.loc)
    :addDialogStep("Twilight of the Gods.", "Yes")
  self.talkToSaradomin = NpcStep:new(self, "Talk to Saradomin.", npc.saradominInScene.id, npc.saradominInScene.loc)
    :addDialogStep("Yes, Zamorak must be stopped.", "I have no quarrel with Zamorak")
  self.watchBilrach = NpcStep:new(self, "Watch the cutscene.", npc.saradominInScene.id, npc.saradominInScene.loc)
    :addDialogStep("Yes.", "No.")
  self.askSaradomin = NpcStep:new(self, "Ask Saradomin all three questions.", npc.saradominInScene.id, npc.saradominInScene.loc)
    :addDialogStepWithExclusion("Can you assault Zamorak directly?", self.askedAboutAssault)
    :addDialogStepWithExclusion("Can the summoning portal at the Infernal Source be disrupted?", self.askedAboutPortal)
    :addDialogStepWithExclusion("Why don't we just kill the attacking demons?", self.askedAboutDemons)
  self.getScanner = NpcStep:new(self, "Talk to Saradomin for an energy scanner.", npc.saradomin.id, npc.saradomin.loc, self.oneSlot)
    :addDialogStep("Twilight of the Gods.")
  self.talkToKnights = KnightStep:new(self, "Talk to the four White Knights at the Jolly Boar Inn.", nil, loc.jollyBoarInn.loc):addTele()
  self.answerBlythe = NpcStep:new(self, "Talk to Blythe and answer her questions.", npc.blythe.id, npc.blythe.loc, self.threeSlots)
    :addDialogStep("Growth through chaos", "Philippa Wharton", "Dagon")
  self.talkToBlythe = NpcStep:new(self, "Talk to Blythe and answer her questions.", npc.blythe.id, npc.blythe.loc, self.threeSlots)
  self.askVala = NpcStep:new(self, "Talk to Vala for new cultist robes.", npc.vala.id, nil, self.threeSlots):addDialogStep("I lost them.")
  self.pickpocketCultist = NpcStep:new(
    self,
    "Right-click pickpocket one of the available cultists until you get a key.",
    npc.pickpocketableCultists.id,
    nil,
    self.oneSlot
  ):setRightClick()
  self.chantWithWilona = NpcStep:new(self, "Talk to Wilona and join the ritual.", npc.wilona.id, npc.wilona.loc)
    :addDialogStep("Yes.", "Domine fortis chaos", "In sanguine et in morte", "Honoramus tibi hoc sacrificium")
  self.talkToAudrey = NpcStep:new(self, "Talk to Audrey by the east pillar.", npc.audrey.id, npc.audrey.loc)
  self.talkToRidley = NpcStep:new(self, "Talk to Ridley in the east hallway.", npc.ridley.id, npc.ridley.loc)
  self.talkToEdda = NpcStep:new(self, "Talk to Edda in the south-east room.", npc.edda.id, npc.edda.loc)
  self.giveRobesToTyne =
    NpcStep:new(self, "Give the spare robes to Tyne in the jail cell to the west.", npc.tyne.id, npc.tyne.loc, self.spareRobes)
  self.talkToTyneAgain = NpcStep:new(self, "Talk to Tyne again.", npc.tyne.id, npc.tyne.loc)
  self.talkInLibrary = NpcStep:new(
    self,
    "Talk to Adrasteia in the library on the castle's first floor.",
    npc.adrasteiaInLibrary.id,
    npc.adrasteiaInLibrary.loc
  )
  self.talkToGuardiansAtTree = NpcStep:new(self, "Talk to one of the guardians of Guthix.", npc.guardiansAtTree.id, npc.guardiansAtTree.loc)
  self.talkToArchivist = NpcStep
    :new(self, "Talk to the Archivist at the pool of the Memorial to Guthix.", npc.archivist.id, npc.archivist.loc)
    :addRecommended(self.memorialTeleport)
    :addTele()
  self.enterWisp = NpcStep:new(self, "Interact with the mystical wisp.", npc.mysticalWisp.id, npc.mysticalWisp.loc)
  self.talkToAutomaton = NpcStep:new(self, "Talk to the confused automaton.", npc.automaton.id, npc.automaton.loc)
  self.talkToMerethiel = NpcStep:new(self, "Talk to Merethiel.", npc.merethiel.id, npc.merethiel.loc)
    :addDialogStep("Yes", "Yes - please send me in.")
  self.meetGuardians = NpcStep:new(self, "Talk to one of the guardians of Guthix.", npc.guardiansInGrove.id, npc.guardiansInGrove.loc)
  self.showCrate =
    NpcStep:new(self, "Talk to one of the guardians of Guthix.", npc.guardiansInGrove.id, npc.guardiansInGrove.loc, self.crate)
  self.reportFirstRitual = NpcStep:new(self, "Talk to one of the guardians of Guthix.", npc.guardiansInGrove.id, npc.guardiansInGrove.loc)
  self.reportSecondRitual =
    NpcStep:new(self, "Talk to one of the guardians of Guthix.", npc.guardiansInGrove.id, npc.guardiansInGrove.loc, self.oneSlot)
  self.reportThirdRitual = NpcStep:new(self, "Talk to one of the guardians of Guthix.", npc.guardiansInGrove.id, npc.guardiansInGrove.loc)
  self.askOcellus = NpcStep:new(self, "Talk to Ocellus for a new doll.", npc.ocellus.id, npc.ocellus.loc, self.oneSlot)
  self.talkToIsaura = NpcStep:new(
    self,
    "Travel through Taverley Dungeon to the Black Knights' Base and talk to Isaura in its north-east corner.",
    npc.isaura.id,
    npc.isaura.loc,
    self.oneSlot
  ):addDialogStep("Yes")
  self.talkToAdrasteia = NpcStep:new(self, "Talk to Adrasteia in the throne room.", npc.adrasteia.id, npc.adrasteia.loc)
    :addDialogStep("Twilight of the Gods.", "Yes.")
  self.talkToAdrasteiaInScene = NpcStep:new(self, "Talk to Adrasteia.", npc.adrasteiaInScene.id, npc.adrasteiaInScene.loc)
  self.askForTeleport =
    NpcStep:new(self, "Talk to Adrasteia for a teleport to the Empyrean Citadel.", npc.adrasteia.id, npc.adrasteia.loc, self.fourSlots)
      :addDialogStep("Twilight of the Gods.", "Yes.", "Yes please.")
      :addRecommended(self.invitationBox)
  self.askForTeleportInScene = NpcStep:new(
    self,
    "Talk to Adrasteia for a teleport to the Empyrean Citadel.",
    npc.adrasteiaInScene.id,
    npc.adrasteiaInScene.loc,
    self.fourSlots
  ):addDialogStep("Yes please.")
  self.talkToGods = NpcStep:new(self, "Talk to one of the gods.", npc.gods.id, npc.gods.loc, self.fourSlots)

  self.meetNaressa = ConditionalStep:new(self, self.enterAncientDoor, "Meet Naressa at the Nodon Front in Senntisten.")
    :addStep(self.inSenntisten, self.talkToNaressa)
    :addStep(self.fastTravelShown, self.fastTravel)
    :addStep(self.siteMapOpen, self.clickSenntisten)
    :addStep(self.inJournalLanding, self.readPlanningMap)
    :addStep(self.shadowRing, self.teleportWithShadowRing)
    :addStep(self.journal, self.teleportWithJournal)
  self.beginQuest = ConditionalStep
    :new(self, self.acceptQuest, "Talk to Sir Cadian outside the ancient door, north of the Archaeology Guild.")
    :addStep(self.journalAway, self.teleportWithJournal)
  self.startQuest = ConditionalStep:new(self, self.meetNaressa):addStep(self.naressaMet, self.beginQuest)
  self.finishTalk = ConditionalStep:new(self, self.talkToCadian, "Finish talking to Sir Cadian at the ancient door.")
    :addStep(self.journalAway, self.teleportWithJournal)
  self.findNaressa = ConditionalStep
    :new(self, self.enterAncientDoor, "Talk to Naressa or Gregorovic in Naressa's house at the Nodon Front.")
    :addStep(self.inQuestSenntisten, self.talkInHouse)
    :addStep(self.journalAway, self.teleportWithJournal)
  self.meetAtAsylum = toAsylumEntrance(self.talkAtGate, "Talk to Naressa or Gregorovic at the asylum entrance.")
  self.askAboutGate = toAsylumEntrance(self.talkAtGateAgain, "Talk to Naressa or Gregorovic again.")
  self.findKey = ConditionalStep:new(self, self.pullLever)
    :addStep(Logic.AND(self.keys, self.keyInstructions, self.upstairs), self.goDownstairs)
    :addStep(Logic.AND(self.keys, self.keyInstructions), self.openGate)
    :addStep(Logic.AND(self.upstairs, self.drawerUnlocked, Logic.NOT(self.keys)), self.searchDrawer)
    :addStep(Logic.AND(self.upstairs, Logic.NOT(self.keyInstructions)), self.searchNotes)
    :addStep(self.upstairs, self.goDownstairs)
    :addStep(Logic.OR(self.drawerUnlocked, self.keys), self.climbStairs)
  self.gatePuzzle = PuzzleWrapperStep:new(self, self.findKey, "Find a way through the locked gate.")
  self.unlockGate = toAsylumEntrance(self.gatePuzzle, "Get through the locked gate.")
  self.talkPastGate = toAsylumEntrance(self.reopenGate)
  self.unlockGate:addSubSteps(self.talkPastGate)
  self.rideElevator = ConditionalStep:new(self, self.passGate):addStep(self.isPastGate, self.operateElevator)
  self.descend = toAsylumEntrance(self.rideElevator, "Walk through the gate and operate the asylum elevator.")
  self.regroup = toAsylum(self.talkInStartingRoom, "Talk to Naressa or Gregorovic north of the elevator.")
  self.approachSavages = toAsylum(self.walkEast, "Walk east towards the abyssal savages.")
  self.meetLords = toAsylum(self.talkToLords, "Talk to one of the demon lords.")
  self.followRowena = ConditionalStep:new(self, self.talkToSenecianus, "Follow Rowena through the asylum.")
    :addStep(self.trailStarted, self.followCorridor)
    :addStep(self.rowenaInIncinerator, self.followToIncinerator)
    :addStep(self.rowenaInCorner, self.followToCorner)
    :addStep(self.rowenaByChair, self.followToChair)
    :addStep(self.rowenaInLargeRoom, self.followToLargeRoom)
    :addStep(self.rowenaInSmallRoom, self.followToSmallRoom)
  self.cureUnaided = ConditionalStep:new(self, self.workOutCure, "Make a cure for the demons.")
    :addStep(Logic.NOT(self.scroll), self.followRowena)
  self.makeCure = ConditionalStep:new(self, self.useAshes, "Make a cure for the demons.")
    :addStep(Logic.AND(self.reachedIncinerator, Logic.NOT(self.syringeTaken)), self.takeSyringe)
    :addStep(Logic.AND(self.reachedIncinerator, self.vial), self.fillVial)
    :addStep(Logic.AND(self.reachedChair, Logic.NOT(self.chairSearched)), self.searchChair)
    :addStep(Logic.AND(self.ashes, self.vileWater, Logic.NOT(self.potion)), self.useAshes)
    :addStep(Logic.NOT(self.scroll), self.followRowena)
    :addStep(self.syringe, self.drawBlood)
    :addStep(Logic.AND(self.blood, self.potion), self.useBlood)
    :addStep(Logic.NOT(self.vialTaken), self.takeVial)
  self.curePuzzle = PuzzleWrapperStep:new(self, self.makeCure, self.cureUnaided)
  self.cureDemons = ConditionalStep:new(self, self.curePuzzle)
    :addStep(Logic.AND(self.cureHandedOver, self.inCureScene), self.startCureScene)
    :addStep(self.cureHandedOver, self.returnToCureScene)
    :addStep(Logic.AND(self.cure, self.scroll), self.handOverCure)
  self.findCure = toAsylum(self.cureDemons, "Make a cure and give it to the demon lords.")
  self.afterCure = toAsylum(self.talkAfterCure, "Talk to Naressa, Erasinus or Senecianus.")
  self.seekCounsel = toThroneRoom(self.enterThroneRoom, self.talkToSaradomin, "Talk to Saradomin in the White Knights' Castle throne room.")
  self.blythePuzzle = PuzzleWrapperStep:new(self, self.answerBlythe, self.talkToBlythe)
  self.starLodge = ConditionalStep:new(self, self.descendLift, "Get cultist robes from Blythe in the Star Lodge cellar and wear them.")
    :addStep(Logic.AND(self.inCellar, self.robesWorn), self.climbDownPassage)
    :addStep(Logic.AND(self.inCellar, self.robes), self.wearRobes)
    :addStep(Logic.AND(self.inCellar, self.blytheDone), self.reclaimRobes)
    :addStep(self.inCellar, self.blythePuzzle)
  self.questionInformants = ConditionalStep:new(self, self.talkToEdda, "Talk to Audrey, Ridley and Edda.")
    :addStep(Logic.NOT(self.audreyTalked), self.talkToAudrey)
    :addStep(Logic.NOT(self.ridleyTalked), self.talkToRidley)
  self.freeTyne = ConditionalStep:new(self, self.pickpocketCultist, "Get Tyne spare robes and help him escape.")
    :addStep(self.tyneHasRobes, self.talkToTyneAgain)
    :addStep(self.spareRobes, self.giveRobesToTyne)
    :addStep(self.castIronKey, self.searchCrate)
  self.gatherInformation = ConditionalStep:new(self, self.freeTyne, "Gather information about the cult.")
    :addStep(Logic.NOT(self.ritualJoined), self.chantWithWilona)
    :addStep(Logic.NOT(self.eddaTalked), self.questionInformants)
  self.getBackIn = ConditionalStep:new(self, self.returnDownLift, "Get back into the Dungeon of Disorder in cultist robes.")
    :addStep(Logic.AND(self.inDungeon, Logic.NOT(self.robes)), self.askVala)
    :addStep(self.inDungeon, self.wearRobes)
    :addStep(self.inCellar, self.climbDownPassage)
    :setVisibleWhen(self.gettingBackIn)
  self.infiltrate = ConditionalStep:new(self, self.getBackIn):addStep(self.readyInDungeon, self.gatherInformation)
  self.report = toThroneRoom(self.enterThroneRoom, self.talkToSaradomin, "Report to Saradomin in the White Knights' Castle throne room.")
  self.hearBilrach = toThroneRoom(self.enterThroneRoom, self.watchBilrach, "Watch the cutscene in the White Knights' Castle throne room.")
  self.discussOptions = toThroneRoom(self.enterThroneRoom, self.askSaradomin, "Ask Saradomin all three questions.")
  self.visitLibrary = ConditionalStep:new(self, self.climbEastLadder, "Talk to Adrasteia in the library below the throne room.")
    :addStep(self.inCastleSecond, self.leaveThroneRoom)
    :addStep(self.inCastleFirst, self.talkInLibrary)
  self.meetAtTree = ConditionalStep:new(self, self.talkToTree, "Meet the guardians of Guthix at the Tree of Balance.")
    :addStep(self.atGuardiansMeeting, self.talkToGuardiansAtTree)
    :addStep(self.journalAwayFromTree, self.teleportWithJournal)
  self.fetchScanner = ConditionalStep:new(self, self.climbEastLadder, "Talk to Saradomin in the White Knights' Castle throne room.")
    :addStep(self.inCastleSecond, self.getScanner)
    :addStep(self.inCastleFirst, self.climbThroneStairs)
  self.useScanner = ConditionalStep:new(self, self.fetchScanner, "Scan with the energy scanner.")
    :addStep(self.totallyNotAPenguinScanner, self.scan)
  self.visitMemorial = ConditionalStep:new(self, self.talkToArchivist, "Talk to the Archivist at the Memorial to Guthix.")
    :addStep(self.nearMemorial, self.talkToArchivist)
    :addStep(Logic.AND(self.memoryStrands, self.pouchOpen, self.diversionsShown), self.teleportWithStrands)
    :addStep(Logic.AND(self.memoryStrands, self.pouchOpen), self.openDiversions)
  for slot = 1, 8 do
    self.visitMemorial:addStep(
      Logic.AND(self.memoryStrands, self.favouritesOpen, self.strandsFavourites[slot]),
      self.teleportFromFavourites[slot]
    )
  end
  self.visitMemorial
    :addStep(Logic.AND(self.memoryStrands, self.strandsFavourite), self.openFavourites)
    :addStep(self.memoryStrands, self.openPouch)
    :addStep(self.sixthAgeCircuit, self.teleportToMemorial)
  self.scanMemorial = PuzzleWrapperStep:new(self, self.visitMemorial, "Scan with the energy scanner and follow its hint.")
  self.visitCache = ConditionalStep:new(self, self.goToWisps, "Interact with the mystical wisp at the gleaming wisp colony on Karamja.")
    :addStep(self.inCache, self.talkToAutomaton)
    :addStep(self.wispAppeared, self.enterWisp)
  self.scanCache = PuzzleWrapperStep:new(self, self.visitCache, "Scan with the energy scanner and follow its hint.")
  self.travelToGrove = ConditionalStep:new(self, self.travelByStandstone):addStep(self.groveRingRepaired, self.travelByFairyRing)
  self.enterGrove = toArena(self.meetGuardians, "Talk to Merethiel at the Lost Grove, then the guardians of Guthix inside.")
  self.scanGrove = PuzzleWrapperStep:new(self, self.enterGrove, "Scan with the energy scanner and follow its hint.")
  self.visitIsaura = ConditionalStep:new(self, self.enterTaverleyDungeon, "Get a crate of birds from Isaura in the Black Knights' Base.")
    :addStep(self.inTaverleyDungeon, self.talkToIsaura)
  self.returnToGrove = toArena(self.showCrate)
  self.bringCrate = ConditionalStep:new(self, self.visitIsaura, "Bring the crate of birds to the guardians of Guthix in the Lost Grove.")
    :addStep(self.crate, self.returnToGrove)

  self.firstWords = Ritual.build(self, 1, self.addRuneOpen, self.crateLost, self.visitIsaura)
  self.secondWords = Ritual.build(self, 2, self.addRuneOpen, self.crateLost, self.visitIsaura)
  self.lastWords = Ritual.build(self, 3, self.addRuneOpen, self.dollLost, self.askOcellus)
  self.firstRitual =
    toArena(self.firstWords, "Build four stone circles, weave runes and spell three words.<br>Talk to Juna to enable colourblind mode.")
  self.afterFirstRitual = toArena(self.reportFirstRitual, "Report to the guardians of Guthix.")
  self.secondRitual = toArena(self.secondWords, "Build the fifth stone circle, weave runes and spell three more words.")
  self.afterSecondRitual = toArena(self.reportSecondRitual, "Report to the guardians of Guthix.")
  self.thirdRitual = toArena(self.lastWords, "Build the sixth stone circle, weave runes and spell the last three words.")
  self.afterThirdRitual = toArena(self.reportThirdRitual, "Report to the guardians of Guthix.")

  self.returnToAdrasteia =
    toThroneRoom(self.talkToAdrasteia, self.talkToAdrasteiaInScene, "Talk to Adrasteia in the White Knights' Castle throne room.")
  self.leaveForCitadel =
    toThroneRoom(self.askForTeleport, self.askForTeleportInScene, "Ask Adrasteia for a teleport to the Empyrean Citadel.")
  self.meetGods = ConditionalStep:new(self, self.leaveForCitadel, "Meet the gods at the Empyrean Citadel.")
    :addStep(self.inCitadel, self.talkToGods)
    :addStep(Logic.AND(self.invitationBox, self.missingPresumedDeathDone), self.openInvitationBox)
  self.finale = ConditionalStep:new(self, self.meetGods, "Close the quest complete window until the voices stop.")
    :addStep(self.fakeWindowOpen, self.closeFakeWindow)
    :addStep(self.inCitadel, self.talkToShadowAndLight)
end

function Zamorak:loadSteps()
  return {
    [0] = self.startQuest,
    [5] = self.finishTalk,
    [10] = self.findNaressa,
    [13] = self.findNaressa,
    [15] = self.meetAtAsylum,
    [18] = self.askAboutGate,
    [20] = self.unlockGate,
    [25] = self.talkPastGate,
    [30] = self.descend,
    [35] = self.regroup,
    [40] = self.approachSavages,
    [45] = self.meetLords,
    [50] = self.findCure,
    [53] = self.afterCure,
    [55] = self.afterCure,
    [60] = self.seekCounsel,
    [63] = self.seekCounsel,
    [65] = self.talkToKnights,
    [70] = self.starLodge,
    [75] = self.infiltrate,
    [85] = self.report,
    [87] = self.report,
    [90] = self.report,
    [95] = self.report,
    [100] = self.hearBilrach,
    [103] = self.discussOptions,
    [105] = self.visitLibrary,
    [110] = self.meetAtTree,
    [115] = self.meetAtTree,
    [120] = self.meetAtTree,
    [121] = self.fetchScanner,
    [125] = self.useScanner,
    [126] = self.scanMemorial,
    [130] = self.scanCache,
    [135] = self.scanGrove,
    [140] = self.enterGrove,
    [145] = self.visitIsaura,
    [150] = self.bringCrate,
    [151] = self.firstRitual,
    [152] = self.firstRitual,
    [153] = self.firstRitual,
    [154] = self.afterFirstRitual,
    [155] = self.secondRitual,
    [156] = self.secondRitual,
    [157] = self.secondRitual,
    [158] = self.afterSecondRitual,
    [161] = self.thirdRitual,
    [162] = self.thirdRitual,
    [163] = self.thirdRitual,
    [164] = self.afterThirdRitual,
    [170] = self.returnToAdrasteia,
    [172] = self.returnToAdrasteia,
    [174] = self.returnToAdrasteia,
    [175] = self.meetGods,
    [180] = self.meetGods,
    [182] = self.meetGods,
    [184] = self.meetGods,
    [186] = self.meetGods,
    [190] = self.finale,
    [192] = self.finale,
  }
end

function Zamorak:getSkillRequirements() return self.skillReqs end

function Zamorak:getGeneralRequirements() return self.generalReqs end

function Zamorak:getRecommendedItems() return self.itemRecs end

function Zamorak:getSections()
  return {
    Section:new("Starting out", { self.meetNaressa, self.beginQuest, self.finishTalk }, nil, { self.journal, self.shadowRing }),
    Section:new("Investigating the asylum", {
      self.findNaressa,
      self.meetAtAsylum,
      self.askAboutGate,
      self.unlockGate,
      self.descend,
      self.regroup,
      self.approachSavages,
      self.meetLords,
    }, { self.oneSlot }, { self.journal }),
    Section:new("Curing the demons", { self.findCure, self.afterCure }, { self.oneSlot }, { self.vial }),
    Section:new("Infiltrating the Infernal Source", {
      self.seekCounsel,
      self.talkToKnights,
      self.starLodge,
      self.getBackIn,
      self.chantWithWilona,
      self.questionInformants,
      self.freeTyne,
    }, { self.threeSlots }, { self.ringOfRespawn }),
    Section:new(
      "Guardians of Guthix",
      { self.report, self.hearBilrach, self.discussOptions, self.visitLibrary, self.meetAtTree, self.fetchScanner },
      { self.oneSlot },
      { self.ringOfRespawn, self.journal }
    ),
    Section:new(
      "Preparing for the spell",
      { self.useScanner, self.scanMemorial, self.scanCache, self.scanGrove, self.visitIsaura },
      { self.totallyNotAPenguinScanner, self.oneSlot },
      { self.memorialTeleport, self.karamjaGloves, self.archaeologyTeleport }
    ),
    Section:new("Casting the spell", {
      self.bringCrate,
      self.firstRitual,
      self.afterFirstRitual,
      self.secondRitual,
      self.afterSecondRitual,
      self.thirdRitual,
      self.afterThirdRitual,
    }, { self.crate, self.fourSlots }),
    Section:new(
      "Finishing",
      { self.returnToAdrasteia, self.leaveForCitadel, self.meetGods, self.finale },
      { self.fourSlots },
      { self.ringOfRespawn, self.invitationBox }
    ),
  }
end

function Zamorak:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.DIVINATION, 30000, true),
    Reward:experience(SkillType.MAGIC, 30000, true),
    Reward:item("Ring of the Abyss", 1, id.Obj.QUEST_ZAMORAK_REWARD_DEMON_TRANSMOG),
    Reward:new("Order of Dis robes"),
    Reward:item("Chaos die reroll token", 5, id.Obj.QUEST_ZAMORAK_REWARD_REROLL),
    Reward:new("10% damage reduction in the Zamorak, Lord of Chaos encounter"),
  }
end

return Zamorak
