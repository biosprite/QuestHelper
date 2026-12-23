local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local WidgetStep = require("src/steps/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local CARD1, CARD1_LABEL = id.Component.OBJECT_CHOICE__BUTTON_1, id.Component.OBJECT_CHOICE__BUTTON_TITLE_1
local CARD2, CARD2_LABEL = id.Component.OBJECT_CHOICE__BUTTON_2, id.Component.OBJECT_CHOICE__BUTTON_TITLE_2
local kaqemeex = id.NPC.KAQEMEEX
local kaqemeexLoc = wp(2924, 3484, 0)
local sanfew = id.NPC.SANFEW
local sanfewLoc = wp(2916, 3438, 0)
local caveEntrance = id.Loc.OMGE_SLAYER_CAVE_ENTRANCE
local caveEntranceLoc = wp(2206, 4489, 0)
local spring = id.Loc.OMGE_SLAYER_CAVE_SPRING
local springLoc = wp(2206, 4489, 0)
local caveExit = id.Loc.OMGE_SLAYER_CAVE_WALL_EXIT
local caveExitLoc = wp(2220, 4531, 0)
local fishingSpot = id.Loc.DRUID_FISHING_SPOT_MULTI
local fishingSpotLoc = wp(2906, 3398, 0)

---@class DruidicRitual: QuestHelper
local DruidicRitual = QuestHelper:new("Druidic Ritual", "DRUIDIC_RITUAL")

function DruidicRitual:setupRequirements()
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 1):includeMoneyPouch()
  self.vial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY)

  self.itemReqs = {
    self.coins,
  }

  self.livingWater = ItemRequirement:new("Living water", id.Obj.DRUID_LIVING_WATER)
  self.wyrmwood = ItemRequirement:new("Wandering wyrmwood", id.Obj.DRUID_WYRMWOOD)
  self.stoneFish = ItemRequirement:new("Stone fish", id.Obj.DRUID_STONE_FISH)
  self.stoneScales = ItemRequirement:new("Stone scales", id.Obj.DRUID_STONE_SCALES)
  self.inCave = ZoneRequirement:new(self.slayerCave)
  self.chiselInCard1 = WidgetTextRequirement:new("static", { CARD1_LABEL }, { "Chisel" }, false, false)
  self.chiselInCard2 = WidgetTextRequirement:new("static", { CARD2_LABEL }, { "Chisel" }, false, false)
  self.skillReqs = {}
end

function DruidicRitual:setupZones() self.slayerCave = Zone:new(CoordGrid.new(0, 34, 70, 6, 7), CoordGrid.new(0, 34, 71, 61, 49)) end

function DruidicRitual:setupSteps()
  local allWyrmwoods = { -- Covers every version of Wyrmwoods
    id.NPC.DRUID_WYRMWOOD_WANDERING,
    id.NPC.DRUID_WYRMWOOD_WANDERING_N,
    id.NPC.DRUID_WYRMWOOD_WANDERING_E,
    id.NPC.DRUID_WYRMWOOD_WANDERING_S,
    id.NPC.DRUID_WYRMWOOD_WANDERING_W,
  }

  self.talkToKaqemeex = NpcStep:new(self, "Talk to Kaqemeex.", kaqemeex, kaqemeexLoc)
    :addDialogStep("Talk about Druidic Ritual.")
    :addDialogStep("What do you need help with?")
    :addDialogStep("I'm pretty sure I've heard that before.")
    :addDialogStep("Accept quest")

  self.talkToSanfew = NpcStep:new(self, "Talk to Sanfew.", sanfew, sanfewLoc)
    :addDialogStep("I've been sent to help make an ointment of imbalance for Kaqemeex.")

  self.enterCave = LocStep:new(self, "Enter the Slayer Cave.", caveEntrance, caveEntranceLoc):addRequirements(self.vial)

  self.fillVial = LocStep:new(self, "Fill the vial from the spring.", spring, springLoc):addRequirements(self.vial)

  self.leaveCave = LocStep:new(self, "Exit the cave.", caveExit, caveExitLoc)

  self.baitFish = LocStep:parent(self, "Bait the sparkling fishing spot.", fishingSpot, fishingSpotLoc):addRequirements(self.coins)

  self.useFish = DetailedStep:new(self, "Gather scales from the fish."):addRequirements({ self.stoneFish:setHighlightInInventory() })

  self.useChiselInCard1 = WidgetStep:new(self, "Use the chisel.", CARD1)
  self.useChiselInCard2 = WidgetStep:new(self, "Use the chisel.", CARD2)

  self.gatherScales = ConditionalStep:new(self, self.useFish)
    :addStep(self.chiselInCard1, self.useChiselInCard1)
    :addStep(self.chiselInCard2, self.useChiselInCard2)

  self.takeFromWanderingWyrmwood = NpcStep:new(self, "Pluck some wyrmwood off a wandering wyrmwood.", allWyrmwoods, wp(2912, 3378, 0))

  self.backtoSanfew = NpcStep:new(self, "Return to Sanfew for a cutscene.", sanfew, sanfewLoc)

  self.gatherIngredients = ConditionalStep:new(self, self.enterCave)
    :addStep(Logic.AND(self.inCave, Logic.NOT(self.livingWater)), self.fillVial)
    :addStep(Logic.AND(self.inCave, self.livingWater), self.leaveCave)
    :addStep(Logic.AND(self.livingWater, Logic.NOT(self.wyrmwood)), self.takeFromWanderingWyrmwood)
    :addStep(Logic.AND(self.wyrmwood, Logic.NOT(self.stoneFish)), self.baitFish)
    :addStep(Logic.AND(self.stoneFish, Logic.NOT(self.stoneScales)), self.gatherScales)
    :addStep(self.stoneScales, self.backtoSanfew)
end

function DruidicRitual:loadSteps()
  local steps = {}
  steps[0] = self.talkToKaqemeex
  steps[2] = self.talkToSanfew
  steps[4] = self.gatherIngredients
  return steps
end

function DruidicRitual:getCombatRequirements() return {} end

function DruidicRitual:getRequiredItems() return self.itemReqs end

function DruidicRitual:getSkillRequirements() return self.skillReqs end

function DruidicRitual:getSections()
  return {
    Section:new("Getting started", { self.talkToKaqemeex, self.talkToSanfew }),
    Section:new("Untainted living water", { self.enterCave, self.fillVial, self.leaveCave }, {}),
    Section:new("Wandering wyrmwood", { self.takeFromWanderingWyrmwood }),
    Section:new("Stone scales", { self.baitFish, self.useFish, self.useChiselInCard1 }, {}),
    Section:new("Finishing up", { self.backtoSanfew }),
  }
end

function DruidicRitual:getRewards()
  return {
    Reward:questPoints(4),
    Reward:experience(SkillType.HERBLORE, 250),
    Reward:item("Grimy guam (noted)", 15, 200),
    Reward:item("Eye of newt (noted)", 15, 222),
  }
end

return DruidicRitual
