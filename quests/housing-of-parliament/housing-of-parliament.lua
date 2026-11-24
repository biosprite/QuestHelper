local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint

local DERYN = id.NPC.NECRO_HUB_OWL_KEEPER_MULTI

local OWLERY_MESS_TILES = {
  wp(1159, 1841, 1),
  wp(1153, 1845, 1),
  wp(1155, 1844, 1),
}
local OWLERY_MESS = {
  id.Loc.QUEST_NECROMANCY_CITY_OWLERY_POOP,
  id.Loc.QUEST_NECROMANCY_CITY_OWLERY_COBWEB,
  id.Loc.QUEST_NECROMANCY_CITY_OWLERY_DIRT,
}

local CLEANING_SUPPLIES = id.Loc.QUEST_NECROMANCY_CITY_OWLERY_CLEANING_SUPPLIES
local CLEANING_SUPPLIES_TILE = wp(1152, 1846, 1)

local TOOLBOX = id.Loc.QUEST_NECROMANCY_CITY_OWLERY_TOOLBOX
local TOOLBOX_TILE = wp(1160, 1847, 1)
local UNBUILT_TROUGH = id.Loc.QUEST_NECROMANCY_CITY_OWLERY_TROUGH_UNBUILT
local TROUGH_TILES = { wp(1157, 1843, 1), wp(1159, 1842, 1) }
local EMPTY_TROUGH = id.Loc.QUEST_NECROMANCY_CITY_OWLERY_TROUGH_EMPTY

local FOOD_TROUGH_TILE = wp(1157, 1843, 1)
local WATER_TROUGH_TILE = wp(1159, 1842, 1)

local FILLED_FOOD_TROUGH = id.Loc.QUEST_NECROMANCY_CITY_OWLERY_TROUGH_FOOD
local FILLED_WATER_TROUGH = id.Loc.QUEST_NECROMANCY_CITY_OWLERY_TROUGH_WATER

local CLOCK_TOWER_STAIRS = id.Loc.NECRO_HUB_CLOCKTOWER_STAIRS_BOTTOM
local CLOCK_TOWER_STAIRS_TILE = wp(1112, 1799, 1)

local HOURGLASS_CRATE = id.Loc.QUEST_NECROMANCY_CITY_OWLERY_HOURGLASS_CRATE
local HOURGLASS_CRATE_TILE = wp(1116, 1799, 3)

---@class HousingOfParliament: QuestHelper
local HousingOfParliament = QuestHelper:new("Housing of Parliament", "NECROMANCY_CITY_OWLERY")

function HousingOfParliament:setupZones()
  self.cityOfUm = {
    Coords.Zone:new(wp(1024, 1664, 1), wp(1215, 1919, 1)),
    Coords.Zone:new(wp(1024, 1664, 2), wp(1215, 1919, 2)),
    Coords.Zone:new(wp(1024, 1664, 3), wp(1215, 1919, 3)),
  }
end

function HousingOfParliament:setupRequirements()
  self.bucketsOfWater = ItemRequirement:new("Buckets of water", id.Obj.BUCKET_WATER, 2)
  self.bucketOfWater = self.bucketsOfWater:quantity(1):setName("Bucket of water"):setHighlightInInventory(true)
  self.kingWorm = ItemRequirement:new("King worm", id.Obj.KING_WORM)
  self.beetleBits = ItemRequirement:new("Beetle bits", { id.Obj.LORE_BEETLE_BITS, id.Obj.CERT_LORE_BEETLE_BITS })
    :setObtainableDuringQuest()
    :setNote("Buy from the pet shop in Taverley or Yanille.")
  self.snailMeat = ItemRequirement:new("Any cooked snail meat", {
    id.Obj.SNAIL_CORPSE_COOKED1,
    id.Obj.CERT_SNAIL_CORPSE_COOKED1,
    id.Obj.SNAIL_CORPSE_COOKED2,
    id.Obj.CERT_SNAIL_CORPSE_COOKED2,
    id.Obj.SNAIL_CORPSE_COOKED3,
    id.Obj.CERT_SNAIL_CORPSE_COOKED3,
  }, 2)
  self.ghostlySole = ItemRequirement:new("Raw ghostly sole or ghostly sole", { id.Obj.RAW_GHOSTLY_SOLE, id.Obj.GHOSTLY_SOLE })
    :setNote("Ironman accounts need level 66 Fishing to catch raw ghostly sole.")

  self.tasteTestItems = {
    self.kingWorm,
    self.beetleBits,
    self.snailMeat:quantity(1),
    self.ghostlySole,
  }

  self.cleaningCloth = ItemRequirement:new("Cleaning cloth (Housing of Parliament)", 56391):setHighlightInInventory(true)
  self.scrubbyBrush = ItemRequirement:new("Scrubby brush", 56390):setHighlightInInventory(true)

  self.nails = ItemRequirement:new("Nails (Housing of Parliament)", 56392, 3):setObtainableDuringQuest():setHighlightInInventory(true)

  self.hourglass = ItemRequirement:new("Hourglass (Housing of Parliament)", 56393):setObtainableDuringQuest():setHighlightInInventory(true)
  self.hourglassSprinkles = ItemRequirement:new("Hourglass 'sprinkles'", 56395):setObtainableDuringQuest():setHighlightInInventory(true)
  self.snailWithSprinkles =
    ItemRequirement:new("Snail with hourglass 'sprinkles'", 56396):setObtainableDuringQuest():setHighlightInInventory(true)
  self.snailWithSprinkles.considerForFilter = false
  self.snailForSprinkles = self.snailMeat:quantity(1):setHighlightInInventory(true)

  self.twoFreeSlots = FreeInventorySlotRequirement:new(2)
  self.oneFreeSlot = FreeInventorySlotRequirement:new(1)

  self.cleaningItems = { self.bucketOfWater, self.twoFreeSlots }
  self.wateringItems = { self.bucketOfWater }
  self.sprinkleItems = { self.snailForSprinkles, self.twoFreeSlots }
  self.finishingItems = { self.snailWithSprinkles, self.twoFreeSlots }
  self.inCityOfUm = ZoneRequirement:new(self.cityOfUm, false, "In the City of Um")
  self.owleryLoaded = LocRequirement:new("The owlery cleaning supplies are loaded", CLEANING_SUPPLIES):addCoords({ CLEANING_SUPPLIES_TILE })
  self.owleryMessRemaining = LocRequirement:new("There is still a spot to clean in the owlery", OWLERY_MESS):addCoords(OWLERY_MESS_TILES)
  self.owleryClean = Logic.AND(self.owleryLoaded, Logic.NOT(self.owleryMessRemaining))
  self.foodTroughBuilt = LocRequirement:new("The inside trough is built", EMPTY_TROUGH):addCoords({ FOOD_TROUGH_TILE })
  self.waterTroughBuilt = LocRequirement:new("The outside trough is built", EMPTY_TROUGH):addCoords({ WATER_TROUGH_TILE })
  self.bothTroughsBuilt = Logic.AND(self.foodTroughBuilt, self.waterTroughBuilt)
  self.foodTroughFilled = LocRequirement:new("The food trough is filled", FILLED_FOOD_TROUGH):addCoords({ FOOD_TROUGH_TILE })
  self.waterTroughFilled = LocRequirement:new("The water trough is filled", FILLED_WATER_TROUGH):addCoords({ WATER_TROUGH_TILE })
  self.upstairsAtClockTower =
    ZoneRequirement:new(Coords.Zone:new(wp(1088, 1792, 3), wp(1151, 1855, 3)), false, "Upstairs at the City of Um clock tower")

  self.itemReqs = { self.bucketsOfWater, self.kingWorm, self.beetleBits, self.snailMeat, self.ghostlySole }
end

function HousingOfParliament:setupSteps()
  -- A lot of mess
  local travelToUmText = "Teleport to the City of Um lodestone, or enter the Underworld portal north of the Draynor lodestone."
  self.travelToUm = DetailedStep:new(self, travelToUmText)
  self.talkToDeryn = NpcStep:new(self, "Talk to Deryn in the City of Um owlery to start the quest.", DERYN, wp(1157, 1847, 1))
    :addDialogStep("Accept Quest")
  self.finishOpeningConversation = NpcStep:new(self, "Finish the conversation with Deryn in the owlery.", DERYN, wp(1157, 1847, 1))
  self.openingConversation = ConditionalStep:new(self, self.travelToUm):addStep(self.inCityOfUm, self.finishOpeningConversation)
  self.startQuest = ConditionalStep:new(self, self.travelToUm, self.talkToDeryn:getActiveText()):addStep(self.inCityOfUm, self.talkToDeryn)
  self.startQuest:addSubSteps(self.openingConversation)
  local cleaningSuppliesText = "Take a cleaning cloth and scrubby brush from the cleaning supplies in the western corner of the owlery."
  self.takeCleaningCloth = LocStep:new(self, cleaningSuppliesText, CLEANING_SUPPLIES, CLEANING_SUPPLIES_TILE)
    :addDialogStep("Cleaning cloth")
  self.takeScrubbyBrush = LocStep:new(self, cleaningSuppliesText, CLEANING_SUPPLIES, CLEANING_SUPPLIES_TILE):addDialogStep("Brush")
  self.takeCleaningSupplies = ConditionalStep:new(self, self.takeCleaningCloth, cleaningSuppliesText)
    :addStep(self.cleaningCloth, self.takeScrubbyBrush)
  self.cleanOwlery = LocStep:new(self, "Clean the owl dropping, dirt, and cobweb with the cleaning cloth and scrubby brush.", OWLERY_MESS)
    :addCoords(OWLERY_MESS_TILES)
    :addRequirements({ self.cleaningCloth, self.scrubbyBrush, self.bucketOfWater })

  self.talkToDerynAfterCleaning = NpcStep:new(self, "Talk to Deryn about building the troughs.", DERYN, wp(1157, 1847, 1))

  self.cleaningStep = ConditionalStep:new(self, self.takeCleaningSupplies)
    :addStep(self.owleryClean, self.talkToDerynAfterCleaning)
    :addStep(Logic.AND(self.cleaningCloth, self.scrubbyBrush), self.cleanOwlery)

  -- Building the troughs
  self.takeNails = LocStep:new(self, "Take 6 nails from the toolbox under the ladder.", TOOLBOX, TOOLBOX_TILE, self.nails)

  self.buildTroughs = LocStep:new(self, "Build the piles of planks into troughs, using 3 nails each.", UNBUILT_TROUGH)
    :addCoords(TROUGH_TILES)
    :addRequirements(self.nails)

  self.talkToDerynAfterBuilding = NpcStep:new(self, "Talk to Deryn in the owlery.", DERYN, wp(1157, 1847, 1))
  self.buildingTroughs = ConditionalStep:new(self, self.takeNails)
    :addStep(self.bothTroughsBuilt, self.talkToDerynAfterBuilding)
    :addStep(self.nails, self.buildTroughs)

  -- Water trough for a nice bath
  self.fillWaterTrough =
    LocStep
      :new(self, "Fill the empty trough outside the owlery with a bucket of water.", EMPTY_TROUGH, WATER_TROUGH_TILE, self.bucketOfWater)
      :addCoords(WATER_TROUGH_TILE)
  self.talkToDerynAfterWater = NpcStep:new(self, "Talk to Deryn in the owlery about food for the owls.", DERYN, wp(1157, 1847, 1))
  self.wateringTrough = ConditionalStep:new(self, self.fillWaterTrough):addStep(self.waterTroughFilled, self.talkToDerynAfterWater)

  -- Consulting professionals
  self.consultPetShopOwner = NpcStep:new(
    self,
    "Talk to the pet shop owner in Taverley about food for the owls. Buy beetle bits before leaving if you don't already have some. The Yanille pet shop owner also works.",
    id.NPC.LORE_PETSHOP_OWNER_TAVERLY,
    wp(2931, 3433, 0)
  )
  self.buyBeetleBits = NpcStep:new(
    self,
    "Buy beetle bits from the pet shop owner in Taverley. The Yanille pet shop also sells them.",
    id.NPC.LORE_PETSHOP_OWNER_TAVERLY,
    wp(2931, 3433, 0),
    self.beetleBits
  )
  -- Taste testing
  self.tasteTestFood = NpcStep
    :new(
      self,
      "Bring a king worm, beetle bits, snail meat, and a raw or cooked ghostly sole to Deryn in the owlery for a taste test. Keep a second piece of snail meat for later.",
      DERYN,
      wp(1157, 1847, 1)
    )
    :addRequirements(self.tasteTestItems)
  self.returnToUm = DetailedStep:new(self, travelToUmText):addRequirements(self.tasteTestItems)
  self.returnForTasteTest = ConditionalStep:new(self, self.returnToUm, self.tasteTestFood:getActiveText())
    :addStep(self.inCityOfUm, self.tasteTestFood)
  self.tasteTesting = ConditionalStep:new(self, self.returnForTasteTest)
    :addStep(Logic.AND(Logic.NOT(self.inCityOfUm), Logic.NOT(self.beetleBits)), self.buyBeetleBits)

  -- Some appetising sprinkles
  self.climbClockTowerStairs = LocStep:new(
    self,
    "Climb the highlighted stairs in the eastern room of the City of Um clock tower, east of Soul Supplies.",
    CLOCK_TOWER_STAIRS,
    CLOCK_TOWER_STAIRS_TILE,
    self.snailForSprinkles,
    self.twoFreeSlots
  ):addCoords(CLOCK_TOWER_STAIRS_TILE)
  self.takeHourglass = LocStep
    :new(
      self,
      "Take an hourglass from the highlighted crate upstairs at the City of Um clock tower. Bring one piece of snail meat and leave two backpack spaces free.",
      HOURGLASS_CRATE,
      HOURGLASS_CRATE_TILE
    )
    :addCoords(HOURGLASS_CRATE_TILE)
    :addRequirements({ self.snailForSprinkles, self.twoFreeSlots })
  self.collectHourglass = ConditionalStep:new(self, self.climbClockTowerStairs):addStep(self.upstairsAtClockTower, self.takeHourglass)
  self.smashHourglass = DetailedStep:new(
    self,
    "Smash the hourglass in your backpack to get hourglass 'sprinkles'. Keep the sprinkles; the smashed hourglass can be destroyed."
  ):addRequirements({ self.hourglass, self.oneFreeSlot })
  self.seasonSnail = DetailedStep:new(self, "Use the hourglass 'sprinkles' on a piece of snail meat.")
    :addRequirements({ self.hourglassSprinkles, self.snailForSprinkles })

  -- One last thing
  self.fillFoodTrough = LocStep:new(
    self,
    "Fill the highlighted trough inside the owlery with the snail with hourglass 'sprinkles', then talk to Deryn.",
    EMPTY_TROUGH,
    FOOD_TROUGH_TILE,
    self.snailWithSprinkles
  ):addCoords(FOOD_TROUGH_TILE)
  self.talkToDerynToFinish = NpcStep:new(
    self,
    "Talk to Deryn to finish Housing of Parliament. Leave two backpack spaces free for the rewards.",
    DERYN,
    wp(1157, 1847, 1),
    self.twoFreeSlots
  )
  -- Progress 35 routes through preparing the snail and filling the food trough.
  self.prepareSnail = ConditionalStep:new(self, self.collectHourglass)
    :addStep(self.foodTroughFilled, self.talkToDerynToFinish)
    :addStep(self.snailWithSprinkles, self.fillFoodTrough)
    :addStep(self.hourglassSprinkles, self.seasonSnail)
    :addStep(self.hourglass, self.smashHourglass)
end

function HousingOfParliament:loadSteps()
  return {
    [0] = self.startQuest,
    [5] = self.openingConversation,
    [10] = self.cleaningStep,
    [15] = self.buildingTroughs,
    [20] = self.wateringTrough,
    [25] = self.consultPetShopOwner,
    [30] = self.tasteTesting,
    [35] = self.prepareSnail,
    [40] = self.talkToDerynToFinish,
  }
end

function HousingOfParliament:getRequiredItems() return self.itemReqs end

function HousingOfParliament:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("20,000 experience lamp"),
    Reward:new("Uncut moonstone"),
  }
end

function HousingOfParliament:getSections()
  return {
    Section:new("A lot of mess", { self.startQuest, self.takeCleaningSupplies, self.cleanOwlery }, self.cleaningItems),
    Section:new("Building the troughs", {
      self.talkToDerynAfterCleaning,
      self.takeNails,
      self.buildTroughs,
    }, { self.oneFreeSlot }),
    Section:new("Water trough for a nice bath", { self.talkToDerynAfterBuilding, self.fillWaterTrough }, self.wateringItems),
    Section:new("Consulting professionals", { self.talkToDerynAfterWater, self.consultPetShopOwner, self.buyBeetleBits }),
    Section:new("Taste testing", { self.returnForTasteTest }, self.tasteTestItems),
    Section:new("Some appetising sprinkles", {
      self.climbClockTowerStairs,
      self.takeHourglass,
      self.smashHourglass,
      self.seasonSnail,
    }, self.sprinkleItems),
    Section:new("One last thing", { self.fillFoodTrough, self.talkToDerynToFinish }, self.finishingItems),
  }
end

return HousingOfParliament
