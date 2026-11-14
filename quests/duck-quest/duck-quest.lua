--To reset:
--!setvar QUEST_DUCK_PERM_1 0

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ShopStep = require("src/steps/shop")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class QuestDuck: QuestHelper
local QuestDuck = QuestHelper:new("Duck Quest", "QUEST_DUCK")

local breadstix = id.NPC.QUEST_DUCK_DRUID
local breadstixLoc = wp(3161, 3356, 0)
local jatix = id.NPC.OMGE_SKILL_MASTER_HERBLORE
local jatixLoc = wp(2919, 3431, 0)
local jemima = id.NPC.QUEST_DUCK_HOST
local jemimaLoc = wp(2282, 1625, 0)
local invigilatoad = id.NPC.QUEST_DUCK_INVIGILATOR
local invigilatoadLoc = wp(2280, 1625, 0)
local parents = { id.NPC.QUEST_DUCK_PARENT_1, id.NPC.QUEST_DUCK_PARENT_2 }
local parentsLoc = wp(2275, 1645, 2)

local waddleWillow = { id.Loc.QUEST_DUCK_TREE_MULTI, id.Loc.QUEST_DUCK_TREE_ACTIVE }
local waddleWillowLoc = wp(3161, 3358, 0)
local fishingSpot = { id.Loc.QUEST_DUCK_FISHING_MULTI, id.Loc.QUEST_DUCK_FISHING_ACTIVE }
local fishingSpotLoc = wp(3087, 3224, 0)
local duckFoodSack = id.Loc.RUNEPASS_1_DUCK_FOOD_SACK
local duckFoodSackLoc = wp(2996, 3359, 0)
local peas = id.Loc.QUEST_DUCK_PEAS
local peasLocs = {
  wp(2282, 1619, 0),
  wp(2275, 1613, 0),
  wp(2261, 1619, 0),
  wp(2252, 1630, 0),
  wp(2248, 1632, 0),
  wp(2252, 1642, 0),
}
local relaxSpot = { id.Loc.QUEST_DUCK_RELAX_SPOT_5_MULTI, id.Loc.QUEST_DUCK_RELAX_SPOT_5_ACTIVE }
local relaxSpotLoc = wp(2262, 1647, 0)
local lowerButton = id.Loc.QUEST_DUCK_GLASS_BUTTON_1
local lowerButtonLoc = wp(2288, 1642, 0)
local upperButton = id.Loc.QUEST_DUCK_GLASS_BUTTON_2
local upperButtonLoc = wp(2273, 1635, 0)
local treeBud = id.Loc.QUEST_DUCK_TREE_BUD
local treeBudLoc = wp(2289, 1645, 0)
local toadStatue = { id.Loc.QUEST_DUCK_STONE_TOAD_MULTI, id.Loc.QUEST_DUCK_STONE_TOAD, id.Loc.QUEST_DUCK_STONE_TOAD_ACTIVE }
local toadStatueLoc = wp(2276, 1654, 0)

local debris = id.Loc.QUEST_DUCK_DEBRIS_CHILD -- they all get highlighted with the child, so just mapping locations for arrows
local debrisLocs = {
  [2] = wp(3103, 3212, 0),
  [3] = wp(3115, 3206, 0),
  [4] = wp(3125, 3196, 0),
  [5] = wp(3135, 3194, 0),
  [6] = wp(3146, 3196, 0),
  [7] = wp(3168, 3198, 0),
  [8] = wp(3182, 3196, 0),
  [9] = wp(3206, 3191, 0),
  [10] = wp(3239, 3193, 0),
  [11] = wp(3230, 3232, 0),
  [12] = wp(3210, 3259, 0),
  [13] = wp(3200, 3279, 0),
  [14] = wp(3190, 3283, 0),
  [15] = wp(3173, 3286, 0),
  [16] = wp(3166, 3294, 0),
  [17] = wp(3173, 3304, 0),
  [18] = wp(3177, 3318, 0),
  [19] = wp(3178, 3337, 0),
  [20] = wp(3176, 3358, 0),
  [21] = wp(3164, 3357, 0),
}

function QuestDuck:setupRequirements()
  self.duckFood = ItemRequirement:new("Duck Food", id.Obj.RUNEPASS_1_DUCK_FOOD)
  self.vialOfWater = ItemRequirement:new("Vial of Water", id.Obj.VIAL_WATER)
  self.itemReqs = {
    self.duckFood:copy():setObtainableDuringQuest(),
    self.vialOfWater:copy():setObtainableDuringQuest(),
  }
  self.duckspeakPotion = ItemRequirement:new("Duckspeak potion", id.Obj.QUEST_DUCK_POTION)
  self.skillReqs = {}
  self.lowerButtonSeen = VarRequirement:new("QUEST_DUCK_LIGHT_BUTTON_SEEN", 1)
  self.ducklingOnButton = VarRequirement:new("QUEST_DUCK_STATUE_BUTTON", 1)
  self.lightOn = VarRequirement:new("QUEST_DUCK_STATUE_BUTTON", 2)
  self.inCutscene = VarRequirement:new("CUTSCENE_STATUS", 1)
  self.inCutscene:register() -- keeping it alive, since it stopped if a step progressed in a cutscene otherwise.
  self.convinceStarted = VarRequirement:new("QUEST_DUCK_CONVINCE_DUCKLING", 1, ">=")
  self.shopOpen = WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true)
  self.inPaddlington = ZoneRequirement:new({ self.paddlington, self.paddlingtonButHigher })
  self.onFloor0 = ZoneRequirement:new({ self.paddlington })
end

function QuestDuck:setupZones()
  self.paddlington = Zone:new(wp(2303, 1668, 0), wp(2244, 1598, 0))
  self.paddlingtonButHigher = Zone:new(wp(2303, 1668, 2), wp(2244, 1598, 2))
end

function QuestDuck:setupSteps()
  --NPCsteps
  self.talkToBreadstix = NpcStep:new(self, "Talk to Breadstix.", breadstix, breadstixLoc)
    :addDialogStep("What are you up to at the moment?")
    :addDialogStep("What's the language? (Continue Quest)")
  self.tradeJatix = NpcStep:new(self, "Trade with Jatix in Taverley.", jatix, jatixLoc)
  self.showPotion = NpcStep:new(self, "Talk to Breadstix.", breadstix, breadstixLoc)
  self.getNewPotion = NpcStep:new(self, "Talk to Breadstix for a new duckspeak potion.", breadstix, breadstixLoc)
  self.talkToJemima = NpcStep:new(self, "Talk to Jemima.", jemima, jemimaLoc):addDialogStep("Okay - I'll start the Inducktion.")
  self.talkToInvigilatoad = NpcStep:new(self, "Talk to Invigilatoad.", invigilatoad, invigilatoadLoc):addDialogStep("Yes.")
  self.talkToInvigilatoadAgain = NpcStep:new(self, "Return to Invigilatoad.", invigilatoad, invigilatoadLoc):addDialogStep("Yes.")
  self.talkToInvigilatoadAfterRelaxing = NpcStep:new(self, "Talk to Invigilatoad.", invigilatoad, invigilatoadLoc)
  self.talkToParents = NpcStep:new(self, "Talk to Duckling's mum or Duckling's dad.", parents, parentsLoc)
  self.finishWithBreadstix = NpcStep:new(self, "Finish the conversation with Breadstix.", breadstix, breadstixLoc)

  --LocSteps
  self.startQuest = LocStep:new(self, "Fish at the 'Fishing spot?' in Draynor Village.", fishingSpot, fishingSpotLoc)
    :addDialogStep("Accept Quest")
  self.fishAgain = LocStep:new(self, "Fish at the 'Fishing spot?' again.", fishingSpot, fishingSpotLoc)
  self.getDuckFood = LocStep:new(self, "Take some duck food from the sack in Falador.", duckFoodSack, duckFoodSackLoc)
  self.enterWillow = LocStep:new(self, "Inspect the Waddle Willow to go back into Paddlington.", waddleWillow, waddleWillowLoc)
    :addDialogStep("Yes.")
  self.eatPeas = LocStep:new(self, "Eat all 6 peas.", peas, peasLocs[1]):addCoords(peasLocs)
  self.relax = LocStep:new(self, "Sit down at the best relaxing spot.", relaxSpot, relaxSpotLoc)
  self.inspectLowerButton = LocStep:new(self, "Inspect the first button on the east side.", lowerButton, lowerButtonLoc)
  self.pressLowerButton = LocStep:new(self, "Press the first button again.", lowerButton, lowerButtonLoc)
  self.pressUpperButton = LocStep:new(self, "Press the second button, south of the badger.", upperButton, upperButtonLoc)
    :addDialogStep("Something might happen?")
  self.convinceAtLowerButton = LocStep:new(self, "Press the first button again.", lowerButton, lowerButtonLoc)
    :addDialogStep("Something might happen?")
  self.useTreeBud = LocStep:new(self, "Interact with the tree bud.", treeBud, treeBudLoc)
  self.useToadStatue = LocStep:new(self, "Interact with the toad statue.", toadStatue, toadStatueLoc)
  self.getBackUp = LocStep:new(self, "Interact with the toad statue.", toadStatue, toadStatueLoc)

  --ShopSteps
  self.pickVial = ShopStep:new(self, "Buy a vial of water.", id.Obj.VIAL_WATER, jatixLoc)

  --DetailedSteps
  self.watchCutscene = DetailedStep:new(self, "Watch the cutscene.")
    :addDialogStep("There, there! We'll find your family!")
    :addDialogStep("I am also panicking.")
  self.watchPaddlingtonCutscene = DetailedStep:new(self, "Watch the cutscene.")
  self.makePotion = DetailedStep:new(self, "Use the duck food on the vial of water.")
    :addRequirements({ self.duckFood:setHighlightInInventory(), self.vialOfWater:setHighlightInInventory() })
  self.drinkPotion = DetailedStep:new(self, "Drink the duckspeak potion.", nil, self.duckspeakPotion:setHighlightInInventory())
    :addDialogStep("Yes.")

  --ConditionalSteps
  self.followTrail = ConditionalStep:new(self, self.watchCutscene, "Follow the trail of nest debris.")
  for count, pile in pairs(debrisLocs) do
    local pickUp = LocStep:new(self, "Pick up the nest debris. (" .. count - 1 .. "/20)", debris, pile)
    self.followTrail:addStep(VarRequirement:new("QUEST_DUCK_DEBRIS_COLLECTED", count), pickUp)
  end
  self.followTrail:addSubSteps(self.fishAgain)
  self.openingCutscene = ConditionalStep:new(self, self.fishAgain):addStep(self.inCutscene, self.watchCutscene)
  self.tradeJatix:addSubSteps(self.pickVial)
  self.potionStep = ConditionalStep:new(self, self.tradeJatix)
    :addStep(self.duckspeakPotion, self.showPotion)
    :addStep(Logic.AND(self.duckFood, self.vialOfWater), self.makePotion)
    :addStep(self.vialOfWater, self.getDuckFood)
    :addStep(self.shopOpen, self.pickVial)
  self.drinkPotion:addSubSteps(self.getNewPotion)
  self.drinkStep = ConditionalStep:new(self, self.getNewPotion):addStep(self.duckspeakPotion, self.drinkPotion)
  self.inPaddlingtonOr = function(step, row)
    row = row or step
    local backIn = self.enterWillow:copy()
    row:addSubSteps(backIn)
    return ConditionalStep:new(self, step):addStep(Logic.NOT(self.inPaddlington), backIn)
  end
  self.watchCutsceneOr = function(step)
    local watch = DetailedStep:new(self, "Watch the cutscene.")
    step:addSubSteps(watch)
    return ConditionalStep:new(self, step):addStep(self.inCutscene, watch)
  end
  self.watchPaddlingtonCutscene:addSubSteps(self.talkToInvigilatoadAfterRelaxing)
  self.enterPaddlington = ConditionalStep:new(self, self.talkToInvigilatoadAfterRelaxing)
    :addStep(self.inCutscene, self.watchPaddlingtonCutscene)
  self.pressLowerButton:addSubSteps(self.convinceAtLowerButton)
  self.buttonPuzzle = ConditionalStep:new(self, self.inPaddlingtonOr(self.inspectLowerButton), "Light up the toad statue.")
    :addStep(self.lightOn, self.inPaddlingtonOr(self.useTreeBud))
    :addStep(self.ducklingOnButton, self.inPaddlingtonOr(self.pressLowerButton))
    :addStep(self.convinceStarted, self.inPaddlingtonOr(self.convinceAtLowerButton, self.pressLowerButton))
    :addStep(self.lowerButtonSeen, self.inPaddlingtonOr(self.pressUpperButton))
  self.goToParents = ConditionalStep:new(self, self.talkToParents:addSubSteps(self.getBackUp)):addStep(self.onFloor0, self.getBackUp)
end

function QuestDuck:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.openingCutscene
  steps[10] = self.followTrail
  steps[15] = self.talkToBreadstix
  steps[20] = self.talkToBreadstix
  steps[25] = self.potionStep
  steps[30] = self.drinkStep
  steps[35] = self.inPaddlingtonOr(self.talkToJemima)
  steps[40] = self.inPaddlingtonOr(self.talkToJemima)
  steps[45] = self.inPaddlingtonOr(self.watchCutsceneOr(self.talkToJemima), self.talkToJemima)
  steps[50] = self.inPaddlingtonOr(self.talkToInvigilatoad)
  steps[55] = self.inPaddlingtonOr(self.watchCutsceneOr(self.talkToInvigilatoad), self.talkToInvigilatoad)
  steps[60] = self.inPaddlingtonOr(self.eatPeas)
  steps[65] = self.inPaddlingtonOr(self.talkToInvigilatoadAgain)
  steps[70] = self.inPaddlingtonOr(self.talkToInvigilatoadAgain)
  steps[75] = self.inPaddlingtonOr(self.watchCutsceneOr(self.relax), self.relax)
  steps[80] = self.inPaddlingtonOr(self.enterPaddlington, self.watchPaddlingtonCutscene)
  steps[90] = self.buttonPuzzle
  steps[95] = self.inPaddlingtonOr(self.useToadStatue)
  steps[100] = self.inPaddlingtonOr(self.useToadStatue)
  steps[105] = self.inPaddlingtonOr(self.goToParents, self.talkToParents)
  steps[110] = self.finishWithBreadstix
  return steps
end

function QuestDuck:stop() --modifying the end state to unregister the cutscene var checker manually
  QuestHelper.stop(self)
  self.inCutscene:unregister()
end

function QuestDuck:getCombatRequirements() return {} end

function QuestDuck:getRequiredItems() return self.itemReqs end

function QuestDuck:getSkillRequirements() return self.skillReqs end

function QuestDuck:getSections()
  return {
    Section:new("Getting started", { self.startQuest, self.followTrail }),
    Section:new(
      "The duckspeak potion",
      { self.talkToBreadstix, self.tradeJatix, self.getDuckFood, self.makePotion, self.showPotion, self.drinkPotion }
    ),
    Section:new("The Inducktion", {
      self.talkToJemima,
      self.talkToInvigilatoad,
      self.eatPeas,
      self.talkToInvigilatoadAgain,
      self.relax,
    }),
    Section:new("Paddlington", {
      self.watchPaddlingtonCutscene,
      self.inspectLowerButton,
      self.pressUpperButton,
      self.pressLowerButton,
      self.useTreeBud,
      self.useToadStatue,
    }),
    Section:new("Finishing up", { self.talkToParents, self.finishWithBreadstix }),
  }
end

function QuestDuck:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("500 Herblore XP lamp", 1, id.Obj.QUEST_DUCK_REWARD_LAMP),
    Reward:item("Monty the rubber duckie", 1, id.Obj.QUEST_DUCK_REWARD_DUCK),
    Reward:new("Duckling pet", "UNLOCK"),
    Reward:new("Access to Paddlington", "UNLOCK"),
  }
end

return QuestDuck
