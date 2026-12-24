local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local Pillar = require("quests/waterfall-quest/pillar-step")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local RUNES = 6

local STATUE_OF_GLARIAL = {
  id.Loc.STATUE_QUEEN_WATERFALL_QUEST,
  id.Loc.STATUE_QUEEN_WATERFALL_QUEST_THERE,
}

---@class WaterfallQuest: QuestHelper
local WaterfallQuest = QuestHelper:new("Waterfall Quest", "WATERFALL")

function WaterfallQuest:setupZones()
  self.island = Zone:new(wp(2510, 3476, 0), wp(2515, 3482, 0))
  self.rock = Zone:new(wp(2512, 3465, 0), wp(2513, 3475, 0))
  self.ledge = Zone:new(wp(2510, 3462, 0), wp(2513, 3464, 0))
  self.hadleysUpstairs = Zone:new(wp(2516, 3424, 1), wp(2520, 3431, 1))
  self.maze = Zone:new(wp(2496, 3136, 0), wp(2558, 3199, 0))
  self.gnomeDungeon = Zone:new(wp(2497, 9552, 0), wp(2559, 9593, 0))
  self.golriesRoom = Zone:new(wp(2502, 9576, 0), wp(2523, 9593, 0))
  self.glarialsTomb = Zone:new(wp(2524, 9801, 0), wp(2557, 9849, 0))
  self.waterfallDungeon = Zone:new(wp(2556, 9861, 0), wp(2595, 9920, 0))
  self.pillarRoom = Zone:new(wp(2561, 9902, 0), wp(2570, 9917, 0))
  self.chaliceRoom = Zone:new(wp(2599, 9890, 0), wp(2608, 9916, 0))
end

function WaterfallQuest:setupRequirements()
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):setHighlightInInventory(true)
  self.airRunes = ItemRequirement:new("Air runes", id.Obj.AIRRUNE, RUNES):setHighlightInInventory(true)
  self.waterRunes = ItemRequirement:new("Water runes", id.Obj.WATERRUNE, RUNES):setHighlightInInventory(true)
  self.earthRunes = ItemRequirement:new("Earth runes", id.Obj.EARTHRUNE, RUNES):setHighlightInInventory(true)
  self.gamesNecklace = ItemRequirement:new("Games necklace for the Barbarian Outpost", id.Obj.NECKLACE_OF_MINIGAMES_1)
  self.book = ItemRequirement:new("Book on Baxtorian", id.Obj.BAXTORIAN_BOOK_WATERFALL_QUEST):setHighlightInInventory(true)
  self.golriesKey = ItemRequirement:new("A key", id.Obj.GOLRIE_KEY_WATERFALL_QUEST):setHighlightInInventory(true)
  self.pebble = ItemRequirement:new("Glarial's pebble", id.Obj.GLARIALS_PEBBLE_WATERFALL_QUEST):setHighlightInInventory(true)
  self.amulet = ItemRequirement:new("Glarial's amulet", id.Obj.GLARIALS_AMULET_WATERFALL_QUEST):includeWorn():setHighlightInInventory(true)
  self.urn = ItemRequirement:new("Glarial's urn", id.Obj.GLARIALS_URN_FULL_WATERFALL_QUEST):setHighlightInInventory(true)
  self.baxtoriansKey = ItemRequirement:new("A key", id.Obj.BAXTORIAN_KEY_WATERFALL_QUEST):setHighlightInInventory(true)

  self.itemReqs = { self.rope, self.airRunes, self.waterRunes, self.earthRunes }
  self.recommended = { self.gamesNecklace }

  self.onTheIsland = ZoneRequirement:new(self.island, false, "On the island the raft lands on")
  self.onTheRock = ZoneRequirement:new(self.rock, false, "On the rock in the river")
  self.onTheLedge = ZoneRequirement:new(self.ledge, false, "On the ledge by the falls")
  self.upstairsAtHadleys = ZoneRequirement:new(self.hadleysUpstairs, false, "Upstairs in the Tourist Information Centre")
  self.inTheMaze = ZoneRequirement:new(self.maze, false, "In the Tree Gnome Village maze")
  self.inTheGnomeDungeon = ZoneRequirement:new(self.gnomeDungeon, false, "In the Gnome Village Dungeon")
  self.inGolriesRoom = ZoneRequirement:new(self.golriesRoom, false, "In Golrie's room")
  self.inGlarialsTomb = ZoneRequirement:new(self.glarialsTomb, false, "In Glarial's tomb")
  self.inTheWaterfallDungeon = ZoneRequirement:new(self.waterfallDungeon, false, "In the Waterfall Dungeon")
  self.inThePillarRoom = ZoneRequirement:new(self.pillarRoom, false, "In the pillar room")
  self.inTheChaliceRoom = ZoneRequirement:new(self.chaliceRoom, false, "At the Chalice of Eternity")

  self.pillarTracker = Pillar.PillarTracker:new(self.questConfigName, self.pillarRoom)
  self.allPillarsDone = self.pillarTracker:allDoneRequirement()
  self.remainingRunes = self.pillarTracker:runeRequirements()
  self.readyForTheFalls = Logic.AND(self.rope, self.amulet, self.urn, table.unpack(self.remainingRunes))
end

function WaterfallQuest:setupSteps()
  local raft = wp(2509, 3493, 0)

  self.talkToAlmera = NpcStep:new(
    self,
    "Talk to Almera in her house north-east of the Baxtorian Falls, south of the Barbarian Outpost.",
    id.NPC.ALMERA_WATERFALL_QUEST,
    wp(2521, 3495, 0)
  ):addDialogStep("Accept Quest")

  self.boardTheRaft = LocStep:new(self, "Board the log raft west of Almera's house.", id.Loc.LOGRAFT_WATERFALL_QUEST, raft)
  self.talkToHudon = NpcStep:new(self, "Talk to Hudon north of where you land.", id.NPC.HUDON_WATERFALL_QUEST, wp(2511, 3484, 0))
  self.findHudon = ConditionalStep:new(self, self.boardTheRaft)
  self.findHudon:addStep(self.onTheIsland, self.talkToHudon)

  self.swimBack = LocStep:new(
    self,
    "Click swim on the river south of the island to wash up on the shore.",
    id.Loc.WATERFALL_SWIM_POINT,
    wp(2512, 3476, 0)
  )
  self.goUpstairs = LocStep:new(
    self,
    "Go to the Tourist Information Centre south of Almera's house and climb the stairs.",
    id.Loc.SPIRALSTAIRS,
    wp(2517, 3429, 0)
  )
  self.searchTheBookcase =
    LocStep:new(self, "Search the southern bookcase on the east wall.", id.Loc.BOOKCASE_WATERFALL_QUEST, wp(2520, 3426, 1))
  self.readTheBook = DetailedStep:new(self, "Read the Book on Baxtorian.", nil, self.book)
  self.findTheBook = ConditionalStep:new(self, self.goUpstairs)
  self.findTheBook:addStep(self.book, self.readTheBook)
  self.findTheBook:addStep(self.upstairsAtHadleys, self.searchTheBookcase)
  self.findTheBook:addStep(self.onTheIsland, self.swimBack)

  self.walkToTheMaze = DetailedStep:new(
    self,
    "Walk to the north-west entrance of the Tree Gnome Village maze, north-west of the Yanille lodestone and round the outside of the hedges. Elkoy there leads you in once Tree Gnome Village is started.",
    wp(2505, 3191, 0)
  )
  self.enterTheGnomeDungeon = LocStep:new(
    self,
    "Follow the line through the maze to the ladder just outside the village fence and climb down.",
    id.Loc.ROVING_GOLRIE_LADDER_TO_CELLAR,
    wp(2533, 3155, 0)
  ):addRoute(
    wp(2505, 3191, 0),
    wp(2512, 3191, 0),
    wp(2512, 3188, 0),
    wp(2532, 3188, 0),
    wp(2532, 3183, 0),
    wp(2529, 3183, 0),
    wp(2529, 3181, 0),
    wp(2523, 3181, 0),
    wp(2523, 3184, 0),
    wp(2520, 3184, 0),
    wp(2520, 3179, 0),
    wp(2514, 3179, 0),
    wp(2514, 3177, 0),
    wp(2527, 3177, 0),
    wp(2527, 3179, 0),
    wp(2529, 3179, 0),
    wp(2529, 3177, 0),
    wp(2531, 3177, 0),
    wp(2531, 3179, 0),
    wp(2533, 3179, 0),
    wp(2533, 3177, 0),
    wp(2544, 3177, 0),
    wp(2544, 3175, 0),
    wp(2549, 3175, 0),
    wp(2549, 3165, 0),
    wp(2545, 3165, 0),
    wp(2545, 3159, 0),
    wp(2550, 3159, 0),
    wp(2550, 3156, 0),
    wp(2548, 3156, 0),
    wp(2548, 3145, 0),
    wp(2539, 3145, 0),
    wp(2539, 3150, 0),
    wp(2542, 3150, 0),
    wp(2542, 3148, 0),
    wp(2544, 3148, 0),
    wp(2544, 3150, 0),
    wp(2545, 3150, 0),
    wp(2545, 3152, 0),
    wp(2544, 3152, 0),
    wp(2544, 3155, 0),
    wp(2534, 3155, 0)
  )
  self.searchTheGnomeCrate = LocStep:new(
    self,
    "Search the darker crate in the east room of the dungeon for a key.",
    id.Loc.GOLRIE_CRATE_WATERFALL_QUEST,
    wp(2548, 9565, 0)
  )
  self.openGolriesGate =
    LocStep:new(self, "Use the key on the gate of the west room.", id.Loc.GOLRIE_GATE_WATERFALL_QUEST, wp(2515, 9575, 0), self.golriesKey)
      :addIcon(id.Obj.GOLRIE_KEY_WATERFALL_QUEST)
  self.talkToGolrie = NpcStep:new(self, "Talk to Golrie for Glarial's pebble.", id.NPC.GOLRIE_WATERFALL_QUEST, wp(2514, 9580, 0))
  self.getThePebble = ConditionalStep:new(self, self.walkToTheMaze)
  self.getThePebble:addStep(self.inGolriesRoom, self.talkToGolrie)
  self.getThePebble:addStep(Logic.AND(self.inTheGnomeDungeon, self.golriesKey), self.openGolriesGate)
  self.getThePebble:addStep(self.inTheGnomeDungeon, self.searchTheGnomeCrate)
  self.getThePebble:addStep(self.inTheMaze, self.enterTheGnomeDungeon)

  self.usePebbleOnTheTombstone = LocStep
    :new(
      self,
      "Bank everything but the pebble and some food, the tomb allows no weapons, armour or runes. Use Glarial's pebble on Glarial's tombstone south-east of the falls.",
      id.Loc.GLARIALS_TOMBSTONE_WATERFALL_QUEST,
      wp(2558, 3444, 0),
      self.pebble
    )
    :addIcon(id.Obj.GLARIALS_PEBBLE_WATERFALL_QUEST)
  self.searchGlarialsChest =
    LocStep:new(self, "Search the chest in the west room for Glarial's amulet.", id.Loc.DI2_CHESTCLOSED_DARK, wp(2530, 9844, 0))
  self.searchGlarialsTomb = LocStep:new(
    self,
    "Search Glarial's tomb in the south room for Glarial's urn.",
    id.Loc.DI2_GLARIALS_TOMB_WATERFALL_QUEST,
    wp(2542, 9811, 0)
  )
  self.getTheUrn = ConditionalStep:new(self, self.usePebbleOnTheTombstone)
  self.getTheUrn:addStep(Logic.AND(self.inGlarialsTomb, self.amulet), self.searchGlarialsTomb)
  self.getTheUrn:addStep(self.inGlarialsTomb, self.searchGlarialsChest)

  self.leaveTheTomb = LocStep:new(self, "Climb the ladder out of the tomb.", id.Loc.LADDER_FROM_CELLAR_DIRECTIONAL, wp(2556, 9844, 0))
  self.getTheFinalItems = DetailedStep:new(
    self,
    "Fetch a rope and the runes the pillars still need, and bring Glarial's amulet and urn back to Almera's house.",
    nil,
    self.rope,
    self.amulet,
    self.urn,
    table.unpack(self.remainingRunes)
  )
  self.boardTheRaftAgain = LocStep:new(self, "Board the log raft west of Almera's house again.", id.Loc.LOGRAFT_WATERFALL_QUEST, raft)
  self.useRopeOnTheRock = LocStep:new(
    self,
    "Use your rope on the rock to the south. Do not swim to it.",
    id.Loc.CROSSING_ROCK_WATERFALL_QUEST,
    wp(2512, 3468, 0),
    self.rope
  ):addIcon(id.Obj.ROPE)
  self.useRopeOnTheTree =
    LocStep
      :new(self, "Use your rope on the dead tree. Do not climb it.", id.Loc.OVERHANGING_TREE1_WATERFALL_QUEST, wp(2512, 3465, 0), self.rope)
      :addIcon(id.Obj.ROPE)
  self.enterTheFalls = LocStep:new(
    self,
    "With Glarial's amulet worn or in your backpack, enter the door on the ledge.",
    id.Loc.GL_WATERFALL_LEDGE_DOOR,
    wp(2511, 3464, 0),
    self.amulet
  ):addIcon(id.Obj.GLARIALS_AMULET_WATERFALL_QUEST)
  self.searchTheFallsCrate = LocStep:new(
    self,
    "Take the east passage and search the northernmost crate for a key.",
    id.Loc.BAXTORIAN_CRATE_WATERFALL_QUEST,
    wp(2589, 9888, 0)
  )
  self.useKeyOnTheDoors = LocStep:new(
    self,
    "Take the west passage past the fire giants and use the key on the doors to the north.",
    id.Loc.BAXTORIAN_DOOR_2_WATERFALL_QUEST,
    wp(2566, 9901, 0),
    self.baxtoriansKey
  ):addIcon(id.Obj.BAXTORIAN_KEY_WATERFALL_QUEST)
  self.useRunesOnPillars = Pillar.PillarStep:new(self, self.pillarTracker, wp(2565, 9911, 0))
  self.useAmuletOnStatue =
    LocStep
      :new(self, "Use Glarial's amulet on the Statue of Glarial, the western statue.", STATUE_OF_GLARIAL, wp(2565, 9915, 0), self.amulet)
      :addIcon(id.Obj.GLARIALS_AMULET_WATERFALL_QUEST)
  self.useUrnOnTheChalice = LocStep:new(
    self,
    "Use Glarial's urn on the Chalice of Eternity. Do not take the chalice.",
    id.Loc.BAXTORIAN_CHALICE_WATERFALL_QUEST,
    wp(2603, 9910, 0),
    self.urn
  ):addIcon(id.Obj.GLARIALS_URN_FULL_WATERFALL_QUEST)
  self.putGlarialToRest = ConditionalStep:new(self, self.getTheFinalItems)
  self.putGlarialToRest:addStep(self.inTheChaliceRoom, self.useUrnOnTheChalice)
  self.putGlarialToRest:addStep(Logic.AND(self.inThePillarRoom, self.allPillarsDone), self.useAmuletOnStatue)
  self.putGlarialToRest:addStep(self.inThePillarRoom, self.useRunesOnPillars)
  self.putGlarialToRest:addStep(Logic.AND(self.inTheWaterfallDungeon, self.baxtoriansKey), self.useKeyOnTheDoors)
  self.putGlarialToRest:addStep(self.inTheWaterfallDungeon, self.searchTheFallsCrate)
  self.putGlarialToRest:addStep(self.onTheLedge, self.enterTheFalls)
  self.putGlarialToRest:addStep(self.onTheRock, self.useRopeOnTheTree)
  self.putGlarialToRest:addStep(self.onTheIsland, self.useRopeOnTheRock)
  self.putGlarialToRest:addStep(self.inGlarialsTomb, self.leaveTheTomb)
  self.putGlarialToRest:addStep(self.readyForTheFalls, self.boardTheRaftAgain)

  self.raidTheTomb = ConditionalStep:new(self, self.getThePebble)
  self.raidTheTomb:addStep(self.urn, self.putGlarialToRest)
  self.raidTheTomb:addStep(self.pebble, self.getTheUrn)

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function WaterfallQuest:loadSteps()
  local steps = {}
  steps[0] = self.talkToAlmera
  steps[1] = self.findHudon
  steps[2] = self.findTheBook
  steps[3] = self.raidTheTomb
  steps[4] = self.raidTheTomb
  steps[5] = self.putGlarialToRest
  steps[6] = self.putGlarialToRest
  steps[7] = self.putGlarialToRest
  steps[8] = self.putGlarialToRest
  steps[9] = self.putGlarialToRest
  steps[10] = self.questComplete

  return steps
end

function WaterfallQuest:getRequiredItems() return self.itemReqs end
function WaterfallQuest:getRecommendedItems() return self.recommended end
function WaterfallQuest:getSkillRequirements() return {} end
function WaterfallQuest:getCombatRequirements() return {} end
function WaterfallQuest:getGeneralRequirements() return {} end

function WaterfallQuest:getSections()
  return {
    Section:new("Starting off", { self.talkToAlmera, self.boardTheRaft, self.talkToHudon }),
    Section:new("Baxtorian's story", { self.swimBack, self.goUpstairs, self.searchTheBookcase, self.readTheBook }),
    Section:new(
      "Glarial's pebble",
      { self.walkToTheMaze, self.enterTheGnomeDungeon, self.searchTheGnomeCrate, self.openGolriesGate, self.talkToGolrie }
    ),
    Section:new("Glarial's tomb", { self.usePebbleOnTheTombstone, self.searchGlarialsChest, self.searchGlarialsTomb, self.leaveTheTomb }),
    Section:new("Behind the waterfall", {
      self.getTheFinalItems,
      self.boardTheRaftAgain,
      self.useRopeOnTheRock,
      self.useRopeOnTheTree,
      self.enterTheFalls,
      self.searchTheFallsCrate,
      self.useKeyOnTheDoors,
      self.useRunesOnPillars,
      self.useAmuletOnStatue,
      self.useUrnOnTheChalice,
      self.questComplete,
    }, { self.rope, self.amulet, self.urn, table.unpack(self.remainingRunes) }),
  }
end

function WaterfallQuest:getRewards()
  return {
    Rewards:questPoints(1),
    Rewards:experience(SkillType.ATTACK, 13750),
    Rewards:experience(SkillType.STRENGTH, 13750),
    Rewards:item("Diamond", 2, id.Obj.DIAMOND),
    Rewards:item("Gold bar", 2, id.Obj.GOLD_BAR),
    Rewards:item("Mithril seeds", 40, id.Obj.MITHRIL_SEED),
    Rewards:new("The Waterfall Dungeon, with Glarial's amulet in your backpack"),
  }
end

return WaterfallQuest
