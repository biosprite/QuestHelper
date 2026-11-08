--[[To reset:
!setvar GOWER_QUEST_MAIN 0
!setvar GOWER_QUEST_MAIN_2 0
!setvar GOWER_QUEST_MAIN_3 0
!setvar GOWER_QUEST_TEMP 0
!setvar GOWER_HEIST_SAFE_STATE 0
!setvar GOWER_BKT_RUNE_STATE_1 0
!setvar GOWER_BKT_RUNE_STATE_2 0
!setvar GOWER_BKT_RUNE_STATE_3 0
!setvar GOWER_BKT_VERSION_ACTIVE 0
!setvar GOWER_HEIST_EXAMINE 0
!setvar GOWER_BETA_VISITED_BANKSTANDING 0
!setvar GOWER_BETA_VISITED_SAILING 0
!setvar GOWER_BETA_VISITED_RIDING 0
!setvar QUEST_GOWER_PIPE_PUZZLE 0
!setvar QUEST_GOWER_PIPE_PUZZLE_2 0
!setvar QUEST_GOWER_PIPE_PUZZLE_3 0
!setvar QUEST_GOWER_PIPE_PUZZLE_4 0
!setvar QUEST_GOWER_PIPE_PUZZLE_5 0
!setvar GOWER_ALREADY_COMPLETED 0

GOWER_QUEST_MAIN_4 also holds two God Wars Dungeon 2 varbits, so its Gower bits are reset one by one.
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Step = require("src/steps/step")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local PipeStep = require("quests/gower-quest/pipe-step")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local SailingStep = require("quests/gower-quest/sailing-step")
local Section = require("src/section")
local Settings = require("src/core/settings")
local Zone = Coords.Zone
local wp = Coords.worldPoint

-- the pipe window stays loaded and "visible" after closing; only its width drops back to 0
---@class PipeWindowOpen: Requirement
local PipeWindowOpen = setmetatable({}, Requirement)
PipeWindowOpen.__index = PipeWindowOpen

function PipeWindowOpen:_check()
  local window = ui.Interfaces:GetComponent(id.Component.GOWER_PIPE_PUZZLE__MAINMODAL_WINDOW)
  return window ~= nil and window.width > 0
end

-- with puzzle solvers off, only this hint row shows for the whole heist
---@class HeistHintStep: Step
local HeistHintStep = setmetatable({}, Step)
HeistHintStep.__index = HeistHintStep

function HeistHintStep:isVisible() return not Settings.get("solvePuzzles") and Step.isVisible(self) end

---@class Gower: QuestHelper
local Gower = QuestHelper:new("Gower Quest", "GOWER")

local andrew = id.NPC.GOWER_ANDREW_MULTI
local andrewLoc = wp(3255, 3355, 0)
local returningCrate = id.Loc.GOWER_FARM_DISC_CRATE_MULTI
local returningCrateLoc = wp(3254, 3356, 0)
local ian = id.NPC.GOWER_IAN_MULTI
local ianLoc = wp(3254, 3355, 0)
local brothers = { id.NPC.GOWER_ANDREW_MULTI, id.NPC.GOWER_IAN_MULTI, id.NPC.GOWER_PAUL_MULTI }
local brothersAtAltar = {
  id.NPC.GOWER_ANDREW_ALTAR_MULTI,
  id.NPC.GOWER_IAN_ALTAR_MULTI,
  id.NPC.GOWER_PAUL_ALTAR_MULTI,
  id.NPC.GOWER_ANDREW,
  id.NPC.GOWER_IAN,
  id.NPC.GOWER_PAUL,
}
local brothersAtAltarLoc = wp(1052, 5544, 1)
local crispy = id.NPC.GOWER_CABBAGE_RINGLEADER_MULTI
local crispyLoc = wp(3241, 3344, 0)
local thordur = id.NPC.GOWER_THORDUR
local thordurLoc = wp(1118, 5471, 0)
local lucien = id.NPC.GOWER_LUCIEN
local lucienLoc = wp(1164, 5420, 1)
local claire = id.NPC.GOWER_BANK_RECEPTIONIST
local claireLoc = wp(1051, 5483, 0)
local ernie = id.NPC.GOWER_BANK_GUARD
local ernieLoc = wp(1038, 5481, 0)
local romeo = id.NPC.GOWER_ROMEO
local romeoLoc = wp(1168, 5396, 1)
local sphenishchev = id.NPC.GOWER_BANK_PENGUIN
local sphenishchevLoc = wp(1169, 5404, 1)
local timAndCrunchy = { id.NPC.GOWER_TIM, id.NPC.GOWER_CRUNCHY }
local timAndCrunchyLoc = wp(1177, 5401, 1)
local guthix = id.NPC.GOWER_GUTHIX
local guthixLoc = wp(1189, 5399, 1)
local bartenders = { id.NPC.GOWER_PUB_BARTENDER, id.NPC.GOWER_PUB_BARTENDER_2 }
local bartenderLoc = wp(1173, 5406, 1)
local actorCabbage = id.NPC.GOWER_BANK_CABBAGE
local artist1 = id.NPC.GOWER_BANK_PATRON_1
local artist1Loc = wp(1202, 5408, 1)
local artist2 = id.NPC.GOWER_BANK_PATRON_2
local artist2Loc = wp(1177, 5411, 1)
local artist3 = id.NPC.GOWER_BANK_PATRON_3
local artist3Loc = wp(1175, 5404, 1)
local artist4 = id.NPC.GOWER_BANK_PATRON_4
local artist4Loc = wp(1167, 5407, 1)
local artist5 = id.NPC.GOWER_BANK_PATRON_5
local artist5Loc = wp(1197, 5404, 1)
local kril = id.NPC.GOWER_KRIL
local krilLoc = wp(1198, 5400, 1)
local zilyana = id.NPC.GOWER_ZILYANA
local zilyanaLoc = wp(1199, 5398, 1)
local kreearra = id.NPC.GOWER_KREEARRA
local kreearraLoc = wp(1202, 5397, 1)
local graardor = id.NPC.GOWER_GRAARDOR
local graardorLoc = wp(1202, 5401, 1)
local nex = id.NPC.GOWER_NEX
local nexLoc = wp(1206, 5401, 1)
local actorCabbageLoc = wp(1189, 5416, 1)
local steve = id.NPC.GOWER_CHAOSELEMENTAL
local steveLoc = wp(1157, 5400, 1)
local thok = id.NPC.GOWER_THOK
local thokLoc = wp(1202, 5416, 1)
local max = { id.NPC.GOWER_MAX_CORRIDOR, id.NPC.GOWER_MAX_SAILING, id.NPC.GOWER_MAX_RIDING, id.NPC.GOWER_MAX_BANKSTANDING }
local maxLoc = wp(1011, 5537, 0)
local battleships = { id.NPC.GOWER_PIRATE_1, id.NPC.GOWER_PIRATE_2 }
local titan = { id.NPC.GOWER_BLACK_KNIGHT_TITAN_MULTI, id.NPC.GOWER_BLACK_KNIGHT_TITAN_NEW }
local titanEnemy = id.NPC.GOWER_BLACK_KNIGHT_TITAN_ENEMY
local titanLoc = wp(1055, 5540, 1)

local farmCrate = id.Loc.GOWER_FARM_CRATE
local farmCrateLoc = wp(3249, 3356, 0)
local waterBarrel = id.Loc.GOWER_WATER_BARREL
local waterBarrelLoc = wp(3246, 3348, 0)
local scarecrow = id.Loc.GOWER_SCARECROW
local scarecrowLoc = wp(3240, 3345, 0)
local trough = id.Loc.GOWER_FARM_TROUGH
local troughLoc = wp(3263, 3348, 0)
local spinningWheel = id.Loc.FAI_LUMBRIDGE_SPINNING_WHEEL
local spinningWheelLoc = wp(3256, 3352, 0)
local mineLadder = id.Loc.ICEMT_MINE_LADDER_TOP
local mineLadderLoc = wp(3019, 3450, 0)
local blackHoleTable = id.Loc.GOWER_BLACK_HOLE_TABLE
local blackHoleTableLoc = wp(990, 5472, 0)
local blackHoleWall = id.Loc.GOWER_BLACK_HOLE_WALL
local blackHoleWallLoc = wp(986, 5476, 0)
local bumpyWall = id.Loc.GOWER_BLACK_HOLE_PANEL_MULTI
local bumpyWallLoc = wp(996, 5473, 0)
local cobweb = id.Loc.GOWER_BLACK_HOLE_COBWEB
local cobwebLoc = wp(995, 5476, 0)
local skullLoc = wp(995, 5475, 0)
local unusualShape = id.Loc.GOWER_BLACK_HOLE_SKELETON
local unusualShapeLoc = wp(985, 5472, 0)
local gate = id.Loc.GOWER_BLACK_HOLE_EXIT_MULTI
local gateLoc = wp(990, 5476, 0)
local spiralOrb = id.Loc.GOWER_INFINITY_INVIS_OP
local spiralOrbLoc = wp(1183, 5406, 1)
local bankPortal = id.Loc.QUEST_GOWER_PORTAL_OP_4X1_BANK
local bankPortalLoc = wp(1158, 5427, 1)
local bankExit = id.Loc.QUEST_GOWER_2016_BANK_DOOR
local bankExitLoc = wp(1064, 5482, 0)
local vaultDoor = id.Loc.GOWER_BANK_LOC
local vaultDoorLoc = wp(1037, 5480, 0)
local safe = id.Loc.GOWER_BANK_SAFE
local safeLoc = wp(1038, 5475, 0)
local pipePortal = id.Loc.QUEST_GOWER_PORTAL_OP_4X1_PIPE
local pipePortalLoc = wp(1158, 5389, 1)
local pipePanel = id.Loc.GOWER_PIPE_PUZZLE
local fixedPipePanel = id.Loc.GOWER_PIPE_PUZZLE_FIXED
local pipePanelLoc = wp(1075, 5458, 0)
local pipeExit = id.Loc.QUEST_GOWER_WALL_EXIT
local pipeExitLoc = wp(1074, 5448, 0)
local betaPortal = id.Loc.QUEST_GOWER_PORTAL_OP_4X1_BETA
local betaPortalLoc = wp(1206, 5427, 1)
local betaExit = id.Loc.GOWER_BETA_EXIT
local betaExitLoc = wp(1015, 5535, 0)
local ridingDoor = id.Loc.QUEST_GOWER_2016_BETA_ROOM_RIDING_SKILL_DOOR_CLOSED
local ridingDoorLoc = wp(1007, 5538, 0)
local unicorn = id.Loc.GOWER_ROCKING_HORSE
local unicornLoc = wp(1006, 5548, 0)
local sailingDoor = id.Loc.QUEST_GOWER_2016_BETA_ROOM_SAILING_SKILL_DOOR_CLOSED
local sailingDoorLoc = wp(992, 5532, 0)
local jetty = id.Loc.GOWER_SAILING_START
local jettyLoc = wp(992, 5526, 0)
local desertIsland = id.Loc.GOWER_DESERT_ISLAND
local bubblingWater = id.Loc.GOWER_CHEST_SPOT
local bankstandingDoor = id.Loc.QUEST_GOWER_2016_BETA_ROOM_BANK_STANDING_SKILL_DOOR_CLOSED
local bankstandingDoorLoc = wp(977, 5538, 0)
local bankAreaLoc = wp(977, 5553, 0)
local altarPortal = id.Loc.QUEST_GOWER_PORTAL_OP_4X1_ALTAR
local altarPortalLoc = wp(1206, 5389, 1)
local lifeAltar = id.Loc.GOWER_LIFE_ALTAR_MULTI
local lifeAltarLoc = wp(1055, 5544, 1)
local spotLoc = wp(2982, 9805, 0)

function Gower:setupZones()
  self.dwarvenMine = Zone:new(wp(2944, 9728, 0), wp(3071, 9855, 0))
  self.spot = Zone:new(wp(2980, 9804, 0), wp(2985, 9807, 0))
  self.blackHole = Zone:new(wp(960, 5440, 0), wp(1023, 5503, 0))
  self.whiteHole = Zone:new(wp(1088, 5440, 0), wp(1151, 5503, 0))
  self.behindTheScenes = Zone:new(wp(1152, 5376, 1), wp(1215, 5439, 1))
  self.bank = Zone:new(wp(1034, 5471, 0), wp(1065, 5496, 0))
  self.vault = Zone:new(wp(1034, 5471, 0), wp(1042, 5479, 0))
  self.pipeRoom = Zone:new(wp(1066, 5448, 0), wp(1084, 5463, 0))
  self.beta = Zone:new(wp(967, 5505, 0), wp(1023, 5560, 0))
  self.ridingRoom = Zone:new(wp(998, 5538, 0), wp(1016, 5559, 0))
  self.sailingRoom = Zone:new(wp(983, 5516, 0), wp(1001, 5532, 0))
  self.bankstandingRoom = Zone:new(wp(967, 5538, 0), wp(989, 5558, 0))
  self.bankArea = { Zone:new(wp(974, 5551, 0), wp(980, 5555, 0)), Zone:new(wp(975, 5550, 0), wp(979, 5550, 0)) }
  self.altarArea = Zone:new(wp(1039, 5530, 1), wp(1072, 5560, 1))
end

function Gower:setupRequirements()
  self.essence = ItemRequirement:new("Pure essence", id.Obj.GOWER_LIFE_RUNE_FLIP)
  self.lifeRune = ItemRequirement:new("Life rune", id.Obj.GOWER_LIFE_RUNE)
  self.sprout = ItemRequirement:new("Brussels sprout", id.Obj.GOWER_BRUSSELS_SPROUT)
  self.mounting = ItemRequirement:new("Cruciferous mounting", id.Obj.GOWER_CABBAGE_MOUNTING)
  self.root = ItemRequirement:new("Broccoli root", id.Obj.GOWER_BROCCOLI_ROOT)
  self.string = ItemRequirement:new("Broccoli string", id.Obj.GOWER_BROCCOLI_STRING)
  self.unstrungAmulet = ItemRequirement:new("Brassican amulet (unstrung)", id.Obj.GOWER_CABBAGESPEAK_AMULET_UNSTRUNG)
  self.strungAmulet = ItemRequirement:new("Brassican amulet", id.Obj.GOWER_CABBAGESPEAK_AMULET_STRUNG)
  self.amulet = ItemRequirement:new("Cabbagespeak amulet", id.Obj.GOWER_CABBAGESPEAK_AMULET)
  self.cramulet = ItemRequirement:new("Cramulet", id.Obj.CRAMULET)
  self.partyhats = ItemRequirement:new("Pink partyhat", id.Obj.GOWER_PINK_PARTYHAT)
  self.crispyCompanion = ItemRequirement:new("Crispy the cabbage", id.Obj.GOWER_CABBAGE_COMPANION)
  self.disk = ItemRequirement:new("Disk of returning", id.Obj.GOWER_DISC_OF_RETURNING)
  self.rock = ItemRequirement:new("Rock", id.Obj.GOWER_ROCK)
  self.orange = ItemRequirement:new("Orange", id.Obj.GOWER_ORANGE)
  self.smallKey = ItemRequirement:new("Small key", id.Obj.GOWER_SMALL_KEY)
  self.tinderbox = ItemRequirement:new("Tinderbox", id.Obj.GOWER_TINDERBOX)
  self.skull = ItemRequirement:new("Skull", id.Obj.GOWER_SKULL)
  self.tea = ItemRequirement:new("Cup of tea", id.Obj.CUP_OF_TEA)
  self.fragment1 = ItemRequirement:new("Life altar fragment 1", id.Obj.GOWER_LIFE_ALTAR_FRAGMENT_1)
  self.fragment2 = ItemRequirement:new("Life altar fragment 2", id.Obj.GOWER_LIFE_ALTAR_FRAGMENT_2)
  self.fragment3 = ItemRequirement:new("Life altar fragment 3", id.Obj.GOWER_LIFE_ALTAR_FRAGMENT_3)
  self.combatGear = Requirement:new("Combat gear")
  self.food = Requirement:new("Food")
  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.freeSlotsForTea = FreeInventorySlotRequirement:new(5)
  self.freeSlots2 = FreeInventorySlotRequirement:new(2)
  self.freeSlots3 = FreeInventorySlotRequirement:new(3)

  self.cramuletHasAmulet = VarRequirement:new("CRAMULET_HAS_CABBAGESPEAK", 1)
  self.cabbagespeakWorn = WornRequirement:new("Cabbagespeak amulet worn", id.Obj.GOWER_CABBAGESPEAK_AMULET)
  self.amuletWorn =
    Logic.OR(self.cabbagespeakWorn, Logic.AND(WornRequirement:new("Cramulet worn", id.Obj.CRAMULET), self.cramuletHasAmulet))
  self.handsFree = WornRequirement:except("No weapons equipped", nil, { "MAINHAND", "OFFHAND" })
  self.onBoat = WornRequirement:new("On the boat", id.Obj.GOWER_SAILING_BOAT)

  self.inDwarvenMine = ZoneRequirement:new(self.dwarvenMine)
  self.inBlackHole = ZoneRequirement:new(self.blackHole)
  self.inWhiteHole = ZoneRequirement:new(self.whiteHole)
  self.inBehindTheScenes = ZoneRequirement:new(self.behindTheScenes)
  self.inBank = ZoneRequirement:new(self.bank)
  self.inVault = ZoneRequirement:new(self.vault)
  self.inPipeRoom = ZoneRequirement:new(self.pipeRoom)
  self.inBeta = ZoneRequirement:new(self.beta)
  self.inRidingRoom = ZoneRequirement:new(self.ridingRoom)
  self.inSailingRoom = ZoneRequirement:new(self.sailingRoom)
  self.inBankstandingRoom = ZoneRequirement:new(self.bankstandingRoom)
  self.inAltarArea = ZoneRequirement:new(self.altarArea)
  self.inGowerRealm = Logic.OR(self.inWhiteHole, self.inBehindTheScenes, self.inBank, self.inPipeRoom, self.inBeta, self.inAltarArea)

  self.skullOnGround = GroundItemRequirement:new(id.Obj.GOWER_SKULL)
  self.panelOpen = VarRequirement:new("GOWER_BLACK_HOLE_PANEL_OPEN", 1)
  self.crispyIntroDone = VarRequirement:new("GOWER_BLACK_HOLE_FIRST_VISIT", 1)

  self.heistStarted = VarRequirement:new("GOWER_HEIST_MAIN", 1)
  self.heistUnderway = VarRequirement:new("GOWER_HEIST_MAIN", 2, ">=")
  self.heistAtClaire = VarRequirement:new("GOWER_HEIST_MAIN", 2)
  self.heistAtErnie = VarRequirement:new("GOWER_HEIST_MAIN", 3)
  self.heistAtVaultDoor = VarRequirement:new("GOWER_HEIST_MAIN", 4)
  self.vaultOpen = VarRequirement:new("GOWER_HEIST_MAIN", 5, ">=")
  self.safeOpen = VarRequirement:new("GOWER_HEIST_MAIN", 6, ">=")
  self.romeoToRecruit = VarRequirement:new("GOWER_HEIST_ROMEO_PROGRESS", 1)
  self.romeoNeedsAdvice = VarRequirement:new("GOWER_HEIST_ROMEO_PROGRESS", 2)
  self.romeoAdvised = VarRequirement:new("GOWER_HEIST_ROMEO_PROGRESS", 3)
  self.sphenishchevToRecruit = VarRequirement:new("GOWER_HEIST_PENGUIN_PROGRESS", 1)
  self.timToRecruit = VarRequirement:new("GOWER_HEIST_TIM_PROGRESS", 1)
  self.teaRound = VarRequirement:new("GOWER_HEIST_TIM_PROGRESS", 2)
  self.everyoneWatered = VarRequirement:new("GOWER_HEIST_TIM_PROGRESS", 3)
  self.guthixToRecruit = VarRequirement:new("GOWER_HEIST_GUTHIX_PROGRESS", 1)
  self.guthixNeedsJob = VarRequirement:new("GOWER_HEIST_GUTHIX_PROGRESS", 2)
  self.guthixHasJob = VarRequirement:new("GOWER_HEIST_GUTHIX_PROGRESS", 3)
  self.artist1Watered = VarRequirement:new("GOWER_HEIST_DRINK_1", 1)
  self.artist2Watered = VarRequirement:new("GOWER_HEIST_DRINK_2", 1)
  self.artist3Watered = VarRequirement:new("GOWER_HEIST_DRINK_3", 1)
  self.artist4Watered = VarRequirement:new("GOWER_HEIST_DRINK_4", 1)
  self.artist5Watered = VarRequirement:new("GOWER_HEIST_DRINK_5", 1)
  self.nexAsked = VarRequirement:new("GOWER_HEIST_ADVICE_1", 1)
  self.graardorAsked = VarRequirement:new("GOWER_HEIST_ADVICE_2", 1)
  self.zilyanaAsked = VarRequirement:new("GOWER_HEIST_ADVICE_3", 1)
  self.kreearraAsked = VarRequirement:new("GOWER_HEIST_ADVICE_4", 1)
  self.krilAsked = VarRequirement:new("GOWER_HEIST_ADVICE_5", 1)
  self.scouted = VarRequirement:new("GOWER_HEIST_EXAMINE", 3)
  self.claireToScout = VarRequirement:new("GOWER_HEIST_ROMEO_PROGRESS", 0)
  self.ernieToScout = VarRequirement:new("GOWER_HEIST_GUTHIX_PROGRESS", 0)
  self.vaultToScout = VarRequirement:new("GOWER_HEIST_TIM_PROGRESS", 0)

  self.steveAsked = VarRequirement:new("GOWER_LIFE_ALTAR_MISSION_PIECE_2", 1)
  self.pipesFixed = VarRequirement:new("GOWER_PIPE_PUZZLE_COMPLETE", 1)
  self.pipesOpen = PipeWindowOpen:new("Pipe window open")

  self.thokAsked = VarRequirement:new("GOWER_LIFE_ALTAR_MISSION_PIECE_3", 1)
  self.maxAsked = VarRequirement:new("GOWER_LIFE_ALTAR_MISSION_PIECE_3", 2)
  self.ridingDone = VarRequirement:new("GOWER_RIDING_PROGRESS", 1000, ">=")
  self.sailingDone = VarRequirement:new("GOWER_SAILING_PROGRESS", 1000, ">=")
  self.bankstandingDone = VarRequirement:new("GOWER_BANK_STANDING_PROGRESS", 1000, ">=")
  self.skillsDone = Logic.AND(self.ridingDone, self.sailingDone, self.bankstandingDone)
  self.titanFighting = NpcRequirement:new("Black Knight Titan is fighting", titanEnemy)
  self.callShown = WidgetRequirement:new("static", id.Component.GOWER_SKILL_PROGRESS__CORRECT_POSE, true, false)
  self.rockCalled = WidgetTextRequirement:new("static", id.Component.GOWER_SKILL_PROGRESS__CORRECT_POSE, { "Rock" }, true, false)
  self.trotCalled = WidgetTextRequirement:new("static", id.Component.GOWER_SKILL_PROGRESS__CORRECT_POSE, { "Trot" }, true, false)
  self.gallopCalled = WidgetTextRequirement:new("static", id.Component.GOWER_SKILL_PROGRESS__CORRECT_POSE, { "Gallop" }, true, false)
  self.turnCalled = WidgetTextRequirement:new("static", id.Component.GOWER_SKILL_PROGRESS__CORRECT_POSE, { "Turn" }, true, false)
  self.inRock = VarRequirement:new("GOWER_RIDING_POSE", 1)
  self.inTrot = VarRequirement:new("GOWER_RIDING_POSE", 2)
  self.inGallop = VarRequirement:new("GOWER_RIDING_POSE", 3)
  self.inTurn = VarRequirement:new("GOWER_RIDING_POSE", 4)

  self.itemRecs = { self.combatGear, self.food }
end

function Gower:setupSteps()
  self.startQuest = NpcStep
    :new(self, "Talk to any Gower brother at the cabbage farm south-east of the Varrock lodestone.", brothers, andrewLoc)
    :addDialogStep("So about that quest, then?", "Accept quest")
  self.talkToCrispy = NpcStep:new(self, "Talk to Crispy the Cabbage by the scarecrow.", crispy, crispyLoc)
  self.getPartyhats = NpcStep:new(self, "Talk to the Gower brothers.", brothers, andrewLoc, self.freeSlot)
    :addDialogStep("Blue!", "Black!", "Puce!")
  self.giveHats = NpcStep:new(self, "Give the partyhats to Crispy the Cabbage.", crispy, crispyLoc, self.partyhats)
  self.getDisk = NpcStep:new(self, "Talk to Andrew Gower.", andrew, andrewLoc, self.freeSlot)
  self.finishCrispyChat = NpcStep:new(self, "Talk to Crispy the Cabbage again.", crispy, crispyLoc, self.freeSlot)
  self.reclaimAmulet = NpcStep:new(self, "Talk to Andrew Gower for a new cabbagespeak amulet.", andrew, andrewLoc, self.freeSlot)
  self.reclaimHats = NpcStep:new(self, "Talk to Ian Gower for new partyhats.", ian, ianLoc, self.freeSlot)
  self.reclaimCrispy =
    NpcStep:new(self, "Talk to Crispy the Cabbage in the cabbage patch to get him back.", crispy, crispyLoc, self.freeSlot)
  self.reclaimDisk = NpcStep:new(self, "Talk to Andrew Gower for a new disk of returning.", andrew, andrewLoc, self.freeSlot)
  self.reclaimDiskToReturn = NpcStep:new(self, "Talk to Andrew Gower for a new disk of returning.", andrew, andrewLoc, self.freeSlot)
  self.talkToThordur = NpcStep:new(self, "Talk to Thordur.", thordur, thordurLoc):addDialogStep(
    "I've been graphically reworked.",
    "I'm dead content.",
    "I was killed off in a quest.",
    "I'm unreleased content.",
    "Off I go, then."
  )
  self.talkToLucien = NpcStep:new(self, "Talk to Lucien, north-west of Spiral Orb next to the Central Bank Portal.", lucien, lucienLoc)
    :addDialogStep("Can you help me fix the life altar?")
  self.scoutClaire = NpcStep:new(self, "Talk to Claire Hick in the middle of the bank.", claire, claireLoc)
  self.scoutErnie = NpcStep:new(self, "Talk to Ernie at the back of the bank.", ernie, ernieLoc)
  self.recruitRomeo = NpcStep:new(self, "Talk to Romeo, south-west of Spiral Orb.", romeo, romeoLoc)
    :addDialogStep("Will you help me break into the bank?")
  self.recruitSphenishchev = NpcStep:new(self, "Talk to Sphenishchev, the penguin west of Spiral Orb.", sphenishchev, sphenishchevLoc)
    :addDialogStep("Will you help me break into the bank?")
  self.recruitTim = NpcStep:new(self, "Talk to Tim and Crunchy at the table south-west of Spiral Orb.", timAndCrunchy, timAndCrunchyLoc)
    :addDialogStep("Will you help me break into the bank?")
  self.recruitGuthix = NpcStep:new(self, "Talk to Guthix, south-east of Spiral Orb.", guthix, guthixLoc)
    :addDialogStep("Will you help me break into the bank?")
  self.getTea = NpcStep:new(self, "Ask a bartender for 5 cups of tea.", bartenders, bartenderLoc, self.freeSlotsForTea):addDialogStep("Yes")
  self.askCabbage = NpcStep:new(self, "Talk to one of the cabbages at the table north of the bar.", actorCabbage, actorCabbageLoc)
  self.handInRomeo = NpcStep:new(self, "Tell Romeo about the advice.", romeo, romeoLoc):addDialogStep("Yes, some people had ideas.")
  self.handInTim = NpcStep:new(self, "Tell Tim and Crunchy everyone has had tea.", timAndCrunchy, timAndCrunchyLoc)
    :addDialogStep("Everyone's been watered!")
  self.handInGuthix = NpcStep:new(self, "Tell Guthix about the acting job.", guthix, guthixLoc)
    :addDialogStep("Yes, they're very interested in working with you!")
  self.heistClaire = NpcStep:new(self, "Talk to Claire Hick so Romeo can distract her.", claire, claireLoc)
  self.heistErnie = NpcStep:new(self, "Talk to Ernie so Guthix can distract him.", ernie, ernieLoc)
    :addDialogStep("I have someone who wants to speak to you.")
  self.talkToSteve = NpcStep:new(self, "Talk to the Chaos Elemental, south-west of the bar.", steve, steveLoc)
    :addDialogStep("Can you help me fix the life altar?", "NO! No, thank you.")
  self.talkToThok = NpcStep:new(self, "Talk to Thok, north-west of Clawdia near the Beta Room Portal.", thok, thokLoc)
    :addDialogStep("Can you help me fix the life altar?")
  self.talkToMax = NpcStep:new(self, "Talk to Max.", max, maxLoc)
    :setAllowMultipleHighlights(false)
    :addDialogStep("But you took ages to max Invention!", "I'm looking for a piece of life altar.")
  self.sail = NpcStep:new(self, "Fire at the battleships until the Sailing bar is full.", battleships)
  self.getFragment3 = NpcStep:new(self, "Talk to Max for the third life altar fragment.", max, nil, self.freeSlot)
    :setAllowMultipleHighlights(false)
  self.talkToTitan = NpcStep:new(self, "Talk to the Black Knight Titan.", titan, titanLoc)
    :addDialogStep("Can we just get on with the boss fight?")
  self.killTitan = NpcStep:new(self, "Defeat the Black Knight Titan six times.", titanEnemy, titanLoc)
  self.finishQuest = NpcStep:new(self, "Talk to any of the Gower brothers.", brothersAtAltar, brothersAtAltarLoc)

  self.askKril = NpcStep:new(self, "Ask K'ril Tsutsaroth for love advice, east of Spiral Orb.", kril, krilLoc)
  self.askZilyana = NpcStep:new(self, "Ask Commander Zilyana for love advice.", zilyana, zilyanaLoc)
  self.askKreearra = NpcStep:new(self, "Ask Kree'arra for love advice.", kreearra, kreearraLoc)
  self.askGraardor = NpcStep:new(self, "Ask General Graardor for love advice.", graardor, graardorLoc)
  self.askNex = NpcStep:new(self, "Ask Nex for love advice.", nex, nexLoc)
  self.giveTea1 = NpcStep:new(self, "Give a cup of tea to the environment artist.", artist1, artist1Loc, self.tea):addDialogStep("Yes")
  self.giveTea2 = NpcStep:new(self, "Give a cup of tea to the environment artist.", artist2, artist2Loc, self.tea):addDialogStep("Yes")
  self.giveTea3 = NpcStep:new(self, "Give a cup of tea to the environment artist.", artist3, artist3Loc, self.tea):addDialogStep("Yes")
  self.giveTea4 = NpcStep:new(self, "Give a cup of tea to the environment artist.", artist4, artist4Loc, self.tea):addDialogStep("Yes")
  self.giveTea5 = NpcStep:new(self, "Give a cup of tea to the environment artist.", artist5, artist5Loc, self.tea):addDialogStep("Yes")

  self.searchCrate =
    LocStep:new(self, "Search the crate in the north-east corner of the room west of Andrew.", farmCrate, farmCrateLoc, self.freeSlots3)
  self.searchBarrel =
    LocStep:new(self, "Search the large water barrel west of the southern entrance.", waterBarrel, waterBarrelLoc, self.freeSlots2)
  self.searchScarecrow = LocStep:new(self, "Search the scarecrow in the cabbage patch.", scarecrow, scarecrowLoc, self.freeSlot)
  self.searchTrough = LocStep:new(self, "Search the food trough by the rats east of the house.", trough, troughLoc, self.freeSlot)
  self.spinRoot =
    LocStep:new(self, "Spin the broccoli root on the spinning wheel in the house.", spinningWheel, spinningWheelLoc, self.root)
  self.enterMine =
    LocStep:new(self, "Climb down the ladder into the Dwarven Mine, north-east of the Falador lodestone.", mineLadder, mineLadderLoc)
  self.searchTable = LocStep:new(self, "Search the table in the middle of the room.", blackHoleTable, blackHoleTableLoc, self.freeSlot)
  self.useRock = LocStep:new(self, "Search the wall to the west.", blackHoleWall, blackHoleWallLoc)
  self.lookUnderTable = LocStep:new(self, "Right-click the table and look under it.", blackHoleTable, blackHoleTableLoc, self.freeSlot)
  self.useKey = LocStep:parent(self, "Search the bumpy wall to the east.", bumpyWall, bumpyWallLoc)
  self.useTinderbox = LocStep:new(self, "Search the scary wispy thing in the north-east corner.", cobweb, cobwebLoc)
  self.useSkull = LocStep:new(self, "Search the unusual shape in the south-west corner.", unusualShape, unusualShapeLoc)
  self.talkToSpiralOrb = LocStep:new(self, "Talk to Spiral Orb, the DJ in the middle of the pub.", spiralOrb, spiralOrbLoc)
    :addDialogStep("What's up with the cabbage patches?")
  self.enterBankToScout = LocStep:new(self, "Enter the Central Bank Portal.", bankPortal, bankPortalLoc)
  self.enterBankForHeist = LocStep:new(self, "Enter the Central Bank Portal.", bankPortal, bankPortalLoc)
  self.scoutVault = LocStep:parent(self, "Check out the vault door behind Ernie.", vaultDoor, vaultDoorLoc)
  self.checkVaultAgain = LocStep:parent(self, "Check out the vault door so Tim and Crunchy can remove it.", vaultDoor, vaultDoorLoc)
  self.enterVault = LocStep:parent(self, "Enter the vault.", vaultDoor, vaultDoorLoc)
  self.leaveVault = LocStep:parent(self, "Leave the vault.", vaultDoor, vaultDoorLoc)
  self.openSafe = LocStep:parent(self, "Open the bank safety box.", safe, safeLoc)
  self.searchSafe = LocStep:parent(self, "Search the bank safety box.", safe, safeLoc, self.freeSlot)
  self.leaveBankScouted = LocStep:new(self, "Leave the bank.", bankExit, bankExitLoc):addDialogStep("Yes.")
  self.leaveBankWithFragment = LocStep:new(self, "Leave the bank.", bankExit, bankExitLoc):addDialogStep("Yes.")
  self.enterPipeRoom =
    LocStep:new(self, "Enter the Grand Exchange Maintenance portal, south of the Chaos Elemental.", pipePortal, pipePortalLoc)
  self.openPipes = LocStep:new(self, "Repair the Grand Exchange pipes in the north of the room.", pipePanel, pipePanelLoc, self.freeSlot)
  self.leavePipeRoom = LocStep:new(self, "Leave the room.", pipeExit, pipeExitLoc):addDialogStep("Yes.")
  self.enterBetaForMax = LocStep:new(self, "Enter the Beta Room Portal, north-west of Clawdia.", betaPortal, betaPortalLoc)
  self.enterBetaToTrain = LocStep:new(self, "Enter the Beta Room Portal.", betaPortal, betaPortalLoc)
  self.enterRiding = LocStep:new(self, "Enter the Riding room.", ridingDoor, ridingDoorLoc)
  self.mountUnicorn = LocStep:new(self, "Get on a rocking unicorn.", unicorn, unicornLoc)
  self.leaveRiding = LocStep:new(self, "Leave the Riding room.", ridingDoor, ridingDoorLoc)
  self.enterSailing = LocStep:new(self, "Enter the Sailing room, south-west.", sailingDoor, sailingDoorLoc)
  self.leaveSailing = LocStep:new(self, "Leave the Sailing room.", sailingDoor, sailingDoorLoc)
  self.searchSailingSpot = SailingStep:new(self, "Search the highlighted desert island or bubbling water.", desertIsland, bubblingWater)
  self.boardBoat = LocStep:new(self, "Board the boat at the jetty.", jetty, jettyLoc)
  self.getOffBoat = LocStep:new(self, "Get off the boat at the jetty.", jetty, jettyLoc)
  self.enterBankstanding = LocStep:new(self, "Enter the Bankstanding room, north-west.", bankstandingDoor, bankstandingDoorLoc)
  self.leaveBankstanding = LocStep:new(self, "Leave the Bankstanding room.", bankstandingDoor, bankstandingDoorLoc)
  self.leaveBeta = LocStep:new(self, "Leave the beta rooms.", betaExit, betaExitLoc):addDialogStep("Yes.")
  self.enterAltarArea = LocStep
    :new(self, "Enter the Life Altar Portal, south across from the Beta Room Portal.", altarPortal, altarPortalLoc)
    :addRecommended(self.combatGear, self.food)
  self.repairAltar = LocStep:parent(self, "Repair the life altar.", lifeAltar, lifeAltarLoc, self.fragment1, self.fragment2, self.fragment3)

  self.enterMineToReturn = LocStep:new(self, "Climb down the ladder into the Dwarven Mine.", mineLadder, mineLadderLoc)
  self.enterGateToReturn = LocStep:parent(self, "Enter the Gate of Lloigh-enn.", gate, gateLoc)
  self.reclaimFragment2 = LocStep:new(
    self,
    "Repair the Grand Exchange pipes again for a new fragment.",
    { pipePanel, fixedPipePanel },
    pipePanelLoc,
    self.freeSlot
  )
  self.enterPipeRoomForFragment = LocStep:new(self, "Enter the Grand Exchange Maintenance portal.", pipePortal, pipePortalLoc)
  self.enterAltarForTitan = LocStep:new(self, "Enter the Life Altar Portal.", altarPortal, altarPortalLoc)
  self.enterAltarToFinish = LocStep:new(self, "Enter the Life Altar Portal.", altarPortal, altarPortalLoc)
  self.resetQuest = LocStep:parent(
    self,
    "Right-click the Crate of Returning in the Gower farmhouse and choose Reset Gower Quest.",
    returningCrate,
    returningCrateLoc
  ):addDialogStep("Yes.")
  self.restartFight = NpcStep:new(self, "Talk to the Black Knight Titan to start the fight again.", titan, titanLoc)
    :addDialogStep("Can we just get on with the boss fight?")

  self.takeSkull = ObjStep:new(self, "Take the skull.", id.Obj.GOWER_SKULL, skullLoc, self.freeSlot)

  self.scanToReturn =
    DetailedStep
      :new(self, "Stand in the highlighted area and Scan with the disk of returning.", spotLoc, self.disk:copy():setHighlightInInventory())
      :addHighlightZones(self.spot)
  self.scan =
    DetailedStep
      :new(self, "Stand in the highlighted area and Scan with the disk of returning.", spotLoc, self.disk:copy():setHighlightInInventory())
      :addHighlightZones(self.spot)
  self.standInBank = DetailedStep:new(self, "Stay in the bank until you max bankstanding.", bankAreaLoc):addHighlightZones(self.bankArea)

  self.combineAmulet = DetailedStep:new(
    self,
    "Use the brussels sprout on the cruciferous mounting.",
    nil,
    self.sprout:copy():setHighlightInInventory(),
    self.mounting:copy():setHighlightInInventory()
  )
  self.flipEssence = DetailedStep:new(self, "Right-click Flip the pure essence.", nil, self.essence:copy():setHighlightInInventory())
  self.stringAmulet = DetailedStep:new(
    self,
    "Use the broccoli string on the unstrung amulet.",
    nil,
    self.string:copy():setHighlightInInventory(),
    self.unstrungAmulet:copy():setHighlightInInventory()
  )
  self.enchantAmulet = DetailedStep:new(
    self,
    "Use the life rune on the brassican amulet.",
    nil,
    self.lifeRune:copy():setHighlightInInventory(),
    self.strungAmulet:copy():setHighlightInInventory()
  )
  self.wearAmulet = DetailedStep:new(self, "Wear the cabbagespeak amulet.", nil, self.amulet:copy():setHighlightInInventory())
  self.unequipCramulet = DetailedStep:new(self, "Unequip the cramulet.", nil)
  self.dismantleCramulet = DetailedStep:new(
    self,
    "Right-click Interact on the cramulet and dismantle the cabbagespeak amulet out of it.",
    nil,
    self.cramulet:copy():setHighlightInInventory(),
    self.freeSlot
  ):addDialogStep("Dismantle", "Cabbagespeak amulet")
  self.followDisk = DetailedStep:new(
    self,
    "Use Scan on the disk of returning and follow where it pulls you. In the right spot it takes you away.",
    nil,
    self.disk:copy():setHighlightInInventory()
  )
  self.eatOrange = DetailedStep:new(self, "Eat the orange.", nil, self.orange:copy():setHighlightInInventory())
  self.removeWeapons = DetailedStep:new(self, "Take off your weapons; you need both hands free to sail.", nil, self.handsFree)

  self.holdStance = Step:new(self, "Keep riding.")
  self.waitForCrispy = Step:new(self, "Wait for Crispy to finish talking before you touch anything.")
  self.pickRock = WidgetStep:new(self, "Switch to Rock.", id.Component.GOWER_RIDING__POSE1_BUTTON_ACTIVE_LAYER)
  self.pickTrot = WidgetStep:new(self, "Switch to Trot.", id.Component.GOWER_RIDING__POSE2_BUTTON_ACTIVE_LAYER)
  self.pickGallop = WidgetStep:new(self, "Switch to Gallop.", id.Component.GOWER_RIDING__POSE3_BUTTON_ACTIVE_LAYER)
  self.pickTurn = WidgetStep:new(self, "Switch to Turn.", id.Component.GOWER_RIDING__POSE4_BUTTON_ACTIVE_LAYER)

  local hasSproutPart = Logic.OR(self.sprout, self.unstrungAmulet, self.strungAmulet)
  local hasMountingPart = Logic.OR(self.mounting, self.unstrungAmulet, self.strungAmulet)
  local hasRootPart = Logic.OR(self.root, self.string, self.strungAmulet)
  self.makeAmulet = ConditionalStep:new(self, self.searchCrate, "Make a cabbagespeak amulet.")
    :addStep(Logic.AND(self.strungAmulet, self.lifeRune), self.enchantAmulet)
    :addStep(Logic.AND(self.unstrungAmulet, self.string), self.stringAmulet)
    :addStep(Logic.AND(self.sprout, self.mounting), self.combineAmulet)
    :addStep(self.essence, self.flipEssence)
    :addStep(Logic.NOT(self.lifeRune), self.searchCrate)
    :addStep(Logic.NOT(hasSproutPart), self.searchBarrel)
    :addStep(Logic.NOT(hasMountingPart), self.searchScarecrow)
    :addStep(Logic.NOT(hasRootPart), self.searchTrough)
    :addStep(self.root, self.spinRoot)
  self.makeAmulet:addSubSteps(
    self.searchCrate,
    self.flipEssence,
    self.searchBarrel,
    self.searchScarecrow,
    self.combineAmulet,
    self.searchTrough,
    self.spinRoot,
    self.stringAmulet,
    self.enchantAmulet
  )
  self.makeAmuletPuzzle = PuzzleWrapperStep:new(self, self.makeAmulet, "Make a cabbagespeak amulet.")

  self.getAmuletOn = ConditionalStep:new(self, self.reclaimAmulet)
    :addStep(self.amulet, self.wearAmulet)
    :addStep(Logic.AND(self.cramulet, self.cramuletHasAmulet), self.dismantleCramulet)
  self.talkToCrispy:addSubSteps(self.wearAmulet, self.dismantleCramulet, self.reclaimAmulet, self.reclaimCrispy)
  self.handOverHats = ConditionalStep:new(self, self.giveHats):addStep(Logic.NOT(self.partyhats), self.reclaimHats)
  self.giveHats:addSubSteps(self.reclaimHats, self.finishCrispyChat)

  self.findSpot = PuzzleWrapperStep:new(self, self.scan, self.followDisk)
  self.scan:addSubSteps(self.enterMine)
  self.followDisk:addSubSteps(self.enterMine)
  self.blackHoleSteps = ConditionalStep:new(self, self.searchTable)
    :addStep(self.skull, self.useSkull)
    :addStep(self.skullOnGround, self.takeSkull)
    :addStep(self.tinderbox, self.useTinderbox)
    :addStep(self.smallKey, self.useKey)
    :addStep(self.orange, self.eatOrange)
    :addStep(self.panelOpen, self.lookUnderTable)
    :addStep(self.rock, self.useRock)
  self.blackHolePuzzle = PuzzleWrapperStep:new(self, self.blackHoleSteps, "Search the dark room.")
  self.findBlackHole = ConditionalStep:new(self, self.enterMine, "Find the Black Hole with the disk of returning.")
    :addStep(Logic.AND(self.inBlackHole, Logic.NOT(self.crispyIntroDone)), self.waitForCrispy)
    :addStep(self.inBlackHole, self.blackHolePuzzle)
    :addStep(Logic.NOT(self.disk), self.reclaimDisk)
    :addStep(Logic.NOT(self.cabbagespeakWorn), self.unequipCramulet)
    :addStep(self.inDwarvenMine, self.findSpot)
  self.scan:addSubSteps(self.reclaimDisk, self.unequipCramulet)
  self.followDisk:addSubSteps(self.reclaimDisk)
  self.blackHolePuzzle:addSubSteps(self.waitForCrispy)
  self.talkToThordur:addSubSteps(self.enterGateToReturn)

  -- teas still needed along the route (artists 5, 1, 2, 4, 3)
  local enoughTea = Logic.OR(
    Logic.AND(Logic.NOT(self.artist5Watered), self.tea:quantity(5)),
    Logic.AND(self.artist5Watered, Logic.NOT(self.artist1Watered), self.tea:quantity(4)),
    Logic.AND(self.artist1Watered, Logic.NOT(self.artist2Watered), self.tea:quantity(3)),
    Logic.AND(self.artist2Watered, Logic.NOT(self.artist4Watered), self.tea:quantity(2)),
    Logic.AND(self.artist4Watered, self.tea)
  )
  self.recruitCrew = ConditionalStep:new(self, self.handInGuthix, "Recruit Romeo, Sphenishchev, Tim and Crunchy, and Guthix.")
    :addStep(self.romeoToRecruit, self.recruitRomeo)
    :addStep(self.sphenishchevToRecruit, self.recruitSphenishchev)
    :addStep(self.timToRecruit, self.recruitTim)
    :addStep(self.guthixToRecruit, self.recruitGuthix)
    :addStep(Logic.AND(self.teaRound, Logic.NOT(enoughTea)), self.getTea)
    :addStep(Logic.AND(self.teaRound, Logic.NOT(self.artist5Watered)), self.giveTea5)
    :addStep(Logic.AND(self.romeoNeedsAdvice, Logic.NOT(self.krilAsked)), self.askKril)
    :addStep(Logic.AND(self.romeoNeedsAdvice, Logic.NOT(self.zilyanaAsked)), self.askZilyana)
    :addStep(Logic.AND(self.romeoNeedsAdvice, Logic.NOT(self.kreearraAsked)), self.askKreearra)
    :addStep(Logic.AND(self.romeoNeedsAdvice, Logic.NOT(self.graardorAsked)), self.askGraardor)
    :addStep(Logic.AND(self.romeoNeedsAdvice, Logic.NOT(self.nexAsked)), self.askNex)
    :addStep(Logic.AND(self.teaRound, Logic.NOT(self.artist1Watered)), self.giveTea1)
    :addStep(self.guthixNeedsJob, self.askCabbage)
    :addStep(Logic.AND(self.teaRound, Logic.NOT(self.artist2Watered)), self.giveTea2)
    :addStep(Logic.AND(self.teaRound, Logic.NOT(self.artist4Watered)), self.giveTea4)
    :addStep(Logic.AND(self.teaRound, Logic.NOT(self.artist3Watered)), self.giveTea3)
    :addStep(self.romeoAdvised, self.handInRomeo)
    :addStep(self.everyoneWatered, self.handInTim)
    :addStep(self.guthixHasJob, self.handInGuthix)
  self.recruitCrew:addSubSteps(
    self.recruitRomeo,
    self.recruitSphenishchev,
    self.recruitTim,
    self.recruitGuthix,
    self.getTea,
    self.giveTea5,
    self.askKril,
    self.askZilyana,
    self.askKreearra,
    self.askGraardor,
    self.askNex,
    self.giveTea1,
    self.askCabbage,
    self.giveTea2,
    self.giveTea4,
    self.giveTea3,
    self.handInRomeo,
    self.handInTim,
    self.handInGuthix
  )

  self.heistHint = HeistHintStep:new(self, "Perform a heist on the first fragment.")
  self.enterBankToScoutPuzzle = PuzzleWrapperStep:new(self, self.enterBankToScout, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.scoutClairePuzzle = PuzzleWrapperStep:new(self, self.scoutClaire, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.scoutErniePuzzle = PuzzleWrapperStep:new(self, self.scoutErnie, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.scoutVaultPuzzle = PuzzleWrapperStep:new(self, self.scoutVault, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.leaveBankScoutedPuzzle = PuzzleWrapperStep:new(self, self.leaveBankScouted, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.recruitCrewPuzzle = PuzzleWrapperStep:new(self, self.recruitCrew, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.enterBankForHeistPuzzle = PuzzleWrapperStep:new(self, self.enterBankForHeist, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.heistClairePuzzle = PuzzleWrapperStep:new(self, self.heistClaire, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.heistErniePuzzle = PuzzleWrapperStep:new(self, self.heistErnie, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.checkVaultAgainPuzzle = PuzzleWrapperStep:new(self, self.checkVaultAgain, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.enterVaultPuzzle = PuzzleWrapperStep:new(self, self.enterVault, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.openSafePuzzle = PuzzleWrapperStep:new(self, self.openSafe, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.searchSafePuzzle = PuzzleWrapperStep:new(self, self.searchSafe, self.heistHint):withNoHelpHiddenInSidebar(true)
  self.scoutClaire:addSubSteps(self.enterBankToScout, self.scoutErnie, self.scoutVault, self.leaveBankScouted)
  self.heistClaire:addSubSteps(
    self.enterBankForHeist,
    self.heistErnie,
    self.checkVaultAgain,
    self.enterVault,
    self.openSafe,
    self.searchSafe,
    self.leaveVault,
    self.leaveBankWithFragment
  )

  self.pipeSolver = PipeStep:new(self, "Click each tile the number of times it says on it.")
  self.pipeHint = Step:new(self, "Rotate the pipes so every pipe joins one of the same size, from the left side through to the right side.")
  self.solvePipes = PuzzleWrapperStep:new(self, self.pipeSolver, self.pipeHint)
  self.openPipes:addSubSteps(
    self.enterPipeRoom,
    self.pipeSolver,
    self.pipeHint,
    self.leavePipeRoom,
    self.reclaimFragment2,
    self.enterPipeRoomForFragment
  )
  self.talkToMax:addSubSteps(self.enterBetaForMax)

  self.ride = ConditionalStep:new(self, self.mountUnicorn, "Max the Riding skill.")
    :addStep(Logic.AND(self.rockCalled, Logic.NOT(self.inRock)), self.pickRock)
    :addStep(Logic.AND(self.trotCalled, Logic.NOT(self.inTrot)), self.pickTrot)
    :addStep(Logic.AND(self.gallopCalled, Logic.NOT(self.inGallop)), self.pickGallop)
    :addStep(Logic.AND(self.turnCalled, Logic.NOT(self.inTurn)), self.pickTurn)
    :addStep(self.callShown, self.holdStance)
  self.sailInRoom = ConditionalStep:new(self, self.boardBoat, "Max the Sailing skill.")
    :addStep(Logic.AND(self.onBoat, self.searchSailingSpot.available), self.searchSailingSpot)
    :addStep(self.onBoat, self.sail)
    :addStep(Logic.NOT(self.handsFree), self.removeWeapons)
  self.ridingHint = Step:new(self, "Reach Riding 99.")
  self.sailingHint = Step:new(self, "Reach Sailing 99.")
  self.bankstandingHint = Step:new(self, "Reach Bankstanding 99.")
  self.reachRiding = PuzzleWrapperStep:new(self, self.ride, self.ridingHint)
  self.reachSailing = PuzzleWrapperStep:new(self, self.sailInRoom, self.sailingHint)
  self.reachBankstanding = PuzzleWrapperStep:new(self, self.standInBank, self.bankstandingHint)
  self.ride:addSubSteps(self.enterBetaToTrain, self.enterRiding, self.mountUnicorn, self.holdStance, self.leaveRiding)
  self.ridingHint:addSubSteps(self.enterBetaToTrain, self.enterRiding, self.leaveRiding)
  self.sailInRoom:addSubSteps(self.enterSailing, self.removeWeapons, self.searchSailingSpot, self.sail, self.getOffBoat, self.leaveSailing)
  self.sailingHint:addSubSteps(self.enterSailing, self.getOffBoat, self.leaveSailing)
  self.standInBank:addSubSteps(self.enterBankstanding, self.leaveBankstanding)
  self.bankstandingHint:addSubSteps(self.enterBankstanding, self.leaveBankstanding)
  self.getFragment3:addSubSteps(self.leaveBeta)
  self.repairAltar:addSubSteps(self.enterAltarArea)

  self.meetTitan = ConditionalStep:new(self, self.enterAltarForTitan):addStep(self.inAltarArea, self.talkToTitan)
  self.talkToTitan:addSubSteps(self.enterAltarForTitan)
  self.fightTitan = ConditionalStep:new(self, self.enterAltarForTitan)
    :addStep(self.titanFighting, self.killTitan)
    :addStep(self.inAltarArea, self.restartFight)
  self.killTitan:addSubSteps(self.restartFight)
  self.finishAtAltar = ConditionalStep:new(self, self.enterAltarToFinish):addStep(self.inAltarArea, self.finishQuest)
  self.finishQuest:addSubSteps(self.enterAltarToFinish, self.resetQuest)

  self.returnToRealm = ConditionalStep:new(self, self.enterMineToReturn, "Go back to Behind the Scenes with the disk of returning.")
    :addStep(self.inBlackHole, self.enterGateToReturn)
    :addStep(Logic.NOT(self.disk), self.reclaimDiskToReturn)
    :addStep(Logic.NOT(self.cabbagespeakWorn), self.unequipCramulet)
    :addStep(self.inDwarvenMine, self.scanToReturn)

  self.collectFragments = ConditionalStep:new(self, self.enterAltarArea, "Collect the three life altar fragments.")
    :addStep(Logic.AND(self.inVault, self.fragment1), self.leaveVault)
    :addStep(Logic.AND(self.inBank, self.fragment1), self.leaveBankWithFragment)
    :addStep(Logic.AND(self.inBank, self.heistStarted, self.scouted), self.leaveBankScoutedPuzzle)
    :addStep(Logic.AND(self.inBank, self.heistStarted, self.claireToScout), self.scoutClairePuzzle)
    :addStep(Logic.AND(self.inBank, self.heistStarted, self.ernieToScout), self.scoutErniePuzzle)
    :addStep(Logic.AND(self.inBank, self.heistStarted, self.vaultToScout), self.scoutVaultPuzzle)
    :addStep(Logic.AND(self.inVault, self.safeOpen), self.searchSafePuzzle)
    :addStep(Logic.AND(self.inVault, self.vaultOpen), self.openSafePuzzle)
    :addStep(Logic.AND(self.inBank, self.vaultOpen), self.enterVaultPuzzle)
    :addStep(Logic.AND(self.inBank, self.heistAtVaultDoor), self.checkVaultAgainPuzzle)
    :addStep(Logic.AND(self.inBank, self.heistAtErnie), self.heistErniePuzzle)
    :addStep(Logic.AND(self.inBank, self.heistAtClaire), self.heistClairePuzzle)
    :addStep(Logic.AND(self.inPipeRoom, self.fragment2), self.leavePipeRoom)
    :addStep(Logic.AND(self.inPipeRoom, self.pipesFixed), self.reclaimFragment2)
    :addStep(Logic.AND(self.inPipeRoom, self.pipesOpen), self.solvePipes)
    :addStep(self.inPipeRoom, self.openPipes)
    :addStep(Logic.AND(self.inBeta, self.thokAsked), self.talkToMax)
    :addStep(Logic.AND(self.inBeta, self.skillsDone, Logic.NOT(self.fragment3)), self.getFragment3)
    :addStep(Logic.AND(self.inRidingRoom, self.ridingDone), self.leaveRiding)
    :addStep(Logic.AND(self.inSailingRoom, self.sailingDone, self.onBoat), self.getOffBoat)
    :addStep(Logic.AND(self.inSailingRoom, self.sailingDone), self.leaveSailing)
    :addStep(Logic.AND(self.inBankstandingRoom, self.bankstandingDone), self.leaveBankstanding)
    :addStep(self.inRidingRoom, self.reachRiding)
    :addStep(self.inSailingRoom, self.reachSailing)
    :addStep(self.inBankstandingRoom, self.reachBankstanding)
    :addStep(Logic.AND(self.inBeta, Logic.NOT(self.ridingDone)), self.enterRiding)
    :addStep(Logic.AND(self.inBeta, Logic.NOT(self.sailingDone)), self.enterSailing)
    :addStep(Logic.AND(self.inBeta, Logic.NOT(self.bankstandingDone)), self.enterBankstanding)
    :addStep(self.inBeta, self.leaveBeta)
    :addStep(Logic.AND(Logic.NOT(self.fragment1), self.heistUnderway), self.enterBankForHeistPuzzle)
    :addStep(Logic.AND(self.heistStarted, Logic.NOT(self.scouted)), self.enterBankToScoutPuzzle)
    :addStep(self.heistStarted, self.recruitCrewPuzzle)
    :addStep(Logic.NOT(self.fragment1), self.talkToLucien)
    :addStep(Logic.AND(self.pipesFixed, Logic.NOT(self.fragment2)), self.enterPipeRoomForFragment)
    :addStep(Logic.AND(Logic.NOT(self.fragment2), self.steveAsked), self.enterPipeRoom)
    :addStep(Logic.NOT(self.fragment2), self.talkToSteve)
    :addStep(self.thokAsked, self.enterBetaForMax)
    :addStep(Logic.AND(Logic.NOT(self.fragment3), self.maxAsked), self.enterBetaToTrain)
    :addStep(Logic.NOT(self.fragment3), self.talkToThok)
    :addStep(self.inAltarArea, self.repairAltar)
end

function Gower:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.startQuest
  steps[8] = self.makeAmuletPuzzle
  steps[10] = self.talkToCrispy
  steps[15] = self.getPartyhats
  steps[20] = self.handOverHats
  steps[25] = self.finishCrispyChat
  steps[30] = self.getDisk
  steps[35] = self.findBlackHole
  steps[40] = self.talkToThordur
  steps[45] = self.talkToThordur
  steps[50] = self.talkToSpiralOrb
  steps[55] = self.collectFragments
  steps[65] = self.meetTitan
  steps[70] = self.fightTitan
  steps[75] = self.finishAtAltar

  local outsideRealm = ConditionalStep:gated(self, Logic.NOT(self.inGowerRealm), self.returnToRealm)
  for _, stage in ipairs({ 40, 45, 50, 55, 65, 70, 75 }) do
    steps[stage] = outsideRealm(steps[stage])
  end
  local withoutCrispy = ConditionalStep:gated(self, Logic.NOT(self.crispyCompanion), self.reclaimCrispy)
  for _, stage in ipairs({ 30, 35, 40, 45, 50, 55, 65 }) do
    steps[stage] = withoutCrispy(steps[stage])
  end
  local withoutAmulet = ConditionalStep:gated(self, Logic.NOT(self.amuletWorn), self.getAmuletOn)
  for _, stage in ipairs({ 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 65, 70, 75 }) do
    steps[stage] = withoutAmulet(steps[stage])
  end
  return steps
end

function Gower:getCombatRequirements() return { Combat:new("Black Knight Titan (six times, scales to you)", titanEnemy) } end

function Gower:getRecommendedItems() return self.itemRecs end

function Gower:getSections()
  return {
    Section:new("Gower's Farm", {
      self.startQuest,
      self.makeAmuletPuzzle,
      self.talkToCrispy,
      self.getPartyhats,
      self.giveHats,
      self.getDisk,
    }),
    Section:new("The Black Hole", { self.findSpot, self.blackHolePuzzle, self.talkToThordur }),
    Section:new("Behind the Scenes", { self.talkToSpiralOrb }),
    Section:new(
      "Lucien's heist",
      { self.talkToLucien, self.heistHint, self.scoutClairePuzzle, self.recruitCrewPuzzle, self.heistClairePuzzle }
    ),
    Section:new("Steve's pipes", { self.talkToSteve, self.openPipes }),
    Section:new(
      "Thok and Max",
      { self.talkToThok, self.talkToMax, self.reachRiding, self.reachSailing, self.reachBankstanding, self.getFragment3 }
    ),
    Section:new("The life altar", { self.repairAltar, self.talkToTitan, self.killTitan, self.finishQuest }),
  }
end

function Gower:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("Coins", 15, id.Obj.COINS),
    Reward:new("Brassica Prime Godsword override"),
    Reward:new("Cabbagemancer outfit override"),
    Reward:new("Retro Login Teleport spell override"),
    Reward:new("Crispy the Cabbage pet"),
    Reward:new("Tim and Crunchy pets, from talking to them in Behind the Scenes"),
    Reward:new("Swap the Black Knight Titan's look by talking to him in Behind the Scenes"),
    Reward:new("250 XP lamp from Ian (level 10+ in all free-to-play skills)"),
    Reward:new("1,500 XP lamp from Paul (level 30+ in all free-to-play skills)"),
    Reward:new("12,000 XP lamp from Andrew (level 50+ in all free-to-play skills)"),
    Reward:new("The Crate of Returning on the farm resets the quest (removes its rewards)"),
  }
end

function Gower:getReplayAction() return "Replay Gower Quest" end

function Gower:startReplay()
  self._replayRequested = true
  self:activateTopStep()
end

function Gower:isComplete()
  if self._replayRequested then return false end
  return QuestHelper.isComplete(self)
end

function Gower:resolveTopStep()
  if self._replayRequested then return self.resetQuest end
  return QuestHelper.resolveTopStep(self)
end

function Gower:syncToVar()
  self._replayRequested = nil
  QuestHelper.syncToVar(self)
end

return Gower
