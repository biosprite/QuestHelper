--[[To reset:
!setvar QUEST_AZZANADRA_VAR_1 0
!setvar QUEST_AZZANADRA_VAR_2 0
!setvar QUEST_AZZANADRA_VAR_3 0
!setvar QUEST_AZZANADRA_TEMP_VAR_1 0
!setvar QUEST_AZZANADRA_MULTINPC_CONTROL 0
!setvar EGWD_PRERELEASE_MAIN 0
!setvar QUEST_SENNTISTEN_MAIN 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_PART1_MAIN 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_PART2_MAIN 0
!setvar QUEST_EGW_FINALE_MAIN 0
!setvar QUEST_ZAMORAK_MAIN 0
!setvar MINIQUEST_AFTERMATH_MAIN 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ShopStep = require("src/steps/shop")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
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
local Settings = require("src/core/settings")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  azzanadraCouncil = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_COUNCIL, loc = wp(2890, 3570, 1) },
  slayerMaster = { id = id.NPC.SLAYER_MASTER_1_MULTI, loc = wp(2890, 3548, 0) },
  azzanadraKharidEt = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_KHARIDET, loc = wp(2467, 7593, 0) },
  trindineWisps = { id = { id.NPC.QUEST_AZZANADRA_TRINDINE_WISP, id.NPC.QUEST_AZZANADRA_TRINDINE_SPRING } },
  azzanadraDenouement = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_DENOUEMENT, loc = wp(2467, 7593, 0) },
  trindineDenouement = { id = id.NPC.QUEST_AZZANADRA_TRINDINE_DENOUEMENT, loc = wp(2465, 7593, 0) },
  arianeDenouement = { id = id.NPC.QUEST_AZZANADRA_ARIANE_DENOUEMENT, loc = wp(2468, 7588, 0) },
  azzanadraWorldGate = { id = id.NPC.TPR_AZZANADRA_MULTI, loc = wp(2369, 3359, 0) },
  azzanadraGateArea = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_WORLD_GATE_VIS, loc = wp(2365, 3360, 0) },
  azzanadraApproach = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_THE_APPROACH },
  restStop1 = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_THE_APPROACH, loc = wp(4011, 6240, 0) },
  restStop2 = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_THE_APPROACH, loc = wp(3995, 6289, 2) },
  restStop3 = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_THE_APPROACH, loc = wp(3959, 6299, 1) },
  azzanadraElderHalls = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_ELDER_HALLS, loc = wp(4268, 6317, 0) },
  arianeElderHalls = { id = id.NPC.QUEST_AZZANADRA_ARIANE_ELDER_HALLS, loc = wp(4270, 6325, 0) },
  wispJas = { id = { id.NPC.QUEST_AZZANADRA_WISP_JAS, id.NPC.QUEST_AZZANADRA_SPRING_JAS } },
  wispBik = { id = { id.NPC.QUEST_AZZANADRA_WISP_BIK, id.NPC.QUEST_AZZANADRA_SPRING_BIK } },
  wispWen = { id = { id.NPC.QUEST_AZZANADRA_WISP_WEN, id.NPC.QUEST_AZZANADRA_SPRING_WEN } },
  wispFul = { id = { id.NPC.QUEST_AZZANADRA_WISP_FUL, id.NPC.QUEST_AZZANADRA_SPRING_FUL } },
  sirUpticious = { id = id.NPC.QUEST_AZZANADRA_FALADOR_TRINDINE_ENTRANCE, loc = wp(2963, 3351, 0) },
  fatherFrith = { id = id.NPC.QUEST_AZZANADRA_SARADOMIN_PRIEST, loc = wp(2984, 3341, 2) },
  sirOwen = { id = id.NPC.QUEST_AZZANADRA_SIR_OWEN_WAR_ROOM_MULTI, loc = wp(2988, 3337, 0) },
  sirAmik = { id = id.NPC.SIR_AMIK_VARZE, loc = wp(2960, 3336, 2) },
  sirOwenByAmik = {
    id = { id.NPC.QUEST_AZZANADRA_SIR_OWEN_SIR_AMIK_2_MULTI, id.NPC.QUEST_AZZANADRA_SIR_OWEN_VIS },
    loc = wp(2954, 3339, 2),
  },
  padomenes = {
    id = { id.NPC.QUEST_ENDGAME_SURFACE_SARADOMIN_PADOMENES, id.NPC.QUEST_ENDGAME_SURFACE_SARADOMIN_PADOMENES_NOTIMER },
    loc = wp(2977, 3342, 0),
  },
  sirVyvin = { id = id.NPC.SIR_VYVIN, loc = wp(2985, 3335, 2) },
  saradomin = { id = id.NPC.QUEST_AZZANADRA_FALADOR_SARADOMIN, loc = wp(2984, 3341, 2) },
  arianeBridge = { id = id.NPC.QUEST_AZZANADRA_FALADOR_ARIANE_MULTI, loc = wp(2964, 3354, 0) },
  archivist = { id = id.NPC.QUEST_AZZANADRA_TUTOR_HALL_OF_MEMORIES, loc = wp(2204, 9104, 0) },
  archivistMemory = { id = id.NPC.QUEST_AZZANADRA_KNOWLEDGE_FRAGMENT },
  restrictedMemory = { id = id.NPC.QUEST_AZZANADRA_CORE_MEMORY },
  trindineOutside = { id = id.NPC.QUEST_AZZANADRA_TZHAAR_TRINDINE_OUTSIDE, loc = wp(2844, 3168, 0) },
  gaalEntrance = { id = id.NPC.QUEST_AZZANADRA_TZHAAR_GAAL_ENTRANCE, loc = wp(4667, 5069, 0) },
  gaalPlaza = { id = id.NPC.QUEST_AZZANADRA_TZHAAR_GAAL_PIECING_IT_TOGETHER, loc = wp(4671, 5146, 0) },
  trindinePlaza = { id = id.NPC.QUEST_AZZANADRA_TZHAAR_TRINDINE_PLAZA, loc = wp(4669, 5151, 0) },
  trindineLibrary = { id = id.NPC.QUEST_AZZANADRA_TZHAAR_TRINDINE_LIBRARY, loc = wp(4436, 5080, 0) },
  trindyEntrance = { id = id.NPC.QUEST_AZZANADRA_TRINDINE_WIZARDS_TOWER_ENTRANCE, loc = wp(3104, 3171, 0) },
  trindyLibrary = { id = id.NPC.QUEST_AZZANADRA_TRINDINE_WIZARDS_TOWER_LIBRARY, loc = wp(3109, 3153, 0) },
  azzanadraHeart = { id = id.NPC.QUEST_AZZANADRA_AZZANADRA_THE_HEART, loc = wp(3374, 2877, 0) },
  arianeHeart = { id = id.NPC.QUEST_AZZANADRA_ARIANE_ELDER_HALLS, loc = wp(3446, 7214, 1) },
  rugMerchant = { id = id.NPC.MAGIC_CARPET_SELLER1, loc = wp(3311, 3109, 0) },
}

local loc = {
  councilStairs = { id = id.Loc.OMGE_WATCHTOWER_STAIRCASE_UP, loc = wp(2901, 3569, 0) },
  fortEntrance = { id = id.Loc.ARCH_KHARIDET_ENTRANCE, loc = wp(3373, 3178, 0) },
  planningMap = { id = id.Loc.ARCH_PLANNING_MAP, loc = wp(3327, 3373, 0) },
  barrier = { id = id.Loc.ARCH_KHARIDET_PONTIFEX_BARRIER, loc = wp(2477, 7569, 0) },
  worldGate = { id = id.Loc.QUEST_AZZANADRA_WORLDGATE, loc = wp(2367, 3354, 0) },
  ledge1 = { id = id.Loc.TPR_AGILITY_SMALL_JUMP, loc = wp(3948, 6230, 0) },
  ledge2 = { id = id.Loc.TPR_AGILITY_SMALL_JUMP, loc = wp(3951, 6230, 0) },
  cliffside1 = { id = id.Loc.TPR_AGI_CLIMB_OP, loc = wp(3976, 6228, 0) },
  cliffside2 = { id = id.Loc.TPR_AGI_CLIMB_OP, loc = wp(3997, 6254, 0) },
  drop1 = { id = id.Loc.TPR_AGILITY_DROP_DOWN, loc = wp(3999, 6237, 1) },
  steppingStone = { id = id.Loc.TPR_AGI_STEPPING_STONE_OP_EAST, loc = wp(4007, 6254, 0) },
  overhang = { id = id.Loc.TPR_AGILITY_OBSTACLE_WALL_RUN_OP_SOUTH, loc = wp(3996, 6283, 2) },
  cliffside3 = { id = id.Loc.TPR_AGI_CLIMB_DOWN_OP, loc = wp(3996, 6294, 2) },
  slope = { id = id.Loc.TPR_AGI_SLIDE_OP, loc = wp(3979, 6293, 1) },
  cliffside4 = { id = id.Loc.TPR_AGI_CLIMB_OP, loc = wp(3955, 6285, 0) },
  rockBridge = { id = id.Loc.TPR_AGI_BALANCE_BEAM_OP_SOUTH, loc = wp(3955, 6289, 1) },
  drop2 = { id = id.Loc.TPR_AGILITY_DROP_DOWN, loc = wp(3990, 6315, 1) },
  smallRockBridge = { id = id.Loc.TPR_AGI_BALANCE_BEAM_SMALL_OP_NORTH, loc = wp(4015, 6319, 0) },
  opening = { id = id.Loc.QUEST_AZZANADRA_APPROACH_EXIT, loc = wp(4018, 6301, 0) },
  sphereJas = { id = id.Loc.QUEST_AZZANADRA_EGG_JAS, loc = wp(4265, 6279, 0) },
  sphereBik = { id = id.Loc.QUEST_AZZANADRA_EGG_BIK, loc = wp(4234, 6319, 0) },
  sphereWen = { id = id.Loc.QUEST_AZZANADRA_EGG_WEN, loc = wp(4265, 6357, 0) },
  sphereFul = { id = id.Loc.QUEST_AZZANADRA_EGG_FUL, loc = wp(4296, 6357, 0) },
  sphereMah = { id = id.Loc.QUEST_AZZANADRA_EGG_MAH, loc = wp(4312, 6305, 0) },
  eastLadder = { id = id.Loc.FAI_FALADOR_CASTLE_LADDER_UP, loc = wp(2994, 3341, 0) },
  eastLadderTop = { id = id.Loc.FAI_FALADOR_CASTLE_LADDERTOP, loc = wp(2994, 3341, 1) },
  throneStairs = { id = id.Loc.FAI_FALADOR_CASTLE_STAIRS, loc = wp(2984, 3337, 1) },
  throneStairsTop = { id = id.Loc.FAI_FALADOR_CASTLE_STAIRSTOP_GLOFFSET, loc = wp(2984, 3338, 2) },
  westStairs = { id = id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRS, loc = wp(2954, 3338, 0) },
  westStairsFirst = { id = id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRS, loc = wp(2960, 3338, 1) },
  westStairsTopFirst = { id = id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP, loc = wp(2955, 3338, 1) },
  westStairsTopSecond = { id = id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP, loc = wp(2960, 3339, 2) },
  cupboard = { id = { id.Loc.LUC2_FALADOR_CUPBOARD, id.Loc.LUC2_FALADOR_CUPBOARD_OPEN }, loc = wp(2986, 3337, 0) },
  safe = { id = id.Loc.QUEST_AZZANADRA_FALADOR_SAFE, loc = wp(2983, 3346, 1) },
  trapdoor = { id = id.Loc.PATERDOMUS_MISTHALIN_ENTRY_TRAPDOOR_CLOSED, loc = wp(3405, 3505, 0) },
  well = { id = id.Loc.PRIESTPERIL_WELL, loc = wp(3422, 9889, 0) },
  pool = { id = id.Loc.DIVCHAMBER_ENTRANCE, loc = wp(2270, 3551, 0) },
  hallExit = { id = id.Loc.DIVCHAMBER_EXIT, loc = wp(2205, 9096, 0) },
  plinth = {
    id = id.Loc.QUEST_AZZANADRA_DIVCHAMBER_PLINTH,
    loc = { wp(2195, 9131, 0), wp(2196, 9132, 0), wp(2197, 9133, 0), wp(2218, 9133, 0), wp(2219, 9132, 0), wp(2220, 9131, 0) },
  },
  memoryBud = { id = id.Loc.QUEST_AZZANADRA_DIVCHAMBER_FLOWER_OPEN, loc = wp(2207, 9116, 0) },
  fountain = { id = id.Loc.HOG_RUINS_FOUNTAIN_MULTILOC, loc = wp(2268, 3553, 0) },
  cityEntrance = { id = id.Loc.TZHAAR_KARAMJA_ENTRANCE, loc = wp(2845, 3171, 0) },
  cityExit = { id = id.Loc.TZHAAR_KARAMJA_EXIT, loc = wp(4666, 5057, 0) },
  libraryEntrance = { id = id.Loc.DILLO_LIBRARY_ENTRANCE, loc = wp(4622, 5168, 0) },
  bookcase1 = { id = id.Loc.WIZTOWER2012_LIBRARY_BOOKCASE, loc = wp(3094, 3158, 0) },
  bookcase2 = { id = id.Loc.WIZTOWER2012_LIBRARY_BOOKCASE, loc = wp(3092, 3155, 0) },
  bookcase3 = { id = id.Loc.WIZTOWER2012_LIBRARY_BOOKCASE, loc = wp(3094, 3152, 0) },
  bookcase4 = { id = id.Loc.WIZTOWER2012_LIBRARY_BOOKCASE_ANIM_NORMALS, loc = wp(3097, 3155, 0) },
  towerRoofBeam = { id = id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL3_WITH_OPS, loc = wp(3101, 3154, 3) },
  towerSecondFloorBeam = { id = id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_WITH_OPS, loc = wp(3101, 3154, 2) },
  towerFirstFloorBeam = { id = id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_WITH_OPS, loc = wp(3101, 3154, 1) },
  heartGate = { id = id.Loc.GWD2_ENTANCE_GATE_BASE_EMPTY_CLICKZONE, loc = wp(3376, 2879, 0) },
  eggBik = { id = id.Loc.ELDER_GOD_EGGS_BIK, loc = wp(3404, 7220, 1) },
  eggWen = { id = id.Loc.ELDER_GOD_EGGS_WEN, loc = wp(3438, 7253, 1) },
  eggFul = { id = id.Loc.ELDER_GOD_EGGS_FUL, loc = wp(3469, 7253, 1) },
  heartLift = { id = id.Loc.GWD2_STAGING_ENTRANCE, loc = wp(3198, 6935, 1) },
  shantayGate = { id = id.Loc.DESERT2012_PERIMETER_WALL_SHANTAY_GATE, loc = wp(3302, 3116, 0) },
}

local isMask = {}

local function wearsMask(objId)
  if isMask[objId] == nil then isMask[objId] = config.Obj.FromID(objId):GetParamValue(config.Param.SLAYER_FACEMASK) == 1 end
  return isMask[objId]
end

---@class MaskRequirement: Requirement
---@field wornOnly boolean
local MaskRequirement = setmetatable({}, { __index = Requirement })
MaskRequirement.__index = MaskRequirement

function MaskRequirement:new(text, wornOnly)
  local r = Requirement.new(self, text)
  r.wornOnly = wornOnly == true
  return r
end

function MaskRequirement:_check()
  local invTypes = self.wornOnly and { config.Inv.WORN } or { config.Inv.WORN, config.Inv.INV }
  for _, invType in ipairs(invTypes) do
    local inventory = Inventory.Find(invType) --[[@as Inv?]]
    for _, slot in ipairs(inventory and inventory:GetSlots() or {}) do
      if slot.obj and slot.obj.id >= 0 and wearsMask(slot.obj.id) then return true end
    end
  end
  return false
end

function MaskRequirement:indeterminate() return false end

---@class WindowOpen: Requirement
---@field componentId integer
local WindowOpen = setmetatable({}, { __index = Requirement })
WindowOpen.__index = WindowOpen

function WindowOpen:new(text, componentId)
  local r = Requirement.new(self, text)
  r.componentId = componentId
  return r
end

function WindowOpen:_check()
  local window = ui.Interfaces:GetComponent(self.componentId)
  return window ~= nil and window.width > 0 and window.height > 0
end

---@class AzzanadrasQuest: QuestHelper
local AzzanadrasQuest = QuestHelper:new("Azzanadra's Quest", "AZZANADRA")

function AzzanadrasQuest:setupZones()
  self.councilRoom = Zone:new(wp(2880, 3560, 1), wp(2910, 3580, 1))
  self.journalLanding = Zone:new(wp(3315, 3365, 0), wp(3339, 3391, 0))
  self.mainFortress = Zone:new(wp(2418, 7559, 0), wp(2515, 7629, 0))
  self.chapelEntrance = Zone:new(wp(2478, 7568, 0), wp(2481, 7572, 0))
  self.chapel = Zone:new(wp(2482, 7564, 0), wp(2492, 7575, 0))
  self.warTableRoom = Zone:new(wp(2462, 7585, 0), wp(2470, 7594, 0))
  self.aroundPylon = Zone:new(wp(2468, 7572, 0), wp(2476, 7580, 0))
  self.anchor3Box = Zone:new(wp(2474, 7563, 0), wp(2475, 7564, 0))
  self.anchor4Box = Zone:new(wp(2486, 7565, 0), wp(2487, 7566, 0))
  self.anchor1Box = Zone:new(wp(2442, 7593, 0), wp(2443, 7596, 0))
  self.anchor8Box = Zone:new(wp(2461, 7603, 0), wp(2462, 7604, 0))
  self.freneskaeGround = Zone:new(wp(3904, 6208, 0), wp(4095, 6335, 0))
  self.freneskaeFirst = Zone:new(wp(3904, 6208, 1), wp(4095, 6335, 1))
  self.freneskaeSecond = Zone:new(wp(3904, 6208, 2), wp(4095, 6335, 2))
  self.arrival = Zone:new(wp(3923, 6224, 0), wp(3949, 6267, 0))
  self.betweenLedges = Zone:new(wp(3950, 6229, 0), wp(3952, 6231, 0))
  self.pastLedges = Zone:new(wp(3953, 6222, 0), wp(3976, 6245, 0))
  self.pastStones = Zone:new(wp(3998, 6252, 0), wp(4002, 6256, 0))
  self.cliffside2Top = Zone:new(wp(3983, 6251, 2), wp(4011, 6283, 2))
  self.slopeTop = Zone:new(wp(3979, 6282, 1), wp(4010, 6309, 1))
  self.cliffside4Top = Zone:new(wp(3954, 6288, 1), wp(3956, 6288, 1))
  self.pastSmallBridge = Zone:new(wp(4012, 6294, 0), wp(4028, 6312, 0))
  self.elderHalls = Zone:new(wp(4224, 6273, 0), wp(4351, 6399, 0))
  self.castleFirst = Zone:new(wp(2953, 3327, 1), wp(2999, 3354, 1))
  self.castleFirstWest = Zone:new(wp(2953, 3327, 1), wp(2969, 3354, 1))
  self.castleSecond = Zone:new(wp(2953, 3327, 2), wp(2999, 3354, 2))
  self.bellSpot = Zone:new(wp(2982, 3340, 2), wp(2985, 3344, 2))
  self.amikWing = Zone:new(wp(2954, 3335, 2), wp(2964, 3342, 2))
  self.citadel = Zone:new(wp(3777, 4354, 1), wp(3803, 4393, 1))
  self.mausoleum = Zone:new(wp(3402, 9881, 0), wp(3444, 9908, 0))
  self.hallOfMemories = Zone:new(wp(2176, 9088, 0), wp(2239, 9151, 0))
  self.tzhaarCity = Zone:new(wp(4544, 5056, 0), wp(4799, 5183, 0))
  self.tzhaarLibrary = Zone:new(wp(4416, 5056, 0), wp(4447, 5111, 0))
  self.towerEntrance = Zone:new(wp(3099, 3168, 0), wp(3106, 3173, 0))
  self.towerRoof = Zone:new(wp(3088, 3134, 3), wp(3118, 3175, 3))
  self.towerSecondFloor = Zone:new(wp(3088, 3134, 2), wp(3118, 3175, 2))
  self.towerFirstFloor = Zone:new(wp(3088, 3134, 1), wp(3118, 3175, 1))
  self.heartArea = Zone:new(wp(3328, 2865, 0), wp(3455, 2943, 0))
  self.heartLanding = Zone:new(wp(3191, 6934, 1), wp(3208, 6952, 1))
  self.gielinorHalls = Zone:new(wp(3392, 7188, 1), wp(3487, 7272, 1))
  self.shantayPass = Zone:new(wp(3299, 3117, 0), wp(3309, 3132, 0))
end

function AzzanadrasQuest:setupRequirements()
  self.inCouncilRoom = ZoneRequirement:new(self.councilRoom)
  self.inJournalLanding = ZoneRequirement:new(self.journalLanding)
  self.inMainFortress = ZoneRequirement:new(self.mainFortress)
  self.inChapel = ZoneRequirement:new({ self.chapelEntrance, self.chapel })
  self.nearKharidEt = DistanceRequirement:new("Near Kharid-et", loc.fortEntrance.loc, 60)
  self.onFreneskae = ZoneRequirement:new({ self.freneskaeGround, self.freneskaeFirst, self.freneskaeSecond })
  self.onFreneskaeFirst = ZoneRequirement:new(self.freneskaeFirst)
  self.onFreneskaeSecond = ZoneRequirement:new(self.freneskaeSecond)
  self.inArrival = ZoneRequirement:new(self.arrival)
  self.inBetweenLedges = ZoneRequirement:new(self.betweenLedges)
  self.inPastLedges = ZoneRequirement:new(self.pastLedges)
  self.inPastStones = ZoneRequirement:new(self.pastStones)
  self.inCliffside2Top = ZoneRequirement:new(self.cliffside2Top)
  self.inSlopeTop = ZoneRequirement:new(self.slopeTop)
  self.inCliffside4Top = ZoneRequirement:new(self.cliffside4Top)
  self.inPastSmallBridge = ZoneRequirement:new(self.pastSmallBridge)
  self.inElderHalls = ZoneRequirement:new(self.elderHalls)
  self.worldGateHere = LocRequirement:new("Quest World Gate", loc.worldGate.id)
  self.nearWorldGate = DistanceRequirement:new("Near the World Gate", loc.worldGate.loc, 40)
  self.inCastleFirst = ZoneRequirement:new(self.castleFirst)
  self.inCastleFirstWest = ZoneRequirement:new(self.castleFirstWest)
  self.inCastleSecond = ZoneRequirement:new(self.castleSecond)
  self.inAmikWing = ZoneRequirement:new(self.amikWing)
  self.inCitadel = ZoneRequirement:new(self.citadel)
  self.inMausoleum = ZoneRequirement:new(self.mausoleum)
  self.nearPaterdomus = DistanceRequirement:new("Near Paterdomus", loc.trapdoor.loc, 60)
  self.inHallOfMemories = ZoneRequirement:new(self.hallOfMemories)
  self.nearPool = DistanceRequirement:new("Near the Hall of Memories", loc.pool.loc, 40)
  self.inTzhaarCity = ZoneRequirement:new(self.tzhaarCity)
  self.inTzhaarLibrary = ZoneRequirement:new(self.tzhaarLibrary)
  self.nearTzhaar = DistanceRequirement:new("Near the TzHaar City entrance", loc.cityEntrance.loc, 40)
  self.inHeartArea = ZoneRequirement:new(self.heartArea)
  self.inHeartLanding = ZoneRequirement:new(self.heartLanding)
  self.inInstance = RegionRequirement:new()
  self.inGielinorHalls = ZoneRequirement:new(self.gielinorHalls)
  self.inShantayPass = ZoneRequirement:new(self.shantayPass)
  self.onTowerRoof = ZoneRequirement:new(self.towerRoof)
  self.onTowerSecondFloor = ZoneRequirement:new(self.towerSecondFloor)
  self.upstairsInTower = ZoneRequirement:new({ self.towerFirstFloor, self.towerSecondFloor, self.towerRoof })

  self.shopOpen = WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false)
  self.turaelShown = VarRequirement:new("LUC2_HERO_PART_1_VIS", 0)
  self.siteMapOpen = WindowOpen:new("Dig site map open", id.Component.ARCH_SITE_MAP__MAINMODAL_WINDOW)
  self.fastTravelShown = Logic.AND(self.siteMapOpen, WidgetRequirement:new("static", id.Component.ARCH_SITE_MAP__POPUP_WINDOW, true, false))
  self.pouchOpen = WindowOpen:new("Currency pouch open", id.Component.CURRENCY__MAINMODAL_WINDOW)
  self.favouritesOpen = WidgetRequirement:new("static", id.Component.TOPLEVEL_V2_INVENTORY__BONDS_POUCH_LAYER, true, false)
  self.strandsFavourites = {}
  for slot = 1, 8 do
    self.strandsFavourites[slot] = VarRequirement:new("CURRENCY_FAVOURITE_" .. slot, 55)
  end
  self.strandsFavourite = Logic.OR(self.strandsFavourites)
  self.diversionsShown = WindowOpen:new("Distractions and Diversions open", id.Component.CURRENCY__ACCORDION_DND_CONTENT_LAYER)
  self.carpetOpen = WindowOpen:new("Magic carpet window open", id.Component.MAGIC_CARPET__WINDOW)

  self.surfaceProgress1 = VarRequirement:new("QUEST_AZZANADRA_FRENESKAE_SURFACE_PROGRESS", 1)
  self.surfaceProgress2 = VarRequirement:new("QUEST_AZZANADRA_FRENESKAE_SURFACE_PROGRESS", 2)
  self.surfaceProgress3 = VarRequirement:new("QUEST_AZZANADRA_FRENESKAE_SURFACE_PROGRESS", 3)
  self.surfaceProgress4 = VarRequirement:new("QUEST_AZZANADRA_FRENESKAE_SURFACE_PROGRESS", 4, ">=")
  self.sphereJasSeen = VarRequirement:new("QUEST_AZZANADRA_EGGS_INVESTIGATED", 2, "&")
  self.sphereBikSeen = VarRequirement:new("QUEST_AZZANADRA_EGGS_INVESTIGATED", 4, "&")
  self.sphereWenSeen = VarRequirement:new("QUEST_AZZANADRA_EGGS_INVESTIGATED", 8, "&")
  self.sphereFulSeen = VarRequirement:new("QUEST_AZZANADRA_EGGS_INVESTIGATED", 16, "&")
  self.falador3 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 3, ">=")
  self.falador4 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 4, ">=")
  self.falador5 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 5, ">=")
  self.falador6 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 6, ">=")
  self.falador8 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 8, ">=")
  self.falador11 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 11, ">=")
  self.falador12 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 12, ">=")
  self.falador14 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 14, ">=")
  self.falador16 = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 16, ">=")
  self.saradominDone = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SUBQUEST", 17, ">=")
  self.padomenesVisible = VarRequirement:new("QUEST_AZZANADRA_SIR_OWEN_PADOMENES_VISIBLE", 1)
  self.sirOwenByAmikShown = VarRequirement:new("QUEST_AZZANADRA_SIR_OWEN_SIR_AMIK_2_VISIBLE", 1)
  self.toldOfDanger = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SARADOMIN_LAST_DIALOGUE", 2, ">=")
  self.askedAboutEggs = VarRequirement:new("QUEST_AZZANADRA_FALADOR_SARADOMIN_LAST_DIALOGUE", 3, ">=")
  self.hallProgress2 = VarRequirement:new("QUEST_AZZANADRA_HALL_OF_MEMORIES_PROGRESS", 2, ">=")
  self.hallProgress3 = VarRequirement:new("QUEST_AZZANADRA_HALL_OF_MEMORIES_PROGRESS", 3, ">=")
  self.hallProgress4 = VarRequirement:new("QUEST_AZZANADRA_HALL_OF_MEMORIES_PROGRESS", 4, ">=")
  self.hallProgress5 = VarRequirement:new("QUEST_AZZANADRA_HALL_OF_MEMORIES_PROGRESS", 5, ">=")
  self.hallProgress6 = VarRequirement:new("QUEST_AZZANADRA_HALL_OF_MEMORIES_PROGRESS", 6, ">=")
  self.hallLeadDone = VarRequirement:new("QUEST_AZZANADRA_HALL_OF_MEMORIES_PROGRESS", 7, ">=")
  self.restrictedMemoryHere = NpcRequirement:new("Restricted memories have appeared", npc.restrictedMemory.id)
  self.gaalAtEntrance = VarRequirement:new("QUEST_AZZANADRA_TZHAAR_GAAL_ENTRANCE", 1)
  self.trindineAtPlaza = VarRequirement:new("QUEST_AZZANADRA_TZHAAR_GAAL_PLAZA", 1)
  self.cityCutsceneSeen = VarRequirement:new("QUEST_AZZANADRA_TZHAAR_CITY_CUTSCENE_SEEN", 1)
  self.tzhaarLeadDone = VarRequirement:new("QUEST_AZZANADRA_TZHAAR_SECTION_COMPLETE", 1)
  self.trindyInLibrary = VarRequirement:new("QUEST_AZZANADRA_TRINDINE_WIZARDS_TOWER_LIBRARY", 1)
  self.bookcase1Searched = VarRequirement:new("QUEST_AZZANADRA_WIZARDS_TOWER_BOOKCASE_1", 1)
  self.bookcase2Searched = VarRequirement:new("QUEST_AZZANADRA_WIZARDS_TOWER_BOOKCASE_2", 1)
  self.bookcase3Searched = VarRequirement:new("QUEST_AZZANADRA_WIZARDS_TOWER_BOOKCASE_3", 1)
  self.bookcase4Searched = VarRequirement:new("QUEST_AZZANADRA_WIZARDS_TOWER_BOOKCASE_4", 1)
  self.eggWenSeen = VarRequirement:new("QUEST_AZZANADRA_HEART_ELDER_HALLS_EGGS_INVESTIGATED", 1, "&")
  self.eggBikSeen = VarRequirement:new("QUEST_AZZANADRA_HEART_ELDER_HALLS_EGGS_INVESTIGATED", 2, "&")
  self.anchor1Lit = VarRequirement:new("QUEST_AZZANADRA_SHADOW_ANCHORS_ACTIVATED", 1, "&")
  self.anchor3Lit = VarRequirement:new("QUEST_AZZANADRA_SHADOW_ANCHORS_ACTIVATED", 8, "&")
  self.anchor4Lit = VarRequirement:new("QUEST_AZZANADRA_SHADOW_ANCHORS_ACTIVATED", 32, "&")
  self.gaalRevisited = VarRequirement:new("QUEST_AZZANADRA_PIECING_IT_TOGETHER", 1, "&")
  self.towerRevisited = VarRequirement:new("QUEST_AZZANADRA_PIECING_IT_TOGETHER", 2, "&")
  self.hallRevisited = VarRequirement:new("QUEST_AZZANADRA_PIECING_IT_TOGETHER", 4, "&")
  self.circuitUnlocked = VarRequirement:new("TPR_6TH_AGE_CIRCUIT_UPGRADE", 1)
  self.desertAmuletUnlocked = VarRequirement:new("ATDES_MED_REWARD", 1)
  self.archTutorialDone = VarRequirement:new("ARCH_TUTORIAL", 100, ">=")
  self.missingPresumedDeathDone = QuestRequirement:new("SLISKE1", "Missing, Presumed Death")
  self.elderKilnDone = QuestRequirement:new("TZHAAR2", "The Elder Kiln")
  self.talesDone = QuestRequirement:new("TALES_OF_THE_GOD_WARS", "Tales of the God Wars")
  self.cheapFlights = VarRequirement:new("ROGUETRADER_CHEAPFLIGHTS", 1)
  self.charosWorn = ItemRequirement:new("Ring of charos (a)", { id.Obj.RING_OF_CHAROS_UNLOCKED, id.Obj.MOB_RING_OF_CHAROS_UNLOCKED })
    :equipped()
  self.anyCarpetDiscount = Logic.OR(self.cheapFlights, self.charosWorn)
  self.bothCarpetDiscounts = Logic.AND(self.cheapFlights, self.charosWorn)
  --1000 coins a ride, 500 with one discount, 375 with both
  self.carpetFare = CostRequirement:new({}):add(375):add(125, self.bothCarpetDiscounts):add(500, self.anyCarpetDiscount)

  self.hasMask = MaskRequirement:new("Face mask, masked earmuffs or slayer helmet")
  self.faceMaskWorn = ItemRequirement:new("Face mask", id.Obj.SLAYER_FACEMASK):equipped()
  self.maskWorn = MaskRequirement:new("Slayer helmet (equipped)", true)
  self.helmetOnStand = VarRequirement:new("DINO_BASE_CAMP_SLAYER_STAND_STATE", 2, ">=", nil, "Slayer helmet on stand")
  self.mask = Logic.OR("Smoke protection", self.faceMaskWorn, self.maskWorn, self.helmetOnStand):setDisplayItemId(id.Obj.SLAYER_FACEMASK)
  self.maskOwned = Logic.OR(self.hasMask, self.helmetOnStand)
  self.faceMaskToBuy = ItemRequirement:new("Face mask", id.Obj.SLAYER_FACEMASK):costs(200):hideConditioned(self.maskOwned)
  self.slayerBell = ItemRequirement:new("Slayer bell", id.Obj.MOLANISK_BELL):costs(150):setHighlightInInventory()
  self.anyBell = ItemRequirement:new(
    "Slayer bell",
    { id.Obj.MOLANISK_BELL, id.Obj.QUEST_AZZANADRA_SILENT_BELL, id.Obj.QUEST_AZZANADRA_SILENT_BELL_BLESSED }
  )
  self.noBell = Logic.NOT(self.anyBell)
  self.silentBell = ItemRequirement:new("Silent bell", id.Obj.QUEST_AZZANADRA_SILENT_BELL):setHighlightInInventory()
  self.blessedBell = ItemRequirement:new("Silent bell (blessed)", id.Obj.QUEST_AZZANADRA_SILENT_BELL_BLESSED):setHighlightInInventory()
  self.blankObservation = ItemRequirement:new("Blank observation", id.Obj.EGQ_AZZANADRA_EMPTY_OBSERVATION):setHighlightInInventory()
  self.observation = ItemRequirement
    :new("Observation", { id.Obj.EGQ_AZZANADRA_EMPTY_OBSERVATION, id.Obj.QUEST_AZZANADRA_CHARGED_OBSERVATION })
    :setHighlightInInventory()
  self.jasMemories = ItemRequirement:new("Jas memory", id.Obj.QUEST_AZZANADRA_ENERGY_JAS, 50)
  self.bikMemories = ItemRequirement:new("Bik memory", id.Obj.QUEST_AZZANADRA_ENERGY_BIK, 50)
  self.wenMemories = ItemRequirement:new("Wen memory", id.Obj.QUEST_AZZANADRA_ENERGY_WEN, 50)
  self.fulMemories = ItemRequirement:new("Ful memory", id.Obj.QUEST_AZZANADRA_ENERGY_FUL, 50)
  self.trindineMemories = ItemRequirement:new("Trindine memory", id.Obj.QUEST_AZZANADRA_ENERGY_TRINDINE, 50)
  self.engram = ItemRequirement:new("Restricted engram", id.Obj.QUEST_AZZANADRA_ENGRAM)
  self.pontifexRing = ItemRequirement:new("Pontifex signet ring", id.Obj.ARCH_PONTIFEX_SIGNET_RING)
    :includeToolBelt("TOOLBELT_PONTIFEX_RING")

  self.food = Requirement:new("Food")
  self.journal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL):setHighlightInInventory()
  self.sixthAgeCircuit =
    ItemRequirement:new("Sixth-Age circuit", id.Obj.TSD_RING):setHighlightInInventory():hideConditioned(Logic.NOT(self.circuitUnlocked))
  self.invitationBox = ItemRequirement:new("Invitation box", id.Obj.SLISKE1_INVITATION_BOX)
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.missingPresumedDeathDone))
  self.tokkulZo = ItemRequirement:new("TokKul-Zo (charged)", id.Obj.TZHAAR2_REWARD_RING)
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.elderKilnDone))
  self.wickedHood = ItemRequirement:new("Wicked hood", id.Obj.HOOKS3_HOOD)
  self.memoryStrands = ItemRequirement:new("Memory strands", id.Obj.HOG_MOTE):includeCurrencyPouch()
  self.heartTeleport = ItemRequirement:new("The Heart teleport", id.Obj.POH_TABLET_GODWARS2TELEPORT):setHighlightInInventory()
  self.desertAmulet = ItemRequirement
    :new("Desert amulet 2, 3 or 4", { id.Obj.ATDES_AMULET_MED, id.Obj.ATDES_AMULET_HARD, id.Obj.ATDES_AMULET_ELITE })
    :setHighlightInInventory()
  self.circuitToWorldGate = Logic.AND(self.sixthAgeCircuit, self.circuitUnlocked, Logic.NOT(self.nearWorldGate))

  self.journal:hideConditioned(Logic.NOT(self.archTutorialDone))
  self.heartTeleportRow = Logic.OR(
    "The Heart teleport or desert amulet 2-4",
    self.heartTeleport:hideConditioned(Logic.NOT(self.talesDone)),
    self.desertAmulet:hideConditioned(Logic.NOT(self.desertAmuletUnlocked))
  ):hideConditioned(Logic.NOR(self.talesDone, self.desertAmuletUnlocked))
  self.carpetFares = CostRequirement:new({}, nil, "Coins (two carpet rides)")
    :add(750)
    :add(250, self.bothCarpetDiscounts)
    :add(1000, self.anyCarpetDiscount)
    :hideConditioned(Logic.OR(self.talesDone, self.desertAmuletUnlocked))

  self.slayerShopSlots = FreeSlotsRequirement:new(self)
  self.slayerShopCoins = CostRequirement:new(self)
  self.observationSlot = FreeInventorySlotRequirement:new(1)
  self.wispSlots = FreeSlotsRequirement:new(self)
  self.ritualSlot = FreeInventorySlotRequirement:new(1)
  self.engramSlot = FreeInventorySlotRequirement:new(1)
  self.trindineWispSlots = FreeSlotsRequirement:new(self)
  self.lampSlots = FreeInventorySlotRequirement:new(3)

  self.itemReqs = { self.anyBell:copy():setObtainableDuringQuest() }
  self.itemRecs = {
    self.mask,
    self.food,
    self.journal,
    self.sixthAgeCircuit,
    self.invitationBox,
    self.memoryStrands,
    self.tokkulZo,
    self.wickedHood,
    self.heartTeleportRow,
    self.carpetFares,
  }
  self.skillReqs = {
    SkillRequirement:new(SkillType.DIVINATION, 70),
    SkillRequirement:new(SkillType.ARCHAEOLOGY, 58),
    SkillRequirement:new(SkillType.AGILITY, 58),
  }
end

function AzzanadrasQuest:setupSteps()
  self.tradeSpria = NpcStep:new(self, "Right-click Spria in Burthorpe and choose Trade.", npc.slayerMaster.id, npc.slayerMaster.loc)
    :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
    :addTele()
  self.tradeTurael = NpcStep:new(self, "Right-click Turael in Burthorpe and choose Trade.", npc.slayerMaster.id, npc.slayerMaster.loc)
    :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
    :addTele()
  self.buyBell = ShopStep:new(self, "Buy a slayer bell.", id.Obj.MOLANISK_BELL, npc.slayerMaster.loc)
  self.buyMask = ShopStep:new(self, "Buy a face mask.", id.Obj.SLAYER_FACEMASK, npc.slayerMaster.loc)
  self.climbCouncilStairs =
    LocStep:new(self, "Climb the stairs in Burthorpe Castle.", loc.councilStairs.id, loc.councilStairs.loc):addDialogStep("Yes."):addTele()
  self.acceptQuest = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadraCouncil.id, npc.azzanadraCouncil.loc)
    :addDialogStep("Accept quest")
  self.talkToAzzanadraInCouncil = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadraCouncil.id, npc.azzanadraCouncil.loc)

  self.enterFort =
    LocStep:parent(self, "Go into the main fortress through the Kharid-et fort entrance.", loc.fortEntrance.id, loc.fortEntrance.loc)
      :addDialogStep("Yes.", "Main fortress")
      :addRecommended(self.journal)
      :addTele()
  self.teleportWithJournal = DetailedStep:new(self, "Teleport with your Archaeology journal.", nil, self.journal)
  self.readPlanningMap = LocStep:new(self, "Click the planning map.", loc.planningMap.id, loc.planningMap.loc)
  self.clickKharidEt =
    WidgetStep:new(self, "Click Kharid-et on the map.", { { interfaceId = 667, staticId = 11, categoryId = 0, dynamicId = 0 } }, "dynamic")
  self.fastTravel = WidgetStep:new(self, "Click Fast travel.", { id.Component.ARCH_SITE_MAP__TELEPORT_BUTTON_CONTROL_LAYER })
  self.talkAtWarTable = NpcStep:new(self, "Talk to Azzanadra at the war table.", npc.azzanadraKharidEt.id, npc.azzanadraKharidEt.loc)
  self.talkAtWarTableAfterSaradomin = NpcStep
    :new(self, "Talk to Azzanadra at the war table.", npc.azzanadraKharidEt.id, npc.azzanadraKharidEt.loc)
    :addDialogStep("He's not like other", "He wants to help!")
  self.talkAtWarTableAfterLeads =
    NpcStep:new(self, "Talk to Azzanadra at the war table.", npc.azzanadraKharidEt.id, npc.azzanadraKharidEt.loc)
  self.walkIntoWarTableRoom =
    DetailedStep
      :new(self, "Walk into the war table room. If the talk breaks off, leave the room and walk back in.", npc.azzanadraKharidEt.loc)
      :addHighlightZones(self.warTableRoom)
  self.walkUpToPylon =
    DetailedStep:new(self, "Walk up to the pylon.", self.aroundPylon:centre()):hideArrow():addHighlightZones(self.aroundPylon)
  self.standByAnchor3 = DetailedStep:new(self, "Stand next to the shadow anchor south-west of the chapel.", self.anchor3Box:centre())
    :addHighlightZones(self.anchor3Box)
  self.passBarrier =
    LocStep:new(self, "Go through the Pontifex barrier into the chapel.", loc.barrier.id, loc.barrier.loc, self.pontifexRing)
  self.standByAnchor4 = DetailedStep:new(self, "Stand next to the shadow anchor on the chapel's south wall.", self.anchor4Box:centre())
    :addHighlightZones(self.anchor4Box)
  self.leaveChapel = LocStep:new(self, "Go back out through the Pontifex barrier.", loc.barrier.id, loc.barrier.loc)
  self.standByAnchor1 = DetailedStep:new(self, "Stand next to the shadow anchor in the west of the fortress.", self.anchor1Box:centre())
    :addHighlightZones(self.anchor1Box)
  self.standByAnchor8 = DetailedStep:new(self, "Stand next to the shadow anchor in the north of the fortress.", self.anchor8Box:centre())
    :addHighlightZones(self.anchor8Box)
  self.harvestTrindineWisps = NpcStep:new(self, "Harvest Trindine wisps for 50 Trindine memories.", npc.trindineWisps.id)
  self.inspectObservationForTrindine = DetailedStep:new(self, "Inspect the observation.", nil, self.observation)
  self.inspectObservationAgain = DetailedStep:new(self, "Inspect the observation to finish the memory.", nil, self.observation)
  self.talkToAzzanadraAtEnd = NpcStep
    :new(self, "Talk to Azzanadra at the war table.", npc.azzanadraDenouement.id, npc.azzanadraDenouement.loc)
    :addDialogStep("You manipulated me!", "One of these days", "You could have told me.")
  self.talkToTrindineAtEnd = NpcStep:new(self, "Talk to Trindine.", npc.trindineDenouement.id, npc.trindineDenouement.loc)
  self.talkToArianeAtEnd =
    NpcStep:new(self, "Talk to Ariane to finish the quest.", npc.arianeDenouement.id, npc.arianeDenouement.loc, self.lampSlots)

  self.teleportToWorldGate = DetailedStep:new(self, "Use your Sixth-Age circuit to teleport to the World Gate.", nil, self.sixthAgeCircuit)
    :addDialogStep("World Gate")
  local function dangerTiles(minX, minZ, maxX, maxZ, plane)
    local tiles = {}
    for x = minX, maxX do
      for z = minZ, maxZ do
        tiles[#tiles + 1] = wp(x, z, plane)
      end
    end
    return tiles
  end
  local danger = { colour = Settings.get("warningColour") >> 8 }

  self.talkToAzzanadraAtWorldGate =
    NpcStep:new(self, "Talk to Azzanadra at the World Gate.", npc.azzanadraWorldGate.id, npc.azzanadraWorldGate.loc)
      :addDialogStep("Continue Azzanadra's Quest?")
      :addRecommended(self.sixthAgeCircuit)
      :addTele()
  self.enterWorldGate = LocStep:new(self, "Go through the World Gate.", loc.worldGate.id, loc.worldGate.loc):addDialogStep("Yes.")
  self.finishGateTalk = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadraGateArea.id, npc.azzanadraGateArea.loc)
  self.talkOnArrival = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadraApproach.id):addDialogStep("Let's just keep going.")
  self.jumpLedge1 = LocStep:new(self, "Jump across the ledge.", loc.ledge1.id, loc.ledge1.loc):addCoords(loc.ledge1.loc)
  self.jumpLedge2 = LocStep:new(self, "Jump across the next ledge.", loc.ledge2.id, loc.ledge2.loc):addCoords(loc.ledge2.loc)
  self.climbCliffside1 = LocStep:new(self, "Climb the cliffside.", loc.cliffside1.id, loc.cliffside1.loc):addCoords(loc.cliffside1.loc)
  self.dropDown1 = LocStep:new(self, "Drop down.", loc.drop1.id, loc.drop1.loc):addCoords(loc.drop1.loc)
  self.talkAtRestStop1 = NpcStep:new(self, "Talk to Azzanadra.", npc.restStop1.id, npc.restStop1.loc)
    :addDialogStep("Let's just keep going.")
  self.crossSteppingStones = LocStep:new(self, "Cross the stepping stones.", loc.steppingStone.id, loc.steppingStone.loc)
  self.climbCliffside2 = LocStep:new(self, "Climb the cliffside.", loc.cliffside2.id, loc.cliffside2.loc):addCoords(loc.cliffside2.loc)
  self.runAcrossOverhang = LocStep:new(self, "Run across the overhang.", loc.overhang.id, loc.overhang.loc)
  self.talkAtRestStop2 = NpcStep:new(self, "Talk to Azzanadra.", npc.restStop2.id, npc.restStop2.loc)
    :addDialogStep("Let's just keep going.")
  self.climbDownCliffside3 = LocStep:new(self, "Climb down the cliffside.", loc.cliffside3.id, loc.cliffside3.loc)
  self.slideDownSlope = LocStep:new(self, "Slide down the slope.", loc.slope.id, loc.slope.loc)
  self.climbCliffside4 =
    LocStep
      :new(self, "Follow the path to the cliffside and climb it. Time your run past the red tiles.", loc.cliffside4.id, loc.cliffside4.loc)
      :addCoords(loc.cliffside4.loc)
      :addRoute(
        wp(3976, 6293, 0),
        wp(3971, 6291, 0),
        wp(3967, 6294, 0),
        wp(3960, 6294, 0),
        wp(3956, 6292, 0),
        wp(3952, 6292, 0),
        wp(3945, 6289, 0),
        wp(3940, 6283, 0),
        wp(3943, 6278, 0),
        wp(3948, 6277, 0),
        wp(3953, 6277, 0),
        wp(3956, 6282, 0),
        wp(3956, 6284, 0)
      )
  self.climbCliffside4:addTiles(dangerTiles(3962, 6294, 3966, 6295, 0), danger)
  self.crossRockBridge = LocStep:new(self, "Cross the rock bridge.", loc.rockBridge.id, loc.rockBridge.loc)
  self.talkAtRestStop3 = NpcStep:new(self, "Talk to Azzanadra.", npc.restStop3.id, npc.restStop3.loc)
    :addDialogStep("Let's just keep going.")
  self.dropDown2 = LocStep:new(self, "Drop down. Time your run past the red tiles.", loc.drop2.id, loc.drop2.loc):addCoords(loc.drop2.loc)
  self.dropDown2:addTiles(dangerTiles(3982, 6303, 3984, 6310, 1), danger)
  self.crossSmallRockBridge = LocStep:new(self, "Cross the rock bridge.", loc.smallRockBridge.id, loc.smallRockBridge.loc)
  self.enterOpening = LocStep:new(self, "Go through the opening.", loc.opening.id, loc.opening.loc)

  self.talkToAzzanadraInHalls = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadraElderHalls.id, npc.azzanadraElderHalls.loc)
  self.inspectSphereJas = LocStep:new(self, "Inspect the fragmented sphere in the south.", loc.sphereJas.id, loc.sphereJas.loc)
  self.inspectSphereBik = LocStep:new(self, "Inspect the fragmented sphere in the west.", loc.sphereBik.id, loc.sphereBik.loc)
  self.inspectSphereWen = LocStep:new(self, "Inspect the fragmented sphere in the north.", loc.sphereWen.id, loc.sphereWen.loc)
  self.inspectSphereFul = LocStep:new(self, "Inspect the fragmented sphere in the north-east.", loc.sphereFul.id, loc.sphereFul.loc)
  self.inspectSphereMah = LocStep:new(self, "Inspect the fragmented sphere in the east.", loc.sphereMah.id, loc.sphereMah.loc)
  self.talkToArianeInHalls = NpcStep:new(self, "Talk to Ariane.", npc.arianeElderHalls.id, npc.arianeElderHalls.loc, self.observationSlot)
  self.askForObservation =
    NpcStep:new(self, "Ask Azzanadra for a new blank observation.", npc.azzanadraElderHalls.id, npc.azzanadraElderHalls.loc)
  self.harvestJas = NpcStep:new(self, "Harvest the Jas memory wisp.", npc.wispJas.id)
  self.harvestBik = NpcStep:new(self, "Harvest the Bik memory wisp.", npc.wispBik.id)
  self.harvestWen = NpcStep:new(self, "Harvest the Wen memory wisp.", npc.wispWen.id)
  self.harvestFul = NpcStep:new(self, "Harvest the Ful memory wisp.", npc.wispFul.id)
  self.inspectObservation = DetailedStep:new(self, "Inspect the blank observation.", nil, self.blankObservation)
  self.showAzzanadra = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadraElderHalls.id, npc.azzanadraElderHalls.loc)
  self.silenceVoices = DetailedStep:new(self, "Inspect the observation.", nil, self.observation)
    :addDialogStep("I've heard enough. I have a world to save.")

  self.talkToSirUpticious =
    NpcStep:new(self, "Talk to Sir Upticious at the White Knights' Castle entrance.", npc.sirUpticious.id, npc.sirUpticious.loc):addTele()
  self.climbEastLadder = LocStep
    :new(self, "Climb the ladder in the east of the White Knights' Castle.", loc.eastLadder.id, loc.eastLadder.loc)
    :addCoords(loc.eastLadder.loc)
    :addTele()
  self.climbDownEastLadder = LocStep:new(self, "Climb down the ladder.", loc.eastLadderTop.id, loc.eastLadderTop.loc)
    :addCoords(loc.eastLadderTop.loc)
  self.climbThroneStairs = LocStep:new(self, "Climb the stairs to the throne room.", loc.throneStairs.id, loc.throneStairs.loc)
    :addCoords(loc.throneStairs.loc)
    :addDialogStep("Azzanadra's Quest")
  self.leaveThroneRoom = LocStep:new(self, "Go down the stairs.", loc.throneStairsTop.id, loc.throneStairsTop.loc)
    :addCoords(loc.throneStairsTop.loc)
  self.climbWestStairs =
    LocStep:new(self, "Climb the spiral stairs in the west of the White Knights' Castle.", loc.westStairs.id, loc.westStairs.loc)
      :addCoords(loc.westStairs.loc)
      :addTele()
  self.climbWestStairsFirst = LocStep:new(self, "Climb the spiral stairs.", loc.westStairsFirst.id, loc.westStairsFirst.loc)
    :addCoords(loc.westStairsFirst.loc)
  self.climbDownWestStairsFirst = LocStep:new(self, "Go down the spiral stairs.", loc.westStairsTopFirst.id, loc.westStairsTopFirst.loc)
    :addCoords(loc.westStairsTopFirst.loc)
  self.climbDownWestStairsSecond = LocStep:new(self, "Go down the spiral stairs.", loc.westStairsTopSecond.id, loc.westStairsTopSecond.loc)
    :addCoords(loc.westStairsTopSecond.loc)
  self.talkToFrith =
    NpcStep:new(self, "Talk to Father Frith in the throne room.", npc.fatherFrith.id, npc.fatherFrith.loc)
      :addDialogStep("Do you know who I am?", "I really need to speak to him.", "Just tell him", "Continue Azzanadra's Quest.")
  self.talkToFrithAgain = NpcStep:new(self, "Talk to Father Frith in the throne room.", npc.fatherFrith.id, npc.fatherFrith.loc)
    :addDialogStep("Continue Azzanadra's Quest.")
  self.talkToSirOwen = NpcStep:new(self, "Talk to Sir Owen in the war room.", npc.sirOwen.id, npc.sirOwen.loc)
    :addDialogStep("With what?", "Sir Owen, how've you been?")
  self.talkToSirAmik = NpcStep:new(self, "Talk to Sir Amik Varze on the castle's second floor.", npc.sirAmik.id, npc.sirAmik.loc)
    :addDialogStep("Ask about 'Azzanadra's Quest'.", "The council is moving too slowly.", "[Lie] The council sent me.")
  self.talkToSirOwenByAmik = NpcStep:new(self, "Talk to Sir Owen next to Sir Amik Varze.", npc.sirOwenByAmik.id, npc.sirOwenByAmik.loc)
  self.talkToPadomenes = NpcStep:new(self, "Talk to Padomenes in the courtyard.", npc.padomenes.id, npc.padomenes.loc):addDialogStep(
    "Ask about Azzanadra's Quest.",
    "Get them better equipment.",
    "What if they pray really hard?",
    "I sense another request coming.",
    "[Continue to rant]",
    "[Move on]"
  )
  self.talkToSirVyvin = NpcStep:new(self, "Talk to Sir Vyvin.", npc.sirVyvin.id, npc.sirVyvin.loc)
    :addDialogStep("Ask about Azzanadra's Quest.")
  self.searchCupboard = LocStep:new(self, "Search the cupboard in the war room.", loc.cupboard.id, loc.cupboard.loc, self.ritualSlot)
    :addCoords(loc.cupboard.loc)
    :addDialogStep("Look for ritual documents.")
  self.crackSafe = LocStep:parent(self, "Crack the safe.", loc.safe.id, loc.safe.loc, self.ritualSlot)
  self.cutClapper = DetailedStep:new(self, "Cut the clapper out of your slayer bell.", nil, self.slayerBell)
    :makes(id.Obj.QUEST_AZZANADRA_SILENT_BELL)
  self.teleportToCitadel = DetailedStep:new(self, "Open your invitation box to go to the Empyrean Citadel.", nil, self.invitationBox)
    :addDialogStep("Yes.")
  self.returnToSurface = DetailedStep:new(self, "Open your invitation box again to return to the surface.", nil, self.invitationBox)
    :addDialogStep("Yes.")
  self.enterMausoleum = LocStep:new(self, "Go down the trapdoor at Paterdomus.", loc.trapdoor.id, loc.trapdoor.loc):addTele()
  self.blessBell = LocStep:new(self, "Use the silent bell on the well.", loc.well.id, loc.well.loc, self.silentBell)
    :addIcon(id.Obj.QUEST_AZZANADRA_SILENT_BELL)
  self.ringBell =
    DetailedStep
      :new(self, "Ring the blessed bell in the throne room and call Saradomin three times.", self.bellSpot:centre(), self.blessedBell)
      :hideArrow()
      :addDialogStep("Saradomin!")
      :addHighlightZones(self.bellSpot, { item = id.Obj.QUEST_AZZANADRA_SILENT_BELL_BLESSED })
  self.talkToSaradomin = NpcStep:new(self, "Talk to Saradomin.", npc.saradomin.id, npc.saradomin.loc)
    :addDialogStepWithExclusion("The world is in danger.", self.toldOfDanger)
    :addDialogStepWithExclusion("We need to find the eggs.", self.askedAboutEggs)
    :addDialogStepWithExclusion("We need your crown.", self.saradominDone)
    :addDialogStep("We are concerned about Seren.", "[Lie] Yes.")
    :setAllowInCutscene()

  self.enterPool = LocStep:new(self, "Enter the pool at the Hall of Memories.", loc.pool.id, loc.pool.loc)
    :addDialogStep(
      "Yes.",
      "Calculate the ratio",
      "This statement is a lie!",
      "Can an omnipotent entity",
      "Stop the count!",
      "If I can hold then you can hold!",
      "How about a nice game of chess?"
    )
    :addTele()
  self.openFavourites = WidgetStep:new(
    self,
    "Click the currency pouch button.",
    { { interfaceId = 1473, staticId = 9, categoryId = 1, dynamicId = 2 } },
    "dynamic"
  )
  self.teleportFromFavourites = {}
  for slot = 1, 8 do
    self.teleportFromFavourites[slot] = WidgetStep:new(
      self,
      "Right-click the memory strands and choose Teleport.",
      { { interfaceId = 1473, staticId = 20, categoryId = 0, dynamicId = 9 + slot } },
      "dynamic"
    )
  end
  self.openPouch = WidgetStep:new(
    self,
    "Right-click the currency pouch button and choose View All Currency.",
    { { interfaceId = 1473, staticId = 9, categoryId = 1, dynamicId = 2 } },
    "dynamic"
  )
  self.openDiversions = WidgetStep:new(self, "Open Distractions and Diversions.", { id.Component.CURRENCY__ACCORDION_DND_BUTTON_LAYER })
  self.teleportWithStrands = WidgetStep:new(
    self,
    "Right-click the memory strands and choose Teleport.",
    { { interfaceId = 1790, staticId = 38, categoryId = 0, dynamicId = 55 } },
    "dynamic"
  )
  self.teleportToMemorial = DetailedStep
    :new(self, "Use your Sixth-Age circuit to teleport to the Guthix memorial.", nil, self.sixthAgeCircuit)
    :addDialogStep("Guthix memorial")
  self.catchArchivistMemories = NpcStep:new(self, "Catch the Archivist's memories.", npc.archivistMemory.id):setMaxRoamRange(64)
  self.askArchivist = NpcStep:new(self, "Talk to the Archivist.", npc.archivist.id, npc.archivist.loc)
    :addDialogStep("Did you ever meet Guthix?", "You never seem to mention Zaros.", "What can you tell me about Sliske?")
  self.catchRestrictedMemories = NpcStep:new(self, "Catch the restricted memories.", npc.restrictedMemory.id):setMaxRoamRange(64)
  self.finishPoolTalk = NpcStep:new(self, "Talk to the Archivist.", npc.archivist.id, npc.archivist.loc):addDialogStep(
    "Calculate the ratio",
    "This statement is a lie!",
    "Can an omnipotent entity",
    "Stop the count!",
    "If I can hold then you can hold!",
    "How about a nice game of chess?"
  )
  self.fillPlinths = LocStep:new(self, "Put the memories on the empty plinths.", loc.plinth.id, nil):addCoords(loc.plinth.loc)
  self.pickMemoryBud = LocStep:new(self, "Search the memory bud.", loc.memoryBud.id, loc.memoryBud.loc, self.engramSlot)
  self.leaveHall = LocStep:new(self, "Leave the hall.", loc.hallExit.id, loc.hallExit.loc):addDialogStep("Yes, leave.")
  self.clickFountain =
    LocStep:parent(self, "Direct the Fountain of Energy next to the pool.", loc.fountain.id, loc.fountain.loc, self.engram)
  self.talkToArchivistAgain = NpcStep:new(self, "Talk to the Archivist.", npc.archivist.id, npc.archivist.loc)

  self.teleportToPlaza = DetailedStep:new(self, "Use your TokKul-Zo to teleport to the Main Plaza.", nil, self.tokkulZo)
    :addDialogStep("Main Plaza")
  self.talkToTrindineOutside = NpcStep:new(self, "Talk to Trindine outside TzHaar City.", npc.trindineOutside.id, npc.trindineOutside.loc)
    :addRecommended(self.tokkulZo)
    :addTele()
  self.leaveCity = LocStep:new(self, "Leave the city.", loc.cityExit.id, loc.cityExit.loc)
  self.enterCity =
    LocStep:new(self, "Go into TzHaar City.", loc.cityEntrance.id, loc.cityEntrance.loc):addRecommended(self.tokkulZo):addTele()
  self.talkToGaal = NpcStep:new(self, "Talk to Ga'al.", npc.gaalEntrance.id, npc.gaalEntrance.loc)
    :addDialogStep("This is Trindine. She's my friend.", "This is Trindine. She's helping me with my quest.")
  self.talkToTrindineAtPlaza = NpcStep:new(self, "Talk to Trindine in the Main Plaza.", npc.trindinePlaza.id, npc.trindinePlaza.loc)
  self.enterLibrary =
    LocStep:new(self, "Go into the library in the north-west of the city.", loc.libraryEntrance.id, loc.libraryEntrance.loc)
  self.talkToTrindineInLibrary = NpcStep:new(self, "Talk to Trindine.", npc.trindineLibrary.id, npc.trindineLibrary.loc)
  self.talkToGaalAtPlaza = NpcStep:new(self, "Talk to Ga'al in the Main Plaza.", npc.gaalPlaza.id, npc.gaalPlaza.loc)

  self.talkToTrindyAtEntrance = NpcStep
    :new(self, "Talk to Wizard Trindy at the Wizards' Tower.", npc.trindyEntrance.id, npc.trindyEntrance.loc)
    :addDialogStep("Looking good!", "That hat does not suit you.", "You look awful!")
    :addRecommended(self.wickedHood)
    :addTele()
  self.searchBookcase1 = LocStep:new(self, "Search the bookcase.", loc.bookcase1.id, loc.bookcase1.loc):addCoords(loc.bookcase1.loc)
  self.searchBookcase2 = LocStep:new(self, "Search the bookcase.", loc.bookcase2.id, loc.bookcase2.loc):addCoords(loc.bookcase2.loc)
  self.searchBookcase3 = LocStep:new(self, "Search the bookcase.", loc.bookcase3.id, loc.bookcase3.loc):addCoords(loc.bookcase3.loc)
  self.searchBookcase4 = LocStep:new(self, "Search the bookcase.", loc.bookcase4.id, loc.bookcase4.loc)
  self.talkToTrindyInLibrary = NpcStep:new(self, "Talk to Wizard Trindy in the library.", npc.trindyLibrary.id, npc.trindyLibrary.loc)
  self.leaveTowerRoof = LocStep:new(self, "Right-click the beam and choose Bottom floor.", loc.towerRoofBeam.id, loc.towerRoofBeam.loc)
    :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
  self.leaveTowerSecondFloor =
    LocStep:new(self, "Right-click the beam and choose Bottom floor.", loc.towerSecondFloorBeam.id, loc.towerSecondFloorBeam.loc)
      :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
  self.leaveTowerFirstFloor =
    LocStep:new(self, "Right-click the beam and choose Bottom floor.", loc.towerFirstFloorBeam.id, loc.towerFirstFloorBeam.loc)
      :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
  self.walkIntoTower =
    DetailedStep:new(self, "Walk into the Wizards' Tower entrance. If the talk breaks off, step out and back in.", npc.trindyEntrance.loc)
      :addRecommended(self.wickedHood)
      :addTele()
      :addHighlightZones(self.towerEntrance)

  self.goThroughShantayGate = LocStep:new(self, "Go through the Shantay Pass gate.", loc.shantayGate.id, loc.shantayGate.loc)
  self.talkToRugMerchant = NpcStep
    :new(self, "Take the magic carpet from Shantay.", npc.rugMerchant.id, npc.rugMerchant.loc, self.carpetFare)
    :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
    :addRecommended(self.heartTeleportRow)
    :addTele(Lodestones.AlKharid)
  self.flyToNardah = WidgetStep:new(self, "Fly to Nardah.", { id.Component.MAGIC_CARPET__NARDAH_BUTTON_ACTIVE_LAYER })
    :addRequirements(self.carpetFare)
  self.breakHeartTeleport = DetailedStep:new(self, "Break The Heart teleport.", nil, self.heartTeleport)
  self.watchHeartCutscene = DetailedStep:new(self, "Watch the cutscene.")
  self.takeLift = LocStep:new(self, "Take the lift up to the desert.", loc.heartLift.id, loc.heartLift.loc)
    :addDialogStep("Yes, I'd like to leave.")
  self.useNardahTeleport = DetailedStep:new(self, "Use your desert amulet's Nardah teleport.", nil, self.desertAmulet)
  self.talkToAzzanadraAtHeart =
    NpcStep:new(self, "Talk to Azzanadra outside the Heart of Gielinor.", npc.azzanadraHeart.id, npc.azzanadraHeart.loc)
  self.enterHeart = LocStep:new(self, "Go through the Heart of Gielinor gate.", loc.heartGate.id, loc.heartGate.loc):addDialogStep("Yes.")
  self.observeEggBik = LocStep:new(self, "Observe Bik's egg in the west.", loc.eggBik.id, loc.eggBik.loc)
  self.observeEggWen = LocStep:new(self, "Observe Wen's egg in the north.", loc.eggWen.id, loc.eggWen.loc)
  self.observeEggFul = LocStep:new(self, "Observe Ful's egg in the north-east.", loc.eggFul.id, loc.eggFul.loc)
  self.talkToArianeInHeart = NpcStep:new(self, "Talk to Ariane.", npc.arianeHeart.id, npc.arianeHeart.loc)
  self.talkToArianeAfterRevisits =
    NpcStep:new(self, "Talk to Ariane.", npc.arianeHeart.id, npc.arianeHeart.loc)
      :addDialogStep("Whatever they're planning", "I'm not sure who I trust less.", "They deserve a chance to explain at least.")
  self.talkToArianeAtCastle =
    NpcStep:new(self, "Talk to Ariane on the bridge to the White Knights' Castle.", npc.arianeBridge.id, npc.arianeBridge.loc)
      :addDialogStep(
        "Interrupt the ritual and warn Saradomin about the Zarosian plot.",
        "Let the ritual continue.",
        "I tried to stop them.",
        "They deceived me as well."
      )
      :setAllowInCutscene()
      :addTele()

  local function toFort(target, text)
    return ConditionalStep:new(self, self.enterFort, text)
      :addStep(self.inMainFortress, target)
      :addStep(self.fastTravelShown, self.fastTravel)
      :addStep(self.siteMapOpen, self.clickKharidEt)
      :addStep(self.inJournalLanding, self.readPlanningMap)
      :addStep(Logic.AND(self.journal, Logic.NOT(self.nearKharidEt)), self.teleportWithJournal)
  end

  local function toElderHalls(target, text)
    return ConditionalStep:new(self, self.talkToAzzanadraAtWorldGate, text)
      :addStep(self.inElderHalls, target)
      :addStep(self.worldGateHere, self.enterWorldGate)
      :addStep(self.circuitToWorldGate, self.teleportToWorldGate)
  end

  local function toPool(target, text)
    local route = ConditionalStep:new(self, self.enterPool, text)
      :addStep(self.inHallOfMemories, target)
      :addStep(self.nearPool, self.enterPool)
      :addStep(Logic.AND(self.memoryStrands, self.pouchOpen, self.diversionsShown), self.teleportWithStrands)
      :addStep(Logic.AND(self.memoryStrands, self.pouchOpen), self.openDiversions)
    for slot = 1, 8 do
      route:addStep(Logic.AND(self.memoryStrands, self.favouritesOpen, self.strandsFavourites[slot]), self.teleportFromFavourites[slot])
    end
    return route
      :addStep(Logic.AND(self.memoryStrands, self.strandsFavourite), self.openFavourites)
      :addStep(self.memoryStrands, self.openPouch)
      :addStep(self.sixthAgeCircuit, self.teleportToMemorial)
  end

  local function toHeart(text, atEntrance, inHalls)
    local route = ConditionalStep:new(self, self.talkToRugMerchant, text)
    if inHalls then route:addStep(self.inGielinorHalls, inHalls) end
    return route
      :addStep(self.inHeartArea, atEntrance)
      :addStep(Logic.AND(self.inHeartLanding, self.inInstance), self.watchHeartCutscene)
      :addStep(self.inHeartLanding, self.takeLift)
      :addStep(self.carpetOpen, self.flyToNardah)
      :addStep(self.inShantayPass, self.goThroughShantayGate)
      :addStep(Logic.AND(self.heartTeleport, self.talesDone), self.breakHeartTeleport)
      :addStep(Logic.AND(self.desertAmulet, self.desertAmuletUnlocked), self.useNardahTeleport)
  end

  local function toCastleGround(target, text)
    return ConditionalStep:new(self, target, text)
      :addStep(self.inAmikWing, self.climbDownWestStairsSecond)
      :addStep(self.inCastleSecond, self.leaveThroneRoom)
      :addStep(self.inCastleFirstWest, self.climbDownWestStairsFirst)
      :addStep(self.inCastleFirst, self.climbDownEastLadder)
  end

  local function toThroneRoom(target, text)
    return ConditionalStep:new(self, self.climbEastLadder, text)
      :addStep(self.inAmikWing, self.climbDownWestStairsSecond)
      :addStep(self.inCastleSecond, target)
      :addStep(self.inCastleFirst, self.climbThroneStairs)
  end

  self.buySlayerGear = ConditionalStep:new(self, self.tradeSpria, "Make sure you have a slayer bell and a face mask.")
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.maskOwned)), self.buyMask)
    :addStep(self.shopOpen, self.buyBell)
    :addStep(self.turaelShown, self.tradeTurael)
    :addRequirements({ self.slayerBell, self.faceMaskToBuy, self.slayerShopSlots, self.slayerShopCoins })
    :setVisibleWhen(self.noBell)
  self.startQuest = ConditionalStep
    :new(self, self.climbCouncilStairs, "Talk to Azzanadra upstairs in Burthorpe Castle.")
    :addStep(self.noBell, self.buySlayerGear) --I made the slayer gear trip only conditional on the bell, since that's the only required item. but while there, I also guide the mask if missing
    :addStep(self.inCouncilRoom, self.acceptQuest)
  self.finishCouncilTalk = ConditionalStep:new(self, self.climbCouncilStairs, "Finish talking to Azzanadra.")
    :addStep(self.inCouncilRoom, self.talkToAzzanadraInCouncil)

  self.meetAtWarTable = toFort(self.talkAtWarTable, "Meet Azzanadra at the war table in Kharid-et.")
  self.meetAtWorldGate = ConditionalStep:new(self, self.talkToAzzanadraAtWorldGate, "Meet Azzanadra at the World Gate.")
    :addStep(self.circuitToWorldGate, self.teleportToWorldGate)

  self.crossFreneskae = ConditionalStep:new(self, self.talkToAzzanadraAtWorldGate, "Follow Azzanadra across Freneskae to the Elder Halls.")
    :addStep(Logic.AND(self.surfaceProgress4, self.inPastSmallBridge), self.enterOpening)
    :addStep(Logic.AND(self.surfaceProgress4, self.onFreneskaeFirst), self.dropDown2)
    :addStep(Logic.AND(self.surfaceProgress4, self.onFreneskae), self.crossSmallRockBridge)
    :addStep(Logic.AND(self.surfaceProgress3, self.inSlopeTop), self.slideDownSlope)
    :addStep(Logic.AND(self.surfaceProgress3, self.inCliffside4Top), self.crossRockBridge)
    :addStep(Logic.AND(self.surfaceProgress3, self.onFreneskaeFirst), self.talkAtRestStop3)
    :addStep(Logic.AND(self.surfaceProgress3, self.onFreneskaeSecond), self.climbDownCliffside3)
    :addStep(Logic.AND(self.surfaceProgress3, self.onFreneskae), self.climbCliffside4)
    :addStep(Logic.AND(self.surfaceProgress2, self.inCliffside2Top), self.runAcrossOverhang)
    :addStep(Logic.AND(self.surfaceProgress2, self.onFreneskaeSecond), self.talkAtRestStop2)
    :addStep(Logic.AND(self.surfaceProgress2, self.inPastStones), self.climbCliffside2)
    :addStep(Logic.AND(self.surfaceProgress2, self.onFreneskae), self.crossSteppingStones)
    :addStep(Logic.AND(self.surfaceProgress1, self.onFreneskaeFirst), self.dropDown1)
    :addStep(Logic.AND(self.surfaceProgress1, self.inPastLedges), self.climbCliffside1)
    :addStep(Logic.AND(self.surfaceProgress1, self.inBetweenLedges), self.jumpLedge2)
    :addStep(Logic.AND(self.surfaceProgress1, self.inArrival), self.jumpLedge1)
    :addStep(Logic.AND(self.surfaceProgress1, self.onFreneskae), self.talkAtRestStop1)
    :addStep(self.onFreneskae, self.talkOnArrival)
    :addStep(self.worldGateHere, self.enterWorldGate)
    :addStep(self.circuitToWorldGate, self.teleportToWorldGate)
    :addRecommended(self.mask, self.food)

  self.enterElderHalls = toElderHalls(self.talkToAzzanadraInHalls, "Talk to Azzanadra in the Elder Halls.")
  self.sphereRoute = ConditionalStep:new(self, self.inspectSphereMah, "Inspect the five fragmented spheres.")
    :addStep(Logic.NOT(self.sphereJasSeen), self.inspectSphereJas)
    :addStep(Logic.NOT(self.sphereBikSeen), self.inspectSphereBik)
    :addStep(Logic.NOT(self.sphereWenSeen), self.inspectSphereWen)
    :addStep(Logic.NOT(self.sphereFulSeen), self.inspectSphereFul)
  self.inspectSpheres = toElderHalls(self.sphereRoute, "Inspect the five fragmented spheres.")
  self.getObservation = toElderHalls(self.talkToArianeInHalls, "Talk to Ariane in the Elder Halls.")
  self.wispRoute = ConditionalStep:new(self, self.inspectObservation, "Gather 50 memories from each of the four wisps.")
    :addStep(Logic.NOT(self.blankObservation), self.askForObservation)
    :addStep(Logic.NOT(self.jasMemories), self.harvestJas)
    :addStep(Logic.NOT(self.bikMemories), self.harvestBik)
    :addStep(Logic.NOT(self.wenMemories), self.harvestWen)
    :addStep(Logic.NOT(self.fulMemories), self.harvestFul)
    :addRequirements({ self.jasMemories, self.bikMemories, self.wenMemories, self.fulMemories, self.wispSlots })
  self.chargeObservation = toElderHalls(self.wispRoute, "Gather 50 memories from each of the four wisps and inspect the observation.")
  self.showObservation = toElderHalls(self.showAzzanadra, "Show Azzanadra the observation.")

  self.leadsTheWay = toCastleGround(self.talkToSirUpticious, "Talk to Sir Upticious at the White Knights' Castle.")
  self.askFrith = toThroneRoom(self.talkToFrith, "Talk to Father Frith in the throne room.")
  self.askSirOwen = toCastleGround(self.talkToSirOwen, "Talk to Sir Owen in the war room.")
  self.reportToFrith = toThroneRoom(self.talkToFrithAgain, "Talk to Father Frith again.")
  self.askSirAmik = ConditionalStep:new(self, self.climbWestStairs, "Talk to Sir Amik Varze on the castle's second floor.")
    :addStep(Logic.AND(self.inAmikWing, self.sirOwenByAmikShown), self.talkToSirOwenByAmik)
    :addStep(self.inAmikWing, self.talkToSirAmik)
    :addStep(self.inCastleSecond, self.leaveThroneRoom)
    :addStep(self.inCastleFirst, self.climbWestStairsFirst)
  self.askPadomenes = toCastleGround(self.talkToPadomenes, "Talk to Padomenes in the courtyard.")
  self.askSirVyvin = toThroneRoom(self.talkToSirVyvin, "Talk to Sir Vyvin.")
  self.findRitual = toCastleGround(self.searchCupboard, "Search the war room cupboard.")
  self.openSafe = ConditionalStep:new(self, self.climbEastLadder, "Crack the safe on the first floor.")
    :addStep(self.inAmikWing, self.climbDownWestStairsSecond)
    :addStep(self.inCastleSecond, self.leaveThroneRoom)
    :addStep(self.inCastleFirst, self.crackSafe)
  self.blessTheBell = ConditionalStep:new(self, self.enterMausoleum, "Bless the silent bell in the well under Paterdomus.")
    :addStep(self.inMausoleum, self.blessBell)
    :addStep(self.inCitadel, self.returnToSurface)
    :addStep(Logic.AND(self.invitationBox, self.missingPresumedDeathDone, Logic.NOT(self.nearPaterdomus)), self.teleportToCitadel)
    :addRecommended(self.invitationBox)
  self.buyNewBell = ConditionalStep:new(self, self.tradeSpria, "Buy a new slayer bell from the slayer master in Burthorpe.")
    :addStep(self.shopOpen, self.buyBell)
    :addStep(self.turaelShown, self.tradeTurael)
    :addRequirements({ self.slayerBell, self.slayerShopSlots, self.slayerShopCoins })
  self.makeBell = ConditionalStep:new(self, self.buyNewBell, "Cut the clapper from a slayer bell and bless it under Paterdomus.")
    :addStep(self.silentBell, self.blessTheBell)
    :addStep(self.slayerBell, self.cutClapper)
  self.summonSaradomin = toThroneRoom(self.ringBell, "Ring the blessed bell in the throne room.")
  self.convinceSaradomin = toThroneRoom(self.talkToSaradomin, "Talk to Saradomin.")
  self.faladorCrown = ConditionalStep:new(self, self.leadsTheWay, "Get Saradomin's help at the White Knights' Castle.")
    :addStep(self.falador16, self.convinceSaradomin)
    :addStep(Logic.AND(self.falador14, self.blessedBell), self.summonSaradomin)
    :addStep(self.falador14, self.makeBell)
    :addStep(self.falador12, self.openSafe)
    :addStep(self.falador11, self.findRitual)
    :addStep(self.falador8, self.askSirVyvin)
    :addStep(self.padomenesVisible, self.askPadomenes)
    :addStep(self.falador6, self.askSirAmik)
    :addStep(self.falador5, self.reportToFrith)
    :addStep(self.falador4, self.askSirOwen)
    :addStep(self.falador3, self.askFrith)

  self.reportToAzzanadra = toFort(self.talkAtWarTableAfterSaradomin, "Report to Azzanadra at the war table.")

  self.hallRoute = ConditionalStep:new(self, self.catchArchivistMemories, "Help the Archivist in the Hall of Memories.")
    :addStep(self.hallProgress6, self.leaveHall)
    :addStep(self.hallProgress5, self.pickMemoryBud)
    :addStep(self.hallProgress4, self.fillPlinths)
    :addStep(Logic.AND(self.hallProgress3, self.restrictedMemoryHere), self.catchRestrictedMemories)
    :addStep(self.hallProgress3, self.askArchivist)
    :addStep(Logic.NOT(self.hallProgress2), self.finishPoolTalk)
  self.hallOfMemoriesLead = ConditionalStep
    :new(self, toPool(self.hallRoute, "Investigate the Hall of Memories."), "Investigate the Hall of Memories.")
    :addStep(Logic.AND(self.hallProgress6, Logic.NOT(self.inHallOfMemories)), self.clickFountain)
    :addRecommended(self.memoryStrands, self.sixthAgeCircuit)
  self.tzhaarLead = ConditionalStep:new(self, self.talkToTrindineOutside, "Meet Trindine at TzHaar City.")
    :addStep(Logic.AND(self.cityCutsceneSeen, self.inTzhaarLibrary), self.talkToTrindineInLibrary)
    :addStep(Logic.AND(self.cityCutsceneSeen, self.inTzhaarCity), self.enterLibrary)
    :addStep(Logic.AND(self.trindineAtPlaza, self.inTzhaarCity), self.talkToTrindineAtPlaza)
    :addStep(Logic.AND(self.gaalAtEntrance, self.inTzhaarCity), self.talkToGaal)
    :addStep(self.inTzhaarCity, self.leaveCity)
    :addStep(Logic.AND(self.tokkulZo, self.elderKilnDone, Logic.NOT(self.nearTzhaar)), self.teleportToPlaza)
    :addStep(Logic.OR(self.gaalAtEntrance, self.trindineAtPlaza, self.cityCutsceneSeen), self.enterCity)
  self.leaveUpperFloors = ConditionalStep:new(self, self.leaveTowerFirstFloor, "Take the beam down to the ground floor.")
    :addStep(self.onTowerRoof, self.leaveTowerRoof)
    :addStep(self.onTowerSecondFloor, self.leaveTowerSecondFloor)
  self.wizardsTowerLead = ConditionalStep:new(self, self.talkToTrindyAtEntrance, "Meet Trindine at the Wizards' Tower.")
    :addStep(self.upstairsInTower, self.leaveUpperFloors)
    :addStep(Logic.AND(self.trindyInLibrary, Logic.NOT(self.bookcase1Searched)), self.searchBookcase1)
    :addStep(Logic.AND(self.trindyInLibrary, Logic.NOT(self.bookcase2Searched)), self.searchBookcase2)
    :addStep(Logic.AND(self.trindyInLibrary, Logic.NOT(self.bookcase3Searched)), self.searchBookcase3)
    :addStep(Logic.AND(self.trindyInLibrary, Logic.NOT(self.bookcase4Searched)), self.searchBookcase4)
    :addStep(self.trindyInLibrary, self.talkToTrindyInLibrary)
  self.followTheLeads = ConditionalStep:new(self, self.wizardsTowerLead, "Follow Azzanadra's three leads.")
    :addStep(Logic.NOT(self.hallLeadDone), self.hallOfMemoriesLead)
    :addStep(Logic.NOT(self.tzhaarLeadDone), self.tzhaarLead)

  self.returnToWarTable = toFort(self.talkAtWarTableAfterLeads, "Return to Azzanadra at the war table.")

  self.meetAtTheHeart = toHeart("Meet Azzanadra outside the Heart of Gielinor.", self.talkToAzzanadraAtHeart)
  self.goIntoTheHeart = toHeart("Go into the Heart of Gielinor.", self.enterHeart)
  self.eggRoute = ConditionalStep:new(self, self.observeEggFul, "Observe the three elder eggs.")
    :addStep(Logic.NOT(self.eggBikSeen), self.observeEggBik)
    :addStep(Logic.NOT(self.eggWenSeen), self.observeEggWen)
  self.observeEggs = toHeart("Observe the three elder eggs.", self.enterHeart, self.eggRoute)
  self.talkAfterEggs = toHeart("Talk to Ariane in the Elder Halls.", self.enterHeart, self.talkToArianeInHeart)

  self.returnToKharidEt = toFort(self.walkIntoWarTableRoom, "Return to the war table in Kharid-et.")
  self.touchPylon = toFort(self.walkUpToPylon, "Walk up to the pylon.")
  self.anchorRoute = ConditionalStep:new(self, self.standByAnchor8, "Activate four shadow anchors.")
    :addStep(Logic.AND(self.inChapel, Logic.NOT(self.anchor4Lit)), self.standByAnchor4)
    :addStep(self.inChapel, self.leaveChapel)
    :addStep(Logic.NOT(self.anchor3Lit), self.standByAnchor3)
    :addStep(Logic.NOT(self.anchor4Lit), self.passBarrier)
    :addStep(Logic.NOT(self.anchor1Lit), self.standByAnchor1)
  self.activateAnchors = toFort(self.anchorRoute, "Activate four shadow anchors.")
  self.trindineWispRoute = ConditionalStep:new(self, self.inspectObservationForTrindine, "Gather 50 Trindine memories.")
    :addStep(Logic.NOT(self.trindineMemories), self.harvestTrindineWisps)
    :addRequirements({ self.trindineMemories, self.trindineWispSlots })
  self.gatherTrindineMemories = toFort(self.trindineWispRoute, "Gather 50 Trindine memories and inspect the observation.")
  self.finishTrindineMemory = toFort(self.inspectObservationAgain, "Inspect the observation to see Trindine's memory.")

  self.revisitGaal = ConditionalStep:new(self, self.enterCity, "Talk to Ga'al in TzHaar City.")
    :addStep(self.inTzhaarCity, self.talkToGaalAtPlaza)
    :addStep(Logic.AND(self.tokkulZo, self.elderKilnDone, Logic.NOT(self.nearTzhaar)), self.teleportToPlaza)
  self.revisitHall = toPool(self.talkToArchivistAgain, "Talk to the Archivist in the Hall of Memories."):addRecommended(
    self.memoryStrands,
    self.sixthAgeCircuit
  )
  self.revisitTower = ConditionalStep:new(self, self.walkIntoTower, "Walk into the Wizards' Tower entrance.")
    :addStep(self.upstairsInTower, self.leaveUpperFloors)
  self.meetArianeInHeart = toHeart("Talk to Ariane in the Elder Halls of the Heart.", self.enterHeart, self.talkToArianeAfterRevisits)
  self.pieceItTogether = ConditionalStep:new(self, self.meetArianeInHeart, "Piece it together.")
    :addStep(Logic.NOT(self.gaalRevisited), self.revisitGaal)
    :addStep(Logic.NOT(self.towerRevisited), self.revisitTower)
    :addStep(Logic.NOT(self.hallRevisited), self.revisitHall)
  self.meetAzzanadraAtEnd = toFort(self.talkToAzzanadraAtEnd, "Talk to Azzanadra at the war table.")
  self.meetTrindineAtEnd = toFort(self.talkToTrindineAtEnd, "Talk to Trindine at the war table.")
  self.meetArianeAtEnd = toFort(self.talkToArianeAtEnd, "Talk to Ariane to finish the quest.")
end

function AzzanadrasQuest:loadSteps()
  return {
    [0] = self.startQuest,
    [30] = self.finishCouncilTalk,
    [32] = self.finishCouncilTalk,
    [35] = self.meetAtWarTable,
    [40] = self.meetAtWarTable,
    [60] = self.meetAtWorldGate,
    [70] = self.finishGateTalk,
    [80] = self.crossFreneskae,
    [100] = self.enterElderHalls,
    [102] = self.enterElderHalls,
    [104] = self.inspectSpheres,
    [110] = self.getObservation,
    [120] = self.chargeObservation,
    [125] = self.showObservation,
    [126] = self.showObservation,
    [130] = self.showObservation,
    [132] = self.silenceVoices,
    [140] = self.faladorCrown,
    [150] = self.reportToAzzanadra,
    [160] = self.followTheLeads,
    [170] = self.returnToWarTable,
    [180] = self.returnToWarTable,
    [200] = self.meetAtTheHeart,
    [205] = self.goIntoTheHeart,
    [240] = self.observeEggs,
    [260] = self.talkAfterEggs,
    [270] = self.talkAfterEggs,
    [280] = self.returnToKharidEt,
    [285] = self.touchPylon,
    [286] = self.activateAnchors,
    [290] = self.gatherTrindineMemories,
    [300] = self.finishTrindineMemory,
    [310] = self.finishTrindineMemory,
    [320] = self.pieceItTogether,
    [330] = self.meetArianeInHeart,
    [340] = self.meetArianeInHeart,
    [350] = self.meetArianeInHeart,
    [360] = self.talkToArianeAtCastle,
    [370] = self.meetAzzanadraAtEnd,
    [380] = self.meetAzzanadraAtEnd,
    [390] = self.meetTrindineAtEnd,
    [400] = self.meetArianeAtEnd,
  }
end

function AzzanadrasQuest:getWatchedRequirements()
  return {
    self.hasMask,
    self.maskWorn,
    self.helmetOnStand,
    self.circuitUnlocked,
    self.missingPresumedDeathDone,
    self.elderKilnDone,
    self.talesDone,
    self.desertAmuletUnlocked,
    self.cheapFlights,
    self.charosWorn,
    self.archTutorialDone,
  }
end

function AzzanadrasQuest:getRequiredItems() return self.itemReqs end

function AzzanadrasQuest:getRecommendedItems() return self.itemRecs end

function AzzanadrasQuest:getSkillRequirements() return self.skillReqs end

function AzzanadrasQuest:getSections()
  return {
    Section:new("Looking for allies", { self.buySlayerGear, self.startQuest, self.finishCouncilTalk, self.meetAtWarTable }),
    Section:new("Freneskae", {
      self.meetAtWorldGate,
      self.crossFreneskae,
      self.enterElderHalls,
      self.inspectSpheres,
      self.getObservation,
      self.chargeObservation,
      self.showObservation,
      self.silenceVoices,
    }, nil, { self.mask, self.food, self.sixthAgeCircuit }),
    Section:new("Saradomin's crown", {
      self.leadsTheWay,
      self.askFrith,
      self.askSirOwen,
      self.reportToFrith,
      self.askSirAmik,
      self.askPadomenes,
      self.askSirVyvin,
      self.findRitual,
      self.openSafe,
      self.makeBell,
      self.summonSaradomin,
      self.convinceSaradomin,
      self.reportToAzzanadra,
    }, { self.anyBell }, { self.invitationBox }),
    Section:new(
      "Following the leads",
      { self.hallOfMemoriesLead, self.tzhaarLead, self.wizardsTowerLead, self.returnToWarTable },
      nil,
      { self.memoryStrands, self.sixthAgeCircuit, self.tokkulZo, self.wickedHood }
    ),
    Section:new(
      "The Heart of Gielinor",
      { self.meetAtTheHeart, self.goIntoTheHeart, self.observeEggs, self.talkAfterEggs },
      nil,
      { self.heartTeleportRow, self.carpetFares }
    ),
    Section:new("Trindine's plan", {
      self.returnToKharidEt,
      self.touchPylon,
      self.activateAnchors,
      self.gatherTrindineMemories,
      self.finishTrindineMemory,
      self.revisitGaal,
      self.revisitTower,
      self.revisitHall,
      self.meetArianeInHeart,
    }),
    Section:new("Finale", { self.talkToArianeAtCastle, self.meetAzzanadraAtEnd, self.meetTrindineAtEnd, self.meetArianeAtEnd }),
  }
end

function AzzanadrasQuest:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.ARCHAEOLOGY, 15000, true),
    Reward:experience(SkillType.DIVINATION, 25000, true),
    Reward:item("10,000 XP lamp (any skill)"),
    Reward:new("The knowledge to restore the Pontifex observation ring"),
    Reward:new("Elder troves from the Elder God Wars Dungeon"),
  }
end

return AzzanadrasQuest
