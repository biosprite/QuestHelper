--[[To reset:
!setvar RUNEPASS_3_CURRENT_LORE_TASK 0
!setvar RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS 0
!setvar RUNEPASS_3_LORE_HOST_SPOKEN_TO 0
!setvar RUNEPASS_3_LORE_BOOKS_RECEIVED 0
!setvar RUNEPASS_3_HANNIBUS_VISIBLE 0
!setvar RUNEPASS_3_ZAROS_VISIBLE 0
!setvar RUNEPASS_3_THOK_CHAROS_VISIBLE 0
!setvar RUNEPASS_3_POTTERINGTON_VISIBLE 0
!setvar QUEST_AZZANADRA_VAR_1 0
!setvar QUEST_AZZANADRA_VAR_2 0
!setvar QUEST_AZZANADRA_VAR_3 0
!setvar QUEST_AZZANADRA_TEMP_VAR_1 0
!setvar QUEST_AZZANADRA_MULTINPC_CONTROL 0
!setvar MINIQUEST_EGWD_PRERELEASE_VAR_1 0
!setvar QUEST_SENNTISTEN_PERM1 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_BASEVAR1 0
!setvar QUEST_EGW_FINALE_BASEVAR1 0
!setvar QUEST_ZAMORAK_PERM 0
!setvar MINIQUEST_AFTERMATH_BASEVAR1 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local SpellRequirement = require("src/requirements/spell")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Spells = require("src/data/spells")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  curator = { id = id.NPC.RUNEPASS_LORE_HOST, loc = wp(2898, 3553, 0) },
  seren = { id = { id.NPC.QUEST_CHAROS_SEREN, id.NPC.QUEST_CHAROS_SEREN_SIMPLE }, loc = wp(2892, 3567, 1) },
}

local loc = {
  councilStairs = { id = id.Loc.OMGE_WATCHTOWER_STAIRCASE_UP, loc = wp(2901, 3569, 0) },
  baseCampDevice = { id = id.Loc.ARCH_ORTHEN_PORTAL_BASE_CAMP, loc = wp(5444, 2338, 0) },
  ritualSiteExit = { id = id.Loc.ARCH_ORTHEN_MOKSHA_RITUAL_SITE_EXIT, loc = wp(1118, 203, 1) },
  flower1 = { loc = wp(5312, 2299, 0) },
  flower2 = { loc = wp(5305, 2343, 0) },
  flower3 = { loc = wp(5291, 2356, 0) },
  flower4 = { loc = wp(5273, 2367, 0) },
  shrub1 = { loc = wp(5438, 2369, 0) },
  shrub2 = { loc = wp(5439, 2356, 0) },
  shrub3 = { loc = wp(5432, 2334, 0) },
  shrub4 = { loc = wp(5466, 2341, 0) },
  mushroom1 = { loc = wp(5569, 2228, 0) },
  mushroom2 = { loc = wp(5596, 2214, 0) },
  mushroom3 = { loc = wp(5556, 2209, 0) },
  mushroom4 = { loc = wp(5511, 2206, 0) },
  insect1 = { loc = wp(5633, 2342, 0) },
  insect2 = { loc = wp(5664, 2380, 0) },
  insect3 = { loc = wp(5683, 2385, 0) },
  insect4 = { loc = wp(5706, 2373, 0) },
  frog1 = { loc = wp(5554, 2348, 0) },
  frog2 = { loc = wp(5539, 2355, 0) },
  frog3 = { loc = wp(5509, 2333, 0) },
  frog4 = { loc = wp(5526, 2323, 0) },
}

local route = {
  lodestoneToFlower1 = {
    wp(5430, 2338, 0),
    wp(5390, 2339, 0),
    wp(5386, 2335, 0),
    wp(5378, 2323, 0),
    wp(5367, 2310, 0),
    wp(5365, 2303, 0),
    wp(5363, 2301, 0),
    wp(5353, 2301, 0),
    wp(5347, 2307, 0),
    wp(5343, 2309, 0),
    wp(5326, 2314, 0),
    wp(5321, 2314, 0),
    wp(5320, 2310, 0),
    wp(5320, 2301, 0),
    wp(5312, 2299, 0),
  },
  flower1ToFlower2 = { wp(5312, 2299, 0), wp(5310, 2321, 0), wp(5307, 2324, 0), wp(5306, 2336, 0), wp(5304, 2340, 0), wp(5305, 2343, 0) },
  flower2ToFlower3 = { wp(5305, 2343, 0), wp(5303, 2345, 0), wp(5301, 2346, 0), wp(5298, 2349, 0), wp(5295, 2355, 0), wp(5291, 2356, 0) },
  flower3ToFlower4 = { wp(5291, 2356, 0), wp(5291, 2358, 0), wp(5276, 2366, 0), wp(5273, 2367, 0) },
  lodestoneToShrub1 = { wp(5430, 2338, 0), wp(5419, 2340, 0), wp(5419, 2361, 0), wp(5418, 2363, 0), wp(5419, 2369, 0), wp(5438, 2369, 0) },
  shrub1ToShrub2 = { wp(5438, 2369, 0), wp(5447, 2368, 0), wp(5447, 2353, 0), wp(5445, 2353, 0), wp(5443, 2357, 0), wp(5439, 2356, 0) },
  shrub2ToShrub3 = {
    wp(5439, 2356, 0),
    wp(5427, 2356, 0),
    wp(5427, 2354, 0),
    wp(5432, 2351, 0),
    wp(5432, 2349, 0),
    wp(5427, 2349, 0),
    wp(5426, 2347, 0),
    wp(5426, 2340, 0),
    wp(5432, 2334, 0),
  },
  shrub3ToShrub4 = { wp(5432, 2334, 0), wp(5446, 2334, 0), wp(5447, 2338, 0), wp(5449, 2339, 0), wp(5464, 2339, 0), wp(5466, 2341, 0) },
  ritualSiteToMushroom1 = {
    wp(5519, 2207, 0),
    wp(5523, 2204, 0),
    wp(5561, 2205, 0),
    wp(5578, 2223, 0),
    wp(5582, 2231, 0),
    wp(5582, 2234, 0),
    wp(5578, 2236, 0),
    wp(5572, 2234, 0),
    wp(5569, 2228, 0),
  },
  laniakeaToMushroom1 = {
    wp(5670, 2136, 0),
    wp(5667, 2151, 0),
    wp(5667, 2167, 0),
    wp(5662, 2172, 0),
    wp(5648, 2180, 0),
    wp(5611, 2187, 0),
    wp(5596, 2189, 0),
    wp(5591, 2195, 0),
    wp(5593, 2211, 0),
    wp(5597, 2220, 0),
    wp(5598, 2228, 0),
    wp(5596, 2231, 0),
    wp(5590, 2233, 0),
    wp(5577, 2236, 0),
    wp(5572, 2234, 0),
    wp(5569, 2228, 0),
  },
  lodestoneToMushroom1 = {
    wp(5430, 2338, 0),
    wp(5419, 2340, 0),
    wp(5419, 2361, 0),
    wp(5418, 2363, 0),
    wp(5419, 2369, 0),
    wp(5427, 2369, 0),
    wp(5428, 2371, 0),
    wp(5428, 2379, 0),
    wp(5426, 2380, 0),
    wp(5414, 2380, 0),
    wp(5413, 2382, 0),
    wp(5413, 2391, 0),
    wp(5423, 2400, 0),
    wp(5434, 2400, 0),
    wp(5441, 2412, 0),
    wp(5446, 2414, 0),
    wp(5526, 2422, 0),
    wp(5547, 2420, 0),
    wp(5557, 2409, 0),
    wp(5559, 2389, 0),
    wp(5563, 2385, 0),
    wp(5566, 2365, 0),
    wp(5591, 2332, 0),
    wp(5596, 2320, 0),
    wp(5596, 2314, 0),
    wp(5590, 2308, 0),
    wp(5572, 2301, 0),
    wp(5569, 2297, 0),
    wp(5568, 2233, 0),
    wp(5569, 2228, 0),
  },
  mushroom1ToMushroom2 = {
    wp(5569, 2228, 0),
    wp(5572, 2234, 0),
    wp(5578, 2236, 0),
    wp(5595, 2232, 0),
    wp(5598, 2229, 0),
    wp(5598, 2220, 0),
    wp(5596, 2218, 0),
    wp(5596, 2214, 0),
  },
  mushroom2ToMushroom3 = {
    wp(5596, 2214, 0),
    wp(5597, 2223, 0),
    wp(5598, 2225, 0),
    wp(5598, 2229, 0),
    wp(5596, 2231, 0),
    wp(5590, 2233, 0),
    wp(5567, 2211, 0),
    wp(5556, 2209, 0),
  },
  mushroom3ToMushroom4 = { wp(5556, 2209, 0), wp(5554, 2207, 0), wp(5536, 2204, 0), wp(5511, 2203, 0), wp(5511, 2206, 0) },
  easternTeleportToInsect1 = {
    wp(5599, 2331, 0),
    wp(5596, 2344, 0),
    wp(5596, 2348, 0),
    wp(5602, 2349, 0),
    wp(5619, 2348, 0),
    wp(5620, 2350, 0),
    wp(5626, 2351, 0),
    wp(5629, 2351, 0),
    wp(5631, 2347, 0),
    wp(5631, 2342, 0),
    wp(5633, 2342, 0),
  },
  ritualSiteToInsect1 = {
    wp(5519, 2207, 0),
    wp(5523, 2204, 0),
    wp(5561, 2205, 0),
    wp(5578, 2223, 0),
    wp(5582, 2231, 0),
    wp(5582, 2234, 0),
    wp(5574, 2241, 0),
    wp(5569, 2247, 0),
    wp(5568, 2273, 0),
    wp(5569, 2298, 0),
    wp(5572, 2301, 0),
    wp(5590, 2308, 0),
    wp(5596, 2315, 0),
    wp(5596, 2348, 0),
    wp(5602, 2349, 0),
    wp(5619, 2348, 0),
    wp(5620, 2350, 0),
    wp(5626, 2351, 0),
    wp(5629, 2351, 0),
    wp(5631, 2347, 0),
    wp(5631, 2342, 0),
    wp(5633, 2342, 0),
  },
  lodestoneToInsect1 = {
    wp(5430, 2338, 0),
    wp(5419, 2340, 0),
    wp(5419, 2361, 0),
    wp(5418, 2363, 0),
    wp(5419, 2369, 0),
    wp(5427, 2369, 0),
    wp(5428, 2371, 0),
    wp(5428, 2379, 0),
    wp(5426, 2380, 0),
    wp(5414, 2380, 0),
    wp(5413, 2382, 0),
    wp(5413, 2391, 0),
    wp(5423, 2400, 0),
    wp(5434, 2400, 0),
    wp(5441, 2412, 0),
    wp(5446, 2414, 0),
    wp(5526, 2422, 0),
    wp(5547, 2420, 0),
    wp(5557, 2409, 0),
    wp(5558, 2392, 0),
    wp(5563, 2387, 0),
    wp(5579, 2375, 0),
    wp(5590, 2356, 0),
    wp(5606, 2350, 0),
    wp(5616, 2348, 0),
    wp(5619, 2348, 0),
    wp(5620, 2350, 0),
    wp(5626, 2351, 0),
    wp(5629, 2351, 0),
    wp(5631, 2347, 0),
    wp(5631, 2342, 0),
    wp(5633, 2342, 0),
  },
  insect1ToInsect2 = {
    wp(5633, 2342, 0),
    wp(5631, 2342, 0),
    wp(5632, 2358, 0),
    wp(5634, 2360, 0),
    wp(5635, 2362, 0),
    wp(5638, 2363, 0),
    wp(5646, 2367, 0),
    wp(5649, 2368, 0),
    wp(5653, 2372, 0),
    wp(5655, 2373, 0),
    wp(5658, 2375, 0),
    wp(5664, 2380, 0),
  },
  insect2ToInsect3 = {
    wp(5664, 2380, 0),
    wp(5664, 2383, 0),
    wp(5667, 2386, 0),
    wp(5667, 2390, 0),
    wp(5681, 2390, 0),
    wp(5683, 2388, 0),
    wp(5683, 2385, 0),
  },
  insect3ToInsect4 = { wp(5683, 2385, 0), wp(5688, 2383, 0), wp(5698, 2373, 0), wp(5706, 2373, 0) },
  easternTeleportToFrog1 = {
    wp(5599, 2331, 0),
    wp(5590, 2325, 0),
    wp(5582, 2325, 0),
    wp(5580, 2327, 0),
    wp(5577, 2329, 0),
    wp(5561, 2350, 0),
    wp(5557, 2350, 0),
    wp(5554, 2348, 0),
  },
  ritualSiteToFrog1 = {
    wp(5519, 2207, 0),
    wp(5523, 2204, 0),
    wp(5561, 2205, 0),
    wp(5578, 2223, 0),
    wp(5582, 2231, 0),
    wp(5582, 2234, 0),
    wp(5574, 2241, 0),
    wp(5569, 2247, 0),
    wp(5568, 2273, 0),
    wp(5569, 2298, 0),
    wp(5572, 2301, 0),
    wp(5590, 2308, 0),
    wp(5596, 2315, 0),
    wp(5596, 2321, 0),
    wp(5582, 2325, 0),
    wp(5580, 2327, 0),
    wp(5577, 2329, 0),
    wp(5561, 2350, 0),
    wp(5557, 2350, 0),
    wp(5554, 2348, 0),
  },
  lodestoneToFrog1 = {
    wp(5430, 2338, 0),
    wp(5419, 2340, 0),
    wp(5419, 2361, 0),
    wp(5418, 2363, 0),
    wp(5419, 2369, 0),
    wp(5427, 2369, 0),
    wp(5428, 2371, 0),
    wp(5428, 2379, 0),
    wp(5426, 2380, 0),
    wp(5414, 2380, 0),
    wp(5413, 2382, 0),
    wp(5413, 2391, 0),
    wp(5423, 2400, 0),
    wp(5434, 2400, 0),
    wp(5441, 2412, 0),
    wp(5446, 2414, 0),
    wp(5526, 2422, 0),
    wp(5547, 2420, 0),
    wp(5557, 2409, 0),
    wp(5558, 2390, 0),
    wp(5549, 2390, 0),
    wp(5545, 2386, 0),
    wp(5541, 2374, 0),
    wp(5539, 2372, 0),
    wp(5541, 2363, 0),
    wp(5543, 2361, 0),
    wp(5555, 2361, 0),
    wp(5557, 2359, 0),
    wp(5559, 2354, 0),
    wp(5558, 2351, 0),
    wp(5554, 2348, 0),
  },
  frog1ToFrog2 = {
    wp(5554, 2348, 0),
    wp(5556, 2349, 0),
    wp(5559, 2353, 0),
    wp(5559, 2356, 0),
    wp(5557, 2358, 0),
    wp(5553, 2361, 0),
    wp(5540, 2361, 0),
    wp(5538, 2359, 0),
    wp(5539, 2355, 0),
  },
  frog2ToFrog3 = { wp(5539, 2355, 0), wp(5537, 2356, 0), wp(5534, 2356, 0), wp(5529, 2353, 0), wp(5509, 2333, 0) },
  frog3ToFrog4 = { wp(5509, 2333, 0), wp(5512, 2332, 0), wp(5518, 2325, 0), wp(5522, 2323, 0), wp(5526, 2323, 0) },
}

---@class CombatLevel: Requirement
---@field level integer
local CombatLevel = setmetatable({}, { __index = Requirement })
CombatLevel.__index = CombatLevel

function CombatLevel:new(text, level)
  local r = Requirement.new(self, text)
  r.level = level
  return r
end

function CombatLevel:_check() return Player.GetCombatLevel() >= self.level end

---@class AQWindowOpen: Requirement
---@field componentId integer
local WindowOpen = setmetatable({}, { __index = Requirement })
WindowOpen.__index = WindowOpen

function WindowOpen:new(text, componentId)
  local r = Requirement.new(self, text)
  r.componentId = componentId
  return r
end

function WindowOpen:_check()
  local window = ui.Interfaces:GetComponent(self.componentId)
  return window ~= nil and window.width > 0 and window.height > 0
end

---@class DesperateCreatures: QuestHelper
local DesperateCreatures = QuestHelper:new("Desperate Creatures", "QUEST_RUNEPASS_3")

function DesperateCreatures:setupZones()
  self.councilRoom = Zone:new(wp(2890, 3560, 1), wp(2903, 3573, 1))
  self.ritualSiteBasement = Zone:new(wp(1100, 185, 1), wp(1145, 225, 1))
  self.easternAnachronia = Zone:new(wp(5496, 2100, 0), wp(5760, 2450, 0))
  self.ritualSiteLanding = Zone:new(wp(5516, 2204, 0), wp(5522, 2210, 0))
  self.laniakeaLanding = Zone:new(wp(5667, 2133, 0), wp(5673, 2139, 0))
  self.easternTeleportLanding = Zone:new(wp(5596, 2328, 0), wp(5602, 2334, 0))
  self.flowerTrail = Zone:new(wp(5267, 2293, 0), wp(5318, 2373, 0))
  self.mushroomTrail = Zone:new(wp(5505, 2197, 0), wp(5604, 2242, 0))
  self.insectTrail = Zone:new(wp(5625, 2336, 0), wp(5712, 2396, 0))
  self.frogTrail = Zone:new(wp(5503, 2317, 0), wp(5565, 2367, 0))
  --all the objects seem to have a 5x5 range they work in
  self.flower1Zone = Zone:new(wp(5310, 2297, 0), wp(5314, 2301, 0))
  self.flower2Zone = Zone:new(wp(5303, 2341, 0), wp(5307, 2345, 0))
  self.flower3Zone = Zone:new(wp(5289, 2354, 0), wp(5293, 2358, 0))
  self.flower4Zone = Zone:new(wp(5271, 2365, 0), wp(5275, 2369, 0))
  self.shrub1Zone = Zone:new(wp(5436, 2367, 0), wp(5440, 2371, 0))
  self.shrub2Zone = Zone:new(wp(5437, 2354, 0), wp(5441, 2358, 0))
  self.shrub3Zone = Zone:new(wp(5430, 2332, 0), wp(5434, 2336, 0))
  self.shrub4Zone = Zone:new(wp(5464, 2339, 0), wp(5468, 2343, 0))
  self.mushroom1Zone = Zone:new(wp(5567, 2226, 0), wp(5571, 2230, 0))
  self.mushroom2Zone = Zone:new(wp(5594, 2212, 0), wp(5598, 2216, 0))
  self.mushroom3Zone = Zone:new(wp(5554, 2207, 0), wp(5558, 2211, 0))
  self.mushroom4Zone = Zone:new(wp(5509, 2204, 0), wp(5513, 2208, 0))
  self.insect1Zone = Zone:new(wp(5631, 2340, 0), wp(5635, 2344, 0))
  self.insect2Zone = Zone:new(wp(5662, 2378, 0), wp(5666, 2382, 0))
  self.insect3Zone = Zone:new(wp(5681, 2383, 0), wp(5685, 2387, 0))
  self.insect4Zone = Zone:new(wp(5704, 2371, 0), wp(5708, 2375, 0))
  self.frog1Zone = Zone:new(wp(5552, 2346, 0), wp(5556, 2350, 0))
  self.frog2Zone = Zone:new(wp(5537, 2353, 0), wp(5541, 2357, 0))
  self.frog3Zone = Zone:new(wp(5507, 2331, 0), wp(5511, 2335, 0))
  self.frog4Zone = Zone:new(wp(5524, 2321, 0), wp(5528, 2325, 0))
end

function DesperateCreatures:setupRequirements()
  self.inCouncilRoom = ZoneRequirement:new(self.councilRoom)
  self.inRitualSiteBasement = ZoneRequirement:new(self.ritualSiteBasement)
  self.inEasternAnachronia = ZoneRequirement:new(self.easternAnachronia)
  self.atRitualSiteLanding = ZoneRequirement:new(self.ritualSiteLanding)
  self.atLaniakeaLanding = ZoneRequirement:new(self.laniakeaLanding)
  self.atEasternTeleportLanding = ZoneRequirement:new(self.easternTeleportLanding)
  self.mushroomViaRitualSite = Logic.ONCEAND(self.atRitualSiteLanding)
  self.mushroomViaLaniakea = Logic.ONCEAND(self.atLaniakeaLanding)
  self.insectViaRitualSite = Logic.ONCEAND(self.atRitualSiteLanding)
  self.insectViaEasternTeleport = Logic.ONCEAND(self.atEasternTeleportLanding)
  self.frogViaRitualSite = Logic.ONCEAND(self.atRitualSiteLanding)
  self.frogViaEasternTeleport = Logic.ONCEAND(self.atEasternTeleportLanding)
  self.awayFromFlowerTrail = ZoneRequirement:new(self.flowerTrail, true)
  self.awayFromMushroomTrail = ZoneRequirement:new(self.mushroomTrail, true)
  self.awayFromInsectTrail = ZoneRequirement:new(self.insectTrail, true)
  self.awayFromFrogTrail = ZoneRequirement:new(self.frogTrail, true)

  self.progress0 = VarRequirement:new("RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS", 0)
  self.progress2 = VarRequirement:new("RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS", 2)
  self.progress3 = VarRequirement:new("RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS", 3)
  self.progress4 = VarRequirement:new("RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS", 4)
  self.specimensFound = VarRequirement:new("RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS", 5, ">=")
  self.reportedToCurator = VarRequirement:new("RUNEPASS_3_CURRENT_LORE_TASK_PROGRESS", 6)
  self.booksReceived = VarRequirement:new("RUNEPASS_3_LORE_BOOKS_RECEIVED", 1)

  self.tome = ItemRequirement:new("Tome of tracking", id.Obj.RUNEPASS_3_LORE_TRACKER):setHighlightInInventory()
  self.oneSlot = FreeInventorySlotRequirement:new(1)
  self.bookSlots = FreeInventorySlotRequirement:new(2)

  self.orthenArchaeology = SkillRequirement:new(SkillType.ARCHAEOLOGY, 90)
  self.ritualSiteDeviceActive = VarRequirement:new("ARCH_ORTHEN_MQ_PORTALS", 6, ">=")
  self.canUseRitualSite = Logic.AND(self.ritualSiteDeviceActive, self.orthenArchaeology)
  self.siteMapOpen = WindowOpen:new("Excavation site map open", id.Component.ARCH_ORTHEN_SITE_MAP__MAINMODAL_WINDOW)
  self.sitePopupShown = WidgetRequirement:new("static", { id.Component.ARCH_ORTHEN_SITE_MAP__POPUP_WINDOW }, true, false)
  self.ritualSitePopupOpen = WidgetTextRequirement:new(
    "dynamic",
    { { interfaceId = 71, staticId = 29, categoryId = 0, dynamicId = 14 } },
    { "Moksha Ritual Site" },
    false,
    false
  )

  self.easternTablet = ItemRequirement:new("Teleport tablet", id.Obj.POH_TABLET_ANACHRONIA_EAST):setHighlightInInventory()
  self.easternSpell =
    SpellRequirement:new(Spells.EASTERN_ANACHRONIA_TELEPORT):setName("Teleport spell"):setNote("2 nature, 1 law and 1 time rune")
  self.easternTeleport = Logic.OR("Eastern Anachronia teleport", self.easternTablet, self.easternSpell)
  self.easternTablets = ItemRequirement:new("Eastern anachronia teleport", id.Obj.POH_TABLET_ANACHRONIA_EAST, 3)
  self.easternSpellCasts = SpellRequirement:new(Spells.EASTERN_ANACHRONIA_TELEPORT, 3)
  self.easternTeleports = Logic.OR("3 Eastern Anachronia teleports", self.easternTablets, self.easternSpellCasts)
    :setNote("Tablets, or the spell: 6 nature, 3 law and 3 time runes")

  self.slayerCapeEligible = Logic.AND(SkillRequirement:new(SkillType.SLAYER, 99), CombatLevel:new("120 Combat", 120))
  self.slayerCape = ItemRequirement:new("Slayer cape", {
    id.Obj.SKILLCAPE_SLAYER,
    id.Obj.SKILLCAPE_SLAYER_TRIMMED,
    id.Obj.SKILLCAPE_SLAYER_HOODED,
    id.Obj.SKILLCAPE_SLAYER_TRIMMED_HOODED,
    id.Obj.SKILLCAPE_INVERTED_SLAYER_HOODED,
    id.Obj.SKILLCAPE_INVERTED_SLAYER_TRIMMED_HOODED,
    id.Obj.SKILLCAPE_120_SLAYER,
  })
    :includeWorn()
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.slayerCapeEligible))
  self.canUseSlayerCape = Logic.AND(self.slayerCapeEligible, self.slayerCape)

  self.itemRecs = {
    self.easternTeleports,
    self.slayerCape,
  }
end

function DesperateCreatures:setupSteps()
  local tomeIcon = { item = id.Obj.RUNEPASS_3_LORE_TRACKER }

  self.startQuest = NpcStep
    :new(self, "Talk to the Curator north of the Burthorpe lodestone.", npc.curator.id, npc.curator.loc, self.oneSlot)
    :addDialogStep("Desperate Creatures", "Accept quest", "What do I need to do first?")
    :addTele()
  self.reclaimTome = NpcStep
    :new(self, "Ask the Curator in Burthorpe for another Tome of tracking.", npc.curator.id, npc.curator.loc, self.oneSlot)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
    :addTele()
  self.climbCouncilStairs =
    LocStep:new(self, "Climb the stairs in Burthorpe Castle.", loc.councilStairs.id, loc.councilStairs.loc):addDialogStep("Yes."):addTele()
  self.talkToSerenStep = NpcStep:new(self, "Talk to Seren.", npc.seren.id, npc.seren.loc):addDialogStep("Desperate Creatures")
  self.collectBooks = NpcStep:new(self, "Talk to the Curator for your reward.", npc.curator.id, npc.curator.loc, self.bookSlots)
    :addDialogStep("Desperate Creatures")
    :addTele()

  self.useBaseCampDevice =
    LocStep
      :new(self, "Use the Orthen teleportation device east of the Anachronia lodestone.", loc.baseCampDevice.id, loc.baseCampDevice.loc)
      :addDialogStep("Leave")
      :addTele()
  self.fastTravelToRitualSite = WidgetStep:new(
    self,
    "Right-click Ritual Site and choose Fast travel.",
    { { interfaceId = 71, staticId = 9, categoryId = 0, dynamicId = 3 } },
    "dynamic"
  )
  self.clickFastTravel = WidgetStep:new(self, "Click Fast travel.", { id.Component.ARCH_ORTHEN_SITE_MAP__TELEPORT_BUTTON_CONTROL_LAYER })
  self.leaveRitualSiteBasement = LocStep:new(self, "Take the stairs out of the ritual site.", loc.ritualSiteExit.id, loc.ritualSiteExit.loc)
  self.breakEasternTablet = DetailedStep:new(self, "Break the Eastern anachronia teleport tablet.", nil, self.easternTablet)
  self.castEasternTeleport = DetailedStep:new(self, "Cast Eastern Anachronia Teleport.", nil, self.easternSpell)
  self.teleportToLaniakea = DetailedStep:new(self, "Use your Slayer cape to teleport to Laniakea.", nil, self.slayerCape)
    :addDialogStep("Laniakea")

  self.trackHint = DetailedStep:new(self, "Use the Tome of tracking and follow where it points.", nil, self.tome)
    :addTele(Lodestones.Anachronia)

  self.findFlower1 = DetailedStep:new(self, "Use the Tome of tracking at the north-east edge of the beach.", loc.flower1.loc, self.tome)
    :addRoute(table.unpack(route.lodestoneToFlower1))
    :addTele()
    :addHighlightZones(self.flower1Zone, tomeIcon)
  self.findFlower2 = DetailedStep:new(self, "Use the Tome of tracking in the valley to the north.", loc.flower2.loc, self.tome)
    :addRoute(table.unpack(route.flower1ToFlower2))
    :addHighlightZones(self.flower2Zone, tomeIcon)
  self.findFlower3 = DetailedStep:new(self, "Use the Tome of tracking further north-west along the valley.", loc.flower3.loc, self.tome)
    :addRoute(table.unpack(route.flower1ToFlower2))
    :addRoute(table.unpack(route.flower2ToFlower3))
    :addHighlightZones(self.flower3Zone, tomeIcon)
  self.findFlower4 = DetailedStep
    :new(self, "Eavesdrop on the conversation on the outcrop and collect the last flower.", loc.flower4.loc, self.tome)
    :addRoute(table.unpack(route.flower1ToFlower2))
    :addRoute(table.unpack(route.flower2ToFlower3))
    :addRoute(table.unpack(route.flower3ToFlower4))
    :addHighlightZones(self.flower4Zone, tomeIcon)

  self.findShrub1 = DetailedStep:new(self, "Use the Tome of tracking on the battlements north of the spa.", loc.shrub1.loc, self.tome)
    :addRoute(table.unpack(route.lodestoneToShrub1))
    :addTele()
    :addHighlightZones(self.shrub1Zone, tomeIcon)
  self.findShrub2 = DetailedStep:new(self, "Use the Tome of tracking outside the spa entrance.", loc.shrub2.loc, self.tome)
    :addRoute(table.unpack(route.shrub1ToShrub2))
    :addHighlightZones(self.shrub2Zone, tomeIcon)
  self.findShrub3 = DetailedStep:new(self, "Use the Tome of tracking south-west of the lodestone.", loc.shrub3.loc, self.tome)
    :addRoute(table.unpack(route.shrub2ToShrub3))
    :addHighlightZones(self.shrub3Zone, tomeIcon)
  self.findShrub4 = DetailedStep:new(self, "Collect the last shrub by the bank chest and listen to Mr Mordaut.", loc.shrub4.loc, self.tome)
    :addRoute(table.unpack(route.shrub3ToShrub4))
    :addHighlightZones(self.shrub4Zone, tomeIcon)

  self.findMushroom1FromRitualSite =
    DetailedStep:new(self, "Use the Tome of tracking in the valley south-west of the lampenfloras.", loc.mushroom1.loc, self.tome)
      :addRoute(table.unpack(route.ritualSiteToMushroom1))
      :addHighlightZones(self.mushroom1Zone, tomeIcon)
  self.findMushroom1FromLaniakea =
    DetailedStep:new(self, "Use the Tome of tracking in the valley south-west of the lampenfloras.", loc.mushroom1.loc, self.tome)
      :addRoute(table.unpack(route.laniakeaToMushroom1))
      :addHighlightZones(self.mushroom1Zone, tomeIcon)
  self.findMushroom1OnFoot =
    DetailedStep:new(self, "Use the Tome of tracking in the valley south-west of the lampenfloras.", loc.mushroom1.loc, self.tome)
      :addRoute(table.unpack(route.lodestoneToMushroom1))
      :addRecommended(self.easternTeleport, self.slayerCape)
      :addTele()
      :addHighlightZones(self.mushroom1Zone, tomeIcon)
  self.findMushroom2 = DetailedStep
    :new(self, "Use the Tome of tracking before the waterfall crossing to Xolo City.", loc.mushroom2.loc, self.tome)
    :addRoute(table.unpack(route.mushroom1ToMushroom2))
    :addHighlightZones(self.mushroom2Zone, tomeIcon)
  self.findMushroom3 = DetailedStep:new(self, "Use the Tome of tracking halfway back to the ritual site.", loc.mushroom3.loc, self.tome)
    :addRoute(table.unpack(route.mushroom1ToMushroom2))
    :addRoute(table.unpack(route.mushroom2ToMushroom3))
    :addHighlightZones(self.mushroom3Zone, tomeIcon)
  self.findMushroom4 =
    DetailedStep:new(self, "Eavesdrop on Zaros and collect the last mushroom by the ritual site ruins.", loc.mushroom4.loc, self.tome)
      :addRoute(table.unpack(route.mushroom1ToMushroom2))
      :addRoute(table.unpack(route.mushroom2ToMushroom3))
      :addRoute(table.unpack(route.mushroom3ToMushroom4))
      :addHighlightZones(self.mushroom4Zone, tomeIcon)

  self.findInsect1FromRitualSite = DetailedStep
    :new(self, "Use the Tome of tracking by the purple reeds at the pond.", loc.insect1.loc, self.tome)
    :addRoute(table.unpack(route.ritualSiteToInsect1))
    :addHighlightZones(self.insect1Zone, tomeIcon)
  self.findInsect1FromEasternTeleport = DetailedStep
    :new(self, "Use the Tome of tracking by the purple reeds at the pond.", loc.insect1.loc, self.tome)
    :addRoute(table.unpack(route.easternTeleportToInsect1))
    :addHighlightZones(self.insect1Zone, tomeIcon)
  self.findInsect1OnFoot = DetailedStep:new(self, "Use the Tome of tracking by the purple reeds at the pond.", loc.insect1.loc, self.tome)
    :addRoute(table.unpack(route.lodestoneToInsect1))
    :addRecommended(self.easternTeleport)
    :addTele()
    :addHighlightZones(self.insect1Zone, tomeIcon)
  self.findInsect2 = DetailedStep:new(self, "Use the Tome of tracking by the purple reeds at the next pond.", loc.insect2.loc, self.tome)
    :addRoute(table.unpack(route.insect1ToInsect2))
    :addHighlightZones(self.insect2Zone, tomeIcon)
  self.findInsect3 = DetailedStep:new(self, "Use the Tome of tracking by the purple reeds at the next pond.", loc.insect3.loc, self.tome)
    :addRoute(table.unpack(route.insect1ToInsect2))
    :addRoute(table.unpack(route.insect2ToInsect3))
    :addHighlightZones(self.insect3Zone, tomeIcon)
  self.findInsect4 = DetailedStep
    :new(self, "Eavesdrop on Charos and Thok and collect the last insect by the big root.", loc.insect4.loc, self.tome)
    :addRoute(table.unpack(route.insect1ToInsect2))
    :addRoute(table.unpack(route.insect2ToInsect3))
    :addRoute(table.unpack(route.insect3ToInsect4))
    :addHighlightZones(self.insect4Zone, tomeIcon)

  self.findFrog1FromRitualSite = DetailedStep
    :new(self, "Use the Tome of tracking on the north-east side of the lake.", loc.frog1.loc, self.tome)
    :addRoute(table.unpack(route.ritualSiteToFrog1))
    :addHighlightZones(self.frog1Zone, tomeIcon)
  self.findFrog1FromEasternTeleport = DetailedStep
    :new(self, "Use the Tome of tracking on the north-east side of the lake.", loc.frog1.loc, self.tome)
    :addRoute(table.unpack(route.easternTeleportToFrog1))
    :addHighlightZones(self.frog1Zone, tomeIcon)
  self.findFrog1OnFoot = DetailedStep:new(self, "Use the Tome of tracking on the north-east side of the lake.", loc.frog1.loc, self.tome)
    :addRoute(table.unpack(route.lodestoneToFrog1))
    :addRecommended(self.easternTeleport)
    :addTele()
    :addHighlightZones(self.frog1Zone, tomeIcon)
  self.findFrog2 = DetailedStep:new(self, "Use the Tome of tracking on the north-west side of the lake.", loc.frog2.loc, self.tome)
    :addRoute(table.unpack(route.frog1ToFrog2))
    :addHighlightZones(self.frog2Zone, tomeIcon)
  self.findFrog3 = DetailedStep:new(self, "Use the Tome of tracking west of the lake, by the acorn plant.", loc.frog3.loc, self.tome)
    :addRoute(table.unpack(route.frog1ToFrog2))
    :addRoute(table.unpack(route.frog2ToFrog3))
    :addHighlightZones(self.frog3Zone, tomeIcon)
  self.findFrog4 = DetailedStep
    :new(self, "Collect the last frog by Prehistoric Potterington, south-west of the lake.", loc.frog4.loc, self.tome)
    :addRoute(table.unpack(route.frog1ToFrog2))
    :addRoute(table.unpack(route.frog2ToFrog3))
    :addRoute(table.unpack(route.frog3ToFrog4))
    :addHighlightZones(self.frog4Zone, tomeIcon)

  self.getFlowerTask = NpcStep:new(self, "Talk to the Curator for the first task.", npc.curator.id, npc.curator.loc, self.oneSlot)
    :addDialogStep("Desperate Creatures", "Talk about your progress.", "What do I need to do first?")
    :addTele()
  self.reportFlowers = NpcStep:new(self, "Bring the flowers to the Curator in Burthorpe.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
    :addTele()
  self.getShrubTask = NpcStep:new(self, "Talk to the Curator for the next task.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
  self.reportShrubs = NpcStep:new(self, "Bring the shrubs to the Curator in Burthorpe.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
    :addTele()
  self.getMushroomTask = NpcStep:new(self, "Talk to the Curator for the next task.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
  self.reportMushrooms = NpcStep:new(self, "Bring the mushrooms to the Curator in Burthorpe.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
    :addTele()
  self.getInsectTask = NpcStep:new(self, "Talk to the Curator for the next task.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
  self.reportInsects = NpcStep:new(self, "Bring the insects to the Curator in Burthorpe.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
    :addTele()
  self.getFrogTask = NpcStep:new(self, "Talk to the Curator for the last task.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
  self.reportFrogs = NpcStep:new(self, "Bring the frogs to the Curator in Burthorpe.", npc.curator.id, npc.curator.loc)
    :addDialogStep("Desperate Creatures", "Talk about your progress.")
    :addTele()

  self.toRitualSite = ConditionalStep:new(self, self.useBaseCampDevice, "Take the Orthen teleportation device to the Ritual Site.")
    :addStep(Logic.AND(self.siteMapOpen, self.sitePopupShown, self.ritualSitePopupOpen), self.clickFastTravel)
    :addStep(self.siteMapOpen, self.fastTravelToRitualSite)
  self.findMushroom1 = ConditionalStep
    :new(self, self.findMushroom1OnFoot, "Use the Tome of tracking in the valley south-west of the lampenfloras.")
    :addStep(self.mushroomViaRitualSite, self.findMushroom1FromRitualSite)
    :addStep(self.mushroomViaLaniakea, self.findMushroom1FromLaniakea)
  self.findInsect1 = ConditionalStep:new(self, self.findInsect1OnFoot, "Use the Tome of tracking by the purple reeds at the pond.")
    :addStep(self.insectViaRitualSite, self.findInsect1FromRitualSite)
    :addStep(self.insectViaEasternTeleport, self.findInsect1FromEasternTeleport)
  self.findFrog1 = ConditionalStep:new(self, self.findFrog1OnFoot, "Use the Tome of tracking on the north-east side of the lake.")
    :addStep(self.frogViaRitualSite, self.findFrog1FromRitualSite)
    :addStep(self.frogViaEasternTeleport, self.findFrog1FromEasternTeleport)

  self.findFlowers = ConditionalStep:new(
    self,
    PuzzleWrapperStep:new(
      self,
      ConditionalStep:new(self, self.findFlower1, "Find the four flowers in western Anachronia.")
        :addStep(self.awayFromFlowerTrail, self.findFlower1)
        :addStep(self.progress4, self.findFlower4)
        :addStep(self.progress3, self.findFlower3)
        :addStep(self.progress2, self.findFlower2),
      self.trackHint
    ),
    "Find the four flowers in western Anachronia with the Tome of tracking."
  ):addStep(Logic.NOT(self.tome), self.reclaimTome)
  self.findShrubs = ConditionalStep:new(
    self,
    PuzzleWrapperStep:new(
      self,
      ConditionalStep:new(self, self.findShrub1, "Find the four shrubs around the Anachronia base camp.")
        :addStep(self.progress4, self.findShrub4)
        :addStep(self.progress3, self.findShrub3)
        :addStep(self.progress2, self.findShrub2),
      self.trackHint
    ),
    "Find the four shrubs around the Anachronia base camp with the Tome of tracking."
  ):addStep(Logic.NOT(self.tome), self.reclaimTome)
  self.findMushrooms = ConditionalStep:new(
    self,
    PuzzleWrapperStep:new(
      self,
      ConditionalStep:new(self, self.findMushroom1, "Find the four mushrooms in south-eastern Anachronia.")
        :addStep(self.awayFromMushroomTrail, self.findMushroom1)
        :addStep(self.progress4, self.findMushroom4)
        :addStep(self.progress3, self.findMushroom3)
        :addStep(self.progress2, self.findMushroom2),
      self.trackHint
    ),
    "Find the four mushrooms in south-eastern Anachronia with the Tome of tracking."
  )
    :addStep(Logic.NOT(self.tome), self.reclaimTome)
    :addStep(self.inRitualSiteBasement, self.leaveRitualSiteBasement)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.canUseRitualSite), self.toRitualSite)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.easternSpell), self.castEasternTeleport)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.easternTablet), self.breakEasternTablet)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.canUseSlayerCape), self.teleportToLaniakea)
  self.findInsects = ConditionalStep:new(
    self,
    PuzzleWrapperStep:new(
      self,
      ConditionalStep:new(self, self.findInsect1, "Find the four insects in eastern Anachronia.")
        :addStep(self.awayFromInsectTrail, self.findInsect1)
        :addStep(self.progress4, self.findInsect4)
        :addStep(self.progress3, self.findInsect3)
        :addStep(self.progress2, self.findInsect2),
      self.trackHint
    ),
    "Find the four insects in eastern Anachronia with the Tome of tracking."
  )
    :addStep(Logic.NOT(self.tome), self.reclaimTome)
    :addStep(self.inRitualSiteBasement, self.leaveRitualSiteBasement)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.easternSpell), self.castEasternTeleport)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.easternTablet), self.breakEasternTablet)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.canUseRitualSite), self.toRitualSite)
  self.findFrogs = ConditionalStep:new(
    self,
    PuzzleWrapperStep:new(
      self,
      ConditionalStep:new(self, self.findFrog1, "Find the four frogs in central Anachronia.")
        :addStep(self.awayFromFrogTrail, self.findFrog1)
        :addStep(self.progress4, self.findFrog4)
        :addStep(self.progress3, self.findFrog3)
        :addStep(self.progress2, self.findFrog2),
      self.trackHint
    ),
    "Find the four frogs in central Anachronia with the Tome of tracking."
  )
    :addStep(Logic.NOT(self.tome), self.reclaimTome)
    :addStep(self.inRitualSiteBasement, self.leaveRitualSiteBasement)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.easternSpell), self.castEasternTeleport)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.easternTablet), self.breakEasternTablet)
    :addStep(Logic.AND(Logic.NOT(self.inEasternAnachronia), self.canUseRitualSite), self.toRitualSite)
  self.talkToSeren = ConditionalStep:new(self, self.climbCouncilStairs, "Talk to Seren on the first floor of Burthorpe Castle.")
    :addStep(self.inCouncilRoom, self.talkToSerenStep)

  self.flowerTask = ConditionalStep:new(self, self.findFlowers, "Find four flowers for the Curator.")
    :addStep(self.progress0, self.getFlowerTask)
    :addStep(self.specimensFound, self.reportFlowers)
  self.shrubTask = ConditionalStep:new(self, self.findShrubs, "Find four shrubs for the Curator.")
    :addStep(self.progress0, self.getShrubTask)
    :addStep(self.specimensFound, self.reportShrubs)
  self.mushroomTask = ConditionalStep:new(self, self.findMushrooms, "Find four mushrooms for the Curator.")
    :addStep(self.progress0, self.getMushroomTask)
    :addStep(self.specimensFound, self.reportMushrooms)
  self.insectTask = ConditionalStep:new(self, self.findInsects, "Find four insects for the Curator.")
    :addStep(self.progress0, self.getInsectTask)
    :addStep(self.specimensFound, self.reportInsects)
  self.frogTask = ConditionalStep:new(self, self.findFrogs, "Find four frogs for the Curator.")
    :addStep(self.progress0, self.getFrogTask)
    :addStep(self.reportedToCurator, self.talkToSeren)
    :addStep(self.specimensFound, self.reportFrogs)
end

function DesperateCreatures:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.flowerTask,
    [2] = self.shrubTask,
    [3] = self.mushroomTask,
    [4] = self.insectTask,
    [5] = self.frogTask,
  }
end

--the quest counts as complete a step before the final reward screen
function DesperateCreatures:isComplete()
  if self._currentVarValue == 6 and not self.booksReceived:check() then return false end
  return QuestHelper.isComplete(self)
end

function DesperateCreatures:resolveTopStep()
  if self._currentVarValue == 6 and not self.booksReceived:check() then return self.collectBooks end
  return QuestHelper.resolveTopStep(self)
end

function DesperateCreatures:tick()
  if self._currentVarValue == 6 and self:resolveTopStep() ~= self.topStep then self:activateTopStep() end
  QuestHelper.tick(self)
end

function DesperateCreatures:getWatchedRequirements()
  return {
    self.booksReceived,
    self.slayerCapeEligible,
  }
end

function DesperateCreatures:getRecommendedItems() return self.itemRecs end

function DesperateCreatures:getSpellItems() return {} end

function DesperateCreatures:getSections()
  return {
    Section:new("Starting off", { self.startQuest }),
    Section:new("Task 1", { self.getFlowerTask, self.findFlowers, self.reportFlowers }),
    Section:new("Task 2", { self.getShrubTask, self.findShrubs, self.reportShrubs }),
    Section:new(
      "Task 3",
      { self.getMushroomTask, self.findMushrooms, self.reportMushrooms },
      nil,
      { self.easternTeleport, self.slayerCape }
    ),
    Section:new("Task 4", { self.getInsectTask, self.findInsects, self.reportInsects }, nil, { self.easternTeleport }),
    Section:new("Task 5", { self.getFrogTask, self.findFrogs, self.reportFrogs }, nil, { self.easternTeleport }),
    Section:new("Finishing up", { self.talkToSeren, self.collectBooks }),
  }
end

function DesperateCreatures:getRewards()
  return {
    Reward:item("Colossi & the time of colossi", 1, id.Obj.RUNEPASS_3_LOREBOOK_1),
    Reward:item("Reldo's ages seventeenth edition", 1, id.Obj.RUNEPASS_3_LOREBOOK_2),
  }
end

return DesperateCreatures
