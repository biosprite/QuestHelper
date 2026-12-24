--[[To reset:
!setvar QUEST_EGW_FINALE_BASEVAR1 0
!setvar QUEST_EGW_FINALE_PERM_1 0
!setvar QUEST_EGW_FINALE_START_NPCS_VISIBLE 1
!setvar QUEST_EGW_FINALE_START_LOCS_VISIBLE 1
!setvar QUEST_EGW_FINALE_PERM_5 0
!setvar QUEST_EGW_FINALE_TEMP_1 0
!setvar QUEST_EGW_FINALE_TEMP_2 0
!setvar QUEST_EGW_FINALE_EREBUS_1 0
!setvar QUEST_EGW_FINALE_EREBUS_2 0
!setvar QUEST_ZAMORAK_PERM 0
!setvar MINIQUEST_AFTERMATH_BASEVAR1 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local SpellRequirement = require("src/requirements/spell")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local Erebus = require("quests/extinction/erebus")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Settings = require("src/core/settings")
local Spells = require("src/data/spells")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  moiaAndHebe = {
    id = {
      id.NPC.QUEST_EGW_FINALE_OPENING_MOIA_PARENT,
      id.NPC.QUEST_EGW_FINALE_MOIA,
      id.NPC.QUEST_EGW_FINALE_OPENING_ADRASTEIA_PARENT,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA_DISGUISED,
    },
    loc = wp(3330, 3453, 0),
  },
  alliesInCathedral = {
    id = {
      id.NPC.QUEST_EGW_FINALE_OPENING_MOIA_PARENT,
      id.NPC.QUEST_EGW_FINALE_MOIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_MOIA,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_MOIA,
      id.NPC.QUEST_EGW_FINALE_OPENING_ADRASTEIA_PARENT,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA_DISGUISED,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_SEREN,
      id.NPC.QUEST_EGW_FINALE_CATHEDRAL_SARADOMIN,
      id.NPC.QUEST_EGW_FINALE_CATHEDRAL_ARMADYL,
    },
    loc = wp(1762, 1896, 0),
  },
  alliesAfterFronts = {
    id = {
      id.NPC.QUEST_EGW_FINALE_OPENING_MOIA_PARENT,
      id.NPC.QUEST_EGW_FINALE_MOIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_MOIA,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_MOIA,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_POST_QUEST_INCUBATOR_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_SEREN,
      id.NPC.QUEST_EGW_FINALE_CATHEDRAL_SARADOMIN,
      id.NPC.QUEST_EGW_FINALE_CATHEDRAL_ARMADYL,
    },
    loc = wp(1751, 1888, 0),
  },
  companions = {
    id = {
      id.NPC.QUEST_EGW_FINALE_MOIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_MOIA,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_MOIA,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_POST_QUEST_INCUBATOR_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_VICENDITHAS,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_VICENDITHAS,
    },
    loc = wp(3328, 3453, 0),
  },
  companionsAtWorldGate = { loc = wp(2366, 3359, 0) },
  companionsOnFreneskae = { loc = wp(3942, 6231, 0) },
  companionsAtCradle = { loc = wp(4255, 6236, 0) },
  companionsInHalls = { loc = wp(4269, 6317, 0) },
  companionsOnIaia = { loc = wp(2142, 1566, 0) },
  companionsByElder = { loc = wp(2149, 1543, 0) },
  hannibus = {
    id = {
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_POST_QUEST_INCUBATOR_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_HANNIBUS,
    },
    loc = wp(5535, 2974, 1),
  },
  vicendithas = {
    id = { id.NPC.QUEST_EGW_FINALE_VICENDITHAS, id.NPC.QUEST_EGW_FINALE_WORLDGATE_VICENDITHAS },
    loc = wp(5526, 2979, 1),
  },
  vicendithasAndHannibus = {
    id = {
      id.NPC.QUEST_EGW_FINALE_VICENDITHAS,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_VICENDITHAS,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_POST_QUEST_INCUBATOR_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_HANNIBUS,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_HANNIBUS,
    },
    loc = wp(5526, 2979, 1),
  },
  vicendithasOnIaia = { loc = wp(2149, 1545, 0) },
  tzekHaarHur = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_HUR, loc = wp(1757, 1969, 0) },
  tzekHaarMej = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_MEJ, loc = wp(1757, 1965, 0) },
  tzekHaarXil = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_XIL, loc = wp(1774, 1952, 0) },
  fungalAlgae = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_DEFENCE_FISHING_FUNGUS, loc = wp(1875, 1872, 0) },
  fungalSpores = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_DEFENCE_HUNTER_FUNGUS, loc = wp(1915, 1868, 0) },
  saradomin = { id = id.NPC.QUEST_EGW_FINALE_CATHEDRAL_SARADOMIN, loc = wp(1759, 1880, 0) },
  generatingGlacor = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACYTE_MAGIC_SPAWNER, loc = wp(1775, 1706, 1) },
  abandonedEngine = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_DEFENCE_SIEGE_ENGINE_POWERED_PLAYER, loc = wp(1715, 1887, 0) },
  siegeEngine = { id = id.NPC.QUEST_EGW_FINALE_ACT_1_DEFENCE_SIEGE_ENGINE_POWERED, loc = wp(1698, 1887, 0) },
  seren = { id = id.NPC.QUEST_EGW_FINALE_SEREN, loc = wp(1751, 1888, 0) },
  serenOnIaia = { loc = wp(2147, 1565, 0) },
  serenInVoid = { loc = wp(4192, 6306, 0) },
  mordaut = { id = { id.NPC.DINO_BASE_CAMP_MORDAUT_MULTI, id.NPC.DINO_BASE_CAMP_MORDAUT }, loc = wp(5467, 2336, 0) },
  companionsOnTarddiad = {
    id = {
      id.NPC.QUEST_EGW_FINALE_HANNIBUS_TARDDIAD,
      id.NPC.QUEST_EGW_FINALE_VICENDITHAS_TARDDIAD,
      id.NPC.QUEST_EGW_FINALE_MOIA_TARDDIAD,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA_TARDDIAD,
    },
    loc = wp(4086, 6553, 0),
  },
  angofAndCompanions = {
    id = {
      id.NPC.QUEST_EGW_FINALE_ANGOF,
      id.NPC.QUEST_EGW_FINALE_HANNIBUS_TARDDIAD,
      id.NPC.QUEST_EGW_FINALE_VICENDITHAS_TARDDIAD,
      id.NPC.QUEST_EGW_FINALE_MOIA_TARDDIAD,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA_TARDDIAD,
    },
    loc = wp(4114, 6605, 0),
  },
  companionsOnNaragun = {
    id = {
      id.NPC.QUEST_EGW_FINALE_MOIA_NARAGUN,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA_NARAGUN,
      id.NPC.QUEST_EGW_FINALE_VICENDITHAS_NARAGUN,
      id.NPC.QUEST_EGW_FINALE_HANNIBUS_NARAGUN,
    },
    loc = wp(2014, 5958, 2),
  },
  companionsUpPath = { loc = wp(2017, 5992, 2) },
  companionsFurtherUpPath = { loc = wp(2032, 6007, 2) },
  companionsAtPathEnd = { loc = wp(1995, 6004, 2) },
  kerapac = { id = id.NPC.QUEST_EGW_FINALE_KERAPAC_CRADLE, loc = wp(4250, 6235, 0) },
  elderChahoua = { id = id.NPC.QUEST_EGW_FINALE_IAIA_ELDER, loc = wp(2148, 1542, 0) },
  pastkeeper = { id = id.NPC.QUEST_EGW_FINALE_IAIA_EVACUATION_PASTKEEPER, loc = wp(2153, 1552, 0) },
  plantkeeper = { id = id.NPC.QUEST_EGW_FINALE_IAIA_EVACUATION_PLANTKEEPER, loc = wp(2145, 1581, 0) },
  pondkeeper = { id = id.NPC.QUEST_EGW_FINALE_IAIA_EVACUATION_PONDKEEPER, loc = wp(2153, 1593, 0) },
  fishingSpot = { id = id.NPC.QUEST_EGW_FINALE_IAIA_FISHING_SPOT, loc = wp(2151, 1596, 0) },
  craftmaster = { id = id.NPC.QUEST_EGW_FINALE_IAIA_EVACUATION_CRAFTMASTER, loc = wp(2166, 1571, 0) },
  shadow = { id = id.NPC.QUEST_EGW_FINALE_LESSER_SHADOW, loc = wp(2143, 1564, 0) },
  darkLord = { id = id.NPC.QUEST_EGW_FINALE_DARK_LORD, loc = wp(2140, 1570, 0) },
  unstableEnergy = { id = id.NPC.QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_LORD_ORB, loc = wp(2140, 1568, 0) },
  lightLord = { id = id.NPC.QUEST_EGW_FINALE_LIGHT_LORD, loc = wp(2140, 1560, 0) },
  serenInArena = {
    id = { id.NPC.QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_SEREN_SUMMONING, id.NPC.QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_SEREN_MAIN },
    loc = wp(2147, 1565, 0),
  },
  serenRemnants = { id = id.NPC.QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_SEREN_REMNANT },
  muspahs = {
    id = {
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_MAGIC,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_RANGED,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_MELEE,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_MAGIC_LARGE,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_RANGED_LARGE,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_MELEE_LARGE,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_MAGIC_EXTRA_LARGE,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_RANGED_EXTRA_LARGE,
      id.NPC.QUEST_EGW_FINALE_SEREN_BOSS_FIGHT_MUSPAH_MELEE_EXTRA_LARGE,
    },
    loc = wp(2139, 1565, 0),
  },
  mahWisp = { id = id.NPC.QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_MAH_ENERGY, loc = wp(2141, 1565, 0) },
  aspects = {
    id = { id.NPC.QUEST_EGW_FINALE_SEREN_BIK, id.NPC.QUEST_EGW_FINALE_SEREN_WEN, id.NPC.QUEST_EGW_FINALE_SEREN_FUL },
    loc = wp(2138, 1558, 0),
  },
  godsInCathedral = {
    id = {
      id.NPC.QUEST_EGW_FINALE_CATHEDRAL_AZZANADRA,
      id.NPC.QUEST_EGW_FINALE_CATHEDRAL_SARADOMIN,
      id.NPC.QUEST_EGW_FINALE_CATHEDRAL_ARMADYL,
      id.NPC.QUEST_EGW_FINALE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_SURFACE_ENTRANCE_ADRASTEIA,
      id.NPC.QUEST_EGW_FINALE_WORLDGATE_ADRASTEIA,
    },
    loc = wp(1754, 1882, 0),
  },
  azzanadra = { id = id.NPC.QUEST_EGW_FINALE_CATHEDRAL_AZZANADRA, loc = wp(1754, 1882, 0) },
  azzanadraOutside = {
    id = { id.NPC.QUEST_EGW_FINALE_EPILOGUE_AZZANADRA_MULTI, id.NPC.QUEST_EGW_FINALE_EPILOGUE_AZZANADRA },
    loc = wp(3330, 3455, 0),
  },
}

local loc = {
  ancientDoor = { id = id.Loc.EGWD_SURFACE_ENTRANCE_DOOR, loc = wp(3332, 3452, 0) },
  cathedralDoor = { id = id.Loc.QUEST_EGW_FINALE_CATHEDRAL_DOOR_CLOSED, loc = wp(1759, 1909, 0) },
  timberFungus = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_WOODCUTTING_FUNGUS, loc = wp(1886, 1905, 0) },
  calcifiedFungus = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_MINING_FUNGUS, loc = wp(1905, 1903, 0) },
  barrier = { id = id.Loc.EGWD_OVERLOOK_MAGIC_BARRIER, loc = wp(1756, 1760, 0) },
  westBrazier = {
    id = {
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_1_UNLIT,
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_1_LIT,
    },
    loc = wp(1756, 1748, 0),
    crossAt = wp(1756, 1749, 0),
  },
  westBrazierLit = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_1_LIT, loc = wp(1756, 1748, 0) },
  middleBrazier = {
    id = {
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_2_UNLIT,
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_2_LIT,
    },
    loc = wp(1761, 1748, 0),
    crossAt = wp(1761, 1749, 0),
  },
  middleBrazierLit = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_2_LIT, loc = wp(1761, 1748, 0) },
  eastBrazier = {
    id = {
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_3_UNLIT,
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_3_LIT,
    },
    loc = wp(1766, 1748, 0),
    crossAt = wp(1766, 1749, 0),
  },
  eastBrazierLit = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_BRAZIER_3_LIT, loc = wp(1766, 1748, 0) },
  glacorPortal = {
    id = {
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_PORTAL_MAIN,
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_PORTAL_INACTIVE,
      id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_PORTAL_NO_OP,
    },
    loc = wp(1751, 1742, 0),
  },
  eastGlacorExit = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_PORTAL_4, loc = wp(1774, 1710, 1) },
  middleGlacorExit = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_PORTAL_2, loc = wp(1758, 1710, 1) },
  westGlacorExit = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_PORTAL_1, loc = wp(1750, 1710, 1) },
  lastGlacorExit = { id = id.Loc.QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_PORTAL_3, loc = wp(1766, 1710, 1) },
  cliffFace = { loc = wp(5428, 2384, 0) },
  statue = {
    id = {
      id.Loc.KERAPAC_DND_SURFACE_ENTRACE_MULTI,
      id.Loc.KERAPAC_DND_SURFACE_ENTRANCE_CLOSED,
      id.Loc.KERAPAC_DND_SURFACE_ENTRANCE_INVESTIGATE,
      id.Loc.KERAPAC_DND_SURFACE_ENTRANCE_OPEN,
    },
    loc = wp(5407, 2404, 0),
  },
  worldGate = { id = id.Loc.QUEST_AZZANADRA_WORLDGATE, loc = wp(2367, 3354, 0) },
  crystal1 = { id = id.Loc.QUEST_EGW_FINALE_ACT_2_TARDDIAD_INTERACTION_1, loc = wp(4136, 6546, 0) },
  crystal2 = { id = id.Loc.QUEST_EGW_FINALE_ACT_2_TARDDIAD_INTERACTION_2, loc = wp(4149, 6564, 0) },
  crystal3 = { id = id.Loc.QUEST_EGW_FINALE_ACT_2_TARDDIAD_INTERACTION_3, loc = wp(4116, 6570, 0) },
  ledge = { id = id.Loc.TPR_CRATER_EXIT_OP, loc = wp(4259, 6242, 0) },
  rockFace = { id = id.Loc.TPR_ELDERHALL_STAIRS_OP, loc = wp(4265, 6317, 0) },
  darkPortal = { id = id.Loc.QUEST_EGW_FINALE_EREBUS_RIFT, loc = wp(4252, 6229, 0) },
  needleShards = { loc = wp(4253, 6234, 0) },
  iaiaPortal = { id = id.Loc.QUEST_EGW_FINALE_IAIA_PORTAL, loc = wp(4276, 6315, 0) },
  floweringPlant = { id = id.Loc.QUEST_EGW_FINALE_IAIA_PLANT_1, loc = wp(2150, 1587, 0) },
  roundleafPlant = { id = id.Loc.QUEST_EGW_FINALE_IAIA_PLANT_2, loc = wp(2136, 1576, 0) },
  longleafPlant = { id = id.Loc.QUEST_EGW_FINALE_IAIA_PLANT_3, loc = wp(2151, 1543, 0) },
  marshFirePlant = { id = id.Loc.QUEST_EGW_FINALE_IAIA_PLANT_4, loc = wp(2135, 1558, 0) },
  tools = { loc = wp(2172, 1571, 0) },
  eggSafeTile = { loc = wp(2137, 1558, 0) },
  iaiaGate = {
    id = { id.Loc.QUEST_EGW_FINALE_IAIA_WORLDGATE_DEACTIVATED, id.Loc.QUEST_EGW_FINALE_IAIA_WORLDGATE },
    loc = wp(2148, 1529, 0),
  },
}

local isMask = {}
--the same as Azzanadra, the 'counts as facemask' list is like 100 items or smth, so I just check for the param
---@class ExtinctionMask: Requirement
local ExtinctionMask = setmetatable({}, { __index = Requirement })
ExtinctionMask.__index = ExtinctionMask

function ExtinctionMask:_check()
  local inventory = Inventory.Find(config.Inv.WORN) --[[@as Inv?]]
  for _, slot in ipairs(inventory and inventory:GetSlots() or {}) do
    local objId = slot.obj and slot.obj.id or -1
    if objId >= 0 then
      if isMask[objId] == nil then isMask[objId] = config.Obj.FromID(objId):GetParamValue(config.Param.SLAYER_FACEMASK) == 1 end
      if isMask[objId] then return true end
    end
  end
  return false
end

function ExtinctionMask:indeterminate() return false end

--because 'measure in the bank' is a legit concern that can block the player otherwise, I have to make sure we know bank status
---@class ExtinctionBankSeen: Requirement
---@field item ItemRequirement
local ExtinctionBankSeen = setmetatable({}, { __index = Requirement })
ExtinctionBankSeen.__index = ExtinctionBankSeen

---@param item ItemRequirement
---@return ExtinctionBankSeen
function ExtinctionBankSeen:new(item)
  local r = Requirement.new(self, "Bank seen")
  r.item = item
  return r
end

function ExtinctionBankSeen:_check() return self.item:bankCount() ~= nil end

--the extra action button always exists, it just has no size while it isn't on screen
---@class ExtinctionUsingEngine: Requirement
local ExtinctionUsingEngine = setmetatable({}, { __index = Requirement })
ExtinctionUsingEngine.__index = ExtinctionUsingEngine

---@return ExtinctionUsingEngine
function ExtinctionUsingEngine:new() return Requirement.new(self, "Using the siege engine") end

function ExtinctionUsingEngine:_check()
  local button = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2_EXTRA_ACTION_BUTTON__MAIN_WINDOW)
  return button ~= nil and button.height > 0
end

---@class EgwFinale: QuestHelper
local EgwFinale = QuestHelper:new("Extinction", "EGW_FINALE")

function EgwFinale:setupZones()
  self.questDungeon = Zone:new(wp(1664, 1792, 0), wp(2047, 1983, 0))
  self.glacorFront = Zone:new(wp(1727, 1664, 0), wp(1855, 1791, 0))
  self.northOfCathedral = Zone:new(wp(1728, 1910, 0), wp(1791, 1983, 0))
  self.croesusArrival = Zone:new(wp(1846, 1885, 0), wp(1852, 1891, 0))
  self.glacorOverlook = Zone:new(wp(1748, 1739, 0), wp(1770, 1760, 0))
  self.eastGlacorArea = Zone:new(wp(1771, 1705, 1), wp(1777, 1711, 1))
  self.middleGlacorArea = Zone:new(wp(1755, 1705, 1), wp(1761, 1711, 1))
  self.westGlacorArea = Zone:new(wp(1746, 1705, 1), wp(1753, 1711, 1))
  self.lastGlacorArea = Zone:new(wp(1763, 1705, 1), wp(1769, 1711, 1))
  self.lab = Zone:new(wp(5505, 2945, 1), wp(5566, 3006, 1))
  self.tarddiad = Zone:new(wp(3968, 6464, 0), wp(4223, 6719, 0))
  self.naragun = Zone:new(wp(1984, 5952, 2), wp(2047, 6015, 2))
  self.naragunGateApproach = Zone:new(wp(2011, 5954, 2), wp(2016, 5958, 2))
  self.cradle = Zone:new(wp(4224, 6208, 0), wp(4287, 6271, 0))
  self.elderHalls = Zone:new(wp(4224, 6272, 0), wp(4325, 6372, 0))
  self.iaia = Zone:new(wp(2048, 1472, 0), wp(2239, 1663, 0))
  self.iaiaGateApproach = Zone:new(wp(2144, 1531, 0), wp(2152, 1541, 0))
  self.southWestMarker = Zone:new(wp(2139, 1556, 0), wp(2141, 1558, 0))
  self.southEastMarker = Zone:new(wp(2154, 1558, 0), wp(2156, 1560, 0))
  self.northMarker = Zone:new(wp(2145, 1574, 0), wp(2147, 1576, 0))
  self.northWestMarker = Zone:new(wp(2134, 1581, 0), wp(2136, 1583, 0))
end

function EgwFinale:setupRequirements()
  self.inQuestDungeon = ZoneRequirement:new({
    self.questDungeon,
    self.glacorFront,
    self.eastGlacorArea,
    self.middleGlacorArea,
    self.westGlacorArea,
    self.lastGlacorArea,
  })
  self.isNorthOfCathedral = ZoneRequirement:new(self.northOfCathedral)
  self.onGlacorOverlook = ZoneRequirement:new(self.glacorOverlook)
  self.inEastGlacorArea = ZoneRequirement:new(self.eastGlacorArea)
  self.inMiddleGlacorArea = ZoneRequirement:new(self.middleGlacorArea)
  self.inWestGlacorArea = ZoneRequirement:new(self.westGlacorArea)
  self.inLastGlacorArea = ZoneRequirement:new(self.lastGlacorArea)
  self.inLab = ZoneRequirement:new(self.lab)
  self.onTarddiad = ZoneRequirement:new(self.tarddiad)
  self.onNaragun = ZoneRequirement:new(self.naragun)
  self.atNaragunGate = ZoneRequirement:new(self.naragunGateApproach)
  self.atCradle = ZoneRequirement:new(self.cradle)
  self.inElderHalls = ZoneRequirement:new(self.elderHalls)
  self.onIaia = ZoneRequirement:new(self.iaia)
  self.inCutscene = VarRequirement:new("CUTSCENE_STATUS", 1)
  self.nearAncientDoor = DistanceRequirement:new("Near the ancient door", loc.ancientDoor.loc, 110)
  self.nearWorldGate = DistanceRequirement:new("Near the World Gate", loc.worldGate.loc, 40)
  self.onFreneskae = DistanceRequirement:new("At the World Gate on Freneskae", npc.companionsOnFreneskae.loc, 40)
  self.inVoid = DistanceRequirement:new("In the void with Seren", npc.serenInVoid.loc, 10)
  self.worldGateHere = LocRequirement:new("Quest World Gate", loc.worldGate.id)
  self.askingWhereGateIs = WidgetTextRequirement:new(
    "static",
    { --this is literally only here so that when you use the circuit in the lab, it only lights the teleport option, not the dialog option with Vicendithas
      id.Component.CHOICE_V2__OPTION_TEXT_1,
      id.Component.CHOICE_V2__OPTION_TEXT_2,
      id.Component.CHOICE_V2__OPTION_TEXT_3,
      id.Component.CHOICE_V2__OPTION_TEXT_4,
      id.Component.CHOICE_V2__OPTION_TEXT_5,
    },
    { "remind me where" },
    true,
    false
  )

  self.fishingFungusCleared = VarRequirement:new("QUEST_EGW_FINALE_ACT_1_DEFENCE_CLEARED_FISHING", 1)
  self.hunterFungusCleared = VarRequirement:new("QUEST_EGW_FINALE_ACT_1_DEFENCE_CLEARED_HUNTER", 1)
  self.miningFungusCleared = VarRequirement:new("QUEST_EGW_FINALE_ACT_1_DEFENCE_CLEARED_MINING", 1)
  self.eastGlacorKilled = VarRequirement:new("QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_GENERATORS_DESTROYED", 8, "&")
  self.middleGlacorKilled = VarRequirement:new("QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_GENERATORS_DESTROYED", 2, "&")
  self.westGlacorKilled = VarRequirement:new("QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_GENERATORS_DESTROYED", 1, "&")
  self.lastGlacorKilled = VarRequirement:new("QUEST_EGW_FINALE_ACT_1_DEFENCE_GLACOR_GENERATORS_DESTROYED", 4, "&")
  self.westBrazierLit = LocRequirement:new("West brazier lit", loc.westBrazierLit.id):addCoords(loc.westBrazierLit.loc)
  self.middleBrazierLit = LocRequirement:new("Middle brazier lit", loc.middleBrazierLit.id):addCoords(loc.middleBrazierLit.loc)
  self.eastBrazierLit = LocRequirement:new("East brazier lit", loc.eastBrazierLit.id):addCoords(loc.eastBrazierLit.loc)
  self.usingSiegeEngine = ExtinctionUsingEngine:new()
  self.crystal1Scanned = VarRequirement:new("QUEST_EGW_FINALE_ACT_2_TARDDIAD_SCAN_LOCATION_1", 1)
  self.crystal2Scanned = VarRequirement:new("QUEST_EGW_FINALE_ACT_2_TARDDIAD_SCAN_LOCATION_2", 1)
  self.firstNaragunTalkDone = VarRequirement:new("QUEST_EGW_FINALE_ACT_2_NARAGUN_SCAN_LOCATION_1", 1)
  self.pastkeeperHelped = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PASTKEEPER", 2)
  self.plantkeeperAsked = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PLANTKEEPER", 1, ">=")
  self.floweringSeedsTaken = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PLANTKEEPER_PLANT_1", 1)
  self.roundleafSeedsTaken = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PLANTKEEPER_PLANT_2", 1)
  self.longleafSeedsTaken = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PLANTKEEPER_PLANT_3", 1)
  self.marshFireSeedsTaken = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PLANTKEEPER_PLANT_4", 1)
  self.pondkeeperAsked = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PONDKEEPER", 1, ">=")
  self.pondkeeperHelped = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PONDKEEPER", 2)
  self.fishCaught = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_PONDKEEPER_PROGRESS", 4, ">=")
  self.craftmasterAsked = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_CRAFTMASTER", 1, ">=")
  self.craftmasterHelped = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_EVACUATION_CRAFTMASTER", 2)
  self.lordsDefeated = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_PROGRESS", 1)
  self.muspahsDefeated = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_PROGRESS", 2)
  self.survivalStarted = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_PROGRESS", 3, ">=")
  self.southWestShardPlaced = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 1, "&")
  self.southEastShardPlaced = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 2, "&")
  self.northShardPlaced = VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 4, "&")
  --one bit per marker: 1 south-west, 2 south-east, 4 north, 8 north-west
  self.twoShardsPlaced = Logic.NOR(
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 0),
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 1),
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 2),
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 4),
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 8)
  )
  self.threeShardsPlaced = Logic.OR(
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 7),
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 11),
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 13),
    VarRequirement:new("QUEST_EGW_FINALE_ACT_3_SEREN_FIGHT_NEEDLES_PLACED", 14)
  )
  self.darkLordAlive = NpcRequirement:new("Dark Lord", npc.darkLord.id)
  self.lightLordAlive = NpcRequirement:new("Light Lord", npc.lightLord.id)
  self.muspahsAlive = NpcRequirement:new("Muspahs", npc.muspahs.id)
  self.mahWispHere = NpcRequirement:new("Mah wisp", npc.mahWisp.id)
  self.remnantsHere = NpcRequirement:new("Remnant of Seren", npc.serenRemnants.id)
  self.azzanadraWaitingOutside = VarRequirement:new("QUEST_EGW_FINALE_EPILOGUE_AZZANADRA_VISIBLE", 1)

  self.fotgDone = QuestRequirement:new("FOTG", "Fate of the Gods")
  self.lightWithinDone = QuestRequirement:new("SEREN", "The Light Within")
  self.circuitUnlocked = VarRequirement:new("TPR_6TH_AGE_CIRCUIT_UPGRADE", 1)
  self.archTutorialDone = VarRequirement:new("ARCH_TUTORIAL", 100, ">=")

  self.measure = ItemRequirement:new("The Measure", id.Obj.TPR_THE_MEASURE_INV)
  self.measureBanked = ItemRequirement:new("The Measure", id.Obj.TPR_THE_MEASURE_INV):alsoCheckBank()
  self.measureBankSeen = ExtinctionBankSeen:new(self.measureBanked)
  self.measureInBank = Logic.AND(self.fotgDone, Logic.NOT(self.measure), self.measureBanked)
  self.measureBankUnknown = Logic.AND(self.fotgDone, Logic.NOT(self.measure), Logic.NOT(self.measureBankSeen))
  self.device = ItemRequirement:new("Communication device", id.Obj.QUEST_EGW_FINALE_MOIA_DEVICE):setHighlightInInventory()
  self.needleShard = ItemRequirement:new("Needle shard", id.Obj.QUEST_EGW_FINALE_NEEDLE_SHARD):setHighlightInInventory()
  self.fourNeedleShards = ItemRequirement:new("Needle shard", id.Obj.QUEST_EGW_FINALE_NEEDLE_SHARD, 4)
  self.shardsOnGround = GroundItemRequirement:new(id.Obj.QUEST_EGW_FINALE_NEEDLE_SHARD)
  self.lightCore = ItemRequirement:new("Light core", id.Obj.QUEST_EGW_FINALE_SHADOW_CORE)
  self.tool1 = ItemRequirement:new("Ilujankan tool", id.Obj.QUEST_EGW_FINALE_EVACUATION_CRAFT_TOOL_1)
  self.tool2 = ItemRequirement:new("Ilujankan tool", id.Obj.QUEST_EGW_FINALE_EVACUATION_CRAFT_TOOL_2)
  self.tool3 = ItemRequirement:new("Ilujankan tool", id.Obj.QUEST_EGW_FINALE_EVACUATION_CRAFT_TOOL_3)
  self.allTools = Logic.AND(self.tool1, self.tool2, self.tool3):setName("3 Ilujankan tools")

  self.journal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL)
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.archTutorialDone))
  self.journalFromAfar = Logic.AND(self.journal, Logic.NOT(self.nearAncientDoor))
  self.sixthAgeCircuit =
    ItemRequirement:new("Sixth-Age circuit", id.Obj.TSD_RING):setHighlightInInventory():hideConditioned(Logic.NOT(self.circuitUnlocked))
  self.circuitToWorldGate = Logic.AND(self.sixthAgeCircuit, self.circuitUnlocked, Logic.NOT(self.nearWorldGate))
  self.maskWorn = ExtinctionMask:new("Face mask or slayer helmet (equipped)")
  self.helmetOnStand = VarRequirement:new("DINO_BASE_CAMP_SLAYER_STAND_STATE", 2, ">=", nil, "Slayer helmet on stand")
  self.mask = Logic.OR("Smoke protection", self.maskWorn, self.helmetOnStand):setDisplayItemId(id.Obj.SLAYER_FACEMASK)
  self.superRestore = ItemRequirement:new("Super restore", {
    id.Obj._4DOSE2RESTORE,
    id.Obj._3DOSE2RESTORE,
    id.Obj._2DOSE2RESTORE,
    id.Obj._1DOSE2RESTORE,
    id.Obj.BIGPOT_6DOSE2RESTORE,
    id.Obj.BIGPOT_5DOSE2RESTORE,
    id.Obj.BIGPOT_4DOSE2RESTORE,
    id.Obj.BIGPOT_3DOSE2RESTORE,
    id.Obj.BIGPOT_2DOSE2RESTORE,
    id.Obj.BIGPOT_1DOSE2RESTORE,
  })
  self.canCastCrystalMask = Logic.AND(self.lightWithinDone, SkillRequirement:new(SkillType.MAGIC, 90))
  self.crystalMask = SpellRequirement:new(Spells.CRYSTAL_MASK):hideConditioned(Logic.NOT(self.canCastCrystalMask))
  self.crystalMaskCasts = SpellRequirement:new(Spells.CRYSTAL_MASK, 10):hideConditioned(Logic.NOT(self.canCastCrystalMask))
  self.food = Requirement:new("Food")
  self.combatGear = Requirement:new("Combat gear")

  self.oneSlot = FreeInventorySlotRequirement:new(1)
  self.twoSlots = FreeInventorySlotRequirement:new(2)
  self.threeSlots = FreeInventorySlotRequirement:new(3)
  self.rewardSlots = FreeInventorySlotRequirement:new(4)
  self.erebusSlots = FreeInventorySlotRequirement:new(6)

  self.measureToBring = ItemRequirement:new("The Measure", id.Obj.TPR_THE_MEASURE_INV)
    :alsoCheckBank()
    :setObtainableDuringQuest()
    :hideConditioned(Logic.NOT(self.fotgDone))
  self.itemReqs = { self.measureToBring }
  self.itemRecs = { self.combatGear, self.food, self.superRestore, self.crystalMaskCasts, self.journal, self.sixthAgeCircuit, self.mask }
end

function EgwFinale:setupSteps()
  local warning = Settings.get("warningColour") >> 8
  local cross = { colour = warning, cross = true }
  local croesusTips = --all the tips are as locals so I can show them while the player can read them, but also during the fight itself
    "<br><br>Step out of coloured clouds.<br><br>Don't let a slime mould touch you.<br><br>Use Freedom if you get stunned.<br><br>Failing brings you back to the middle, but your progress is saved."
  local lordTips =
    "<br><br>Kill shadows for light cores and hit the Dark Lord with them.<br><br>Then send the unstable energy at the Light Lord. Clicking slightly off the Light Lord seems to work best."
  local muspahTips = "<br><br>Avoid the fire walls, lightning and fireballs.<br><br>Kill each muspah wave, then damage the Mah wisp."
  local surviveTips =
    "<br><br>The line of fire gets placed wherever you are standing, so keep moving between the lines.<br><br>When the eggs start bouncing, there's a safe tile in the south-west corner, directly west of the Remnant of Seren."

  self.teleportWithJournal = DetailedStep:new(self, "Teleport with your Archaeology journal.", nil, self.journal)
  self.teleportAwayFromGate = DetailedStep:new(
    self,
    "Teleport with your Archaeology journal.<br>Teleports don't work right next to the World Gate.",
    nil,
    self.journal
  )
  self.travelAwayFromGate = DetailedStep:new(
    self,
    "Travel to the ancient door north of the Archaeology Guild.<br>Teleports don't work right next to the World Gate.",
    loc.ancientDoor.loc
  )
    :addRecommended(self.journal)
    :addTele()
  self.teleportToWorldGate = DetailedStep:new(self, "Use your Sixth-Age circuit to teleport to the World Gate.", nil, self.sixthAgeCircuit)
    :addDialogStepWithExclusion("World Gate", self.askingWhereGateIs)
  self.fetchMeasure = DetailedStep:new(self, "Take The Measure out of your bank.", nil, self.measure) --normally, we just indicate it's in the bank, but since its a required item, it would block progress, so I specifically guide it
  self.useDevice = DetailedStep:new(self, "Activate the communication device.", nil, self.device):addDialogStep("Continue.")
  self.walkToCroesus = DetailedStep:new(self, "Head east out of the cathedral to Croesus.", self.croesusArrival:centre())
    :addHighlightZones(self.croesusArrival)
  self.moveBraziersHint = DetailedStep:new(self, "Light braziers and take the portal to reach each of the four generating glacors.")
  self.exploreErebusHint = DetailedStep:new(self, "Explore Erebus until your attunement is 100%, then activate the Idol of the Leviathan.")
  self.placeSouthEastShard = DetailedStep:new(
    self,
    "Stand on the marker south-east of Seren and place a needle shard." .. lordTips,
    self.southEastMarker:centre(),
    self.needleShard,
    self.combatGear,
    self.food
  ):addHighlightZones(self.southEastMarker)
  self.placeSouthWestShard = DetailedStep:new(
    self,
    "Stand on the marker south-west of Seren and place a needle shard." .. lordTips,
    self.southWestMarker:centre(),
    self.needleShard,
    self.combatGear,
    self.food
  ):addHighlightZones(self.southWestMarker)
  self.placeNorthShard = DetailedStep:new(
    self,
    "Stand on the marker north of Seren and place a needle shard.<br><br>It is safe to bank before you place it." .. muspahTips,
    self.northMarker:centre(),
    self.needleShard
  ):addHighlightZones(self.northMarker)
  self.placeNorthWestShard = DetailedStep
    :new(
      self,
      "Stand on the marker north-west of Seren and place a needle shard, then survive for 2 minutes.<br><br>It is safe to bank before you place it."
        .. surviveTips,
      self.northWestMarker:centre(),
      self.needleShard
    )
    :addHighlightZones(self.northWestMarker)
  self.survive = DetailedStep:new(self, "Survive for 2 minutes." .. surviveTips, loc.eggSafeTile.loc):addSafeTiles(loc.eggSafeTile.loc)
  self.walkToIaiaGate = DetailedStep:new(self, "Walk south to the World Gate.", self.iaiaGateApproach:centre())
    :addHighlightZones(self.iaiaGateApproach)
  self.walkToNaragunGate = DetailedStep:new(self, "Walk up to Naragun's World Gate.", self.naragunGateApproach:centre())
    :addHighlightZones(self.naragunGateApproach)
  self.watchNaragunCutscene = DetailedStep:new(self, "Watch the cutscene.")
  self.watchKethsiCutscene = DetailedStep:new(self, "Watch the cutscene.")
    :addDialogStep("[Reason with Kerapac]", "[Chastise Kerapac]", "Thank you.", "It's better than nothing.")
    :setAllowInCutscene()

  self.enterSenntisten =
    LocStep:new(self, "Enter Senntisten through the ancient door north of the Archaeology Guild.", loc.ancientDoor.id, loc.ancientDoor.loc)
      :addDialogStep("Yes.", "No.")
      :addRecommended(self.journal)
      :addTele()
  self.enterCathedral = LocStep:new(self, "Enter the cathedral through the door to the south.", loc.cathedralDoor.id, loc.cathedralDoor.loc)
  self.clearTimberFungus =
    LocStep:new(self, "Deplete the mutated timber fungus north-west of Croesus." .. croesusTips, loc.timberFungus.id, loc.timberFungus.loc)
  self.clearCalcifiedFungus = LocStep:new(
    self,
    "Deplete the mutated calcified fungus north-east of Croesus." .. croesusTips,
    loc.calcifiedFungus.id,
    loc.calcifiedFungus.loc
  )
  self.clearTimberFungusUnaided =
    LocStep:new(self, "Deplete the mutated timber fungus north-west of Croesus.", loc.timberFungus.id, loc.timberFungus.loc)
  self.clearCalcifiedFungusUnaided =
    LocStep:new(self, "Deplete the mutated calcified fungus north-east of Croesus.", loc.calcifiedFungus.id, loc.calcifiedFungus.loc)
  self.passBarrier = LocStep
    :new(self, "Pass through the barrier at the Glacor Front, south of the cathedral.", loc.barrier.id, loc.barrier.loc)
    :addRecommended(self.combatGear, self.food)
  self.leaveOverlook = LocStep:new(self, "Pass back through the barrier.", loc.barrier.id, loc.barrier.loc)
  self.lightEastBrazier = LocStep:new(self, "Light the east brazier.", loc.eastBrazier.id, loc.eastBrazier.loc)
    :addTiles({ loc.westBrazier.crossAt, loc.middleBrazier.crossAt }, cross)
  self.enterPortalForEast = LocStep:new(self, "Enter the portal south-west of the braziers.", loc.glacorPortal.id, loc.glacorPortal.loc)
    :addTiles({ loc.westBrazier.crossAt, loc.middleBrazier.crossAt }, cross)
  self.extinguishEastBrazier = LocStep:new(self, "Extinguish the east brazier.", loc.eastBrazier.id, loc.eastBrazier.loc)
    :addTiles({ loc.westBrazier.crossAt }, cross)
  self.lightMiddleBrazier = LocStep:new(self, "Light the middle brazier.", loc.middleBrazier.id, loc.middleBrazier.loc)
    :addTiles({ loc.westBrazier.crossAt, loc.eastBrazier.crossAt }, cross)
  self.enterPortalForMiddle = LocStep:new(self, "Enter the portal south-west of the braziers.", loc.glacorPortal.id, loc.glacorPortal.loc)
    :addTiles({ loc.westBrazier.crossAt, loc.eastBrazier.crossAt }, cross)
  self.extinguishMiddleBrazier = LocStep:new(self, "Extinguish the middle brazier.", loc.middleBrazier.id, loc.middleBrazier.loc)
    :addTiles({ loc.eastBrazier.crossAt }, cross)
  self.lightWestBrazier = LocStep:new(self, "Light the west brazier.", loc.westBrazier.id, loc.westBrazier.loc)
    :addTiles({ loc.middleBrazier.crossAt, loc.eastBrazier.crossAt }, cross)
  self.enterPortalForWest = LocStep:new(self, "Enter the portal south-west of the braziers.", loc.glacorPortal.id, loc.glacorPortal.loc)
    :addTiles({ loc.middleBrazier.crossAt, loc.eastBrazier.crossAt }, cross)
  self.lightMiddleBrazierToo = LocStep:new(self, "Light the middle brazier.", loc.middleBrazier.id, loc.middleBrazier.loc)
    :addTiles({ loc.eastBrazier.crossAt }, cross)
  self.lightWestBrazierToo = LocStep:new(self, "Light the west brazier.", loc.westBrazier.id, loc.westBrazier.loc)
    :addTiles({ loc.eastBrazier.crossAt }, cross)
  self.enterPortalForLast = LocStep:new(self, "Enter the portal south-west of the braziers.", loc.glacorPortal.id, loc.glacorPortal.loc)
    :addTiles({ loc.eastBrazier.crossAt }, cross)
  self.putOutWestBrazier = LocStep:new(self, "Extinguish the west brazier.", loc.westBrazier.id, loc.westBrazier.loc)
  self.putOutMiddleBrazier = LocStep:new(self, "Extinguish the middle brazier.", loc.middleBrazier.id, loc.middleBrazier.loc)
  self.putOutEastBrazier = LocStep:new(self, "Extinguish the east brazier.", loc.eastBrazier.id, loc.eastBrazier.loc)
  self.leaveEastGlacorArea = LocStep:new(self, "Go back through the portal.", loc.eastGlacorExit.id, loc.eastGlacorExit.loc)
  self.leaveMiddleGlacorArea = LocStep:new(self, "Go back through the portal.", loc.middleGlacorExit.id, loc.middleGlacorExit.loc)
  self.leaveWestGlacorArea = LocStep:new(self, "Go back through the portal.", loc.westGlacorExit.id, loc.westGlacorExit.loc)
  self.leaveLastGlacorArea = LocStep:new(self, "Go back through the portal.", loc.lastGlacorExit.id, loc.lastGlacorExit.loc)
  self.enterLab = LocStep
    :new(self, "Enter the door in the dragonkin statue north of the Anachronia base camp.", loc.statue.id, loc.statue.loc)
    :addDialogStep("Yes")
    :addTiles({ loc.cliffFace.loc }, cross)
    :addTele()
  self.enterLabWithMeasure =
    LocStep
      :new(self, "Enter the door in the dragonkin statue north of the Anachronia base camp.", loc.statue.id, loc.statue.loc, self.measure)
      :addDialogStep("Yes")
      :addTiles({ loc.cliffFace.loc }, cross)
      :addTele()
  self.enterLabBankUnknown = LocStep
    :new(
      self,
      "Enter the door in the dragonkin statue north of the Anachronia base camp.<br>The helper can't tell if you have The Measure banked from Fate of the Gods. Open your bank to update.",
      loc.statue.id,
      loc.statue.loc,
      self.measureBanked
    )
    :addDialogStep("Yes")
    :addTiles({ loc.cliffFace.loc }, cross)
    :addTele()
  self.enterWorldGate = LocStep:new(self, "Go through the World Gate.", loc.worldGate.id, loc.worldGate.loc)
  self.investigateCrystal1 =
    LocStep:new(self, "Investigate the resonating crystal in the south-east settlement.", loc.crystal1.id, loc.crystal1.loc)
  self.investigateCrystal2 =
    LocStep:new(self, "Investigate the resonating crystal north-east of the first.", loc.crystal2.id, loc.crystal2.loc)
  self.investigateCrystal3 =
    LocStep:new(self, "Investigate the resonating crystal in the stone gazebo to the west.", loc.crystal3.id, loc.crystal3.loc)
  self.descendLedge = LocStep:new(self, "Descend the ledge to the Elder Halls.", loc.ledge.id, loc.ledge.loc)
    :addDialogStep("Extinction")
    :addRecommended(self.mask)
  self.exitHalls = LocStep:new(self, "Leave the Elder Halls by the rock face to the west.", loc.rockFace.id, loc.rockFace.loc)
    :addDialogStep("Continue Extinction.")
  self.approachPortal = LocStep:new(self, "Approach the dark portal.", loc.darkPortal.id, loc.darkPortal.loc)
  self.enterErebus = LocStep
    :new(
      self,
      "Approach the dark portal to enter Erebus.<br><br>Once inside, you have limited time to follow the steps. The timer starts once you move, so you can look around freely at the start.<br><br>Mined shadow animica only counts once you crush it.<br><br>Soul remnants in your backpack stay with you between visits.",
      loc.darkPortal.id,
      loc.darkPortal.loc,
      self.erebusSlots
    )
    :addDialogStep("Yes")
  self.enterIaiaPortal = LocStep:new(self, "Teleport through Seren's portal.", loc.iaiaPortal.id, loc.iaiaPortal.loc)
  self.takeFloweringSeeds = LocStep:new(
    self,
    "Take seeds from the flowering marsh plant north-east of the Plantkeeper.",
    loc.floweringPlant.id,
    loc.floweringPlant.loc
  )
  self.takeRoundleafSeeds =
    LocStep:new(self, "Take seeds from the roundleaf marsh plant west of the Plantkeeper.", loc.roundleafPlant.id, loc.roundleafPlant.loc)
  self.takeLongleafSeeds =
    LocStep:new(self, "Take seeds from the longleaf marsh plant east of Elder Chahoua.", loc.longleafPlant.id, loc.longleafPlant.loc)
  self.takeMarshFireSeeds =
    LocStep:new(self, "Take seeds from the marsh-fire plant south-west of the Plantkeeper.", loc.marshFirePlant.id, loc.marshFirePlant.loc)
  self.activateIaiaGate = LocStep:new(self, "Activate the World Gate.", loc.iaiaGate.id, loc.iaiaGate.loc):addDialogStep("Yes.", "No.")

  self.takeShards =
    ObjStep
      :new(self, "Take the five needle shards from the floor.", id.Obj.QUEST_EGW_FINALE_NEEDLE_SHARD, loc.needleShards.loc, self.oneSlot)
      :setAllowMultiple()
  self.takeTools = ObjStep:new(self, "Pick up the three Ilujankan tools east of the Craftmaster.", {
    id.Obj.QUEST_EGW_FINALE_EVACUATION_CRAFT_TOOL_1,
    id.Obj.QUEST_EGW_FINALE_EVACUATION_CRAFT_TOOL_2,
    id.Obj.QUEST_EGW_FINALE_EVACUATION_CRAFT_TOOL_3,
  }, loc.tools.loc, self.threeSlots):setAllowMultiple()

  self.startQuest =
    NpcStep
      :new(self, "Talk to Moia or Hebe outside the ancient door, north of the Archaeology Guild.", npc.moiaAndHebe.id, npc.moiaAndHebe.loc)
      :addDialogStep("Accept quest")
      :addRecommended(self.journal)
      :addTele()
  self.killTzekHaar = NpcStep:new(self, "Kill the 12 TzekHaar swarming the TzekHaar Front.", npc.tzekHaarHur.id, npc.tzekHaarHur.loc)
    :addAlternateNpcs(npc.tzekHaarMej.id, npc.tzekHaarXil.id)
    :addRecommended(self.combatGear, self.food)
  self.checkInWithAllies = NpcStep
    :new(self, "Check in with your allies in the cathedral.", npc.alliesInCathedral.id, npc.alliesInCathedral.loc)
    :addDialogStep("Yes, she's on our side.", "No. Moia is only here to sabotage us.", "Continue...")
  self.clearFungalAlgae =
    NpcStep:new(self, "Deplete the mutated fungal algae south-west of Croesus." .. croesusTips, npc.fungalAlgae.id, npc.fungalAlgae.loc)
  self.clearFungalSpores =
    NpcStep:new(self, "Deplete the mutated fungal spores south-east of Croesus." .. croesusTips, npc.fungalSpores.id, npc.fungalSpores.loc)
  self.clearFungalAlgaeUnaided =
    NpcStep:new(self, "Deplete the mutated fungal algae south-west of Croesus.", npc.fungalAlgae.id, npc.fungalAlgae.loc)
  self.clearFungalSporesUnaided =
    NpcStep:new(self, "Deplete the mutated fungal spores south-east of Croesus.", npc.fungalSpores.id, npc.fungalSpores.loc)
  self.killGlacor = NpcStep:new(self, "Kill the generating glacor.", npc.generatingGlacor.id)
  self.talkToSaradomin = NpcStep:new(self, "Talk to Saradomin in the cathedral.", npc.saradomin.id, npc.saradomin.loc)
  self.commandEngine =
    NpcStep:new(self, "Command the abandoned siege engine west of the cathedral.", npc.abandonedEngine.id, npc.abandonedEngine.loc)
  self.destroyEngines = NpcStep:new(self, "Attack every enemy siege engine.", npc.siegeEngine.id, npc.siegeEngine.loc)
  self.killEngines = NpcStep:new(self, "Kill the remaining siege engines below.", npc.siegeEngine.id, npc.siegeEngine.loc)
    :addRecommended(self.combatGear, self.food)
  self.checkInAfterFronts =
    NpcStep:new(self, "Check in with your allies in the cathedral.", npc.alliesAfterFronts.id, npc.alliesAfterFronts.loc)
  self.talkAtEntrance = NpcStep:new(
    self,
    "Talk to one of your companions outside the ancient door of Senntisten.",
    npc.companions.id,
    npc.companions.loc,
    self.oneSlot
  )
    :addDialogStep("Continue...")
    :addRecommended(self.journal)
    :addTele()
  self.talkToVicendithas =
    NpcStep:new(self, "Talk to Vicendithas or Hannibus.", npc.vicendithasAndHannibus.id, npc.vicendithasAndHannibus.loc)
  self.getMeasure =
    NpcStep:new(self, "Get The Measure from Mr Mordaut at the Anachronia base camp.", npc.mordaut.id, npc.mordaut.loc, self.oneSlot)
      :addDialogStep("Extinction (Quest)")
      :addTele()
  self.giveMeasure = NpcStep:new(self, "Give The Measure to Vicendithas.", npc.vicendithas.id, npc.vicendithas.loc, self.measure)
  self.talkToHannibus = NpcStep:new(self, "Talk to Hannibus.", npc.hannibus.id, npc.hannibus.loc)
  self.talkToVicendithasAgain = NpcStep:new(self, "Talk to Vicendithas.", npc.vicendithas.id, npc.vicendithas.loc)
  self.waitForVicendithas = NpcStep:new(self, "Wait a moment, then talk to Vicendithas.", npc.vicendithas.id, npc.vicendithas.loc)
  self.talkAfterCall = NpcStep:new(self, "Talk to Vicendithas or Hannibus.", npc.vicendithasAndHannibus.id, npc.vicendithasAndHannibus.loc)
    :addDialogStep("Continue.")
  self.joinCompanions = NpcStep
    :new(self, "Talk to one of your companions at the World Gate.", npc.companions.id, npc.companionsAtWorldGate.loc)
    :addCoords({ wp(2366, 3359, 0), wp(2368, 3359, 0), wp(2368, 3361, 0), wp(2366, 3361, 0) })
    :addRecommended(self.sixthAgeCircuit)
    :addTele()
  self.chooseTarddiad = NpcStep:new(self, "Talk to one of your companions.", npc.companions.id, npc.companionsAtWorldGate.loc)
    :addDialogStep("Tarddiad")
  self.talkAtGate = NpcStep:new(self, "Talk to one of your companions.", npc.companions.id, npc.companionsAtWorldGate.loc)
  self.talkOnTarddiad = NpcStep:new(self, "Talk to one of your companions.", npc.companionsOnTarddiad.id, npc.companionsOnTarddiad.loc)
  self.talkToAngof = NpcStep:new(
    self,
    "Talk to Angof or one of your companions north of the crystals, over the bridge.",
    npc.angofAndCompanions.id,
    npc.angofAndCompanions.loc
  )
  self.talkOnNaragun = NpcStep:new(self, "Talk to one of your companions.", npc.companionsOnNaragun.id, npc.companionsOnNaragun.loc)
  self.talkUpPath = NpcStep:new(self, "Talk to Hannibus or Adrasteia up the path.", npc.companionsOnNaragun.id, npc.companionsUpPath.loc)
    :addCoords({ wp(2017, 5992, 2), wp(2015, 5991, 2) })
  self.talkFurtherUpPath =
    NpcStep:new(self, "Talk to Vicendithas or Moia further along the path.", npc.companionsOnNaragun.id, npc.companionsFurtherUpPath.loc)
      :addCoords({ wp(2032, 6007, 2), wp(2034, 6004, 2) })
  self.talkAtPathEnd = NpcStep:new(
    self,
    "Talk to one of your companions at the north-west end of the path.",
    npc.companionsOnNaragun.id,
    npc.companionsAtPathEnd.loc
  )
  self.talkOnFreneskae = NpcStep:new(self, "Talk to one of your companions.", npc.companions.id, npc.companionsOnFreneskae.loc)
    :addDialogStep("Yes")
    :addRecommended(self.mask)
  self.talkInHalls = NpcStep
    :new(self, "Talk to Seren or one of your companions in the Elder Halls.", npc.seren.id, npc.companionsInHalls.loc)
    :addAlternateNpcs(table.unpack(npc.companions.id))
  self.talkInHallsAgain = NpcStep
    :new(self, "Talk to Seren or one of your companions in the Elder Halls.", npc.seren.id, npc.companionsInHalls.loc)
    :addAlternateNpcs(table.unpack(npc.companions.id))
  self.talkAtCradle =
    NpcStep:new(self, "Talk to Kerapac or one of your companions by the dark portal.", npc.kerapac.id, npc.kerapac.loc, self.erebusSlots)
      :addAlternateNpcs(table.unpack(npc.companions.id))
      :addDialogStep("Continue...", "Yes.", "No.")
  self.talkToKerapac = NpcStep:new(self, "Talk to Kerapac by the dark portal.", npc.kerapac.id, npc.kerapac.loc)
    :addDialogStep("Yes.", "No.")
  self.talkAfterErebus =
    NpcStep:new(self, "Talk to one of your companions by the broken Needle.", npc.companions.id, npc.companionsAtCradle.loc)
  self.talkToMoiaAtCradle = NpcStep:new(self, "Talk to Moia.", npc.companions.id, npc.companionsAtCradle.loc)
    :addCoords({ npc.companionsAtCradle.loc })
  self.talkInHallsWithSeren =
    NpcStep:new(self, "Talk to Seren or one of your companions in the Elder Halls.", npc.seren.id, npc.companionsInHalls.loc)
      :addAlternateNpcs(table.unpack(npc.companions.id))
      :addDialogStep("Tell them what happened.", "Don't tell them.", "Hatch them here.", "Destroy them.", "Permanently drain their anima.")
  self.talkOnIaia = NpcStep:new(self, "Talk to Seren or one of your companions.", npc.seren.id, npc.companionsOnIaia.loc)
    :addAlternateNpcs(table.unpack(npc.companions.id))
  self.talkToElder = NpcStep:new(self, "Talk to Elder Chahoua to the south.", npc.elderChahoua.id, npc.elderChahoua.loc)
  self.talkToPastkeeper =
    NpcStep:new(self, "Talk to the Pastkeeper north of Elder Chahoua.", npc.pastkeeper.id, npc.pastkeeper.loc, self.oneSlot)
  self.talkToPlantkeeper = NpcStep:new(self, "Talk to the Plantkeeper north of Seren.", npc.plantkeeper.id, npc.plantkeeper.loc)
  self.talkToPondkeeper =
    NpcStep:new(self, "Talk to the Pondkeeper north-east of the Plantkeeper.", npc.pondkeeper.id, npc.pondkeeper.loc, self.twoSlots)
  self.catchFish = NpcStep:new(self, "Catch 4 fish at the fishing spot north of the Pondkeeper.", npc.fishingSpot.id, npc.fishingSpot.loc)
  self.returnToPondkeeper = NpcStep:new(self, "Talk to the Pondkeeper.", npc.pondkeeper.id, npc.pondkeeper.loc)
  self.talkToCraftmaster =
    NpcStep:new(self, "Talk to the Craftmaster south-east of the Pondkeeper.", npc.craftmaster.id, npc.craftmaster.loc)
  self.returnToCraftmaster = NpcStep:new(self, "Give the tools to the Craftmaster.", npc.craftmaster.id, npc.craftmaster.loc, self.allTools)
  self.returnToPlantkeeper = NpcStep:new(self, "Talk to the Plantkeeper north of Seren.", npc.plantkeeper.id, npc.plantkeeper.loc)
  self.talkByElder =
    NpcStep:new(self, "Talk to one of your companions next to Elder Chahoua.", npc.companions.id, npc.companionsByElder.loc)
  self.talkToSerenOnIaia = NpcStep:new(self, "Talk to Seren.", npc.seren.id, npc.serenOnIaia.loc)
  self.talkToVicendithasOnIaia = NpcStep
    :new(self, "Talk to Vicendithas next to Elder Chahoua.", npc.vicendithas.id, npc.vicendithasOnIaia.loc)
    :addRecommended(self.combatGear, self.food)
  self.getMoreShards = NpcStep:new(self, "Talk to Vicendithas for more needle shards.", npc.vicendithas.id, npc.vicendithasOnIaia.loc)
  self.startFight = NpcStep:new(self, "Talk to Seren to start the fight." .. lordTips, npc.serenInArena.id, npc.serenInArena.loc)
  self.startMuspahs = NpcStep:new(self, "Talk to Seren to start the fight." .. muspahTips, npc.serenInArena.id, npc.serenInArena.loc)
  self.startSurvival = NpcStep:new(self, "Talk to Seren to start the fight." .. surviveTips, npc.serenInArena.id, npc.serenInArena.loc)
  self.killShadows = NpcStep:new(self, "Kill shadows to get a light core." .. lordTips, npc.shadow.id, npc.shadow.loc)
  self.attackDarkLord =
    NpcStep:new(self, "Attack the Dark Lord while you hold a light core." .. lordTips, npc.darkLord.id, npc.darkLord.loc, self.lightCore)
  self.sendEnergy = NpcStep:new(
    self,
    "Click the unstable energy, then the remaining lord, until it dies." .. lordTips,
    npc.unstableEnergy.id,
    npc.unstableEnergy.loc
  ):addAlternateNpcs(npc.lightLord.id, npc.darkLord.id)
  self.killMuspahs = NpcStep:new(self, "Kill the muspahs." .. muspahTips, npc.muspahs.id, npc.muspahs.loc)
  self.damageWisp = NpcStep:new(self, "Damage the Mah wisp." .. muspahTips, npc.mahWisp.id, npc.mahWisp.loc)
  self.talkToSerenInVoid = NpcStep:new(self, "Talk to Seren.", npc.seren.id, npc.serenInVoid.loc)
    :addDialogStep("Yes - this spares the universe.", "No - I don't trust Seren.")
  self.talkToGods = NpcStep:new(self, "Talk to one of your allies in the cathedral.", npc.godsInCathedral.id, npc.godsInCathedral.loc)
  self.talkToAzzanadra = NpcStep:new(self, "Talk to Azzanadra again.", npc.azzanadra.id, npc.azzanadra.loc, self.rewardSlots)
  self.talkToAzzanadraOutside =
    NpcStep:new(self, "Talk to Azzanadra outside the ancient door.", npc.azzanadraOutside.id, npc.azzanadraOutside.loc, self.rewardSlots)
      :addDialogStep("Continue...")
      :addRecommended(self.journal)
      :addTele()

  local function toQuestDungeon(target, text)
    return ConditionalStep:new(self, self.enterSenntisten, text)
      :addStep(self.inQuestDungeon, target)
      :addStep(self.journalFromAfar, self.teleportWithJournal)
  end

  local function toCathedral(target, text)
    return ConditionalStep:new(self, self.enterSenntisten, text)
      :addStep(self.isNorthOfCathedral, self.enterCathedral)
      :addStep(self.inQuestDungeon, target)
      :addStep(self.journalFromAfar, self.teleportWithJournal)
  end

  local function throughWorldGate(there, target, text)
    return ConditionalStep:new(self, self.joinCompanions, text)
      :addStep(there, target)
      :addStep(self.worldGateHere, self.enterWorldGate)
      :addStep(self.circuitToWorldGate, self.teleportToWorldGate)
  end

  local function toCradle(target, text)
    return ConditionalStep:new(self, self.joinCompanions, text)
      :addStep(self.atCradle, target)
      :addStep(self.inElderHalls, self.exitHalls)
      :addStep(self.worldGateHere, self.enterWorldGate)
      :addStep(self.circuitToWorldGate, self.teleportToWorldGate)
  end

  local function toElderHalls(target, text)
    return ConditionalStep:new(self, self.joinCompanions, text)
      :addStep(self.inElderHalls, target)
      :addStep(self.atCradle, self.descendLedge)
      :addStep(self.worldGateHere, self.enterWorldGate)
      :addStep(self.circuitToWorldGate, self.teleportToWorldGate)
  end

  self.beginQuest = ConditionalStep
    :new(self, self.startQuest, "Talk to Moia or Hebe outside the ancient door, north of the Archaeology Guild.")
    :addStep(self.journalFromAfar, self.teleportWithJournal)
  self.enterDungeon = ConditionalStep:new(self, self.enterSenntisten, "Enter Senntisten through the ancient door.")
    :addStep(self.journalFromAfar, self.teleportWithJournal)
  self.clearPlaza = toQuestDungeon(self.killTzekHaar, "Kill the 12 TzekHaar swarming the TzekHaar Front.")
  self.meetGods = toCathedral(self.checkInWithAllies, "Enter the cathedral and check in with your allies.")

  self.reachCroesus = toQuestDungeon(self.walkToCroesus, "Head east out of the cathedral to Croesus.")
  self.clearFungus = ConditionalStep:new(self, self.clearTimberFungus, "Deplete the four mutated fungus nodes around Croesus.")
    :addStep(Logic.NOT(self.fishingFungusCleared), self.clearFungalAlgae)
    :addStep(Logic.NOT(self.hunterFungusCleared), self.clearFungalSpores)
    :addStep(Logic.NOT(self.miningFungusCleared), self.clearCalcifiedFungus)
  self.clearFungusUnaided = ConditionalStep
    :new(self, self.clearTimberFungusUnaided, "Deplete the four mutated fungus nodes around Croesus.")
    :addStep(Logic.NOT(self.fishingFungusCleared), self.clearFungalAlgaeUnaided)
    :addStep(Logic.NOT(self.hunterFungusCleared), self.clearFungalSporesUnaided)
    :addStep(Logic.NOT(self.miningFungusCleared), self.clearCalcifiedFungusUnaided)
  self.calmCroesus = PuzzleWrapperStep:new(self, self.clearFungus, self.clearFungusUnaided)
    :addRecommended(self.superRestore, self.crystalMask)
  self.fightCroesus = toQuestDungeon(self.calmCroesus, "Deplete the four mutated fungus nodes around Croesus.")
  self.reportToSaradomin = toCathedral(self.talkToSaradomin, "Return to the cathedral and talk to Saradomin.")

  self.eastBraziers = ConditionalStep:new(self, self.enterPortalForEast)
    :addStep(self.westBrazierLit, self.putOutWestBrazier)
    :addStep(self.middleBrazierLit, self.putOutMiddleBrazier)
    :addStep(Logic.NOT(self.eastBrazierLit), self.lightEastBrazier)
  self.middleBraziers = ConditionalStep:new(self, self.enterPortalForMiddle)
    :addStep(self.eastBrazierLit, self.extinguishEastBrazier)
    :addStep(self.westBrazierLit, self.putOutWestBrazier)
    :addStep(Logic.NOT(self.middleBrazierLit), self.lightMiddleBrazier)
  self.westBraziers = ConditionalStep:new(self, self.enterPortalForWest)
    :addStep(self.middleBrazierLit, self.extinguishMiddleBrazier)
    :addStep(self.eastBrazierLit, self.putOutEastBrazier)
    :addStep(Logic.NOT(self.westBrazierLit), self.lightWestBrazier)
  self.lastBraziers = ConditionalStep:new(self, self.enterPortalForLast)
    :addStep(self.eastBrazierLit, self.putOutEastBrazier)
    :addStep(Logic.NOT(self.westBrazierLit), self.lightWestBrazierToo)
    :addStep(Logic.NOT(self.middleBrazierLit), self.lightMiddleBrazierToo)
  self.setBraziers = ConditionalStep:new(self, self.lastBraziers)
    :addStep(Logic.NOT(self.eastGlacorKilled), self.eastBraziers)
    :addStep(Logic.NOT(self.middleGlacorKilled), self.middleBraziers)
    :addStep(Logic.NOT(self.westGlacorKilled), self.westBraziers)
  self.brazierPuzzle = PuzzleWrapperStep:new(self, self.setBraziers, self.moveBraziersHint)
  self.killGlacors = ConditionalStep:new(self, self.brazierPuzzle, "Kill the four generating glacors at the Glacor Front.")
    :addStep(Logic.AND(self.inEastGlacorArea, Logic.NOT(self.eastGlacorKilled)), self.killGlacor)
    :addStep(self.inEastGlacorArea, self.leaveEastGlacorArea)
    :addStep(Logic.AND(self.inMiddleGlacorArea, Logic.NOT(self.middleGlacorKilled)), self.killGlacor)
    :addStep(self.inMiddleGlacorArea, self.leaveMiddleGlacorArea)
    :addStep(Logic.AND(self.inWestGlacorArea, Logic.NOT(self.westGlacorKilled)), self.killGlacor)
    :addStep(self.inWestGlacorArea, self.leaveWestGlacorArea)
    :addStep(Logic.AND(self.inLastGlacorArea, Logic.NOT(self.lastGlacorKilled)), self.killGlacor)
    :addStep(self.inLastGlacorArea, self.leaveLastGlacorArea)
    :addStep(Logic.NOT(self.onGlacorOverlook), self.passBarrier)
  self.fightGlacors = toQuestDungeon(self.killGlacors, "Kill the four generating glacors at the Glacor Front.")
  self.reportGlacors = ConditionalStep:new(self, self.enterSenntisten, "Return to the cathedral and talk to Saradomin.")
    :addStep(self.inEastGlacorArea, self.leaveEastGlacorArea)
    :addStep(self.inMiddleGlacorArea, self.leaveMiddleGlacorArea)
    :addStep(self.inWestGlacorArea, self.leaveWestGlacorArea)
    :addStep(self.inLastGlacorArea, self.leaveLastGlacorArea)
    :addStep(self.onGlacorOverlook, self.leaveOverlook)
    :addStep(self.isNorthOfCathedral, self.enterCathedral)
    :addStep(self.inQuestDungeon, self.talkToSaradomin)
    :addStep(self.journalFromAfar, self.teleportWithJournal)

  self.manEngine = ConditionalStep:new(self, self.commandEngine):addStep(self.usingSiegeEngine, self.destroyEngines)
  self.bombardEngines = toQuestDungeon(self.manEngine, "Destroy the enemy siege engines from the abandoned siege engine.")
  self.clearEngines = toQuestDungeon(self.killEngines, "Kill the remaining siege engines below.")
  self.reportToSeren = toCathedral(self.checkInAfterFronts, "Return to the cathedral and check in with your allies.")

  self.regroup = ConditionalStep:new(self, self.talkAtEntrance, "Talk to one of your companions outside the ancient door of Senntisten.")
    :addStep(self.journalFromAfar, self.teleportWithJournal)
  self.meetVicendithas = ConditionalStep:new(self, self.enterLab, "Talk to Vicendithas or Hannibus in the Effigy Incubator laboratory.")
    :addStep(self.inLab, self.talkToVicendithas)
    :addStep(self.measure, self.enterLabWithMeasure)
    :addStep(self.measureInBank, self.fetchMeasure)
    :addStep(self.measureBankUnknown, self.enterLabBankUnknown)
  self.handOverMeasure = ConditionalStep:new(self, self.getMeasure, "Give The Measure to Vicendithas.")
    :addStep(Logic.AND(self.inLab, self.measure), self.giveMeasure)
    :addStep(self.measure, self.enterLabWithMeasure)
    :addStep(self.measureInBank, self.fetchMeasure)
  self.passTheTime = ConditionalStep:new(self, self.enterLab, "Talk to Hannibus."):addStep(self.inLab, self.talkToHannibus)
  self.checkOnVicendithas = ConditionalStep:new(self, self.enterLab, "Talk to Vicendithas.")
    :addStep(self.inLab, self.talkToVicendithasAgain)
  self.seeTheResult = ConditionalStep:new(self, self.enterLab, "Wait a moment, then talk to Vicendithas.")
    :addStep(self.inLab, self.waitForVicendithas)
  self.getNewDevice = NpcStep:new(self, "Talk to Hannibus for a new communication device.", npc.hannibus.id, npc.hannibus.loc, self.oneSlot)
  self.callMoia = ConditionalStep:new(self, self.enterLab, "Activate the communication device.")
    :addStep(self.device, self.useDevice)
    :addStep(self.inLab, self.getNewDevice)
  self.planNextMove = ConditionalStep:new(self, self.enterLab, "Talk to Vicendithas or Hannibus."):addStep(self.inLab, self.talkAfterCall)

  local atWorldGate = self.worldGateHere
  self.pickTarddiad =
    throughWorldGate(atWorldGate, self.chooseTarddiad, "Talk to one of your companions at the World Gate and suggest Tarddiad.")
  self.arriveOnTarddiad =
    throughWorldGate(self.onTarddiad, self.talkOnTarddiad, "Go through the World Gate and talk to one of your companions.")
  self.investigateCrystals = ConditionalStep:new(self, self.investigateCrystal3, "Investigate the three resonating crystals.")
    :addStep(Logic.NOT(self.crystal1Scanned), self.investigateCrystal1)
    :addStep(Logic.NOT(self.crystal2Scanned), self.investigateCrystal2)
  self.searchTarddiad = throughWorldGate(self.onTarddiad, self.investigateCrystals, "Investigate the three resonating crystals.")
  self.meetAngof =
    throughWorldGate(self.onTarddiad, self.talkToAngof, "Talk to Angof or one of your companions north of the crystals, over the bridge.")
  self.pickNaragun = throughWorldGate(atWorldGate, self.talkAtGate, "Talk to one of your companions at the World Gate.")
  self.arriveOnNaragun =
    throughWorldGate(self.onNaragun, self.talkOnNaragun, "Go through the World Gate and talk to one of your companions.")
  self.followPath = ConditionalStep:new(self, self.talkUpPath, "Follow the path and talk to your companions.")
    :addStep(self.firstNaragunTalkDone, self.talkFurtherUpPath)
  self.searchNaragun = throughWorldGate(self.onNaragun, self.followPath, "Follow the path and talk to your companions.")
  self.finishNaragun =
    throughWorldGate(self.onNaragun, self.talkAtPathEnd, "Talk to one of your companions at the north-west end of the path.")
  self.approachNaragunGate = ConditionalStep:new(self, self.walkToNaragunGate, "Walk up to Naragun's World Gate.")
    :addStep(self.atNaragunGate, self.watchNaragunCutscene)
  self.returnFromNaragun = throughWorldGate(self.onNaragun, self.approachNaragunGate, "Walk up to Naragun's World Gate.")
  self.pickKethsi = throughWorldGate(atWorldGate, self.talkAtGate, "Talk to one of your companions at the World Gate.")
  self.visitKethsi = throughWorldGate(self.inCutscene, self.watchKethsiCutscene, "Go through the World Gate to Kethsi.")
  self.pickFreneskae = throughWorldGate(atWorldGate, self.talkAtGate, "Talk to one of your companions at the World Gate.")
  self.goToFreneskae = throughWorldGate(atWorldGate, self.enterWorldGate, "Go through the World Gate to Freneskae.")
  self.arriveOnFreneskae =
    throughWorldGate(self.onFreneskae, self.talkOnFreneskae, "Go through the World Gate and talk to one of your companions.")
  self.descendToHalls = toCradle(self.descendLedge, "Descend the ledge to the Elder Halls.")
  self.meetSeren = toElderHalls(self.talkInHalls, "Talk to Seren or one of your companions in the Elder Halls.")
  self.investigateRumbling = toElderHalls(self.exitHalls, "Leave the Elder Halls by the rock face to the west.")

  self.inspectPortal = toCradle(self.approachPortal, "Approach the dark portal.")
  self.returnToHalls = toCradle(self.descendLedge, "Descend the ledge to the Elder Halls.")
  self.tellSeren = toElderHalls(self.talkInHallsAgain, "Talk to Seren or one of your companions in the Elder Halls.")
  self.returnToPortal = toElderHalls(self.exitHalls, "Leave the Elder Halls by the rock face to the west.")
  self.confrontJas = toCradle(self.talkAtCradle, "Talk to Kerapac or one of your companions by the dark portal.")

  local erebus = Erebus.setup(self, self.atCradle, self.enterErebus)
  self.erebusVisits = erebus.visits
  self.exploreErebus = PuzzleWrapperStep:new(
    self,
    erebus.step,
    ConditionalStep:new(self, self.exploreErebusHint):addStep(Logic.NOT(erebus.inErebus), self.enterErebus)
  )
  self.attune = ConditionalStep:new(self, self.joinCompanions, "Attune to Erebus and activate the Idol of the Leviathan.")
    :addStep(Logic.OR(erebus.inErebus, self.atCradle), self.exploreErebus)
    :addStep(self.inElderHalls, self.exitHalls)
    :addStep(self.worldGateHere, self.enterWorldGate)
    :addStep(self.circuitToWorldGate, self.teleportToWorldGate)
  self.hearKerapac = toCradle(self.talkToKerapac, "Talk to Kerapac by the dark portal.")

  self.collectShards = ConditionalStep:new(self, self.talkToMoiaAtCradle):addStep(self.shardsOnGround, self.takeShards)
  self.regroupAtCradle = toCradle(self.talkAfterErebus, "Talk to one of your companions by the broken Needle.")
  self.gatherShards = toCradle(self.collectShards, "Take the needle shards and talk to Moia.")
  self.shardsThenLedge = ConditionalStep:new(self, self.descendLedge):addStep(self.shardsOnGround, self.takeShards)
  self.bringNews = toCradle(self.shardsThenLedge, "Take the needle shards and descend the ledge to the Elder Halls.")
  self.decideWithSeren = toElderHalls(self.talkInHallsWithSeren, "Talk to Seren or one of your companions in the Elder Halls.")
  self.leaveForIaia = toElderHalls(self.enterIaiaPortal, "Teleport through Seren's portal.")
  self.arriveOnIaia = throughWorldGate(self.onIaia, self.talkOnIaia, "Talk to Seren or one of your companions on Iaia.")
  self.meetElder = throughWorldGate(self.onIaia, self.talkToElder, "Talk to Elder Chahoua to the south.")
  self.helpKeepers = ConditionalStep:new(self, self.returnToPlantkeeper, "Help the four keepers evacuate.")
    :addStep(Logic.NOT(self.pastkeeperHelped), self.talkToPastkeeper)
    :addStep(Logic.NOT(self.plantkeeperAsked), self.talkToPlantkeeper)
    :addStep(Logic.NOT(self.floweringSeedsTaken), self.takeFloweringSeeds)
    :addStep(Logic.NOT(self.pondkeeperAsked), self.talkToPondkeeper)
    :addStep(Logic.AND(Logic.NOT(self.pondkeeperHelped), Logic.NOT(self.fishCaught)), self.catchFish)
    :addStep(Logic.NOT(self.pondkeeperHelped), self.returnToPondkeeper)
    :addStep(Logic.NOT(self.craftmasterAsked), self.talkToCraftmaster)
    :addStep(Logic.AND(Logic.NOT(self.craftmasterHelped), Logic.NOT(self.allTools)), self.takeTools)
    :addStep(Logic.NOT(self.craftmasterHelped), self.returnToCraftmaster)
    :addStep(Logic.NOT(self.longleafSeedsTaken), self.takeLongleafSeeds)
    :addStep(Logic.NOT(self.marshFireSeedsTaken), self.takeMarshFireSeeds)
    :addStep(Logic.NOT(self.roundleafSeedsTaken), self.takeRoundleafSeeds)
  self.evacuate = PuzzleWrapperStep:new(self, self.helpKeepers, "Help the Pastkeeper, Plantkeeper, Pondkeeper and Craftmaster evacuate.")
  self.evacuateIaia = throughWorldGate(self.onIaia, self.evacuate, "Help the four keepers evacuate.")

  self.reportEvacuation = throughWorldGate(self.onIaia, self.talkByElder, "Talk to one of your companions next to Elder Chahoua.")
  self.confrontSeren = throughWorldGate(self.onIaia, self.talkToSerenOnIaia, "Talk to Seren.")
  self.prepareForFight = throughWorldGate(self.onIaia, self.talkToVicendithasOnIaia, "Talk to Vicendithas next to Elder Chahoua.")
  self.fightLords = ConditionalStep
    :new(self, self.placeSouthWestShard, "Place two needle shards, then defeat the Dark Lord and the Light Lord.")
    :addStep(Logic.AND(self.darkLordAlive, self.lightLordAlive, self.lightCore), self.attackDarkLord)
    :addStep(Logic.AND(self.darkLordAlive, self.lightLordAlive), self.killShadows)
    :addStep(Logic.OR(self.darkLordAlive, self.lightLordAlive), self.sendEnergy)
    :addStep(self.twoShardsPlaced, self.startFight)
    :addStep(Logic.NOT(self.southEastShardPlaced), self.placeSouthEastShard)
  self.fightMuspahs = ConditionalStep:new(self, self.placeSouthWestShard, "Place a needle shard, then defeat the muspahs and the Mah wisp.")
    :addStep(self.muspahsAlive, self.killMuspahs)
    :addStep(self.mahWispHere, self.damageWisp)
    :addStep(self.threeShardsPlaced, self.startMuspahs)
    :addStep(Logic.NOT(self.northShardPlaced), self.placeNorthShard)
    :addStep(Logic.NOT(self.southEastShardPlaced), self.placeSouthEastShard)
  self.surviveSeren = ConditionalStep:new(self, self.placeNorthWestShard, "Place the last needle shard and survive for 2 minutes.")
    :addStep(Logic.AND(self.survivalStarted, Logic.NOT(self.remnantsHere)), self.startSurvival)
    :addStep(self.survivalStarted, self.survive)
    :addStep(Logic.AND(self.southEastShardPlaced, Logic.NOT(self.northShardPlaced)), self.placeNorthShard)
    :addStep(Logic.AND(self.northShardPlaced, Logic.NOT(self.southEastShardPlaced)), self.placeSouthEastShard)
    :addStep(Logic.AND(self.northShardPlaced, Logic.NOT(self.southWestShardPlaced)), self.placeSouthWestShard)
  self.fight = ConditionalStep:new(self, self.fightLords)
    :addStep(self.survivalStarted, self.surviveSeren)
    :addStep(Logic.AND(self.muspahsDefeated, Logic.NOT(self.needleShard)), self.getMoreShards)
    :addStep(self.muspahsDefeated, self.surviveSeren)
    :addStep(
      Logic.AND(self.lordsDefeated, Logic.NOR(self.threeShardsPlaced, self.muspahsAlive, self.mahWispHere, self.needleShard)),
      self.getMoreShards
    )
    :addStep(self.lordsDefeated, self.fightMuspahs)
    :addStep(Logic.NOR(self.twoShardsPlaced, self.needleShard), self.getMoreShards)
  self.fightSeren = throughWorldGate(self.onIaia, self.fight, "Survive Seren's three attacks.")
  self.fleeIaia = throughWorldGate(self.onIaia, self.walkToIaiaGate, "Walk south to the World Gate.")
  self.closeGate = throughWorldGate(self.onIaia, self.activateIaiaGate, "Activate the World Gate.")
  self.faceSeren = throughWorldGate(self.inVoid, self.talkToSerenInVoid, "Talk to Seren.")

  self.returnToGods = ConditionalStep:new(self, self.enterSenntisten, "Return to the Senntisten cathedral and talk to one of your allies.")
    :addStep(self.isNorthOfCathedral, self.enterCathedral)
    :addStep(self.inQuestDungeon, self.talkToGods)
    :addStep(Logic.AND(self.nearWorldGate, self.journal), self.teleportAwayFromGate)
    :addStep(self.nearWorldGate, self.travelAwayFromGate)
    :addStep(self.journalFromAfar, self.teleportWithJournal)
  self.stayWithAzzanadra = toCathedral(self.talkToAzzanadra, "Talk to Azzanadra again.")
  self.finishQuest = ConditionalStep
    :new(self, self.talkToAzzanadraOutside, "Leave Senntisten and talk to Azzanadra outside the ancient door.")
    :addStep(self.journalFromAfar, self.teleportWithJournal)
  self.wrapUp = ConditionalStep:new(self, self.stayWithAzzanadra):addStep(self.azzanadraWaitingOutside, self.finishQuest)
end

function EgwFinale:loadSteps()
  return {
    [0] = self.beginQuest,
    [1] = self.beginQuest,
    [10] = self.enterDungeon,
    [30] = self.clearPlaza,
    [40] = self.meetGods,
    [42] = self.meetGods,
    [47] = self.meetGods,
    [60] = self.reachCroesus,
    [65] = self.fightCroesus,
    [70] = self.reportToSaradomin,
    [75] = self.reportToSaradomin,
    [80] = self.fightGlacors,
    [90] = self.reportGlacors,
    [100] = self.bombardEngines,
    [102] = self.bombardEngines,
    [105] = self.clearEngines,
    [110] = self.reportToSeren,
    [115] = self.reportToSeren,
    [120] = self.regroup,
    [125] = self.regroup,
    [129] = self.regroup,
    [130] = self.meetVicendithas,
    [131] = self.handOverMeasure,
    [132] = self.passTheTime,
    [133] = self.checkOnVicendithas,
    [134] = self.passTheTime,
    [135] = self.checkOnVicendithas,
    [136] = self.seeTheResult,
    [137] = self.callMoia,
    [138] = self.planNextMove,
    [140] = self.pickTarddiad,
    [150] = self.arriveOnTarddiad,
    [155] = self.searchTarddiad,
    [160] = self.meetAngof,
    [165] = self.meetAngof,
    [170] = self.pickNaragun,
    [180] = self.pickNaragun,
    [190] = self.arriveOnNaragun,
    [195] = self.searchNaragun,
    [200] = self.finishNaragun,
    [205] = self.returnFromNaragun,
    [210] = self.pickKethsi,
    [220] = self.pickKethsi,
    [230] = self.visitKethsi,
    [260] = self.pickFreneskae,
    [270] = self.goToFreneskae,
    [280] = self.arriveOnFreneskae,
    [290] = self.descendToHalls,
    [295] = self.descendToHalls,
    [300] = self.meetSeren,
    [310] = self.investigateRumbling,
    [315] = self.inspectPortal,
    [320] = self.returnToHalls,
    [325] = self.tellSeren,
    [330] = self.returnToPortal,
    [335] = self.confrontJas,
    [340] = self.confrontJas,
    [345] = self.attune,
    [350] = self.attune,
    [355] = self.hearKerapac,
    [360] = self.regroupAtCradle,
    [362] = self.regroupAtCradle,
    [365] = self.gatherShards,
    [370] = self.bringNews,
    [375] = self.decideWithSeren,
    [380] = self.leaveForIaia,
    [390] = self.arriveOnIaia,
    [400] = self.meetElder,
    [410] = self.evacuateIaia,
    [420] = self.reportEvacuation,
    [421] = self.confrontSeren,
    [422] = self.prepareForFight,
    [440] = self.fightSeren,
    [450] = self.fleeIaia,
    [451] = self.fleeIaia,
    [460] = self.closeGate,
    [470] = self.faceSeren,
    [480] = self.faceSeren,
    [490] = self.returnToGods,
    [500] = self.wrapUp,
    [510] = self.finishQuest,
  }
end

function EgwFinale:getCombatRequirements()
  return {
    Combat:new("TzekHaar-Hur", npc.tzekHaarHur.id, 91),
    Combat:new("TzekHaar-Mej", npc.tzekHaarMej.id, 98),
    Combat:new("TzekHaar-Xil", npc.tzekHaarXil.id, 95),
    Combat:new("Generating glacor", npc.generatingGlacor.id, 112),
    Combat:new("Siege engine", npc.siegeEngine.id, 150),
    Combat:new("Shadow", npc.shadow.id, 120),
    Combat:new("Dark Lord", npc.darkLord.id, 175),
    Combat:new("Light Lord", npc.lightLord.id, 175),
    Combat:new("Muspahs", npc.muspahs.id, 250),
    Combat:new("Aspect of Seren", npc.aspects.id, 175),
  }
end

function EgwFinale:getRequiredItems() return self.itemReqs end

function EgwFinale:getRecommendedItems() return self.itemRecs end

function EgwFinale:getSections()
  return {
    Section:new(
      "Defending Senntisten",
      { self.beginQuest, self.enterDungeon, self.clearPlaza, self.meetGods },
      nil,
      { self.journal, self.combatGear, self.food }
    ),
    Section:new(
      "Croesus Front",
      { self.reachCroesus, self.fightCroesus, self.reportToSaradomin },
      nil,
      { self.superRestore, self.crystalMask }
    ),
    Section:new("Glacor Front", { self.fightGlacors, self.reportGlacors }, nil, { self.combatGear, self.food }),
    Section:new("Nodon Front", { self.bombardEngines, self.clearEngines, self.reportToSeren }, nil, { self.combatGear, self.food }),
    Section:new("Searching for Seren", {
      self.regroup,
      self.meetVicendithas,
      self.handOverMeasure,
      self.passTheTime,
      self.checkOnVicendithas,
      self.seeTheResult,
      self.callMoia,
      self.planNextMove,
    }, { self.measureToBring, self.oneSlot }, { self.journal }),
    Section:new("Hopping worlds", {
      self.pickTarddiad,
      self.arriveOnTarddiad,
      self.searchTarddiad,
      self.meetAngof,
      self.pickNaragun,
      self.arriveOnNaragun,
      self.searchNaragun,
      self.finishNaragun,
      self.returnFromNaragun,
      self.pickKethsi,
      self.visitKethsi,
      self.pickFreneskae,
      self.goToFreneskae,
      self.arriveOnFreneskae,
      self.descendToHalls,
      self.meetSeren,
      self.investigateRumbling,
    }, nil, { self.sixthAgeCircuit, self.mask }),
    Section:new(
      "Final stop",
      { self.inspectPortal, self.returnToHalls, self.tellSeren, self.returnToPortal, self.confrontJas },
      { self.erebusSlots },
      { self.mask }
    ),
    Section:new("Erebus", {
      self.erebusVisits[1],
      self.erebusVisits[2],
      self.erebusVisits[3],
      self.erebusVisits[4],
      self.attune,
      self.hearKerapac,
    }, { self.erebusSlots }, { self.mask }),
    Section:new("Iaia", {
      self.regroupAtCradle,
      self.gatherShards,
      self.bringNews,
      self.decideWithSeren,
      self.leaveForIaia,
      self.arriveOnIaia,
      self.meetElder,
      self.evacuateIaia,
    }, { self.threeSlots }),
    Section:new("Finale", {
      self.reportEvacuation,
      self.confrontSeren,
      self.prepareForFight,
      self.fightLords,
      self.fightMuspahs,
      self.surviveSeren,
      self.fleeIaia,
      self.closeGate,
    }, { self.fourNeedleShards, self.oneSlot }, { self.combatGear, self.food }),
    Section:new(
      "Finishing up",
      { self.faceSeren, self.returnToGods, self.stayWithAzzanadra, self.finishQuest },
      { self.rewardSlots },
      { self.journal }
    ),
  }
end

function EgwFinale:getRewards()
  return {
    Reward:questPoints(4),
    Reward:new("4 XP lamps (175,000 XP each, level 75 or above)"),
    Reward:new("Access to the Dream of Iaia"),
    Reward:new("The enriched pontifex shadow ring upgrade"),
    Reward:new("A warped gem from Vicendithas, to add a ring of vigour's effects passively"),
    Reward:new("Access to 'Accidental' Fletching and Firemaking"),
    Reward:new("Access to Anachronia Dinosaur Farm teleports"),
  }
end

return EgwFinale
