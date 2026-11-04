local AllSkillsAtLeast = require("quests/broken-home/allskills")
local BacktrackStep = require("quests/broken-home/backtrack")
local BookPuzzleStep = require("quests/broken-home/book-puzzle-step")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcNearby = require("quests/broken-home/npcnear")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local RoomNetwork = require("quests/shared/room-network")
local RoomRouteStep = require("quests/shared/room-route-step")
local Section = require("src/section")
local StatuePuzzleStep = require("quests/broken-home/statue-puzzle-step")
local StreamPuzzleStep = require("quests/broken-home/stream-puzzle-step")
local UI = require("src/ui/main")
local VarRequirement = require("src/requirements/var")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local MARIA = { id.NPC.HOUSE_MARIA }
local MANSION_ENTRANCE = { id.Loc.HW14_HOUSE_EXTERIOR_ENTRANCE }
local BATHROOM_CURTAIN = { id.Loc.HOUSE_GUESTBATHROOM_CURTAIN, id.Loc.HOUSE_GUESTBATHROOM_CURTAIN_CLOSED }
local DEAD_SERVANT = { id.Loc.HOUSE_GUESTBEDROOM_SCARY }
local SHRINE = { id.Loc.HOUSE_SHRINE }
local ORMODS_SCRIBBLINGS = { id.Loc.HOUSE_ORMODS_SCRIBBLINGS }
local RESEARCH_NOTES = { id.Loc.HOUSE_RESEARCH_NOTES }
local GRAND_PIANO = { id.Loc.HOUSE_GRAND_PIANO }
local SCORCHED_SKELETON = { id.Loc.HOUSE_HORRORROOM_SECRET, id.Loc.HOUSE_HORRORROOM_SKELETON_GEM, id.Loc.HOUSE_HORRORROOM_SKELETON }
local BUTLER = { id.Loc.HOUSE_BUTLER }
local DRAWERS = { id.Loc.HOUSE_CONCOCTION_LAUNDRY, id.Loc.HOUSE_CONCOCTION_LAUNDRY_PIPETTE }
local PIG = { id.Loc.HOUSE_CONCOCTION_PIG }
local FROZEN_SERVANT = { id.Loc.HOUSE_SERVANT_SCREAMING_KEY }
local STOREROOM_KEY = { id.Loc.HOUSE_STOREROOM_KEY }
local LADDER = { id.Loc.HOUSE_OBSTACLE_LADDER }
local MAIN_STAIRS = { id.Loc.HW14_CLICKZONE_MAIN_STAIRS }
local NURSERY_STAIRS = { id.Loc.HW14_NURSERY_STAIRS, id.Loc.HW14_NURSERY_STAIRS_INTACT }
local NURSERY_DOWN = { id.Loc.HW14_CLICKZONE_NURSERY_DOWN }
local TUSKS_KEY_FLOOR = { id.Loc.HOUSE_TROPHY_ROOM_KEY_FLOOR_VIS }
local TROPHY_BUST = {
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_OP,
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_NO_OP,
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_ACTIVATING,
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_ON,
}
local TROPHY_TRAPDOOR = { id.Loc.HOUSE_TROPHYROOM_SECRET, id.Loc.HOUSE_TROPHYROOM_TRAPDOOR }
local THIEF = { id.Loc.HOUSE_SECRETROOM_BODY }
local SON_SHRINE = { id.Loc.HOUSE_SHRINE_OF_THE_SON }
local MASTER_CUPBOARD = {
  id.Loc.HOUSE_OBSTACLE_MASTERBEDROOM,
  id.Loc.HOUSE_OBSTACLE_MASTERBEDROOM_CUPBOARD,
  id.Loc.HOUSE_OBSTACLE_MASTERBEDROOM_LADDER,
}
local PEEPHOLE = { id.Loc.HOUSE_PEEPHOLE }
local RECEPTION_DESK = { id.Loc.HW14_ASYLUM_PROP_RECEPTION_DESK }
local DAGGER_KEY_FLOOR = { id.Loc.HOUSE_FAMILY_BEDROOM_KEY_FLOOR, id.Loc.HOUSE_FAMILY_BEDROOM_KEY_FLOOR_VIS }
local CAVE_ROPE = { id.Loc.HOUSE_OBSTACLE_CAVE_ROPE }
local INGRAMS_RANTINGS = { id.Loc.HOUSE_INGRAMS_RANTINGS }
local MAIN_HALL_DOOR = { id.Loc.HW14_MAIN_HALL_DOOR }
local STANDARD_DOOR = { id.Loc.HW14_DOOR_STANDARD }
local SECRET_DOOR = { id.Loc.HW14_DOOR_SECRET }
local CELLAR_DOOR = { id.Loc.HW14_DOOR_POOR }
local ASYLUM_DOOR = { id.Loc.HW14_DOOR_ASYLUM_INTERIOR }
local MAINHALL_SERVANT = {
  id.Loc.HOUSE_MAINHALL_SERVANTS_BODY,
  id.Loc.HOUSE_MAINHALL_SERVANTS_BODY_BLOCKING,
  id.Loc.HOUSE_MAINHALL_SERVANTS_BODY_PEEK,
  id.Loc.HOUSE_MAINHALL_SERVANTS_BODY_KEYHOLE,
}
local AGGRESSIVE = { id.NPC.HOUSE_SENECIANUS_AGGRESSIVE, id.NPC.HOUSE_ORMOD_AGGRESSIVE }
local SENECIANUS = {
  id.NPC.HOUSE_SENECIANUS_FRIENDLY,
  id.NPC.HOUSE_SENECIANUS_FRIENDLY_NAMED,
  id.NPC.HOUSE_SENECIANUS_FRIENDLY_UNNAMED,
}
local FREED_LENIAN = { id.NPC.HOUSE_LENIAN_SENECIANUS, id.NPC.HOUSE_LENIAN, id.NPC.HOUSE_LENIAN_HAPPY }
local EYE_GEMS = {
  id.Obj.HOUSE_STATUE_EYE_GEM_1,
  id.Obj.HOUSE_STATUE_EYE_GEM_2,
  id.Obj.HOUSE_STATUE_EYE_GEM_3,
  id.Obj.HOUSE_STATUE_EYE_GEM_4,
  id.Obj.HOUSE_STATUE_EYE_GEM_5,
  id.Obj.HOUSE_STATUE_EYE_GEM_6,
  id.Obj.HOUSE_STATUE_EYE_GEM_7,
  id.Obj.HOUSE_STATUE_EYE_GEM_8,
}
local EMACIATED_SPIRIT = { id.NPC.HOUSE_LENIAN, id.NPC.HOUSE_LENIAN_SAD }
local TEMPORAL_CHEST = {
  id.Loc.HOUSE_LAMP_CRATE_CLOSED,
  id.Loc.HOUSE_LAMP_CRATE_1,
  id.Loc.HOUSE_LAMP_CRATE_2,
  id.Loc.HOUSE_LAMP_CRATE_3,
  id.Loc.HOUSE_LAMP_CRATE_4,
  id.Loc.HOUSE_LAMP_CRATE_5,
  id.Loc.HOUSE_LAMP_CRATE_6,
  id.Loc.HOUSE_LAMP_CRATE_7,
  id.Loc.HOUSE_LAMP_CRATE_8,
  id.Loc.HOUSE_LAMP_CRATE_9,
}
local FURNACE = { id.Loc.HOUSE_CONCOCTION_FURNACE }
local CAULDRON = {
  id.Loc.HOUSE_CONCOCTION_CAULDRON,
  id.Loc.HOUSE_CONCOCTION_CAULDRON_BLUE,
  id.Loc.HOUSE_CONCOCTION_CAULDRON_GREEN,
}

local QUEST_COMPLETE = 50

local STATUE_RANGE = 4
local STATUE_GEM_FLOOR = { id.Loc.HOUSE_STATUE_GEM_FLOOR, id.Loc.HOUSE_STATUE_GEM_FLOOR_VIS }
local EYE_STATUE_1 = { id.Loc.HOUSE_STATUE_1, id.Loc.HOUSE_STATUE_1_NO_EYES, id.Loc.HOUSE_STATUE_1_ONE_EYE }
local EYE_STATUE_2 = { id.Loc.HOUSE_STATUE_2, id.Loc.HOUSE_STATUE_2_NO_EYES, id.Loc.HOUSE_STATUE_2_ONE_EYE }
local EYE_STATUE_3 = { id.Loc.HOUSE_STATUE_3, id.Loc.HOUSE_STATUE_3_NO_EYES, id.Loc.HOUSE_STATUE_3_ONE_EYE }
local EYE_STATUE_4 = { id.Loc.HOUSE_STATUE_4, id.Loc.HOUSE_STATUE_4_NO_EYES, id.Loc.HOUSE_STATUE_4_ONE_EYE }
local FACELESS_SERVANT = {
  id.Loc.HOUSE_GUESTBATHROOM_SERVANT_AUDIO,
  id.Loc.HOUSE_GUESTBATHROOM_SERVANT,
  id.Loc.HOUSE_GUESTBATHROOM_SERVANT_NO_AUDIO,
}

---@class BrokenHome: QuestHelper
---@field statueLayout0 StatueLayout
---@field statueLayout1 StatueLayout
---@field statueLayout2 StatueLayout
---@field statueLayout3 StatueLayout
---@field statueLayout4 StatueLayout
---@field statueLayout5 StatueLayout
---@field statueLayout6 StatueLayout
---@field statueLayout7 StatueLayout
---@field private _runStarted boolean?
---@field private _runCompleted boolean?
---@field private _replayRequested boolean?
local BrokenHome = QuestHelper:new("Broken Home", "BROKEN_HOME")

-- ----------------------------------------------------- requirements

---@return nil
function BrokenHome:setupRequirements()
  self.emptyInventory = FreeInventorySlotRequirement:new(28)
  self.emptyInventory.text = "Empty inventory"
  self.nothingEquipped = WornRequirement:except("Nothing equipped")
  self.readyToEnter = Logic.AND(self.emptyInventory, self.nothingEquipped)

  self.allSkills10 = AllSkillsAtLeast:new(10)
  self.allSkills20 = AllSkillsAtLeast:new(20)
  self.allSkills30 = AllSkillsAtLeast:new(30)
  self.allSkills40 = AllSkillsAtLeast:new(40)
  self.allSkills50 = AllSkillsAtLeast:new(50)
  self.allSkills60 = AllSkillsAtLeast:new(60)
  self.allSkills70 = AllSkillsAtLeast:new(70)
  self.allSkills80 = AllSkillsAtLeast:new(80)
  self.allSkills90 = AllSkillsAtLeast:new(90)

  self.clockHands = ItemRequirement:new("Clock hands", id.Obj.HOUSE_CLOCK_HANDS):setHighlightInInventory(true)
  self.ravenKey = ItemRequirement:new("Raven key", id.Obj.HOUSE_DOOR_SOUTHEAST_HALLWAY_KEY):setHighlightInInventory(true)
  self.spiderKey = ItemRequirement:new("Spider key", id.Obj.HOUSE_DOOR_UPPER_SOUTHWEST_HALLWAY_KEY):setHighlightInInventory(true)
  self.statueKey = ItemRequirement:new("Statue key", id.Obj.HOUSE_DOOR_STATUE_ROOMS_KEY):setHighlightInInventory(true)
  self.scytheKey = ItemRequirement:new("Scythe key", id.Obj.HOUSE_DOOR_UPPER_SOUTHEAST_HALLWAY_KEY):setHighlightInInventory(true)
  self.skullKey = ItemRequirement:new("Skull key", id.Obj.HOUSE_DOOR_WEST_HALLWAY_KEY):setHighlightInInventory(true)
  self.pianoKey = ItemRequirement:new("Grand piano key", id.Obj.HOUSE_PIANO_OBJECT):setHighlightInInventory(true)
  self.cleaverKey = ItemRequirement:new("Cleaver key", id.Obj.HOUSE_DOOR_SCULLERY_KEY):setHighlightInInventory(true)

  self.pipette = ItemRequirement:new("Large pipette", id.Obj.HOUSE_CONCOCTION_PIPETTE):setHighlightInInventory(true)
  self.pigBile = ItemRequirement:new("Large pipette of pig bile", id.Obj.HOUSE_CONCOCTION_BILE):setHighlightInInventory(true)
  self.humanAshes = ItemRequirement:new("Human ashes", id.Obj.HOUSE_CONCOCTION_ASHES):setHighlightInInventory(true)
  self.concoction = ItemRequirement:new("Alkaline concoction", id.Obj.HOUSE_CONCOCTION_FINAL):setHighlightInInventory(true)
  self.dollKey = ItemRequirement:new("Doll key", id.Obj.HOUSE_DOOR_NURSERY_TOWER_KEY):setHighlightInInventory(true)
  self.snakeKey = ItemRequirement:new("Snake key", id.Obj.HOUSE_DOOR_MAINHALL_LADDER_KEY):setHighlightInInventory(true)
  self.tusksKey = ItemRequirement:new("Tusks key", id.Obj.HOUSE_DOOR_TROPHY_ROOM_KEY):setHighlightInInventory(true)
  self.twoEyeGems = ItemRequirement:new("Eye gem", EYE_GEMS, 2)
  self.hairbrush = ItemRequirement:new("Mother's hairbrush", id.Obj.HOUSE_HAIRBRUSH):setHighlightInInventory(true)
  self.nooseKey = ItemRequirement:new("Noose key", id.Obj.HOUSE_DOOR_MASTER_BEDROOM_KEY):setHighlightInInventory(true)
  self.chainsKey = ItemRequirement:new("Chains key", id.Obj.HOUSE_DOOR_ASYLUM_KEY):setHighlightInInventory(true)
  self.naborNotes = ItemRequirement:new("Nabor's notes on insanity", id.Obj.HOUSE_INSANITY_NOTES):setHighlightInInventory(true)
  self.daggerKey = ItemRequirement:new("Dagger key", id.Obj.HOUSE_DOOR_FAMILY_BEDROOM_KEY):setHighlightInInventory(true)
  self.breakCurseScroll = ItemRequirement:new("Break Curse scroll", id.Obj.HOUSE_BREAK_CURSE_SCROLL):setHighlightInInventory(true)

  self.fragment1 = ItemRequirement:new("Scroll fragment", id.Obj.HOUSE_SPELL_FRAGMENT_1)
  self.fragment2 = ItemRequirement:new("Scroll fragment", id.Obj.HOUSE_SPELL_FRAGMENT_2)
  self.fragment3 = ItemRequirement:new("Scroll fragment", id.Obj.HOUSE_SPELL_FRAGMENT_3)
  self.twoFragments = Logic.OR(
    Logic.AND(self.fragment1, self.fragment2),
    Logic.AND(self.fragment1, self.fragment3),
    Logic.AND(self.fragment2, self.fragment3)
  )

  self.ravenKeyTaken = VarRequirement:new("HOUSE_KEYS_SOUTHEAST_HALLWAY_TEMP", 1, ">=")
  self.ravenKeyUsed = VarRequirement:new("HOUSE_KEYS_SOUTHEAST_HALLWAY_TEMP", 2, ">=")
  self.southwestHallUnbolted = VarRequirement:new("HOUSE_DOOR_SOUTHWEST_HALLWAY_TEMP", 1, ">=")
  self.upperLandingUnbolted = VarRequirement:new("HOUSE_DOOR_UPPER_EASTLANDING_TEMP", 1, ">=")
  self.haveRavenKey = Logic.OR(self.ravenKeyTaken, self.ravenKey)
  self.spiderKeyTaken = VarRequirement:new("HOUSE_KEYS_UPPER_SOUTHWEST_HALLWAY_TEMP", 1, ">=")
  self.spiderKeyUsed = VarRequirement:new("HOUSE_KEYS_UPPER_SOUTHWEST_HALLWAY_TEMP", 2, ">=")
  self.curtainDrawn = VarRequirement:new("HOUSE_EVENTS_GUEST_BATHROOM_CURTAIN_TEMP", 1, ">=")
  self.bedroomGemTaken = VarRequirement:new("HOUSE_OBJECTS_BEDROOMGEM_TEMP", 1, ">=")
  self.statueKeyTaken = VarRequirement:new("HOUSE_KEYS_STATUE_ROOMS_TEMP", 1, ">=")
  self.statueKeyUsed = VarRequirement:new("HOUSE_KEYS_STATUE_ROOMS_TEMP", 2, ">=")
  self.scytheKeyTaken = VarRequirement:new("HOUSE_KEYS_UPPER_SOUTHEAST_HALLWAY_TEMP", 1, ">=")
  self.scytheKeyUsed = VarRequirement:new("HOUSE_KEYS_UPPER_SOUTHEAST_HALLWAY_TEMP", 2, ">=")
  self.skullKeyTaken = VarRequirement:new("HOUSE_KEYS_WEST_HALLWAY_TEMP", 1, ">=")
  self.skullKeyUsed = VarRequirement:new("HOUSE_KEYS_WEST_HALLWAY_TEMP", 2, ">=")
  self.cleaverKeyTaken = VarRequirement:new("HOUSE_KEYS_SCULLERY_TEMP", 1, ">=")
  self.cleaverKeyUsed = VarRequirement:new("HOUSE_KEYS_SCULLERY_TEMP", 2, ">=")
  self.dollKeyTaken = VarRequirement:new("HOUSE_KEYS_NURSERY_TOWER_TEMP", 1, ">=")
  self.dollKeyUsed = VarRequirement:new("HOUSE_KEYS_NURSERY_TOWER_TEMP", 2, ">=")
  self.tusksKeyTaken = VarRequirement:new("HOUSE_KEYS_TROPHY_ROOM_TEMP", 1, ">=")
  self.tusksKeyUsed = VarRequirement:new("HOUSE_KEYS_TROPHY_ROOM_TEMP", 2, ">=")
  self.nooseKeyTaken = VarRequirement:new("HOUSE_KEYS_MASTER_BEDROOM_TEMP", 1, ">=")
  self.nooseKeyUsed = VarRequirement:new("HOUSE_KEYS_MASTER_BEDROOM_TEMP", 2, ">=")
  self.chainsKeyTaken = VarRequirement:new("HOUSE_KEYS_ASYLUM_TEMP", 1, ">=")
  self.chainsKeyUsed = VarRequirement:new("HOUSE_KEYS_ASYLUM_TEMP", 2, ">=")
  self.beforeTheAsylum = Logic.NOT(self.chainsKeyTaken)
  self.daggerKeyTaken = VarRequirement:new("HOUSE_KEYS_FAMILY_BEDROOM_TEMP", 1, ">=")
  self.daggerKeyUsed = VarRequirement:new("HOUSE_KEYS_FAMILY_BEDROOM_TEMP", 2, ">=")
  self.fragment1Taken = VarRequirement:new("HOUSE_OBJECTS_SPELL_FRAGMENT_1_TEMP", 1, ">=")
  self.fragment2Taken = VarRequirement:new("HOUSE_OBJECTS_SPELL_FRAGMENT_2_TEMP", 1, ">=")
  self.fragment3Taken = VarRequirement:new("HOUSE_OBJECTS_SPELL_FRAGMENT_3_TEMP", 1, ">=")
  self.allThreeFragments = Logic.AND(self.fragment1Taken, self.fragment2Taken, self.fragment3Taken)
  self.curseScrollMade = VarRequirement:new("HOUSE_OBJECTS_BREAK_CURSE_SCROLL_TEMP", 1, ">=")
  self.curseScrollUsed = VarRequirement:new("HOUSE_OBJECTS_BREAK_CURSE_SCROLL_TEMP", 2, ">=")
  self.servantMoved = VarRequirement:new("HOUSE_EVENTS_MAINHALL_BODY_TEMP", 2, ">=")
  self.endingChosen = VarRequirement:new("HOUSE_EVENTS_CHOICE_TEMP", 1, ">=")
  self.snakeKeyTaken = VarRequirement:new("HOUSE_KEYS_MAINHALL_LADDER_TEMP", 1, ">=")
  self.snakeKeyUsed = VarRequirement:new("HOUSE_KEYS_MAINHALL_LADDER_TEMP", 2, ">=")

  self.screamHeard = VarRequirement:new("HOUSE_EVENTS_UPPER_SEHALLWAY_SCREAM_TEMP", 1, ">=")
  self.peekedTheKeyhole = VarRequirement:new("HOUSE_EVENTS_UPPER_SEHALLWAY_KEYHOLE_TEMP", 1, ">=")

  self.scytheHallUnbolted = VarRequirement:new("HOUSE_DOOR_UPPER_SOUTHEAST_BOLTED_TEMP", 1, ">=")
  self.scytheDoorAccessible = Logic.AND(self.scytheKeyTaken, Logic.NOT(self.screamHeard))
  self.statueFloorGemTaken = VarRequirement:new("HOUSE_OBJECTS_PUZZLEROOMGEM_TEMP", 1, ">=")

  self.atTheShrine = LocRequirement:new("At the shrine", SHRINE):addRange(10)
  self.atTheScribblings = LocRequirement:new("At Ormod's scribblings", ORMODS_SCRIBBLINGS):addRange(10)
  self.atThePiano = LocRequirement:new("At the grand piano", GRAND_PIANO):addRange(10)
  self.atTheSkeleton = LocRequirement:new("At the scorched skeleton", SCORCHED_SKELETON):addRange(10)
  self.atTheButler = LocRequirement:new("At the butler", BUTLER):addRange(10)
  self.atTheFrozenServant = LocRequirement:new("At the frozen servant", FROZEN_SERVANT):addRange(6)
  self.atTheKeyHooks = LocRequirement:new("At the key hooks", STOREROOM_KEY):addRange(8)
  self.atTheStorageEastDoor = LocRequirement:new("At the storage room's east door", STANDARD_DOOR):addCoords(wp(2997, 6235, 1))
  self.eyeGemOnTheFloor = LocRequirement:new("The eye gem is on the floor", STATUE_GEM_FLOOR):addRange(20)
  self.currentlyPeeking = VarRequirement:new("HOUSE_CURRENTLY_PEEKING", 1)
  self.peepholeSymbolsKnown = VarRequirement:new("HOUSE_EVENTS_PEEPHOLE_TEMP", 1, ">=")

  self.lenianMentionedTheBrush = DialogRequirement:new({ "hairbrush" }, false, true)
  self.hairbrushGiven = VarRequirement:new("HOUSE_OBJECTS_HAIRBRUSH_TEMP", 2, ">=")
  self.nurseryStairsIntact = VarRequirement:new("HOUSE_EVENTS_TRANSFORMATION_TEMP", 0, "==")
  self.trophyPuzzleDone = VarRequirement:new("HOUSE_PUZZLES_TROPHYROOM_TEMP", 1, ">=")

  self.runIsOn = VarRequirement:new("OPTION_RUN", 1, "==")
  self.runOff = VarRequirement:new("OPTION_RUN", 0, "=="):named("Run turned off")
  self.monsterIsNear = NpcNearby:new("The monster is hunting you", AGGRESSIVE, 20)
  self.eyeStatue1Done = VarRequirement:new("HOUSE_PUZZLES_STATUE_1_TEMP", 2, ">=")
  self.eyeStatue2Done = VarRequirement:new("HOUSE_PUZZLES_STATUE_2_TEMP", 2, ">=")
  self.eyeStatue3Done = VarRequirement:new("HOUSE_PUZZLES_STATUE_3_TEMP", 2, ">=")
  self.eyeStatue4Done = VarRequirement:new("HOUSE_PUZZLES_STATUE_4_TEMP", 2, ">=")
  self.fourthStatuePending = Logic.NOT(self.eyeStatue4Done)
  self.clockHandsTaken = VarRequirement:new("HOUSE_OBJECTS_CLOCKHANDS_TEMP", 1, ">=")
  self.haveClockHands = Logic.OR(self.clockHandsTaken, self.clockHands)
  self.haveOpeningItems = Logic.AND(self.haveRavenKey, self.haveClockHands)
  self.eyeGemTaken = VarRequirement:new("HOUSE_OBJECTS_CLOCKGEM_TEMP", 1, ">=")
  self.libraryGem1Taken = VarRequirement:new("HOUSE_OBJECTS_LIBRARYGEM_1_TEMP", 1, ">=")
  self.libraryGem2Taken = VarRequirement:new("HOUSE_OBJECTS_LIBRARYGEM_2_TEMP", 1, ">=")
  self.libraryChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_1", 1, ">=")
  self.stairsChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_2", 1, ">=")
  self.ancientChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_5", 1, ">=")
  self.safeRoomChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_6", 1, ">=")
  self.basementChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_7", 1, ">=")
  self.snakeChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_3", 1, ">=")
  self.cellChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_8", 1, ">=")
  self.familyChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_9", 1, ">=")
  self.kegRoomChestOpened = VarRequirement:new("HOUSE_CRATE_STATE_4", 1, ">=")
  self.notFirstRun = VarRequirement:new("QUEST_HOUSE", QUEST_COMPLETE, ">=")
  self.runStarted = VarRequirement:new("HOUSE_DND_RUNEDAY", 1, ">=")
  self.replayFinished = VarRequirement:new("HOUSE_DND_REPLAY_COMPLETED", 1, ">=")
  self.lampClaimed = VarRequirement:new("HOUSE_DND_REPLAY_CLAIMED", 1, ">=")
  self.askedMariaForRewards = DialogRequirement:new({ "anything for you" }, false, true)

  self.statueRoomGemTaken = VarRequirement:new("HOUSE_OBJECTS_GAMESROOMGEM_TEMP", 1, ">=")
  self.libraryGemsTaken = Logic.AND(self.libraryGem1Taken, self.libraryGem2Taken)
  self.openingGemsTaken = Logic.AND(self.eyeGemTaken, self.libraryGemsTaken, self.statueRoomGemTaken)
  self.openingComplete = Logic.AND(self.openingGemsTaken, self.spiderKeyTaken, self.fragment1Taken)
  self.ravenDoorAccessible = Logic.OR(self.haveRavenKey, self.ravenKeyUsed)
  self.horrorGemTaken = VarRequirement:new("HOUSE_OBJECTS_HORRORGEM_TEMP", 1, ">=")
  self.pianoKeyUsed = VarRequirement:new("HOUSE_OBJECTS_PIANO_OBJECT_TEMP", 2, ">=")
  self.bileUsed = VarRequirement:new("HOUSE_OBJECTS_BILE_TEMP", 2, ">=")
  self.ashesUsed = VarRequirement:new("HOUSE_OBJECTS_ASHES_TEMP", 2, ">=")
  self.southDoorCleared = VarRequirement:new("HOUSE_DOOR_SOUTH_BASEMENT_HALLWAY_TEMP", 1, ">=")
  self.enteredTheMansion = VarRequirement:new("HOUSE_EVENTS_SEEN_ROWENA_TEMP", 1, ">=")
  self.ghostBehindTheDoor = VarRequirement:new("HOUSE_DOOR_GHOST_BEHIND", 0, ">")
end

---@return nil
function BrokenHome:setupZones()
  self.mansionGround = Zone:new(wp(2900, 6142, 0), wp(3060, 6320, 0))
  self.mansionUpper = Zone:new(wp(2900, 6142, 1), wp(3060, 6320, 1))
  self.mansionTower = Zone:new(wp(2900, 6142, 2), wp(3060, 6320, 2))

  self.mainEntranceRoom = Zone:new(wp(2945, 6250, 0), wp(2965, 6268, 0))
  self.libraryRoom = Zone:new(wp(2955, 6232, 0), wp(2963, 6238, 0))
  self.safeRoom1 = Zone:new(wp(2969, 6264, 0), wp(2982, 6270, 0))
  self.southHorHall1 = Zone:new(wp(2945, 6218, 0), wp(2958, 6222, 0))
  self.ravenKeyRoom = Zone:new(wp(2985, 6265, 0), wp(2990, 6270, 0))
  self.ingramDeskRoom = Zone:new(wp(2944, 6232, 0), wp(2951, 6238, 0))
  self.temporal_hall1 = Zone:new(wp(2947, 6225, 0), wp(2964, 6229, 0))
  self.scrollFragRoom = Zone:new(wp(2993, 6232, 1), wp(2997, 6239, 1))
  self.statueRoom = Zone:new(wp(2977, 6227, 0), wp(2982, 6236, 0))
  self.vertUpperHall1 = Zone:new(wp(2970, 6232, 1), wp(2974, 6246, 1))
  self.upperMainEntrance = Zone:new(wp(2945, 6250, 1), wp(2965, 6269, 1))
  self.deadServantBedroom = Zone:new(wp(3000, 6264, 1), wp(3007, 6270, 1))
  self.curtainRoom = Zone:new(wp(3000, 6256, 1), wp(3007, 6262, 1))
  self.eastHorUpperHall1 = Zone:new(wp(2993, 6249, 1), wp(3006, 6253, 1))
  self.northUpperVertHall1 = Zone:new(wp(2969, 6249, 1), wp(2973, 6261, 1))
  self.northUpperHorHall1 = Zone:new(wp(2968, 6265, 1), wp(2983, 6269, 1))
  self.eyeStatueRoom1 = Zone:new(wp(2985, 6257, 1), wp(2990, 6262, 1))
  self.eyeStatueRoom2 = Zone:new(wp(2977, 6257, 1), wp(2982, 6262, 1))
  self.eyeStatueRoom3 = Zone:new(wp(2977, 6249, 1), wp(2982, 6254, 1))
  self.scytheKeyRoom = Zone:new(wp(2985, 6249, 1), wp(2990, 6254, 1))
  self.scytheKeyHall = Zone:new(wp(2985, 6226, 1), wp(2998, 6230, 1))
  self.safeRoom2 = Zone:new(wp(2992, 6217, 1), wp(2998, 6223, 1))
  self.eastVertHall1 = Zone:new(wp(3002, 6235, 1), wp(3006, 6247, 1))
  self.centralHorHall1 = Zone:new(wp(2981, 6241, 1), wp(2992, 6245, 1))
  self.centralVertHall1 = Zone:new(wp(2970, 6236, 1), wp(2974, 6246, 1))
  self.blownGlassVertHall1 = Zone:new(wp(2985, 6227, 0), wp(2989, 6239, 0))
  self.centeralEasternHorHall1 = Zone:new(wp(2994, 6241, 0), wp(3005, 6245, 0))
  self.skullKeyHall = Zone:new(wp(2961, 6212, 0), wp(2965, 6221, 0))
  self.ormodNoteRoom2 = Zone:new(wp(2993, 6265, 0), wp(2998, 6269, 0))
  self.centralHorHall2 = Zone:new(wp(2961, 6241, 0), wp(2974, 6245, 0))
  self.pianoRoom = Zone:new(wp(2985, 6241, 0), wp(2991, 6247, 0))
  self.skeletonHorrorRoom = Zone:new(wp(2977, 6240, 0), wp(2983, 6247, 0))
  self.basementStairsVerHall = Zone:new(wp(3002, 6260, 0), wp(3006, 6268, 0))
  self.glassBarrierRoom = Zone:new(wp(2944, 6240, 0), wp(2955, 6247, 0))
  self.firstFloorToBasement = Zone:new(wp(2955, 6188, 2), wp(2964, 6196, 2))
  self.safeRoom3 = Zone:new(wp(2953, 6201, 2), wp(2958, 6207, 2))
  self.deadButlerRoom = Zone:new(wp(2946, 6201, 2), wp(2950, 6206, 2))
  self.cleaverRoom = Zone:new(wp(2963, 6201, 2), wp(2971, 6207, 2))
  self.cauldronRoom = Zone:new(wp(2969, 6188, 2), wp(2983, 6196, 2))
  self.drawerChestRoom = Zone:new(wp(2977, 6201, 2), wp(2983, 6207, 2))
  self.pigRoom = Zone:new(wp(2985, 6201, 2), wp(2991, 6207, 2))
  self.furnaceRoom = Zone:new(wp(2984, 6186, 2), wp(2991, 6196, 2))
  self.concoctionHall = Zone:new(wp(2969, 6171, 2), wp(2973, 6182, 2))
  self.snakeKeyRoom = Zone:new(wp(2978, 6177, 2), wp(2987, 6183, 2))
  self.frozenServantRoom = Zone:new(wp(2955, 6177, 2), wp(2966, 6183, 2))
  self.temporalRoom4 = Zone:new(wp(2978, 6168, 2), wp(2987, 6164, 2))
  self.dollKeyRoom1 = Zone:new(wp(2946, 6241, 1), wp(2950, 6246, 1))
  self.dollKeyRoom2 = Zone:new(wp(2954, 6241, 1), wp(2960, 6246, 1))
  self.tuskRoom = Zone:new(wp(2992, 6262, 1), wp(2999, 6270, 1))
  self.thiefRoom = Zone:new(wp(3001, 6250, 0), wp(3005, 6254, 0))
  self.sonShrineRoom = Zone:new(wp(2985, 6265, 1), wp(2989, 6269, 1))
  self.nooseRoom = Zone:new(wp(2976, 6232, 1), wp(2983, 6239, 1))
  self.longestHallPart2 = Zone:new(wp(2970, 6157, 2), wp(2980, 6167, 2))
  self.longestHallPart1 = Zone:new(wp(2947, 6153, 2), wp(2973, 6156, 2))
  self.peepholeView = Zone:new(wp(2960, 6168, 2), wp(2967, 6175, 2))
  self.westernVertHallPlane2 = Zone:new(wp(2946, 6185, 2), wp(2950, 6198, 2))
  self.temporalRoom2 = Zone:new(wp(2953, 6168, 2), wp(2958, 6174, 2))
  self.stairsToBasement1 = Zone:new(wp(2992, 6196, 1), wp(2996, 6205, 1))
  self.stairsToBasement2 = Zone:new(wp(3003, 6196, 1), wp(3007, 6205, 1))
  self.ancientTemporalRoom = Zone:new(wp(2952, 6176, 1), wp(2959, 6190, 1))
  self.ancientDescentStairsRoom = Zone:new(wp(2944, 6176, 1), wp(2951, 6190, 1))
  self.exitEntranceCreepyHoleRoom = Zone:new(wp(2969, 6198, 1), wp(2974, 6202, 1))
  self.creepyHoleRoom = Zone:new(wp(2975, 6195, 1), wp(2987, 6206, 1))
  self.safeTemporalRoom = Zone:new(wp(2944, 6186, 0), wp(2960, 6202, 0))
  self.receptionRoom = Zone:new(wp(2970, 6188, 0), wp(2981, 6196, 0))
  self.ancientBasementWestHall1 = Zone:new(wp(2945, 6171, 0), wp(2949, 6181, 0))
  self.ancientBasementTemporalRoom = Zone:new(wp(2955, 6169, 0), wp(2971, 6181, 0))
  self.ancientBasementSouthWestHall = Zone:new(wp(2953, 6157, 0), wp(2957, 6164, 0))
  self.ancientBasementDestroyed = Zone:new(wp(2987, 6188, 0), wp(2994, 6196, 0))
  self.chainsKeyHall = Zone:new(wp(2977, 6156, 0), wp(2981, 6182, 0))
  self.ancientBasementEastHall = Zone:new(wp(2989, 6176, 0), wp(3002, 6182, 0))
  self.ancientCellBlock = Zone:new(wp(2986, 6145, 0), wp(3003, 6165, 0))
  self.daggerRoom = Zone:new(wp(2977, 6217, 1), wp(2983, 6223, 1))
  self.temporalRoom3 = Zone:new(wp(2985, 6216, 1), wp(2989, 6222, 1))

  self.pressurePlateRoom = Zone:new(wp(2945, 6193, 1), wp(2962, 6208, 1))
end

---@return nil
function BrokenHome:setupSteps()
  self.inTheMansion = ZoneRequirement:new({ self.mansionGround, self.mansionUpper, self.mansionTower })
  self.inTheMainEntrance = ZoneRequirement:new(self.mainEntranceRoom)
  self.inTheSafeRoom = ZoneRequirement:new(self.safeRoom1)
  self.inTheRavenKeyRoom = ZoneRequirement:new(self.ravenKeyRoom)
  self.inTheLibrary = ZoneRequirement:new(self.libraryRoom)
  self.inTheStatueRoom = ZoneRequirement:new(self.statueRoom)
  self.inTheTemporalHall = ZoneRequirement:new(self.temporal_hall1)
  self.inTheDeadServantBedroom = ZoneRequirement:new(self.deadServantBedroom)
  self.inTheCurtainRoom = ZoneRequirement:new(self.curtainRoom)
  self.inEyeStatueRoom1 = ZoneRequirement:new(self.eyeStatueRoom1)
  self.inEyeStatueRoom2 = ZoneRequirement:new(self.eyeStatueRoom2)
  self.inEyeStatueRoom3 = ZoneRequirement:new(self.eyeStatueRoom3)
  self.inTheScytheKeyRoom = ZoneRequirement:new(self.scytheKeyRoom)
  self.inTheUpperMainEntrance = ZoneRequirement:new(self.upperMainEntrance)
  self.inTheSouthHorHall = ZoneRequirement:new(self.southHorHall1)
  self.inTheIngramDeskRoom = ZoneRequirement:new(self.ingramDeskRoom)
  self.inTheVertUpperHall = ZoneRequirement:new(self.vertUpperHall1)
  self.inTheEastUpperHall = ZoneRequirement:new(self.eastHorUpperHall1)
  self.inTheNorthUpperVertHall = ZoneRequirement:new(self.northUpperVertHall1)
  self.inTheNorthUpperHorHall = ZoneRequirement:new(self.northUpperHorHall1)
  self.inSafeRoom2 = ZoneRequirement:new(self.safeRoom2)
  self.inTheScytheKeyHall = ZoneRequirement:new(self.scytheKeyHall)
  self.inTheEastVertHall = ZoneRequirement:new(self.eastVertHall1)
  self.inTheCentralHorHall = ZoneRequirement:new(self.centralHorHall1)
  self.inTheCentralVertHall = ZoneRequirement:new(self.centralVertHall1)
  self.inTheBlownGlassHall = ZoneRequirement:new(self.blownGlassVertHall1)
  self.inTheEastHorHall = ZoneRequirement:new(self.centeralEasternHorHall1)
  self.inTheSkullKeyHall = ZoneRequirement:new(self.skullKeyHall)
  self.inTheOrmodNoteRoom = ZoneRequirement:new(self.ormodNoteRoom2)
  self.inTheCentralHorHall2 = ZoneRequirement:new(self.centralHorHall2)
  self.inThePianoRoom = ZoneRequirement:new(self.pianoRoom)
  self.inTheSkeletonRoom = ZoneRequirement:new(self.skeletonHorrorRoom)
  self.inTheBasementStairsHall = ZoneRequirement:new(self.basementStairsVerHall)
  self.inTheGlassBarrierRoom = ZoneRequirement:new(self.glassBarrierRoom)
  self.inTheButlerRoom = ZoneRequirement:new(self.deadButlerRoom)
  self.inTheBasementLanding = ZoneRequirement:new(self.firstFloorToBasement)
  self.inTheCleaverRoom = ZoneRequirement:new(self.cleaverRoom)
  self.inTheCauldronRoom = ZoneRequirement:new(self.cauldronRoom)
  self.inTheConcoctionHall = ZoneRequirement:new(self.concoctionHall)
  self.inTheDrawerRoom = ZoneRequirement:new(self.drawerChestRoom)
  self.inThePigRoom = ZoneRequirement:new(self.pigRoom)
  self.inTheFurnaceRoom = ZoneRequirement:new(self.furnaceRoom)
  self.inTheFrozenServantRoom = ZoneRequirement:new(self.frozenServantRoom)
  self.inTheSnakeKeyRoom = ZoneRequirement:new(self.snakeKeyRoom)
  self.inTheDollKeyRoom1 = ZoneRequirement:new(self.dollKeyRoom1)
  self.inTheDollKeyRoom2 = ZoneRequirement:new(self.dollKeyRoom2)
  self.inTheTuskRoom = ZoneRequirement:new(self.tuskRoom)
  self.inTheThiefRoom = ZoneRequirement:new(self.thiefRoom)
  self.inTheSonShrineRoom = ZoneRequirement:new(self.sonShrineRoom)
  self.inTheNooseRoom = ZoneRequirement:new(self.nooseRoom)
  self.inTheLongHall = ZoneRequirement:new({ self.longestHallPart1, self.longestHallPart2 })
  self.inThePeepholeView = ZoneRequirement:new(self.peepholeView)
  self.inTheWesternVertHall = ZoneRequirement:new(self.westernVertHallPlane2)
  self.inTheStairsToBasement1 = ZoneRequirement:new(self.stairsToBasement1)
  self.inTheStairsToBasement2 = ZoneRequirement:new(self.stairsToBasement2)
  self.inThePressurePlateRoom = ZoneRequirement:new(self.pressurePlateRoom)
  self.inTheAncientTemporalRoom = ZoneRequirement:new(self.ancientTemporalRoom)
  self.inTheAncientDescentStairsRoom = ZoneRequirement:new(self.ancientDescentStairsRoom)
  self.inTheSafeTemporalRoom = ZoneRequirement:new(self.safeTemporalRoom)
  self.inTheReceptionRoom = ZoneRequirement:new(self.receptionRoom)
  self.inTheBasementTemporalRoom = ZoneRequirement:new(self.ancientBasementTemporalRoom)
  self.inTheBasementWestHall = ZoneRequirement:new(self.ancientBasementWestHall1)
  self.inTheScrollFragRoom = ZoneRequirement:new(self.scrollFragRoom)
  self.inTemporalRoom2 = ZoneRequirement:new(self.temporalRoom2)
  self.inTemporalRoom3 = ZoneRequirement:new(self.temporalRoom3)
  self.inTemporalRoom4 = ZoneRequirement:new(self.temporalRoom4)
  self.atTheKegRoomChest = LocRequirement:new("At the keg room chest", TEMPORAL_CHEST):addCoords(wp(2981, 6169, 2))
  self.inTheCellBlock = ZoneRequirement:new(self.ancientCellBlock)
  self.inTheChainsKeyHall = ZoneRequirement:new(self.chainsKeyHall)
  self.inTheBasementEastHall = ZoneRequirement:new(self.ancientBasementEastHall)
  self.inTheCreepyHole = ZoneRequirement:new({ self.creepyHoleRoom, self.exitEntranceCreepyHoleRoom })
  self.inTheMansionUpper = ZoneRequirement:new(self.mansionUpper)
  self.inTheMansionGround = ZoneRequirement:new(self.mansionGround)
  self.streamPuzzleDone = VarRequirement:new("HOUSE_PUZZLES_BASEMENT3_TEMP", 1)
  self.inTheAsylumSouthwestHall = ZoneRequirement:new(self.ancientBasementSouthWestHall)
  self.inTheDestroyedAsylumRoom = ZoneRequirement:new(self.ancientBasementDestroyed)
  self.inTheDaggerRoom = ZoneRequirement:new(self.daggerRoom)

  self.speakToMaria =
    NpcStep:new(self, "Speak to Maria, south of the Silvarea limestone quarry north-east of Varrock.", MARIA, wp(3360, 3481, 0))
  self.depositEverything = LocStep:new(
    self,
    "Deposit all carried and worn items in the bank deposit box beside Maria.",
    id.Loc._6AWE3_BANK_DEPOSIT_BOX,
    wp(3361, 3479, 0),
    self.emptyInventory,
    self.nothingEquipped
  ):addCoords(wp(3361, 3479, 0))
  self.enterTheMansion = LocStep
    :new(
      self,
      "Enter the mansion. Watch for smoke under doors: right-click Peek before entering a smoky door. Collect food from chests in safe rooms and eat when injured.",
      MANSION_ENTRANCE,
      wp(3363, 3470, 0),
      self.emptyInventory,
      self.nothingEquipped
    )
    :addDialogStep("Enter.")

  self.enterTheSafeRoom = LocStep:new(self, "Open the WEST wall's SOUTH door into the safe room.", STANDARD_DOOR, wp(2946, 6261, 0))
    :addCoords(wp(2946, 6261, 0))
  self.northDoorFromSafeRoom = LocStep:new(self, "Open the north door into the hallway.", STANDARD_DOOR, wp(2971, 6269, 0))
    :addCoords(wp(2971, 6269, 0))
  self.westDoorToKeyRoom = LocStep:new(self, "Open the west door into the room with the raven key.", STANDARD_DOOR, wp(2946, 6220, 0))
    :addCoords(wp(2946, 6220, 0))
  self.takeTheRavenKey = DetailedStep:new(self, "Pick up the raven key from the floor.", wp(2987, 6267, 0), self.ravenKey)
  self.takeTheClockHands = DetailedStep:new(self, "Pick up the clock hands from the floor.", wp(2987, 6267, 0), self.clockHands)
  self.eastDoorFromKeyRoom = LocStep:new(self, "Open the east door into the hallway.", STANDARD_DOOR, wp(2989, 6267, 0))
    :addCoords(wp(2989, 6267, 0))
  self.southDoorFromHall = LocStep:new(self, "Open the south door into the safe room.", STANDARD_DOOR, wp(2947, 6219, 0))
    :addCoords(wp(2947, 6219, 0))
  self.hallToMainEntrance = LocStep:new(self, "Unbolt and open the east door to the main hall.", STANDARD_DOOR, wp(2957, 6220, 0))
    :addCoords(wp(2957, 6220, 0))
  self.mainEntranceToHall = LocStep:new(self, "Open the west wall's north door into the hallway.", STANDARD_DOOR, wp(2946, 6265, 0))
    :addCoords(wp(2946, 6265, 0))
  self.upMainStairs = LocStep:new(self, "Climb the stairs to the upper main hall.", MAIN_STAIRS, wp(2954, 6259, 0))
    :addCoords(wp(2954, 6259, 0))
  self.downMainStairs = LocStep:new(self, "Climb down the stairs to the main hall.", MAIN_STAIRS, wp(2954, 6264, 1))
    :addCoords(wp(2954, 6264, 1))
  self.useTheClockHands = LocStep:new(
    self,
    "Use the clock hands on the grandfather clock for an eye gem.",
    { id.Loc.HOUSE_DININGROOM_CLOCK, id.Loc.HOUSE_DININGROOM_CLOCK_BLANK },
    wp(2970, 6267, 0),
    self.clockHands
  )
    :addCoords(wp(2970, 6267, 0))
    :addIcon(id.Obj.HOUSE_CLOCK_HANDS)
  self.openTheRavenDoor = LocStep:new(self, "Open the east door with the raven key.", STANDARD_DOOR, wp(2964, 6264, 0), self.ravenKey)
    :addCoords(wp(2964, 6264, 0))
  self.southDoorToStudy = LocStep:new(self, "Open the south door into the study.", STANDARD_DOOR, wp(2996, 6242, 0))
    :addCoords(wp(2996, 6242, 0))
  self.libraryNorthDoor = LocStep:new(self, "Open the east door into the library.", STANDARD_DOOR, wp(2950, 6235, 0))
    :addCoords(wp(2950, 6235, 0))
  self.sortTheBooks = BookPuzzleStep:new(self)
  self.pushTheStatues = StatuePuzzleStep:new(self)
  self.searchTheLibraryChest = LocStep:new(
    self,
    "Optional: the temporal chest. You can open it after your next playthrough.",
    TEMPORAL_CHEST,
    wp(2962, 6234, 0),
    self.allSkills10
  )

  self.eastDoorToGlassHall = LocStep
    :new(self, "Open the east door into the hallway with the glass windows.", STANDARD_DOOR, wp(3004, 6243, 0))
    :addCoords(wp(3004, 6243, 0))
  self.northDoorToStairHall = LocStep:new(self, "Open the north door into the hall with the stairs.", STANDARD_DOOR, wp(2987, 6238, 0))
    :addCoords(wp(2987, 6238, 0))
  self.southDoorToGlassHall =
    LocStep:new(self, "Open the south wall's east door into the hallway with the glass windows.", STANDARD_DOOR, wp(2962, 6226, 0))
      :addCoords(wp(2962, 6226, 0))
  self.statueRoomWestDoor = LocStep:new(self, "Open the west door into the study.", STANDARD_DOOR, wp(2956, 6235, 0))
    :addCoords(wp(2956, 6235, 0))
  self.statueRoomNorthDoor = LocStep:new(self, "Open the north door into the hallway.", STANDARD_DOOR, wp(2946, 6237, 0))
    :addCoords(wp(2946, 6237, 0))
  self.statueRoomSouthDoor = LocStep:new(self, "Open the south wall's middle door into the statue room.", STANDARD_DOOR, wp(2959, 6226, 0))
    :addCoords(wp(2959, 6226, 0))
  self.leaveTheStatueRoom = LocStep:new(self, "Open the north door.", STANDARD_DOOR, wp(2980, 6235, 0)):addCoords(wp(2980, 6235, 0))
  self.ascendTheHallStairs = LocStep
    :new(self, "Climb the stairs at the west end of the hall.", id.Loc.HW14_STAIRS_CORNER_M, wp(2948, 6226, 0))
    :addCoords(wp(2948, 6226, 0))
  self.descendTheHallStairs =
    LocStep:new(self, "Climb down the stairs to the ground-floor hall.", id.Loc.HW14_STANDARD_STAIRS_L_DOWN_M, wp(2971, 6243, 1))
      :addCoords(wp(2971, 6243, 1))
  self.searchTheResearchNotes =
    LocStep:new(self, "Search Ingram's research notes for the spider key and a scroll fragment.", RESEARCH_NOTES, wp(2996, 6234, 1))
      :addCoords(wp(2996, 6234, 1))
  self.ingramEastDoor = LocStep:new(self, "Open the east door into the corridor.", STANDARD_DOOR, wp(2973, 6244, 1))
    :addCoords(wp(2973, 6244, 1))
  self.eastDoorAfterUpperCutscene = LocStep:new(self, "Open the east door at the end of the corridor.", STANDARD_DOOR, wp(2991, 6243, 1))
    :addCoords(wp(2991, 6243, 1))
  self.enterResearchRoom =
    LocStep:new(self, "Open the west wall's south door into the room with Ingram's research notes.", STANDARD_DOOR, wp(3003, 6237, 1))
      :addCoords(wp(3003, 6237, 1))
  self.storageEastDoor = LocStep:new(self, "Open the east door into the hallway.", STANDARD_DOOR, wp(2997, 6235, 1))
    :addCoords(wp(2997, 6235, 1))
  self.westWallNorthDoorToSpider = LocStep:new(self, "Open the west wall's north door into the corridor.", STANDARD_DOOR, wp(3003, 6245, 1))
    :addCoords(wp(3003, 6245, 1))
  self.westDoorToSpiderKey = LocStep:new(self, "Open the west door into the hall with the stairs.", STANDARD_DOOR, wp(2982, 6243, 1))
    :addCoords(wp(2982, 6243, 1))
  self.unboltTheLobbyDoor = LocStep:new(self, "Unbolt and open the south door to the upstairs lobby.", STANDARD_DOOR, wp(2972, 6237, 1))
    :addCoords(wp(2972, 6237, 1))
  self.upperLobbyToStairHall =
    LocStep:new(self, "Open the north wall's east door into the hall with the stairs.", STANDARD_DOOR, wp(2963, 6267, 1))
      :addCoords(wp(2963, 6267, 1))
  self.openTheSpiderDoor = LocStep:new(
    self,
    "Open the WEST door with the spider key.",
    STANDARD_DOOR,
    wp(2946, 6265, 1),
    self.spiderKey:copy():hideConditioned(self.spiderKeyUsed)
  ):addCoords(wp(2946, 6265, 1))

  self.reachTheStatueKey =
    LocStep:new(self, "Open the SOUTH door.", STANDARD_DOOR, wp(3004, 6250, 1)):addCoords(wp(3004, 6250, 1)):addDialogStep("Yes")
  self.searchTheDeadServantLoc = LocStep:new(self, "Search the dead servant for the fifth eye gem.", DEAD_SERVANT, wp(3003, 6266, 1))
    :addDialogStep("Yes")
  self.searchTheDeadServantLoc:setMaxDistance(30)
  self.drawTheCurtain =
    LocStep:new(self, "Draw back the curtain.", BATHROOM_CURTAIN, wp(3001, 6257, 1)):addCoords(wp(3001, 6257, 1)):addDialogStep("Yes")
  self.talkToTheFacelessServant = LocStep:new(self, "Talk to the faceless servant for the statue key.", FACELESS_SERVANT, wp(3003, 6258, 1))
    :addDialogStep("Yes")
  self.talkToTheFacelessServant:setMaxDistance(30)
  self.statueDoorEast = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(3006, 6260, 1)):addCoords(wp(3006, 6260, 1))
  self.statueDoorNorth = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(3005, 6269, 1)):addCoords(wp(3005, 6269, 1))
  self.statueDoorNorth2 = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2995, 6252, 1)):addCoords(wp(2995, 6252, 1))
  self.statueDoorEast2 = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2972, 6259, 1)):addCoords(wp(2972, 6259, 1))
  self.openTheStatueDoor = LocStep:new(
    self,
    "Open the SOUTH wall's WEST door with the statue key.",
    STANDARD_DOOR,
    wp(2975, 6266, 1),
    self.statueKey:copy():hideConditioned(self.statueKeyUsed)
  ):addCoords(wp(2975, 6266, 1))

  self.takeTheStatueEyeGem = LocStep:new(self, "Take the eye gem off the floor.", STATUE_GEM_FLOOR, wp(2987, 6259, 1))
  self.eyeStatueOne = LocStep:new(self, "Investigate the first statue, once for each eye gem.", EYE_STATUE_1, wp(2988, 6259, 1))
  self.eyeStatueOne:setMaxDistance(STATUE_RANGE)
  self.eyeStatueTwo = LocStep:new(self, "Investigate the second statue, once for each eye gem.", EYE_STATUE_2, wp(2979, 6260, 1))
  self.eyeStatueTwo:setMaxDistance(STATUE_RANGE)
  self.eyeStatueThree = LocStep:new(self, "Investigate the third statue, once for each eye gem.", EYE_STATUE_3, wp(2979, 6251, 1))
  self.eyeStatueThree:setMaxDistance(STATUE_RANGE)
  self.westDoorToStatueTwo = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2986, 6260, 1)):addCoords(wp(2986, 6260, 1))
  self.southDoorToStatueThree = LocStep:new(self, "Open the SOUTH door.", STANDARD_DOOR, wp(2979, 6258, 1)):addCoords(wp(2979, 6258, 1))
  self.eastDoorToScytheKey = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2981, 6251, 1)):addCoords(wp(2981, 6251, 1))
  self.takeTheScytheKeyStep = LocStep:new(
    self,
    "Take the scythe key from the floor.",
    { id.Loc.HOUSE_UPPER_SEHALL_KEY_FLOOR, id.Loc.HOUSE_UPPER_SEHALL_KEY_FLOOR_VIS },
    wp(2988, 6252, 1)
  ):addCoords(wp(2988, 6252, 1))
  self.scytheExitWest = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2986, 6251, 1)):addCoords(wp(2986, 6251, 1))
  self.scytheExitNorth = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2979, 6253, 1)):addCoords(wp(2979, 6253, 1))
  self.scytheExitEast = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2981, 6260, 1)):addCoords(wp(2981, 6260, 1))
  self.scytheExitNorth2 = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2988, 6261, 1)):addCoords(wp(2988, 6261, 1))
  self.scytheExitWest2 = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2969, 6267, 1)):addCoords(wp(2969, 6267, 1))
  self.scytheExitSouth = LocStep:new(self, "Open the SOUTH door.", STANDARD_DOOR, wp(2971, 6250, 1)):addCoords(wp(2971, 6250, 1))
  self.scytheExitEast2 = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(3005, 6251, 1)):addCoords(wp(3005, 6251, 1))
  self.openTheScytheDoor = LocStep:new(
    self,
    "Open the EAST door with the scythe key.",
    STANDARD_DOOR,
    wp(2964, 6264, 1),
    self.scytheKey:copy():hideConditioned(self.scytheKeyUsed)
  ):addCoords(wp(2964, 6264, 1))

  self.enterTheShrineRoom = LocStep:new(self, "Open the SOUTH wall's EAST door to the safe room.", STANDARD_DOOR, wp(2997, 6227, 1))
    :addCoords(wp(2997, 6227, 1))
  self.investigateTheShrine =
    LocStep:new(self, "Investigate the shrine for the grand piano key and the skull key.", SHRINE, wp(2994, 6218, 1))
  self.shrineRoomNorthDoor = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2996, 6222, 1)):addCoords(wp(2996, 6222, 1))
  self.peekAfterTheScream = LocStep
    :new(self, 'Right-click Peek through the west door, then click "Go Back".', STANDARD_DOOR, wp(2986, 6228, 1))
    :addCoords(wp(2986, 6228, 1))
  self.unboltTheNorthDoor = LocStep:new(self, "Open the NORTH wall's EAST door, unbolting it.", STANDARD_DOOR, wp(2997, 6229, 1))
    :addCoords(wp(2997, 6229, 1))
  self.westWallNorthDoor = LocStep:new(self, "Open the west wall's north door.", STANDARD_DOOR, wp(3003, 6245, 1))
    :addCoords(wp(3003, 6245, 1))

  self.throughTheShatteringGlass =
    LocStep:new(self, "Open the west door into the hallway. Keep moving after the glass shatters.", STANDARD_DOOR, wp(2986, 6229, 0))
      :addCoords(wp(2986, 6229, 0))
      :setOverlayText("Do not stop here. Keep moving to the door.")
  self.westDoorFromTheEastHall = LocStep:new(self, "Open the west door to the main hall.", STANDARD_DOOR, wp(2995, 6243, 0))
    :addCoords(wp(2995, 6243, 0))
    :setOverlayText("The next room is not safe. Keep moving once you are through.")

  self.openTheSkullDoor = LocStep:new(
    self,
    "Open the NORTH door with the skull key.",
    STANDARD_DOOR,
    wp(2952, 6221, 0),
    self.skullKey:copy():hideConditioned(self.skullKeyUsed)
  ):addCoords(wp(2952, 6221, 0))
  self.eastWallSouthDoor = LocStep:new(self, "Open the EAST wall's SOUTH door.", STANDARD_DOOR, wp(2964, 6214, 0))
    :addCoords(wp(2964, 6214, 0))
  self.searchOrmodsScribblings =
    LocStep:new(self, "Search Ormod's scribblings for a scroll fragment.", ORMODS_SCRIBBLINGS, wp(2995, 6267, 0))
  self.westDoorFromTheScribblings = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2994, 6267, 0)):addCoords(wp(2994, 6267, 0))
  self.northDoorTowardThePiano = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2963, 6220, 0)):addCoords(wp(2963, 6220, 0))
  self.westDoorTowardThePiano = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2962, 6243, 0)):addCoords(wp(2962, 6243, 0))
  self.playTheGrandPiano =
    LocStep:new(self, "Put the grand piano key back into the piano, then play it.", GRAND_PIANO, wp(2987, 6244, 0), self.pianoKey)
  self.southHiddenDoorToPurple = LocStep:new(self, "Open the SOUTH hidden door to the purple area.", SECRET_DOOR, wp(2987, 6242, 0))
    :addCoords(wp(2987, 6242, 0))
    :setOverlayText("The next room is not safe. Keep moving once you are through.")
  self.searchTheScorchedSkeleton =
    LocStep:new(self, "Search the scorched skeleton in the SOUTH-EAST corner for an eye gem.", SCORCHED_SKELETON, wp(2982, 6241, 0))
      :setOverlayText("Hold Spacebar to search. Do not linger here.")
  self.northHiddenDoor = LocStep:new(self, "Open the NORTH hidden door.", SECRET_DOOR, wp(2979, 6246, 0)):addCoords(wp(2979, 6246, 0))
  self.eastDoorFromTheSkeleton = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2990, 6245, 0)):addCoords(wp(2990, 6245, 0))
  self.southWallEastDoorToTheStairs = LocStep:new(self, "Open the SOUTH wall's EAST door.", STANDARD_DOOR, wp(2972, 6242, 0))
    :addCoords(wp(2972, 6242, 0))
  self.descendToTheCellar = LocStep:new(self, "Descend the stairs to the cellar.", id.Loc.HW14_STANDARD_STAIRS_L_DOWN_M, wp(3003, 6261, 0))
    :addCoords(wp(3003, 6261, 0))

  self.westWallNorthDoorToTheButler = LocStep:new(self, "Open the WEST wall's NORTH door.", CELLAR_DOOR, wp(2956, 6194, 2))
    :addCoords(wp(2956, 6194, 2))
  self.walkTheBrokenGlass = LocStep:new(
    self,
    "Walk across the room, waiting on the marked safe tiles between knife throws, then open the south wall's east door.",
    CELLAR_DOOR,
    wp(2969, 6202, 2),
    self.runOff
  )
    :addCoords(wp(2969, 6202, 2))
    :addTileMarkers(wp(2965, 6202, 2), wp(2965, 6205, 2), wp(2969, 6205, 2), wp(2967, 6202, 2))
    :setOverlayText("Run OFF. Wait on a marked tile until the knives pass.")
  self.northWallMiddleDoor = LocStep:new(self, "Open the north wall's middle door.", CELLAR_DOOR, wp(2975, 6195, 2))
    :addCoords(wp(2975, 6195, 2))
  self.searchTheDrawers = LocStep:new(self, "Search the chest of drawers for a large pipette.", DRAWERS, wp(2978, 6203, 2))
  self.leaveTheDrawersRoom = LocStep:new(self, "Open the south door to return to the cauldron room.", CELLAR_DOOR, wp(2980, 6202, 2))
    :addCoords(wp(2980, 6202, 2))
  self.enterThePigRoom = LocStep:new(self, "Open the north wall's east door into the pig room.", CELLAR_DOOR, wp(2980, 6195, 2))
    :addCoords(wp(2980, 6195, 2))
  self.usePipetteOnThePig = LocStep:new(self, "Use the large pipette on the pig for its bile.", PIG, wp(2987, 6205, 2), self.pipette)
    :addIcon(id.Obj.HOUSE_CONCOCTION_PIPETTE)
  self.southDoorFromThePig = LocStep:new(self, "Open the south door to return to the cauldron room.", CELLAR_DOOR, wp(2988, 6202, 2))
    :addCoords(wp(2988, 6202, 2))
  self.eastDoorToTheFurnace = LocStep:new(self, "Open the east door into the furnace room.", CELLAR_DOOR, wp(2982, 6192, 2))
    :addCoords(wp(2982, 6192, 2))
  self.searchTheFurnace = LocStep:new(self, "Search the furnace for human ashes.", FURNACE, wp(2988, 6190, 2))
  self.westDoorFromTheFurnace =
    LocStep:new(self, "Open the west door to return to the cauldron room.", id.Loc.HW14_DOOR_ASYLUM_INTERIOR, wp(2985, 6190, 2))
      :addCoords(wp(2985, 6190, 2))
  self.useTheBileOnTheCauldron = LocStep
    :new(self, "Use the large pipette of pig bile on the cauldron.", CAULDRON, wp(2971, 6190, 2), self.pigBile)
    :addIcon(id.Obj.HOUSE_CONCOCTION_BILE)
  self.useTheAshesOnTheCauldron = LocStep:new(self, "Use the human ashes on the cauldron.", CAULDRON, wp(2971, 6190, 2), self.humanAshes)
    :addIcon(id.Obj.HOUSE_CONCOCTION_ASHES)
  self.fillThePipetteFromTheCauldron =
    LocStep
      :new(self, "Use the large pipette on the cauldron to draw off the alkaline concoction.", CAULDRON, wp(2971, 6190, 2), self.pipette)
      :addIcon(id.Obj.HOUSE_CONCOCTION_PIPETTE)
  self.dissolveTheSouthDoor = LocStep:new(
    self,
    "Use the pipette of alkaline concoction on the hidden SOUTH door, then open it.",
    id.Loc.HW14_BASEMENT_MEMBRANE_LOCKED,
    wp(2973, 6189, 2),
    self.concoction
  )
    :addCoords(wp(2973, 6189, 2))
    :addIcon(id.Obj.HOUSE_CONCOCTION_FINAL)
  self.openTheSouthDoor = LocStep:new(self, "Open the south door where you removed the ectoplasm.", CELLAR_DOOR, wp(2973, 6189, 2))
    :addCoords(wp(2973, 6189, 2))
  self.westDoorToTheServant = LocStep
    :new(self, "Open the west door and agree to carry on past the screaming.", CELLAR_DOOR, wp(2970, 6179, 2))
    :addCoords(wp(2970, 6179, 2))
    :addDialogStep("Yes")
  self.investigateTheFrozenServant = LocStep
    :new(self, "Investigate the frozen servant for the doll key.", FROZEN_SERVANT, wp(2960, 6179, 2))
    :addDialogStep("Take the key?")
    :addDialogStep("Pull the key free?")
    :addDialogStep("Yes")
  self.eastDoorFromTheServant = LocStep:new(self, "Open the east door.", CELLAR_DOOR, wp(2965, 6180, 2)):addCoords(wp(2965, 6180, 2))
  self.eastDoorToTheLadder = LocStep:new(self, "Open the north door on the east wall.", CELLAR_DOOR, wp(2972, 6179, 2))
    :addCoords(wp(2972, 6179, 2))
  self.westDoorFromTheLadder = LocStep:new(self, "Open the west door.", CELLAR_DOOR, wp(2979, 6180, 2)):addCoords(wp(2979, 6180, 2))
  self.mainHallSecretDoor = LocStep:new(self, "Open the fake wall to return to the cellar.", SECRET_DOOR, wp(2964, 6267, 0))
    :addCoords(wp(2964, 6267, 0))
  self.optionalChestDoor = LocStep
    :new(self, "Optional: open the EAST wall's SOUTH door to a temporal chest.", CELLAR_DOOR, wp(2972, 6174, 2))
    :addCoords(wp(2972, 6174, 2))
  self.optionalChestSearch =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2955, 6173, 2), self.allSkills40)
  self.takeTheSnakeKey = LocStep:new(self, "Take the snake key from the hooks beside the ladder.", STOREROOM_KEY, wp(2984, 6182, 2))

  self.climbTheSnakeLadder =
    LocStep:new(self, "Climb the ladder.", LADDER, wp(2985, 6182, 2), self.snakeKey:copy():hideConditioned(self.snakeKeyUsed))
      :addCoords(wp(2985, 6182, 2))
      :addDialogStep("Yes")
      :setOverlayText("What is above is not safe. Keep moving once you are up.")
  self.stairsToTheUpperHall = LocStep:new(self, "Use the stairs in the CENTRE of the grand hall.", MAIN_STAIRS, wp(2954, 6259, 0))
    :addCoords(wp(2954, 6259, 0))
    :setOverlayText("Do not stop in here. Keep moving.")
  self.westDoorFromTheGrandHall = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2946, 6265, 1)):addCoords(wp(2946, 6265, 1))
  self.openTheDollDoor = LocStep:new(
    self,
    "Open the WEST door with the doll key.",
    STANDARD_DOOR,
    wp(2994, 6251, 1),
    self.dollKey:copy():hideConditioned(self.dollKeyUsed)
  ):addCoords(wp(2994, 6251, 1))
  self.ascendTheNurseryStairs = LocStep:new(self, "Ascend the stairs.", NURSERY_STAIRS, wp(2947, 6243, 1)):addCoords(wp(2947, 6243, 1))
  self.takeTheTusksKey = LocStep:new(self, "Take the tusks key from the floor.", TUSKS_KEY_FLOOR, wp(2957, 6245, 1))
  self.talkToTheSpirit =
    NpcStep:new(self, "Talk to the Emaciated Spirit. He knows where the hairbrush is.", EMACIATED_SPIRIT, wp(2958, 6243, 1))
  self.descendFromTheNursery = LocStep:new(self, "Descend the stairs.", NURSERY_DOWN, wp(2955, 6244, 1)):addCoords(wp(2955, 6244, 1))
  self.eastDoorFromTheDollRoom = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2949, 6243, 1)):addCoords(wp(2949, 6243, 1))
  self.northDoorToTheTrophyRoom = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2995, 6252, 1)):addCoords(wp(2995, 6252, 1))
  self.eastDoorTowardTheTrophyRoom = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2972, 6259, 1)):addCoords(wp(2972, 6259, 1))
  self.openTheTusksDoor = LocStep:new(
    self,
    "Open the SOUTH wall's EAST door with the tusks key.",
    STANDARD_DOOR,
    wp(2981, 6266, 1),
    self.tusksKey:copy():hideConditioned(self.tusksKeyUsed)
  ):addCoords(wp(2981, 6266, 1))
  self.investigateTheBust = LocStep:new(self, "Investigate the bust.", TROPHY_BUST, wp(2998, 6266, 1))
  self.enterTheTrapDoor = LocStep:new(self, "Enter the trap door to the SOUTH-WEST.", TROPHY_TRAPDOOR, wp(2993, 6263, 1))
    :addCoords(wp(2993, 6263, 1))
  self.searchTheThief = LocStep:new(self, "Search the thief for an eye gem.", THIEF, wp(3003, 6253, 0))
  self.climbTheThiefLadder = LocStep:new(self, "Climb the ladder.", LADDER, wp(3003, 6252, 0)):addCoords(wp(3003, 6252, 0))
  self.northDoorFromTheTuskRoom = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2997, 6269, 1)):addCoords(wp(2997, 6269, 1))
  self.southWallWestDoor = LocStep:new(self, "Open the SOUTH wall's WEST door.", STANDARD_DOOR, wp(2975, 6266, 1))
    :addCoords(wp(2975, 6266, 1))
  self.westDoorTowardTheFourthStatue = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2986, 6260, 1))
    :addCoords(wp(2986, 6260, 1))
  self.southDoorTowardTheFourthStatue = LocStep:new(self, "Open the SOUTH door.", STANDARD_DOOR, wp(2979, 6258, 1))
    :addCoords(wp(2979, 6258, 1))
  self.eastDoorToTheFourthStatue = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2981, 6251, 1)):addCoords(wp(2981, 6251, 1))
  self.investigateTheFourthStatue = LocStep:new(self, "Investigate the statue, once for each eye gem.", EYE_STATUE_4, wp(2988, 6251, 1))
  self.investigateTheFourthStatue:setMaxDistance(STATUE_RANGE)
  self.eastSecretDoorToTheShrine = LocStep:new(self, "Open the EAST secret door to the safe room.", SECRET_DOOR, wp(2989, 6253, 1))
    :addCoords(wp(2989, 6253, 1))

  self.takeTheHairbrush = LocStep:new(self, "Take the mother's hairbrush from the shrine of the son.", SON_SHRINE, wp(2987, 6267, 1))
  self.westSecretDoorFromTheShrine = LocStep:new(self, "Open the WEST secret door.", SECRET_DOOR, wp(2986, 6266, 1))
    :addCoords(wp(2986, 6266, 1))
  self.westDoorFromTheStatueRoom = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2986, 6251, 1)):addCoords(wp(2986, 6251, 1))
  self.northDoorTowardTheNursery = LocStep:new(self, "Open the NORTH door.", STANDARD_DOOR, wp(2979, 6253, 1)):addCoords(wp(2979, 6253, 1))
  self.eastDoorTowardTheNursery = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2981, 6260, 1)):addCoords(wp(2981, 6260, 1))
  self.northDoorOutOfTheStatueRoom = LocStep:new(self, "Open the NORTH door to leave the statue room.", STANDARD_DOOR, wp(2988, 6261, 1))
    :addCoords(wp(2988, 6261, 1))
  self.westDoorTowardTheNursery = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2969, 6267, 1)):addCoords(wp(2969, 6267, 1))
  self.southDoorTowardTheNursery = LocStep:new(self, "Open the SOUTH door.", STANDARD_DOOR, wp(2971, 6250, 1)):addCoords(wp(2971, 6250, 1))
  self.westDoorToTheNursery = LocStep:new(self, "Open the WEST door.", STANDARD_DOOR, wp(2994, 6251, 1)):addCoords(wp(2994, 6251, 1))
  self.ascendToTheSpirit = LocStep:new(self, "Ascend the stairs.", NURSERY_STAIRS, wp(2947, 6243, 1)):addCoords(wp(2947, 6243, 1))
  self.giveLenianTheBrush = NpcStep:new(
    self,
    "Give the Emaciated Spirit the hairbrush and finish the dialogue for the noose key.",
    EMACIATED_SPIRIT,
    wp(2958, 6243, 1),
    self.hairbrush
  )
  self.eastDoorFromLenian = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2949, 6243, 1)):addCoords(wp(2949, 6243, 1))
  self.eastDoorToThePurpleHall = LocStep:new(self, "Open the EAST door to the purple area.", STANDARD_DOOR, wp(3005, 6251, 1))
    :addCoords(wp(3005, 6251, 1))
    :setOverlayText("The next room is not safe. Keep moving once you are through.")
  self.unboltTheNorthDoorAgain = LocStep:new(self, "Open the NORTH door, unbolting it.", STANDARD_DOOR, wp(2963, 6267, 1))
    :addCoords(wp(2963, 6267, 1))
  self.eastDoorTowardTheNooseDoor = LocStep:new(self, "Open the east door into the corridor.", STANDARD_DOOR, wp(2973, 6244, 1))
    :addCoords(wp(2973, 6244, 1))
    :setOverlayText("What is in the next room kills outright. Go straight for the door.")
  self.openTheNooseDoor = LocStep:new(
    self,
    "Open the south door into the master bedroom.",
    STANDARD_DOOR,
    wp(2983, 6242, 1),
    self.nooseKey:copy():hideConditioned(self.nooseKeyUsed)
  ):addCoords(wp(2983, 6242, 1))
  self.leaveTheMasterBedroom = LocStep:new(self, "Open the north door to leave the bedroom.", STANDARD_DOOR, wp(2978, 6238, 1))
    :addCoords(wp(2978, 6238, 1))
  self.climbIntoTheCupboard = LocStep:new(self, "Open the cupboard and climb into it.", MASTER_CUPBOARD, wp(2982, 6233, 1))
    :addCoords(wp(2982, 6233, 1))
  self.descendFromTheAttic = LocStep:new(self, "Use the ladder to return to the bedroom.", id.Loc.HW14_ATTIC_LADDER, wp(2979, 6165, 2))
    :addCoords(wp(2979, 6165, 2))
  self.followTheCorridorAndPeek =
    LocStep:new(self, "Follow the corridor and right-click Peek through the peephole on the north wall.", PEEPHOLE, wp(2956, 6155, 2))
      :addCoords(wp(2956, 6155, 2))
  self.watchThePeepholeSymbols = DetailedStep:new(self, "Keep watching until you memorise the symbols on the wall.")
  self.finishThePeepholePeek = DetailedStep:new(self, "You have memorised the symbols. Click Go Back to return to the corridor.")
    :addDialogStep("Go Back")
    :addDialogInterfaces(id.Interface.HOUSE_KEYHOLE_OVERLAY)
  self.followTheCorridorAndPeek:addSubSteps(self.watchThePeepholeSymbols, self.finishThePeepholePeek)
  self.openTheAtticWestDoor = LocStep:new(self, "Open the west door, unbolting it.", SECRET_DOOR, wp(2948, 6156, 2))
    :addCoords(wp(2948, 6156, 2))
  self.eastWallNorthDoorInTheHall =
    LocStep:new(self, "Open the east wall's north door to the cellar landing.", CELLAR_DOOR, wp(2949, 6196, 2)):addCoords(wp(2949, 6196, 2))
  self.descendTheCorridorStairs =
    LocStep:new(self, "Descend the stairs to the lower landing.", id.Loc.HW14_STANDARD_STAIRS_CORRIDOR_DOWN, wp(2961, 6189, 2))
      :addCoords(wp(2961, 6189, 2))
  self.eastDoorToTheBasementStairs = LocStep:new(self, "Open the east door.", CELLAR_DOOR, wp(2995, 6199, 1)):addCoords(wp(2995, 6199, 1))
  self.descendToTheBasement =
    LocStep:new(self, "Descend the stairs into the pressure-plate room.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_DOWN, wp(3004, 6202, 1))
      :addCoords(wp(3004, 6202, 1))
  self.descendBehindTheAncientDoor =
    LocStep:new(self, "Descend the stairs behind the ancient door.", id.Loc.HW14_STANDARD_STAIRS_CORRIDOR_DOWN, wp(2962, 6201, 1))
      :addCoords(wp(2962, 6201, 1))
  self.descendFromTheAncientTemporal =
    LocStep:new(self, "Descend the stairs to the next landing.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_DOWN, wp(2953, 6187, 1))
      :addCoords(wp(2953, 6187, 1))
  self.descendTheAncientStairs = LocStep
    :new(self, "Descend the stairs into the cavern.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_DOWN, wp(2948, 6177, 1))
    :addCoords(wp(2948, 6177, 1))
  self.climbDownTheGear = LocStep:new(
    self,
    "Use the mountaineering gear to climb down to the safe room.",
    id.Loc.HOUSE_OBSTACLE_MOUNTAINEERING_GEAR,
    wp(2977, 6202, 1)
  )
    :addCoords(wp(2977, 6202, 1))
    :addDialogStep("Yes.")

  self.eastDoorFromTheSafeTemporal =
    LocStep:new(self, "Open the east door into the asylum reception.", id.Loc.HW14_DOOR_ASYLUM_MAIN_OUTSIDE, wp(2959, 6194, 0))
      :addCoords(wp(2959, 6194, 0))
  self.searchTheReceptionDesk =
    LocStep:new(self, "Search the reception desk for Nabor's notes on insanity and the chains key.", RECEPTION_DESK, wp(2978, 6189, 0))
      :addCoords(wp(2978, 6189, 0))
  self.northDoorFromTheReception = LocStep:new(self, "Open the north door into the asylum corridor.", ASYLUM_DOOR, wp(2977, 6195, 0))
    :addCoords(wp(2977, 6195, 0))
  self.eastDoorFromTheAncientStairs = LocStep:new(self, "Open the east door into the asylum hall.", ASYLUM_DOOR, wp(2948, 6179, 0))
    :addCoords(wp(2948, 6179, 0))
  self.openTheChainsDoor = LocStep:new(
    self,
    "Open the east door with the chains key.",
    ASYLUM_DOOR,
    wp(2970, 6171, 0),
    self.chainsKey:copy():hideConditioned(self.chainsKeyUsed)
  ):addCoords(wp(2970, 6171, 0))
  self.searchTheButler = LocStep:new(self, "Search the butler for the cleaver key.", BUTLER, wp(2947, 6205, 2))
  self.eastDoorFromTheButler = LocStep:new(self, "Open the EAST door.", CELLAR_DOOR, wp(2949, 6204, 2)):addCoords(wp(2949, 6204, 2))
  self.openTheCleaverDoor = LocStep:new(
    self,
    "Open the north wall's east door into the glass room.",
    CELLAR_DOOR,
    wp(2961, 6195, 2),
    self.cleaverKey:copy():hideConditioned(self.cleaverKeyUsed),
    self.runOff
  )
    :addCoords(wp(2961, 6195, 2))
    :setOverlayText("Turn your run off before you go through.")

  self.optionalTemporalChestOpen2 =
    LocStep:new(self, "Optional: open and search the temporal chest by the staircase.", TEMPORAL_CHEST, wp(2949, 6227, 0), self.allSkills20)

  self.optionalSafeRoom3 = LocStep
    :new(self, "Optional: open the NORTH wall's WEST door to a safe room with food.", CELLAR_DOOR, wp(2958, 6195, 2))
    :addCoords(wp(2958, 6195, 2))
    :addDialogStep("Yes")

  self.optionalTemporalChest2 =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2981, 6169, 2), self.allSkills30)

  self.optionalTemporalChestOpen3 =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2958, 6183, 1), self.allSkills50)

  self.optionalTemporalChestOpen4 =
    LocStep:new(self, "Optional: open and search the temporal chest to the south.", TEMPORAL_CHEST, wp(2952, 6188, 0), self.allSkills60)

  self.optionalTemporalChestOpen5 = LocStep:new(
    self,
    "Optional: open and search the temporal chest to the north-west.",
    TEMPORAL_CHEST,
    wp(2959, 6179, 0),
    self.allSkills70
  )
  self.optionalTemporalChestOpen6 = LocStep:new(
    self,
    "Optional: open and search the temporal chest to the north-east.",
    TEMPORAL_CHEST,
    wp(3001, 6163, 0),
    self.allSkills80
  )

  self.combineTheFragmentsAnd = DetailedStep:new(
    self,
    "Use the three scroll fragments on Nabor's notes on insanity to make a Break Curse scroll.",
    nil,
    self.naborNotes
  )
  self.optionalTemporalChest3 =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2988, 6218, 1), self.allSkills90)
  self.openEastDoor25 = LocStep:new(self, "Open the east door toward the cells.", ASYLUM_DOOR, wp(2980, 6169, 0))
    :addCoords(wp(2980, 6169, 0))
  self.openEastDoor26 = LocStep:new(self, "Open the east door into the cell block.", ASYLUM_DOOR, wp(3001, 6179, 0))
    :addCoords(wp(3001, 6179, 0))
  self.headToTheSouth = LocStep:new(self, "Take the dagger key off the floor of the SOUTH-WEST cell.", DAGGER_KEY_FLOOR, wp(2992, 6147, 0))
    :addCoords(wp(2992, 6147, 0))
  self.openWestDoor18 = LocStep:new(self, "Open the west door out of the cell block.", ASYLUM_DOOR, wp(2987, 6155, 0))
    :addCoords(wp(2987, 6155, 0))
  self.openWestDoor19 = LocStep:new(self, "Open the west door into the long corridor.", ASYLUM_DOOR, wp(2990, 6179, 0))
    :addCoords(wp(2990, 6179, 0))
  self.openWestDoor20 = LocStep:new(self, "Open the west door into the asylum hall.", ASYLUM_DOOR, wp(2978, 6180, 0))
    :addCoords(wp(2978, 6180, 0))
  self.openWestDoor21 = LocStep:new(self, "Open the west door toward reception.", ASYLUM_DOOR, wp(2955, 6171, 0))
    :addCoords(wp(2955, 6171, 0))
  self.openSouthDoor9 = LocStep:new(self, "Open the south door into reception.", ASYLUM_DOOR, wp(2947, 6172, 0))
    :addCoords(wp(2947, 6172, 0))
  self.openWestDoorTo2 = LocStep:new(self, "Open the west door into the safe room.", id.Loc.HW14_DOOR_ASYLUM_MAIN_INSIDE, wp(2971, 6192, 0))
    :addCoords(wp(2971, 6192, 0))

  self.climbTheRope = LocStep:new(self, "Climb the rope.", CAVE_ROPE, wp(2946, 6194, 0)):addCoords(wp(2946, 6194, 0))
  self.ascendTheStairs3 = LocStep:new(self, "Climb the stairs out of the cavern.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_UP, wp(2970, 6199, 1))
    :addCoords(wp(2970, 6199, 1))
  self.ascendTheStairs5 =
    LocStep:new(self, "Climb the stairs out of the pressure-plate room.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_UP, wp(2945, 6193, 1))
      :addCoords(wp(2945, 6193, 1))
  self.ascendTheStairs4 = LocStep
    :new(self, "Climb the stairs to the pressure-plate room.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_UP, wp(2953, 6177, 1))
    :addCoords(wp(2953, 6177, 1))
  self.ascendTheStairsTo2 = LocStep
    :new(self, "Climb the stairs to the next landing.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_UP, wp(2948, 6187, 1))
    :addCoords(wp(2948, 6187, 1))
  self.openWestDoor22 = LocStep:new(self, "Open the west door to the upper staircase.", CELLAR_DOOR, wp(3004, 6199, 1))
    :addCoords(wp(3004, 6199, 1))
  self.ascendTheStairs6 = LocStep
    :new(self, "Climb the stairs back to the cellar landing.", id.Loc.HW14_POOR_STAIRS_CORRIDOR_UP, wp(2993, 6202, 1))
    :addCoords(wp(2993, 6202, 1))

  self.eastDoorFromTheSafeRoom = LocStep:new(self, "Open the east door into the main hall.", STANDARD_DOOR, wp(2981, 6267, 0))
    :addCoords(wp(2981, 6267, 0))

  self.moveTheServantNext = LocStep:new(self, "Move the servant away from the EAST door.", MAINHALL_SERVANT, wp(2964, 6264, 1))
    :setOverlayText("It comes after you from here on. Do not stop between rooms.")
  self.openEastDoor27 = LocStep:new(self, "Open the EAST door.", STANDARD_DOOR, wp(2964, 6264, 1)):addCoords(wp(2964, 6264, 1))
  self.openSouthWallS10 = LocStep:new(
    self,
    "Open the south wall's west door with the dagger key.",
    STANDARD_DOOR,
    wp(2987, 6227, 1),
    self.daggerKey:copy():hideConditioned(self.daggerKeyUsed)
  ):addCoords(wp(2987, 6227, 1))
  self.searchIngramSRantings = LocStep
    :new(self, "Search Ingram's rantings for the last scroll fragment.", INGRAMS_RANTINGS, wp(2980, 6221, 1))
    :addCoords(wp(2980, 6221, 1))
  self.openNorthDoorAnd =
    LocStep:new(self, "Open the north door and run east away from the monster.", STANDARD_DOOR, wp(2979, 6222, 1), self.breakCurseScroll)
      :addCoords(wp(2979, 6222, 1))
      :setOverlayText("Ready the scroll, run east and use it on the monster as it appears.")
  -- Marked at the corridor's far end.
  self.useTheScrollOn = NpcStep:new(
    self,
    "Run east along the corridor, then use the Break Curse scroll on the monster as it appears.",
    id.NPC.HOUSE_SENECIANUS_AGGRESSIVE,
    wp(2997, 6228, 1),
    self.breakCurseScroll
  ):addIcon(id.Obj.HOUSE_BREAK_CURSE_SCROLL)
  self.talkToTheMonster = NpcStep:new(self, "Talk to the monster and choose an ending for Ormod.", SENECIANUS, wp(2986, 6226, 1))

  self.talkToLenianAnd = NpcStep:new(
    self,
    'Talk to "Lenian" and finish the dialogue. At this point you get a notification saying what challenges you have completed.',
    FREED_LENIAN,
    wp(2955, 6255, 0)
  )
  self.exitTheHouseThrough = LocStep:new(self, "Exit the house through the SOUTH door.", MAIN_HALL_DOOR, wp(2955, 6250, 0))
    :addDialogStep("Yes")
  self.talkToMariaTo = NpcStep:new(self, "Talk to Maria to claim your reward.", MARIA, wp(3360, 3481, 0))
  self.reenterTheMansion = self.enterTheMansion:copy():setText("Re-enter the mansion to resume from your last save point.")
  self.claimTheWeeklyLamp =
    self.talkToMariaTo:copy():setText("Talk to Maria to claim your rewards."):addDialogStep("I'd like to claim a reward.")
  self.resetTheMansion = self.talkToMariaTo
    :copy()
    :setText("Talk to Maria and reset your replay progress to start another run.")
    :addDialogStep("Reset my replay progress.", "Yes")
  local firstRun = Logic.NOT(self.notFirstRun)
  self.speakToMaria:setVisibleWhen(firstRun)
  self.talkToMariaTo:setVisibleWhen(firstRun)
  self.reenterTheMansion:setVisibleWhen(
    Logic.AND(self.notFirstRun, self.runStarted, Logic.NOT(self.replayFinished), Logic.NOT(self.inTheMansion))
  )
  self.claimTheWeeklyLamp:setVisibleWhen(self.notFirstRun)
  self.resetTheMansion:setVisibleWhen(self.notFirstRun)
  self.openWestDoorYou = LocStep:new(self, "Open the west door into the upstairs lobby.", STANDARD_DOOR, wp(2986, 6228, 1))
    :addCoords(wp(2986, 6228, 1))
  self.congratulationsQuestComplete = DetailedStep:new(self, "Congratulations, quest complete!")

  self.leaveTheGlassRoom = LocStep
    :new(
      self,
      "Walk across the room, waiting on the marked safe tiles between knife throws, then open the south wall's west door to the cellar landing.",
      CELLAR_DOOR,
      wp(2965, 6202, 2),
      self.runOff
    )
    :addCoords(wp(2965, 6202, 2))
    :addTileMarkers(wp(2965, 6202, 2), wp(2965, 6205, 2), wp(2969, 6205, 2), wp(2967, 6202, 2))
    :setOverlayText("Run OFF. Wait on a marked tile until the knives pass.")
  self.cauldronToGlassRoom = LocStep
    :new(self, "Open the north wall's west door into the glass room.", CELLAR_DOOR, wp(2971, 6195, 2), self.runOff)
    :addCoords(wp(2971, 6195, 2))

  self.bedroomToBathroom = LocStep:new(self, "Open the west door into the bathroom.", STANDARD_DOOR, wp(3001, 6268, 1))
    :addCoords(wp(3001, 6268, 1))
  self.scytheHallToMainHall = LocStep:new(self, "Open the west door to the upstairs lobby.", STANDARD_DOOR, wp(2986, 6228, 1))
    :addCoords(wp(2986, 6228, 1))
  self.upperEastHallToScytheHall =
    LocStep:new(self, "Open the south door into the hallway by the shrine.", STANDARD_DOOR, wp(3004, 6236, 1)):addCoords(wp(3004, 6236, 1))
  self.skullHallToSouthwestHall = LocStep
    :new(self, "Open the south door into the hallway by the safe room.", STANDARD_DOOR, wp(2963, 6213, 0))
    :addCoords(wp(2963, 6213, 0))
  self.pianoHallToSkullHall = LocStep:new(self, "Open the south wall's west door.", STANDARD_DOOR, wp(2963, 6242, 0))
    :addCoords(wp(2963, 6242, 0))
  self.cellarStairsToPianoHall = LocStep
    :new(self, "Open the north door into the hallway by the piano room.", STANDARD_DOOR, wp(3004, 6267, 0))
    :addCoords(wp(3004, 6267, 0))
  self.enterGlassBarrierRoom = LocStep
    :new(self, "Open the west door into the room with the glass barrier.", STANDARD_DOOR, wp(3003, 6264, 0))
    :addCoords(wp(3003, 6264, 0))
  self.leaveGlassBarrierRoom = LocStep
    :new(self, "Open the east door into the hallway with the cellar stairs.", STANDARD_DOOR, wp(2954, 6242, 0))
    :addCoords(wp(2954, 6242, 0))
  self.ascendFromCellar = LocStep:new(self, "Climb the stairs to the ground floor.", id.Loc.HW14_STAIRS_CORNER_M_TALL, wp(2958, 6189, 2))
    :addCoords(wp(2958, 6189, 2))
  self.finishKeyholePeek = DetailedStep:new(self, "Click Go Back to return to the hallway.", wp(2986, 6228, 1))
    :addDialogStep("Go Back")
    :addDialogInterfaces(id.Interface.HOUSE_KEYHOLE_OVERLAY)

  self.leaveAtticChestRoom = LocStep:new(self, "Open the west door back into the corridor.", CELLAR_DOOR, wp(2954, 6171, 2))
    :addCoords(wp(2954, 6171, 2))
  self.receptionToDestroyedRoom = LocStep:new(self, "Open the east door into the ruined room.", ASYLUM_DOOR, wp(2980, 6191, 0))
    :addCoords(wp(2980, 6191, 0))
  self.destroyedRoomToReception = LocStep:new(self, "Open the west door back into reception.", ASYLUM_DOOR, wp(2988, 6191, 0))
    :addCoords(wp(2988, 6191, 0))
  self.destroyedRoomToSouthwestHall = LocStep:new(self, "Open the north door into the short corridor.", ASYLUM_DOOR, wp(2990, 6195, 0))
    :addCoords(wp(2990, 6195, 0))
  self.southwestHallToDestroyedRoom = LocStep:new(self, "Open the south door into the ruined room.", ASYLUM_DOOR, wp(2955, 6158, 0))
    :addCoords(wp(2955, 6158, 0))
  self.southwestHallToAsylumHall = LocStep:new(self, "Open the north door back into the asylum hall.", ASYLUM_DOOR, wp(2955, 6163, 0))
    :addCoords(wp(2955, 6163, 0))
  self.asylumHallToSouthwestHall = LocStep
    :new(self, "Open the south wall's west door into the short corridor.", ASYLUM_DOOR, wp(2959, 6170, 0))
    :addCoords(wp(2959, 6170, 0))

  self.solveTheStreamPuzzle = StreamPuzzleStep:new(self)
  self.passTheAncientDoor = ConditionalStep:new(self, self.solveTheStreamPuzzle)
  self.passTheAncientDoor:addStep(self.streamPuzzleDone, self.descendBehindTheAncientDoor)
  self.passTheServant = ConditionalStep:new(self, self.moveTheServantNext)
  self.passTheServant:addStep(self.servantMoved, self.openEastDoor27)

  -- -------------------------------- the way back, one exit per room
  local wayBack = {
    { req = self.inTheMainEntrance, step = self.enterTheSafeRoom },
    { req = self.inTheSafeRoom, coord = wp(2981, 6267, 0), text = "Open the EAST door." },
    { req = self.inTheRavenKeyRoom, step = self.eastDoorFromKeyRoom },
    { req = self.inTheSouthHorHall, step = self.southDoorFromHall },
    { req = self.inTheLibrary, step = self.statueRoomWestDoor },
    { req = self.inTheIngramDeskRoom, step = self.statueRoomNorthDoor },
    { req = self.inTheTemporalHall, step = self.statueRoomSouthDoor },
    { req = self.inTheStatueRoom, step = self.leaveTheStatueRoom },
    { req = self.inTheUpperMainEntrance, step = self.openTheSpiderDoor },
    { req = self.inTheVertUpperHall, step = self.unboltTheLobbyDoor },
    { req = self.inTheEastUpperHall, step = self.statueDoorNorth2 },
    { req = self.inTheNorthUpperVertHall, step = self.scytheExitSouth },
    { req = self.inTheNorthUpperHorHall, step = self.scytheExitWest2 },
    { req = self.inTheCurtainRoom, step = self.statueDoorEast },
    { req = self.inTheDeadServantBedroom, step = self.statueDoorNorth },
    { req = self.inEyeStatueRoom1, step = self.scytheExitNorth2 },
    { req = self.inEyeStatueRoom2, step = self.scytheExitEast },
    { req = self.inEyeStatueRoom3, step = self.scytheExitNorth },
    { req = self.inTheScytheKeyRoom, step = self.scytheExitWest },
  }
  self.roomNetwork = RoomNetwork:new()
  self.roomNetwork:addRoom("mainHall", self.inTheMainEntrance)
  self.roomNetwork:addRoom("upperMainHall", self.inTheUpperMainEntrance)
  self.roomNetwork:addRoom("safeRoom", self.inTheSafeRoom)
  self.roomNetwork:addRoom("southwestHall", self.inTheSouthHorHall)
  self.roomNetwork:addRoom("ravenKeyRoom", self.inTheRavenKeyRoom)
  self.roomNetwork:addRoom("groundEastHall", self.inTheEastHorHall)
  self.roomNetwork:addRoom("study", self.inTheIngramDeskRoom)
  self.roomNetwork:addRoom("library", self.inTheLibrary)
  self.roomNetwork:addRoom("glassHall", self.inTheBlownGlassHall)
  self.roomNetwork:addRoom("groundStairHall", self.inTheTemporalHall)
  self.roomNetwork:addRoom("statueRoom", self.inTheStatueRoom)
  self.roomNetwork:addRoom("upperStairHall", self.inTheVertUpperHall)
  self.roomNetwork:addRoom("upperCrossHall", self.inTheCentralHorHall)
  self.roomNetwork:addRoom("upperEastHall", self.inTheEastVertHall)
  self.roomNetwork:addRoom("researchRoom", self.inTheScrollFragRoom)
  self.roomNetwork:addRoom("upperWestHall", self.inTheEastUpperHall)
  self.roomNetwork:addRoom("bedroom", self.inTheDeadServantBedroom)
  self.roomNetwork:addRoom("bathroom", self.inTheCurtainRoom)
  self.roomNetwork:addRoom("northwestHall", self.inTheNorthUpperVertHall)
  self.roomNetwork:addRoom("northHall", self.inTheNorthUpperHorHall)
  self.roomNetwork:addRoom("eyeStatue1", self.inEyeStatueRoom1)
  self.roomNetwork:addRoom("eyeStatue2", self.inEyeStatueRoom2)
  self.roomNetwork:addRoom("eyeStatue3", self.inEyeStatueRoom3)
  self.roomNetwork:addRoom("scytheKeyRoom", self.inTheScytheKeyRoom)
  self.roomNetwork:addRoom("scytheHall", self.inTheScytheKeyHall)
  self.roomNetwork:addRoom("shrineRoom", self.inSafeRoom2)
  self.roomNetwork:addRoom("skullHall", self.inTheSkullKeyHall)
  self.roomNetwork:addRoom("ormodNotesRoom", self.inTheOrmodNoteRoom)
  self.roomNetwork:addRoom("pianoHall", self.inTheCentralHorHall2)
  self.roomNetwork:addRoom("pianoRoom", self.inThePianoRoom)
  self.roomNetwork:addRoom("skeletonRoom", self.inTheSkeletonRoom)
  self.roomNetwork:addRoom("cellarStairHall", self.inTheBasementStairsHall)
  self.roomNetwork:addRoom("glassBarrierRoom", self.inTheGlassBarrierRoom)
  self.roomNetwork:addRoom("cellarLanding", self.inTheBasementLanding)
  self.roomNetwork:addRoom("butlerRoom", self.inTheButlerRoom)
  self.roomNetwork:addRoom("glassRoom", self.inTheCleaverRoom)
  self.roomNetwork:addRoom("cauldronRoom", self.inTheCauldronRoom)
  self.roomNetwork:addRoom("drawersRoom", self.inTheDrawerRoom)
  self.roomNetwork:addRoom("pigRoom", self.inThePigRoom)
  self.roomNetwork:addRoom("furnaceRoom", self.inTheFurnaceRoom)
  self.roomNetwork:addRoom("concoctionHall", self.inTheConcoctionHall)
  self.roomNetwork:addRoom("frozenServantRoom", self.inTheFrozenServantRoom)
  self.roomNetwork:addRoom("snakeKeyRoom", self.inTheSnakeKeyRoom)
  self.roomNetwork:addRoom("lowerNursery", self.inTheDollKeyRoom1)
  self.roomNetwork:addRoom("upperNursery", self.inTheDollKeyRoom2)
  self.roomNetwork:addRoom("trophyRoom", self.inTheTuskRoom)
  self.roomNetwork:addRoom("thiefRoom", self.inTheThiefRoom)
  self.roomNetwork:addRoom("sonShrineRoom", self.inTheSonShrineRoom)
  self.roomNetwork:addRoom("masterBedroom", self.inTheNooseRoom)
  self.roomNetwork:addRoom("atticCorridor", self.inTheLongHall)
  self.roomNetwork:addRoom("lowerStairHall", self.inTheStairsToBasement1)
  self.roomNetwork:addRoom("atticWestHall", self.inTheWesternVertHall)
  self.roomNetwork:addRoom("atticChestRoom", self.inTemporalRoom2)
  self.roomNetwork:addRoom("lowerEastStairHall", self.inTheStairsToBasement2)
  self.roomNetwork:addRoom("pressureRoom", self.inThePressurePlateRoom)
  self.roomNetwork:addRoom("ancientChestRoom", self.inTheAncientTemporalRoom)
  self.roomNetwork:addRoom("ancientStairHall", self.inTheAncientDescentStairsRoom)
  self.roomNetwork:addRoom("cavern", self.inTheCreepyHole)
  self.roomNetwork:addRoom("asylumSafeRoom", self.inTheSafeTemporalRoom)
  self.roomNetwork:addRoom("reception", self.inTheReceptionRoom)
  self.roomNetwork:addRoom("asylumWestHall", self.inTheBasementWestHall)
  self.roomNetwork:addRoom("asylumHall", self.inTheBasementTemporalRoom)
  self.roomNetwork:addRoom("asylumSouthwestHall", self.inTheAsylumSouthwestHall)
  self.roomNetwork:addRoom("destroyedAsylumRoom", self.inTheDestroyedAsylumRoom)
  self.roomNetwork:addRoom("chainsHall", self.inTheChainsKeyHall)
  self.roomNetwork:addRoom("asylumEastHall", self.inTheBasementEastHall)
  self.roomNetwork:addRoom("cells", self.inTheCellBlock)
  self.roomNetwork:addRoom("familyBedroom", self.inTheDaggerRoom)
  self.roomNetwork:connect("mainHall", "safeRoom", self.enterTheSafeRoom)
  self.roomNetwork:connect("safeRoom", "mainHall", self.eastDoorFromTheSafeRoom)
  self.roomNetwork:connect("safeRoom", "southwestHall", self.northDoorFromSafeRoom)
  self.roomNetwork:connect("southwestHall", "safeRoom", self.southDoorFromHall)
  self.roomNetwork:connect("southwestHall", "ravenKeyRoom", self.westDoorToKeyRoom)
  self.roomNetwork:connect("ravenKeyRoom", "southwestHall", self.eastDoorFromKeyRoom)
  self.roomNetwork:connect("southwestHall", "mainHall", self.hallToMainEntrance, self.southwestHallUnbolted)
  self.roomNetwork:connect("mainHall", "southwestHall", self.mainEntranceToHall, self.southwestHallUnbolted)
  self.roomNetwork:connect("mainHall", "upperMainHall", self.upMainStairs)
  self.roomNetwork:connect("upperMainHall", "mainHall", self.downMainStairs)
  self.roomNetwork:connect("mainHall", "groundEastHall", self.openTheRavenDoor, self.ravenDoorAccessible)
  self.roomNetwork:connect("groundEastHall", "mainHall", self.westDoorFromTheEastHall)
  self.roomNetwork:connect("groundEastHall", "study", self.southDoorToStudy)
  self.roomNetwork:connect("study", "groundEastHall", self.statueRoomNorthDoor)
  self.roomNetwork:connect("study", "library", self.libraryNorthDoor)
  self.roomNetwork:connect("library", "study", self.statueRoomWestDoor)
  self.roomNetwork:connect("groundEastHall", "glassHall", self.eastDoorToGlassHall)
  self.roomNetwork:connect("glassHall", "groundEastHall", self.throughTheShatteringGlass)
  self.roomNetwork:connect("glassHall", "groundStairHall", self.northDoorToStairHall)
  self.roomNetwork:connect("groundStairHall", "glassHall", self.southDoorToGlassHall)
  self.roomNetwork:connect("groundStairHall", "statueRoom", self.statueRoomSouthDoor)
  self.roomNetwork:connect("statueRoom", "groundStairHall", self.leaveTheStatueRoom)
  self.roomNetwork:connect("groundStairHall", "upperStairHall", self.ascendTheHallStairs)
  self.roomNetwork:connect("upperStairHall", "groundStairHall", self.descendTheHallStairs)
  self.roomNetwork:connect("upperStairHall", "upperMainHall", self.unboltTheLobbyDoor)
  self.roomNetwork:connect("upperMainHall", "upperStairHall", self.upperLobbyToStairHall, self.upperLandingUnbolted)
  self.roomNetwork:connect("upperStairHall", "upperCrossHall", self.ingramEastDoor)
  self.roomNetwork:connect("upperCrossHall", "upperStairHall", self.westDoorToSpiderKey)
  self.roomNetwork:connect("upperCrossHall", "upperEastHall", self.eastDoorAfterUpperCutscene)
  self.roomNetwork:connect("upperEastHall", "upperCrossHall", self.westWallNorthDoorToSpider)
  self.roomNetwork:connect("upperEastHall", "researchRoom", self.enterResearchRoom)
  self.roomNetwork:connect("researchRoom", "upperEastHall", self.storageEastDoor)

  self.roomNetwork:connect("upperMainHall", "upperWestHall", self.openTheSpiderDoor, self.spiderKeyTaken)
  self.roomNetwork:connect("upperWestHall", "upperMainHall", self.scytheExitEast2)
  self.roomNetwork:connect("upperWestHall", "bedroom", self.reachTheStatueKey)
  self.roomNetwork:connect("bedroom", "upperWestHall", self.statueDoorNorth)
  self.roomNetwork:connect("bedroom", "bathroom", self.bedroomToBathroom)
  self.roomNetwork:connect("bathroom", "bedroom", self.statueDoorEast)
  self.roomNetwork:connect("upperWestHall", "northwestHall", self.statueDoorNorth2)
  self.roomNetwork:connect("northwestHall", "upperWestHall", self.scytheExitSouth)
  self.roomNetwork:connect("northwestHall", "northHall", self.statueDoorEast2)
  self.roomNetwork:connect("northHall", "northwestHall", self.scytheExitWest2)
  self.roomNetwork:connect("northHall", "eyeStatue1", self.openTheStatueDoor, self.statueKeyTaken)
  self.roomNetwork:connect("eyeStatue1", "northHall", self.scytheExitNorth2)
  self.roomNetwork:connect("eyeStatue1", "eyeStatue2", self.westDoorToStatueTwo, self.eyeStatue1Done)
  self.roomNetwork:connect("eyeStatue2", "eyeStatue1", self.scytheExitEast)
  self.roomNetwork:connect("eyeStatue2", "eyeStatue3", self.southDoorToStatueThree, self.eyeStatue2Done)
  self.roomNetwork:connect("eyeStatue3", "eyeStatue2", self.scytheExitNorth)
  self.roomNetwork:connect("eyeStatue3", "scytheKeyRoom", self.eastDoorToScytheKey, self.eyeStatue3Done)
  self.roomNetwork:connect("scytheKeyRoom", "eyeStatue3", self.scytheExitWest)
  self.roomNetwork:connect("upperMainHall", "scytheHall", self.openTheScytheDoor, self.scytheDoorAccessible)
  self.roomNetwork:connect("scytheHall", "upperMainHall", self.scytheHallToMainHall, self.scytheDoorAccessible)
  self.roomNetwork:connect("scytheHall", "shrineRoom", self.enterTheShrineRoom)
  self.roomNetwork:connect("shrineRoom", "scytheHall", self.shrineRoomNorthDoor)
  self.roomNetwork:connect("scytheHall", "upperEastHall", self.unboltTheNorthDoor, self.peekedTheKeyhole)
  self.roomNetwork:connect("upperEastHall", "scytheHall", self.upperEastHallToScytheHall, self.scytheHallUnbolted)
  self.roomNetwork:connect("southwestHall", "skullHall", self.openTheSkullDoor, self.skullKeyTaken)
  self.roomNetwork:connect("skullHall", "southwestHall", self.skullHallToSouthwestHall)
  self.roomNetwork:connect("skullHall", "ormodNotesRoom", self.eastWallSouthDoor)
  self.roomNetwork:connect("ormodNotesRoom", "skullHall", self.westDoorFromTheScribblings)
  self.roomNetwork:connect("skullHall", "pianoHall", self.northDoorTowardThePiano)
  self.roomNetwork:connect("pianoHall", "skullHall", self.pianoHallToSkullHall)
  self.roomNetwork:connect("pianoHall", "pianoRoom", self.westDoorTowardThePiano)
  self.roomNetwork:connect("pianoRoom", "pianoHall", self.eastDoorFromTheSkeleton)
  self.roomNetwork:connect("pianoRoom", "skeletonRoom", self.southHiddenDoorToPurple, self.pianoKeyUsed)
  self.roomNetwork:connect("skeletonRoom", "pianoRoom", self.northHiddenDoor)
  self.roomNetwork:connect("pianoHall", "cellarStairHall", self.southWallEastDoorToTheStairs)
  self.roomNetwork:connect("cellarStairHall", "pianoHall", self.cellarStairsToPianoHall)
  self.roomNetwork:connect("cellarStairHall", "glassBarrierRoom", self.enterGlassBarrierRoom)
  self.roomNetwork:connect("glassBarrierRoom", "cellarStairHall", self.leaveGlassBarrierRoom)
  self.roomNetwork:connect("cellarStairHall", "cellarLanding", self.descendToTheCellar)
  self.roomNetwork:connect("cellarLanding", "cellarStairHall", self.ascendFromCellar)
  self.roomNetwork:connect("cellarLanding", "butlerRoom", self.westWallNorthDoorToTheButler)
  self.roomNetwork:connect("butlerRoom", "cellarLanding", self.eastDoorFromTheButler)

  self.roomNetwork:connect("cellarLanding", "glassRoom", self.openTheCleaverDoor, self.cleaverKeyTaken)
  self.roomNetwork:connect("glassRoom", "cellarLanding", self.leaveTheGlassRoom)
  self.roomNetwork:connect("glassRoom", "cauldronRoom", self.walkTheBrokenGlass)
  self.roomNetwork:connect("cauldronRoom", "glassRoom", self.cauldronToGlassRoom)
  self.roomNetwork:connect("cauldronRoom", "drawersRoom", self.northWallMiddleDoor)
  self.roomNetwork:connect("drawersRoom", "cauldronRoom", self.leaveTheDrawersRoom)
  self.roomNetwork:connect("cauldronRoom", "pigRoom", self.enterThePigRoom)
  self.roomNetwork:connect("pigRoom", "cauldronRoom", self.southDoorFromThePig)
  self.roomNetwork:connect("cauldronRoom", "furnaceRoom", self.eastDoorToTheFurnace)
  self.roomNetwork:connect("furnaceRoom", "cauldronRoom", self.westDoorFromTheFurnace)
  self.roomNetwork:connect("cauldronRoom", "concoctionHall", self.openTheSouthDoor, self.southDoorCleared)
  self.roomNetwork:connect("concoctionHall", "frozenServantRoom", self.westDoorToTheServant)
  self.roomNetwork:connect("frozenServantRoom", "concoctionHall", self.eastDoorFromTheServant)
  self.roomNetwork:connect("concoctionHall", "snakeKeyRoom", self.eastDoorToTheLadder)
  self.roomNetwork:connect("snakeKeyRoom", "concoctionHall", self.westDoorFromTheLadder)
  self.roomNetwork:connect("snakeKeyRoom", "mainHall", self.climbTheSnakeLadder, self.snakeKeyTaken)
  self.roomNetwork:connect("mainHall", "snakeKeyRoom", self.mainHallSecretDoor, self.snakeKeyUsed)
  self.roomNetwork:connect("upperWestHall", "lowerNursery", self.openTheDollDoor, self.dollKeyTaken)
  self.roomNetwork:connect("lowerNursery", "upperWestHall", self.eastDoorFromTheDollRoom)
  self.roomNetwork:connect("lowerNursery", "upperNursery", self.ascendTheNurseryStairs, self.nurseryStairsIntact)
  self.roomNetwork:connect("upperNursery", "lowerNursery", self.descendFromTheNursery)
  self.roomNetwork:connect("northHall", "trophyRoom", self.openTheTusksDoor, self.tusksKeyTaken)
  self.roomNetwork:connect("trophyRoom", "northHall", self.northDoorFromTheTuskRoom)
  self.roomNetwork:connect("trophyRoom", "thiefRoom", self.enterTheTrapDoor, self.trophyPuzzleDone)
  self.roomNetwork:connect("thiefRoom", "trophyRoom", self.climbTheThiefLadder)
  self.roomNetwork:connect("scytheKeyRoom", "sonShrineRoom", self.eastSecretDoorToTheShrine, self.eyeStatue4Done)
  self.roomNetwork:connect("sonShrineRoom", "scytheKeyRoom", self.westSecretDoorFromTheShrine)
  self.roomNetwork:connect("upperCrossHall", "masterBedroom", self.openTheNooseDoor, self.nooseKeyTaken)
  self.roomNetwork:connect("masterBedroom", "upperCrossHall", self.leaveTheMasterBedroom)
  self.roomNetwork:connect("masterBedroom", "atticCorridor", self.climbIntoTheCupboard)
  self.roomNetwork:connect("atticCorridor", "masterBedroom", self.descendFromTheAttic)
  self.roomNetwork:connect("cellarLanding", "lowerStairHall", self.descendTheCorridorStairs)
  self.roomNetwork:connect("lowerStairHall", "cellarLanding", self.ascendTheStairs6)
  self.roomNetwork:connect("atticCorridor", "atticWestHall", self.openTheAtticWestDoor, self.peepholeSymbolsKnown)
  self.roomNetwork:connect("atticWestHall", "cellarLanding", self.eastWallNorthDoorInTheHall)
  self.roomNetwork:connect("atticChestRoom", "atticWestHall", self.leaveAtticChestRoom)
  self.roomNetwork:connect("lowerStairHall", "lowerEastStairHall", self.eastDoorToTheBasementStairs)
  self.roomNetwork:connect("lowerEastStairHall", "lowerStairHall", self.openWestDoor22)
  self.roomNetwork:connect("lowerEastStairHall", "pressureRoom", self.descendToTheBasement)
  self.roomNetwork:connect("pressureRoom", "lowerEastStairHall", self.ascendTheStairs5)
  self.roomNetwork:connect("pressureRoom", "ancientChestRoom", self.passTheAncientDoor)
  self.roomNetwork:connect("ancientChestRoom", "pressureRoom", self.ascendTheStairs4)
  self.roomNetwork:connect("ancientChestRoom", "ancientStairHall", self.descendFromTheAncientTemporal)
  self.roomNetwork:connect("ancientStairHall", "ancientChestRoom", self.ascendTheStairsTo2)
  self.roomNetwork:connect("ancientStairHall", "cavern", self.descendTheAncientStairs)
  self.roomNetwork:connect("cavern", "ancientStairHall", self.ascendTheStairs3)
  self.roomNetwork:connect("cavern", "asylumSafeRoom", self.climbDownTheGear)
  self.roomNetwork:connect("asylumSafeRoom", "cavern", self.climbTheRope)
  self.roomNetwork:connect("asylumSafeRoom", "reception", self.eastDoorFromTheSafeTemporal)
  self.roomNetwork:connect("reception", "asylumSafeRoom", self.openWestDoorTo2)
  self.roomNetwork:connect("reception", "asylumWestHall", self.northDoorFromTheReception)
  self.roomNetwork:connect("asylumWestHall", "reception", self.openSouthDoor9)
  self.roomNetwork:connect("asylumWestHall", "asylumHall", self.eastDoorFromTheAncientStairs)
  self.roomNetwork:connect("asylumHall", "asylumWestHall", self.openWestDoor21)
  self.roomNetwork:connect("reception", "destroyedAsylumRoom", self.receptionToDestroyedRoom)
  self.roomNetwork:connect("destroyedAsylumRoom", "reception", self.destroyedRoomToReception)
  self.roomNetwork:connect("destroyedAsylumRoom", "asylumSouthwestHall", self.destroyedRoomToSouthwestHall)
  self.roomNetwork:connect("asylumSouthwestHall", "destroyedAsylumRoom", self.southwestHallToDestroyedRoom)
  self.roomNetwork:connect("asylumSouthwestHall", "asylumHall", self.southwestHallToAsylumHall)
  self.roomNetwork:connect("asylumHall", "asylumSouthwestHall", self.asylumHallToSouthwestHall)
  self.roomNetwork:connect("asylumHall", "chainsHall", self.openTheChainsDoor, self.chainsKeyTaken)
  self.roomNetwork:connect("chainsHall", "asylumHall", self.openWestDoor20)
  self.roomNetwork:connect("chainsHall", "asylumEastHall", self.openEastDoor25)
  self.roomNetwork:connect("asylumEastHall", "chainsHall", self.openWestDoor19)
  self.roomNetwork:connect("asylumEastHall", "cells", self.openEastDoor26)
  self.roomNetwork:connect("cells", "asylumEastHall", self.openWestDoor18)
  self.roomNetwork:connect("upperMainHall", "scytheHall", self.passTheServant, self.daggerKeyTaken)
  self.roomNetwork:connect("scytheHall", "upperMainHall", self.openWestDoorYou, self.endingChosen)
  self.roomNetwork:connect("scytheHall", "familyBedroom", self.openSouthWallS10, self.daggerKeyTaken)
  self.roomNetwork:connect("familyBedroom", "scytheHall", self.openNorthDoorAnd, self.daggerKeyUsed)

  self.collectOpeningItems = ConditionalStep:new(self, self.takeTheRavenKey)
  self.collectOpeningItems:addStep(self.haveRavenKey, self.takeTheClockHands)
  self.reachTheRavenKey = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "ravenKeyRoom",
    self.collectOpeningItems,
    BacktrackStep:new(self, "Return to the western room for the raven key and clock hands.", wayBack),
    "Collect the raven key and clock hands."
  )
  self.findTheWayBack = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "safeRoom",
    self.useTheClockHands,
    BacktrackStep:new(self, "Head back toward the grandfather clock.", wayBack),
    "Return to the safe room and repair the grandfather clock."
  )
  self.findTheRavenDoor = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "mainHall",
    self.openTheRavenDoor,
    BacktrackStep:new(self, "Head back toward the main entrance and the raven door.", wayBack),
    "Return to the main hall and open the raven door."
  )

  -- ---------------------------------- branches, most advanced first
  self.reachTheLibrary = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "library",
    self.sortTheBooks,
    DetailedStep:new(self, "Return to the library to collect its two eye gems.", wp(2959, 6237, 0)),
    "Collect both eye gems from the library puzzle."
  )
  self.reachTheStatueRoom = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "statueRoom",
    self.pushTheStatues,
    DetailedStep:new(self, "Return to the statue puzzle room.", wp(2980, 6235, 0)),
    "Solve the statue puzzle and collect its eye gem."
  )
  self.reachIngramsNotes = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "researchRoom",
    self.searchTheResearchNotes,
    DetailedStep:new(self, "Return to the room with Ingram's research notes.", wp(2996, 6234, 1)),
    "Collect the spider key and scroll fragment from Ingram's research notes."
  )
  self.reachTheSpiderDoor = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "upperMainHall",
    self.openTheSpiderDoor,
    DetailedStep:new(self, "Return to the upstairs lobby to use the spider key.", wp(2946, 6265, 1)),
    "Return to the upstairs lobby and unlock the spider door."
  )
  self.reachBedroomGem = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "bedroom",
    self.searchTheDeadServantLoc,
    DetailedStep:new(self, "Collect the eye gem from the dead servant.", self.searchTheDeadServantLoc.coord),
    "Collect the eye gem from the dead servant."
  )
  self.reachBathroomCurtain = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "bathroom",
    self.drawTheCurtain,
    DetailedStep:new(self, "Draw back the bathroom curtain.", self.drawTheCurtain.coord),
    "Draw back the bathroom curtain."
  )
  self.reachFacelessServant = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "bathroom",
    self.talkToTheFacelessServant,
    DetailedStep:new(self, "Get the statue key from the faceless servant.", self.talkToTheFacelessServant.coord),
    "Get the statue key from the faceless servant."
  )
  self.reachStatueFloorGem = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "eyeStatue1",
    self.takeTheStatueEyeGem,
    DetailedStep:new(self, "Collect the eye gem from the floor by the first statue.", self.takeTheStatueEyeGem.coord),
    "Collect the eye gem from the floor by the first statue."
  )
  self.reachFirstEyeStatue = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "eyeStatue1",
    self.eyeStatueOne,
    DetailedStep:new(self, "Put two eye gems into the first statue.", self.eyeStatueOne.coord),
    "Put two eye gems into the first statue."
  )
  self.reachSecondEyeStatue = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "eyeStatue2",
    self.eyeStatueTwo,
    DetailedStep:new(self, "Put two eye gems into the second statue.", self.eyeStatueTwo.coord),
    "Put two eye gems into the second statue."
  )
  self.reachThirdEyeStatue = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "eyeStatue3",
    self.eyeStatueThree,
    DetailedStep:new(self, "Put two eye gems into the third statue.", self.eyeStatueThree.coord),
    "Put two eye gems into the third statue."
  )
  self.reachScytheKey = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "scytheKeyRoom",
    self.takeTheScytheKeyStep,
    DetailedStep:new(self, "Collect the scythe key.", self.takeTheScytheKeyStep.coord),
    "Collect the scythe key."
  )
  self.reachShrine = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "shrineRoom",
    self.investigateTheShrine,
    DetailedStep:new(self, "Get the grand piano key and skull key from the shrine.", self.investigateTheShrine.coord),
    "Get the grand piano key and skull key from the shrine."
  )
  self.reachKeyhole = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "scytheHall",
    self.peekAfterTheScream,
    DetailedStep:new(self, "Right-click Peek through the west door after the scream.", self.peekAfterTheScream.coord),
    "Right-click Peek through the west door after the scream."
  )
  local skullDoorRoute = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "southwestHall",
    self.openTheSkullDoor,
    DetailedStep:new(self, "Return to the downstairs hallway and unlock the skull door.", self.openTheSkullDoor.coord),
    "Return to the downstairs hallway and unlock the skull door."
  )
  self.findTheSkullDoor = ConditionalStep:new(self, skullDoorRoute, "Return to the downstairs hallway and unlock the skull door.")
    :addStep(self.inTheVertUpperHall, self.descendTheHallStairs)
  self.reachOrmodsNotes = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "ormodNotesRoom",
    self.searchOrmodsScribblings,
    DetailedStep:new(self, "Collect the scroll fragment from Ormod's scribblings.", self.searchOrmodsScribblings.coord),
    "Collect the scroll fragment from Ormod's scribblings."
  )
  self.reachPiano = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "pianoRoom",
    self.playTheGrandPiano,
    DetailedStep:new(self, "Replace the grand piano key and play the piano.", self.playTheGrandPiano.coord),
    "Replace the grand piano key and play the piano."
  )
  self.reachSkeletonGem = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "skeletonRoom",
    self.searchTheScorchedSkeleton,
    DetailedStep:new(self, "Collect the eye gem from the scorched skeleton.", self.searchTheScorchedSkeleton.coord),
    "Collect the eye gem from the scorched skeleton."
  )
  self.findTheCellarStairs = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cellarStairHall",
    self.descendToTheCellar,
    DetailedStep:new(self, "Go downstairs to the cellar.", self.descendToTheCellar.coord),
    "Go downstairs to the cellar."
  )
  self.reachButler = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "butlerRoom",
    self.searchTheButler,
    DetailedStep:new(self, "Collect the cleaver key from the butler.", self.searchTheButler.coord),
    "Collect the cleaver key from the butler."
  )
  self.reachCleaverDoor = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cellarLanding",
    self.openTheCleaverDoor,
    DetailedStep:new(self, "Return to the cellar landing and unlock the cleaver door.", self.openTheCleaverDoor.coord),
    "Return to the cellar landing and unlock the cleaver door."
  )
  self.reachCauldronRoom = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cauldronRoom",
    self.northWallMiddleDoor,
    DetailedStep:new(
      self,
      "Return to the cellar landing and enter the north wall's east door to cross the glass room.",
      self.openTheCleaverDoor.coord
    ),
    "Cross the glass room with run turned off, then enter the north wall's middle door."
  )
  self.doorsTowardThePig = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "pigRoom",
    self.usePipetteOnThePig,
    DetailedStep:new(self, "Return to the cauldron room and enter the north wall's east door.", self.enterThePigRoom.coord),
    "Go to the pig room and collect its bile with the large pipette."
  )
  self.reachFurnace = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "furnaceRoom",
    self.searchTheFurnace,
    DetailedStep:new(self, "Return to the cauldron room and enter the east door for the furnace.", self.eastDoorToTheFurnace.coord),
    "Collect human ashes from the furnace."
  )
  self.returnWithBile = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cauldronRoom",
    self.useTheBileOnTheCauldron,
    DetailedStep:new(self, "Return to the cauldron with the pig bile.", self.useTheBileOnTheCauldron.coord),
    "Add the pig bile to the cauldron."
  )
  self.returnWithAshes = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cauldronRoom",
    self.useTheAshesOnTheCauldron,
    DetailedStep:new(self, "Return to the cauldron with the human ashes.", self.useTheAshesOnTheCauldron.coord),
    "Add the human ashes to the cauldron."
  )
  self.collectConcoction = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cauldronRoom",
    self.fillThePipetteFromTheCauldron,
    DetailedStep:new(self, "Return to the cauldron to collect the alkaline concoction.", self.fillThePipetteFromTheCauldron.coord),
    "Collect the alkaline concoction with the large pipette."
  )
  self.passTheSouthDoor = ConditionalStep:new(self, self.dissolveTheSouthDoor)
  self.passTheSouthDoor:addStep(self.southDoorCleared, self.openTheSouthDoor)
  self.reachMembrane = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cauldronRoom",
    self.passTheSouthDoor,
    DetailedStep:new(self, "Return to the cauldron room and go through the south door.", self.openTheSouthDoor.coord),
    "Remove the ectoplasm with the alkaline concoction, then open the south door."
  )
  self.reachServantDoor = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "frozenServantRoom",
    self.investigateTheFrozenServant,
    DetailedStep:new(self, "Go through the cauldron room's south door, then take the corridor's west door.", self.openTheSouthDoor.coord),
    "Go through the cleared south door, then enter the corridor's west door."
  )
  self.prepareTheSnakeLadder = ConditionalStep:new(self, self.takeTheSnakeKey)
  self.prepareTheSnakeLadder:addStep(self.snakeKeyTaken, self.climbTheSnakeLadder)
  self.doorsToTheLadder = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "snakeKeyRoom",
    self.prepareTheSnakeLadder,
    DetailedStep:new(self, "Return to the storeroom with the ladder.", self.climbTheSnakeLadder.coord),
    "Take the corridor's north-east door, collect the snake key and climb the ladder."
  )
  self.reachTheMasterBedroom = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "masterBedroom",
    self.climbIntoTheCupboard,
    DetailedStep:new(self, "Return to the master bedroom and climb through the cupboard.", self.openTheNooseDoor.coord),
    "Use the noose key to enter the master bedroom and climb through the cupboard."
  )
  self.watchThePeephole = ConditionalStep:new(self, self.watchThePeepholeSymbols)
  self.watchThePeephole:addStep(self.peepholeSymbolsKnown, self.finishThePeepholePeek)
  self.leaveTheAtticCorridor = ConditionalStep:new(self, self.followTheCorridorAndPeek)
  self.leaveTheAtticCorridor:addStep(self.peepholeSymbolsKnown, self.openTheAtticWestDoor)
  self.reachReception = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "reception",
    self.searchTheReceptionDesk,
    DetailedStep:new(self, "Descend through the pressure-plate room and cavern to the asylum reception.", self.searchTheReceptionDesk.coord),
    "Descend through the pressure-plate room and cavern to the asylum reception."
  )
  self.reachTheDaggerKey = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "cells",
    self.headToTheSouth,
    DetailedStep:new(self, "Go through the asylum to collect the dagger key.", self.headToTheSouth.coord),
    "Go through the asylum to collect the dagger key."
  )
  local lastFragmentRoute = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "familyBedroom",
    self.searchIngramSRantings,
    DetailedStep:new(self, "Return upstairs and use the dagger key to reach the last scroll fragment.", self.searchIngramSRantings.coord),
    "Return upstairs and use the dagger key to reach the last scroll fragment."
  )
  -- Return through the safe room instead of taking the east-door shortcut.
  self.reachTheLastFragment = ConditionalStep:new(self, lastFragmentRoute):addStep(self.inTheSouthHorHall, self.southDoorFromHall)
  self.breakTheCurse = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "scytheHall",
    self.useTheScrollOn,
    DetailedStep:new(self, "Return to the corridor and use the Break Curse scroll on the monster.", self.useTheScrollOn.coord),
    "Return to the corridor and use the Break Curse scroll on the monster."
  )
  self.chooseTheEnding = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "scytheHall",
    self.talkToTheMonster,
    DetailedStep:new(self, "Talk to the monster and choose an ending.", self.talkToTheMonster.coord),
    "Talk to the monster and choose an ending."
  )
  self.returnToLenian = RoomRouteStep:new(
    self,
    self.roomNetwork,
    "mainHall",
    self.talkToLenianAnd,
    DetailedStep:new(self, "Return to the main hall and speak to Lenian.", self.talkToLenianAnd.coord),
    "Return to the main hall and speak to Lenian."
  )
  self.openingTasks = ConditionalStep:new(self, self.reachTheRavenKey)
  self.openingTasks:addStep(self.openingGemsTaken, self.reachIngramsNotes)
  self.openingTasks:addStep(Logic.AND(self.eyeGemTaken, self.libraryGemsTaken), self.reachTheStatueRoom)
  self.openingTasks:addStep(self.eyeGemTaken, self.reachTheLibrary)
  self.openingTasks:addStep(self.haveOpeningItems, self.findTheWayBack)
  self.insideTheMansion = ConditionalStep:new(self, self.openingTasks)
  self.insideTheMansion:addStep(
    Logic.AND(Logic.NOT(self.openingComplete), Logic.NOT(self.endingChosen), Logic.NOT(self.curseScrollMade)),
    self.openingTasks
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.nooseKeyUsed, self.currentlyPeeking, self.inThePeepholeView, self.beforeTheAsylum),
    self.watchThePeephole
  )

  self.insideTheMansion:addStep(
    Logic.AND(self.nooseKeyUsed, self.inTheWesternVertHall, self.beforeTheAsylum),
    self.eastWallNorthDoorInTheHall
  )
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.inTheLongHall, self.beforeTheAsylum), self.leaveTheAtticCorridor)

  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.inTheNooseRoom, self.beforeTheAsylum), self.climbIntoTheCupboard)
  self.insideTheMansion:addStep(self.endingChosen, self.returnToLenian)
  self.insideTheMansion:addStep(self.curseScrollUsed, self.chooseTheEnding)
  self.insideTheMansion:addStep(self.curseScrollMade, self.breakTheCurse)
  self.insideTheMansion:addStep(self.allThreeFragments, self.combineTheFragmentsAnd)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTemporalRoom3, Logic.NOT(self.familyChestOpened), self.allSkills90, self.notFirstRun),
    self.optionalTemporalChest3
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheCellBlock, self.daggerKeyTaken, Logic.NOT(self.cellChestOpened), self.allSkills80, self.notFirstRun),
    self.optionalTemporalChestOpen6
  )
  self.insideTheMansion:addStep(self.daggerKeyTaken, self.reachTheLastFragment)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheBasementTemporalRoom, Logic.NOT(self.basementChestOpened), self.allSkills70, self.notFirstRun),
    self.optionalTemporalChestOpen5
  )
  self.insideTheMansion:addStep(self.chainsKeyTaken, self.reachTheDaggerKey)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheSafeTemporalRoom, Logic.NOT(self.safeRoomChestOpened), self.allSkills60, self.notFirstRun),
    self.optionalTemporalChestOpen4
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheAncientTemporalRoom, Logic.NOT(self.ancientChestOpened), self.allSkills50, self.notFirstRun),
    self.optionalTemporalChestOpen3
  )
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.beforeTheAsylum), self.reachReception)

  self.insideTheMansion:addStep(self.nooseKeyTaken, self.reachTheMasterBedroom)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrushGiven, self.inTheDollKeyRoom2), self.giveLenianTheBrush)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inTheDollKeyRoom2), self.giveLenianTheBrush)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inTheDollKeyRoom1), self.ascendToTheSpirit)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inTheEastUpperHall), self.westDoorToTheNursery)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inTheNorthUpperVertHall), self.southDoorTowardTheNursery)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inTheNorthUpperHorHall), self.westDoorTowardTheNursery)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inEyeStatueRoom1), self.northDoorOutOfTheStatueRoom)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inEyeStatueRoom2), self.eastDoorTowardTheNursery)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inEyeStatueRoom3), self.northDoorTowardTheNursery)
  self.insideTheMansion:addStep(Logic.AND(self.hairbrush, self.inTheScytheKeyRoom), self.westDoorFromTheStatueRoom)

  self.insideTheMansion:addStep(Logic.AND(self.eyeStatue4Done, self.inTheSonShrineRoom, self.hairbrush), self.westSecretDoorFromTheShrine)
  self.insideTheMansion:addStep(Logic.AND(self.eyeStatue4Done, self.inTheSonShrineRoom), self.takeTheHairbrush)

  self.insideTheMansion:addStep(
    Logic.AND(self.trophyPuzzleDone, self.inTheScytheKeyRoom, self.eyeStatue4Done),
    self.eastSecretDoorToTheShrine
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.trophyPuzzleDone, self.inTheScytheKeyRoom, self.fourthStatuePending),
    self.investigateTheFourthStatue
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.trophyPuzzleDone, self.inEyeStatueRoom3, self.fourthStatuePending),
    self.eastDoorToTheFourthStatue
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.trophyPuzzleDone, self.inEyeStatueRoom2, self.fourthStatuePending),
    self.southDoorTowardTheFourthStatue
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.trophyPuzzleDone, self.inEyeStatueRoom1, self.fourthStatuePending),
    self.westDoorTowardTheFourthStatue
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.trophyPuzzleDone, self.inTheNorthUpperHorHall, self.fourthStatuePending),
    self.southWallWestDoor
  )
  self.insideTheMansion:addStep(Logic.AND(self.trophyPuzzleDone, self.inTheTuskRoom, self.twoEyeGems), self.northDoorFromTheTuskRoom)

  self.insideTheMansion:addStep(Logic.AND(self.trophyPuzzleDone, self.inTheThiefRoom, self.twoEyeGems), self.climbTheThiefLadder)
  self.insideTheMansion:addStep(Logic.AND(self.trophyPuzzleDone, self.inTheThiefRoom), self.searchTheThief)

  self.insideTheMansion:addStep(Logic.AND(self.tusksKeyUsed, self.inTheTuskRoom, self.trophyPuzzleDone), self.enterTheTrapDoor)
  self.insideTheMansion:addStep(Logic.AND(self.tusksKeyUsed, self.inTheTuskRoom), self.investigateTheBust)
  self.insideTheMansion:addStep(
    Logic.AND(self.tusksKeyTaken, Logic.NOT(self.tusksKeyUsed), self.inTheNorthUpperHorHall),
    self.openTheTusksDoor
  )
  self.insideTheMansion:addStep(Logic.AND(self.tusksKeyTaken, self.inTheNorthUpperVertHall), self.eastDoorTowardTheTrophyRoom)
  self.insideTheMansion:addStep(Logic.AND(self.tusksKeyTaken, self.inTheEastUpperHall), self.northDoorToTheTrophyRoom)
  self.insideTheMansion:addStep(Logic.AND(self.tusksKeyTaken, self.inTheDollKeyRoom1), self.eastDoorFromTheDollRoom)
  self.insideTheMansion:addStep(
    Logic.AND(self.tusksKeyTaken, self.inTheDollKeyRoom2, Logic.NOT(self.lenianMentionedTheBrush)),
    self.talkToTheSpirit
  )
  self.insideTheMansion:addStep(Logic.AND(self.tusksKeyTaken, Logic.NOT(self.tusksKeyUsed)), self.descendFromTheNursery)
  self.insideTheMansion:addStep(Logic.AND(self.inTheDollKeyRoom2, Logic.NOT(self.tusksKeyTaken)), self.takeTheTusksKey)
  self.insideTheMansion:addStep(Logic.AND(self.dollKeyUsed, Logic.NOT(self.tusksKeyTaken)), self.ascendTheNurseryStairs)
  self.insideTheMansion:addStep(Logic.AND(self.dollKeyTaken, Logic.NOT(self.dollKeyUsed), self.inTheEastUpperHall), self.openTheDollDoor)
  self.insideTheMansion:addStep(Logic.AND(self.snakeKeyTaken, self.inTheUpperMainEntrance), self.westDoorFromTheGrandHall)

  self.insideTheMansion:addStep(Logic.AND(self.snakeKeyTaken, self.inTheMainEntrance), self.stairsToTheUpperHall)
  self.insideTheMansion:addStep(Logic.OR(self.inTheSnakeKeyRoom, self.atTheKeyHooks), self.doorsToTheLadder)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTemporalRoom2, Logic.NOT(self.snakeChestOpened), self.allSkills40, self.notFirstRun),
    self.optionalChestSearch
  )
  self.insideTheMansion:addStep(
    Logic.AND(
      Logic.OR(self.inTemporalRoom4, self.atTheKegRoomChest),
      Logic.NOT(self.kegRoomChestOpened),
      self.allSkills30,
      self.notFirstRun
    ),
    self.optionalTemporalChest2
  )
  self.insideTheMansion:addStep(self.dollKeyTaken, self.doorsToTheLadder)
  self.insideTheMansion:addStep(Logic.OR(self.inTheFrozenServantRoom, self.atTheFrozenServant), self.investigateTheFrozenServant)

  self.insideTheMansion:addStep(self.southDoorCleared, self.reachServantDoor)
  self.insideTheMansion:addStep(self.concoction, self.reachMembrane)
  self.insideTheMansion:addStep(Logic.AND(self.pipette, self.bileUsed, self.ashesUsed), self.collectConcoction)
  self.insideTheMansion:addStep(
    Logic.AND(self.pigBile, Logic.NOT(self.bileUsed), Logic.OR(self.humanAshes, self.ashesUsed)),
    self.returnWithBile
  )
  self.insideTheMansion:addStep(Logic.AND(self.humanAshes, Logic.NOT(self.ashesUsed)), self.returnWithAshes)
  self.insideTheMansion:addStep(
    Logic.AND(Logic.NOT(self.ashesUsed), Logic.OR(self.pigBile, self.bileUsed, self.inTheFurnaceRoom)),
    self.reachFurnace
  )
  self.insideTheMansion:addStep(Logic.AND(self.pipette, Logic.NOT(self.bileUsed)), self.doorsTowardThePig)
  self.insideTheMansion:addStep(Logic.AND(self.cleaverKeyUsed, self.inTheDrawerRoom), self.searchTheDrawers)

  self.insideTheMansion:addStep(self.cleaverKeyUsed, self.reachCauldronRoom)
  self.insideTheMansion:addStep(self.cleaverKeyTaken, self.reachCleaverDoor)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.horrorGemTaken, self.fragment2Taken), self.reachButler)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.pianoKeyUsed, self.fragment2Taken), self.reachSkeletonGem)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.fragment2Taken), self.reachPiano)
  self.insideTheMansion:addStep(self.skullKeyUsed, self.reachOrmodsNotes)
  self.insideTheMansion:addStep(
    Logic.AND(self.currentlyPeeking, self.peekedTheKeyhole, self.inTheUpperMainEntrance),
    self.finishKeyholePeek
  )
  self.insideTheMansion:addStep(self.peekedTheKeyhole, self.findTheSkullDoor)
  self.insideTheMansion:addStep(self.skullKeyTaken, self.reachKeyhole)
  self.insideTheMansion:addStep(self.scytheKeyTaken, self.reachShrine)
  self.insideTheMansion:addStep(Logic.AND(self.statueKeyTaken, Logic.NOT(self.bedroomGemTaken)), self.reachBedroomGem)
  self.insideTheMansion:addStep(Logic.AND(self.statueKeyTaken, Logic.NOT(self.statueFloorGemTaken)), self.reachStatueFloorGem)
  self.insideTheMansion:addStep(self.eyeStatue3Done, self.reachScytheKey)
  self.insideTheMansion:addStep(self.eyeStatue2Done, self.reachThirdEyeStatue)
  self.insideTheMansion:addStep(self.eyeStatue1Done, self.reachSecondEyeStatue)
  self.insideTheMansion:addStep(self.statueFloorGemTaken, self.reachFirstEyeStatue)
  self.insideTheMansion:addStep(Logic.AND(self.bedroomGemTaken, self.curtainDrawn), self.reachFacelessServant)
  self.insideTheMansion:addStep(self.bedroomGemTaken, self.reachBathroomCurtain)
  self.insideTheMansion:addStep(self.spiderKeyUsed, self.reachBedroomGem)
  self.insideTheMansion:addStep(self.spiderKeyTaken, self.reachTheSpiderDoor)
  self.startTheQuest = ConditionalStep:new(self, self.enterTheMansion)
  self.startTheQuest:addStep(self.inTheMansion, self.insideTheMansion)
  self.startTheQuest:addStep(self.endingChosen, self.talkToMariaTo)
  self.startTheQuest:addStep(Logic.NOT(self.readyToEnter), self.depositEverything)

  self.leaveTheHouse = ConditionalStep:new(self, self.exitTheHouseThrough)
  self.leaveTheHouse:addStep(Logic.NOT(self.inTheMansion), self.talkToMariaTo)

  self.finishedRunSeen = Logic.ONCEAND(self.replayFinished, Logic.OR(self.inTheMansion, Logic.NOT(self.lampClaimed)))
  self.rewardsUnclaimed = Logic.AND(self.finishedRunSeen, Logic.NOT(self.askedMariaForRewards))

  local depositFirst = ConditionalStep:gated(self, Logic.NOT(self.readyToEnter), self.depositEverything)
  self.finishTheReplay = ConditionalStep:new(self, self.resetTheMansion)
  self.finishTheReplay:addStep(self.inTheMansion, self.exitTheHouseThrough)
  self.finishTheReplay:addStep(self.rewardsUnclaimed, self.claimTheWeeklyLamp)
  self.replay = ConditionalStep:new(self, depositFirst(self.enterTheMansion))
  self.replay:addStep(self.replayFinished, self.finishTheReplay)
  self.replay:addStep(self.inTheMansion, self.insideTheMansion)
  self.replay:addStep(self.runStarted, depositFirst(self.reenterTheMansion))

  self.getTheLibraryGems = ConditionalStep:new(self, self.reachTheLibrary)
  self.getTheLibraryGems:addStep(self.inTheLibrary, self.sortTheBooks)
end

---@return table<integer, Step>
function BrokenHome:loadSteps()
  local steps = {}
  steps[0] = self.speakToMaria
  steps[5] = self.startTheQuest
  steps[45] = self.leaveTheHouse
  steps[50] = self.congratulationsQuestComplete
  return steps
end

---@return ItemRequirement[]
function BrokenHome:getRequiredItems() return {} end
---@return ItemRequirement[]
function BrokenHome:getRecommendedItems() return {} end

---@return Requirement[]
function BrokenHome:getSkillRequirements() return {} end
---@return Requirement[]
function BrokenHome:getGeneralRequirements() return { self.emptyInventory, self.nothingEquipped } end

---@return Section[]
function BrokenHome:getSections()
  local s = self
  return {
    Section:new("Starting the quest", {
      s.speakToMaria,
      s.resetTheMansion,
      s.depositEverything,
      s.enterTheMansion,
      s.reenterTheMansion,
    }),
    Section:new("Raven key", {
      s.reachTheRavenKey,
      s.findTheWayBack,
      s.findTheRavenDoor,
      s.reachTheLibrary,
      s.searchTheLibraryChest,
      s.reachTheStatueRoom,
    }),
    Section:new("Spider key", {
      s.reachIngramsNotes,
      s.reachTheSpiderDoor,
    }),
    Section:new("Statue key", {
      s.reachBedroomGem,
      s.reachBathroomCurtain,
      s.reachFacelessServant,
    }),
    Section:new("Scythe key", {
      s.reachStatueFloorGem,
      s.reachFirstEyeStatue,
      s.reachSecondEyeStatue,
      s.reachThirdEyeStatue,
      s.reachScytheKey,
    }),
    Section:new("Skull key", {
      s.reachShrine,
      s.reachKeyhole,
      s.findTheSkullDoor,
      s.reachOrmodsNotes,
      s.reachPiano,
      s.reachSkeletonGem,
    }),
    Section:new("Cleaver key", {
      s.reachButler,
      s.reachCleaverDoor,
      s.reachCauldronRoom,
      s.searchTheDrawers,
      s.doorsTowardThePig,
      s.usePipetteOnThePig,
      s.reachFurnace,
      s.returnWithBile,
      s.returnWithAshes,
      s.collectConcoction,
      s.reachMembrane,
    }),
    Section:new("Doll key", {
      s.reachServantDoor,
      s.investigateTheFrozenServant,
      s.doorsToTheLadder,
      s.optionalChestDoor,
      s.optionalChestSearch,
      s.takeTheSnakeKey,
    }),
    Section:new("Tusks key", {
      s.climbTheSnakeLadder,
      s.stairsToTheUpperHall,
      s.westDoorFromTheGrandHall,
      s.openTheDollDoor,
      s.ascendTheNurseryStairs,
      s.takeTheTusksKey,
      s.talkToTheSpirit,
      s.descendFromTheNursery,
      s.eastDoorFromTheDollRoom,
      s.northDoorToTheTrophyRoom,
      s.eastDoorTowardTheTrophyRoom,
      s.openTheTusksDoor,
      s.investigateTheBust,
      s.enterTheTrapDoor,
      s.searchTheThief,
      s.climbTheThiefLadder,
      s.northDoorFromTheTuskRoom,
      s.southWallWestDoor,
      s.westDoorTowardTheFourthStatue,
      s.southDoorTowardTheFourthStatue,
      s.eastDoorToTheFourthStatue,
      s.investigateTheFourthStatue,
      s.eastSecretDoorToTheShrine,
    }),
    Section:new("Noose key", {
      s.takeTheHairbrush,
      s.westSecretDoorFromTheShrine,
      s.westDoorFromTheStatueRoom,
      s.northDoorTowardTheNursery,
      s.eastDoorTowardTheNursery,
      s.northDoorOutOfTheStatueRoom,
      s.westDoorTowardTheNursery,
      s.southDoorTowardTheNursery,
      s.westDoorToTheNursery,
      s.ascendToTheSpirit,
      s.giveLenianTheBrush,
      s.reachTheMasterBedroom,
      s.climbIntoTheCupboard,
    }),
    Section:new("Ancient door", {
      s.followTheCorridorAndPeek,
      s.openTheAtticWestDoor,
      s.eastWallNorthDoorInTheHall,
      s.descendTheCorridorStairs,
      s.reachReception,
      s.optionalTemporalChestOpen3,
      s.optionalTemporalChestOpen4,
    }),
    Section:new("Dagger key", {
      s.reachTheDaggerKey,
      s.optionalTemporalChestOpen5,
      s.optionalTemporalChestOpen6,
    }),
    Section:new("Breaking the curse", {
      s.reachTheLastFragment,
      s.combineTheFragmentsAnd,
      s.optionalTemporalChest3,
      s.breakTheCurse,
      s.chooseTheEnding,
    }),
    Section:new("Finishing up", {
      s.returnToLenian,
      s.exitTheHouseThrough,
      s.talkToMariaTo,
      s.claimTheWeeklyLamp,
    }),
  }
end

---@return string?
function BrokenHome:getWarning()
  if self.ghostBehindTheDoor:check() then
    return "Smoke under a door: right-click Peek through the smoky door, then choose Enter Room. Do not open it directly."
  end

  if self.nooseKeyTaken:check() and not self.nooseKeyUsed:check() and self.inTheCentralHorHall:check() then
    return "BE QUICK. What is in here kills outright."
  end

  if self.monsterIsNear:check() and not self.curseScrollMade:check() then return "IT IS IN HERE WITH YOU. Do not stop moving." end

  local onThePurpleRun = self.daggerKeyTaken:check()
    and not self.curseScrollUsed:check()
    and (self.inTheIngramDeskRoom:check() or self.inTheMainEntrance:check())
  if onThePurpleRun and not self.runIsOn:indeterminate() and not self.runIsOn:check() then
    return "RUN IS OFF. These rooms take health until you are out of them."
  end

  if self.inTheSafeRoom:check() or self.inSafeRoom2:check() or self.inTheSonShrineRoom:check() or self.inTheSafeTemporalRoom:check() then
    return "Before leaving this safe room, collect food from its food chest and heal if injured. Watch for smoke under doors; Peek before entering a smoky door."
  end

  return nil
end

---@return boolean
function BrokenHome:isReplaying()
  if self._currentVarValue < QUEST_COMPLETE then return false end
  if self._replayRequested or self.inTheMansion:check() then return true end
  if self.replayFinished:check() then return self.rewardsUnclaimed:check() end
  return self.runStarted:check()
end

---@return string?
function BrokenHome:getReplayAction()
  if self._currentVarValue < QUEST_COMPLETE then return nil end
  return self.replayFinished:check() and "Start another replay" or "Start a replay"
end

---@return nil
function BrokenHome:startReplay() self._replayRequested = true end

---@return Step?
function BrokenHome:resolveTopStep()
  if self:isReplaying() then return self.replay end
  return QuestHelper.resolveTopStep(self)
end

---@return nil
function BrokenHome:tick()
  if self._currentVarValue < QUEST_COMPLETE then return QuestHelper.tick(self) end
  local runStarted = self.runStarted.value ~= 0
  local runCompleted = self.replayFinished:check()
  if self._runCompleted == false and runCompleted then
    self._replayRequested = nil
    self.askedMariaForRewards:reset()
    self.finishedRunSeen:reset()
  end
  if runCompleted then self.finishedRunSeen:check() end
  self._runCompleted = runCompleted
  if self._runStarted and not runStarted then
    self:resetForReplay()
  elseif self:resolveTopStep() ~= self.topStep then
    self:activateTopStep()
    if self.topStep == self.replay then UI:onHelperStarted() end
  end
  self._runStarted = runStarted
  QuestHelper.tick(self)
end

---@return boolean
function BrokenHome:isComplete()
  if self.replay and self.topStep == self.replay then return false end
  return QuestHelper.isComplete(self)
end

---@return string?
function BrokenHome:getCompletionNote()
  local lamp = self.lampClaimed:check() and "This week's XP lamp is claimed; it returns on Wednesday."
    or "Finishing a run earns this week's XP lamp from Maria."
  if self.replayFinished:check() then return "Replay complete. " .. lamp .. " Another run starts by resetting your progress with Maria." end
  return "To replay it, empty your inventory and equipment, then enter the mansion beside Maria. " .. lamp
end

---@return Requirement[]
function BrokenHome:getWatchedRequirements()
  return {
    self.notFirstRun,
    self.runStarted,
    self.replayFinished,
    self.lampClaimed,
    self.inTheMansion,
    self.askedMariaForRewards,
    -- Warning conditions must stay subscribed and refresh even outside their route's active step.
    self.ghostBehindTheDoor,
    self.monsterIsNear,
    self.runIsOn,
    self.nooseKeyTaken,
    self.nooseKeyUsed,
    self.inTheCentralHorHall,
    self.curseScrollMade,
    self.daggerKeyTaken,
    self.curseScrollUsed,
    self.inTheIngramDeskRoom,
    self.inTheMainEntrance,
    self.inTheSafeRoom,
    self.inSafeRoom2,
    self.inTheSonShrineRoom,
    self.inTheSafeTemporalRoom,
  }
end

---@return nil
function BrokenHome:stop()
  self._replayRequested = nil
  self._runStarted = nil
  self._runCompleted = nil
  QuestHelper.stop(self)
end

---@return nil
function BrokenHome:resetForReplay()
  self.ghostBehindTheDoor:reset()
  self.lenianMentionedTheBrush:reset()
  self:activateTopStep()
end

---@return Reward[]
function BrokenHome:getRewards()
  return {
    Reward:new("1 x Small XP lamp"),
    Reward:item("Asylum doctor's ring", 1),
  }
end
return BrokenHome
