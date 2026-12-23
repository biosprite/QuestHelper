local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class BarCrawl: QuestHelper
local BarCrawl = QuestHelper:new("Bar Crawl", "BARCRAWL")

---@return nil
function BarCrawl:setupZones() self.grandTreeF1 = Zone:new(wp(2431, 3473, 1), wp(2496, 3519, 1)) end

---@return nil
function BarCrawl:setupRequirements()
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 208):includeMoneyPouch()
  self.card = ItemRequirement:new("Barcrawl card", id.Obj.BARCRAWL_CARD, 1)
    :setTooltip("Keep the card until you finish the crawl. Losing it means starting the crawl again.")
  self.inGrandTreeF1 = ZoneRequirement:new(self.grandTreeF1)
  self.notTalkedToBlueMoon = VarRequirement:new("BARCRAWL_BLUEMOONINN", 0, "==")
  self.notTalkedToJollyBoar = VarRequirement:new("BARCRAWL_JOLLYBOARINN", 0, "==")
  self.notTalkedToRisingSun = VarRequirement:new("BARCRAWL_RISINGSUNINN", 0, "==")
  self.notTalkedToRustyAnchor = VarRequirement:new("BARCRAWL_RUSTYANCHORINN", 0, "==")
  self.notTalkedToZambo = VarRequirement:new("BARCRAWL_KARAMJASPIRITSBAR", 0, "==")
  self.notTalkedToDeadMansChest = VarRequirement:new("BARCRAWL_DEADMANSCHEST", 0, "==")
  self.notTalkedToFlyingHorseInn = VarRequirement:new("BARCRAWL_FLYINGHORSEINN", 0, "==")
  self.notTalkedToForestersArms = VarRequirement:new("BARCRAWL_FORESTERSARMS", 0, "==")
  self.notTalkedToBlurberry = VarRequirement:new("BARCRAWL_BLURBERRYSBAR", 0, "==")
  self.notTalkedToDragonInn = VarRequirement:new("BARCRAWL_DRAGONINN", 0, "==")
end

---@return nil
function BarCrawl:setupSteps()
  self.talkToGuardToGetCard = NpcStep:new(
    self,
    "Talk to a barbarian guard outside the Barbarian Agility Course at the Barbarian Outpost to learn about Alfred Grimhand's Barcrawl.",
    id.NPC.BARBGUARD1,
    wp(2544, 3566, 0)
  ):addDialogStep("I want to come through this gate.", "Looks can be deceiving, I am in fact a barbarian.")
  self.talkToBlueMoon = NpcStep:new(
    self,
    "Talk to the bartender in the Blue Moon Inn in Varrock.",
    id.NPC.BLUEMOON_BARTENDER,
    wp(3226, 3399, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 50):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhand's Barcrawl.")
  self.talkToJollyBoar = NpcStep:new(
    self,
    "Talk to the bartender in the Jolly Boar Inn north east of Varrock.",
    id.NPC.JOLLYBOAR_BARTENDER,
    wp(3279, 3488, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 10):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhands Barcrawl.")
  self.talkToRisingSun = NpcStep:new(
    self,
    "Talk to a bartender in the Rising Sun Inn in Falador.",
    { id.NPC.RISINGSUN_BARMAID2, id.NPC.RISINGSUN_BARMAID, id.NPC.RISINGSUN_BARMAID3 },
    wp(2956, 3370, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 70):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhand's barcrawl.")
  self.talkToRustyAnchor = NpcStep:new(
    self,
    "Talk to the bartender in the Rusty Anchor in Port Sarim.",
    { id.NPC.RUSTYANCHOR_BARTENDER, id.NPC.RUSTYANCHOR_BARMAN },
    wp(3045, 3257, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 8):includeMoneyPouch()
  ):addDialogStep("Talk about something else.", "I'm doing Alfred Grimhand's Barcrawl.")
  self.talkToZambo = NpcStep:new(
    self,
    "Talk to Zembo in the Karamja Spirits Bar on Musa Point.",
    { id.NPC.MM16_ZAMBO_SHOP, id.NPC.ZEMBO },
    wp(2927, 3144, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 7):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhand's barcrawl.")
  self.talkToDeadMansChest = NpcStep:new(
    self,
    "Talk to the bartender in the Dead Man's Chest in Brimhaven.",
    id.NPC.DEADMANS_BARTENDER,
    wp(2796, 3156, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 15):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhand's Barcrawl.")
  self.talkToFlyingHorseInn = NpcStep:new(
    self,
    "Talk to the bartender in the Flying Horse Inn in Ardougne.",
    id.NPC.FLYINGHORSE_BARTENDER,
    wp(2574, 3323, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 8):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhand's Barcrawl.")
  self.talkToForestersArms = NpcStep:new(
    self,
    "Talk to the bartender in the Forester's Arms in Seers' Village.",
    id.NPC.FORESTERS_BARTENDER,
    wp(2690, 3494, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 18):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhand's Barcrawl.")
  self.talkToBlurberry = NpcStep:new(
    self,
    "Talk to Blurberry in the Grand Tree.",
    id.NPC.BLURBERRY,
    wp(2482, 3491, 1),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 10):includeMoneyPouch()
  )
  self.talkToDragonInn = NpcStep:new(
    self,
    "Talk to the bartender in Dragon Inn in Yanille.",
    id.NPC.DRAGON_BARTENDER,
    wp(2556, 3079, 0),
    self.card,
    ItemRequirement:new("Coins", id.Obj.COINS, 12):includeMoneyPouch()
  ):addDialogStep("I'm doing Alfred Grimhand's Barcrawl.")
  self.goUpToBlurberry = LocStep:new(
    self,
    "Climb the ladder in the Grand Tree to reach Blurberry on the first floor.",
    id.Loc.GNOME_GRAND_TREE_LADDERBOTTOM,
    wp(2466, 3495, 0),
    self.card
  ):addCoords(wp(2466, 3495, 0))
  self.visitBlurberry = ConditionalStep:new(self, self.goUpToBlurberry):addStep(self.inGrandTreeF1, self.talkToBlurberry)
  self.talkToGuardAgain = NpcStep:new(
    self,
    "Return to the barbarian guard outside the Barbarian Outpost Agility Course with your completed card.",
    id.NPC.BARBGUARD1,
    wp(2544, 3566, 0),
    self.card
  )
  self.visitBars = ConditionalStep:new(self, self.talkToGuardAgain)
    :addStep(self.notTalkedToBlueMoon, self.talkToBlueMoon)
    :addStep(self.notTalkedToJollyBoar, self.talkToJollyBoar)
    :addStep(self.notTalkedToRisingSun, self.talkToRisingSun)
    :addStep(self.notTalkedToRustyAnchor, self.talkToRustyAnchor)
    :addStep(self.notTalkedToZambo, self.talkToZambo)
    :addStep(self.notTalkedToDeadMansChest, self.talkToDeadMansChest)
    :addStep(self.notTalkedToFlyingHorseInn, self.talkToFlyingHorseInn)
    :addStep(self.notTalkedToForestersArms, self.talkToForestersArms)
    :addStep(self.notTalkedToBlurberry, self.visitBlurberry)
    :addStep(self.notTalkedToDragonInn, self.talkToDragonInn)
end

---@return table<integer, Step>
function BarCrawl:loadSteps()
  return {
    [0] = self.talkToGuardToGetCard,
    [1] = self.visitBars,
  }
end

---@return Requirement[]
function BarCrawl:getRequiredItems() return { self.coins } end

---@return Requirement[]
function BarCrawl:getRecommendedItems()
  return {
    Requirement:new("Unlocked lodestones or teleportation runes"),
    Requirement:new("Games necklace for the Barbarian Outpost"),
    Requirement:new("Grand seed pod for the Grand Tree"),
    Requirement:new("Food to recover health lost from the drinks"),
    Requirement:new("Restore potions for lowered skills"),
  }
end

---@return Section[]
function BarCrawl:getSections()
  return {
    Section:new("Getting started", { self.talkToGuardToGetCard }),
    Section:new("Drinking", {
      self.talkToBlueMoon,
      self.talkToJollyBoar,
      self.talkToRisingSun,
      self.talkToRustyAnchor,
      self.talkToZambo,
      self.talkToDeadMansChest,
      self.talkToFlyingHorseInn,
      self.talkToForestersArms,
      self.goUpToBlurberry,
      self.talkToBlurberry,
      self.talkToDragonInn,
      self.talkToGuardAgain,
    }, { self.card, self.coins }),
  }
end

---@return Reward[]
function BarCrawl:getRewards() return { Reward:new("Access to the Barbarian Outpost Agility Course") } end

return BarCrawl
