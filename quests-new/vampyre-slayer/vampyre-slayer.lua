local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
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
  id.Loc.VAMPIRE_SLAYER_QIP_COFFIN_CLOSED_NOSTAKE,
  id.Loc.VAMPIRE_SLAYER_QIP_COFFIN_CLOSED_NOVAMP,
  id.Loc.VAMPIRE_SLAYER_QIP_COFFIN_OPEN,
}
local HARLOW_STAKE = "you're going to need a stake"

---@param step table the ConditionalStep to hang them off
---@param q table the quest, for its requirements and steps
local function addGetReady(step, q)
  step:addStep(Logic.AND(q.garlic, q.beer, q.talkedToHarlow), q.talkToHarlowAgain)
  step:addStep(Logic.AND(q.garlic, q.beer), q.talkToHarlow)
  step:addStep(q.garlic, q.buyBeer)
  step:addStep(Logic.AND(q.upstairsAtMorgans, q.drawersAreOpen), q.searchTheDrawers)
  step:addStep(q.upstairsAtMorgans, q.openTheDrawers)
end

---@class VampyreSlayer: QuestHelper
local VampyreSlayer = QuestHelper:new("Vampyre Slayer", "VAMPYRE_SLAYER")

function VampyreSlayer:setupRequirements()
  self.stakeHammer = ItemRequirement:new("Stake hammer", id.Obj.VAMPIRE_HAMMER):setHighlightInInventory(true)
  self.beer = ItemRequirement:new("Beer", id.Obj.BEER):setHighlightInInventory(true)
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 2)
  self.stake = ItemRequirement:new("Stake", id.Obj.STAKE):setHighlightInInventory(true)
  self.garlic = ItemRequirement:new("Garlic", id.Obj.GARLIC):setHighlightInInventory(true)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")

  self.itemReqs = { self.beer }
  self.recommended = { self.garlic, self.combatGear }

  self.countIsDead = VarRequirement:new("VAMPIRE_KILLED", 1, ">=")
  self.countIsOut = NpcRequirement:new("Count Draynor is out", { id.NPC.VAMPIRE_SLAYER_QIP_COUNT })
  self.talkedToHarlow = DialogRequirement:new({ HARLOW_STAKE }, true, true)
  self.drawersAreOpen = LocRequirement:new("The drawers are open", { id.Loc.VAMPIRE_SLAYER_QIP_MORGAN_DRAWERS_OPEN }):addRange(10)

  self.upstairsAtMorgans = ZoneRequirement:new(self.morganLoft, false, "Upstairs at Morgan's")
  self.inTheManor = ZoneRequirement:new(self.draynorManor, false, "In Draynor Manor")
  self.inTheBasement = ZoneRequirement:new(self.manorBasement, false, "In the basement")
end

function VampyreSlayer:setupZones()
  self.morganLoft = Zone:new(wp(3096, 3266, 1), wp(3102, 3270, 1))
  self.draynorManor = Zone:new(wp(3097, 3354, 0), wp(3119, 3373, 0))
  self.manorBasement = Zone:new(wp(3070, 9760, 0), wp(3090, 9792, 0))
end

function VampyreSlayer:setupSteps()
  self.talkToMorgan = NpcStep:new(self, "Talk to Morgan in the north of Draynor Village.", id.NPC.MORGAN, wp(3098, 3268, 0))
    :addDialogStep("What terrible threat")
    :addDialogStep("Yes.")

  self.climbToMorgansLoft =
    LocStep:new(self, "Climb the stairs in Morgan's house.", id.Loc.BUILD_IMP_DRAYNOR_STAIRS_BOTTOM, wp(3100, 3267, 0))
  self.openTheDrawers = LocStep:new(self, "Open the drawers.", MORGAN_DRAWERS, wp(3096, 3270, 1))
  self.searchTheDrawers = LocStep:new(self, "Search the drawers for the garlic.", MORGAN_DRAWERS, wp(3096, 3270, 1))

  self.talkToHarlow = NpcStep:new(self, "Talk to Dr Harlow in the Blue Moon Inn in Varrock.", id.NPC.DR_HARLOW, wp(3222, 3399, 0))
    :addDialogStep("Are you Dr Harlow, the famous vampyre slayer?")
  self.buyBeer = NpcStep
    :new(self, "Buy a beer from the bartender in the Blue Moon Inn.", id.NPC.BLUEMOON_BARTENDER, wp(3226, 3399, 0), self.coins)
    :addDialogStep("A glass of your finest ale please.")
  self.talkToHarlowAgain = NpcStep:new(self, "Talk to Dr Harlow again with the beer.", id.NPC.DR_HARLOW, wp(3222, 3399, 0), self.beer)
    :addDialogStep("Yes. Here you go.")

  self.getReady = ConditionalStep:new(self, self.climbToMorgansLoft)
  addGetReady(self.getReady, self)

  self.enterDraynorManor = LocStep:new(self, "Enter Draynor Manor.", MANOR_DOORS, wp(3108, 3353, 0))
  self.goDownToBasement = LocStep:new(self, "Go down into the manor's basement.", BASEMENT_STAIRS, wp(3115, 3356, 0))
  self.openCoffin = LocStep:new(self, "Open the coffin and kill Count Draynor.", COFFIN, wp(3080, 9785, 0), self.stakeHammer, self.stake)
    :addRequirements(self.combatGear)
  self.killDraynor = NpcStep:new(self, "Kill Count Draynor.", id.NPC.VAMPIRE_SLAYER_QIP_COUNT, wp(3081, 9778, 0), self.stake, self.combatGear)
  self.tellMorgan = NpcStep:new(self, "Return to Morgan in Draynor Village to finish the quest.", id.NPC.MORGAN, wp(3098, 3268, 0))
  self.questComplete = DetailedStep:new(self, "Quest complete!")

  self.theCount = ConditionalStep:new(self, self.enterDraynorManor)
  self.theCount:addStep(self.countIsDead, self.tellMorgan)
  self.theCount:addStep(self.countIsOut, self.killDraynor)
  self.theCount:addStep(self.inTheBasement, self.openCoffin)
  self.theCount:addStep(self.inTheManor, self.goDownToBasement)
end

function VampyreSlayer:loadSteps()
  local steps = {}
  steps[0] = self.talkToMorgan
  steps[1] = self.getReady
  steps[2] = self.theCount
  steps[3] = self.questComplete

  return steps
end

function VampyreSlayer:getRequiredItems() return self.itemReqs end
function VampyreSlayer:getRecommendedItems() return self.recommended end
function VampyreSlayer:getSkillRequirements() return {} end
function VampyreSlayer:getGeneralRequirements() return {} end

function VampyreSlayer:getSections()
  return {
    Section:new("Morgan's problem", { self.talkToMorgan }),
    Section:new("Garlic and a stake", {
      self.climbToMorgansLoft,
      self.openTheDrawers,
      self.searchTheDrawers,
      self.talkToHarlow,
      self.buyBeer,
      self.talkToHarlowAgain,
    }, { self.beer }),
    Section:new("Count Draynor", {
      self.enterDraynorManor,
      self.goDownToBasement,
      self.openCoffin,
      self.killDraynor,
      self.tellMorgan,
      self.questComplete,
    }, { self.stakeHammer, self.stake, self.combatGear }),
  }
end

function VampyreSlayer:getRewards()
  return {
    Rewards.questPoints(3),
    Rewards.experience(SkillType.ATTACK, 4825),
  }
end

return VampyreSlayer
