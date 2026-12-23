local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local PROFESSOR_OUTSIDE = wp(2442, 3186, 0)
local PROFESSOR_UPSTAIRS = wp(2440, 3159, 1)
local DUNGEON_ENTRANCE = wp(2458, 3186, 0)
local DUNGEON_EXIT = wp(2355, 9395, 0)
local OBSERVATORY_STAIRS_BELOW = wp(2335, 9351, 0)
local OBSERVATORY_STAIRS_UP = wp(2444, 3159, 0)
local STOVE = wp(2326, 9389, 0)
local GUARD = wp(2327, 9394, 0)
local GUARD_TRAP = wp(2327, 9399, 0)
local TELESCOPE = wp(2440, 3159, 1)
local CHESTS = {
  wp(2333, 9405, 0),
  wp(2312, 9400, 0),
  wp(2348, 9383, 0),
  wp(2356, 9380, 0),
  wp(2310, 9374, 0),
  wp(2335, 9374, 0),
  wp(2364, 9355, 0),
  wp(2360, 9366, 0),
  wp(2351, 9361, 0),
  wp(2326, 9360, 0),
}

local TO_THE_OBSERVATORY = {
  wp(2356, 9390, 0),
  wp(2364, 9395, 0),
  wp(2362, 9403, 0),
  wp(2340, 9403, 0),
  wp(2336, 9395, 0),
  wp(2330, 9397, 0),
  wp(2327, 9403, 0),
  wp(2322, 9402, 0),
  wp(2321, 9387, 0),
  wp(2325, 9385, 0),
  wp(2332, 9384, 0),
  wp(2334, 9381, 0),
  wp(2331, 9377, 0),
  wp(2323, 9377, 0),
  wp(2317, 9383, 0),
  wp(2315, 9391, 0),
  wp(2307, 9386, 0),
  wp(2306, 9378, 0),
  wp(2307, 9366, 0),
  wp(2313, 9361, 0),
  wp(2319, 9361, 0),
  wp(2323, 9364, 0),
  wp(2327, 9365, 0),
  wp(2332, 9360, 0),
  wp(2335, 9356, 0),
  wp(2333, 9353, 0),
  wp(2333, 9350, 0),
  wp(2335, 9350, 0),
}

local DUNGEON = Zone:new(wp(2295, 9340, 0), wp(2370, 9410, 0))
local OBSERVATORY = Zone:new(wp(2433, 3154, 0), wp(2448, 3169, 0))
local OBSERVATORY_UPPER = Zone:new(wp(2433, 3154, 1), wp(2448, 3169, 1))

local SIGNS = {
  "Aquarius",
  "Capricorn",
  "Sagittarius",
  "Scorpio",
  "Libra",
  "Virgo",
  "Leo",
  "Cancer",
  "Gemini",
  "Taurus",
  "Aries",
  "Pisces",
}

local PROFESSOR = id.NPC.OBSERVATORY_PROFESSOR
local GOBLIN_GUARD = id.NPC.QIP_OBS_GOBLIN_GUARD
local CHEST_LOCS = {
  id.Loc.QIP_OBS_KEEP_CHEST_CLOSED,
  id.Loc.QIP_OBS_KEEP_CHEST_OPEN,
  id.Loc.QIP_OBS_DUNGEON_CHEST_CLOSED,
  id.Loc.QIP_OBS_DUNGEON_CHEST_OPEN,
  id.Loc.QIP_OBS_DUNGEON_CHEST_CLOSED2,
  id.Loc.QIP_OBS_DUNGEON_CHEST_OPEN2,
  id.Loc.QIP_OBS_DUNGEON_CHEST_CLOSED3,
  id.Loc.QIP_OBS_DUNGEON_CHEST_OPEN3,
}

---@class ObservatoryQuest: QuestHelper
local ObservatoryQuest = QuestHelper:new("Observatory Quest", "OBSERVATORY")

function ObservatoryQuest:setupZones()
  self.inTheDungeon = ZoneRequirement:new(DUNGEON, false, "In the goblin dungeon")
  self.inTheTower = ZoneRequirement:new(OBSERVATORY, false, "In the observatory")
  self.upTheTower = ZoneRequirement:new(OBSERVATORY_UPPER, false, "Up the observatory")
end

function ObservatoryQuest:setupRequirements()
  self.planks = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 3):setHighlightInInventory(true)
  self.bronzeBar = ItemRequirement:new("Bronze bar", id.Obj.BRONZE_BAR):setHighlightInInventory(true)
  self.moltenGlass = ItemRequirement:new("Molten glass", id.Obj.MOLTEN_GLASS):setHighlightInInventory(true)
  self.lensMould = ItemRequirement:new("Lens mould", id.Obj.LENS_MOULD):setHighlightInInventory(true)
  self.lens = ItemRequirement:new("Observatory lens", id.Obj.LENS):setHighlightInInventory(true)
  self.kitchenKey = ItemRequirement:new("Goblin kitchen key", id.Obj.KEEP_KEY)

  self.ringOfDueling = ItemRequirement:new("Ring of dueling", id.Obj.RING_OF_DUELING_1)
  self.antipoison = ItemRequirement:new("Antipoison", id.Obj._1DOSEANTIPOISON)
    :setTooltip("There is a superantipoison spawn near the Observatory.")

  self.gateShut = VarRequirement:new("OBSERVATORY_GATELOCK", 1, "==", "VarPlayer", "Guard shut out")
  self.lookedThroughScope = VarRequirement:new("OBSERVATORY_SCOPELOOKED", 1, "==", "VarPlayer", "Looked through the telescope")
  self.telescopeFixed = VarRequirement:new("OBSERVATORY_CUTSCENE_SEEN", 1, "==", "VarPlayer", "Telescope repaired")
  self.canReachTheKitchen = Logic.OR(self.kitchenKey, self.gateShut)
  self.guardIsUp = NpcRequirement:new("Goblin guard", { GOBLIN_GUARD }, DUNGEON)
end

function ObservatoryQuest:setupSteps()
  self.talkToProfessor = NpcStep:new(self, "Talk to the Observatory professor north of Castle Wars.", PROFESSOR, PROFESSOR_OUTSIDE)
    :addDialogStep("Talk about the Observatory Quest.")
    :addDialogStep("An Observatory?")
    :addDialogStep("[Accept Quest]")

  ---@param text string
  ---@param item ItemRequirement
  ---@return NpcStep
  local function handOver(text, item)
    return NpcStep:new(self, text, PROFESSOR, PROFESSOR_OUTSIDE, item):addDialogStep("Talk about the Observatory Quest.")
  end

  self.giveProfessorPlanks = handOver("Give the professor 3 planks.", self.planks)
  self.giveProfessorBar = handOver("Give the professor a bronze bar.", self.bronzeBar)
  self.giveProfessorGlass = handOver("Give the professor some molten glass.", self.moltenGlass)
  self.giveProfessorMould = handOver("Give the professor the lens mould.", self.lensMould)
  self.giveProfessorLensAndMould = handOver("Give the professor the lens mould and lens.", self.lens)

  self.enterDungeon = LocStep:new(self, "Enter the dungeon east of the professor.", id.Loc.QIP_OBS_VSTAIRS2, DUNGEON_ENTRANCE)
  self.searchChests = LocStep:new(
    self,
    "Search the chests at every dead end until you find the goblin kitchen key. Which one holds it is "
      .. "random, and the rest hold antipoison, a poison spider, or nothing.",
    CHEST_LOCS,
    CHESTS[1]
  ):addTiles(CHESTS)
  self.prodGuard = NpcStep:new(
    self,
    "Prod the sleeping guard in the north of the dungeon. He'll wake and attack, so either kill him "
      .. "or lure him up to the marked tile and run back to the gate.",
    GOBLIN_GUARD,
    GUARD
  ):addTiles({ GUARD_TRAP })
  self.inspectStove = LocStep:parent(self, "Search the goblin stove.", id.Loc.QIP_OBS_DUNGEON_STOVE_TOP_MULTI, STOVE)
  self.leaveDungeon = LocStep:new(self, "Climb the stairs back to the surface.", id.Loc.QIP_OBS_STAIRS1_DUNGEON, DUNGEON_EXIT)
    :setMaxRange(6)
  self.useGlassOnMould = DetailedStep:new(self, "Use the molten glass on the lens mould.", nil, self.moltenGlass, self.lensMould)
  self.enterDungeonAgain =
    LocStep:new(self, "Head back down into the dungeon east of the professor.", id.Loc.QIP_OBS_VSTAIRS2, DUNGEON_ENTRANCE)
  self.enterObservatory = LocStep:new(
    self,
    "Follow the dungeon around anti-clockwise to a staircase, then climb it.",
    id.Loc.QIP_OBS_STAIRS1_DUNGEON,
    OBSERVATORY_STAIRS_BELOW
  )
    :setMaxRange(6)
    :addRoute(table.unpack(TO_THE_OBSERVATORY))
  self.goToF2Observatory = LocStep:new(self, "Climb the stairs in the observatory.", id.Loc.QIP_OBS_STAIRS1, OBSERVATORY_STAIRS_UP)
  self.viewTelescope = LocStep:parent(self, "Use the telescope.", id.Loc.QIP_OBS_TELE_GEAR_UPPER_MULTI, TELESCOPE)
  self.watchCutscene = DetailedStep:new(self, "Speak to the professor and watch him repair the telescope.")
  self.tellProfessorConstellation = NpcStep:new(self, "Tell the professor which constellation you saw.", PROFESSOR, PROFESSOR_UPSTAIRS)
    :addDialogStep("Talk about the Observatory Quest.")
  for i, sign in ipairs(SIGNS) do
    self.tellProfessorConstellation:addDialogStepWithExclusion(
      sign,
      VarRequirement:new("OBSERVATORY_STARSIGN", i - 1, "~=", "VarPlayer", "not " .. sign)
    )
  end

  self.findTheMould = ConditionalStep:new(self, self.enterDungeon)
    :addStep(Logic.AND(self.lensMould, self.inTheDungeon), self.leaveDungeon)
    :addStep(self.lensMould, self.giveProfessorMould)
    :addStep(Logic.AND(self.inTheDungeon, self.canReachTheKitchen, self.guardIsUp), self.prodGuard)
    :addStep(Logic.AND(self.inTheDungeon, self.canReachTheKitchen), self.inspectStove)
    :addStep(self.inTheDungeon, self.searchChests)

  self.makeTheLens = ConditionalStep:new(self, self.useGlassOnMould):addStep(self.lens, self.giveProfessorLensAndMould)

  self.seeTheStars = ConditionalStep:new(self, self.enterDungeonAgain)
    :addStep(Logic.AND(self.lookedThroughScope, self.upTheTower), self.tellProfessorConstellation)
    :addStep(self.upTheTower, self.viewTelescope)
    :addStep(Logic.AND(self.telescopeFixed, self.inTheTower), self.goToF2Observatory)
    :addStep(self.inTheTower, self.watchCutscene)
    :addStep(self.inTheDungeon, self.enterObservatory)
end

function ObservatoryQuest:getRequiredItems() return { self.planks, self.bronzeBar, self.moltenGlass } end
function ObservatoryQuest:getRecommendedItems() return { self.ringOfDueling, self.antipoison } end

function ObservatoryQuest:loadSteps()
  return {
    [0] = self.talkToProfessor,
    [1] = self.giveProfessorPlanks,
    [2] = self.giveProfessorBar,
    [3] = self.giveProfessorGlass,
    [4] = self.findTheMould,
    [5] = self.makeTheLens,
    [6] = self.seeTheStars,
  }
end

function ObservatoryQuest:getRewards()
  return {
    Rewards:questPoints(2),
    Rewards:item("2,250 Crafting XP lamp", 1, id.Obj.OBSERVATORY_REWARD_CRAFTING_LAMP),
    Rewards:item("Uncut sapphire", 1, id.Obj.UNCUT_SAPPHIRE),
    Rewards:new("A second reward that depends on the constellation you were shown"),
    Rewards:new("5 Kudos from Historian Minas at the Varrock Museum"),
  }
end

function ObservatoryQuest:getSections()
  return {
    Section:new("Helping the professor", {
      self.talkToProfessor,
      self.giveProfessorPlanks,
      self.giveProfessorBar,
      self.giveProfessorGlass,
    }),
    Section:new("The goblin kitchen", {
      self.enterDungeon,
      self.searchChests,
      self.prodGuard,
      self.inspectStove,
      self.leaveDungeon,
      self.giveProfessorMould,
    }),
    Section:new("A new lens", {
      self.useGlassOnMould,
      self.giveProfessorLensAndMould,
    }),
    Section:new("Reading the stars", {
      self.enterDungeonAgain,
      self.enterObservatory,
      self.watchCutscene,
      self.goToF2Observatory,
      self.viewTelescope,
      self.tellProfessorConstellation,
    }),
  }
end

return ObservatoryQuest
