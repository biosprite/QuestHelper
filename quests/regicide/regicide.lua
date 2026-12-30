--[[To reset:
!setvar REGICIDE_BITS 0
!setvar REGICIDE_STILL_TOTAL 0
!setvar REGICIDE_STILL_SETTINGS 0
!setvar THAS_ACTIVE_TIRRANWN 0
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

If you can't be bothered to wait for the courier, you can also just skip straight to 
!setvar REGICIDE_QUEST 1

To meet the requirements:
!setvar ELENAQUEST 29
!setvar BIOHAZARD 16
!setvar UPASS 10

]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local Pass = require("quests/regicide/pass")
local Still = require("quests/regicide/still")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  kingLathas = { id = { id.NPC.KINGLATHAS, id.NPC.KINGLATHAS_APPEARANCE }, loc = wp(2578, 3299, 1) },
  idris = { id = id.NPC.REGICIDE_GOOD_ELF1, loc = wp(2311, 3217, 0) },
  morvran = { id = id.NPC.REGICIDE_EVIL_ELF2 },
  lordIorwerth = { id = { id.NPC.LORD_IORWERTH, id.NPC.LORD_IORWERTH_VIS }, loc = wp(2205, 3252, 0) },
  elfTracker = { id = id.NPC.REGICIDE_OLD_CAMP_TRACKER, loc = wp(2257, 3149, 0) },
  tyrasGuard = { id = id.NPC.REGICIDE_OLD_CAMP_GUARD, loc = wp(2227, 3146, 0) },
  campForestGuard = { id = id.NPC.REGICIDE_TYRAS_CAMP_GUARD, loc = wp(2188, 3171, 0) },
  sheep = { id = { id.NPC.MM16_MOM_SHEEPUNSHEERED, id.NPC.MM16_SHEEPUNSHEARED_FINALE, id.NPC.SHEEP }, loc = wp(3197, 3287, 0) },
  jatix = { id = id.NPC.OMGE_SKILL_MASTER_HERBLORE, loc = wp(2919, 3431, 0) },
  rabbit = { id = { id.NPC.REGICIDE_RABBIT, id.NPC.REGICIDE_BUNNY1, id.NPC.REGICIDE_BUNNY2 }, loc = wp(2265, 3141, 0) },
  catapultGuard = { id = id.NPC.REGICIDE_TYRAS_LAZY_GUARD, loc = wp(2180, 3182, 0) },
  arianwyn = { id = id.NPC.REGICIDE_GOOD_ELF3, loc = wp(2591, 3298, 0) },
}

local loc = {
  castleStairs = { id = id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_BOTTOM, loc = wp(2571, 3285, 0) },
  castleEntrance = { loc = wp(2590, 3297, 0) },
  wellOfVoyage = { id = id.Loc.REGICIDE_VOYAGE_TEMPLE_WELL1, loc = wp(2008, 4711, 1) },
  caveExit = { id = id.Loc.REGICIDE_VOYAGE_TEMPLE_EXIT, loc = wp(2310, 9622, 0) },
  caveMouth = { loc = wp(2312, 3217, 0) },
  pitRocks = { id = id.Loc.REGICIDE_TRAP_HAND_HOLDS },
  leavesByCave = { id = id.Loc.REGICIDE_PITFALL_MID, loc = wp(2267, 3203, 0) },
  sticks = { id = id.Loc.REGICIDE_TRAP_WOODSPRING, loc = wp(2235, 3181, 0) },
  lodestone = {
    id = { id.Loc.THAS_TIRRANWN_MULTI, id.Loc.THAS_TIRRANWN_INACTIVE, id.Loc.THAS_TIRRANWN_ACTIVE },
    loc = wp(2253, 3149, 0),
  },
  leavesByBears = { id = id.Loc.REGICIDE_PITFALL_MID, loc = wp(2209, 3203, 0) },
  log = { id = id.Loc.REGICIDE_LOGBALANCE1_START, loc = wp(2201, 3237, 0) },
  tracks = { id = id.Loc.REGICIDE_OLD_CAMP_FOOTPRINTS, loc = wp(2241, 3150, 0) },
  oldCampForest1 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2238, 3148, 0) },
  oldCampForest2 = { id = id.Loc.REGICIDE_CROSS_OVER2, loc = wp(2235, 3148, 0) },
  oldCampForest3 = { id = id.Loc.REGICIDE_CROSS_OVER1, loc = wp(2232, 3148, 0) },
  tripwire1 = { id = id.Loc.REGICIDE_TRAP_TRIPWIRE, loc = wp(2220, 3153, 0) },
  tripwire2 = { loc = wp(2215, 3154, 0) },
  northForest1 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2216, 3161, 0) },
  northForest2 = { id = id.Loc.REGICIDE_CROSS_OVER2, loc = wp(2216, 3164, 0) },
  northForest3 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2216, 3167, 0) },
  campForest1 = { id = id.Loc.REGICIDE_CROSS_OVER2_TYRAS_CAMP, loc = wp(2187, 3169, 0) },
  campForest2 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2187, 3166, 0) },
  campForest3 = { id = id.Loc.REGICIDE_CROSS_OVER1_TYRAS_CAMP, loc = wp(2187, 3163, 0) },
  barrel = { loc = wp(2190, 3144, 0) },
  tar = { id = id.Loc.REGICIDE_TAR_COLLECTION, loc = wp(2263, 3127, 0) },
  sulphur = { id = { id.Loc.REGICIDE_SULPHAR1, id.Loc.REGICIDE_SULPHAR2, id.Loc.REGICIDE_SULPHAR3 }, loc = wp(2261, 3130, 0) },
  pot = { loc = wp(2202, 3258, 0) },
  taverleyPot = { loc = wp(2893, 3422, 0) },
  limestoneRock1 = { id = id.Loc.MINING_ROCK_LIMESTONE_SMALL_01, loc = wp(2966, 3232, 0) },
  limestoneRock2 = { id = id.Loc.MINING_ROCK_LIMESTONE_SMALL_02, loc = wp(2971, 3230, 0) },
  limestoneRock3 = { loc = wp(2969, 3242, 0) },
  stile = { id = id.Loc.HUMAN_WOODEN_FENCE_STY_V1, loc = wp(3199, 3286, 0) },
  shears = { loc = wp(3203, 3291, 0) },
  spinningWheel = { id = id.Loc.SPINNINGWHEEL_UPDATE, loc = wp(3210, 3291, 0) },
  loom = { id = id.Loc.OMGE_SKILL_CRAFTING_LOOM, loc = wp(2885, 3497, 0) },
  furnace = {
    id = { id.Loc.OMGE_SKILL_SMITHING_BUILDING_END, id.Loc.OMGE_SKILL_SMITHING_BUILDING_END_MIRROR },
    loc = wp(2885, 3507, 0),
  },
  tree = { id = id.Loc.FFH_REGICIDE_LARGE_TREE_TRUNK, loc = wp(2178, 3191, 0) },
  fire = { id = id.Loc.BONFIRE_LOGS },
  catapult = {
    id = {
      id.Loc.REGICIDE_CATAPULT,
      id.Loc.REGICIDE_CATAPULT_NORMAL,
      id.Loc.REGICIDE_CATAPULT_ROTTEN,
      id.Loc.REGICIDE_CATAPULT_MAHOGANY,
    },
    loc = wp(2185, 3183, 0),
  },
}

local route = {
  caveToLeaves = {
    wp(2312, 3217, 0),
    wp(2296, 3207, 0),
    wp(2289, 3208, 0),
    wp(2285, 3212, 0),
    wp(2272, 3211, 0),
    wp(2269, 3208, 0),
    wp(2269, 3205, 0),
    wp(2267, 3205, 0),
  },
  leavesToSticks = { wp(2267, 3202, 0), wp(2263, 3193, 0), wp(2261, 3191, 0), wp(2248, 3185, 0), wp(2245, 3182, 0), wp(2236, 3181, 0) },
  sticksToLodestone = { wp(2234, 3181, 0), wp(2233, 3178, 0), wp(2233, 3172, 0), wp(2245, 3158, 0), wp(2253, 3150, 0) },
  lodestoneToLeaves = {
    wp(2253, 3150, 0),
    wp(2242, 3161, 0),
    wp(2233, 3173, 0),
    wp(2232, 3177, 0),
    wp(2221, 3183, 0),
    wp(2218, 3190, 0),
    wp(2212, 3196, 0),
    wp(2209, 3201, 0),
    wp(2209, 3202, 0),
  },
  leavesToLog = { wp(2209, 3205, 0), wp(2208, 3212, 0), wp(2207, 3213, 0), wp(2203, 3236, 0), wp(2202, 3237, 0) },
  logToIorwerth = { wp(2196, 3237, 0), wp(2198, 3242, 0), wp(2196, 3247, 0), wp(2197, 3251, 0), wp(2205, 3252, 0) },
  forestToCampForest = {
    wp(2216, 3170, 0),
    wp(2210, 3177, 0),
    wp(2202, 3178, 0),
    wp(2192, 3177, 0),
    wp(2192, 3176, 0),
    wp(2190, 3175, 0),
    wp(2188, 3171, 0),
  },
  campForestToBarrel = { wp(2187, 3162, 0), wp(2190, 3144, 0) },
  forestToGuard = { wp(2216, 3170, 0), wp(2210, 3177, 0), wp(2181, 3182, 0) },
  forestToCatapult = { wp(2216, 3170, 0), wp(2210, 3177, 0), wp(2187, 3185, 0) },
  forestToTree = { wp(2216, 3170, 0), wp(2210, 3177, 0), wp(2186, 3188, 0), wp(2181, 3192, 0) },
  lodestoneToTar = { wp(2253, 3150, 0), wp(2252, 3143, 0), wp(2262, 3131, 0), wp(2263, 3128, 0) },
}

local antipoisons = {}
--all antipoison potions share a param, so no id list
---@class RegicideAntipoison: Requirement
local RegicideAntipoison = setmetatable({}, { __index = Requirement })
RegicideAntipoison.__index = RegicideAntipoison

function RegicideAntipoison:_check()
  local backpack = Inventory.Find(config.Inv.INV) --[[@as Inv?]]
  for _, slot in ipairs(backpack and backpack:GetSlots() or {}) do
    local objId = slot.obj and slot.obj.id or -1
    if objId >= 0 then
      if antipoisons[objId] == nil then
        local item = config.Obj.FromID(objId)
        local doses = item:HasParam(config.Param.POTION_STRUCT) and item:GetParamValue(config.Param.POTION_STRUCT)
        local info = doses and doses:HasParam(config.Param.POTION_INFO) and doses:GetParamValue(config.Param.POTION_INFO)
        antipoisons[objId] = info and info:GetParamValue(config.Param.POTION_INFO_ANTI_POISON) == 1 or false
      end
      if antipoisons[objId] then return true end
    end
  end
  return false
end

function RegicideAntipoison:indeterminate() return false end

---@class Regicide: QuestHelper
local Regicide = QuestHelper:new("Regicide", "REGICIDE")

function Regicide:setupZones()
  self.castleUpstairs = Zone:new(wp(2568, 3283, 1), wp(2591, 3310, 1))
  self.castleEntrance = Zone:new(wp(2589, 3296, 0), wp(2590, 3297, 0))
  self.voyageTemple = Zone:new(wp(1998, 4699, 1), wp(2018, 4722, 1))
  self.voyageCave = Zone:new(wp(2309, 9610, 0), wp(2354, 9637, 0))
  self.pits = Zone:new(wp(2311, 9640, 0), wp(2359, 9661, 0))
  self.isafdar = Zone:new(wp(2144, 3072, 0), wp(2335, 3263, 0))
  self.caveMouth = {
    Zone:new(wp(2272, 3206, 0), wp(2317, 3223, 0)),
    Zone:new(wp(2268, 3204, 0), wp(2271, 3214, 0)),
    Zone:new(wp(2309, 3224, 0), wp(2313, 3228, 0)),
    Zone:new(wp(2264, 3204, 0), wp(2267, 3206, 0)),
  }
  self.afterLeaves = {
    Zone:new(wp(2236, 3181, 0), wp(2263, 3224, 0)),
    Zone:new(wp(2231, 3205, 0), wp(2247, 3251, 0)),
    Zone:new(wp(2247, 3253, 0), wp(2276, 3263, 0)),
    Zone:new(wp(2243, 3173, 0), wp(2271, 3203, 0)),
    Zone:new(wp(2228, 3222, 0), wp(2256, 3234, 0)),
    Zone:new(wp(2247, 3246, 0), wp(2259, 3252, 0)),
    Zone:new(wp(2228, 3235, 0), wp(2230, 3241, 0)),
    Zone:new(wp(2264, 3209, 0), wp(2267, 3216, 0)),
  }
  self.lodestoneArea = {
    Zone:new(wp(2239, 3121, 0), wp(2274, 3171, 0)),
    Zone:new(wp(2207, 3180, 0), wp(2233, 3197, 0)),
    Zone:new(wp(2229, 3153, 0), wp(2238, 3180, 0)),
    Zone:new(wp(2274, 3115, 0), wp(2283, 3128, 0)),
    Zone:new(wp(2249, 3114, 0), wp(2258, 3120, 0)),
    Zone:new(wp(2203, 3191, 0), wp(2212, 3202, 0)),
    Zone:new(wp(2225, 3175, 0), wp(2235, 3184, 0)),
    Zone:new(wp(2236, 3136, 0), wp(2238, 3145, 0)),
  }
  self.bearArea = {
    Zone:new(wp(2186, 3208, 0), wp(2227, 3232, 0)),
    Zone:new(wp(2214, 3233, 0), wp(2222, 3244, 0)),
    Zone:new(wp(2202, 3203, 0), wp(2210, 3237, 0)),
    Zone:new(wp(2181, 3210, 0), wp(2229, 3215, 0)),
  }
  self.elfCamp = {
    Zone:new(wp(2182, 3239, 0), wp(2213, 3258, 0)),
    Zone:new(wp(2214, 3245, 0), wp(2230, 3254, 0)),
    Zone:new(wp(2178, 3259, 0), wp(2188, 3263, 0)),
    Zone:new(wp(2187, 3233, 0), wp(2197, 3238, 0)),
    Zone:new(wp(2198, 3237, 0), wp(2201, 3237, 0)),
  }
  self.ambushArea = {
    Zone:new(wp(2212, 3119, 0), wp(2232, 3152, 0)),
    Zone:new(wp(2205, 3116, 0), wp(2217, 3130, 0)),
    Zone:new(wp(2233, 3125, 0), wp(2238, 3131, 0)),
    Zone:new(wp(2225, 3153, 0), wp(2228, 3159, 0)),
  }
  self.pastTripwire = {
    Zone:new(wp(2212, 3154, 0), wp(2221, 3160, 0)),
    Zone:new(wp(2217, 3153, 0), wp(2221, 3153, 0)),
  }
  self.catapultArea = {
    Zone:new(wp(2162, 3170, 0), wp(2202, 3197, 0)),
    Zone:new(wp(2145, 3136, 0), wp(2169, 3256, 0)),
    Zone:new(wp(2203, 3169, 0), wp(2224, 3179, 0)),
    Zone:new(wp(2170, 3142, 0), wp(2174, 3212, 0)),
    Zone:new(wp(2170, 3241, 0), wp(2172, 3256, 0)),
    Zone:new(wp(2203, 3180, 0), wp(2206, 3185, 0)),
    Zone:new(wp(2225, 3166, 0), wp(2227, 3170, 0)),
    Zone:new(wp(2175, 3156, 0), wp(2177, 3165, 0)),
  }
  self.tyrasCamp = {
    Zone:new(wp(2178, 3125, 0), wp(2200, 3164, 0)),
    Zone:new(wp(2175, 3123, 0), wp(2178, 3155, 0)),
  }
  self.oldCampForest1Gap = Zone:new(wp(2236, 3148, 0), wp(2238, 3150, 0))
  self.oldCampForest2Gap = Zone:new(wp(2233, 3148, 0), wp(2235, 3150, 0))
  self.northForest1Gap = Zone:new(wp(2216, 3161, 0), wp(2218, 3163, 0))
  self.northForest2Gap = Zone:new(wp(2216, 3164, 0), wp(2218, 3168, 0))
  self.campForest1Gap = Zone:new(wp(2187, 3167, 0), wp(2189, 3169, 0))
  self.campForest2Gap = Zone:new(wp(2187, 3165, 0), wp(2189, 3166, 0))
  self.sheepPen = {
    Zone:new(wp(3187, 3287, 0), wp(3202, 3296, 0)),
    Zone:new(wp(3184, 3290, 0), wp(3186, 3295, 0)),
  }
end

function Regicide:setupRequirements()
  self.inCastleUpstairs = ZoneRequirement:new(self.castleUpstairs)
  self.inVoyageTemple = ZoneRequirement:new(self.voyageTemple)
  self.inVoyageCave = ZoneRequirement:new(self.voyageCave)
  self.inPit = ZoneRequirement:new(self.pits)
  self.inIsafdar = ZoneRequirement:new(self.isafdar)
  self.inCaveMouth = ZoneRequirement:new(self.caveMouth)
  self.inAfterLeaves = ZoneRequirement:new(self.afterLeaves)
  self.inLodestoneArea = ZoneRequirement:new(self.lodestoneArea)
  self.inBearArea = ZoneRequirement:new(self.bearArea)
  self.inElfCamp = ZoneRequirement:new(self.elfCamp)
  self.inAmbushArea = ZoneRequirement:new(self.ambushArea)
  self.inPastTripwire = ZoneRequirement:new(self.pastTripwire)
  self.inCatapultArea = ZoneRequirement:new(self.catapultArea)
  self.inTyrasCamp = ZoneRequirement:new(self.tyrasCamp)
  self.inOldCampForest1 = ZoneRequirement:new(self.oldCampForest1Gap)
  self.inOldCampForest2 = ZoneRequirement:new(self.oldCampForest2Gap)
  self.inNorthForest1 = ZoneRequirement:new(self.northForest1Gap)
  self.inNorthForest2 = ZoneRequirement:new(self.northForest2Gap)
  self.inCampForest1 = ZoneRequirement:new(self.campForest1Gap)
  self.inCampForest2 = ZoneRequirement:new(self.campForest2Gap)
  self.inSheepPen = ZoneRequirement:new(self.sheepPen)

  self.lodestoneActive = VarRequirement:new("THAS_ACTIVE_TIRRANWN", 1)
  self.guardHasRabbit = VarRequirement:new("REGICIDE_BITS", 1 << 3, "&")
  self.tarInStill = VarRequirement:new("REGICIDE_BITS", 1 << 4, "&")
  self.idrisIsHere = NpcRequirement:new("Idris or Morvran is here", { npc.idris.id, npc.morvran.id }, self.caveMouth[1])
  self.tyrasGuardIsHere = NpcRequirement:new("Tyras guard is here", npc.tyrasGuard.id, self.ambushArea[1])
  self.ranFromAmbush = Logic.AND(VarRequirement:new("REGICIDE_BITS", 1 << 2, "&"), Logic.NOT(self.tyrasGuardIsHere))
  self.arianwynIsHere = NpcRequirement:new("Arianwyn is here", npc.arianwyn.id, Zone:new(wp(2580, 3287, 0), wp(2600, 3307, 0)))
  self.fireIsLit = LocRequirement:new("Fire", loc.fire.id):addRange(15)
  self.rabbitOnGround = GroundItemRequirement:new(id.Obj.RAW_RABBIT)
  self.logsOnGround = GroundItemRequirement:new(id.Obj.LOGS)

  self.agility56 = SkillRequirement:new(SkillType.AGILITY, 56, true, "56 Agility")

  local pass = Pass.addRequirements(self)
  self.tinderbox = pass.tinderbox
  self.oneFreeSlot = pass.oneFreeSlot
  self.shopOpen = pass.shopOpen

  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food")
  self.antipoison = RegicideAntipoison:new("Antipoison"):setDisplayItemId(id.Obj._4DOSEANTIPOISON):setNote("For the tripwire in Isafdar")

  self.pendant = ItemRequirement:new("Crystal pendant", id.Obj.REGICIDE_CRYSTAL_PENDANT)
  self.iorwerthsMessage = ItemRequirement:new("Iorwerth's message", id.Obj.REGICIDE_IORWERTH_MESSAGE)

  self.barrel = ItemRequirement:new("Barrel", id.Obj.REGICIDE_BARREL_EMPTY)
  self.twoBarrels = ItemRequirement:new("Barrel", { id.Obj.REGICIDE_BARREL_EMPTY, id.Obj.REGICIDE_BARREL_TAR }, 2)
    :setNote("In case you plan to do Mourning's End Part I")
  self.barrelToFill = ItemRequirement:new("Barrel", id.Obj.REGICIDE_BARREL_EMPTY):setHighlightInInventory()
  self.barrelOfTar = ItemRequirement:new("Barrel of coal-tar", id.Obj.REGICIDE_BARREL_TAR):setHighlightInInventory()
  self.spareTar = ItemRequirement:new("Barrel of coal-tar", id.Obj.REGICIDE_BARREL_TAR, 2)
    :hideConditioned(Logic.NOT(self.barrelOfTar))
    :setNote("In case you plan to do Mourning's End Part I")
  self.naphtha = ItemRequirement:new("Barrel of naphtha", { id.Obj.REGICIDE_BARREL_NAPHTHA, id.Obj.REGICIDE_BARREL_NAPHTHA_QUICKLIME_MIX })
    :setHighlightInInventory()
  self.naphthaMix = ItemRequirement:new("Naphtha mix", id.Obj.REGICIDE_BARREL_NAPHTHA_SULPHAR_MIX):setHighlightInInventory()
  self.unfusedBomb = ItemRequirement:new("Barrel bomb", id.Obj.REGICIDE_BARREL_LID):setHighlightInInventory()
  self.barrelBomb = ItemRequirement:new("Barrel bomb", id.Obj.REGICIDE_BARREL_LID_FUSED):setHighlightInInventory()
  self.naphthaMade = ItemRequirement:new("Barrel of naphtha", {
    id.Obj.REGICIDE_BARREL_NAPHTHA,
    id.Obj.REGICIDE_BARREL_NAPHTHA_SULPHAR_MIX,
    id.Obj.REGICIDE_BARREL_NAPHTHA_QUICKLIME_MIX,
    id.Obj.REGICIDE_BARREL_LID,
    id.Obj.REGICIDE_BARREL_LID_FUSED,
  })
  self.spareNaphtha = self.naphthaMade
    :quantity(2)
    :hideConditioned(Logic.NOT(self.naphthaMade))
    :setNote("For Mourning's End Part I, use another barrel on the still")
  self.sulphur = ItemRequirement:new("Sulphur", id.Obj.REGICIDE_SULPHAR):setHighlightInInventory()
  self.groundSulphur = ItemRequirement:new("Ground sulphur", id.Obj.REGICIDE_SULPHAR_DUST):setHighlightInInventory()
  self.sulphurMixedIn = ItemRequirement:new("Sulphur mixed in", { id.Obj.REGICIDE_BARREL_NAPHTHA_SULPHAR_MIX, id.Obj.REGICIDE_BARREL_LID })
  self.limestone = ItemRequirement:new("Limestone", id.Obj.LIMESTONE)
  self.quicklime = ItemRequirement:new("Quicklime", id.Obj.REGICIDE_QUICKLIME):setHighlightInInventory()
  self.potOfQuicklime = ItemRequirement:new("Pot of quicklime", id.Obj.REGICIDE_QUICKLIME_DUST):setHighlightInInventory()
  self.quicklimeMixedIn =
    ItemRequirement:new("Quicklime mixed in", { id.Obj.REGICIDE_BARREL_NAPHTHA_QUICKLIME_MIX, id.Obj.REGICIDE_BARREL_LID })
  self.emptyPot = ItemRequirement:new("Empty pot", id.Obj.POT_EMPTY)
  self.pestle = ItemRequirement:new("Pestle and mortar", id.Obj.PESTLE_AND_MORTAR):includeToolBelt("TOOLBELT_PESTLE_MORTAR"):costs(4)
  self.coal = ItemRequirement:new("Coal", id.Obj.COAL, 8)
  self.extraCoal = ItemRequirement:new("Coal", id.Obj.COAL, 16):setNote("In case you plan to do Mourning's End Part I")
  self.pickaxe =
    ItemRequirement:category("Pickaxe", id.Category.WEAPON_PICK):includeToolBelt("TOOLBELT_PICKAXE"):setNote("To collect limestone")
  self.hatchet =
    ItemRequirement:category("Hatchet", id.Category.WEAPON_AXE):includeToolBelt("TOOLBELT_HATCHET"):setNote("To cook the rabbit")
  self.shears = ItemRequirement:new("Shears", id.Obj.SHEARS):includeToolBelt("TOOLBELT_SHEARS")
  self.woolForCloth = ItemRequirement:new("Wool", { id.Obj.WOOL, id.Obj.BALL_OF_WOOL }, 2)
  self.ballsOfWool = ItemRequirement:new("Ball of wool", id.Obj.BALL_OF_WOOL, 2)
  self.cloth = ItemRequirement:new("Strip of cloth", id.Obj.REGICIDE_CLOTH):setHighlightInInventory():setRightClick()
  self.rawRabbit = ItemRequirement:new("Raw rabbit", id.Obj.RAW_RABBIT):setHighlightInInventory()
  self.cookedRabbit = ItemRequirement:new("Cooked rabbit", id.Obj.COOKED_RABBIT):setHighlightInInventory():setRightClick()
  self.logs = ItemRequirement:new("Logs", id.Obj.LOGS):setHighlightInInventory():setRightClick()

  self.haveBarrel = ItemRequirement:new("Barrel", {
    id.Obj.REGICIDE_BARREL_EMPTY,
    id.Obj.REGICIDE_BARREL_TAR,
    id.Obj.REGICIDE_BARREL_NAPHTHA,
    id.Obj.REGICIDE_BARREL_NAPHTHA_SULPHAR_MIX,
    id.Obj.REGICIDE_BARREL_NAPHTHA_QUICKLIME_MIX,
    id.Obj.REGICIDE_BARREL_LID,
    id.Obj.REGICIDE_BARREL_LID_FUSED,
  })
  self.book = ItemRequirement:new("The Big Book of Bangs", id.Obj.REGICIDE_ALCHEMY)
  self.haveSulphur = ItemRequirement:new("Sulphur", { id.Obj.REGICIDE_SULPHAR, id.Obj.REGICIDE_SULPHAR_DUST })
  self.havePot = ItemRequirement:new("Empty pot", { id.Obj.POT_EMPTY, id.Obj.REGICIDE_QUICKLIME_DUST })
  self.gatherSlots = FreeSlotsRequirement:new({ self.haveBarrel, self.haveSulphur, self.havePot, self.book })
  self.potSlots = FreeSlotsRequirement:new({ self.havePot, self.book })
  self.woolSlots = FreeSlotsRequirement:new({ self.woolForCloth })
  self.pestleCost = CostRequirement:new({ self.pestle })

  self.needsTar = Logic.NOR(self.barrelOfTar, self.tarInStill, self.naphthaMade)
  self.needsBarrel = Logic.AND(self.needsTar, Logic.NOT(self.barrel))
  self.needsSulphur = Logic.NOR(self.haveSulphur, self.sulphurMixedIn)
  self.needsLimestone = Logic.NOR(self.limestone, self.quicklime, self.potOfQuicklime, self.quicklimeMixedIn)
  self.needsPotOfQuicklime = Logic.NOR(self.potOfQuicklime, self.quicklimeMixedIn)
  self.needsPot = Logic.AND(self.needsPotOfQuicklime, Logic.NOT(self.emptyPot))
  self.needsPestle =
    Logic.AND(Logic.NOT(self.pestle), Logic.OR(self.needsPotOfQuicklime, Logic.NOR(self.groundSulphur, self.sulphurMixedIn)))
  self.needsWool = Logic.NOR(self.cloth, self.ballsOfWool)

  self.passItems = pass.required
  self.passToBring = pass.toBring
  self.passExtras = pass.extras
  self.agilityPotions = pass.agilityPotions
  self.itemReqs = {
    self.coal,
    self.limestone:copy():setObtainableDuringQuest(),
    self.pestle:copy():setObtainableDuringQuest(),
    self.emptyPot:copy():setObtainableDuringQuest(),
    self.cloth:copy():setObtainableDuringQuest(),
    self.cookedRabbit:copy():setObtainableDuringQuest(),
    table.unpack(self.passItems),
  }
  self.itemRecs = {
    self.pickaxe,
    self.hatchet,
    self.extraCoal,
    self.antipoison,
    self.combatGear,
    self.food,
    self.agilityPotions,
    table.unpack(self.passExtras),
  }
end

function Regicide:setupSteps()
  self.climbCastleStairs = LocStep:new(self, "Climb the stairs in Ardougne Castle.", loc.castleStairs.id, loc.castleStairs.loc)
    :addCoords({ loc.castleStairs.loc })
    :addTele()
  self.teleportToTirannwn = DetailedStep:new(self, "Teleport to the Tirannwn lodestone."):addTele(Lodestones.Tirannwn)

  self.climbDownWellOfVoyage = LocStep:new(self, "Climb down the Well of Voyage.", loc.wellOfVoyage.id, loc.wellOfVoyage.loc)
    :addCoords({ loc.wellOfVoyage.loc })
  self.leaveVoyageCave = LocStep:new(self, "Head west and leave the cave.", loc.caveExit.id, loc.caveExit.loc)
    :addCoords({ loc.caveExit.loc })
  self.climbOutOfPit = LocStep:new(self, "Climb the protruding rocks to get out of the pit.", loc.pitRocks.id)
    :allowMultipleHighlights(false)
  self.jumpLeavesByCave = LocStep:new(self, "Follow the path west and jump over the leaves.", loc.leavesByCave.id, loc.leavesByCave.loc)
    :addCoords({ loc.leavesByCave.loc })
    :addRecommended(self.food)
    :addRoute(route.caveToLeaves, true)
  self.passSticks = LocStep:new(
    self,
    "Head south-west and pass the sticks.<br><br>Click the sticks themselves, and try again if you fail.",
    loc.sticks.id,
    loc.sticks.loc
  )
    :addCoords({ loc.sticks.loc })
    :addRoute(route.leavesToSticks, true)
  self.activateLodestone = LocStep:new(self, "Activate the Tirannwn lodestone.", loc.lodestone.id, loc.lodestone.loc)
    :addRoute(route.sticksToLodestone, true)
  self.jumpLeavesByBears = LocStep:new(self, "Head north-west and jump over the leaves.", loc.leavesByBears.id, loc.leavesByBears.loc)
    :addCoords({ loc.leavesByBears.loc })
    :addDialogStep("Bye.")
    :addRoute(route.lodestoneToLeaves, true)
  self.crossLog = LocStep:new(self, "Head north past the bears and cross the log into the Elf Camp.", loc.log.id, loc.log.loc)
    :addCoords({ loc.log.loc })
    :addRoute(route.leavesToLog, true)

  self.enterOldCampForest1 =
    LocStep:new(self, "Enter the dense forest west of the lodestone.", loc.oldCampForest1.id, loc.oldCampForest1.loc, self.agility56)
      :addCoords({ loc.oldCampForest1.loc })
      :addDialogStep("Bye.")
  self.enterOldCampForest2 =
    LocStep:new(self, "Keep going west through the dense forest.", loc.oldCampForest2.id, loc.oldCampForest2.loc, self.agility56)
      :addCoords({ loc.oldCampForest2.loc })
  self.enterOldCampForest3 =
    LocStep:new(self, "Keep going west through the dense forest.", loc.oldCampForest3.id, loc.oldCampForest3.loc, self.agility56)
      :addCoords({ loc.oldCampForest3.loc })
  self.stepOverTripwire = LocStep:new(self, "Head north-west and step over the tripwire.", loc.tripwire1.id, loc.tripwire1.loc)
    :addCoords({ loc.tripwire1.loc, loc.tripwire2.loc })
    :addRecommended(self.antipoison)
  self.enterNorthForest1 = LocStep
    :new(self, "Enter the dense forest to the north.", loc.northForest1.id, loc.northForest1.loc, self.agility56)
    :addCoords({ loc.northForest1.loc })
  self.enterNorthForest2 =
    LocStep:new(self, "Keep going north through the dense forest.", loc.northForest2.id, loc.northForest2.loc, self.agility56)
      :addCoords({ loc.northForest2.loc })
  self.enterNorthForest3 =
    LocStep:new(self, "Keep going north through the dense forest.", loc.northForest3.id, loc.northForest3.loc, self.agility56)
      :addCoords({ loc.northForest3.loc })
  self.enterCampForest1 =
    LocStep:new(self, "Head west, then enter the dense forest to the south.", loc.campForest1.id, loc.campForest1.loc, self.agility56)
      :addCoords({ loc.campForest1.loc })
      :addRoute(route.forestToCampForest, true)
  self.enterCampForest2 = LocStep
    :new(self, "Keep going south through the dense forest.", loc.campForest2.id, loc.campForest2.loc, self.agility56)
    :addCoords({ loc.campForest2.loc })
  self.enterCampForest3 = LocStep
    :new(self, "Keep going south through the dense forest.", loc.campForest3.id, loc.campForest3.loc, self.agility56)
    :addCoords({ loc.campForest3.loc })

  local toKingLathas = ConditionalStep:gated(self, Logic.NOT(self.inCastleUpstairs), self.climbCastleStairs)
  local toLodestoneArea = ConditionalStep:gated(self, Logic.NOT(self.inLodestoneArea), self.teleportToTirannwn)

  local function toElfCamp(step, text)
    return ConditionalStep:new(self, self.teleportToTirannwn, text)
      :addStep(self.inElfCamp, step)
      :addStep(self.inBearArea, self.crossLog)
      :addStep(self.inPit, self.climbOutOfPit)
      :addStep(self.inLodestoneArea, self.jumpLeavesByBears)
  end

  local function toTyras(step, there, text)
    return ConditionalStep:new(self, self.teleportToTirannwn, text)
      :addStep(there, step)
      :addStep(self.inLodestoneArea, self.enterOldCampForest1)
      :addStep(self.inOldCampForest1, self.enterOldCampForest2)
      :addStep(self.inOldCampForest2, self.enterOldCampForest3)
      :addStep(self.inAmbushArea, self.stepOverTripwire)
      :addStep(self.inPastTripwire, self.enterNorthForest1)
      :addStep(self.inNorthForest1, self.enterNorthForest2)
      :addStep(self.inNorthForest2, self.enterNorthForest3)
      :addStep(self.inCatapultArea, self.enterCampForest1)
      :addStep(self.inCampForest1, self.enterCampForest2)
      :addStep(self.inCampForest2, self.enterCampForest3)
  end

  self.waitForMessenger = DetailedStep:new(
    self,
    "Keep playing until the King's messenger brings you a message.<br><br>This can take up to 30 minutes after Underground Pass."
  )
  self.askLathas = NpcStep:new(self, "Talk to King Lathas.", npc.kingLathas.id, npc.kingLathas.loc)
  self.visitLathas = toKingLathas(self.askLathas, "Talk to King Lathas in Ardougne Castle.")

  local pass = Pass.addSteps(self, self.inCastleUpstairs)
  self.suppliesRow = pass.suppliesRow
  self.passRow = pass.passRow
  self.travelToIsafdar = ConditionalStep:new(self, pass.step)
    :addStep(self.inVoyageTemple, self.climbDownWellOfVoyage)
    :addStep(self.inVoyageCave, self.leaveVoyageCave)
  self.waitForIdris =
    DetailedStep:new(self, "Wait for Idris by the cave.<br><br>If he doesn't come, log out and back in.", loc.caveMouth.loc):hideArrow()
  self.talkToIdris = NpcStep:new(self, "Talk to the elven greeting party.", { npc.idris.id, npc.morvran.id }, npc.idris.loc)
  self.idrisRow = DetailedStep:new(self, "Talk to the elven greeting party outside the cave.")
    :addSubSteps(self.waitForIdris, self.talkToIdris)
  self.meetIdris = ConditionalStep:new(self, self.travelToIsafdar)
    :addStep(self.idrisIsHere, self.talkToIdris)
    :addStep(self.inPit, self.climbOutOfPit)
    :addStep(self.inIsafdar, self.waitForIdris)

  self.meetIorwerth = NpcStep:new(self, "Talk to Lord Iorwerth.", npc.lordIorwerth.id, npc.lordIorwerth.loc)
    :addRoute(route.logToIorwerth, true)
  self.reachIorwerth = toElfCamp(self.meetIorwerth, "Talk to Lord Iorwerth in the Elf Camp.")
  self.walkToLodestone = ConditionalStep:new(self, self.activateLodestone, "Activate the Tirannwn lodestone.")
    :addStep(self.inPit, self.climbOutOfPit)
    :addStep(self.inCaveMouth, self.jumpLeavesByCave)
    :addStep(self.inAfterLeaves, self.passSticks)
  self.findIorwerth = ConditionalStep:new(self, self.travelToIsafdar)
    :addStep(Logic.OR(self.lodestoneActive, self.inBearArea, self.inElfCamp), self.reachIorwerth)
    :addStep(Logic.OR(self.inIsafdar, self.inPit), self.walkToLodestone)

  self.askTracker = NpcStep:new(self, "Talk to the Elf Tracker.", npc.elfTracker.id, npc.elfTracker.loc)
  self.meetTracker = toLodestoneArea(self.askTracker, "Talk to the Elf Tracker by the Tirannwn lodestone.")
  self.takePendant = NpcStep:new(self, "Talk to Lord Iorwerth for a crystal pendant.", npc.lordIorwerth.id, npc.lordIorwerth.loc)
    :addRoute(route.logToIorwerth, true)
  self.getPendant = toElfCamp(self.takePendant, "Get a crystal pendant from Lord Iorwerth."):addRequirements(self.oneFreeSlot)
  self.givePendant = NpcStep:new(self, "Talk to the Elf Tracker.", npc.elfTracker.id, npc.elfTracker.loc, self.pendant)
  self.showPendant = toLodestoneArea(self.givePendant, "Show the pendant to the Elf Tracker.")
  self.proveYourself = ConditionalStep:new(self, self.getPendant):addStep(self.pendant, self.showPendant)
  self.clickTracks = LocStep:new(self, "Follow either set of tracks west of the lodestone.", loc.tracks.id, loc.tracks.loc)
    :allowMultipleHighlights()
    :addDialogStep("Bye.")
  self.followTracks = toLodestoneArea(self.clickTracks, "Follow the tracks west of the lodestone.")
  self.tellTracker = NpcStep:new(self, "Talk to the Elf Tracker.", npc.elfTracker.id, npc.elfTracker.loc)
  self.reportTracks = toLodestoneArea(self.tellTracker, "Talk to the Elf Tracker again.")

  self.waitForGuard = DetailedStep:new(self, "Wait for the Tyras guard to appear.", npc.tyrasGuard.loc)
  self.killGuard = NpcStep:new(self, "Kill the Tyras guard.", npc.tyrasGuard.id, npc.tyrasGuard.loc)
    :addRecommended(self.combatGear, self.food)
  self.fightGuard = ConditionalStep:new(self, self.waitForGuard):addStep(self.tyrasGuardIsHere, self.killGuard)
  self.killForestGuard =
    NpcStep:new(self, "Head west and kill the Tyras guard by the dense forest.", npc.campForestGuard.id, npc.campForestGuard.loc)
      :addRecommended(self.combatGear, self.food)
      :addRoute(route.forestToCampForest, true)
  self.meetAmbush = toTyras(self.fightGuard, self.inAmbushArea)
  self.findEscapedGuard = toTyras(self.killForestGuard, self.inCatapultArea)
  self.passAmbush = ConditionalStep:new(self, self.meetAmbush, "Go through the dense forest and kill the Tyras guard.")
    :addStep(self.ranFromAmbush, self.findEscapedGuard)
  self.findCamp = toTyras(self.enterCampForest1, self.inCatapultArea, "Make your way to Tyras Camp.")

  self.pickUpBarrel = ObjStep:new(self, "Take a barrel.", id.Obj.REGICIDE_BARREL_EMPTY, loc.barrel.loc, self.gatherSlots)
    :addRoute(route.campForestToBarrel, true)
  self.takeBarrel = toTyras(self.pickUpBarrel, self.inTyrasCamp, "Take a barrel in Tyras Camp.")
  self.useBarrelOnTar = LocStep
    :new(self, "Use the barrel on the tar in the swamp to the south.", loc.tar.id, loc.tar.loc, self.barrelToFill)
    :addIcon(id.Obj.REGICIDE_BARREL_EMPTY)
    :addRoute(route.lodestoneToTar, true)
  self.fillBarrel = toLodestoneArea(self.useBarrelOnTar, "Fill the barrel with coal-tar south of the lodestone.")
  self.pickUpSulphur = LocStep:new(self, "Take some sulphur by the swamp.", loc.sulphur.id, loc.sulphur.loc, self.gatherSlots)
    :allowMultipleHighlights()
  self.takeSulphur = toLodestoneArea(self.pickUpSulphur, "Take some sulphur by the swamp.")
  self.grindSulphur = DetailedStep:new(self, "Grind the sulphur.", nil, self.sulphur, self.pestle):makes(id.Obj.REGICIDE_SULPHAR_DUST)
  self.prepareSulphur = ConditionalStep:new(self, self.takeSulphur, "Take some sulphur by the swamp and grind it.")
    :addStep(self.sulphur, self.grindSulphur)
  self.takePot = ObjStep:new(self, "Take the empty pot in the north of the Elf Camp.", id.Obj.POT_EMPTY, loc.pot.loc, self.potSlots)
  self.takeBook = NpcStep:new(self, "Talk to Lord Iorwerth.", npc.lordIorwerth.id, npc.lordIorwerth.loc):addRoute(route.logToIorwerth, true)
  self.reportCamp = toElfCamp(self.takeBook, "Tell Lord Iorwerth about Tyras Camp."):addRequirements(self.oneFreeSlot)
  self.gatherAndReport = ConditionalStep:new(self, self.reportCamp)
    :addRecommended(self.twoBarrels, self.spareTar)
    :addStep(self.needsBarrel, self.takeBarrel)
    :addStep(self.needsTar, self.fillBarrel)
    :addStep(Logic.OR(self.needsSulphur, Logic.AND(self.sulphur, Logic.NOT(self.groundSulphur), self.pestle)), self.prepareSulphur)
    :addStep(Logic.AND(self.inElfCamp, self.needsPot), self.takePot)

  self.mineLimestone = LocStep:new(
    self,
    "Mine some limestone in the Rimmington mine.",
    { loc.limestoneRock1.id, loc.limestoneRock2.id },
    loc.limestoneRock1.loc,
    self.pickaxe,
    self.oneFreeSlot
  )
    :addCoords({ loc.limestoneRock1.loc, loc.limestoneRock2.loc, loc.limestoneRock3.loc })
    :addRecommended(self.extraCoal)
    :addTele()
  self.distilTar = Still.setup(self, self.tarInStill, self.barrelOfTar, self.barrel, self.coal).step

  self.enterPen = LocStep:new(self, "Climb over the stile into the sheep pen north of Lumbridge.", loc.stile.id, loc.stile.loc)
    :addCoords({ loc.stile.loc })
    :addTele()
  self.leavePen = LocStep:new(self, "Climb back over the stile.", loc.stile.id, loc.stile.loc):addCoords({ loc.stile.loc })
  self.takeShears = ObjStep:new(
    self,
    "Take the shears in the farmhouse north of Lumbridge.<br><br>You can add them to your tool belt.",
    id.Obj.SHEARS,
    loc.shears.loc,
    self.oneFreeSlot
  ):addTele()
  self.shearSheep = NpcStep:new(self, "Shear sheep until you have 2 wool.", npc.sheep.id, npc.sheep.loc, self.shears, self.woolSlots)
  self.spinWool = LocStep:new(self, "Spin the wool into 2 balls of wool.", loc.spinningWheel.id, loc.spinningWheel.loc, self.woolForCloth)
    :addCoords({ loc.spinningWheel.loc })
    :makes(id.Obj.BALL_OF_WOOL)
    :makeAmount(2)
  self.getWool = ConditionalStep:new(self, self.takeShears, "Get 2 balls of wool at the farm north of Lumbridge.")
    :addStep(Logic.AND(self.woolForCloth, self.inSheepPen), self.leavePen)
    :addStep(self.woolForCloth, self.spinWool)
    :addStep(Logic.AND(self.inSheepPen, self.shears), self.shearSheep)
    :addStep(self.inSheepPen, self.leavePen)
    :addStep(self.shears, self.enterPen)
  self.tradeJatix = NpcStep:new(
    self,
    "Trade Jatix for a pestle and mortar, in Taverley.<br><br>You can add it to your tool belt.",
    npc.jatix.id,
    npc.jatix.loc,
    self.pestleCost,
    self.oneFreeSlot
  )
    :setRightClick()
    :addTele()
  self.buyPestle =
    ShopStep:new(self, "Buy a pestle and mortar.", id.Obj.PESTLE_AND_MORTAR, npc.jatix.loc, self.pestleCost, self.oneFreeSlot)
  self.getPestle = ConditionalStep:new(self, self.tradeJatix, "Buy a pestle and mortar in Taverley."):addStep(self.shopOpen, self.buyPestle)
  self.weaveCloth = LocStep:new(self, "Weave a strip of cloth at the loom in Burthorpe.", loc.loom.id, loc.loom.loc, self.ballsOfWool)
    :makes(id.Obj.REGICIDE_CLOTH)
    :addTele()
  self.burnLimestone = LocStep:new(self, "Put the limestone in the furnace in Burthorpe.", loc.furnace.id, loc.furnace.loc, self.limestone)
    :allowMultipleHighlights()
    :addDialogStep("Yes")
    :addTele()
  self.fetchPot = ObjStep
    :new(self, "Take an empty pot in the storage house in Taverley.", id.Obj.POT_EMPTY, loc.taverleyPot.loc, self.oneFreeSlot)
    :addTele()
  self.grindQuicklime = DetailedStep:new(self, "Grind the quicklime.", nil, self.quicklime, self.emptyPot, self.pestle)
    :makes(id.Obj.REGICIDE_QUICKLIME_DUST)
  self.makeQuicklime = ConditionalStep:new(self, self.mineLimestone, "Make a pot of quicklime.")
    :addStep(self.quicklime, self.grindQuicklime)
    :addStep(self.limestone, self.burnLimestone)
  self.addSulphur = DetailedStep:new(self, "Use the ground sulphur on the barrel of naphtha.", nil, self.groundSulphur, self.naphtha)
    :makes(id.Obj.REGICIDE_BARREL_NAPHTHA_SULPHAR_MIX)
  self.addQuicklime = DetailedStep:new(self, "Use the pot of quicklime on the naphtha mix.", nil, self.potOfQuicklime, self.naphthaMix)
    :makes(id.Obj.REGICIDE_BARREL_LID)
  self.addCloth = DetailedStep:new(self, "Right-click the strip of cloth and use it on the barrel bomb.", nil, self.cloth, self.unfusedBomb)
    :makes(id.Obj.REGICIDE_BARREL_LID_FUSED)
  self.mixBomb = ConditionalStep:new(self, self.takeSulphur, "Mix the barrel bomb.")
    :addStep(self.unfusedBomb, self.addCloth)
    :addStep(self.naphthaMix, self.addQuicklime)
    :addStep(self.groundSulphur, self.addSulphur)
    :addStep(self.sulphur, self.grindSulphur)
  self.prepareBomb = ConditionalStep:new(self, self.mixBomb)
    :addRecommended(self.spareNaphtha)
    :addStep(Logic.AND(self.inElfCamp, self.needsPot), self.takePot)
    :addStep(self.needsBarrel, self.takeBarrel)
    :addStep(self.needsTar, self.fillBarrel)
    :addStep(Logic.AND(Logic.NOT(self.naphthaMade), self.needsLimestone), self.mineLimestone)
    :addStep(Logic.OR(Logic.NOT(self.naphthaMade), self.tarInStill), self.distilTar)
    :addStep(self.needsWool, self.getWool)
    :addStep(self.needsPot, self.fetchPot)
    :addStep(self.needsPestle, self.getPestle)
    :addStep(Logic.NOT(self.cloth), self.weaveCloth)
    :addStep(self.needsPotOfQuicklime, self.makeQuicklime)

  self.killRabbit = NpcStep:new(self, "Kill a rabbit.", npc.rabbit.id, npc.rabbit.loc, self.oneFreeSlot)
  self.takeRabbit = ObjStep:new(self, "Take the raw rabbit.", id.Obj.RAW_RABBIT, npc.rabbit.loc, self.oneFreeSlot)
  self.getRabbit =
    toLodestoneArea(self.killRabbit, "Kill a rabbit by the Tirannwn lodestone."):addStep(self.rabbitOnGround, self.takeRabbit)
  self.chopTree = LocStep:new(self, "Chop down the tree by the catapult.", loc.tree.id, loc.tree.loc, self.hatchet, self.oneFreeSlot)
    :addRoute(route.forestToTree, true)
  self.lightLogs = DetailedStep:new(self, "Right-click the logs and light them.", nil, self.logs, self.tinderbox)
  self.useRabbitOnFire = LocStep:new(self, "Cook the raw rabbit on the fire.", loc.fire.id, nil, self.rawRabbit)
    :addIcon(id.Obj.RAW_RABBIT)
    :makes(id.Obj.COOKED_RABBIT)
  self.lightGroundLogs = ObjStep:new(self, "Right-click the logs and light them.", id.Obj.LOGS, loc.tree.loc, self.tinderbox)
    :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
  self.cookByCatapult = ConditionalStep:new(self, self.chopTree)
    :addStep(self.fireIsLit, self.useRabbitOnFire)
    :addStep(self.logs, self.lightLogs)
    :addStep(self.logsOnGround, self.lightGroundLogs)
  self.cookRabbit = toTyras(self.cookByCatapult, self.inCatapultArea, "Go to the catapult north of Tyras Camp and cook the rabbit.")
  self.useRabbitOnGuard = NpcStep:new(
    self,
    "Use the cooked rabbit on the Tyras guard by the catapult.",
    npc.catapultGuard.id,
    npc.catapultGuard.loc,
    self.cookedRabbit
  )
    :addIcon(id.Obj.COOKED_RABBIT)
    :addRoute(route.forestToGuard, true)
  self.distractGuard = toTyras(self.useRabbitOnGuard, self.inCatapultArea, "Give the cooked rabbit to the Tyras guard by the catapult.")
  self.useBombOnCatapult = LocStep:new(self, "Use the barrel bomb on the catapult.", loc.catapult.id, loc.catapult.loc, self.barrelBomb)
    :addIcon(id.Obj.REGICIDE_BARREL_LID_FUSED)
    :addRoute(route.forestToCatapult, true)
  self.fireCatapult = toTyras(self.useBombOnCatapult, self.inCatapultArea, "Use the barrel bomb on the catapult.")
  self.killTyras = ConditionalStep:new(self, self.prepareBomb)
    :addStep(Logic.AND(self.barrelBomb, self.guardHasRabbit), self.fireCatapult)
    :addStep(Logic.AND(self.barrelBomb, self.cookedRabbit), self.distractGuard)
    :addStep(Logic.AND(self.barrelBomb, self.rawRabbit), self.cookRabbit)
    :addStep(self.barrelBomb, self.getRabbit)

  self.takeMessage = NpcStep:new(self, "Talk to Lord Iorwerth.", npc.lordIorwerth.id, npc.lordIorwerth.loc)
    :addRoute(route.logToIorwerth, true)
  self.reportDeath = toElfCamp(self.takeMessage, "Tell Lord Iorwerth that Tyras is dead."):addRequirements(self.oneFreeSlot)
  self.walkToCastle = DetailedStep:new(self, "Walk up to the entrance of Ardougne Castle.", loc.castleEntrance.loc, self.iorwerthsMessage)
    :hideArrow()
    :addTele()
  self.walkToCastle:addHighlightZones(self.castleEntrance)
  self.talkToArianwyn = NpcStep:new(self, "Talk to Arianwyn.", npc.arianwyn.id, npc.arianwyn.loc, self.iorwerthsMessage)
  self.meetArianwyn = ConditionalStep:new(self, self.walkToCastle, "Walk up to Ardougne Castle and talk to Arianwyn.")
    :addStep(Logic.NOT(self.iorwerthsMessage), self.reportDeath)
    :addStep(self.arianwynIsHere, self.talkToArianwyn)
  self.giveMessage = NpcStep:new(self, "Talk to King Lathas.", npc.kingLathas.id, npc.kingLathas.loc, self.iorwerthsMessage)
  self.deliverMessage = toKingLathas(self.giveMessage, "Give Iorwerth's message to King Lathas.")
  self.finishQuest = ConditionalStep:new(self, self.deliverMessage):addStep(Logic.NOT(self.iorwerthsMessage), self.reportDeath)
end

function Regicide:loadSteps()
  return {
    [0] = self.waitForMessenger,
    [1] = self.visitLathas,
    [2] = self.meetIdris,
    [3] = self.findIorwerth,
    [4] = self.meetTracker,
    [5] = self.proveYourself,
    [6] = self.followTracks,
    [7] = self.reportTracks,
    [8] = self.passAmbush,
    [9] = self.findCamp,
    [10] = self.gatherAndReport,
    [11] = self.killTyras,
    [12] = self.reportDeath,
    [13] = self.meetArianwyn,
    [14] = self.finishQuest,
  }
end

function Regicide:getRequiredItems() return self.itemReqs end

function Regicide:getRecommendedItems() return self.itemRecs end

function Regicide:getSkillRequirements() return { SkillRequirement:new(SkillType.AGILITY, 56, true) } end

function Regicide:getCombatRequirements()
  return {
    Combat:new("Tyras guard", { npc.tyrasGuard.id, npc.campForestGuard.id }, 58),
    Combat:new("Rabbit", npc.rabbit.id, 1),
  }
end

function Regicide:getSections()
  return {
    Section:new("Starting out", { self.waitForMessenger, self.visitLathas, self.suppliesRow }, {}, self.passExtras),
    Section:new("The Underground Pass", { self.passRow }, self.passToBring, { self.food, self.agilityPotions }),
    Section:new("Isafdar", {
      self.climbDownWellOfVoyage,
      self.leaveVoyageCave,
      self.idrisRow,
      self.walkToLodestone,
      self.reachIorwerth,
      self.meetTracker,
      self.getPendant,
      self.showPendant,
      self.followTracks,
      self.reportTracks,
    }, {}, { self.food }),
    Section:new(
      "Tyras Camp",
      { self.passAmbush, self.findCamp, self.takeBarrel, self.fillBarrel, self.prepareSulphur, self.takePot, self.reportCamp },
      {},
      { self.pestle, self.twoBarrels, self.spareTar, self.antipoison, self.combatGear, self.food }
    ),
    Section:new("The barrel bomb", {
      self.mineLimestone,
      self.distilTar,
      self.getWool,
      self.fetchPot,
      self.getPestle,
      self.weaveCloth,
      self.makeQuicklime,
      self.mixBomb,
    }, {
      self.coal,
      self.barrelOfTar,
      self.sulphur,
      self.emptyPot,
      self.limestone,
      self.cloth,
      self.pestle,
    }, { self.pickaxe, self.extraCoal, self.spareNaphtha }),
    Section:new(
      "Regicide",
      { self.getRabbit, self.cookRabbit, self.distractGuard, self.fireCatapult, self.reportDeath },
      { self.barrelBomb, self.cookedRabbit, self.tinderbox },
      { self.hatchet, self.antipoison }
    ),
    Section:new("The lord's message", { self.meetArianwyn, self.deliverMessage }, { self.iorwerthsMessage }),
  }
end

function Regicide:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.AGILITY, 13750),
    Reward:item("Coins", 15000, id.Obj.COINS),
    Reward:new("Access to Isafdar and the overpass of Arandar"),
    Reward:new("Access to Port Tyras by using charter ships"),
    Reward:new("Ability to wield and use a dragon halberd (bought for 325,000 coins from the quartermaster in Tyras Camp)"),
    Reward:new("Ability to have elves assigned as a slayer task"),
  }
end

return Regicide
