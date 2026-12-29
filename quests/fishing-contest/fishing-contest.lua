local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local GARLIC = wp(2714, 3478, 0)
local PIPE = wp(2638, 3446, 0)

---@class FishingContest: QuestHelper
local FishingContest = QuestHelper:new("Fishing Contest", "FISHING_CONTEST")

---@return nil
function FishingContest:setupZones()
  self.worms = Zone:new(wp(2626, 3491, 0), wp(2634, 3500, 0))
  self.woodsEntrance = Zone:new(wp(2662, 3500, 0), wp(2662, 3500, 0))
  self.contest = Zone:new(wp(2631, 3434, 0), wp(2642, 3445, 0))
  self.pipe = Zone:new(wp(2638, 3446, 0), wp(2641, 3446, 0))
end

---@return nil
function FishingContest:setupRequirements()
  self.fishingRod = ItemRequirement:new("Fishing rod", id.Obj.FISHING_ROD, 1)
    :setHighlightInInventory(true)
    :setObtainableDuringQuest()
    :setTooltip("Buy a fishing rod from Grandpa Jack for 5 coins.")
  self.redVineWorm = ItemRequirement:new("Red vine worm", id.Obj.RED_VINE_WORM, 1)
    :setHighlightInInventory(true)
    :setObtainableDuringQuest()
    :setTooltip("Dig at the red vines in McGrubor's Woods with a spade.")
  self.garlic = ItemRequirement:new("Garlic", id.Obj.GARLIC, 1)
    :setHighlightInInventory(true)
    :setObtainableDuringQuest()
    :setTooltip("Pick up garlic from the table in Seers' Village.")
  self.rawGiantCarp = ItemRequirement:new("Raw giant carp", id.Obj.RAW_GIANT_CARP, 1):setHighlightInInventory(true)
  self.fishingCompetitionPass = ItemRequirement:new("Fishing pass", id.Obj.FISHING_COMPETITION_PASS, 1):setHighlightInInventory(true)
  self.coins5 = ItemRequirement:new("Coins", id.Obj.COINS, 5)
    :includeMoneyPouch()
    :setHighlightInInventory(true)
    :setTooltip("10 coins if buying a fishing rod from Grandpa Jack. Coins in your money pouch count.")
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE, 1)
    :includeToolBelt("TOOLBELT_SPADE")
    :setHighlightInInventory(true)
    :setTooltip("A spade in your backpack or on your tool belt.")
  self.hemensterFishingTrophy = ItemRequirement:new("Fishing trophy", id.Obj.HEMENSTER_FISHING_TROPHY, 1):setHighlightInInventory(true)
  self.foodForMcgruborSWoods = Requirement:new("Food for McGrubor's Woods")
  self.itemReqs = { self.coins5, self.redVineWorm, self.garlic, self.spade, self.fishingRod }
  self.itemRecs = { self.foodForMcgruborSWoods }
end

---@return nil
function FishingContest:setupSteps()
  self.catchCarp = NpcStep:new(
    self,
    "Catch the winning fish at the fishing spot beside the pipe.",
    id.NPC.FISHING_CONTEST_SINISTERFISHSPOT,
    wp(2637, 3444, 0),
    self.fishingRod,
    self.redVineWorm
  )
  self.enterCompetition = NpcStep:new(self, "Speak to Bonzo to enter the competition.", id.NPC.BONZO, wp(2641, 3437, 0), self.coins5)
    :addDialogStep("I'll enter the competition please.")
  self.enterWoods = LocStep:new(
    self,
    "Enter McGrubor's Woods through the loose railing on the north side. Watch out for guard dogs.",
    id.Loc.MCGRUBORLOOSERAILING,
    wp(2662, 3500, 0)
  )
  self.getFishingRod = NpcStep
    :new(self, "Buy a fishing rod from Grandpa Jack for 5 coins.", id.NPC.GRANDPA_JACK, wp(2650, 3453, 0), self.coins5)
    :addDialogStep("Can I buy one of your fishing rods?", "Very fair, I'll buy that rod!")
  self.getGarlic = DetailedStep:new(self, "Pick up garlic from the table in Seers' Village.", GARLIC):addTileMarkers(GARLIC)
  self.goToHemenster = LocStep:new(
    self,
    "Enter Hemenster with your fishing pass.",
    { id.Loc.FISHINGGATECLOSEDR, id.Loc.FISHINGGATECLOSEDL },
    wp(2643, 3441, 0),
    self.fishingCompetitionPass
  )
  self.goToRedVine = LocStep:new(self, "Check the red vines to dig up a red vine worm. Your tool-belt spade works here.", {
    id.Loc.RED_WORM_JUNCTION,
    id.Loc.RED_WORM_CORNER,
    id.Loc.RED_WORM_DIAG1,
    id.Loc.RED_WORM_DIAG3,
    id.Loc.RED_WORM_END_DIAG,
    id.Loc.RED_WORM_VINE,
    id.Loc.RED_WORM_DIAGFILLER,
    id.Loc.RED_WORM_END,
  }, wp(2628, 3495, 0), self.spade):allowMultipleHighlights(true)
  self.returnTrophy = NpcStep:new(
    self,
    "Return the fishing trophy to Vestri at the tunnel entrance north-west of Catherby.",
    id.NPC.TUNNEL_DWARF1,
    wp(2809, 3458, 0),
    self.hemensterFishingTrophy
  )
  self.showFish = NpcStep:new(self, "Show the giant carp to Bonzo.", id.NPC.BONZO, wp(2641, 3437, 0), self.rawGiantCarp)
    :addDialogStep("I have this big fish. Is it enough to win?")
  self.talkToVestri = NpcStep
    :new(self, "Talk to Vestri at the tunnel entrance north-west of Catherby.", id.NPC.TUNNEL_DWARF1, wp(2807, 3461, 0))
    :addDialogStep(
      "I was wondering what was down that tunnel?",
      "Why not?",
      "If you were my friend I wouldn't mind it.",
      "Well, let's be friends!",
      "And how am I meant to do that?",
      "Accept Quest"
    )
  self.useGarlic = LocStep
    :new(self, "Use garlic on the eastern wall pipe. Stand immediately south of it.", id.Loc.GARLICPIPE, PIPE, self.garlic)
    :addCoords({ PIPE })
    :addIcon(id.Obj.GARLIC)
  self.gatherWorms =
    ConditionalStep:new(self, self.enterWoods)
      :addStep(Logic.OR(ZoneRequirement:new(self.worms), Logic.ONCEAND(ZoneRequirement:new(self.woodsEntrance))), self.goToRedVine)
  self.prepareCompetition = ConditionalStep:new(self, self.goToHemenster)
    :addStep(Logic.AND(Logic.NOT(VarRequirement:new("FISHINGCOMPO_STRANGER", 1)), Logic.NOT(self.garlic)), self.getGarlic)
    :addStep(Logic.NOT(self.redVineWorm), self.gatherWorms)
    :addStep(Logic.NOT(self.fishingRod), self.getFishingRod)
    :addStep(
      Logic.AND(Logic.OR(ZoneRequirement:new(self.contest), ZoneRequirement:new(self.pipe)), self.fishingRod, self.redVineWorm),
      self.enterCompetition
    )
  self.winCompetition = ConditionalStep:new(self, self.catchCarp):addStep(self.rawGiantCarp, self.showFish)
end

---@return table<integer, Step>
function FishingContest:loadSteps()
  return {
    [0] = self.talkToVestri,
    [1] = self.prepareCompetition,
    [2] = self.useGarlic,
    [3] = self.winCompetition,
    [4] = self.returnTrophy,
  }
end

---@return Requirement[]
function FishingContest:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function FishingContest:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function FishingContest:getSkillRequirements() return { SkillRequirement:new(SkillType.FISHING, 10, false, "10 Fishing") } end

---@return Section[]
function FishingContest:getSections()
  return {
    Section:new("Enter the competition", {
      self.talkToVestri,
      self.getGarlic,
      self.enterWoods,
      self.goToRedVine,
      self.getFishingRod,
      self.goToHemenster,
      self.enterCompetition,
    }, { self.coins5, self.redVineWorm, self.garlic, self.spade, self.fishingRod }, {}),
    Section:new(
      "Win the trophy",
      { self.useGarlic, self.catchCarp, self.showFish, self.returnTrophy },
      { self.fishingRod, self.redVineWorm, self.garlic },
      {}
    ),
  }
end

---@return Reward[]
function FishingContest:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.FISHING, 2437),
    Reward:new("Access to the passage under White Wolf Mountain"),
  }
end

return FishingContest
