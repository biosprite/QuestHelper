local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")

local Combat = require("src/requirements/combat")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local Coords = require("src/coords")
local QuestHelper = require("src/core/helpers/quest")
local Section = require("src/section")

local Zone = Coords.Zone
local wp = Coords.worldPoint

local GUILDMASTER = wp(3190, 3360, 0)
local OZIACH = wp(3068, 3517, 0)
local ORACLE = wp(3014, 3501, 0)
local NED_DRAYNOR = wp(3098, 3257, 0)
local KLARENSE = wp(3044, 3203, 0)
local WORMBRAIN = wp(3014, 3189, 0)
local DUKE = wp(3210, 3220, 1)

local MAGIC_DOOR = wp(3050, 9840, 0)
local THALZAR_CHEST = wp(3057, 9841, 0)
local MINE_LADDER = wp(3019, 3450, 0)
local MAZE_ENTRANCE = wp(2936, 3246, 0)
local MAZE_DOOR = wp(2912, 9584, 0)
local DAMAGED_DECK = wp(3048, 3210, 0)
local NED_AT_SHIP = wp(3051, 3207, 0)
local NED_ON_SHIP = { id.NPC.DRAGONSLAYER_NED_ON_SHIP, id.NPC.DRAGONSLAYER_NED_APPEARANCE }
local DAMAGED_DECK_LOCS = { id.Loc.SHIPS_2012_DRAGON_SHIP_STERN_DAMAGED_MULTI, id.Loc.SHIPS_2012_DRAGON_SHIP_STERN_DAMAGED_OP }
local SECRET_DOOR = wp(2836, 9600, 0)
local CRANDOR_HOLE = wp(2834, 3256, 0)
local VOLCANO = wp(2857, 3169, 0)
local STALAGMITE = wp(2846, 9635, 0)
local ELVARG = wp(2855, 9637, 0)

---@class DragonSlayer : QuestHelper
local DragonSlayer = QuestHelper:new("Dragon Slayer", "DRAGON_SLAYER")

function DragonSlayer:setupRequirements()
  self.silk = ItemRequirement:new("Silk", id.Obj.SILK)
  self.lobsterPot = ItemRequirement:new("Lobster pot", id.Obj.LOBSTER_POT)
  self.unfiredBowl = ItemRequirement:new("Unfired bowl", id.Obj.BOWL_UNFIRED)
  self.mindBomb = ItemRequirement:new("Wizard's mind bomb", id.Obj.WIZARDS_MIND_BOMB)

  self.silkToUse = ItemRequirement:new("Silk", id.Obj.SILK):setHighlightInInventory(true)
  self.lobsterPotToUse = ItemRequirement:new("Lobster pot", id.Obj.LOBSTER_POT):setHighlightInInventory(true)
  self.unfiredBowlToUse = ItemRequirement:new("Unfired bowl", id.Obj.BOWL_UNFIRED):setHighlightInInventory(true)
  self.mindBombToUse = ItemRequirement:new("Wizard's mind bomb", id.Obj.WIZARDS_MIND_BOMB):setHighlightInInventory(true)

  self.mazeKey = ItemRequirement:new("Maze key", id.Obj.MELZARKEY)
  self.redKey = ItemRequirement:new("Red key", id.Obj.REDKEY)
  self.orangeKey = ItemRequirement:new("Orange key", id.Obj.ORANGEKEY)
  self.yellowKey = ItemRequirement:new("Yellow key", id.Obj.YELLOWKEY)
  self.blueKey = ItemRequirement:new("Blue key", id.Obj.BLUEKEY)
  self.magentaKey = ItemRequirement:new("Magenta key", id.Obj.MAGENTAKEY)
  self.greenKey = ItemRequirement:new("Green key", id.Obj.GREENKEY)

  self.mapPart1 = ItemRequirement:new("Map part", id.Obj.MAPPART1)
  self.mapPart2 = ItemRequirement:new("Map part", id.Obj.MAPPART2)
  self.mapPart3 = ItemRequirement:new("Map part", id.Obj.MAPPART3)
  self.mapPart1ToUse = ItemRequirement:new("Map part", id.Obj.MAPPART1):setHighlightInInventory(true)
  self.mapPart2ToUse = ItemRequirement:new("Map part", id.Obj.MAPPART2):setHighlightInInventory(true)
  self.mapPart3ToUse = ItemRequirement:new("Map part", id.Obj.MAPPART3):setHighlightInInventory(true)
  self.crandorMap = ItemRequirement:new("Crandor map", id.Obj.DRAGONMAP)

  self.shield = ItemRequirement:new("Anti-dragon shield", id.Obj.ANTIDRAGONBREATHSHIELD):includeWorn()

  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.planks = ItemRequirement:new("Planks", id.Obj.WOODPLANK, 3)
  self.nails90 = ItemRequirement:new("Steel nails", id.Obj.NAILS, 90)
  self.boatCoins = ItemRequirement:new("Coins", id.Obj.COINS, 2000):includeMoneyPouch()

  self.combatGear = Requirement:new("Your best combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food")
  self.lozarPayment = Requirement:new("Either 33 Magic for Telegrab and a ranged or magic weapon, or 10,000 coins")

  self.itemReqs = {
    self.silk,
    self.lobsterPot,
    self.unfiredBowl,
    self.mindBomb,
    self.hammer,
    self.planks,
    self.nails90,
    self.boatCoins,
    self.shield,
    self.combatGear,
    self.food,
    self.lozarPayment,
  }
end

function DragonSlayer:setupZones()
  self.dwarvenMines = Zone:new(wp(2960, 9696, 0), wp(3062, 9854, 0))
  self.lumbridgeFirstFloor = Zone:new(wp(3203, 3206, 1), wp(3217, 3231, 1))

  -- RS3 moved the tower's floors underground: every room is the old-school one shifted by
  -- x -29, z +6336 (the rat rooms and key door were captured; the floors above are derived).
  self.ratRooms = {
    Zone:new(wp(2897, 9579, 0), wp(2908, 9590, 0)),
    Zone:new(wp(2901, 9591, 0), wp(2908, 9593, 0)),
    Zone:new(wp(2909, 9582, 0), wp(2911, 9586, 0)),
  }
  self.ratLadderRooms = {
    Zone:new(wp(2893, 9587, 0), wp(2896, 9591, 0)),
    Zone:new(wp(2894, 9591, 0), wp(2900, 9593, 0)),
  }
  self.ghostRooms = {
    Zone:new(wp(2897, 9583, 1), wp(2901, 9593, 1)),
    Zone:new(wp(2892, 9586, 1), wp(2896, 9593, 1)),
  }
  self.ghostLadderRooms = {
    Zone:new(wp(2902, 9588, 1), wp(2907, 9590, 1)),
    Zone:new(wp(2904, 9591, 1), wp(2907, 9592, 1)),
  }
  self.skeletonRooms = {
    Zone:new(wp(2893, 9586, 2), wp(2903, 9588, 2)),
    Zone:new(wp(2892, 9589, 2), wp(2906, 9593, 2)),
  }
  self.skeletonLadderRooms = {
    Zone:new(wp(2893, 9575, 2), wp(2896, 9585, 2)),
    Zone:new(wp(2897, 9573, 2), wp(2911, 9577, 2)),
    Zone:new(wp(2907, 9578, 2), wp(2911, 9579, 2)),
  }
  self.ladderRoom = Zone:new(wp(2908, 9573, 1), wp(2911, 9577, 1))
  self.basementEntryRooms = {
    Zone:new(wp(2908, 9573, 0), wp(2911, 9581, 0)),
    Zone:new(wp(2903, 9576, 0), wp(2907, 9578, 0)),
  }
  self.zombieRoom = Zone:new(wp(2931, 9639, 0), wp(2933, 9644, 0))
  self.melzarRooms = {
    Zone:new(wp(2927, 9643, 0), wp(2930, 9651, 0)),
    Zone:new(wp(2931, 9646, 0), wp(2931, 9651, 0)),
  }
  self.demonRooms = {
    Zone:new(wp(2924, 9652, 0), wp(2933, 9655, 0)),
    Zone:new(wp(2933, 9647, 0), wp(2934, 9658, 0)),
    -- RS3 extends the room east: the demon spawns at 2935,9651 and it is walkable out to x 2938.
    Zone:new(wp(2935, 9647, 0), wp(2941, 9655, 0)),
  }
  self.chestRooms = {
    Zone:new(wp(2924, 9656, 0), wp(2942, 9656, 0)),
    Zone:new(wp(2926, 9657, 0), wp(2942, 9657, 0)),
  }
  -- The tower entrance drops you in a hall underground; the key door is at its west end.
  self.mazeEntryHall = Zone:new(wp(2913, 9580, 0), wp(2926, 9588, 0))
  self.melzarsMaze = Zone:new(wp(2890, 9570, 0), wp(2942, 9658, 0))

  self.crandorIsland = Zone:new(wp(2810, 3228, 0), wp(2867, 3312, 0))
  self.crandorDungeon = Zone:new(wp(2821, 9600, 0), wp(2872, 9663, 0))
  self.karamjaDungeon = Zone:new(wp(2827, 9547, 0), wp(2867, 9599, 0))
  self.elvargLair = Zone:new(wp(2846, 9625, 0), wp(2867, 9651, 0))
end

function DragonSlayer:setupConditions()
  self.toldSecret = VarRequirement:new("DRAGONSLAYER_SECRET_TOLD", 1, nil, "VarPlayer", "The Oracle told you the secret")
  self.usedSilk = VarRequirement:new("DRAGONSLAYER_USED_SILK", 1, nil, "VarPlayer", "Used the silk on the door")
  self.usedPot = VarRequirement:new("DRAGONSLAYER_USED_LOBSTER_POT", 1, nil, "VarPlayer", "Used the lobster pot on the door")
  self.usedBowl = VarRequirement:new("DRAGONSLAYER_USED_BOWL_UNFIRED", 1, nil, "VarPlayer", "Used the unfired bowl on the door")
  self.usedBomb = VarRequirement:new("DRAGONSLAYER_USED_WIZARDS_MIND_BOMB", 1, nil, "VarPlayer", "Used the mind bomb on the door")

  self.shipFixed = VarRequirement:new("DRAGONSLAYER_SHIP_FULLYFIXED", 1, nil, "VarPlayer", "The ship is repaired")
  self.foundSecretDoor = VarRequirement:new("DRAGONSLAYER_CRANDOR_FOUND_SECRET_DOOR", 1, nil, "VarPlayer", "Unlocked the Crandor shortcut")

  -- Oziach sets all five INSTRUCTIONS_* bits (DRAGONQUESTVAR 0 -> 0xF800), so a set bit means
  -- the question is still to ask, and a 0 bit means it has been asked.
  self.askedShield = VarRequirement:new("DRAGONSLAYER_INSTRUCTIONS_SHIELD", 0, nil, "VarPlayer", "Asked about the dragon's breath")
  self.askedMelzar = VarRequirement:new("DRAGONSLAYER_INSTRUCTIONS_MELZAR", 0, nil, "VarPlayer", "Asked about Melzar's map piece")
  self.askedThalzar = VarRequirement:new("DRAGONSLAYER_INSTRUCTIONS_ORACLE", 0, nil, "VarPlayer", "Asked about Thalzar's map piece")
  self.askedLozar = VarRequirement:new("DRAGONSLAYER_INSTRUCTIONS_WORMBRAIN", 0, nil, "VarPlayer", "Asked about Lozar's map piece")
  self.askedShip = VarRequirement:new("DRAGONSLAYER_INSTRUCTIONS_SHIP", 0, nil, "VarPlayer", "Asked where to find a ship")

  -- Each door item is used up on the magic door, so stop listing it once it has been used.
  self.silk:setConditionToHide(self.usedSilk)
  self.lobsterPot:setConditionToHide(self.usedPot)
  self.unfiredBowl:setConditionToHide(self.usedBowl)
  self.mindBomb:setConditionToHide(self.usedBomb)

  self.askedEverything = Logic.AND(self.askedShield, self.askedMelzar, self.askedThalzar, self.askedLozar, self.askedShip)

  -- Thalzar's chest gives MAPPART3 (captured); Melzar's is MAPPART1 and Lozar's MAPPART2.
  self.hasThalzarPiece = Logic.OR(self.mapPart3, self.crandorMap)
  self.hasLozarPiece = Logic.OR(self.mapPart2, self.crandorMap)
  self.hasMelzarPiece = Logic.OR(self.mapPart1, self.crandorMap)
  self.hasAllPieces = Logic.AND(self.hasThalzarPiece, self.hasLozarPiece, self.hasMelzarPiece)
end

function DragonSlayer:setupSteps()
  local guildmaster = id.NPC.GUILDMASTER
  local oziach = id.NPC.OZIACH

  self.startQuest = NpcStep:new(self, "Talk to the Guildmaster in the Champions' Guild, south of Varrock.", guildmaster, GUILDMASTER)
    :addDialogStep("Can I have a quest?")

  self.talkToOziach = NpcStep:new(self, "Talk to Oziach in his house in north western Edgeville.", oziach, OZIACH)
    :addDialogStep("Can you sell me a rune platebody?")
    :addDialogStep("The Guildmaster of the Champions' Guild told me.")
    :addDialogStep("I thought you were going to give me a quest.")
    :addDialogStep("A dragon, that sounds like fun.")

  self.finishQuest = NpcStep:new(self, "Talk to Oziach in his house in north western Edgeville to finish the quest.", oziach, OZIACH)

  self:setupGuildmasterQuestions()
  self:setupThalzarPiece()
  self:setupLozarPiece()
  self:setupMelzarsMaze()
  self:setupShield()
  self:setupBoat()
  self:setupCaptain()
  self:setupCrandor()

  local gather = ConditionalStep:new(self, self.askQuestions, "Gather the three map pieces, a ship and a captain.")
  gather:addStep(Logic.AND(self.askedEverything, self.hasAllPieces, self.shield, self.shipFixed), self.getCaptain)
  gather:addStep(Logic.AND(self.askedEverything, self.hasAllPieces, self.shield), self.getBoat)
  gather:addStep(Logic.AND(self.askedEverything, self.hasAllPieces), self.getShield)
  gather:addStep(
    Logic.OR(ZoneRequirement:new(self.melzarsMaze), Logic.AND(self.askedEverything, self.hasThalzarPiece, self.hasLozarPiece)),
    self.getMelzarPiece
  )
  gather:addStep(Logic.AND(self.askedEverything, self.hasThalzarPiece), self.getLozarPiece)
  gather:addStep(self.askedEverything, self.getThalzarPiece)

  self.gather = gather
end

---@return nil
function DragonSlayer:setupGuildmasterQuestions()
  local guildmaster = id.NPC.GUILDMASTER

  ---@param question string
  ---@return NpcStep
  local function ask(question)
    return NpcStep:new(self, "Return to the Guildmaster and ask him all the available questions.", guildmaster, GUILDMASTER)
      :addDialogStep("About my quest to kill the dragon...")
      :addDialogStep("I talked to Oziach...")
      :addDialogStep(question)
  end

  self.askAboutShield = ask("How can I protect myself from the dragon's breath?")
  self.askAboutMelzar = ask("Where is Melzar's map piece?"):addDialogStep("How can I find the route to Crandor?")
  self.askAboutThalzar = ask("Where is Thalzar's map piece?"):addDialogStep("How can I find the route to Crandor?")
  self.askAboutLozar = ask("Where is Lozar's map piece?"):addDialogStep("How can I find the route to Crandor?")
  self.askAboutShip = ask("Where can I find the right ship?")

  local questions = ConditionalStep:new(self, self.askAboutShip, "Return to the Guildmaster and ask him all the available questions.")
  questions:addStep(Logic.NOT(self.askedShield), self.askAboutShield)
  questions:addStep(Logic.NOT(self.askedMelzar), self.askAboutMelzar)
  questions:addStep(Logic.NOT(self.askedThalzar), self.askAboutThalzar)
  questions:addStep(Logic.NOT(self.askedLozar), self.askAboutLozar)

  self.askQuestions = questions
end

---@return nil
function DragonSlayer:setupThalzarPiece()
  local doorItems = { self.lobsterPot, self.unfiredBowl, self.mindBomb }

  self.talkToOracle = NpcStep
    :new(self, "Talk to the Oracle on top of Ice Mountain.", id.NPC.ORACLE, ORACLE, self.silk, table.unpack(doorItems))
    :addDialogStep("I seek a piece of the map to the island of Crandor.")

  self.goIntoDwarvenMine = LocStep:new(
    self,
    "Go down the ladder in the dwarven camp to the south into the Dwarven Mines.",
    id.Loc.ICEMT_MINE_LADDER_TOP,
    MINE_LADDER,
    self.silk,
    table.unpack(doorItems)
  )

  self.useSilkOnDoor = LocStep:new(
    self,
    "Go to the north east of the Dwarven Mines and use the silk on the magic door.",
    id.Loc.DRAGON_SLAYER_QIP_MAGIC_DOOR,
    MAGIC_DOOR,
    self.silkToUse,
    table.unpack(doorItems)
  ):addIcon(id.Obj.SILK)

  self.usePotOnDoor = LocStep:new(
    self,
    "Go to the north east of the Dwarven Mines and use the lobster pot on the magic door.",
    id.Loc.DRAGON_SLAYER_QIP_MAGIC_DOOR,
    MAGIC_DOOR,
    self.lobsterPotToUse,
    self.unfiredBowl,
    self.mindBomb
  ):addIcon(id.Obj.LOBSTER_POT)

  self.useUnfiredBowlOnDoor = LocStep:new(
    self,
    "Go to the north east of the Dwarven Mines and use the unfired bowl on the magic door.",
    id.Loc.DRAGON_SLAYER_QIP_MAGIC_DOOR,
    MAGIC_DOOR,
    self.unfiredBowlToUse,
    self.mindBomb
  ):addIcon(id.Obj.BOWL_UNFIRED)

  self.useMindBombOnDoor = LocStep:new(
    self,
    "Go to the north east of the Dwarven Mines and use the wizard's mind bomb on the magic door. Be careful not to drink it.",
    id.Loc.DRAGON_SLAYER_QIP_MAGIC_DOOR,
    MAGIC_DOOR,
    self.mindBombToUse
  ):addIcon(id.Obj.WIZARDS_MIND_BOMB)

  self.searchThalzarChest =
    LocStep:new(self, "Search the chest for Thalzar's map piece.", { id.Loc.ORACLECHESTSHUT, id.Loc.ORACLECHESTOPEN }, THALZAR_CHEST)

  local inMines = ZoneRequirement:new(self.dwarvenMines)
  local doorsDone = Logic.AND(self.usedSilk, self.usedPot, self.usedBowl, self.usedBomb)

  local piece = ConditionalStep:new(self, self.talkToOracle, "Open the magic door in the Dwarven Mines for Thalzar's map piece.")
  piece:addStep(Logic.AND(doorsDone, inMines), self.searchThalzarChest)
  piece:addStep(Logic.AND(inMines, self.usedSilk, self.usedPot, self.usedBowl), self.useMindBombOnDoor)
  piece:addStep(Logic.AND(inMines, self.usedSilk, self.usedPot), self.useUnfiredBowlOnDoor)
  piece:addStep(Logic.AND(inMines, self.usedSilk), self.usePotOnDoor)
  piece:addStep(Logic.AND(self.toldSecret, inMines), self.useSilkOnDoor)
  piece:addStep(self.toldSecret, self.goIntoDwarvenMine)

  self.getThalzarPiece = piece
end

---@return nil
function DragonSlayer:setupLozarPiece()
  self.talkToWormbrain = NpcStep:new(
    self,
    "Go to Port Sarim Jail. You can either pay Wormbrain there 10,000 coins for Lozar's map piece, "
      .. "or kill him with ranged or magic and telegrab it with level 33 Magic.",
    id.NPC.WORMBRAIN,
    WORMBRAIN
  )
    :addDialogStep("I believe you've got a piece of a map that I need.")
    :addDialogStep("I suppose I could pay you for the map piece...")
    :addDialogStep("Alright then, 10,000 it is.")

  -- Killing Wormbrain drops the piece on the floor of his cell.
  self.pickUpLozarPiece = ObjStep:new(self, "Pick up Lozar's map piece.", id.Obj.MAPPART2, wp(3013, 3190, 0))

  local piece = ConditionalStep:new(self, self.talkToWormbrain, "Get Lozar's map piece from Wormbrain in Port Sarim Jail.")
  piece:addStep(GroundItemRequirement:new(id.Obj.MAPPART2), self.pickUpLozarPiece)
  self.getLozarPiece = piece
end

---@return nil
function DragonSlayer:setupMelzarsMaze()
  self.enterMelzarsMaze = LocStep:new(
    self,
    "Enter Melzar's tower north of Rimmington. Be prepared to fight multiple monsters up to a level 56 lesser demon.",
    id.Loc.MELZAR_TOWER_DOOR,
    MAZE_ENTRANCE,
    self.mazeKey,
    self.combatGear,
    self.food
  )

  self.openMazeDoor = LocStep:new(
    self,
    "Open the door at the west end of the hall with the maze key.",
    id.Loc.MELZARDOOR,
    MAZE_DOOR,
    self.mazeKey,
    self.combatGear,
    self.food
  )

  self.killRat = NpcStep:new(self, "Kill the marked zombie rat for a key.", id.NPC.DRAGONSLAYER_GIANTRAT_1_KEY, wp(2904, 9586, 0))
  self.openRedDoor = LocStep:new(self, "Go through the north west red door.", id.Loc.REDDOOR, wp(2897, 9589, 0), self.redKey)
  self.goUpRatLadder = LocStep:new(self, "Climb up the ladder.", id.Loc.LADDER, wp(2899, 9592, 0))

  self.killGhost = NpcStep:new(self, "Kill the marked ghost for a key.", id.NPC.DRAGONSLAYER_GHOST_1_KEY, wp(2898, 9589, 1))
  self.openOrangeDoor =
    LocStep:new(self, "Go through second orange door from the north.", id.Loc.ORANGEDOOR, wp(2902, 9589, 1), self.orangeKey)
  self.goUpGhostLadder = LocStep:new(self, "Climb up the ladder.", id.Loc.LADDER, wp(2905, 9590, 1))

  self.killSkeleton = NpcStep:new(self, "Kill the marked skeleton for a key.", id.NPC.DRAGONSLAYER_SKELETON_1_KEY, wp(2898, 9589, 2))
  self.openYellowDoor = LocStep:new(self, "Go through south west yellow door.", id.Loc.YELLOWDOOR, wp(2895, 9585, 2), self.yellowKey)
  self.goDownSkeletonLadder = LocStep:new(self, "Climb down the ladder.", id.Loc.LADDERTOP, wp(2911, 9576, 2))
  self.goDownLadderRoomLadder = LocStep:new(self, "Climb down again.", id.Loc.LADDERTOP, wp(2908, 9576, 1))
  self.goDownBasementEntryLadder = LocStep:new(self, "Climb down the ladder into the basement.", id.Loc.FUNLADDERTOP, wp(2903, 9576, 0))

  self.killZombie = NpcStep:new(self, "Kill the marked zombie for a key.", id.NPC.DRAGONSLAYER_ZOMBIE_1_KEY, wp(2932, 9643, 0))
  self.openBlueDoor =
    LocStep:new(self, "Go through the blue door in the north west corner.", id.Loc.BLUEDOOR, wp(2931, 9644, 0), self.blueKey)

  self.killMelzar = NpcStep:new(self, "Kill Melzar the Mad for a magenta key.", id.NPC.MELZAR_THE_MAD, wp(2929, 9649, 0), self.combatGear)
  self.openMagentaDoor = LocStep:new(self, "Go through the magenta door.", id.Loc.MAGENTADOOR, wp(2929, 9652, 0), self.magentaKey)

  self.killLesserDemon = NpcStep:new(
    self,
    "Kill the lesser demon. You can safe spot it from the spot east of the magenta door.",
    id.NPC.DRAGONSLAYER_DEMON,
    wp(2936, 9652, 0),
    self.combatGear
  )
  self.openGreenDoor = LocStep:new(self, "Go through the green door.", id.Loc.GREENDOOR, wp(2936, 9655, 0), self.greenKey)

  self.openMelzarChest = LocStep:new(self, "Open the chest and get Melzar's map part.", id.Loc.FUNCHESTSHUT, wp(2935, 9657, 0))

  -- Each guardian drops its key on the floor; point at it until it is picked up.
  self.pickUpRedKey = ObjStep:new(self, "Pick up the red key.", id.Obj.REDKEY)
  self.pickUpOrangeKey = ObjStep:new(self, "Pick up the orange key.", id.Obj.ORANGEKEY)
  self.pickUpYellowKey = ObjStep:new(self, "Pick up the yellow key.", id.Obj.YELLOWKEY)
  self.pickUpBlueKey = ObjStep:new(self, "Pick up the blue key.", id.Obj.BLUEKEY)
  self.pickUpMagentaKey = ObjStep:new(self, "Pick up the magenta key.", id.Obj.MAGENTAKEY)
  self.pickUpGreenKey = ObjStep:new(self, "Pick up the green key.", id.Obj.GREENKEY)

  local maze = ConditionalStep:new(self, self.enterMelzarsMaze, "Work through Melzar's Maze for Melzar's map piece.")
  maze:addStep(ZoneRequirement:new(self.chestRooms), self.openMelzarChest)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.demonRooms), self.greenKey), self.openGreenDoor)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.demonRooms), GroundItemRequirement:new(id.Obj.GREENKEY)), self.pickUpGreenKey)
  maze:addStep(ZoneRequirement:new(self.demonRooms), self.killLesserDemon)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.melzarRooms), self.magentaKey), self.openMagentaDoor)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.melzarRooms), GroundItemRequirement:new(id.Obj.MAGENTAKEY)), self.pickUpMagentaKey)
  maze:addStep(ZoneRequirement:new(self.melzarRooms), self.killMelzar)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.zombieRoom), self.blueKey), self.openBlueDoor)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.zombieRoom), GroundItemRequirement:new(id.Obj.BLUEKEY)), self.pickUpBlueKey)
  maze:addStep(ZoneRequirement:new(self.zombieRoom), self.killZombie)
  maze:addStep(ZoneRequirement:new(self.basementEntryRooms), self.goDownBasementEntryLadder)
  maze:addStep(ZoneRequirement:new(self.ladderRoom), self.goDownLadderRoomLadder)
  maze:addStep(ZoneRequirement:new(self.skeletonLadderRooms), self.goDownSkeletonLadder)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.skeletonRooms), self.yellowKey), self.openYellowDoor)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.skeletonRooms), GroundItemRequirement:new(id.Obj.YELLOWKEY)), self.pickUpYellowKey)
  maze:addStep(ZoneRequirement:new(self.skeletonRooms), self.killSkeleton)
  maze:addStep(ZoneRequirement:new(self.ghostLadderRooms), self.goUpGhostLadder)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.ghostRooms), self.orangeKey), self.openOrangeDoor)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.ghostRooms), GroundItemRequirement:new(id.Obj.ORANGEKEY)), self.pickUpOrangeKey)
  maze:addStep(ZoneRequirement:new(self.ghostRooms), self.killGhost)
  maze:addStep(ZoneRequirement:new(self.ratLadderRooms), self.goUpRatLadder)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.ratRooms), self.redKey), self.openRedDoor)
  maze:addStep(Logic.AND(ZoneRequirement:new(self.ratRooms), GroundItemRequirement:new(id.Obj.REDKEY)), self.pickUpRedKey)
  maze:addStep(ZoneRequirement:new(self.ratRooms), self.killRat)
  maze:addStep(ZoneRequirement:new(self.mazeEntryHall), self.openMazeDoor)

  self.getMelzarPiece = maze
end

---@return nil
function DragonSlayer:setupShield()
  self.goUpToDukeHoracio =
    LocStep:new(self, "Climb the stairs in Lumbridge Castle.", id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_BOTTOM, wp(3204, 3207, 0))

  self.talkToDukeHoracio = NpcStep:new(
    self,
    "Talk to Duke Horacio on the first floor of Lumbridge castle for the anti-dragon shield if you don't have one.",
    id.NPC.DUKE_OF_LUMBRIDGE,
    DUKE
  )
    :addDialogStep("I seek a shield that will protect me from dragonbreath.")
    :addDialogStep("Elvarg, the dragon of Crandor island!")
    :addDialogStep("Yes")
    :addDialogStep("So, are you going to give me the shield or not?")

  self.getShield = ConditionalStep:new(self, self.goUpToDukeHoracio, "Get an anti-dragon shield from Duke Horacio in Lumbridge Castle.")
  self.getShield:addStep(ZoneRequirement:new(self.lumbridgeFirstFloor), self.talkToDukeHoracio)
end

---@return nil
function DragonSlayer:setupBoat()
  self.talkToKlarense = NpcStep:new(
    self,
    "Talk to Klarense on the south Port Sarim docks and buy his boat.",
    id.NPC.KLARENSE,
    KLARENSE,
    self.boatCoins,
    self.planks,
    self.nails90,
    self.hammer
  )
    :addDialogStep("I'd like to buy her.")
    :addDialogStep("Yep, sounds good.")

  -- RS3: one repair of the damaged deck at the dock uses all 3 planks and 90 nails (DRAGONQUEST 3 -> 6).
  self.repairShip =
    LocStep:new(self, "Repair the damaged deck of your ship.", DAMAGED_DECK_LOCS, DAMAGED_DECK, self.planks, self.nails90, self.hammer)

  -- No boarding needed: once the ship is bought (DRAGONQUEST 2 -> 3) the repair is next.
  local boat = ConditionalStep:new(self, self.talkToKlarense, "Buy Klarense's ship and repair it.")
  boat:addStep(VarRequirement:new("DRAGONQUEST", 3, ">=", "VarPlayer", "Bought Klarense's ship"), self.repairShip)

  self.getBoat = boat
end

---@return nil
function DragonSlayer:setupCaptain()
  self.repairMap = DetailedStep:new(self, "Use the three map parts together to repair the map.")
    :addRequirements({ self.mapPart1ToUse, self.mapPart2ToUse, self.mapPart3ToUse })

  self.talkToNed = NpcStep:new(self, "Bring Ned your map and ask him to be your captain.", id.NPC.NED, NED_DRAYNOR, self.crandorMap)
    :addDialogStep("Talk about something else.")
    :addDialogStep("You're a sailor? Could you take me to Crandor?")

  self.getCaptain = ConditionalStep:new(self, self.repairMap, "Repair the map and bring it to Ned.")
  self.getCaptain:addStep(self.crandorMap, self.talkToNed)
end

---@return nil
function DragonSlayer:setupCrandor()
  -- RS3: no boarding; Ned waits beside the ship on the dock and sails when you talk to him.
  self.sailToCrandor = NpcStep:new(
    self,
    "Prepare to fight Elvarg (level 63). When you're ready, talk to Ned beside your ship in Port Sarim to sail to Crandor.",
    NED_ON_SHIP,
    NED_AT_SHIP,
    self.shield,
    self.combatGear,
    self.food
  ):addDialogStep("Yes, let's go!")

  self.enterCrandorHole =
    LocStep:new(self, "Go to the center of the island and go down the hole.", id.Loc.DRAGON_SLAYER_QIP_RUIN_ENTRANCE, CRANDOR_HOLE)

  self.unlockShortcut = LocStep:new(
    self,
    "Go all the way south and through the wall to unlock the shortcut to return here if needed.",
    id.Loc.DRAGONSECRETDOOR,
    SECRET_DOOR
  )

  self.returnThroughShortcut = LocStep:new(self, "Return back through the shortcut.", id.Loc.DRAGONSECRETDOOR, SECRET_DOOR)

  self.goDownIntoKaramjaVolcano = LocStep:new(
    self,
    "Prepare to fight Elvarg again, and go to the Karamja volcano and enter it.",
    id.Loc.VOLCANO_ENTRANCE,
    VOLCANO,
    self.shield,
    self.combatGear,
    self.food
  )

  -- The crash on Crandor clears SHIP_FULLYFIXED again, so the deck needs another repair before Ned will sail.
  self.repairShipAgain = LocStep:new(
    self,
    "As you did not unlock the shortcut, repair the damaged deck of your ship again.",
    DAMAGED_DECK_LOCS,
    DAMAGED_DECK,
    self.planks,
    self.nails90,
    self.hammer
  )
  self.sailAgain = NpcStep:new(
    self,
    "Talk to Ned beside your ship in Port Sarim to sail back to Crandor.",
    NED_ON_SHIP,
    NED_AT_SHIP,
    self.shield,
    self.combatGear,
    self.food
  ):addDialogStep("Yes, let's go!")

  self.repairShipAgainAndSail = ConditionalStep:new(self, self.repairShipAgain, "Repair your ship again and sail back to Crandor.")
  self.repairShipAgainAndSail:addStep(self.shipFixed, self.sailAgain)

  self.enterElvargArea =
    LocStep:new(self, "Enter Elvarg's area and kill her.", id.Loc.DRAGON_SLAYER_QIP_STALAGTITE_JUMP, STALAGMITE, self.shield)

  self.killElvarg = NpcStep:new(
    self,
    "Kill Elvarg. If she says '*ROAR*', move from the spot you were stood to avoid fire on the floor. "
      .. "When she stands on her hind legs, she will blast you with rapid magic attacks.",
    id.NPC.ELVARG,
    ELVARG,
    self.shield,
    self.combatGear
  )

  local slay = ConditionalStep:new(self, self.repairShipAgainAndSail, "Make your way to Elvarg's lair on Crandor and kill her.")
  slay:addStep(ZoneRequirement:new(self.elvargLair), self.killElvarg)
  slay:addStep(Logic.AND(ZoneRequirement:new(self.crandorDungeon), self.foundSecretDoor), self.enterElvargArea)
  slay:addStep(Logic.AND(ZoneRequirement:new(self.karamjaDungeon), self.foundSecretDoor), self.returnThroughShortcut)
  slay:addStep(ZoneRequirement:new(self.crandorDungeon), self.unlockShortcut)
  slay:addStep(ZoneRequirement:new(self.crandorIsland), self.enterCrandorHole)
  slay:addStep(self.foundSecretDoor, self.goDownIntoKaramjaVolcano)

  self.slayElvarg = slay
end

function DragonSlayer:loadSteps()
  local steps = {}

  steps[0] = self.startQuest
  steps[1] = self.talkToOziach
  steps[2] = self.gather
  steps[3] = self.gather
  steps[6] = self.gather
  steps[7] = self.sailToCrandor
  steps[8] = self.slayElvarg
  steps[9] = self.finishQuest

  return steps
end

function DragonSlayer:getRequiredItems() return self.itemReqs end

function DragonSlayer:getSkillRequirements() return {} end

function DragonSlayer:getGeneralRequirements() return { Requirement:new("33 Quest Points") } end

function DragonSlayer:getSections()
  return {
    Section:new("Starting off", { self.startQuest, self.talkToOziach, self.askQuestions }),
    Section:new("Thalzar's map piece", {
      self.talkToOracle,
      self.goIntoDwarvenMine,
      self.useSilkOnDoor,
      self.usePotOnDoor,
      self.useUnfiredBowlOnDoor,
      self.useMindBombOnDoor,
      self.searchThalzarChest,
    }, { self.silk, self.lobsterPot, self.unfiredBowl, self.mindBomb }),
    Section:new("Lozar's map piece", { self.talkToWormbrain, self.pickUpLozarPiece }, { self.lozarPayment }),
    Section:new("Melzar's map piece", {
      self.enterMelzarsMaze,
      self.openMazeDoor,
      self.killRat,
      self.pickUpRedKey,
      self.openRedDoor,
      self.goUpRatLadder,
      self.killGhost,
      self.pickUpOrangeKey,
      self.openOrangeDoor,
      self.goUpGhostLadder,
      self.killSkeleton,
      self.pickUpYellowKey,
      self.openYellowDoor,
      self.goDownSkeletonLadder,
      self.goDownLadderRoomLadder,
      self.goDownBasementEntryLadder,
      self.killZombie,
      self.pickUpBlueKey,
      self.openBlueDoor,
      self.killMelzar,
      self.pickUpMagentaKey,
      self.openMagentaDoor,
      self.killLesserDemon,
      self.pickUpGreenKey,
      self.openGreenDoor,
      self.openMelzarChest,
    }, { self.mazeKey, self.combatGear, self.food }),
    Section:new("Get an anti-dragon shield", { self.goUpToDukeHoracio, self.talkToDukeHoracio }),
    Section:new("Get a boat", { self.talkToKlarense, self.repairShip }, { self.hammer, self.planks, self.nails90, self.boatCoins }),
    Section:new("Get a captain ready", { self.repairMap, self.talkToNed }),
    Section:new("Slaying Elvarg", {
      self.sailToCrandor,
      self.enterCrandorHole,
      self.unlockShortcut,
      self.returnThroughShortcut,
      self.enterElvargArea,
      self.killElvarg,
    }, { self.combatGear, self.shield, self.food }),
    Section:new("Finish the quest", { self.finishQuest }),
  }
end

---@return CombatEncounter[]
function DragonSlayer:getCombatRequirements()
  return {
    Combat:new("Zombie rats", id.NPC.DRAGONSLAYER_GIANTRAT_1_KEY, 21),
    Combat:new("Ghosts", id.NPC.DRAGONSLAYER_GHOST_1_KEY, 35),
    Combat:new("Skeletons", id.NPC.DRAGONSLAYER_SKELETON_1_KEY, 42),
    Combat:new("Zombies", id.NPC.DRAGONSLAYER_ZOMBIE_1_KEY, 49),
    Combat:new("Melzar the Mad", id.NPC.MELZAR_THE_MAD, 56),
    Combat:new("Lesser demon (safespottable)", id.NPC.DRAGONSLAYER_DEMON, 56),
    Combat:new("Elvarg", id.NPC.ELVARG, 63),
  }
end

function DragonSlayer:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.STRENGTH, 18650),
    Reward:experience(SkillType.DEFENCE, 18650),
    Reward:new("The ability to equip a green d'hide body, rune platebody and dragon platebody"),
    Reward:new("Access to Crandor"),
    Reward:new("Access to the Corsair Cove Resource Area"),
    Reward:new("The ability to receive dragons as a Slayer task"),
  }
end

return DragonSlayer
