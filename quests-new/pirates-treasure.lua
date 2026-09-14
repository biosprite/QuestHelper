local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local WidgetRequirement = require("src/requirements/widget")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local FRANK = wp(3053, 3248, 0)
local BOAT = wp(3027, 3216, 0)
local ZEMBO = wp(2923, 3143, 0)
local LUTHAS = wp(2938, 3154, 0)
local BANANA_TREES = wp(2915, 3161, 0)
local EXPORT_CRATE = wp(2943, 3151, 0)
local CUSTOMS = wp(2952, 3147, 0)
local APRON = wp(3016, 3229, 0)
local WYDIN_DOOR = wp(3013, 3204, 0)
local BACK_CRATE = wp(3009, 3207, 0)
local INN_STAIRS = wp(3227, 3393, 0)
local INN_CHEST = wp(3219, 3396, 1)
local DIG_SPOT = wp(2999, 3383, 0)

local SAILORS = { id.NPC.CAPTAIN_TOBIAS, id.NPC.CAPTAIN_LORRIS }
local ZEMBOS = { id.NPC.ZEMBO, id.NPC.MM16_ZAMBO_SHOP }
local WYDIN_DOORS = { id.Loc.WYDINDOOR, id.Loc.WYDINDOOROPEN }
local INN_CHESTS = { id.Loc.PIRATECHEST, id.Loc.PIRATECHESTOPEN }
local TREES = {
  id.Loc.MM16_LUTHAS_BANANA_TREEFULL_MULTI,
  id.Loc.MM16_LUTHAS_BANANA_TREEFOUR_MULTI,
  id.Loc.MM16_LUTHAS_BANANA_TREETHREE_MULTI,
  id.Loc.MM16_LUTHAS_BANANA_TREETWO_MULTI,
  id.Loc.MM16_LUTHAS_BANANA_TREEONE_MULTI,
  id.Loc.MM16_LUTHAS_BANANA_TREEEMPTY_MULTI,
  id.Loc.BANANATREEFULL,
}

local SHOP = id.Interface.SHOP_MAIN

local MUSA_POINT = Zone:new(wp(2880, 3125, 0), wp(2980, 3190, 0))
local WYDIN_BACK = Zone:new(wp(3009, 3203, 0), wp(3012, 3210, 0))
local INN_UPSTAIRS = Zone:new(wp(3211, 3390, 1), wp(3231, 3402, 1))

---@class PiratesTreasure: QuestHelper
local PiratesTreasure = QuestHelper:new("Pirate's Treasure", "PIRATES_TREASURE")

function PiratesTreasure:setupRequirements()
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 60)
  self.rum = ItemRequirement:new("Karamjan rum", id.Obj.KARAMJA_RUM):setHighlightInInventory(true)
  self.tenBananas = ItemRequirement:new("Bananas", id.Obj.BANANA, 10):setHighlightInInventory(true)
  self.apron = ItemRequirement:new("White apron", id.Obj.WHITE_APRON):setHighlightInInventory(true)
  self.wearingApron = WornRequirement:new("Wearing the white apron", id.Obj.WHITE_APRON)
  self.chestKey = ItemRequirement:new("Chest key", id.Obj.DIGCHESTKEY):setHighlightInInventory(true)
  self.message = ItemRequirement:new("Pirate message", id.Obj.PIRATEMESSAGE):setHighlightInInventory(true)
  self.casket = ItemRequirement:new("Casket", id.Obj.CASKET):setHighlightInInventory(true)

  self.gotTheJob = DialogRequirement:new("fill it up with bananas")
  self.crateShipped = DialogRequirement:new("here's your payment")
  self.bananasPicked = Logic.ONCEAND(self.gotTheJob, self.tenBananas)

  self.shopIsOpen = WidgetRequirement:new("interface", { SHOP }, true, false)

  self.onKaramja = ZoneRequirement:new(MUSA_POINT, false, "On Karamja")
  self.inTheBackRoom = ZoneRequirement:new(WYDIN_BACK, false, "In the back of Wydin's store")
  self.upstairsAtTheInn = ZoneRequirement:new(INN_UPSTAIRS, false, "Upstairs in the Blue Moon Inn")
end

function PiratesTreasure:setupSteps()
  self.talkToFrank = NpcStep:new(self, "Talk to Redbeard Frank on the docks by the Rusty Anchor.", id.NPC.REDBEARD_FRANK, FRANK)
    :addDialogStep("I'm in search of treasure", "Accept Quest")
  self.sailToKaramja = NpcStep:new(self, "Pay a sailor on the Port Sarim docks 30 coins to sail to Karamja.", SAILORS, BOAT, self.coins)
    :addDialogStep("Can I journey on this ship?")
  self.buyTheRum = NpcStep:new(self, "Buy one Karamjan rum from Zembo in the bar, 30 coins.", ZEMBOS, ZEMBO, self.coins)
  self.pickTheRum = ShopStep:new(self, "Buy the Karamjan rum, between the beer and the wine.", id.Obj.KARAMJA_RUM, ZEMBO, self.coins)
  self.buyTheRum:addSubSteps(self.pickTheRum)

  self.talkToLuthas = NpcStep:new(self, "Ask Luthas for a job in the house by the pier.", id.NPC.LUTHAS, LUTHAS)
    :addDialogStep("Could you offer me employment on your plantation?")
  self.pickBananas = LocStep:new(self, "Pick 10 bananas from the trees west of the bar.", TREES, BANANA_TREES, self.tenBananas)
  self.fillTheCrate = LocStep:new(
    self,
    "Use the rum on the crate east of Luthas' house, and right-click Fill to pack the bananas in.",
    id.Loc.BANANACRATE,
    EXPORT_CRATE,
    self.rum:copy():hideConditioned(Logic.NOT(self.rum)),
    self.tenBananas:copy():hideConditioned(Logic.NOT(self.tenBananas))
  )
  self.shipTheCrate = NpcStep:new(self, "Tell Luthas the crate is full so he ships it and pays you.", id.NPC.LUTHAS, LUTHAS)
  self.sailBack =
    NpcStep:new(self, "Talk to the customs officer on the pier to sail back to Port Sarim.", id.NPC.CUSTOMS_OFFICER, CUSTOMS, self.coins)
      :addDialogStep("Can I journey on this ship?", "Search away, I have nothing to hide")

  self.takeTheApron = LocStep:new(
    self,
    "Take the white apron off the wall of Gerrant's Fishy Business, north of Wydin's.",
    id.Loc.FAI_PORTSARIM_PIRATETREASURE_HANGING_APRON,
    APRON
  )
  self.wearTheApron = DetailedStep:new(self, "Wear the white apron.", nil, self.apron)
  self.askWydinForAJob =
    LocStep:new(self, "Try the door at the back of Wydin's store and take the job.", WYDIN_DOORS, WYDIN_DOOR, self.wearingApron)
      :addDialogStep("Can I get a job here?", "Well, can I get a job here?")
  self.searchTheCrate = LocStep:new(self, "Search the crate with the banana on it for the rum.", id.Loc.GROCERYCRATE, BACK_CRATE)
  self.giveFrankTheRum = NpcStep:new(self, "Take the rum to Redbeard Frank for the chest key.", id.NPC.REDBEARD_FRANK, FRANK, self.rum)
    :addDialogStep("Ok thanks, I'll go and get it")

  self.climbToTheChest = LocStep:new(self, "Climb the stairs in the Blue Moon Inn in Varrock.", id.Loc.FAI_VARROCK_STAIRS, INN_STAIRS)
    :addCoords(INN_STAIRS)
  self.openTheChest =
    LocStep:new(self, "Open the chest in the south-west room for the pirate message.", INN_CHESTS, INN_CHEST, self.chestKey)
  self.readTheMessage = DetailedStep:new(self, "Read the pirate message.", nil, self.message)
  self.digForTheTreasure = LocStep:new(
    self,
    "Dig on the X west of the Saradomin statue in Falador Park, using the pirate message. A gardener interrupts the "
      .. "first dig: kill him or walk away, then dig again.",
    id.Loc.PIRATETREASURE_X,
    DIG_SPOT,
    self.message
  )
  self.openTheCasket = DetailedStep:new(self, "Open the casket to finish the quest.", nil, self.casket)
end

---@return ConditionalStep
function PiratesTreasure:theRumRun()
  local AND = Logic.AND
  local atWydins = ConditionalStep:new(self, self.takeTheApron)
    :addStep(self.inTheBackRoom, self.searchTheCrate)
    :addStep(self.wearingApron, self.askWydinForAJob)
    :addStep(self.apron, self.wearTheApron)

  return ConditionalStep:new(self, self.sailToKaramja)
    :addStep(AND(self.rum, Logic.NOT(self.onKaramja)), self.giveFrankTheRum)
    :addStep(AND(self.onKaramja, self.bananasPicked, Logic.OR(self.rum, self.tenBananas)), self.fillTheCrate)
    :addStep(AND(self.onKaramja, self.crateShipped), self.sailBack)
    :addStep(AND(self.onKaramja, self.bananasPicked), self.shipTheCrate)
    :addStep(AND(self.onKaramja, self.gotTheJob), self.pickBananas)
    :addStep(AND(self.onKaramja, self.rum), self.talkToLuthas)
    :addStep(self.onKaramja, ConditionalStep:new(self, self.buyTheRum):addStep(self.shopIsOpen, self.pickTheRum))
    :addStep(self.crateShipped, atWydins)
end

function PiratesTreasure:loadSteps()
  local theRumRun = self:theRumRun()
  local theChest = ConditionalStep:new(self, self.climbToTheChest)
    :addStep(self.message, self.readTheMessage)
    :addStep(self.upstairsAtTheInn, self.openTheChest)
  local theTreasure = ConditionalStep:new(self, self.digForTheTreasure):addStep(self.casket, self.openTheCasket)

  return {
    [0] = self.talkToFrank,
    [1] = theRumRun,
    [2] = theChest,
    [3] = theTreasure,
  }
end

function PiratesTreasure:getRequiredItems() return { self.coins, self.tenBananas, self.apron } end

function PiratesTreasure:getRewards()
  return {
    Rewards.questPoints(2),
    Rewards.item("Coins", 450, id.Obj.COINS),
    Rewards.item("Emerald", 1, id.Obj.EMERALD),
    Rewards.item("Gold ring", 1, id.Obj.GOLD_RING),
    Rewards.unlock("Work on the banana plantation, 30 coins a crate"),
  }
end

function PiratesTreasure:getSections()
  return {
    Section:new("Bartered Hope", {
      self.talkToFrank,
      self.sailToKaramja,
      self.buyTheRum,
    }),
    Section:new("Hide 'n' Smuggle", {
      self.talkToLuthas,
      self.pickBananas,
      self.fillTheCrate,
      self.shipTheCrate,
      self.sailBack,
    }),
    Section:new("Arr, Matey", {
      self.takeTheApron,
      self.wearTheApron,
      self.askWydinForAJob,
      self.searchTheCrate,
      self.giveFrankTheRum,
    }),
    Section:new("Treasure Park", {
      self.climbToTheChest,
      self.openTheChest,
      self.readTheMessage,
      self.digForTheTreasure,
      self.openTheCasket,
    }),
  }
end

return PiratesTreasure
