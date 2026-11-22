--[[To reset:
!setvar HUNDRED_DWARF 0
!setvar HUNDRED_DWARF_MULTI_DAD 0
!setvar HUNDRED_DWARF_BEER 0
!setvar 100DWARFVISIBLE 1
!setvar HUNDRED_SUBQUEST_TALLY 1
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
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

local barmaids = { id.NPC.RISINGSUN_BARMAID, id.NPC.RISINGSUN_BARMAID2 }
local barmaidsLoc = wp(2954, 3370, 0)
local rohak = id.NPC.HUNDRED_DWARF_DAD_MULTI
local rohakLoc = wp(2865, 9877, 0)
local icefiend = id.NPC.ICEMT_ICEFIEND_MULTI
local icefiendLoc = wp(3010, 3477, 0)

local dwarf = id.Loc.HUNDRED_DWARF_AMBASSADOR_BASE
local dwarfLoc = wp(1862, 5321, 0)
local tunnelEntrance = id.Loc.FISHING_CONTEST_CAVE_ENTRANCE
local tunnelEntranceLoc = wp(2879, 3459, 0)

local cakeLoc = wp(2867, 9875, 0)
local glovesLoc = wp(3097, 3486, 0)

---@class FreeingTheMountainDwarf: QuestHelper
local FreeingTheMountainDwarf = QuestHelper:new("Recipe for Disaster: Freeing the Mountain Dwarf", "RECIPE_FOR_DISASTER_DWARF")

function FreeingTheMountainDwarf:setupZones() self.tunnel = Zone:new(wp(2816, 9856, 0), wp(2879, 9889, 0)) end

function FreeingTheMountainDwarf:setupRequirements()
  self.emptyBowl = ItemRequirement:new("Bowl", id.Obj.BOWL_EMPTY)
  self.bowlOfWater = ItemRequirement:new("Bowl of water", id.Obj.BOWL_WATER)
  self.egg = ItemRequirement:new("Egg", id.Obj.EGG):costs(4)
  self.potOfFlour = ItemRequirement:new("Pot of flour", id.Obj.POT_FLOUR):costs(14)
  self.bucketOfMilk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK):costs(12)
  --quick guide says 4 and you can usually get it done in 4. But the 'make dwarf less drunk' check happens about once a minute on a fixed schedule, so player might get unlucky, so 1 extra
  self.fiveAles = ItemRequirement:new("Asgarnian ale", { id.Obj.ASGARNIAN_ALE, id.Obj.HUNDRED_DWARF_ASGARNIAN_ALE }, 5):costs(3)
  self.anyAle = ItemRequirement:new("Asgarnian ale", { id.Obj.ASGARNIAN_ALE, id.Obj.HUNDRED_DWARF_ASGARNIAN_ALE })
  self.asgarnianAle = ItemRequirement:new("Asgarnian ale", id.Obj.ASGARNIAN_ALE):setHighlightInInventory()
  self.asgoldianAle = ItemRequirement:new("Asgoldian ale", id.Obj.HUNDRED_DWARF_ASGARNIAN_ALE)
  self.coinInBackpack = ItemRequirement:new("Coins in your backpack", id.Obj.COINS)
  self.coinInBackpack:hideConditioned(
    Logic.AND(self.fiveAles, Logic.NOT(self.asgarnianAle)),
    Logic.AND(self.asgarnianAle, self.coinInBackpack)
  )
  self.coinToUse = ItemRequirement:new("Coins in your backpack", id.Obj.COINS):setHighlightInInventory()
  self.hotCake = ItemRequirement:new("Dwarven rock cake (hot)", id.Obj.HUNDRED_DWARF_HOT_ROCKCAKE)
  self.cooledCake = ItemRequirement:new("Dwarven rock cake (cooled)", id.Obj.HUNDRED_DWARF_COOL_ROCKCAKE)
  self.bankedCake = ItemRequirement:new("Dwarven rock cake", { id.Obj.HUNDRED_DWARF_HOT_ROCKCAKE, id.Obj.HUNDRED_DWARF_COOL_ROCKCAKE })
    :alsoCheckBank()
  self.iceGloves = ItemRequirement:new("Ice gloves", id.Obj.ICE_GLOVES):includeWorn()
  self.gloves = ItemRequirement:new("Gloves", { id.Obj.ICE_GLOVES, id.Obj.LEATHER_GLOVES }):includeWorn()
  self.glovesWorn = ItemRequirement:new("Gloves", { id.Obj.ICE_GLOVES, id.Obj.LEATHER_GLOVES }):equipped()

  self.recipeCoins = ItemRequirement:new("Coins", id.Obj.COINS, 200):includeMoneyPouch()
  self.rohakCoins = ItemRequirement:new("Coins", id.Obj.COINS, 100):includeMoneyPouch()

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.recipeKnown = VarRequirement:new("HUNDRED_DWARF_BEER", 1)
  self.veryDrunk = VarRequirement:new("HUNDRED_DWARF_DRUNK", 4)
  self.atPub = DistanceRequirement:new("At the Falador pub", barmaidsLoc, 10)
  self.inFrozenRoom = RfdShared.inFrozenRoom()
  self.inTunnel = ZoneRequirement:new(self.tunnel)
  self.inCellar = RfdShared.inCellar()
  self.cakeOnGround = GroundItemRequirement:new({ id.Obj.HUNDRED_DWARF_HOT_ROCKCAKE, id.Obj.HUNDRED_DWARF_COOL_ROCKCAKE })

  --the recipe (200), Rohak (100) and a coin in each ale aren't bought items, so they're added to the counted price
  local overviewCoins = CostRequirement:new({ self.fiveAles, self.egg, self.potOfFlour, self.bucketOfMilk })
  function overviewCoins:cost() return CostRequirement.cost(self) + 305 end

  self.itemReqs = {
    overviewCoins,
    self.fiveAles:copy():setObtainableDuringQuest(),
    self.egg:copy():setObtainableDuringQuest(),
    self.potOfFlour:copy():setObtainableDuringQuest(),
    self.bucketOfMilk:copy():setObtainableDuringQuest(),
    self.bowlOfWater:copy():setObtainableDuringQuest(),
    self.gloves:copy():setObtainableDuringQuest(),
  }
  self.itemRecs = {
    self.iceGloves,
  }
end

function FreeingTheMountainDwarf:setupSteps()
  local needChestFood = Logic.OR(Logic.NOT(self.egg), Logic.NOT(self.potOfFlour), Logic.NOT(self.bucketOfMilk))

  self.getRecipe = NpcStep
    :new(self, "Make your way to the Falador pub and ask about dwarves and ale.", barmaids, barmaidsLoc, self.recipeCoins)
    :addDialogStep("What can you tell me about dwarves and ale?", "I could offer you some in return, how about 200 gold?")
    :addTele()
  self.buyAle = NpcStep:new(
    self,
    "Buy Asgarnian ales from Emily or Kaylee until you have 5, one per chat.",
    barmaids,
    barmaidsLoc,
    self.fiveAles,
    self.coinInBackpack
  )
    :addDialogStep("What ales are you serving?", "One Asgarnian Ale, please.")
    :addTele()
  self.buyAleAgain = self.buyAle:copy()
  self.talkToOldDwarf = NpcStep:new(self, "Talk to the Old Dwarf in the bar area.", rohak, rohakLoc)
  self.giveAle = NpcStep:new(self, "Talk to Rohak to give him an Asgoldian ale.", rohak, rohakLoc, self.asgoldianAle)
  self.talkToDrunkRohak = NpcStep:new(self, "Talk to Rohak now that he's very drunk.", rohak, rohakLoc)
  self.payRohak = NpcStep:new(self, "Talk to Rohak again and pay him 100 coins.", rohak, rohakLoc, self.rohakCoins)
  self.handIn = NpcStep:new(
    self,
    "Put on your gloves, then talk to Rohak with the ingredients.",
    rohak,
    rohakLoc,
    self.egg,
    self.potOfFlour,
    self.bucketOfMilk,
    self.bowlOfWater,
    self.glovesWorn
  )
  self.killIcefiend = NpcStep:new(
    self,
    "Kill an icefiend on top of Ice Mountain, west of the Edgeville lodestone, with the hot rock cake in your backpack.",
    icefiend,
    icefiendLoc,
    self.hotCake
  )
    :setAllowMultipleHighlights()
    :addTele()

  self.inspect = LocStep:new(self, "Inspect the Mountain Dwarf.", dwarf, dwarfLoc)
  self.leaveToKitchen = RfdShared.leaveToKitchen(self)
  self.enterTunnel =
    LocStep:new(self, "Go into the tunnel under White Wolf Mountain, north of the Taverley lodestone.", tunnelEntrance, tunnelEntranceLoc)
      :addTele()
  self.useCake = LocStep:new(self, "Use the cooled Dwarven rock cake on the Mountain Dwarf.", dwarf, dwarfLoc, self.cooledCake)
    :addIcon(id.Obj.HUNDRED_DWARF_COOL_ROCKCAKE)

  self.takeGloves = ObjStep:new(self, "Pick up the leather gloves south of Edgeville bank.", id.Obj.LEATHER_GLOVES, glovesLoc):addTele()
  self.takeGlovesAgain = self.takeGloves:copy()
  self.pickUpCake = ObjStep:new(
    self,
    "Quickly pick up the Dwarven rock cake from the table, with your gloves on (ice gloves if you have them).",
    id.Obj.HUNDRED_DWARF_HOT_ROCKCAKE,
    cakeLoc,
    self.freeSlot
  )
  self.pickUpDroppedCake = ObjStep:new(
    self,
    "Pick up your Dwarven rock cake.",
    { id.Obj.HUNDRED_DWARF_HOT_ROCKCAKE, id.Obj.HUNDRED_DWARF_COOL_ROCKCAKE },
    nil,
    self.freeSlot
  )

  self.addCoins = DetailedStep:new(self, "Use a coin on each Asgarnian ale.", nil, self.coinToUse, self.asgarnianAle)
    :makes(id.Obj.HUNDRED_DWARF_ASGARNIAN_ALE)
  self.coolWithIceGloves =
    DetailedStep:new(self, "Wear your ice gloves, then drop the hot rock cake and pick it up again.", nil, self.iceGloves, self.hotCake)
  self.withdrawCake = DetailedStep:new(self, "Withdraw your Dwarven rock cake from the bank.", nil, self.freeSlot)

  self.withdrawCoins = WidgetStep:new(
    self,
    "Right-click the Price Checker icon at the bottom of your backpack and choose Withdraw Money Pouch. Take out at least 5 coins.",
    { interfaceId = 1473, staticId = 9, categoryId = 4, dynamicId = 2 },
    "dynamic"
  ):addRequirements(self.coinInBackpack)

  self.inspectDwarf = RfdShared.goToFrozenRoom(self, "Inspect the Mountain Dwarf in the Lumbridge Castle dining room.", self.inspect)

  self.getWater = RfdShared.getKitchenWater(self, self.emptyBowl, id.Obj.BOWL_WATER)

  self.shopAtChest = RfdShared.buyAtChest(self, { self.egg, self.potOfFlour, self.bucketOfMilk })

  self.makeAsgoldianAles = ConditionalStep:new(self, self.addCoins, "Add a coin to each Asgarnian ale.")
    :addStep(Logic.NOT(self.coinInBackpack), self.withdrawCoins)

  self.findOldDwarf = ConditionalStep:new(self, self.enterTunnel, "Talk to the Old Dwarf in the tunnel under White Wolf Mountain.")
    :addStep(self.inTunnel, self.talkToOldDwarf)

  self.gatherAndFindDwarf = ConditionalStep:new(self, self.findOldDwarf)
    :addRequirements({
      self.bowlOfWater,
      self.egg,
      self.potOfFlour,
      self.bucketOfMilk,
      self.gloves,
      self.fiveAles,
      self.coinInBackpack,
      self.gatherSlots,
      self.coins,
    })
    :addStep(Logic.AND(self.inFrozenRoom, Logic.OR(Logic.NOT(self.bowlOfWater), needChestFood)), self.leaveToKitchen)
    :addStep(Logic.AND(self.inCellar, needChestFood), self.shopAtChest)
    :addStep(Logic.NOT(self.bowlOfWater), self.getWater)
    :addStep(needChestFood, self.shopAtChest)
    :addStep(Logic.NOT(self.gloves), self.takeGloves)
    :addStep(Logic.NOT(self.recipeKnown), self.getRecipe)
    :addStep(Logic.NOT(self.fiveAles), self.buyAle)
    :addStep(self.asgarnianAle, self.makeAsgoldianAles)

  self.getRohakDrunk = ConditionalStep:new(self, self.enterTunnel, "Give Rohak Asgoldian ales until he's very drunk, then talk to him.")
    :addRequirements({ self.gatherSlots, self.coins })
    :addStep(Logic.AND(self.inTunnel, self.veryDrunk), self.talkToDrunkRohak)
    :addStep(Logic.AND(self.inTunnel, self.asgoldianAle), self.giveAle)
    :addStep(Logic.OR(Logic.NOT(self.anyAle), Logic.AND(self.atPub, Logic.NOT(self.fiveAles))), self.buyAleAgain)
    :addStep(self.asgarnianAle, self.makeAsgoldianAles)

  self.payForCake = ConditionalStep:new(self, self.enterTunnel, "Pay Rohak 100 coins to make the rock cake.")
    :addStep(self.inTunnel, self.payRohak)

  self.bringIngredients = ConditionalStep
    :new(self, self.enterTunnel, "Bring Rohak an egg, a pot of flour, a bucket of milk and a bowl of water.")
    :addRequirements({ self.egg, self.potOfFlour, self.bucketOfMilk, self.bowlOfWater, self.glovesWorn, self.gatherSlots, self.coins })
    :addStep(Logic.AND(self.inCellar, needChestFood), self.shopAtChest)
    :addStep(Logic.NOT(self.bowlOfWater), self.getWater)
    :addStep(needChestFood, self.shopAtChest)
    :addStep(Logic.NOT(self.gloves), self.takeGlovesAgain)
    :addStep(self.inTunnel, self.handIn)

  self.getCake = ConditionalStep:new(self, self.enterTunnel, "Pick up the hot Dwarven rock cake from the table next to Rohak.")
    :addStep(self.inTunnel, self.pickUpCake)

  self.coolTheCake =
    ConditionalStep
      :new(self, self.killIcefiend, "Cool the rock cake: kill an icefiend on Ice Mountain, or pick the cake up with ice gloves on.")
      :addStep(self.iceGloves, self.coolWithIceGloves)

  self.feedDwarf = RfdShared.goToFrozenRoom(self, "Use the rock cake on the Mountain Dwarf.", self.useCake)

  self.cakeStage = ConditionalStep
    :new(self, self.bringIngredients)
    :addStep(self.cooledCake, self.feedDwarf)
    :addStep(self.hotCake, self.coolTheCake)
    :addStep(self.bankedCake, self.withdrawCake) --since it used to be one of the only self-harm items, some people banked it
    :addStep(Logic.AND(self.cakeOnGround, self.inTunnel), self.getCake)
    :addStep(self.cakeOnGround, self.pickUpDroppedCake)
end

function FreeingTheMountainDwarf:loadSteps()
  return {
    [0] = self.inspectDwarf,
    [10] = self.gatherAndFindDwarf,
    [20] = self.getRohakDrunk,
    [30] = self.payForCake,
    [40] = self.bringIngredients,
    [50] = self.cakeStage,
  }
end

function FreeingTheMountainDwarf:getCombatRequirements()
  return {
    Combat:new("Icefiend, only without ice gloves", icefiend, 35),
  }
end

function FreeingTheMountainDwarf:getRequiredItems() return self.itemReqs end

function FreeingTheMountainDwarf:getRecommendedItems() return self.itemRecs end

function FreeingTheMountainDwarf:getSections()
  return {
    Section:new("Freeing the Dwarf", {
      self.inspectDwarf,
      self.getWater,
      self.shopAtChest,
      self.takeGloves,
      self.getRecipe,
      self.buyAle,
      self.makeAsgoldianAles,
      self.findOldDwarf,
      self.getRohakDrunk,
      self.payForCake,
      self.bringIngredients,
      self.getCake,
      self.coolTheCake,
    }),
    Section:new("Finishing up", {
      self.feedDwarf,
    }),
  }
end

function FreeingTheMountainDwarf:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.SLAYER, 1000),
    Reward:experience(SkillType.COOKING, 1000),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingTheMountainDwarf:getReplayAction() return "Next subquest: Freeing Evil Dave" end

function FreeingTheMountainDwarf:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing Evil Dave") end

return FreeingTheMountainDwarf
