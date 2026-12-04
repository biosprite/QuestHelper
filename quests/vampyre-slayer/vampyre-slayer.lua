local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local MANOR_DOORS = { id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_DOOR_CLOSED, id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_DOOR_MIRROR_CLOSED }
local BASEMENT_STAIRS = { id.Loc.FAI_DRAYNOR_SPOOKY_STAIRS_DOWN, id.Loc.VAMPIRE_SLAYER_QIP_BASEMENT_STAIRS }
local MORGAN_DRAWERS = { id.Loc.VAMPIRE_SLAYER_QIP_MORGAN_DRAWERS, id.Loc.VAMPIRE_SLAYER_QIP_MORGAN_DRAWERS_OPEN }
local COFFIN = {
  id.Loc.VAMPIRE_SLAYER_QIP_COFFIN_CLOSED_STAKE,
  id.Loc.VAMPIRE_SLAYER_QIP_COFFIN_CLOSED_NOVAMP,
  id.Loc.VAMPIRE_SLAYER_QIP_COFFIN_OPEN,
}
local COUNT_PHASES = {
  id.NPC.VAMPIRE_SLAYER_QIP_COUNT_PHASE_1,
  id.NPC.VAMPIRE_SLAYER_QIP_COUNT_PHASE_1_NOSTAKE,
  id.NPC.VAMPIRE_SLAYER_QIP_COUNT_PHASE_2,
}
local COUNT_AND_BATS = { table.unpack(COUNT_PHASES) }
COUNT_AND_BATS[#COUNT_AND_BATS + 1] = id.NPC.VAMPIRE_SLAYER_QIP_BAT

---@class VampyreSlayer: QuestHelper
local VampyreSlayer = QuestHelper:new("Vampyre Slayer", "VAMPYRE_SLAYER")

function VampyreSlayer:setupRequirements()
  self.stakeHammer = ItemRequirement:new("Stake hammer", id.Obj.VAMPIRE_HAMMER)
  self.beer = ItemRequirement:new("Beer", id.Obj.BEER):setHighlightInInventory(true)
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 2)
  self.stake = ItemRequirement:new("Stake", id.Obj.STAKE)
  self.garlic = ItemRequirement:new("Garlic", id.Obj.GARLIC):setHighlightInInventory(true)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")

  self.itemReqs = { self.beer }
  self.recommended = { self.garlic, self.combatGear }

  self.countIsDead = VarRequirement:new("VAMPIRE_KILLED", 1, ">=")
  self.countIsOut = NpcRequirement:new("Count Draynor is out", COUNT_PHASES)
  self.batsAreOut =
    NpcRequirement:new("Count Draynor has split into bats", { id.NPC.VAMPIRE_SLAYER_QIP_BAT, id.NPC.VAMPIRE_SLAYER_QIP_COUNT_TRANSITION })
  self.drawersAreOpen = LocRequirement:new("The drawers are open", { id.Loc.VAMPIRE_SLAYER_QIP_MORGAN_DRAWERS_OPEN }):addRange(10)
  self.beerGiven = VarRequirement:new("VAMPIRE_BEER_GIVEN", 1, "==")

  self.upstairsAtMorgans = ZoneRequirement:new(self.morganLoft, false, "Upstairs at Morgan's")
  self.inTheManor = ZoneRequirement:new(self.draynorManor, false, "In Draynor Manor")
  self.inTheBasement = ZoneRequirement:new(self.manorBasement, false, "In the basement")
end

function VampyreSlayer:setupZones()
  self.morganLoft = Zone:new(wp(3096, 3266, 1), wp(3102, 3270, 1))
  self.draynorManor = Zone:new(wp(3097, 3354, 0), wp(3124, 3373, 0))
  self.manorBasement = Zone:new(wp(3070, 9760, 0), wp(3090, 9792, 0))
end

function VampyreSlayer:setupSteps()
  self.talkToMorgan = NpcStep:new(self, "Talk to Morgan in the north of Draynor Village.", id.NPC.MORGAN, wp(3098, 3268, 0))
    :addDialogStep("What terrible threat")
    :addDialogStep("Yes.")

  self.climbToMorgansLoft =
    LocStep:new(self, "Climb the stairs in Morgan's house.", id.Loc.BUILD_IMP_DRAYNOR_STAIRS_BOTTOM, wp(3100, 3267, 0)):setMaxRange(2)
  self.openTheDrawers = LocStep:new(self, "Open the drawers.", MORGAN_DRAWERS, wp(3096, 3270, 1))
  self.searchTheDrawers = LocStep:new(self, "Search the drawers for the garlic.", MORGAN_DRAWERS, wp(3096, 3270, 1))

  self.buyBeer =
    NpcStep
      :new(self, "Buy a beer from the bartender in the Blue Moon Inn in Varrock.", id.NPC.BLUEMOON_BARTENDER, wp(3226, 3399, 0), self.coins)
      :addDialogStep("A glass of your finest ale please.")

  self.talkToHarlow = NpcStep:new(self, "Talk to Dr Harlow twice with the beer.", id.NPC.DR_HARLOW, wp(3222, 3399, 0), self.beer)
    :addDialogStep("Are you Dr Harlow, the famous vampyre slayer?")
    :addDialogStep("Yes. Here you go.")
  self.receiveStake = NpcStep:new(self, "Receive a stake and stake hammer from Dr Harlow.", id.NPC.DR_HARLOW, wp(3222, 3399, 0))
    :addDialogStep("I've lost some equipment you gave me")

  self.getReady = ConditionalStep:new(self, self.receiveStake)
  self.getReady:addStep(Logic.AND(Logic.NOT(self.garlic), self.upstairsAtMorgans, self.drawersAreOpen), self.searchTheDrawers)
  self.getReady:addStep(Logic.AND(Logic.NOT(self.garlic), self.upstairsAtMorgans), self.openTheDrawers)
  self.getReady:addStep(Logic.NOT(self.garlic), self.climbToMorgansLoft)
  self.getReady:addStep(Logic.AND(Logic.NOT(self.beerGiven), Logic.NOT(self.beer)), self.buyBeer)
  self.getReady:addStep(Logic.NOT(self.beerGiven), self.talkToHarlow)

  self.enterDraynorManor = LocStep:new(self, "Enter Draynor Manor.", MANOR_DOORS, wp(3108, 3353, 0))
  self.goDownToBasement = LocStep:new(self, "Go down into the manor's basement.", BASEMENT_STAIRS, wp(3115, 3356, 0))
  self.openCoffin = LocStep:new(self, "Open the coffin and kill Count Draynor.", COFFIN, wp(3080, 9785, 0), self.stakeHammer, self.stake)
    :addRequirements(self.combatGear)
  self.killDraynor = NpcStep:new(
    self,
    "Defeat Count Draynor. He will occasionally stun you, and has a middle phase where he turns into bats you must defeat.",
    COUNT_AND_BATS,
    wp(3081, 9778, 0),
    self.stake,
    self.combatGear
  )
  self.tellMorgan = NpcStep:new(self, "Return to Morgan in Draynor Village to finish the quest.", id.NPC.MORGAN, wp(3098, 3268, 0))
  self.exitBasement = LocStep:new(self, "Exit the basement or lodestone teleport to Draynor.", id.Loc.VAMPIRE_SLAYER_QIP_BASEMENT_STAIRS)
  self.exitManor =
    LocStep:new(self, "Exit the manor or lodestone teleport to Draynor", id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_KITCHEN_DOOR_CLOSED)
  self.tellMorgan:addSubSteps(self.exitBasement, self.exitManor)

  self.theCount = ConditionalStep:new(self, self.enterDraynorManor)
  self.theCount:addStep(Logic.AND(self.countIsDead, self.inTheBasement), self.exitBasement)
  self.theCount:addStep(Logic.AND(self.countIsDead, self.inTheManor), self.exitManor)
  self.theCount:addStep(self.countIsDead, self.tellMorgan)
  -- even though we might have var state 2 we still need the stake and hammer
  -- we consume the stake so ignore this check when the count is out
  -- when we leave and wanna come back, the vampire is in the coffin without a stake and we must get a new one
  -- the bat phase counts as the fight: the stake is spent by then, so without it the branch below sends us for another
  local fightingCount = Logic.AND(self.inTheBasement, Logic.OR(self.countIsOut, self.batsAreOut))
  self.theCount:addStep(Logic.NOR(fightingCount, Logic.AND(self.stake, self.stakeHammer, self.garlic)), self.getReady)
  self.theCount:addStep(fightingCount, self.killDraynor)
  self.theCount:addStep(self.inTheBasement, self.openCoffin)
  self.theCount:addStep(self.inTheManor, self.goDownToBasement)
end

function VampyreSlayer:loadSteps()
  local steps = {}
  steps[0] = self.talkToMorgan
  steps[1] = self.getReady
  steps[2] = self.theCount

  return steps
end

function VampyreSlayer:getRequiredItems() return self.itemReqs end
function VampyreSlayer:getRecommendedItems() return self.recommended end
function VampyreSlayer:getSkillRequirements() return {} end
function VampyreSlayer:getGeneralRequirements() return { Requirement:new("10 Quest Points") } end

function VampyreSlayer:getSections()
  return {
    Section:new("Morgan's problem", { self.talkToMorgan }),
    Section:new("Garlic and a stake", {
      self.climbToMorgansLoft,
      self.openTheDrawers,
      self.searchTheDrawers,
      self.buyBeer,
      self.talkToHarlow,
      self.receiveStake,
    }, { self.beer }),
    Section:new("Count Draynor", {
      self.enterDraynorManor,
      self.goDownToBasement,
      self.openCoffin,
      self.killDraynor,
      self.tellMorgan,
    }, { self.stakeHammer, self.stake, self.garlic, self.combatGear }),
  }
end

function VampyreSlayer:getRewards()
  return {
    Rewards:questPoints(3),
    Rewards:item(
      "4,825 combat XP lamp (Attack, Strength, Defence, Constitution, Ranged, Magic or Necromancy; level 10 required)",
      1,
      id.Obj.VAMPYRE_SLAYER_REWARD_ATTACK_LAMP
    ),
  }
end

return VampyreSlayer
