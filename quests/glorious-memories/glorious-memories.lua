--[[To reset:
!setvar GLOMEM_QUEST 0
!setvar GLOMEM_SUB_VARGAS 0
!setvar GLOMEM_SUB_MAWNIS 0
!setvar GLOMEM_SUB_BRUNDT 0
!setvar GLOMEM_PRE_VARGAS 0
!setvar GLOMEM_PRE_MAWNIS 0
!setvar GLOMEM_MULTI_VARGAS_YETI 0
!setvar GLOMEM_MULTI_VARGAS_HUMAN 0
!setvar GLOMEM_MAGICXP 0
!setvar GLOMEM_CAVE_WARNING_OPTOUT 0

Freygerd only has the right dialogue before Blood Runs Deep, so reset it too if it is done.
!setvar EVQ_QUEST 0
]]

local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local RuneRequirement = require("src/requirements/rune")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local SpellRequirement = require("src/requirements/spell")
local Spells = require("src/data/spells")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPCs
local MANNI = wp(2657, 3676, 0)
local BRUNDT = wp(2658, 3670, 0)
local VARGAS = wp(2503, 3860, 1)
local MAWNIS = wp(2335, 3800, 0)
local GJUKI = wp(2407, 3804, 0)
local FREYGERD = wp(2390, 3801, 0)
local RELLEKKA_SAILOR = wp(2629, 3693, 0)
local MISCELLANIA_SAILOR = wp(2578, 3845, 0)
local MORD_RELLEKKA = wp(2644, 3709, 0)
local MARIA_RELLEKKA = wp(2644, 3710, 0)
local MORD_JATIZSO = wp(2420, 3781, 0)
local MARIA_NEITIZNOT = wp(2311, 3781, 0)

-- Locations
local NORTH_STAIRS_BOTTOM = wp(2505, 3871, 0)
local NORTH_STAIRS_TOP = wp(2505, 3871, 1)
local TRACKS = wp(2711, 3832, 0)
local MOUND_TRACKS = wp(2722, 3835, 0)
local ICE_MOUND = wp(2722, 3836, 0)
local CAVE_TUNNEL = wp(3423, 4374, 0)
local TUNNEL_EXIT = wp(3417, 4369, 0)
local ROCKSLIDE = wp(2760, 3651, 0)
local POLE_SPAWN = wp(2796, 3675, 0)
local PLANK_SPAWN = wp(2794, 3667, 0)
local LAKE_TREE = wp(2770, 3683, 0)
local POLE_ROCKS = wp(2771, 3692, 0)
local FLAT_STONE = wp(2773, 3695, 0)
local SPRING = wp(2778, 3696, 0)

local MANNI_ID = id.NPC.VIKING_REVELLER_3
local BRUNDT_ID = id.NPC.VIKING_BRUNDT
local FREYGERD_ID = id.NPC.FRISD_IZSO_VIKING_WOMAN1
local VARGAS_ID = id.NPC.MISC_KING_VARGAS
local MAWNIS_ID = id.NPC.FRIS_R_BURGHER
local NIAL_ID = id.NPC.GLOMEM_YETI
local YETI_IDS = { id.NPC.GLOMEM_YETI_SMALL_NVP, id.NPC.GLOMEM_YETI_SMALL_NVN }
local NIAL_LOOT = { id.Obj.GLOMEM_POUCH, id.Obj.GLOMEM_THROWING_AXE, id.Obj.GLOMEM_RUNE, id.Obj.GLOMEM_YETI_HAIR }
local MISCELLANIA_STAIRS_UP = id.Loc.SPIRALSTAIRS_WOODEN
local MISCELLANIA_STAIRS_DOWN = { id.Loc.SPIRALSTAIRSMIDDLE_WOODEN, id.Loc.SPIRALSTAIRSTOP_WOODEN }
local MISCELLANIA_TOP_STAIRS_DOWN = { id.Loc.SPIRALSTAIRSMIDDLE_WOODEN, id.Loc.SPIRALSTAIRSMIDDLE, id.Loc.SPIRALSTAIRSTOP_WOODEN }
local POLE_IDS = {
  id.Obj.MDAUGHTER_STICK,
  id.Obj.PLAINSTAFF,
  id.Obj.STAFF_OF_AIR,
  id.Obj.STAFF_OF_WATER,
  id.Obj.STAFF_OF_EARTH,
  id.Obj.STAFF_OF_FIRE,
  id.Obj.MAGIC_STAFF,
  id.Obj.BATTLESTAFF,
  id.Obj.AIR_BATTLESTAFF,
  id.Obj.WATER_BATTLESTAFF,
  id.Obj.EARTH_BATTLESTAFF,
  id.Obj.FIRE_BATTLESTAFF,
  id.Obj.MYSTIC_AIR_STAFF,
  id.Obj.MYSTIC_WATER_STAFF,
  id.Obj.MYSTIC_EARTH_STAFF,
  id.Obj.MYSTIC_FIRE_STAFF,
}

local FEAST_OPTION = "Ask about the birthday feast."
local MAWNIS_OPTION = "Chieftain Brundt's birthday feast."
local NIAL_OPTION = "Talk about Nial."
-- Only the shining pools around the pile of rocks are marked, listening from elsewhere doesn't count
local POOL_RANGE = 3
local TALK_RANGE = 3

---@class GloriousMemories: QuestHelper
local GloriousMemories = QuestHelper:new("Glorious Memories", "GLORIOUS_MEMORIES")

function GloriousMemories:setupZones()
  self.miscellania = Zone:new(wp(2491, 3835, 0), wp(2627, 3904, 0))
  self.miscellaniaCastleUpper = Zone:new(wp(2497, 3843, 1), wp(2524, 3877, 1))
  self.miscellaniaCastleTop = { Zone:new(wp(2497, 3843, 2), wp(2524, 3877, 2)), Zone:new(wp(2497, 3843, 3), wp(2524, 3877, 3)) }
  self.neitiznot = { Zone:new(wp(2304, 3775, 0), wp(2368, 3842, 0)), Zone:new(wp(2368, 3823, 0), wp(2383, 3842, 0)) }
  self.jatizso = { Zone:new(wp(2369, 3777, 0), wp(2432, 3825, 0)), Zone:new(wp(2402, 3825, 0), wp(2434, 3842, 0)) }
  self.iceCave = Zone:new(wp(3392, 4352, 0), wp(3455, 4415, 0))
  self.nialCave = Zone:new(wp(3392, 4352, 0), wp(3420, 4373, 0))
  self.pastCliffsArea = {
    Zone:new(wp(2760, 3647, 0), wp(2805, 3660, 0)),
    Zone:new(wp(2751, 3655, 0), wp(2754, 3660, 0)),
    Zone:new(wp(2750, 3661, 0), wp(2803, 3684, 0)),
    Zone:new(wp(2804, 3682, 0), wp(2811, 3694, 0)),
    Zone:new(wp(2749, 3685, 0), wp(2803, 3710, 0)),
  }
  self.firstIsland = Zone:new(wp(2769, 3688, 0), wp(2771, 3690, 0))
  self.secondIsland = Zone:new(wp(2769, 3694, 0), wp(2773, 3696, 0))
  self.centreIsland = Zone:new(wp(2774, 3694, 0), wp(2784, 3700, 0))
  self.pileOfRocks = Zone:new(wp(2777, 3694, 0), wp(2779, 3697, 0))
end

function GloriousMemories:setupRequirements()
  self.irit = ItemRequirement:new("Clean irit", id.Obj.IRIT_LEAF):setHighlightInInventory(true)
  self.vial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY):setHighlightInInventory(true)
  self.rootDust = ItemRequirement:new("Diamond root dust", id.Obj.GLOMEM_DIAMOND_ROOT_DUST):setHighlightInInventory(true)
  self.enchant = SpellRequirement:new(Spells.LVL_4_ENCHANT, 1, self.rootDust)
  self.enchantRunes = RuneRequirement.forSpell(Spells.LVL_4_ENCHANT)
  self.plank = ItemRequirement:new("Plank", id.Obj.WOODPLANK):setHighlightInInventory(true):setObtainableDuringQuest()
  self.pole = ItemRequirement:new("Staff or pole", POLE_IDS):setHighlightInInventory(true):setObtainableDuringQuest()
  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.standardSpells = Requirement:new("The standard spellbook, or Spellbook Swap, for Lvl-4 Enchant")
  self.combatGear = Requirement:new("Combat gear and food for Nial Swiftfling (level 81)")
  self.itemRecs = {
    self.combatGear,
    Requirement:new("Miscellania teleports or a ring of wealth"),
    Requirement:new("Fremennik Province lodestone, enchanted lyre or Rellekka teleports"),
    Requirement:new("Fairy rings, for the Mountain Camp (AJR)"),
  }

  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 50, true),
    SkillRequirement:new(SkillType.HERBLORE, 43, true),
    SkillRequirement:new(SkillType.HUNTER, 41, true),
    SkillRequirement:new(SkillType.MAGIC, 57, true),
  }

  self.pouch = ItemRequirement:new("Herb pouch", id.Obj.GLOMEM_POUCH):setHighlightInInventory(true)
  self.axe = ItemRequirement:new("Nial's throwing axe", id.Obj.GLOMEM_THROWING_AXE)
  self.rune = ItemRequirement:new("Unfinished astral rune", id.Obj.GLOMEM_RUNE)
  self.yetiHair = ItemRequirement:new("Yeti hair", id.Obj.GLOMEM_YETI_HAIR):setHighlightInInventory(true)
  self.vialOfWater = ItemRequirement:new("Vial of mountain water", id.Obj.GLOMEM_VIAL_WATER):setHighlightInInventory(true)
  self.iritPotion = ItemRequirement:new("Mountain irit potion (unf)", id.Obj.GLOMEM_POTION_IRIT):setHighlightInInventory(true)
  self.root = ItemRequirement:new("Diamond root", id.Obj.GLOMEM_DIAMOND_ROOT):setHighlightInInventory(true)
  self.enchantedDust = ItemRequirement:new("Enchanted diamond root dust", id.Obj.GLOMEM_DIAMOND_ROOT_MAGIC):setHighlightInInventory(true)
  self.dustPotion = ItemRequirement:new("Diamond dust potion (unf)", id.Obj.GLOMEM_POTION_DUST):setHighlightInInventory(true)
  self.cure = ItemRequirement:new("Yeti curse cure", id.Obj.GLOMEM_POTION)
  self.hasRoot = Logic.OR(self.root, self.rootDust, self.enchantedDust)
  self.canAddDust = Logic.AND(self.iritPotion, self.enchantedDust)
  self.canEnchantDust = Logic.AND(self.iritPotion, self.rootDust)
  self.canGrindRoot = Logic.AND(self.iritPotion, self.root)
  self.rootInPouch = Logic.AND(self.iritPotion, Logic.NOT(self.hasRoot))

  local function mawnisAt(value) return VarRequirement:new("GLOMEM_SUB_MAWNIS", value, ">=") end
  self.askedGjuki = mawnisAt(8)
  self.spokeToGjuki = mawnisAt(10)
  self.freygerdHappy = mawnisAt(15)
  self.mawnisAgreed = mawnisAt(18)
  local function vargasAt(value) return VarRequirement:new("GLOMEM_SUB_VARGAS", value, ">=") end
  self.hasVargasDirections = vargasAt(6)
  self.spokeToAsleif = vargasAt(15)
  self.vargasCured = vargasAt(18)
  self.othersAgreed = Logic.AND(self.vargasCured, self.mawnisAgreed)
  self.brundtAgreed = VarRequirement:new("GLOMEM_SUB_BRUNDT", 6, ">=")

  self.onMiscellania = ZoneRequirement:new(self.miscellania)
  self.inMiscellaniaCastleUpper = ZoneRequirement:new(self.miscellaniaCastleUpper)
  self.inMiscellaniaCastleTop = ZoneRequirement:new(self.miscellaniaCastleTop)
  -- The cure leaves the inventory before the var updates. Next to him without it or anything it is made
  -- from, it was just handed over.
  self.handingOverCure = Logic.AND(
    self.spokeToAsleif,
    Logic.NOT(self.vargasCured),
    self.inMiscellaniaCastleUpper,
    DistanceRequirement:new("Next to King Vargas", VARGAS, TALK_RANGE),
    Logic.NOR(self.cure, self.yetiHair, self.hasRoot, self.iritPotion, self.dustPotion)
  )
  self.cureReady = Logic.OR(self.cure, self.handingOverCure)
  self.onNeitiznot = ZoneRequirement:new(self.neitiznot)
  self.onJatizso = ZoneRequirement:new(self.jatizso)
  self.pastCliffs = ZoneRequirement:new(self.pastCliffsArea)
  self.onFirstIsland = ZoneRequirement:new(self.firstIsland)
  self.onSecondIsland = ZoneRequirement:new(self.secondIsland)
  self.onCentreIsland = ZoneRequirement:new(self.centreIsland)
  self.byPileOfRocks = ZoneRequirement:new(self.pileOfRocks)
  local lairOpen = VarRequirement:new("GLOMEM_QUEST", 33, ">=")
  local inNialZone = ZoneRequirement:new(self.nialCave)
  self.inNialCave = Logic.AND(lairOpen, inNialZone)
  self.inIceCave = Logic.AND(lairOpen, ZoneRequirement:new(self.iceCave), Logic.NOT(inNialZone))
  self.plankPlaced =
    LocRequirement:new("Plank on the flat stone", { id.Loc.MDAUGHTER_SHORT_PLANK_STONE1, id.Loc.MDAUGHTER_SHORT_PLANK_STONE2 })
  self.needsPole = Logic.AND(self.pastCliffs, Logic.NOT(self.pole))
  self.needsPlank = Logic.AND(self.pastCliffs, Logic.NOT(self.plank), Logic.NOT(self.plankPlaced))
  local rootMade = Logic.OR(self.hasRoot, self.dustPotion, self.cure)
  self.missingHair = Logic.AND(Logic.NOT(self.yetiHair), Logic.NOT(self.cure), Logic.NOT(self.vargasCured))
  self.missingAxe = Logic.AND(Logic.NOT(self.axe), Logic.NOT(self.freygerdHappy))
  self.missingPouch = Logic.AND(Logic.NOT(self.pouch), Logic.NOT(rootMade), Logic.NOT(self.vargasCured))
  self.missingRune = Logic.AND(Logic.NOT(self.rune), Logic.NOT(self.brundtAgreed))
  self.lostNialItem = Logic.OR(self.missingAxe, self.missingPouch, self.missingRune)

  local onGround, stillNeeded = {}, {}
  ---@param item ItemRequirement
  ---@param missing Requirement
  ---@return Requirement itemOnGround
  local function nialItem(item, missing)
    local itemOnGround = Logic.AND(missing, GroundItemRequirement:new(item.ids))
    onGround[#onGround + 1] = itemOnGround
    stillNeeded[#stillNeeded + 1] = item:copy():hideConditioned(Logic.NOT(missing))
    return itemOnGround
  end
  nialItem(self.axe, self.missingAxe)
  nialItem(self.pouch, self.missingPouch)
  nialItem(self.rune, self.missingRune)
  self.yetiDroppedHair = Logic.AND(self.inIceCave, nialItem(self.yetiHair, self.missingHair))
  self.lootNearby = Logic.OR(table.unpack(onGround))
  self.nialLootSlots = FreeSlotsRequirement:new(stillNeeded)

  self.itemReqs = { self.irit, self.vial, self.plank, self.pole, self.nialLootSlots, self.standardSpells, table.unpack(self.enchantRunes) }
end

---@return Requirement[]
function GloriousMemories:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function GloriousMemories:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function GloriousMemories:getSkillRequirements() return self.skillReqs end

---@return CombatEncounter[]
function GloriousMemories:getCombatRequirements() return { Combat:new("Nial Swiftfling", NIAL_ID, 81) } end

---@param text string
---@return LocStep
function GloriousMemories:leaveNialCaveStep(text) return LocStep:new(self, text, id.Loc.GLOMEM_ICE_CAVE_WALL_LOWER_EXIT, TUNNEL_EXIT) end

---Routes the player back to the mainland from Miscellania, Neitiznot, Jatizso or the ice caves.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function GloriousMemories:viaMainland(step, owner)
  local goDown = LocStep:new(self, "Go down the northern stairs in Miscellania castle.", MISCELLANIA_STAIRS_DOWN, NORTH_STAIRS_TOP)
    :addCoords({ NORTH_STAIRS_TOP })
    :addDialogStep("Climb down the stairs.")
  local goDownTop = LocStep:new(self, "Go down the stairs in Miscellania castle.", MISCELLANIA_TOP_STAIRS_DOWN)
    :addDialogStep("Climb down the stairs.")
  local fromMiscellania =
    NpcStep:new(self, "Travel back to Rellekka with the sailor on the Miscellania docks.", id.NPC.MISC_SAILOR, MISCELLANIA_SAILOR)
  local fromNeitiznot = NpcStep:new(self, "Travel back to Rellekka with Maria Gunnars.", id.NPC.FRIS_R_FERRY_IZNOT, MARIA_NEITIZNOT)
  local fromJatizso = NpcStep:new(self, "Travel back to Rellekka with Mord Gunnars.", id.NPC.FRIS_R_FERRYMAN_IZSO, MORD_JATIZSO)
    :addDialogStep("Can you ferry me to Rellekka?")
  local leaveNialCave =
    self:leaveNialCaveStep("Leave Nial's cave through the tunnel, or teleport out."):addTele(Lodestones.FremennikProvince)
  local leaveIceCave = LocStep:new(self, "Leave the ice cave through the exit in the north, or teleport out.", id.Loc.GLOMEM_ICE_CAVE_EXIT)
    :addTele(Lodestones.FremennikProvince)
  local row = owner or step
  row:addSubSteps(goDown, goDownTop, fromMiscellania, fromNeitiznot, fromJatizso, leaveNialCave, leaveIceCave)
  return ConditionalStep:new(self, step)
    :addStep(self.inMiscellaniaCastleUpper, goDown)
    :addStep(self.inMiscellaniaCastleTop, goDownTop)
    :addStep(self.onMiscellania, fromMiscellania)
    :addStep(self.onNeitiznot, fromNeitiznot)
    :addStep(self.onJatizso, fromJatizso)
    :addStep(self.inNialCave, leaveNialCave)
    :addStep(self.inIceCave, leaveIceCave)
end

---Routes the player to King Vargas's floor of Miscellania castle.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function GloriousMemories:viaMiscellaniaCastle(step, owner)
  local row = owner or step
  local travel = NpcStep:new(
    self,
    "Travel to Miscellania with the sailor at the end of the Rellekka pier, or teleport there with a ring of wealth.",
    id.NPC.VIKING_SAILOR,
    RELLEKKA_SAILOR
  ):addTele()
  local goUp = LocStep:new(self, "Go up the northern stairs in Miscellania castle.", MISCELLANIA_STAIRS_UP, NORTH_STAIRS_BOTTOM)
    :addCoords({ NORTH_STAIRS_BOTTOM })
  row:addSubSteps(travel, goUp)
  return ConditionalStep:new(self, self:viaMainland(travel, row))
    :addStep(self.inMiscellaniaCastleUpper, step)
    :addStep(self.onMiscellania, goUp)
end

---Routes the player to a step on Neitiznot.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function GloriousMemories:viaNeitiznot(step, owner)
  local row = owner or step
  local travel =
    NpcStep:new(self, "Travel to Neitiznot with Maria Gunnars on the northern Rellekka pier.", id.NPC.FRIS_R_FERRY_RELLIKKA, MARIA_RELLEKKA)
      :addTele()
  row:addSubSteps(travel)
  return ConditionalStep:new(self, self:viaMainland(travel, row)):addStep(self.onNeitiznot, step)
end

---Routes the player to a step on Jatizso.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function GloriousMemories:viaJatizso(step, owner)
  local row = owner or step
  local travel =
    NpcStep:new(self, "Travel to Jatizso with Mord Gunnars on the northern Rellekka pier.", id.NPC.FRIS_R_FERRYMAN_RELLEKKA, MORD_RELLEKKA)
      :addTele()
      :addDialogStep("Can you ferry me to Jatizso?")
  row:addSubSteps(travel)
  return ConditionalStep:new(self, self:viaMainland(travel, row)):addStep(self.onJatizso, step)
end

---Leads across the lake north of the Mountain Camp to the centre island, where the shining pool is.
---From the islands of the other friends, the way leads back to the mainland first.
---@param step Step
---@return ConditionalStep
function GloriousMemories:viaCentreIsland(step)
  local lake = ConditionalStep:new(self, self.enterCamp)
    :addStep(self.onCentreIsland, step)
    :addStep(self.onSecondIsland, self.plankStone)
    :addStep(self.onFirstIsland, self.vaultRocks)
    :addStep(self.needsPole, self.takePole)
    :addStep(self.needsPlank, self.takePlank)
    :addStep(self.pastCliffs, self.climbTree)
  return self:viaMainland(lake, self.climbTree)
end

function GloriousMemories:setupSteps()
  local function manniStep(text, ...) return NpcStep:new(self, text, MANNI_ID, MANNI, ...):addTele() end
  local function vargasStep(text, ...) return NpcStep:new(self, text, VARGAS_ID, VARGAS, ...) end
  local function mawnisStep(text, ...) return NpcStep:new(self, text, MAWNIS_ID, MAWNIS, ...):addDialogStep(MAWNIS_OPTION) end
  local function freygerdStep(text, ...) return NpcStep:new(self, text, FREYGERD_ID, FREYGERD, ...):addDialogStep(NIAL_OPTION) end
  local function brundtStep(text, ...) return NpcStep:new(self, text, BRUNDT_ID, BRUNDT, ...):addTele():addDialogStep(FEAST_OPTION) end

  -- Birthday feast
  self.talkToManni = manniStep("Talk to Manni the Reveller in the Rellekka longhall to start the quest."):addDialogStep("Accept Quest")
  self.inviteVargas = vargasStep("Talk to King Vargas in Miscellania castle.")
  self.backToManni = manniStep("Return to Manni the Reveller in the Rellekka longhall.")
  self.askBrundt = brundtStep(
    "Talk to Brundt the Chieftain in the Rellekka longhall until he gives you directions, watching two cutscenes.",
    self.freeSlot
  )
  self.getVargasDirections = vargasStep("Return to King Vargas in Miscellania castle and watch the cutscene.")
  self.talkToMawnis = mawnisStep("Talk to Mawnis Burowgar on Neitiznot, south of the bank, and watch the cutscene.")

  -- The yeti's lair
  local function lairStep(text, locId, coord)
    local step = LocStep:parent(self, text, locId, coord)
    step:addTele(Lodestones.FremennikProvince)
    return step
  end
  local function enterLairStep(text) return lairStep(text, id.Loc.GLOMEM_ICE_CAVE_MULTI, ICE_MOUND):addDialogStep("Yes.") end
  local function enterTunnelStep()
    return LocStep:new(self, "Run to the southern wall and enter the tunnel.", id.Loc.GLOMEM_ICE_CAVE_WALL_LOWER_ENTRANCE, CAVE_TUNNEL)
  end
  self.inspectTracks = lairStep(
    "Inspect the tracks in the north-west of the snowy Rellekka Hunter area. Lower your brightness if you can't see them.",
    id.Loc.GLOMEM_PRINT2_MULTI,
    TRACKS
  ):addCoords({ TRACKS })
  self.inspectMoundTracks =
    lairStep("Follow the tracks east and inspect the ones in front of the ice mound.", id.Loc.GLOMEM_PRINT1_MULTI, MOUND_TRACKS)
  self.digMound = lairStep("Dig through the ice mound.", id.Loc.GLOMEM_ICE_CAVE_MULTI, ICE_MOUND)
  self.enterLair = enterLairStep("Enter the ice cave.")
  self.enterTunnel = enterTunnelStep()
  self.killNial = NpcStep:new(self, "Kill Nial Swiftfling. He attacks with melee and ranged.", NIAL_ID, nil, self.nialLootSlots)
  self.lootNial = ObjStep:new(self, "Take all of Nial's items.", NIAL_LOOT, nil, self.nialLootSlots):setAllowMultiple()
  self.talkToFreygerd = freygerdStep("Talk to Freygerd near the west gate of Jatizso.")
  self.talkToGjuki = NpcStep:new(self, "Talk to King Gjuki Sorvott IV in the central building on Jatizso.", id.NPC.FRIS_R_KING, GJUKI)
    :addDialogStep("Talk about Freygerd and the new tax.")
  self.freygerdAgain = freygerdStep("Return to Freygerd near the west gate with Nial's throwing axe.", self.axe)
  self.mawnisAgrees = mawnisStep("Tell Mawnis Burowgar on Neitiznot the good news.")

  -- The king's cure
  self.climbTree = LocStep:new(
    self,
    "Climb the tall tree at the lake north of the Mountain Camp.",
    id.Loc.MDAUGHTER_LAKE_TREE,
    LAKE_TREE,
    self.pole,
    self.plank
  )
  self.enterCamp = LocStep:new(
    self,
    "Climb the rockslide into the Mountain Camp, east of the Fremennik Province lodestone (or use fairy ring AJR).",
    id.Loc.MDAUGHTER_ROCKSLIDE,
    ROCKSLIDE
  ):addTele(Lodestones.FremennikProvince)
  self.takePole = ObjStep:new(
    self,
    "Pick up the pole near the goats in the Mountain Camp. Don't take the broken pole by the lake, it doesn't work.",
    id.Obj.MDAUGHTER_STICK,
    POLE_SPAWN,
    self.freeSlot
  )
  self.takePlank =
    ObjStep:new(self, "Pick up the plank south of the goats in the Mountain Camp.", id.Obj.WOODPLANK, PLANK_SPAWN, self.freeSlot)
  self.climbTree:addSubSteps(self.enterCamp, self.takePole, self.takePlank)
  self.vaultRocks = LocStep:new(self, "Use the staff or pole on the clump of rocks.", id.Loc.MDAUGHTER_POLEROCKS, POLE_ROCKS, self.pole)
    :addIcon(id.Obj.MDAUGHTER_STICK)
  self.plankStone = LocStep:new(
    self,
    "Use the plank on the flat stone to cross to the centre island.",
    { id.Loc.MDAUGHTER_FLATSTONE1, id.Loc.MDAUGHTER_SHORT_PLANK_STONE1 },
    FLAT_STONE,
    self.plank
  ):addIcon(id.Obj.WOODPLANK)
  self.listenToPool = LocStep:new(
    self,
    "Listen to a shining pool next to the pile of rocks and talk to Asleif.",
    id.Loc.MDAUGHTER_SULPHAR_GAS,
    self.pileOfRocks:centre(),
    self.pouch:copy():setHighlightInInventory(false),
    self.freeSlot
  ):setMaxRange(POOL_RANGE)
  self.openPouch =
    DetailedStep:new(self, "Open the herb pouch with a free backpack space to take out a diamond root.", nil, self.pouch, self.freeSlot)
  self.standByRocks = DetailedStep:new(self, "Stand in the marked area next to the pile of rocks on the centre island.")
    :addHighlightZones(self.pileOfRocks)
  self.listenToPool:addSubSteps(self.standByRocks)
  self.fillVial = LocStep
    :new(self, "Use the vial on the spring that appeared on the rock near you.", id.Loc.GLOMEM_SPRING, SPRING, self.vial)
    :addIcon(id.Obj.VIAL_EMPTY)
  self.addIrit = DetailedStep:new(self, "Use the clean irit on the vial of mountain water.", nil, self.irit, self.vialOfWater)
    :addIcon(id.Obj.IRIT_LEAF)
  self.grindRoot = DetailedStep:new(self, "Grind the diamond root.", nil, self.root)
  self.grindRoot:addSubSteps(self.openPouch)
  self.enchantDust = DetailedStep:new(self, "Cast Lvl-4 Enchant on the diamond root dust.", nil, self.enchant)
    :addIcon(id.Obj.GLOMEM_DIAMOND_ROOT_DUST)
  self.addDust = DetailedStep
    :new(self, "Use the enchanted diamond root dust on the unfinished potion.", nil, self.enchantedDust, self.iritPotion)
    :addIcon(id.Obj.GLOMEM_DIAMOND_ROOT_MAGIC)
  self.killYeti = NpcStep:new(
    self,
    "The yeti hair is missing. Kill one of the yetis in Nial's ice cave and pick up the yeti hair it drops.",
    YETI_IDS,
    nil,
    self.freeSlot
  )
  self.addHair = DetailedStep
    :new(self, "Use the yeti hair on the unfinished potion to make the yeti curse cure.", nil, self.yetiHair, self.dustPotion)
    :addIcon(id.Obj.GLOMEM_YETI_HAIR)
  self.takeHair = ObjStep:new(self, "Pick up the yeti hair.", id.Obj.GLOMEM_YETI_HAIR, nil, self.freeSlot)
  self.addHair:addSubSteps(self.killYeti, self.takeHair)
  self.cureVargas = vargasStep("Give the yeti curse cure to King Vargas in Miscellania castle and watch the cutscene.", self.cure)
  self.brundtAgrees = brundtStep("Talk to Brundt the Chieftain in the Rellekka longhall.", self.rune)
  self.finishQuest = manniStep("Talk to Manni the Reveller in the longhall and watch the cutscene to finish the quest.", self.freeSlot)
  self.collectTome =
    manniStep("Talk to Manni the Reveller with a free backpack space to receive the tome of glorious deeds.", self.freeSlot)
  self.finishQuest:addSubSteps(self.collectTome)

  ---@param step Step The step inside the cave
  ---@param owner Step The step shown in the sidebar for the way there
  ---@param text string
  ---@return ConditionalStep
  local function viaIceCave(step, owner, text)
    local enter = enterLairStep(text)
    local leaveNialCave = self:leaveNialCaveStep("Leave Nial's cave through the tunnel.")
    owner:addSubSteps(enter, leaveNialCave)
    return ConditionalStep:new(self, self:viaMainland(enter, owner)):addStep(self.inNialCave, leaveNialCave):addStep(self.inIceCave, step)
  end
  local tunnelAgain = enterTunnelStep()
  self.lootNial:addSubSteps(tunnelAgain)
  local nialReclaim =
    viaIceCave(tunnelAgain, self.lootNial, "You lost one of Nial's items. Go back to where you killed him: enter the ice cave.")
  local hairReclaim = viaIceCave(self.killYeti, self.addHair, "You lost the yeti hair. Enter the ice cave to get another one from a yeti.")

  local freygerd = ConditionalStep:new(self, self:viaJatizso(self.talkToFreygerd))
    :addStep(self.freygerdHappy, self:viaNeitiznot(self.mawnisAgrees))
    :addStep(self.spokeToGjuki, self:viaJatizso(self.freygerdAgain))
    :addStep(self.askedGjuki, self:viaJatizso(self.talkToGjuki))

  local listen = ConditionalStep:new(self, self.standByRocks):addStep(self.byPileOfRocks, self.listenToPool)
  local cure = ConditionalStep:new(self, self:viaCentreIsland(listen))
    :addStep(self.dustPotion, self.addHair)
    :addStep(self.canAddDust, self.addDust)
    :addStep(self.canEnchantDust, self.enchantDust)
    :addStep(self.canGrindRoot, self.grindRoot)
    :addStep(self.rootInPouch, self.openPouch)
    :addStep(self.vialOfWater, self.addIrit)
    :addStep(self.spokeToAsleif, self:viaCentreIsland(self.fillVial))

  self.finishStage = self:viaMainland(self.finishQuest)
  self.tomeStage = self:viaMainland(self.collectTome, self.finishQuest)
  self.reconcile = ConditionalStep:new(self, freygerd)
    :addStep(self.brundtAgreed, self.finishStage)
    :addStep(self.yetiDroppedHair, self.takeHair)
    :addStep(self.lootNearby, self.lootNial)
    :addStep(self.cureReady, self:viaMiscellaniaCastle(self.cureVargas))
    :addStep(self.lostNialItem, nialReclaim)
    :addStep(self.othersAgreed, self:viaMainland(self.brundtAgrees))
    :addStep(self.missingHair, hairReclaim)
    :addStep(self.mawnisAgreed, cure)

  self.startStage = self:viaMainland(self.talkToManni)
  self.inviteStage = self:viaMiscellaniaCastle(self.inviteVargas)
  self.backToManniStage = self:viaMainland(self.backToManni)
  self.askBrundtStage = self:viaMainland(self.askBrundt)
  self.directionsStage = ConditionalStep:new(self, self:viaMiscellaniaCastle(self.getVargasDirections))
    :addStep(self.hasVargasDirections, self:viaNeitiznot(self.talkToMawnis))
  self.tracksStage = self:viaMainland(self.inspectTracks)
  self.moundTracksStage = self:viaMainland(self.inspectMoundTracks)
  self.digStage = self:viaMainland(self.digMound)
  self.lairStage = ConditionalStep:new(self, self:viaMainland(self.enterLair))
    :addStep(self.inNialCave, self.killNial)
    :addStep(self.inIceCave, self.enterTunnel)
end

---@return table<integer, Step>
function GloriousMemories:loadSteps()
  return {
    [0] = self.startStage,
    [3] = self.inviteStage,
    [6] = self.backToManniStage,
    [9] = self.askBrundtStage,
    [12] = self.askBrundtStage,
    [15] = self.askBrundtStage,
    [18] = self.askBrundtStage,
    [21] = self.directionsStage,
    [24] = self.tracksStage,
    [27] = self.moundTracksStage,
    [30] = self.digStage,
    [33] = self.lairStage,
    [36] = self.reconcile,
    [39] = self.finishStage,
    [42] = self.tomeStage,
  }
end

---@return Section[]
function GloriousMemories:getSections()
  return {
    Section:new(
      "Birthday feast",
      { self.talkToManni, self.inviteVargas, self.backToManni, self.askBrundt, self.getVargasDirections, self.talkToMawnis },
      { self.freeSlot }
    ),
    Section:new("The yeti's lair", {
      self.inspectTracks,
      self.inspectMoundTracks,
      self.digMound,
      self.enterLair,
      self.enterTunnel,
      self.killNial,
      self.lootNial,
      self.talkToFreygerd,
      self.talkToGjuki,
      self.freygerdAgain,
      self.mawnisAgrees,
    }, { self.nialLootSlots }, { self.combatGear }),
    Section:new("The king's cure", {
      self.climbTree,
      self.vaultRocks,
      self.plankStone,
      self.listenToPool,
      self.fillVial,
      self.addIrit,
      self.grindRoot,
      self.enchantDust,
      self.addDust,
      self.addHair,
      self.cureVargas,
      self.brundtAgrees,
      self.finishQuest,
    }, { self.irit, self.vial, self.plank, self.pole, self.freeSlot, self.standardSpells, table.unpack(self.enchantRunes) }),
  }
end

---@return Reward[]
function GloriousMemories:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.MAGIC, 10000),
    Reward:experience(SkillType.HERBLORE, 5000),
    Reward:new("3 x 5,000 XP, each in Attack, Strength, Constitution, Defence or Ranged (your choice)", "EXPERIENCE"),
    Reward:item("Unfinished astral rune, which Baba Yaga trades for a prophecy tablet and an antique lamp", 1, id.Obj.GLOMEM_RUNE),
  }
end

return GloriousMemories
