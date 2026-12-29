--[[
QUEST RESET VARS
!setvar QUEST_ENDGAME_MAIN 0
!setvar QUEST_ENDGAME_MAIN_RESET 0
!setvar QUEST_ENDGAME_LABYRINTH_PLAYER 0
!setvar QUEST_ENDGAME_LABYRINTH_INTERACTIONS_ENCOUNTERED 0
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_1 0
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_2 0
!setvar QUEST_ENDGAME_BITABLE_VAR 0
!setvar QUEST_ENDGAME_PHASE1_PORTALS_HEALTH 0
!setvar QUEST_ENDGAME_SURFACE_CONVERSATION 0
!setvar QUEST_ENDGAME_ALREADY_COMPLETED 0
!setvar QUEST_ENDGAME_SLISKE_PET_UNLOCKED 0

QUEST REQUIREMENT VARS
!setvar SARADOMIN_CASTLE_VISIBLE 1
!setvar QUEST_ENDGAME_SURFACE_SARADOMIN_VISIBLE 1
!setvar QUEST_ENDGAME_SURFACE_ZAROS_VISIBLE 1
!setvar TPR_ZAROS_STATE 2
!setvar owen1_main 170
!setvar fluff5 6
!setvar ozan1_main 105
!setvar ozan2_main 120
!setvar ics_little_var 26
!setvar twocats_quest 70
!setvar arthur 7
!setvar grail 10
!setvar tsd_main 250
!setvar sliske1_main 100
!setvar ooak_main 190
!setvar hazeelcultquest 9
!setvar sliske1_main 100
!setvar quest_sliske2 120
!setvar grail 10
!setvar murderquest 2
!setvar junglepotion 12
!setvar zombiequeen 15
!setvar onesmallfavour 280
!setvar kr_quest 90
!setvar nom_quest 12
!setvar lumbcat_quest 60
!setvar hazeelcultquest 9
!setvar carni 100
!setvar ariane1_quest 170
!setvar ariane2_quest 120
!setvar eq9_main 200
!setvar gobdip_main 6
!setvar lost_tribe_quest 11
!setvar dttd_main 13
!setvar giantdwarf_quest 50
!setvar slice_quest 11
!setvar fishingcompo 5
!setvar lotg_quest 18
!setvar chosen_quest 110
!setvar sliske1_main 100
!setvar tmf_main 200
!setvar viking 10
!setvar misc_quest 100
!setvar imp 2
!setvar rd_main 2
!setvar abyssal_miniquest 4
!setvar wanted_main 11
!setvar vkq1_quest 90
!setvar vkq2_quest 63
!setvar vkq3_quest 40
!setvar quest_nomel 170
!setvar sliske1_main 100
!setvar quest_sister 140
!setvar viking 10
!setvar zanaris 6
!setvar lunar_quest_main 190
!setvar quest_dov 105
!setvar prieststart 5
!setvar makinghistory_prog 4
!setvar hist_prog 20
!setvar rd_main 2
!setvar pnr_quest 55
!setvar devious_main 80
!setvar itexamlevel 9
!setvar death_quest 65
!setvar troll_quest 50
!setvar deserttreasure 15
!setvar mah1_quest 250
!setvar ics_little_var 26
!setvar golem_a 10
!setvar ozan2_main 120
!setvar mom2_main 60
!setvar phoenixgang 7
!setvar squire 7
!setvar crestquest 11
!setvar surok_quest 150
!setvar zemo_main 250
!setvar ikov 80
!setvar mah3_main 240
!setvar mah4_main 90
!setvar elenaquest 29
!setvar biohazard 16
!setvar upass 10
!setvar regicide_quest 15
!setvar waterfall_quest 10
!setvar roving_elves_quest 6
!setvar sheepherderquest 3
!setvar chompybird 65
!setvar mourning_quest 8
!setvar mourning_quest_main 60
!setvar wtl_main_quest_var 46
!setvar regicide_quest 15
!setvar catcon_main 60
!setvar makinghistory_prog 4
!setvar me3_quest 400
!setvar tsd_main 250
!setvar sliske1_main 100
!setvar tpr_main 175
!setvar seren_main 120
!setvar quest_sliske2 120
!setvar fotg2_main 135
!skillsetlevel defence 72
!skillsetlevel strength 79
!skillsetlevel hitpoints 78
!skillsetlevel ranged 75
!skillsetlevel prayer 80
!skillsetlevel magic 81
!skillsetlevel cooking 35
!skillsetlevel woodcutting 80
!skillsetlevel fletching 70
!skillsetlevel fishing 36
!skillsetlevel firemaking 71
!skillsetlevel crafting 80
!skillsetlevel smithing 70
!skillsetlevel mining 75
!skillsetlevel herblore 80
!skillsetlevel agility 80
!skillsetlevel thieving 66
!skillsetlevel slayer 80
!skillsetlevel hunter 65
!skillsetlevel construction 75
!skillsetlevel summoning 75
!skillsetlevel dungeoneering 75
!skillsetlevel divination 80
!skillsetlevel attack 79

SKIP TO MAZE VARS (Use QUEST RESET VARS first)
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_ARMADYL 6
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_SARADOMIN 1
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_SEREN 3
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_ICTHLARIN 3
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_VORAGO 3
!setvar QUEST_ENDGAME_LABYRINTH_GOD_PROGRESS_ZAROS 1
!setvar QUEST_ENDGAME_ARMADYL_TOWER_MULTIVAR 1
!setvar QUEST_ENDGAME_CANON 1
!setvar QUEST_ENDGAME_INVITATION_ARMADYL 1
!setvar QUEST_ENDGAME_INVITATION_ICTHLARIN 1
!setvar QUEST_ENDGAME_INVITATION_SARADOMIN 1
!setvar QUEST_ENDGAME_INVITATION_SEREN 1
!setvar QUEST_ENDGAME_INVITATION_ZAMORAK 1
!setvar QUEST_ENDGAME_RELOMIA_APPEAR 1
!setvar QUEST_ENDGAME 40
!tele 0,52,44,19,63
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Lodestone = require("src/data/lodestones")
local MazeRouteStep = require("quests/sliskes-endgame/maze-route-step")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local PuzzleStep = require("quests/sliskes-endgame/puzzle-step")
local SpotlightPuzzle = require("quests/sliskes-endgame/spotlight-puzzle")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local FollowerRequirement = require("src/requirements/follower")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local MazeOneData = require("quests/sliskes-endgame/maze-one-data")
local MazeRequirements = require("quests/sliskes-endgame/maze-requirements")
local MazeTwoData = require("quests/sliskes-endgame/maze-two-data")
local NoTitleRequirement = require("quests/sliskes-endgame/no-title-requirement")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local C = CoordGrid.new
local wp = Coords.worldPoint
local Zone = Coords.Zone
local MazeSurfaceRequirement = MazeRequirements.MazeSurfaceRequirement
local mazeRoomRequirement = MazeRequirements.mazeRoomRequirement

-- Locs
local TOWER_OF_VOICES_LOC = wp(2216, 3364, 1)
local LADDER_UP_FALADOR_LOC = wp(2994, 3341, 0)
local STAIRCASE_UP_FALADOR_LOC = wp(2984, 3337, 1)
local ARMADYL_TOWER_STAIRS_LOC = wp(2987, 3272, 0)
local ARMADYL_TOWER_STAIRS_1F_LOC = wp(2984, 698, 2)
local DEATHOFFICE_LOC = wp(3101, 3311, 0)
local M1D08DOOR_LOC = wp(3783, 6639, 0)
local M1E09DOOR_LOC = wp(3832, 6623, 0)
local M1H06DOOR_LOC = wp(3823, 6599, 0)
local M1I02DOOR_LOC = wp(3832, 6608, 0)
local M1H01DOOR_LOC = wp(3832, 6639, 0)
local M1I08DOOR_LOC = wp(3832, 6624, 0)
local M1H08DOOR_LOC = wp(3823, 6632, 0)
local M1H10DOOR_LOC = wp(3800, 6623, 0)
local M1P16PORTAL_LOC = wp(3911, 6719, 0)
local M2F08DOOR_LOC = wp(3832, 6608, 0)
local M2E09DOOR_LOC = wp(3815, 6592, 0)
local M2C08DOOR_LOC = wp(3799, 6655, 0)
local M2C09DOOR_LOC = wp(3783, 6592, 0)
local M2E08DOOR_LOC = wp(3823, 6648, 0)
local M2H12DOOR_LOC = wp(3815, 6624, 0)
local M2J09DOOR_LOC = wp(3783, 6624, 0)
local M2L08DOOR_LOC = wp(3807, 6648, 0)
local STAIRSTORACE_LOC = wp(3943, 6707, 0)

local STONE_OF_JAS_LOC = wp(3807, 6686, 2)
local SLISKE_RIFT_LOC = wp(3799, 6695, 0)
local SLISKE_ROCK_LOC = wp(3807, 6696, 0)

local RACE_OBSTACLE_LOCS = {
  wp(3899, 6691, 2),
  wp(3891, 6691, 2),
  wp(3883, 6690, 2),
  wp(3867, 6691, 2),
  wp(3862, 6690, 2),
  wp(3851, 6691, 2),
}

-- LocIDs
local TOWER_OF_VOICES_STAIRS = id.Loc.ELFCITY_TOWER_OF_VOICES_STAIRS_UP
local LADDER_UP_FALADOR = id.Loc.FAI_FALADOR_CASTLE_LADDER_UP
local STAIRCASE_UP_FALADOR = id.Loc.FAI_FALADOR_CASTLE_STAIRS
local ARMADYL_TOWER_STAIRS = id.Loc._6AWE2_ARMADYL_TOWER_GF_STAIRS
local ARMADYL_TOWER_STAIRS_1F = id.Loc._6AWE2_ARMADYL_TOWER_1F_STAIRS_UP
local DEATHOFFICE = id.Loc.BSLAY_2014_PORTAL_TIMER_OP
local MAZEDOOR = id.Loc.QUEST_ENDGAME_LABYRINTH_DOOR_MAGIC
local MAZEPORTAL = id.Loc.QUEST_ENDGAME_LABYRINTH_DOOR_EXIT
local STAIRSTORACE = id.Loc.ENDGAME_2016_MAZE_STAIRS_TO_RACE
local STONE_OF_JAS = id.Loc.ENDGAME_2016_STONE_OF_JAS

local SLISKE_RIFT = {
  id.Loc.QUEST_ENDGAME_RIFT_LARGE_PARENT,
  id.Loc.QUEST_ENDGAME_RIFT_LARGE,
}
local SLISKE_ROCK = {
  id.Loc.QUEST_ENDGAME_JUMP_PARENT,
  id.Loc.QUEST_ENDGAME_JUMP_NO_OP,
}

local RACE_CHOICE_ON = id.Loc.QUEST_ENDGAME_RACE_CHOICE_ON
local RACE_OBSTACLE_IDS = {
  id.Loc.QUEST_ENDGAME_RACE_AGILITY_1SQUARE,
  id.Loc.QUEST_ENDGAME_RACE_AGILITY_2SQUARE,
  id.Loc.QUEST_ENDGAME_RACE_CHOICE,
  id.Loc.QUEST_ENDGAME_RACE_AGILITY_1SQUARE,
  id.Loc.QUEST_ENDGAME_RACE_CHOICE,
  id.Loc.QUEST_ENDGAME_RACE_AGILITY_2SQUARE,
}

-- NPCLocs
local RELOMIA_LOC = wp(3093, 3263, 0)
local SEREN_LOC = wp(2206, 3366, 2)
local SARADOMIN_LOC = wp(2980, 3341, 2)
local ARMADYL_LOC = wp(2991, 700, 2)
local ZAMORAK_LOC = wp(3488, 6176, 0)
local ICTHLARIN_LOC = wp(417, 675, 0)
local RELOMIA_HEART_LOC = wp(3347, 2880, 0)
local NOMAD_ONE_LOC = wp(3349, 2880, 0)
local SLISKE_POST_RACE_LOC = wp(3804, 6688, 2)
local WIGHT_FOOTSOLDIER_LOC = wp(3811, 6688, 0)
local WIGHT_RANGER_LOC = wp(3816, 6694, 0)

local SLISKE_FIGHT_LOC = wp(3806, 6676, 0)
local SLISKE_WEAKENED_LOC = wp(3808, 6688, 0)
local SLISKE_POWER_SOURCE_LOC = wp(3808, 6688, 0)

-- NPCIDs
local DIANGO = id.NPC.APRILFOOLSHORSESALESMAN
local SLISKE_FIGHT = id.NPC.QUEST_ENDGAME_BATTLE_SLISKE
local SLISKE_WEAKENED = id.NPC.QUEST_ENDGAME_BATTLE_SLISKE_WEAKENED
local SLISKE_POWER_SOURCE = id.NPC.QUEST_ENDGAME_LOCAL_POWERSOURCE_OP
local RELOMIA = id.NPC.GODEM_SLISKE_EMISSARY
local SEREN = {
  id.NPC.SEREN_SEREN,
  id.NPC.SEREN_SEREN_SIMPLE,
  id.NPC.QUEST_ENDGAME_SURFACE_SEREN,
}
local SARADOMIN = {
  id.NPC.QUEST_ENDGAME_SURFACE_SARADOMIN_VISIBLE,
  id.NPC.QUEST_ENDGAME_LABYRINTH_INTERACTION_SARADOMIN,
}
local ARMADYL = { id.Loc.QUEST_ENDGAME_SURFACE_ARMADYL, id.Loc.QUEST_ENDGAME_SURFACE_ARMADYL_VISIBLE }
local ZAMORAK = {
  id.NPC.SLISKE2_ZAMORAK_LAIR,
  id.NPC.SLISKE2_ZAMORAK_LAIR_WINGS,
}
local ICTHLARIN = {
  id.NPC.QUEST_ENDGAME_LABYRINTH_INTERACTION_ICTHLARIN,
  id.NPC.QUEST_ENDGAME_SURFACE_ICTHLARIN_PQ,
  id.NPC.QUEST_ENDGAME_SURFACE_ICTHLARIN,
}
local RELOMIA_HEART = {
  id.NPC.QUEST_ENDGAME_RELOMIA_HEART,
  id.NPC.QUEST_ENDGAME_RELOMIA_HEART_CHILD,
}
local NOMAD_ONE = { id.NPC.QUEST_ENDGAME_NOMAD_WIGHT_SURFACE }
local SPOTLIGHT = id.NPC.QUEST_ENDGAME_PUZZLE_LIGHTSPOT
local PUZZLE_CORNERS = {
  id.Loc.QUEST_ENDGAME_SHADOWCORNER_EMPTY,
  id.Loc.QUEST_ENDGAME_SHADOWCORNER_NEUTRAL,
  id.Loc.QUEST_ENDGAME_SHADOWCORNER_HAPPY,
  id.Loc.QUEST_ENDGAME_SHADOWCORNER_SAD,
  id.Loc.QUEST_ENDGAME_SHADOWCORNER_BROKEN,
}
local PUZZLE_WIGHTS = {
  id.NPC.QUEST_ENDGAME_PUZZLE_DROP_WIGHT,
  id.NPC.QUEST_ENDGAME_LABYRINTH_SLISKE_EASY_WIGHT_MELEE,
  id.NPC.QUEST_ENDGAME_LABYRINTH_SLISKE_EASY_WIGHT_RANGED,
  id.NPC.QUEST_ENDGAME_LABYRINTH_SLISKE_WIGHT,
  id.NPC.QUEST_ENDGAME_LABYRINTH_SLISKE_ELITE_WIGHT_WELL,
}
local SLISKE_POST_RACE = {
  id.NPC.QUEST_ENDGAME_SLISKE_WITHSTAFF,
}
local WAVE_ONE_WIGHTS = {
  id.NPC.QUEST_ENDGAME_MELEE_WIGHT,
  id.NPC.QUEST_ENDGAME_MELEE_WIGHT_PHASE2,
  id.NPC.QUEST_ENDGAME_RANGED_WIGHT,
  id.NPC.QUEST_ENDGAME_RANGED_WIGHT_PHASE2,
  id.NPC.QUEST_ENDGAME_MELEE_WIGHT_IMBUED,
  id.NPC.QUEST_ENDGAME_MELEE_WIGHT_UNSTABLE,
}
local VOICE_OF_JAS = id.NPC.QUEST_ENDGAME_VOICE_OF_JAS

---@class SliskesEndgame: QuestHelper
local SliskesEndgame = QuestHelper:new("Sliske's Endgame", "SLISKES_ENDGAME")

function SliskesEndgame:setupZones()
  self.towerOfVoicesZone = Zone:new(wp(2197, 3350, 2), wp(2219, 3372, 2))
  self.faladorFirstFloor = Zone:new(wp(2952, 3326, 1), wp(3001, 3354, 1))
  self.faladorSecondFloor = Zone:new(wp(2953, 3326, 2), wp(2998, 3354, 2))
  self.armadylFirstFloor = Zone:new(wp(2980, 691, 2), wp(3001, 708, 2))
  self.armadylSecondFloor = Zone:new(wp(2992, 708, 3), wp(3007, 725, 3))
  self.zamorakHideout = Zone:new(wp(3464, 6147, 0), wp(3512, 6201, 0))
  self.deathsOffice = Zone:new(wp(389, 645, 0), wp(442, 699, 0))
  self.nomadArena = Zone:new(wp(3337, 2869, 0), wp(3358, 2892, 0))
  self.raceZone = Zone:new(wp(3815, 6690, 2), wp(3903, 6692, 2))
  self.raceObstacleZones = {}
  local east = 3903
  for i, coord in ipairs(RACE_OBSTACLE_LOCS) do
    self.raceObstacleZones[i] = Zone:new(wp(coord.x, 6690, 2), wp(east, 6692, 2))
    east = coord.x - 1
  end
  self.raceFinalStretch = Zone:new(wp(3815, 6690, 2), wp(RACE_OBSTACLE_LOCS[#RACE_OBSTACLE_LOCS].x - 1, 6692, 2))
  self.postRaceZone = Zone:new(wp(3803, 6682, 2), wp(3814, 6693, 2))
end

function SliskesEndgame:setupRequirements()
  local spotlightPresent = NpcRequirement:exact("", SPOTLIGHT)
  local rotationPresent = LocRequirement:new("", id.Loc.QUEST_ENDGAME_SHADOWCASTER_ROTATE)
  local puzzleCornersPresent = LocRequirement:new("", PUZZLE_CORNERS)
  local wightsPresent = NpcRequirement:exact("", PUZZLE_WIGHTS)
  local puzzlePresent = Logic.OR(spotlightPresent, rotationPresent, puzzleCornersPresent, wightsPresent)
  self.wightFightersPresent = NpcRequirement:exact("", WAVE_ONE_WIGHTS)

  self.inM1A01 = mazeRoomRequirement("A01", nil, MazeOneData)
  self.inM1A02 = mazeRoomRequirement("A02", nil, MazeOneData)
  self.inM1A03 = mazeRoomRequirement("A03", nil, MazeOneData)
  self.inM1A04 = mazeRoomRequirement("A04", nil, MazeOneData)
  self.inM1A05 = mazeRoomRequirement("A05", nil, MazeOneData)
  self.inM1A06 = mazeRoomRequirement("A06", nil, MazeOneData)
  self.inM1A07 = mazeRoomRequirement("A07", nil, MazeOneData)
  self.inM1B07 = mazeRoomRequirement("B07", nil, MazeOneData)
  self.inM1C07 = mazeRoomRequirement("C07", nil, MazeOneData)
  self.inM1C06 = mazeRoomRequirement("C06", nil, MazeOneData)
  self.inM1B06 = mazeRoomRequirement("B06", nil, MazeOneData)
  self.inM1B05 = mazeRoomRequirement("B05", nil, MazeOneData)
  self.inM1B04 = mazeRoomRequirement("B04", nil, MazeOneData)
  self.inM1C04 = mazeRoomRequirement("C04", nil, MazeOneData)
  self.inM1D04 = mazeRoomRequirement("D04", nil, MazeOneData)
  self.inM1D05 = mazeRoomRequirement("D05", nil, MazeOneData)
  self.inM1D06 = mazeRoomRequirement("D06", nil, MazeOneData)
  self.inM1D07 = mazeRoomRequirement("D07", nil, MazeOneData)
  self.inM1D08 = mazeRoomRequirement("D08", nil, MazeOneData)
  self.inM1D09 = mazeRoomRequirement("D09", nil, MazeOneData)
  self.inM1D10 = mazeRoomRequirement("D10", nil, MazeOneData)
  self.inM1D11 = mazeRoomRequirement("D11", nil, MazeOneData)
  self.inM1C11 = mazeRoomRequirement("C11", nil, MazeOneData)
  self.inM1B11 = mazeRoomRequirement("B11", nil, MazeOneData)
  self.inM1A11 = mazeRoomRequirement("A11", nil, MazeOneData)
  self.inM1A12 = mazeRoomRequirement("A12", nil, MazeOneData)
  self.inM1B12 = mazeRoomRequirement("B12", nil, MazeOneData)
  self.inM1B13 = mazeRoomRequirement("B13", nil, MazeOneData)
  self.inM1B14 = mazeRoomRequirement("B14", nil, MazeOneData)
  self.inM1B15 = mazeRoomRequirement("B15", nil, MazeOneData)
  self.inM1C15 = mazeRoomRequirement("C15", nil, MazeOneData)
  self.inM1D15 = mazeRoomRequirement("D15", nil, MazeOneData)
  self.inM1E15 = mazeRoomRequirement("E15", nil, MazeOneData)
  self.inM1F15 = mazeRoomRequirement("F15", nil, MazeOneData)
  self.inM1F14 = mazeRoomRequirement("F14", nil, MazeOneData)
  self.inM1F13 = mazeRoomRequirement("F13", nil, MazeOneData)
  self.inM1E13 = mazeRoomRequirement("E13", nil, MazeOneData)
  self.inM1D13 = mazeRoomRequirement("D13", nil, MazeOneData)
  self.inM1C13 = mazeRoomRequirement("C13", nil, MazeOneData)
  self.inM1C12 = mazeRoomRequirement("C12", nil, MazeOneData)
  self.inM1D12 = mazeRoomRequirement("D12", nil, MazeOneData)
  self.inM1E12 = mazeRoomRequirement("E12", nil, MazeOneData)
  self.inM1F12 = mazeRoomRequirement("F12", nil, MazeOneData)
  self.inM1G12 = mazeRoomRequirement("G12", nil, MazeOneData)
  self.inM1G11 = mazeRoomRequirement("G11", nil, MazeOneData)
  self.inM1G10 = mazeRoomRequirement("G10", nil, MazeOneData)
  self.inM1G09 = mazeRoomRequirement("G09", nil, MazeOneData)
  self.inM1F09 = mazeRoomRequirement("F09", nil, MazeOneData)
  self.inM1F10 = mazeRoomRequirement("F10", nil, MazeOneData)
  self.inM1E10 = mazeRoomRequirement("E10", nil, MazeOneData)
  self.inM1E09 = mazeRoomRequirement("E09", nil, MazeOneData)
  self.inM1E08 = mazeRoomRequirement("E08", nil, MazeOneData)
  self.inM1E07 = mazeRoomRequirement("E07", nil, MazeOneData)
  self.inM1E06 = mazeRoomRequirement("E06", nil, MazeOneData)
  self.inM1F06 = mazeRoomRequirement("F06", nil, MazeOneData)
  self.inM1G06 = mazeRoomRequirement("G06", nil, MazeOneData)
  self.inM1H06 = mazeRoomRequirement("H06", nil, MazeOneData)
  self.inM1I06 = mazeRoomRequirement("I06", nil, MazeOneData)
  self.inM1J06 = mazeRoomRequirement("J06", nil, MazeOneData)
  self.inM1J05 = mazeRoomRequirement("J05", nil, MazeOneData)
  self.inM1J04 = mazeRoomRequirement("J04", nil, MazeOneData)
  self.inM1J03 = mazeRoomRequirement("J03", nil, MazeOneData)
  self.inM1J02 = mazeRoomRequirement("J02", nil, MazeOneData)
  self.inM1I02 = mazeRoomRequirement("I02", nil, MazeOneData)
  self.inM1H02 = mazeRoomRequirement("H02", nil, MazeOneData)
  self.inM1G02 = mazeRoomRequirement("G02", nil, MazeOneData)
  self.inM1G01 = mazeRoomRequirement("G01", nil, MazeOneData)
  self.inM1H01 = mazeRoomRequirement("H01", nil, MazeOneData)
  self.inM1I01 = mazeRoomRequirement("I01", nil, MazeOneData)
  self.inM1J01 = mazeRoomRequirement("J01", nil, MazeOneData)
  self.inM1K01 = mazeRoomRequirement("K01", nil, MazeOneData)
  self.inM1K02 = mazeRoomRequirement("K02", nil, MazeOneData)
  self.inM1K03 = mazeRoomRequirement("K03", nil, MazeOneData)
  self.inM1L03 = mazeRoomRequirement("L03", nil, MazeOneData)
  self.inM1M03 = mazeRoomRequirement("M03", nil, MazeOneData)
  self.inM1N03 = mazeRoomRequirement("N03", nil, MazeOneData)
  self.inM1N04 = mazeRoomRequirement("N04", nil, MazeOneData)
  self.inM1N05 = mazeRoomRequirement("N05", nil, MazeOneData)
  self.inM1N06 = mazeRoomRequirement("N06", nil, MazeOneData)
  self.inM1N07 = mazeRoomRequirement("N07", nil, MazeOneData)
  self.inM1O07 = mazeRoomRequirement("O07", nil, MazeOneData)
  self.inM1O06 = mazeRoomRequirement("O06", nil, MazeOneData)
  self.inM1O05 = mazeRoomRequirement("O05", puzzlePresent, MazeOneData)
  self.inM1M06 = mazeRoomRequirement("M06", nil, MazeOneData)
  self.inM1L06 = mazeRoomRequirement("L06", nil, MazeOneData)
  self.inM1L05 = mazeRoomRequirement("L05", nil, MazeOneData)
  self.inM1K05 = mazeRoomRequirement("K05", nil, MazeOneData)
  self.inM1K06 = mazeRoomRequirement("K06", nil, MazeOneData)
  self.inM1K07 = mazeRoomRequirement("K07", nil, MazeOneData)
  self.inM1K08 = mazeRoomRequirement("K08", nil, MazeOneData)
  self.inM1J08 = mazeRoomRequirement("J08", nil, MazeOneData)
  self.inM1I08 = mazeRoomRequirement("I08", nil, MazeOneData)
  self.inM1H08 = mazeRoomRequirement("H08", nil, MazeOneData)
  self.inM1H09 = mazeRoomRequirement("H09", nil, MazeOneData)
  self.inM1H10 = mazeRoomRequirement("H10", nil, MazeOneData)
  self.inM1I10 = mazeRoomRequirement("I10", nil, MazeOneData)
  self.inM1J10 = mazeRoomRequirement("J10", nil, MazeOneData)
  self.inM1K10 = mazeRoomRequirement("K10", nil, MazeOneData)
  self.inM1K11 = mazeRoomRequirement("K11", nil, MazeOneData)
  self.inM1K12 = mazeRoomRequirement("K12", nil, MazeOneData)
  self.inM1J12 = mazeRoomRequirement("J12", nil, MazeOneData)
  self.inM1J11 = mazeRoomRequirement("J11", nil, MazeOneData)
  self.inM1I11 = mazeRoomRequirement("I11", nil, MazeOneData)
  self.inM1I12 = mazeRoomRequirement("I12", nil, MazeOneData)
  self.inM1I13 = mazeRoomRequirement("I13", nil, MazeOneData)
  self.inM1J13 = mazeRoomRequirement("J13", nil, MazeOneData)
  self.inM1K13 = mazeRoomRequirement("K13", nil, MazeOneData)
  self.inM1L13 = mazeRoomRequirement("L13", nil, MazeOneData)
  self.inM1M13 = mazeRoomRequirement("M13", nil, MazeOneData)
  self.inM1M12 = mazeRoomRequirement("M12", nil, MazeOneData)
  self.inM1M11 = mazeRoomRequirement("M11", nil, MazeOneData)
  self.inM1N11 = mazeRoomRequirement("N11", nil, MazeOneData)
  self.inM1N12 = mazeRoomRequirement("N12", nil, MazeOneData)
  self.inM1N13 = mazeRoomRequirement("N13", nil, MazeOneData)
  self.inM1O13 = mazeRoomRequirement("O13", nil, MazeOneData)
  self.inM1O14 = mazeRoomRequirement("O14", nil, MazeOneData)
  self.inM1P14 = mazeRoomRequirement("P14", nil, MazeOneData)
  self.inM1P13 = mazeRoomRequirement("P13", nil, MazeOneData)
  self.inM1P12 = mazeRoomRequirement("P12", nil, MazeOneData)
  self.inM1O12 = mazeRoomRequirement("O12", nil, MazeOneData)
  self.inM1N14 = mazeRoomRequirement("N14", nil, MazeOneData)
  self.inM1M14 = mazeRoomRequirement("M14", nil, MazeOneData)
  self.inM1L14 = mazeRoomRequirement("L14", nil, MazeOneData)
  self.inM1K14 = mazeRoomRequirement("K14", nil, MazeOneData)
  self.inM1K15 = mazeRoomRequirement("K15", nil, MazeOneData)
  self.inM1K16 = mazeRoomRequirement("K16", nil, MazeOneData)
  self.inM1L16 = mazeRoomRequirement("L16", nil, MazeOneData)
  self.inM1M16 = mazeRoomRequirement("M16", nil, MazeOneData)
  self.inM1M15 = mazeRoomRequirement("M15", nil, MazeOneData)
  self.inM1N15 = mazeRoomRequirement("N15", nil, MazeOneData)
  self.inM1O15 = mazeRoomRequirement("O15", nil, MazeOneData)
  self.inM1O16 = mazeRoomRequirement("O16", nil, MazeOneData)
  self.inM1P16 = mazeRoomRequirement("P16", nil, MazeOneData)

  self.inTowerOfVoicesZone = ZoneRequirement:new(self.towerOfVoicesZone)
  self.inFaladorFirstFloor = ZoneRequirement:new(self.faladorFirstFloor)
  self.inFaladorSecondFloor = ZoneRequirement:new(self.faladorSecondFloor)
  self.inArmadylFirstFloor = ZoneRequirement:new(self.armadylFirstFloor)
  self.inArmadylSecondFloor = ZoneRequirement:new(self.armadylSecondFloor)
  self.inZamorakHideoutZone = ZoneRequirement:new(self.zamorakHideout)
  self.inDeathsOffice = ZoneRequirement:new(self.deathsOffice)
  self.inNomadArena = ZoneRequirement:new(self.nomadArena)

  self.inM1C05 = mazeRoomRequirement("C05", puzzlePresent, MazeOneData)
  self.inM1A13 = mazeRoomRequirement("A13", puzzlePresent, MazeOneData)

  self.inM2A01 = mazeRoomRequirement("A01", nil, MazeTwoData)
  self.inM2B01 = mazeRoomRequirement("B01", nil, MazeTwoData)
  self.inM2C01 = mazeRoomRequirement("C01", nil, MazeTwoData)
  self.inM2C02 = mazeRoomRequirement("C02", nil, MazeTwoData)
  self.inM2C03 = mazeRoomRequirement("C03", nil, MazeTwoData)
  self.inM2C04 = mazeRoomRequirement("C04", nil, MazeTwoData)
  self.inM2B04 = mazeRoomRequirement("B04", nil, MazeTwoData)
  self.inM2B05 = mazeRoomRequirement("B05", nil, MazeTwoData)
  self.inM2C05 = mazeRoomRequirement("C05", nil, MazeTwoData)
  self.inM2C06 = mazeRoomRequirement("C06", nil, MazeTwoData)
  self.inM2D06 = mazeRoomRequirement("D06", nil, MazeTwoData)
  self.inM2E06 = mazeRoomRequirement("E06", nil, MazeTwoData)
  self.inM2F06 = mazeRoomRequirement("F06", nil, MazeTwoData)
  self.inM2F07 = mazeRoomRequirement("F07", nil, MazeTwoData)
  self.inM2F08 = mazeRoomRequirement("F08", nil, MazeTwoData)
  self.inM2F09 = mazeRoomRequirement("F09", nil, MazeTwoData)
  self.inM2E09 = mazeRoomRequirement("E09", nil, MazeTwoData)
  self.inM2C09 = mazeRoomRequirement("C09", nil, MazeTwoData)
  self.inM2C10 = mazeRoomRequirement("C10", nil, MazeTwoData)
  self.inM2C08 = mazeRoomRequirement("C08", nil, MazeTwoData)
  self.inM2D08 = mazeRoomRequirement("D08", nil, MazeTwoData)
  self.inM2E08 = mazeRoomRequirement("E08", nil, MazeTwoData)
  self.inM2D09 = mazeRoomRequirement("D09", nil, MazeTwoData)
  self.inM2D10 = mazeRoomRequirement("D10", nil, MazeTwoData)
  self.inM2D11 = mazeRoomRequirement("D11", nil, MazeTwoData)
  self.inM2C11 = mazeRoomRequirement("C11", nil, MazeTwoData)
  self.inM2B11 = mazeRoomRequirement("B11", nil, MazeTwoData)
  self.inM2B10 = mazeRoomRequirement("B10", nil, MazeTwoData)
  self.inM2B09 = mazeRoomRequirement("B09", nil, MazeTwoData)
  self.inM2A09 = mazeRoomRequirement("A09", nil, MazeTwoData)
  self.inM2A10 = mazeRoomRequirement("A10", nil, MazeTwoData)
  self.inM2A11 = mazeRoomRequirement("A11", nil, MazeTwoData)
  self.inM2A12 = mazeRoomRequirement("A12", nil, MazeTwoData)
  self.inM2A13 = mazeRoomRequirement("A13", nil, MazeTwoData)
  self.inM2A14 = mazeRoomRequirement("A14", nil, MazeTwoData)
  self.inM2A15 = mazeRoomRequirement("A15", nil, MazeTwoData)
  self.inM2B15 = mazeRoomRequirement("B15", nil, MazeTwoData)
  self.inM2C15 = mazeRoomRequirement("C15", nil, MazeTwoData)
  self.inM2D15 = mazeRoomRequirement("D15", nil, MazeTwoData)
  self.inM2D14 = mazeRoomRequirement("D14", nil, MazeTwoData)
  self.inM2E14 = mazeRoomRequirement("E14", nil, MazeTwoData)
  self.inM2E15 = mazeRoomRequirement("E15", nil, MazeTwoData)
  self.inM2F15 = mazeRoomRequirement("F15", nil, MazeTwoData)
  self.inM2F14 = mazeRoomRequirement("F14", nil, MazeTwoData)
  self.inM2F13 = mazeRoomRequirement("F13", nil, MazeTwoData)
  self.inM2G13 = mazeRoomRequirement("G13", nil, MazeTwoData)
  self.inM2G14 = mazeRoomRequirement("G14", nil, MazeTwoData)
  self.inM2G15 = mazeRoomRequirement("G15", nil, MazeTwoData)
  self.inM2H15 = mazeRoomRequirement("H15", nil, MazeTwoData)
  self.inM2H14 = mazeRoomRequirement("H14", nil, MazeTwoData)
  self.inM2H13 = mazeRoomRequirement("H13", nil, MazeTwoData)
  self.inM2H12 = mazeRoomRequirement("H12", nil, MazeTwoData)
  self.inM2I12 = mazeRoomRequirement("I12", nil, MazeTwoData)
  self.inM2J12 = mazeRoomRequirement("J12", nil, MazeTwoData)
  self.inM2J11 = mazeRoomRequirement("J11", nil, MazeTwoData)
  self.inM2J10 = mazeRoomRequirement("J10", nil, MazeTwoData)
  self.inM2K10 = mazeRoomRequirement("K10", nil, MazeTwoData)
  self.inM2K11 = mazeRoomRequirement("K11", nil, MazeTwoData)
  self.inM2K12 = mazeRoomRequirement("K12", nil, MazeTwoData)
  self.inM2J09 = mazeRoomRequirement("J09", nil, MazeTwoData)
  self.inM2J08 = mazeRoomRequirement("J08", nil, MazeTwoData)
  self.inM2K08 = mazeRoomRequirement("K08", nil, MazeTwoData)
  self.inM2L08 = mazeRoomRequirement("L08", nil, MazeTwoData)
  self.inM2L09 = mazeRoomRequirement("L09", nil, MazeTwoData)
  self.inM2L10 = mazeRoomRequirement("L10", nil, MazeTwoData)
  self.inM2L11 = mazeRoomRequirement("L11", nil, MazeTwoData)
  self.inM2L12 = mazeRoomRequirement("L12", nil, MazeTwoData)
  self.inM2L13 = mazeRoomRequirement("L13", nil, MazeTwoData)
  self.inM2K13 = mazeRoomRequirement("K13", nil, MazeTwoData)
  self.inM2K14 = mazeRoomRequirement("K14", nil, MazeTwoData)
  self.inM2L14 = mazeRoomRequirement("L14", nil, MazeTwoData)
  self.inM2M14 = mazeRoomRequirement("M14", nil, MazeTwoData)
  self.inM2M13 = mazeRoomRequirement("M13", nil, MazeTwoData)
  self.inM2M12 = mazeRoomRequirement("M12", nil, MazeTwoData)
  self.inM2M11 = mazeRoomRequirement("M11", nil, MazeTwoData)
  self.inM2N11 = mazeRoomRequirement("N11", nil, MazeTwoData)
  self.inM2N12 = mazeRoomRequirement("N12", nil, MazeTwoData)
  self.inM2N13 = mazeRoomRequirement("N13", nil, MazeTwoData)
  self.inM2O13 = mazeRoomRequirement("O13", nil, MazeTwoData)
  self.inM2O14 = mazeRoomRequirement("O14", nil, MazeTwoData)
  self.inM2O15 = mazeRoomRequirement("O15", nil, MazeTwoData)
  self.inM2N15 = mazeRoomRequirement("N15", nil, MazeTwoData)
  self.inM2N16 = mazeRoomRequirement("N16", nil, MazeTwoData)
  self.inM2O16 = mazeRoomRequirement("O16", nil, MazeTwoData)
  self.inM2P16 = mazeRoomRequirement("P16", nil, MazeTwoData)

  self.inRace = ZoneRequirement:new(self.raceZone)
  self.inRaceObstacleZones = {}
  for i, zone in ipairs(self.raceObstacleZones) do
    self.inRaceObstacleZones[i] = ZoneRequirement:new(zone)
  end
  self.raceChoiceDone = {}
  for i, coord in ipairs(RACE_OBSTACLE_LOCS) do
    if RACE_OBSTACLE_IDS[i] == id.Loc.QUEST_ENDGAME_RACE_CHOICE then
      self.raceChoiceDone[i] = LocRequirement:new("", RACE_CHOICE_ON):addCoords({ coord })
    end
  end
  self.inPostRace = ZoneRequirement:new(self.postRaceZone)
  self.inRaceFinalStretch = ZoneRequirement:new(self.raceFinalStretch)
  self.readyToTouchStone = Logic.OR(self.inRaceFinalStretch, self.inPostRace)

  self.rotationPresent = Logic.OR(
    rotationPresent,
    puzzleCornersPresent,
    LocRequirement:new("", {
      id.Loc.QUEST_ENDGAME_SHADOWCASTER_TAKE,
      id.Loc.QUEST_ENDGAME_PUZZLE_SOLUTION_PANEL,
      id.Loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_LEFT,
      id.Loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_LEFT_NOLIGHT,
      id.Loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_LEFT_NOMASK,
      id.Loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_BOTTOM_RIGHT,
      id.Loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_TOP_LEFT,
      id.Loc.QUEST_ENDGAME_SHADOW_CASTER_LAMP_TOP_RIGHT,
    })
  )
  self.spotlightPresent = spotlightPresent
  self.wightsPresent = wightsPresent

  self.skillReqs = {}

  self.combatReqs = {
    Combat:new("Multiple wight footsoldiers", {
      id.NPC.QUEST_ENDGAME_MELEE_WIGHT,
      id.NPC.QUEST_ENDGAME_MELEE_WIGHT_PHASE2,
    }),
    Combat:new("Multiple wight archers", {
      id.NPC.QUEST_ENDGAME_RANGED_WIGHT,
      id.NPC.QUEST_ENDGAME_RANGED_WIGHT_PHASE2,
    }),
    Combat:new("Multiple imbued wight footsoldiers", id.NPC.QUEST_ENDGAME_MELEE_WIGHT_IMBUED),
    Combat:new("Multiple unstable wight footsoldiers", id.NPC.QUEST_ENDGAME_MELEE_WIGHT_UNSTABLE),
    Combat:new("Nomad twice", {
      id.NPC.QUEST_ENDGAME_NOMAD,
      id.NPC.QUEST_ENDGAME_NOMAD_CLONE,
    }),
    Combat:new("Linza the Disgraced", id.NPC.QUEST_ENDGAME_LINZA, 150),
    Combat:new("Gregorovic", {
      id.NPC.QUEST_ENDGAME_GREG,
      id.NPC.QUEST_ENDGAME_GREG_CLONE,
    }, 1000),
    Combat:new("Sliske", {
      SLISKE_FIGHT,
      id.NPC.QUEST_ENDGAME_BATTLE_SLISKE_WEAKENED,
    }),
  }

  -- Quest Items
  self.skullOfRemembrance = ItemRequirement:new("Skull of Remembrance", { id.Obj.OWEN1_SKULL }, 1)
  self.commDevice = ItemRequirement:new("Communication device", { id.Obj.SLISKE2_MOIA_DEVICE }, 1):alsoCheckBank()
  self.carriedCommDevice = ItemRequirement:new("Communication device", { id.Obj.SLISKE2_MOIA_DEVICE }, 1)

  -- No Follower Requirement
  self.noFollower = FollowerRequirement:none()

  -- No Title Requirement
  self.noZamorakTitle = NoTitleRequirement:new("of Zamorak")

  -- Combat Gear Requirement
  self.combatGear = Requirement:new("Combat gear for high level enemies."):setGearPreference("combat")

  self.itemReqs = {
    self.commDevice,
  }

  self.itemRecs = {
    ItemRequirement:new("Combat equipment and food"),
    ItemRequirement:new("Heart of Gielinor quick access; such as The Heart teleport or a desert amulet 2 or above"),
    ItemRequirement:new("Armadyl's Tower quick access; an Armadylean token, skills necklace or activated Port Sarim lodestone"),
  }

  -- Var Requirements
  self.serenInvited = VarRequirement:new("QUEST_ENDGAME_INVITATION_SEREN", 1)
  self.saradominInvited = VarRequirement:new("QUEST_ENDGAME_INVITATION_SARADOMIN", 1)
  self.armadylInvited = VarRequirement:new("QUEST_ENDGAME_INVITATION_ARMADYL", 1)
  self.zamorakInvited = VarRequirement:new("QUEST_ENDGAME_INVITATION_ZAMORAK", 1)
  self.icthlarinInvited = VarRequirement:new("QUEST_ENDGAME_INVITATION_ICTHLARIN", 1)
  self.allInvitationsDone = VarRequirement:new("QUEST_ENDGAME", 15, ">=")
  self.nomadFightChatOne = VarRequirement:new("QUEST_ENDGAME", 20, ">=")
  self.inNomadFightCutscene = VarRequirement:new("CUTSCENE_VAR", 423)
  self.nomadInFight = VarRequirement:new("QUEST_ENDGAME", 30, ">=")
  self.nomadOneDead = VarRequirement:new("QUEST_ENDGAME", 35, ">=")
  self.inMazeOne = Logic.AND(VarRequirement:new("QUEST_ENDGAME", 35, ">="), VarRequirement:new("QUEST_ENDGAME", 40, "<="))
  self.inMazeTwo = VarRequirement:new("QUEST_ENDGAME", 45)
  self.firstPuzzleSolved = VarRequirement:new("QUEST_ENDGAME_PUZZLES_SOLVED", 2, "&")
  self.secondPuzzleComplete = VarRequirement:new("QUEST_ENDGAME_PUZZLES_SOLVED", 10)
  self.secondPuzzleSolved = self.secondPuzzleComplete
  self.thirdPuzzleSolved = VarRequirement:new("QUEST_ENDGAME_PUZZLES_SOLVED", 14)
  self.fourthPuzzleSolved = VarRequirement:new("QUEST_ENDGAME_PUZZLES_SOLVED", 15)
  self.fifthPuzzleSolved = VarRequirement:new("QUEST_ENDGAME_PUZZLES_SOLVED", 1039)
  self.sixthPuzzleSolved = VarRequirement:new("QUEST_ENDGAME_PUZZLES_SOLVED", 1551)
  self.invitationPhase = VarRequirement:new("QUEST_ENDGAME", 15, "<")
  self.nomadPhase = Logic.AND(VarRequirement:new("QUEST_ENDGAME", 15, ">="), VarRequirement:new("QUEST_ENDGAME", 35, "<"))
  self.racePhase = VarRequirement:new("QUEST_ENDGAME", 60)
  self.postRacePhase = VarRequirement:new("QUEST_ENDGAME", 65)
  self.sliskeFightPhaseOne = VarRequirement:new("QUEST_ENDGAME", 85)
  self.sliskeFightPhaseTwo = VarRequirement:new("QUEST_ENDGAME", 90)
  self.sliskeFightPhaseThree = VarRequirement:new("QUEST_ENDGAME", 95)
  self.sliskeFinalFightPhase = VarRequirement:new("QUEST_ENDGAME", 100)
  self.jasConversationPhase = Logic.AND(VarRequirement:new("QUEST_ENDGAME", 110, ">="), VarRequirement:new("QUEST_ENDGAME", 115, "<="))
  self.epiloguePhase = VarRequirement:new("QUEST_ENDGAME", 120)
  self.endgameEndPhase = VarRequirement:new("QUEST_ENDGAME", 125)
  self.needsEpilogueReentry =
    Logic.AND(self.epiloguePhase, Requirement.new(MazeSurfaceRequirement, ""), VarRequirement:new("CUTSCENE_STATUS", 0))
  self.needsJasReentry =
    Logic.AND(self.jasConversationPhase, Requirement.new(MazeSurfaceRequirement, ""), VarRequirement:new("CUTSCENE_STATUS", 0))
  self.sliskeRockDone = VarRequirement:new("QUEST_ENDGAME_SLISKE_MECHANIC_1_DONE", 1)
  self.sliskePowerSourceDone = VarRequirement:new("QUEST_ENDGAME_SLISKE_MECHANIC_2_DONE", 1)
  self.sliskeRiftDone = VarRequirement:new("QUEST_ENDGAME_SLISKE_MECHANIC_3_DONE", 1)
  self.sliskeMechanicsActive = Logic.AND(
    VarRequirement:new("QUEST_ENDGAME_SLISKE_ACTIVATE_PORTAL", 1),
    VarRequirement:new("QUEST_ENDGAME_SLISKE_FIGHT_LOCAL_POWER", 1),
    VarRequirement:new("QUEST_ENDGAME_SLISKE_FIGHT_ROCKS", 1)
  )
  self.sliskeMechanicsIdle = Logic.AND(
    VarRequirement:new("QUEST_ENDGAME_SLISKE_ACTIVATE_PORTAL", 0),
    VarRequirement:new("QUEST_ENDGAME_SLISKE_FIGHT_LOCAL_POWER", 0),
    VarRequirement:new("QUEST_ENDGAME_SLISKE_FIGHT_ROCKS", 0)
  )
  self.sliskePowerSourceActive = Logic.AND(self.sliskeMechanicsActive, Logic.NOT(self.sliskePowerSourceDone))
  self.sliskeRiftActive = Logic.AND(self.sliskeMechanicsActive, Logic.NOT(self.sliskeRiftDone))
  self.sliskeRockActive = Logic.AND(self.sliskeMechanicsActive, Logic.NOT(self.sliskeRockDone))
  self.sliskeAfterFirstMechanic =
    Logic.AND(self.sliskeMechanicsIdle, Logic.OR(self.sliskeRockDone, self.sliskePowerSourceDone, self.sliskeRiftDone))
  self.sliskeAfterSecondMechanic = Logic.AND(
    self.sliskeMechanicsIdle,
    Logic.OR(
      Logic.AND(self.sliskeRockDone, self.sliskePowerSourceDone),
      Logic.AND(self.sliskeRockDone, self.sliskeRiftDone),
      Logic.AND(self.sliskePowerSourceDone, self.sliskeRiftDone)
    )
  )
  self.sliskeAfterAllMechanics = Logic.AND(self.sliskeMechanicsIdle, self.sliskeRockDone, self.sliskePowerSourceDone, self.sliskeRiftDone)
  self.inFinalBattle = Logic.OR(self.sliskeFightPhaseOne, self.sliskeFightPhaseTwo, self.sliskeFightPhaseThree, self.sliskeFinalFightPhase)
  self.needsFightReentry = Logic.AND(self.inFinalBattle, Requirement.new(MazeSurfaceRequirement, ""))

  -- Dialog Requirements
  self.chooseStoneOptionDialog = DialogRequirement:new("who do you want to claim the stone?", true, true)
  self.mazeTwoEntranceDialogue =
    Logic.OR(DialogRequirement:active(true, false), WidgetRequirement:new("static", id.Component.CHOICE_V2__OPTION_TEXT_1, true, false))

  self.mazeOverlayVisible = WidgetRequirement:new("static", {
    id.Component.QUEST_ENDGAME_LABYRINTH_OVERLAY__TOPLEFT,
    id.Component.QUEST_ENDGAME_LABYRINTH_OVERLAY__MAP_BIG,
    id.Component.QUEST_ENDGAME_LABYRINTH_OVERLAY__MAP_MINI,
  }, true, false)

  self.needsRaceReentry = Logic.AND(self.racePhase, Requirement.new(MazeSurfaceRequirement, ""))
  self.needsPostRaceReentry = Logic.AND(self.postRacePhase, Requirement.new(MazeSurfaceRequirement, ""))
  self.needsMazeTwoReentry = Logic.AND(self.inMazeTwo, Requirement.new(MazeSurfaceRequirement, ""), Logic.NOT(self.mazeOverlayVisible))
  self.needsMazeReentry = Logic.AND(self.inMazeOne, Requirement.new(MazeSurfaceRequirement, ""), Logic.NOT(self.mazeOverlayVisible))
end

function SliskesEndgame:setupConditions() end

function SliskesEndgame:setupPuzzleSteps()
  self.spotLightPuzzle = SpotlightPuzzle.new(self)
  self.wightPuzzle = NpcStep:exact(self, "Defeat the wights in the puzzle room.", PUZZLE_WIGHTS):snapToGrid()

  self.c05Puzzle = PuzzleStep.new(self, "C05")
  self.a13Puzzle, self.a13ShadowPuzzle = PuzzleStep.new(self, "A13")
  self.o05Puzzle, self.o05MaskPuzzle = PuzzleStep.new(self, "O05")
  self.O12Puzzle, self.o12ProjectionPuzzle = PuzzleStep.new(self, "O12")
  self.m2C10Puzzle, self.m2C10ShadowPuzzle = PuzzleStep.new(self, "M2C10")
  self.m2K12Puzzle, self.m2K12MaskPuzzle = PuzzleStep.new(self, "M2K12")
  self.a13Puzzle:addStep(self.secondPuzzleComplete, self.m1A13AfterPuzzleRoute)
  self.o05Puzzle:addStep(self.thirdPuzzleSolved, self.m1O05AfterPuzzleRoute)
end

function SliskesEndgame:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Relomia in Draynor Village.", RELOMIA, RELOMIA_LOC)
    :addDialogStep("Sliske's Endgame.", "Where are the gods?", "Accept Quest")
    :addTele(Lodestone.DraynorVillage)

  -- QUEST_ENDGAME_MAIN 0 -> 33
  -- QUEST_ENDGAME_CANON 0 -> 1
  -- QUEST_ENDGAME 0 -> 5
  -- QUEST_ENDGAME_MAIN_RESET 0 -> 5

  self.goToTowerOfVoices = LocStep:new(self, "Go to the Tower of Voices in Prifddinas.", TOWER_OF_VOICES_STAIRS, TOWER_OF_VOICES_LOC)
    :addDialogStep("Speak with Seren about Sliske's Endgame.")
    :addTele(Lodestone.Prifddinas)

  self.speakToSeren = NpcStep:new(self, "Speak to Seren and Zaros.", SEREN, SEREN_LOC)

  self.goToTowerOfVoices:addSubSteps(self.speakToSeren)

  -- QUEST_ENDGAME_INVITATION_SEREN 0 -> 1
  -- QUEST_ENDGAME_MAIN 33 -> 524321

  self.speakToSaradomin = NpcStep:new(
    self,
    "Talk to Saradomin on the third floor of the Falador Castle in the east wing.",
    SARADOMIN,
    SARADOMIN_LOC,
    self.noZamorakTitle
  )

  self.climbFirstLadder =
    LocStep:new(self, "Climb up the ladder in the east wing of the Falador Castle.", LADDER_UP_FALADOR, LADDER_UP_FALADOR_LOC)
      :addCoords(LADDER_UP_FALADOR_LOC)
      :addTele(Lodestone.Falador)

  self.climbSecondStairs = LocStep:new(self, "Climb the staircase to the second floor.", STAIRCASE_UP_FALADOR, STAIRCASE_UP_FALADOR_LOC)
    :addDialogStep("Sliske's Endgame.")

  self.speakToSaradomin:addSubSteps(self.climbFirstLadder, self.climbSecondStairs)

  -- QUEST_ENDGAME_INVITATION_SARADOMIN 0 -> 1
  -- QUEST_ENDGAME_MAIN 524321 -> 786465

  self.speakToArmadyl = LocStep:new(self, "Talk to Armadyl.", ARMADYL, ARMADYL_LOC):addTele(Lodestone.PortSarim)

  self.enterArmadylTower =
    LocStep:new(self, "Using the Port Sarim lodestone, enter Armadyl's tower.", ARMADYL_TOWER_STAIRS, ARMADYL_TOWER_STAIRS_LOC)
      :addTele(Lodestone.PortSarim)

  self.enterArmadylStairs = LocStep:new(self, "Climb up the stairs to see Armadyl.", ARMADYL_TOWER_STAIRS_1F, ARMADYL_TOWER_STAIRS_1F_LOC)

  self.speakToArmadyl:addSubSteps(self.enterArmadylTower, self.enterArmadylStairs)

  -- QUEST_ENDGAME_INVITATION_ARMADYL 0 -> 1
  -- QUEST_ENDGAME_ARMADYL_TOWER_MULTIVAR 0 -> 1
  -- QUEST_ENDGAME_MAIN 786465 -> 4981281

  self.speakToZamorakHideout = NpcStep:new(self, "Talk to Zamorak.", ZAMORAK, ZAMORAK_LOC):addDialogStep("Sliske's Endgame.")

  self.useCommDevice = DetailedStep:new(
    self,
    "Using the communication device, teleport to the Zamorak Hideout.",
    nil,
    self.carriedCommDevice:setHighlightInInventory(true)
  ):addDialogStep("Teleport to Zamorak's Hideout.")

  self.reclaimCommDevice = NpcStep
    :new(
      self,
      "Reclaim your communication device from Diango in Draynor Village, or through Diango's item retrieval in the bank interface. You can also talk to Moldark in Edgeville to reclaim it.",
      DIANGO
    )
    :addTele(Lodestone.DraynorVillage)
    :addDialogStepWithExclusion(
      "[More...]",
      WidgetTextRequirement:new("interface", { id.Interface.CHOICE_V2 }, { "Request communication device" }, true, true)
    )
    :addDialogStep("Request communication device")
  self.prepareCommDevice = ConditionalStep:new(self, self.useCommDevice):addStep(Logic.NOT(self.commDevice), self.reclaimCommDevice)

  self.speakToZamorakHideout:addSubSteps(self.reclaimCommDevice, self.useCommDevice)

  -- QUEST_ENDGAME_INVITATION_ZAMORAK 0 -> 1
  -- QUEST_ENDGAME_MAIN 4981281 -> 6029857

  self.speakToIcthlarin = NpcStep:new(self, "Talk to Icthlarin in Death's office.", ICTHLARIN, ICTHLARIN_LOC)
    :addDialogStep("I want to talk about Sliske's game.")
    :addTele(Lodestone.DraynorVillage)

  self.enterDeathsOffice = LocStep:new(self, "Using the Draynor lodestone, Enter Death's office.", DEATHOFFICE, DEATHOFFICE_LOC)
    :addTele(Lodestone.DraynorVillage)
    :addDialogStep("Speak to Death about 'Sliske's Endgame'.")

  self.speakToIcthlarin:addSubSteps(self.enterDeathsOffice)

  -- QUEST_ENDGAME_INVITATION_ICTHLARIN 0 -> 1
  -- QUEST_ENDGAME_MAIN 6029857 -> 8127009
  -- QUEST_ENDGAME 5 -> 10
  -- QUEST_ENDGAME_MAIN_RESET 5 -> 10

  self.speakToRelomia = NpcStep:new(self, "Talk to Relomia in Draynor Village.", RELOMIA, RELOMIA_LOC)
    :addDialogStep("Sliske's Endgame.")
    :addTele(Lodestone.DraynorVillage)

  -- QUEST_ENDGAME 10 -> 15

  self.speakToRelomiaHeart =
    NpcStep:new(self, "Talk to Relomia in the Heart of Gielinor campsite.", RELOMIA_HEART, RELOMIA_HEART_LOC, self.combatGear)
      :addDialogStep("Yes, I am prepared.", "Yes")

  -- QUEST_ENDGAME 15 -> 20

  self.chooseKerapacOption = DetailedStep:new(self, "Choose an option"):addDialogStep("I can vouch for Kerapac.", "Don't trust Kerapac!")

  self.chooseStoneOption = DetailedStep:new(self, "Choose an option."):addDialogStep(
    "Yourself",
    "Armadyl",
    "Saradomin",
    "Seren",
    "[More options]",
    "Zamorak",
    "Zaros",
    "The Godless",
    "Icthlarin",
    "Sliske",
    "The dragonkin",
    "No One"
  )

  -- QUEST_ENDGAME 20 -> 30

  self.killNomadOne = NpcStep:new(self, "Kill Nomad.", NOMAD_ONE, NOMAD_ONE_LOC)

  -- QUEST_ENDGAME 30 -> 40
  self.reenterMaze =
    NpcStep:new(self, "Talk to Relomia at the heart in the desert to re-enter the maze.", RELOMIA_HEART, RELOMIA_HEART_LOC, self.noFollower)
      :addDialogStep("Yes")

  self.navigateThroughMaze = DetailedStep:new(self, "Navigate through the maze.")
  self.m1A01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.A01, MazeOneData.rooms.A01.route, MazeOneData)
    :bindToGridRoom("A01")
    :addPathGuide()
  self.m1A02RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.A02, MazeOneData.rooms.A02.route, MazeOneData)
    :bindToGridRoom("A02")
    :addPathGuide()
  self.m1A03RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.A03, MazeOneData.rooms.A03.route, MazeOneData)
    :bindToGridRoom("A03")
    :addPathGuide()
  self.m1A04RoomRoute =
    MazeRouteStep
      :new(self, "Cross the stepping stone and continue through the maze.", MazeOneData.rooms.A04, MazeOneData.rooms.A04.route, MazeOneData)
      :bindToGridRoom("A04")
      :addPathGuide()
  self.m1A05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.A05, MazeOneData.rooms.A05.route, MazeOneData)
    :bindToGridRoom("A05")
    :addPathGuide()
  self.m1A06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.A06, MazeOneData.rooms.A06.route, MazeOneData)
    :bindToGridRoom("A06")
    :addPathGuide()

  self.m1A07RoomRoute = MazeRouteStep:new(
    self,
    "Go through the options or skip the interaction by clicking in an open area or hitting escape. Continue through the maze afterwards.",
    MazeOneData.rooms.A07,
    MazeOneData.rooms.A07.route,
    MazeOneData
  )
    :bindToGridRoom("A07")
    :addPathGuide()
  self.m1B07RoomRoute =
    MazeRouteStep
      :new(self, "Cross the stepping stone and continue through the maze.", MazeOneData.rooms.B07, MazeOneData.rooms.B07.route, MazeOneData)
      :addPathGuide()
  self.m1C07RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.C07, MazeOneData.rooms.C07.route, MazeOneData)
    :bindToGridRoom("C07")
    :addPathGuide()
  self.m1C06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.C06, MazeOneData.rooms.C06.route, MazeOneData)
    :bindToGridRoom("C06")
    :addPathGuide()
  self.m1B06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B06, MazeOneData.rooms.B06.route, MazeOneData)
    :bindToGridRoom("B06")
    :addPathGuide()
  self.m1B05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B05, MazeOneData.rooms.B05.route, MazeOneData)
    :bindToGridRoom("B05")
    :addPathGuide()

  self.m1C05AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.C05, MazeOneData.rooms.C05.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("C05")
      :addPathGuide()
  self.m1B05AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.B05, MazeOneData.rooms.B05.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("B05")
      :addPathGuide()
  self.m1B04RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B04, MazeOneData.rooms.B04.route, MazeOneData)
    :bindToGridRoom("B04")
    :addPathGuide()
  self.m1C04RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.C04, MazeOneData.rooms.C04.route, MazeOneData)
    :bindToGridRoom("C04")
    :addPathGuide()
  self.m1D04RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D04, MazeOneData.rooms.D04.route, MazeOneData)
    :bindToGridRoom("D04")
    :addPathGuide()
  self.m1D05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D05, MazeOneData.rooms.D05.route, MazeOneData)
    :bindToGridRoom("D05")
    :addPathGuide()
  self.m1D06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D06, MazeOneData.rooms.D06.route, MazeOneData)
    :bindToGridRoom("D06")
    :addPathGuide()
  self.m1D07RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D07, MazeOneData.rooms.D07.route, MazeOneData)
    :bindToGridRoom("D07")
    :addPathGuide()
  self.m1D08RoomRoute = LocStep:new(self, "Cross the stepping stone and enter the door.", MAZEDOOR, M1D08DOOR_LOC)
    :addRoute(MazeOneData.rooms.D08.route)
    :addPathGuide()
    :addCoords(M1D08DOOR_LOC)
    :hideArrow()
  self.m1D09RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D09, MazeOneData.rooms.D09.route, MazeOneData)
    :bindToGridRoom("D09")
    :addPathGuide()
  self.m1D10RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D10, MazeOneData.rooms.D10.route, MazeOneData)
    :bindToGridRoom("D10")
    :addPathGuide()
  self.m1D11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D11, MazeOneData.rooms.D11.route, MazeOneData)
    :bindToGridRoom("D11")
    :addPathGuide()
  self.m1C11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.C11, MazeOneData.rooms.C11.route, MazeOneData)
    :bindToGridRoom("C11")
    :addPathGuide()
  self.m1B11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B11, MazeOneData.rooms.B11.route, MazeOneData)
    :bindToGridRoom("B11")
    :addPathGuide()
  self.m1A11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.A11, MazeOneData.rooms.A11.route, MazeOneData)
    :bindToGridRoom("A11")
    :addPathGuide()
  self.m1A12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.A12, MazeOneData.rooms.A12.route, MazeOneData)
    :bindToGridRoom("A12")
    :addPathGuide()
  self.m1A13AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.A13, MazeOneData.rooms.A13.routeAfterPuzzle, MazeOneData)
      :addPathGuide()
  self.m1A12AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.A12, MazeOneData.rooms.A12.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("A12")
      :addPathGuide()
  self.m1A11AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.A11, MazeOneData.rooms.A11.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("A11")
      :addPathGuide()
  self.m1B11AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.B11, MazeOneData.rooms.B11.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("B11")
      :addPathGuide()
  self.m1B12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B12, MazeOneData.rooms.B12.route, MazeOneData)
    :bindToGridRoom("B12")
    :addPathGuide()
  self.m1B13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B13, MazeOneData.rooms.B13.route, MazeOneData)
    :bindToGridRoom("B13")
    :addPathGuide()
  self.m1B14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B14, MazeOneData.rooms.B14.route, MazeOneData)
    :bindToGridRoom("B14")
    :addPathGuide()
  self.m1B15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.B15, MazeOneData.rooms.B15.route, MazeOneData)
    :bindToGridRoom("B15")
    :addPathGuide()
  self.m1C15RoomRoute = MazeRouteStep:new(
    self,
    "Go through the options or skip the interaction by clicking in an open area or hitting escape. Continue through the maze afterwards.",
    MazeOneData.rooms.C15,
    MazeOneData.rooms.C15.route,
    MazeOneData
  )
    :bindToGridRoom("C15")
    :addPathGuide()
  self.m1D15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D15, MazeOneData.rooms.D15.route, MazeOneData)
    :bindToGridRoom("D15")
    :addPathGuide()
  self.m1E15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.E15, MazeOneData.rooms.E15.route, MazeOneData)
    :bindToGridRoom("E15")
    :addPathGuide()
  self.m1F15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.F15, MazeOneData.rooms.F15.route, MazeOneData)
    :bindToGridRoom("F15")
    :addPathGuide()
  self.m1F14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.F14, MazeOneData.rooms.F14.route, MazeOneData)
    :bindToGridRoom("F14")
    :addPathGuide()
  self.m1F13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.F13, MazeOneData.rooms.F13.route, MazeOneData)
    :bindToGridRoom("F13")
    :addPathGuide()
  self.m1E13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.E13, MazeOneData.rooms.E13.route, MazeOneData)
    :bindToGridRoom("E13")
    :addPathGuide()
  self.m1D13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.D13, MazeOneData.rooms.D13.route, MazeOneData)
    :bindToGridRoom("D13")
    :addPathGuide()
  self.m1C13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.C13, MazeOneData.rooms.C13.route, MazeOneData)
    :bindToGridRoom("C13")
    :addPathGuide()
  self.m1C12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.C12, MazeOneData.rooms.C12.route, MazeOneData)
    :bindToGridRoom("C12")
    :addPathGuide()
  self.m1D12RoomRoute =
    MazeRouteStep
      :new(self, "Cross the stepping stone and continue through the maze.", MazeOneData.rooms.D12, MazeOneData.rooms.D12.route, MazeOneData)
      :bindToGridRoom("D12")
      :addPathGuide()
  self.m1E12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.E12, MazeOneData.rooms.E12.route, MazeOneData)
    :bindToGridRoom("E12")
    :addPathGuide()
  self.m1F12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.F12, MazeOneData.rooms.F12.route, MazeOneData)
    :bindToGridRoom("F12")
    :addPathGuide()
  self.m1G12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.G12, MazeOneData.rooms.G12.route, MazeOneData)
    :bindToGridRoom("G12")
    :addPathGuide()
  self.m1G11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.G11, MazeOneData.rooms.G11.route, MazeOneData)
    :bindToGridRoom("G11")
    :addPathGuide()
  self.m1G10RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.G10, MazeOneData.rooms.G10.route, MazeOneData)
    :bindToGridRoom("G10")
    :addPathGuide()
  self.m1G09RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.G09, MazeOneData.rooms.G09.route, MazeOneData)
    :bindToGridRoom("G09")
    :addPathGuide()
  self.m1F09RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.F09, MazeOneData.rooms.F09.route, MazeOneData)
    :bindToGridRoom("F09")
    :addPathGuide()
  self.m1F10RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.F10, MazeOneData.rooms.F10.route, MazeOneData)
    :bindToGridRoom("F10")
    :addPathGuide()
  self.m1E10RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.E10, MazeOneData.rooms.E10.route, MazeOneData)
    :bindToGridRoom("E10")
    :addPathGuide()
  self.m1E09RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M1E09DOOR_LOC)
    :addRoute(MazeOneData.rooms.E09.route)
    :addPathGuide()
    :addCoords(M1E09DOOR_LOC)
    :hideArrow()
  self.m1E08RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.E08, MazeOneData.rooms.E08.route, MazeOneData)
    :bindToGridRoom("E08")
    :addPathGuide()
  self.m1E07RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.E07, MazeOneData.rooms.E07.route, MazeOneData)
    :bindToGridRoom("E07")
    :addPathGuide()
  self.m1E06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.E06, MazeOneData.rooms.E06.route, MazeOneData)
    :bindToGridRoom("E06")
    :addPathGuide()
  self.m1F06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.F06, MazeOneData.rooms.F06.route, MazeOneData)
    :bindToGridRoom("F06")
    :addPathGuide()
  self.m1G06RoomRoute =
    MazeRouteStep
      :new(self, "Cross the stepping stone and continue through the maze.", MazeOneData.rooms.G06, MazeOneData.rooms.G06.route, MazeOneData)
      :bindToGridRoom("G06")
      :addPathGuide()
  self.m1H06RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M1H06DOOR_LOC)
    :addRoute(MazeOneData.rooms.H06.route)
    :addPathGuide()
    :addCoords(M1H06DOOR_LOC)
    :hideArrow()
  self.m1I06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.I06, MazeOneData.rooms.I06.route, MazeOneData)
    :bindToGridRoom("I06")
    :addPathGuide()
  self.m1J06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J06, MazeOneData.rooms.J06.route, MazeOneData)
    :bindToGridRoom("J06")
    :addPathGuide()
  self.m1J05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J05, MazeOneData.rooms.J05.route, MazeOneData)
    :bindToGridRoom("J05")
    :addPathGuide()
  self.m1J04RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J04, MazeOneData.rooms.J04.route, MazeOneData)
    :bindToGridRoom("J04")
    :addPathGuide()
  self.m1J03RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J03, MazeOneData.rooms.J03.route, MazeOneData)
    :bindToGridRoom("J03")
    :addPathGuide()
  self.m1J02RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J02, MazeOneData.rooms.J02.route, MazeOneData)
    :bindToGridRoom("J02")
    :addPathGuide()
  self.m1I02RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M1I02DOOR_LOC)
    :addRoute(MazeOneData.rooms.I02.route)
    :addPathGuide()
    :addCoords(M1I02DOOR_LOC)
    :hideArrow()
  self.m1H02RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.H02, MazeOneData.rooms.H02.route, MazeOneData)
    :bindToGridRoom("H02")
    :addPathGuide()
  self.m1G02RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.G02, MazeOneData.rooms.G02.route, MazeOneData)
    :bindToGridRoom("G02")
    :addPathGuide()
  self.m1G01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.G01, MazeOneData.rooms.G01.route, MazeOneData)
    :bindToGridRoom("G01")
    :addPathGuide()
  self.m1H01RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M1H01DOOR_LOC)
    :addRoute(MazeOneData.rooms.H01.route)
    :addPathGuide()
    :addCoords(M1H01DOOR_LOC)
    :hideArrow()
  self.m1I01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.I01, MazeOneData.rooms.I01.route, MazeOneData)
    :bindToGridRoom("I01")
    :addPathGuide()
  self.m1J01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J01, MazeOneData.rooms.J01.route, MazeOneData)
    :bindToGridRoom("J01")
    :addPathGuide()
  self.m1K01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K01, MazeOneData.rooms.K01.route, MazeOneData)
    :bindToGridRoom("K01")
    :addPathGuide()
  self.m1K02RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K02, MazeOneData.rooms.K02.route, MazeOneData)
    :bindToGridRoom("K02")
    :addPathGuide()
  self.m1K03RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K03, MazeOneData.rooms.K03.route, MazeOneData)
    :bindToGridRoom("K03")
    :addPathGuide()
  self.m1L03RoomRoute =
    MazeRouteStep
      :new(self, "Cross the stepping stone and continue through the maze.", MazeOneData.rooms.L03, MazeOneData.rooms.L03.route, MazeOneData)
      :bindToGridRoom("L03")
      :addPathGuide()
  self.m1M03RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M03, MazeOneData.rooms.M03.route, MazeOneData)
    :bindToGridRoom("M03")
    :addPathGuide()
  self.m1N03RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N03, MazeOneData.rooms.N03.route, MazeOneData)
    :bindToGridRoom("N03")
    :addPathGuide()
  self.m1N04RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N04, MazeOneData.rooms.N04.route, MazeOneData)
    :bindToGridRoom("N04")
    :addPathGuide()
  self.m1N05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N05, MazeOneData.rooms.N05.route, MazeOneData)
    :bindToGridRoom("N05")
    :addPathGuide()
  self.m1N06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N06, MazeOneData.rooms.N06.route, MazeOneData)
    :bindToGridRoom("N06")
    :addPathGuide()
  self.m1N07RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N07, MazeOneData.rooms.N07.route, MazeOneData)
    :bindToGridRoom("N07")
    :addPathGuide()
  self.m1O07RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.O07, MazeOneData.rooms.O07.route, MazeOneData)
    :bindToGridRoom("O07")
    :addPathGuide()
  self.m1O06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.O06, MazeOneData.rooms.O06.route, MazeOneData)
    :bindToGridRoom("O06")
    :addPathGuide()

  self.m1O05AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.O05, MazeOneData.rooms.O05.routeAfterPuzzle, MazeOneData)
      :addPathGuide()
  self.m1O06AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.O06, MazeOneData.rooms.O06.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("O06", MazeOneData.rooms.O06.entranceLandingAfterPuzzle, MazeOneData.rooms.O06.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1O07AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.O07, MazeOneData.rooms.O07.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("O07", MazeOneData.rooms.O07.entranceLandingAfterPuzzle, MazeOneData.rooms.O07.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1N07AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.N07, MazeOneData.rooms.N07.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("N07", MazeOneData.rooms.N07.entranceLandingAfterPuzzle, MazeOneData.rooms.N07.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1N06AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.N06, MazeOneData.rooms.N06.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("N06", MazeOneData.rooms.N06.entranceLandingAfterPuzzle, MazeOneData.rooms.N06.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1M06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M06, MazeOneData.rooms.M06.route, MazeOneData)
    :bindToGridRoom("M06")
    :addPathGuide()
  self.m1L06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.L06, MazeOneData.rooms.L06.route, MazeOneData)
    :bindToGridRoom("L06")
    :addPathGuide()
  self.m1L05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.L05, MazeOneData.rooms.L05.route, MazeOneData)
    :bindToGridRoom("L05")
    :addPathGuide()
  self.m1K05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K05, MazeOneData.rooms.K05.route, MazeOneData)
    :bindToGridRoom("K05")
    :addPathGuide()
  self.m1K06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K06, MazeOneData.rooms.K06.route, MazeOneData)
    :bindToGridRoom("K06")
    :addPathGuide()
  self.m1K07RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K07, MazeOneData.rooms.K07.route, MazeOneData)
    :bindToGridRoom("K07")
    :addPathGuide()
  self.m1K08RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K08, MazeOneData.rooms.K08.route, MazeOneData)
    :bindToGridRoom("K08")
    :addPathGuide()
  self.m1J08RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J08, MazeOneData.rooms.J08.route, MazeOneData)
    :bindToGridRoom("J08")
    :addPathGuide()
  self.m1I08RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M1I08DOOR_LOC)
    :addRoute(MazeOneData.rooms.I08.route)
    :addPathGuide()
    :addCoords(M1I08DOOR_LOC)
    :hideArrow()
  self.m1H08RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M1H08DOOR_LOC)
    :addRoute(MazeOneData.rooms.H08.route)
    :addPathGuide()
    :addCoords(M1H08DOOR_LOC)
    :hideArrow()
  self.m1H09RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.H09, MazeOneData.rooms.H09.route, MazeOneData)
    :bindToGridRoom("H09")
    :addPathGuide()
  self.m1H10RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M1H10DOOR_LOC)
    :addRoute(MazeOneData.rooms.H10.route)
    :addPathGuide()
    :addCoords(M1H10DOOR_LOC)
    :hideArrow()
  self.m1I10RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.I10, MazeOneData.rooms.I10.route, MazeOneData)
    :bindToGridRoom("I10")
    :addPathGuide()
  self.m1J10RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J10, MazeOneData.rooms.J10.route, MazeOneData)
    :bindToGridRoom("J10")
    :addPathGuide()
  self.m1K10RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K10, MazeOneData.rooms.K10.route, MazeOneData)
    :bindToGridRoom("K10")
    :addPathGuide()
  self.m1K11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K11, MazeOneData.rooms.K11.route, MazeOneData)
    :bindToGridRoom("K11")
    :addPathGuide()
  self.m1K12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K12, MazeOneData.rooms.K12.route, MazeOneData)
    :bindToGridRoom("K12")
    :addPathGuide()
  self.m1J12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J12, MazeOneData.rooms.J12.route, MazeOneData)
    :bindToGridRoom("J12")
    :addPathGuide()
  self.m1J11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J11, MazeOneData.rooms.J11.route, MazeOneData)
    :bindToGridRoom("J11")
    :addPathGuide()
  self.m1I11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.I11, MazeOneData.rooms.I11.route, MazeOneData)
    :bindToGridRoom("I11")
    :addPathGuide()
  self.m1I12RoomRoute = MazeRouteStep:new(
    self,
    "Go through the options or skip the interaction by clicking in an open area or hitting escape. Continue through the maze afterwards.",
    MazeOneData.rooms.I12,
    MazeOneData.rooms.I12.route,
    MazeOneData
  )
    :bindToGridRoom("I12")
    :addPathGuide()
  self.m1I13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.I13, MazeOneData.rooms.I13.route, MazeOneData)
    :bindToGridRoom("I13")
    :addPathGuide()
  self.m1J13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.J13, MazeOneData.rooms.J13.route, MazeOneData)
    :bindToGridRoom("J13")
    :addPathGuide()
  self.m1K13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K13, MazeOneData.rooms.K13.route, MazeOneData)
    :bindToGridRoom("K13")
    :addPathGuide()
  self.m1L13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.L13, MazeOneData.rooms.L13.route, MazeOneData)
    :bindToGridRoom("L13")
    :addPathGuide()
  self.m1M13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M13, MazeOneData.rooms.M13.route, MazeOneData)
    :bindToGridRoom("M13")
    :addPathGuide()
  self.m1M12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M12, MazeOneData.rooms.M12.route, MazeOneData)
    :bindToGridRoom("M12")
    :addPathGuide()
  self.m1M11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M11, MazeOneData.rooms.M11.route, MazeOneData)
    :bindToGridRoom("M11")
    :addPathGuide()
  self.m1N11RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N11, MazeOneData.rooms.N11.route, MazeOneData)
    :bindToGridRoom("N11")
    :addPathGuide()
  self.m1N12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N12, MazeOneData.rooms.N12.route, MazeOneData)
    :bindToGridRoom("N12")
    :addPathGuide()
  self.m1N13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N13, MazeOneData.rooms.N13.route, MazeOneData)
    :bindToGridRoom("N13")
    :addPathGuide()
  self.m1O13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.O13, MazeOneData.rooms.O13.route, MazeOneData)
    :bindToGridRoom("O13")
    :addPathGuide()
  self.m1O14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.O14, MazeOneData.rooms.O14.route, MazeOneData)
    :bindToGridRoom("O14")
    :addPathGuide()
  self.m1P14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.P14, MazeOneData.rooms.P14.route, MazeOneData)
    :bindToGridRoom("P14")
    :addPathGuide()
  self.m1P13RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.P13, MazeOneData.rooms.P13.route, MazeOneData)
    :bindToGridRoom("P13")
    :addPathGuide()
  self.m1P12RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.P12, MazeOneData.rooms.P12.route, MazeOneData)
    :bindToGridRoom("P12")
    :addPathGuide()
  self.m1O12AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.O12, MazeOneData.rooms.O12.routeAfterPuzzle, MazeOneData)
      :addPathGuide()
  self.m1P12AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.P12, MazeOneData.rooms.P12.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("P12", MazeOneData.rooms.P12.entranceLandingAfterPuzzle, MazeOneData.rooms.P12.returnLandingAfterPuzzle)
      :addPathGuide()
  -- Manual path-guide demonstration using the P13 source-template coordinates.
  self.m1P13AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.P13, MazeOneData.rooms.P13.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("P13", MazeOneData.rooms.P13.entranceLandingAfterPuzzle, MazeOneData.rooms.P13.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1P14AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.P14, MazeOneData.rooms.P14.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("P14", MazeOneData.rooms.P14.entranceLandingAfterPuzzle, MazeOneData.rooms.P14.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1O14AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.O14, MazeOneData.rooms.O14.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("O14", MazeOneData.rooms.O14.entranceLandingAfterPuzzle, MazeOneData.rooms.O14.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1O13AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.O13, MazeOneData.rooms.O13.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("O13", MazeOneData.rooms.O13.entranceLandingAfterPuzzle, MazeOneData.rooms.O13.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1N13AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeOneData.rooms.N13, MazeOneData.rooms.N13.routeAfterPuzzle, MazeOneData)
      :bindToGridRoom("N13", MazeOneData.rooms.N13.entranceLandingAfterPuzzle, MazeOneData.rooms.N13.returnLandingAfterPuzzle)
      :addPathGuide()
  self.m1N14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N14, MazeOneData.rooms.N14.route, MazeOneData)
    :bindToGridRoom("N14")
    :addPathGuide()
  self.m1M14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M14, MazeOneData.rooms.M14.route, MazeOneData)
    :bindToGridRoom("M14")
    :addPathGuide()
  self.m1L14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.L14, MazeOneData.rooms.L14.route, MazeOneData)
    :bindToGridRoom("L14")
    :addPathGuide()
  self.m1K14RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K14, MazeOneData.rooms.K14.route, MazeOneData)
    :bindToGridRoom("K14")
    :addPathGuide()
  self.m1K15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K15, MazeOneData.rooms.K15.route, MazeOneData)
    :bindToGridRoom("K15")
    :addPathGuide()
  self.m1K16RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.K16, MazeOneData.rooms.K16.route, MazeOneData)
    :bindToGridRoom("K16")
    :addPathGuide()
  self.m1L16RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.L16, MazeOneData.rooms.L16.route, MazeOneData)
    :bindToGridRoom("L16")
    :addPathGuide()
  self.m1M16RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M16, MazeOneData.rooms.M16.route, MazeOneData)
    :bindToGridRoom("M16")
    :addPathGuide()
  self.m1M15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.M15, MazeOneData.rooms.M15.route, MazeOneData)
    :bindToGridRoom("M15")
    :addPathGuide()
  self.m1N15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.N15, MazeOneData.rooms.N15.route, MazeOneData)
    :bindToGridRoom("N15")
    :addPathGuide()
  self.m1O15RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.O15, MazeOneData.rooms.O15.route, MazeOneData)
    :bindToGridRoom("O15")
    :addPathGuide()
  self.m1O16RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeOneData.rooms.O16, MazeOneData.rooms.O16.route, MazeOneData)
    :bindToGridRoom("O16")
    :addPathGuide()
  self.m1P16RoomRoute = LocStep:new(self, "Enter the Big Swirly Portal.", MAZEPORTAL, M1P16PORTAL_LOC)
    :addRoute(MazeOneData.rooms.P16.route)
    :addPathGuide()
    :addCoords(M1P16PORTAL_LOC)
    :hideArrow()

  self:setupPuzzleSteps()

  self.navigateThroughMaze:addSubSteps(
    self.reenterMaze,
    self.m1A01RoomRoute,
    self.m1A02RoomRoute,
    self.m1A03RoomRoute,
    self.m1A04RoomRoute,
    self.m1A05RoomRoute,
    self.m1A06RoomRoute,
    self.m1A07RoomRoute,
    self.m1B07RoomRoute,
    self.m1C07RoomRoute,
    self.m1C06RoomRoute,
    self.m1B06RoomRoute,
    self.m1B05RoomRoute,
    self.c05Puzzle,
    self.m1C05AfterPuzzleRoute,
    self.m1B05AfterPuzzleRoute,
    self.m1B04RoomRoute,
    self.m1C04RoomRoute,
    self.m1D04RoomRoute,
    self.m1D05RoomRoute,
    self.m1D06RoomRoute,
    self.m1D07RoomRoute,
    self.m1D08RoomRoute,
    self.m1D09RoomRoute,
    self.m1D10RoomRoute,
    self.m1D11RoomRoute,
    self.m1C11RoomRoute,
    self.m1B11RoomRoute,
    self.m1A11RoomRoute,
    self.m1A12RoomRoute,
    self.a13Puzzle,
    self.m1A12AfterPuzzleRoute,
    self.m1A11AfterPuzzleRoute,
    self.m1B11AfterPuzzleRoute,
    self.m1B12RoomRoute,
    self.m1B13RoomRoute,
    self.m1B14RoomRoute,
    self.m1B15RoomRoute,
    self.m1C15RoomRoute,
    self.m1D15RoomRoute,
    self.m1E15RoomRoute,
    self.m1F15RoomRoute,
    self.m1F14RoomRoute,
    self.m1F13RoomRoute,
    self.m1E13RoomRoute,
    self.m1D13RoomRoute,
    self.m1C13RoomRoute,
    self.m1C12RoomRoute,
    self.m1D12RoomRoute,
    self.m1E12RoomRoute,
    self.m1F12RoomRoute,
    self.m1G12RoomRoute,
    self.m1G11RoomRoute,
    self.m1G10RoomRoute,
    self.m1G09RoomRoute,
    self.m1F09RoomRoute,
    self.m1F10RoomRoute,
    self.m1E10RoomRoute,
    self.m1E09RoomRoute,
    self.m1E08RoomRoute,
    self.m1E07RoomRoute,
    self.m1E06RoomRoute,
    self.m1F06RoomRoute,
    self.m1G06RoomRoute,
    self.m1H06RoomRoute,
    self.m1I06RoomRoute,
    self.m1J06RoomRoute,
    self.m1J05RoomRoute,
    self.m1J04RoomRoute,
    self.m1J03RoomRoute,
    self.m1J02RoomRoute,
    self.m1I02RoomRoute,
    self.m1H02RoomRoute,
    self.m1G02RoomRoute,
    self.m1G01RoomRoute,
    self.m1H01RoomRoute,
    self.m1I01RoomRoute,
    self.m1J01RoomRoute,
    self.m1K01RoomRoute,
    self.m1K02RoomRoute,
    self.m1K03RoomRoute,
    self.m1L03RoomRoute,
    self.m1M03RoomRoute,
    self.m1N03RoomRoute,
    self.m1N04RoomRoute,
    self.m1N05RoomRoute,
    self.m1N06RoomRoute,
    self.m1N07RoomRoute,
    self.m1O07RoomRoute,
    self.m1O06RoomRoute,
    self.o05Puzzle,
    self.m1O06AfterPuzzleRoute,
    self.m1O07AfterPuzzleRoute,
    self.m1N07AfterPuzzleRoute,
    self.m1N06AfterPuzzleRoute,
    self.m1M06RoomRoute,
    self.m1L06RoomRoute,
    self.m1L05RoomRoute,
    self.m1K05RoomRoute,
    self.m1K06RoomRoute,
    self.m1K07RoomRoute,
    self.m1K08RoomRoute,
    self.m1J08RoomRoute,
    self.m1I08RoomRoute,
    self.m1H08RoomRoute,
    self.m1H09RoomRoute,
    self.m1H10RoomRoute,
    self.m1I10RoomRoute,
    self.m1J10RoomRoute,
    self.m1K10RoomRoute,
    self.m1K11RoomRoute,
    self.m1K12RoomRoute,
    self.m1J12RoomRoute,
    self.m1J11RoomRoute,
    self.m1I11RoomRoute,
    self.m1I12RoomRoute,
    self.m1I13RoomRoute,
    self.m1J13RoomRoute,
    self.m1K13RoomRoute,
    self.m1L13RoomRoute,
    self.m1M13RoomRoute,
    self.m1M12RoomRoute,
    self.m1M11RoomRoute,
    self.m1N11RoomRoute,
    self.m1N12RoomRoute,
    self.m1N13RoomRoute,
    self.m1O13RoomRoute,
    self.m1O14RoomRoute,
    self.m1P14RoomRoute,
    self.m1P13RoomRoute,
    self.m1P12RoomRoute,
    self.O12Puzzle,
    self.m1O12AfterPuzzleRoute,
    self.m1P12AfterPuzzleRoute,
    self.m1P13AfterPuzzleRoute,
    self.m1P14AfterPuzzleRoute,
    self.m1O14AfterPuzzleRoute,
    self.m1O13AfterPuzzleRoute,
    self.m1N13AfterPuzzleRoute,
    self.m1N14RoomRoute,
    self.m1M14RoomRoute,
    self.m1L14RoomRoute,
    self.m1K14RoomRoute,
    self.m1K15RoomRoute,
    self.m1K16RoomRoute,
    self.m1L16RoomRoute,
    self.m1M16RoomRoute,
    self.m1M15RoomRoute,
    self.m1N15RoomRoute,
    self.m1O15RoomRoute,
    self.m1O16RoomRoute,
    self.m1P16RoomRoute
  )

  local allGodsInvited =
    Logic.AND(self.serenInvited, self.saradominInvited, self.armadylInvited, self.zamorakInvited, self.icthlarinInvited)

  -- Only the active maze stage should poll room and puzzle requirements.
  -- Reverse travel order: later rooms and completed return routes take priority.
  self.mazeOneSteps = ConditionalStep:new(self, self.navigateThroughMaze)
    :addStep(self.inM1P16, self.m1P16RoomRoute)
    :addStep(self.inM1O16, self.m1O16RoomRoute)
    :addStep(self.inM1O15, self.m1O15RoomRoute)
    :addStep(self.inM1N15, self.m1N15RoomRoute)
    :addStep(self.inM1M15, self.m1M15RoomRoute)
    :addStep(self.inM1M16, self.m1M16RoomRoute)
    :addStep(self.inM1L16, self.m1L16RoomRoute)
    :addStep(self.inM1K16, self.m1K16RoomRoute)
    :addStep(self.inM1K15, self.m1K15RoomRoute)
    :addStep(self.inM1K14, self.m1K14RoomRoute)
    :addStep(self.inM1L14, self.m1L14RoomRoute)
    :addStep(self.inM1M14, self.m1M14RoomRoute)
    :addStep(self.inM1N14, self.m1N14RoomRoute)
    :addStep(Logic.AND(self.inM1N13, self.fourthPuzzleSolved), self.m1N13AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1O13, self.fourthPuzzleSolved), self.m1O13AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1O14, self.fourthPuzzleSolved), self.m1O14AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1P14, self.fourthPuzzleSolved), self.m1P14AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1P13, self.fourthPuzzleSolved), self.m1P13AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1P12, self.fourthPuzzleSolved), self.m1P12AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1O12, self.fourthPuzzleSolved), self.m1O12AfterPuzzleRoute)
    :addStep(self.inM1O12, self.O12Puzzle)
    :addStep(self.inM1P12, self.m1P12RoomRoute)
    :addStep(self.inM1P13, self.m1P13RoomRoute)
    :addStep(self.inM1P14, self.m1P14RoomRoute)
    :addStep(self.inM1O14, self.m1O14RoomRoute)
    :addStep(self.inM1O13, self.m1O13RoomRoute)
    :addStep(self.inM1N13, self.m1N13RoomRoute)
    :addStep(self.inM1N12, self.m1N12RoomRoute)
    :addStep(self.inM1N11, self.m1N11RoomRoute)
    :addStep(self.inM1M11, self.m1M11RoomRoute)
    :addStep(self.inM1M12, self.m1M12RoomRoute)
    :addStep(self.inM1M13, self.m1M13RoomRoute)
    :addStep(self.inM1L13, self.m1L13RoomRoute)
    :addStep(self.inM1K13, self.m1K13RoomRoute)
    :addStep(self.inM1J13, self.m1J13RoomRoute)
    :addStep(self.inM1I13, self.m1I13RoomRoute)
    :addStep(self.inM1I12, self.m1I12RoomRoute)
    :addStep(self.inM1I11, self.m1I11RoomRoute)
    :addStep(self.inM1J11, self.m1J11RoomRoute)
    :addStep(self.inM1J12, self.m1J12RoomRoute)
    :addStep(self.inM1K12, self.m1K12RoomRoute)
    :addStep(self.inM1K11, self.m1K11RoomRoute)
    :addStep(self.inM1K10, self.m1K10RoomRoute)
    :addStep(self.inM1J10, self.m1J10RoomRoute)
    :addStep(self.inM1I10, self.m1I10RoomRoute)
    :addStep(self.inM1H10, self.m1H10RoomRoute)
    :addStep(self.inM1H09, self.m1H09RoomRoute)
    :addStep(self.inM1H08, self.m1H08RoomRoute)
    :addStep(self.inM1I08, self.m1I08RoomRoute)
    :addStep(self.inM1J08, self.m1J08RoomRoute)
    :addStep(self.inM1K08, self.m1K08RoomRoute)
    :addStep(self.inM1K07, self.m1K07RoomRoute)
    :addStep(self.inM1K06, self.m1K06RoomRoute)
    :addStep(self.inM1K05, self.m1K05RoomRoute)
    :addStep(self.inM1L05, self.m1L05RoomRoute)
    :addStep(self.inM1L06, self.m1L06RoomRoute)
    :addStep(self.inM1M06, self.m1M06RoomRoute)
    :addStep(Logic.AND(self.inM1N06, self.thirdPuzzleSolved), self.m1N06AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1N07, self.thirdPuzzleSolved), self.m1N07AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1O07, self.thirdPuzzleSolved), self.m1O07AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1O06, self.thirdPuzzleSolved), self.m1O06AfterPuzzleRoute)
    :addStep(self.inM1O05, self.o05Puzzle)
    :addStep(self.inM1O06, self.m1O06RoomRoute)
    :addStep(self.inM1O07, self.m1O07RoomRoute)
    :addStep(self.inM1N07, self.m1N07RoomRoute)
    :addStep(self.inM1N06, self.m1N06RoomRoute)
    :addStep(self.inM1N05, self.m1N05RoomRoute)
    :addStep(self.inM1N04, self.m1N04RoomRoute)
    :addStep(self.inM1N03, self.m1N03RoomRoute)
    :addStep(self.inM1M03, self.m1M03RoomRoute)
    :addStep(self.inM1L03, self.m1L03RoomRoute)
    :addStep(self.inM1K03, self.m1K03RoomRoute)
    :addStep(self.inM1K02, self.m1K02RoomRoute)
    :addStep(self.inM1K01, self.m1K01RoomRoute)
    :addStep(self.inM1J01, self.m1J01RoomRoute)
    :addStep(self.inM1I01, self.m1I01RoomRoute)
    :addStep(self.inM1H01, self.m1H01RoomRoute)
    :addStep(self.inM1G01, self.m1G01RoomRoute)
    :addStep(self.inM1G02, self.m1G02RoomRoute)
    :addStep(self.inM1H02, self.m1H02RoomRoute)
    :addStep(self.inM1I02, self.m1I02RoomRoute)
    :addStep(self.inM1J02, self.m1J02RoomRoute)
    :addStep(self.inM1J03, self.m1J03RoomRoute)
    :addStep(self.inM1J04, self.m1J04RoomRoute)
    :addStep(self.inM1J05, self.m1J05RoomRoute)
    :addStep(self.inM1J06, self.m1J06RoomRoute)
    :addStep(self.inM1I06, self.m1I06RoomRoute)
    :addStep(self.inM1H06, self.m1H06RoomRoute)
    :addStep(self.inM1G06, self.m1G06RoomRoute)
    :addStep(self.inM1F06, self.m1F06RoomRoute)
    :addStep(self.inM1E06, self.m1E06RoomRoute)
    :addStep(self.inM1E07, self.m1E07RoomRoute)
    :addStep(self.inM1E08, self.m1E08RoomRoute)
    :addStep(self.inM1E09, self.m1E09RoomRoute)
    :addStep(self.inM1E10, self.m1E10RoomRoute)
    :addStep(self.inM1F10, self.m1F10RoomRoute)
    :addStep(self.inM1F09, self.m1F09RoomRoute)
    :addStep(self.inM1G09, self.m1G09RoomRoute)
    :addStep(self.inM1G10, self.m1G10RoomRoute)
    :addStep(self.inM1G11, self.m1G11RoomRoute)
    :addStep(self.inM1G12, self.m1G12RoomRoute)
    :addStep(self.inM1F12, self.m1F12RoomRoute)
    :addStep(self.inM1E12, self.m1E12RoomRoute)
    :addStep(self.inM1D12, self.m1D12RoomRoute)
    :addStep(self.inM1C12, self.m1C12RoomRoute)
    :addStep(self.inM1C13, self.m1C13RoomRoute)
    :addStep(self.inM1D13, self.m1D13RoomRoute)
    :addStep(self.inM1E13, self.m1E13RoomRoute)
    :addStep(self.inM1F13, self.m1F13RoomRoute)
    :addStep(self.inM1F14, self.m1F14RoomRoute)
    :addStep(self.inM1F15, self.m1F15RoomRoute)
    :addStep(self.inM1E15, self.m1E15RoomRoute)
    :addStep(self.inM1D15, self.m1D15RoomRoute)
    :addStep(self.inM1C15, self.m1C15RoomRoute)
    :addStep(self.inM1B15, self.m1B15RoomRoute)
    :addStep(self.inM1B14, self.m1B14RoomRoute)
    :addStep(self.inM1B13, self.m1B13RoomRoute)
    :addStep(self.inM1B12, self.m1B12RoomRoute)
    :addStep(Logic.AND(self.inM1B11, self.secondPuzzleSolved), self.m1B11AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1A11, self.secondPuzzleSolved), self.m1A11AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1A12, self.secondPuzzleSolved), self.m1A12AfterPuzzleRoute)
    :addStep(self.inM1A13, self.a13Puzzle)
    :addStep(self.inM1A12, self.m1A12RoomRoute)
    :addStep(self.inM1A11, self.m1A11RoomRoute)
    :addStep(self.inM1B11, self.m1B11RoomRoute)
    :addStep(self.inM1C11, self.m1C11RoomRoute)
    :addStep(self.inM1D11, self.m1D11RoomRoute)
    :addStep(self.inM1D10, self.m1D10RoomRoute)
    :addStep(self.inM1D09, self.m1D09RoomRoute)
    :addStep(self.inM1D08, self.m1D08RoomRoute)
    :addStep(self.inM1D07, self.m1D07RoomRoute)
    :addStep(self.inM1D06, self.m1D06RoomRoute)
    :addStep(self.inM1D05, self.m1D05RoomRoute)
    :addStep(self.inM1D04, self.m1D04RoomRoute)
    :addStep(self.inM1C04, self.m1C04RoomRoute)
    :addStep(self.inM1B04, self.m1B04RoomRoute)
    :addStep(Logic.AND(self.inM1B05, self.firstPuzzleSolved), self.m1B05AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM1C05, self.firstPuzzleSolved), self.m1C05AfterPuzzleRoute)
    :addStep(self.inM1C05, self.c05Puzzle)
    :addStep(self.inM1B05, self.m1B05RoomRoute)
    :addStep(self.inM1B06, self.m1B06RoomRoute)
    :addStep(self.inM1C06, self.m1C06RoomRoute)
    :addStep(self.inM1C07, self.m1C07RoomRoute)
    :addStep(self.inM1B07, self.m1B07RoomRoute)
    :addStep(self.inM1A07, self.m1A07RoomRoute)
    :addStep(self.inM1A06, self.m1A06RoomRoute)
    :addStep(self.inM1A05, self.m1A05RoomRoute)
    :addStep(self.inM1A04, self.m1A04RoomRoute)
    :addStep(self.inM1A03, self.m1A03RoomRoute)
    :addStep(self.inM1A02, self.m1A02RoomRoute)
    :addStep(self.inM1A01, self.m1A01RoomRoute)

  -- QUEST_ENDGAME 40 -> 45

  self.navigateThroughMazeTwo = DetailedStep:new(self, "Navigate through the maze.")
  self.reenterMazeTwo = NpcStep:new(
    self,
    "Talk to Relomia outside the Heart encampment to re-enter the second maze.",
    RELOMIA_HEART,
    RELOMIA_HEART_LOC,
    self.noFollower
  ):addDialogStep("Yes")
  self.ejectEntourage = DetailedStep:new(self, "Continue Sliske's dialogue and choose whose entourage to eject if asked.")
    :setAllowInCutscene(true)
    :addDialogStep(
      "Armadyl",
      "Saradomin",
      "Seren",
      "Zamorak",
      "[More]",
      "Zaros",
      "Myself",
      "I have Icthlarin, let him out of here!",
      "You'll be ok.",
      "Get out of here.",
      "Good boy.",
      "Oops, my mistake.",
      "[Previous options]"
    )
  self.m2A01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.A01, MazeTwoData.rooms.A01.route, MazeTwoData)
    :bindToGridRoom("A01")
    :addPathGuide()
  self.m2B01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.B01, MazeTwoData.rooms.B01.route, MazeTwoData)
    :bindToGridRoom("B01")
    :addPathGuide()
  self.m2C01RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.C01, MazeTwoData.rooms.C01.route, MazeTwoData)
    :bindToGridRoom("C01")
    :addPathGuide()
  self.m2C02RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.C02, MazeTwoData.rooms.C02.route, MazeTwoData)
    :bindToGridRoom("C02")
    :addPathGuide()
  self.m2C03RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.C03, MazeTwoData.rooms.C03.route, MazeTwoData)
    :bindToGridRoom("C03")
    :addPathGuide()
  self.m2C04RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.C04, MazeTwoData.rooms.C04.route, MazeTwoData)
    :bindToGridRoom("C04")
    :addPathGuide()
  self.m2B04RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.B04, MazeTwoData.rooms.B04.route, MazeTwoData)
    :bindToGridRoom("B04")
    :addPathGuide()
  self.m2B05RoomRoute = MazeRouteStep:new(
    self,
    "Go through the options or skip the interaction by clicking in an open area or hitting escape. Continue through the maze afterwards.",
    MazeTwoData.rooms.B05,
    MazeTwoData.rooms.B05.route,
    MazeTwoData
  )
    :bindToGridRoom("B05")
    :addPathGuide()
  self.m2C05RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.C05, MazeTwoData.rooms.C05.route, MazeTwoData)
    :bindToGridRoom("C05")
    :addPathGuide()
  self.m2C06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.C06, MazeTwoData.rooms.C06.route, MazeTwoData)
    :bindToGridRoom("C06")
    :addPathGuide()
  self.m2D06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.D06, MazeTwoData.rooms.D06.route, MazeTwoData)
    :bindToGridRoom("D06")
    :addPathGuide()
  self.m2E06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.E06, MazeTwoData.rooms.E06.route, MazeTwoData)
    :bindToGridRoom("E06")
    :addPathGuide()
  self.m2F06RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.F06, MazeTwoData.rooms.F06.route, MazeTwoData)
    :bindToGridRoom("F06")
    :addPathGuide()
  self.m2F07RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.F07, MazeTwoData.rooms.F07.route, MazeTwoData)
    :bindToGridRoom("F07")
    :addPathGuide()
  self.m2F08RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2F08DOOR_LOC)
    :addRoute(MazeTwoData.rooms.F08.route)
    :addPathGuide()
    :addCoords(M2F08DOOR_LOC)
    :hideArrow()
  self.m2F09RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.F09, MazeTwoData.rooms.F09.route, MazeTwoData)
    :bindToGridRoom("F09")
    :addPathGuide()
  self.m2E09RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2E09DOOR_LOC)
    :addRoute(MazeTwoData.rooms.E09.route)
    :addPathGuide()
    :addCoords(M2E09DOOR_LOC)
    :hideArrow()
  self.m2E08RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.E08, MazeTwoData.rooms.E08.route, MazeTwoData)
    :bindToGridRoom("E08")
    :addPathGuide()
  self.m2D08RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.D08, MazeTwoData.rooms.D08.route, MazeTwoData)
    :bindToGridRoom("D08")
    :addPathGuide()
  self.m2C08RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2C08DOOR_LOC)
    :addRoute(MazeTwoData.rooms.C08.route)
    :addPathGuide()
    :addCoords(M2C08DOOR_LOC)
    :hideArrow()
  self.m2C09RoomRoute = MazeRouteStep
    :new(self, "Navigate through the maze.", MazeTwoData.rooms.C09, MazeTwoData.rooms.C09.route, MazeTwoData)
    :bindToGridRoom("C09")
    :addPathGuide()
  self.m2C10AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.C10, MazeTwoData.rooms.C10.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2C09AfterPuzzleRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2C09DOOR_LOC)
    :addRoute(MazeTwoData.rooms.C09.routeAfterPuzzle)
    :addPathGuide()
    :addCoords(M2C09DOOR_LOC)
    :hideArrow()
  self.m2C08AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.C08, MazeTwoData.rooms.C08.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2D08AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.D08, MazeTwoData.rooms.D08.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2E08AfterPuzzleRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2E08DOOR_LOC)
    :addRoute(MazeTwoData.rooms.E08.routeAfterPuzzle)
    :addPathGuide()
    :addCoords(M2E08DOOR_LOC)
    :hideArrow()
  self.m2E09AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.E09, MazeTwoData.rooms.E09.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2D09RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.D09, MazeTwoData.rooms.D09.route, MazeTwoData):addPathGuide()
  self.m2D10RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.D10, MazeTwoData.rooms.D10.route, MazeTwoData):addPathGuide()
  self.m2D11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.D11, MazeTwoData.rooms.D11.route, MazeTwoData):addPathGuide()
  self.m2C11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.C11, MazeTwoData.rooms.C11.route, MazeTwoData):addPathGuide()
  self.m2B11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.B11, MazeTwoData.rooms.B11.route, MazeTwoData):addPathGuide()
  self.m2B10RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.B10, MazeTwoData.rooms.B10.route, MazeTwoData):addPathGuide()
  self.m2B09RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.B09, MazeTwoData.rooms.B09.route, MazeTwoData):addPathGuide()
  self.m2A09RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.A09, MazeTwoData.rooms.A09.route, MazeTwoData):addPathGuide()
  self.m2A10RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.A10, MazeTwoData.rooms.A10.route, MazeTwoData):addPathGuide()
  self.m2A11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.A11, MazeTwoData.rooms.A11.route, MazeTwoData):addPathGuide()
  self.m2A12RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.A12, MazeTwoData.rooms.A12.route, MazeTwoData):addPathGuide()
  self.m2A13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.A13, MazeTwoData.rooms.A13.route, MazeTwoData):addPathGuide()
  self.m2A14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.A14, MazeTwoData.rooms.A14.route, MazeTwoData):addPathGuide()
  self.m2A15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.A15, MazeTwoData.rooms.A15.route, MazeTwoData):addPathGuide()
  self.m2B15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.B15, MazeTwoData.rooms.B15.route, MazeTwoData):addPathGuide()
  self.m2C15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.C15, MazeTwoData.rooms.C15.route, MazeTwoData):addPathGuide()
  self.m2D15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.D15, MazeTwoData.rooms.D15.route, MazeTwoData):addPathGuide()
  self.m2D14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.D14, MazeTwoData.rooms.D14.route, MazeTwoData):addPathGuide()
  self.m2E14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.E14, MazeTwoData.rooms.E14.route, MazeTwoData):addPathGuide()
  self.m2E15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.E15, MazeTwoData.rooms.E15.route, MazeTwoData):addPathGuide()
  self.m2F15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.F15, MazeTwoData.rooms.F15.route, MazeTwoData):addPathGuide()
  self.m2F14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.F14, MazeTwoData.rooms.F14.route, MazeTwoData):addPathGuide()
  self.m2F13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.F13, MazeTwoData.rooms.F13.route, MazeTwoData):addPathGuide()
  self.m2G13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.G13, MazeTwoData.rooms.G13.route, MazeTwoData):addPathGuide()
  self.m2G14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.G14, MazeTwoData.rooms.G14.route, MazeTwoData):addPathGuide()
  self.m2G15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.G15, MazeTwoData.rooms.G15.route, MazeTwoData):addPathGuide()
  self.m2H15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.H15, MazeTwoData.rooms.H15.route, MazeTwoData):addPathGuide()
  self.m2H14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.H14, MazeTwoData.rooms.H14.route, MazeTwoData):addPathGuide()
  self.m2H13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.H13, MazeTwoData.rooms.H13.route, MazeTwoData):addPathGuide()
  self.m2H12RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2H12DOOR_LOC)
    :addRoute(MazeTwoData.rooms.H12.route)
    :addPathGuide()
    :addCoords(M2H12DOOR_LOC)
    :hideArrow()
  self.m2I12RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.I12, MazeTwoData.rooms.I12.route, MazeTwoData):addPathGuide()
  self.m2J12RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.J12, MazeTwoData.rooms.J12.route, MazeTwoData):addPathGuide()
  self.m2J11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.J11, MazeTwoData.rooms.J11.route, MazeTwoData):addPathGuide()
  self.m2J10RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.J10, MazeTwoData.rooms.J10.route, MazeTwoData):addPathGuide()
  self.m2K10RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K10, MazeTwoData.rooms.K10.route, MazeTwoData):addPathGuide()
  self.m2K11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K11, MazeTwoData.rooms.K11.route, MazeTwoData):addPathGuide()

  self.m2K12AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K12, MazeTwoData.rooms.K12.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2K11AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K11, MazeTwoData.rooms.K11.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2K10AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K10, MazeTwoData.rooms.K10.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2J10AfterPuzzleRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.J10, MazeTwoData.rooms.J10.routeAfterPuzzle, MazeTwoData)
      :addPathGuide()
  self.m2J09RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2J09DOOR_LOC)
    :addRoute(MazeTwoData.rooms.J09.route)
    :addPathGuide()
    :addCoords(M2J09DOOR_LOC)
    :hideArrow()
  self.m2J08RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.J08, MazeTwoData.rooms.J08.route, MazeTwoData):addPathGuide()
  self.m2K08RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K08, MazeTwoData.rooms.K08.route, MazeTwoData):addPathGuide()
  self.m2L08RoomRoute = LocStep:new(self, "Enter the door.", MAZEDOOR, M2L08DOOR_LOC)
    :addRoute(MazeTwoData.rooms.L08.route)
    :addPathGuide()
    :addCoords(M2L08DOOR_LOC)
    :hideArrow()
  self.m2L09RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.L09, MazeTwoData.rooms.L09.route, MazeTwoData):addPathGuide()
  self.m2L10RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.L10, MazeTwoData.rooms.L10.route, MazeTwoData):addPathGuide()
  self.m2L11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.L11, MazeTwoData.rooms.L11.route, MazeTwoData):addPathGuide()
  self.m2L12RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.L12, MazeTwoData.rooms.L12.route, MazeTwoData):addPathGuide()
  self.m2L13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.L13, MazeTwoData.rooms.L13.route, MazeTwoData):addPathGuide()
  self.m2K13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K13, MazeTwoData.rooms.K13.route, MazeTwoData):addPathGuide()
  self.m2K14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.K14, MazeTwoData.rooms.K14.route, MazeTwoData):addPathGuide()
  self.m2L14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.L14, MazeTwoData.rooms.L14.route, MazeTwoData):addPathGuide()
  self.m2M14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.M14, MazeTwoData.rooms.M14.route, MazeTwoData):addPathGuide()
  self.m2M13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.M13, MazeTwoData.rooms.M13.route, MazeTwoData):addPathGuide()
  self.m2M12RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.M12, MazeTwoData.rooms.M12.route, MazeTwoData):addPathGuide()
  self.m2M11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.M11, MazeTwoData.rooms.M11.route, MazeTwoData):addPathGuide()
  self.m2N11RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.N11, MazeTwoData.rooms.N11.route, MazeTwoData):addPathGuide()
  self.m2N12RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.N12, MazeTwoData.rooms.N12.route, MazeTwoData):addPathGuide()
  self.m2N13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.N13, MazeTwoData.rooms.N13.route, MazeTwoData):addPathGuide()
  self.m2O13RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.O13, MazeTwoData.rooms.O13.route, MazeTwoData):addPathGuide()
  self.m2O14RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.O14, MazeTwoData.rooms.O14.route, MazeTwoData):addPathGuide()
  self.m2O15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.O15, MazeTwoData.rooms.O15.route, MazeTwoData):addPathGuide()
  self.m2N15RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.N15, MazeTwoData.rooms.N15.route, MazeTwoData):addPathGuide()
  self.m2N16RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.N16, MazeTwoData.rooms.N16.route, MazeTwoData):addPathGuide()
  self.m2O16RoomRoute =
    MazeRouteStep:new(self, "Navigate through the maze.", MazeTwoData.rooms.O16, MazeTwoData.rooms.O16.route, MazeTwoData):addPathGuide()
  self.m2P16RoomRoute = LocStep:new(self, "Climb the steps.", STAIRSTORACE, STAIRSTORACE_LOC)
    :addRoute(MazeTwoData.rooms.P16.route)
    :addPathGuide()
    :addCoords(STAIRSTORACE_LOC)
    :hideArrow()

  -- QUEST_ENDGAME 45 -> 60

  self.race = DetailedStep:new(self, "Complete the race.")
  self.completeRace = DetailedStep:new(self, "Go through the race or just click out of the dialogue and wait for your opponent to win.")
  self.reenterRace = NpcStep
    :new(self, "Talk to Relomia outside the Heart encampment to re-enter the race.", RELOMIA_HEART, RELOMIA_HEART_LOC)
    :addDialogStep("Yes")
  self.race:addSubSteps(self.reenterRace, self.completeRace)

  self.touchStoneOfJas = LocStep:new(self, "Touch the Stone of Jas to finish the race.", STONE_OF_JAS, STONE_OF_JAS_LOC)
    :addCoords(STONE_OF_JAS_LOC)

  self.raceSteps = ConditionalStep:new(self, self.completeRace)
    :addStep(self.needsRaceReentry, self.reenterRace)
    :addStep(Logic.AND(self.racePhase, self.readyToTouchStone), self.touchStoneOfJas)
  self.raceObstacleSteps = {}
  for i, coord in ipairs(RACE_OBSTACLE_LOCS) do
    local step = LocStep
      :new(self, "Cross the highlighted obstacle to continue the race or let your opponent win.", RACE_OBSTACLE_IDS[i], coord)
      :addCoords(coord)
    self.raceObstacleSteps[i] = step

    self.race:addSubSteps(step)
  end
  for i, step in ipairs(self.raceObstacleSteps) do
    local done = self.raceChoiceDone[i]
    if done then
      self.raceSteps:addStep(Logic.AND(self.inRaceObstacleZones[i], done), self.raceObstacleSteps[i + 1] or self.completeRace)
    end
    self.raceSteps:addStep(self.inRaceObstacleZones[i], step)
  end

  self.race:addSubSteps(self.touchStoneOfJas)

  -- QUEST_ENDGAME 60 -> 65

  self.postRace = NpcStep
    :new(self, "Speak with Sliske after the race and choose any dialogue options.", SLISKE_POST_RACE, SLISKE_POST_RACE_LOC)
    :addDialogStep(
      "Yes! The stone is mine!",
      "Gods, fear me now!",
      "[Say nothing]",
      "I won't let you do that Sliske!",
      "See reason Sliske.",
      "I'm with you Sliske!",
      "I will rule Gielinor!",
      "I would be a kind and gentle ruler.",
      "I would rule with an iron fist!",
      "I will destroy the gods!",
      "I will heal Gielinor.",
      "I will seal it away!",
      "[More]",
      "I will destroy the world!",
      "I will give it to...",
      "Armadyl",
      "Saradomin",
      "Seren",
      "Zamorak",
      "Zaros",
      "Sliske",
      "The Godless",
      "Icthlarin",
      "Death",
      "Brassica Prime",
      "Marimbo",
      "Lord Raven",
      "I don't know",
      "Fine, enemies it is!",
      "But we have so much in common!",
      "But I thought you loved me!"
    )

  self.returnToPostRace = NpcStep:new(
    self,
    "Talk to Relomia outside the Heart encampment to return and speak with Sliske after the race.",
    RELOMIA_HEART,
    RELOMIA_HEART_LOC
  ):addDialogStep("Yes")
  self.postRace:addSubSteps(self.returnToPostRace)

  self.postRaceSteps = ConditionalStep:new(self, self.postRace):addStep(self.needsPostRaceReentry, self.returnToPostRace)

  -- QUEST_ENDGAME 60 -> 85

  self.finalBattle = DetailedStep
    :new(
      self,
      "Defeat the wights, Nomad, Gregorovic, Linza and Sliske. Bring combat supplies and a familiar; deaths are unsafe, but each wave saves your progress."
    )
    :addRequirements(self.combatGear)

  self.reenterFight =
    NpcStep:new(self, "Bring combat gear, then talk to Relomia to re-enter the fight.", RELOMIA_HEART, RELOMIA_HEART_LOC, self.combatGear)
      :addDialogStep("Yes")

  self.phase1Fight = NpcStep:exact(
    self,
    "Kill all the wights to fill the bar; move away from exploding unstable wights.",
    WAVE_ONE_WIGHTS,
    WIGHT_FOOTSOLDIER_LOC
  )

  -- QUEST_ENDGAME 85 -> 90

  self.phase2Fight = NpcStep:exact(self, "Kill Nomad, Gregorovic and Linza the Disgraced.", {
    id.NPC.QUEST_ENDGAME_NOMAD,
    id.NPC.QUEST_ENDGAME_NOMAD_CLONE,
    id.NPC.QUEST_ENDGAME_GREG,
    id.NPC.QUEST_ENDGAME_GREG_CLONE,
    id.NPC.QUEST_ENDGAME_LINZA,
  })

  -- QUEST_ENDGAME 90 -> 95

  self.phase3Fight = NpcStep:new(
    self,
    "Bring Sliske down to 10,000 health using Protect or Deflect Magic. Move away from shadow pits and use Freedom if bound.",
    SLISKE_FIGHT,
    SLISKE_FIGHT_LOC
  )

  self.destroyPowerSource = NpcStep:exact(
    self,
    "Destroy the power source in the centre of the arena. Avoid the shadow portals that appear.",
    SLISKE_POWER_SOURCE,
    SLISKE_POWER_SOURCE_LOC
  )

  self.fightSliskeAfterPowerSource = NpcStep:new(
    self,
    "Bring Sliske down to 10,000 health using Protect or Deflect Magic. Move away from shadow pits and use Freedom if bound.",
    SLISKE_FIGHT,
    SLISKE_FIGHT_LOC
  )

  self.enterSliskeRift = LocStep:parent(
    self,
    "Enter one of the large rifts. Avoid lightning across the arena by moving to the west or east side if necessary.",
    SLISKE_RIFT,
    SLISKE_RIFT_LOC
  ):allowMultipleHighlights()

  self.fightSliskeAfterRift = NpcStep:new(
    self,
    "Bring Sliske down to 10,000 health using Protect or Deflect Magic. Move away from shadow pits and use Freedom if bound.",
    SLISKE_FIGHT,
    SLISKE_FIGHT_LOC
  )

  self.climbSliskeRock = LocStep:parent(self, "Climb the rock formation in front of Sliske.", SLISKE_ROCK, SLISKE_ROCK_LOC)

  self.fightSliskeAfterRock = NpcStep:new(
    self,
    "Bring Sliske down to 10,000 health using Protect or Deflect Magic. Move away from shadow pits and use Freedom if bound.",
    SLISKE_FIGHT,
    SLISKE_FIGHT_LOC
  )

  self.returnToJas = NpcStep:new(self, "Talk to Relomia outside the Heart encampment to return to Jas.", RELOMIA_HEART, RELOMIA_HEART_LOC)
    :addDialogStep("Yes")

  self.speakToJas =
    DetailedStep:new(self, "Watch the cutscene and speak with Jas. Do not insult Jas."):setAllowInCutscene(true):addDialogStep(
      "Explain what?",
      "Can I ask about...",
      "Don't tell me what to do!",
      "He endangered the world.",
      "Yes.",
      "No.",
      "Depends on the mortal.",
      "He left me no choice.",
      "Sometimes.",
      "It was fun.",
      "What will you ask Jas?",
      "Why are we here?",
      "What are the elder gods?",
      "What are the other Elder Artefacts?",
      "Zaros",
      "Seren",
      "The gods",
      "The dragonkin",
      "The Stone of Jas",
      "Are you Ravensworn?",
      "Why?",
      "What do you think of..."
    )

  self.returnToEpilogue =
    NpcStep:new(self, "Talk to Relomia outside the Heart encampment to resume the closing conversations.", RELOMIA_HEART, RELOMIA_HEART_LOC)
      :addDialogStep("Yes")

  self.closingConversations =
    DetailedStep
      :new(self, "Speak with Linza, then Armadyl or Saradomin if present, followed by Seren and Icthlarin. Choose any dialogue options.")
      :setAllowInCutscene(true)
      :addDialogStep(
        "You're still a wight?",
        "I didn't do it for you.",
        "You're welcome.",
        "Humbling.",
        "Terrifying.",
        "Boring.",
        "It would have been a good world.",
        "There are better ways to create a Utopia.",
        "You would have abused the power.",
        "Where's Zaros?",
        "[Tell Seren]",
        "[Don't tell Seren]",
        "[Tell Seren about your conversation with Jas]",
        "Yeah, it was...interesting.",
        "It's ok.",
        "You were a burden.",
        "I heard Sliske laughing",
        "I heard nothing"
      )

  self.finishQuest =
    NpcStep:new(self, "Return to Relomia in Draynor Village and tell her about Sliske to complete the quest.", RELOMIA, RELOMIA_LOC)
      :setAllowInCutscene(true)
      :addDialogStep("Sliske's Endgame.", "[Gentle approach]", "[Tell her]", "[Lie]", "[Cruel approach]", "[Nonchalant approach]")
      :addTele(Lodestone.DraynorVillage)

  self.finishSliskeFight = NpcStep:new(
    self,
    "Defeat Sliske one final time. You have unlimited life points and adrenaline, with ability cooldowns halved; use Onslaught if unlocked.",
    SLISKE_WEAKENED,
    SLISKE_WEAKENED_LOC
  )

  self.finalBattle:addSubSteps(
    self.reenterFight,
    self.phase1Fight,
    self.phase2Fight,
    self.phase3Fight,
    self.destroyPowerSource,
    self.fightSliskeAfterPowerSource,
    self.enterSliskeRift,
    self.fightSliskeAfterRift,
    self.climbSliskeRock,
    self.fightSliskeAfterRock,
    self.finishSliskeFight
  )

  self.finalBattleSteps = ConditionalStep
    :new(self, self.finalBattle)
    :addStep(self.sliskeFinalFightPhase, self.finishSliskeFight)
    -- Recommend power source, rift, then rock, skipping any already completed.
    :addStep(
      Logic.AND(self.sliskeFightPhaseThree, self.sliskePowerSourceActive),
      self.destroyPowerSource
    )
    :addStep(Logic.AND(self.sliskeFightPhaseThree, self.sliskeRiftActive), self.enterSliskeRift)
    :addStep(Logic.AND(self.sliskeFightPhaseThree, self.sliskeRockActive), self.climbSliskeRock)
    :addStep(Logic.AND(self.sliskeFightPhaseThree, self.sliskeAfterAllMechanics), self.fightSliskeAfterRock)
    :addStep(Logic.AND(self.sliskeFightPhaseThree, self.sliskeAfterSecondMechanic), self.fightSliskeAfterRift)
    :addStep(Logic.AND(self.sliskeFightPhaseThree, self.sliskeAfterFirstMechanic), self.fightSliskeAfterPowerSource)
    :addStep(self.sliskeFightPhaseThree, self.phase3Fight)
    :addStep(self.sliskeFightPhaseTwo, self.phase2Fight)
    :addStep(Logic.AND(self.wightFightersPresent, self.sliskeFightPhaseOne), self.phase1Fight)

  self.navigateThroughMazeTwo:addSubSteps(
    self.reenterMazeTwo,
    self.ejectEntourage,
    self.m2A01RoomRoute,
    self.m2B01RoomRoute,
    self.m2C01RoomRoute,
    self.m2C02RoomRoute,
    self.m2C03RoomRoute,
    self.m2C04RoomRoute,
    self.m2B04RoomRoute,
    self.m2B05RoomRoute,
    self.m2C05RoomRoute,
    self.m2C06RoomRoute,
    self.m2D06RoomRoute,
    self.m2E06RoomRoute,
    self.m2F06RoomRoute,
    self.m2F07RoomRoute,
    self.m2F08RoomRoute,
    self.m2F09RoomRoute,
    self.m2E09RoomRoute,
    self.m2E08RoomRoute,
    self.m2D08RoomRoute,
    self.m2C08RoomRoute,
    self.m2C09RoomRoute,
    self.m2C10Puzzle,
    self.m2C10AfterPuzzleRoute,
    self.m2C09AfterPuzzleRoute,
    self.m2C08AfterPuzzleRoute,
    self.m2D08AfterPuzzleRoute,
    self.m2E08AfterPuzzleRoute,
    self.m2E09AfterPuzzleRoute,
    self.m2D09RoomRoute,
    self.m2D10RoomRoute,
    self.m2D11RoomRoute,
    self.m2C11RoomRoute,
    self.m2B11RoomRoute,
    self.m2B10RoomRoute,
    self.m2B09RoomRoute,
    self.m2A09RoomRoute,
    self.m2A10RoomRoute,
    self.m2A11RoomRoute,
    self.m2A12RoomRoute,
    self.m2A13RoomRoute,
    self.m2A14RoomRoute,
    self.m2A15RoomRoute,
    self.m2B15RoomRoute,
    self.m2C15RoomRoute,
    self.m2D15RoomRoute,
    self.m2D14RoomRoute,
    self.m2E14RoomRoute,
    self.m2E15RoomRoute,
    self.m2F15RoomRoute,
    self.m2F14RoomRoute,
    self.m2F13RoomRoute,
    self.m2G13RoomRoute,
    self.m2G14RoomRoute,
    self.m2G15RoomRoute,
    self.m2H15RoomRoute,
    self.m2H14RoomRoute,
    self.m2H13RoomRoute,
    self.m2H12RoomRoute,
    self.m2I12RoomRoute,
    self.m2J12RoomRoute,
    self.m2J11RoomRoute,
    self.m2J10RoomRoute,
    self.m2K10RoomRoute,
    self.m2K11RoomRoute,
    self.m2K12Puzzle,
    self.m2K12AfterPuzzleRoute,
    self.m2K11AfterPuzzleRoute,
    self.m2K10AfterPuzzleRoute,
    self.m2J10AfterPuzzleRoute,
    self.m2J09RoomRoute,
    self.m2J08RoomRoute,
    self.m2K08RoomRoute,
    self.m2L08RoomRoute,
    self.m2L09RoomRoute,
    self.m2L10RoomRoute,
    self.m2L11RoomRoute,
    self.m2L12RoomRoute,
    self.m2L13RoomRoute,
    self.m2K13RoomRoute,
    self.m2K14RoomRoute,
    self.m2L14RoomRoute,
    self.m2M14RoomRoute,
    self.m2M13RoomRoute,
    self.m2M12RoomRoute,
    self.m2M11RoomRoute,
    self.m2N11RoomRoute,
    self.m2N12RoomRoute,
    self.m2N13RoomRoute,
    self.m2O13RoomRoute,
    self.m2O14RoomRoute,
    self.m2O15RoomRoute,
    self.m2N15RoomRoute,
    self.m2N16RoomRoute,
    self.m2O16RoomRoute,
    self.m2P16RoomRoute
  )

  -- Routes up to doors and maze exits are visible on approach, but
  -- never link beyond the interaction. Keep puzzle-return routes distinct.
  for _, entry in ipairs({
    { self.m1D08RoomRoute, MazeOneData, "D08" },
    { self.m1E09RoomRoute, MazeOneData, "E09" },
    { self.m1H06RoomRoute, MazeOneData, "H06" },
    { self.m1I02RoomRoute, MazeOneData, "I02" },
    { self.m1H01RoomRoute, MazeOneData, "H01" },
    { self.m1I08RoomRoute, MazeOneData, "I08" },
    { self.m1H08RoomRoute, MazeOneData, "H08" },
    { self.m1H10RoomRoute, MazeOneData, "H10" },
    { self.m1P16RoomRoute, MazeOneData, "P16" },
    { self.m2F08RoomRoute, MazeTwoData, "F08" },
    { self.m2E09RoomRoute, MazeTwoData, "E09" },
    { self.m2C08RoomRoute, MazeTwoData, "C08" },
    { self.m2C09AfterPuzzleRoute, MazeTwoData, "C09", true },
    { self.m2E08AfterPuzzleRoute, MazeTwoData, "E08", true },
    { self.m2H12RoomRoute, MazeTwoData, "H12" },
    { self.m2J09RoomRoute, MazeTwoData, "J09" },
    { self.m2L08RoomRoute, MazeTwoData, "L08" },
    { self.m2P16RoomRoute, MazeTwoData, "P16" },
  }) do
    local step, data, roomId, returning = table.unpack(entry)
    ---@cast step MazeDoorStep
    local room = data.rooms[roomId]
    step:showRouteEndsOnMinimap()
    step.mazePreview = MazeRouteStep:new(self, step.text[1], room, returning and room.routeAfterPuzzle or room.route, data --[[@as table]])
      :addPathGuide()
  end

  MazeRouteStep.linkPreviews(self.navigateThroughMaze)
  MazeRouteStep.linkPreviews(self.navigateThroughMazeTwo)

  self.mazeTwoSteps = ConditionalStep:new(self, self.navigateThroughMazeTwo)
    :addStep(self.inM2P16, self.m2P16RoomRoute)
    :addStep(self.inM2O16, self.m2O16RoomRoute)
    :addStep(self.inM2N16, self.m2N16RoomRoute)
    :addStep(self.inM2N15, self.m2N15RoomRoute)
    :addStep(self.inM2O15, self.m2O15RoomRoute)
    :addStep(self.inM2O14, self.m2O14RoomRoute)
    :addStep(self.inM2O13, self.m2O13RoomRoute)
    :addStep(self.inM2N13, self.m2N13RoomRoute)
    :addStep(self.inM2N12, self.m2N12RoomRoute)
    :addStep(self.inM2N11, self.m2N11RoomRoute)
    :addStep(self.inM2M11, self.m2M11RoomRoute)
    :addStep(self.inM2M12, self.m2M12RoomRoute)
    :addStep(self.inM2M13, self.m2M13RoomRoute)
    :addStep(self.inM2M14, self.m2M14RoomRoute)
    :addStep(self.inM2L14, self.m2L14RoomRoute)
    :addStep(self.inM2K14, self.m2K14RoomRoute)
    :addStep(self.inM2K13, self.m2K13RoomRoute)
    :addStep(self.inM2L13, self.m2L13RoomRoute)
    :addStep(self.inM2L12, self.m2L12RoomRoute)
    :addStep(self.inM2L11, self.m2L11RoomRoute)
    :addStep(self.inM2L10, self.m2L10RoomRoute)
    :addStep(self.inM2L09, self.m2L09RoomRoute)
    :addStep(self.inM2L08, self.m2L08RoomRoute)
    :addStep(self.inM2K08, self.m2K08RoomRoute)
    :addStep(self.inM2J08, self.m2J08RoomRoute)
    :addStep(self.inM2J09, self.m2J09RoomRoute)
    :addStep(Logic.AND(self.inM2J10, self.sixthPuzzleSolved), self.m2J10AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2K10, self.sixthPuzzleSolved), self.m2K10AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2K11, self.sixthPuzzleSolved), self.m2K11AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2K12, self.sixthPuzzleSolved), self.m2K12AfterPuzzleRoute)
    :addStep(self.inM2K12, self.m2K12Puzzle)
    :addStep(self.inM2K11, self.m2K11RoomRoute)
    :addStep(self.inM2K10, self.m2K10RoomRoute)
    :addStep(self.inM2J10, self.m2J10RoomRoute)
    :addStep(self.inM2J11, self.m2J11RoomRoute)
    :addStep(self.inM2J12, self.m2J12RoomRoute)
    :addStep(self.inM2I12, self.m2I12RoomRoute)
    :addStep(self.inM2H12, self.m2H12RoomRoute)
    :addStep(self.inM2H13, self.m2H13RoomRoute)
    :addStep(self.inM2H14, self.m2H14RoomRoute)
    :addStep(self.inM2H15, self.m2H15RoomRoute)
    :addStep(self.inM2G15, self.m2G15RoomRoute)
    :addStep(self.inM2G14, self.m2G14RoomRoute)
    :addStep(self.inM2G13, self.m2G13RoomRoute)
    :addStep(self.inM2F13, self.m2F13RoomRoute)
    :addStep(self.inM2F14, self.m2F14RoomRoute)
    :addStep(self.inM2F15, self.m2F15RoomRoute)
    :addStep(self.inM2E15, self.m2E15RoomRoute)
    :addStep(self.inM2E14, self.m2E14RoomRoute)
    :addStep(self.inM2D14, self.m2D14RoomRoute)
    :addStep(self.inM2D15, self.m2D15RoomRoute)
    :addStep(self.inM2C15, self.m2C15RoomRoute)
    :addStep(self.inM2B15, self.m2B15RoomRoute)
    :addStep(self.inM2A15, self.m2A15RoomRoute)
    :addStep(self.inM2A14, self.m2A14RoomRoute)
    :addStep(self.inM2A13, self.m2A13RoomRoute)
    :addStep(self.inM2A12, self.m2A12RoomRoute)
    :addStep(self.inM2A11, self.m2A11RoomRoute)
    :addStep(self.inM2A10, self.m2A10RoomRoute)
    :addStep(self.inM2A09, self.m2A09RoomRoute)
    :addStep(self.inM2B09, self.m2B09RoomRoute)
    :addStep(self.inM2B10, self.m2B10RoomRoute)
    :addStep(self.inM2B11, self.m2B11RoomRoute)
    :addStep(self.inM2C11, self.m2C11RoomRoute)
    :addStep(self.inM2D11, self.m2D11RoomRoute)
    :addStep(self.inM2D10, self.m2D10RoomRoute)
    :addStep(self.inM2D09, self.m2D09RoomRoute)
    :addStep(Logic.AND(self.inM2E09, self.fifthPuzzleSolved), self.m2E09AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2E08, self.fifthPuzzleSolved), self.m2E08AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2D08, self.fifthPuzzleSolved), self.m2D08AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2C08, self.fifthPuzzleSolved), self.m2C08AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2C09, self.fifthPuzzleSolved), self.m2C09AfterPuzzleRoute)
    :addStep(Logic.AND(self.inM2C10, self.fifthPuzzleSolved), self.m2C10AfterPuzzleRoute)
    :addStep(self.inM2C10, self.m2C10Puzzle)
    :addStep(self.inM2C09, self.m2C09RoomRoute)
    :addStep(self.inM2C08, self.m2C08RoomRoute)
    :addStep(self.inM2D08, self.m2D08RoomRoute)
    :addStep(self.inM2E08, self.m2E08RoomRoute)
    :addStep(self.inM2E09, self.m2E09RoomRoute)
    :addStep(self.inM2F09, self.m2F09RoomRoute)
    :addStep(self.inM2F08, self.m2F08RoomRoute)
    :addStep(self.inM2F07, self.m2F07RoomRoute)
    :addStep(self.inM2F06, self.m2F06RoomRoute)
    :addStep(self.inM2E06, self.m2E06RoomRoute)
    :addStep(self.inM2D06, self.m2D06RoomRoute)
    :addStep(self.inM2C06, self.m2C06RoomRoute)
    :addStep(self.inM2C05, self.m2C05RoomRoute)
    :addStep(self.inM2B05, self.m2B05RoomRoute)
    :addStep(self.inM2B04, self.m2B04RoomRoute)
    :addStep(self.inM2C04, self.m2C04RoomRoute)
    :addStep(self.inM2C03, self.m2C03RoomRoute)
    :addStep(self.inM2C02, self.m2C02RoomRoute)
    :addStep(self.inM2C01, self.m2C01RoomRoute)
    :addStep(self.inM2B01, self.m2B01RoomRoute)
    :addStep(Logic.AND(self.inM2A01, self.mazeTwoEntranceDialogue), self.ejectEntourage)
    :addStep(self.inM2A01, self.m2A01RoomRoute)

  self.speakToGods = ConditionalStep:new(self, self.speakToRelomia)
    :addStep(self.endgameEndPhase, self.finishQuest)
    :addStep(self.needsEpilogueReentry, self.returnToEpilogue)
    :addStep(self.epiloguePhase, self.closingConversations)
    :addStep(self.needsJasReentry, self.returnToJas)
    :addStep(self.jasConversationPhase, self.speakToJas)
    :addStep(self.needsRaceReentry, self.reenterRace)
    :addStep(Logic.AND(self.racePhase, self.readyToTouchStone), self.touchStoneOfJas)
    :addStep(self.needsPostRaceReentry, self.returnToPostRace)
    :addStep(self.needsMazeTwoReentry, self.reenterMazeTwo)
    :addStep(self.needsMazeReentry, self.reenterMaze)
    :addStep(self.needsFightReentry, self.reenterFight)
    :addStep(self.inFinalBattle, self.finalBattleSteps)
    :addStep(Logic.AND(self.postRacePhase, self.inPostRace), self.postRaceSteps)
    :addStep(Logic.OR(self.racePhase, self.inRace), self.raceSteps)
    :addStep(self.inMazeOne, self.mazeOneSteps)
    :addStep(self.inMazeTwo, self.mazeTwoSteps)
    :addStep(Logic.AND(self.inNomadArena, self.nomadInFight), self.killNomadOne)
    :addStep(self.chooseStoneOptionDialog, self.chooseStoneOption)
    :addStep(Logic.AND(self.nomadFightChatOne, self.inNomadFightCutscene), self.chooseKerapacOption)
    :addStep(Logic.AND(self.nomadFightChatOne, Logic.NOT(self.inNomadFightCutscene)), self.speakToRelomiaHeart)
    :addStep(self.allInvitationsDone, self.speakToRelomiaHeart)
    :addStep(Logic.AND(self.invitationPhase, allGodsInvited), self.speakToRelomia)
    :addStep(Logic.AND(Logic.NOT(self.icthlarinInvited), self.inDeathsOffice), self.speakToIcthlarin)
    :addStep(Logic.AND(Logic.NOT(self.zamorakInvited), self.inZamorakHideoutZone), self.speakToZamorakHideout)
    :addStep(Logic.AND(Logic.NOT(self.armadylInvited), self.inArmadylSecondFloor), self.speakToArmadyl)
    :addStep(Logic.AND(Logic.NOT(self.armadylInvited), self.inArmadylFirstFloor), self.enterArmadylStairs)
    :addStep(Logic.AND(Logic.NOT(self.saradominInvited), self.inFaladorSecondFloor), self.speakToSaradomin)
    :addStep(Logic.AND(Logic.NOT(self.saradominInvited), self.inFaladorFirstFloor), self.climbSecondStairs)
    :addStep(Logic.AND(Logic.NOT(self.serenInvited), self.inTowerOfVoicesZone), self.speakToSeren)
    :addStep(Logic.NOT(self.serenInvited), self.goToTowerOfVoices)
    :addStep(Logic.NOT(self.saradominInvited), self.climbFirstLadder)
    :addStep(Logic.NOT(self.armadylInvited), self.enterArmadylTower)
    :addStep(Logic.NOT(self.zamorakInvited), self.prepareCommDevice)
    :addStep(Logic.NOT(self.icthlarinInvited), self.enterDeathsOffice)
end

function SliskesEndgame:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.speakToGods,
  }
end

function SliskesEndgame:getRequiredItems() return self.itemReqs end

function SliskesEndgame:getRecommendedItems() return self.itemRecs end

function SliskesEndgame:getSkillRequirements() return self.skillReqs end

function SliskesEndgame:getCombatRequirements() return self.combatReqs end

function SliskesEndgame:getSections()
  return {
    Section:new("Gathering the party", {
      self.startQuest,
      self.goToTowerOfVoices,
      self.speakToSaradomin,
      self.speakToArmadyl,
      self.speakToZamorakHideout,
      self.speakToIcthlarin,
      self.speakToRelomia,
    }),
    Section:new("The final member", {
      self.speakToRelomiaHeart,
      self.killNomadOne,
    }),
    Section:new("Maze and puzzles", {
      self.navigateThroughMaze,
    }),
    Section:new("Second maze", {
      self.navigateThroughMazeTwo,
    }),
    Section:new("Reaching the stone", {
      self.race,
      self.postRace,
    }),
    Section:new("The final battle", {
      self.finalBattle,
    }),
    Section:new("Meeting Jas", {
      self.returnToJas,
      self.speakToJas,
    }),
    Section:new("At the surface", {
      self.returnToEpilogue,
      self.closingConversations,
    }),
    Section:new("Endgame's end", {
      self.finishQuest,
    }),
  }
end

function SliskesEndgame:getRewards()
  return {
    Reward:questPoints(3),
    Reward:new("Tiny Sliske bobblehead pet"),
    Reward:new("Five stone-touched lamps, giving 250,000 experience each on a skill of at least 85 (125,000 experience on elite skills)"),
    Reward:new("A hunter's Catalyst fragment, which resets several hunter traps if they fail to catch any prey."),
    Reward:new("A runecrafter's Catalyst fragment, which halves the degradation rate of runecrafting pouches."),
    Reward:new(
      "A farmer's Catalyst fragment, which allows the player to cure diseased herbs for free while also providing Farming experience and Herblore experience in the form of shadow-infused herbs."
    ),
    Reward:new("The Ring of Whispers that gives a bonus to gathering skills."),
    Reward:new("The Necklace of Shadows that stops familiars draining Summoning points after they have initially been summoned."),
    Reward:new(
      "A set effect of a manifested knowledge randomly spawning and providing bonus experience when all three items (after combining the Catalyst fragments into the combined Catalyst fragment) are worn."
    ),
    Reward:new("The Agent of the Eldest outfit after replaying the quest the first time"),
    Reward:new("A medium prismatic lamp after replaying the quest"),
  }
end

return SliskesEndgame
