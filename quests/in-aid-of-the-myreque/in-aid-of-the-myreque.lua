local CombatRequirement = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local GroundItemRequirement = require("src/requirements/grounditem")
local IAMFoodCrateStep = require("quests/in-aid-of-the-myreque/food-crate-step")
local IAMFoodType = require("quests/in-aid-of-the-myreque/food-type")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local UI = require("src/ui/main")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class InAidOfTheMyreque: QuestHelper
local InAidOfTheMyreque = QuestHelper:new("In Aid of the Myreque", "IN_AID_OF_THE_MYREQUE")

function InAidOfTheMyreque:setupZones()
  self.canifisBasementZone = Zone:new(wp(3470, 9837, 0), wp(3489, 9847, 0))
  self.cavesZone = Zone:new(wp(3475, 9803, 0), wp(3505, 9836, 0))
  self.hideoutZone = Zone:new(wp(3502, 9829, 0), wp(3515, 9846, 0))
  self.pubBasementZone = Zone:new(wp(3489, 9622, 1), wp(3500, 9632, 1))
  self.pubBasementZoneAlt = Zone:new(wp(3489, 9622, 0), wp(3500, 9632, 0))
  self.shopRoofZone = Zone:new(wp(3512, 3238, 2), wp(3518, 3243, 2))
  self.shopFightZone = Zone:new(wp(3512, 3239, 0), wp(3518, 3243, 0))
  self.ivanLongRouteZone = Zone:new(wp(2845, 4550, 0), wp(2872, 4575, 0))
  self.ivanShortRouteZone = Zone:new(wp(2824, 4576, 0), wp(2847, 4599, 0))
  self.templeZone = Zone:new(wp(3402, 9880, 0), wp(3443, 9907, 0))
  self.templeLibraryZone = Zone:new(wp(3404, 9863, 2), wp(3415, 9869, 2))
  self.ivandisTombZone = Zone:new(wp(3459, 9802, 2), wp(3483, 9821, 2))
end

function InAidOfTheMyreque:setupRequirements()
  self.shadesOfMorttonIsComplete = QuestRequirement:fromName("Shades of Mort'ton"):check()
  self.foodReq = Requirement:new("At least 1 piece of food for the chest"):setGearPreference("food")
  self.silverWeaponReq = ItemRequirement:new("Silver weapon", {
    id.Obj.DAGGER_WOLFBANE,
    id.Obj.SILVER_SICKLE,
    id.Obj.SILVER_SICKLE_BLESSED,
  }):includeWorn()
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.bucketReq = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY, 5):setObtainableDuringQuest(self.shadesOfMorttonIsComplete)
  self.plank11Req = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 11):setObtainableDuringQuest(self.shadesOfMorttonIsComplete)
  self.swampPasteReq = ItemRequirement:new("Swamp paste", id.Obj.SWAMPPASTE):setObtainableDuringQuest(self.shadesOfMorttonIsComplete)
  self.nails45Req = ItemRequirement:category("Nails of any metal", id.Category.NAIL, 45)
  self.bronzeHatchet10Req = ItemRequirement:new("Bronze hatchet", id.Obj.BRONZE_AXE, 10)
  self.rawMackerel10Req = ItemRequirement:new("Raw mackerel", id.Obj.RAW_MACKEREL, 10):setObtainableDuringQuest()
  self.rawSnail10Req = ItemRequirement:new("Raw snail", {
    id.Obj.SNAIL_CORPSE1,
    id.Obj.SNAIL_CORPSE2,
    id.Obj.SNAIL_CORPSE3,
  }, 10):setObtainableDuringQuest()
  self.storeFoodReq = Logic.OR({ self.rawMackerel10Req, self.rawSnail10Req })
    :setText("10 raw mackerel or 10 raw snails (as requested by Aurel - obtainable during quest)")
  self.tinderbox3Req = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX, 3):setObtainableDuringQuest(self.shadesOfMorttonIsComplete)
  self.steelBar2Req = ItemRequirement:new("Steel bar", id.Obj.STEEL_BAR, 2)
  self.coalReq = ItemRequirement:new("Coal", id.Obj.COAL)
  self.softClayReq = ItemRequirement:new("Soft clay", id.Obj.SOFTCLAY)
  self.silverBarReq = ItemRequirement:new("Silver bar", id.Obj.SILVER_BAR)
  self.mithrilBarReq = ItemRequirement:new("Mithril bar", id.Obj.MITHRIL_BAR)
  self.sapphireReq = ItemRequirement:new("Sapphire", id.Obj.SAPPHIRE)
  self.cosmicRuneReq = ItemRequirement:new("Cosmic rune", id.Obj.COSMICRUNE)
  self.waterRuneReq = ItemRequirement:new("Water rune", id.Obj.WATERRUNE)
  self.enchantTabletReq = ItemRequirement:new("Lvl-1 enchant tablet", id.Obj.POH_TABLET_ENCHANTSAPPHIRE)
  self.enchantReq = Logic.OR({
    Logic.AND({ self.cosmicRuneReq, self.waterRuneReq }),
    self.enchantTabletReq,
  }):setText("1 cosmic rune and 1 water rune, or a Lvl-1 enchant tablet")
  self.ropeReq = ItemRequirement:new("Rope", id.Obj.ROPE)
  self.bucketWithSpaceReq = ItemRequirement:new("Bucket with room for rubble", {
    id.Obj.BUCKET_EMPTY,
    id.Obj.BURGH_RUBBLE_BUCKET_1,
    id.Obj.BURGH_RUBBLE_BUCKET_2,
  })
  self.fullRubbleBucketReq = ItemRequirement:new("Bucket of rubble", id.Obj.BURGH_RUBBLE_BUCKET_3)
  self.combatFoodReq = Requirement:new("Food for combat"):setGearPreference("food")
  self.gadderanksMagicReq = Requirement:new("Magic equipment and runes for Gadderanks"):setGearPreference("magic")
  self.templeLibraryKeyReq =
    ItemRequirement:new("Temple library key", id.Obj.BURGH_KEY):setObtainableDuringQuest():setHighlightInInventory(true)
  self.sleepingSevenReq =
    ItemRequirement:new("The Sleeping Seven", id.Obj.BURGH_BOOK_SEVENWARRIORS):setObtainableDuringQuest():setHighlightInInventory(true)
  self.rodMouldReq =
    ItemRequirement:new("Rod clay mould", id.Obj.BURGH_ROD_CLAY):includeToolBelt("TOOLBELT_ROD_MOULD"):setObtainableDuringQuest()
  self.silvthrilRodReq =
    ItemRequirement:new("Silvthril rod", id.Obj.BURGH_ROD_COMMAND1):setObtainableDuringQuest():setHighlightInInventory(true)
  self.enchantedRodReq =
    ItemRequirement:new("Silvthril rod (enchanted)", id.Obj.BURGH_ROD_COMMAND2):setObtainableDuringQuest():setHighlightInInventory(true)
  self.rodOfIvandisReq = ItemRequirement:new("Rod of Ivandis", id.Obj.BURGH_ROD_COMMAND_FINAL_10)
    :includeWorn(false)
    :setObtainableDuringQuest()
    :setHighlightInInventory(true)
  self.plank3Req = self.plank11Req:quantity(3):setHighlightInInventory(true)
  self.plank2Req = self.plank11Req:quantity(2):setHighlightInInventory(true)
  self.nails12Req = self.nails45Req:quantity(12)
  self.nails8Req = self.nails45Req:quantity(8)
  self.crateReq = ItemRequirement:new("Crate", id.Obj.BURGH_GENERALSTORE_CRATE):setObtainableDuringQuest():setHighlightInInventory(true)
  self.crateAxesReq = VarCountRequirement:new("Bronze hatchets in crate", "BURGH_AXES_CRATE", 10)
  self.crateFoodReq = VarCountRequirement:new("Food in crate", "BURGH_FOOD_CRATE", 10)
  self.crateTinderboxesReq = VarCountRequirement:new("Tinderboxes in crate", "BURGH_TINDERBOX_CRATE", 3)

  self.shadesOfMorttonReq = QuestRequirement:fromName("Shades of Mort'ton")
  self.druidPouchReq = ItemRequirement:new("Charged druid pouch", id.Obj.DRUID_POUCH)
  self.boatCoins50Req = ItemRequirement:new("Coins", id.Obj.COINS, 50):includeMoneyPouch()
  self.ringOfCharosReq = ItemRequirement:new("Ring of charos (a)", id.Obj.RING_OF_CHAROS_UNLOCKED):includeWorn()
  self.boatFareReq = Logic.OR({ self.boatCoins50Req, self.ringOfCharosReq }):setText("50 coins or a ring of charos (a)")
  self.ivanSilverWeaponReq = self.silverWeaponReq:copy():setName("Second silver weapon for Ivan")
  self.ivanSteelMedHelmReq = ItemRequirement:new("Steel med helm for Ivan", id.Obj.STEEL_MED_HELM)
  self.ivanSteelChainbodyReq = ItemRequirement:new("Steel chainbody for Ivan", id.Obj.STEEL_CHAINBODY)
  self.ivanSteelPlatelegsReq = ItemRequirement:new("Steel platelegs for Ivan", id.Obj.STEEL_PLATELEGS)
  self.ivanFood15Req = ItemRequirement:new("15x Food for Ivan (Salmon, snail, slimy eel, or stew)", {
    id.Obj.SALMON,
    id.Obj.SNAIL_CORPSE_COOKED1,
    id.Obj.SNAIL_CORPSE_COOKED2,
    id.Obj.SNAIL_CORPSE_COOKED3,
    id.Obj.MORT_SLIMEY_EEL_COOKED,
    id.Obj.STEW,
  }, 15)
  self.guthixBalance2Req = ItemRequirement:new("Guthix balance potion", {
    id.Obj.BURGH_GUTHIX_BALANCE_1,
    id.Obj.BURGH_GUTHIX_BALANCE_2,
    id.Obj.BURGH_GUTHIX_BALANCE_3,
    id.Obj.BURGH_GUTHIX_BALANCE_4,
  }, 2)
  self.barrowsPortalReq = Requirement:new(
    "War's Retreat boss portal attuned to the Barrows Brothers provides access to a bank chest and travel past Mort Myre Swamp"
  )

  self.itemReqs = {
    self.foodReq,
    self.silverWeaponReq,
    self.combatGear,
    self.bucketReq,
    self.plank11Req,
    self.swampPasteReq,
    self.nails45Req,
    self.bronzeHatchet10Req,
    self.storeFoodReq,
    self.tinderbox3Req,
    self.steelBar2Req,
    self.coalReq,
    self.softClayReq,
    self.silverBarReq,
    self.mithrilBarReq,
    self.sapphireReq,
    self.enchantReq,
    self.ropeReq,
  }

  self.itemRecs = {
    self.shadesOfMorttonReq,
    self.druidPouchReq,
    self.boatFareReq,
    self.ivanSilverWeaponReq,
    self.ivanSteelMedHelmReq,
    self.ivanSteelChainbodyReq,
    self.ivanSteelPlatelegsReq,
    self.ivanFood15Req,
    self.guthixBalance2Req,
    self.barrowsPortalReq,
  }

  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 25, false),
    SkillRequirement:new(SkillType.MAGIC, 7, false),
    SkillRequirement:new(SkillType.MINING, 15, false),
  }
  self.combatReqs = {
    CombatRequirement:new("Gadderanks", id.NPC.BURGH_GADDERANKS_ATTACKABLE, 58),
    CombatRequirement:new("2x Vampyre Juvinates (level 58 and 63)"),
    CombatRequirement:new("2x Vampyre Juvinates (level 60 or 68, depending on route)"),
  }

  self.isInCanifisBasement = ZoneRequirement:new(self.canifisBasementZone)
  self.isInCaves = ZoneRequirement:new(self.cavesZone)
  self.isInHideout = ZoneRequirement:new(self.hideoutZone)
  self.isInPubBasement = ZoneRequirement:new({ self.pubBasementZone, self.pubBasementZoneAlt })
  self.hasReadPlaque = VarRequirement:new("BURGH_WALL_PLAQUE_READ", 1, ">=")
  self.isOnShopRoof = ZoneRequirement:new(self.shopRoofZone)
  self.hasFilledCrate = Logic.AND(self.crateAxesReq, self.crateFoodReq, self.crateTinderboxesReq)
  self.hasFueledFurnace = VarRequirement:new("BURGH_FURNACE_FIX", 2, ">=")
  self.isCorneliusJobOptionVisible = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2 },
    { "Do you fancy the job" },
    true,
    false
  )
  self.talkedToGadderanks = VarRequirement:new("GADDERANKS_BLOOD_TITHE_CHAT", 1, ">=")
  self.talkedToJuvinate = VarRequirement:new("JUVE_BLOOD_TITHE_CHAT", 1, ">=")
  self.isInShopFight = Logic.AND(ZoneRequirement:new(self.shopFightZone), RegionRequirement:new())
  self.defeatedShopEnemies = VarRequirement:new("JUVINATE_DEATHS", 3, ">=")
  self.veliafReturnedToHideout = VarRequirement:new("BLOOD_TITHE_VISIBLE", 3, ">=")
  self.isOnIvanLongRoute = ZoneRequirement:new(self.ivanLongRouteZone)
  self.isOnIvanShortRoute = ZoneRequirement:new(self.ivanShortRouteZone)
  self.isInTemple = ZoneRequirement:new(self.templeZone)
  self.isInTempleLibrary = ZoneRequirement:new(self.templeLibraryZone)
  self.libraryIsOpen = VarRequirement:new("BURGH_TEMPLE_TRAPDOOR", 1, ">=")
  self.tombBoardsRemoved = VarRequirement:new("IVANDIS_TOMB_BOARDS", 1, ">=")
  self.isInIvandisTomb = ZoneRequirement:new(self.ivandisTombZone)
  self.isIvandisInformationOptionVisible = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2 },
    { "Is there somewhere that I might get more information" },
    true,
    false
  )
  self.isDrezelAppealOptionVisible = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2 },
    { "The lives of those pitiful few" },
    true,
    false
  )
end

function InAidOfTheMyreque:getCombatRequirements() return self.combatReqs end

function InAidOfTheMyreque:getRequiredItems() return self.itemReqs end

function InAidOfTheMyreque:getRecommendedItems() return self.itemRecs end

function InAidOfTheMyreque:getSkillRequirements() return self.skillReqs end

function InAidOfTheMyreque:setupSteps()
  self.climbDownCanifis = LocStep:new(self, "Enter the trapdoor behind the Canifis pub.", id.Loc.THRT_TAVERN_TRAP_DOOR, wp(3495, 3477, 0))

  self.searchSecretWall =
    LocStep:new(self, "Search the secret wall in the pub basement.", id.Loc.THRTTAVERNBASEMENTFALSEWALL, wp(3480, 9837, 0))

  self.enterMyrequeCave = LocStep:new(
    self,
    "Squeeze past the stalagmite on the east side of the tunnel.",
    id.Loc.ROUTE_STALAGMITE_CAVE_ENTRACE,
    wp(3492, 9824, 0)
  )

  self.talkToVeliaf = NpcStep:new(
    self,
    "Speak to Veliaf Hurtz in the hideout under Canifis about joining the Myreque and helping them move to Burgh de Rott.",
    id.NPC.ROUTE_VELIAF_HURTZ,
    wp(3506, 9838, 0)
  ):addDialogStep("I want to join your organisation.", "Can you tell me about the job?", "Ok, I'll do the job.", "Accept quest")

  self.startQuest = ConditionalStep:new(self, self.climbDownCanifis)
    :addStep(self.isInHideout, self.talkToVeliaf)
    :addStep(self.isInCaves, self.enterMyrequeCave)
    :addStep(self.isInCanifisBasement, self.searchSecretWall)

  self.talkToVeliaf:addSubSteps(self.climbDownCanifis, self.searchSecretWall, self.enterMyrequeCave)

  self.leaveMyrequeCave =
    LocStep:new(self, "Leave the Myreque hideout through the cave entrance.", id.Loc.ROUTE_CAVEWALLTUNNEL, wp(3505, 9831, 0))

  self.leaveCavesIntoSwamp = LocStep:new(
    self,
    "Leave through the wooden doors to the south. Travel south to Mort'ton, then cross the bridge to Burgh de Rott. You can use the swamp boat along the way.",
    { id.Loc.FREEDOMFIGHTERUNDERGROUNDENTRANCER_GL, id.Loc.FREEDOMFIGHTERUNDERGROUNDDOOROPENR_GL },
    wp(3501, 9813, 0)
  )

  self.talkToFlorin = NpcStep:new(
    self,
    "Travel to Burgh de Rott, south of Mort'ton, and speak to Florin across the gate.",
    id.NPC.BURGH_VILAGER_8,
    wp(3484, 3242, 0),
    self.foodReq
  )

  self.travelToBurgh = ConditionalStep:new(self, self.talkToFlorin)
    :addStep(self.isInHideout, self.leaveMyrequeCave)
    :addStep(self.isInCaves, self.leaveCavesIntoSwamp)

  self.talkToFlorin:addSubSteps(self.leaveMyrequeCave, self.leaveCavesIntoSwamp)

  self.putFoodInChest = LocStep:new(
    self,
    "Use a piece of food on the open chest outside the gate to gain entry to Burgh de Rott.",
    id.Loc.BURGH_QUEST_FOOD_CHEST_OPEN,
    wp(3483, 3246, 0),
    self.foodReq
  )

  self.talkToRazvan =
    NpcStep:new(self, "Ask Razvan about any 'out of the way' places for a new base.", id.NPC.BURGH_VILAGER_RAT_2, wp(3493, 3235, 0))
      :addDialogStep("Are there any 'out of the way' places in here?")

  self.clearTrapdoorRubble = LocStep:new(
    self,
    "Climb over the small wall of the ruined pub south of the gate and mine the rubble covering the trapdoor.",
    { id.Loc.BURGH_INN_COLAPSED_WALL_MULTILOC, id.Loc.BURGH_INN_RUBBLE_BLOCKED },
    wp(3490, 3232, 0)
  ):addDialogStep("Yes.")

  self.enterPubBasement = LocStep:new(
    self,
    "Open the pub trapdoor and climb down into the basement.",
    { id.Loc.BURGH_INN_TRAPDOOR_MULTILOC, id.Loc.BURGH_INN_TRAPDOOR_CLOSED, id.Loc.BURGH_INN_TRAPDOOR_OPEN },
    wp(3490, 3232, 0),
    self.bucketReq
  )

  self.clearBasementRubble = LocStep
    :new(
      self,
      "Mine all 15 rubble piles, then dig up the debris into buckets. Each bucket holds 3 loads. Keep any nails you find and leave 7-9 inventory spaces free.",
      { id.Loc.MINING_BURGH_RUBBLE_1, id.Loc.MINING_BURGH_RUBBLE_2, id.Loc.MINING_BURGH_RUBBLE_3, id.Loc.BURGH_RUBBLE_4 },
      wp(3494, 9627, 1),
      self.bucketWithSpaceReq
    )
    :allowMultipleHighlights(true)

  self.leavePubBasement = LocStep:new(self, "Climb out of the pub basement.", id.Loc.BURGH_INN_BASEMENT_LADDERUP, wp(3490, 9632, 1))

  self.emptyRubbleBuckets = LocStep:new(
    self,
    "Use your full buckets on the rubble pile outside the pub, then return to the basement.",
    id.Loc.BURGH_OUTSIDE_RUBBLE_PILE,
    nil,
    self.fullRubbleBucketReq:copy():setHighlightInInventory(true)
  )

  self.emptyBuckets = ConditionalStep:new(self, self.emptyRubbleBuckets):addStep(self.isInPubBasement, self.leavePubBasement)

  self.clearBasement = ConditionalStep:new(self, self.enterPubBasement)
    :addStep(Logic.AND(self.fullRubbleBucketReq, Logic.NOT(self.bucketWithSpaceReq)), self.emptyBuckets)
    :addStep(self.isInPubBasement, self.clearBasementRubble)

  self.clearBasementRubble:addSubSteps(self.leavePubBasement, self.emptyRubbleBuckets)

  self.readPlaque = LocStep:new(
    self,
    "Read the plaque on the north wall after clearing the basement.",
    { id.Loc.BURGH_INN_WALL_PLAQUE, id.Loc.BURGH_INN_WALL_PLAQUE_INTACT },
    wp(3494, 9632, 1)
  )

  self.talkToRazvanAfterClearing = NpcStep:new(
    self,
    "Tell Razvan you'd like to help fix up the town. He will direct you to the general store.",
    id.NPC.BURGH_VILAGER_RAT_2,
    wp(3493, 3235, 0)
  ):addDialogStep("I'd like to help fix up the town.")

  self.finishBurghSection = ConditionalStep:new(self, self.talkToRazvanAfterClearing)
    :addStep(Logic.AND(self.isInPubBasement, Logic.NOT(self.hasReadPlaque)), self.readPlaque)
    :addStep(self.isInPubBasement, self.leavePubBasement)

  self.talkToAurel = NpcStep:new(
    self,
    "Talk to Aurel in the general store in north-east Burgh de Rott about repairing the shop.",
    id.NPC.BURGH_GENERAL_STORE_OWNER,
    wp(3515, 3241, 0)
  ):addDialogStep("I'd like to help fix up the town.", "What should I do now?")

  self.beginShopRepairs = ConditionalStep:new(self, self.talkToAurel):addStep(self.isInPubBasement, self.finishBurghSection)

  self.climbShopLadder = LocStep:new(
    self,
    "Climb the ladder outside the south wall of Aurel's shop.",
    id.Loc.BURGH_LADDER_GENERALSTORE_UP,
    wp(3513, 3238, 0),
    self.plank3Req,
    self.nails12Req
  )

  self.fixShopRoof = LocStep:new(
    self,
    "Use a plank on the broken roof to repair it (3 planks and 12 nails).",
    { id.Loc.BURGH_GENERAL_STORE_ROOF_MULTILOC, id.Loc.BURGH_STORE_ROOF_BROKEN },
    wp(3515, 3240, 2),
    self.plank3Req,
    self.nails12Req
  )
    :addDialogStep("I'll use more expensive nails.")
    :addIcon(id.Obj.WOODPLANK)

  self.climbDownShopLadder =
    LocStep:new(self, "Climb down the ladder outside the shop.", id.Loc.BURGH_LADDER_GENERALSTORE_DOWN, wp(3513, 3238, 2))

  self.fixShopWall = LocStep:new(
    self,
    "Use a plank on the damaged wall beside the shop's door (3 planks and 12 nails).",
    { id.Loc.BURGH_GENERAL_STORE_WALL_MULTILOC, id.Loc.BURGH_STONE_WALL_BROKEN },
    wp(3517, 3238, 0),
    self.plank3Req,
    self.nails12Req
  )
    :addCoords(wp(3517, 3238, 0))
    :addDialogStep("I'll use more expensive nails.")
    :addIcon(id.Obj.WOODPLANK)

  self.repairShopRoof = ConditionalStep:new(self, self.climbShopLadder):addStep(self.isOnShopRoof, self.fixShopRoof)

  self.repairShopWall = ConditionalStep:new(self, self.fixShopWall):addStep(self.isOnShopRoof, self.climbDownShopLadder)

  self.talkToAurelForCrate =
    NpcStep
      :new(self, "Ask Aurel what to do now to receive a crate and his supply request.", id.NPC.BURGH_GENERAL_STORE_OWNER, wp(3515, 3241, 0))
      :addDialogStep("What should I do now?")

  local quest = self
  local snailsForCrate = self.rawSnail10Req:copy()
  local mackerelForCrate = self.rawMackerel10Req:copy()
  self.crateFoodType = IAMFoodType:new()
  function snailsForCrate:shouldDisplay() return quest.crateFoodType.value == 0 and quest.crateFoodReq:count() < 10 end
  function mackerelForCrate:shouldDisplay() return quest.crateFoodType.value == 1 and quest.crateFoodReq:count() < 10 end
  self.fillCrate = IAMFoodCrateStep:new(
    self,
    "Use the crate's Fill option with un-noted supplies requested by Aurel.",
    nil,
    self.crateReq,
    self.crateAxesReq,
    self.crateFoodReq,
    self.crateTinderboxesReq,
    self.bronzeHatchet10Req:copy():hideConditioned(self.crateAxesReq),
    self.tinderbox3Req:copy():hideConditioned(self.crateTinderboxesReq),
    snailsForCrate,
    mackerelForCrate
  )
  self.fillCrate.foodTypeRequirement = self.crateFoodType
  self.fillCrate:refresh(true)

  self.talkToAurelWithCrate = NpcStep:new(
    self,
    "Return the stocked crate to Aurel and ask what to do next.",
    id.NPC.BURGH_GENERAL_STORE_OWNER,
    wp(3515, 3241, 0),
    self.crateReq
  ):addDialogStep("What should I do now?", "Ok, thanks.")

  self.stockShop = ConditionalStep:new(self, self.fillCrate)
    :addStep(self.hasFilledCrate, self.talkToAurelWithCrate)
    :addStep(Logic.NOT(self.crateReq), self.talkToAurelForCrate)

  self.talkToCorneliusAboutRepairs = NpcStep:new(
    self,
    "Talk to Cornelius at the bank south of the pub about repairing it.",
    { id.NPC.BURGH_POTENTIAL_BANK_TELLER_MULTINPC, id.NPC.BURGH_POTENTIAL_BANK_TELLER },
    wp(3496, 3211, 0)
  ):addDialogStep("What should I do now?", "Ok, thanks.")

  self.repairBankBooth = LocStep:new(self, "Repair the bank booth using 2 planks, 8 nails and swamp paste.", {
    id.Loc.BURGH_BANK_BOOTH_MULTILOC,
    id.Loc.BURGH_BANKBOOTH_DAMAGED,
    id.Loc.BURGH_BANKBOOTH_TOO_DAMAGED,
    id.Loc.BURGH_BANKBOOTH_TOO_DAMAGED2,
  }, wp(3494, 3211, 0), self.plank2Req, self.nails8Req, self.swampPasteReq)
    :addDialogStep("I'll use more expensive nails.")
    :addCoords(wp(3494, 3211, 0))
    :addIcon(id.Obj.WOODPLANK)

  self.repairBankWall = LocStep:new(
    self,
    "Repair the bank's west wall using 3 planks and 12 nails.",
    { id.Loc.BURGH_BANK_WALL_MULTILOC, id.Loc.BURGH_STONE_WALL_BROKEN },
    wp(3491, 3211, 0),
    self.plank3Req,
    self.nails12Req
  )
    :addCoords(wp(3491, 3211, 0))
    :addDialogStep("I'll use more expensive nails.")
    :addIcon(id.Obj.WOODPLANK)

  self.talkToCornelius = NpcStep:new(self, "Ask Cornelius what to do next, then ask him to become the banker.", {
    id.NPC.BURGH_POTENTIAL_BANK_TELLER_MULTINPC,
    id.NPC.BURGH_POTENTIAL_BANK_TELLER,
    id.NPC.BURGH_ACTUAL_BANK_TELLER_MULTINPC,
    id.NPC.BURGH_BANK_TELLER,
  }, wp(3496, 3211, 0))
    :addDialogStepWithExclusion("What should I do now?", self.isCorneliusJobOptionVisible)
    :addDialogStep("Do you fancy the job?")

  self.talkToRazvanAfterRepairs =
    NpcStep:new(self, "Ask Razvan what to do next. He will ask you to repair the furnace.", id.NPC.BURGH_VILAGER_RAT_2, wp(3493, 3235, 0))
      :addDialogStep("What should I do now?")

  self.repairFurnace = LocStep:new(
    self,
    "Repair the furnace in south-east Burgh de Rott with 2 steel bars.",
    { id.Loc.BURGH_FURNACE_MULTILOC, id.Loc.BURGH_FURNACE_BROKEN },
    wp(3528, 3210, 0),
    self.steelBar2Req
  ):addIcon(id.Obj.STEEL_BAR)

  self.addCoalToFurnace = LocStep:new(
    self,
    "Add a piece of coal to the repaired furnace.",
    { id.Loc.BURGH_FURNACE_MULTILOC, id.Loc.BURGH_FURNACE_REPAIRED },
    wp(3528, 3210, 0),
    self.coalReq:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.COAL)

  self.lightFurnace = LocStep:new(
    self,
    "Search the furnace to light it and watch the cutscene.",
    { id.Loc.BURGH_FURNACE_MULTILOC, id.Loc.BURGH_FURNACE_COAL_LOADED },
    wp(3528, 3210, 0)
  ):addDialogStep("Yes")

  self.startFurnace = ConditionalStep:new(self, self.addCoalToFurnace):addStep(self.hasFueledFurnace, self.lightFurnace)

  self.talkToGadderanks = NpcStep:new(
    self,
    "Talk to Gadderanks in the general store.",
    { id.NPC.BURGH_GADDERANKS_MULTINPC, id.NPC.BURGH_GADDERANKS },
    wp(3515, 3241, 0)
  )

  self.talkToJuvinate = NpcStep:new(self, "Talk to one of the vampyre juvinates in the general store.", {
    id.NPC.BURGH_JUVE1_MULTINPC,
    id.NPC.BURGH_JUVE2_MULTINPC,
    id.NPC.BURGH_VAMPIRE_JUVE1_BLOOD_TITHE,
    id.NPC.BURGH_VAMPIRE_JUVE2_BLOOD_TITHE,
  }, wp(3515, 3241, 0))

  self.talkToWiskit = NpcStep:new(
    self,
    "Talk to Wiskit in the general store. Be ready to fight Gadderanks and the vampyres.",
    id.NPC.BURGH_VILLAGER_TITHE_MULTINPC,
    wp(3515, 3241, 0),
    self.silverWeaponReq,
    self.combatGear,
    self.combatFoodReq
  )

  self.investigateShop = ConditionalStep:new(self, self.talkToGadderanks)
    :addStep(Logic.AND(self.talkedToGadderanks, self.talkedToJuvinate), self.talkToWiskit)
    :addStep(self.talkedToGadderanks, self.talkToJuvinate)

  self.killGadderanksAndJuvinates = NpcStep:exact(
    self,
    "Defeat Gadderanks (level 58) and the two vampyres (levels 58 and 63). Use a silver melee weapon against the vampyres; silver bolts and havensilver weapons do not work here. Do not use Guthix balance potions in this fight, as the kills will not count.",
    { id.NPC.BURGH_GADDERANKS_ATTACKABLE, id.NPC.BURGH_VAMPIRE_JUVE_1_ATTACKABLE, id.NPC.BURGH_VAMPIRE_JUVE_2_ATTACKABLE },
    wp(3515, 3241, 0),
    self.silverWeaponReq,
    self.combatGear,
    self.combatFoodReq
  )

  self.talkToDyingGadderanks = NpcStep:exact(
    self,
    "Talk to the wounded Gadderanks after defeating him and both vampyres.",
    { id.NPC.BURGH_GADDERANKS_WOUNDED, id.NPC.BURGH_GADDERANKS_ATTACKABLE },
    wp(3515, 3241, 0)
  )

  self.defeatGadderanks = ConditionalStep:new(self, self.talkToGadderanks)
    :addStep(Logic.AND(self.isInShopFight, self.defeatedShopEnemies), self.talkToDyingGadderanks)
    :addStep(self.isInShopFight, self.killGadderanksAndJuvinates)

  self.talkToVeliafAfterFight =
    NpcStep:exact(self, "Talk to Veliaf in the general store. He will ask you to meet him at the Canifis hideout.", {
      id.NPC.BURGH_RESCUE_VELIAF_HURTZ,
      id.NPC.BURGH_RESCUE_VELIAF_HURTZ_CHILDNPC,
    }, wp(3517, 3242, 0))

  self.talkToPolmafi =
    NpcStep:new(self, "Talk to Polmafi Ferdygris about moving to Burgh de Rott.", id.NPC.ROUTE_POLMAFI_FERDYGRIS, wp(3506, 9838, 0))

  self.returnToHideout = ConditionalStep:new(self, self.climbDownCanifis)
    :addStep(self.isInHideout, self.talkToPolmafi)
    :addStep(self.isInCaves, self.enterMyrequeCave)
    :addStep(self.isInCanifisBasement, self.searchSecretWall)
    :setOverviewStep(self.talkToPolmafi)

  self.meetVeliafAfterFight = ConditionalStep:new(self, self.talkToVeliafAfterFight)
    :addStep(self.veliafReturnedToHideout, self.returnToHideout)

  self.talkToRadigad =
    NpcStep:new(self, "Talk to Radigad Ponfit about moving to Burgh de Rott.", id.NPC.ROUTE_RADIGAD_PONFIT, wp(3506, 9838, 0))

  self.talkToIvanForTrek = NpcStep
    :new(
      self,
      "After speaking to Veliaf, Polmafi and Radigad, talk to Ivan Strom to escort him to Paterdomus. Dismiss followers first. You can give him a second silver weapon, steel med helm, chainbody, platelegs and up to 15 salmon, cooked snails, slimy eel or stew before leaving; these are not returned. The long route has two level 60 vampyres; the short route has two level 68 vampyres.",
      id.NPC.ROUTE_IVAN_STROM,
      wp(3506, 9838, 0),
      self.silverWeaponReq,
      self.combatGear,
      self.combatFoodReq
    )
    :addRecommended(
      self.ivanSilverWeaponReq,
      self.ivanSteelMedHelmReq,
      self.ivanSteelChainbodyReq,
      self.ivanSteelPlatelegsReq,
      self.ivanFood15Req,
      self.guthixBalance2Req
    )

  self.relocateMyreque = ConditionalStep:new(self, self.climbDownCanifis)
    :addStep(self.isInHideout, self.talkToIvanForTrek)
    :addStep(self.isInCaves, self.enterMyrequeCave)
    :addStep(self.isInCanifisBasement, self.searchSecretWall)

  self.killIvanLongRouteVampyres = NpcStep:exact(
    self,
    "Protect Ivan and defeat the two level 60 vampyres. Use your silver melee weapon. Guthix balance potions can be used during this escort.",
    id.NPC.BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_2,
    wp(2859, 4564, 0),
    self.silverWeaponReq,
    self.combatGear,
    self.combatFoodReq
  )

  self.killIvanShortRouteVampyres = NpcStep:exact(
    self,
    "Protect Ivan and defeat the two level 68 vampyres. Use your silver melee weapon. Guthix balance potions can be used during this escort.",
    id.NPC.BURGH_IVAN_TEMPLE_VAMPIRE_JUVE_1,
    wp(2839, 4589, 0),
    self.silverWeaponReq,
    self.combatGear,
    self.combatFoodReq
  )

  self.travelWithIvan = ConditionalStep:new(self, self.relocateMyreque)
    :addStep(self.isOnIvanLongRoute, self.killIvanLongRouteVampyres)
    :addStep(self.isOnIvanShortRoute, self.killIvanShortRouteVampyres)

  self.enterMausoleum = LocStep:new(
    self,
    "Enter the mausoleum west of Canifis and go east through the underground temple to Drezel.",
    { id.Loc.MYQ7_PATERDOMUS_TUNNEL_ENTRANCE },
    wp(3422, 3485, 0)
  )

  self.talkToDrezel = NpcStep:new(
    self,
    "Talk to Drezel about Ivandis and ask for more information until he gives you the temple library key.",
    { id.NPC.PRIESTPERILTRAPPEDMONK_MULTICHILD, id.NPC.PRIESTPERILTRAPPEDMONK, id.NPC.PRIESTPERILTRAPPEDMONK2 },
    wp(3439, 9896, 0)
  )
    :addDialogStep("Talk about something else.")
    :addDialogStepWithExclusions("Veliaf told me about Ivandis.", self.isIvandisInformationOptionVisible, self.isDrezelAppealOptionVisible)
    :addDialogStepWithExclusion("Is there somewhere that I might get more information about Ivandis?", self.isDrezelAppealOptionVisible)
    :addDialogStep("The lives of those pitiful few left in Morytania could rest on this!")

  self.obtainLibraryKey = ConditionalStep:new(self, self.enterMausoleum):addStep(self.isInTemple, self.talkToDrezel)

  self.useLibraryKey = LocStep:new(
    self,
    "Use the temple library key on the keyhole in the east wall near Drezel.",
    id.Loc.BURGH_LIBRARY_KEYHOLE,
    wp(3443, 9898, 0),
    self.templeLibraryKeyReq
  ):addIcon(id.Obj.BURGH_KEY)

  self.enterTempleLibrary = LocStep:parent(
    self,
    "Climb down the secret trapdoor into the temple library.",
    id.Loc.BURGH_TEMPLE_TRAPDOOR_MULTILOC,
    wp(3441, 9899, 0)
  )

  self.unlockLibrary = ConditionalStep:new(self, self.enterMausoleum)
    :addStep(Logic.AND(self.isInTemple, self.libraryIsOpen), self.enterTempleLibrary)
    :addStep(Logic.AND(self.isInTemple, Logic.NOT(self.templeLibraryKeyReq)), self.talkToDrezel)
    :addStep(self.isInTemple, self.useLibraryKey)

  self.searchIvandisBookcase = LocStep:new(
    self,
    "Search the westernmost middle bookcase for The Sleeping Seven.",
    id.Loc.BURGH_LIBRARY_BOOKCASE_IVANDIS,
    wp(3414, 9867, 2)
  )

  self.readSleepingSeven = DetailedStep:new(self, "Read The Sleeping Seven.", nil, self.sleepingSevenReq)

  self.findSleepingSeven = ConditionalStep:new(self, self.unlockLibrary)
    :addStep(self.sleepingSevenReq, self.readSleepingSeven)
    :addStep(self.isInTempleLibrary, self.searchIvandisBookcase)

  self.leaveTempleLibrary = LocStep:new(
    self,
    "Climb the library ladder to return to the underground temple near Drezel.",
    id.Loc.BURGH_TEMPLE_LIBRARY_LADDER_UP,
    wp(3415, 9867, 2)
  )

  self.breakTombBoards = LocStep:new(
    self,
    "Smash the wooden boards on the eastern wall of the tunnel.",
    { id.Loc.BURGH_IVANDIS_TOMBDOOR_BOARD_MULTILOC, id.Loc.BURGH_IVANDIS_BOARDEDUPDOOR },
    wp(3483, 9832, 0)
  ):addDialogStep("Yes.")

  self.enterIvandisTomb = LocStep:new(
    self,
    "Enter the cave behind the smashed boards to find Ivandis' tomb.",
    id.Loc.BURGH_IVANDIS_TOMB_ENTRANCE,
    wp(3484, 9832, 0)
  )

  self.makeRodMould = LocStep:parent(
    self,
    "Examine Ivandis' tomb, then use soft clay on it to make a rod clay mould. You can add the mould to your tool belt.",
    id.Loc.BURGH_ANCIENT_COFFIN,
    wp(3481, 9808, 2),
    self.softClayReq:copy():setHighlightInInventory(true)
  )
    :addCoords(wp(3481, 9808, 2))
    :addIcon(id.Obj.SOFTCLAY)

  self.findIvandisTomb = ConditionalStep:new(self, self.climbDownCanifis)
    :addStep(self.isInIvandisTomb, self.makeRodMould)
    :addStep(self.isInTempleLibrary, self.leaveTempleLibrary)
    :addStep(self.isInHideout, self.leaveMyrequeCave)
    :addStep(Logic.AND(self.isInCaves, self.tombBoardsRemoved), self.enterIvandisTomb)
    :addStep(self.isInCaves, self.breakTombBoards)
    :addStep(self.isInCanifisBasement, self.searchSecretWall)

  self.makeSilvthrilRod = DetailedStep:new(
    self,
    "At any furnace, open Silver Casting and make a silvthril rod using the rod clay mould, a silver bar, a mithril bar and a cut sapphire.",
    wp(3528, 3210, 0),
    self.rodMouldReq,
    self.silverBarReq,
    self.mithrilBarReq,
    self.sapphireReq
  )

  self.enchantSilvthrilRod = DetailedStep:new(
    self,
    "Cast Lvl-1 Enchant on the silvthril rod using the standard spellbook, 1 cosmic rune and 1 water rune. A Lvl-1 enchant tablet is an alternative.",
    nil,
    self.silvthrilRodReq,
    self.enchantReq
  )

  self.blessSilvthrilRod = LocStep
    :new(
      self,
      "With a rope and the enchanted silvthril rod in your inventory, use the rod on the well west of Drezel to make a fully charged Rod of Ivandis.",
      id.Loc.PRIESTPERIL_WELL,
      wp(3423, 9890, 0),
      self.enchantedRodReq,
      self.ropeReq
    )
    :addIcon(id.Obj.BURGH_ROD_COMMAND2)

  self.goBlessRod = ConditionalStep:new(self, self.enterMausoleum)
    :addStep(self.isInTempleLibrary, self.leaveTempleLibrary)
    :addStep(self.isInTemple, self.blessSilvthrilRod)

  self.talkToVeliafToFinish = NpcStep:new(
    self,
    "Take the Rod of Ivandis to Veliaf in the Burgh de Rott pub basement to finish the quest.",
    id.NPC.BURGH_RESCUE_VELIAF_HURTZ,
    wp(3494, 9628, 1),
    self.rodOfIvandisReq
  ):addDialogStep("I have brought you the Rod of Ivandis!", "Yes, I've come to give the Rod of Ivandis to you!")

  self.finishQuest = ConditionalStep:new(self, self.enterPubBasement)
    :addStep(self.isInPubBasement, self.talkToVeliafToFinish)
    :setOverviewStep(self.talkToVeliafToFinish)

  self.makeIvandisRod = ConditionalStep:new(self, self.findIvandisTomb)
    :addStep(self.rodOfIvandisReq, self.finishQuest)
    :addStep(self.enchantedRodReq, self.goBlessRod)
    :addStep(self.silvthrilRodReq, self.enchantSilvthrilRod)
    :addStep(self.rodMouldReq, self.makeSilvthrilRod)
end

function InAidOfTheMyreque:getWatchedRequirements() return { self.crateFoodType } end

function InAidOfTheMyreque:loadSteps()
  local steps = {
    [0] = self.startQuest,
    [20] = self.travelToBurgh,
    [30] = self.putFoodInChest,
    [40] = self.talkToRazvan,
    [50] = self.talkToRazvan,
    [60] = self.clearTrapdoorRubble,
    [70] = self.clearTrapdoorRubble,
    [80] = self.enterPubBasement,
    [90] = self.enterPubBasement,
    [100] = self.clearBasement,
    [110] = self.beginShopRepairs,
    [120] = self.repairShopRoof,
    [130] = self.repairShopRoof,
    [140] = self.repairShopRoof,
    [150] = self.repairShopWall,
    [160] = self.talkToAurelForCrate,
    [165] = self.stockShop,
    [170] = self.repairBankBooth,
    [180] = self.repairBankWall,
    [190] = self.talkToCornelius,
    [200] = self.talkToRazvanAfterRepairs,
    [205] = self.repairFurnace,
    [210] = self.startFurnace,
    [220] = self.lightFurnace,
    [230] = self.investigateShop,
    [240] = self.defeatGadderanks,
    [250] = self.defeatGadderanks,
    [260] = self.defeatGadderanks,
    [280] = self.meetVeliafAfterFight,
    [290] = self.returnToHideout,
    [300] = self.travelWithIvan,
    [310] = self.travelWithIvan,
    [315] = self.obtainLibraryKey,
    [320] = self.obtainLibraryKey,
    [330] = self.obtainLibraryKey,
    [340] = self.obtainLibraryKey,
    [350] = self.unlockLibrary,
    [360] = self.findSleepingSeven,
    [370] = self.findSleepingSeven,
    [375] = self.makeIvandisRod,
    [380] = self.makeIvandisRod,
    [390] = self.makeIvandisRod,
    [400] = self.makeIvandisRod,
    [410] = self.makeIvandisRod,
    [420] = self.finishQuest,
  }

  return steps
end

function InAidOfTheMyreque:getSections()
  return {
    Section:new("Burgh de Rott", {
      self.talkToVeliaf,
      self.talkToFlorin,
      self.putFoodInChest,
      self.talkToRazvan,
      self.clearTrapdoorRubble,
      self.enterPubBasement,
      self.clearBasementRubble,
      self.readPlaque,
      self.talkToRazvanAfterClearing,
    }, {
      self.foodReq,
      self.bucketReq,
    }, {
      self.druidPouchReq,
    }),
    Section:new("General store and bank", {
      self.talkToAurel,
      self.climbShopLadder,
      self.fixShopRoof,
      self.climbDownShopLadder,
      self.fixShopWall,
      self.talkToAurelForCrate,
      self.fillCrate,
      self.talkToAurelWithCrate,
      self.talkToCorneliusAboutRepairs,
      self.repairBankBooth,
      self.repairBankWall,
      self.talkToCornelius,
      self.talkToRazvanAfterRepairs,
      self.repairFurnace,
      self.addCoalToFurnace,
      self.lightFurnace,
    }, {
      self.plank11Req,
      self.nails45Req,
      self.bronzeHatchet10Req,
      self.tinderbox3Req,
      self.storeFoodReq,
      self.swampPasteReq,
      self.steelBar2Req,
      self.coalReq,
    }, {
      self.shadesOfMorttonReq,
    }),
    Section:new("Vampyre slayer", {
      self.talkToGadderanks,
      self.talkToJuvinate,
      self.talkToWiskit,
      self.killGadderanksAndJuvinates,
      self.talkToDyingGadderanks,
      self.talkToVeliafAfterFight,
      self.talkToPolmafi,
      self.talkToRadigad,
      self.talkToIvanForTrek,
      self.killIvanLongRouteVampyres,
      self.killIvanShortRouteVampyres,
      self.enterMausoleum,
      self.talkToDrezel,
      self.useLibraryKey,
      self.enterTempleLibrary,
      self.searchIvandisBookcase,
      self.readSleepingSeven,
    }, {
      self.silverWeaponReq,
      self.combatGear,
      self.combatFoodReq,
    }, {
      self.gadderanksMagicReq,
      self.ivanSilverWeaponReq,
      self.ivanSteelMedHelmReq,
      self.ivanSteelChainbodyReq,
      self.ivanSteelPlatelegsReq,
      self.ivanFood15Req,
      self.guthixBalance2Req,
    }),
    Section:new("Silvthril rod", {
      self.leaveTempleLibrary,
      self.climbDownCanifis,
      self.searchSecretWall,
      self.breakTombBoards,
      self.enterIvandisTomb,
      self.makeRodMould,
      self.makeSilvthrilRod,
      self.enchantSilvthrilRod,
      self.enterMausoleum,
      self.blessSilvthrilRod,
      self.enterPubBasement,
      self.talkToVeliafToFinish,
    }, {
      self.softClayReq,
      self.silverBarReq,
      self.mithrilBarReq,
      self.sapphireReq,
      self.enchantReq,
      self.ropeReq,
    }),
  }
end

function InAidOfTheMyreque:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.ATTACK, 2000),
    Reward:experience(SkillType.STRENGTH, 2000),
    Reward:experience(SkillType.CRAFTING, 2000),
    Reward:experience(SkillType.DEFENCE, 2000),
    Reward:new("Access to Burgh de Rott and its facilities"),
    Reward:new("Ability to play the Temple Trekking minigame"),
    Reward:new("Ability to use a Gadderhammer, which is strong against shades"),
    Reward:new("Ability to make and use the rod of Ivandis and Guthix balance potions to fight and defeat Vampyre Juveniles and Juvinates"),
    Reward:new("Talk to Historian Minas to receive 5 kudos in the Varrock Museum"),
  }
end

return InAidOfTheMyreque
