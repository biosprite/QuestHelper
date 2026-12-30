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
local ANVIL = wp(2962, 3439, 0)
local FORGE = wp(2961, 3438, 0)
local SKULGRIMEN = wp(2663, 3694, 0)

---@class DoricsTaskVI: QuestHelper
local DoricsTaskVI = QuestHelper:new("Doric's Task VI (miniquest)", "WHATS_MINE_IS_YOURS_DORIC_TASK6")

local function bars(n) return ItemRequirement:new("Orikalkum bar (metal bank works)", id.Obj.ORIKALKUM_BAR, n):alsoCheckMetalBank() end

function DoricsTaskVI:setupRequirements()
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.plainWarhammer = ItemRequirement:new("Orikalkum warhammer", id.Obj.ORIKALKUM_WARHAMMER):includeWorn(false)
  self.warhammerOne = ItemRequirement:new("Orikalkum warhammer + 1", id.Obj.ORIKALKUM_WARHAMMER_UPGRADE_1):includeWorn(false)
  self.warhammerTwo = ItemRequirement:new("Orikalkum warhammer + 2", id.Obj.ORIKALKUM_WARHAMMER_UPGRADE_2):includeWorn(false)
  self.warhammerThree = ItemRequirement:new("Orikalkum warhammer + 3 (in your backpack)", id.Obj.ORIKALKUM_WARHAMMER_UPGRADE_3)
    :includeWorn(false)
  -- counted from accepting the task
  self.warhammerMade = VarRequirement:new("PNR_ITEMS_MADE", 1, ">=")
  self.unfinishedWarhammer = ItemRequirement:new("Unfinished warhammer", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.heated = ChatMessageRequirement:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  self.eightBars = bars(8)
  self.allBars = ItemRequirement:new("Orikalkum bar (metal bank or bank)", id.Obj.ORIKALKUM_BAR, 16)
    :alsoCheckBank()
    :alsoCheckMetalBank()
    :setNote("To smith the warhammer from scratch")
    :ironman()

  self.itemReqs = { self.warhammerTwo, self.eightBars, self.hammer, self.allBars }
  self.skillReqs = {
    SkillRequirement:new(SkillType.SMITHING, 60),
    SkillRequirement:new(SkillType.MINING, 60):setNote("To mine the ore"):ironman(),
  }
  self.generalReqs = { QuestRequirement:new("WHATS_MINE_IS_YOURS_DORIC_TASK5", "Doric's Task V (miniquest)") }
end

function DoricsTaskVI:setupSteps()
  local anvil, forge = id.Loc.PNR_ANVIL_MASTER, id.Loc.PNR_FORGE

  self.talkToDoric = NpcStep:new(
    self,
    "Talk to Doric in his hut north of Falador. You have to make the + 3 warhammer yourself after taking the task, so don't buy one.",
    id.NPC.DORIC,
    DORIC
  )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addRecommended(self.warhammerTwo, self.eightBars)
    :addTele()

  self.smithWarhammer = LocStep
    :new(
      self,
      "Start an orikalkum warhammer at the forge beside Doric's anvil, so it's hot when you smith it, then upgrade it to + 3. One you already own is fine too, up to + 2, as long as it's in your backpack.",
      forge,
      FORGE,
      bars(2),
      self.hammer
    )
    :makes(id.Obj.ORIKALKUM_WARHAMMER)
    :addTele()
  self.upgradeToOne = LocStep:new(
    self,
    "Upgrade the warhammer to + 1 at the forge beside Doric's anvil. Pick Orikalkum warhammer, then the +1 button.",
    forge,
    FORGE,
    self.plainWarhammer,
    bars(2),
    self.hammer
  )
    :makes(id.Obj.ORIKALKUM_WARHAMMER_UPGRADE_1)
    :addTele()
  self.upgradeToTwo = LocStep:new(
    self,
    "Upgrade the warhammer to + 2 at the forge beside Doric's anvil. Pick Orikalkum warhammer, then the +2 button.",
    forge,
    FORGE,
    self.warhammerOne,
    bars(4),
    self.hammer
  )
    :makes(id.Obj.ORIKALKUM_WARHAMMER_UPGRADE_2)
    :addTele()
  self.upgradeToThree = LocStep:new(
    self,
    "Upgrade the warhammer to + 3 at the forge beside Doric's anvil. Pick Orikalkum warhammer, then the +3 button.",
    forge,
    FORGE,
    self.warhammerTwo,
    bars(8),
    self.hammer
  )
    :makes(id.Obj.ORIKALKUM_WARHAMMER_UPGRADE_3)
    :addTele()
  self.heatWarhammer = LocStep:new(self, "Heat the unfinished warhammer at the forge beside Doric's anvil.", forge, FORGE):addTele()
  self.finishWarhammer =
    LocStep:new(self, "Smith the hot warhammer on Doric's anvil until it's finished or has cooled down a lot.", anvil, ANVIL):addTele()
  self.workWarhammer = ConditionalStep:new(self, self.heatWarhammer):addStep(self.heated, self.finishWarhammer)
  self.smithWarhammer:addSubSteps(self.upgradeToOne, self.upgradeToTwo, self.upgradeToThree, self.heatWarhammer, self.finishWarhammer)

  self.deliverWarhammer = NpcStep:new(
    self,
    "Take the warhammer to Skulgrimen in the helmet shop in Rellekka. Keep it in your backpack.",
    id.NPC.VIKING_WEAPONS_SALESMAN,
    SKULGRIMEN,
    self.warhammerThree
  )
    :addDialogStep("I have your order from Doric & Son.")
    :addDialogStep("Glad to be of service.")
    :addTele()

  self.replaceWarhammer = LocStep:new(
    self,
    "Get your orikalkum warhammer + 3 from the bank. If you've lost it, make a new one at the forge beside Doric's anvil.",
    forge,
    FORGE,
    self.warhammerThree
  )
    :makes(id.Obj.ORIKALKUM_WARHAMMER_UPGRADE_3)
    :addTele()
  self.deliverWarhammer:addSubSteps(self.replaceWarhammer)

  self.makeTheWarhammer = ConditionalStep:new(self, self.smithWarhammer)
    :addStep(Logic.AND(self.warhammerMade, self.warhammerThree), self.deliverWarhammer)
    :addStep(self.warhammerMade, self.replaceWarhammer)
    :addStep(self.unfinishedWarhammer, self.workWarhammer)
    :addStep(self.warhammerTwo, self.upgradeToThree)
    :addStep(self.warhammerOne, self.upgradeToTwo)
    :addStep(self.plainWarhammer, self.upgradeToOne)
end

function DoricsTaskVI:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.makeTheWarhammer

  return steps
end

function DoricsTaskVI:getRequiredItems() return self.itemReqs end
function DoricsTaskVI:getSkillRequirements() return self.skillReqs end
function DoricsTaskVI:getGeneralRequirements() return self.generalReqs end
function DoricsTaskVI:getWatchedRequirements() return { self.heated } end

function DoricsTaskVI:getSections()
  return {
    Section:new("Starting off", { self.talkToDoric }),
    Section:new(
      "Skulgrimen's warhammer",
      { self.smithWarhammer, self.deliverWarhammer },
      { self.warhammerTwo, self.eightBars, self.hammer }
    ),
  }
end

function DoricsTaskVI:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 8000),
    Rewards:new("24,000 charges on the Gofannon amulet"),
  }
end

return DoricsTaskVI
