--[[To reset:
!setvar 100GOBLIN 0
!setvar 100GOBLIN_EXPLOSION 0
!setvar 100GOBLINSVISIBLE 1
!setvar HUNDRED_SUBQUEST_TALLY 0

the tally increments after each completion, regardless of what it was. so you can reset and rerun the same quest lol
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")

local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local hank = id.NPC.LUM_FISH_SHOPKEEPER
local hankLoc = wp(3195, 3255, 0)
local jiminua = id.NPC.JIMINUA
local jiminuaLoc = wp(2763, 3118, 0)
local hudo = id.NPC.GNOME_HUDO
local hudoLoc = wp(2448, 3511, 1)
local goblinCook = id.NPC.GOBLIN_COOK
local goblinCookLoc = wp(2982, 9909, 0)
local charredCook = id.NPC.GOBLIN_COOK_CHARRED
local charredCookLoc = wp(2980, 9866, 0)

local generals = { id.Loc.HUNDRED_GOBLIN1_BASE, id.Loc.HUNDRED_GOBLIN2_BASE }
local generalsLoc = wp(1862, 5325, 0)
local kitchenLadder = id.Loc.GOB_VILLAGE_2012_KITCHEN_LADDER_DOWN
local kitchenLadderLoc = wp(2961, 3507, 0)

local purpleDyeLoc = wp(2563, 3261, 0)
local battlefieldSpiritTreeLoc = wp(2553, 3257, 0)

---@class FreeingTheGoblinGenerals: QuestHelper
local FreeingTheGoblinGenerals = QuestHelper:new("Recipe for Disaster: Freeing the Goblin Generals", "RECIPE_FOR_DISASTER_GOBLIN")

function FreeingTheGoblinGenerals:setupZones()
  self.goblinKitchen = Zone:new(wp(2968, 9904, 0), wp(2991, 9918, 0))
  self.explodedGoblinKitchen = Zone:new(wp(2968, 9864, 0), wp(2991, 9879, 0))
end

function FreeingTheGoblinGenerals:setupRequirements()
  self.exploded = VarRequirement:new("_100GOBLIN_EXPLOSION", 2)
  self.charcoal = ItemRequirement:new("Charcoal", id.Obj.CHARCOAL):costs(45):hideConditioned(self.exploded)
  self.orange = ItemRequirement:new("Orange", id.Obj.ORANGE):costs(70):setHighlightInInventory()
  self.orangeSlices = ItemRequirement:new("Orange slices", id.Obj.ORANGE_SLICES):setHighlightInInventory()
  self.dye = ItemRequirement:new("Purple, blue or green dye", { id.Obj.PURPLEDYE, id.Obj.BLUEDYE, id.Obj.GREENDYE })
    :setHighlightInInventory()
  self.spice = ItemRequirement:new("Gnome spice or spice", { id.Obj.GNOME_SPICE, id.Obj.SPICESPOT }):costs(2):setHighlightInInventory()
  self.fishingBait = ItemRequirement:new("Fishing bait", id.Obj.FISHING_BAIT):costs(3):setHighlightInInventory()
  self.bread = ItemRequirement:new("Bread", id.Obj.BREAD):costs(24):setHighlightInInventory()
  self.water = ItemRequirement:new("Bowl, bucket or jug of water", { id.Obj.BOWL_WATER, id.Obj.BUCKET_WATER, id.Obj.JUG_WATER })
    :setHighlightInInventory()
  self.emptyContainer = ItemRequirement:new("Bowl, bucket or jug", { id.Obj.BOWL_EMPTY, id.Obj.BUCKET_EMPTY, id.Obj.JUG_EMPTY })
  self.dyedOrange = ItemRequirement:new("Dyed orange", id.Obj._100GOBLIN_DYED_ORANGES)
  self.spicyMaggots = ItemRequirement:new("Spicy maggots", id.Obj._100GOBLIN_SPICEY_MAGGOTS)
  self.soggyBread = ItemRequirement:new("Soggy bread", id.Obj._100GOBLIN_SOGGY_BREAD)
  self.slop = ItemRequirement:new("Slop of compromise", id.Obj._100GOBLIN_COMPROMISE_MUSH)

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.shopOpen = RfdShared.shopOpen()
  self.hankShopOpen = RfdShared.shopOpenAt("At Lumbridge Fishing Supplies", hankLoc)
  self.jiminuaShopOpen = RfdShared.shopOpenAt("At Jiminua's Jungle Store", jiminuaLoc)
  self.hudoShopOpen = RfdShared.shopOpenAt("At Grand Tree Groceries", hudoLoc)
  self.nearBattlefieldSpiritTree = DistanceRequirement:new("Near the Battlefield spirit tree", battlefieldSpiritTreeLoc, 15)
  self.inFrozenRoom = RfdShared.inFrozenRoom()
  self.inGoblinKitchen = ZoneRequirement:new(self.goblinKitchen)
  self.inExplodedGoblinKitchen = ZoneRequirement:new(self.explodedGoblinKitchen)

  self.itemReqs = {
    self.charcoal:copy():setObtainableDuringQuest(),
    self.orange:copy():setObtainableDuringQuest(),
    self.dye:copy():setObtainableDuringQuest(),
    self.spice:copy():setObtainableDuringQuest(),
    self.fishingBait:copy():setObtainableDuringQuest(),
    self.bread:copy():setObtainableDuringQuest(),
    self.water:copy():setObtainableDuringQuest(),
    CostRequirement:new({ self.charcoal, self.orange, self.spice, self.fishingBait, self.bread }),
  }
end

function FreeingTheGoblinGenerals:setupSteps()
  local needCharcoal = Logic.AND(Logic.NOT(self.charcoal), Logic.NOT(self.exploded))
  local needWater = Logic.AND(Logic.NOT(self.soggyBread), Logic.NOT(self.water))
  local needBait = Logic.AND(Logic.NOT(self.spicyMaggots), Logic.NOT(self.fishingBait))
  local needBread = Logic.AND(Logic.NOT(self.soggyBread), Logic.NOT(self.bread))
  local needDye = Logic.AND(Logic.NOT(self.dyedOrange), Logic.NOT(self.dye))
  local needOrange = Logic.AND(Logic.NOT(self.dyedOrange), Logic.NOT(self.orangeSlices), Logic.NOT(self.orange))
  local needSpice = Logic.AND(Logic.NOT(self.spicyMaggots), Logic.NOT(self.spice))
  local ingredientsMissing = Logic.OR(Logic.NOT(self.dyedOrange), Logic.NOT(self.spicyMaggots), Logic.NOT(self.soggyBread), needCharcoal)
  local canMakeIngredient = Logic.OR(
    self.orange,
    Logic.AND(self.orangeSlices, self.dye),
    Logic.AND(self.fishingBait, self.spice),
    Logic.AND(self.bread, self.water)
  )

  self.tradeHank = NpcStep:new(self, "Trade Hank in the fishing shop north-west of Lumbridge Castle.", hank, hankLoc):addTele()
  self.tradeJiminua = NpcStep:new(self, "Trade Jiminua in the jungle store near the Karamja lodestone.", jiminua, jiminuaLoc):addTele()
  self.tradeHudo = NpcStep:new(self, "Trade Hudo to the north-west.", hudo, hudoLoc)
  self.talkToCook = NpcStep:new(self, "Talk to the Goblin Cook.", goblinCook, goblinCookLoc)
    :addDialogStep("I need your help...", "What do you need? Maybe I can get it for you.")
  self.giveCharcoal = NpcStep:new(self, "Give the Goblin Cook the charcoal.", goblinCook, goblinCookLoc, self.charcoal)
    :addDialogStep("I've got the charcoal you were after.")
  self.talkToCharredCook = NpcStep:new(self, "Talk to the Goblin Cook again.", charredCook, charredCookLoc)
    :addDialogStep("I need your help...")
  self.getNewSlop = NpcStep:new(self, "Talk to the Goblin Cook for a new slop of compromise.", charredCook, charredCookLoc, self.freeSlot)
    :addDialogStep("I need your help...")
  self.handInIngredients =
    NpcStep
      :new(self, "Give the Goblin Cook the ingredients.", charredCook, charredCookLoc, self.dyedOrange, self.spicyMaggots, self.soggyBread)
      :addDialogStep("I've got the ingredients we need...")

  self.inspectGeneral = LocStep:new(self, "Inspect General Bentnoze or General Wartface.", generals, generalsLoc)
  self.leaveToKitchen = RfdShared.leaveToKitchen(self)
  self.climbDownKitchenLadder =
    LocStep:new(self, "Climb down the ladder in the eastern building of the Goblin Village.", kitchenLadder, kitchenLadderLoc)
      :addTele(Lodestones.Falador)
  self.useSlop = LocStep:new(self, "Use the slop of compromise on General Bentnoze or General Wartface.", generals, generalsLoc, self.slop)
    :addIcon(id.Obj._100GOBLIN_COMPROMISE_MUSH)

  self.takePurpleDye =
    ObjStep:new(self, "Pick up the purple dye south of the Carnillean Mansion in East Ardougne.", id.Obj.PURPLEDYE, purpleDyeLoc):addTele()

  self.buyBait = ShopStep:new(self, "Buy 1 fishing bait.", id.Obj.FISHING_BAIT, hankLoc)
  self.buyBread = ShopStep:new(self, "Buy 1 bread.", id.Obj.BREAD, jiminuaLoc)
  self.buyCharcoal = ShopStep:new(self, "Buy 1 charcoal.", id.Obj.CHARCOAL, jiminuaLoc)
  self.buyOrange = ShopStep:new(self, "Buy 1 orange.", id.Obj.ORANGE, hudoLoc)
  self.buyGnomeSpice = ShopStep:new(self, "Buy 1 gnome spice.", id.Obj.GNOME_SPICE, hudoLoc)

  self.sliceOrange = DetailedStep:new(self, "Slice the orange into orange slices.", nil, self.orange):makes(id.Obj.ORANGE_SLICES)
  self.dyeOrange = DetailedStep:new(self, "Use the dye on the orange slices.", nil, self.dye, self.orangeSlices)
    :makes(id.Obj._100GOBLIN_DYED_ORANGES)
  self.spiceBait = DetailedStep:new(self, "Use the spice on the fishing bait.", nil, self.spice, self.fishingBait)
    :makes(id.Obj._100GOBLIN_SPICEY_MAGGOTS)
  self.soakBread = DetailedStep:new(self, "Use the bread on the water.", nil, self.bread, self.water):makes(id.Obj._100GOBLIN_SOGGY_BREAD)

  self.inspectGenerals =
    RfdShared.goToFrozenRoom(self, "Inspect a goblin general in the Lumbridge Castle dining room.", self.inspectGeneral)

  self.getWater = RfdShared.getKitchenWater(self, self.emptyContainer, id.Obj.BOWL_WATER, id.Obj.BUCKET_WATER, id.Obj.JUG_WATER)

  self.getBait = ConditionalStep:new(self, self.tradeHank, "Buy fishing bait from Hank in Lumbridge.")
    :addStep(self.hankShopOpen, self.buyBait)

  self.shopAtJiminua = ConditionalStep:new(self, self.tradeJiminua, "Buy bread and charcoal from Jiminua near the Karamja lodestone.")
    :addStep(Logic.AND(self.jiminuaShopOpen, needBread), self.buyBread)
    :addStep(Logic.AND(self.jiminuaShopOpen, needCharcoal), self.buyCharcoal)

  self.shopAtHudo =
    ConditionalStep
      :new(self, RfdShared.toGrandTreeFirstFloor(self, self.tradeHudo), "Buy an orange and gnome spice from Hudo in the Grand Tree.")
      :addStep(Logic.AND(self.hudoShopOpen, needOrange), self.buyOrange)
      :addStep(Logic.AND(self.hudoShopOpen, needSpice), self.buyGnomeSpice)
      :addStep(
        self.nearBattlefieldSpiritTree,
        RfdShared.toGrandTreeFirstFloor(self, self.tradeHudo, {
          spiritTreeLoc = battlefieldSpiritTreeLoc,
          spiritTreeText = "Teleport with the spirit tree just west of the purple dye.",
          useGlider = false,
        })
      )

  self.makeIngredients = ConditionalStep:new(self, self.sliceOrange, "Make the dyed orange, spicy maggots and soggy bread.")
    :addStep(Logic.AND(self.orangeSlices, self.dye), self.dyeOrange)
    :addStep(Logic.AND(self.fishingBait, self.spice), self.spiceBait)
    :addStep(Logic.AND(self.bread, self.water), self.soakBread)

  self.gatherIngredients = ConditionalStep
    :new(self, self.shopAtHudo, "Gather the ingredients.")
    :addRequirements({ self.charcoal, self.dyedOrange, self.spicyMaggots, self.soggyBread, self.gatherSlots, self.coins })
    :addStep(Logic.AND(self.inFrozenRoom, Logic.OR(needWater, needBait)), self.leaveToKitchen) --only reason to leave is for bait or water, otherwise tele
    :addStep(Logic.AND(canMakeIngredient, Logic.NOT(self.shopOpen)), self.makeIngredients)
    :addStep(needWater, self.getWater)
    :addStep(needBait, self.getBait)
    :addStep(Logic.OR(needBread, needCharcoal), self.shopAtJiminua)
    :addStep(needDye, self.takePurpleDye)

  self.startWithCook = ConditionalStep:new(self, self.climbDownKitchenLadder, "Talk to the Goblin Cook.")
    :addStep(ingredientsMissing, self.gatherIngredients)
    :addStep(self.inGoblinKitchen, self.talkToCook)

  self.bringCharcoal = ConditionalStep:new(self, self.climbDownKitchenLadder, "Give the Goblin Cook the charcoal.")
    :addStep(Logic.NOT(self.charcoal), self.gatherIngredients)
    :addStep(self.inGoblinKitchen, self.giveCharcoal)

  self.talkAfterExplosion = ConditionalStep:new(self, self.climbDownKitchenLadder, "Talk to the Goblin Cook again.")
    :addStep(self.inExplodedGoblinKitchen, self.talkToCharredCook)

  self.bringIngredients = ConditionalStep:new(self, self.climbDownKitchenLadder, "Give the Goblin Cook the ingredients.")
    :addStep(ingredientsMissing, self.gatherIngredients)
    :addStep(self.inExplodedGoblinKitchen, self.handInIngredients)

  self.feedGenerals = ConditionalStep:new(
    self,
    RfdShared.goToFrozenRoom(self, "Feed a goblin general the slop of compromise.", self.useSlop),
    "Feed a goblin general the slop of compromise."
  )
    :addStep(Logic.AND(Logic.NOT(self.slop), self.inExplodedGoblinKitchen), self.getNewSlop)
    :addStep(Logic.NOT(self.slop), self.climbDownKitchenLadder)
end

function FreeingTheGoblinGenerals:loadSteps()
  return {
    [0] = self.inspectGenerals,
    [5] = self.startWithCook,
    [10] = self.bringCharcoal,
    [15] = self.talkAfterExplosion,
    [30] = self.bringIngredients, --yup it jumps straight to 30, no in-between steps
    [35] = self.feedGenerals,
  }
end

function FreeingTheGoblinGenerals:getRequiredItems() return self.itemReqs end

function FreeingTheGoblinGenerals:getSections()
  return {
    Section:new("Starting out", {
      self.inspectGenerals,
    }),
    Section:new("The ingredients", {
      self.getWater,
      self.getBait,
      self.shopAtJiminua,
      self.takePurpleDye,
      self.shopAtHudo,
      self.makeIngredients,
    }),
    Section:new("The Goblin Cook", {
      self.startWithCook,
      self.bringCharcoal,
      self.talkAfterExplosion,
      self.bringIngredients,
    }),
    Section:new("Finishing up", {
      self.feedGenerals,
    }),
  }
end

function FreeingTheGoblinGenerals:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.COOKING, 1000),
    Reward:experience(SkillType.FARMING, 1000),
    Reward:experience(SkillType.CRAFTING, 1000),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingTheGoblinGenerals:getReplayAction() return "Next subquest: Freeing the Mountain Dwarf" end

function FreeingTheGoblinGenerals:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing the Mountain Dwarf") end

return FreeingTheGoblinGenerals
