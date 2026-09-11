local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local ORES_CHECKED = 10
local WEAPONS_SHOWN = 15
local BORIC_HOME = 35
local MADE_UP = 40
local PARTNERS = 45
local ITEMS_HANDED = 50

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
local ANVILS = { id.Loc.PNR_ANVIL_MASTER, id.Loc.PNR_ANVIL }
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

---Met while the first of two ways down is the nearer one, so the step points at whichever you are
---actually closer to rather than at a fixed one.
---
---A subclass, not a `_check` assigned onto an instance: the field is protected and that shape is
---the mixin Jos turned down for steps.
---@class NearerOf: Requirement
---@field private _near CoordGrid
---@field private _far CoordGrid
local NearerOf = setmetatable({}, Requirement)
NearerOf.__index = NearerOf

---@generic T
---@param self T
---@param text string
---@param near CoordGrid the one being met means you are closer to
---@param far CoordGrid the one it is measured against
---@return T
function NearerOf:new(text, near, far)
  local r = Requirement.new(self, text)
  r._near, r._far = near, far
  return r
end

---Squared distances, since only which is smaller matters and the root would not change that.
function NearerOf:_check()
  if not Player.IsAvailable() then return false end
  local me = Player.GetEntity()
  local at = me and me.coordGrid
  if at == nil then return false end
  local near = (at.x - self._near.x) ^ 2 + (at.z - self._near.z) ^ 2
  local far = (at.x - self._far.x) ^ 2 + (at.z - self._far.z) ^ 2
  return near <= far
end

function NearerOf:indeterminate() return not Player.IsAvailable() end

local NearerTheLadder = NearerOf:new("Nearer the Ice Mountain ladder", LADDER, STAIRS)

---@class WhatsMineIsYours: QuestHelper
local WhatsMineIsYours = QuestHelper:new("What's Mine is Yours", "WHATS_MINE_IS_YOURS")

function WhatsMineIsYours:setupZones()
  self.dwarvenMine = Zone:new(wp(3000, 9700, 0), wp(3070, 9850, 0))
  self.rimmingtonMine = Zone:new(wp(2960, 3224, 0), wp(2988, 3246, 0))
  self.varrockWestMine = Zone:new(wp(3168, 3360, 0), wp(3190, 3385, 0))
  self.varrockEastMine = Zone:new(wp(3276, 3354, 0), wp(3297, 3376, 0))
  self.workshop = Zone:new(wp(1616, 5976, 0), wp(1647, 6003, 0))
end

function WhatsMineIsYours:setupRequirements()
  self.oreBag = ItemRequirement:new("Ore bag", id.Obj.PNR_CONTAINER):setHighlightInInventory(true)
  self.map = ItemRequirement:new("Mining sites map", id.Obj.PNR_MAP):setHighlightInInventory(true)
  self.copperOre = ItemRequirement:new("High-quality copper ore", id.Obj.PNR_COPPER_ORE):setHighlightInInventory(true)
  self.tinOre = ItemRequirement:new("High-quality tin ore", id.Obj.PNR_TIN_ORE):setHighlightInInventory(true)
  self.bar = ItemRequirement:new("High-quality bronze bar", id.Obj.PNR_BRONZE_BAR):setHighlightInInventory(true)
  self.eightBars = ItemRequirement:new("High-quality bronze bar", id.Obj.PNR_BRONZE_BAR, 8):setHighlightInInventory(true)
  self.hqSword = ItemRequirement:new("High-quality bronze sword", id.Obj.PNR_BRONZE_SWORD):setHighlightInInventory(true)
  self.hqDagger = ItemRequirement:new("High-quality bronze dagger", id.Obj.PNR_BRONZE_DAGGER):setHighlightInInventory(true)
  self.finishedSword = ItemRequirement:new("Finished bronze sword", id.Obj.PNR_BRONZE_SWORD_FINISH):setHighlightInInventory(true)
  self.finishedDagger = ItemRequirement:new("Finished bronze dagger", id.Obj.PNR_BRONZE_DAGGER_FINISH):setHighlightInInventory(true)
  self.platebody = ItemRequirement:new("Ornamental platebody", id.Obj.PNR_ARMOUR_1):setHighlightInInventory(true)
  self.chainbody = ItemRequirement:new("Ornamental chainbody", id.Obj.PNR_ARMOUR_2):setHighlightInInventory(true)
  self.sign = ItemRequirement:new("Shop sign", id.Obj.PNR_SIGN):setHighlightInInventory(true)

  self.smithing = SkillRequirement:new(SkillType.SMITHING, 5)

  self.nearerTheLadder = NearerTheLadder
  self.inTheDwarvenMine = ZoneRequirement:new(self.dwarvenMine, false, "In the Dwarven Mine")
  self.inRimmingtonMine = ZoneRequirement:new(self.rimmingtonMine, false, "In the Rimmington mine")
  self.inVarrockWestMine = ZoneRequirement:new(self.varrockWestMine, false, "In the Varrock west mine")
  self.inVarrockEastMine = ZoneRequirement:new(self.varrockEastMine, false, "In the Varrock east mine")
  self.inTheWorkshop = ZoneRequirement:new(self.workshop, false, "In Doric's underground workshop")
  self.dwarvenOreFound = VarRequirement:new("PNR_COLLECTED_ORE1", 1)
  self.varrockWestOreFound = VarRequirement:new("PNR_COLLECTED_ORE2", 1)
  self.varrockEastOreFound = VarRequirement:new("PNR_COLLECTED_ORE3", 1)
  self.rimmingtonOreFound = VarRequirement:new("PNR_COLLECTED_ORE4", 1)
  self.allOres = Logic.AND(self.dwarvenOreFound, self.rimmingtonOreFound, self.varrockWestOreFound, self.varrockEastOreFound)
  self.oresChecked = VarRequirement:new("PNR_QUEST", ORES_CHECKED, ">=")
  self.weaponsShown = VarRequirement:new("PNR_QUEST", WEAPONS_SHOWN, ">=")
  self.boricHome = VarRequirement:new("PNR_QUEST", BORIC_HOME, ">=")
  self.madeUp = VarRequirement:new("PNR_QUEST", MADE_UP, ">=")
  self.partners = VarRequirement:new("PNR_QUEST", PARTNERS, ">=")
  self.graduationTold = DialogRequirement:new({ "finish with Honours" }, true, true)
  self.kittensTold = DialogRequirement:new({ "just so cute" }, true, true)
  self.itemsHeld = Logic.AND(self.platebody, self.chainbody, self.sign)
  self.itemsHanded = VarRequirement:new("PNR_QUEST", ITEMS_HANDED, ">=")
  self.smithingBegun = Logic.OR(self.platebody, self.chainbody, self.sign)
  self.rockCleared = VarRequirement:new("PNR_ROCK_CLEARED", 1)
end

function WhatsMineIsYours:setupSteps()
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
  self.mineTheDwarvenMine = LocStep:new(
    self,
    "Mine any rock in the Dwarven Mine. A living rock brawler wakes up: kill it and pick up the high-quality ore it drops.",
    ROCKS,
    wp(3034, 9813, 0)
  )
  self.dwarvenMineOre = ConditionalStep:new(self, self.takeTheStairs)
  self.dwarvenMineOre:addStep(self.inTheDwarvenMine, self.mineTheDwarvenMine)
  self.dwarvenMineOre:addStep(self.nearerTheLadder, self.climbTheLadder)
  self.goToRimmington =
    DetailedStep:new(self, "Go to the Rimmington mine, south-east of the town. A cutscene plays on its edge.", RIMMINGTON)
  self.mineRimmington =
    LocStep:new(self, "Mine any rock here. Kill the living rock brawler that wakes up and pick up its ore.", ROCKS, RIMMINGTON)
  self.rimmingtonOre = ConditionalStep:new(self, self.goToRimmington)
  self.rimmingtonOre:addStep(self.inRimmingtonMine, self.mineRimmington)
  self.goToVarrockWest = DetailedStep:new(self, "Go to the Varrock west mine, south-west of the city.", VARROCK_WEST)
  self.mineVarrockWest = LocStep:new(
    self,
    "Mine any rock here. Kill the living rock brawler that wakes up and pick up its ore, and the broken anvil amulet.",
    ROCKS,
    VARROCK_WEST
  )
  self.varrockWestOre = ConditionalStep:new(self, self.goToVarrockWest)
  self.varrockWestOre:addStep(self.inVarrockWestMine, self.mineVarrockWest)
  self.goToVarrockEast = DetailedStep:new(self, "Go to the Varrock east mine, south-east of the city.", VARROCK_EAST)
  self.mineVarrockEast = LocStep:new(
    self,
    "Mine any rock here. Kill the living rock brawler that wakes up and pick up its ore, and the wizard's diary.",
    ROCKS,
    VARROCK_EAST
  )
  self.varrockEastOre = ConditionalStep:new(self, self.goToVarrockEast)
  self.varrockEastOre:addStep(self.inVarrockEastMine, self.mineVarrockEast)
  self.findTheOres = ConditionalStep:new(self, self.varrockEastOre)
  self.findTheOres:addStep(Logic.NOT(self.dwarvenOreFound), self.dwarvenMineOre)
  self.findTheOres:addStep(Logic.NOT(self.rimmingtonOreFound), self.rimmingtonOre)
  self.findTheOres:addStep(Logic.NOT(self.varrockWestOreFound), self.varrockWestOre)
  self.returnToDoric = NpcStep:new(self, "Return to Doric with the four ores. The Falador lodestone is close.", id.NPC.DORIC, DORIC)

  self.withdrawTheOres = DetailedStep:new(self, "Withdraw the ores from the ore bag.", DORIC, self.oreBag)
  self.smeltTheBars = LocStep:new(
    self,
    "Smelt the ores into two high-quality bronze bars at Doric's furnace, in the south-west corner.",
    id.Loc.PNR_FORGE_SHIELD_1X2,
    wp(2958, 3436, 0),
    self.copperOre,
    self.tinOre
  ):addDialogStep("Yes")
  self.smithTheWeapons = LocStep:new(
    self,
    "Smith a high-quality bronze sword and a high-quality bronze dagger on Doric's anvil.",
    ANVILS,
    wp(2962, 3439, 0),
    self.bar
  )
  self.showDoricTheWeapons = NpcStep:new(self, "Show Doric the weapons.", id.NPC.DORIC, DORIC, self.hqSword, self.hqDagger)
  self.talkToAksel = NpcStep:new(
    self,
    "Take the weapons to Aksel at the Artisans' Workshop in south-east Falador for finishing.",
    id.NPC.ARTISAN_AKSEL_TUTORIAL,
    wp(3037, 3343, 0),
    self.hqSword,
    self.hqDagger
  ):addDialogStep("Doric sent me here with these weapons.")
  self.talkToCerlyn = NpcStep:new(
    self,
    "Talk to Squire Cerlyn on the first floor of the White Knights' Castle west tower.",
    id.NPC.PNR_SQUIRE,
    wp(2960, 3339, 1),
    self.finishedSword,
    self.finishedDagger
  )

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
  self.getTheBars = NpcStep
    :new(
      self,
      "Bank or drop things until eight backpack spaces are free, then take the eight high-quality bronze bars from Doric. Boric has more if you run short.",
      id.NPC.DORIC,
      DORIC,
      FreeInvSlotReq:new(8),
      self.eightBars
    )
    :addDialogStep("Yes.")
  self.smithTheItems = LocStep:new(
    self,
    "Smith the ornamental platebody, the ornamental chainbody and the shop sign on the anvil. Boric has more bars if you need them.",
    ANVILS,
    wp(2962, 3439, 0),
    self.bar
  )
  self.climbUpToDoric = LocStep:new(self, "Climb the stairs back up to Doric.", id.Loc.PNR_LADDER_DUMMY, wp(1635, 5988, 0))
  self.giveDoricTheItems = NpcStep:new(self, "Give Doric the three items.", id.NPC.DORIC, DORIC, self.platebody, self.chainbody, self.sign)
    :addDialogStep("Yes, I have them here.")
  self.handOverTheItems = ConditionalStep:new(self, self.giveDoricTheItems)
  self.handOverTheItems:addStep(self.inTheWorkshop, self.climbUpToDoric)
  self.climbDownToTheWorkshop =
    LocStep:new(self, "Climb down the stairs in the north of Doric's hut.", id.Loc.PNR_DORIC_FORGE_STEPS_CLICKZONE, wp(2958, 3444, 0))
  self.mineTheCaveIn = LocStep:new(self, "Mine the rocks blocking the workshop.", CAVE_IN, wp(1633, 5985, 0))
  self.clearTheWorkshop = ConditionalStep:new(self, self.climbDownToTheWorkshop)
  self.clearTheWorkshop:addStep(self.inTheWorkshop, self.mineTheCaveIn)
  self.finishTheQuest = NpcStep:new(self, "Talk to Doric for the opening ceremony.", id.NPC.DORIC, DORIC)

  self.helpDoric = ConditionalStep:new(self, self.findTheOres)
  self.helpDoric:addStep(Logic.AND(self.itemsHanded, self.rockCleared), self.finishTheQuest)
  self.helpDoric:addStep(self.itemsHanded, self.clearTheWorkshop)
  self.helpDoric:addStep(Logic.AND(self.partners, self.itemsHeld), self.handOverTheItems)
  self.helpDoric:addStep(Logic.AND(self.partners, Logic.OR(self.eightBars, self.smithingBegun)), self.smithTheItems)
  self.helpDoric:addStep(self.partners, self.getTheBars)
  self.helpDoric:addStep(self.madeUp, self.becomePartners)
  self.helpDoric:addStep(self.boricHome, self.reconcile)
  self.helpDoric:addStep(Logic.AND(self.finishedSword, self.finishedDagger), self.talkToCerlyn)
  self.helpDoric:addStep(self.weaponsShown, self.talkToAksel)
  self.helpDoric:addStep(Logic.AND(self.hqSword, self.hqDagger), self.showDoricTheWeapons)
  self.helpDoric:addStep(Logic.AND(self.oresChecked, self.bar), self.smithTheWeapons)
  self.helpDoric:addStep(Logic.AND(self.copperOre, self.tinOre), self.smeltTheBars)
  self.helpDoric:addStep(self.oresChecked, self.withdrawTheOres)
  self.helpDoric:addStep(self.allOres, self.returnToDoric)

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function WhatsMineIsYours:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.talkToDoric
  steps[4] = self.talkToDoric
  steps[6] = self.helpDoric
  steps[7] = self.helpDoric
  steps[10] = self.helpDoric
  steps[15] = self.helpDoric
  steps[20] = self.helpDoric
  steps[25] = self.helpDoric
  steps[30] = self.helpDoric
  steps[35] = self.helpDoric
  steps[40] = self.helpDoric
  steps[45] = self.helpDoric
  steps[50] = self.helpDoric
  steps[55] = self.questComplete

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
      self.climbTheLadder,
      self.takeTheStairs,
      self.mineTheDwarvenMine,
      self.goToRimmington,
      self.mineRimmington,
      self.goToVarrockWest,
      self.mineVarrockWest,
      self.goToVarrockEast,
      self.mineVarrockEast,
      self.returnToDoric,
    }),
    Section:new("Doric's order", {
      self.withdrawTheOres,
      self.smeltTheBars,
      self.smithTheWeapons,
      self.showDoricTheWeapons,
      self.talkToAksel,
      self.talkToCerlyn,
    }),
    Section:new("Doric & Son", {
      self.reconcile,
      self.becomePartners,
      self.getTheBars,
      self.smithTheItems,
      self.climbUpToDoric,
      self.giveDoricTheItems,
      self.climbDownToTheWorkshop,
      self.mineTheCaveIn,
      self.finishTheQuest,
      self.questComplete,
    }),
  }
end

function WhatsMineIsYours:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.experience(SkillType.MINING, 1000),
    Rewards.experience(SkillType.SMITHING, 400),
    Rewards.item("Coins", 180, id.Obj.COINS),
    Rewards.item("Gofannon amulet", 1, id.Obj.PNR_AMULET),
    Rewards.unlock("Doric & Son's forge and anvil, and Doric's tasks"),
  }
end

return WhatsMineIsYours
