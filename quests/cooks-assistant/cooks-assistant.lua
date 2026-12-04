local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DistanceRequirement = require("src/requirements/distance")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local COOK = wp(3209, 3215, 0)
local EGG = wp(3209, 3283, 0)
local BUCKET = wp(3225, 3294, 0)
local DAIRY_COW = wp(3254, 3272, 0)
local WHEAT = wp(3162, 3295, 0)
local MILL_POT = wp(3167, 3309, 0)
local MILL_LADDER_GROUND = wp(3164, 3307, 0)
local MILL_LADDER_MIDDLE = wp(3164, 3307, 1)
local MILL_LADDER_TOP = wp(3164, 3307, 2)
local HOPPER = wp(3166, 3307, 2)
local HOPPER_CONTROLS = wp(3165, 3305, 2)
local FLOUR_BIN = wp(3166, 3306, 0)
local GENERAL_STORE = wp(3212, 3246, 0)

---@class CooksAssistant: QuestHelper
local CooksAssistant = QuestHelper:new("Cook's Assistant", "COOKS_ASSISTANT")

---@return nil
function CooksAssistant:setupZones()
  self.millMiddle = Zone:new(wp(3160, 3300, 1), wp(3172, 3313, 1))
  self.millTop = Zone:new(wp(3160, 3300, 2), wp(3172, 3313, 2))
end

---@return nil
function CooksAssistant:setupRequirements()
  self.egg = ItemRequirement:new("Egg", id.Obj.EGG):setHighlightInInventory(true)
  self.milk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK):setHighlightInInventory(true)
  self.flour = ItemRequirement:new("Pot of flour", id.Obj.POT_FLOUR):setHighlightInInventory(true)
  self.bucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY):setHighlightInInventory(true)
  self.pot = ItemRequirement:new("Empty pot", id.Obj.POT_EMPTY):setHighlightInInventory(true)
  self.grain = ItemRequirement:new("Grain", id.Obj.GRAIN):setHighlightInInventory(true)
  self.bucketCoins = ItemRequirement:new("Coins for a bucket", id.Obj.COINS, 2):includeMoneyPouch()
  self.potCoins = ItemRequirement:new("Coins for a pot", id.Obj.COINS):includeMoneyPouch()
  self.shopBeforeBucket = DistanceRequirement:nearer("Shop is nearer than the free bucket", GENERAL_STORE, BUCKET)
  self.shopBeforePot = DistanceRequirement:nearer("Shop is nearer than the free pot", GENERAL_STORE, MILL_POT)

  self.eggGiven = VarRequirement:new("COOKQUEST_EGG", 1)
  self.milkGiven = VarRequirement:new("COOKQUEST_MILK", 1)
  self.flourGiven = VarRequirement:new("COOKQUEST_FLOUR", 1)
  self.flourInBin = VarRequirement:new("MILLCHECK_MULTI", 1)
  self.hopperFilled = WidgetTextRequirement:new("interface", { id.Interface.INFO_BOX }, { "You put the wheat in the hopper" }, false, true)
  self.grainOrHopper = Logic.OR(self.grain, self.hopperFilled)

  self.hasEgg = Logic.OR(self.egg, self.eggGiven)
  self.hasMilk = Logic.OR(self.milk, self.milkGiven)
  self.hasFlour = Logic.OR(self.flour, self.flourGiven)

  self.inMillMiddle = ZoneRequirement:new(self.millMiddle)
  self.inMillTop = ZoneRequirement:new(self.millTop)

  self.itemReqs = { self.milk, self.egg, self.flour }
  self.itemRecs = { self.bucket, self.pot }
end

---@return nil
function CooksAssistant:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to the Cook in the Lumbridge Castle kitchen to start the quest.", id.NPC.COOK, COOK)
    :addDialogStep("Talk about 'Cook's Assistant'.", "What's wrong?", "Help you with what?", "Accept quest")

  self.getEgg = ObjStep:new(self, "Pick up an egg from the farm north of Lumbridge.", id.Obj.EGG, EGG)

  self.getBucket = ObjStep:new(self, "Pick up the bucket in the house west of the Lumbridge cow field.", id.Obj.BUCKET_EMPTY, BUCKET)
  self.milkCow =
    LocStep:new(self, "Milk a dairy cow in the Lumbridge cow field.", { id.Loc.DAIRY_COW, id.Loc.COOK_DAIRY_COW }, DAIRY_COW, self.bucket)

  self.pickWheat = LocStep:new(self, "Pick some wheat from the field south of Mill Lane Mill.", id.Loc.FAI_VARROCK_WHEAT, WHEAT)
    :allowMultipleHighlights(false)
  self.getPot = ObjStep:new(self, "Pick up the empty pot on the ground floor of Mill Lane Mill.", id.Obj.POT_EMPTY, MILL_POT)
  local shopkeepers = { id.NPC.GENERALSHOPKEEPER1, id.NPC.GENERALASSISTANT1 }
  self.buyBucket = NpcStep
    :new(self, "Buy a bucket for 2 coins from the Lumbridge General Store.", shopkeepers, GENERAL_STORE, self.bucketCoins)
    :addIcon(id.Obj.BUCKET_EMPTY)
  self.buyPot = NpcStep:new(self, "Buy a pot for 1 coin from the Lumbridge General Store.", shopkeepers, GENERAL_STORE, self.potCoins)
    :addIcon(id.Obj.POT_EMPTY)
  self.withdrawSupplies =
    DetailedStep:new(self, "Withdraw your banked ingredients and any empty bucket, pot or grain you still need. Use your nearest bank.")

  local bankedSupplies = Logic.OR(
    Logic.AND(Logic.NOT(self.hasMilk), self.milk:copy():alsoCheckBank()),
    Logic.AND(Logic.NOT(self.hasEgg), self.egg:copy():alsoCheckBank()),
    Logic.AND(Logic.NOT(self.hasFlour), self.flour:copy():alsoCheckBank()),
    Logic.AND(Logic.NOT(self.hasMilk), Logic.NOT(self.bucket), self.bucket:copy():alsoCheckBank()),
    Logic.AND(Logic.NOT(self.hasFlour), Logic.NOT(self.pot), self.pot:copy():alsoCheckBank()),
    Logic.AND(Logic.NOT(self.hasFlour), Logic.NOT(self.grainOrHopper), Logic.NOT(self.flourInBin), self.grain:copy():alsoCheckBank())
  )

  self.climbToMiddle = LocStep
    :new(self, "Climb up the ladder in Mill Lane Mill.", id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UP, MILL_LADDER_GROUND)
    :addCoords({ MILL_LADDER_GROUND })
  self.climbToTop =
    LocStep:new(self, "Climb up the ladder to the top floor of the mill.", id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UPDOWN, MILL_LADDER_MIDDLE)
      :addCoords({ MILL_LADDER_MIDDLE })
      :addDialogStep("Go up the ladder.")
  self.fillHopper = LocStep:new(self, "Fill the hopper with your grain.", id.Loc.FAI_LUMBRIDGE_WINDMILL_HOPPER_UPDATE, HOPPER, self.grain)
    :addCoords({ HOPPER })
  self.operateControls = LocStep:new(self, "Operate the hopper controls.", id.Loc.HOPPERLEVERS1, HOPPER_CONTROLS)
    :addCoords({ HOPPER_CONTROLS })

  self.climbDownFromTop = LocStep:new(self, "Climb down the ladder.", id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_DOWN, MILL_LADDER_TOP)
    :addCoords({ MILL_LADDER_TOP })
  self.climbDownFromMiddle =
    LocStep:new(self, "Climb down the ladder to the ground floor.", id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UPDOWN, MILL_LADDER_MIDDLE)
      :addCoords({ MILL_LADDER_MIDDLE })
      :addDialogStep("Go down the ladder.")
  self.collectFlour = LocStep:new(
    self,
    "Take the flour from the flour bin.",
    { id.Loc.FAI_LUMBRIDGE_WINDMILL_BASE, id.Loc.FAI_LUMBRIDGE_WINDMILL_BASE_FLOUR },
    FLOUR_BIN,
    self.pot
  ):addCoords({ FLOUR_BIN })

  self.handIn = NpcStep:new(self, "Bring the ingredients to the Cook in Lumbridge Castle.", id.NPC.COOK, COOK)
    :addRequirements(self.itemReqs)
    :addDialogStep("Talk about 'Cook's Assistant'.")

  self.gatherIngredients = ConditionalStep:new(self, self.pickWheat)
    :addStep(Logic.AND(self.hasEgg, self.hasMilk, self.hasFlour), self.handIn)
    :addStep(bankedSupplies, self.withdrawSupplies)
    :addStep(Logic.AND(Logic.NOT(self.hasMilk), Logic.NOT(self.bucket), self.bucketCoins, self.shopBeforeBucket), self.buyBucket)
    :addStep(Logic.AND(Logic.NOT(self.hasFlour), Logic.NOT(self.pot), self.potCoins, self.shopBeforePot), self.buyPot)
    :addStep(Logic.AND(Logic.NOT(self.hasMilk), self.bucket), self.milkCow)
    :addStep(Logic.NOT(self.hasMilk), self.getBucket)
    :addStep(Logic.NOT(self.hasEgg), self.getEgg)
    :addStep(Logic.AND(self.flourInBin, self.inMillTop), self.climbDownFromTop)
    :addStep(Logic.AND(self.flourInBin, self.inMillMiddle), self.climbDownFromMiddle)
    :addStep(Logic.AND(self.flourInBin, self.pot), self.collectFlour)
    :addStep(self.flourInBin, self.getPot)
    :addStep(Logic.AND(self.hopperFilled, self.inMillTop), self.operateControls)
    :addStep(Logic.AND(self.grain, self.inMillTop), self.fillHopper)
    :addStep(Logic.AND(self.grainOrHopper, self.inMillMiddle), self.climbToTop)
    :addStep(Logic.AND(self.grainOrHopper, Logic.NOT(self.pot)), self.getPot)
    :addStep(self.grainOrHopper, self.climbToMiddle)
end

---@return table<integer, Step>
function CooksAssistant:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.gatherIngredients,
  }
end

---@return Requirement[]
function CooksAssistant:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function CooksAssistant:getRecommendedItems() return self.itemRecs end

---@return Section[]
function CooksAssistant:getSections()
  return {
    Section:new("Starting off", { self.startQuest, self.withdrawSupplies }, {}, {}),
    Section:new("Milk, then egg", { self.buyBucket, self.getBucket, self.milkCow, self.getEgg }, {}, {}),
    Section:new("Flour", {
      self.buyPot,
      self.pickWheat,
      self.getPot,
      self.climbToMiddle,
      self.climbToTop,
      self.fillHopper,
      self.operateControls,
      self.climbDownFromTop,
      self.climbDownFromMiddle,
      self.collectFlour,
    }, {}, {}),
    Section:new("Finishing up", { self.handIn }, { self.egg, self.milk, self.flour }, {}),
  }
end

---@return Reward[]
function CooksAssistant:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.COOKING, 300),
    Reward:item("Coins", 500, id.Obj.COINS),
    Reward:item("Sardines", 3, id.Obj.SARDINE),
  }
end

return CooksAssistant
