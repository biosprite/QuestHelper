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
local GENERALS = wp(2958, 3513, 0)

---@class DoricsTaskIII: QuestHelper
local DoricsTaskIII = QuestHelper:new("Doric's Task III (miniquest)", "WHATS_MINE_IS_YOURS_DORIC_TASK3")

function DoricsTaskIII:setupRequirements()
  self.fourBars = ItemRequirement:new("Mithril bar (metal bank works)", id.Obj.MITHRIL_BAR, 4):alsoCheckMetalBank()
  self.twoBars = ItemRequirement:new("Mithril bar (metal bank works)", id.Obj.MITHRIL_BAR, 2):alsoCheckMetalBank()
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.longsword = ItemRequirement:new("Mithril longsword", id.Obj.MITHRIL_LONGSWORD):includeWorn(false)
  self.warhammer = ItemRequirement:new("Mithril warhammer", id.Obj.MITHRIL_WARHAMMER):includeWorn(false)
  self.allBars = ItemRequirement:new("Mithril bar (metal bank or bank)", id.Obj.MITHRIL_BAR, 8)
    :alsoCheckBank()
    :alsoCheckMetalBank()
    :setNote("To smith both weapons from scratch")
    :ironman()

  -- counts the ones made during the task
  self.longswordMade = VarRequirement:new("PNR_ITEMS_MADE", 1, ">=")
  self.warhammerMade = VarRequirement:new("PNR_ITEMS_MADE2", 1, ">=")
  self.unfinishedWeapon = ItemRequirement:new("Unfinished weapon", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.heated = ChatMessageRequirement:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  self.goodLongsword = ItemRequirement:new("Mithril longsword + 1 (in your backpack)", id.Obj.MITHRIL_LONGSWORD_UPGRADE_1)
    :includeWorn(false)
  self.goodWarhammer = ItemRequirement:new("Mithril warhammer + 1 (in your backpack)", id.Obj.MITHRIL_WARHAMMER_UPGRADE_1)
    :includeWorn(false)

  self.itemReqs = { self.longsword, self.warhammer, self.fourBars, self.hammer, self.allBars }
  self.skillReqs = {
    SkillRequirement:new(SkillType.SMITHING, 30),
    SkillRequirement:new(SkillType.MINING, 30):setNote("To mine the ore"):ironman(),
  }
  self.generalReqs = { QuestRequirement:new("WHATS_MINE_IS_YOURS_DORIC_TASK2", "Doric's Task II (miniquest)") }
end

function DoricsTaskIII:setupSteps()
  local anvil, forge = id.Loc.PNR_ANVIL_MASTER, id.Loc.PNR_FORGE
  local generals = { id.NPC.GENERAL_BENTNOZE_RED, id.NPC.GENERAL_WARTFACE_GREEN }

  self.talkToDoric = NpcStep:new(
    self,
    "Talk to Doric in his hut north of Falador. You have to make the + 1 weapons yourself after taking the task, so don't buy them.",
    id.NPC.DORIC,
    DORIC
  )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addRecommended(self.longsword, self.warhammer, self.fourBars)
    :addTele()
  self.talkToGenerals = NpcStep:new(
    self,
    "Ask General Bentnoze or General Wartface in Goblin Village what they want. Say no to talking about archaeology.",
    generals,
    GENERALS
  )
    :addDialogStep("No.")
    :addTele()

  self.smithLongsword = LocStep
    :new(
      self,
      "Start a mithril longsword at the forge beside Doric's anvil, so it's hot when you smith it. One you already own is fine too, as long as it's in your backpack.",
      forge,
      FORGE,
      self.twoBars,
      self.hammer
    )
    :makes(id.Obj.MITHRIL_LONGSWORD)
    :addTele()
  self.upgradeLongsword = LocStep:new(
    self,
    "Upgrade the longsword to a mithril longsword + 1 at the forge beside Doric's anvil. Pick Mithril longsword, then the +1 button.",
    forge,
    FORGE,
    self.longsword,
    self.twoBars,
    self.hammer
  )
    :makes(id.Obj.MITHRIL_LONGSWORD_UPGRADE_1)
    :addTele()
  self.smithWarhammer = LocStep
    :new(
      self,
      "Start a mithril warhammer at the forge beside Doric's anvil, so it's hot when you smith it. One you already own is fine too, as long as it's in your backpack.",
      forge,
      FORGE,
      self.twoBars,
      self.hammer
    )
    :makes(id.Obj.MITHRIL_WARHAMMER)
    :addTele()
  self.upgradeWarhammer = LocStep:new(
    self,
    "Upgrade the warhammer to a mithril warhammer + 1 at the forge beside Doric's anvil. Pick Mithril warhammer, then the +1 button.",
    forge,
    FORGE,
    self.warhammer,
    self.twoBars,
    self.hammer
  )
    :makes(id.Obj.MITHRIL_WARHAMMER_UPGRADE_1)
    :addTele()
  local function work(row)
    local heat = LocStep:new(self, "Heat the unfinished weapon at the forge beside Doric's anvil.", forge, FORGE):addTele()
    local finish = LocStep:new(self, "Smith the hot weapon on Doric's anvil until it's finished or has cooled down a lot.", anvil, ANVIL)
      :addTele()
    row:addSubSteps(heat, finish)
    return ConditionalStep:new(self, heat):addStep(self.heated, finish)
  end
  self.workLongsword, self.workWarhammer = work(self.upgradeLongsword), work(self.upgradeWarhammer)

  self.deliverWeapons = NpcStep:new(
    self,
    "Take both weapons back to General Bentnoze or General Wartface in Goblin Village. Say no to talking about archaeology again.",
    generals,
    GENERALS,
    self.goodLongsword,
    self.goodWarhammer
  )
    :addDialogStep("No.")
    :addTele()

  self.replaceWeapons = LocStep:new(
    self,
    "Get your mithril longsword + 1 and mithril warhammer + 1 from the bank, or make new ones at the forge beside Doric's anvil.",
    forge,
    FORGE,
    self.goodLongsword,
    self.goodWarhammer
  )
    :makes(id.Obj.MITHRIL_LONGSWORD_UPGRADE_1, id.Obj.MITHRIL_WARHAMMER_UPGRADE_1)
    :addTele()
  self.deliverWeapons:addSubSteps(self.replaceWeapons)

  local bothMade = Logic.AND(self.longswordMade, self.warhammerMade)
  self.makeTheWeapons = ConditionalStep:new(self, self.smithLongsword)
    :addStep(Logic.AND(bothMade, self.goodLongsword, self.goodWarhammer), self.deliverWeapons)
    :addStep(Logic.AND(self.longswordMade, self.unfinishedWeapon), self.workWarhammer)
    :addStep(self.unfinishedWeapon, self.workLongsword)
    :addStep(bothMade, self.replaceWeapons)
    :addStep(Logic.AND(self.longswordMade, self.warhammer), self.upgradeWarhammer)
    :addStep(self.longswordMade, self.smithWarhammer)
    :addStep(self.longsword, self.upgradeLongsword)
end

function DoricsTaskIII:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.talkToGenerals
  steps[2] = self.makeTheWeapons

  return steps
end

function DoricsTaskIII:getRequiredItems() return self.itemReqs end
function DoricsTaskIII:getSkillRequirements() return self.skillReqs end
function DoricsTaskIII:getGeneralRequirements() return self.generalReqs end
function DoricsTaskIII:getWatchedRequirements() return { self.heated } end

function DoricsTaskIII:getSections()
  return {
    Section:new("The order", { self.talkToDoric, self.talkToGenerals }),
    Section:new(
      "Weapons for the generals",
      { self.smithLongsword, self.upgradeLongsword, self.smithWarhammer, self.upgradeWarhammer, self.deliverWeapons },
      { self.longsword, self.warhammer, self.fourBars, self.hammer }
    ),
  }
end

function DoricsTaskIII:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 750),
    Rewards:new("2,250 charges on the Gofannon amulet"),
  }
end

return DoricsTaskIII
