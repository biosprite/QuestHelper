local ChatMessageRequirement = require("src/requirements/chat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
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
local wp = Coords.worldPoint

local DORIC = wp(2958, 3438, 0)
local AKSEL = wp(3040, 3343, 0)
local ANVIL = wp(2962, 3439, 0)
local FORGE = wp(2961, 3438, 0)

---@class DoricsTaskI: QuestHelper
local DoricsTaskI = QuestHelper:new("Doric's Task I (miniquest)", "WHATS_MINE_IS_YOURS_DORIC_TASK1")

function DoricsTaskI:setupRequirements()
  self.helm = ItemRequirement:new("Iron full helm", id.Obj.IRON_FULL_HELM):includeWorn(false)
  self.fourBars = ItemRequirement:new("Iron bar (metal bank works)", id.Obj.IRON_BAR, 4):alsoCheckMetalBank()
  self.twoBars = ItemRequirement:new("Iron bar (metal bank works)", id.Obj.IRON_BAR, 2):alsoCheckMetalBank()
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.helmOrBars = Logic.OR(self.fourBars, Logic.AND(self.helm, self.twoBars))
    :setName("4 iron bars, or an iron full helm and 2 iron bars (metal bank works)")
    :setDisplayItemId(id.Obj.IRON_BAR)

  self.unfinishedHelm = ItemRequirement:new("Unfinished helm", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.heated = ChatMessageRequirement:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  self.upgradedHelm = ItemRequirement:new("Iron full helm + 1", id.Obj.IRON_FULL_HELM_UPGRADE_1)
  self.helmForAksel = ItemRequirement:new("Iron full helm + 1 (in your backpack)", id.Obj.IRON_FULL_HELM_UPGRADE_1):includeWorn(false)

  self.helmMade = VarRequirement:new("PNR_ITEMS_MADE", 1, ">=")

  self.itemReqs = { self.helmOrBars, self.hammer }
  self.skillReqs = {
    SkillRequirement:new(SkillType.SMITHING, 10),
    SkillRequirement:new(SkillType.MINING, 10):setNote("To mine the iron ore"):ironman(),
  }
  self.generalReqs = { QuestRequirement:new("WHATS_MINE_IS_YOURS", "What's Mine is Yours") }
end

function DoricsTaskI:setupSteps()
  local anvil, forge = id.Loc.PNR_ANVIL_MASTER, id.Loc.PNR_FORGE

  self.talkToDoric = NpcStep:new(
    self,
    "Talk to Doric in his hut north of Falador. You have to smith the helm yourself after taking the task, so don't buy one.",
    id.NPC.DORIC,
    DORIC
  )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addRecommended(self.helmOrBars)
    :addTele()

  self.smithHelm = LocStep
    :new(
      self,
      "Start an iron full helm at the forge beside Doric's anvil, so it's hot when you smith it. One you already own is fine too, as long as it's in your backpack.",
      forge,
      FORGE,
      self.fourBars,
      self.hammer
    )
    :makes(id.Obj.IRON_FULL_HELM)
    :addTele()

  self.upgradeHelm = LocStep:new(
    self,
    "Upgrade the helm to an iron full helm + 1 at the forge beside Doric's anvil. Pick Iron full helm, then the +1 button.",
    forge,
    FORGE,
    self.helm,
    self.twoBars,
    self.hammer
  )
    :makes(id.Obj.IRON_FULL_HELM_UPGRADE_1)
    :addTele()
  self.heatHelm = LocStep:new(self, "Heat the unfinished helm at the forge beside Doric's anvil.", forge, FORGE):addTele()
  self.finishHelm = LocStep:new(self, "Smith the hot helm on Doric's anvil until it's finished or has cooled down a lot.", anvil, ANVIL)
    :addTele()
  self.workHelm = ConditionalStep:new(self, self.heatHelm):addStep(self.heated, self.finishHelm)
  self.smithAnother = LocStep
    :new(
      self,
      "Start a new iron full helm + 1 at the forge beside Doric's anvil. One that was bought, or made before you took the task, doesn't count.",
      forge,
      FORGE,
      self.helm,
      self.twoBars,
      self.hammer
    )
    :makes(id.Obj.IRON_FULL_HELM_UPGRADE_1)
    :addTele()
  self.upgradeHelm:addSubSteps(self.heatHelm, self.finishHelm, self.smithAnother)

  self.deliverHelm = NpcStep:new(
    self,
    "Take the helm to Aksel in the Artisans' Workshop in south-east Falador. Keep it in your backpack, not on your head.",
    id.NPC.ARTISAN_AKSEL,
    AKSEL,
    self.helmForAksel
  )
    :addDialogStep("Doric sent me here with another delivery.")
    :addTele()
  self.replaceHelm = LocStep:new(
    self,
    "Get the iron full helm + 1 from your bank, or start another one at the forge beside Doric's anvil.",
    forge,
    FORGE,
    self.helmForAksel,
    self.helm,
    self.twoBars
  )
    :makes(id.Obj.IRON_FULL_HELM_UPGRADE_1)
    :addTele()
  self.deliverHelm:addSubSteps(self.replaceHelm)

  self.deliverTheHelm =
    ConditionalStep:new(self, self.replaceHelm):addStep(self.upgradedHelm, self.deliverHelm):addStep(self.unfinishedHelm, self.workHelm)
  self.makeTheHelm = ConditionalStep:new(self, self.smithHelm)
    :addStep(self.helmMade, self.deliverTheHelm)
    :addStep(self.unfinishedHelm, self.workHelm)
    :addStep(Logic.AND(self.upgradedHelm, self.helm), self.smithAnother)
    :addStep(self.helm, self.upgradeHelm)
end

function DoricsTaskI:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.makeTheHelm
  steps[2] = self.deliverTheHelm

  return steps
end

function DoricsTaskI:getRequiredItems() return self.itemReqs end
function DoricsTaskI:getSkillRequirements() return self.skillReqs end
function DoricsTaskI:getGeneralRequirements() return self.generalReqs end
function DoricsTaskI:getWatchedRequirements() return { self.heated } end

function DoricsTaskI:getSections()
  return {
    Section:new("An order for Aksel", { self.talkToDoric }),
    Section:new("The iron full helm + 1", { self.smithHelm, self.upgradeHelm }, { self.helmOrBars, self.hammer }),
    Section:new("Delivery", { self.deliverHelm }, { self.helmForAksel }),
  }
end

function DoricsTaskI:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 250),
    Rewards:new("750 charges on the Gofannon amulet"),
  }
end

return DoricsTaskI
