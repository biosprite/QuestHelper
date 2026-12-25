local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local Nearby = require("src/game/nearby")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local ASTER = { id.NPC.PLAYER_FORT_TOWNHALL_NPC_MULTI, id.NPC.PLAYER_FORT_TOWNHALL_NPC_ALL_OPS }
local ASTER_TILE = wp(3302, 3571, 0)
local ROWBOAT = id.Loc.HUMAN_ROWBOAT_ZEMO_QUEST_2X4
local ROWBOAT_TILE = wp(3361, 3555, 0)

-- Ungael is an instance from the moment the boat lands; these are source tiles
local CAVE_ENTRANCE = id.Loc.QUEST_VORKATH_UNGAEL_CAVE_ENTRANCE
local CAVE_ENTRANCE_TILE = wp(2306, 4012, 0)
local VORKATH = { id.NPC.QUEST_VORKATH_VORKATH, id.NPC.QUEST_VORKATH_VORKATH_ALIVE }
local VORKATH_TILE = wp(5765, 6445, 2)
local CAVE_STAIRS = id.Loc.QUEST_VORKATH_UNGAEL_CAVE_EXIT_STAIRS
local CAVE_STAIRS_TILE = wp(5777, 6395, 2)
local RUINS_ENTRANCE = id.Loc.DRAGONKIN_UNGALE_FORT_DOOR_ENTRANCE
local RUINS_ENTRANCE_TILE = wp(2351, 4025, 0)
local LIBRARY_DOORWAY = id.Loc.DRAGONKIN_UNGALE_PUZZLE_DOOR
local LIBRARY_DOORWAY_TILE = wp(2350, 4059, 1)

local TRANSLATOR = id.NPC.QUEST_VORKATH_TRANSLATOR_SCOUT
local TRANSLATOR_TILE = wp(2330, 4039, 1)
local ARCHIVIST = id.NPC.QUEST_VORKATH_ARCHIVIST
local ARCHIVIST_TILE = wp(2328, 4036, 1)
-- each becomes an Archivist topic once picked up or inspected
local BOOKCASE = id.Loc.QUEST_VORKATH_ARCHIVIST_PUZZLE_BOOKSHELF
local BOOKCASE_TILE = wp(2331, 4044, 1)
local FOCUS_SHELVES = id.Loc.QUEST_VORKATH_ARCHIVIST_PUZZLE_FOCUS_SHELVES
local FOCUS_SHELVES_TILE = wp(2332, 4037, 1)
local POTION_TILE = wp(2332, 4030, 1)
local MURAL = { id.Loc.QUEST_VORKATH_ARCHIVIST_PUZZLE_MURAL, id.Loc.QUEST_VORKATH_ARCHIVIST_PUZZLE_MURAL_INACTIVE }
local MURAL_TILE = wp(2317, 4037, 1)

-- the prison is an instance; Zemouregal's tile is a source tile
local PRISON_HATCH = id.Loc.PLAYER_FORT_PRISON_ENTRANCE_MULTI
local PRISON_HATCH_TILE = wp(3325, 3537, 0)
local ZEMOUREGAL = id.NPC.QUEST_VORKATH_ZEMOUREGAL
local ZEMOUREGAL_TILE = wp(1949, 1708, 0)
local DEATH = id.NPC.NECRO_HUB_DEATH
local DEATH_TILE = wp(1102, 1775, 1)

local TREE_OF_BALANCE = id.Loc.SEASON_GUTHIXIAN_TREE_MULTI
local TREE_OF_BALANCE_TILE = wp(3315, 3330, 0)
-- each debris STATE var is 2 while soil covers it and 1 once uncovered
local STANDING_STONE_DEBRIS = id.Loc.ARCH_EXCAVATION_QUEST_VORKATH_STANDING_STONE_DEBRIS
local STANDING_STONE_DEBRIS_TILE = wp(2280, 3541, 0)
local RUNIC_DEBRIS = id.Loc.ARCH_EXCAVATION_QUEST_VORKATH_RUNIC_DEBRIS
local RUNIC_DEBRIS_TILE = wp(2289, 3537, 0)
local SOIL_COVERED = 2
local WORKBENCH = id.Loc.ARCH_RESTORATION_WORKBENCH
local WORKBENCH_TILE = wp(3355, 3393, 0)
local GLYPH_ANSWERS = {
  { asks = "first glyph", answer = "Change" },
  { asks = "second glyph", answer = "Elemental" },
  { asks = "third glyph", answer = "Commune" },
  { asks = "fourth glyph", answer = "Change" },
}

local UM_PEDESTAL = id.Loc.NECRO_RITUAL_SITE_CITY_PEDESTAL
local UM_PEDESTAL_TILE = wp(1038, 1776, 1)
local UM_PLATFORM = id.Loc.NECRO_RITUAL_PLATFORM
local UM_PLATFORM_TILE = wp(1038, 1770, 1)
-- the Ungael site (source tiles): 5 glyph and 6 light source spots (NPCs), the pedestal and the
-- platform (locs)
local RUINED_SPOTS = {
  id.NPC.QUEST_VORKATH_NECRO_RITUAL_SPOT_GLYPH_UNBUILT,
  id.NPC.QUEST_VORKATH_NECRO_RITUAL_SPOT_GLYPH_UNBUILT_ACTIVE,
  id.NPC.QUEST_VORKATH_NECRO_RITUAL_SPOT_LIGHT_SOURCE_UNBUILT,
  id.NPC.QUEST_VORKATH_NECRO_RITUAL_SPOT_LIGHT_SOURCE_UNBUILT_ACTIVE,
}
local RUINED_PEDESTAL_AND_PLATFORM = {
  id.Loc.QUEST_VORKATH_NECRO_RITUAL_SPOT_PEDESTAL_UNBUILT,
  id.Loc.QUEST_VORKATH_NECRO_RITUAL_SPOT_PLATFORM_UNBUILT,
}
-- the children the ruined multis show; a repaired part is something else
local RUINED_PART_NPCS = {
  id.NPC.QUEST_VORKATH_NECRO_RITUAL_SPOT_GLYPH_UNBUILT_ACTIVE,
  id.NPC.QUEST_VORKATH_NECRO_RITUAL_SPOT_LIGHT_SOURCE_UNBUILT_ACTIVE,
}
local RUINED_PART_LOCS = {
  id.Loc.QUEST_VORKATH_NECRO_RITUAL_SPOT_PEDESTAL_UNBUILT_ACTIVE,
  id.Loc.QUEST_VORKATH_NECRO_RITUAL_SPOT_PLATFORM_UNBUILT_ACTIVE,
}
local SITE_PARTS = 13
local UNGAEL_PEDESTAL = id.Loc.NECRO_RITUAL_SITE_UNGAEL_PEDESTAL
local UNGAEL_PEDESTAL_TILE = wp(5787, 6448, 2)
local UNGAEL_PLATFORM = id.Loc.NECRO_RITUAL_PLATFORM_UNGAEL
local UNGAEL_PLATFORM_TILE = wp(5794, 6448, 2)
local VENGEANCE = id.NPC.QUEST_VORKATH_VENGEANCE_COMBAT
local SHADOW_RIFT = id.NPC.NECRO_RITUAL_RANDOM_EVENT_QUEST_VORKATH
local VORKATH_DEAD = { id.NPC.QUEST_VORKATH_VORKATH, id.NPC.QUEST_VORKATH_VORKATH_DEAD }
-- DBRows
local SOULFARER_UM_RECIPE = 13391
local SOULFARER_UNGAEL_RECIPE = 13392
local GLYPH_SPOT = id.NPC.NECRO_RITUAL_GLYPH_EMPTY
local LIGHT_SOURCE_SPOT = id.NPC.NECRO_RITUAL_LIGHT_SOURCE_EMPTY
-- the production window's light source dummies, and the item each uses up
local LIGHT_SOURCE_ITEMS = {
  [id.Obj.NECRO_RITUAL_LIGHT_SOURCE_BASIC_CANDLE_DUMMY] = id.Obj.BASIC_RITUAL_CANDLE,
  [id.Obj.NECRO_RITUAL_LIGHT_SOURCE_REGULAR_CANDLE_DUMMY] = id.Obj.REGULAR_RITUAL_CANDLE,
  [id.Obj.NECRO_RITUAL_LIGHT_SOURCE_GREATER_CANDLE_DUMMY] = id.Obj.GREATER_RITUAL_CANDLE,
  [id.Obj.NECRO_RITUAL_LIGHT_SOURCE_GREATER_FLAMING_SKULL_DUMMY] = id.Obj.GREATER_FLAMING_SKULL,
}
-- drawn or placed so far; all go back to 0 when the ritual ends
local SOULFARER_ELEMENTAL_COUNT = "NECRO_RITUAL_ACTIVE_REQUIRED_GLYPH_1_COUNT"
local SOULFARER_CHANGE_COUNT = "NECRO_RITUAL_ACTIVE_REQUIRED_GLYPH_2_COUNT"
local SOULFARER_COMMUNE_COUNT = "NECRO_RITUAL_ACTIVE_REQUIRED_GLYPH_3_COUNT"
local LIGHT_SOURCE_COUNT = "NECRO_RITUAL_ACTIVE_REQUIRED_LIGHT_SOURCE_COUNT"

local GHOST_VORKATH = { id.NPC.QUEST_VORKATH_GHOST_VORKATH_MULTI, id.NPC.QUEST_VORKATH_GHOST_VORKATH }
local GHOST_VORKATH_TILE = wp(1134, 1715, 1)

local SCOUTS_VAR = "QUEST_VORKATH_ACT_1_UNGAEL_SCOUTS"
local TRANSLATOR_KILLED_BIT = 256

---Ungael ritual site parts repaired. No var keeps count, so this counts the ruined parts in view;
---it only means something at the site.
---@class SiteRepairs: Requirement
---@field needed integer
---@field private _lastCount integer?
local SiteRepairs = setmetatable({}, { __index = Requirement })
SiteRepairs.__index = SiteRepairs

---@return SiteRepairs
function SiteRepairs:new()
  local r = Requirement.new(self, "Ritual site parts repaired")
  r.needed = SITE_PARTS
  return r
end

---@return integer
function SiteRepairs:count()
  local ruined = #Nearby.npcs(RUINED_PART_NPCS, { exact = true }) + #Nearby.locs(RUINED_PART_LOCS)
  return math.max(0, SITE_PARTS - ruined)
end

function SiteRepairs:_check() return self:count() >= self.needed end

---@return boolean
function SiteRepairs:isDirty()
  local dirty = Requirement.isDirty(self)
  local count = self:count()
  if count ~= self._lastCount then
    self._lastCount = count
    dirty = true
  end
  return dirty
end

---@class RequiemForADragon: QuestHelper
local RequiemForADragon = QuestHelper:new("Requiem for a Dragon", "QUEST_VORKATH")

function RequiemForADragon:setupZones()
  self.ungaelSurface = Zone:new(wp(2290, 3960, 0), wp(2370, 4030, 0))
  self.vorkathCave = Zone:new(wp(5755, 6390, 2), wp(5820, 6460, 2))
  self.fortress = Zone:new(wp(2310, 4020, 1), wp(2370, 4080, 1))
  self.libraryWing = {
    Zone:new(wp(2346, 4054, 1), wp(2354, 4059, 1)),
    Zone:new(wp(2327, 4044, 1), wp(2345, 4059, 1)),
    Zone:new(wp(2312, 4026, 1), wp(2334, 4053, 1)),
  }
  self.memorial = Zone:new(wp(2260, 3515, 0), wp(2315, 3570, 0))
  self.prison = Zone:new(wp(1944, 1695, 0), wp(1970, 1714, 0))
  self.cityOfUm = {
    Zone:new(wp(1024, 1664, 1), wp(1215, 1919, 1)),
    Zone:new(wp(1024, 1664, 2), wp(1215, 1919, 2)),
    Zone:new(wp(1024, 1664, 3), wp(1215, 1919, 3)),
  }
end

function RequiemForADragon:setupRequirements()
  self.whiteMarble = ItemRequirement:new("White marble", id.Obj.ARCH_MATERIAL_WHITE_MARBLE, 30)
    :setNote("Material storage counts in game, but isn't checked here.")
  self.whiteOak = ItemRequirement:new("White oak", id.Obj.ARCH_MATERIAL_WHITE_OAK, 30)
    :setNote("Material storage counts in game, but isn't checked here.")
  self.ensouledBars = ItemRequirement:new("Greater ensouled bar", id.Obj.GREATER_ENSOULED_BAR, 5)
    :setNote("Not noted. Made with 80 Necromancy, or bought from Thalmund's Wares.")
  self.basicInk = ItemRequirement:new("Basic ghostly ink", id.Obj.BASIC_GHOSTLY_INK, 4)
  self.regularInk = ItemRequirement:new("Regular ghostly ink", id.Obj.REGULAR_GHOSTLY_INK, 10)
  self.greaterInk = ItemRequirement:new("Greater ghostly ink", id.Obj.GREATER_GHOSTLY_INK, 16)
  self.lightSources = ItemRequirement:category("Basic ritual candles or better", id.Category.NECRO_RITUAL_LIGHT_SOURCE, 12)
  self.combatGear = ItemRequirement:new("Combat equipment", nil)
  self.food = Requirement:new("Food"):setGearPreference("food")
  self.superRestores = ItemRequirement:new("Super restore potions", {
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
    id.Obj.BRUTAL_2DOSE2RESTORE,
    id.Obj.BRUTAL_1DOSE2RESTORE,
  })
  self.mattock = ItemRequirement:category("Mattock", id.Category.WEAPON_MATTOCK)
  -- the tool belt var holds the mattock's tier, 0 for none
  self.mattock.toolBeltRequirement = VarRequirement:new("TOOLBELT_MATTOCK", 1, ">=")
  self.archJournal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL):setNote("Teleports to the Archaeology Campus.")
  self.memoryStrands =
    ItemRequirement:new("Memory strands", id.Obj.HOG_MOTE):includeCurrencyPouch():setNote("Teleports to the Memorial to Guthix.")
  self.sixthAgeCircuit = ItemRequirement:new("Sixth-Age circuit", id.Obj.TSD_RING):setNote("Teleports to the Memorial to Guthix.")
  -- the one-use scroll still carries its old Treasure Trails name
  self.fortTeleport = ItemRequirement:new("Fort Forinthry Teleport", id.Obj.TRAIL_SCROLL_LUMBERYARDTELEPORT)
    :setNote("Teleports to the middle of Fort Forinthry.")

  self.generalReqs = {
    VarRequirement:new("PLAYER_FORT_BUILDING_GROVE", 1, ">=", nil, "Grove cabin (tier 1)"),
    VarRequirement:new("PLAYER_FORT_BUILDING_BOTANISTS_WORKBENCH", 1, ">=", nil, "Botanist's Workbench (tier 1)"),
  }

  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.fiveFreeSlots = FreeInventorySlotRequirement:new(5)
  self.inCutscene = VarRequirement:new("CUTSCENE_STATUS", 1)
  self.shard = ItemRequirement:new("Crystal shard", id.Obj.QUEST_VORKATH_ARCHIVIST_PUZZLE_SHARD):setHighlightInInventory(true)
  self.translatorKilled = VarRequirement:new(SCOUTS_VAR, TRANSLATOR_KILLED_BIT, "&")
  self.journal = ItemRequirement:new("Zorgoth's journal", id.Obj.QUEST_VORKATH_ZORGOTH_JOURNAL)
  self.brokenFocus = ItemRequirement:new("Broken focus", id.Obj.QUEST_VORKATH_ARCHIVIST_PUZZLE_FOCUS)
  self.congealedPotion = ItemRequirement:new("Congealed potion", id.Obj.QUEST_VORKATH_ARCHIVIST_PUZZLE_POTION)
  -- inspecting the mural leaves no var or item, only this message box
  self.muralInspected =
    self:remember("MuralInspected", DialogRequirement:message("The mural depicts a huge dragon spewing fire", true, true))
  -- no var records the topics asked, so each is remembered by the first line of the answer
  local function asked(name, answer) return self:remember("Asked" .. name, DialogRequirement:new(answer, true, true)) end
  self.askedShard = asked("Shard", "Kranon failed")
  self.askedFocus = asked("Focus", "We gathered intelligence")
  self.askedMural = asked("Mural", "supposed to be our greatest achievement")
  self.askedPotion = asked("Potion", "Coercion of the beast proved ineffective")
  self.twoFreeSlots = FreeInventorySlotRequirement:new(2)
  -- on the steps only: section lists show as "Items needed"
  self.archaeology86 = SkillRequirement:new(SkillType.ARCHAEOLOGY, 86, false, "86 Archaeology")
  self.beaconBase = ItemRequirement:new("Damaged soul beacon (base)", id.Obj.QUEST_VORKATH_RITUAL_FOCUS_BASE_DAMAGED)
  self.elementalInk = {
    ItemRequirement:new("Basic ghostly ink", id.Obj.BASIC_GHOSTLY_INK, 2),
    ItemRequirement:new("Regular ghostly ink", id.Obj.REGULAR_GHOSTLY_INK, 3),
  }
  self.changeInk = {
    ItemRequirement:new("Regular ghostly ink", id.Obj.REGULAR_GHOSTLY_INK, 2),
    ItemRequirement:new("Greater ghostly ink", id.Obj.GREATER_GHOSTLY_INK, 4),
  }
  self.lastChangeInk = {
    ItemRequirement:new("Regular ghostly ink", id.Obj.REGULAR_GHOSTLY_INK, 1),
    ItemRequirement:new("Greater ghostly ink", id.Obj.GREATER_GHOSTLY_INK, 2),
  }
  self.communeInk = { ItemRequirement:new("Greater ghostly ink", id.Obj.GREATER_GHOSTLY_INK, 4) }
  self.ritualLightSources = ItemRequirement:category("Basic ritual candles or better", id.Category.NECRO_RITUAL_LIGHT_SOURCE, 6)
  self.lightSourcesCarried = {}
  for dummy, item in pairs(LIGHT_SOURCE_ITEMS) do
    self.lightSourcesCarried[dummy] = ItemRequirement:new("Light source", item)
  end
  self.elementalDrawn = VarCountRequirement:new("Elemental II glyphs drawn", SOULFARER_ELEMENTAL_COUNT, 1)
  self.changeDrawn = VarCountRequirement:new("Change II glyphs drawn", SOULFARER_CHANGE_COUNT, 2)
  self.firstChangeDrawn = VarCountRequirement:new("Change II glyph drawn", SOULFARER_CHANGE_COUNT, 1)
  self.communeDrawn = VarCountRequirement:new("Commune II glyphs drawn", SOULFARER_COMMUNE_COUNT, 1)
  self.lightSourcesPlaced = VarCountRequirement:new("Light sources placed", LIGHT_SOURCE_COUNT, 6)
  self.necromancy75 = SkillRequirement:new(SkillType.NECROMANCY, 75, false, "75 Necromancy")
  self.umRitualSetUp = Logic.OR(
    VarRequirement:new("NECRO_RITUAL_ACTIVE_RECIPE", SOULFARER_UM_RECIPE),
    LocRequirement:new("The soul beacon is on the pedestal", id.Loc.QUEST_VORKATH_PEDESTAL_SOULFARER_UM):addCoords({ UM_PEDESTAL_TILE })
  )
  self.ungaelRitualSetUp = Logic.OR(
    VarRequirement:new("NECRO_RITUAL_ACTIVE_RECIPE", SOULFARER_UNGAEL_RECIPE),
    LocRequirement:new("The soul beacon is on the pedestal", id.Loc.QUEST_VORKATH_PEDESTAL_SOULFARER_UNGAEL)
      :addCoords({ UNGAEL_PEDESTAL_TILE })
  )
  self.threeFreeSlots = FreeInventorySlotRequirement:new(3)
  self.spotsRuined = NpcRequirement:new("Ruined glyph or light source spots", RUINED_SPOTS)
  self.vengeanceFighting = NpcRequirement:new("Vengeance attacks", VENGEANCE)
  self.riftOpen = NpcRequirement:new("A Shadow Rift is open", SHADOW_RIFT)
  self.damagedBeacon = ItemRequirement:new("Damaged soul beacon", id.Obj.QUEST_VORKATH_RITUAL_FOCUS_DAMAGED)
  self.soulBeacon = ItemRequirement:new("Soul beacon", id.Obj.QUEST_VORKATH_RITUAL_FOCUS)
  self.beaconCore = ItemRequirement:new("Damaged soul beacon (core)", id.Obj.QUEST_VORKATH_RITUAL_FOCUS_CORE_DAMAGED)
  self.standingStoneCovered = VarRequirement:new("ARCH_EXCAVATION_QUEST_VORKATH_STANDING_STONE_DEBRIS_STATE", SOIL_COVERED)
  self.runicDebrisCovered = VarRequirement:new("ARCH_EXCAVATION_QUEST_VORKATH_RUNIC_DEBRIS_STATE", SOIL_COVERED)

  self.onUngael = ZoneRequirement:new(self.ungaelSurface, false, "On Ungael")
  self.inVorkathCave = ZoneRequirement:new(self.vorkathCave, false, "In the colossal cave")
  self.inFortress = ZoneRequirement:new(self.fortress, false, "In the fortress")
  self.inLibraryWing = ZoneRequirement:new(self.libraryWing, false, "In the library")
  self.inPrison = ZoneRequirement:new(self.prison, false, "In the prison under Fort Forinthry")
  self.necromancy120 = SkillRequirement:new(SkillType.NECROMANCY, 120, false)
  self.inCityOfUm = ZoneRequirement:new(self.cityOfUm, false, "In the City of Um")
  self.atMemorial = ZoneRequirement:new(self.memorial, false, "At the Memorial to Guthix")

  self.itemReqs = {
    self.whiteMarble,
    self.whiteOak,
    self.ensouledBars,
    self.basicInk,
    self.regularInk,
    self.greaterInk,
    self.lightSources,
    self.mattock,
  }
  self.recommendedItems = {
    self.fortTeleport,
    self.archJournal,
    self.sixthAgeCircuit,
    self.memoryStrands,
    self.combatGear,
    self.food,
    self.superRestores,
    SkillRequirement:new(SkillType.NECROMANCY, 80, true, "80 Necromancy")
      :setNote("To make the greater ensouled bars, else you'll have to buy them from Thalmund"),
    SkillRequirement:new(SkillType.SMITHING, 80, true):setNote("To smith the greater unensouled bars"):ironman(),
  }
end

---@param text string
---@return LocStep
function RequiemForADragon:rowboat(text) return LocStep:parent(self, text, ROWBOAT, ROWBOAT_TILE):addDialogStep("Yes.") end

---Zemouregal's step, sent down the prison hatch first if the player isn't there.
---@param text string
---@param ... string dialogue options to highlight
---@return ConditionalStep
---@return NpcStep
function RequiemForADragon:zemouregalStep(text, ...)
  local talk = NpcStep:new(self, text, ZEMOUREGAL, ZEMOUREGAL_TILE):addDialogStep(...)
  return ConditionalStep:new(self, self.enterPrison, talk:getActiveText()):addStep(self.inPrison, talk), talk
end

---Puts the counter's (x/y) after the step's text.
---@generic T: Step
---@param step T
---@param counter VarCountRequirement|SiteRepairs
---@return T
function RequiemForADragon:counted(step, counter)
  ---@cast step Step
  counter.shouldDisplay = function() return false end
  step:addRequirements(counter)
  local base = step.getActiveText
  step.getActiveText = function(s)
    local text = base(s)
    if not text then return nil end
    return string.format("%s (%d/%d)", text, math.min(counter:count(), counter.needed), counter.needed)
  end
  return step
end

---A soulfarer ritual once the beacon is on the pedestal.
---@param platform integer
---@param platformTile StepCoord
---@param siteTile StepCoord
---@param startText string
---@return ConditionalStep
---@return LocStep start
function RequiemForADragon:soulfarerRitual(platform, platformTile, siteTile, startText)
  -- a spot opens a production window listing glyphs (or light sources) as dummy items
  local function drawStep(text, ink, counter, glyph)
    local step = NpcStep:exact(self, text, GLYPH_SPOT, siteTile, table.unpack(ink)):setAllowMultipleHighlights(true):makes(glyph)
    return self:counted(step, counter)
  end
  local drawElemental = drawStep(
    "Draw an Elemental II glyph on a glyph spot.",
    self.elementalInk,
    self.elementalDrawn,
    id.Obj.NECRO_RITUAL_GLYPH_ELEMENTAL_II_DUMMY
  )
  local changeText = "Draw 2 Change II glyphs on glyph spots."
  local changeGlyph = id.Obj.NECRO_RITUAL_GLYPH_CHANGE_II_DUMMY
  local drawChange = drawStep(changeText, self.changeInk, self.changeDrawn, changeGlyph)
  local drawLastChange = drawStep(changeText, self.lastChangeInk, self.changeDrawn, changeGlyph)
  local drawCommune =
    drawStep("Draw a Commune II glyph on a glyph spot.", self.communeInk, self.communeDrawn, id.Obj.NECRO_RITUAL_GLYPH_COMMUNE_II_DUMMY)
  -- any light source will do, but only the ones in the backpack are boxed
  local placeLights = self:counted(
    NpcStep:exact(self, "Place a light source on each light source spot.", LIGHT_SOURCE_SPOT, siteTile, self.ritualLightSources)
      :setAllowMultipleHighlights(true),
    self.lightSourcesPlaced
  )
  local carried = self.lightSourcesCarried
  function placeLights:productsNow()
    local out = {}
    for dummy, piece in pairs(carried) do
      if (piece:inventoryCount() or 0) > 0 then out[dummy] = true end
    end
    return out
  end
  local start = LocStep:new(self, startText, platform, platformTile)
  local ritual = ConditionalStep:new(self, start)
    :addStep(Logic.NOT(self.elementalDrawn), drawElemental)
    :addStep(Logic.NOT(self.firstChangeDrawn), drawChange)
    :addStep(Logic.NOT(self.changeDrawn), drawLastChange)
    :addStep(Logic.NOT(self.communeDrawn), drawCommune)
    :addStep(Logic.NOT(self.lightSourcesPlaced), placeLights)
  return ritual, start
end

---Placing the beacon on a pedestal and picking the ritual in the window it opens. That window's
---rows are buttons, which the option highlighter doesn't read.
---@param text string
---@param pedestal integer
---@param pedestalTile StepCoord
---@return LocStep
function RequiemForADragon:placeBeaconStep(text, pedestal, pedestalTile)
  return LocStep:new(self, text, pedestal, pedestalTile, self.soulBeacon, self.necromancy75)
end

function RequiemForADragon:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Aster in the town hall of Fort Forinthry.", ASTER, ASTER_TILE)
    :addDialogStep("Talk about quests...", "Talk about 'Requiem for a Dragon'.", "Accept Quest")
  self.startQuest:addRecommended(self.fortTeleport)
  self.startQuest:addTele(Lodestones.FortForinthry)
  -- 2 to 5 in the same conversation
  self.continueWithAster = NpcStep:new(self, "Finish talking to Aster.", ASTER, ASTER_TILE)
    :addDialogStep("Talk about quests...", "Talk about 'Requiem for a Dragon'.")
  self.continueWithAster:addRecommended(self.fortTeleport)
  self.continueWithAster:addTele(Lodestones.FortForinthry)

  self.sailToUngael =
    self:rowboat("Take the rowboat at the pier by the Grove cabin in Fort Forinthry to Ungael."):addTele(Lodestones.FortForinthry)
  self.sailToUngael:addRecommended(self.fortTeleport)
  -- the overview lights the first row on the current path, so a boat shared with an earlier row
  -- would light that row instead
  local function returnToUngael()
    local boat = self:rowboat("Take the rowboat at the pier by the Grove cabin in Fort Forinthry back to Ungael.")
    boat:addRecommended(self.fortTeleport)
    boat:addTele(Lodestones.FortForinthry)
    return boat
  end
  ---@return LocStep
  local function enterCave() return LocStep:parent(self, "Enter the colossal cave to the north-west.", CAVE_ENTRANCE, CAVE_ENTRANCE_TILE) end
  self.enterCave = enterCave()
  -- Laying his soul to rest moves the quest to 9. Leaving the encounter starts the menus over though
  -- QUEST_VORKATH_BEFRIENDED and _STUDIED stay set, so the highlight follows the menu: each friendly
  -- option while one shows, then studying him, then laying his soul to rest.
  local studyFirst = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2 },
    { "(friendly)", "Lay the dragon's soul to rest" },
    true,
    false
  )
  self.vorkathEncounter = NpcStep:new(self, "Approach Vorkath at the edge of the cliff and lay his soul to rest.", VORKATH, VORKATH_TILE)
    :addDialogStep(
      "Reach out your hand. (friendly)",
      "Keep your hand extended. (friendly)",
      "Encourage Vorkath. (friendly)",
      "Try not to shiver. (friendly)"
    )
    :addDialogStepWithExclusions("Study the creature. (neutral)", studyFirst)
    :addDialogStep("Lay the dragon's soul to rest. (Necromancy)")
  self.goToVorkath =
    ConditionalStep:new(self, self.sailToUngael):addStep(self.inVorkathCave, self.vorkathEncounter):addStep(self.onUngael, self.enterCave)
  -- Vorkath hands over the shard at the end of the encounter; inspecting it moves the quest to 11
  self.inspectShard = DetailedStep:new(self, "Inspect the crystal shard in your backpack.", nil, self.shard)

  self.climbDownStairs = LocStep:parent(self, "Climb down the stairs.", CAVE_STAIRS, CAVE_STAIRS_TILE)
  self.enterRuins =
    LocStep:parent(self, "Climb the eastern slope and enter the ruins entrance to the fortress.", RUINS_ENTRANCE, RUINS_ENTRANCE_TILE)
  self.enterLibrary = LocStep:parent(self, "Go north and through the doorway.", LIBRARY_DOORWAY, LIBRARY_DOORWAY_TILE)

  self.killTranslator = NpcStep:new(self, "Kill the Zamorakian translator.", TRANSLATOR, TRANSLATOR_TILE, self.combatGear)
  -- the translator has to die first: while he's alive he keeps closing the Archivist's dialogue
  self.searchBookcase = LocStep:new(self, "Search the bookcase for Zorgoth's journal.", BOOKCASE, BOOKCASE_TILE)
  self.searchShelves = LocStep:new(self, "Search the shelves for the broken focus.", FOCUS_SHELVES, FOCUS_SHELVES_TILE)
  self.inspectMural = LocStep:new(self, "Inspect the dragonkin mural on the west wall.", MURAL, MURAL_TILE)
  self.takePotion = ObjStep:new(self, "Pick up the congealed potion.", id.Obj.QUEST_VORKATH_ARCHIVIST_PUZZLE_POTION, POTION_TILE)
  ---@param topic string
  ---@param option string
  ---@return NpcStep
  local function ask(topic, option)
    return NpcStep:new(self, "Listen to the Archivist and ask about " .. topic .. ".", ARCHIVIST, ARCHIVIST_TILE):addDialogStep(option)
  end
  self.askAboutShard = ask("the crystal shard", "The crystal shard.")
  self.askAboutFocus = ask("the broken focus", "The broken focus.")
  self.askAboutMural = ask("the wall mural", "The wall mural")
  self.askAboutPotion = ask("the congealed potion", "The congealed potion.")

  local function inLibraryWithout(req) return Logic.AND(self.inLibraryWing, Logic.NOT(req)) end
  local backToLibrary = returnToUngael()
  self.enterRuins:addSubSteps(backToLibrary)
  self.goToLibrary = ConditionalStep:new(self, backToLibrary)
    :addStep(inLibraryWithout(self.translatorKilled), self.killTranslator)
    :addStep(inLibraryWithout(self.journal), self.searchBookcase)
    :addStep(inLibraryWithout(self.brokenFocus), self.searchShelves)
    :addStep(inLibraryWithout(self.muralInspected), self.inspectMural)
    :addStep(inLibraryWithout(self.congealedPotion), self.takePotion)
    :addStep(inLibraryWithout(self.askedShard), self.askAboutShard)
    :addStep(inLibraryWithout(self.askedFocus), self.askAboutFocus)
    :addStep(inLibraryWithout(self.askedMural), self.askAboutMural)
    :addStep(self.inLibraryWing, self.askAboutPotion)
    :addStep(self.inFortress, self.enterLibrary)
    :addStep(self.inVorkathCave, self.climbDownStairs)
    :addStep(self.onUngael, self.enterRuins)

  self.enterPrison =
    LocStep:parent(self, "Return to Fort Forinthry and enter the floor hatch east of the Command Centre.", PRISON_HATCH, PRISON_HATCH_TILE)
  self.enterPrison:addRecommended(self.fortTeleport)
  self.enterPrison:addTele(Lodestones.FortForinthry)
  -- A choice that fails ends the conversation. These always work, and at 120 Necromancy showing off
  -- does and skips to the questions. 14 to 17 as the first menu shows, 17 to 20 once he gives in.
  local persuade = {
    "Mock his skeletal form.",
    "Remind him of the other times you've defeated him.",
    "I have a soul and you don't.",
  }
  local persuadeText = "Talk to Zemouregal and persuade him to talk."
  local persuadeTalk = NpcStep:new(self, persuadeText, ZEMOUREGAL, ZEMOUREGAL_TILE):addDialogStep(table.unpack(persuade))
  local showOffTalk = NpcStep:new(self, persuadeText, ZEMOUREGAL, ZEMOUREGAL_TILE):addDialogStep("Show off your mastery of necromancy.")
  self.persuadeZemouregal = ConditionalStep:new(self, self.enterPrison, persuadeText)
    :addStep(Logic.AND(self.inPrison, self.necromancy120), showOffTalk)
    :addStep(self.inPrison, persuadeTalk)
  -- 20 to 23 after asking about Vorkath, 23 to 26 after the last option
  self.askAboutVorkath = self:zemouregalStep("Ask Zemouregal about Vorkath.", "What did you do to Vorkath?")
  self.finishWithZemouregal = self:zemouregalStep("Tell Zemouregal you've heard enough.", "I've heard enough.")

  self.travelToUm = DetailedStep
    :new(self, "Teleport to the City of Um lodestone, or enter the Underworld portal north of the Draynor lodestone.")
    :addTele(Lodestones.CityOfUm)
  local talkToDeath = NpcStep:new(self, "Talk to Death in the middle of the City of Um.", DEATH, DEATH_TILE)
    :addDialogStep("Talk about 'Requiem for a Dragon'", "Just tell me what the lead is.")
  self.talkToDeath = ConditionalStep:new(self, self.travelToUm, talkToDeath:getActiveText()):addStep(self.inCityOfUm, talkToDeath)

  self.talkToTree = LocStep
    :parent(self, "Talk to the Tree of Balance south of the Archaeology Guild.", TREE_OF_BALANCE, TREE_OF_BALANCE_TILE)
    :addDialogStep("Continue Requiem for a Dragon.", "Let's get straight to the point.")
    :addTele()
  self.talkToTree:addRecommended(self.archJournal)

  self.goToMemorial = DetailedStep:new(self, "Go to the Memorial to Guthix, south-west of the Piscatoris Fishing Colony.")
  self.goToMemorial:addRecommended(self.memoryStrands, self.sixthAgeCircuit)
  self.goToMemorial:addTele(Lodestones.EaglesPeak)
  self.uncoverWestSoil = LocStep:new(
    self,
    "Uncover the patch of fertile soil to the west.",
    STANDING_STONE_DEBRIS,
    STANDING_STONE_DEBRIS_TILE,
    self.archaeology86
  )
  self.excavateBase = LocStep:new(
    self,
    "Excavate the standing stone debris for the damaged soul beacon (base).",
    STANDING_STONE_DEBRIS,
    STANDING_STONE_DEBRIS_TILE,
    self.archaeology86,
    self.mattock,
    self.freeSlot
  )
  self.uncoverEastSoil =
    LocStep:new(self, "Uncover the patch of fertile soil to the east.", RUNIC_DEBRIS, RUNIC_DEBRIS_TILE, self.archaeology86)
  self.excavateCore = LocStep:new(
    self,
    "Excavate the runic debris for the damaged soul beacon (core).",
    RUNIC_DEBRIS,
    RUNIC_DEBRIS_TILE,
    self.archaeology86,
    self.mattock,
    self.freeSlot
  )
  self.bringPiecesToTree =
    LocStep
      :parent(self, "Bring both pieces to the Tree of Balance.", TREE_OF_BALANCE, TREE_OF_BALANCE_TILE, self.beaconBase, self.beaconCore)
      :addDialogStep("Continue Requiem for a Dragon.")
  self.bringPiecesToTree:addRecommended(self.archJournal)
  self.bringPiecesToTree:addTele()

  self.digBeacon =
    ConditionalStep
      :new(self, self.excavateCore, "Uncover and excavate the standing stone debris and runic debris for both halves of the soul beacon.")
      :addStep(Logic.AND(Logic.NOT(self.beaconBase), self.standingStoneCovered), self.uncoverWestSoil)
      :addStep(Logic.NOT(self.beaconBase), self.excavateBase)
      :addStep(self.runicDebrisCovered, self.uncoverEastSoil)

  self.findBeaconPieces = ConditionalStep:new(self, self.goToMemorial)
    :addStep(Logic.AND(self.beaconBase, self.beaconCore), self.bringPiecesToTree)
    :addStep(self.atMemorial, self.digBeacon)

  -- the tree joins the pieces into a damaged soul beacon (32 to 35)
  self.restoreBeacon = LocStep:parent(
    self,
    "Restore the damaged soul beacon at an archaeologist's workbench in the Archaeology Campus.",
    WORKBENCH,
    WORKBENCH_TILE,
    self.damagedBeacon,
    self.whiteMarble,
    self.whiteOak,
    self.ensouledBars,
    self.archaeology86
  )
  self.restoreBeacon:makes(id.Obj.QUEST_VORKATH_RITUAL_FOCUS)
  self.restoreBeacon:addRecommended(self.archJournal)
  self.restoreBeacon:addTele()
  -- 35 to 38 as the tree takes it, and the glyph questions follow in the same conversation
  self.bringBeaconToTree =
    LocStep:parent(self, "Bring the soul beacon to the Tree of Balance.", TREE_OF_BALANCE, TREE_OF_BALANCE_TILE, self.soulBeacon)
      :addDialogStep("Continue Requiem for a Dragon.", "Deduce the glyph order.")
      :addTele()
  self.bringBeaconToTree:addRecommended(self.archJournal)
  self.beaconStep = ConditionalStep:new(self, self.restoreBeacon):addStep(self.soulBeacon, self.bringBeaconToTree)

  -- each question is the options menu's title; the last answer moves the quest to 41
  self.deduceGlyphs = LocStep:parent(self, "Talk to the Tree of Balance and deduce the glyph order.", TREE_OF_BALANCE, TREE_OF_BALANCE_TILE)
    :addDialogStep("Continue Requiem for a Dragon.", "Deduce the glyph order.")
    :addTele()
  self.deduceGlyphs:addRecommended(self.archJournal)
  self.answerGlyphs =
    ConditionalStep:new(self, self.deduceGlyphs, "Tell the Tree of Balance the glyph order: Change, Elemental, Commune, Change.")
  for _, glyph in ipairs(GLYPH_ANSWERS) do
    local asked = WidgetTextRequirement:new("interface", { id.Interface.CHOICE_V2 }, { glyph.asks }, true, false)
    local answer = LocStep
      :parent(self, "Choose " .. glyph.answer .. " for the " .. glyph.asks .. ".", TREE_OF_BALANCE, TREE_OF_BALANCE_TILE)
      :addDialogStep(glyph.answer)
    self.answerGlyphs:addStep(asked, answer)
  end

  -- Death, in one conversation 41 to 44 to 47
  local talkToDeathAgain = NpcStep:new(self, "Show the soul beacon to Death in the City of Um.", DEATH, DEATH_TILE, self.soulBeacon)
    :addDialogStep("Talk about 'Requiem for a Dragon'")
  self.showBeaconToDeath = ConditionalStep:new(self, self.travelToUm, talkToDeathAgain:getActiveText())
    :addStep(self.inCityOfUm, talkToDeathAgain)

  -- the first ritual, at the Um ritual site; its end moves the quest to 50 and gives the beacon back
  self.placeBeaconUm = self:placeBeaconStep(
    "Place the soul beacon on the pedestal at the ritual site on the west side of the City of Um and select the soulfarer ritual.",
    UM_PEDESTAL,
    UM_PEDESTAL_TILE
  )
  self.performUmRitual = self:soulfarerRitual(UM_PLATFORM, UM_PLATFORM_TILE, UM_PEDESTAL_TILE, "Stand on the platform to start the ritual.")
  self.umRitual = ConditionalStep:new(self, self.travelToUm, "Perform the soulfarer ritual at the City of Um ritual site.")
    :addStep(Logic.AND(self.inCityOfUm, self.umRitualSetUp), self.performUmRitual)
    :addStep(self.inCityOfUm, self.placeBeaconUm)

  -- the second, at the ancient site east of Vorkath's cliff: repairing it first (the first repair
  -- moves the quest to 53, the last, the platform, to 56)
  local siteRepairs = SiteRepairs:new()
  self.repairSpots = self:counted(
    NpcStep:new(self, "Repair the ruined glyph and light source spots.", RUINED_SPOTS):setAllowMultipleHighlights(true),
    siteRepairs
  )
  self.repairPedestalAndPlatform = self:counted(
    LocStep:parent(self, "Repair the ancient ritual pedestal and platform.", RUINED_PEDESTAL_AND_PLATFORM, UNGAEL_PEDESTAL_TILE),
    siteRepairs
  )
  local repairSiteText = "Repair the ancient ritual site east of Vorkath's cliff."
  self.repairSite = ConditionalStep:new(self, self.repairPedestalAndPlatform, repairSiteText):addStep(self.spotsRuined, self.repairSpots)
  self.goToRitualSite = ConditionalStep:new(self, returnToUngael(), repairSiteText)
    :addStep(self.inVorkathCave, self.repairSite)
    :addStep(self.onUngael, enterCave())

  self.placeBeaconUngael = self:placeBeaconStep(
    "Place the soul beacon on the repaired pedestal and select the soulfarer ritual.",
    UNGAEL_PEDESTAL,
    UNGAEL_PEDESTAL_TILE
  )
  local startUngael
  self.performUngaelRitual, startUngael = self:soulfarerRitual(
    UNGAEL_PLATFORM,
    UNGAEL_PLATFORM_TILE,
    UNGAEL_PEDESTAL_TILE,
    "Stand on the platform to start, or continue, the ritual."
  )
  startUngael:addDialogStep("Yes.")
  self.killVengeance = NpcStep:new(self, "Defeat Vengeance, then continue the ritual.", VENGEANCE, UNGAEL_PLATFORM_TILE, self.combatGear)
  self.closeRifts = NpcStep:new(self, "Close the Shadow Rifts, then continue the ritual.", SHADOW_RIFT, UNGAEL_PLATFORM_TILE)
    :setAllowMultipleHighlights(true)
  local ungaelRitual = ConditionalStep:new(self, self.placeBeaconUngael)
    :addStep(self.vengeanceFighting, self.killVengeance)
    :addStep(self.riftOpen, self.closeRifts)
    :addStep(self.ungaelRitualSetUp, self.performUngaelRitual)
  self.watchCutscene = DetailedStep:new(self, "Watch the cutscene.")
  self.ungaelRitual =
    ConditionalStep
      :new(self, returnToUngael(), "Perform the soulfarer ritual at the repaired site, defeating Vengeance and closing the Shadow Rifts.")
      :addStep(self.inCutscene, self.watchCutscene)
      :addStep(self.inVorkathCave, ungaelRitual)
      :addStep(self.onUngael, enterCave())
  self.ungaelRitual:addRecommended(self.combatGear, self.food)

  -- 59 to 62
  local inspectVorkath = NpcStep:new(self, "Inspect Vorkath's body at the edge of the cliff.", VORKATH_DEAD, VORKATH_TILE)
  self.inspectVorkath = ConditionalStep:new(self, returnToUngael(), inspectVorkath:getActiveText())
    :addStep(self.inCutscene, self.watchCutscene)
    :addStep(self.inVorkathCave, inspectVorkath)
    :addStep(self.onUngael, enterCave())

  -- approaching Vorkath's ghost moves the quest to 63. Death needn't be spoken to first.
  local approachGhost = NpcStep:new(
    self,
    "Approach Vorkath in the gardens south of Selene, north of the large cave opening.",
    GHOST_VORKATH,
    GHOST_VORKATH_TILE
  )
  self.findVorkath = ConditionalStep:new(self, self.travelToUm, approachGhost:getActiveText()):addStep(self.inCityOfUm, approachGhost)

  -- 63 to 65 partway through the conversation, which hands over the rewards
  local confront
  self.confrontZemouregal, confront = self:zemouregalStep("Tell Zemouregal what you saw on Ungael.")
  confront:addRequirements(self.threeFreeSlots)

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function RequiemForADragon:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[2] = self.continueWithAster
  steps[5] = self.sailToUngael
  steps[7] = self.goToVorkath
  steps[9] = self.inspectShard
  steps[11] = self.goToLibrary
  steps[14] = self.persuadeZemouregal
  steps[17] = self.persuadeZemouregal
  steps[20] = self.askAboutVorkath
  steps[23] = self.finishWithZemouregal
  steps[26] = self.talkToDeath
  steps[29] = self.talkToTree
  steps[32] = self.findBeaconPieces
  steps[35] = self.beaconStep
  steps[38] = self.answerGlyphs
  steps[41] = self.showBeaconToDeath
  steps[44] = self.showBeaconToDeath
  steps[47] = self.umRitual
  steps[50] = self.goToRitualSite
  steps[53] = self.goToRitualSite
  steps[56] = self.ungaelRitual
  steps[59] = self.inspectVorkath
  steps[62] = self.findVorkath
  steps[63] = self.confrontZemouregal
  steps[65] = self.questComplete
  return steps
end

function RequiemForADragon:getGeneralRequirements() return self.generalReqs end

function RequiemForADragon:getRequiredItems() return self.itemReqs end

function RequiemForADragon:getRecommendedItems() return self.recommendedItems end

function RequiemForADragon:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.NECROMANCY, 100000, true),
    Reward:experience(SkillType.ARCHAEOLOGY, 100000, true),
    Reward:item("Zorgoth's ring", 1, id.Obj.ZORGOTHS_RING),
    Reward:new("The Soulfarer title"),
    Reward:new("Access to the Ungael ritual site"),
    Reward:new("Ungael Teleport incantation (requires Rune Mythos)"),
    Reward:new("Teleport to the Ungael ritual site with the Underworld Grimoire 2"),
    Reward:new("Music tracks: Vorkath's Fall and Vorkath's Reprise"),
  }
end

function RequiemForADragon:getSections()
  return {
    Section:new("Starting out", { self.startQuest, self.continueWithAster }),
    Section:new("Approaching Vorkath", {
      self.sailToUngael,
      self.enterCave,
      self.vorkathEncounter,
      self.inspectShard,
      self.climbDownStairs,
      self.enterRuins,
      self.enterLibrary,
      self.killTranslator,
      self.searchBookcase,
      self.searchShelves,
      self.inspectMural,
      self.takePotion,
      self.askAboutShard,
      self.askAboutFocus,
      self.askAboutMural,
      self.askAboutPotion,
    }, { self.fiveFreeSlots }, { self.combatGear, self.food }),
    Section:new("Investigating Vorkath's corruption", {
      self.persuadeZemouregal,
      self.askAboutVorkath,
      self.finishWithZemouregal,
      self.talkToDeath,
    }, {}, { self.fortTeleport }),
    Section:new(
      "Finding focus",
      {
        self.talkToTree,
        self.goToMemorial,
        self.digBeacon,
        self.bringPiecesToTree,
        self.restoreBeacon,
        self.bringBeaconToTree,
        self.answerGlyphs,
      },
      { self.twoFreeSlots, self.mattock, self.whiteMarble, self.whiteOak, self.ensouledBars },
      { self.archJournal, self.memoryStrands, self.sixthAgeCircuit }
    ),
    Section:new("Soulfaring", {
      self.showBeaconToDeath,
      self.umRitual,
      self.goToRitualSite,
      self.ungaelRitual,
      self.inspectVorkath,
    }, { self.basicInk, self.regularInk, self.greaterInk, self.lightSources }, { self.fortTeleport, self.combatGear, self.food }),
    Section:new("Aftermath", {
      self.findVorkath,
      self.confrontZemouregal,
      self.questComplete,
    }, { self.threeFreeSlots }, { self.fortTeleport }),
  }
end

return RequiemForADragon
