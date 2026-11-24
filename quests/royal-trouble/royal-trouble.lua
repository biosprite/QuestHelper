-- To reset:
-- !setvar ROYAL_QUEST 0
-- !setvar ROYAL_MISC 0
-- !setvar ROYAL_ETC 0
-- !setvar ROYAL_MISC_VILLAGERS_ABOUTTHEFTS 0
-- !setvar ROYAL_ETC_VILLAGERS_ABOUTTHEFTS 0
-- !setvar ROYAL_MISC_USEDMININGPROP 0
-- !setvar ROYAL_LIFTSTAGE 0
-- !setvar ROYAL_COALINENGINE 0
-- !setvar ROYAL_MISC_ROPELOC 0
-- !setvar ROYAL_MISC_NUMBEROFCHAPTERS 0
-- !setvar GLOMEM_BASEVAR 0
--
-- Setup: Throne of Miscellania finished, married to Astrid
-- !setvar MISC_QUEST 100
-- !setvar MISC_VARBIT_1 1375469568
-- !setvar MISC_VARBIT_2 1879058192
-- !setvar MISC_VARBIT_3 -1073798622
-- !setvar MISC_VARBIT_4 8388608

local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local Settings = require("src/core/settings")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPCs
local VARGAS = wp(2503, 3860, 1)
local GHRIM = wp(2499, 3857, 1)
local ASTRID = wp(2502, 3867, 1)
local SIGRID = wp(2613, 3875, 1)
local RELLEKKA_SAILOR = wp(2629, 3693, 0)
local MISCELLANIA_SAILOR = wp(2578, 3845, 0)
local GUNNHILD = wp(2527, 3855, 0)
local MATILDA = wp(2606, 3869, 0)
local DONAL = wp(2528, 10257, 0)
local ARMOD = wp(2572, 10277, 0)
local SEA_SNAKE = wp(2615, 10280, 0)
local ETCETERIA_GUARD = wp(2619, 3865, 0)

-- Locations
local NORTH_STAIRS_BOTTOM = wp(2505, 3871, 0)
local NORTH_STAIRS_TOP = wp(2505, 3871, 1)
local ETCETERIA_STAIRS_BOTTOM = wp(2613, 3867, 0)
local ETCETERIA_STAIRS_TOP = wp(2614, 3867, 1)
local DUNGEON_LADDER = wp(2509, 3846, 0)
local DUNGEON_LADDER_UP = wp(2509, 10246, 0)
local CREVICE = wp(2505, 10281, 0)
local PULLEY_CRATE = wp(2504, 10285, 0)
local BEAM_CRATE = wp(2504, 10284, 0)
local ROPE_CRATE = wp(2506, 10289, 0)
local SCAFFOLD = wp(2508, 10286, 0)
local ENGINE_PLATFORM = wp(2508, 10287, 0)
local LIFT_PLATFORM = wp(2508, 10288, 0)
local COAL_ROCK = wp(2507, 10284, 0)
local PLANK_TUNNEL = wp(2511, 10287, 1)
local TUNNEL_EXIT = wp(2514, 10290, 0)
local ROPE_SWING = wp(2540, 10299, 0)
local TEENS_CREVICE = wp(2585, 10260, 0)
local SEA_SNAKE_CREVICE = wp(2617, 10272, 0)
local SEA_SNAKE_EXIT = wp(2617, 10273, 0)
local ESCAPE_ROPE = wp(2618, 10265, 0)

local VARGAS_ID = id.NPC.MISC_KING_VARGAS
local GHRIM_ID = id.NPC.MISC_ADVISOR_GHRIM
local SIGRID_ID = id.NPC.MISC_QUEEN_SIGRID
local SEA_SNAKE_ID = id.NPC.ROYAL_SEA_SNAKE_MOTHER_SMALLER

local MISCELLANIA_STAIRS_UP = id.Loc.SPIRALSTAIRS_WOODEN
local MISCELLANIA_STAIRS_DOWN = { id.Loc.SPIRALSTAIRSMIDDLE_WOODEN, id.Loc.SPIRALSTAIRSTOP_WOODEN }
local MISCELLANIA_TOP_STAIRS_DOWN = { id.Loc.SPIRALSTAIRSMIDDLE_WOODEN, id.Loc.SPIRALSTAIRSMIDDLE, id.Loc.SPIRALSTAIRSTOP_WOODEN }
local SCAFFOLD_ID = id.Loc.ROYAL_SIDE_SCAFFOLD_MULTILOC

local ENGINE_COAL = 5 -- the engine takes five coal before it runs
local FREE_SLOTS = 1 -- for the scroll from Vargas and the letter from Sigrid
local LAMP_SLOTS = 2 -- for the three experience lamps Vargas hands out, the letter he takes frees the third
local ROPES_NEEDED = 2 -- one for the scaffolding, one for the rope swing
local PULLEY_BEAMS_NEEDED = 3 -- one for the scaffolding, one made longer, one for the scaffolding again
local BEAMS_NEEDED = 3 -- two to lengthen a pulley beam, one for the platform

-- The small rocks across the river, crossed with the plank from east to west
local STEPPING_ROCK_TILES = { { 2548, 10288 }, { 2545, 10287 }, { 2542, 10287 }, { 2539, 10286 } }

-- The steam vents between the third and fourth fire, which hurt when walked over
local STEAM_VENTS = {
  wp(2549, 10265, 0),
  wp(2551, 10268, 0),
  wp(2551, 10273, 0),
  wp(2552, 10268, 0),
  wp(2552, 10273, 0),
  wp(2553, 10270, 0),
  wp(2554, 10267, 0),
  wp(2554, 10272, 0),
  wp(2555, 10266, 0),
  wp(2556, 10271, 0),
}

-- The fire remains along the tunnel, each with a page of the burnt diary.
local FIRES = {
  { loc = id.Loc.ROYAL_FIRE_REMAINS1, coord = wp(2555, 10295, 0) },
  { loc = id.Loc.ROYAL_FIRE_REMAINS2, coord = wp(2534, 10281, 0) },
  { loc = id.Loc.ROYAL_FIRE_REMAINS3, coord = wp(2555, 10279, 0) },
  { loc = id.Loc.ROYAL_FIRE_REMAINS4, coord = wp(2548, 10261, 0) },
  { loc = id.Loc.ROYAL_FIRE_REMAINS5, coord = wp(2573, 10246, 0) },
}

---@class RoyalTrouble: QuestHelper
local RoyalTrouble = QuestHelper:new("Royal Trouble", "ROYAL_TROUBLE")

function RoyalTrouble:setupZones()
  self.islands = Zone:new(wp(2491, 3835, 0), wp(2627, 3904, 0))
  self.miscellaniaCastleUpper = Zone:new(wp(2497, 3843, 1), wp(2524, 3877, 1))
  self.miscellaniaCastleTop = { Zone:new(wp(2497, 3843, 2), wp(2524, 3877, 2)), Zone:new(wp(2497, 3843, 3), wp(2524, 3877, 3)) }
  self.etceteriaCastleUpper = Zone:new(wp(2597, 3862, 1), wp(2619, 3888, 1))
  self.dungeon = { Zone:new(wp(2494, 10240, 0), wp(2625, 10304, 0)), Zone:new(wp(2494, 10240, 1), wp(2625, 10304, 1)) }
  self.liftRoom = Zone:new(wp(2501, 10282, 0), wp(2509, 10291, 0))
  -- Where the lift comes up, with the plank
  self.plankRoom = Zone:new(wp(2508, 10282, 1), wp(2512, 10293, 1))
  -- The tunnel up to the rope swing
  self.tunnelStart = Zone:new(wp(2509, 10290, 0), wp(2540, 10301, 0))
  -- From the rope swing to the stepping rocks, with the first fire
  self.tunnelMiddle = { Zone:new(wp(2540, 10292, 0), wp(2557, 10301, 0)), Zone:new(wp(2549, 10286, 0), wp(2557, 10291, 0)) }
  -- Past the stepping rocks, with the other four fires
  self.tunnelEnd = {
    Zone:new(wp(2540, 10242, 0), wp(2561, 10285, 0)),
    Zone:new(wp(2562, 10242, 0), wp(2590, 10260, 0)),
    Zone:new(wp(2529, 10275, 0), wp(2539, 10288, 0)),
  }
  -- On the stepping rocks: the stretch east of each rock after the first, up to the rock before it
  self.steppingRocks = {}
  for rock = 2, #STEPPING_ROCK_TILES do
    local x, before = STEPPING_ROCK_TILES[rock][1], STEPPING_ROCK_TILES[rock - 1][1]
    self.steppingRocks[rock] = Zone:new(wp(x + 1, 10285, 0), wp(before, 10289, 0))
  end
  -- Behind the crevice, where the teenagers are
  self.teensCave = {
    Zone:new(wp(2561, 10261, 0), wp(2607, 10300, 0)),
    Zone:new(wp(2608, 10244, 0), wp(2622, 10271, 0)),
    Zone:new(wp(2591, 10240, 0), wp(2607, 10260, 0)),
  }
  self.seaSnakeLair = Zone:new(wp(2608, 10272, 0), wp(2622, 10290, 0))
end

function RoyalTrouble:setupRequirements()
  self.coal = ItemRequirement:new("Coal", id.Obj.COAL, ENGINE_COAL)
    :setHighlightInInventory(true)
    :setObtainableDuringQuest()
    :setNote("Can be mined from the rock in the lift cavern with 20 Mining.")
  self.ropes =
    ItemRequirement:new("Rope", id.Obj.ROPE, ROPES_NEEDED):setObtainableDuringQuest():setNote("There's a crate of rope in the lift cavern.")
  self.itemReqs = { self.coal, self.ropes }

  self.combatGear = Requirement:new("Combat gear and food for the Giant Sea Snake (level 63)")
  self.antipoison = Requirement:new("Antipoison potions")
  self.prayer = Requirement:new("43 Prayer for the protection prayers")
  self.teleport = Requirement:new("Ring of wealth, ring of fortune or Luck of the Dwarves to teleport to Miscellania")
  self.itemRecs = { self.combatGear, self.antipoison, self.prayer, self.teleport }

  self.skillReqs = { SkillRequirement:new(SkillType.AGILITY, 40, true), SkillRequirement:new(SkillType.SLAYER, 40, true) }

  self.freeSlot = FreeInventorySlotRequirement:new(FREE_SLOTS)
  self.lampSlots = FreeInventorySlotRequirement:new(LAMP_SLOTS)
  self.prop = ItemRequirement:new("Mining prop", id.Obj.ROYAL_MINING_PROP):setHighlightInInventory(true)
  self.pulleyBeam = ItemRequirement:new("Pulley beam", id.Obj.ROYAL_PLANK_PULLEY):setHighlightInInventory(true)
  self.longPulleyBeam = ItemRequirement:new("Long pulley beam", id.Obj.ROYAL_PLANK_PULLEY_LONG):setHighlightInInventory(true)
  self.longerPulleyBeam = ItemRequirement:new("Longer pulley beam", id.Obj.ROYAL_PLANK_PULLEY_LONGER):setHighlightInInventory(true)
  self.beam = ItemRequirement:new("Beam", id.Obj.ROYAL_BEAM):setHighlightInInventory(true)
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):setHighlightInInventory(true)
  self.swingRope = ItemRequirement:new("Rope", id.Obj.ROPE)
  self.oneCoal = ItemRequirement:new("Coal", id.Obj.COAL):setHighlightInInventory(true)
  self.engine = ItemRequirement:new("Engine", id.Obj.ROYAL_COAL_ENGINE):setHighlightInInventory(true)
  self.allPulleyBeams = ItemRequirement:new("Pulley beam", id.Obj.ROYAL_PLANK_PULLEY, PULLEY_BEAMS_NEEDED)
  self.allBeams = ItemRequirement:new("Beam", id.Obj.ROYAL_BEAM, BEAMS_NEEDED)
  self.plank = ItemRequirement:new("Plank", id.Obj.WOODPLANK):setHighlightInInventory(true)
  self.carriedPlank = ItemRequirement:new("Plank", id.Obj.WOODPLANK)
  self.diary = ItemRequirement:new("Burnt diary", id.Obj.ROYAL_DIARY5):setHighlightInInventory(true)
  self.box = ItemRequirement:new("Heavy box", id.Obj.ROYAL_BOX)
  self.letter = ItemRequirement:new("Letter", id.Obj.ROYAL_LETTER)
  self.scroll = ItemRequirement:new("Scroll", id.Obj.ROYAL_OFFICIAL_SCROLL)

  self.onIslands = ZoneRequirement:new(self.islands)
  self.inMiscellaniaCastleUpper = ZoneRequirement:new(self.miscellaniaCastleUpper)
  self.inMiscellaniaCastleTop = ZoneRequirement:new(self.miscellaniaCastleTop)
  self.inEtceteriaCastleUpper = ZoneRequirement:new(self.etceteriaCastleUpper)
  self.inDungeon = ZoneRequirement:new(self.dungeon)
  self.inLiftRoom = ZoneRequirement:new(self.liftRoom)
  self.inPlankRoom = ZoneRequirement:new(self.plankRoom)
  self.inTunnelStart = ZoneRequirement:new(self.tunnelStart)
  self.inTunnelMiddle = ZoneRequirement:new(self.tunnelMiddle)
  self.inTunnelEnd = ZoneRequirement:new(self.tunnelEnd)
  self.beforeRock = {}
  for rock, zone in pairs(self.steppingRocks) do
    self.beforeRock[rock] = ZoneRequirement:new(zone)
  end
  self.inTeensCave = ZoneRequirement:new(self.teensCave)
  self.inSeaSnakeLair = ZoneRequirement:new(self.seaSnakeLair)
  self.boxOnGround = GroundItemRequirement:new(id.Obj.ROYAL_BOX)

  -- ROYAL_MISC follows the investigation on Miscellania, ROYAL_ETC the one on Etceteria
  local function miscAt(value) return VarRequirement:new("ROYAL_MISC", value, ">=") end
  self.investigating = miscAt(10)
  self.reportedToVargas = miscAt(20)
  self.talkedToGhrim = miscAt(30)
  self.talkedToSailor = miscAt(40)
  self.gotScroll = miscAt(50)
  self.showedScroll = miscAt(60)
  self.talkedToDonal = miscAt(80)
  self.readDiaryDone = miscAt(100)
  self.talkedToTeens = miscAt(110)
  self.killedSeaSnake = miscAt(120)
  self.talkedToGunnhild = VarRequirement:new("ROYAL_MISC_VILLAGERS_ABOUTTHEFTS", 1, ">=")
  self.talkedToSigrid = VarRequirement:new("ROYAL_ETC", 10, ">=")
  self.talkedToMatilda = VarRequirement:new("ROYAL_ETC_VILLAGERS_ABOUTTHEFTS", 1, ">=")
  self.reportedToSigrid = Logic.OR(VarRequirement:new("ROYAL_ETC", 20, ">="), self.reportedToVargas)
  self.toldSigridAboutSnake = VarRequirement:new("ROYAL_ETC", 40, ">=")
  self.usedProp = VarRequirement:new("ROYAL_MISC_USEDMININGPROP", 1)

  -- ROYAL_LIFTSTAGE counts the repairs: pulley beam, longer pulley beam, pulley beam, rope, beam, engine
  local function liftAt(value) return VarRequirement:new("ROYAL_LIFTSTAGE", value, "==") end
  self.coalInEngine = VarCountRequirement:new("Coal in the engine", "ROYAL_COALINENGINE", ENGINE_COAL)
  -- The coal carried fills what the engine still needs
  ---@type Requirement[]
  local enoughCoal = { self.coalInEngine }
  for inEngine = 0, ENGINE_COAL - 1 do
    enoughCoal[#enoughCoal + 1] =
      Logic.AND(VarRequirement:new("ROYAL_COALINENGINE", inEngine, "=="), ItemRequirement:new("Coal", id.Obj.COAL, ENGINE_COAL - inEngine))
  end
  self.enoughCoal = Logic.OR(table.unpack(enoughCoal))
  self.liftStages = {}
  for stage = 1, 6 do
    self.liftStages[stage] = liftAt(stage)
  end
  -- an engine placed with its coal in it goes straight from stage 5 to 7
  self.liftRepaired = VarRequirement:new("ROYAL_LIFTSTAGE", 7, ">=")
  self.ropeAttached = VarRequirement:new("ROYAL_MISC_ROPELOC", 1)
  self.hasSwingRope = Logic.OR(self.rope, self.ropeAttached)
  self.diaryPages = VarCountRequirement:new("Diary pages", "ROYAL_MISC_NUMBEROFCHAPTERS", #FIRES)
  self.pagesFound = {}
  for page = 1, #FIRES do
    self.pagesFound[page] = VarRequirement:new("ROYAL_MISC_NUMBEROFCHAPTERS", page, ">=")
  end

  self.lostScroll = Logic.AND(self.gotScroll, Logic.NOT(self.showedScroll), Logic.NOT(self.scroll))
  self.boxLeftInLair = Logic.AND(self.inSeaSnakeLair, Logic.NOT(self.box), self.boxOnGround)
  self.lostBox = Logic.AND(self.killedSeaSnake, Logic.NOT(self.toldSigridAboutSnake), Logic.NOT(self.inDungeon), Logic.NOT(self.box))
end

---@return Requirement[]
function RoyalTrouble:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function RoyalTrouble:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function RoyalTrouble:getSkillRequirements() return self.skillReqs end

---@return CombatEncounter[]
function RoyalTrouble:getCombatRequirements() return { Combat:new("Giant Sea Snake", SEA_SNAKE_ID, 63) } end

---Picks the step for wherever the player is above ground. The destination is one of the three given steps.
---@param owner Step The step shown in the sidebar for the route
---@param miscUpper Step
---@param etcUpper Step
---@param islands Step
---@return ConditionalStep
function RoyalTrouble:route(owner, miscUpper, etcUpper, islands)
  local travel = NpcStep:new(
    self,
    "Travel to Miscellania: take the longboat from the sailor in Rellekka, use fairy ring CIP or teleport with a ring of wealth.",
    id.NPC.VIKING_SAILOR,
    RELLEKKA_SAILOR
  )
  local goDownTop = LocStep:new(self, "Go down the stairs in Miscellania castle.", MISCELLANIA_TOP_STAIRS_DOWN)
    :addDialogStep("Climb down the stairs.")
  for _, step in ipairs({ travel, goDownTop, miscUpper, etcUpper, islands }) do
    if step ~= owner then owner:addSubSteps(step) end
  end

  return ConditionalStep:new(self, travel)
    :addStep(self.inMiscellaniaCastleUpper, miscUpper)
    :addStep(self.inMiscellaniaCastleTop, goDownTop)
    :addStep(self.inEtceteriaCastleUpper, etcUpper)
    :addStep(self.onIslands, islands)
end

---@return Step
function RoyalTrouble:goDownEtceteriaStep()
  return LocStep:new(self, "Go down the stairs in Etceteria castle.", id.Loc.SPIRALSTAIRSTOP, ETCETERIA_STAIRS_TOP)
end

---@return Step
function RoyalTrouble:goDownMiscellaniaStep()
  return LocStep:new(self, "Go down the northern stairs in Miscellania castle.", MISCELLANIA_STAIRS_DOWN, NORTH_STAIRS_TOP)
    :addCoords({ NORTH_STAIRS_TOP })
    :addDialogStep("Climb down the stairs.")
end

---@return Step
function RoyalTrouble:goUpMiscellaniaStep()
  return LocStep:new(self, "Go up the northern stairs in Miscellania castle.", MISCELLANIA_STAIRS_UP, NORTH_STAIRS_BOTTOM)
    :addCoords({ NORTH_STAIRS_BOTTOM })
end

---Routes the player to a step on the upper floor of Miscellania castle.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function RoyalTrouble:viaMiscellaniaCastle(step, owner)
  return self:route(owner or step, step, self:goDownEtceteriaStep(), self:goUpMiscellaniaStep())
end

---Routes the player to a step on the upper floor of Etceteria castle.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function RoyalTrouble:viaEtceteriaCastle(step, owner)
  local goUp = LocStep
    :new(self, "Go up the stairs in Etceteria castle, on the eastern island.", id.Loc.SPIRALSTAIRS, ETCETERIA_STAIRS_BOTTOM)
    :addCoords({ ETCETERIA_STAIRS_BOTTOM })
  return self:route(owner or step, self:goDownMiscellaniaStep(), step, goUp)
end

---Routes the player to a step outside, somewhere on the islands.
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function RoyalTrouble:viaIslands(step, owner)
  return self:route(owner or step, self:goDownMiscellaniaStep(), self:goDownEtceteriaStep(), step)
end

---The lift is repaired in a fixed order. All parts are gathered from the crates in the room first;
---after that, each repair sends you to the crate for a part you no longer carry.
---@return ConditionalStep
function RoyalTrouble:buildLift()
  local stage = self.liftStages
  local placedEngine = ConditionalStep:new(self, self.mineCoal):addStep(self.enoughCoal, self.fillPlacedEngine)
  local engine = ConditionalStep:new(self, self.pickUpEngine)
    :addStep(Logic.AND(self.engine, self.coalInEngine), self.placeEngine)
    :addStep(Logic.AND(self.engine, self.enoughCoal), self.fillEngine)
    :addStep(self.engine, self.mineCoal)
  -- the beam crate is the closer one coming in from the crevice
  local gather = ConditionalStep:new(self, self.usePulley)
    :addStep(Logic.NOT(self.allBeams), self.takeBeam)
    :addStep(Logic.NOT(self.allPulleyBeams), self.takePulleyBeam)
    :addStep(Logic.NOT(self.ropes), self.takeRope)
    :addStep(Logic.NOT(self.engine), self.pickUpEngine)

  return ConditionalStep:new(self, gather)
    :addStep(self.liftRepaired, ConditionalStep:new(self, self.useLift):addStep(Logic.NOT(self.hasSwingRope), self.takeRope))
    :addStep(stage[6], placedEngine)
    :addStep(stage[5], engine)
    :addStep(Logic.AND(stage[4], self.beam), self.useBeamOnPlatform)
    :addStep(stage[4], self.takeBeam)
    :addStep(Logic.AND(stage[3], self.rope), self.useRope)
    :addStep(stage[3], self.takeRope)
    :addStep(Logic.AND(stage[2], self.pulleyBeam), self.usePulleyAgain)
    :addStep(stage[2], self.takePulleyBeam)
    :addStep(Logic.AND(stage[1], self.longerPulleyBeam), self.useLongerPulley)
    :addStep(Logic.AND(stage[1], self.longPulleyBeam, self.beam), self.makeLongerPulley)
    :addStep(Logic.AND(stage[1], self.pulleyBeam, self.beam), self.makeLongPulley)
    :addStep(Logic.AND(stage[1], Logic.OR(self.pulleyBeam, self.longPulleyBeam)), self.takeBeam)
    :addStep(stage[1], self.takePulleyBeam)
end

---Marks the rock west of the player, the next one to use the plank on.
---@return ConditionalStep
function RoyalTrouble:crossSteppingRocks()
  local rocks = ConditionalStep:new(self, self.crossRock[2])
  for rock = 3, #self.crossRock do
    rocks:addStep(self.beforeRock[rock], self.crossRock[rock])
  end
  return rocks
end

---@return ConditionalStep
function RoyalTrouble:buildDiary()
  local fires = ConditionalStep:new(self, self.searchFires[1])
  for page = #FIRES - 1, 1, -1 do
    fires:addStep(self.pagesFound[page], self.searchFires[page + 1])
  end
  return fires
end

function RoyalTrouble:setupSteps()
  -- Getting started
  self.talkToGhrim = NpcStep:new(self, "Talk to Advisor Ghrim in Miscellania castle.", GHRIM_ID, GHRIM)
    :addDialogStep("Has anything been happening in the kingdom recently?", "Accept Quest")
  self.talkToAstrid =
    NpcStep:new(self, "Talk to Princess Astrid in Miscellania castle and watch the cutscene.", id.NPC.MISC_PRINCESS_ASTRID, ASTRID)
  self.talkToVargas = NpcStep:new(self, "Talk to King Vargas in Miscellania castle.", VARGAS_ID, VARGAS)
    :addDialogStep("Right away, Your Majesty")
  self.talkToGunnhild = NpcStep:new(self, "Talk to Gardener Gunnhild at the flax patch east of the castle.", id.NPC.MISC_GARDENER, GUNNHILD)
    :addDialogStep("Royal Trouble.")
  self.talkToSigrid = NpcStep:new(self, "Talk to Queen Sigrid in Etceteria castle.", SIGRID_ID, SIGRID)
    :addDialogStep("Of course, it's my duty.")
  self.talkToMatilda = NpcStep:new(self, "Talk to Matilda in the Etceteria castle courtyard.", id.NPC.MISC_ETC_WOMAN_2, MATILDA)
  self.talkToSigridAgain = NpcStep:new(self, "Talk to Queen Sigrid again.", SIGRID_ID, SIGRID):addDialogStep("I suppose so...")
  self.reportToVargas = NpcStep:new(self, "Report back to King Vargas.", VARGAS_ID, VARGAS)
  self.talkToGhrimAgain = NpcStep:new(self, "Talk to Advisor Ghrim.", GHRIM_ID, GHRIM):addDialogStep("King Vargas asked me to talk to you.")
  self.talkToSailor = NpcStep:new(
    self,
    "Talk to the Sailor on the Miscellania docks. Be careful not to travel to Rellekka.",
    id.NPC.MISC_SAILOR,
    MISCELLANIA_SAILOR
  ):addDialogStep("I'm looking for a sailor...")
  self.getScroll = NpcStep:new(self, "Talk to King Vargas for a scroll to show the dungeon guard.", VARGAS_ID, VARGAS, self.freeSlot)
  self.getNewScroll = NpcStep:new(self, "You lost the scroll. Talk to King Vargas for another one.", VARGAS_ID, VARGAS, self.freeSlot)

  -- Miscellania dungeons
  self.enterDungeon = LocStep:new(
    self,
    "Gear up for the final fight, ideally with 8 free backpack spaces, then climb down the ladder in the south of the Miscellania castle courtyard.",
    id.Loc.ROYAL_LADDER_DOWN,
    DUNGEON_LADDER
  )
  self.talkToDonal = NpcStep:new(self, "Talk to Donal in the bar east of the ladder.", id.NPC.ROYAL_DWARF_DRUNK, DONAL)
    :addDialogStep("Of course. Dealing with monsters is what I do best!")
  self.useProp = LocStep:new(self, "Use the mining prop on the crevice to the north.", id.Loc.ROYAL_CAVEWALL_CRACK, CREVICE, self.prop)
    :addIcon(id.Obj.ROYAL_MINING_PROP)
  self.enterCrevice = LocStep:new(self, "Go through the crevice.", id.Loc.ROYAL_CAVEWALL_CRACK, CREVICE)

  -- Fixing the lift
  self.takePulleyBeam = LocStep:new(self, "Take a pulley beam from the crate.", id.Loc.ROYAL_CRATE_PLANKSPLUSPULLEYS, PULLEY_CRATE)
  self.takeBeam = LocStep:new(self, "Take a beam from the crate.", id.Loc.ROYAL_CRATE_PLANKS, BEAM_CRATE)
  self.takeRope = LocStep:new(self, "Take a rope from the crate.", id.Loc.ROYAL_CRATE_ROPE, ROPE_CRATE)
  self.pickUpEngine =
    ObjStep:new(self, "Pick up the engine. If you can't, leave the dungeon and come back, or use area loot.", id.Obj.ROYAL_COAL_ENGINE)
  self.gatherParts = Step:new(self, "Take 3 pulley beams, 3 beams and 2 ropes from the crates, and pick up the engine.")
  self.gatherParts:addSubSteps(self.takePulleyBeam, self.takeBeam, self.takeRope, self.pickUpEngine)
  self.usePulley = LocStep:parent(self, "Use a pulley beam on the broken scaffolding.", SCAFFOLD_ID, SCAFFOLD, self.pulleyBeam)
    :addIcon(id.Obj.ROYAL_PLANK_PULLEY)
  self.makeLongPulley = DetailedStep:new(self, "Use a beam on a pulley beam for a long pulley beam.", nil, self.beam, self.pulleyBeam)
  self.makeLongerPulley =
    DetailedStep:new(self, "Use another beam on the long pulley beam for a longer pulley beam.", nil, self.beam, self.longPulleyBeam)
  self.makeLongPulley:addSubSteps(self.makeLongerPulley)
  self.useLongerPulley = LocStep
    :parent(self, "Use the longer pulley beam on the scaffolding.", SCAFFOLD_ID, SCAFFOLD, self.longerPulleyBeam)
    :addIcon(id.Obj.ROYAL_PLANK_PULLEY_LONGER)
  self.usePulleyAgain = LocStep:parent(self, "Use your last pulley beam on the scaffolding.", SCAFFOLD_ID, SCAFFOLD, self.pulleyBeam)
    :addIcon(id.Obj.ROYAL_PLANK_PULLEY)
  self.useRope = LocStep:parent(self, "Use a rope on the scaffolding.", SCAFFOLD_ID, SCAFFOLD, self.rope):addIcon(id.Obj.ROPE)
  self.useBeamOnPlatform =
    LocStep:parent(self, "Use a beam on the platform on the north side.", id.Loc.ROYAL_LIFT_PLATFORM_MULTILOC, LIFT_PLATFORM, self.beam)
      :addIcon(id.Obj.ROYAL_BEAM)
  self.fillEngine = DetailedStep:new(self, "Add 5 coal to the engine.", nil, self.engine, self.oneCoal, self.coalInEngine)
  self.fillPlacedEngine = LocStep:parent(
    self,
    "Add 5 coal to the engine on the engine platform.",
    id.Loc.ROYAL_ENGINE_PLATFORM_MULTILOC,
    ENGINE_PLATFORM,
    self.oneCoal,
    self.coalInEngine
  ):addIcon(id.Obj.COAL)
  self.fillEngine:addSubSteps(self.fillPlacedEngine)
  self.mineCoal = LocStep:new(
    self,
    "Mine 5 coal for the engine from the rock in the cavern.",
    id.Loc.MINING_ROCK_COAL_SMALL_BROWN_02,
    COAL_ROCK,
    self.coal
  )
  self.fillEngine:addSubSteps(self.mineCoal)
  self.placeEngine = LocStep:parent(
    self,
    "Use the engine on the engine platform in the middle.",
    id.Loc.ROYAL_ENGINE_PLATFORM_MULTILOC,
    ENGINE_PLATFORM,
    self.engine
  ):addIcon(id.Obj.ROYAL_COAL_ENGINE)
  self.useLift = LocStep:parent(self, "Take the lift up.", id.Loc.ROYAL_LIFT_PLATFORM_MULTILOC, LIFT_PLATFORM, self.swingRope)

  -- Exploring the tunnel
  self.takePlank = ObjStep:new(self, "Pick up the plank.", id.Obj.WOODPLANK)
  self.enterTunnel = LocStep:new(self, "Enter the tunnel.", id.Loc.ROYAL_SMALL_CAVE, PLANK_TUNNEL, self.carriedPlank)
  self.goBackForPlank = LocStep:new(self, "Go back through the tunnel for the plank.", id.Loc.ROYAL_SMALL_CAVE_EXIT, TUNNEL_EXIT)
  self.takePlank:addSubSteps(self.goBackForPlank)
  self.attachRope = LocStep:parent(
    self,
    "Use the rope on the northern end of the rock over the river.",
    id.Loc.ROYAL_ROPESWING_MULTILOC,
    ROPE_SWING,
    self.rope,
    self.carriedPlank
  ):addIcon(id.Obj.ROPE)
  self.swing = LocStep:parent(self, "Swing across the river.", id.Loc.ROYAL_ROPESWING_MULTILOC, ROPE_SWING, self.carriedPlank)
  -- the vents in the warning colour setting, as it is when the quest loads
  local warning = Settings.get("warningColour") >> 8
  local unsafe = { colour = warning, fill = warning, lineWidth = 2, blocksRoute = true }
  self.searchFires = {}
  for page, fire in ipairs(FIRES) do
    self.searchFires[page] =
      LocStep:new(self, "Search the fire remains for a page of the burnt diary.", fire.loc, fire.coord, self.diaryPages)
    if page >= 4 then self.searchFires[page]:addTiles(STEAM_VENTS, unsafe) end
  end
  self.searchFirstFire = self.searchFires[1]
  -- One step per rock, so only the next rock is marked
  self.crossRock = {}
  for rock, tile in ipairs(STEPPING_ROCK_TILES) do
    local coord = wp(tile[1], tile[2], 0)
    self.crossRock[rock] = LocStep:new(
      self,
      "Use the plank on the small rocks to cross them, again on each rock until you're across.",
      id.Loc.ROYAL_INVISIBLE_PUDDLETRAP,
      coord,
      self.plank
    )
      :addCoords({ coord })
      :addIcon(id.Obj.WOODPLANK)
  end
  self.crossRocks = self.crossRock[1]
  self.crossRocks:addSubSteps(table.unpack(self.crossRock, 2))
  self.searchOtherFires = Step:new(
    self,
    "Search the other fire remains along the tunnel for the rest of the diary. The steam vents hurt; run or Surge across them."
  )
  self.searchOtherFires:addSubSteps(table.unpack(self.searchFires, 2))
  self.readDiary = DetailedStep:new(self, "Read the burnt diary.", nil, self.diary)
  self.pickUpDiary = ObjStep:new(self, "Pick up the burnt diary you dropped.", id.Obj.ROYAL_DIARY5)
  self.readDiary:addSubSteps(self.pickUpDiary)
  self.enterTeensCave =
    LocStep:new(self, "Squeeze through the crevice at the end of the tunnel.", id.Loc.ROYAL_CAVEWALL_CRACK_FREMENNIKS_IN, TEENS_CREVICE)

  -- Final fight
  self.talkToTeens = NpcStep:new(self, "After the cutscene, finish the dialogue with the teenagers.", id.NPC.ROYAL_FREMENNIK_TEEN3, ARMOD)
  self.enterLair = LocStep:new(
    self,
    "Continue down the tunnel and squeeze through the crevice.",
    id.Loc.ROYAL_CAVEWALL_CRACK_SEASNAKE_IN,
    SEA_SNAKE_CREVICE
  )
  self.killSeaSnake =
    NpcStep:new(self, "Kill the Giant Sea Snake. It uses ranged attacks from a distance and can poison you.", SEA_SNAKE_ID, SEA_SNAKE)
  self.pickUpBox = ObjStep:new(self, "Pick up the heavy box.", id.Obj.ROYAL_BOX)
  self.leaveLair = LocStep:new(self, "Go back through the crevice.", id.Loc.ROYAL_CAVEWALL_CRACK_SEASNAKE_OUT, SEA_SNAKE_EXIT)
  self.climbRope = LocStep:parent(self, "Climb the rope a guard drops down for you.", id.Loc.ROYAL_LIGHT_EXIT_MULTILOC, ESCAPE_ROPE)
  self.leaveCave = Step:new(self, "Go back through the crevice and climb the rope a guard drops down for you.")
  self.climbLadder = LocStep:new(self, "Climb up the ladder by Donal's bar.", id.Loc.ROYAL_LADDERUP, DUNGEON_LADDER_UP)
  self.leaveCave:addSubSteps(self.leaveLair, self.climbRope, self.climbLadder)
  self.getNewBox = NpcStep:new(
    self,
    "You left the heavy box behind. Talk to the guard by the escape hole in Etceteria for it.",
    id.NPC.ROYAL_ETC_GUARD,
    ETCETERIA_GUARD
  )
  self.talkToSigridFinal =
    NpcStep:new(self, "Take the heavy box to Queen Sigrid in Etceteria castle.", SIGRID_ID, SIGRID, self.box, self.freeSlot)
  self.getNewLetter = NpcStep:new(
    self,
    "You lost Sigrid's letter. Talk to Queen Sigrid in Etceteria castle for another one.",
    SIGRID_ID,
    SIGRID,
    self.freeSlot
  )
  self.finishQuest =
    NpcStep:new(self, "Take Sigrid's letter to King Vargas to finish the quest.", VARGAS_ID, VARGAS, self.letter, self.lampSlots)

  -- Before the dungeon, on Miscellania and Etceteria
  local investigation = ConditionalStep:new(self, self:viaMiscellaniaCastle(self.talkToVargas))
    :addStep(self.lostScroll, self:viaMiscellaniaCastle(self.getNewScroll, self.getScroll))
    :addStep(self.gotScroll, self:viaIslands(self.enterDungeon))
    :addStep(self.talkedToSailor, self:viaMiscellaniaCastle(self.getScroll))
    :addStep(self.talkedToGhrim, self:viaIslands(self.talkToSailor))
    :addStep(self.reportedToVargas, self:viaMiscellaniaCastle(self.talkToGhrimAgain))
    :addStep(self.reportedToSigrid, self:viaMiscellaniaCastle(self.reportToVargas))
    :addStep(self.talkedToMatilda, self:viaEtceteriaCastle(self.talkToSigridAgain))
    :addStep(self.talkedToSigrid, self:viaIslands(self.talkToMatilda))
    :addStep(self.talkedToGunnhild, self:viaEtceteriaCastle(self.talkToSigrid))
    :addStep(self.investigating, self:viaIslands(self.talkToGunnhild))

  local tunnel = ConditionalStep
    :new(self, self.talkToDonal)
    :addStep(self.inSeaSnakeLair, self.killSeaSnake)
    :addStep(Logic.AND(self.inTeensCave, self.talkedToTeens), self.enterLair)
    :addStep(self.inTeensCave, self.talkToTeens)
    :addStep(Logic.AND(self.inTunnelEnd, self.readDiaryDone), self.enterTeensCave)
    :addStep(
      Logic.AND(self.inTunnelEnd, self.pagesFound[#FIRES]),
      ConditionalStep:new(self, self.readDiary):addStep(Logic.NOT(self.diary), self.pickUpDiary)
    )
    :addStep(self.inTunnelEnd, self:buildDiary())
    :addStep(Logic.OR(table.unpack(self.beforeRock, 2, #STEPPING_ROCK_TILES)), self:crossSteppingRocks())
    :addStep(Logic.AND(self.inTunnelMiddle, self.pagesFound[1]), self.crossRocks)
    :addStep(self.inTunnelMiddle, self.searchFirstFire)
    :addStep(Logic.AND(self.inTunnelStart, self.ropeAttached, self.plank), self.swing)
    :addStep(Logic.AND(self.inTunnelStart, self.plank), self.attachRope)
    :addStep(self.inTunnelStart, self.goBackForPlank)
    :addStep(Logic.AND(self.inPlankRoom, self.plank), self.enterTunnel)
    :addStep(self.inPlankRoom, self.takePlank)
    :addStep(self.inLiftRoom, self:buildLift())
    :addStep(self.usedProp, self.enterCrevice)
    -- Donal hands out another prop if it was destroyed
    :addStep(Logic.AND(self.talkedToDonal, self.prop), self.useProp)

  local afterFight = ConditionalStep
    :new(self, self:viaEtceteriaCastle(self.talkToSigridFinal))
    :addStep(self.boxLeftInLair, self.pickUpBox)
    :addStep(self.inSeaSnakeLair, self.leaveLair)
    :addStep(self.inTeensCave, self.climbRope)
    -- back in the dungeon from the castle, the ladder is the way out
    :addStep(self.inDungeon, self.climbLadder)
    -- a box destroyed in the lair is gone; the guard outside hands out another
    :addStep(
      self.lostBox,
      self:viaIslands(self.getNewBox, self.talkToSigridFinal)
    )

  self.mainStage = ConditionalStep:new(self, investigation)
    :addStep(
      self.toldSigridAboutSnake,
      ConditionalStep:new(self, self:viaMiscellaniaCastle(self.finishQuest))
        :addStep(Logic.NOT(self.letter), self:viaEtceteriaCastle(self.getNewLetter, self.finishQuest))
    )
    :addStep(self.killedSeaSnake, afterFight)
    :addStep(self.inDungeon, tunnel)

  self.startQuest = self:viaMiscellaniaCastle(self.talkToGhrim)
  self.partnerStage = self:viaMiscellaniaCastle(self.talkToAstrid)
end

---@return table<integer, Step>
function RoyalTrouble:loadSteps()
  return {
    [0] = self.startQuest,
    [10] = self.partnerStage,
    [20] = self.mainStage,
  }
end

---@return Section[]
function RoyalTrouble:getSections()
  return {
    Section:new("Getting started", {
      self.talkToGhrim,
      self.talkToAstrid,
      self.talkToVargas,
      self.talkToGunnhild,
      self.talkToSigrid,
      self.talkToMatilda,
      self.talkToSigridAgain,
      self.reportToVargas,
      self.talkToGhrimAgain,
      self.talkToSailor,
      self.getScroll,
    }, { self.freeSlot }),
    Section:new(
      "Miscellania dungeons",
      { self.enterDungeon, self.talkToDonal, self.useProp, self.enterCrevice },
      {},
      { self.combatGear, self.antipoison, self.prayer }
    ),
    Section:new("Fixing the lift", {
      self.gatherParts,
      self.usePulley,
      self.makeLongPulley,
      self.useLongerPulley,
      self.usePulleyAgain,
      self.useRope,
      self.useBeamOnPlatform,
      self.fillEngine,
      self.placeEngine,
      self.useLift,
    }, { self.coal, self.ropes }),
    Section:new("Exploring the tunnel", {
      self.takePlank,
      self.enterTunnel,
      self.attachRope,
      self.swing,
      self.searchFirstFire,
      self.crossRocks,
      self.searchOtherFires,
      self.readDiary,
      self.enterTeensCave,
    }),
    Section:new("Final fight", {
      self.talkToTeens,
      self.enterLair,
      self.killSeaSnake,
      self.pickUpBox,
      self.leaveCave,
      self.talkToSigridFinal,
      self.finishQuest,
    }, { self.lampSlots }),
  }
end

---@return Reward[]
function RoyalTrouble:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.AGILITY, 5000, true),
    Reward:experience(SkillType.SLAYER, 5000, true),
    Reward:experience(SkillType.HITPOINTS, 5000, true),
    Reward:item("Coins", 20000, id.Obj.COINS),
    Reward:new("Increased resources from Managing Miscellania"),
    Reward:new("Building a Miscellania table in a player-owned house"),
    Reward:new("Access to the dungeon connecting Miscellania and Etceteria"),
  }
end

return RoyalTrouble
