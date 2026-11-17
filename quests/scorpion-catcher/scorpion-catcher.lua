local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class ScorpionCatcher: QuestHelper
local ScorpionCatcher = QuestHelper:new("Scorpion Catcher", "SCORPION_CATCHER")

---@return nil
function ScorpionCatcher:setupZones()
  self.sorcerersTower3 = Zone:new(wp(2699, 3402, 3), wp(2705, 3408, 3))
  self.sorcerersTower1 = Zone:new(wp(2699, 3402, 1), wp(2705, 3408, 1))
  self.sorcerersTower2 = Zone:new(wp(2699, 3402, 2), wp(2705, 3408, 2))
  self.taverleyScorpionRoom = Zone:new(wp(2874, 9793, 0), wp(2880, 9798, 0))
  self.deepTaverleyDungeon1 = Zone:new(wp(2850, 9762, 0), wp(2879, 9855, 0))
  self.deepTaverleyDungeon2 = Zone:new(wp(2880, 9762, 0), wp(2906, 9792, 0))
  self.deepTaverleyDungeon3 = Zone:new(wp(2892, 9793, 0), wp(2923, 9813, 0))
  self.deepTaverleyDungeon4 = Zone:new(wp(2808, 9802, 0), wp(2849, 9855, 0))
  self.deepTaverleyDungeon5 = Zone:new(wp(2880, 9789, 0), wp(2881, 9811, 0))
  self.taverleyDungeon = Zone:new(wp(2816, 9668, 0), wp(2973, 9855, 0))
  self.jailCell = Zone:new(wp(2928, 9683, 0), wp(2934, 9689, 0))
  self.upstairsMonastery = Zone:new(wp(3043, 3481, 1), wp(3060, 3499, 1))
  self.barbarianOutpost = Zone:new(wp(2546, 3560, 0), wp(2555, 3573, 0))
  self.barbarianOutpost2 = Zone:new(wp(2529, 3542, 0), wp(2555, 3556, 0))
  self.barbarianOutpost3 = Zone:new(wp(2528, 3551, 0), wp(2528, 3556, 0))
  self.barbarianOutpost4 = Zone:new(wp(2546, 3557, 0), wp(2555, 3559, 0))
end

---@return nil
function ScorpionCatcher:setupRequirements()
  self.scorpionCage =
    ItemRequirement:new("Scorpion Cage", { id.Obj.SCORPIONCAGEEMPTY, id.Obj.SCORPIONCAGEB, id.Obj.SCORPIONCAGEBC, id.Obj.SCORPIONCAGEC }, 1)
  self.dustyKey = ItemRequirement:new("Dusty Key", id.Obj.DUSTY_KEY, 1)
  self.jailKey = ItemRequirement:new("Jail Key", id.Obj.JAIL_KEY, 1)
  self.items =
    ItemRequirement:new("Items", { id.Obj.SCORPIONCAGEEMPTY, id.Obj.SCORPIONCAGEB, id.Obj.SCORPIONCAGEBC, id.Obj.SCORPIONCAGEC }, 1)
  self.scorpionCageMissingTaverley = ItemRequirement:new("Scorpion Cage", { id.Obj.SCORPIONCAGEA, id.Obj.SCORPIONCAGEAB }, 1)
  self.itemsScorpioncageaSCORPIONCAGEAB = ItemRequirement:new("Items", { id.Obj.SCORPIONCAGEA, id.Obj.SCORPIONCAGEAB }, 1)
  self.scorpionCageScorpioncageac = ItemRequirement:new("Scorpion Cage", id.Obj.SCORPIONCAGEAC, 1)
  self.itemsScorpioncageac = ItemRequirement:new("Items", id.Obj.SCORPIONCAGEAC, 1)
  self.fullScorpionCage = ItemRequirement:new("Full scorpion cage", id.Obj.SCORPIONCAGEFULL, 1)
  self.dustyKeyUnlessUsingAnAgilityShortcut = ItemRequirement:new("Dusty key (unless using an Agility shortcut)", id.Obj.DUSTY_KEY, 1)
  self.antiDragonShieldOrDFS = Requirement:new("Anti-dragon shield or DFS")
  self.antipoison = ItemRequirement:new(
    "Antipoison",
    { id.Obj._4DOSEANTIPOISON, id.Obj._3DOSEANTIPOISON, id.Obj._2DOSEANTIPOISON, id.Obj._1DOSEANTIPOISON },
    1
  )
  self.food = Requirement:new("Food")
  self.teleportToFalador = ItemRequirement:new("Teleport to Falador", id.Obj.POH_TABLET_FALADORTELEPORT, 1)
  self.teleportToCamelot = ItemRequirement:new("Teleport to Camelot", id.Obj.POH_TABLET_CAMELOTTELEPORT, 1)
  self.gamesNecklace = Requirement:new("Games Necklace")
  self.aChargedGloryOrACombatBracelet = Requirement:new("A charged glory or a combat bracelet")
  self.itemReqs = { self.dustyKeyUnlessUsingAnAgilityShortcut }
  self.itemRecs = {
    self.antiDragonShieldOrDFS,
    self.antipoison,
    self.food,
    self.teleportToFalador,
    self.teleportToCamelot,
    self.gamesNecklace,
    self.aChargedGloryOrACombatBracelet,
  }
end

---@return nil
function ScorpionCatcher:setupSteps()
  self.startQuestPart1 =
    NpcStep
      :new(self, "Speak to Thormac on the top floor of the Sorcerer's Tower south of Seer's Village.", id.NPC.THORMAC, wp(2702, 3405, 3))
      :addDialogStep("What assistance do you need?", "Accept Quest")
  self.goToTopOfTowerPart1 =
    LocStep:new(self, "Climb the ladder on the first floor to the second floor of the Sorcerer's Tower.", id.Loc.LADDER, wp(2704, 3403, 1))
      :addCoords({ wp(2704, 3403, 1) })
  self.goToTopOfTowerPart2 = LocStep:new(
    self,
    "Climb the ladder on the second floor to Thormac on the top floor of the Sorcerer's Tower.",
    id.Loc.LADDER,
    wp(2699, 3405, 2)
  ):addCoords({ wp(2699, 3405, 2) })
  self.goToTopOfTowerPart3 = LocStep:new(
    self,
    "Climb the ground-floor ladder to the first floor of the Sorcerer's Tower south of Seers' Village.",
    id.Loc.LADDER,
    wp(2701, 3408, 0)
  ):addCoords({ wp(2701, 3408, 0) })
  self.goToTopOfTower = ConditionalStep:new(self, self.goToTopOfTowerPart3)
    :addStep(ZoneRequirement:new(self.sorcerersTower1), self.goToTopOfTowerPart1)
    :addStep(ZoneRequirement:new(self.sorcerersTower2), self.goToTopOfTowerPart2)
  self.startQuest = ConditionalStep:new(self, self.goToTopOfTower):addStep(ZoneRequirement:new(self.sorcerersTower3), self.startQuestPart1)
  self.speakToSeer1 =
    NpcStep:new(self, "Speak to a seer in Seer's Village.", id.NPC.SEER, wp(2710, 3484, 0))
      :addDialogStep("Talk about Scorpion Catcher", "I need to locate some scorpions.", "Your friend Thormac sent me to speak to you.")
  self.catchTaverleyScorpion = NpcStep:new(
    self,
    "Use the scorpion cage on the scorpion.",
    id.NPC.QUESTSCORPIONA,
    wp(2877, 9795, 0),
    self.scorpionCage:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.SCORPIONCAGEEMPTY)
  self.searchOldWall = LocStep:new(
    self,
    "Search the old wall near the poison spiders in the west of the deep Taverley dungeon.",
    id.Loc.TAV_DNG_IMP_STONE_WALL_INT_ACTIVE,
    wp(2875, 9798, 0)
  ):addCoords({ wp(2875, 9798, 0) })
  self.goOverStrangeFloor = LocStep:new(self, "Go over the strange floor.", id.Loc.TAVERLY_DUNGEON_FLOOR_SPIKES_SC, wp(2879, 9813, 0))
    :addCoords({ wp(2879, 9813, 0) })
  self.goThroughPipe = LocStep:new(self, "Squeeze through the obstacle pipe.", id.Loc.TAVERLY_DUNGEON_PIPE_SC, wp(2887, 9799, 0))
    :addCoords({ wp(2887, 9799, 0) })
  self.enterDeeperTaverley = LocStep:new(self, "Enter the gate to the deeper Taverley dungeon.", id.Loc.DEEPDUNGEONDOOR, wp(2924, 9803, 0))
    :addCoords({ wp(2924, 9803, 0) })
  self.getDustyFromAdventurer = NpcStep:new(
    self,
    "Use the jail key on the south door and talk to Velrak for a dusty key.",
    id.NPC.VELRAK_THE_EXPLORER,
    wp(2930, 9685, 0),
    self.jailKey
  ):addDialogStep("So...do you know anywhere good to explore?", "Yes, please!")
  self.pickUpJailKey = ObjStep:new(self, "Pick up the jail key.", id.Obj.JAIL_KEY, wp(2930, 9690, 0))
  self.killJailerForKey = NpcStep:new(
    self,
    "Travel through Taverley Dungeon until you reach the Black Knights' Base. Kill the Jailer in the east side of the base for a jail key.",
    id.NPC.JAILER,
    wp(2930, 9692, 0)
  )
  self.enterTaverleyDungeon =
    LocStep
      :new(self, "Climb down the steps into Taverley Dungeon.", id.Loc.OMGE_TAVERLY_DUNGEON_ENTRANCE, wp(2884, 3396, 0), self.scorpionCage)
      :addCoords({ wp(2884, 3396, 0) })
  self.goGetTaverleyScorpion = ConditionalStep:new(self, self.enterTaverleyDungeon)
    :addStep(ZoneRequirement:new(self.taverleyScorpionRoom), self.catchTaverleyScorpion)
    :addStep(
      ZoneRequirement:new({
        self.deepTaverleyDungeon1,
        self.deepTaverleyDungeon2,
        self.deepTaverleyDungeon3,
        self.deepTaverleyDungeon4,
        self.deepTaverleyDungeon5,
      }),
      self.searchOldWall
    )
    :addStep(
      Logic.AND(ZoneRequirement:new(self.taverleyDungeon), SkillRequirement:new(SkillType.AGILITY, 80, true)),
      self.goOverStrangeFloor
    )
    :addStep(Logic.AND(ZoneRequirement:new(self.taverleyDungeon), SkillRequirement:new(SkillType.AGILITY, 70, true)), self.goThroughPipe)
    :addStep(Logic.AND(ZoneRequirement:new(self.taverleyDungeon), self.dustyKey), self.enterDeeperTaverley)
    :addStep(
      Logic.AND(ZoneRequirement:new(self.taverleyDungeon), Logic.OR(ZoneRequirement:new(self.jailCell), self.jailKey)),
      self.getDustyFromAdventurer
    )
    :addStep(Logic.AND(ZoneRequirement:new(self.taverleyDungeon), GroundItemRequirement:new({ id.Obj.JAIL_KEY })), self.pickUpJailKey)
    :addStep(ZoneRequirement:new(self.taverleyDungeon), self.killJailerForKey)
  self.catchMonasteryScorpion = NpcStep:new(
    self,
    "Use the scorpion cage on the scorpion.",
    id.NPC.QUESTSCORPIONC,
    wp(3056, 3488, 1),
    self.scorpionCageMissingTaverley:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.SCORPIONCAGEEMPTY)
  self.enterMonastery = LocStep:new(self, "Go upstairs in the Edgeville Monastery.", id.Loc.MONASTERYLADDER, wp(3057, 3483, 0))
    :addCoords({ wp(3057, 3483, 0) })
    :addDialogStep("Well can I join your order?")
  self.catchOutpostScorpion = NpcStep:new(
    self,
    "Use the scorpion cage on the scorpion.",
    id.NPC.QUESTSCORPIONB,
    wp(2553, 3570, 0),
    self.scorpionCageScorpioncageac:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.SCORPIONCAGEEMPTY)
  self.enterOutpost = LocStep:new(self, "Enter the Barbarian Outpost.", id.Loc.BARBARIANGATEL, wp(2545, 3570, 0))
    :addCoords({ wp(2545, 3570, 0) })
  self.finishQuestPart1 =
    NpcStep:new(self, "Return to Thormac to finish the quest.", id.NPC.THORMAC, wp(2702, 3405, 3), self.fullScorpionCage)
  self.returnToTowerGroundFloor = LocStep:new(
    self,
    "Return to the Sorcerer's Tower south of Seers' Village and climb the ladder to reach Thormac.",
    id.Loc.LADDER,
    wp(2701, 3408, 0),
    self.fullScorpionCage
  ):addCoords({ wp(2701, 3408, 0) })
  self.returnToTowerFirstFloor =
    LocStep
      :new(self, "Climb the ladder on the first floor to continue up to Thormac.", id.Loc.LADDER, wp(2704, 3403, 1), self.fullScorpionCage)
      :addCoords({ wp(2704, 3403, 1) })
  self.returnToTowerSecondFloor = LocStep:new(
    self,
    "Climb the ladder on the second floor to reach Thormac at the top of the tower.",
    id.Loc.LADDER,
    wp(2699, 3405, 2),
    self.fullScorpionCage
  ):addCoords({ wp(2699, 3405, 2) })
  self.cageGroundFloor = LocStep
    :new(
      self,
      "No scorpion cage: take yours out of the bank, or climb the ladder in the Sorcerer's Tower south of Seers' Village to ask Thormac for a new one.",
      id.Loc.LADDER,
      wp(2701, 3408, 0)
    )
    :addCoords({ wp(2701, 3408, 0) })
  self.cageFirstFloor = LocStep
    :new(self, "Climb the ladder on the first floor to continue up to Thormac.", id.Loc.LADDER, wp(2704, 3403, 1))
    :addCoords({ wp(2704, 3403, 1) })
  self.cageSecondFloor =
    LocStep:new(self, "Climb the ladder on the second floor to reach Thormac at the top of the tower.", id.Loc.LADDER, wp(2699, 3405, 2))
      :addCoords({ wp(2699, 3405, 2) })
  self.getNewCage = NpcStep:new(self, "Ask Thormac for a new scorpion cage.", id.NPC.THORMAC, wp(2702, 3405, 3))
    :addDialogStep("I've lost my cage.")
  self.replaceCage = ConditionalStep:new(self, self.cageGroundFloor)
    :addStep(ZoneRequirement:new(self.sorcerersTower1), self.cageFirstFloor)
    :addStep(ZoneRequirement:new(self.sorcerersTower2), self.cageSecondFloor)
    :addStep(ZoneRequirement:new(self.sorcerersTower3), self.getNewCage)
  self.finishQuest = ConditionalStep:new(self, self.returnToTowerGroundFloor)
    :addStep(ZoneRequirement:new(self.sorcerersTower1), self.returnToTowerFirstFloor)
    :addStep(ZoneRequirement:new(self.sorcerersTower2), self.returnToTowerSecondFloor)
    :addStep(ZoneRequirement:new(self.sorcerersTower3), self.finishQuestPart1)
  self.scorpions = ConditionalStep:new(self, self.replaceCage)
    :addStep(self.items:copy():alsoCheckBank(), self.goGetTaverleyScorpion)
    :addStep(Logic.AND(self.itemsScorpioncageaSCORPIONCAGEAB, ZoneRequirement:new(self.upstairsMonastery)), self.catchMonasteryScorpion)
    :addStep(self.itemsScorpioncageaSCORPIONCAGEAB:copy():alsoCheckBank(), self.enterMonastery)
    :addStep(
      Logic.AND(
        self.itemsScorpioncageac,
        ZoneRequirement:new({
          self.barbarianOutpost,
          self.barbarianOutpost2,
          self.barbarianOutpost3,
          self.barbarianOutpost4,
        })
      ),
      self.catchOutpostScorpion
    )
    :addStep(self.itemsScorpioncageac:copy():alsoCheckBank(), self.enterOutpost)
    :addStep(self.fullScorpionCage:copy():alsoCheckBank(), self.finishQuest)
  self.enterTaverleyDungeon:addSubSteps(
    self.goThroughPipe,
    self.goOverStrangeFloor,
    self.killJailerForKey,
    self.pickUpJailKey,
    self.getDustyFromAdventurer,
    self.enterDeeperTaverley
  )
end

---@return table<integer, Step>
function ScorpionCatcher:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.speakToSeer1,
    [2] = self.scorpions,
    [3] = self.scorpions,
  }
end

---@return Requirement[]
function ScorpionCatcher:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function ScorpionCatcher:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function ScorpionCatcher:getSkillRequirements() return { SkillRequirement:new(SkillType.PRAYER, 31, false) } end

---@return Section[]
function ScorpionCatcher:getSections()
  return {
    Section:new("Talk to Thormac", {
      self.goToTopOfTowerPart3,
      self.goToTopOfTowerPart1,
      self.goToTopOfTowerPart2,
      self.startQuestPart1,
      self.cageGroundFloor,
      self.cageFirstFloor,
      self.cageSecondFloor,
      self.getNewCage,
    }, {}, {}),
    Section:new("The first scorpion", {
      self.speakToSeer1,
      self.enterTaverleyDungeon,
      self.goThroughPipe,
      self.goOverStrangeFloor,
      self.killJailerForKey,
      self.pickUpJailKey,
      self.getDustyFromAdventurer,
      self.enterDeeperTaverley,
      self.searchOldWall,
      self.catchTaverleyScorpion,
    }, { self.dustyKeyUnlessUsingAnAgilityShortcut }, {}),
    Section:new("The second scorpion", { self.enterMonastery, self.catchMonasteryScorpion }, {}, {}),
    Section:new("The third scorpion", { self.enterOutpost, self.catchOutpostScorpion }, {}, {}),
    Section:new("Finishing up", {
      self.returnToTowerGroundFloor,
      self.returnToTowerFirstFloor,
      self.returnToTowerSecondFloor,
      self.finishQuestPart1,
    }, {}, {}),
  }
end

---@return Reward[]
function ScorpionCatcher:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.STRENGTH, 6625),
    Reward:new("Ability to have Thormac turn a Battlestaff into a Mystic Staff for 40,000 Coins."),
  }
end

return ScorpionCatcher
