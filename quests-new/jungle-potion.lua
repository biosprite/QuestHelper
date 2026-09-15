local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class JunglePotion: QuestHelper
local JunglePotion = QuestHelper:new("Jungle Potion", "JUNGLE_POTION")

---@return nil
function JunglePotion:setupZones() self.undergroundZone = Zone:new(wp(2816, 9472, 0), wp(2879, 9535, 0)) end

---@return nil
function JunglePotion:setupRequirements()
  self.snakeWeed = ItemRequirement:new("Snake Weed", id.Obj.SNAKE_WEED, 1)
  self.grimySnakeWeed = ItemRequirement:new("Grimy Snake Weed", id.Obj.UNIDENTIFIED_SNAKE_WEED, 1)
  self.ardrigal = ItemRequirement:new("Ardrigal", id.Obj.ARDRIGAL, 1)
  self.grimyArdrigal = ItemRequirement:new("Grimy Ardrigal", id.Obj.UNIDENTIFIED_ARDRIGAL, 1)
  self.sitoFoil = ItemRequirement:new("Sito Foil", id.Obj.SITO_FOIL, 1)
  self.grimySitoFoil = ItemRequirement:new("Grimy Sito Foil", id.Obj.UNIDENTIFIED_SITO_FOIL, 1)
  self.volenciaMoss = ItemRequirement:new("Volencia Moss", id.Obj.VOLENCIA_MOSS, 1)
  self.grimyVolenciaMoss = ItemRequirement:new("Grimy Volencia Moss", id.Obj.UNIDENTIFIED_VOLENCIA_MOSS, 1)
  self.roguesPurse = ItemRequirement:new("Rogues Purse", id.Obj.ROGUES_PURSE, 1)
  self.grimyRoguesPurse = ItemRequirement:new("Grimy Rogues Purse", id.Obj.UNIDENTIFIED_ROGUES_PURSE, 1)
  self.food = Requirement:new("Food")
  self.antipoison = ItemRequirement:new(
    "Antipoison",
    { id.Obj._4DOSEANTIPOISON, id.Obj._3DOSEANTIPOISON, id.Obj._2DOSEANTIPOISON, id.Obj._1DOSEANTIPOISON },
    1
  )
  self.teleportToKaramjaGloryHouseTeleport =
    ItemRequirement:new("Teleport to Karamja (Glory/house teleport)", id.Obj.NZONE_TELETAB_BRIMHAVEN, 1)
  self.itemReqs = {}
  self.itemRecs = { self.food, self.antipoison, self.teleportToKaramjaGloryHouseTeleport }
end

---@return nil
function JunglePotion:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Trufitus in Tai Bwo Wannai on Karamja.", id.NPC.TRUFITUS, wp(2809, 3085, 0)):addDialogStep(
    "It's a nice village, but where is everyone?",
    "Me? How can I help?",
    "It sounds like just the challenge for me.",
    "Yes."
  )
  self.getSnakeWeed = LocStep
    :new(
      self,
      "Search a marshy jungle vine south of Tai Bwo Wannai for some snake weed. If you want to do Zogre Flesh Eaters or Legends' Quest grab one for each as you will need them later.",
      id.Loc.SNAKE_VINE_FULL,
      wp(2759, 3039, 0)
    )
    :addCoords({ wp(2759, 3039, 0) })
  self.cleanAndReturnSnakeWeedPart1 =
    NpcStep:new(self, "Clean and return the Snake Weed to Trufitus.", id.NPC.TRUFITUS, wp(2809, 3085, 0), self.snakeWeed)
      :addDialogStep("Of course!")
  self.cleanAndReturnSnakeWeedPart2 =
    DetailedStep:new(self, "Clean and return the Snake Weed to Trufitus.", nil, self.grimySnakeWeed:copy():setHighlightInInventory(true))
  self.cleanAndReturnSnakeWeed = ConditionalStep:new(self, self.cleanAndReturnSnakeWeedPart2)
    :addStep(self.snakeWeed, self.cleanAndReturnSnakeWeedPart1)
  self.getArdrigal = LocStep
    :new(
      self,
      "Search the palm trees north east of Tai Bwo Wannai for an Ardrigal herb. If you want to do Legends' Quest grab one extra as you will need it later.",
      id.Loc.ARDRIGAL_PALM_FULL,
      wp(2870, 3115, 0)
    )
    :addCoords({ wp(2870, 3115, 0) })
  self.cleanAndReturnArdrigalPart1 =
    NpcStep:new(self, "Clean and return the Ardrigal to Trufitus.", id.NPC.TRUFITUS, wp(2809, 3085, 0), self.ardrigal)
      :addDialogStep("Of course!")
  self.cleanAndReturnArdrigalPart2 =
    DetailedStep:new(self, "Clean and return the Ardrigal to Trufitus.", nil, self.grimyArdrigal:copy():setHighlightInInventory(true))
  self.cleanAndReturnArdrigal = ConditionalStep:new(self, self.cleanAndReturnArdrigalPart2)
    :addStep(self.ardrigal, self.cleanAndReturnArdrigalPart1)
  self.getSitoFoil =
    LocStep
      :new(self, "Search the scorched earth in the south of Tai Bwo Wannai for a Sito Foil herb.", id.Loc.SITO_SOIL_FULL, wp(2791, 3047, 0))
      :addCoords({ wp(2791, 3047, 0) })
  self.cleanAndReturnSitoFoilPart1 =
    NpcStep:new(self, "Clean and return the Sito Foil to Trufitus.", id.NPC.TRUFITUS, wp(2809, 3085, 0), self.sitoFoil)
      :addDialogStep("Of course!")
  self.cleanAndReturnSitoFoilPart2 =
    DetailedStep:new(self, "Clean and return the Sito Foil to Trufitus.", nil, self.grimySitoFoil:copy():setHighlightInInventory(true))
  self.cleanAndReturnSitoFoil = ConditionalStep:new(self, self.cleanAndReturnSitoFoilPart2)
    :addStep(self.sitoFoil, self.cleanAndReturnSitoFoilPart1)
  self.getVolenciaMoss = LocStep
    :new(
      self,
      "Search the rock for a Volencia Moss herb at the mine south east of Tai Bwo Wannai. If you plan on doing Fairy Tale I then take an extra.",
      id.Loc.VOLENCIA_MOSS_ROCK_FULL,
      wp(2851, 3036, 0)
    )
    :addCoords({ wp(2851, 3036, 0) })
  self.cleanAndReturnVolenciaMossPart1 =
    NpcStep:new(self, "Clean and return the Volencia Moss to Trufitus.", id.NPC.TRUFITUS, wp(2809, 3085, 0), self.volenciaMoss)
      :addDialogStep("Of course!")
  self.cleanAndReturnVolenciaMossPart2 = DetailedStep:new(
    self,
    "Clean and return the Volencia Moss to Trufitus.",
    nil,
    self.grimyVolenciaMoss:copy():setHighlightInInventory(true)
  )
  self.cleanAndReturnVolenciaMoss = ConditionalStep:new(self, self.cleanAndReturnVolenciaMossPart2)
    :addStep(self.volenciaMoss, self.cleanAndReturnVolenciaMossPart1)
  self.getRoguePurseHerb = LocStep:new(
    self,
    "Get the Rogues Purse from the fungus covered wall in the underground dungeon. If you are planning on doing Zogre Flesh Eaters then take an extra.",
    id.Loc.DI2_ROGUES_CAVE_WALL_PURSE_FULL,
    nil
  )
  self.enterCave = LocStep
    :new(self, "Enter the cave to the north by clicking on the rocks.", id.Loc.POTHOLE_CAVE_ENTRANCE, wp(2824, 3118, 0))
    :addCoords({ wp(2824, 3118, 0) })
    :addDialogStep("Yes, I'll enter the cave.")
  self.getRoguesPurse = ConditionalStep:new(self, self.enterCave):addStep(ZoneRequirement:new(self.undergroundZone), self.getRoguePurseHerb)
  self.cleanAndReturnRoguesPursePart1 =
    NpcStep:new(self, "Clean and return the Rogues Purse to Trufitus.", id.NPC.TRUFITUS, wp(2809, 3085, 0), self.roguesPurse)
      :addDialogStep("Of course!")
  self.cleanAndReturnRoguesPursePart2 = LocStep:new(self, "Climb out of the cave.", id.Loc.JP_CAVEROCKSOUT, wp(2827, 9522, 0))
    :addCoords({ wp(2827, 9522, 0) })
  self.cleanAndReturnRoguesPursePart3 = DetailedStep:new(
    self,
    "Clean and return the Rogues Purse to Trufitus.",
    nil,
    self.grimyRoguesPurse:copy():setHighlightInInventory(true)
  )
  self.cleanAndReturnRoguesPurse = ConditionalStep:new(self, self.cleanAndReturnRoguesPursePart3)
    :addStep(self.roguesPurse, self.cleanAndReturnRoguesPursePart1)
    :addStep(ZoneRequirement:new(self.undergroundZone), self.cleanAndReturnRoguesPursePart2)
  self.finishQuest = NpcStep:new(self, "Talk to Trufitus to finish the quest.", id.NPC.TRUFITUS, wp(2809, 3085, 0))
end

---@return table<integer, Step>
function JunglePotion:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.getSnakeWeed,
    [2] = self.cleanAndReturnSnakeWeed,
    [3] = self.getArdrigal,
    [4] = self.cleanAndReturnArdrigal,
    [5] = self.getSitoFoil,
    [6] = self.cleanAndReturnSitoFoil,
    [7] = self.getVolenciaMoss,
    [8] = self.cleanAndReturnVolenciaMoss,
    [9] = self.getRoguesPurse,
    [10] = self.cleanAndReturnRoguesPurse,
    [11] = self.finishQuest,
  }
end

---@return Requirement[]
function JunglePotion:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function JunglePotion:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function JunglePotion:getSkillRequirements() return { SkillRequirement:new(SkillType.HERBLORE, 3, false) } end

---@return Section[]
function JunglePotion:getSections()
  return {
    Section:new("Starting off", { self.startQuest }, {}, {}),
    Section:new("Snake Weed", { self.getSnakeWeed, self.cleanAndReturnSnakeWeedPart2, self.cleanAndReturnSnakeWeedPart1 }, {}, {}),
    Section:new("Ardrigal", { self.getArdrigal, self.cleanAndReturnArdrigalPart2, self.cleanAndReturnArdrigalPart1 }, {}, {}),
    Section:new("Sito Foil", { self.getSitoFoil, self.cleanAndReturnSitoFoilPart2, self.cleanAndReturnSitoFoilPart1 }, {}, {}),
    Section:new(
      "Volencia Moss",
      { self.getVolenciaMoss, self.cleanAndReturnVolenciaMossPart2, self.cleanAndReturnVolenciaMossPart1 },
      {},
      {}
    ),
    Section:new("Rogues Purse", {
      self.enterCave,
      self.getRoguePurseHerb,
      self.cleanAndReturnRoguesPursePart3,
      self.cleanAndReturnRoguesPursePart1,
      self.cleanAndReturnRoguesPursePart2,
      self.finishQuest,
    }, {}, {}),
  }
end

---@return Reward[]
function JunglePotion:getRewards() return { Reward.questPoints(1), Reward.experience(SkillType.HERBLORE, 775) } end

return JunglePotion
