--[[To reset:
!setvar 100GUIDE_PROG 0
!setvar 100GUIDE_FLOURDONE 0
!setvar 100GUIDE_MILKDONE 0
!setvar 100GUIDE_ITEMONCE 0
!setvar 100GUIDE_Q1 0
!setvar 100GUIDE_Q2 0
!setvar 100GUIDE_TOT 0
!setvar 100GUIDE_EGGDONE 0
!setvar 100GUIDE_LASTGAME 0
!setvar 100GUIDEVISIBLE 1
!setvar 100GUIDE_ALREADY_COMPLETED 0
!setvar HUNDRED_SUBQUEST_TALLY 3

Every Sage var shares its base var with another subquest, so it's reset per varbit.
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local traiborn = id.NPC.ARIANE1_TRAIBORN
local traibornLoc = wp(3093, 3158, 2)

local sage = id.Loc.HUNDRED_GUIDE_BASE
local sageLoc = wp(1865, 5325, 0)

local beams = {
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL3_WITH_OPS,
}
local beamLoc = wp(3101, 3154, 0)
local beamFirstFloorLoc = wp(3101, 3154, 1)
local beamRoofLoc = wp(3101, 3154, 3)

local flourPictureClose = id.Component._100GUIDE_INV_FLOUR__MODAL_DIALOG_WINDOW_CLOSE_BUTTON
local flourPictureItems = id.Component._100GUIDE_INV_FLOUR__100GUIDE_FLOUR_INV
local optionTexts = {
  id.Component.CHOICE_V2__OPTION_TEXT_1,
  id.Component.CHOICE_V2__OPTION_TEXT_2,
  id.Component.CHOICE_V2__OPTION_TEXT_3,
  id.Component.CHOICE_V2__OPTION_TEXT_4,
  id.Component.CHOICE_V2__OPTION_TEXT_5,
}

local eggAnswers = {
  "Unferth",
  "Gertrude",
  "King Lathas",
  "Pirate Pete",
  "Sir Amik Varze",
  "Hetty",
  "Professor Gronigen",
  "Ali Morrisane",
  "Thessalia",
  "Reldo",
}

--a word from each question, and its answer
local flourQuestions = {
  { asks = "letter", answer = "Mind Talisman" },
  { asks = "amongst", answer = "Guthix Prayer Book, Magic Logs, Pike" },
  { asks = "not shown", answer = "Trout" },
  { asks = "rune", answer = "Two" },
  { asks = "weapon", answer = "Three" },
}

--no var holds the current milk question and it's gone once the menu opens, so every answer is offered at once
local milkAnswers = {
  "50",
  "Keep Le Faye",
  "Legends'",
  "Diango",
  "North to South",
  "2",
  "Sand, bucket, soda ash, glass blowing pipe",
  "16",
  "46",
  "Flour, Eggs and milk",
  "Catherby",
  "Bandit camp",
  "Dark Wizards'",
}

--item window on screen, going by its items.
---@class FlourPictureOpen: Requirement
local FlourPictureOpen = setmetatable({}, { __index = Requirement })
FlourPictureOpen.__index = FlourPictureOpen

function FlourPictureOpen:_check()
  --stays loaded once closed, minus the items
  local items = ui.Interfaces:GetComponent(flourPictureItems) --[[@as ui.ComponentCollection?]]
  if not items or not items.IterateDynamicComponents then return false end
  local shown = false
  items:IterateDynamicComponents(function()
    shown = true
    return true
  end)
  return shown
end

--the flour question Traiborn asked last
local lastAsked

--asked last, kept once the options cover it.
---@class FlourAsked: DialogRequirement
local FlourAsked = setmetatable({}, { __index = DialogRequirement })
FlourAsked.__index = FlourAsked

function FlourAsked:_check()
  if DialogRequirement._check(self) then lastAsked = self.substrings[1] end
  return lastAsked == self.substrings[1]
end

---@class FreeingTheLumbridgeSage: QuestHelper
local FreeingTheLumbridgeSage = QuestHelper:new("Recipe for Disaster: Freeing the Lumbridge Sage", "RECIPE_FOR_DISASTER_GUIDE")

function FreeingTheLumbridgeSage:setupZones()
  self.firstFloor = Zone:new(wp(3088, 3134, 1), wp(3118, 3175, 1))
  self.secondFloor = Zone:new(wp(3088, 3134, 2), wp(3118, 3175, 2))
  self.roof = Zone:new(wp(3088, 3134, 3), wp(3118, 3175, 3))
  self.quizSpot = Zone:new(wp(2579, 4625, 0))
end

function FreeingTheLumbridgeSage:setupRequirements()
  self.egg = ItemRequirement:new("Egg", id.Obj.EGG):costs(4)
  self.milk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK):costs(12)
  self.flour = ItemRequirement:new("Pot of flour", id.Obj.POT_FLOUR):costs(14)
  self.cakeTin = ItemRequirement:new("Cake tin", id.Obj.CAKE_TIN):costs(10)
  self.enchantedEgg = ItemRequirement:new("Enchanted egg", id.Obj._100GUIDE_EGG):setHighlightInInventory()
  self.enchantedMilk = ItemRequirement:new("Enchanted milk", id.Obj._100GUIDE_BUCKET_MILK)
  self.enchantedFlour = ItemRequirement:new("Enchanted flour", id.Obj._100GUIDE_POT_FLOUR)
  self.rawCake = ItemRequirement:new("Raw guide cake", id.Obj._100GUIDE_GUIDECAKE_UNCOOKED)
  self.cake = ItemRequirement:new("Cake of guidance", id.Obj._100GUIDE_GUIDECAKE)
  self.wickedHood = ItemRequirement:new("Wicked hood", id.Obj.HOOKS3_HOOD):setNote("To teleport to the Wizards' Tower")

  self.eggDone = VarRequirement:new("_100GUIDE_EGGDONE", 1)
  self.milkDone = VarRequirement:new("_100GUIDE_MILKDONE", 1)
  self.egg:hideConditioned(self.eggDone)
  self.milk:hideConditioned(self.milkDone)
  self.itemsHandedOver = VarRequirement:new("_100GUIDE_ITEMONCE", 1)

  self.inFrozenRoom = RfdShared.inFrozenRoom()
  self.inCellar = RfdShared.inCellar()
  self.onFirstFloor = ZoneRequirement:new(self.firstFloor)
  self.withTraiborn = ZoneRequirement:new({ self.secondFloor, self.quizSpot })
  self.onRoof = ZoneRequirement:new(self.roof)
  self.flourPictureOpen = FlourPictureOpen:new("Item window open")
  self.goblinMenuOpen = WidgetTextRequirement:new("static", optionTexts, { "1" }, true, false)

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.flourQuizSlots = FreeInventorySlotRequirement:new(2)

  self.itemReqs = {
    self.egg:copy():setObtainableDuringQuest(),
    self.milk:copy():setObtainableDuringQuest(),
    self.flour:copy():setObtainableDuringQuest(),
    self.cakeTin:copy():setObtainableDuringQuest(),
    CostRequirement:new({ self.egg, self.milk, self.flour, self.cakeTin }),
  }
  self.itemRecs = {
    self.wickedHood,
  }
  self.skillReqs = {
    SkillRequirement:new(SkillType.COOKING, 40),
  }
end

function FreeingTheLumbridgeSage:setupSteps()
  local enchanted = Logic.AND(self.enchantedEgg, self.enchantedMilk, self.enchantedFlour)
  local needIngredients = Logic.OR(Logic.NOT(self.egg), Logic.NOT(self.milk), Logic.NOT(self.flour), Logic.NOT(self.cakeTin))
  local needForMilkQuiz = Logic.OR(Logic.NOT(self.milk), Logic.NOT(self.flour), Logic.NOT(self.cakeTin))
  local milkQuizNext = Logic.AND(self.eggDone, Logic.NOT(self.milkDone))
  local flourQuizNext = Logic.AND(self.eggDone, self.milkDone)
  local needEnchanted = Logic.OR(Logic.NOT(self.itemsHandedOver), Logic.NOT(enchanted))

  --Silhouette / picture `n` is on screen: the first one is in Q1, every later one in Q2
  local function showing(n)
    return Logic.OR(
      Logic.AND(VarRequirement:new("_100GUIDE_TOT", 0), VarRequirement:new("_100GUIDE_Q1", n)),
      Logic.AND(VarRequirement:new("_100GUIDE_TOT", 0, ">"), VarRequirement:new("_100GUIDE_Q2", n))
    )
  end

  self.inspect = LocStep:new(self, "Inspect the Lumbridge Sage.", sage, sageLoc):addDialogStep("Yes, I'm sure I can make a cake.")
  self.leaveToKitchen = RfdShared.leaveToKitchen(self)
  self.ascendBeam = LocStep:new(self, "Ascend the beam in the Wizards' Tower to the second floor.", beams, beamLoc)
    :addDialogStep("Ascend")
    :addRecommended(self.wickedHood)
    :addTele(Lodestones.DraynorVillage)
  self.ascendBeamAgain = LocStep:new(self, "Ascend the beam to the second floor.", beams, beamFirstFloorLoc):addDialogStep("Ascend")
  self.descendBeam = LocStep:new(self, "Descend the beam to the second floor.", beams, beamRoofLoc):addDialogStep("Descend")
  self.leaveCellar = RfdShared.leaveCellar(self)
  self.cookCake = RfdShared.kitchenRange(self, "Use the raw guide cake on the range in the Lumbridge Castle kitchen.", self.rawCake)
    :addIcon(id.Obj._100GUIDE_GUIDECAKE_UNCOOKED)
  self.useCake = LocStep:new(self, "Use the cake of guidance on the Lumbridge Sage.", sage, sageLoc, self.cake)
    :addIcon(id.Obj._100GUIDE_GUIDECAKE)

  self.askTraiborn = NpcStep:new(self, "Talk to Wizard Traiborn on the second floor of the Wizards' Tower.", traiborn, traibornLoc)
    :addDialogStep("[Ask about the Lumbridge Sage.]")

  self.eggQuizHint =
    NpcStep:new(self, "Talk to Wizard Traiborn with an egg and name the three people he shows you.", traiborn, traibornLoc, self.egg)
      :addDialogStep("[Ask about the Lumbridge Sage.]", "Ok. Let's start!")
  self.eggQuiz = self.eggQuizHint:copy()
  for n, answer in ipairs(eggAnswers) do
    self.eggQuiz:addDialogStepWithExclusion(answer, Logic.NOT(showing(n)))
  end

  self.milkQuizHint =
    NpcStep:new(self, "Talk to Wizard Traiborn with a bucket of milk and answer his three questions.", traiborn, traibornLoc, self.milk)
      :addDialogStep("[Ask about the Lumbridge Sage.]", "Ok. I'm ready!", "Ok. Let's start!")
  self.milkQuiz = self.milkQuizHint:copy():addDialogStep(table.unpack(milkAnswers))
  --5 (rune maths) is also an option in the goblin menu, the only one of the two with a 1 in it
  self.milkQuiz:addDialogStepWithExclusion("5", self.goblinMenuOpen)

  self.flourQuizHint = NpcStep:new(
    self,
    "Talk to Wizard Traiborn with a pot of flour and answer a question on each set of items he shows you.",
    traiborn,
    traibornLoc,
    self.flour,
    self.flourQuizSlots
  ):addDialogStep("[Ask about the Lumbridge Sage.]", "Quiz me!", "Ok. Let's start!")
  self.flourQuiz = self.flourQuizHint:copy()
  for _, q in ipairs(flourQuestions) do
    self.flourQuiz:addDialogStepWithExclusion(q.answer, Logic.NOT(FlourAsked:new(q.asks, true, false)))
  end

  self.getEnchanted = NpcStep:new(self, "Talk to Wizard Traiborn for the enchanted egg, milk and flour.", traiborn, traibornLoc)
    :addDialogStep("[Ask about the Lumbridge Sage.]")

  self.closeFlourPicture = WidgetStep:new(self, "Close the item window.", flourPictureClose)

  self.mixCake = DetailedStep:new(
    self,
    "Use the enchanted egg on the cake tin.",
    nil,
    self.enchantedEgg,
    self.enchantedMilk,
    self.enchantedFlour,
    self.cakeTin:copy():setHighlightInInventory()
  ):makes(id.Obj._100GUIDE_GUIDECAKE_UNCOOKED)

  self.inspectSage = RfdShared.goToFrozenRoom(self, "Inspect the Lumbridge Sage in the Lumbridge Castle dining room.", self.inspect)

  self.buyEverything = RfdShared.buyAtChest(self, { self.egg, self.milk, self.flour, self.cakeTin })
  self.askTraiborn:addSubSteps(self.ascendBeam, self.ascendBeamAgain, self.descendBeam)
  self.startOut = ConditionalStep:new(self, self.ascendBeam)
    :addRequirements({ self.egg, self.milk, self.flour, self.cakeTin, self.gatherSlots, self.coins })
    :addStep(Logic.AND(self.inFrozenRoom, needIngredients), self.leaveToKitchen)
    :addStep(needIngredients, self.buyEverything)
    :addStep(self.withTraiborn, self.askTraiborn)
    :addStep(self.onFirstFloor, self.ascendBeamAgain)
    :addStep(self.onRoof, self.descendBeam)
  self.buyEverything:addSubSteps(self.leaveToKitchen)

  self.doEggQuiz = PuzzleWrapperStep:new(self, self.eggQuiz, self.eggQuizHint)
  self.doMilkQuiz = PuzzleWrapperStep:new(self, self.milkQuiz, self.milkQuizHint)
  self.doFlourQuiz = PuzzleWrapperStep:new(self, self.flourQuiz, self.flourQuizHint)
  self.flourQuiz:addSubSteps(self.closeFlourPicture)
  self.flourQuizHint:addSubSteps(self.closeFlourPicture)
  self.buyForMilkQuiz = RfdShared.buyAtChest(self, { self.milk, self.flour, self.cakeTin })
  self.buyForFlourQuiz = RfdShared.buyAtChest(self, { self.flour, self.cakeTin })
  self.quizzes = ConditionalStep:new(self, self.ascendBeam)
    :addRequirements({ self.egg, self.milk, self.flour, self.cakeTin, self.gatherSlots, self.coins })
    :addStep(Logic.AND(flourQuizNext, Logic.OR(Logic.NOT(self.flour), Logic.NOT(self.cakeTin))), self.buyForFlourQuiz)
    :addStep(Logic.AND(milkQuizNext, needForMilkQuiz), self.buyForMilkQuiz)
    :addStep(Logic.AND(Logic.NOT(self.eggDone), needIngredients), self.buyEverything)
    :addStep(self.flourPictureOpen, self.closeFlourPicture)
    :addStep(Logic.AND(self.withTraiborn, flourQuizNext), self.doFlourQuiz)
    :addStep(Logic.AND(self.withTraiborn, milkQuizNext), self.doMilkQuiz)
    :addStep(self.withTraiborn, self.doEggQuiz)
    :addStep(self.onFirstFloor, self.ascendBeamAgain)
    :addStep(self.onRoof, self.descendBeam)

  self.buyTin = RfdShared.buyAtChest(self, { self.cakeTin })
  self.mixCake:addSubSteps(self.getEnchanted, self.buyTin)
  self.cookCake:addSubSteps(self.leaveCellar)
  self.makeCake = ConditionalStep:new(self, self.buyTin)
    :addRequirements({ self.rawCake, self.gatherSlots, self.coins })
    :addStep(Logic.AND(self.rawCake, self.inCellar), self.leaveCellar)
    :addStep(self.rawCake, self.cookCake)
    :addStep(Logic.AND(enchanted, self.cakeTin), self.mixCake)
    :addStep(Logic.AND(needEnchanted, self.withTraiborn), self.getEnchanted)
    :addStep(Logic.AND(needEnchanted, self.onFirstFloor), self.ascendBeamAgain)
    :addStep(Logic.AND(needEnchanted, self.onRoof), self.descendBeam)
    :addStep(needEnchanted, self.ascendBeam)

  self.feedSage =
    RfdShared.goToFrozenRoom(self, "Use the cake of guidance on the Lumbridge Sage in the Lumbridge Castle dining room.", self.useCake)
  self.freeSage = ConditionalStep:new(self, self.makeCake):addStep(self.cake, self.feedSage) --lost cake: Traiborn hands the ingredients out again
end

function FreeingTheLumbridgeSage:loadSteps()
  return {
    [0] = self.inspectSage,
    [1] = self.startOut,
    [2] = self.quizzes,
    [3] = self.makeCake,
    [4] = self.freeSage,
  }
end

function FreeingTheLumbridgeSage:getRequiredItems() return self.itemReqs end

function FreeingTheLumbridgeSage:getRecommendedItems() return self.itemRecs end

function FreeingTheLumbridgeSage:getSkillRequirements() return self.skillReqs end

function FreeingTheLumbridgeSage:getSections()
  return {
    Section:new("Starting out", {
      self.inspectSage,
      self.buyEverything,
      self.askTraiborn,
    }),
    Section:new("Traiborn's quizzes", {
      self.doEggQuiz,
      self.doMilkQuiz,
      self.doFlourQuiz,
    }),
    Section:new("Finishing up", {
      self.mixCake,
      self.cookCake,
      self.feedSage,
    }),
  }
end

function FreeingTheLumbridgeSage:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.COOKING, 2500),
    Reward:experience(SkillType.MAGIC, 2500),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingTheLumbridgeSage:getReplayAction() return "Next subquest: Freeing Skrach Uglogwee" end

function FreeingTheLumbridgeSage:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing Skrach Uglogwee") end

return FreeingTheLumbridgeSage
