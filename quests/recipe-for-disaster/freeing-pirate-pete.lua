--[[To reset:
!setvar 100_PIRATE_QUEST_VAR 0
!setvar 100PIRATEVISIBLE 1
!setvar HUNDRED_PIRATE_ROCKS 0
!setvar HUNDRED_PIRATE_SPOKEN_TO_GUARDS 0
!setvar HUNDRED_PIRATE_UNDERWATER_ONFLOOR 0
!setvar HUNDRED_PIRATE_FIRST_DIVE 0
!setvar HUNDRED_PIRATE_MEAT_INTRO 0
!setvar HUNDRED_PIRATE_KELP_INTRO 0
!setvar HUNDRED_PIRATE_NUMBER_OF_HIDES 0
!setvar HUNDRED_PIRATE_CRUMB_INTRO 0
!setvar HUNDRED_PIRATE_COD_INTRO 0
!setvar HUNDRED_TIMEBUBBLE_EXPOSITION 0
!setvar HUNDRED_SUBQUEST_TALLY 4

Every Pirate Pete var shares its base var with another subquest, so it's reset per varbit.
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local FollowerRequirement = require("src/requirements/follower")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local pete = id.Loc.HUNDRED_PIRATE_BASE
local peteLoc = wp(1862, 5323, 0)

local dommik = id.NPC.DOMMIK
local dommikLoc = wp(3321, 3194, 0)
local wydin = id.NPC.WYDIN
local wydinLoc = wp(3016, 3204, 0)
local murphy = id.NPC.MURPHY
local murphyLoc = wp(2666, 3162, 0)
local depositBox = id.Loc.BANK_DEPOSIT_BOX
local depositBoxLoc = wp(2664, 3159, 0)

local kelp = id.Loc.KELP_PICKINGPOINT
local kelpLoc = wp(2966, 9489, 1)
local nung = id.NPC._100_PIRATE_MOGRE_NUNG
local nungLoc = wp(2980, 9514, 1)
local rocksLoc = wp(2949, 9513, 1)
local caveEntrance = { id.Loc.SEABED2_CAVEWALL_MUDSKIPPER_CAVEENTRANCEL, id.Loc.SEABED2_CAVEWALL_MUDSKIPPER_CAVEENTRANCER }
local caveEntranceLoc = wp(2949, 9516, 1)
local caveExit = { id.Loc.SEABED2_CAVEWALL_MUDSKIPPER_CAVEEXITL, id.Loc.SEABED2_CAVEWALL_MUDSKIPPER_CAVEEXITR }
local caveExitLoc = wp(2950, 9519, 1)
local mudskippers = { id.NPC.HUNDRED_PIRATE_GIANT_MUDSKIPPER, id.NPC.HUNDRED_PIRATE_GIANT_MUDSKIPPER_2 }
local mudskippersLoc = wp(2953, 9523, 1)
local penDoor = { id.Loc.PEN_WALL_DOORL, id.Loc.PEN_WALL_DOORR }
local penDoorLoc = wp(2974, 9514, 1)
local crabs = { id.NPC.HUNDRED_PIRATE_GIANT_CRAB, id.NPC.HUNDRED_PIRATE_GIANT_CRAB_2 }
local crabsLoc = wp(2975, 9517, 1)

--Player.GetWeight() is whole kg; Murphy takes you diving at 27 kg or less
---@class LightEnoughToDive: Requirement
local LightEnoughToDive = setmetatable({}, { __index = Requirement })
LightEnoughToDive.__index = LightEnoughToDive

function LightEnoughToDive:_check() return Player.IsAvailable() and Player.GetWeight() <= 27 end

function LightEnoughToDive:indeterminate() return false end

---@class FreeingPiratePete: QuestHelper
local FreeingPiratePete = QuestHelper:new("Recipe for Disaster: Freeing Pirate Pete", "RECIPE_FOR_DISASTER_PIRATE")

function FreeingPiratePete:setupZones()
  self.seaBed = Zone:new(wp(2944, 9472, 1), wp(3007, 9535, 1))
  self.cave = Zone:new(wp(2947, 9520, 1), wp(2956, 9532, 1))
end

function FreeingPiratePete:setupRequirements()
  self.fishbowl = ItemRequirement:new("Fishbowl", id.Obj.FISHBOWL_EMPTY)
  self.needle = ItemRequirement:new("Needle", id.Obj.NEEDLE):costs(1)
  self.wire = ItemRequirement:new("Bronze wire", id.Obj.BRONZECRAFTWIRE, 3)
  self.cod = ItemRequirement:new("Raw cod", id.Obj.RAW_COD)
  self.bread = ItemRequirement:new("Bread", id.Obj.BREAD)
  self.helmet = ItemRequirement:new("Fishbowl helmet", id.Obj.HUNDRED_PIRATE_DIVING_HELMET)
  self.apparatus = ItemRequirement:new("Diving apparatus", id.Obj.HUNDRED_PIRATE_DIVING_BACKPACK)
  self.helmetWorn = self.helmet:copy():equipped()
  self.apparatusWorn = self.apparatus:copy():equipped()
  self.kelp = ItemRequirement:new("Kelp", id.Obj.HUNDRED_PIRATE_KELP)
  self.hides = ItemRequirement:new("Mudskipper hide", id.Obj.HUNDRED_PIRATE_MUDSKIPPER_HIDE, 5)
  self.crabMeat = ItemRequirement:new("Crab meat", id.Obj.HUNDRED_PIRATE_GIANT_CRAB_MEAT)
  self.groundKelp = ItemRequirement:new("Ground kelp", id.Obj.HUNDRED_PIRATE_GROUND_KELP)
  self.groundCrabMeat = ItemRequirement:new("Ground crab meat", id.Obj.HUNDRED_PIRATE_GROUND_GIANT_CRAB_MEAT)
  self.groundCod = ItemRequirement:new("Ground cod", id.Obj.HUNDRED_PIRATE_GROUND_COD)
  self.breadcrumbs = ItemRequirement:new("Breadcrumbs", id.Obj.HUNDRED_PIRATE_BREADCRUMBS)
  self.rawFishcake = ItemRequirement:new("Raw fishcake", id.Obj.HUNDRED_PIRATE_RAW_FISHCAKE)
  self.fishcake = ItemRequirement:new("Cooked fishcake", id.Obj.HUNDRED_PIRATE_FISHCAKE)
  self.anyKelp = ItemRequirement:new("Kelp", { id.Obj.HUNDRED_PIRATE_KELP, id.Obj.HUNDRED_PIRATE_GROUND_KELP })
  self.anyCrabMeat =
    ItemRequirement:new("Crab meat", { id.Obj.HUNDRED_PIRATE_GIANT_CRAB_MEAT, id.Obj.HUNDRED_PIRATE_GROUND_GIANT_CRAB_MEAT })
  self.anyBread = ItemRequirement:new("Bread", { id.Obj.BREAD, id.Obj.HUNDRED_PIRATE_BREADCRUMBS }):costs(24)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")

  self.cannotBurn = SkillRequirement:new(SkillType.COOKING, 62, true)
  self.cookingLevel = SkillRequirement:new(SkillType.COOKING, 31, true, "31 Cooking")
  self.spareKelp = ItemRequirement:new("Kelp", id.Obj.HUNDRED_PIRATE_KELP, 3)
    :hideConditioned(self.cannotBurn, Logic.NOT(self.kelp))
    :setNote("Spares in case the fishcake burns")
  self.spareCrabMeat = ItemRequirement:new("Crab meat", id.Obj.HUNDRED_PIRATE_GIANT_CRAB_MEAT, 3)
    :hideConditioned(self.cannotBurn, Logic.NOT(self.crabMeat))
    :setNote("Spares in case the fishcake burns")
  self.spareCod = Requirement:new("2 spare raw cod"):hideConditioned(self.cannotBurn)
  self.spareBread = Requirement:new("2 spare bread"):hideConditioned(self.cannotBurn)
  self.threeBread = ItemRequirement:new("Bread", id.Obj.BREAD, 3):hideConditioned(self.cannotBurn, Logic.NOT(self.bread))

  self.askedAboutCod = VarRequirement:new("HUNDRED_PIRATE_COD_INTRO", 1)
  self.askedAboutKelp = VarRequirement:new("HUNDRED_PIRATE_KELP_INTRO", 1)
  self.askedAboutMeat = VarRequirement:new("HUNDRED_PIRATE_MEAT_INTRO", 1)
  self.askedAboutCrumbs = VarRequirement:new("HUNDRED_PIRATE_CRUMB_INTRO", 1)
  self.askedAll = Logic.AND(self.askedAboutCod, self.askedAboutKelp, self.askedAboutMeat, self.askedAboutCrumbs)
  self.enoughRocks = VarRequirement:new("HUNDRED_PIRATE_ROCKS", 5, ">=")
  self.onSeaBedFloor = VarRequirement:new("HUNDRED_PIRATE_UNDERWATER_ONFLOOR", 1)
  self.lightEnough = LightEnoughToDive:new("27 kg or less")
  self.noFollower = FollowerRequirement:none()

  self.inFrozenRoom = RfdShared.inFrozenRoom()
  self.underwater = ZoneRequirement:new(self.seaBed)
  self.inCave = ZoneRequirement:new(self.cave)
  self.inPen = Logic.AND(self.onSeaBedFloor, Logic.NOT(self.inCave)) --the cave also sets ONFLOOR
  self.dommikShopOpen = RfdShared.shopOpenAt("At Dommik's shop", dommikLoc)
  self.wydinShopOpen = RfdShared.shopOpenAt("At Wydin's shop", wydinLoc)
  self.hideOnGround = GroundItemRequirement:new(id.Obj.HUNDRED_PIRATE_MUDSKIPPER_HIDE, self.cave)
  self.meatOnGround = GroundItemRequirement:new(id.Obj.HUNDRED_PIRATE_GIANT_CRAB_MEAT, self.seaBed)

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.gearSlots = FreeInventorySlotRequirement:new(1)

  self.itemReqs = {
    self.fishbowl,
    self.needle:copy():setObtainableDuringQuest(),
    self.wire,
    self.cod,
    self.bread:copy():setObtainableDuringQuest(),
    CostRequirement:new({ self.needle, self.anyBread }),
  }
  self.itemRecs = {
    self.combatGear,
    self.spareCod,
    self.spareBread,
  }
  self.skillReqs = {
    SkillRequirement:new(SkillType.COOKING, 31, true),
    SkillRequirement:new(SkillType.CRAFTING, 42):setNote("To make the fishbowl"):ironman(),
    SkillRequirement:new(SkillType.FISHING, 23):setNote("To catch the raw cod"):ironman(),
  }
end

function FreeingPiratePete:setupSteps()
  local missingGear = Logic.OR(Logic.NOT(self.helmet), Logic.NOT(self.apparatus))
  local gearNotWorn = Logic.OR(Logic.NOT(self.helmetWorn), Logic.NOT(self.apparatusWorn))
  local needKelp = Logic.NOT(Logic.OR(self.kelp, self.groundKelp))
  local needMeat = Logic.NOT(Logic.OR(self.crabMeat, self.groundCrabMeat))
  local needBread = Logic.NOT(Logic.OR(self.bread, self.breadcrumbs))
  local notReady = Logic.OR(
    Logic.NOT(self.askedAll),
    Logic.NOT(self.groundKelp),
    Logic.NOT(self.groundCrabMeat),
    Logic.NOT(self.groundCod),
    Logic.NOT(self.breadcrumbs)
  )

  self.inspect = LocStep:new(self, "Inspect Pirate Pete.", pete, peteLoc)
  self.leaveToKitchen = RfdShared.leaveToKitchen(self)
  self.loseWeight = LocStep:new(self, "Deposit items until you weigh 27 kg or less.", depositBox, depositBoxLoc, self.lightEnough)
  self.pickKelp = LocStep:new(self, "Pick some kelp.", kelp, kelpLoc)
  self.enterCave = LocStep:new(self, "Enter the underwater cavern to the west.", caveEntrance, caveEntranceLoc)
  self.exitCave = LocStep:new(self, "Leave the cavern.", caveExit, caveExitLoc)
  self.openPen = LocStep:new(self, "Open the crab pen door.", penDoor, penDoorLoc)
  self.cookFishcake =
    RfdShared.kitchenRange(self, "Cook the raw fishcake on the range in the Lumbridge Castle kitchen.", self.rawFishcake, self.cookingLevel)
      :makes(id.Obj.HUNDRED_PIRATE_FISHCAKE)
  self.useFishcake = LocStep:new(self, "Use the cooked fishcake on Pirate Pete.", pete, peteLoc, self.fishcake)
    :addIcon(id.Obj.HUNDRED_PIRATE_FISHCAKE)

  self.askCook = RfdShared.talkToCook(self, "Talk to the Lumbridge Cook.")
    :addDialogStep("Protecting the Pirate")
    :addDialogStepWithExclusion("Where do I get Ground Cod?", self.askedAboutCod)
    :addDialogStepWithExclusion("Where do I get Ground Kelp?", self.askedAboutKelp)
    :addDialogStepWithExclusion("Where do I get Breadcrumbs?", self.askedAboutCrumbs)
  self.tradeDommik = NpcStep:new(self, "Trade Dommik, east of the Al Kharid lodestone.", dommik, dommikLoc):addTele()
  self.tradeWydin = NpcStep:new(self, "Trade Wydin, just south of the Port Sarim lodestone.", wydin, wydinLoc):addTele()
  self.talkToMurphy = NpcStep:new(self, "Talk to Murphy on the Port Khazard docks.", murphy, murphyLoc)
    :addDialogStep("Talk about Recipe for Disaster.")
    :addTele(Lodestones.Yanille)
  self.getGear = NpcStep:new(self, "Talk to Murphy with an empty fishbowl.", murphy, murphyLoc, self.fishbowl, self.gearSlots)
    :addDialogStep("Talk about Recipe for Disaster.")
    :addTele(Lodestones.Yanille)
  self.replaceGear = NpcStep:new(self, "Talk to Murphy for new diving gear.", murphy, murphyLoc, self.helmet, self.apparatus)
    :addDialogStep("Talk about Recipe for Disaster.")
  self.talkToNung = NpcStep:new(self, "Talk to Nung by the crab pen to the north.", nung, nungLoc)
  self.giveHides = NpcStep:new(self, "Give Nung the mudskipper hides.", nung, nungLoc, self.hides)
  self.giveWire = NpcStep:new(self, "Give Nung the needle and bronze wire.", nung, nungLoc, self.needle, self.wire)
  self.killMudskippers = NpcStep:new(self, "Wield your weapon and kill mudskippers for 5 mudskipper hides.", mudskippers, mudskippersLoc)
    :addRecommended(self.combatGear)
  self.killCrabs = NpcStep:new(self, "Wield your weapon and kill a crab for its meat.", crabs, crabsLoc):addRecommended(self.combatGear)

  self.pickUpRocksForCave = ObjStep:new(self, "Pick up 5 rocks.", id.Obj.HUNDRED_PIRATE_ROCK, rocksLoc):setAllowMultiple()
  self.pickUpRocksForPen = self.pickUpRocksForCave:copy()
  self.pickUpHide = ObjStep:new(self, "Pick up the mudskipper hide.", id.Obj.HUNDRED_PIRATE_MUDSKIPPER_HIDE):setAllowMultiple()
  self.pickUpMeat = ObjStep:new(self, "Pick up the crab meat.", id.Obj.HUNDRED_PIRATE_GIANT_CRAB_MEAT):setAllowMultiple()

  self.buyNeedle = ShopStep:new(self, "Buy a needle.", id.Obj.NEEDLE, dommikLoc)
  self.buyBread = ShopStep:new(self, "Buy a loaf of bread.", id.Obj.BREAD, wydinLoc)

  self.dismissFollower = DetailedStep:new(self, "Dismiss your pet or familiar.", nil, self.noFollower)
  self.wearGear = DetailedStep:new(
    self,
    "Wear the fishbowl helmet and the diving apparatus.",
    nil,
    self.helmet:copy():setHighlightInInventory(),
    self.apparatus:copy():setHighlightInInventory()
  )
  self.teleportOut = DetailedStep:new(self, "Teleport to Lumbridge."):addTele(Lodestones.Lumbridge)
  self.grindKelp = DetailedStep:new(self, "Grind the kelp.", nil, self.kelp:copy():setHighlightInInventory())
    :makes(id.Obj.HUNDRED_PIRATE_GROUND_KELP)
  self.grindMeat = DetailedStep:new(self, "Grind the crab meat.", nil, self.crabMeat:copy():setHighlightInInventory())
    :makes(id.Obj.HUNDRED_PIRATE_GROUND_GIANT_CRAB_MEAT)
  self.grindCod = DetailedStep:new(self, "Grind the raw cod.", nil, self.cod:copy():setHighlightInInventory())
    :makes(id.Obj.HUNDRED_PIRATE_GROUND_COD)
  self.sliceBread = DetailedStep:new(self, "Slice the bread.", nil, self.bread:copy():setHighlightInInventory())
    :makes(id.Obj.HUNDRED_PIRATE_BREADCRUMBS)
  self.combine = DetailedStep:new(
    self,
    "Use any ingredient on another to make a raw fishcake.",
    nil,
    self.groundCod:copy():setHighlightInInventory(),
    self.groundKelp:copy():setHighlightInInventory(),
    self.groundCrabMeat:copy():setHighlightInInventory(),
    self.breadcrumbs:copy():setHighlightInInventory(),
    self.cookingLevel
  ):makes(id.Obj.HUNDRED_PIRATE_RAW_FISHCAKE)

  self.tellCook = RfdShared.talkToCook(
    self,
    "Talk to the Cook with all four ingredients.",
    self.groundKelp,
    self.groundCrabMeat,
    self.groundCod,
    self.breadcrumbs
  ):addDialogStep("Protecting the Pirate")

  self.inspectPete = RfdShared.goToFrozenRoom(self, "Inspect Pirate Pete in the Lumbridge Castle dining room.", self.inspect)
  self.feedPete =
    RfdShared.goToFrozenRoom(self, "Use the cooked fishcake on Pirate Pete in the Lumbridge Castle dining room.", self.useFishcake)

  self.talkToCook = ConditionalStep:new(self, self.askCook, "Talk to the Cook in the Lumbridge Castle kitchen.")
    :addStep(self.inFrozenRoom, self.leaveToKitchen)

  self.getNeedle = ConditionalStep:new(self, self.tradeDommik, "Buy a needle from Dommik in Al Kharid.")
    :addStep(self.dommikShopOpen, self.buyNeedle)
  self.getBread = ConditionalStep:new(self, self.tradeWydin, "Buy a loaf of bread from Wydin in Port Sarim.")
    :addRequirements({ self.anyBread, self.gatherSlots, self.coins })
    :addStep(self.wydinShopOpen, self.buyBread)

  self.prepareSea = ConditionalStep:new(self, self.talkToMurphy)
    :addRequirements({ self.needle, self.anyBread, self.gatherSlots, self.coins })
    :addRecommended(self.threeBread)
    :addStep(Logic.NOT(self.askedAll), self.talkToCook)
    :addStep(Logic.NOT(self.needle), self.getNeedle)
    :addStep(Logic.NOT(self.bread), self.getBread)

  local function diveRoute(...)
    local dive = NpcStep:new(self, "Talk to Murphy on the Port Khazard docks to go diving.", murphy, murphyLoc, ...)
      :addDialogStep("Talk about Recipe for Disaster.", "Yes, Let's go diving.", "Go Diving.")
      :addTele(Lodestones.Yanille)
    return ConditionalStep:new(self, dive, "Go diving with Murphy at Port Khazard.")
      :addStep(missingGear, self.replaceGear)
      :addStep(gearNotWorn, self.wearGear)
      :addStep(Logic.NOT(self.lightEnough), self.loseWeight)
      :addStep(Logic.NOT(self.noFollower), self.dismissFollower)
  end

  self.goDiving = diveRoute(self.needle, self.wire)
  self.findNung = ConditionalStep:new(self, self.goDiving)
    :addRequirements({ self.anyKelp, self.hides, self.gatherSlots })
    :addRecommended(self.spareKelp)
    :addStep(Logic.AND(self.underwater, Logic.NOT(self.kelp)), self.pickKelp)
    :addStep(self.underwater, self.talkToNung)

  self.getHides = ConditionalStep:new(self, self.killMudskippers, "Kill mudskippers in the cavern for 5 mudskipper hides.")
    :addStep(self.hideOnGround, self.pickUpHide)
  self.collectHides = ConditionalStep:new(self, self.goDiving)
    :addRequirements({ self.anyKelp, self.hides, self.gatherSlots })
    :addStep(Logic.AND(self.inCave, self.hides), self.exitCave)
    :addStep(Logic.AND(self.underwater, self.hides), self.giveHides)
    :addStep(self.inCave, self.getHides)
    :addStep(Logic.AND(self.underwater, self.enoughRocks), self.enterCave)
    :addStep(self.underwater, self.pickUpRocksForCave)

  self.diveForWire = diveRoute(self.needle, self.wire)
  self.bringWire = ConditionalStep:new(self, self.diveForWire)
    :addRequirements({ self.needle, self.anyKelp, self.anyCrabMeat, self.anyBread, self.gatherSlots, self.coins })
    :addRecommended(self.threeBread)
    :addStep(self.inCave, self.exitCave)
    :addStep(Logic.NOT(self.needle), self.getNeedle)
    :addStep(self.underwater, self.giveWire)
    :addStep(Logic.NOT(self.bread), self.getBread)

  self.crabRave = ConditionalStep:new(self, self.killCrabs, "Kill a crab in the crab pen for its meat.")
    :addStep(self.meatOnGround, self.pickUpMeat)
  self.pickKelpAgain = self.pickKelp:copy()
  self.diveForMeat = diveRoute()
  self.getIngredients = ConditionalStep:new(self, self.diveForMeat, "Get kelp and crab meat from under the sea.")
    :addRequirements({ self.anyKelp, self.anyCrabMeat, self.anyBread, self.gatherSlots })
    :addRecommended(self.spareKelp, self.spareCrabMeat)
    :addStep(self.inCave, self.exitCave)
    :addStep(Logic.AND(self.underwater, needKelp), self.pickKelpAgain)
    :addStep(Logic.AND(self.inPen, needMeat), self.crabRave)
    :addStep(Logic.AND(self.underwater, needMeat, self.enoughRocks), self.openPen)
    :addStep(Logic.AND(self.underwater, needMeat), self.pickUpRocksForPen)
    :addStep(Logic.AND(self.underwater, needBread), self.getBread)
    :addStep(self.underwater, self.teleportOut)

  self.prepareIngredients = ConditionalStep:new(self, self.sliceBread, "Grind the kelp, crab meat and cod, and slice the bread.")
    :addRecommended(self.threeBread)
    :addStep(Logic.NOT(self.askedAll), self.talkToCook)
    :addStep(Logic.OR(self.underwater, needKelp, needMeat), self.getIngredients)
    :addStep(needBread, self.getBread)
    :addStep(Logic.AND(self.kelp, Logic.NOT(self.groundKelp)), self.grindKelp)
    :addStep(Logic.AND(self.crabMeat, Logic.NOT(self.groundCrabMeat)), self.grindMeat)
    :addStep(Logic.NOT(self.groundCod), self.grindCod)
  self.readyForCook = ConditionalStep:new(self, self.tellCook):addStep(notReady, self.prepareIngredients)
  self.makeFishcake = ConditionalStep:new(self, self.combine)
    :addStep(self.fishcake, self.feedPete)
    :addStep(Logic.AND(self.rawFishcake, self.inFrozenRoom), self.leaveToKitchen)
    :addStep(self.rawFishcake, self.cookFishcake)
    :addStep(notReady, self.prepareIngredients)

  self.getHides:addSubSteps(self.pickUpRocksForCave, self.enterCave, self.exitCave)
  self.giveWire:addSubSteps(self.diveForWire)
  self.crabRave:addSubSteps(self.diveForMeat, self.pickUpRocksForPen, self.openPen, self.pickKelpAgain, self.teleportOut)
end

function FreeingPiratePete:loadSteps()
  return {
    [0] = self.inspectPete,
    [10] = self.talkToCook,
    [20] = self.prepareSea,
    [30] = self.getGear,
    [40] = self.findNung,
    [50] = self.collectHides,
    [60] = self.bringWire,
    [70] = self.bringWire,
    [80] = self.getIngredients,
    [90] = self.readyForCook,
    [100] = self.makeFishcake,
  }
end

function FreeingPiratePete:getRequiredItems() return self.itemReqs end

function FreeingPiratePete:getRecommendedItems() return self.itemRecs end

function FreeingPiratePete:getSkillRequirements() return self.skillReqs end

function FreeingPiratePete:getCombatRequirements()
  return {
    Combat:new("5 mudskippers", mudskippers, 35),
    Combat:new("A crab", crabs, 30),
  }
end

function FreeingPiratePete:getSections()
  return {
    Section:new("Starting out", {
      self.inspectPete,
      self.talkToCook,
      self.getNeedle,
      self.getBread,
      self.talkToMurphy,
      self.getGear,
    }),
    Section:new("Under the sea", {
      self.goDiving,
      self.pickKelp,
      self.talkToNung,
      self.getHides,
      self.giveHides,
      self.giveWire,
      self.crabRave,
    }),
    Section:new("The fishcake", {
      self.prepareIngredients,
      self.tellCook,
      self.combine,
      self.cookFishcake,
      self.feedPete,
    }),
  }
end

function FreeingPiratePete:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.COOKING, 1000),
    Reward:experience(SkillType.CRAFTING, 1000),
    Reward:experience(SkillType.FISHING, 1000),
    Reward:experience(SkillType.SMITHING, 1000),
    Reward:new("The ability to go diving and fight crabs at Mogre Camp"),
    Reward:new("Trading crunchy claw tokens for giant crab pets"),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingPiratePete:getReplayAction() return "Next subquest: Freeing the Lumbridge Sage" end

function FreeingPiratePete:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing the Lumbridge Sage") end

return FreeingPiratePete
