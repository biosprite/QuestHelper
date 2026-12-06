local Coords = require("src/coords")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local Step = require("src/steps/step")

local DialogRequirement = require("src/requirements/dialog")
local DistanceRequirement = require("src/requirements/distance")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local GroundItemReq = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local DORIC = wp(2959, 3439, 0)
local LADDER = wp(3019, 3450, 0)
local STAIRS = wp(3059, 3376, 0)
local RIMMINGTON = wp(2973, 3235, 0)
local VARROCK_WEST = wp(3178, 3372, 0)
local VARROCK_EAST = wp(3286, 3364, 0)
local ROCKS = {
  id.Loc.MINING_ROCK_COPPER_LARGE_BROWN,
  id.Loc.MINING_ROCK_COPPER_SMALL_BROWN_01,
  id.Loc.MINING_ROCK_COPPER_SMALL_BROWN_02,
  id.Loc.MINING_ROCK_TIN_LARGE_BROWN,
  id.Loc.MINING_ROCK_TIN_SMALL_BROWN_01,
  id.Loc.MINING_ROCK_TIN_SMALL_BROWN_02,
}
local ANVIL = id.Loc.PNR_ANVIL_MASTER
local CAVE_IN = { id.Loc.PNR_CAVE_IN_ROCKS_MULTI, id.Loc.PNR_CAVE_IN_ROCKS_4X2 }

local FAMILY_TALK = {
  "Boric, tell Doric what you thought when Doric sent you away.",
  "Boric, tell Doric what you thought of your education.",
  "Boric, tell Doric why you wanted to stay here.",
  "Boric, tell Doric what you thought of Keldagrim",
  "Doric, tell Boric what you thought when Boric was born.",
  "Doric, tell Boric why you sent him to Keldagrim.",
  "Doric, tell Boric how you felt bringing Boric up alone.",
  "Doric, tell Boric what you want Boric's future to be.",
  "Doric, tell Boric what you hoped sending him away would teach him.",
}

---@class WhatsMineIsYours: QuestHelper
local WhatsMineIsYours = QuestHelper:new("What's Mine is Yours", "WHATS_MINE_IS_YOURS")

function WhatsMineIsYours:setupZones()
  self.dwarvenMine = Zone:new(wp(3000, 9700, 0), wp(3070, 9850, 0))
  self.rimmingtonMine = Zone:new(wp(2960, 3224, 0), wp(2988, 3246, 0))
  self.varrockWestMine = Zone:new(wp(3168, 3360, 0), wp(3190, 3385, 0))
  self.varrockEastMine = Zone:new(wp(3276, 3354, 0), wp(3297, 3376, 0))
  self.undergroundWorkshop = {
    Zone:new(wp(1610, 5973, 0), wp(1650, 5999, 0)),
    Zone:new(wp(1546, 5973, 0), wp(1586, 5999, 0)),
  }
  self.workshop = Zone:new(wp(2963, 3434), wp(2952, 3444))
end

function WhatsMineIsYours:setupRequirements()
  self.oreBag = ItemRequirement:new("Ore bag", id.Obj.PNR_CONTAINER)
  self.copperOre = ItemRequirement:new("High-quality copper ore", id.Obj.PNR_COPPER_ORE)
  self.tinOre = ItemRequirement:new("High-quality tin ore", id.Obj.PNR_TIN_ORE)
  self.bar = ItemRequirement:new("High-quality bronze bar", id.Obj.PNR_BRONZE_BAR)
  self.eightBars = ItemRequirement:new("High-quality bronze bar", id.Obj.PNR_BRONZE_BAR, 8)
  self.hqSword = ItemRequirement:new("High-quality bronze sword", id.Obj.PNR_BRONZE_SWORD)
  self.hqDagger = ItemRequirement:new("High-quality bronze dagger", id.Obj.PNR_BRONZE_DAGGER)
  self.finishedSword = ItemRequirement:new("Finished bronze sword", id.Obj.PNR_BRONZE_SWORD_FINISH)
  self.finishedDagger = ItemRequirement:new("Finished bronze dagger", id.Obj.PNR_BRONZE_DAGGER_FINISH)
  self.platebody = ItemRequirement:new("Ornamental platebody", id.Obj.PNR_ARMOUR_1)
  self.chainbody = ItemRequirement:new("Ornamental chainbody", id.Obj.PNR_ARMOUR_2)
  self.sign = ItemRequirement:new("Shop sign", id.Obj.PNR_SIGN)

  self.copperOnGround = GroundItemReq:new(id.Obj.PNR_COPPER_ORE)
  self.tinOnGround = GroundItemReq:new(id.Obj.PNR_TIN_ORE)

  self.smithing = SkillRequirement:new(SkillType.SMITHING, 5)

  self.nearTheLadder = DistanceRequirement:nearer("Near the Ice Mountain ladder", LADDER, STAIRS)

  self.inTheDwarvenMine = ZoneRequirement:new(self.dwarvenMine, false, "In the Dwarven Mine")
  self.inRimmingtonMine = ZoneRequirement:new(self.rimmingtonMine, false, "In the Rimmington mine")
  self.inVarrockWestMine = ZoneRequirement:new(self.varrockWestMine, false, "In the Varrock west mine")
  self.inVarrockEastMine = ZoneRequirement:new(self.varrockEastMine, false, "In the Varrock east mine")
  self.inTheWorkshop = ZoneRequirement:new(self.workshop, false, "In Doric's workshop")
  self.inTheUndergroundWorkshop = ZoneRequirement:new(self.undergroundWorkshop, false, "In Doric's underground workshop")

  self.dwarvenOreFound = VarRequirement:new("PNR_COLLECTED_ORE1", 1)
  self.varrockWestOreFound = VarRequirement:new("PNR_COLLECTED_ORE2", 1)
  self.varrockEastOreFound = VarRequirement:new("PNR_COLLECTED_ORE3", 1)
  self.rimmingtonOreFound = VarRequirement:new("PNR_COLLECTED_ORE4", 1)
  self.rockCleared = VarRequirement:new("PNR_ROCK_CLEARED", 1)

  self.graduationTold = DialogRequirement:new({ "finish with Honours" }, true, true)
  self.kittensTold = DialogRequirement:new({ "just so cute" }, true, true)

  self.livingRockAlive = NPCRequirement:new("Living rock creature", id.NPC.PNR_LIVING_ROCK_CREATURE)

  self.notOreBag = Logic.NOT(self.oreBag)
  self.allOres = Logic.AND(self.dwarvenOreFound, self.rimmingtonOreFound, self.varrockWestOreFound, self.varrockEastOreFound)
  self.itemsHeld = Logic.AND(self.platebody, self.chainbody, self.sign)
  self.itemsHanded = Logic.AND(
    VarRequirement:new("PNR_ARMOUR_1_MADE", 1),
    VarRequirement:new("PNR_ARMOUR_2_MADE", 1),
    VarRequirement:new("PNR_SIGN_MADE", 1)
  )
  self.smithingBegun = Logic.OR(self.platebody, self.chainbody, self.sign)
end

function WhatsMineIsYours:setupSteps()
  self.getOreBag = Step:new(self, "Grab your ore bag from the bank. If you've lost it, you can reclaim it from Doric.")
    :setVisibleWhen(self.notOreBag)
  local function withOreBag(s) return ConditionalStep:gated(self, self.notOreBag, self.getOreBag)(s) end

  self.talkToDoric = NpcStep:new(self, "Talk to Doric in his hut north of Falador.", id.NPC.DORIC, DORIC)
    :addDialogStep("Don't worry, I'll help you.")
    :addDialogStep("Accept Quest")

  self.climbTheLadder = LocStep:new(
    self,
    "Climb down the ladder on the east side of Ice Mountain, by the Invention Guild, into the Dwarven Mine.",
    id.Loc.ICEMT_MINE_LADDER_TOP,
    LADDER
  )
  self.takeTheStairs =
    LocStep:new(self, "Go down the stairs in north-east Falador into the Dwarven Mine.", id.Loc.ICEMT_MINE_STAIRS_TOP, STAIRS)
  self.mineTheDwarvenMine = LocStep:new(self, "Mine any rock in the Dwarven Mine.", ROCKS, wp(3034, 9813, 0)):allowMultipleHighlights(true)
  self.killLivingRock = NpcStep:new(self, "Kill the living rock creature.", id.NPC.PNR_LIVING_ROCK_CREATURE)
  self.pickUpCopper = ObjStep:new(self, "Pick up the high quality copper ore.", id.Obj.PNR_COPPER_ORE)

  self.dwarvenMineOre = ConditionalStep:new(self, self.takeTheStairs)
  self.dwarvenMineOre:addStep(self.copperOnGround, self.pickUpCopper)
  self.dwarvenMineOre:addStep(self.livingRockAlive, self.killLivingRock)
  self.dwarvenMineOre:addStep(self.inTheDwarvenMine, self.mineTheDwarvenMine)
  self.dwarvenMineOre:addStep(self.nearTheLadder, self.climbTheLadder)

  self.goToRimmington =
    DetailedStep:new(self, "Go to the Rimmington mine, north-east of the town. A cutscene plays on its edge.", RIMMINGTON)
  self.mineRimmington = LocStep:new(self, "Mine any rock here.", ROCKS, RIMMINGTON):allowMultipleHighlights(true)
  self.goOutDwarvenMine =
    LocStep:new(self, "Go out of the dwarven mine via the ladder, or by teleporting to Port Sarim.", id.Loc.ESS002_LADDER)
  self.goToRimmington:addSubSteps(self.goOutDwarvenMine)

  self.rimmingtonOre = ConditionalStep:new(self, self.goToRimmington)
  self.killLivingRock2 = self.killLivingRock:copy()
  self.pickUpTin = ObjStep:new(self, "Pick up the high quality tin ore.", id.Obj.PNR_TIN_ORE)
  self.rimmingtonOre:addStep(Logic.AND(self.inRimmingtonMine, self.livingRockAlive), self.killLivingRock2)
  self.rimmingtonOre:addStep(self.tinOnGround, self.pickUpTin)
  self.rimmingtonOre:addStep(self.inTheDwarvenMine, self.goOutDwarvenMine)
  self.rimmingtonOre:addStep(self.inRimmingtonMine, self.mineRimmington)

  self.goToVarrockWest = DetailedStep:new(self, "Go to the Varrock west mine, south-west of the city.", VARROCK_WEST)
  self.mineVarrockWest = LocStep:new(self, "Mine any rock here.", ROCKS, VARROCK_WEST):allowMultipleHighlights(true)
  self.killLivingRock3 = self.killLivingRock:copy()
  self.pickUpCopper2 = self.pickUpCopper:copy()
  self.varrockWestOre = ConditionalStep:new(self, self.goToVarrockWest)
  self.varrockWestOre:addStep(Logic.AND(self.inVarrockWestMine, self.livingRockAlive), self.killLivingRock3)
  self.varrockWestOre:addStep(self.copperOnGround, self.pickUpCopper2)
  self.varrockWestOre:addStep(self.inVarrockWestMine, self.mineVarrockWest)

  self.goToVarrockEast = DetailedStep:new(self, "Go to the Varrock east mine, south-east of the city.", VARROCK_EAST)
  self.mineVarrockEast = LocStep:new(self, "Mine any rock here.", ROCKS, VARROCK_EAST):allowMultipleHighlights(true)
  self.killLivingRock4 = self.killLivingRock:copy()
  self.pickUpTin2 = self.pickUpTin:copy()
  self.varrockEastOre = ConditionalStep:new(self, self.goToVarrockEast)
  self.varrockEastOre:addStep(Logic.AND(self.inVarrockEastMine, self.livingRockAlive), self.killLivingRock4)
  self.varrockEastOre:addStep(self.tinOnGround, self.pickUpTin2)
  self.varrockEastOre:addStep(self.inVarrockEastMine, self.mineVarrockEast)

  self.findTheOres = ConditionalStep:new(self, withOreBag(self.varrockEastOre))
  self.findTheOres:addStep(Logic.NOT(self.dwarvenOreFound), withOreBag(self.dwarvenMineOre))
  self.findTheOres:addStep(Logic.NOT(self.rimmingtonOreFound), withOreBag(self.rimmingtonOre))
  self.findTheOres:addStep(Logic.NOT(self.varrockWestOreFound), withOreBag(self.varrockWestOre))

  self.returnToDoric = NpcStep:new(self, "Return to Doric with the four ores. The Falador lodestone is close.", id.NPC.DORIC, DORIC)
  self.findTheOres:addStep(self.allOres, self.returnToDoric)

  self.withdrawTheOres = DetailedStep
    :new(self, "Withdraw the ores from the ore bag.", nil, self.oreBag:copy():setHighlightInInventory(true))
    :addRequirements(FreeInvSlotReq:new(4))
    :addDialogStep("Ore")
  self.smeltTheBars = LocStep:new(
    self,
    "Smelt the ores into two high-quality bronze bars at Doric's furnace, in the south-west corner.",
    id.Loc.PNR_FORGE_SHIELD_1X2,
    wp(2958, 3436, 0),
    self.copperOre,
    self.tinOre
  ):addDialogStep("Yes")
  local function smithOnTheAnvil(text, product) return LocStep:new(self, text, ANVIL, wp(2962, 3439, 0), self.bar):makes(product) end

  self.smithTheSword = smithOnTheAnvil("Smith a high-quality bronze sword on Doric's anvil.", id.Obj.PNR_BRONZE_SWORD)
  self.smithTheDagger = smithOnTheAnvil("Smith a high-quality bronze dagger on Doric's anvil.", id.Obj.PNR_BRONZE_DAGGER)
  self.showDoricTheWeapons = NpcStep:new(self, "Show Doric the weapons.", id.NPC.DORIC, DORIC, self.hqSword, self.hqDagger)

  self.talkToAksel = NpcStep:new(
    self,
    "Take the weapons to Aksel at the Artisans' Workshop in south-east Falador for finishing.",
    id.NPC.ARTISAN_AKSEL,
    wp(3037, 3343, 0),
    self.hqSword,
    self.hqDagger
  ):addDialogStep("Doric sent me here with these weapons.")

  self.reclaimDoric = NpcStep:new(self, "Go back to Doric to reclaim your lost weapons.", id.NPC.DORIC, DORIC)
    :addDialogStep("What did you need me to do again")

  self.talkToAkselWithReclaim = ConditionalStep:gated(self, Logic.NAND(self.hqSword, self.hqDagger), self.reclaimDoric)(self.talkToAksel)

  self.reclaimAksel = NpcStep:new(self, "Go back to Aksel to reclaim your lost weapons.", id.NPC.ARTISAN_AKSEL, wp(3037, 3343, 0))
    :addDialogStep("I lost those weapons")

  self.talkToCerlyn = NpcStep:new(
    self,
    "Talk to Squire Cerlyn on the first floor of the White Knights' Castle west tower.",
    id.NPC.PNR_SQUIRE,
    wp(2960, 3339, 1),
    self.finishedSword,
    self.finishedDagger
  )
  self.talkToCerlynWithReclaim =
    ConditionalStep:gated(self, Logic.NAND(self.finishedSword, self.finishedDagger), self.reclaimAksel)(self.talkToCerlyn)

  self.smithSwords = ConditionalStep:new(self, self.withdrawTheOres)
  self.smithSwords:addStep(Logic.NOT(self.inTheWorkshop), self.returnToDoric)
  self.smithSwords:addStep(Logic.AND(self.hqSword, self.hqDagger), self.showDoricTheWeapons)
  self.smithSwords:addStep(Logic.AND(self.bar, Logic.NOT(self.hqSword)), self.smithTheSword)
  self.smithSwords:addStep(self.bar, self.smithTheDagger)
  self.smithSwords:addStep(Logic.AND(self.copperOre, self.tinOre), self.smeltTheBars)

  self.watchCutscene = self.talkToCerlyn:copy():setText("Watch the cutscene")

  self.reconcile = NpcStep
    :new(
      self,
      "Guide the talk between Doric and Boric. Pick the lines that get them to open up, not the ones that dig at each other. Talk to Doric to try again.",
      id.NPC.DORIC,
      DORIC
    )
    :addDialogStep(table.unpack(FAMILY_TALK))
    :addDialogStepWithExclusion("Boric, tell Doric about your graduation.", self.graduationTold)
    :addDialogStepWithExclusion("Boric, tell Doric what you think about kittens.", self.kittensTold)

  self.becomePartners = NpcStep:new(self, "Talk to Doric and become a business partner.", id.NPC.DORIC, DORIC):addDialogStep("I'd love to.")

  self.getTheBars = NpcStep:new(
    self,
    "Take the high-quality bronze bars. Boric has more if you run short.",
    id.NPC.PNR_BORIC_SURFACE_MULTI,
    DORIC,
    FreeInvSlotReq:new(8)
  ):addDialogStep("Yes.")

  local moreBars = " Boric has more bars if you need them."
  self.smithThePlatebody = smithOnTheAnvil("Smith the ornamental platebody on the anvil." .. moreBars, id.Obj.PNR_ARMOUR_1)
  self.smithTheChainbody = smithOnTheAnvil("Smith the ornamental chainbody on the anvil." .. moreBars, id.Obj.PNR_ARMOUR_2)
  self.smithTheSign = smithOnTheAnvil("Smith the shop sign on the anvil." .. moreBars, id.Obj.PNR_SIGN)
  self.smithTheItems = ConditionalStep:new(self, self.smithTheSign)
  self.smithTheItems:addStep(Logic.NOT(self.platebody), self.smithThePlatebody)
  self.smithTheItems:addStep(Logic.NOT(self.chainbody), self.smithTheChainbody)

  self.giveDoricTheItems = NpcStep:new(self, "Give Doric the three items.", id.NPC.DORIC, DORIC, self.platebody, self.chainbody, self.sign)
    :addDialogStep("Yes, I have them here.")
  self.climbDownToTheWorkshop =
    LocStep:new(self, "Climb down the stairs in the north of Doric's hut.", id.Loc.PNR_DORIC_FORGE_STEPS_CLICKZONE, wp(2958, 3444, 0))
  self.mineTheCaveIn = LocStep:new(self, "Mine the rocks blocking the workshop.", CAVE_IN, wp(1633, 5985, 0)):allowMultipleHighlights(true)
  self.clearTheWorkshop = ConditionalStep:new(self, self.climbDownToTheWorkshop)
  self.clearTheWorkshop:addStep(self.inTheUndergroundWorkshop, self.mineTheCaveIn)
  self.climbUpToDoric = LocStep:new(self, "Climb the stairs back up to Doric.", id.Loc.PNR_LADDER_DUMMY)
  self.openingCeremony = NpcStep:new(self, "Talk to Doric for the opening ceremony.", id.NPC.DORIC, DORIC)
  self.openingCeremony:addSubSteps(self.climbUpToDoric)

  self.finishTheQuest = ConditionalStep:new(self, self.openingCeremony)
  self.finishTheQuest:addStep(self.inTheUndergroundWorkshop, self.climbUpToDoric)

  self.partnerTasks = ConditionalStep:new(self, self.getTheBars)
  self.partnerTasks:addStep(Logic.AND(self.itemsHanded, self.rockCleared), self.finishTheQuest)
  self.partnerTasks:addStep(self.itemsHanded, self.clearTheWorkshop)
  self.partnerTasks:addStep(self.itemsHeld, self.giveDoricTheItems)
  self.partnerTasks:addStep(Logic.OR(self.eightBars, self.smithingBegun), self.smithTheItems)

  self.watchFinalCutscene = NpcStep:new(self, "Watch or skip the final cutscene.", id.NPC.DORIC, DORIC)
end

function WhatsMineIsYours:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.talkToDoric
  steps[4] = self.talkToDoric
  steps[5] = self.talkToDoric
  steps[6] = self.findTheOres
  steps[7] = self.returnToDoric
  steps[10] = self.smithSwords
  steps[15] = self.talkToAkselWithReclaim
  steps[20] = self.talkToCerlynWithReclaim
  steps[25] = self.watchCutscene
  steps[30] = self.reconcile
  steps[35] = self.reconcile
  steps[40] = self.becomePartners
  steps[45] = self.partnerTasks
  steps[50] = self.watchFinalCutscene

  return steps
end

function WhatsMineIsYours:getRequiredItems() return {} end
function WhatsMineIsYours:getRecommendedItems() return {} end
function WhatsMineIsYours:getSkillRequirements() return { self.smithing } end
function WhatsMineIsYours:getCombatRequirements() return {} end
function WhatsMineIsYours:getGeneralRequirements() return {} end

function WhatsMineIsYours:getSections()
  return {
    Section:new("Starting off", { self.talkToDoric }),
    Section:new("The high-quality ores", {
      self.getOreBag,
      self.climbTheLadder,
      self.takeTheStairs,
      self.mineTheDwarvenMine,
      self.killLivingRock,
      self.pickUpCopper,
      self.goToRimmington,
      self.mineRimmington,
      self.killLivingRock2,
      self.pickUpTin,
      self.goToVarrockWest,
      self.mineVarrockWest,
      self.killLivingRock3,
      self.pickUpCopper2,
      self.goToVarrockEast,
      self.mineVarrockEast,
      self.killLivingRock4,
      self.pickUpTin2,
      self.returnToDoric,
    }, { self.oreBag }),
    Section:new("Doric's order", {
      self.withdrawTheOres,
      self.smeltTheBars,
      self.smithTheSword,
      self.smithTheDagger,
      self.showDoricTheWeapons,
      self.talkToAksel,
      self.reclaimAksel,
      self.talkToCerlyn,
      self.watchCutscene,
    }, { self.oreBag }),
    Section:new("Doric & Son", {
      self.reconcile,
      self.becomePartners,
      self.getTheBars,
      self.smithThePlatebody,
      self.smithTheChainbody,
      self.smithTheSign,
      self.giveDoricTheItems,
      self.climbDownToTheWorkshop,
      self.mineTheCaveIn,
      self.openingCeremony,
      self.watchFinalCutscene,
    }),
  }
end

function WhatsMineIsYours:getRewards()
  return {
    Rewards:questPoints(1),
    Rewards:experience(SkillType.MINING, 1000),
    Rewards:experience(SkillType.SMITHING, 400),
    Rewards:item("Coins", 180, id.Obj.COINS),
    Rewards:item("Gofannon amulet", 1, id.Obj.PNR_AMULET),
    Rewards:new("Doric & Son's forge and anvil, and Doric's tasks"),
  }
end

return WhatsMineIsYours
