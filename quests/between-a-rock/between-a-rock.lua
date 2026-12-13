-- Between a Rock..., BETWEEN_A_ROCK, DWARFROCK_QUEST

local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DistanceRequirement = require("src/requirements/distance")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone
local FreeInvSlot = require("src/requirements/freeinvslot")
local Requirement = require("src/requirements/requirement")
local ShopStep = require("src/steps/shop")

local Lodestone = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local SchematicStep = require("quests/between-a-rock/schematic-step")
local WidgetRequirement = require("src/requirements/widget")

local dwarfrock = { id.NPC.DWARFROCK_MULTI_DONDAKAN, id.NPC.DWARFROCK_DONDAKAN }
local arzinian = {
  id.NPC.DWARF_ROCK_AVATAR_WARRIOR,
  id.NPC.DWARF_ROCK_AVATAR_WARRIOR_GREEN,
  id.NPC.DWARF_ROCK_AVATAR_WARRIOR_YELLOW,
  id.NPC.DWARF_ROCK_AVATAR_ARCHER,
  id.NPC.DWARF_ROCK_AVATAR_ARCHER_GREEN,
  id.NPC.DWARF_ROCK_AVATAR_ARCHER_YELLOW,
  id.NPC.DWARF_ROCK_AVATAR_MAGE,
  id.NPC.DWARF_ROCK_AVATAR_MAGE_GREEN,
  id.NPC.DWARF_ROCK_AVATAR_MAGE_YELLOW,
}

---@class BetweenARock: QuestHelper
local BetweenARock = QuestHelper:new("Between a Rock...", "BETWEEN_A_ROCK")

function BetweenARock:setupRequirements()
  -- SKILL Requirements:
  self.miningLevel = SkillRequirement:new(SkillType.MINING, 40, true, "40 Mining")
  self.smithingLevel = SkillRequirement:new(SkillType.SMITHING, 50, true, "50 Smithing")

  self.skillReqs = { self.miningLevel, self.smithingLevel }

  -- ITEMS Needed External to Quest:
  self.bars = ItemRequirement:new("Gold Bars", id.Obj.GOLD_BAR, 4)
  self.goldbars = ItemRequirement:new("Gold bar", id.Obj.GOLD_BAR)
  self.ammoMould = ItemRequirement:new("Ammo mould", id.Obj.AMMO_MOULD):includeToolBelt("TOOLBELT_AMMO_MOULD")
  -- coins for the ammo mould
  self.mouldCoins = ItemRequirement:new("Coins", id.Obj.COINS, 5):includeMoneyPouch():hideConditioned(self.ammoMould)

  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")

  self.recommendedItems = {
    self.ammoMould,
    self.combatGear,
  }

  self.itemReqs = { self.mouldCoins, self.bars }

  -- ITEMS Acquired Durring Quest:
  self.page1 = ItemRequirement:new("Book page 1", { id.Obj.DWARF_ROCK_PAGE1, id.Obj.DWARF_ROCK_PAGEX3 })
  self.page2 = ItemRequirement:new("Book page 2", { id.Obj.DWARF_ROCK_PAGE2, id.Obj.DWARF_ROCK_PAGEX3 })
  self.page3 = ItemRequirement:new("Book page 3", { id.Obj.DWARF_ROCK_PAGE3, id.Obj.DWARF_ROCK_PAGEX3 })
  -- _PAGEX2 seems to be deprecated content

  self.dwarvenLore = ItemRequirement:new("Dwarven Lore Book", id.Obj.DWARF_ROCK_BOOK)
  self.goldBall = ItemRequirement:new("Gold Cannonball", id.Obj.DWARF_ROCK_CANNONBALL_GOLD):setHighlightInInventory(true)

  self.firstSchematic = ItemRequirement:new("First Schematic", id.Obj.DWARF_ROCK_SCHEMATIC1)
  self.secondSchematic = ItemRequirement:new("Second Schematic", id.Obj.DWARF_ROCK_SCHEMATIC2)
  self.thirdSchematic = ItemRequirement:new("Third Schematic", id.Obj.DWARF_ROCK_SCHEMATIC3)
  self.baseSchematic = ItemRequirement:new("Base Schematic", id.Obj.DWARF_ROCK_BASE_SCHEMATIC)
  self.goldHelmet = ItemRequirement:new("Gold Helmet", id.Obj.DWARF_GOLDROCK_HELMET)

  self.finishedSchematic = ItemRequirement:new("Finished Schematic", id.Obj.DWARF_ROCK_SCHEMATIC_ASSEMBLED)
  self.wearHelmet = ItemRequirement:new("Gold Helmet", id.Obj.DWARF_GOLDROCK_HELMET):equipped():setHighlightInInventory(true)
  self.freeSlots = FreeInvSlot:new(6)

  self.hasGoldOres = ItemRequirement:new("Gold ore", id.Obj.GOLD_ORE, 6)
  self.goldbar3 = ItemRequirement:new("Gold Bars", id.Obj.GOLD_BAR, 3):hideConditioned(Logic.OR(self.goldHelmet, self.wearHelmet))
  self.hasHelmet = Logic.OR(self.wearHelmet, self.goldHelmet)

  -- ZONES & Distance Checks
  self.inStartCave = ZoneRequirement:new(self.startCave)
  self.inMainStartCave = ZoneRequirement:new(self.mainStartCave)
  self.inRiverCrossing = ZoneRequirement:new(self.riverCrossing)
  self.nearRolad = DistanceRequirement:new("Near Rolad", wp(3023, 3452, 0), 200)
  self.inMine = ZoneRequirement:new(self.dwarvenMine)
  self.nearDondakan = DistanceRequirement:new("Near Dondakan", wp(2729, 3713, 0), 200)
  self.nearFurnace = DistanceRequirement:new("Near the furnace", wp(2976, 3368, 0), 200)
  self.inWhiteWolfMountain = ZoneRequirement:new(self.underWhiteWolfMountain)
  self.inTaverley = ZoneRequirement:new(self.taverly)
  self.inCatherby = ZoneRequirement:new(self.catherby)
  self.nearArzinian = NPCRequirement:new("Arzinian Avatar", arzinian)
  self.inFinalArea = ZoneRequirement:new(self.finalArea)

  -- Buy Ammo Mould
  self.shopOpen = WidgetRequirement:new("interface", id.Interface.SHOP_MAIN, true, false)
  -- For Puzzle Solver step
  self.puzzleOpen = WidgetRequirement:new("static", id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__DR_ROTATE_BUTTON, true, false)
end

function BetweenARock:setupZones()
  self.startCave = Zone:new(wp(2754, 10118, 0), wp(2897, 10190, 0))
  self.mainStartCave = Zone:new(wp(2794, 10115, 0), wp(2895, 10186, 0))
  self.dwarvenMine = Zone:new(wp(3011, 9756, 0), wp(3065, 9854, 0))
  self.riverCrossing = Zone:new(wp(2831, 10114, 0), wp(2884, 10138, 0))
  self.underWhiteWolfMountain = Zone:new(wp(2810, 9857, 0), wp(2884, 9893, 0))
  self.taverly = Zone:new(wp(2866, 3413, 0), wp(2919, 3557, 0))
  self.catherby = Zone:new(wp(2750, 3417, 0), wp(2865, 3481, 0))
  self.finalArea = Zone:new(wp(2304, 4928, 0), wp(2431, 4991, 0))
end

function BetweenARock:setupSteps()
  self.teleportFremennik = DetailedStep:new(self, "Teleport to the Fremennik lodestone."):addTele(Lodestone.FremennikProvince):hideArrow()
  self.teleportFalador = DetailedStep:new(self, "Teleport to the Falador lodestone."):addTele(Lodestone.Falador):hideArrow()
  self.teleportTaverleyCatherby =
    DetailedStep:new(self, "Teleport to the Taverley or Catherby lodestone."):addTele(Lodestone.Catherby):hideArrow()

  local function travelToDondakan(lastStep, text)
    return ConditionalStep:new(self, lastStep, text)
      :addStep(Logic.AND(Logic.NOT(self.nearDondakan), Logic.NOT(self.inStartCave)), self.teleportFremennik)
      :addStep(Logic.NOT(self.inStartCave), self.enterCave)
      :addStep(Logic.AND(self.inStartCave, Logic.NOT(self.inMainStartCave)), self.enterCave2)
      :addStep(self.inRiverCrossing, self.Ferryman)
  end

  --DWARFROCK_QUEST[0]
  self.enterCave = LocStep:new(
    self,
    "Enter Cave through Tunnel (Lodestone: Fremennik Province)",
    id.Loc.TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL,
    wp(2731, 3712, 0)
  )
  self.enterCave2 = LocStep:new(self, "Go through the Cave-Entrance", id.Loc.DWARF_CAVEWALL_TUNNEL, wp(2781, 10161, 0))
  self.Ferryman = NpcStep:new(self, "Cross River", id.NPC.DWARFROCK_FERRYMAN1, wp(2841, 10127, 0)):addDialogStep("yes")
  self.talkToDondakan = NpcStep:new(self, "Talk to Dondakan the Dwarf", dwarfrock, wp(2824, 10168, 0))
    :addDialogStep("Why are you firing a cannon at a wall?")
    :addDialogStep("So why were you trying to get through the rock again?")
    :addDialogStep("Sounds interesting")
    :addDialogStep("Accept quest")

  self.startQuest = travelToDondakan(self.talkToDondakan, "Talk to Dondakan the Dwarf to start the quest.")

  --DWARFROCK_QUEST[10] go to Keldagrim
  -- WARN: if I start giant dwarf I can't re-enter through the door without finishing it, works first time only, decided to go on the ferry bc it works every time
  self.ferrymanAgain = NpcStep:new(self, "Ferry across the river to talk to the boatman", id.NPC.DWARFROCK_FERRYMAN2, wp(2856, 10145, 0))
    :addDialogStep("yes")
  self.boatman = NpcStep:new(self, "Travel with the Dwarven Boatman", id.NPC.DWARF_CITY_BOATMAN_MINES, wp(2842, 10129, 0))
    :addDialogStep("please")
    :addDialogStep("Yes")
  self.talkToEngineer = NpcStep:new(self, "Speak to Dwarven Engineer inside Keldagrim", id.NPC.DWARFROCK_ENGINEER1, wp(2871, 10198, 0))
  self.goToKeldagrim = ConditionalStep:new(self, self.talkToEngineer, "Talk to the Dwarven Engineer in Keldagrim.")
    :addStep(Logic.AND(Logic.NOT(self.inRiverCrossing), self.inStartCave), self.ferrymanAgain)
    :addStep(self.inRiverCrossing, self.boatman)

  --DWARFROCK_QUEST[20] Go to Rolad
  self.buyFromNulodion = NpcStep:new(self, "Buy an ammo mould from Nulodion.", id.NPC.NULODION, wp(3012, 3442, 0), self.mouldCoins)
    :addDialogStep("sell")
  self.buyAmmoMould = ShopStep:new(self, "Buy the Ammo Mould for 5 coins.", id.Obj.AMMO_MOULD, wp(3012, 3442, 0), self.mouldCoins)
  self.getAmmoMould = ConditionalStep:new(self, self.buyFromNulodion, "Buy an ammo mould from Nulodion.")
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.ammoMould)), self.buyAmmoMould)
    :setVisibleWhen(Logic.NOT(self.ammoMould))
  self.buyFromNulodion:addSubSteps(self.buyAmmoMould)

  self.seekRolad =
    NpcStep:new(self, "Speak with Rolad at the Dwarven Mines (Lodestone: Falador)", id.NPC.DWARFROCK_ROLAD, wp(3023, 3452, 0))
  self.goToRolad = ConditionalStep:new(self, self.teleportFalador, "Speak with Rolad at the Dwarven Mines (Lodestone: Falador)")
    :addStep(Logic.AND(self.nearRolad, Logic.NOT(self.ammoMould)), self.getAmmoMould)
    :addStep(self.nearRolad, self.seekRolad)

  --DWARFROCK_QUEST[30] Find Books 1,2,3 kill scorpions, check mine carts, mine rocks
  self.goDownLadder = LocStep:new(self, "Into the Mines", id.Loc.ICEMT_MINE_LADDER_TOP, wp(3019, 3450, 0))
  self.goUpLadder = LocStep:new(self, "Back to Rolad for the book", id.Loc.ESS002_LADDER, wp(3019, 9850, 0))

  local oreList = {
    id.Loc.MINING_ROCK_COAL_SMALL_BROWN_01,
    id.Loc.MINING_ROCK_COAL_LARGE_BROWN,
    id.Loc.MINING_ROCK_COPPER_SMALL_BROWN_01,
    id.Loc.MINING_ROCK_COPPER_SMALL_BROWN_02,
    id.Loc.MINING_ROCK_COPPER_LARGE_BROWN,
    id.Loc.MINING_ROCK_TIN_SMALL_BROWN_01,
    id.Loc.MINING_ROCK_TIN_SMALL_BROWN_02,
    id.Loc.MINING_ROCK_TIN_LARGE_BROWN,
  }
  self.getPage1 = NpcStep:new(self, "Kill scorpions for Page 1", id.NPC.SCORPION):setAllowMultipleHighlights(true)
  self.getPage2 = LocStep:new(self, "Search mine carts for Page 2", id.Loc.DWARFROCK_BOOK_CART)
  self.getPage3 = LocStep:new(self, "Mine Ore for Page 3", oreList)
  self.giveRoladPages =
    NpcStep:new(self, "Give the pages to Rolad.", id.NPC.DWARFROCK_ROLAD, wp(3023, 3452, 0), self.page1, self.page2, self.page3)
      :addDialogStep("course")

  self.hasEnoughPages = Logic.AND(self.page1, self.page2, self.page3)

  self.collectPages = ConditionalStep:new(self, self.giveRoladPages)
    :addStep(Logic.AND(Logic.NOT(self.inMine), Logic.NOT(self.hasEnoughPages)), self.goDownLadder)
    :addStep(Logic.AND(self.inMine, self.hasEnoughPages), self.goUpLadder)
    :addStep(Logic.AND(Logic.NOT(self.inMine), self.hasEnoughPages), self.giveRoladPages)
    :addStep(Logic.NOT(self.page1), self.getPage1)
    :addStep(Logic.NOT(self.page2), self.getPage2)
    :addStep(Logic.NOT(self.page3), self.getPage3)

  --DWARFROCK_QUEST[40] Arzinian Avatar
  self.readBook = DetailedStep:new(self, "Read the Dwarven lore book."):addRequirements({ self.dwarvenLore:setHighlightInInventory() })

  --DWARFROCK_QUEST[50] Yellow Stones
  self.talkToDondakanAgain = NpcStep:new(
    self,
    "Talk to Dondakan, then use a gold bar on him.",
    dwarfrock,
    wp(2824, 10168, 0),
    self.goldbars:copy():setHighlightInInventory(true)
  )
  self.returnDondakan = travelToDondakan(self.talkToDondakanAgain, "Talk to Dondakan, then use a gold bar on him.")

  --DWARFROCK_QUEST[60] Make Gold Cannonball
  self.useSmelter = LocStep:new(
    self,
    "Use the furnace to make a gold cannonball.",
    id.Loc.SMITHING_HUMAN_FURNACE,
    wp(2976, 3368, 0),
    self.goldbars,
    self.ammoMould
  ):addDialogStep("yes")

  self.buyFromNulodion2 = NpcStep:new(self, "Buy an ammo mould from Nulodion.", id.NPC.NULODION, wp(3012, 3442, 0), self.mouldCoins)
    :addDialogStep("sell")
  self.buyAmmoMould2 = ShopStep:new(self, "Buy the Ammo Mould for 5 coins.", id.Obj.AMMO_MOULD, wp(3012, 3442, 0), self.mouldCoins)
  self.getAmmoMould2 = ConditionalStep:new(self, self.buyFromNulodion2, "Buy an ammo mould from Nulodion.")
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.ammoMould)), self.buyAmmoMould2)
    :setVisibleWhen(Logic.NOT(self.ammoMould))
  self.buyFromNulodion2:addSubSteps(self.buyAmmoMould2)

  self.makeCannonball = ConditionalStep:new(self, self.useSmelter, "Smelt a gold cannonball at the Falador furnace.")
    :addStep(Logic.NOT(self.nearFurnace), self.teleportFalador)
    :addStep(Logic.AND(self.nearRolad, Logic.NOT(self.ammoMould)), self.getAmmoMould2)

  self.talkToDondakanAgainAgain = NpcStep:new(self, "Use Gold Cannonball on Dondakan", dwarfrock, wp(2824, 10168, 0), self.goldBall)
    :addDialogStep("sure this will crack open the rock")
  self.returnDondakan2 = travelToDondakan(self.talkToDondakanAgainAgain, "Use the gold cannonball on Dondakan.")

  self.smeltCannonBall = ConditionalStep:new(self, self.returnDondakan2, "Make a gold cannonball and use it on Dondakan.")
    :addStep(Logic.NOT(self.goldBall), self.makeCannonball)

  --DWARFROCK_QUEST[70] Cannon Ergonomics
  self.dondakanDialog = NpcStep:new(self, "Use Cannonball on Dondakan", dwarfrock, wp(2824, 10168, 0))
    :addDialogStep("So you want to...")
    :addDialogStep("shoot me in")

  --DWARFROCK_QUEST[80] Cannon Ergonomics

  self.whiteWolfCatherby = LocStep:new(self, "Go to bar under White Wolf Mountain", id.Loc.TUNNELSTAIRSTOP, wp(2806, 3463, 0))
  self.talkToKhorvak = NpcStep:new(self, "Talk to Khorvak, a dwarven engineer", id.NPC.DWARFROCK_ENGINEER2, wp(2865, 9876, 0))
    :addDialogStep("enough of buying drinks for people")
  self.whiteWolfTaverley = LocStep:new(self, "Go to bar under White Wolf Mountain", id.Loc.FISHING_CONTEST_CAVE_ENTRANCE, wp(2879, 3459, 0))

  self.findBaseSchematic = DetailedStep:new(
    self,
    "Read the Dwarven lore book again for the base schematic.<br>Hint: If lost return to Rolad at the Dwarven Mines for another one."
  )
    :addRequirements({ self.dwarvenLore })
    :addDialogStep("yes")
  self.findFirstSchematic = NpcStep:new(self, "Talk to Dondakan the Dwarf", dwarfrock, wp(2824, 10168, 0))
  self.findSecondSchematic = ConditionalStep
    :new(
      self,
      NpcStep:new(
        self,
        "Talk to the Dwarven Engineer in Keldagrim for the second schematic.",
        id.NPC.DWARFROCK_ENGINEER1,
        wp(2871, 10198, 0)
      ),
      "Get the second schematic from the Dwarven Engineer in Keldagrim."
    )
    :addStep(Logic.AND(Logic.NOT(self.inRiverCrossing), self.inStartCave), self.ferrymanAgain)
    :addStep(self.inRiverCrossing, self.boatman)

  self.findThirdSchematic =
    ConditionalStep:new(self, self.teleportTaverleyCatherby, "Head to the bar under White Wolf Mountain. (Lodestone: Taverley or Catherby)")
      :addStep(self.inCatherby, self.whiteWolfCatherby)
      :addStep(self.inTaverley, self.whiteWolfTaverley)
      :addStep(self.inWhiteWolfMountain, self.talkToKhorvak)
  self.makeHelmet = LocStep:new(self, "Make a gold helmet on the anvil.", id.Loc.SMITHING_DWARVEN_ANVIL, wp(2869, 10202, 0), self.goldbar3)
    :addDialogStep("Gold helmet")
  self.putOnHelmet = DetailedStep:new(self, "Put on the Golden Helmet."):addRequirements({ self.wearHelmet })

  self.talkToDondakanFinal = NpcStep:new(self, "Talk to Dondakan about being a cannonball!", dwarfrock, wp(2824, 10168, 0), self.wearHelmet)
    :addDialogStep("You may fire when ready")
    :addDialogStep("Ready as I'll ever be")
    :addDialogStep("continue")

  self.freeInventory = DetailedStep:new(
    self,
    "Required: greater than 5 free inventory slots, Suggest at least 15 free inventory slots before moving forward with Dondakan"
  ):hideArrow(true)

  self.travelForCannonball = travelToDondakan(self.talkToDondakanFinal, "Talk to Dondakan about being a cannonball.")
  self.returnDondakan3 = ConditionalStep
    :new(
      self,
      self.travelForCannonball,
      "Talk to Dondakan about being a cannonball while wearing the gold helmet.<br>15 free inventory slots recommended to lower the level of the fight to 53 from 56."
    )
    :addStep(Logic.NOT(self.hasHelmet), self.makeHelmet)
    :addStep(Logic.NOT(self.wearHelmet), self.putOnHelmet)
    :addStep(Logic.AND(Logic.NOT(self.freeSlots), Logic.NOT(self.inFinalArea)), self.freeInventory)

  self.openPuzzle = DetailedStep:new(self, "Click one of the schematics in your backpack and solve the puzzle."):addRequirements({
    self.baseSchematic:copy():setHighlightInInventory(true),
    self.firstSchematic,
    self.secondSchematic,
    self.thirdSchematic,
  })

  self.solvePuzzle = PuzzleWrapperStep:new(self, SchematicStep:new(self), "Solve the schematics puzzle! Maybe some things align!")
  self.puzzleLogic = ConditionalStep:new(self, self.openPuzzle, "Assemble the Schematics."):addStep(self.puzzleOpen, self.solvePuzzle)

  self.schematics = ConditionalStep:new(self, self.puzzleLogic, "Collect the Schematics and Solve the Puzzle")
    :addStep(Logic.AND(Logic.NOT(self.firstSchematic), Logic.NOT(self.finishedSchematic)), self.findFirstSchematic)
    :addStep(Logic.AND(Logic.NOT(self.baseSchematic), Logic.NOT(self.finishedSchematic)), self.findBaseSchematic)
    :addStep(Logic.AND(Logic.NOT(self.secondSchematic), Logic.NOT(self.finishedSchematic)), self.findSecondSchematic)
    :addStep(Logic.AND(Logic.NOT(self.hasHelmet), Logic.NOT(self.finishedSchematic)), self.makeHelmet)
    :addStep(Logic.AND(Logic.NOT(self.thirdSchematic), Logic.NOT(self.finishedSchematic)), self.findThirdSchematic)
    :addStep(self.finishedSchematic, self.returnDondakan3)

  --DWARFROCK_QUEST[90] Timed Event

  local goldOres = {
    id.Loc.MINING_ROCK_GOLD_SMALL_DARKGREY_01,
    id.Loc.MINING_ROCK_GOLD_SMALL_DARKGREY_02,
    id.Loc.MINING_ROCK_GOLD_LARGE_DARKGREY,
  }

  self.mineGold = LocStep:new(self, "Mine 15 gold ore to lower the level of the fight.<br>Minimum of 6.", goldOres, nil, self.hasGoldOres)
  self.talkToAWall = LocStep:new(self, "Talk to a wall of flame?!?", id.Loc.DWARF_FIREWALL_CENTRE_STRAIGHT)
  self.Arzinian = NpcStep:new(self, "Defeat the Arzinian Avatar", arzinian, wp(2363, 4952, 0), self.combatGear)

  self.fightArzinian = ConditionalStep:new(self, self.talkToAWall, "Kill the Arzinian Avatar")
    :addStep(self.nearArzinian, self.Arzinian)
    :addStep(Logic.NOT(self.inFinalArea), self.returnDondakan3)
    :addStep(Logic.NOT(self.hasGoldOres), self.mineGold)

  --DWARFROCK_QUEST[100] Finish the Quest
  self.nothing = NpcStep:new(self, "Talk to Dondakan the Dwarf", dwarfrock, wp(2824, 10168, 0))
  self.returnDondakan4 = travelToDondakan(self.nothing, "Speak with Dondakan to finish the Quest")
end

function BetweenARock:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[10] = self.goToKeldagrim
  steps[20] = self.goToRolad
  steps[30] = self.collectPages
  steps[40] = self.readBook
  steps[50] = self.returnDondakan
  steps[60] = self.smeltCannonBall
  steps[70] = self.dondakanDialog
  steps[80] = self.schematics
  steps[90] = self.fightArzinian
  steps[100] = self.returnDondakan4

  return steps
end

function BetweenARock:getCombatRequirements()
  return {
    Combat:new("Arzinian Avatar", arzinian, 56),
    Combat:new("Scorpions", id.NPC.SCORPION, 14),
  }
end

function BetweenARock:getRequiredItems() return self.itemReqs end

function BetweenARock:getRecommendedItems() return self.recommendedItems end

function BetweenARock:getSkillRequirements() return self.skillReqs end

function BetweenARock:getSections()
  return {
    Section:new("Getting started", { self.startQuest }),
    Section:new("Keldagrim", { self.goToKeldagrim }),
    Section:new("The Dwarven Mine", {
      self.getAmmoMould,
      self.goToRolad,
      self.goDownLadder,
      self.getPage1,
      self.getPage2,
      self.getPage3,
      self.goUpLadder,
      self.giveRoladPages,
    }),
    Section:new("Dwarven Lore Book", { self.readBook }),
    Section:new("The gold cannonball", {
      self.returnDondakan,
      self.getAmmoMould2,
      self.makeCannonball,
      self.returnDondakan2,
    }),
    Section:new("Schematics", {
      self.findFirstSchematic,
      self.findBaseSchematic,
      self.findSecondSchematic,
      self.makeHelmet,
      self.findThirdSchematic,
      self.puzzleLogic,
      self.returnDondakan3,
    }, { self.goldbar3, self.freeSlots }),

    Section:new("Inside the rock", {
      self.mineGold,
      self.talkToAWall,
      self.fightArzinian,
    }, { self.freeSlots }),
    Section:new("Finish the Quest", { self.returnDondakan4 }),
  }
end

function BetweenARock:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.MINING, 5000, true),
    Reward:experience(SkillType.SMITHING, 5000, true),
    Reward:experience(SkillType.DEFENCE, 5000, true),
    Reward:item("Adamant pickaxe + 2", 1, id.Obj.ADAMANT_PICKAXE_UPGRADE_2),
    Reward:new("Keep the gold helmet"),
    Reward:new("Access to the Arzinian Mine (146 gold rocks and veins)"),
  }
end

return BetweenARock
