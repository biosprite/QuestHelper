--[[To reset:
!setvar QUEST_DM_VAR_1 0
!setvar QUEST_DM_VAR_2 0
!setvar QUEST_DM_TEMP_VAR_1 0
!setvar QUEST_DM_ARCHAEOLOGY 0
!setvar QUEST_DM_POST_ARCHAEOLOGY 0
!setvar QUEST_DM_LAB_ESCAPE 0
!setvar QUEST_DM_LAB_EXPLORE_BIK 0
!setvar QUEST_DM_LAB_EXPLORE_WEN 0
!setvar QUEST_DM_LAB_EXPLORE_JAS 0
!setvar QUEST_DM_LAB_EXPLORE_FUL 0
!setvar RUNEPASS_3_CURRENT_LORE_TASK 0
!setvar RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS 0
!setvar RUNEPASS_3_LORE_HOST_SPOKEN_TO 0
!setvar RUNEPASS_3_LORE_BOOKS_RECEIVED 0
!setvar RUNEPASS_3_HANNIBUS_VISIBLE 0
!setvar RUNEPASS_3_ZAROS_VISIBLE 0
!setvar RUNEPASS_3_THOK_CHAROS_VISIBLE 0
!setvar RUNEPASS_3_POTTERINGTON_VISIBLE 0
!setvar KERAPAC_DND_QUEST_MAIN 0
!setvar KERAPAC_DND_HOLDING_ANCIENT_EFFIGY 0
!setvar KERAPAC_DND_MACHINE_READY 0
!setvar KERAPAC_DND_TUTORIAL_COMPLETED 0
!setvar KERAPAC_DND_TEMP_VAR_1 0
!setvar KERAPAC_DND_TEMP_VAR_2 0
!setvar QUEST_AZZANADRA_VAR_1 0
!setvar QUEST_AZZANADRA_VAR_2 0
!setvar QUEST_AZZANADRA_VAR_3 0
!setvar QUEST_AZZANADRA_TEMP_VAR_1 0
!setvar QUEST_AZZANADRA_MULTINPC_CONTROL 0
!setvar EGWD_PRERELEASE_MAIN 0
!setvar QUEST_SENNTISTEN_MAIN 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_PART1_MAIN 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_PART2_MAIN 0
!setvar QUEST_EGW_FINALE_MAIN 0
!setvar QUEST_ZAMORAK_MAIN 0
!setvar MINIQUEST_AFTERMATH_MAIN 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DialogRequirement = require("src/requirements/dialog")
local DistanceRequirement = require("src/requirements/distance")
local FollowerRequirement = require("src/requirements/follower")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local QuestRequirement = require("src/requirements/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Settings = require("src/core/settings")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  seren = { id = { id.NPC.QUEST_CHAROS_SEREN, id.NPC.QUEST_CHAROS_SEREN_SIMPLE }, loc = wp(2892, 3567, 1) },
  mordaut = { id = { id.NPC.DINO_BASE_CAMP_MORDAUT_MULTI, id.NPC.DINO_BASE_CAMP_MORDAUT }, loc = wp(5467, 2336, 0) },
  thok = {
    id = {
      id.NPC.QUEST_DM_THOK_VOLCANO,
      id.NPC.QUEST_DM_THOK_HIBERNATURIUM_UPSTAIRS,
      id.NPC.QUEST_DM_THOK_HIBERNATURIUM_DOWNSTAIRS,
      id.NPC.QUEST_DM_THOK,
    },
    loc = wp(5417, 2396, 0),
  },
  charos = {
    id = {
      id.NPC.QUEST_DM_CHAROS_VOLCANO,
      id.NPC.QUEST_DM_CHAROS_HIBERNATURIUM_UPSTAIRS,
      id.NPC.QUEST_DM_CHAROS_HIBERNATURIUM_DOWNSTAIRS,
      id.NPC.QUEST_DM_CHAROS,
    },
    loc = wp(5418, 2399, 0),
  },
  lizardsWave1 = {
    id = { id.NPC.QUEST_DM_THOK_FERAL_DINOSAUR_1, id.NPC.QUEST_DM_THOK_FERAL_DINOSAUR_2, id.NPC.QUEST_DM_THOK_FERAL_DINOSAUR_3 },
    loc = wp(5312, 2289, 0),
  },
  lizardsWave2 = {
    id = { id.NPC.QUEST_DM_THOK_DINO_4, id.NPC.QUEST_DM_THOK_DINO_5, id.NPC.QUEST_DM_THOK_DINO_6 },
    loc = wp(5332, 2286, 0),
  },
  laniakea = { id = id.NPC.QUEST_DM_THOK_LANIAKEA, loc = wp(5403, 2339, 0) },
  hannibusFarm = {
    id = {
      id.NPC.QUEST_DM_HANNIBUS_VOLCANO,
      id.NPC.QUEST_DM_HANNIBUS_HIBERNATURIUM_DOWNSTAIRS,
      id.NPC.QUEST_DM_HANNIBUS_RANCH,
      id.NPC.QUEST_DM_HANNIBUS,
    },
    loc = wp(5201, 2373, 0),
  },
  hannibusUpper = {
    id = {
      id.NPC.QUEST_DM_DREAM_HANNIBUS_UPPER_OUTSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_UPPER_INSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_LOWER_OUTSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_LOWER_INSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS,
    },
    loc = wp(5532, 2841, 1),
  },
  hannibusLower = {
    id = {
      id.NPC.QUEST_DM_DREAM_HANNIBUS_UPPER_OUTSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_UPPER_INSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_LOWER_OUTSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_LOWER_INSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS,
    },
    loc = wp(5534, 2861, 0),
  },
  hannibusPool = {
    id = {
      id.NPC.QUEST_DM_DREAM_HANNIBUS_UPPER_OUTSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_UPPER_INSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_LOWER_OUTSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS_LOWER_INSIDE_MULTI,
      id.NPC.QUEST_DM_DREAM_HANNIBUS,
    },
    loc = wp(5714, 2333, 0),
  },
  codeCaretaker = { id = id.NPC.QUEST_DM_DREAM_NODON_1A, loc = wp(5534, 2842, 1) },
  caretaker = { id = id.NPC.QUEST_DM_DREAM_NODON_1B },
  kerapacFight = { id = id.NPC.QUEST_DM_KERAPAC_FIGHT, loc = wp(5694, 2491, 0) },
  kerapac = { id = id.NPC.QUEST_DM_KERAPAC, loc = wp(5691, 2486, 0) },
  charosCutscene = { id = id.NPC.QUEST_DM_CHAROS_CUTSCENE, loc = wp(5688, 2446, 0) },
  primrose = { id = { id.NPC.QUEST_CHAROS_PRIMROSE_PQ, id.NPC.QUEST_CHAROS_PRIMROSE }, loc = wp(2196, 3694, 0) },
  serenHeart = {
    id = { id.NPC.QUEST_ENDGAME_SEREN, id.NPC.QUEST_ENDGAME_SEREN_EXTRAVAGANT, id.NPC.QUEST_DM_SEREN_HEART },
    loc = wp(3374, 2887, 0),
  },
  rugMerchant = { id = id.NPC.MAGIC_CARPET_SELLER1, loc = wp(3311, 3109, 0) },
  charosCamp = { id = { id.NPC.QUEST_DM_TD_BASE_CAMP_CHAROS_MULTI, id.NPC.QUEST_DM_TD_BASE_CAMP_CHAROS }, loc = wp(5428, 2339, 0) },
  thokCamp = { id = { id.NPC.QUEST_DM_TD_BASE_CAMP_THOK_MULTI, id.NPC.QUEST_DM_TD_BASE_CAMP_THOK }, loc = wp(5431, 2342, 0) },
  charosDefence = { id = id.NPC.QUEST_DM_TD_CHAROS, loc = wp(5428, 2339, 0) },
  hannibusDefence = { id = id.NPC.QUEST_DM_TD_HANNIBUS, loc = wp(5431, 2336, 0) },
  dragon = { id = id.NPC.QUEST_DM_BLACK_STONE_DRAGON, loc = wp(5356, 2866, 2) },
}

local loc = {
  councilStairs = { id = id.Loc.OMGE_WATCHTOWER_STAIRCASE_UP, loc = wp(2901, 3569, 0) },
  remains = { id = id.Loc.ARCH_EXCAVATION_QUEST_DM_DRAGONKIN_REMAINS, loc = wp(5419, 2392, 0) },
  rubble = { id = id.Loc.ARCH_EXCAVATION_QUEST_DM_ORTHEN_RUBBLE, loc = wp(5418, 2402, 0) },
  workbench = {
    id = { id.Loc.ARCH_RESTORATION_WORKBENCH, id.Loc.QUEST_DESERT_SCABARAS_RESTORATION_WORKBENCH_MULTI },
    loc = wp(5459, 2334, 0),
  },
  storageContainer = {
    id = {
      id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER,
      id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER_DEPOSIT_ALL,
      id.Loc.ARCH_MATERIAL_STORAGE_CONTAINER_STORE,
    },
    loc = wp(5456, 2333, 0),
  },
  manorStairs = { id = id.Loc.POF_WOODEN_STAIRS, loc = wp(2653, 3362, 0) },
  mysticalTree = { id = id.Loc.ARDOUGNE_FARM_HOUSE_TREE_LVL1_CLICKZONE, loc = wp(2653, 3364, 1) },
  cliffFace = { id = id.Loc.DINO_AGILITY_OBSTACLE_7_5, loc = wp(5428, 2384, 0) },
  upperCliffFace = { id = id.Loc.DINO_AGILITY_OBSTACLE_7_4, loc = wp(5426, 2388, 0) },
  firstTemple = { id = id.Loc.DINO_AGILITY_OBSTACLE_7_3, loc = wp(5425, 2398, 0) },
  secondTemple = { id = id.Loc.DINO_AGILITY_OBSTACLE_7_2, loc = wp(5431, 2408, 0) },
  caveEntrance = { id = id.Loc.DINO_AGILITY_OBSTACLE_7_1, loc = wp(5431, 2418, 0) },
  roots = { id = id.Loc.DINO_AGILITY_OBSTACLE_7_0, loc = wp(5485, 2456, 0) },
  orthenglassCache = { id = id.Loc.ARCH_EXCAVATION_ORTHENGLASS_MUD, loc = wp(5443, 2498, 0) },
  upperDoor = { id = id.Loc.QUEST_DM_DREAM_DOOR_UPPER, loc = wp(5688, 2452, 0) },
  frontDoor = { id = id.Loc.QUEST_DM_DREAM_DOOR_LOWER, loc = wp(5691, 2474, 0) },
  exitDoor = { id = id.Loc.QUEST_DM_DREAM_HIBERNATION_EXIT_UPPER, loc = wp(5534, 2823, 1) },
  lowerExit = { id = id.Loc.QUEST_DM_DREAM_HIBERNATION_EXIT_LOWER, loc = wp(5534, 2870, 0) },
  dreamSymbolA = { id = id.Loc.QUEST_DM_DREAM_BUTTON_A, loc = wp(5544, 2836, 1) },
  dreamSymbolB = { id = id.Loc.QUEST_DM_DREAM_BUTTON_B, loc = wp(5544, 2835, 1) },
  dreamSymbolC = { id = id.Loc.QUEST_DM_DREAM_BUTTON_C, loc = wp(5543, 2835, 1) },
  heartLift = { id = id.Loc.GWD2_STAGING_ENTRANCE, loc = wp(3198, 6935, 1) },
  shantayGate = { id = id.Loc.DESERT2012_PERIMETER_WALL_SHANTAY_GATE, loc = wp(3302, 3116, 0) },
  hannibusTile = { loc = wp(5431, 2335, 0) },
  labEntrance = { id = id.Loc.QUEST_DM_LAB_ENTRANCE, loc = wp(5415, 2397, 0) },
  labExit = { id = id.Loc.QUEST_DM_LAB_EXIT, loc = wp(5357, 2752, 2) },
  baseCampDevice = { id = id.Loc.ARCH_ORTHEN_PORTAL_BASE_CAMP, loc = wp(5444, 2338, 0) },
  pastOutpost = { loc = wp(5602, 2500, 0) },
  bikA = { id = id.Loc.QUEST_DM_LAB_BUTTON_A_BIK, loc = wp(5321, 2773, 2) },
  bikB = { id = id.Loc.QUEST_DM_LAB_BUTTON_B_BIK, loc = wp(5321, 2774, 2) },
  bikC = { id = id.Loc.QUEST_DM_LAB_BUTTON_C_BIK, loc = wp(5321, 2775, 2) },
  wenA = { id = id.Loc.QUEST_DM_LAB_BUTTON_A_WEN, loc = wp(5327, 2808, 2) },
  wenB = { id = id.Loc.QUEST_DM_LAB_BUTTON_B_WEN, loc = wp(5328, 2808, 2) },
  wenC = { id = id.Loc.QUEST_DM_LAB_BUTTON_C_WEN, loc = wp(5329, 2808, 2) },
  jasA = { id = id.Loc.QUEST_DM_LAB_BUTTON_A_JAS, loc = wp(5381, 2805, 2) },
  jasB = { id = id.Loc.QUEST_DM_LAB_BUTTON_B_JAS, loc = wp(5381, 2806, 2) },
  jasC = { id = id.Loc.QUEST_DM_LAB_BUTTON_C_JAS, loc = wp(5381, 2807, 2) },
  fulA = { id = id.Loc.QUEST_DM_LAB_BUTTON_A_FUL, loc = wp(5403, 2765, 2) },
  fulB = { id = id.Loc.QUEST_DM_LAB_BUTTON_B_FUL, loc = wp(5403, 2764, 2) },
  fulC = { id = id.Loc.QUEST_DM_LAB_BUTTON_C_FUL, loc = wp(5403, 2763, 2) },
}

local route = {
  rootsToUpperDoor = {
    wp(5491, 2456, 0),
    wp(5494, 2456, 0),
    wp(5498, 2463, 0),
    wp(5496, 2477, 0),
    wp(5496, 2479, 0),
    wp(5500, 2482, 0),
    wp(5509, 2482, 0),
    wp(5514, 2490, 0),
    wp(5528, 2488, 0),
    wp(5537, 2487, 0),
    wp(5548, 2490, 0),
    wp(5556, 2502, 0),
    wp(5572, 2501, 0),
    wp(5588, 2495, 0),
    wp(5634, 2508, 0),
    wp(5645, 2505, 0),
    wp(5663, 2506, 0),
    wp(5683, 2500, 0),
    wp(5690, 2492, 0),
    wp(5690, 2485, 0),
    wp(5682, 2476, 0),
    wp(5681, 2471, 0),
    wp(5680, 2466, 0),
    wp(5678, 2465, 0),
    wp(5676, 2465, 0),
    wp(5678, 2451, 0),
    wp(5678, 2448, 0),
    wp(5683, 2447, 0),
    wp(5685, 2447, 0),
    wp(5687, 2450, 0),
  },
  rootsToOrthenglass = {
    wp(5491, 2456, 0),
    wp(5494, 2456, 0),
    wp(5498, 2463, 0),
    wp(5493, 2483, 0),
    wp(5485, 2487, 0),
    wp(5476, 2490, 0),
    wp(5466, 2494, 0),
    wp(5454, 2498, 0),
    wp(5444, 2497, 0),
  },
  leaveOutpost = {
    wp(5585, 2529, 0),
    wp(5582, 2540, 0),
    wp(5551, 2567, 0),
    wp(5540, 2577, 0),
    wp(5533, 2578, 0),
    wp(5529, 2577, 0),
    wp(5529, 2576, 0),
    wp(5528, 2576, 0),
    wp(5524, 2570, 0),
    wp(5519, 2567, 0),
    wp(5511, 2567, 0),
    wp(5511, 2566, 0),
    wp(5510, 2566, 0),
    wp(5507, 2564, 0),
    wp(5506, 2564, 0),
    wp(5506, 2563, 0),
    wp(5505, 2563, 0),
    wp(5505, 2559, 0),
    wp(5565, 2528, 0),
    wp(5577, 2515, 0),
    wp(5582, 2512, 0),
    wp(5593, 2507, 0),
    wp(5602, 2500, 0),
  },
  lodestoneToArea3 = {
    wp(5430, 2337, 0),
    wp(5423, 2338, 0),
    wp(5405, 2339, 0),
    wp(5387, 2336, 0),
    wp(5380, 2325, 0),
    wp(5366, 2307, 0),
    wp(5365, 2303, 0),
    wp(5362, 2301, 0),
    wp(5352, 2303, 0),
    wp(5322, 2361, 0),
    wp(5314, 2370, 0),
    wp(5310, 2382, 0),
    wp(5312, 2394, 0),
    wp(5311, 2398, 0),
    wp(5305, 2398, 0),
  },
  area3ToArea2 = {
    wp(5305, 2398, 0),
    wp(5311, 2398, 0),
    wp(5315, 2405, 0),
    wp(5319, 2406, 0),
    wp(5324, 2408, 0),
    wp(5325, 2410, 0),
    wp(5335, 2409, 0),
    wp(5346, 2400, 0),
    wp(5351, 2400, 0),
    wp(5352, 2398, 0),
    wp(5354, 2396, 0),
  },
  labExit = {
    wp(5341, 2783, 2),
    wp(5329, 2783, 2),
    wp(5329, 2775, 2),
    wp(5332, 2769, 2),
    wp(5332, 2765, 2),
    wp(5337, 2765, 2),
    wp(5340, 2766, 2),
    wp(5347, 2773, 2),
    wp(5357, 2773, 2),
    wp(5358, 2769, 2),
    wp(5353, 2763, 2),
    wp(5357, 2757, 2),
    wp(5358, 2752, 2),
  },
}

---@class WindowOpen: Requirement
---@field componentId integer
---@field minHeight integer?
local WindowOpen = setmetatable({}, { __index = Requirement })
WindowOpen.__index = WindowOpen

function WindowOpen:new(text, componentId, minHeight)
  local r = Requirement.new(self, text)
  r.componentId = componentId
  r.minHeight = minHeight
  return r
end

function WindowOpen:_check()
  local window = ui.Interfaces:GetComponent(self.componentId)
  return window ~= nil and window.width > 0 and window.height > (self.minHeight or 0)
end

---@class PylonButton
---@field var VarRequirement
---@field opts TileMarkOpts

local digitSprites = {
  id.Sprite.AIF_LEVEL_UP_TEXT_NUMBERS_1,
  id.Sprite.AIF_LEVEL_UP_TEXT_NUMBERS_2,
  id.Sprite.AIF_LEVEL_UP_TEXT_NUMBERS_3,
  id.Sprite.AIF_LEVEL_UP_TEXT_NUMBERS_4,
  id.Sprite.AIF_LEVEL_UP_TEXT_NUMBERS_5,
  id.Sprite.AIF_LEVEL_UP_TEXT_NUMBERS_6,
  id.Sprite.AIF_LEVEL_UP_TEXT_NUMBERS_7,
}

--floats each pylon button's clicks left over it as a digit sprite
---@class PylonClicks: Requirement
---@field buttons PylonButton[]
local PylonClicks = setmetatable({}, { __index = Requirement })
PylonClicks.__index = PylonClicks

---@param buttons PylonButton[]
---@return PylonClicks
function PylonClicks:new(buttons)
  local r = Requirement.new(self, "Pylon clicks left")
  r.buttons = buttons
  return r
end

function PylonClicks:register()
  for _, button in ipairs(self.buttons) do
    button.var:register()
  end
end

function PylonClicks:unregister()
  for _, button in ipairs(self.buttons) do
    button.var:unregister()
  end
end

function PylonClicks:_check()
  for _, button in ipairs(self.buttons) do
    local left = ((tonumber(button.var.wanted) or 0) - (tonumber(button.var.value) or 0)) % 8
    button.opts.sprite = digitSprites[left]
    button.opts.height = 1000
  end
  return true
end

---@class BankSeen: Requirement
---@field item ItemRequirement
local BankSeen = setmetatable({}, { __index = Requirement })
BankSeen.__index = BankSeen

---@param item ItemRequirement
---@return BankSeen
function BankSeen:new(item)
  local r = Requirement.new(self, "Bank seen")
  r.item = item
  return r
end

function BankSeen:_check() return self.item:bankCount() ~= nil end

---@class Dm: QuestHelper
local Dm = QuestHelper:new("Desperate Measures", "DM")

function Dm:setupZones()
  self.councilRoom = Zone:new(wp(2890, 3560, 1), wp(2903, 3573, 1))
  self.storyZone1 = Zone:new(wp(5304, 2288, 0), wp(5306, 2291, 0))
  self.storyZone2 = Zone:new(wp(5324, 2290, 0), wp(5325, 2293, 0))
  self.storyZone3 = Zone:new(wp(5340, 2273, 0), wp(5342, 2274, 0))
  self.storyZone4 = Zone:new(wp(5423, 2338, 0), wp(5425, 2340, 0))
  self.manorFirstFloor = Zone:new(wp(2651, 3353, 1), wp(2662, 3366, 1))
  self.cliffTop = Zone:new(wp(5426, 2386, 0), wp(5428, 2388, 0))
  self.upperLedge = Zone:new(wp(5423, 2390, 0), wp(5427, 2393, 0))
  self.upperLedgePath = Zone:new(wp(5425, 2394, 0), wp(5425, 2398, 0))
  self.laneStart = Zone:new(wp(5425, 2399, 0), wp(5425, 2399, 0))
  self.laneNorth = Zone:new(wp(5425, 2401, 0), wp(5425, 2405, 0))
  self.laneEast = Zone:new(wp(5426, 2405, 0), wp(5431, 2405, 0))
  self.laneEnd = Zone:new(wp(5431, 2406, 0), wp(5431, 2408, 0))
  self.templePath = Zone:new(wp(5431, 2409, 0), wp(5431, 2412, 0))
  self.templeYard = Zone:new(wp(5429, 2413, 0), wp(5434, 2418, 0))
  self.caveLanding = Zone:new(wp(5482, 2455, 0), wp(5485, 2457, 0))
  self.pastRoots = Zone:new(wp(5436, 2440, 0), wp(5760, 2560, 0))
  self.upperRoom = Zone:new(wp(5504, 2816, 1), wp(5566, 2878, 1))
  self.lowerChamber = Zone:new(wp(5504, 2816, 0), wp(5566, 2878, 0))
  self.heartArea = Zone:new(wp(3328, 2865, 0), wp(3455, 2943, 0))
  self.heartLanding = Zone:new(wp(3191, 6934, 1), wp(3208, 6952, 1))
  self.shantayPass = Zone:new(wp(3299, 3117, 0), wp(3309, 3132, 0))
  self.jasArea = Zone:new(wp(3720, 6608, 0), wp(3753, 6642, 0))
  self.standTile = Zone:new(wp(5426, 2339, 0), wp(5426, 2339, 0))
  self.spot1 = Zone:new(wp(5426, 2407, 0), wp(5429, 2411, 0))
  self.spot4 = Zone:new(wp(5485, 2486, 0), wp(5491, 2493, 0))
  self.spot3 = Zone:new(wp(5300, 2396, 0), wp(5305, 2401, 0))
  self.spot2Stairs = Zone:new(wp(5354, 2396, 0), wp(5356, 2397, 0))
  self.spot2 = Zone:new(wp(5355, 2392, 0), wp(5357, 2395, 0))
  self.westRuins = Zone:new(wp(5264, 2316, 0), wp(5368, 2431, 0))
  self.outpost = Zone:new(wp(5500, 2528, 0), wp(5600, 2580, 0))
  self.outpostPath = Zone:new(wp(5565, 2503, 0), wp(5605, 2527, 0))
  self.lab = Zone:new(wp(5297, 2732, 2), wp(5438, 2891, 2))
  self.escapeNorth = Zone:new(wp(5354, 2803, 2), wp(5362, 2808, 2))
  self.escapeSouth = Zone:new(wp(5371, 2781, 2), wp(5376, 2786, 2))
  self.escapeEast = Zone:new(wp(5386, 2782, 2), wp(5388, 2784, 2))
  self.escapeMiddle = Zone:new(wp(5371, 2791, 2), wp(5375, 2794, 2))
  self.escapeWest = Zone:new(wp(5341, 2781, 2), wp(5345, 2785, 2))
end

function Dm:setupRequirements()
  self.inCouncilRoom = ZoneRequirement:new(self.councilRoom)
  self.inInstance = RegionRequirement:new()
  self.onManorFirstFloor = ZoneRequirement:new(self.manorFirstFloor)
  self.nearFarm = DistanceRequirement:new("Near the Dinosaur Farm", npc.hannibusFarm.loc, 60)
  self.onCliffTop = ZoneRequirement:new(self.cliffTop)
  self.onUpperLedge = ZoneRequirement:new({ self.upperLedge, self.upperLedgePath })
  self.inTempleLane = ZoneRequirement:new({ self.laneStart, self.laneNorth, self.laneEast, self.laneEnd })
  self.inTempleYard = ZoneRequirement:new({ self.templePath, self.templeYard })
  self.onCaveLanding = ZoneRequirement:new(self.caveLanding)
  self.inPastRoots = ZoneRequirement:new(self.pastRoots)
  self.inUpperRoom = ZoneRequirement:new(self.upperRoom)
  self.inLowerChamber = ZoneRequirement:new(self.lowerChamber)
  self.nearPrimrose = DistanceRequirement:new("Near Primrose", npc.primrose.loc, 150)
  self.inHeartArea = ZoneRequirement:new(self.heartArea)
  self.inHeartLanding = ZoneRequirement:new(self.heartLanding)
  self.inShantayPass = ZoneRequirement:new(self.shantayPass)
  self.inJasArea = ZoneRequirement:new(self.jasArea)
  self.onStandTile = ZoneRequirement:new(self.standTile)
  self.inLab = ZoneRequirement:new(self.lab)
  self.inWestRuins = ZoneRequirement:new(self.westRuins)
  self.inOutpost = ZoneRequirement:new({ self.outpost, self.outpostPath })
  self.orthenArchaeology = SkillRequirement:new(SkillType.ARCHAEOLOGY, 90)
  self.cryptDeviceActive = VarRequirement:new("ARCH_ORTHEN_MQ_PORTALS", 1, ">=")
  self.outpostDeviceActive = VarRequirement:new("ARCH_ORTHEN_MQ_PORTALS", 3, ">=")
  self.canUseCrypt = Logic.AND(self.cryptDeviceActive, self.orthenArchaeology)
  self.canUseOutpost = Logic.AND(self.outpostDeviceActive, self.orthenArchaeology)

  self.trigger1 = VarRequirement:new("QUEST_DM_THOK_TRIGGER_1", 1)
  self.trigger2 = VarRequirement:new("QUEST_DM_THOK_TRIGGER_2", 1)
  self.trigger3 = VarRequirement:new("QUEST_DM_THOK_TRIGGER_3", 1)
  self.trigger4 = VarRequirement:new("QUEST_DM_THOK_TRIGGER_4", 1)
  self.lizardsDead = VarRequirement:new("QUEST_DM_THOK_LIZARD_KILLS", 3, ">=")
  self.dreaming = VarRequirement:new("QUEST_DM_DREAMING", 1)
  self.memoryRunning = VarRequirement:new("QUEST_DM_DREAM_STEP", 1, ">=")
  self.passcodeSeen = VarRequirement:new("QUEST_DM_DREAM_PASSCODE", 1)
  self.passcodeSet = VarRequirement:new("QUEST_DM_DREAM_PASSCODE", 2, ">=")
  self.passphraseKnown = VarRequirement:new("QUEST_DM_DREAM_PASSPHRASE", 1)
  self.dreamSymbolASet = VarRequirement:new("QUEST_DM_DREAM_BUTTON_A", 3)
  self.dreamSymbolBSet = VarRequirement:new("QUEST_DM_DREAM_BUTTON_B", 0)
  self.dreamSymbolCSet = VarRequirement:new("QUEST_DM_DREAM_BUTTON_C", 2)
  self.dreamCodeShown = Logic.AND(self.dreamSymbolASet, self.dreamSymbolBSet, self.dreamSymbolCSet)
  local choiceTitle = { { interfaceId = 1188, staticId = 3, categoryId = 0, dynamicId = 14 } } --it looks like a dialog but apparently isn't
  self.startMemoryMenu = WidgetTextRequirement:new("dynamic", choiceTitle, { "Start Nodon caretakers memory?" }, true, false)
  self.exitDreamMenu = WidgetTextRequirement:new("dynamic", choiceTitle, { "Exit shared dream?" }, true, false)
  self.audioMenu = WidgetTextRequirement:new("dynamic", choiceTitle, { "Switch on audio?" }, true, false)
  self.caretakerInRoom = NpcRequirement:new("Caretaker in the room", npc.caretaker.id, self.upperRoom)
  self.kerapacHere = NpcRequirement:new("Kerapac", npc.kerapacFight.id)
  self.kerapacTalkHere = NpcRequirement:new("Kerapac", npc.kerapac.id)
  self.charosTalking = NpcRequirement:new("Charos", npc.charosCutscene.id)
  self.gailAsked = VarRequirement:new("QUEST_DM_PRIMROSE_ASKEDABOUT_NEEDLE_GAIL", 1)
  self.destroyAsked = VarRequirement:new("QUEST_DM_PRIMROSE_ASKEDABOUT_NEEDLE_DESTROYED", 1)
  self.weaknessAsked = VarRequirement:new("QUEST_DM_PRIMROSE_ASKEDABOUT_NEEDLE_WEAKNESS", 1)
  self.counteractAsked = VarRequirement:new("QUEST_DM_PRIMROSE_ASKEDABOUT_NEEDLE_COUNTERACT", 1)
  self.barrierRevealed = VarRequirement:new("QUEST_DM_JAS_BARRIER_REVEALED", 1)
  self.needleControlKnown = VarRequirement:new("QUEST_DM_JAS_NEEDLE_CONTROL", 1)
  self.needleMenuOpen = WidgetTextRequirement:new("static", {
    id.Component.CHOICE_V2__OPTION_TEXT_1,
    id.Component.CHOICE_V2__OPTION_TEXT_2,
    id.Component.CHOICE_V2__OPTION_TEXT_3,
    id.Component.CHOICE_V2__OPTION_TEXT_4,
    id.Component.CHOICE_V2__OPTION_TEXT_5,
  }, { "Can it be stopped?" }, true, false)
  self.inDefence = NpcRequirement:new("Charos in the defence", npc.charosDefence.id)
  self.targetSet = DialogRequirement:new("Perfect, I'll focus on those dinosaurs.", true, true)
  self.startShown = WindowOpen:new("Start button shown", id.Component.NPC_SPAWNER_WAVE_OVERLAY__BESPOKE_WINDOW, 37) --they don't hide the button, they just make the damn interface a little shorter so it hides the button.
  self.onboarded = VarRequirement:new("QUEST_DM_TD_ONBOARDING_COMPLETE", 1)
  self.area1Done = VarRequirement:new("QUEST_DM_ANTIANIMA_AREA1", 2, ">=")
  self.area3Done = VarRequirement:new("QUEST_DM_ANTIANIMA_AREA3", 2, ">=")
  self.area4Done = VarRequirement:new("QUEST_DM_ANTIANIMA_AREA4", 2, ">=")
  self.bikOff = VarRequirement:new("QUEST_DM_LAB_EXPLORE_PYLONS_ACTIVE", 1, "&")
  self.wenOff = VarRequirement:new("QUEST_DM_LAB_EXPLORE_PYLONS_ACTIVE", 2, "&")
  self.jasOff = VarRequirement:new("QUEST_DM_LAB_EXPLORE_PYLONS_ACTIVE", 4, "&")
  self.pylonLabels = {
    bikA = {},
    bikB = {},
    bikC = {},
    wenA = {},
    wenB = {},
    wenC = {},
    jasA = {},
    jasB = {},
    jasC = {},
    fulA = {},
    fulB = {},
    fulC = {},
    dreamA = {},
    dreamB = {},
    dreamC = {},
  }
  self.pylonClicks = PylonClicks:new({
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_A_BIK", 1), opts = self.pylonLabels.bikA },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_B_BIK", 0), opts = self.pylonLabels.bikB },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_C_BIK", 3), opts = self.pylonLabels.bikC },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_A_WEN", 6), opts = self.pylonLabels.wenA },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_B_WEN", 0), opts = self.pylonLabels.wenB },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_C_WEN", 4), opts = self.pylonLabels.wenC },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_A_JAS", 3), opts = self.pylonLabels.jasA },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_B_JAS", 0), opts = self.pylonLabels.jasB },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_C_JAS", 5), opts = self.pylonLabels.jasC },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_A_FUL", 2), opts = self.pylonLabels.fulA },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_B_FUL", 0), opts = self.pylonLabels.fulB },
    { var = VarRequirement:new("QUEST_DM_LAB_BUTTON_C_FUL", 3), opts = self.pylonLabels.fulC },
    { var = VarRequirement:new("QUEST_DM_DREAM_BUTTON_A", 3), opts = self.pylonLabels.dreamA },
    { var = VarRequirement:new("QUEST_DM_DREAM_BUTTON_B", 0), opts = self.pylonLabels.dreamB },
    { var = VarRequirement:new("QUEST_DM_DREAM_BUTTON_C", 2), opts = self.pylonLabels.dreamC },
  })
  self.escapeStarted = VarRequirement:new("QUEST_DM_LAB_ESCAPE_PROGRESS", 1, ">=")
  self.escapeAt3 = VarRequirement:new("QUEST_DM_LAB_ESCAPE_PROGRESS", 3, ">=")
  self.escapeAt5 = VarRequirement:new("QUEST_DM_LAB_ESCAPE_PROGRESS", 5, ">=")
  self.escapeAt6 = VarRequirement:new("QUEST_DM_LAB_ESCAPE_PROGRESS", 6, ">=")
  self.escapeAt7 = VarRequirement:new("QUEST_DM_LAB_ESCAPE_PROGRESS", 7, ">=")
  self.escapeAt9 = VarRequirement:new("QUEST_DM_LAB_ESCAPE_PROGRESS", 9, ">=")

  self.pouchOpen = WidgetRequirement:new("static", id.Component.CURRENCY__MAINMODAL_WINDOW, true, false)
  self.favouritesOpen = WidgetRequirement:new("static", id.Component.TOPLEVEL_V2_INVENTORY__BONDS_POUCH_LAYER, true, false)
  self.strandsFavourites = {}
  for slot = 1, 8 do
    self.strandsFavourites[slot] = VarRequirement:new("CURRENCY_FAVOURITE_" .. slot, 55)
  end
  self.strandsFavourite = Logic.OR(self.strandsFavourites)
  self.diversionsShown = WidgetRequirement:new("static", id.Component.CURRENCY__ACCORDION_DND_CONTENT_LAYER, true, false)
  self.carpetOpen = WidgetRequirement:new("static", id.Component.MAGIC_CARPET__WINDOW, true, false)
  self.siteMapOpen = WidgetRequirement:new("static", id.Component.ARCH_ORTHEN_SITE_MAP__MAINMODAL_WINDOW, true, false)
  local sitePopupTitle = { { interfaceId = 71, staticId = 29, categoryId = 0, dynamicId = 14 } }
  self.sitePopupShown = WidgetRequirement:new("static", { id.Component.ARCH_ORTHEN_SITE_MAP__POPUP_WINDOW }, true, false)
  self.cryptPopupOpen = WidgetTextRequirement:new("dynamic", sitePopupTitle, { "Crypt of Varanus" }, false, false)
  self.outpostPopupOpen = WidgetTextRequirement:new("dynamic", sitePopupTitle, { "Observation Outpost" }, false, false)

  self.ft2Done = QuestRequirement:new("FAIRY_TALE_II", "Fairy Tale II - Cure a Queen")
  self.ft3Done = QuestRequirement:new("FAIRY_TALE_III", "A Fairy Tale III - Battle at Ork's Rift")
  self.fotgDone = QuestRequirement:new("FOTG", "Fate of the Gods")
  self.desertAmuletUnlocked = VarRequirement:new("ATDES_MED_REWARD", 1)
  self.talesDone = QuestRequirement:new("TALES_OF_THE_GOD_WARS", "Tales of the God Wars")
  self.cheapFlights = VarRequirement:new("ROGUETRADER_CHEAPFLIGHTS", 1)
  self.charosWorn = ItemRequirement:new("Ring of charos (a)", { id.Obj.RING_OF_CHAROS_UNLOCKED, id.Obj.MOB_RING_OF_CHAROS_UNLOCKED })
    :equipped()
  self.anyCarpetDiscount = Logic.OR(self.cheapFlights, self.charosWorn)
  self.bothCarpetDiscounts = Logic.AND(self.cheapFlights, self.charosWorn)
  --1000 coins a ride, 500 with one discount, 375 with both
  self.carpetFare = CostRequirement:new({}):add(375):add(125, self.bothCarpetDiscounts):add(500, self.anyCarpetDiscount)

  self.noFollower = FollowerRequirement:none()
  self.emptyHands = WornRequirement:except("Nothing in your hands", nil, { "MAINHAND", "OFFHAND" })
  self.damagedDevice = ItemRequirement:new("Dragonkin device (damaged)", id.Obj.ARCH_RESTORATION_QUEST_DM_DRAGONKIN_DEVICE_DAMAGED)
  self.device = ItemRequirement:new("Dragonkin device", id.Obj.ARCH_QUEST_DM_DRAGONKIN_DEVICE)
  self.damagedTablet = ItemRequirement:new("Dragonkin tablet (damaged)", id.Obj.ARCH_RESTORATION_QUEST_DM_DRAGONKIN_TABLET_DAMAGED)
  self.tablet = ItemRequirement:new("Dragonkin tablet", id.Obj.ARCH_QUEST_DM_DRAGONKIN_TABLET)
  self.enoughOrthenglass = ItemRequirement:new("Orthenglass", id.Obj.ARCH_MATERIAL_ORTHENGLASS, 50)
  self.orthenglassRow = ItemRequirement:new("Orthenglass", id.Obj.ARCH_MATERIAL_ORTHENGLASS, 100):setObtainableDuringQuest()
  self.eyeOfJas = ItemRequirement:new("Eye of Jas", id.Obj.QUEST_DM_JAS_ITEM)
  self.measure = ItemRequirement:new("The Measure", id.Obj.TPR_THE_MEASURE_INV):setHighlightInInventory()
  self.measureBanked = ItemRequirement:new("The Measure", id.Obj.TPR_THE_MEASURE_INV):alsoCheckBank()
  self.measureBanked:hideConditioned(Logic.NOT(self.measureBanked))
  self.measureBankSeen = BankSeen:new(self.measureBanked)
  self.measureRow = ItemRequirement:new("The Measure", id.Obj.TPR_THE_MEASURE_INV)
    :alsoCheckBank()
    :setObtainableDuringQuest()
    :hideConditioned(Logic.NOT(self.fotgDone))
  self.memoryStrands = ItemRequirement:new("Memory strands", id.Obj.HOG_MOTE):includeCurrencyPouch()
  self.staff = ItemRequirement:new("Dramen or lunar staff", { id.Obj.DRAMEN_STAFF, id.Obj.LUNAR_MOONCLAN_LIMINAL_STAFF })
    :includeWorn()
    :hideConditioned(Logic.OR(self.ft3Done, Logic.NOT(self.ft2Done)))
  self.staffWielded = ItemRequirement:new("Dramen or lunar staff", { id.Obj.DRAMEN_STAFF, id.Obj.LUNAR_MOONCLAN_LIMINAL_STAFF })
    :equipped()
    :setHighlightInInventory()
    :hideConditioned(self.ft3Done)
  self.heartTeleport = ItemRequirement:new("The Heart teleport", id.Obj.POH_TABLET_GODWARS2TELEPORT):setHighlightInInventory()
  self.desertAmulet = ItemRequirement
    :new("Desert amulet 2, 3 or 4", { id.Obj.ATDES_AMULET_MED, id.Obj.ATDES_AMULET_HARD, id.Obj.ATDES_AMULET_ELITE })
    :setHighlightInInventory()
  self.heartTeleportRow = Logic.OR(
    "The Heart teleport or desert amulet 2-4",
    self.heartTeleport:hideConditioned(Logic.NOT(self.talesDone)),
    self.desertAmulet:hideConditioned(Logic.NOT(self.desertAmuletUnlocked))
  ):hideConditioned(Logic.NOR(self.talesDone, self.desertAmuletUnlocked))
  self.food = Requirement:new("Food")
  self.combatGear = Requirement:new("Combat gear")

  self.digSlots = FreeInventorySlotRequirement:new(10):named("About 10 free inventory slots")
  self.oneSlot = FreeInventorySlotRequirement:new(1)
  self.orthenglassHeld = ItemRequirement:new("Orthenglass", id.Obj.ARCH_MATERIAL_ORTHENGLASS):includeMaterialStorage(false)
  self.notedOrthenglass = ItemRequirement:new("Noted orthenglass", id.Obj.CERT_ARCH_MATERIAL_ORTHENGLASS):includeMaterialStorage(false)
  self.backpackFull = Logic.AND(Logic.NOT(self.oneSlot), self.orthenglassHeld)
  self.rewardSlots = FreeInventorySlotRequirement:new(4)

  self.itemReqs = {
    self.orthenglassRow,
    self.measureRow,
  }
  self.itemRecs = {
    self.memoryStrands,
    self.staff,
    self.heartTeleportRow,
    self.carpetFare,
    self.food,
    self.combatGear,
  }
  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 50),
    SkillRequirement:new(SkillType.ARCHAEOLOGY, 50),
  }
end

function Dm:setupSteps()
  self.talkToSeren = NpcStep:new(self, "Talk to Seren.", npc.seren.id, npc.seren.loc):addDialogStep(
    "That doesn't sound so bad.",
    "That sounds worrying.",
    "Accept quest",
    "I want to know his plan.",
    "I want to punch him.",
    "I want to talk to him.",
    "I want to join him."
  )
  self.talkToMordaut = NpcStep:new(self, "Talk to Mr Mordaut on top of the temple in the base camp.", npc.mordaut.id, npc.mordaut.loc)
    :addDialogStep(
      "Anachronia.",
      "Ask about Desperate Measures.",
      "I want to know his plan.",
      "I want to punch him.",
      "I want to talk to him.",
      "I want to join him."
    )
    :addTele(Lodestones.Anachronia)
  self.findThokAndCharos = NpcStep:new(
    self,
    "Talk to Thok at the dragonkin gate, north of the base camp.",
    npc.thok.id,
    npc.thok.loc,
    self.noFollower
  )
    :addDialogStep("Yes.")
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.restartSaga = NpcStep:new(self, "Talk to Thok to hear his saga again.", npc.thok.id, npc.thok.loc, self.noFollower)
    :addDialogStep("Yes.")
  self.smashFirstLizards = NpcStep:new(self, "Smash the three lizards.", npc.lizardsWave1.id, npc.lizardsWave1.loc)
  self.smashSecondLizards = NpcStep:new(self, "Smash the three lizards.", npc.lizardsWave2.id, npc.lizardsWave2.loc)
  self.talkToLaniakea = NpcStep:new(self, "Finish dialog, then talk to Laniakea.", npc.laniakea.id, npc.laniakea.loc)
  self.finishSagaTalk = NpcStep:new(self, "Talk to Charos at the dragonkin gate.", npc.charos.id, npc.charos.loc)
    :addDialogStep("Not much.", "I know it's Fossil Island.", "Some sort of time travel nonsense?", "Leave")
  self.showDeviceToCharos = NpcStep:new(self, "Show Charos the dragonkin device.", npc.charos.id, npc.charos.loc)
    :addDialogStep("What do you think about this device?", "Leave")
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.showTabletToCharos = NpcStep:new(self, "Show Charos the dragonkin tablet.", npc.charos.id, npc.charos.loc)
    :addDialogStep("What do you think about this tablet?", "Leave")
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.getArtefactsBack = NpcStep:new(
    self,
    "Get the dragonkin device and tablet back from Charos at the dragonkin gate.",
    npc.charos.id,
    npc.charos.loc
  )
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.talkToHannibusAtFarm = NpcStep
    :new(self, "Talk to Hannibus next to Prehistoric Potterington.", npc.hannibusFarm.id, npc.hannibusFarm.loc)
    :addDialogStep("Leave")
  self.enterDream = NpcStep:new(self, "Talk to Hannibus to enter the shared dream.", npc.hannibusUpper.id, npc.hannibusUpper.loc)
    :addDialogStep("Yes.")
  self.startMemory = NpcStep:new(self, "Talk to Hannibus to start the caretakers' memory.", npc.hannibusUpper.id, npc.hannibusUpper.loc)
    :addDialogStep("Yes.")
  self.watchCaretaker =
    NpcStep:new(self, "Watch the Nodon caretaker until you learn the pylon passcode.", npc.codeCaretaker.id, npc.codeCaretaker.loc)
      :setMaxRoamRange(64)
  self.leaveDream = NpcStep:new(self, "Talk to Hannibus to leave the dream.", npc.hannibusUpper.id, npc.hannibusUpper.loc)
    :addDialogStepWithExclusion("No.", self.exitDreamMenu)
    :addDialogStepWithExclusion("Yes.", self.startMemoryMenu)
  self.followCaretaker = NpcStep:new(self, "Follow the Nodon caretaker who leaves the room, and stay close.", npc.caretaker.id)
    :setMaxRoamRange(64)
  self.enterKindraDream = NpcStep
    :new(self, "Talk to Hannibus to enter the Kindra council dream.", npc.hannibusLower.id, npc.hannibusLower.loc)
    :addDialogStep("Yes.")
  self.talkToHannibusAtPool =
    NpcStep:new(self, "Talk to Hannibus up the path to the east and north. Finish the dialog.", npc.hannibusPool.id, npc.hannibusPool.loc)
      :addDialogStep("Yes.", "Continue memory")
      :addDialogStepWithExclusion("No.", Logic.NOT(self.audioMenu))
  self.fightKerapac = NpcStep:new(self, "'Fight' Kerapac.", npc.kerapacFight.id, npc.kerapacFight.loc)
  self.talkToKerapac = NpcStep:new(self, "Talk to Kerapac or click away to skip it.", npc.kerapac.id, npc.kerapac.loc)
  self.finishCharosTalk = DetailedStep:new(self, "Finish the dialog with Charos or click away to skip it.")
  self.restartKerapacScene = LocStep:new(self, "Go into the hibernatorium, then come back out.", loc.frontDoor.id, loc.frontDoor.loc)
  self.leaveLowerChamber = LocStep:new(self, "Leave the hibernatorium.", loc.lowerExit.id, loc.lowerExit.loc)
  self.reportToSerenTalk = NpcStep:new(self, "Talk to Seren.", npc.seren.id, npc.seren.loc)
  self.askPrimroseAboutGail = NpcStep
    :new(self, "Talk to Primrose west of the Piscatoris Fishing Colony.", npc.primrose.id, npc.primrose.loc)
    :addDialogStep("Ask about Desperate Measures.", "Ask about Gail.", "What was it like being her?")
    :addRecommended(self.memoryStrands, self.staff)
    :addTele()
  self.askPrimroseAboutNeedle = NpcStep
    :new(self, "Talk to Primrose west of the Piscatoris Fishing Colony.", npc.primrose.id, npc.primrose.loc)
    :addDialogStep("Ask about Desperate Measures.", "Ask about the Needle")
    :addDialogStepWithExclusion("Can the Needle be destroyed?", self.destroyAsked)
    :addDialogStepWithExclusion("Does the Needle have any weaknesses?", self.weaknessAsked)
    :addDialogStepWithExclusion("Can the Needle be counteracted?", self.counteractAsked)
    :addRecommended(self.memoryStrands, self.staff)
    :addTele()
  self.talkToPrimrose = ConditionalStep:new(self, self.askPrimroseAboutNeedle, "Talk to Primrose west of the Piscatoris Fishing Colony.")
    :addStep(Logic.NOT(self.gailAsked), self.askPrimroseAboutGail) --exclusions don't seem to handle multiple things behind one condition well, so I had to split it into 2 separate steps
  self.returnToSerenTalk = NpcStep:new(self, "Talk to Seren.", npc.seren.id, npc.seren.loc)
  self.talkToRugMerchant = NpcStep:new(
    self,
    "Right-click the rug merchant at the Shantay Pass and choose Travel.",
    npc.rugMerchant.id,
    npc.rugMerchant.loc,
    self.carpetFare
  )
    :setRightClick()
    :addRecommended(self.heartTeleportRow)
    :addTele(Lodestones.AlKharid)
  self.talkToSerenAtHeart =
    NpcStep:new(self, "Talk to Seren outside the Heart of Gielinor.", npc.serenHeart.id, npc.serenHeart.loc, self.noFollower, self.oneSlot)
      :addDialogStep("Yes.")
  self.reclaimEye = NpcStep:new(self, "Ask Seren for the Eye of Jas back.", npc.seren.id, npc.seren.loc, self.oneSlot)
  self.talkToCharosWithEye = NpcStep
    :new(self, "Talk to Charos by the Anachronia lodestone.", npc.charosCamp.id, npc.charosCamp.loc, self.eyeOfJas)
    :addDialogStep("Will it kill him?", "What will it do?", "Leave.")
    :addTele(Lodestones.Anachronia)
  self.talkToThokAtCamp = NpcStep:new(self, "Talk to Thok by the Anachronia lodestone.", npc.thokCamp.id, npc.thokCamp.loc, self.emptyHands)
    :addDialogStep("I'm ready.", "Yes, I would like to play the easy version.")
  self.setCharosTarget =
    NpcStep:new(self, "Finish dialog, then right-click Charos and choose Target settings.", npc.charosDefence.id, npc.charosDefence.loc)
      :setRightClick()
      :addDialogStep("Closest")
  self.moveHannibus = NpcStep:new(
    self,
    "Click Hannibus, then the tile just south of him, then finish the rest of the dialog.",
    npc.hannibusDefence.id,
    npc.hannibusDefence.loc
  ):addTiles({ loc.hannibusTile.loc })
  self.talkToCharosAfterFight = NpcStep:new(self, "Talk to Charos by the Anachronia lodestone.", npc.charosCamp.id, npc.charosCamp.loc)
    :addTele(Lodestones.Anachronia)
  self.getTheMeasure = NpcStep
    :new(self, "Talk to Charos at the dragonkin gate.", npc.charos.id, npc.charos.loc, self.oneSlot, self.measureBanked)
    :addDialogStep("Condemn Kerapac.", "Defend Kerapac.")
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.getTheMeasureBankUnknown = NpcStep
    :new(
      self,
      "Talk to Charos at the dragonkin gate.<br>The helper can't tell if you have the Measure banked from Fate of the Gods. Open your bank to update.",
      npc.charos.id,
      npc.charos.loc,
      self.oneSlot
    )
    :addDialogStep("Condemn Kerapac.", "Defend Kerapac.")
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.getAnotherMeasure = NpcStep:new(
    self,
    "Talk to Charos at the dragonkin gate for The Measure.",
    npc.charos.id,
    npc.charos.loc,
    self.oneSlot,
    self.measureBanked
  )
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.reportMeasurements = NpcStep:new(self, "Talk to Charos at the dragonkin gate.", npc.charos.id, npc.charos.loc)
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.teleportToLodestone = DetailedStep:new(self, "Teleport to the Anachronia lodestone."):addTele(Lodestones.Anachronia)
  self.attackDragon = NpcStep:new(self, "Kill the black stone dragon.", npc.dragon.id, npc.dragon.loc)
    :addRecommended(self.food, self.combatGear)
  self.finishWithSeren = NpcStep:new(self, "Talk to Seren.", npc.seren.id, npc.seren.loc, self.rewardSlots):addDialogStep(
    "Kerapac got what he deserved.",
    "I didn't want him bound.",
    "Kerapac has been contained.",
    "Tell Seren about the shadow anima.",
    "Keep quiet about Guthix's gift."
  )

  self.climbCouncilStairs =
    LocStep:new(self, "Climb the stairs in Burthorpe Castle.", loc.councilStairs.id, loc.councilStairs.loc):addDialogStep("No."):addTele()
  self.climbToSerenForRewards = self.climbCouncilStairs:copy():addRequirements(self.rewardSlots)
  self.climbToSerenForEye = self.climbCouncilStairs:copy():addRequirements(self.oneSlot)
  self.uncoverRemains = LocStep:parent(self, "Uncover the dragonkin remains south of Charos.", loc.remains.id, loc.remains.loc)
    :addDialogStep("Leave")
  self.excavateRemains = LocStep:parent(self, "Excavate the dragonkin remains south of Charos.", loc.remains.id, loc.remains.loc)
    :addRecommended(self.digSlots)
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.restoreDevice = LocStep:new(
    self,
    "Restore the device at the workbench up the stairs east of the lodestone.",
    loc.workbench.id,
    loc.workbench.loc,
    self.damagedDevice,
    self.enoughOrthenglass
  )
    :makes(id.Obj.ARCH_QUEST_DM_DRAGONKIN_DEVICE)
    :addTele(Lodestones.Anachronia)
  self.uncoverRubble = LocStep:parent(self, "Uncover the orthen rubble north of Charos.", loc.rubble.id, loc.rubble.loc)
    :addDialogStep("Leave")
  self.excavateRubble = LocStep:parent(self, "Excavate the orthen rubble north of Charos.", loc.rubble.id, loc.rubble.loc)
    :addRecommended(self.digSlots)
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.restoreTablet = LocStep:new(
    self,
    "Restore the tablet at the workbench up the stairs east of the lodestone.",
    loc.workbench.id,
    loc.workbench.loc,
    self.damagedTablet,
    self.enoughOrthenglass
  )
    :makes(id.Obj.ARCH_QUEST_DM_DRAGONKIN_TABLET)
    :addTele(Lodestones.Anachronia)
  self.excavateOrthenglass = LocStep:new(
    self,
    "Excavate the orthenglass cache north-west of the roots.",
    loc.orthenglassCache.id,
    loc.orthenglassCache.loc,
    self.enoughOrthenglass
  ):addRoute(table.unpack(route.rootsToOrthenglass))
  self.depositOrthenglass = LocStep:new(
    self,
    "Deposit your orthenglass in the material storage next to the workbench.",
    loc.storageContainer.id,
    loc.storageContainer.loc
  )
    :addCoords(loc.storageContainer.loc)
    :addTele(Lodestones.Anachronia)
  self.depositNotedOrthenglass = LocStep:new(
    self,
    "Deposit your noted orthenglass in the material storage next to the workbench.",
    loc.storageContainer.id,
    loc.storageContainer.loc,
    self.notedOrthenglass
  )
    :addCoords(loc.storageContainer.loc)
    :addTele(Lodestones.Anachronia)
  self.climbManorStairs = LocStep
    :new(self, "Climb the stairs in the Manor Farm house north of Ardougne.", loc.manorStairs.id, loc.manorStairs.loc)
    :addDialogStep("Leave")
    :addTele()
  self.useMysticalTree = LocStep:new(self, "Use the mystical tree.", loc.mysticalTree.id, loc.mysticalTree.loc)
  self.climbCliffFace = LocStep:new(self, "Climb the cliff face north of the base camp.", loc.cliffFace.id, loc.cliffFace.loc)
    :addDialogStep("Leave")
    :addTele(Lodestones.Anachronia)
  self.climbUpperCliffFace = LocStep:new(self, "Climb the next cliff face.", loc.upperCliffFace.id, loc.upperCliffFace.loc)
  self.crossFirstTemple = LocStep:new(self, "Cross the ruined temple.", loc.firstTemple.id, loc.firstTemple.loc)
  self.crossSecondTemple = LocStep:new(self, "Cross the next ruined temple.", loc.secondTemple.id, loc.secondTemple.loc)
  self.enterCave = LocStep:new(self, "Go through the cave entrance.", loc.caveEntrance.id, loc.caveEntrance.loc)
  self.crossRoots = LocStep:new(self, "Cross the roots.", loc.roots.id, loc.roots.loc)
  self.enterUpperDoor =
    LocStep:new(self, "Go through the door of the ruins in the north-east.", loc.upperDoor.id, loc.upperDoor.loc, self.device, self.tablet)
      :addRoute(table.unpack(route.rootsToUpperDoor))
  self.reenterUpperDoor = LocStep:new(self, "Go back in through the door.", loc.upperDoor.id, loc.upperDoor.loc)
  self.inspectDreamPylon = LocStep:parent(self, "Inspect the pylon in the south-east corner.", loc.dreamSymbolA.id, loc.dreamSymbolA.loc)
  self.setDreamSymbols = LocStep:parent(
    self,
    "Set the pylon's symbols to 4, 1 and 3, left to right.",
    { loc.dreamSymbolA.id, loc.dreamSymbolB.id, loc.dreamSymbolC.id },
    loc.dreamSymbolB.loc
  )
    :addTiles({ loc.dreamSymbolA.loc }, self.pylonLabels.dreamA)
    :addTiles({ loc.dreamSymbolB.loc }, self.pylonLabels.dreamB)
    :addTiles({ loc.dreamSymbolC.loc }, self.pylonLabels.dreamC)
  self.leaveHibernatorium = LocStep:new(self, "Leave through the door to the south.", loc.exitDoor.id, loc.exitDoor.loc)
  self.leaveWithCaretaker = LocStep:new(self, "Leave the room to follow the caretaker.", loc.exitDoor.id, loc.exitDoor.loc)
    :addCoords(loc.exitDoor.loc)
  self.answerFrontDoor = LocStep:new(self, "Go through the front door on the north side of the ruins.", loc.frontDoor.id, loc.frontDoor.loc)
    :addDialogStep("Hepencaraun!")
  self.frontDoorHint =
    LocStep:new(self, "Go through the front door and give the caretaker's passphrase.", loc.frontDoor.id, loc.frontDoor.loc)
  self.goThroughShantayGate = LocStep:new(self, "Go through the Shantay Pass gate.", loc.shantayGate.id, loc.shantayGate.loc)
  self.takeLift = LocStep:new(self, "Take the lift up to the desert.", loc.heartLift.id, loc.heartLift.loc)
    :addDialogStep("Yes, I'd like to leave.")
  self.enterLab = LocStep:parent(self, "Go into Kerapac's lab where Thok and Charos stood.", loc.labEntrance.id, loc.labEntrance.loc)
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.reenterLab = LocStep:parent(self, "Go back into Kerapac's lab at the dragonkin gate.", loc.labEntrance.id, loc.labEntrance.loc)
    :addTiles({ loc.cliffFace.loc }, { colour = Settings.get("warningColour") >> 8, cross = true })
    :addTele(Lodestones.Anachronia)
  self.setBikSymbols = LocStep:parent(
    self,
    "Set the south-west pylon's symbols to 2, 1 and 4, left to right.",
    { loc.bikA.id, loc.bikB.id, loc.bikC.id },
    loc.bikB.loc
  )
    :addTiles({ loc.bikA.loc }, self.pylonLabels.bikA)
    :addTiles({ loc.bikB.loc }, self.pylonLabels.bikB)
    :addTiles({ loc.bikC.loc }, self.pylonLabels.bikC)
  self.setWenSymbols = LocStep:parent(
    self,
    "Set the north-west pylon's symbols to 7, 1 and 5, left to right.",
    { loc.wenA.id, loc.wenB.id, loc.wenC.id },
    loc.wenB.loc
  )
    :addTiles({ loc.wenA.loc }, self.pylonLabels.wenA)
    :addTiles({ loc.wenB.loc }, self.pylonLabels.wenB)
    :addTiles({ loc.wenC.loc }, self.pylonLabels.wenC)
  self.setJasSymbols = LocStep:parent(
    self,
    "Set the north-east pylon's symbols to 4, 1 and 6, left to right.",
    { loc.jasA.id, loc.jasB.id, loc.jasC.id },
    loc.jasB.loc
  )
    :addTiles({ loc.jasA.loc }, self.pylonLabels.jasA)
    :addTiles({ loc.jasB.loc }, self.pylonLabels.jasB)
    :addTiles({ loc.jasC.loc }, self.pylonLabels.jasC)
  self.setFulSymbols = LocStep:parent(
    self,
    "Set the south-east pylon's symbols to 3, 1 and 4, left to right.",
    { loc.fulA.id, loc.fulB.id, loc.fulC.id },
    loc.fulB.loc
  )
    :addTiles({ loc.fulA.loc }, self.pylonLabels.fulA)
    :addTiles({ loc.fulB.loc }, self.pylonLabels.fulB)
    :addTiles({ loc.fulC.loc }, self.pylonLabels.fulC)
  self.leaveLab = LocStep:new(self, "Leave through the lab exit.", loc.labExit.id, loc.labExit.loc)
    :addDialogStep("Yes.")
    :addRoute(table.unpack(route.labExit))

  self.walkEastAfterTalk = DetailedStep:new(self, "After the dialog, walk to the east.", self.storyZone1:centre())
    :addHighlightZones(self.storyZone1)
  self.walkEast = DetailedStep:new(self, "Walk east.", self.storyZone2:centre()):addHighlightZones(self.storyZone2)
  self.walkSouthEast = DetailedStep:new(self, "Walk south-east.", self.storyZone3:centre()):addHighlightZones(self.storyZone3)
  self.followLaniakea = DetailedStep:new(self, "Follow Laniakea across the bridge.", self.storyZone4:centre())
    :addHighlightZones(self.storyZone4)
  self.useFairyRing = DetailedStep:new(self, "Use a fairy ring to travel to AKQ.", nil, self.staffWielded)
  self.breakHeartTeleport = DetailedStep:new(self, "Break The Heart teleport.", nil, self.heartTeleport)
  self.useNardahTeleport = DetailedStep:new(self, "Use your desert amulet's Nardah teleport.", nil, self.desertAmulet)
  self.askJasAboutKerapac = DetailedStep:new(self, "Ask Jas for help.", self.jasArea:centre())
    :hideArrow()
    :addDialogStep("Ask about Kerapac.", "Can you intervene?", "Why not?", "Point out her power.")
  self.askJasAboutNeedle = DetailedStep:new(self, "Ask Jas for help.", self.jasArea:centre())
    :hideArrow()
    :addDialogStepWithExclusion("Ask about something else.", self.needleMenuOpen)
    :addDialogStep("Ask about the Needle.", "Can it be stopped?")
  self.askJasForHelp = DetailedStep:new(self, "Ask Jas for help.", self.jasArea:centre())
    :hideArrow()
    :addDialogStep("Ask about something else.", "Can you help?")
  self.askJas = PuzzleWrapperStep:new(
    self,
    ConditionalStep:new(self, self.askJasForHelp, "Ask Jas for help.")
      :addStep(Logic.NOT(self.barrierRevealed), self.askJasAboutKerapac)
      :addStep(Logic.NOT(self.needleControlKnown), self.askJasAboutNeedle),
    "Persuade Jas to help you."
  )
  self.standByCharos =
    DetailedStep:new(self, "Stand two tiles west of Charos.", self.standTile:centre()):hideArrow():addHighlightZones(self.standTile)
  self.defendCamp = DetailedStep:new(self, "Defend the archaeologists until all five waves are beaten.")
  self.measureArea1 = DetailedStep
    :new(self, "Use The Measure through the archway north of Charos's spot.", self.spot1:centre(), self.measure)
    :addHighlightZones(self.spot1, { item = id.Obj.TPR_THE_MEASURE_INV })
  self.measureArea4 = DetailedStep:new(self, "Use The Measure north of the roots, through two arches.", self.spot4:centre(), self.measure)
    :addHighlightZones(self.spot4, { item = id.Obj.TPR_THE_MEASURE_INV })
  self.measureArea3 = DetailedStep
    :new(self, "Use The Measure in the dragonkin ruins far west of the lodestone.", self.spot3:centre(), self.measure)
    :addTele(Lodestones.Anachronia)
    :addRoute(table.unpack(route.lodestoneToArea3))
    :addHighlightZones(self.spot3, { item = id.Obj.TPR_THE_MEASURE_INV })
  self.measureArea3FromCrypt = DetailedStep
    :new(self, "Use The Measure in the dragonkin ruins south-west of here.", self.spot3:centre(), self.measure)
    :addHighlightZones(self.spot3, { item = id.Obj.TPR_THE_MEASURE_INV })
  self.useBaseCampDevice =
    LocStep:new(self, "Use the Orthen teleportation device east of the lodestone.", loc.baseCampDevice.id, loc.baseCampDevice.loc)
      :addDialogStep("Leave")
      :addTele(Lodestones.Anachronia)
  self.leaveOutpost = DetailedStep:new(self, "Leave the outpost by its west side.", loc.pastOutpost.loc)
    :addRoute(table.unpack(route.leaveOutpost))
  self.measureArea2 = DetailedStep:new(self, "Use The Measure up the stairs east of here.", self.spot2:centre(), self.measure)
    :addRoute(table.unpack(route.area3ToArea2))
  self.measureArea2:addHighlightZones(self.spot2Stairs)
  self.measureArea2:addHighlightZones(self.spot2, { item = id.Obj.TPR_THE_MEASURE_INV })
  self.watchKillCutscene = DetailedStep:new(self, "Watch the cutscene.")
    :addDialogStep("Attempt to reason with Kerapac.", "He's beyond reason.", "I'm sorry, I didn't know.", "You got what you deserved.")
    :setAllowInCutscene()
  self.escapeHint = DetailedStep:new(self, "Escape the lab before it collapses."):addDialogStep("Yes.")
  self.runSouth = DetailedStep:new(self, "Run south from the dragon's room.", self.escapeNorth:centre())
    :addDialogStep("Yes.")
    :addHighlightZones(self.escapeNorth)
  self.waitSouth = DetailedStep:new(self, "Run south-east and wait there for the way to open.", self.escapeSouth:centre())
    :addDialogStep("Yes.")
    :addHighlightZones(self.escapeSouth)
  self.runEast = DetailedStep:new(self, "Run east.", self.escapeEast:centre()):addDialogStep("Yes."):addHighlightZones(self.escapeEast)
  self.runBackNorthWest =
    DetailedStep:new(self, "Run back north-west.", self.escapeMiddle:centre()):addDialogStep("Yes."):addHighlightZones(self.escapeMiddle)
  self.runWest = DetailedStep:new(self, "Run west.", self.escapeWest:centre()):addDialogStep("Yes."):addHighlightZones(self.escapeWest)

  self.openFavourites = WidgetStep:new(
    self,
    "Click the currency pouch button.",
    { { interfaceId = 1473, staticId = 10, categoryId = 1, dynamicId = 2 } },
    "dynamic"
  )
  self.teleportFromFavourites = {}
  for slot = 1, 8 do
    self.teleportFromFavourites[slot] = WidgetStep:new(
      self,
      "Right-click the memory strands and choose Teleport.",
      { { interfaceId = 1473, staticId = 21, categoryId = 0, dynamicId = 9 + slot } },
      "dynamic"
    )
  end
  self.openPouch = WidgetStep:new(
    self,
    "Right-click the currency pouch button and choose View All Currency.",
    { { interfaceId = 1473, staticId = 10, categoryId = 1, dynamicId = 2 } },
    "dynamic"
  )
  self.openDiversions = WidgetStep:new(self, "Open Distractions and Diversions.", { id.Component.CURRENCY__ACCORDION_DND_BUTTON_LAYER })
  self.teleportWithStrands = WidgetStep:new(
    self,
    "Right-click the memory strands and choose Teleport.",
    { { interfaceId = 1790, staticId = 38, categoryId = 0, dynamicId = 55 } },
    "dynamic"
  )
  self.flyToNardah = WidgetStep:new(self, "Fly to Nardah.", { id.Component.MAGIC_CARPET__NARDAH_BUTTON_ACTIVE_LAYER })
    :addRequirements(self.carpetFare)
  self.fastTravelToCrypt = WidgetStep:new(
    self,
    "Right-click Crypt and choose Fast travel.",
    { { interfaceId = 71, staticId = 9, categoryId = 0, dynamicId = 1 } },
    "dynamic"
  )
  self.fastTravelToOutpost = WidgetStep:new(
    self,
    "Right-click Outpost and choose Fast travel.",
    { { interfaceId = 71, staticId = 9, categoryId = 0, dynamicId = 2 } },
    "dynamic"
  )
  self.clickFastTravel = WidgetStep:new(self, "Click Fast travel.", { id.Component.ARCH_ORTHEN_SITE_MAP__TELEPORT_BUTTON_CONTROL_LAYER })
  self.pressStart = WidgetStep:new(self, "Press Start.", { id.Component.NPC_SPAWNER_WAVE_OVERLAY__START_ENCOUNTER_BUTTON })

  self.setDreamPylon = PuzzleWrapperStep:new(self, self.setDreamSymbols, "Set the pylon's three symbols to the ones the caretaker entered.")
  self.frontDoor = PuzzleWrapperStep:new(self, self.answerFrontDoor, self.frontDoorHint)
  self.disablePylonsSolver = PuzzleWrapperStep:new(
    self,
    ConditionalStep:new(self, self.setFulSymbols, "Disable the four pylons.")
      :addStep(Logic.NOT(self.bikOff), self.setBikSymbols)
      :addStep(Logic.NOT(self.wenOff), self.setWenSymbols)
      :addStep(Logic.NOT(self.jasOff), self.setJasSymbols),
    "Disable the four pylons. Kerapac's tablet on the lectern in the south-west room holds the clues."
  )

  local function overCourse(destination, text)
    return ConditionalStep:new(self, self.climbCliffFace, text)
      :addStep(self.inOutpost, self.leaveOutpost)
      :addStep(self.onCaveLanding, self.crossRoots)
      :addStep(self.inPastRoots, destination)
      :addStep(self.inTempleYard, self.enterCave)
      :addStep(self.inTempleLane, self.crossSecondTemple)
      :addStep(self.onUpperLedge, self.crossFirstTemple)
      :addStep(self.onCliffTop, self.climbUpperCliffFace)
  end

  self.toOrthenglass = overCourse(self.excavateOrthenglass, "Get 50 orthenglass from the cache past the roots.")
  self.getOrthenglass = ConditionalStep:new(self, self.toOrthenglass, "Get 50 orthenglass from the cache past the roots.")
    :addStep(self.backpackFull, self.depositOrthenglass)
  self.toUpperDoor = overCourse(self.enterUpperDoor, "Go back to the Nodon hibernatorium.")
    :addStep(Logic.AND(self.canUseOutpost, self.siteMapOpen, self.sitePopupShown, self.outpostPopupOpen), self.clickFastTravel)
    :addStep(Logic.AND(self.canUseOutpost, self.siteMapOpen), self.fastTravelToOutpost)
    :addStep(self.canUseOutpost, self.useBaseCampDevice)
  self.toFrontDoor = overCourse(self.frontDoor, "Go to the front door of the Nodon hibernatorium.")
    :addStep(Logic.AND(self.canUseOutpost, self.siteMapOpen, self.sitePopupShown, self.outpostPopupOpen), self.clickFastTravel)
    :addStep(Logic.AND(self.canUseOutpost, self.siteMapOpen), self.fastTravelToOutpost)
    :addStep(self.canUseOutpost, self.useBaseCampDevice)
  self.toArea4 = overCourse(self.measureArea4, "Take the Agility course to the jadinko spot.")

  self.startQuest = ConditionalStep:new(self, self.climbCouncilStairs, "Talk to Seren in Burthorpe Castle.")
    :addStep(self.inCouncilRoom, self.talkToSeren)
  self.thoksSaga = ConditionalStep:new(self, self.restartSaga, "Listen to Thok's saga.")
    :addStep(Logic.AND(self.inInstance, self.trigger4), self.followLaniakea)
    :addStep(Logic.AND(self.inInstance, self.trigger3), self.talkToLaniakea)
    :addStep(Logic.AND(self.inInstance, self.trigger2, self.lizardsDead), self.walkSouthEast)
    :addStep(Logic.AND(self.inInstance, self.trigger2), self.smashSecondLizards)
    :addStep(Logic.AND(self.inInstance, self.trigger1, self.lizardsDead), self.walkEast)
    :addStep(Logic.AND(self.inInstance, self.trigger1), self.smashFirstLizards)
    :addStep(self.inInstance, self.walkEastAfterTalk)
  self.restoreTheDevice = ConditionalStep:new(self, self.restoreDevice, "Restore the dragonkin device.")
    :addStep(Logic.NOT(self.damagedDevice), self.excavateRemains)
    :addStep(self.notedOrthenglass, self.depositNotedOrthenglass)
    :addStep(Logic.NOT(self.enoughOrthenglass), self.getOrthenglass)
  self.restoreTheTablet = ConditionalStep:new(self, self.restoreTablet, "Restore the dragonkin tablet.")
    :addStep(Logic.NOT(self.damagedTablet), self.excavateRubble)
    :addStep(self.notedOrthenglass, self.depositNotedOrthenglass)
    :addStep(Logic.NOT(self.enoughOrthenglass), self.getOrthenglass)
  self.visitHannibus = ConditionalStep:new(self, self.climbManorStairs, "Talk to Hannibus on the Dinosaur Farm.")
    :addStep(self.nearFarm, self.talkToHannibusAtFarm)
    :addStep(self.onManorFirstFloor, self.useMysticalTree)
  self.enterHibernatorium = ConditionalStep:new(self, self.toUpperDoor, "Go to the Nodon hibernatorium.")
    :addStep(Logic.OR(Logic.NOT(self.device), Logic.NOT(self.tablet)), self.getArtefactsBack)
  self.enterNodonDream = ConditionalStep:new(self, self.toUpperDoor, "Enter the Nodon shared dream.")
    :addStep(self.inUpperRoom, self.enterDream)
  self.nodonDream = ConditionalStep:new(self, self.toUpperDoor, "Learn the pylon code and the passphrase.")
    :addStep(Logic.AND(self.passcodeSet, self.passphraseKnown, self.dreaming, self.inUpperRoom), self.leaveDream)
    :addStep(Logic.AND(self.passcodeSet, self.passphraseKnown, self.dreaming), self.reenterUpperDoor)
    :addStep(Logic.AND(self.passcodeSet, self.passphraseKnown, self.inUpperRoom), self.leaveHibernatorium)
    :addStep(Logic.AND(self.passcodeSet, self.passphraseKnown), self.toFrontDoor)
    :addStep(
      Logic.AND(self.passcodeSet, self.dreaming, self.memoryRunning, self.inUpperRoom, Logic.NOT(self.caretakerInRoom)),
      self.leaveWithCaretaker
    )
    :addStep(Logic.AND(self.passcodeSet, self.dreaming, self.memoryRunning), self.followCaretaker)
    :addStep(Logic.AND(self.passcodeSet, self.dreaming, self.inUpperRoom), self.startMemory)
    :addStep(Logic.AND(self.passcodeSet, self.dreaming), self.reenterUpperDoor)
    :addStep(Logic.AND(self.passcodeSet, self.inUpperRoom), self.enterDream)
    :addStep(Logic.AND(self.passcodeSeen, self.dreaming), self.leaveDream)
    :addStep(Logic.AND(self.passcodeSeen, self.inUpperRoom), self.setDreamPylon)
    :addStep(Logic.AND(Logic.NOT(self.passcodeSet), Logic.NOT(self.passcodeSeen), self.dreaming, self.memoryRunning), self.watchCaretaker)
    :addStep(
      Logic.AND(Logic.NOT(self.passcodeSet), Logic.NOT(self.passcodeSeen), self.dreaming, self.dreamCodeShown),
      self.inspectDreamPylon
    )
    :addStep(Logic.AND(Logic.NOT(self.passcodeSet), Logic.NOT(self.passcodeSeen), self.dreaming), self.startMemory)
    :addStep(Logic.AND(Logic.NOT(self.passcodeSet), Logic.NOT(self.passcodeSeen), self.inUpperRoom), self.enterDream)
  self.enterKindraDreamStage = ConditionalStep:new(self, self.toFrontDoor, "Enter the Kindra council dream.")
    :addStep(self.inLowerChamber, self.enterKindraDream)
  self.kindraCouncil = ConditionalStep:new(self, self.toFrontDoor, "Watch the Kindra council memory.")
    :addStep(self.dreaming, self.talkToHannibusAtPool)
    :addStep(self.inLowerChamber, self.enterKindraDream)
  self.faceKerapac = ConditionalStep:new(self, self.restartKerapacScene, "Face Kerapac.")
    :addStep(self.kerapacHere, self.fightKerapac)
    :addStep(self.kerapacTalkHere, self.talkToKerapac)
    :addStep(self.charosTalking, self.finishCharosTalk)
    :addStep(self.inLowerChamber, self.leaveLowerChamber)
  self.reportToSeren = ConditionalStep:new(self, self.climbCouncilStairs, "Tell Seren about Kerapac.")
    :addStep(self.inCouncilRoom, self.reportToSerenTalk)
  self.askPrimrose = ConditionalStep:new(self, self.talkToPrimrose, "Ask Primrose about the Needle.")
    :addStep(self.nearPrimrose, self.talkToPrimrose)
    :addStep(Logic.AND(self.memoryStrands, self.pouchOpen, self.diversionsShown), self.teleportWithStrands)
    :addStep(Logic.AND(self.memoryStrands, self.pouchOpen), self.openDiversions)
  for slot = 1, 8 do
    self.askPrimrose:addStep(
      Logic.AND(self.memoryStrands, self.favouritesOpen, self.strandsFavourites[slot]),
      self.teleportFromFavourites[slot]
    )
  end
  self.askPrimrose
    :addStep(Logic.AND(self.memoryStrands, self.strandsFavourite), self.openFavourites)
    :addStep(self.memoryStrands, self.openPouch)
    :addStep(self.ft2Done, self.useFairyRing)
  self.returnToSeren = ConditionalStep:new(self, self.climbCouncilStairs, "Talk to Seren again.")
    :addStep(self.inCouncilRoom, self.returnToSerenTalk)
  self.meetJas = ConditionalStep:new(self, self.talkToRugMerchant, "Meet Jas with Seren at the Heart of Gielinor.")
    :addStep(self.inHeartArea, self.talkToSerenAtHeart)
    :addStep(self.inHeartLanding, self.takeLift)
    :addStep(self.carpetOpen, self.flyToNardah)
    :addStep(self.inShantayPass, self.goThroughShantayGate)
    :addStep(Logic.AND(self.heartTeleport, self.talesDone), self.breakHeartTeleport)
    :addStep(Logic.AND(self.desertAmulet, self.desertAmuletUnlocked), self.useNardahTeleport)
    :addStep(self.inJasArea, self.askJas)
  self.getEyeBack = ConditionalStep:new(self, self.climbToSerenForEye, "Get the Eye of Jas back from Seren in Burthorpe Castle.")
    :addStep(self.inCouncilRoom, self.reclaimEye)
  self.returnToCharos = ConditionalStep:new(self, self.talkToCharosWithEye, "Talk to Charos by the Anachronia lodestone.")
    :addStep(Logic.NOT(self.eyeOfJas), self.getEyeBack)
  self.dinosaurInvasion = ConditionalStep:new(self, self.talkToThokAtCamp, "Defend the base camp."):addStep(
    self.inDefence,
    PuzzleWrapperStep:new(
      self,
      ConditionalStep:new(self, self.setCharosTarget, "Defend the base camp.")
        :addStep(Logic.AND(self.onboarded, self.startShown, self.onStandTile), self.pressStart)
        :addStep(Logic.AND(self.onboarded, self.startShown), self.standByCharos)
        :addStep(self.onboarded, self.defendCamp)
        :addStep(self.targetSet, self.moveHannibus),
      "Defend the archaeologists from the dinosaurs. Press Start when you're ready."
    )
  )
  self.getMeasure =
    ConditionalStep:new(self, self.getTheMeasure, "Talk to Charos at the dragonkin gate.")
      :addStep(Logic.AND(self.fotgDone, Logic.NOT(self.measure), Logic.NOT(self.measureBankSeen)), self.getTheMeasureBankUnknown)
  self.reportToCharos = ConditionalStep:new(self, self.reportMeasurements, "Talk to Charos at the dragonkin gate.")
    :addStep(self.inWestRuins, self.teleportToLodestone) --had to make a step for it, because the :addTele thought I was too close and I didn't see a way to override it.
  self.toArea3 = ConditionalStep:new(self, self.measureArea3, "Use The Measure in the dragonkin ruins far west of the lodestone.")
    :addStep(Logic.AND(self.canUseCrypt, self.inWestRuins), self.measureArea3FromCrypt)
    :addStep(Logic.AND(self.canUseCrypt, self.siteMapOpen, self.sitePopupShown, self.cryptPopupOpen), self.clickFastTravel)
    :addStep(Logic.AND(self.canUseCrypt, self.siteMapOpen), self.fastTravelToCrypt)
    :addStep(self.canUseCrypt, self.useBaseCampDevice)
  self.measureTheAnima = ConditionalStep:new(self, self.measureArea2, "Measure the anima at the four spots.")
    :addStep(Logic.NOT(self.measure), self.getAnotherMeasure)
    :addStep(Logic.NOT(self.area1Done), self.measureArea1)
    :addStep(Logic.NOT(self.area4Done), self.toArea4)
    :addStep(Logic.NOT(self.area3Done), self.toArea3)
  self.disablePylons = ConditionalStep:new(self, self.reenterLab, "Disable the lab's four pylons.")
    :addStep(self.inLab, self.disablePylonsSolver)
  self.killDragon = ConditionalStep:new(self, self.reenterLab, "Kill the black stone dragon."):addStep(self.inLab, self.attackDragon)
  self.escapeLab = ConditionalStep:new(self, self.reenterLab, "Escape the lab.")
    :addStep(
      Logic.AND(self.inLab, self.escapeStarted),
      PuzzleWrapperStep:new(
        self,
        ConditionalStep:new(self, self.runSouth, "Escape the lab.")
          :addStep(self.escapeAt9, self.leaveLab)
          :addStep(self.escapeAt7, self.runWest)
          :addStep(self.escapeAt6, self.runBackNorthWest)
          :addStep(self.escapeAt5, self.runEast)
          :addStep(self.escapeAt3, self.waitSouth),
        self.escapeHint
      )
    )
    :addStep(self.inLab, self.watchKillCutscene)
  self.finishQuest = ConditionalStep:new(self, self.climbToSerenForRewards, "Talk to Seren to finish the quest.")
    :addStep(self.inCouncilRoom, self.finishWithSeren)
end

function Dm:loadSteps()
  return {
    [0] = self.startQuest,
    [10] = self.startQuest,
    [20] = self.talkToMordaut,
    [30] = self.findThokAndCharos,
    [35] = self.findThokAndCharos,
    [40] = self.thoksSaga,
    [50] = self.finishSagaTalk,
    [55] = self.uncoverRemains,
    [60] = self.restoreTheDevice,
    [70] = self.showDeviceToCharos,
    [80] = self.uncoverRubble,
    [85] = self.restoreTheTablet,
    [90] = self.showTabletToCharos,
    [110] = self.visitHannibus,
    [115] = self.visitHannibus,
    [120] = self.enterHibernatorium,
    [125] = self.enterNodonDream,
    [130] = self.nodonDream,
    [135] = self.enterKindraDreamStage,
    [140] = self.kindraCouncil,
    [145] = self.kindraCouncil,
    [150] = self.faceKerapac,
    [160] = self.reportToSeren,
    [170] = self.askPrimrose,
    [180] = self.returnToSeren,
    [190] = self.meetJas,
    [200] = self.returnToCharos,
    [205] = self.dinosaurInvasion,
    [220] = self.talkToCharosAfterFight,
    [223] = self.getMeasure,
    [225] = self.getMeasure,
    [230] = self.measureTheAnima,
    [240] = self.reportToCharos,
    [250] = self.enterLab,
    [260] = self.disablePylons,
    [270] = self.killDragon,
    [300] = self.escapeLab,
    [480] = self.finishQuest,
  }
end

function Dm:getWatchedRequirements()
  return {
    self.ft2Done,
    self.ft3Done,
    self.fotgDone,
    self.talesDone,
    self.desertAmuletUnlocked,
    self.cheapFlights,
    self.charosWorn,
    self.measureBanked,
    self.pylonClicks,
  }
end

function Dm:getCombatRequirements()
  return {
    Combat:new("Black stone dragon", npc.dragon.id, 91),
  }
end

function Dm:getRequiredItems() return self.itemReqs end

function Dm:getRecommendedItems() return self.itemRecs end

function Dm:getSkillRequirements() return self.skillReqs end

function Dm:getSections()
  return {
    Section:new("Finding the dragonkin artefacts", {
      self.startQuest,
      self.talkToMordaut,
      self.findThokAndCharos,
      self.thoksSaga,
      self.finishSagaTalk,
      self.uncoverRemains,
      self.restoreTheDevice,
      self.showDeviceToCharos,
      self.uncoverRubble,
      self.restoreTheTablet,
      self.showTabletToCharos,
    }, { self.orthenglassRow }),
    Section:new(
      "Nodon hibernatorium shared memory",
      { self.visitHannibus, self.enterHibernatorium, self.enterNodonDream, self.nodonDream },
      { self.device, self.tablet }
    ),
    Section:new("The Kindra council memory", {
      self.enterKindraDreamStage,
      self.kindraCouncil,
      self.faceKerapac,
      self.reportToSeren,
      self.askPrimrose,
      self.returnToSeren,
    }, nil, { self.memoryStrands, self.staff }),
    Section:new("Meeting Jas", { self.meetJas }, nil, { self.heartTeleportRow, self.carpetFare }),
    Section:new("Dinosaur invasion", { self.returnToCharos, self.dinosaurInvasion }, { self.eyeOfJas }),
    Section:new("Kerapac's laboratory", {
      self.talkToCharosAfterFight,
      self.getMeasure,
      self.measureTheAnima,
      self.reportToCharos,
      self.enterLab,
      self.disablePylons,
    }, { self.measureRow }),
    Section:new("Black stone dragon", { self.killDragon, self.escapeLab, self.finishQuest }, nil, { self.food, self.combatGear }),
  }
end

function Dm:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.ARCHAEOLOGY, 20000, true),
    Reward:item("20,000 XP combat lamp", 1, id.Obj.QUEST_DM_COMBAT_LAMP),
    Reward:item("Cosmic focus", 1, id.Obj.QUEST_DM_ARCH_REWARD_BASE),
    Reward:new("Thok's stick cosmetic override"),
    Reward:item("Remototem base", 1, id.Obj.DINO_TOTEM_REMOTE_PIECE_3),
    Reward:new("The ability to complete the Desperate for Artefacts Archaeology collection"),
  }
end

return Dm
