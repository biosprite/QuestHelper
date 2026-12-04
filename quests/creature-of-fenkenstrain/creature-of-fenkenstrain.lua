local CombatRequirement = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local FENK_FLOOR0 = wp(3548, 3554, 0)
local FENK_FLOOR1 = wp(3548, 3554, 1)
local FENK_FLOOR2 = wp(3548, 3554, 2)
local FENK_COFFIN = wp(3578, 3527, 0)

---@class CreatureOfFenkenstrain: QuestHelper
local CreatureOfFenkenstrain = QuestHelper:new("Creature of Fenkenstrain", "CREATURE_OF_FENKENSTRAIN")

---@return nil
function CreatureOfFenkenstrain:setupZones()
  self.fenkCastle0 = Zone:new(wp(3535, 3567, 0), wp(3563, 3536, 0))
  self.fenkCastle1 = Zone:new(wp(3535, 3567, 1), wp(3563, 3536, 1))
  self.fenkCastle2 = Zone:new(wp(3535, 3567, 2), wp(3563, 3536, 2))
  self.canifisTavern = Zone:new(wp(3488, 3479, 0), wp(3504, 3468, 0))
  self.fenkCave = Zone:new(wp(3466, 9982, 0), wp(3583, 9920, 0))
  self.fenkGrave = Zone:new(wp(3488, 3583, 0), wp(3517, 3561, 0))
end

---@return nil
function CreatureOfFenkenstrain:setupRequirements()
  self.craftingReq = SkillRequirement:new(SkillType.CRAFTING, 20, false, "20")
  self.thievingReq = SkillRequirement:new(SkillType.THIEVING, 25, false, "25")

  self.restlessGhostReq = QuestRequirement:new("RESTLESS_GHOST", "The Restless Ghost")
  self.moryReq = VarRequirement:new("MORYTANIA_ENTRY_ALLOWED", 1, "==", nil, "Ability to enter Morytania")

  self.amuletOfGhostspeak = ItemRequirement:new("Ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK)
  self.coins50OrTelegrabRunes = Logic.OR(
    ItemRequirement:new("Coins", id.Obj.COINS, 50):includeMoneyPouch(),
    Logic.AND(ItemRequirement:new("Air rune", id.Obj.AIRRUNE), ItemRequirement:new("Law rune", id.Obj.LAWRUNE))
  )
  self.silverBar = ItemRequirement:new("Silver bar (metal bank works)", id.Obj.SILVER_BAR)
  self.bronzeWire = ItemRequirement:new("Bronze wire", id.Obj.BRONZECRAFTWIRE, 3)
  self.needle = ItemRequirement:new("Needle", id.Obj.NEEDLE)
  self.thread = ItemRequirement:new("Thread", id.Obj.THREAD, 5)

  self.canifisLodestoneOrEctophial = Requirement:new("An activated Canifis lodestone, or the ectophial from Ghosts Ahoy")
  self.holySymbol = ItemRequirement:new("Holy symbol", id.Obj.BLESSEDSTAR)
  self.ectoTokens2 = ItemRequirement:new("Ecto-tokens", id.Obj.ECTOTOKEN)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food for low-leveled players"):setGearPreference("food")

  self.experiment = CombatRequirement:new("Experiment", id.NPC.GRIM_EXPERIMENT, 35)

  self.itemReqs = { self.amuletOfGhostspeak, self.coins50OrTelegrabRunes, self.silverBar, self.bronzeWire, self.needle, self.thread }
  self.itemRecs = { self.canifisLodestoneOrEctophial, self.holySymbol, self.ectoTokens2, self.combatGear, self.food }
  self.combatReqs = { self.experiment }
  self.skillReqs = { self.craftingReq, self.thievingReq }
  self.questReqs = { self.restlessGhostReq }
  self.generalReqs = { self.moryReq }

  self.inFenkCastle0 = ZoneRequirement:new(self.fenkCastle0)
  self.inFenkCastle1 = ZoneRequirement:new(self.fenkCastle1)
  self.inFenkCastle2 = ZoneRequirement:new(self.fenkCastle2)
  self.inCanifisTavern = ZoneRequirement:new(self.canifisTavern)
  self.inFenkCave = ZoneRequirement:new(self.fenkCave)
  self.inFenkGrave = ZoneRequirement:new(self.fenkGrave)

  self.obsidianAmulet = ItemRequirement:new("Obsidian amulet", id.Obj.FENK_OBSIDIAN_AMULET, 1):setHighlightInInventory(true)
  self.marbleAmulet = ItemRequirement:new("Marble amulet", id.Obj.FENK_MARBLE_AMULET, 1):setHighlightInInventory(true)
  self.starAmulet = ItemRequirement:new("Star amulet", id.Obj.FENK_STAR_AMULET, 1):setHighlightInInventory(true)
  self.decapitatedHeadEmpty = ItemRequirement:new("Decapitated head", id.Obj.FENK_HEAD_EMPTY):setHighlightInInventory(true)
  self.decapitatedHeadFull = ItemRequirement:new("Decapitated head", id.Obj.FENK_HEAD_FULL):setHighlightInInventory(true)
  self.hasHeadVariant = Logic.OR(self.decapitatedHeadEmpty, self.decapitatedHeadFull)
  self.pickledBrain = ItemRequirement:new("Pickled brain", id.Obj.FENK_BRAIN):setHighlightInInventory(true)
  self.fenkMausoleumKey = ItemRequirement:new("Cavern key", id.Obj.FENK_MAUSOLEUM_KEY)
  self.torso = ItemRequirement:new("Torso", id.Obj.FENK_TORSO)
  self.arms = ItemRequirement:new("Arms", id.Obj.FENK_ARMS)
  self.legs = ItemRequirement:new("Legs", id.Obj.FENK_LEGS)
  self.hasBodyParts = Logic.AND(self.torso, self.arms, self.legs)
  self.hasFullBody = Logic.AND(self.hasBodyParts, self.decapitatedHeadFull)
  self.shedKey = ItemRequirement:new("Shed key", id.Obj.FENK_SHED_KEY)
  self.brush0 = ItemRequirement:new("Garden brush", id.Obj.FENK_BRUSH0):setHighlightInInventory(true)
  self.brush1 = ItemRequirement:new("Garden brush", id.Obj.FENK_BRUSH1):setHighlightInInventory(true)
  self.brush2 = ItemRequirement:new("Garden brush", id.Obj.FENK_BRUSH2):setHighlightInInventory(true)
  self.brush3 = ItemRequirement:new("Garden brush", id.Obj.FENK_BRUSH3):setHighlightInInventory(true)
  self.anyIncompleteBrush = ItemRequirement:new("Garden brush", { id.Obj.FENK_BRUSH0, id.Obj.FENK_BRUSH1, id.Obj.FENK_BRUSH2 })
    :setHighlightInInventory(true)
  self.cane = ItemRequirement:new("Garden cane", id.Obj.FENK_CANE):setHighlightInInventory(true)
  self.cane2 = ItemRequirement:new("Garden cane", id.Obj.FENK_CANE, 2)
  self.cane3 = ItemRequirement:new("Garden cane", id.Obj.FENK_CANE, 3)
  self.conductorMould = ItemRequirement:new("Conductor mould", id.Obj.FENK_LIGHTNING_MOULD)
  self.conductor = ItemRequirement:new("Conductor", id.Obj.FENK_CONDUCTOR)

  self.fenkMausoleumKeyOnGround = GroundItemRequirement:new(id.Obj.FENK_MAUSOLEUM_KEY)

  self.spokenToGardener = VarRequirement:new("FENK_SPOKEN_TO_GARDENER", 1, "==")
  self.gardenerFollowing = VarRequirement:new("FENK_GARDENER_DIRECTIONS", 1, "==")
  self.coffin = VarRequirement:new("FENK_COFFIN", 1, "==")
  self.cavernUnlocked = VarRequirement:new("FENK_UNLOCKED_CAVERN", 1, "==")
  self.shedUnlocked = VarRequirement:new("FENK_UNLOCKED_SHED", 1, "==")

  self.hasFenkMausoleumKeyAccessible = Logic.OR(self.fenkMausoleumKey, self.fenkMausoleumKeyOnGround)
  self.shedIsAccessible = Logic.OR(self.shedKey, self.shedUnlocked)
  self.hasAnyBrush = Logic.OR(self.brush0, self.brush1, self.brush2, self.brush3)
  self.hasAbilityToCraftExtendedBrush =
    Logic.OR(Logic.AND(self.cane3, self.brush0), Logic.AND(self.cane2, self.brush1), Logic.AND(self.cane, self.brush2))
end

---@return Requirement[]
function CreatureOfFenkenstrain:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function CreatureOfFenkenstrain:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function CreatureOfFenkenstrain:getSkillRequirements() return self.skillReqs end

---@return Requirement[]
function CreatureOfFenkenstrain:getCombatRequirements() return self.combatReqs end

---@return Requirement[]
function CreatureOfFenkenstrain:getQuestRequirements() return self.questReqs end

---@return Requirement[]
function CreatureOfFenkenstrain:getGeneralRequirements() return self.generalReqs end

---@return nil
function CreatureOfFenkenstrain:setupSteps()
  -- Gravedigging
  self.startQuest =
    NpcStep:new(self, "Talk to Dr. Fenkenstrain at his castle to the north-east of Canifis.", id.NPC.FENK_FENKENSTRAIN, FENK_FLOOR0)
      :addDialogStep("Accept Quest", "Braindead.", "Grave-digging.")
  self.goUpstairs = LocStep:new(self, "Go upstairs with the west staircase.", id.Loc.FENK_STAIRS_LV1, FENK_FLOOR0)
    :addCoords(wp(3537, 3551, 0))
  self.readEastBookcase = LocStep:new(self, "Read from the bookcase in the eastern room.", id.Loc.FENK_BOOKCASE, FENK_FLOOR1)
    :addCoords(wp(3555, 3558, 1))
    :addDialogStep("Handy Maggot Avoidance Techniques")
  self.readWestBookcase = LocStep:new(self, "Read from the bookcase in the western room.", id.Loc.FENK_BOOKCASE, FENK_FLOOR1)
    :addCoords(wp(3542, 3558, 1))
    :addDialogStep("The Joy of Gravedigging")
  self.craftStarAmulet = DetailedStep:new(self, "Use the marble amulet on the obsidian amulet in your inventory to make a star amulet.")
    :addRequirements({ self.marbleAmulet, self.obsidianAmulet })

  -- Decapitated head
  self.goDownstairs = LocStep:new(self, "Go downstairs with the either staircase.", id.Loc.FENK_STAIRS_LV1_TOP, FENK_FLOOR1)
    :allowMultipleHighlights(true)
  self.speakToGardener = NpcStep:new(self, "Talk to the gardener and ask about his head.", {
    id.NPC.FENK_GARDENER_MULTI_2,
  }, FENK_FLOOR0):addDialogStep("What happened to your head?")

  self.acquireDecapitatedHead =
    LocStep:new(self, "Dig at the grave to receive the gardener's decapitated head.", id.Loc.FENK_GRAVE_POOR, wp(3608, 3491, 0))
      :addCoords(wp(3608, 3491, 0))

  self.acquirePickledBrain = ObjStep:new(
    self,
    "Go to Canifis tavern, and telegrab the pickled brain, or take it from the table for 50 gp.",
    id.Obj.FENK_BRAIN,
    wp(3494, 3479, 0)
  ):addDialogStep("I'll buy one")

  self.craftHead = DetailedStep:new(self, "Place the pickled brain into the decapitated head.")
    :addRequirements({ self.pickledBrain, self.decapitatedHeadEmpty })

  -- Arms, legs, and torso
  self.useStarAmuletOnMemorial = LocStep:new(self, "Use your star amulet on the eastern memorial.", id.Loc.FENK_COFFIN, FENK_COFFIN)
    :addCoords(FENK_COFFIN)
    :addIcon(id.Obj.FENK_STAR_AMULET)
    :addRequirements({ self.starAmulet })

  self.enterFenkDungeon = LocStep:new(self, "Push the memorial to enter Fenkenstrain's dungeon.", id.Loc.FENK_COFFIN, FENK_COFFIN)
    :addCoords(FENK_COFFIN)

  self.killExperiment = NpcStep:new(
    self,
    "Kill an experiment with a wolf's body and woman's head, and pick up the cavern key.",
    id.NPC.FENK_EXPERIMENT_1,
    wp(3555, 9929, 0)
  )

  self.pickupMausoleumKey = ObjStep:new(self, "Pick up the cavern key.", id.Obj.FENK_MAUSOLEUM_KEY, wp(3555, 9929, 0))

  self.enterMausoleum = LocStep:new(self, "Continue north-west and open the entrance.", id.Loc.FENK_MAUSOLEUM_DOOR, wp(3510, 9957, 0))

  self.climbMausoleumLadder = LocStep:new(self, "Climb the ladder.", id.Loc.LADDER_FROM_CELLAR_DIRECTIONAL, wp(3504, 9970, 0))

  self.obtainTorso = LocStep:new(self, "Right-click dig at the marked grave to obtain the torso.", id.Loc.FENK_GRAVE, wp(3502, 3576, 0))
    :addCoords(wp(3502, 3576, 0))

  self.obtainArms = LocStep:new(self, "Right-click dig at the marked grave to obtain the arms.", id.Loc.FENK_GRAVE, wp(3504, 3577, 0))
    :addCoords(wp(3504, 3577, 0))

  self.obtainLegs = LocStep:new(self, "Right-click dig at the marked grave to obtain the legs.", id.Loc.FENK_GRAVE, wp(3506, 3576, 0))
    :addCoords(wp(3506, 3576, 0))

  -- Lightning

  self.talkToDoc = NpcStep
    :new(self, "Teleport to Canifis, and talk to Dr. Fenkenstrain in his castle.", id.NPC.FENK_FENKENSTRAIN, FENK_FLOOR0)
    :addDialogStep("I have some body parts for you.")

  self.talkToDocAgain =
    NpcStep:new(self, "Talk to Dr. Fenkenstrain again to turn in the needle and thread.", id.NPC.FENK_FENKENSTRAIN, FENK_FLOOR0)

  self.obtainShedKey = NpcStep:new(self, "Talk to the gardener ghost with your Ghostspeak amulet equipped to get the shed key.", {
    id.NPC.FENK_GARDENER_MULTI_2,
  }, FENK_FLOOR0):addDialogStep("Do you know where the key to the shed is?")

  self.enterTheShed = LocStep:new(
    self,
    "Enter the shed, and search the cupboard for a garden brush.",
    { id.Loc.FENK_BROOMCUPBOARD, id.Loc.FENK_BROOMCUPBOARD_OPEN }
  )

  self.takeCanes = LocStep:new(self, "Take 3 garden canes from the pile.", id.Loc.FENK_CANEPILE, FENK_FLOOR0)

  self.craftExtendedBrush = DetailedStep:new(self, "Use the garden canes on the brush for an extended brush.")
    :addRequirements({ self.cane, self.anyIncompleteBrush })

  self.goUpWestStairs = LocStep:new(self, "Go up the western stairs.", id.Loc.FENK_STAIRS_LV1, FENK_FLOOR0):addCoords(wp(3537, 3551, 0))

  self.obtainConductorMould =
    LocStep:new(self, "Use the extended brush on the fireplace to obtain a conductor mould.", id.Loc.FENK_FIREPLACE, FENK_FLOOR1)
      :addCoords(wp(3544, 3555, 1))
      :addIcon(id.Obj.FENK_BRUSH3)

  self.smeltConductor =
    LocStep:new(self, "At any furnace, craft the conductor with a silver bar. Be sure to only craft one.", id.Loc.SMITHING_HUMAN_FURNACE)

  self.goUpEitherStairs = LocStep
    :new(self, "Return to Fenkenstrain Castle, and go up either set of stairs.", id.Loc.FENK_STAIRS_LV1, FENK_FLOOR0)
    :allowMultipleHighlights(true)

  self.goUpCastleLadder = LocStep:new(self, "Go up the ladder in the southern room.", id.Loc.LADDER, FENK_FLOOR1)
    :addCoords(wp(3548, 3539, 1))

  self.placeConductor = LocStep:new(self, "Repair the lightning conductor.", id.Loc.FENK_CONDUCTOR_BROKEN, FENK_FLOOR2)

  -- Lord Rologarth
  self.goDownCastleLadder = LocStep:new(self, "Go down the ladder.", id.Loc.LADDERTOP, FENK_FLOOR2):addCoords(wp(3548, 3539, 2))

  self.goDownEitherStairs = LocStep:new(self, "Go down either set of stairs.", id.Loc.FENK_STAIRS_LV1_TOP, FENK_FLOOR1)
    :allowMultipleHighlights(true)

  self.talkToDocAgainAgain = NpcStep:new(self, "Talk to Dr. Fenkenstrain.", id.NPC.FENK_FENKENSTRAIN, FENK_FLOOR0)

  self.goUpEitherStairsAgain = LocStep:new(self, "Go up either set of stairs.", id.Loc.FENK_STAIRS_LV1, FENK_FLOOR0)
    :allowMultipleHighlights(true)

  self.goUpCentralLadder = LocStep:new(self, "Go up the ladder in the central room.", id.Loc.LADDER, FENK_FLOOR1)
    :addCoords(wp(3548, 3554, 1))

  self.talkToMonster = NpcStep:new(self, "Talk to Fenkenstrain's Monster.", id.NPC.FENK_CREATURE, FENK_FLOOR2)

  self.goDownCentralLadder = LocStep:new(self, "Go down the ladder.", id.Loc.LADDERTOP, FENK_FLOOR2):addCoords(wp(3548, 3554, 2))

  self.goBackDownEitherStairs = LocStep:new(self, "Go down either set of stairs.", id.Loc.FENK_STAIRS_LV1_TOP, FENK_FLOOR1)
    :allowMultipleHighlights(true)

  self.pickpocketDoc = NpcStep:new(self, "Pickpocket Dr. Fenkenstrain.", id.NPC.FENK_FENKENSTRAIN, FENK_FLOOR0)

  self.stage6 = ConditionalStep:new(self, self.goDownCentralLadder)
    :addStep(self.inFenkCastle1, self.goBackDownEitherStairs)
    :addStep(self.inFenkCastle0, self.pickpocketDoc)

  self.stage5 = ConditionalStep:new(self, self.goUpEitherStairsAgain)
    :addStep(self.inFenkCastle1, self.goUpCentralLadder)
    :addStep(self.inFenkCastle2, self.talkToMonster)

  self.stage4 = ConditionalStep:new(self, self.talkToDocAgainAgain)
    :addStep(self.inFenkCastle2, self.goDownCastleLadder)
    :addStep(self.inFenkCastle1, self.goDownEitherStairs)

  self.stage3 = ConditionalStep:new(self, self.obtainShedKey)
    :addStep(Logic.AND(self.shedIsAccessible, Logic.NOT(self.hasAnyBrush)), self.enterTheShed)
    :addStep(Logic.AND(self.hasAnyBrush, Logic.NOT(self.hasAbilityToCraftExtendedBrush), Logic.NOT(self.brush3)), self.takeCanes)
    :addStep(self.hasAbilityToCraftExtendedBrush, self.craftExtendedBrush)
    :addStep(Logic.AND(self.brush3, Logic.NOT(self.conductorMould), Logic.NOT(self.inFenkCastle1)), self.goUpWestStairs)
    :addStep(Logic.AND(self.brush3, self.inFenkCastle1, Logic.NOT(self.conductorMould)), self.obtainConductorMould)
    :addStep(Logic.AND(self.conductorMould, Logic.NOT(self.conductor)), self.smeltConductor)
    :addStep(Logic.AND(self.conductor, Logic.NOT(self.inFenkCastle1), Logic.NOT(self.inFenkCastle2)), self.goUpEitherStairs)
    :addStep(Logic.AND(self.conductor, self.inFenkCastle1), self.goUpCastleLadder)
    :addStep(Logic.AND(self.conductor, self.inFenkCastle2), self.placeConductor)

  self.stage1 = ConditionalStep:new(self, self.goUpstairs)
    :addStep(
      Logic.AND(self.inFenkCastle1, Logic.NOT(self.marbleAmulet), Logic.NOT(self.starAmulet), Logic.NOT(self.coffin)),
      self.readWestBookcase
    )
    :addStep(
      Logic.AND(self.inFenkCastle1, Logic.NOT(self.obsidianAmulet), Logic.NOT(self.starAmulet), Logic.NOT(self.coffin)),
      self.readEastBookcase
    )
    :addStep(Logic.AND(self.marbleAmulet, self.obsidianAmulet, Logic.NOT(self.starAmulet), Logic.NOT(self.coffin)), self.craftStarAmulet)
    :addStep(Logic.AND(Logic.NOT(self.starAmulet), Logic.NOT(self.coffin)), self.goUpstairs)
    :addStep(Logic.AND(self.inFenkCastle1, self.starAmulet, Logic.NOT(self.coffin)), self.goDownstairs)
    :addStep(
      Logic.AND(
        self.inFenkCastle0,
        self.starAmulet,
        Logic.OR(
          Logic.NOT(self.spokenToGardener),
          Logic.AND(self.spokenToGardener, Logic.NOT(self.hasHeadVariant), Logic.NOT(self.gardenerFollowing))
        ),
        Logic.NOT(self.decapitatedHeadEmpty),
        Logic.NOT(self.decapitatedHeadFull)
      ),
      self.speakToGardener
    )
    :addStep(self.gardenerFollowing, self.acquireDecapitatedHead)
    :addStep(Logic.AND(self.decapitatedHeadEmpty, Logic.NOT(self.pickledBrain)), self.acquirePickledBrain)
    :addStep(Logic.AND(self.decapitatedHeadEmpty, self.pickledBrain), self.craftHead)
    :addStep(Logic.AND(self.decapitatedHeadFull, Logic.NOT(self.coffin)), self.useStarAmuletOnMemorial)
    :addStep(
      Logic.AND(self.coffin, Logic.NOT(self.inFenkCave), Logic.NOT(self.inFenkGrave), Logic.NOT(self.hasBodyParts)),
      self.enterFenkDungeon
    )
    :addStep(Logic.AND(self.inFenkCave, Logic.NOT(self.hasFenkMausoleumKeyAccessible), Logic.NOT(self.cavernUnlocked)), self.killExperiment)
    :addStep(
      Logic.AND(self.inFenkCave, Logic.NOT(self.fenkMausoleumKey), self.fenkMausoleumKeyOnGround, Logic.NOT(self.cavernUnlocked)),
      self.pickupMausoleumKey
    )
    :addStep(Logic.AND(self.inFenkCave, self.fenkMausoleumKey), self.enterMausoleum)
    :addStep(Logic.AND(self.inFenkCave, self.cavernUnlocked), self.climbMausoleumLadder)
    :addStep(Logic.AND(self.inFenkGrave, Logic.NOT(self.torso)), self.obtainTorso)
    :addStep(Logic.AND(self.inFenkGrave, Logic.NOT(self.arms)), self.obtainArms)
    :addStep(Logic.AND(self.inFenkGrave, Logic.NOT(self.legs)), self.obtainLegs)
    :addStep(Logic.AND(self.hasBodyParts), self.talkToDoc)
end

---@return table<integer, Step>
function CreatureOfFenkenstrain:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.stage1,
    [2] = self.talkToDocAgain,
    [3] = self.stage3,
    [4] = self.stage4,
    [5] = self.stage5,
    [6] = self.stage6,
  }
end

---@return Section[]
function CreatureOfFenkenstrain:getSections()
  return {
    Section:new("Gravedigger", {
      self.startQuest,
      self.goUpstairs,
      self.readWestBookcase,
      self.readEastBookcase,
      self.craftStarAmulet,
    }),
    Section:new("Decapitated head", { self.goDownstairs, self.speakToGardener, self.acquireDecapitatedHead }, { self.amuletOfGhostspeak }),
    Section:new("Pickled brain", { self.acquirePickledBrain, self.craftHead }, { self.coins50OrTelegrabRunes }),
    Section:new("Arms, legs, and torso", {
      self.useStarAmuletOnMemorial,
      self.enterFenkDungeon,
      self.killExperiment,
      self.pickupMausoleumKey,
      self.enterMausoleum,
      self.climbMausoleumLadder,
      self.obtainTorso,
      self.obtainArms,
      self.obtainLegs,
    }, { self.starAmulet }, { self.combatGear, self.food }),

    Section:new("Lightning", {
      self.talkToDoc,
      self.talkToDocAgain,
      self.obtainShedKey,
      self.enterTheShed,
      self.takeCanes,
      self.craftExtendedBrush,
      self.goUpWestStairs,
      self.obtainConductorMould,
      self.smeltConductor,
      self.goUpEitherStairs,
      self.goUpCastleLadder,
      self.placeConductor,
    }, {
      self.decapitatedHeadFull,
      self.arms,
      self.torso,
      self.legs,
      self.needle,
      self.thread,
      self.bronzeWire,
      self.silverBar,
      self.amuletOfGhostspeak,
    }),

    Section:new("Lord Rologarth", {
      self.goDownCastleLadder,
      self.goDownEitherStairs,
      self.talkToDocAgainAgain,
      self.goUpEitherStairsAgain,
      self.goUpCentralLadder,
      self.talkToMonster,
      self.goDownCentralLadder,
      self.goBackDownEitherStairs,
      self.pickpocketDoc,
    }),
  }
end

--return Reward[]
function CreatureOfFenkenstrain:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.THIEVING, 1000),
    Reward:item("Ring of charos", 1, id.Obj.RING_OF_CHAROS),
    Reward:new("Access to the Experiment cave", "UNLOCK"),
  }
end

return CreatureOfFenkenstrain
