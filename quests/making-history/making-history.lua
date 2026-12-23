local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class MakingHistory: QuestHelper
local MakingHistory = QuestHelper:new("Making History", "MAKING_HISTORY")

---@return nil
function MakingHistory:setupZones() self.castle = Zone:new(wp(2570, 3283, 1), wp(2590, 3310, 1)) end

---@return nil
function MakingHistory:setupRequirements()
  self.scrollHandedIn = VarRequirement:new("MAKINGHISTORY_GHOST_PROG", 6, "==")
  self.journalHandedIn = VarRequirement:new("MAKINGHISTORY_TRADER_PROG", 4, "==")
  self.scroll = ItemRequirement:new("Scroll", id.Obj.MAKINGHISTORY_SCROLL1, 1):setConditionToHide(self.scrollHandedIn)
  self.journal = ItemRequirement:new("Journal", id.Obj.MAKINGHISTORY_JOURNAL, 1):setConditionToHide(self.journalHandedIn)
  self.makinghistoryJournal = ItemRequirement:new("Makinghistory Journal", id.Obj.MAKINGHISTORY_JOURNAL, 1)
  self.sapphireAmulet = ItemRequirement:new("Sapphire amulet", id.Obj.STRUNG_SAPPHIRE_AMULET, 1)
  self.ghostspeakAmulet = ItemRequirement:new("Ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK, 1):includeWorn()
  self.ghostspeakAmuletEquipped = self.ghostspeakAmulet:copy():equipped()
  self.enchantedKey = ItemRequirement:new("Enchanted key", id.Obj.MAKINGHISTORY_KEY, 1)
  self.chest = ItemRequirement:new("Chest", id.Obj.MAKINGHISTORY_CHEST, 1)
  self.makinghistoryChest = ItemRequirement:new("Makinghistory Chest", id.Obj.MAKINGHISTORY_CHEST, 1)
  self.letter = ItemRequirement:new("Letter", id.Obj.MAKINGHISTORY_LETTER2, 1)
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE, 1)
    :setTooltip("Bring a spade in your backpack; the toolbelt spade cannot be used here.")
  self.breakfastChoice = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { "Breakfast." },
    true,
    false
  )
  self.teleportsToArdougne3Trips = Requirement:new("Teleports to Ardougne (3 trips)")
  self.ectophialOrTravelToPortPhasmatys = ItemRequirement:new("Ectophial or travel to Port Phasmatys", id.Obj.ECTOPHIAL, 1)
  self.ringOfDuellingForCastleWars = Requirement:new("Ring of duelling for Castle Wars")
  self.travelToRellekka = Requirement:new("Travel to Rellekka")
  self.runEnergyRestoration = Requirement:new("Run energy restoration")
  self.ectoTokens = Logic.OR(
    "Entry to Port Phasmatys",
    ItemRequirement:new("Ecto-tokens", id.Obj.ECTOTOKEN, 2),
    QuestRequirement:new("GHOSTS_AHOY", "Ghosts Ahoy"),
    ItemRequirement:new("Charter fare", id.Obj.COINS, 4100):includeMoneyPouch()
  )
  self.itemReqs = { self.spade, self.sapphireAmulet, self.ghostspeakAmulet }
  self.itemRecs = {
    self.teleportsToArdougne3Trips,
    self.ectophialOrTravelToPortPhasmatys,
    self.ringOfDuellingForCastleWars,
    self.travelToRellekka,
    self.runEnergyRestoration,
  }
end

---@return nil
function MakingHistory:setupSteps()
  self.talkToJorral = NpcStep:new(
    self,
    "Talk to Jorral at the outpost south of the Tree Gnome Stronghold. You can teleport there with a Traveller's necklace.",
    id.NPC.MAKINGHISTORY_JORRAL,
    wp(2436, 3346, 0)
  ):addDialogStep("The Outpost", "Tell me more.", "Ok, I'll make a stand for history!")
  self.continueTalkingToJorral =
    NpcStep:new(self, "Return to Jorral north of West Ardougne.", id.NPC.MAKINGHISTORY_JORRAL, wp(2436, 3346, 0))
  self.returnToJorral = NpcStep:new(
    self,
    "Return to Jorral north of West Ardougne and report what you found.",
    id.NPC.MAKINGHISTORY_JORRAL,
    wp(2436, 3346, 0),
    self.scroll,
    self.journal
  )
  self.returnToDroalak = NpcStep:new(
    self,
    "Return to Droalak outside the general store.",
    { id.NPC.MAKINGHISTORY_DROALAK_MULTI, id.NPC.MAKINGHISTORY_DROALAK },
    wp(3659, 3468, 0),
    self.ghostspeakAmuletEquipped
  )
  self.talkToMelina = NpcStep:new(
    self,
    "Give Melina a sapphire amulet in the house north east of the general store.",
    { id.NPC.MAKINGHISTORY_MELINA_MULTI, id.NPC.MAKINGHISTORY_MELINA },
    wp(3674, 3479, 0),
    self.sapphireAmulet,
    self.ghostspeakAmuletEquipped
  )
  self.talkToDroalak = NpcStep:new(
    self,
    "Enter Port Phasmatys and talk to Droalak outside the general store.",
    { id.NPC.MAKINGHISTORY_DROALAK_MULTI, id.NPC.MAKINGHISTORY_DROALAK },
    wp(3659, 3468, 0),
    self.ghostspeakAmuletEquipped
  )
  self.ghostSteps = ConditionalStep:new(self, self.talkToDroalak)
    :addStep(
      Logic.OR(VarRequirement:new("MAKINGHISTORY_GHOST_PROG", 3, "=="), VarRequirement:new("MAKINGHISTORY_GHOST_PROG", 4, "==")),
      self.returnToDroalak
    )
    :addStep(
      Logic.OR(VarRequirement:new("MAKINGHISTORY_GHOST_PROG", 1, "=="), VarRequirement:new("MAKINGHISTORY_GHOST_PROG", 2, "==")),
      self.talkToMelina
    )
  self.talkToDron = NpcStep:new(self, "Talk to Dron in north Rellekka.", id.NPC.MAKINGHISTORY_DRON, wp(2661, 3698, 0))
    :addDialogStep(
      "I'm after important answers.",
      "Why, you're the famous warrior Dron!",
      "An iron mace.",
      "Breakfast.",
      "Bunnies.",
      "Red.",
      "36",
      "8",
      "Fifth and Fourth",
      "Northeast side of town",
      "Blanin.",
      "Fluffy.",
      "12, but what does that have to do with anything?"
    )
    :addDialogStepWithExclusion("Lunch.", self.breakfastChoice)
  self.talkToBlanin = NpcStep:new(self, "Talk to Blanin in south east Rellekka.", id.NPC.MAKINGHISTORY_BLANIN, wp(2673, 3670, 0))
  self.dronSteps = ConditionalStep:new(self, self.talkToBlanin):addStep(
    Logic.OR(VarRequirement:new("MAKINGHISTORY_WARR_PROG", 1, "=="), VarRequirement:new("MAKINGHISTORY_WARR_PROG", 2, "==")),
    self.talkToDron
  )
  self.openChest = DetailedStep:new(
    self,
    "Use the enchanted key on the chest.",
    nil,
    self.enchantedKey:copy():setHighlightInInventory(true),
    self.chest:copy():setHighlightInInventory(true)
  )
  self.dig = DetailedStep
    :new(self, "Dig at the marked spot north of Castle Wars.", wp(2442, 3140, 0), self.spade:copy():setHighlightInInventory(true))
    :addTileMarkers(wp(2442, 3140, 0))
  self.talkToSilverMerchant =
    NpcStep:new(self, "Talk to the Silver Merchant in the East Ardougne Market.", id.NPC.SILVER_MERCHANT, wp(2659, 3316, 0))
      :addDialogStep("Ask about the outpost.")
  self.keySteps = ConditionalStep:new(self, self.talkToSilverMerchant)
    :addStep(self.makinghistoryChest, self.openChest)
    :addStep(VarRequirement:new("MAKINGHISTORY_TRADER_PROG", 1, ">="), self.dig)
  self.getItems = ConditionalStep:new(self, self.keySteps)
    :addStep(
      Logic.AND(self.journalHandedIn, self.scrollHandedIn, VarRequirement:new("MAKINGHISTORY_WARR_PROG", 3, ">=")),
      self.continueTalkingToJorral
    )
    :addStep(
      Logic.AND(
        Logic.OR(self.journalHandedIn, self.makinghistoryJournal),
        VarRequirement:new("MAKINGHISTORY_WARR_PROG", 3, ">="),
        Logic.OR(self.scrollHandedIn, VarRequirement:new("MAKINGHISTORY_GHOST_PROG", 5, "=="))
      ),
      self.returnToJorral
    )
    :addStep(
      Logic.AND(Logic.OR(self.journalHandedIn, self.makinghistoryJournal), VarRequirement:new("MAKINGHISTORY_WARR_PROG", 3, ">=")),
      self.ghostSteps
    )
    :addStep(Logic.OR(self.journalHandedIn, self.makinghistoryJournal), self.dronSteps)
  self.talkToLathas =
    NpcStep
      :new(self, "Talk to King Lathas in East Ardougne castle.", { id.NPC.KINGLATHAS, id.NPC.KINGLATHAS_APPEARANCE }, wp(2576, 3296, 1))
      :addDialogStep("Jorral and the outpost")
  self.goUpToLathas = LocStep:new(
    self,
    "Climb the stairs in East Ardougne castle to reach King Lathas.",
    id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_BOTTOM,
    wp(2571, 3285, 0)
  ):addCoords({ wp(2571, 3285, 0) })
  self.goTalkToLathas = ConditionalStep:new(self, self.goUpToLathas):addStep(ZoneRequirement:new(self.castle), self.talkToLathas)
  self.finishQuest = NpcStep:new(
    self,
    "Return to Jorral north of West Ardougne with the letter to finish the quest.",
    id.NPC.MAKINGHISTORY_JORRAL,
    wp(2436, 3346, 0),
    self.letter
  )
  self.returnToJorral:addSubSteps(self.continueTalkingToJorral)
  self.talkToLathas:addSubSteps(self.goUpToLathas)
end

---@return table<integer, Step>
function MakingHistory:loadSteps()
  return {
    [0] = self.talkToJorral,
    [1] = self.getItems,
    [2] = self.goTalkToLathas,
    [3] = self.finishQuest,
  }
end

---@return Requirement[]
function MakingHistory:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function MakingHistory:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function MakingHistory:getSkillRequirements() return {} end

---@return Section[]
function MakingHistory:getSections()
  return {
    Section:new("Starting off", { self.talkToJorral }, {}, {}),
    Section:new("Find the book", { self.talkToSilverMerchant, self.dig, self.openChest, self.continueTalkingToJorral }, { self.spade }, {}),
    Section:new("Fremennik tale", { self.talkToBlanin, self.talkToDron }, {}, {}),
    Section:new(
      "Find the scroll",
      { self.talkToDroalak, self.talkToMelina, self.returnToDroalak },
      { self.sapphireAmulet, self.ghostspeakAmulet, self.ectoTokens },
      {}
    ),
    Section:new("Finishing off", { self.returnToJorral, self.talkToLathas, self.finishQuest, self.goUpToLathas }, {}, {}),
  }
end

---@return Reward[]
function MakingHistory:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.CRAFTING, 1000),
    Reward:experience(SkillType.PRAYER, 1000),
    Reward:item("Coins", 750, id.Obj.COINS),
    Reward:item("An Enchanted Key", 1, id.Obj.MAKINGHISTORY_KEY),
  }
end

return MakingHistory
