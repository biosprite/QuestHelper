local ChatMessageRequirement = require("src/requirements/chat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local Zone = Coords.Zone
local wp = Coords.worldPoint

local DORIC = wp(2958, 3438, 0)
local ANVIL = wp(2962, 3439, 0)
local FORGE = wp(2961, 3438, 0)
local DENULTH = wp(2918, 3561, 0)

---@class DoricsTaskII: QuestHelper
local DoricsTaskII = QuestHelper:new("Doric's Task II (miniquest)", "WHATS_MINE_IS_YOURS_DORIC_TASK2")

function DoricsTaskII:setupZones() self.roof = Zone:new(wp(2884, 3554, 2), wp(2906, 3584, 2)) end

function DoricsTaskII:setupRequirements()
  self.tenBars = ItemRequirement:new("Steel bar (metal bank works)", id.Obj.STEEL_BAR, 10):alsoCheckMetalBank()
  self.fiveBars = ItemRequirement:new("Steel bar (metal bank works)", id.Obj.STEEL_BAR, 5):alsoCheckMetalBank()
  self.bronzeBars = ItemRequirement:new("Bronze bar (in your backpack, not the metal bank)", id.Obj.BRONZE_BAR, 2)
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")

  self.chainbodies = ItemRequirement:new("Steel chainbody (in your backpack)", id.Obj.STEEL_CHAINBODY, 2):includeWorn(false)
  self.unfinishedChainbody = ItemRequirement:new("Unfinished chainbody", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.heated = ChatMessageRequirement:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  self.cannonPart = ItemRequirement:new("Cannon part", id.Obj.PNR_CANNON_PART)

  -- starts over when the task is accepted
  self.oneMade = VarRequirement:new("PNR_ITEMS_MADE", 1, ">=")
  self.bothMade = VarRequirement:new("PNR_ITEMS_MADE", 2, ">=")
  -- the task var doesn't move when he shows you
  self.shownTheRepair =
    self:remember("shownTheRepair", DialogRequirement:message("shows you the technique for repairing a cannon", true, true))
  self.onRoof = ZoneRequirement:new(self.roof)

  self.itemReqs = { self.tenBars, self.bronzeBars, self.hammer }
  self.skillReqs = {
    SkillRequirement:new(SkillType.SMITHING, 20),
    SkillRequirement:new(SkillType.MINING, 20):setNote("To mine the ore"):ironman(),
  }
  self.generalReqs = {
    QuestRequirement:new("WHATS_MINE_IS_YOURS_DORIC_TASK1", "Doric's Task I (miniquest)"),
    QuestRequirement:new("DEATH_PLATEAU", "Death Plateau"),
  }
end

function DoricsTaskII:setupSteps()
  local anvil, forge = id.Loc.PNR_ANVIL_MASTER, id.Loc.PNR_FORGE

  -- Chainbodies
  self.talkToDoric = NpcStep:new(
    self,
    "Talk to Doric in his hut north of Falador. You have to smith the chainbodies yourself after taking the task, so don't buy any.",
    id.NPC.DORIC,
    DORIC
  )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addRecommended(self.tenBars, self.bronzeBars)
    :addTele()

  self.smithChainbodies = LocStep
    :new(
      self,
      "Start two steel chainbodies at the forge beside Doric's anvil, so they're hot when you smith them. Make sure they're chainbodies, not platebodies.",
      forge,
      FORGE,
      self.tenBars,
      self.hammer
    )
    :makes(id.Obj.STEEL_CHAINBODY)
    :addTele()
  self.smithSecond =
    LocStep:new(self, "Start the second steel chainbody at the forge beside Doric's anvil.", forge, FORGE, self.fiveBars, self.hammer)
      :makes(id.Obj.STEEL_CHAINBODY)
      :addTele()
  self.heatChainbody = LocStep:new(self, "Heat the unfinished chainbody at the forge beside Doric's anvil.", forge, FORGE):addTele()
  self.finishChainbody =
    LocStep:new(self, "Smith the hot chainbody on Doric's anvil until it's finished or has cooled down a lot.", anvil, ANVIL):addTele()
  self.workChainbody = ConditionalStep:new(self, self.heatChainbody):addStep(self.heated, self.finishChainbody)
  self.smithChainbodies:addSubSteps(self.smithSecond, self.heatChainbody, self.finishChainbody)

  self.deliverChainbodies = NpcStep
    :new(
      self,
      "Take the two steel chainbodies to Commander Denulth in Burthorpe. The chat closes for a moment when a guard runs up, so stay until Denulth sends you back to Doric. He won't take any you bought or made before the task.",
      id.NPC.DEATH_IG_COMMANDER,
      DENULTH,
      self.chainbodies
    )
    :addDialogStep("Ask about Doric's Tasks")
    :addTele()
  self.replaceChainbodies = LocStep:new(
    self,
    "Get your two steel chainbodies from the bank, or start new ones at the forge beside Doric's anvil.",
    forge,
    FORGE,
    self.chainbodies,
    self.tenBars
  )
    :makes(id.Obj.STEEL_CHAINBODY)
    :addTele()
  self.hearDenulthOut = NpcStep:new(
    self,
    "Talk to Commander Denulth again and listen until he sends you back to Doric. Doric can't help with the cannon before that.",
    id.NPC.DEATH_IG_COMMANDER,
    DENULTH
  )
    :addDialogStep("Ask about Doric's Tasks")
    :addTele()
  self.deliverChainbodies:addSubSteps(self.replaceChainbodies, self.hearDenulthOut)

  -- Cannon
  self.returnToDoric = NpcStep:new(
    self,
    "Return to Doric and tell him about the broken cannon. Bring 2 bronze bars for the part he has you make.",
    id.NPC.DORIC,
    DORIC
  )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addRecommended(self.bronzeBars)
    :addTele()
  self.smithPart = LocStep:new(
    self,
    "Make the cannon part on Doric's anvil. The 2 bronze bars have to be in your backpack.",
    anvil,
    ANVIL,
    self.bronzeBars,
    self.hammer
  )
    :makes(id.Obj.PNR_CANNON_PART)
    :addTele()
  self.climbToRoof = LocStep:new(
    self,
    "Take the cannon part to Burthorpe castle and climb the ladder west of the entrance, up to the roof.",
    id.Loc.OMGE_WATCHTOWER_LADDER_BOTTOM,
    wp(2894, 3559, 0),
    self.cannonPart
  ):addTele()
  self.repairCannon = LocStep:new(
    self,
    "Repair the broken cannon, the middle one to the north.",
    { id.Loc.OMGE_WATCHTOWER_CANNON_ACTIVE_MULTI, id.Loc.OMGE_WATCHTOWER_CANNON_ACTIVE_BROKEN },
    wp(2896, 3571, 2),
    self.cannonPart
  )
  self.climbDown = LocStep:new(self, "Climb back down the ladder.", id.Loc.OMGE_WATCHTOWER_LADDER_TOP, wp(2894, 3559, 2))
  self.returnToDenulth = NpcStep
    :new(self, "Tell Commander Denulth in Burthorpe that the cannon is fixed.", id.NPC.DEATH_IG_COMMANDER, DENULTH)
    :addDialogStep("I've fixed the cannon.")
    :addDialogStep("Ask about Doric's Tasks")
    :addSubSteps(self.climbDown)
    :addTele()

  self.makeTheChainbodies = ConditionalStep:new(self, self.smithChainbodies)
    :addStep(Logic.AND(self.bothMade, self.chainbodies), self.deliverChainbodies)
    :addStep(self.unfinishedChainbody, self.workChainbody)
    :addStep(self.bothMade, self.replaceChainbodies)
    :addStep(self.oneMade, self.smithSecond)
  self.askAboutTheCannon = ConditionalStep:new(self, self.returnToDoric)
    :addStep(Logic.AND(self.cannonPart, self.onRoof), self.repairCannon)
    :addStep(self.onRoof, self.climbDown)
    :addStep(self.cannonPart, self.climbToRoof)
    :addStep(self.shownTheRepair, self.smithPart)
  self.reportTheRepair = ConditionalStep:new(self, self.returnToDenulth):addStep(self.onRoof, self.climbDown)
end

function DoricsTaskII:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.makeTheChainbodies
  steps[2] = self.hearDenulthOut
  steps[3] = self.askAboutTheCannon
  steps[4] = self.reportTheRepair

  return steps
end

function DoricsTaskII:getRequiredItems() return self.itemReqs end
function DoricsTaskII:getSkillRequirements() return self.skillReqs end
function DoricsTaskII:getGeneralRequirements() return self.generalReqs end
function DoricsTaskII:getWatchedRequirements() return { self.heated } end

function DoricsTaskII:getSections()
  return {
    Section:new(
      "Chainbodies for Denulth",
      { self.talkToDoric, self.smithChainbodies, self.deliverChainbodies },
      { self.tenBars, self.hammer }
    ),
    Section:new(
      "The broken cannon",
      { self.returnToDoric, self.smithPart, self.climbToRoof, self.repairCannon, self.returnToDenulth },
      { self.bronzeBars, self.hammer }
    ),
  }
end

function DoricsTaskII:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 500),
    Rewards:new("1,500 charges on the Gofannon amulet"),
  }
end

return DoricsTaskII
