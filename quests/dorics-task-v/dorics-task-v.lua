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
local MONTAI = wp(2523, 3211, 0)

---@class DoricsTaskV: QuestHelper
local DoricsTaskV = QuestHelper:new("Doric's Task V (miniquest)", "WHATS_MINE_IS_YOURS_DORIC_TASK5")

function DoricsTaskV:setupRequirements()
  local function runeBars(n) return ItemRequirement:new("Rune bar (metal bank works)", id.Obj.RUNITE_BAR, n):alsoCheckMetalBank() end
  local function steelBars(n) return ItemRequirement:new("Steel bar (metal bank works)", id.Obj.STEEL_BAR, n):alsoCheckMetalBank() end

  self.twoRuneBars, self.fiveSteelBars = runeBars(2), steelBars(5)
  self.sixRuneBars = runeBars(6)
  self.plainSwords = ItemRequirement:new("Rune sword", id.Obj.RUNE_SWORD, 3):includeWorn(false)
  self.steelPlatebodies = ItemRequirement:new("Steel platebody", id.Obj.STEEL_PLATEBODY, 4):includeWorn(false)
  self.allRuneBars = ItemRequirement:new("Rune bar (metal bank or bank)", id.Obj.RUNITE_BAR, 12)
    :alsoCheckBank()
    :alsoCheckMetalBank()
    :setNote("To smith the swords from scratch")
    :ironman()
  self.allSteelBars = ItemRequirement:new("Steel bar (metal bank or bank)", id.Obj.STEEL_BAR, 20)
    :alsoCheckBank()
    :alsoCheckMetalBank()
    :setNote("To smith the steel platebodies")
    :ironman()
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")

  self.steelPlatebody =
    ItemRequirement:new("Steel platebody", id.Obj.STEEL_PLATEBODY):includeWorn(false):setHighlightInInventory():setRightClick()
  self.runeSword = ItemRequirement:new("Rune sword", id.Obj.RUNE_SWORD):includeWorn(false)
  self.unfinishedItem = ItemRequirement:new("Unfinished item", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.heated = ChatMessageRequirement:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  -- counted from accepting the task
  self.swordsMade = VarRequirement:new("PNR_ITEMS_MADE", 3, ">=")
  self.platebodiesMade = VarRequirement:new("PNR_ITEMS_MADE2", 4, ">=")
  self.gnomePlatebodies = ItemRequirement:new("Gnome platebody", id.Obj.PNR_GNOME_PLATEBODY, 4)
  self.goodSwords = ItemRequirement:new("Rune sword + 1 (in your backpack)", id.Obj.RUNE_SWORD_UPGRADE_1, 3):includeWorn(false)

  self.itemReqs = { self.plainSwords, self.sixRuneBars, self.steelPlatebodies, self.hammer, self.allRuneBars, self.allSteelBars }
  self.skillReqs = {
    SkillRequirement:new(SkillType.SMITHING, 50),
    SkillRequirement:new(SkillType.MINING, 50):setNote("To mine the ore"):ironman(),
  }
  self.generalReqs = { QuestRequirement:new("WHATS_MINE_IS_YOURS_DORIC_TASK4", "Doric's Task IV (miniquest)") }
end

function DoricsTaskV:setupSteps()
  local anvil, forge = id.Loc.PNR_ANVIL_MASTER, id.Loc.PNR_FORGE

  self.talkToDoric = NpcStep:new(
    self,
    "Talk to Doric in his hut north of Falador. You have to make the rune swords + 1 yourself after taking the task, so don't buy them.",
    id.NPC.DORIC,
    DORIC
  )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addRecommended(self.plainSwords, self.sixRuneBars, self.steelPlatebodies)
    :addTele()

  self.smithPlatebodies = LocStep
    :new(
      self,
      "Start steel platebodies at the forge beside Doric's anvil, four in all, then turn them into gnome platebodies on his anvil. Bought steel ones are fine too, as long as they're in your backpack.",
      forge,
      FORGE,
      self.fiveSteelBars,
      self.hammer
    )
    :makes(id.Obj.STEEL_PLATEBODY)
    :addTele()
  self.makeGnomePlatebodies = LocStep
    :new(
      self,
      "Right-click a steel platebody, choose Use and click Doric's anvil to turn it into a gnome platebody. Raise the amount to make them all at once, you need 4. No other anvil can do it.",
      anvil,
      ANVIL,
      self.steelPlatebody,
      self.hammer
    )
    :makes(id.Obj.PNR_GNOME_PLATEBODY)
    :makeAmount(4)
    :addIcon(id.Obj.STEEL_PLATEBODY)
    :addTele()
  self.smithSwords = LocStep
    :new(
      self,
      "Start rune swords at the forge beside Doric's anvil, three in all, then upgrade each to + 1. Plain ones you already own are fine too, as long as they're in your backpack.",
      forge,
      FORGE,
      self.twoRuneBars,
      self.hammer
    )
    :makes(id.Obj.RUNE_SWORD)
    :addTele()
  self.upgradeSwords = LocStep:new(
    self,
    "Upgrade each sword to a rune sword + 1 at the forge beside Doric's anvil. Pick Rune sword, then the +1 button.",
    forge,
    FORGE,
    self.runeSword,
    self.twoRuneBars,
    self.hammer
  )
    :makes(id.Obj.RUNE_SWORD_UPGRADE_1)
    :addTele()
  local function work(row, upgrade)
    local heat = LocStep:new(self, "Heat the unfinished item at the forge beside Doric's anvil.", forge, FORGE):addTele()
    local finish = LocStep:new(self, "Smith the hot item on Doric's anvil until it's finished or has cooled down a lot.", anvil, ANVIL)
      :addTele()
    row:addSubSteps(upgrade, heat, finish)
    return ConditionalStep:new(self, heat):addStep(self.heated, finish)
  end
  self.workPlatebody = work(self.smithPlatebodies, self.makeGnomePlatebodies)
  self.workSword = work(self.smithSwords, self.upgradeSwords)

  self.deliverOrder = NpcStep:new(
    self,
    "Take the swords and gnome platebodies to Commander Montai, the gnome in red on the battlefield south of Ardougne.",
    id.NPC.COMMANDER_MONTAI,
    MONTAI,
    self.goodSwords,
    self.gnomePlatebodies
  ):addTele()

  self.replaceOrder = LocStep
    :new(
      self,
      "Get your 3 rune swords + 1 and 4 gnome platebodies from the bank. If you've lost any, make new ones at the forge and anvil in Doric's hut.",
      forge,
      FORGE,
      self.goodSwords,
      self.gnomePlatebodies
    )
    :makes(id.Obj.RUNE_SWORD_UPGRADE_1)
    :addTele()
  self.deliverOrder:addSubSteps(self.replaceOrder)

  local orderMade, platebodiesLeft = Logic.AND(self.swordsMade, self.platebodiesMade), Logic.NOT(self.platebodiesMade)
  self.makeTheOrder = ConditionalStep:new(self, self.smithSwords)
    :addStep(Logic.AND(orderMade, self.goodSwords, self.gnomePlatebodies), self.deliverOrder)
    :addStep(orderMade, self.replaceOrder)
    :addStep(Logic.AND(platebodiesLeft, self.unfinishedItem), self.workPlatebody)
    :addStep(Logic.AND(platebodiesLeft, self.steelPlatebody), self.makeGnomePlatebodies)
    :addStep(platebodiesLeft, self.smithPlatebodies)
    :addStep(self.unfinishedItem, self.workSword)
    :addStep(self.runeSword, self.upgradeSwords)
end

function DoricsTaskV:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.makeTheOrder

  return steps
end

function DoricsTaskV:getRequiredItems() return self.itemReqs end
function DoricsTaskV:getSkillRequirements() return self.skillReqs end
function DoricsTaskV:getGeneralRequirements() return self.generalReqs end
function DoricsTaskV:getWatchedRequirements() return { self.heated } end

function DoricsTaskV:getSections()
  return {
    Section:new("Starting off", { self.talkToDoric }),
    Section:new("Gnome platebodies", { self.smithPlatebodies }, { self.steelPlatebodies, self.hammer }),
    Section:new("Rune swords", { self.smithSwords, self.deliverOrder }, { self.plainSwords, self.sixRuneBars, self.hammer }),
  }
end

function DoricsTaskV:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 5000),
    Rewards:new("15,000 charges on the Gofannon amulet"),
  }
end

return DoricsTaskV
