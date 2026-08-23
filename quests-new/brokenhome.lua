local AllSkillsAtLeast = require("quests/broken-home/allskills")
local BacktrackStep = require("quests/broken-home/backtrack")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local GhostBehindDoor = require("quests/broken-home/ghost")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NamedVar = require("quests/broken-home/namedvar")
local NpcNearby = require("quests/broken-home/npcnear")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local books = require("quests/broken-home/books")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local MARIA = { id.NPC.HOUSE_MARIA }
local MANSION_ENTRANCE = { id.Loc.HW14_HOUSE_EXTERIOR_ENTRANCE }
local BATHROOM_CURTAIN = { id.Loc.HOUSE_GUESTBATHROOM_CURTAIN_CLOSED }
local DEAD_SERVANT = { id.Loc.HOUSE_GUESTBEDROOM_SCARY }
local SHRINE = { id.Loc.HOUSE_SHRINE }
local ORMODS_SCRIBBLINGS = { id.Loc.HOUSE_ORMODS_SCRIBBLINGS }
local RESEARCH_NOTES = { id.Loc.HOUSE_RESEARCH_NOTES }
local GRAND_PIANO = { id.Loc.HOUSE_GRAND_PIANO }
local SCORCHED_SKELETON = { id.Loc.HOUSE_HORRORROOM_SKELETON_GEM, id.Loc.HOUSE_HORRORROOM_SKELETON }
local BUTLER = { id.Loc.HOUSE_BUTLER }
local DRAWERS = { id.Loc.HOUSE_CONCOCTION_LAUNDRY_PIPETTE }
local PIG = { id.Loc.HOUSE_CONCOCTION_PIG }
local FROZEN_SERVANT = { id.Loc.HOUSE_SERVANT_SCREAMING_KEY }
local STOREROOM_KEY = { id.Loc.HOUSE_STOREROOM_KEY }
local LADDER = { id.Loc.HOUSE_OBSTACLE_LADDER }
local MAIN_STAIRS = { id.Loc.HW14_CLICKZONE_MAIN_STAIRS }
local NURSERY_STAIRS = { id.Loc.HW14_NURSERY_STAIRS }
local NURSERY_DOWN = { id.Loc.HW14_CLICKZONE_NURSERY_DOWN }
local TUSKS_KEY_FLOOR = { id.Loc.HOUSE_TROPHY_ROOM_KEY_FLOOR_VIS }
local TROPHY_BUST = {
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_OP,
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_NO_OP,
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_ACTIVATING,
  id.Loc.HOUSE_TROPHYROOM_PUZZLE_ON,
}
local TROPHY_TRAPDOOR = { id.Loc.HOUSE_TROPHYROOM_TRAPDOOR }
local THIEF = { id.Loc.HOUSE_SECRETROOM_BODY }
local SON_SHRINE = { id.Loc.HOUSE_SHRINE_OF_THE_SON }
local MASTER_CUPBOARD = { id.Loc.HOUSE_OBSTACLE_MASTERBEDROOM }
local PEEPHOLE = { id.Loc.HOUSE_PEEPHOLE }
local RECEPTION_DESK = { id.Loc.HW14_ASYLUM_PROP_RECEPTION_DESK }
local DAGGER_KEY_FLOOR = { id.Loc.HOUSE_FAMILY_BEDROOM_KEY_FLOOR_VIS }
local CAVE_ROPE = { id.Loc.HOUSE_OBSTACLE_CAVE_ROPE }
local INGRAMS_RANTINGS = { id.Loc.HOUSE_INGRAMS_RANTINGS }
local MAIN_HALL_DOOR = { id.Loc.HW14_MAIN_HALL_DOOR }
local STANDARD_DOOR = { id.Loc.HW14_DOOR_STANDARD }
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
local FREED_LENIAN = { id.NPC.HOUSE_LENIAN_SENECIANUS, id.NPC.HOUSE_LENIAN_HAPPY }
local ANCIENT_DOOR_OPEN = { id.Loc.HW14_PUZZLE_DOOR_OPEN }
local MIDDLE_PLATE = { id.Loc.HOUSE_BASEMENT3_PLATE_C_OFF, id.Loc.HOUSE_BASEMENT3_PLATE_C_ON }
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
local EMACIATED_SPIRIT = { id.NPC.HOUSE_LENIAN_SAD }
local TEMPORAL_CHEST = { id.Loc.HOUSE_LAMP_CRATE_CLOSED }
local LIBRARY_BOOKS = { id.Loc.HOUSE_LIBRARY_PUZZLE_UNSORTED, id.Loc.HOUSE_LIBRARY_PUZZLE_SORTED }
local FURNACE = { id.Loc.HOUSE_CONCOCTION_FURNACE }
local CAULDRON = {
  id.Loc.HOUSE_CONCOCTION_CAULDRON,
  id.Loc.HOUSE_CONCOCTION_CAULDRON_BLUE,
  id.Loc.HOUSE_CONCOCTION_CAULDRON_GREEN,
}
local STAIRS_DOWN = {
  id.Loc.HW14_STANDARD_STAIRS_CORRIDOR_DOWN,
  id.Loc.HW14_STANDARD_STAIRS_L_DOWN,
  id.Loc.HW14_STANDARD_STAIRS_L_DOWN_M,
  id.Loc.HW14_POOR_STAIRS_CORRIDOR_DOWN,
}
local STAIRS_UP = {
  id.Loc.HW14_POOR_STAIRS_CORRIDOR_UP,
  id.Loc.HW14_STAIRS_CORNER,
  id.Loc.HW14_STAIRS_CORNER_M,
  id.Loc.HW14_STAIRS_CORNER_M_TALL,
  id.Loc.HW14_STAIRS_BASEMENT,
}
local RUNEDAY_MASK, RUNEDAY_SHIFT = 0x1fffe0, 5

local WALKTHROUGH_STEP = 5

local STATUE_RANGE = 4
local STATUE_GEM_FLOOR = { id.Loc.HOUSE_STATUE_GEM_FLOOR_VIS }
local EYE_STATUE_1 = { id.Loc.HOUSE_STATUE_1_NO_EYES, id.Loc.HOUSE_STATUE_1_ONE_EYE }
local EYE_STATUE_2 = { id.Loc.HOUSE_STATUE_2_NO_EYES, id.Loc.HOUSE_STATUE_2_ONE_EYE }
local EYE_STATUE_3 = { id.Loc.HOUSE_STATUE_3_NO_EYES, id.Loc.HOUSE_STATUE_3_ONE_EYE }
local EYE_STATUE_4 = { id.Loc.HOUSE_STATUE_4_NO_EYES, id.Loc.HOUSE_STATUE_4_ONE_EYE }
local FACELESS_SERVANT = {
  id.Loc.HOUSE_GUESTBATHROOM_SERVANT_AUDIO,
  id.Loc.HOUSE_GUESTBATHROOM_SERVANT,
  id.Loc.HOUSE_GUESTBATHROOM_SERVANT_NO_AUDIO,
}

---@class BrokenHome: QuestHelper
local BrokenHome = QuestHelper:new("Broken Home", "BROKEN_HOME")

-- ----------------------------------------------------- requirements

function BrokenHome:setupRequirements()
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

  self.ravenKeyTaken = VarRequirement:player("HOUSE_KEYS_SOUTHEAST_HALLWAY_TEMP", 1, ">=")
  self.ravenKeyUsed = VarRequirement:player("HOUSE_KEYS_SOUTHEAST_HALLWAY_TEMP", 2, ">=")
  self.spiderKeyTaken = VarRequirement:player("HOUSE_KEYS_UPPER_SOUTHWEST_HALLWAY_TEMP", 1, ">=")
  self.spiderKeyUsed = VarRequirement:player("HOUSE_KEYS_UPPER_SOUTHWEST_HALLWAY_TEMP", 2, ">=")
  self.curtainDrawn = VarRequirement:player("HOUSE_EVENTS_GUEST_BATHROOM_CURTAIN_TEMP", 1, ">=")
  self.bedroomGemTaken = VarRequirement:player("HOUSE_OBJECTS_BEDROOMGEM_TEMP", 1, ">=")
  self.statueKeyTaken = VarRequirement:player("HOUSE_KEYS_STATUE_ROOMS_TEMP", 1, ">=")
  self.statueKeyUsed = VarRequirement:player("HOUSE_KEYS_STATUE_ROOMS_TEMP", 2, ">=")
  self.scytheKeyTaken = VarRequirement:player("HOUSE_KEYS_UPPER_SOUTHEAST_HALLWAY_TEMP", 1, ">=")
  self.scytheKeyUsed = VarRequirement:player("HOUSE_KEYS_UPPER_SOUTHEAST_HALLWAY_TEMP", 2, ">=")
  self.skullKeyTaken = VarRequirement:player("HOUSE_KEYS_WEST_HALLWAY_TEMP", 1, ">=")
  self.skullKeyUsed = VarRequirement:player("HOUSE_KEYS_WEST_HALLWAY_TEMP", 2, ">=")
  self.cleaverKeyTaken = VarRequirement:player("HOUSE_KEYS_SCULLERY_TEMP", 1, ">=")
  self.cleaverKeyUsed = VarRequirement:player("HOUSE_KEYS_SCULLERY_TEMP", 2, ">=")
  self.dollKeyTaken = VarRequirement:player("HOUSE_KEYS_NURSERY_TOWER_TEMP", 1, ">=")
  self.dollKeyUsed = VarRequirement:player("HOUSE_KEYS_NURSERY_TOWER_TEMP", 2, ">=")
  self.tusksKeyTaken = VarRequirement:player("HOUSE_KEYS_TROPHY_ROOM_TEMP", 1, ">=")
  self.tusksKeyUsed = VarRequirement:player("HOUSE_KEYS_TROPHY_ROOM_TEMP", 2, ">=")
  self.nooseKeyTaken = VarRequirement:player("HOUSE_KEYS_MASTER_BEDROOM_TEMP", 1, ">=")
  self.nooseKeyUsed = VarRequirement:player("HOUSE_KEYS_MASTER_BEDROOM_TEMP", 2, ">=")
  self.chainsKeyTaken = VarRequirement:player("HOUSE_KEYS_ASYLUM_TEMP", 1, ">=")
  self.chainsKeyUsed = VarRequirement:player("HOUSE_KEYS_ASYLUM_TEMP", 2, ">=")
  self.beforeTheAsylum = Logic.NOT(self.chainsKeyTaken)
  self.daggerKeyTaken = VarRequirement:player("HOUSE_KEYS_FAMILY_BEDROOM_TEMP", 1, ">=")
  self.daggerKeyUsed = VarRequirement:player("HOUSE_KEYS_FAMILY_BEDROOM_TEMP", 2, ">=")
  self.beforeTheCells = Logic.NOT(self.daggerKeyTaken)
  self.holdingTheDaggerKey = Logic.AND(self.daggerKeyTaken, Logic.NOT(self.daggerKeyUsed))
  self.fragment1Taken = VarRequirement:player("HOUSE_OBJECTS_SPELL_FRAGMENT_1_TEMP", 1, ">=")
  self.fragment2Taken = VarRequirement:player("HOUSE_OBJECTS_SPELL_FRAGMENT_2_TEMP", 1, ">=")
  self.fragment3Taken = VarRequirement:player("HOUSE_OBJECTS_SPELL_FRAGMENT_3_TEMP", 1, ">=")
  self.allThreeFragments = Logic.AND(self.fragment1Taken, self.fragment2Taken, self.fragment3Taken)
  self.curseScrollMade = VarRequirement:player("HOUSE_OBJECTS_BREAK_CURSE_SCROLL_TEMP", 1, ">=")
  self.curseScrollUsed = VarRequirement:player("HOUSE_OBJECTS_BREAK_CURSE_SCROLL_TEMP", 2, ">=")
  self.servantMoved = VarRequirement:player("HOUSE_EVENTS_MAINHALL_BODY_TEMP", 1, ">=")
  self.endingChosen = VarRequirement:player("HOUSE_EVENTS_CHOICE_TEMP", 1, ">=")
  self.snakeKeyTaken = VarRequirement:player("HOUSE_KEYS_MAINHALL_LADDER_TEMP", 1, ">=")

  self.screamHeard = VarRequirement:player("HOUSE_EVENTS_UPPER_SEHALLWAY_SCREAM_TEMP", 1, ">=")
  self.peekedTheKeyhole = VarRequirement:player("HOUSE_EVENTS_UPPER_SEHALLWAY_KEYHOLE_TEMP", 1, ">=")

  self.atTheShrine = LocRequirement:new("At the shrine", SHRINE):addRange(10)
  self.atTheScribblings = LocRequirement:new("At Ormod's scribblings", ORMODS_SCRIBBLINGS):addRange(10)
  self.atThePiano = LocRequirement:new("At the grand piano", GRAND_PIANO):addRange(10)
  self.atTheSkeleton = LocRequirement:new("At the scorched skeleton", SCORCHED_SKELETON):addRange(10)
  self.atTheButler = LocRequirement:new("At the butler", BUTLER):addRange(10)
  self.atTheFrozenServant = LocRequirement:new("At the frozen servant", FROZEN_SERVANT):addRange(6)
  self.atTheKeyHooks = LocRequirement:new("At the key hooks", STOREROOM_KEY):addRange(8)
  self.atTheRantings = LocRequirement:new("At Ingram's rantings", INGRAMS_RANTINGS):addRange(12)
  self.atTheStorageEastDoor = LocRequirement:new("At the storage room's east door", STANDARD_DOOR):addCoords(wp(2997, 6235, 1))
  self.atTheEndingWestDoor = LocRequirement:new("At the west door out of the fight", STANDARD_DOOR):addCoords(wp(2986, 6228, 1))
  self.eyeGemOnTheFloor = LocRequirement:new("The eye gem is on the floor", STATUE_GEM_FLOOR):addRange(20)
  self.currentlyPeeking = NamedVar:new("HOUSE_CURRENTLY_PEEKING", 1)
  self.atTheRopeLanding = LocRequirement:new("At the rope landing", STAIRS_UP):addCoords(wp(2945, 6193, 1))

  self.lenianMentionedTheBrush = DialogRequirement:new({ "hairbrush" }, false, true)
  self.trophyPuzzleDone = VarRequirement:player("HOUSE_PUZZLES_TROPHYROOM_TEMP", 1, ">=")

  self.runIsOn = VarRequirement:player("OPTION_RUN", 1, "==")
  self.monsterIsNear = NpcNearby:new("The monster is hunting you", AGGRESSIVE, 20)
  self.lenianIsHere = NpcNearby:new("Lenian is waiting", FREED_LENIAN, 15)
  self.eyeStatue1Done = VarRequirement:player("HOUSE_PUZZLES_STATUE_1_TEMP", 2, ">=")
  self.eyeStatue2Done = VarRequirement:player("HOUSE_PUZZLES_STATUE_2_TEMP", 2, ">=")
  self.eyeStatue3Done = VarRequirement:player("HOUSE_PUZZLES_STATUE_3_TEMP", 2, ">=")
  self.eyeStatue4Done = VarRequirement:player("HOUSE_PUZZLES_STATUE_4_TEMP", 2, ">=")
  self.fourthStatuePending = Logic.NOT(self.eyeStatue4Done)
  self.clockHandsTaken = VarRequirement:player("HOUSE_OBJECTS_CLOCKHANDS_TEMP", 1, ">=")
  self.eyeGemTaken = VarRequirement:player("HOUSE_OBJECTS_CLOCKGEM_TEMP", 1, ">=")
  self.libraryGem1Taken = VarRequirement:player("HOUSE_OBJECTS_LIBRARYGEM_1_TEMP", 1, ">=")
  self.libraryGem2Taken = VarRequirement:player("HOUSE_OBJECTS_LIBRARYGEM_2_TEMP", 1, ">=")
  self.libraryChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_1", 1, ">=")
  self.stairsChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_2", 1, ">=")
  self.ancientChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_5", 1, ">=")
  self.safeRoomChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_6", 1, ">=")
  self.basementChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_7", 1, ">=")
  self.snakeChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_3", 1, ">=")
  self.cellChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_8", 1, ">=")
  self.familyChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_9", 1, ">=")
  self.kegRoomChestOpened = VarRequirement:player("HOUSE_CRATE_STATE_4", 1, ">=")
  self.notFirstRun = VarRequirement:player("HOUSE_DND_REPLAY_COMPLETED", 1, ">=")

  self.dayStamp = NamedVar:new("HOUSE_DND", 0):onChange(function(was, now)
    if type(was) ~= "number" or type(now) ~= "number" then return end
    if (was & RUNEDAY_MASK) >> RUNEDAY_SHIFT == (now & RUNEDAY_MASK) >> RUNEDAY_SHIFT then return end
    self:resetForReplay()
  end)
  self.statueRoomGemTaken = VarRequirement:player("HOUSE_OBJECTS_GAMESROOMGEM_TEMP", 1, ">=")
  self.horrorGemTaken = VarRequirement:player("HOUSE_OBJECTS_HORRORGEM_TEMP", 1, ">=")
  self.pianoKeyUsed = VarRequirement:player("HOUSE_OBJECTS_PIANO_OBJECT_TEMP", 2, ">=")
  self.bileUsed = VarRequirement:player("HOUSE_OBJECTS_BILE_TEMP", 2, ">=")
  self.ashesUsed = VarRequirement:player("HOUSE_OBJECTS_ASHES_TEMP", 2, ">=")
  self.enteredTheMansion = VarRequirement:player("HOUSE_EVENTS_SEEN_ROWENA_TEMP", 1, ">=")
  self.ghostBehindTheDoor = GhostBehindDoor:new()
end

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
  self.scrollFragRoom = Zone:new(wp(2993, 6232, 0), wp(2997, 6239, 0))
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
  self.scytheKeyHall = Zone:new(wp(2985, 6227, 1), wp(2989, 6239, 1))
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
  self.firstFloorToBasement = Zone:new(wp(2955, 6188, 2), wp(2964, 6196, 2))
  self.safeRoom3 = Zone:new(wp(2953, 6201, 2), wp(2958, 6207, 2))
  self.deadButlerRoom = Zone:new(wp(2946, 6201, 2), wp(2950, 6206, 2))
  self.cleaverRoom = Zone:new(wp(2963, 6201, 2), wp(2971, 6207, 2))
  self.cauldronRoom = Zone:new(wp(2969, 6188, 2), wp(2983, 6196, 2))
  self.drawerChestRoom = Zone:new(wp(2977, 6201, 2), wp(2983, 6207, 2))
  self.pigRoom = Zone:new(wp(2985, 6201, 2), wp(2991, 6207, 2))
  self.furnaceRoom = Zone:new(wp(2984, 6186, 2), wp(2991, 6196, 2))
  self.concoctionHall = Zone:new(wp(2969, 6171, 2), wp(2973, 6172, 2))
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
  self.westernVertHallPlane2 = Zone:new(wp(2946, 6185, 2), wp(2950, 6198, 2))
  self.temporalRoom2 = Zone:new(wp(2953, 6168, 2), wp(2958, 6174, 2))
  self.stairsToBasement1 = Zone:new(wp(2992, 6196, 1), wp(2996, 6205, 1))
  self.stairsToBasement2 = Zone:new(wp(3003, 6196, 1), wp(3007, 6205, 1))
  self.ancientDoorRoom = Zone:new(wp(2994, 6192, 1), wp(2966, 6207, 1))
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
  self.ancientBasementEntranceHall = Zone:new(wp(2961, 6182, 0), wp(2969, 6197, 0))
  self.chainsKeyHall = Zone:new(wp(2977, 6156, 0), wp(2981, 6182, 0))
  self.ancientBasementEastHall = Zone:new(wp(2989, 6176, 0), wp(3002, 6182, 0))
  self.ancientCellBlock = Zone:new(wp(2986, 6145, 0), wp(3003, 6165, 0))
  self.daggerRoom = Zone:new(wp(2977, 6217, 1), wp(2983, 6223, 1))
  self.temporalRoom3 = Zone:new(wp(2985, 6216, 1), wp(2989, 6222, 1))

  self.pressurePlateRoom = Zone:new(wp(2951, 6196, 1), wp(2960, 6208, 1))
  self.streamTileA = Zone:new(wp(2953, 6204, 1))
  self.streamTileB = Zone:new(wp(2953, 6200, 1))
  self.streamTileC = Zone:new(wp(2953, 6198, 1))

  self.statueTile1 = Zone:new(wp(2979, 6235, 0))
  self.statueTile2 = Zone:new(wp(2980, 6233, 0))
  self.statueTile3 = Zone:new(wp(2979, 6232, 0))
  self.statueTile4 = Zone:new(wp(2980, 6230, 0))
  self.statueTile5 = Zone:new(wp(2978, 6229, 0))
  self.statueTile6 = Zone:new(wp(2980, 6229, 0))
  self.statueTile7 = Zone:new(wp(2979, 6229, 0))
end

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
  self.inTheBasementLanding = ZoneRequirement:new(self.firstFloorToBasement)
  self.inTheCleaverRoom = ZoneRequirement:new(self.cleaverRoom)
  self.inTheCauldronRoom = ZoneRequirement:new(self.cauldronRoom)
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
  self.inTheLongHall = ZoneRequirement:new(self.longestHallPart1)
  self.inTheWesternVertHall = ZoneRequirement:new(self.westernVertHallPlane2)
  self.inTheStairsToBasement1 = ZoneRequirement:new(self.stairsToBasement1)
  self.inTheStairsToBasement2 = ZoneRequirement:new(self.stairsToBasement2)
  self.inTheAncientDoorRoom = ZoneRequirement:new(self.ancientDoorRoom)
  self.ancientDoorOpen = LocRequirement:new("The ancient door is open", ANCIENT_DOOR_OPEN):addRange(20)
  self.inThePressurePlateRoom = ZoneRequirement:new(self.pressurePlateRoom)
  self.inTheAncientTemporalRoom = ZoneRequirement:new(self.ancientTemporalRoom)
  self.inTheAncientDescentStairsRoom = ZoneRequirement:new(self.ancientDescentStairsRoom)
  self.inTheSafeTemporalRoom = ZoneRequirement:new(self.safeTemporalRoom)
  self.inTheReceptionRoom = ZoneRequirement:new(self.receptionRoom)
  self.inTheBasementTemporalRoom = ZoneRequirement:new(self.ancientBasementTemporalRoom)
  self.inTheBasementWestHall = ZoneRequirement:new(self.ancientBasementWestHall1)
  self.inTheAsylumEntranceHall = ZoneRequirement:new(self.ancientBasementEntranceHall)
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
  self.pushedStreamA = Logic.ONCEAND(ZoneRequirement:new(self.streamTileA))
  self.pushedStreamB = Logic.ONCEAND(ZoneRequirement:new(self.streamTileB))
  self.pushedStreamC = Logic.ONCEAND(ZoneRequirement:new(self.streamTileC))

  self.pushedStatue1 = Logic.ONCEAND(ZoneRequirement:new(self.statueTile1))
  self.pushedStatue2 = Logic.ONCEAND(Logic.AND(ZoneRequirement:new(self.statueTile2), self.pushedStatue1))
  self.pushedStatue3 = Logic.ONCEAND(Logic.AND(ZoneRequirement:new(self.statueTile3), self.pushedStatue2))
  self.pushedStatue4 = Logic.ONCEAND(Logic.AND(ZoneRequirement:new(self.statueTile4), self.pushedStatue3))
  self.pushedStatue5 = Logic.ONCEAND(Logic.AND(ZoneRequirement:new(self.statueTile5), self.pushedStatue4))
  self.pushedStatue6 = Logic.ONCEAND(Logic.AND(ZoneRequirement:new(self.statueTile6), self.pushedStatue5))
  self.pushedStatue7 = Logic.ONCEAND(Logic.AND(ZoneRequirement:new(self.statueTile7), self.pushedStatue6))

  self.speakToMaria =
    NpcStep:new(self, "Speak to Maria, south of the Silvarea limestone quarry north-east of Varrock.", MARIA, wp(3360, 3481, 0))
  self.enterTheMansion = LocStep:new(self, "Bank everything, then enter the mansion.", MANSION_ENTRANCE):addDialogStep("Enter.")

  self.enterTheSafeRoom = DetailedStep:new(self, "Open the WEST wall's SOUTH door into the safe room.", wp(2946, 6261, 0))
  self.crossToTheKeyRoom = DetailedStep:new(self, "Open the NORTH door, then the WEST door.", wp(2971, 6269, 0))
  self.northDoorFromSafeRoom = DetailedStep:new(self, "Open the NORTH door.", wp(2971, 6269, 0))
  self.westDoorToKeyRoom = DetailedStep:new(self, "Open the WEST door.", wp(2946, 6220, 0))
  self.takeTheRavenKey = DetailedStep:new(self, "Take the raven key and the clock hands from the floor.", wp(2987, 6267, 0))
    :addTileMarkers(wp(2987, 6268, 0))
  self.backToTheClock = DetailedStep:new(self, "Head back EAST then SOUTH to the safe room with the grandfather clock.", wp(2989, 6267, 0))
  self.eastDoorFromKeyRoom = DetailedStep:new(self, "Open the EAST door.", wp(2989, 6267, 0))
  self.southDoorFromHall = DetailedStep:new(self, "Open the SOUTH door.", wp(2947, 6219, 0))
  self.useTheClockHands =
    DetailedStep:new(self, "Use the clock hands on the grandfather clock for an eye gem.", wp(2970, 6267, 0), self.clockHands)
  self.openTheRavenDoor =
    DetailedStep:new(self, "Leave EAST, then open the EAST door with the raven key.", wp(2964, 6264, 0), self.ravenKey)
  self.reachTheLibrary = DetailedStep:new(self, "Open the SOUTH door, then the NORTH door.", wp(2996, 6242, 0))
  self.libraryNorthDoor = DetailedStep:new(self, "Open the NORTH door.", wp(2950, 6235, 0))
  self.sortTheBooks = books(self, LIBRARY_BOOKS, wp(2959, 6237, 0))
  self.searchTheLibraryChest = LocStep:new(
    self,
    "Optional: the temporal chest. You can open it after your next playthrough.",
    TEMPORAL_CHEST,
    wp(2962, 6234, 0),
    self.allSkills10
  )

  self.reachTheStatueRoom = DetailedStep:new(self, "Open the EAST door, then the NORTH door.", wp(3004, 6243, 0))
    :addTileMarkers(wp(2987, 6238, 0))
  self.statueRoomWestDoor = DetailedStep:new(self, "Open the WEST door.", wp(2956, 6235, 0))
  self.statueRoomNorthDoor = DetailedStep:new(self, "Open the NORTH door.", wp(2946, 6237, 0))
  self.statueRoomSouthDoor = DetailedStep:new(self, "Open the SOUTH wall's MIDDLE door.", wp(2959, 6226, 0))
  self.pushStatue1 = DetailedStep:new(self, "Push statue 1 WEST.", wp(2979, 6235, 0))
  self.pushStatue2 = DetailedStep:new(self, "Push statue 2 EAST.", wp(2980, 6233, 0))
  self.pushStatue3 = DetailedStep:new(self, "Push statue 3 WEST.", wp(2979, 6232, 0))
  self.pushStatue4 = DetailedStep:new(self, "Push statue 4 EAST.", wp(2980, 6230, 0))
  self.pushStatue5 = DetailedStep:new(self, "Push statue 5 SOUTH.", wp(2978, 6229, 0))
  self.pushStatue6 = DetailedStep:new(self, "Push statue 6 SOUTH.", wp(2980, 6229, 0))
  self.pushStatue7 = DetailedStep:new(self, "Push statue 7 EAST.", wp(2979, 6229, 0))
  self.takeTheFourthEye = DetailedStep:new(self, "Take the fourth eye gem from the table.", wp(2979, 6228, 0))
  self.leaveTheStatueRoom = DetailedStep:new(self, "Open the NORTH door.", wp(2980, 6235, 0))
  self.ascendTheHallStairs = DetailedStep:new(self, "Ascend the stairs to the WEST.", wp(2950, 6228, 0))

  self.reachIngramsNotes = DetailedStep:new(
    self,
    "Open the EAST door, the EAST door after the cutscene, then the WEST wall's SOUTH door, and search "
      .. "Ingram's research notes for the spider key and a scroll fragment.",
    wp(2973, 6244, 1)
  ):addTileMarkers(wp(2991, 6243, 1), wp(3003, 6237, 1))
  self.searchTheResearchNotes =
    LocStep:new(self, "Search Ingram's research notes for the spider key and a scroll fragment.", RESEARCH_NOTES, wp(2996, 6234, 1))
  self.ingramEastDoor = DetailedStep:new(self, "Open the EAST door.", wp(2973, 6244, 1))
  self.reachTheSpiderDoor = DetailedStep
    :new(self, "Open the EAST door, then the WEST wall's NORTH door, then the WEST door.", wp(2997, 6235, 1))
    :addTileMarkers(wp(3003, 6245, 1), wp(2982, 6243, 1))
  self.storageEastDoor = DetailedStep:new(self, "Open the EAST door.", wp(2997, 6235, 1))
  self.westWallNorthDoorToSpider = DetailedStep:new(self, "Open the WEST wall's NORTH door.", wp(3003, 6245, 1))
  self.westDoorToSpiderKey = DetailedStep:new(self, "Open the WEST door.", wp(2982, 6243, 1))
  self.unboltTheLobbyDoor = DetailedStep:new(self, "Unbolt and open the SOUTH door to the upstairs lobby.", wp(2972, 6237, 1))
  self.openTheSpiderDoor = DetailedStep:new(self, "Open the WEST door with the spider key.", wp(2946, 6265, 1), self.spiderKey)

  self.reachTheStatueKey = DetailedStep:new(self, "Open the SOUTH door.", wp(3004, 6250, 1)):addDialogStep("Yes")
  self.searchTheDeadServantLoc = LocStep:new(self, "Search the dead servant for the fifth eye gem.", DEAD_SERVANT, wp(3003, 6266, 1))
    :addDialogStep("Yes")
  self.searchTheDeadServantLoc:setMaxDistance(30)
  self.drawTheCurtain = LocStep:new(self, "Open the WEST door, then draw back the curtain.", BATHROOM_CURTAIN, wp(3004, 6259, 1))
    :addTileMarkers(wp(3001, 6268, 1))
    :addDialogStep("Yes")
  self.drawTheCurtain:setMaxDistance(30)
  self.talkToTheFacelessServant = LocStep:new(self, "Talk to the faceless servant for the statue key.", FACELESS_SERVANT, wp(3003, 6258, 1))
    :addDialogStep("Yes")
  self.talkToTheFacelessServant:setMaxDistance(30)
  self.statueDoorEast = DetailedStep:new(self, "Open the EAST door.", wp(3006, 6260, 1))
  self.statueDoorNorth = DetailedStep:new(self, "Open the NORTH door.", wp(3005, 6269, 1))
  self.statueDoorNorth2 = DetailedStep:new(self, "Open the NORTH door.", wp(2995, 6252, 1))
  self.statueDoorEast2 = DetailedStep:new(self, "Open the EAST door.", wp(2972, 6259, 1))
  self.openTheStatueDoor = DetailedStep:new(self, "Open the SOUTH wall's WEST door with the statue key.", wp(2975, 6266, 1), self.statueKey)

  self.takeTheStatueEyeGem = LocStep:new(self, "Take the eye gem off the floor.", STATUE_GEM_FLOOR, wp(2987, 6259, 1))
  self.eyeStatueOne = LocStep:new(self, "Investigate the first statue, once for each eye gem.", EYE_STATUE_1, wp(2988, 6259, 1))
  self.eyeStatueOne:setMaxDistance(STATUE_RANGE)
  self.eyeStatueTwo = LocStep:new(self, "Investigate the second statue, once for each eye gem.", EYE_STATUE_2, wp(2979, 6260, 1))
  self.eyeStatueTwo:setMaxDistance(STATUE_RANGE)
  self.eyeStatueThree = LocStep:new(self, "Investigate the third statue, once for each eye gem.", EYE_STATUE_3, wp(2979, 6251, 1))
  self.eyeStatueThree:setMaxDistance(STATUE_RANGE)
  self.westDoorToStatueTwo = DetailedStep:new(self, "Open the WEST door.", wp(2986, 6260, 1))
  self.southDoorToStatueThree = DetailedStep:new(self, "Open the SOUTH door.", wp(2979, 6258, 1))
  self.eastDoorToScytheKey = DetailedStep:new(self, "Open the EAST door.", wp(2981, 6251, 1))
  self.takeTheScytheKeyStep = DetailedStep:new(self, "Take the scythe key on the floor.", wp(2988, 6252, 1))
  self.scytheExitWest = DetailedStep:new(self, "Open the WEST door.", wp(2986, 6251, 1))
  self.scytheExitNorth = DetailedStep:new(self, "Open the NORTH door.", wp(2979, 6253, 1))
  self.scytheExitEast = DetailedStep:new(self, "Open the EAST door.", wp(2981, 6260, 1))
  self.scytheExitNorth2 = DetailedStep:new(self, "Open the NORTH door.", wp(2988, 6261, 1))
  self.scytheExitWest2 = DetailedStep:new(self, "Open the WEST door.", wp(2969, 6267, 1))
  self.scytheExitSouth = DetailedStep:new(self, "Open the SOUTH door.", wp(2971, 6250, 1))
  self.scytheExitEast2 = DetailedStep:new(self, "Open the EAST door.", wp(3005, 6251, 1))
  self.openTheScytheDoor = DetailedStep:new(self, "Open the EAST door with the scythe key.", wp(2964, 6264, 1), self.scytheKey)

  self.enterTheShrineRoom = DetailedStep:new(self, "Open the SOUTH wall's EAST door to the safe room.", wp(2997, 6227, 1))
  self.investigateTheShrine =
    LocStep:new(self, "Investigate the shrine for the grand piano key and the skull key.", SHRINE, wp(2994, 6218, 1))
  self.shrineRoomNorthDoor = DetailedStep:new(self, "Open the NORTH door.", wp(2996, 6222, 1))
  self.peekAfterTheScream = DetailedStep:new(self, 'Peek through the WEST door, then click "Go Back".', wp(2986, 6228, 1))
  self.unboltTheNorthDoor = DetailedStep:new(self, "Open the NORTH wall's EAST door, unbolting it.", wp(2997, 6229, 1))
  self.westWallNorthDoor = DetailedStep:new(self, "Open the WEST wall's NORTH door.", wp(3003, 6245, 1))
  self.westDoorToTheStairs = DetailedStep:new(self, "Open the WEST door.", wp(2982, 6243, 1))
  self.descendToTheGroundFloor = LocStep:new(self, "Descend the stairs.", STAIRS_DOWN, wp(2971, 6244, 1))
  self.southWallEastDoorToPurple = DetailedStep:new(self, "Open the SOUTH wall's EAST door to the purple area.", wp(2972, 6242, 0))
    :setOverlayText("The next room is not safe. Keep moving once you are through.")
  self.throughTheShatteringGlass = DetailedStep
    :new(self, "Open the WEST door and go through quickly, after the glass shatters.", wp(2986, 6229, 0))
    :setOverlayText("Do not stop here. Keep moving to the door.")
  self.westDoorFromTheEastHall = DetailedStep:new(self, "Open the WEST door.", wp(2995, 6243, 0))
    :setOverlayText("The next room is not safe. Keep moving once you are through.")
  self.westDoorToPurple = DetailedStep:new(self, "Open the WEST door to the purple area.", wp(2962, 6243, 0))
    :setOverlayText("Do not stop here. Keep moving to the door.")
  self.westWallSouthDoorToSafety = DetailedStep:new(self, "Open the WEST wall's SOUTH door to the safe area.", wp(2946, 6261, 0))
  self.northDoorToTheSkullDoor = DetailedStep:new(self, "Open the NORTH door.", wp(2971, 6269, 0))
  self.openTheSkullDoor = DetailedStep:new(self, "Open the NORTH door with the skull key.", wp(2952, 6221, 0), self.skullKey)
  self.findTheSkullDoor =
    DetailedStep:new(self, "Work toward the skull door. The marked door is the way out of this room.", wp(2971, 6244, 0), self.skullKey)
      :addTileMarkers(wp(2972, 6242, 0), wp(2962, 6243, 0), wp(2946, 6261, 0), wp(2971, 6269, 0), wp(2952, 6221, 0))
  self.eastWallSouthDoor = DetailedStep:new(self, "Open the EAST wall's SOUTH door.", wp(2964, 6214, 0))
  self.findTheCellarStairs =
    DetailedStep:new(self, "Work toward the cellar stairs. The marked door is the way out of this room.", wp(2964, 6214, 0)):addTileMarkers(
      wp(2994, 6267, 0),
      wp(2963, 6220, 0),
      wp(2962, 6243, 0),
      wp(2987, 6242, 0),
      wp(2979, 6246, 0),
      wp(2990, 6245, 0),
      wp(2972, 6242, 0),
      wp(3003, 6261, 0)
    )
  self.searchOrmodsScribblings =
    LocStep:new(self, "Search Ormod's scribblings for a scroll fragment.", ORMODS_SCRIBBLINGS, wp(2995, 6267, 0))
  self.westDoorFromTheScribblings = DetailedStep:new(self, "Open the WEST door.", wp(2994, 6267, 0))
  self.northDoorTowardThePiano = DetailedStep:new(self, "Open the NORTH door.", wp(2963, 6220, 0))
  self.westDoorTowardThePiano = DetailedStep:new(self, "Open the WEST door.", wp(2962, 6243, 0))
  self.playTheGrandPiano =
    LocStep:new(self, "Put the grand piano key back into the piano, then play it.", GRAND_PIANO, wp(2988, 6244, 0), self.pianoKey)
  self.southHiddenDoorToPurple = DetailedStep:new(self, "Open the SOUTH hidden door to the purple area.", wp(2987, 6242, 0))
    :setOverlayText("The next room is not safe. Keep moving once you are through.")
  self.searchTheScorchedSkeleton =
    LocStep:new(self, "Search the scorched skeleton in the SOUTH-EAST corner for an eye gem.", SCORCHED_SKELETON, wp(2982, 6241, 0))
      :setOverlayText("Hold Spacebar to search. Do not linger here.")
  self.northHiddenDoor = DetailedStep:new(self, "Open the NORTH hidden door.", wp(2979, 6246, 0))
  self.eastDoorFromTheSkeleton = DetailedStep:new(self, "Open the EAST door.", wp(2990, 6245, 0))
  self.southWallEastDoorToTheStairs = DetailedStep:new(self, "Open the SOUTH wall's EAST door.", wp(2972, 6242, 0))
  self.descendToTheCellar = LocStep:new(self, "Descend the stairs.", STAIRS_DOWN, wp(3003, 6261, 0))

  self.westWallNorthDoorToTheButler = DetailedStep:new(self, "Open the WEST wall's NORTH door.", wp(2956, 6194, 2))
  self.turnRunOff = DetailedStep:new(self, "Turn your run off. Walking is what avoids the glass damage.", wp(2965, 6203, 2))
    :setOverlayText("Run is still ON.")
  self.walkTheBrokenGlass = DetailedStep:new(
    self,
    "Turn run off. Cross by the marked tiles, waiting between throws, then open the SOUTH wall's EAST door.",
    wp(2969, 6202, 2)
  )
    :addTileMarkers(wp(2965, 6202, 2), wp(2965, 6205, 2), wp(2969, 6205, 2), wp(2967, 6202, 2))
    :setOverlayText("Run OFF. Wait on a marked tile until the knives pass.")
  self.walkTheBrokenGlass.markerArrows = false
  self.northWallMiddleDoor = DetailedStep:new(self, "Open the NORTH wall's MIDDLE door.", wp(2975, 6195, 2))
  self.searchTheDrawers = LocStep:new(self, "Search the chest of drawers for a large pipette.", DRAWERS, wp(2978, 6203, 2))
  self.doorsTowardThePig = DetailedStep:new(self, "Open the SOUTH door, then the NORTH wall's EAST door.", wp(2980, 6202, 2))
    :addTileMarkers(wp(2980, 6195, 2))
  self.usePipetteOnThePig = LocStep:new(self, "Use the large pipette on the pig for its bile.", PIG, wp(2987, 6205, 2), self.pipette)
  self.southDoorFromThePig = DetailedStep:new(self, "Open the SOUTH door.", wp(2988, 6202, 2))
  self.eastDoorToTheFurnace = DetailedStep:new(self, "Open the EAST door.", wp(2982, 6192, 2))
  self.searchTheFurnace = LocStep:new(self, "Search the furnace for human ashes.", FURNACE, wp(2988, 6191, 2))
  self.westDoorFromTheFurnace = DetailedStep:new(self, "Open the WEST door.", wp(2985, 6190, 2))
  self.useTheBileOnTheCauldron =
    LocStep:new(self, "Use the large pipette of pig bile on the cauldron.", CAULDRON, wp(2971, 6190, 2), self.pigBile)
  self.useTheAshesOnTheCauldron = LocStep:new(self, "Use the human ashes on the cauldron.", CAULDRON, wp(2971, 6190, 2), self.humanAshes)
  self.fillThePipetteFromTheCauldron = LocStep:new(
    self,
    "Use the large pipette on the cauldron to draw off the alkaline concoction.",
    CAULDRON,
    wp(2971, 6190, 2),
    self.pipette
  )
  self.dissolveTheSouthDoor = DetailedStep:new(
    self,
    "Use the pipette of alkaline concoction on the hidden SOUTH door, then open it.",
    wp(2973, 6189, 2),
    self.concoction
  )
  self.westDoorToTheServant = DetailedStep:new(self, "Open the WEST door and agree to carry on past the screaming.", wp(2970, 6179, 2))
    :addDialogStep("Yes")
  self.investigateTheFrozenServant = LocStep
    :new(self, "Investigate the frozen servant for the doll key.", FROZEN_SERVANT, wp(2960, 6179, 2))
    :addDialogStep("Take the key?")
    :addDialogStep("Pull the key free?")
    :addDialogStep("Yes")
  self.doorsToTheLadder = DetailedStep:new(self, "Open the EAST door, then the EAST wall's NORTH door.", wp(2965, 6180, 2))
    :addTileMarkers(wp(2972, 6179, 2))
  self.optionalChestDoor = DetailedStep:new(self, "Optional: open the EAST wall's SOUTH door to a temporal chest.", wp(2972, 6174, 2))
  self.optionalChestSearch =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2955, 6173, 2), self.allSkills40)
  self.takeTheSnakeKey = LocStep:new(self, "Take the snake key from the hooks beside the ladder.", STOREROOM_KEY, wp(2984, 6182, 2))

  self.climbTheSnakeLadder = LocStep:new(self, "Climb the ladder with the snake key.", LADDER, wp(2985, 6182, 2), self.snakeKey)
    :addDialogStep("Yes")
    :setOverlayText("What is above is not safe. Keep moving once you are up.")
  self.stairsToTheUpperHall = LocStep:new(self, "Use the stairs in the CENTRE of the grand hall.", MAIN_STAIRS, wp(2955, 6260, 0))
    :setOverlayText("Do not stop in here. Keep moving.")
  self.westDoorFromTheGrandHall = DetailedStep:new(self, "Open the WEST door.", wp(2946, 6265, 1))
  self.openTheDollDoor = DetailedStep:new(self, "Open the WEST door with the doll key.", wp(2994, 6251, 1), self.dollKey)
  self.ascendTheNurseryStairs = LocStep:new(self, "Ascend the stairs.", NURSERY_STAIRS, wp(2948, 6243, 1))
  self.takeTheTusksKey = LocStep:new(self, "Take the tusks key from the floor.", TUSKS_KEY_FLOOR, wp(2957, 6245, 1))
  self.talkToTheSpirit = NpcStep:new(self, "Talk to the Emaciated Spirit. He knows where the hairbrush is.", EMACIATED_SPIRIT)
  self.descendFromTheNursery = LocStep:new(self, "Descend the stairs.", NURSERY_DOWN, wp(2955, 6244, 1))
  self.eastDoorFromTheDollRoom = DetailedStep:new(self, "Open the EAST door.", wp(2949, 6243, 1))
  self.northDoorToTheTrophyRoom = DetailedStep:new(self, "Open the NORTH door.", wp(2995, 6252, 1))
  self.eastDoorTowardTheTrophyRoom = DetailedStep:new(self, "Open the EAST door.", wp(2972, 6259, 1))
  self.openTheTusksDoor = DetailedStep:new(self, "Open the SOUTH wall's EAST door with the tusks key.", wp(2981, 6266, 1), self.tusksKey)
  self.investigateTheBust = LocStep:new(self, "Investigate the bust.", TROPHY_BUST, wp(2998, 6266, 1))
  self.enterTheTrapDoor = LocStep:new(self, "Enter the trap door to the SOUTH-WEST.", TROPHY_TRAPDOOR, wp(2994, 6264, 1))
  self.searchTheThief = LocStep:new(self, "Search the thief for an eye gem.", THIEF, wp(3003, 6253, 0))
  self.climbTheThiefLadder = LocStep:new(self, "Climb the ladder.", LADDER, wp(3003, 6252, 0))
  self.northDoorFromTheTuskRoom = DetailedStep:new(self, "Open the NORTH door.", wp(2997, 6269, 1))
  self.southWallWestDoor = DetailedStep:new(self, "Open the SOUTH wall's WEST door.", wp(2975, 6266, 1))
  self.westDoorTowardTheFourthStatue = DetailedStep:new(self, "Open the WEST door.", wp(2986, 6260, 1))
  self.southDoorTowardTheFourthStatue = DetailedStep:new(self, "Open the SOUTH door.", wp(2979, 6258, 1))
  self.eastDoorToTheFourthStatue = DetailedStep:new(self, "Open the EAST door.", wp(2981, 6251, 1))
  self.investigateTheFourthStatue = LocStep:new(self, "Investigate the statue, once for each eye gem.", EYE_STATUE_4, wp(2988, 6251, 1))
  self.investigateTheFourthStatue:setMaxDistance(STATUE_RANGE)
  self.eastSecretDoorToTheShrine = DetailedStep:new(self, "Open the EAST secret door to the safe room.", wp(2989, 6253, 1))

  self.takeTheHairbrush = LocStep:new(self, "Take the mother's hairbrush from the shrine of the son.", SON_SHRINE, wp(2987, 6267, 1))
  self.westSecretDoorFromTheShrine = DetailedStep:new(self, "Open the WEST secret door.", wp(2986, 6266, 1))
  self.westDoorFromTheStatueRoom = DetailedStep:new(self, "Open the WEST door.", wp(2986, 6251, 1))
  self.northDoorTowardTheNursery = DetailedStep:new(self, "Open the NORTH door.", wp(2979, 6253, 1))
  self.eastDoorTowardTheNursery = DetailedStep:new(self, "Open the EAST door.", wp(2981, 6260, 1))
  self.northDoorOutOfTheStatueRoom = DetailedStep:new(self, "Open the NORTH door to leave the statue room.", wp(2988, 6261, 1))
  self.westDoorTowardTheNursery = DetailedStep:new(self, "Open the WEST door.", wp(2969, 6267, 1))
  self.southDoorTowardTheNursery = DetailedStep:new(self, "Open the SOUTH door.", wp(2971, 6250, 1))
  self.westDoorToTheNursery = DetailedStep:new(self, "Open the WEST door.", wp(2994, 6251, 1))
  self.ascendToTheSpirit = LocStep:new(self, "Ascend the stairs.", NURSERY_STAIRS, wp(2948, 6243, 1))
  self.giveLenianTheBrush =
    NpcStep:new(self, "Give the Emaciated Spirit the hairbrush and finish the dialogue for the noose key.", EMACIATED_SPIRIT)
  self.eastDoorFromLenian = DetailedStep:new(self, "Open the EAST door.", wp(2949, 6243, 1))
  self.eastDoorToThePurpleHall = DetailedStep:new(self, "Open the EAST door to the purple area.", wp(3005, 6251, 1))
    :setOverlayText("The next room is not safe. Keep moving once you are through.")
  self.unboltTheNorthDoorAgain = DetailedStep:new(self, "Open the NORTH door, unbolting it.", wp(2963, 6267, 1))
  self.eastDoorTowardTheNooseDoor = DetailedStep:new(self, "Open the EAST door.", wp(2973, 6244, 1))
    :setOverlayText("What is in the next room kills outright. Go straight for the door.")
  self.openTheNooseDoor = DetailedStep:new(self, "Open the SOUTH door with the noose key.", wp(2983, 6242, 1), self.nooseKey)
  self.climbIntoTheCupboard = LocStep:new(self, "Open the cupboard and climb into it.", MASTER_CUPBOARD, wp(2982, 6233, 1))
    :addTileMarkers(wp(2982, 6234, 1))
  self.followTheCorridorAndPeek = LocStep:new(
    self,
    "Follow the corridor and peek through the peephole on the north wall. It fades twice, then unbolt the WEST door.",
    PEEPHOLE,
    wp(2956, 6155, 2)
  ):addTileMarkers(wp(2948, 6156, 2))
  self.findTheAncientDoor = DetailedStep
    :new(self, "Work on toward the ancient door. The marked door is the way out of this room.", wp(2949, 6196, 2))
    :addTileMarkers(wp(2995, 6199, 1), wp(3005, 6202, 1), wp(2949, 6187, 2))
  self.eastWallNorthDoorInTheHall = DetailedStep:new(self, "Open the EAST wall's NORTH door.", wp(2949, 6196, 2))
  self.descendTheCorridorStairs = LocStep:new(self, "Descend the stairs.", STAIRS_DOWN, wp(2961, 6189, 2))
  self.eastDoorToTheBasementStairs = DetailedStep:new(self, "Open the EAST door.", wp(2995, 6199, 1))
  self.descendToTheBasement = LocStep:new(self, "Descend the stairs.", STAIRS_DOWN, wp(3005, 6202, 1))
  self.pushStreamStatueA = DetailedStep:new(self, "Push the statue onto its pressure plate.", wp(2953, 6204, 1))
  self.pushStreamStatueB = DetailedStep:new(self, "Push the statue onto its pressure plate.", wp(2953, 6200, 1))
  self.pushStreamStatueC = DetailedStep:new(self, "Push the statue onto its pressure plate.", wp(2953, 6198, 1))
  self.standOnTheMiddlePlate = LocStep:new(self, "Stand on the MIDDLE yellow pressure plate.", MIDDLE_PLATE, wp(2954, 6202, 1))
  self.descendBehindTheAncientDoor = LocStep:new(self, "Descend the stairs behind the ancient door.", STAIRS_DOWN, wp(2962, 6202, 1))
  self.descendFromTheAncientTemporal = LocStep:new(self, "Descend the stairs.", STAIRS_DOWN, wp(2953, 6187, 1))
  self.descendTheAncientStairs = LocStep:new(self, "Descend the stairs.", STAIRS_DOWN, wp(2948, 6178, 1))
  self.climbDownTheGear = DetailedStep:new(self, "Climb down the climbing gear to the safe room.", wp(2979, 6200, 1)):addDialogStep("Yes")

  self.eastDoorFromTheSafeTemporal = DetailedStep:new(self, "Open the EAST door.", wp(2959, 6194, 0))
  self.searchTheReceptionDesk =
    LocStep:new(self, "Search the reception desk for Nabor's notes on insanity and the chains key.", RECEPTION_DESK, wp(2978, 6191, 0))
  self.northDoorFromTheReception = DetailedStep:new(self, "Open the NORTH door.", wp(2977, 6195, 0))
  self.eastDoorFromTheAncientStairs = DetailedStep:new(self, "Open the EAST door.", wp(2948, 6179, 0))
  self.openTheChainsDoor = DetailedStep:new(self, "Open the EAST door with the chains key.", wp(2970, 6171, 0), self.chainsKey)
  self.searchTheButler = LocStep:new(self, "Search the butler for the cleaver key.", BUTLER, wp(2947, 6205, 2))
  self.eastDoorFromTheButler = DetailedStep:new(self, "Open the EAST door.", wp(2949, 6204, 2))
  self.openTheCleaverDoor = DetailedStep
    :new(self, "Open the NORTH wall's EAST door with the cleaver key.", wp(2961, 6195, 2), self.cleaverKey)
    :setOverlayText("Turn your run off before you go through.")

  self.optionalTemporalChestOpen2 =
    LocStep:new(self, "Optional: open and search the temporal chest by the staircase.", TEMPORAL_CHEST, wp(2949, 6227, 0), self.allSkills20)

  self.optionalSafeRoom3 = DetailedStep:new(self, "Optional: open the NORTH wall's WEST door to a safe room with food.", wp(2958, 6195, 2))
    :addDialogStep("Yes")

  self.optionalTemporalChest2 =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2981, 6169, 2), self.allSkills30)
  self.optionalSafeRoom = DetailedStep:new(self, "Optional safe room:")
  self.optionalTemporalChestOpen3 =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2958, 6183, 1), self.allSkills50)

  self.optionalTemporalChestOpen4 =
    LocStep:new(self, "Optional: open and search the temporal chest to the south.", TEMPORAL_CHEST, wp(2952, 6188, 0), self.allSkills60)
  self.optionalFoodSearchNorth = DetailedStep:new(self, "Optional food: Search NORTH chest for mystery meat.")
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
  self.optionalSafeRoom2 = DetailedStep:new(self, "Optional safe room:")
  self.warningTheMonsterChases = DetailedStep:new(self, "Warning: The monster chases you after this room.")
  self.warningTheMonsterChases2 = DetailedStep:new(self, "Warning: The monster chases you after this room.")
  self.combineTheFragmentsAnd = DetailedStep:new(
    self,
    "Use the three scroll fragments on Nabor's notes on insanity to make a Break Curse scroll.",
    nil,
    self.naborNotes
  )
  self.optionalTemporalChest3 =
    LocStep:new(self, "Optional: open and search the temporal chest.", TEMPORAL_CHEST, wp(2988, 6218, 1), self.allSkills90)
  self.openEastDoor25 = DetailedStep:new(self, "Open the EAST door.", wp(2980, 6169, 0))
  self.openEastDoor26 = DetailedStep:new(self, "Open the EAST door.", wp(3001, 6179, 0))
  self.headToTheSouth = LocStep:new(self, "Take the dagger key off the floor of the SOUTH-WEST cell.", DAGGER_KEY_FLOOR, wp(2992, 6147, 0))
  self.openWestDoor18 = DetailedStep:new(self, "Open the WEST door.", wp(2987, 6155, 0))
  self.openWestDoor19 = DetailedStep:new(self, "Open the WEST door.", wp(2990, 6179, 0))
  self.openWestDoor20 = DetailedStep:new(self, "Open the WEST door.", wp(2978, 6180, 0))
  self.openWestDoor21 = DetailedStep:new(self, "Open the WEST door.", wp(2955, 6171, 0))
  self.openSouthDoor9 = DetailedStep:new(self, "Open the SOUTH door.", wp(2947, 6172, 0))
  self.openWestDoorTo2 = DetailedStep:new(self, "Open the WEST door to a safe room.", wp(2971, 6192, 0))
  self.westDoorToTheSafeRoom = DetailedStep:new(self, "Open the WEST door to the safe room.", wp(2959, 6194, 0))
  self.climbTheRope = LocStep:new(self, "Climb the rope.", CAVE_ROPE, wp(2946, 6194, 0))
  self.ascendTheStairs3 = LocStep:new(self, "Ascend the stairs.", STAIRS_UP, wp(2970, 6199, 1))
  self.ascendTheStairs5 = LocStep:new(self, "Ascend the stairs.", STAIRS_UP, wp(2945, 6193, 1))
  self.ascendTheStairs4 = LocStep:new(self, "Ascend the stairs.", STAIRS_UP, wp(2953, 6177, 1))
  self.ascendTheStairsTo2 = LocStep:new(self, "Ascend the stairs to the ancient door.", STAIRS_UP, wp(2948, 6187, 1))
  self.openWestDoor22 = DetailedStep:new(self, "Open the WEST door.", wp(3004, 6199, 1))
  self.ascendTheStairs6 = LocStep:new(self, "Ascend the stairs.", STAIRS_UP, wp(2993, 6202, 1))
  self.ascendTheStairs7 = LocStep:new(self, "Ascend the stairs.", STAIRS_UP, wp(2958, 6189, 2))
    :setOverlayText("It comes after you from here on. Do not stop between rooms.")
  self.eastDoorFromTheSafeRoom = DetailedStep:new(self, "Open the EAST door.", wp(2981, 6267, 0))
  self.openNorthDoor16 = DetailedStep:new(self, "Open the NORTH door.", wp(3004, 6267, 0))
  self.openSouthWallS9 = DetailedStep:new(self, "Open the SOUTH wall's WEST door.", wp(2963, 6242, 0))
  self.openSouthDoor10 = DetailedStep:new(self, "Open the SOUTH door.", wp(2963, 6213, 0))
  self.openSouthDoorTo3 = DetailedStep:new(self, "Open the SOUTH door to a safe room.", wp(2947, 6219, 0))
  self.openEastDoorTo2 = DetailedStep:new(self, "Open the EAST door to the purple area.", wp(2950, 6235, 0))
    :setOverlayText("The next room takes health until you are through it. Run, and do not stop.")
  self.useTheStairsIn2 = LocStep:new(self, "Use the stairs in the CENTRE of the grand hall.", MAIN_STAIRS, wp(2954, 6259, 0))
    :setOverlayText("Still losing health. Run up the stairs without stopping.")
  self.moveTheServantNext = LocStep:new(self, "Move the servant away from the EAST door.", MAINHALL_SERVANT, wp(2964, 6264, 1))
    :setOverlayText("It comes after you from here on. Do not stop between rooms.")
  self.openEastDoor27 = DetailedStep:new(self, "Open the EAST door.", wp(2964, 6264, 1))
  self.openSouthWallS10 = DetailedStep:new(self, "Open the SOUTH wall's WEST door with the dagger key.", wp(2987, 6227, 1), self.daggerKey)
  self.searchIngramSRantings =
    LocStep:new(self, "Search Ingram's rantings for the last scroll fragment.", INGRAMS_RANTINGS, wp(2980, 6221, 1))
  self.openNorthDoorAnd = DetailedStep
    :new(self, "Open the NORTH door and run east away from the monster.", wp(2979, 6222, 1), self.breakCurseScroll)
    :addTileMarkers(wp(2978, 6238, 1))
    :setOverlayText("Ready the scroll. Through here you run east to the marked tile and use it the moment it spawns.")
  self.useTheScrollOn = DetailedStep:new(
    self,
    "Stand a tile left of the tear in the rug and USE the scroll ON the monster. It can be used while it spawns.",
    wp(2989, 6228, 1),
    self.breakCurseScroll
  )
  self.talkToTheMonster = NpcStep:new(self, "Talk to the monster and choose an ending for Ormod.", SENECIANUS):addDialogStep("Any")
  self.useTheStairsIn3 = LocStep:new(self, "Use the stairs in the CENTRE of the grand hall.", MAIN_STAIRS, wp(2954, 6259, 0))
  self.talkToLenianAnd = NpcStep:new(
    self,
    'Talk to "Lenian" and finish the dialogue. At this point you get a notification saying what challenges you have completed.',
    FREED_LENIAN
  )
  self.exitTheHouseThrough = LocStep:new(self, "Exit the house through the SOUTH door.", MAIN_HALL_DOOR, wp(2955, 6250, 0))
    :addDialogStep("Yes")
  self.talkToMariaTo = NpcStep:new(self, "Talk to Maria to claim your reward.", MARIA)
  self.openWestDoorYou = DetailedStep:new(self, "Open the WEST door. This purple area will not hurt you.", wp(2986, 6228, 1))
  self.congratulationsQuestComplete = DetailedStep:new(self, "Congratulations, quest complete!")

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
  self.findTheWayBack = BacktrackStep:new(self, "Head back toward the grandfather clock.", wayBack)
  self.findTheRavenDoor = BacktrackStep:new(self, "Head back toward the main entrance and the raven door.", wayBack)

  self.reachTheRavenKey = ConditionalStep:new(self, self.crossToTheKeyRoom)
  self.reachTheRavenKey:addStep(self.inTheRavenKeyRoom, self.takeTheRavenKey)
  self.reachTheRavenKey:addStep(self.inTheSouthHorHall, self.westDoorToKeyRoom)
  self.reachTheRavenKey:addStep(self.inTheSafeRoom, self.northDoorFromSafeRoom)
  self.reachTheRavenKey:addStep(self.inTheMainEntrance, self.enterTheSafeRoom)

  -- ---------------------------------- branches, most advanced first
  self.insideTheMansion = ConditionalStep:new(self, self.reachTheRavenKey)
  self.solveTheStreamPuzzle = ConditionalStep:new(self, self.pushStreamStatueA)
  self.solveTheStreamPuzzle:addStep(Logic.AND(self.pushedStreamA, self.pushedStreamB, self.pushedStreamC), self.standOnTheMiddlePlate)
  self.solveTheStreamPuzzle:addStep(Logic.AND(self.pushedStreamA, self.pushedStreamB), self.pushStreamStatueC)
  self.solveTheStreamPuzzle:addStep(self.pushedStreamA, self.pushStreamStatueB)

  self.pushTheStatues = ConditionalStep:new(self, self.pushStatue1)
  self.pushTheStatues:addStep(self.pushedStatue7, self.takeTheFourthEye)
  self.pushTheStatues:addStep(self.pushedStatue6, self.pushStatue7)
  self.pushTheStatues:addStep(self.pushedStatue5, self.pushStatue6)
  self.pushTheStatues:addStep(self.pushedStatue4, self.pushStatue5)
  self.pushTheStatues:addStep(self.pushedStatue3, self.pushStatue4)
  self.pushTheStatues:addStep(self.pushedStatue2, self.pushStatue3)
  self.pushTheStatues:addStep(self.pushedStatue1, self.pushStatue2)

  self.insideTheMansion:addStep(
    Logic.AND(self.nooseKeyUsed, self.inTheWesternVertHall, self.beforeTheAsylum),
    self.eastWallNorthDoorInTheHall
  )
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.inTheLongHall, self.beforeTheAsylum), self.followTheCorridorAndPeek)

  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.inTheNooseRoom, self.beforeTheAsylum), self.climbIntoTheCupboard)
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.inTheStairsToBasement2, self.beforeTheAsylum), self.descendToTheBasement)
  self.insideTheMansion:addStep(
    Logic.AND(self.nooseKeyUsed, self.inTheStairsToBasement1, self.beforeTheAsylum),
    self.eastDoorToTheBasementStairs
  )
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.ancientDoorOpen, self.beforeTheAsylum), self.descendBehindTheAncientDoor)
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.inThePressurePlateRoom, self.beforeTheAsylum), self.solveTheStreamPuzzle)

  self.insideTheMansion:addStep(Logic.AND(self.endingChosen, self.inTheMainEntrance, self.lenianIsHere), self.talkToLenianAnd)
  self.insideTheMansion:addStep(Logic.AND(self.endingChosen, self.inTheMainEntrance), self.exitTheHouseThrough)
  self.insideTheMansion:addStep(
    Logic.AND(self.endingChosen, Logic.OR(self.inTheScytheKeyHall, self.atTheEndingWestDoor)),
    self.openWestDoorYou
  )
  self.insideTheMansion:addStep(self.endingChosen, self.useTheStairsIn3)
  self.insideTheMansion:addStep(Logic.AND(self.curseScrollUsed, Logic.NOT(self.endingChosen)), self.talkToTheMonster)
  self.insideTheMansion:addStep(
    Logic.AND(self.curseScrollMade, Logic.NOT(self.curseScrollUsed), Logic.NOT(self.atTheRantings)),
    self.useTheScrollOn
  )
  self.insideTheMansion:addStep(Logic.AND(self.curseScrollMade, Logic.NOT(self.curseScrollUsed)), self.openNorthDoorAnd)
  self.insideTheMansion:addStep(Logic.AND(self.allThreeFragments, Logic.NOT(self.curseScrollMade)), self.combineTheFragmentsAnd)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTemporalRoom3, Logic.NOT(self.familyChestOpened), self.allSkills90, self.notFirstRun),
    self.optionalTemporalChest3
  )
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyUsed, Logic.NOT(self.fragment3Taken)), self.searchIngramSRantings)
  self.insideTheMansion:addStep(Logic.AND(self.holdingTheDaggerKey, self.inTheScytheKeyHall), self.openSouthWallS10)

  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheUpperMainEntrance, self.servantMoved), self.openEastDoor27)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheUpperMainEntrance), self.moveTheServantNext)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheMainEntrance), self.useTheStairsIn2)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheIngramDeskRoom), self.openEastDoorTo2)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheSouthHorHall), self.openSouthDoorTo3)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheSkullKeyHall), self.openSouthDoor10)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheCentralHorHall2), self.openSouthWallS9)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheBasementStairsHall), self.openNorthDoor16)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheSafeRoom), self.eastDoorFromTheSafeRoom)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheBasementLanding), self.ascendTheStairs7)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheStairsToBasement1), self.ascendTheStairs6)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheStairsToBasement2), self.openWestDoor22)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheAncientDescentStairsRoom), self.ascendTheStairsTo2)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheAncientTemporalRoom), self.ascendTheStairs4)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheCreepyHole), self.ascendTheStairs3)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.atTheRopeLanding), self.ascendTheStairs5)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheSafeTemporalRoom), self.climbTheRope)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheReceptionRoom), self.openWestDoorTo2)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheAsylumEntranceHall), self.westDoorToTheSafeRoom)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheBasementWestHall), self.openSouthDoor9)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheBasementTemporalRoom), self.openWestDoor21)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheBasementEastHall), self.openWestDoor19)
  self.insideTheMansion:addStep(Logic.AND(self.daggerKeyTaken, self.inTheChainsKeyHall), self.openWestDoor20)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheCellBlock, self.daggerKeyTaken, Logic.NOT(self.cellChestOpened), self.allSkills80, self.notFirstRun),
    self.optionalTemporalChestOpen6
  )
  self.insideTheMansion:addStep(self.holdingTheDaggerKey, self.openWestDoor18)
  self.insideTheMansion:addStep(Logic.AND(self.chainsKeyUsed, self.beforeTheCells, self.inTheBasementEastHall), self.openEastDoor26)
  self.insideTheMansion:addStep(Logic.AND(self.chainsKeyUsed, self.beforeTheCells, self.inTheChainsKeyHall), self.openEastDoor25)
  self.insideTheMansion:addStep(Logic.AND(self.chainsKeyUsed, self.beforeTheCells), self.headToTheSouth)

  self.insideTheMansion:addStep(
    Logic.AND(self.chainsKeyTaken, Logic.NOT(self.chainsKeyUsed), self.inTheBasementTemporalRoom),
    self.openTheChainsDoor
  )
  self.insideTheMansion:addStep(Logic.AND(self.chainsKeyTaken, self.inTheBasementWestHall), self.eastDoorFromTheAncientStairs)
  self.insideTheMansion:addStep(Logic.AND(self.chainsKeyTaken, self.inTheReceptionRoom), self.northDoorFromTheReception)
  self.insideTheMansion:addStep(Logic.AND(self.inTheAsylumEntranceHall, self.beforeTheAsylum), self.searchTheReceptionDesk)
  self.insideTheMansion:addStep(self.inTheReceptionRoom, self.searchTheReceptionDesk)
  self.insideTheMansion:addStep(Logic.AND(self.inTheSafeTemporalRoom, self.beforeTheAsylum), self.eastDoorFromTheSafeTemporal)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheSafeTemporalRoom, Logic.NOT(self.safeRoomChestOpened), self.notFirstRun),
    self.optionalTemporalChestOpen4
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheBasementTemporalRoom, Logic.NOT(self.basementChestOpened), self.notFirstRun),
    self.optionalTemporalChestOpen5
  )

  self.insideTheMansion:addStep(
    Logic.AND(self.nooseKeyUsed, self.inTheAncientDescentStairsRoom, self.beforeTheAsylum),
    self.descendTheAncientStairs
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.nooseKeyUsed, self.inTheAncientTemporalRoom, self.beforeTheAsylum),
    self.descendFromTheAncientTemporal
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheAncientTemporalRoom, Logic.NOT(self.ancientChestOpened), self.notFirstRun),
    self.optionalTemporalChestOpen3
  )
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.inTheCreepyHole, self.beforeTheAsylum), self.climbDownTheGear)

  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyUsed, self.beforeTheAsylum), self.descendTheCorridorStairs)
  self.insideTheMansion:addStep(self.nooseKeyUsed, self.findTheAncientDoor)

  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyTaken, self.inTheCentralHorHall), self.openTheNooseDoor)
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyTaken, self.inTheVertUpperHall), self.eastDoorTowardTheNooseDoor)
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyTaken, self.inTheUpperMainEntrance), self.unboltTheNorthDoorAgain)
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyTaken, self.inTheEastUpperHall), self.eastDoorToThePurpleHall)
  self.insideTheMansion:addStep(Logic.AND(self.nooseKeyTaken, self.inTheDollKeyRoom1), self.eastDoorFromLenian)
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
  self.insideTheMansion:addStep(Logic.AND(self.snakeKeyTaken, self.inTheSnakeKeyRoom), self.climbTheSnakeLadder)

  self.insideTheMansion:addStep(self.atTheKeyHooks, self.takeTheSnakeKey)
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
  self.insideTheMansion:addStep(self.atTheFrozenServant, self.investigateTheFrozenServant)

  self.insideTheMansion:addStep(self.concoction, self.dissolveTheSouthDoor)
  self.insideTheMansion:addStep(Logic.AND(self.pipette, self.humanAshes, self.inTheCauldronRoom), self.useTheAshesOnTheCauldron)
  self.insideTheMansion:addStep(Logic.AND(self.pigBile, self.humanAshes, self.inTheCauldronRoom), self.useTheBileOnTheCauldron)
  self.insideTheMansion:addStep(
    Logic.AND(self.pipette, self.inTheCauldronRoom, self.bileUsed, self.ashesUsed),
    self.fillThePipetteFromTheCauldron
  )
  self.insideTheMansion:addStep(self.humanAshes, self.westDoorFromTheFurnace)
  self.insideTheMansion:addStep(Logic.AND(self.pigBile, self.inTheFurnaceRoom), self.searchTheFurnace)
  self.insideTheMansion:addStep(Logic.AND(self.pigBile, self.inTheCauldronRoom), self.eastDoorToTheFurnace)
  self.insideTheMansion:addStep(self.pigBile, self.southDoorFromThePig)
  self.insideTheMansion:addStep(Logic.AND(self.pipette, self.inThePigRoom), self.usePipetteOnThePig)
  self.insideTheMansion:addStep(self.pipette, self.doorsTowardThePig)
  self.insideTheMansion:addStep(Logic.AND(self.cleaverKeyUsed, self.inTheDrawerRoom), self.searchTheDrawers)
  self.insideTheMansion:addStep(Logic.AND(self.cleaverKeyUsed, self.inTheCauldronRoom), self.northWallMiddleDoor)

  self.insideTheMansion:addStep(
    Logic.AND(self.cleaverKeyUsed, Logic.NOT(self.inTheCleaverRoom), Logic.NOT(self.inTheFrozenServantRoom)),
    self.westDoorToTheServant
  )

  self.insideTheMansion:addStep(Logic.AND(self.inTheCleaverRoom, self.runIsOn), self.turnRunOff)
  self.insideTheMansion:addStep(self.cleaverKeyUsed, self.walkTheBrokenGlass)
  self.insideTheMansion:addStep(Logic.AND(self.cleaverKeyTaken, self.atTheButler), self.eastDoorFromTheButler)
  self.insideTheMansion:addStep(self.cleaverKeyTaken, self.openTheCleaverDoor)

  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.atTheButler), self.searchTheButler)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inTheBasementLanding), self.westWallNorthDoorToTheButler)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inTheBasementStairsHall), self.descendToTheCellar)

  self.insideTheMansion:addStep(
    Logic.AND(self.skullKeyUsed, self.inTheCentralHorHall2, self.horrorGemTaken),
    self.southWallEastDoorToTheStairs
  )
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inThePianoRoom, self.horrorGemTaken), self.eastDoorFromTheSkeleton)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inThePianoRoom, self.pianoKeyUsed), self.southHiddenDoorToPurple)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inTheSkeletonRoom, self.horrorGemTaken), self.northHiddenDoor)
  self.insideTheMansion:addStep(
    Logic.AND(self.skullKeyUsed, self.atTheSkeleton, Logic.NOT(self.horrorGemTaken)),
    self.searchTheScorchedSkeleton
  )
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.atThePiano), self.playTheGrandPiano)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inTheCentralHorHall2, self.twoFragments), self.westDoorTowardThePiano)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inTheSkullKeyHall, self.twoFragments), self.northDoorTowardThePiano)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inTheOrmodNoteRoom, self.twoFragments), self.westDoorFromTheScribblings)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.atTheScribblings), self.searchOrmodsScribblings)
  self.insideTheMansion:addStep(Logic.AND(self.skullKeyUsed, self.inTheSkullKeyHall), self.eastWallSouthDoor)
  self.insideTheMansion:addStep(self.skullKeyUsed, self.findTheCellarStairs)

  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheSouthHorHall), self.openTheSkullDoor)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheSafeRoom), self.northDoorToTheSkullDoor)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheMainEntrance), self.westWallSouthDoorToSafety)

  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheCentralHorHall2), self.westDoorToPurple)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheEastHorHall), self.westDoorFromTheEastHall)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheBlownGlassHall), self.throughTheShatteringGlass)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheCentralVertHall), self.descendToTheGroundFloor)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheTemporalHall), self.southWallEastDoorToPurple)

  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheMansionGround), self.findTheSkullDoor)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheCentralHorHall), self.westDoorToTheStairs)
  self.insideTheMansion:addStep(Logic.AND(self.peekedTheKeyhole, self.inTheEastVertHall), self.westWallNorthDoor)

  self.insideTheMansion:addStep(Logic.AND(self.skullKeyTaken, self.inSafeRoom2), self.shrineRoomNorthDoor)

  self.insideTheMansion:addStep(self.peekedTheKeyhole, self.unboltTheNorthDoor)
  self.insideTheMansion:addStep(self.screamHeard, self.peekAfterTheScream)

  self.insideTheMansion:addStep(self.skullKeyTaken, self.shrineRoomNorthDoor)
  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyUsed, self.atTheShrine), self.investigateTheShrine)

  self.insideTheMansion:addStep(self.scytheKeyUsed, self.enterTheShrineRoom)

  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyTaken, self.inTheScytheKeyRoom), self.scytheExitWest)
  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyTaken, self.inEyeStatueRoom3), self.scytheExitNorth)
  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyTaken, self.inEyeStatueRoom2), self.scytheExitEast)
  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyTaken, self.inEyeStatueRoom1), self.scytheExitNorth2)
  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyTaken, self.inTheNorthUpperHorHall), self.scytheExitWest2)
  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyTaken, self.inTheNorthUpperVertHall), self.scytheExitSouth)
  self.insideTheMansion:addStep(Logic.AND(self.scytheKeyTaken, self.inTheEastUpperHall), self.scytheExitEast2)
  self.insideTheMansion:addStep(self.scytheKeyTaken, self.openTheScytheDoor)
  self.insideTheMansion:addStep(Logic.AND(self.inTheScytheKeyRoom, Logic.NOT(self.scytheKeyTaken)), self.takeTheScytheKeyStep)
  self.insideTheMansion:addStep(self.eyeStatue3Done, self.eastDoorToScytheKey)
  self.insideTheMansion:addStep(self.inEyeStatueRoom3, self.eyeStatueThree)
  self.insideTheMansion:addStep(self.eyeStatue2Done, self.southDoorToStatueThree)
  self.insideTheMansion:addStep(self.inEyeStatueRoom2, self.eyeStatueTwo)
  self.insideTheMansion:addStep(self.eyeStatue1Done, self.westDoorToStatueTwo)
  self.insideTheMansion:addStep(Logic.AND(self.statueKeyUsed, self.eyeGemOnTheFloor), self.takeTheStatueEyeGem)
  self.insideTheMansion:addStep(self.statueKeyUsed, self.eyeStatueOne)
  self.insideTheMansion:addStep(Logic.AND(self.statueKeyTaken, self.inTheCurtainRoom), self.statueDoorEast)
  self.insideTheMansion:addStep(Logic.AND(self.statueKeyTaken, self.inTheDeadServantBedroom), self.statueDoorNorth)
  self.insideTheMansion:addStep(Logic.AND(self.statueKeyTaken, self.inTheEastUpperHall), self.statueDoorNorth2)
  self.insideTheMansion:addStep(Logic.AND(self.statueKeyTaken, self.inTheNorthUpperVertHall), self.statueDoorEast2)
  self.insideTheMansion:addStep(self.statueKeyTaken, self.openTheStatueDoor)
  self.insideTheMansion:addStep(Logic.AND(self.curtainDrawn, Logic.NOT(self.statueKeyTaken)), self.talkToTheFacelessServant)
  self.insideTheMansion:addStep(Logic.AND(self.bedroomGemTaken, Logic.NOT(self.curtainDrawn)), self.drawTheCurtain)
  self.insideTheMansion:addStep(Logic.AND(self.inTheDeadServantBedroom, Logic.NOT(self.bedroomGemTaken)), self.searchTheDeadServantLoc)
  self.insideTheMansion:addStep(self.spiderKeyUsed, self.reachTheStatueKey)
  self.insideTheMansion:addStep(Logic.AND(self.spiderKeyTaken, self.inTheUpperMainEntrance), self.openTheSpiderDoor)
  self.insideTheMansion:addStep(Logic.AND(self.spiderKeyTaken, self.inTheVertUpperHall), self.unboltTheLobbyDoor)
  self.insideTheMansion:addStep(
    Logic.AND(self.spiderKeyTaken, Logic.NOT(self.spiderKeyUsed), self.atTheStorageEastDoor),
    self.storageEastDoor
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.spiderKeyTaken, Logic.NOT(self.spiderKeyUsed), self.inTheEastVertHall),
    self.westWallNorthDoorToSpider
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.spiderKeyTaken, Logic.NOT(self.spiderKeyUsed), self.inTheCentralHorHall),
    self.westDoorToSpiderKey
  )
  self.insideTheMansion:addStep(self.spiderKeyTaken, self.reachTheSpiderDoor)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheTemporalHall, self.statueRoomGemTaken, Logic.NOT(self.spiderKeyTaken)),
    self.ascendTheHallStairs
  )
  self.insideTheMansion:addStep(Logic.AND(self.statueRoomGemTaken, self.inTheStatueRoom), self.leaveTheStatueRoom)
  self.insideTheMansion:addStep(Logic.AND(self.statueRoomGemTaken, self.inTheVertUpperHall), self.ingramEastDoor)
  self.insideTheMansion:addStep(Logic.AND(self.inTheScrollFragRoom, Logic.NOT(self.fragment1Taken)), self.searchTheResearchNotes)
  self.insideTheMansion:addStep(self.statueRoomGemTaken, self.reachIngramsNotes)
  self.insideTheMansion:addStep(Logic.AND(self.inTheStatueRoom, Logic.NOT(self.statueRoomGemTaken)), self.pushTheStatues)
  self.insideTheMansion:addStep(
    Logic.AND(self.eyeGemTaken, self.libraryGem1Taken, self.libraryGem2Taken, self.inTheLibrary),
    self.statueRoomWestDoor
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.eyeGemTaken, self.libraryGem1Taken, self.libraryGem2Taken, self.inTheIngramDeskRoom),
    self.statueRoomNorthDoor
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.eyeGemTaken, self.libraryGem1Taken, self.libraryGem2Taken, self.inTheTemporalHall),
    self.statueRoomSouthDoor
  )
  self.insideTheMansion:addStep(Logic.AND(self.eyeGemTaken, self.libraryGem1Taken, self.libraryGem2Taken), self.reachTheStatueRoom)
  self.insideTheMansion:addStep(Logic.AND(self.inTheLibrary, Logic.NOT(self.libraryGem2Taken)), self.sortTheBooks)
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheLibrary, Logic.NOT(self.libraryChestOpened), self.notFirstRun),
    self.searchTheLibraryChest
  )
  self.insideTheMansion:addStep(
    Logic.AND(self.inTheTemporalHall, Logic.NOT(self.stairsChestOpened), self.notFirstRun),
    self.optionalTemporalChestOpen2
  )
  self.insideTheMansion:addStep(Logic.AND(self.ravenKeyUsed, self.inTheIngramDeskRoom), self.libraryNorthDoor)
  self.insideTheMansion:addStep(self.ravenKeyUsed, self.reachTheLibrary)
  self.insideTheMansion:addStep(Logic.AND(self.eyeGemTaken, self.inTheMainEntrance), self.openTheRavenDoor)
  self.insideTheMansion:addStep(self.eyeGemTaken, self.findTheRavenDoor)
  self.insideTheMansion:addStep(Logic.AND(self.clockHandsTaken, self.inTheSafeRoom), self.useTheClockHands)
  self.insideTheMansion:addStep(Logic.AND(self.clockHandsTaken, self.inTheRavenKeyRoom), self.eastDoorFromKeyRoom)
  self.insideTheMansion:addStep(Logic.AND(self.clockHandsTaken, self.inTheSouthHorHall), self.southDoorFromHall)
  self.insideTheMansion:addStep(self.clockHandsTaken, self.findTheWayBack)
  self.startTheQuest = ConditionalStep:new(self, self.enterTheMansion)
  self.startTheQuest:addStep(self.inTheMansion, self.insideTheMansion)
  self.startTheQuest:addStep(self.endingChosen, self.talkToMariaTo)

  self.leaveTheHouse = ConditionalStep:new(self, self.exitTheHouseThrough)
  self.leaveTheHouse:addStep(Logic.NOT(self.inTheMansion), self.talkToMariaTo)

  self.getTheLibraryGems = ConditionalStep:new(self, self.reachTheLibrary)
  self.getTheLibraryGems:addStep(self.inTheLibrary, self.sortTheBooks)
end

function BrokenHome:loadSteps()
  local steps = {}
  steps[0] = self.speakToMaria
  steps[5] = self.startTheQuest
  steps[45] = self.leaveTheHouse
  steps[50] = self.congratulationsQuestComplete
  return steps
end

function BrokenHome:getRequiredItems() return {} end
function BrokenHome:getRecommendedItems() return {} end

function BrokenHome:getSkillRequirements() return {} end
function BrokenHome:getGeneralRequirements() return {} end

function BrokenHome:getSections()
  local s = self
  return {
    Section:new("Starting the quest", { s.speakToMaria, s.enterTheMansion }),
    Section:new("Raven key", {
      s.enterTheSafeRoom,
      s.crossToTheKeyRoom,
      s.northDoorFromSafeRoom,
      s.westDoorToKeyRoom,
      s.takeTheRavenKey,
      s.backToTheClock,
      s.findTheWayBack,
      s.findTheRavenDoor,
      s.eastDoorFromKeyRoom,
      s.southDoorFromHall,
      s.useTheClockHands,
      s.openTheRavenDoor,
      s.reachTheLibrary,
      s.libraryNorthDoor,
      s.sortTheBooks,
      s.searchTheLibraryChest,
      s.statueRoomWestDoor,
      s.statueRoomNorthDoor,
      s.statueRoomSouthDoor,
      s.reachTheStatueRoom,
      s.pushStatue1,
      s.pushStatue2,
      s.pushStatue3,
      s.pushStatue4,
      s.pushStatue5,
      s.pushStatue6,
      s.pushStatue7,
      s.takeTheFourthEye,
    }),
    Section:new("Spider key", {
      s.leaveTheStatueRoom,
      s.ascendTheHallStairs,
      s.ingramEastDoor,
      s.reachIngramsNotes,
      s.searchTheResearchNotes,
      s.reachTheSpiderDoor,
      s.storageEastDoor,
      s.westWallNorthDoorToSpider,
      s.westDoorToSpiderKey,
      s.unboltTheLobbyDoor,
      s.openTheSpiderDoor,
    }),
    Section:new("Statue key", {
      s.reachTheStatueKey,
      s.searchTheDeadServantLoc,
      s.drawTheCurtain,
      s.talkToTheFacelessServant,
      s.statueDoorEast,
      s.statueDoorNorth,
      s.statueDoorNorth2,
      s.statueDoorEast2,
      s.openTheStatueDoor,
    }),
    Section:new("Scythe key", {
      s.takeTheStatueEyeGem,
      s.eyeStatueOne,
      s.westDoorToStatueTwo,
      s.eyeStatueTwo,
      s.southDoorToStatueThree,
      s.eyeStatueThree,
      s.eastDoorToScytheKey,
      s.takeTheScytheKeyStep,
      s.scytheExitWest,
      s.scytheExitNorth,
      s.scytheExitEast,
      s.scytheExitNorth2,
      s.scytheExitWest2,
      s.scytheExitSouth,
      s.scytheExitEast2,
      s.openTheScytheDoor,
      s.enterTheShrineRoom,
    }),
    Section:new("Skull key", {
      s.investigateTheShrine,
      s.shrineRoomNorthDoor,
      s.peekAfterTheScream,
      s.unboltTheNorthDoor,
      s.westWallNorthDoor,
      s.westDoorToTheStairs,
      s.findTheSkullDoor,
      s.descendToTheGroundFloor,
      s.optionalTemporalChestOpen2,
      s.southWallEastDoorToPurple,
      s.throughTheShatteringGlass,
      s.westDoorFromTheEastHall,
      s.westDoorToPurple,
      s.westWallSouthDoorToSafety,
      s.northDoorToTheSkullDoor,
      s.openTheSkullDoor,
      s.findTheCellarStairs,
      s.eastWallSouthDoor,
      s.searchOrmodsScribblings,
      s.westDoorFromTheScribblings,
      s.northDoorTowardThePiano,
      s.westDoorTowardThePiano,
      s.playTheGrandPiano,
      s.southHiddenDoorToPurple,
      s.searchTheScorchedSkeleton,
      s.northHiddenDoor,
      s.eastDoorFromTheSkeleton,
      s.southWallEastDoorToTheStairs,
      s.descendToTheCellar,
    }),
    Section:new("Cleaver key", {
      s.westWallNorthDoorToTheButler,
      s.searchTheButler,
      s.eastDoorFromTheButler,
      s.optionalSafeRoom3,
      s.openTheCleaverDoor,
      s.turnRunOff,
      s.walkTheBrokenGlass,
      s.northWallMiddleDoor,
      s.searchTheDrawers,
      s.doorsTowardThePig,
      s.usePipetteOnThePig,
      s.southDoorFromThePig,
      s.eastDoorToTheFurnace,
      s.searchTheFurnace,
      s.westDoorFromTheFurnace,
      s.useTheBileOnTheCauldron,
      s.useTheAshesOnTheCauldron,
      s.fillThePipetteFromTheCauldron,
      s.dissolveTheSouthDoor,
    }),
    Section:new("Doll key", {
      s.westDoorToTheServant,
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
      s.eastDoorFromLenian,
      s.eastDoorToThePurpleHall,
      s.unboltTheNorthDoorAgain,
      s.eastDoorTowardTheNooseDoor,
      s.openTheNooseDoor,
      s.climbIntoTheCupboard,
      s.followTheCorridorAndPeek,
      s.eastWallNorthDoorInTheHall,
      s.descendTheCorridorStairs,
      s.findTheAncientDoor,
      s.optionalTemporalChest2,
      s.optionalSafeRoom,
      s.eastDoorToTheBasementStairs,
      s.descendToTheBasement,
      s.pushStreamStatueA,
      s.pushStreamStatueB,
      s.pushStreamStatueC,
      s.standOnTheMiddlePlate,
      s.descendBehindTheAncientDoor,
      s.optionalTemporalChestOpen3,
      s.descendFromTheAncientTemporal,
      s.descendTheAncientStairs,
      s.climbDownTheGear,
    }),
    Section:new("Dagger key", {
      s.optionalTemporalChestOpen4,
      s.optionalFoodSearchNorth,
      s.eastDoorFromTheSafeTemporal,
      s.searchTheReceptionDesk,
      s.northDoorFromTheReception,
      s.eastDoorFromTheAncientStairs,
      s.optionalTemporalChestOpen5,
      s.openTheChainsDoor,
      s.openEastDoor25,
      s.openEastDoor26,
      s.headToTheSouth,
      s.optionalTemporalChestOpen6,
      s.openWestDoor18,
      s.openWestDoor19,
      s.openWestDoor20,
      s.openWestDoor21,
      s.openSouthDoor9,
      s.openWestDoorTo2,
      s.westDoorToTheSafeRoom,
      s.climbTheRope,
      s.ascendTheStairs3,
      s.ascendTheStairs4,
      s.ascendTheStairsTo2,
      s.ascendTheStairs5,
      s.openWestDoor22,
      s.ascendTheStairs6,
      s.optionalSafeRoom2,
      s.ascendTheStairs7,
      s.warningTheMonsterChases,
      s.eastDoorFromTheSafeRoom,
      s.openNorthDoor16,
      s.openSouthWallS9,
      s.openSouthDoor10,
      s.openSouthDoorTo3,
      s.openEastDoorTo2,
      s.useTheStairsIn2,
      s.moveTheServantNext,
      s.warningTheMonsterChases2,
      s.openEastDoor27,
      s.openSouthWallS10,
      s.searchIngramSRantings,
      s.combineTheFragmentsAnd,
      s.optionalTemporalChest3,
      s.openNorthDoorAnd,
      s.useTheScrollOn,
      s.talkToTheMonster,
      s.openWestDoorYou,
      s.useTheStairsIn3,
      s.talkToLenianAnd,
      s.exitTheHouseThrough,
      s.talkToMariaTo,
      s.congratulationsQuestComplete,
    }),
  }
end

---@return string?

function BrokenHome:getWarning()
  if self.ghostBehindTheDoor:check() then return "Smoke under the door: right-click Peek through, then Enter Room." end

  if self.nooseKeyTaken:check() and not self.nooseKeyUsed:check() and self.inTheCentralHorHall:check() then
    return "BE QUICK. What is in here kills outright."
  end

  if self.monsterIsNear:check() and not self.curseScrollMade:check() then return "IT IS IN HERE WITH YOU. Do not stop moving." end

  local onThePurpleRun = self.daggerKeyTaken:check()
    and not self.curseScrollUsed:check()
    and (self.inTheIngramDeskRoom:check() or self.inTheMainEntrance:check())
  if not onThePurpleRun then return nil end

  if not self.runIsOn:check() then return "RUN IS OFF. These rooms take health until you are out of them." end

  return nil
end

---@return string[]?
---@return boolean

function BrokenHome:isReplaying()
  local yes = false
  pcall(function() yes = self._currentVarValue >= self._varQuestEndState and self.inTheMansion ~= nil and self.inTheMansion:check() end)
  return yes
end

function BrokenHome:activateTopStep()
  local real = self._currentVarValue
  if self:isReplaying() then self._currentVarValue = WALKTHROUGH_STEP end
  QuestHelper.activateTopStep(self)
  self._currentVarValue = real
end

---@return boolean
function BrokenHome:isComplete()
  if self:isReplaying() then return false end
  return QuestHelper.isComplete(self)
end

function BrokenHome:resetForReplay()
  for _, v in pairs(self) do
    if type(v) == "table" and v.latch == true and type(v.reset) == "function" then pcall(function() v:reset() end) end
  end
  if self.ghostBehindTheDoor ~= nil then pcall(function() self.ghostBehindTheDoor:reset() end) end

  pcall(function()
    local v = var.VarPlayer[self.masterQuestVar.varPlayer.configName]
    if v ~= nil and type(v.value) == "number" then self._currentVarValue = v.value end
    self:activateTopStep()
  end)
  log(formatStr("quest-dev: Broken Home reset for a new run, master var {}", tostring(self._currentVarValue)))
end

function BrokenHome:getExtraDialog()
  if self.currentlyPeeking:check() then return { "Go Back" } end
  return nil
end

function BrokenHome:getRewards()
  return {
    Reward.unlock("1 x Small XP lamp"),
    Reward.item("Asylum doctor's ring", 1),
  }
end
return BrokenHome
