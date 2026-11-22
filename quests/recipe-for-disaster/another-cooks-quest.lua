--[[To reset:
!setvar 100INTRO 0
!setvar 100COUNCIL 0
!setvar HUNDRED_DAVE 0
!setvar HUNDRED_DWARF 0
!setvar 100_PIRATE_QUEST 0
!setvar 100_OGRE 0
!setvar HUNDRED_ILM_VAR_1 0
!setvar HUNDRED_ALREADY_COMPLETED 0
!setvar 100GUIDE_ALREADY_COMPLETED 0
!setvar 100VARZE_ALREADY_COMPLETED 0
!setvar HUNDRED_ILM_ALREADY_COMPLETED 0
!setvar OGRE_SPIT_ROASTER 0
!setvar DAVE_MAIN 0
!setvar DAVE_VARBIT 0
!setvar DAVE_VARBIT_2 0
!setvar DAVE_VARBIT_3 0
!setvar DAVE_VARBIT_4 0
!setvar APMEKEN_MASTERVAR 0
!setvar APMEKEN_SECONDVAR 0
!setvar APMEKEN_THIRDVAR 0
!setvar APMEKEN_TEMP 0
!setvar APMEKEN_ALREADY_COMPLETED 0

The other Recipe for Disaster subquests need Another Cook's Quest, so they're reset too,
along with their needed sequels (Evil Dave's Big Day Out, Do No Evil).
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")

local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint

local jatix = id.NPC.OMGE_SKILL_MASTER_HERBLORE
local jatixLoc = wp(2919, 3431, 0)
local bartender = id.NPC.DRAGON_BARTENDER
local bartenderLoc = wp(2556, 3078, 0)
local heckelFunch = id.NPC.GNOME_HECKELFUNCH
local heckelFunchLoc = wp(2491, 3487, 1)

local tomatoCrate = id.Loc.PILLORY_ROTTEN_TOMATO_CRATE
local tomatoCrateLoc = wp(2685, 3485, 0)
local kitchenDoor = id.Loc.HUNDRED_LUMBRIDGE_DOOR
local kitchenDoorLoc = wp(3207, 3217, 0)

local cocktailGlassLoc = wp(2489, 3489, 1)
local cocktailShakerLoc = wp(2449, 3510, 1)

---@class AnotherCooksQuest: QuestHelper
local AnotherCooksQuest = QuestHelper:new("Recipe for Disaster: Another Cook's Quest", "RECIPE_FOR_DISASTER_INTRO")

function AnotherCooksQuest:setupRequirements()
  self.eyeOfNewt = ItemRequirement:new("Eye of newt", id.Obj.EYE_OF_NEWT)
  self.greenmansAle = ItemRequirement:new("Greenman's ale", id.Obj.GREENMANS_ALE):costs(10)
  self.rottenTomato = ItemRequirement:new("Rotten tomato", id.Obj.ROTTEN_TOMATO):costs(1)
  self.ashes = ItemRequirement:new("Ashes", id.Obj.ASHES):setHighlightInInventory()
  self.fruitBlast = ItemRequirement:new("Fruit Blast", id.Obj.FRUIT_BLAST):setHighlightInInventory()
  self.dirtyBlast = ItemRequirement:new("Dirty blast", id.Obj.HUNDRED_FRUIT_BLAST)

  self.cocktailGlass = ItemRequirement:new("Cocktail glass", id.Obj.COCKTAIL_GLASS_EMPTY)
  self.cocktailShaker = ItemRequirement:new("Cocktail shaker", id.Obj.COCKTAIL_SHAKER):setHighlightInInventory()
  self.pineapple = ItemRequirement:new("Pineapple", id.Obj.PINEAPPLE):costs(2)
  self.twoLemons = ItemRequirement:new("Lemon", id.Obj.LEMON, 2):costs(2)
  self.lemon = ItemRequirement:new("Lemon", id.Obj.LEMON):costs(2):setHighlightInInventory()
  self.orange = ItemRequirement:new("Orange", id.Obj.ORANGE):costs(70)
  self.mixedBlast = ItemRequirement:new("Mixed blast", id.Obj.ALUFT_SHAKER_FRUIT_BLAST):setHighlightInInventory()
  self.lemonSlices = ItemRequirement:new("Lemon slices", id.Obj.LEMON_SLICES)

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)

  self.tomatoShopOpen = RfdShared.shopOpenAt("At Pelters' veg stall", tomatoCrateLoc) --never knew that had a name lel
  self.jatixShopOpen = RfdShared.shopOpenAt("At Jatix's Herblore Shop", jatixLoc)
  self.heckelShopOpen = RfdShared.shopOpenAt("At Funch's Fine Groceries", heckelFunchLoc)
  self.inCutscene = VarRequirement:new("CUTSCENE_STATUS", 1)

  local blastMade = Logic.OR(self.fruitBlast, self.dirtyBlast)
  self.itemReqs = {
    self.eyeOfNewt:copy():setObtainableDuringQuest(),
    self.greenmansAle:copy():setObtainableDuringQuest(),
    self.rottenTomato:copy():setObtainableDuringQuest(),
    self.ashes,
    self.fruitBlast:copy():setObtainableDuringQuest(),
    CostRequirement:new({
      self.rottenTomato,
      self.greenmansAle,
      self.pineapple:copy():hideConditioned(blastMade),
      self.twoLemons:copy():hideConditioned(blastMade),
      self.orange:copy():hideConditioned(blastMade),
    }),
  }

  self.skillReqs = {
    SkillRequirement:new(SkillType.COOKING, 10),
  }
end

function AnotherCooksQuest:setupSteps()
  self.startQuest = RfdShared.talkToCook(self, "Talk to the Cook in the Lumbridge Castle kitchen."):addDialogStep(
    "Do you have any other quests for me?",
    "Angry! It makes me angry!",
    "I don't really care to be honest.",
    "What seems to be the problem?",
    "Accept quest"
  )
  self.tradeJatix = NpcStep:new(self, "Trade Jatix, south of Sanfew's house in Taverley.", jatix, jatixLoc):addTele()
  self.buyAle = NpcStep:new(self, "Buy a Greenman's ale from the pub in Yanille.", bartender, bartenderLoc)
    :addDialogStep("Can I have some Greenman's Ale?")
    :addTele()
  self.tradeHeckelFunch = NpcStep:new(self, "Trade Heckel Funch.", heckelFunch, heckelFunchLoc)
  self.handIn =
    RfdShared.talkToCook(self, "Give the Cook the ingredients.", self.eyeOfNewt, self.greenmansAle, self.rottenTomato, self.dirtyBlast)

  self.openTomatoCrate =
    LocStep:new(self, "Buy a rotten tomato from the crate next to the Seers' Village lodestone.", tomatoCrate, tomatoCrateLoc):addTele()
  self.enterDiningRoom = LocStep:new(self, "Go through the door from the kitchen into the dining room.", kitchenDoor, kitchenDoorLoc)

  self.takeCocktailShaker = ObjStep:new(self, "Pick up the cocktail shaker to the north-west.", id.Obj.COCKTAIL_SHAKER, cocktailShakerLoc)
  self.takeCocktailGlass = ObjStep:new(self, "Pick up a cocktail glass to the south-east.", id.Obj.COCKTAIL_GLASS_EMPTY, cocktailGlassLoc)
    :setAllowMultiple()

  self.buyRottenTomato = ShopStep:new(self, "Buy 1 rotten tomato.", id.Obj.ROTTEN_TOMATO, tomatoCrateLoc)
  self.takeEyeOfNewt = ShopStep:new(self, "Take the free eye of newt.", id.Obj.EYE_OF_NEWT, jatixLoc)
  self.buyPineapple = ShopStep:new(self, "Buy 1 pineapple.", id.Obj.PINEAPPLE, heckelFunchLoc)
  self.buyLemons = ShopStep:new(self, "Buy 2 lemons.", id.Obj.LEMON, heckelFunchLoc)
  self.buyOrange = ShopStep:new(self, "Buy 1 orange.", id.Obj.ORANGE, heckelFunchLoc)
  self.buyLemon = ShopStep:new(self, "Buy 1 lemon.", id.Obj.LEMON, heckelFunchLoc) --ask me why I needed this step.

  self.mixBlast =
    DetailedStep
      :new(self, "Use the cocktail shaker to mix a mixed blast.", nil, self.cocktailShaker, self.pineapple, self.lemon, self.orange)
      :makes(id.Obj.ALUFT_SHAKER_FRUIT_BLAST)
  self.sliceLemon = DetailedStep:new(self, "Slice the other lemon into lemon slices.", nil, self.lemon):makes(id.Obj.LEMON_SLICES)
  self.watchCutscene = DetailedStep:new(self, "Watch the cutscene. Don't skip it, or you'll have to watch it again."):setAllowInCutscene()
  self.pourBlast = DetailedStep
    :new(self, "Pour the mixed blast into the cocktail glass.", nil, self.mixedBlast, self.lemonSlices, self.cocktailGlass)
    :makes(id.Obj.FRUIT_BLAST)
  self.useAshes = DetailedStep
    :new(self, "Use the ashes on the Fruit Blast. Try not to drink the Fruit Blast.", nil, self.ashes, self.fruitBlast)
    :makes(id.Obj.HUNDRED_FRUIT_BLAST)

  self.getRottenTomato = ConditionalStep
    :new(self, self.openTomatoCrate, "Buy a rotten tomato from the crate next to the Seers' Village lodestone.")
    :addStep(self.tomatoShopOpen, self.buyRottenTomato)

  self.getEyeOfNewt = ConditionalStep:new(self, self.tradeJatix, "Take an eye of newt from Jatix in Taverley.")
    :addStep(self.jatixShopOpen, self.takeEyeOfNewt)

  self.atGrandTreeFirstFloor = ConditionalStep:new(self, self.tradeHeckelFunch)
    :addStep(Logic.AND(Logic.NOT(self.cocktailShaker), Logic.NOT(self.mixedBlast)), self.takeCocktailShaker)
    :addStep(Logic.NOT(self.cocktailGlass), self.takeCocktailGlass)

  self.makeFruitBlast =
    ConditionalStep:new(self, RfdShared.toGrandTreeFirstFloor(self, self.atGrandTreeFirstFloor), "Make a Fruit Blast at the Grand Tree.")
      :addStep(Logic.AND(self.mixedBlast, self.lemonSlices, self.cocktailGlass), self.pourBlast)
      :addStep(Logic.AND(self.mixedBlast, self.lemon, Logic.NOT(self.lemonSlices)), self.sliceLemon)
      :addStep(Logic.AND(self.cocktailShaker, self.pineapple, self.twoLemons, self.orange, self.cocktailGlass), self.mixBlast)
      :addStep(Logic.AND(self.heckelShopOpen, self.mixedBlast, Logic.NOT(self.lemon), Logic.NOT(self.lemonSlices)), self.buyLemon)
      :addStep(Logic.AND(self.heckelShopOpen, Logic.NOT(self.mixedBlast), Logic.NOT(self.pineapple)), self.buyPineapple)
      :addStep(Logic.AND(self.heckelShopOpen, Logic.NOT(self.mixedBlast), Logic.NOT(self.twoLemons)), self.buyLemons)
      :addStep(Logic.AND(self.heckelShopOpen, Logic.NOT(self.mixedBlast), Logic.NOT(self.orange)), self.buyOrange)
  self.bringIngredients = ConditionalStep:new(self, self.handIn)
    :addRequirements({ self.rottenTomato, self.eyeOfNewt, self.greenmansAle, self.dirtyBlast, self.gatherSlots, self.coins })
    :addStep(Logic.NOT(self.rottenTomato), self.getRottenTomato)
    :addStep(Logic.NOT(self.eyeOfNewt), self.getEyeOfNewt)
    :addStep(Logic.NOT(self.greenmansAle), self.buyAle)
    :addStep(Logic.AND(Logic.NOT(self.dirtyBlast), self.fruitBlast), self.useAshes)
    :addStep(Logic.NOT(self.dirtyBlast), self.makeFruitBlast)

  self.seeDiningRoomCutscene = ConditionalStep:new(self, self.enterDiningRoom, "Go into the dining room and watch the cutscene.")
    :addStep(self.inCutscene, self.watchCutscene)
end

function AnotherCooksQuest:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.bringIngredients,
    [2] = self.seeDiningRoomCutscene,
  }
end

-- The game completes the quest at 2; the subquests only open at 3, after the dining room cutscene.
function AnotherCooksQuest:isComplete()
  if self._currentVarValue == 2 then return false end
  return QuestHelper.isComplete(self)
end

function AnotherCooksQuest:resolveTopStep()
  if self._currentVarValue == 2 then return self.steps[2] end
  return QuestHelper.resolveTopStep(self)
end

function AnotherCooksQuest:getRequiredItems() return self.itemReqs end

function AnotherCooksQuest:getSkillRequirements() return self.skillReqs end

function AnotherCooksQuest:getSections()
  return {
    Section:new("Another small favour", {
      self.startQuest,
      self.getRottenTomato,
      self.getEyeOfNewt,
      self.buyAle,
      self.makeFruitBlast,
      self.useAshes,
      self.handIn,
      self.seeDiningRoomCutscene,
    }),
  }
end

function AnotherCooksQuest:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("An invitation to the feast"),
    Reward:new("Access to the Culinaromancer's chest"),
  }
end

function AnotherCooksQuest:getReplayAction() return "Next subquest: Freeing the Goblin Generals" end

function AnotherCooksQuest:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing the Goblin Generals") end

return AnotherCooksQuest
