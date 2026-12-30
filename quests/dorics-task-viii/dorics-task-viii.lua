local ChatMessageRequirement = require("src/requirements/chat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInvSlot = require("src/requirements/freeinvslot")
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
local STUMP = wp(2944, 3328, 0)

---@class DoricsTaskVIII: QuestHelper
local DoricsTaskVIII = QuestHelper:new("Doric's Task VIII (miniquest)", "WHATS_MINE_IS_YOURS_DORIC_TASK8")

function DoricsTaskVIII:setupRequirements()
  self.twentyBars = ItemRequirement:new("Necronium bar (metal bank works)", id.Obj.NECRONIUM_BAR, 20):alsoCheckMetalBank()
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.freeSlots = FreeInvSlot:new(2)

  self.crate = ItemRequirement:new("Weapons crate", id.Obj.PNR_MONKEY_CRATE)
  self.crateToFill = ItemRequirement:new("Weapons crate", id.Obj.PNR_MONKEY_CRATE):setHighlightInInventory(true)
  self.greataxe = ItemRequirement:new("Necronium 2h greataxe", id.Obj.NECRONIUM_2H_GREATAXE):includeWorn(false)
  self.unfinishedGreataxe = ItemRequirement:new("Unfinished greataxe", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.heated = ChatMessageRequirement:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  self.greataxesMade = VarRequirement:new("PNR_ITEMS_MADE", 5, ">=")
  self.crateFull = VarRequirement:new("PNR_MONKEY_CRATE_HELD", 5, ">=")

  self.itemReqs = { self.twentyBars, self.hammer, self.freeSlots }
  self.skillReqs = {
    SkillRequirement:new(SkillType.SMITHING, 70),
    SkillRequirement:new(SkillType.MINING, 70):setNote("To mine the ore"):ironman(),
  }
  self.generalReqs = { QuestRequirement:new("WHATS_MINE_IS_YOURS_DORIC_TASK7", "Doric's Task VII (miniquest)") }
end

function DoricsTaskVIII:setupSteps()
  local anvil, forge = id.Loc.PNR_ANVIL_MASTER, id.Loc.PNR_FORGE

  self.talkToDoric = NpcStep
    :new(
      self,
      "Talk to Doric in his hut north of Falador with 2 free backpack spaces. You have to make the greataxes yourself after he gives you the crate, so don't buy any.",
      id.NPC.DORIC,
      DORIC,
      self.freeSlots
    )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addDialogStep("I'm sure it will be fine.")
    :addRecommended(self.twentyBars)
    :addTele()
  self.getCrate = NpcStep:new(
    self,
    "Get the weapons crate from Doric. Tell him you lost an item, then pick the weapons crate.",
    id.NPC.DORIC,
    DORIC,
    self.freeSlots
  )
    :addDialogStep("I lost an item you gave me.")
    :addDialogStep("Weapons crate.")
    :addDialogStep("I'm sure it will be fine.")
    :addTele()

  self.smithGreataxes = LocStep
    :new(
      self,
      "Start five necronium 2h greataxes at once at the forge beside Doric's anvil. The crate only takes plain ones you made after getting it.",
      forge,
      FORGE,
      self.twentyBars,
      self.hammer
    )
    :makes(id.Obj.NECRONIUM_2H_GREATAXE)
    :makeAmount(5, "PNR_ITEMS_MADE")
    :addTele()
  self.heatGreataxe = LocStep:new(self, "Heat the unfinished greataxe at the forge beside Doric's anvil.", forge, FORGE):addTele()
  self.finishGreataxe =
    LocStep:new(self, "Smith the hot greataxe on Doric's anvil until it's finished or has cooled down a lot.", anvil, ANVIL):addTele()
  self.workGreataxe = ConditionalStep:new(self, self.heatGreataxe):addStep(self.heated, self.finishGreataxe)
  self.smithGreataxes:addSubSteps(self.heatGreataxe, self.finishGreataxe, self.getCrate)
  self.fillCrate = DetailedStep:new(
    self,
    "Add all five greataxes to the weapons crate in your backpack. You can't take them out again.",
    nil,
    self.crateToFill,
    self.greataxe
  ):addDialogStep("Yes.")

  self.placeCrate = LocStep:new(
    self,
    "Investigate the tree stump behind the gem store in south-west Falador and place the full crate on it.",
    { id.Loc.PNR_MONKEY_TREESTUMP_MULTI, id.Loc.PNR_MONKEY_TREE_STUMP },
    STUMP,
    self.crate
  )
    :addDialogStep("Yes.")
    :addTele()
  self.watchCrate = LocStep:new(
    self,
    "Investigate the tree stump to hide and see who takes the greataxes.",
    { id.Loc.PNR_MONKEY_TREESTUMP_MULTI, id.Loc.PNR_MONKEY_TREE_STUMP_CRATE },
    STUMP
  ):addTele()
  self.searchCrate = LocStep:new(
    self,
    "Investigate the tree stump once more to see what was left behind.",
    { id.Loc.PNR_MONKEY_TREESTUMP_MULTI, id.Loc.PNR_MONKEY_TREE_STUMP_CRATE },
    STUMP
  ):addTele()
  self.placeCrate:addSubSteps(self.watchCrate)

  self.fillTheOrder = ConditionalStep:new(self, self.smithGreataxes)
    :addStep(Logic.NOT(self.crate), self.getCrate)
    :addStep(self.crateFull, self.placeCrate)
    :addStep(Logic.AND(self.greataxe, self.greataxesMade), self.fillCrate)
    :addStep(self.unfinishedGreataxe, self.workGreataxe)
end

function DoricsTaskVIII:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.fillTheOrder
  steps[2] = self.watchCrate
  steps[3] = self.searchCrate

  return steps
end

function DoricsTaskVIII:getRequiredItems() return self.itemReqs end
function DoricsTaskVIII:getSkillRequirements() return self.skillReqs end
function DoricsTaskVIII:getGeneralRequirements() return self.generalReqs end
function DoricsTaskVIII:getWatchedRequirements() return { self.heated } end

function DoricsTaskVIII:getSections()
  return {
    Section:new("The suspicious note", { self.talkToDoric }, { self.freeSlots }),
    Section:new("Five greataxes", { self.smithGreataxes, self.fillCrate }, { self.twentyBars, self.hammer }),
    Section:new("The mysterious client", { self.placeCrate, self.searchCrate }, { self.crate }),
  }
end

function DoricsTaskVIII:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 20000),
    Rewards:new("60,000 charges on the Gofannon amulet"),
  }
end

return DoricsTaskVIII
