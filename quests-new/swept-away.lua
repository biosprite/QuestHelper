local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local MAGGIE = wp(3082, 3298, 0)
local CAULDRON = wp(3080, 3298, 0)
local AGGIE = wp(3085, 3260, 0)
local AGGIE_IN_THE_CLEARING = wp(3289, 4515, 0)
local BETTY = wp(3012, 3259, 0)
local BETTYS_TRAPDOOR = wp(3015, 3257, 0)
local LOTTIE = wp(3222, 4523, 0)
local BETTYS_CHEST = wp(3220, 4525, 0)
local BETTYS_LADDER = wp(3220, 4522, 0)
local HETTY = wp(2968, 3206, 0)
local HETTYS_TRAPDOOR = wp(2968, 3201, 0)
local GUS = wp(3167, 4516, 0)
local HETTYS_LADDER = wp(3165, 4514, 0)
local WEST_CRATE = wp(3163, 4520, 0)
local MIDDLE_CRATE = wp(3167, 4520, 0)
local EAST_CRATE = wp(3171, 4520, 0)

local MAGGIES = { id.NPC.SWEPT_MAGGIE, id.NPC.OZAN1_SWEPT_MAGGIE_NO_ICON }
local AGGIES = { id.NPC.AGGIE, id.NPC.SWEPT_AGGIE }
local CAULDRONS = { id.Loc.SWEPT_CAULDRON, id.Loc.SWEPT_CAULDRON_PRE, id.Loc.SWEPT_CAULDRON_STIR }
local BETTYS_TRAPDOORS =
  { id.Loc.SWEPT_BETTY_TRAPDOOR, id.Loc.SWEPT_BETTYS_BASEMENT_LADDER_DEEP, id.Loc.SWEPT_BETTYS_BASEMENT_LADDER_DEEP_OPEN }
local BETTYS_CHESTS = { id.Loc.SWEPT_BETTY_CHEST, id.Loc.SWEPT_BETTYS_BASEMENT_CHEST_CLOSED, id.Loc.SWEPT_BETTYS_BASEMENT_CHEST_OPEN }
local HETTYS_TRAPDOORS =
  { id.Loc.SWEPT_HETTY_TRAPDOOR, id.Loc.SWEPT_HETTYS_PUZZLE_LADDER_DEEP, id.Loc.SWEPT_HETTYS_PUZZLE_LADDER_DEEP_OPEN }
local WEST_CRATES = { id.Loc.SWEPT_HETTY_CRATE1, id.Loc.SWEPT_HETTYS_PUZZLE_CRATE_NEWT }
local MIDDLE_CRATES = { id.Loc.SWEPT_HETTY_CRATE2, id.Loc.SWEPT_HETTYS_PUZZLE_CRATE_TOAD }
local EAST_CRATES = { id.Loc.SWEPT_HETTY_CRATE3, id.Loc.SWEPT_HETTYS_PUZZLE_CRATE_TOAD_AND_NEWT }
local RELABELLED_NEWTS = { id.Loc.SWEPT_HETTYS_PUZZLE_CRATE_NEWT_BLUE, id.Loc.SWEPT_HETTYS_PUZZLE_CRATE_NEWT_BLUE_BACK }

local BLACKBIRD, LIZARD, SPIDER, RAT = 2, 3, 4, 6
local HOLDING_PEN = { loc = id.Loc.SWEPT_BETTYS_BASEMENT_HOLDING_PEN_CLICKING_AREA, at = wp(3231, 4523, 0) }
local BLACKBIRD_PEN = { loc = id.Loc.SWEPT_BETTYS_BASEMENT_RAVEN_PEN_CLICKING_AREA, at = wp(3231, 4513, 0) }
local RAT_PEN = { loc = id.Loc.SWEPT_BETTYS_BASEMENT_RAT_PEN_CLICKING_AREA, at = wp(3240, 4513, 0) }
local SPIDER_PEN = { loc = id.Loc.SWEPT_BETTYS_BASEMENT_SPIDER_PEN_CLICKING_AREA, at = wp(3231, 4504, 0) }
local LIZARD_PEN = { loc = id.Loc.SWEPT_BETTYS_BASEMENT_REPTILE_PEN_CLICKING_AREA, at = wp(3240, 4504, 0) }

local SAND_LINES = {}
for line, pieces in pairs({ ["03"] = "ABC", ["08"] = "ABCD", ["09"] = "ABCD", ["14"] = "ABC" }) do
  for piece in pieces:gmatch(".") do
    SAND_LINES[#SAND_LINES + 1] = id.Loc["SWEPT_AGGIES_PUZZLE_GROUND_DECOR" .. line .. piece]
  end
end

---@class SweptAway: QuestHelper
local SweptAway = QuestHelper:new("Swept Away", "SWEPT_AWAY")

function SweptAway:setupZones()
  self.clearing = Zone:new(wp(3282, 4502, 0), wp(3308, 4522, 0))
  self.bettysBasement = Zone:new(wp(3216, 4500, 0), wp(3245, 4528, 0))
  self.hettysCellar = Zone:new(wp(3158, 4510, 0), wp(3176, 4526, 0))
end

---@alias Pen { loc: integer, at: CoordGrid }

---@param chamber string A to G
---@param which integer
---@return VarRequirement
local function creature(chamber, which) return VarRequirement:player("SWEPT_CHAMBER_" .. chamber, which) end

function SweptAway:setupRequirements()
  self.broom = ItemRequirement:new("Broomstick", id.Obj.SWEPT_BROOM):setHighlightInInventory(true)
  self.slate = ItemRequirement:new("Magic slate", id.Obj.SWEPT_SLATE)
  self.wand = ItemRequirement:new("Betty's wand", id.Obj.SWEPT_WAND):setHighlightInInventory(true)
  self.newt = ItemRequirement:new("Newt", id.Obj.SWEPT_NEWT):setHighlightInInventory(true)
  self.ointment = ItemRequirement:new("Broom ointment", id.Obj.SWEPT_OINTMENT):setHighlightInInventory(true)
  self.newtLabel = ItemRequirement:new("Newt label", id.Obj.SWEPT_HETTY_LABEL_NEWTS):setHighlightInInventory(true)
  self.toadLabel = ItemRequirement:new("Toad label", id.Obj.SWEPT_HETTY_LABEL_TOADS):setHighlightInInventory(true)
  self.mixedLabel = ItemRequirement:new("Newts and toads label", id.Obj.SWEPT_HETTY_LABEL_NEWTS_AND_TOADS):setHighlightInInventory(true)
  self.blackbird = ItemRequirement:new("Blackbird", id.Obj.SWEPT_PUZZLE2_BLACKBIRD):setHighlightInInventory(true)
  self.rat = ItemRequirement:new("Rat", id.Obj.SWEPT_PUZZLE2_RAT):setHighlightInInventory(true)
  self.spider = ItemRequirement:new("Spider", id.Obj.SWEPT_PUZZLE2_SPIDER):setHighlightInInventory(true)
  self.lizard = ItemRequirement:new("Reptile", id.Obj.SWEPT_PUZZLE2_REPTILE):setHighlightInInventory(true)

  self.itemReqs = {}

  self.inTheClearing = ZoneRequirement:new(self.clearing, false, "In the witches' clearing")
  self.inBettysBasement = ZoneRequirement:new(self.bettysBasement, false, "In Betty's basement")
  self.inHettysCellar = ZoneRequirement:new(self.hettysCellar, false, "In Hetty's cellar")

  self.aggieExplained = VarRequirement:player("SWEPT_PUZZLE3_INFO", 1)
  self.fourLinesSwept = VarRequirement:player("SWEPT_PUZZLE3_LINES", 4, ">=")
  self.aggieDone = VarRequirement:player("SWEPT_PUZZLE3", 1)

  self.bettyAsked = VarRequirement:player("SWEPT_PUZZLE2_INFO", 1, ">=")
  self.creaturesSorted = VarRequirement:player("SWEPT_PUZZLE2", 1)
  self.bettyDone = VarRequirement:player("SWEPT_PUZZLE2_ENCHANT", 1)
  self.blackbirdHeld = creature("A", BLACKBIRD)
  self.ratInTheBlackbirdPen = creature("C", RAT)
  self.blackbirdHome = creature("C", BLACKBIRD)
  self.ratHome = creature("D", RAT)
  self.spiderHome = creature("F", SPIDER)
  self.lizardHome = creature("G", LIZARD)
  self.creaturesHome = Logic.OR(self.creaturesSorted, Logic.AND(self.blackbirdHome, self.ratHome, self.spiderHome, self.lizardHome))

  self.hettyAsked = DialogRequirement:new({ "I'll need a newt" }, true, true)
  self.crateSampled = VarRequirement:player("SWEPT_PUZZLE1_CRATE", 3)
  self.wrongCrateSampled = Logic.OR(VarRequirement:player("SWEPT_PUZZLE1_CRATE", 1), VarRequirement:player("SWEPT_PUZZLE1_CRATE", 2))
  self.toadDrawn = VarRequirement:player("SWEPT_CRATE_CREATURE", 1)
  self.newtDrawn = Logic.AND(self.crateSampled, Logic.NOT(self.toadDrawn))
  self.westIsToads = VarRequirement:player("SWEPT_CRATE1", 2)
  self.westIsMixed = VarRequirement:player("SWEPT_CRATE1", 3)
  self.middleIsNewts = VarRequirement:player("SWEPT_CRATE2", 1)
  self.middleIsMixed = VarRequirement:player("SWEPT_CRATE2", 3)
  self.eastIsNewts = VarRequirement:player("SWEPT_CRATE3", 1)
  self.eastIsToads = VarRequirement:player("SWEPT_CRATE3", 2)
  self.cratesLabelled = Logic.OR(
    Logic.AND(self.eastIsNewts, self.middleIsMixed, self.westIsToads),
    Logic.AND(self.eastIsToads, self.westIsMixed, self.middleIsNewts)
  )
  self.hettyDone = VarRequirement:player("SWEPT_PUZZLE1", 6, ">=")

  self.broomEnchanted = Logic.AND(self.aggieDone, self.bettyDone, self.hettyDone)
end

---@param self SweptAway
---@param text string
---@param who integer
---@param from Pen
---@param held ItemRequirement
---@param to Pen
---@return ConditionalStep
local function move(self, text, who, from, held, to)
  local s = ConditionalStep:new(self, NpcStep:new(self, text, who, from.at), text)
  s:addStep(held, LocStep:new(self, text, to.loc, to.at, held))
  return s
end

function SweptAway:setupSteps()
  self.talkToMaggie = NpcStep:new(self, "Talk to Maggie at her caravan, west of the Draynor lodestone.", MAGGIES, MAGGIE)
    :addDialogStep("Oo, something smells rather...interesting!")
    :addDialogStep("Is there any way I could help?")
    :addDialogStep("Accept Quest")
  self.takeTheBroom = NpcStep:new(self, "Take the broom from Maggie.", MAGGIES, MAGGIE):addDialogStep("Sure, I can do that for you.")

  self.talkToAggie =
    NpcStep
      :new(self, "Talk to Aggie in Draynor Village, in the house west of the bank, and let her teleport you.", AGGIES, AGGIE, self.broom)
      :addDialogStep("Talk about Swept Away.")
      :addDialogStep("Yes, I'm ready to go now.")
  self.listenToAggie = NpcStep:new(self, "Talk to Aggie about the sand pattern.", id.NPC.SWEPT_AGGIE, AGGIE_IN_THE_CLEARING)
  self.sweepTheLines = LocStep:new(
    self,
    "Sweep the four boxed lines of sand with the broomstick: the outer diagonal at the north-west end, the two lines through the middle, and the outer diagonal at the south-east end. Four small triangles are left.",
    SAND_LINES,
    wp(3295, 4512, 0),
    self.broom
  )
  self.askAggieToResetTheSand = NpcStep:new(
    self,
    "Those were the wrong four lines. Talk to Aggie and have her lay the sand out again.",
    id.NPC.SWEPT_AGGIE,
    AGGIE_IN_THE_CLEARING
  )
    :addDialogStep("Yes, please.")
    :addDialogStep("Could you return it to the original sand pattern, please?")
  self.leaveTheClearing =
    NpcStep:new(self, "The broom has Aggie's enchantment. Talk to her to go back to Draynor.", id.NPC.SWEPT_AGGIE, AGGIE_IN_THE_CLEARING)
      :addDialogStep("I'd like to go back to Draynor, please.")
  self.aggiesEnchantment = ConditionalStep:new(self, self.talkToAggie)
  self.inTheClearingSteps = ConditionalStep:new(self, self.listenToAggie)
  self.inTheClearingSteps:addStep(self.aggieDone, self.leaveTheClearing)
  self.inTheClearingSteps:addStep(self.fourLinesSwept, self.askAggieToResetTheSand)
  self.inTheClearingSteps:addStep(self.aggieExplained, self.sweepTheLines)
  self.aggiesEnchantment:addStep(self.inTheClearing, self.inTheClearingSteps)

  self.talkToBetty =
    NpcStep:new(self, "Talk to Betty in her magic shop in Port Sarim, the house in the north-west corner.", id.NPC.BETTY, BETTY, self.broom)
      :addDialogStep("Talk to Betty about Swept Away.")
  self.enterBettysTrapdoor =
    LocStep:new(self, "Go down the trapdoor in the south-east corner of Betty's shop.", BETTYS_TRAPDOORS, BETTYS_TRAPDOOR)
  self.talkToLottie = NpcStep:new(self, "Talk to Lottie in the basement.", id.NPC.SWEPT_LOTTIE, LOTTIE)
    :addDialogStep("I need to retrieve Betty's wand.")
  self.blackbirdToTheHoldingPen = move(
    self,
    "Pick up the blackbird from the middle pen and put it in the holding pen to the north.",
    id.NPC.SWEPT_BLACK_BIRD,
    BLACKBIRD_PEN,
    self.blackbird,
    HOLDING_PEN
  )
  self.ratToTheBlackbirdPen = move(
    self,
    "Pick up the rat from the spider pen and put it in the blackbird pen, the middle one.",
    id.NPC.SWEPT_RAT,
    SPIDER_PEN,
    self.rat,
    BLACKBIRD_PEN
  )
  self.spiderToTheSpiderPen = move(
    self,
    "Pick up the spider from the lizard pen and put it in the spider pen next door.",
    id.NPC.SWEPT_SPIDER,
    LIZARD_PEN,
    self.spider,
    SPIDER_PEN
  )
  self.lizardToTheLizardPen = move(
    self,
    "Pick up the lizard from the rat pen and put it in the lizard pen to the south.",
    id.NPC.SWEPT_LIZARD,
    RAT_PEN,
    self.lizard,
    LIZARD_PEN
  )
  self.ratToTheRatPen = move(
    self,
    "Pick up the rat from the blackbird pen and put it in the rat pen to the east.",
    id.NPC.SWEPT_RAT,
    BLACKBIRD_PEN,
    self.rat,
    RAT_PEN
  )
  self.blackbirdToTheBlackbirdPen = move(
    self,
    "Pick up the blackbird from the holding pen and put it back in the blackbird pen.",
    id.NPC.SWEPT_BLACK_BIRD,
    HOLDING_PEN,
    self.blackbird,
    BLACKBIRD_PEN
  )
  self.searchTheChest = LocStep:new(self, "Open and search the chest by the ladder for Betty's wand.", BETTYS_CHESTS, BETTYS_CHEST)
  self.climbBettysLadder = LocStep:new(self, "Climb the ladder back up to the shop.", id.Loc.SWEPT_BETTYS_BASEMENT_LADDER, BETTYS_LADDER)
  self.giveBettyTheWand = NpcStep:new(self, "Give Betty her wand and she enchants the broom.", id.NPC.BETTY, BETTY, self.wand)
    :addDialogStep("Talk to Betty about Swept Away.")
  self.sortTheCreatures = ConditionalStep:new(self, self.blackbirdToTheHoldingPen)
  self.sortTheCreatures:addStep(self.creaturesHome, self.searchTheChest)
  self.sortTheCreatures:addStep(self.ratHome, self.blackbirdToTheBlackbirdPen)
  self.sortTheCreatures:addStep(self.lizardHome, self.ratToTheRatPen)
  self.sortTheCreatures:addStep(self.spiderHome, self.lizardToTheLizardPen)
  self.sortTheCreatures:addStep(self.ratInTheBlackbirdPen, self.spiderToTheSpiderPen)
  self.sortTheCreatures:addStep(self.blackbirdHeld, self.ratToTheBlackbirdPen)
  self.inBettysBasementSteps = ConditionalStep:new(self, self.talkToLottie)
  self.inBettysBasementSteps:addStep(Logic.OR(self.wand, self.bettyDone), self.climbBettysLadder)
  self.inBettysBasementSteps:addStep(self.slate, self.sortTheCreatures)
  self.bettysEnchantment = ConditionalStep:new(self, self.talkToBetty)
  self.bettysEnchantment:addStep(self.inBettysBasement, self.inBettysBasementSteps)
  self.bettysEnchantment:addStep(self.wand, self.giveBettyTheWand)
  self.bettysEnchantment:addStep(self.bettyAsked, self.enterBettysTrapdoor)

  self.talkToHetty = NpcStep:new(self, "Talk to Hetty in Rimmington, in the house east of the well.", id.NPC.HETTY, HETTY, self.broom)
    :addDialogStep("Talk about Swept Away.")
  self.enterHettysTrapdoor = LocStep:new(self, "Go down the trapdoor just south of Hetty's house.", HETTYS_TRAPDOORS, HETTYS_TRAPDOOR)
  self.talkToGus = NpcStep:new(self, "Talk to Gus, the delivery ghoul, and take the deal.", id.NPC.SWEPT_GUS, GUS)
    :addDialogStep("It's a deal.")
  self.askGusToReset = NpcStep
    :new(
      self,
      "That was not the crate labelled newts and toads, so nothing can be worked out from it. Ask Gus to put everything back and start again.",
      id.NPC.SWEPT_GUS,
      GUS
    )
    :addDialogStep("Can you put everything back to how it was originally?")
    :addDialogStep("Yes, please.")
  self.sampleTheEastCrate = LocStep:new(
    self,
    "Take one creature out of the east crate only, the one labelled newts and toads. Every label is wrong, so that crate holds just one kind. If you open any other crate, ask Gus to put everything back.",
    EAST_CRATES,
    EAST_CRATE
  )
  self.labelTheEastCrateNewts =
    LocStep:new(self, "A newt came out, so the east crate holds newts. Put the newt label on it.", EAST_CRATES, EAST_CRATE, self.newtLabel)
  self.labelTheMiddleCrateMixed = LocStep:new(
    self,
    "The middle crate says toads and is not, so it is the mixed one. Put the newts and toads label on it.",
    MIDDLE_CRATES,
    MIDDLE_CRATE,
    self.mixedLabel
  )
  self.labelTheWestCrateToads =
    LocStep:new(self, "The west crate is the last one. Put the toad label on it.", WEST_CRATES, WEST_CRATE, self.toadLabel)
  self.labelTheEastCrateToads =
    LocStep:new(self, "A toad came out, so the east crate holds toads. Put the toad label on it.", EAST_CRATES, EAST_CRATE, self.toadLabel)
  self.labelTheWestCrateMixed = LocStep:new(
    self,
    "The west crate says newts and is not, so it is the mixed one. Put the newts and toads label on it.",
    WEST_CRATES,
    WEST_CRATE,
    self.mixedLabel
  )
  self.labelTheMiddleCrateNewts =
    LocStep:new(self, "The middle crate is the last one. Put the newt label on it.", MIDDLE_CRATES, MIDDLE_CRATE, self.newtLabel)
  self.takeANewtFromTheEastCrate = LocStep:new(self, "Take a newt from the east crate, the newts crate.", RELABELLED_NEWTS, EAST_CRATE)
    :addCoords(EAST_CRATE)
  self.takeANewtFromTheMiddleCrate =
    LocStep:new(self, "Take a newt from the middle crate, the newts crate.", RELABELLED_NEWTS, MIDDLE_CRATE):addCoords(MIDDLE_CRATE)
  self.climbHettysLadder = LocStep:new(self, "Climb the ladder back up.", id.Loc.SWEPT_HETTYS_PUZZLE_LADDER, HETTYS_LADDER)
  self.giveHettyTheNewt = NpcStep:new(self, "Give Hetty the newt for her ointment.", id.NPC.HETTY, HETTY, self.newt)
    :addDialogStep("Talk about Swept Away.")
  self.useTheOintment = DetailedStep:new(self, "Use the broom ointment on the broomstick.", nil, self.ointment, self.broom)
  self.newtCrate = ConditionalStep:new(self, self.labelTheEastCrateNewts)
  self.newtCrate:addStep(self.cratesLabelled, self.takeANewtFromTheEastCrate)
  self.newtCrate:addStep(Logic.AND(self.eastIsNewts, self.middleIsMixed), self.labelTheWestCrateToads)
  self.newtCrate:addStep(self.eastIsNewts, self.labelTheMiddleCrateMixed)
  self.toadCrate = ConditionalStep:new(self, self.labelTheEastCrateToads)
  self.toadCrate:addStep(self.cratesLabelled, self.takeANewtFromTheMiddleCrate)
  self.toadCrate:addStep(Logic.AND(self.eastIsToads, self.westIsMixed), self.labelTheMiddleCrateNewts)
  self.toadCrate:addStep(self.eastIsToads, self.labelTheWestCrateMixed)
  self.inHettysCellarSteps = ConditionalStep:new(self, self.talkToGus)
  self.inHettysCellarSteps:addStep(Logic.OR(self.newt, self.hettyDone), self.climbHettysLadder)
  self.inHettysCellarSteps:addStep(self.wrongCrateSampled, self.askGusToReset)
  self.inHettysCellarSteps:addStep(self.newtDrawn, self.newtCrate)
  self.inHettysCellarSteps:addStep(self.toadDrawn, self.toadCrate)
  self.inHettysCellarSteps:addStep(self.mixedLabel, self.sampleTheEastCrate)
  self.hettysEnchantment = ConditionalStep:new(self, self.talkToHetty)
  self.hettysEnchantment:addStep(self.inHettysCellar, self.inHettysCellarSteps)
  self.hettysEnchantment:addStep(self.ointment, self.useTheOintment)
  self.hettysEnchantment:addStep(self.newt, self.giveHettyTheNewt)
  self.hettysEnchantment:addStep(self.hettyAsked, self.enterHettysTrapdoor)

  self.returnToMaggie = NpcStep:new(self, "The broom carries all three enchantments. Take it back to Maggie.", MAGGIES, MAGGIE, self.broom)
    :addDialogStep("I have good news for you.")
    :addDialogStep("Of course I could.")
  self.enchantTheBroom = ConditionalStep:new(self, self.aggiesEnchantment)
  self.enchantTheBroom:addStep(Logic.NOT(self.broom), self.takeTheBroom)
  self.enchantTheBroom:addStep(self.inTheClearing, self.aggiesEnchantment)
  self.enchantTheBroom:addStep(self.inBettysBasement, self.bettysEnchantment)
  self.enchantTheBroom:addStep(self.inHettysCellar, self.hettysEnchantment)
  self.enchantTheBroom:addStep(self.broomEnchanted, self.returnToMaggie)
  self.enchantTheBroom:addStep(Logic.NOT(self.aggieDone), self.aggiesEnchantment)
  self.enchantTheBroom:addStep(Logic.NOT(self.bettyDone), self.bettysEnchantment)
  self.enchantTheBroom:addStep(Logic.NOT(self.hettyDone), self.hettysEnchantment)

  self.stirTheCauldron = LocStep:new(self, "Stir Maggie's cauldron with the broomstick.", CAULDRONS, CAULDRON, self.broom)
  self.talkToMaggieAgain = NpcStep:new(self, "Talk to Maggie for your bowl and the goulash.", MAGGIES, MAGGIE)
    :addDialogStep("I've stirred the cauldron for you.")
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function SweptAway:loadSteps()
  local steps = {}
  steps[0] = self.talkToMaggie
  steps[5] = self.enchantTheBroom
  steps[10] = self.enchantTheBroom
  steps[15] = self.enchantTheBroom
  steps[20] = self.enchantTheBroom
  steps[25] = self.enchantTheBroom
  steps[30] = self.stirTheCauldron
  steps[35] = self.talkToMaggieAgain
  steps[40] = self.talkToMaggieAgain
  steps[45] = self.talkToMaggieAgain
  steps[50] = self.questComplete

  return steps
end

function SweptAway:getRequiredItems() return self.itemReqs end
function SweptAway:getRecommendedItems() return {} end
function SweptAway:getSkillRequirements() return {} end
function SweptAway:getCombatRequirements() return {} end
function SweptAway:getGeneralRequirements() return {} end

function SweptAway:getSections()
  return {
    Section:new("Maggie's broom", { self.talkToMaggie, self.takeTheBroom }),
    Section:new(
      "Aggie and the sand",
      { self.talkToAggie, self.listenToAggie, self.sweepTheLines, self.askAggieToResetTheSand, self.leaveTheClearing }
    ),
    Section:new("Betty and the menagerie", {
      self.talkToBetty,
      self.enterBettysTrapdoor,
      self.talkToLottie,
      self.blackbirdToTheHoldingPen,
      self.ratToTheBlackbirdPen,
      self.spiderToTheSpiderPen,
      self.lizardToTheLizardPen,
      self.ratToTheRatPen,
      self.blackbirdToTheBlackbirdPen,
      self.searchTheChest,
      self.climbBettysLadder,
      self.giveBettyTheWand,
    }),
    Section:new("Hetty and the crates", {
      self.talkToHetty,
      self.enterHettysTrapdoor,
      self.talkToGus,
      self.sampleTheEastCrate,
      self.askGusToReset,
      self.labelTheEastCrateNewts,
      self.labelTheMiddleCrateMixed,
      self.labelTheWestCrateToads,
      self.labelTheEastCrateToads,
      self.labelTheWestCrateMixed,
      self.labelTheMiddleCrateNewts,
      self.takeANewtFromTheEastCrate,
      self.takeANewtFromTheMiddleCrate,
      self.climbHettysLadder,
      self.giveHettyTheNewt,
      self.useTheOintment,
    }),
    Section:new("The good stuff", { self.returnToMaggie, self.stirTheCauldron, self.talkToMaggieAgain, self.questComplete }),
  }
end

function SweptAway:getRewards()
  return {
    Rewards.questPoints(2),
    Rewards.item("Broomstick", 1, id.Obj.SWEPT_BROOM),
    Rewards.unlock("Ten bowls of goulash, each worth ten times a skill's level in experience"),
  }
end

return SweptAway
