local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInvSlot = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local SEASHORE_DOOR = wp(3132, 3168, 0)
local GUARDIANS_DOOR = wp(1684, 6111, 0)
local STAIRWELL_DOOR = wp(1637, 6111, 0)
local SPIRAL_STAIRS = wp(1623, 6111, 0)
local EXIT_STAIRS = wp(1706, 6111, 0)
local ARIANE_TILE = wp(1628, 6176, 0)
local BEAM_TILE = wp(1631, 6176, 0)
local CHAMBER_STAIRS = wp(1609, 6174, 0)
local LIBRARY_DOOR_TILE = wp(1655, 6176, 0)
local BACK_DOOR_TILE = wp(1672, 6174, 0)
local STUDIES_DOOR_TILE = wp(1631, 6200, 0)
local STUDIES_DOOR_INSIDE = wp(1631, 6199, 0)
local RED_STUDY_TILE = wp(1647, 6249, 0)
local NORTH_WEST_SHELF = wp(1685, 6183, 0)
local EAST_SHELF = wp(1700, 6174, 0)
local GREY_STUDY_CRATE = wp(1645, 6237, 0)
local BLUE_STUDY_CHEST = wp(1620, 6244, 0)
local RED_STUDY_CRATE = wp(1643, 6245, 0)
local TOWER_ENTRANCE = wp(3101, 3170, 0)
local ELLARON_TILE = wp(3099, 3170, 0)

---@param level integer
---@return CoordGrid
local function burningTowerBeam(level) return wp(1182, 4819, level) end

---@param level integer
---@return CoordGrid
local function burningTowerBeamOps(level) return wp(1181, 4818, level) end

local ARIANE_BEFORE = { id.NPC.ARIANE2_ARIANE_IN_SPELLCASTING_CHAMBER }
local ARIANE_IN_THE_BEAM = { id.NPC.ARIANE2_ARIANE_IN_SPELLCASTING_CHAMBER_BEAM, id.NPC.ARIANE2_ARIANE_IN_SPELLCASTING_CHAMBER }
local ARIANE_FREED = {
  id.NPC.ARIANE2_ARIANE_FINALE_POST_CUTSCENE,
  id.NPC.ARIANE2_ARIANE_FINALE_POST_CUTSCENE_2,
  id.NPC.ARIANE2_ARIANE_ON_ROOF,
}
local ELLARON = id.NPC.ARIANE2_ELLARON_SCRIPTED_SEQUENCE
local RED_VORTEX = id.NPC.ARIANE1_RUINS_WRAITH_RED
local GREY_VORTEX = id.NPC.ARIANE1_RUINS_WRAITH_WHITE
local GREEN_VORTEX = id.NPC.ARIANE1_RUINS_WRAITH_GREEN
local BLUE_VORTEX = id.NPC.ARIANE1_RUINS_WRAITH_BLUE

local SEASHORE_DOORS = {
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR,
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR_CLOSED,
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR_OPENING,
}
local STATUES = { id.Loc.ARIANE_STATUE_BRIDGE_MULTI, id.Loc.ARIANE_STATUE_BRIDGE_MOVED }
local INNER_DOOR = id.Loc.ARIANE_DOOR_OP
local STAIRS_DOWN = id.Loc.ARIANE_DOOR_SPIRAL_STAIRS_DOWN
local STAIRS_UP = id.Loc.ARIANE_DOOR_LEVEL1_SPIRAL_STAIRS_1A
local RUINS_EXIT = id.Loc.ARIANE_BASEMENT_RUINS_ENTRANCE_STAIRS_OP
local WAY_IN = { INNER_DOOR, STAIRS_DOWN, table.unpack(STATUES) }
local STATUE_AND_STAIRS = { STAIRS_DOWN, table.unpack(STATUES) }
local DOORS_AND_STATUE = { INNER_DOOR, table.unpack(STATUES) }
local LIBRARY_DOORS = { id.Loc.ARIANE_DOOR_SC_LIBRARY, id.Loc.ARIANE_DOOR_1C }
local STUDIES_DOORS = { id.Loc.ARIANE_DOOR_SC_STUDY, id.Loc.ARIANE_DOOR_1C }
local NORTH_WEST_SHELVES = { id.Loc.ARIANE_SHELF_4X1_BROKEN_01_BOOKS_02, id.Loc.ARIANE_SHELF_4X1_BROKEN_01_BOOKS_02_OP }
local EAST_SHELVES = { id.Loc.ARIANE_SHELF_4X1_BROKEN_01_BOOKS_01, id.Loc.ARIANE_SHELF_4X1_BROKEN_01_BOOKS_01_OP }
local GREY_STUDY_CRATES = { id.Loc.ARIANE_CRATE_BROKEN_VAR3, id.Loc.ARIANE_CRATE_BROKEN_VAR3_OP }
local BLUE_STUDY_CHESTS = { id.Loc.ARIANE_CHEST, id.Loc.ARIANE_CHEST_OP }
local RED_STUDY_CRATES = { id.Loc.ARIANE_CRATE_BROKEN_VAR2, id.Loc.ARIANE_CRATE_BROKEN_VAR2_OP }
---@type table<integer, integer[]> the beam with the Ascend option on each floor, by level
local BEAM_OPS = {
  [0] = { id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0, id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0_WITH_OPS },
  [1] = { id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1, id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_WITH_OPS },
}
BEAM_OPS[2] = BEAM_OPS[1]
---@type table<string, integer> the beam's child while it flashes that wizard's colour
local SOUL_BEAMS = {
  fire = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_RED,
  air = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_GREY,
  water = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_BLUE,
  earth = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_GREEN,
  chaos = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_RED_MASTER,
  cosmic = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_GREY_MASTER,
  law = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_BLUE_MASTER,
  nature = id.Loc.ARIANE_CENTRAL_PORTAL_BEAM_GREEN_MASTER,
}

local RUNES = { "fire", "air", "water", "earth", "chaos", "cosmic", "law", "nature" }
---@type table<string, integer> the value a rune spot's multi shows once that rune is on it
local RUNE_CODE = { fire = 1, air = 2, water = 3, earth = 4, chaos = 5, cosmic = 6, law = 7, nature = 8 }

---@alias RuneSpot { ids: integer[], at: CoordGrid, var: string }

---@param multi string
---@param plain string
---@param stem string
---@param suffix string
---@return integer[]
local function runeSpot(multi, plain, stem, suffix)
  local ids = { id.Loc[multi], id.Loc[plain] }
  for _, rune in ipairs(RUNES) do
    ids[#ids + 1] = id.Loc[stem .. rune:upper() .. suffix]
  end
  return ids
end

---@param n integer
---@param variant string "" for the whole chair, "BROKEN_VAR1_" and up for the broken ones
---@param at CoordGrid
---@return RuneSpot
local function chair(n, variant, at)
  local stem = "ARIANE_LIBRARY_CHAIR_" .. variant
  return {
    ids = runeSpot("ARIANE_LIBRARY_CHAIR_MULTI_0" .. n, stem .. "COLOURED", stem, "_RUNE"),
    at = at,
    var = "ARIANE2_RUNEMULTI_LIBRARY_CHAIR_" .. n,
  }
end

---The statue you click. The bowl in front of it is what changes, and that is read off its var;
---boxed, its floor model spills onto the material cache beside it.
---@param statue string
---@return integer[]
local function shrine(statue)
  local ids = {}
  for _, suffix in ipairs({ "_MULTI", "", "_GLOWING" }) do
    ids[#ids + 1] = id.Loc["ARIANE_SHRINE_PLINTH_STATUE_" .. statue .. suffix]
  end
  return ids
end

---@type table<string, RuneSpot>
local SPOTS = {
  redChair = chair(1, "", wp(1694, 6176, 0)),
  greenChair = chair(2, "BROKEN_VAR1_", wp(1694, 6172, 0)),
  blueChair = chair(3, "BROKEN_VAR2_", wp(1691, 6172, 0)),
  greyChair = chair(4, "BROKEN_VAR3_", wp(1691, 6176, 0)),
  table = {
    ids = runeSpot("ARIANE_LIBRARY_TABLE_3X2_MULTI", "ARIANE_LIBRARY_TABLE_3X2", "ARIANE_LIBRARY_TABLE_3X2_", "_RUNE"),
    at = wp(1692, 6173, 0),
    var = "ARIANE2_RUNEMULTI_LIBRARY_TABLE",
  },
  greyBowl = { ids = shrine("BLANK"), at = wp(1690, 6116, 0), var = "ARIANE2_RUNEMULTI_SHRINE_STATUE_GREY" },
  greenBowl = { ids = shrine("GUTHIX"), at = wp(1699, 6116, 0), var = "ARIANE2_RUNEMULTI_SHRINE_STATUE_GREEN" },
  blueBowl = { ids = shrine("SARADOMIN"), at = wp(1699, 6107, 0), var = "ARIANE2_RUNEMULTI_SHRINE_STATUE_BLUE" },
  redBowl = { ids = shrine("ZAMORAK"), at = wp(1690, 6107, 0), var = "ARIANE2_RUNEMULTI_SHRINE_STATUE_RED" },
  mastersChair = {
    ids = runeSpot("ARIANE_RED_MASTERS_CHAIR_MULTI", "ARIANE_RED_MASTERS_CHAIR_1A", "ARIANE_RED_MASTERS_CHAIR_", "_RUNE"),
    at = wp(1652, 6249, 0),
    var = "ARIANE2_RUNEMULTI_RED_STUDY_CHAIR_MASTER",
  },
  apprenticesChair = {
    ids = runeSpot("ARIANE_RED_APPRENTICE_CHAIR_MULTI", "ARIANE_RED_APPRENTICE_CHAIR_1A", "ARIANE_RED_APPRENTICE_CHAIR_", "_RUNE"),
    at = wp(1647, 6249, 0),
    var = "ARIANE2_RUNEMULTI_RED_STUDY_CHAIR_APPRENTICE",
  },
}
---The eight spots round the beam, named for the wizard whose rune goes there. They share their
---children, so a step on one has to be pinned to its tile.
for _, spot in ipairs({
  { "north", "BLUE_MASTER", wp(1632, 6181, 0) },
  { "northEast", "RED_APPRENTICE", wp(1636, 6180, 0) },
  { "east", "GREEN_MASTER", wp(1637, 6176, 0) },
  { "southEast", "GREY_APPRENTICE", wp(1636, 6172, 0) },
  { "south", "RED_MASTER", wp(1632, 6171, 0) },
  { "southWest", "BLUE_APPRENTICE", wp(1628, 6172, 0) },
  { "west", "GREY_MASTER", wp(1627, 6176, 0) },
  { "northWest", "GREEN_APPRENTICE", wp(1628, 6180, 0) },
}) do
  SPOTS[spot[1]] = {
    ids = runeSpot("ARIANE_RUNE_FLOOR_MULTI_" .. spot[2], "ARIANE_RUNE_FLOOR_OP", "ARIANE_RUNE_FLOOR_", ""),
    at = spot[3],
    var = "ARIANE2_RUNEMULTI_SPELLCASTING_CHAMBER_" .. spot[2],
  }
end

---@param helper Helper
---@param text string
---@param ids integer[]
---@param at CoordGrid
---@param ... Requirement
---@return NpcStep
local function ariane(helper, text, ids, at, ...) return NpcStep:new(helper, text, ids, at, ...):setAllowMultipleHighlights(false) end

---@param step Step
---@param lines (string | string[])[] a bare line is always lit, { line } waits its turn, { line, reply } retires once her reply shows
---@return Step
local function talk(step, lines)
  for _, line in ipairs(lines) do
    if type(line) == "string" then
      step:addDialogStep(line)
    elseif line[2] then
      step:addDialogStepWithExclusion(line[1], DialogRequirement:new({ line[2] }, true, true))
    else
      step:addDialogStepWithExclusions(line[1])
    end
  end
  return step
end

---@param ... Step[]
---@return Step[]
local function join(...)
  local out = {}
  for _, list in ipairs({ ... }) do
    for _, step in ipairs(list) do
      out[#out + 1] = step
    end
  end
  return out
end

---@class Placement: LocStep
---@field placed VarRequirement the spot's multi reading this rune

---@class RuneMemories: QuestHelper
local RuneMemories = QuestHelper:new("Rune Memories", "ARIANE2")

function RuneMemories:setupZones()
  self.ruins = Zone:new(wp(1600, 6090, 0), wp(1710, 6270, 0))
  self.shrine = Zone:new(wp(1685, 6101, 0), wp(1706, 6123, 0))
  self.stairwell = Zone:new(wp(1610, 6095, 0), wp(1683, 6125, 0))
  self.library = Zone:new(wp(1673, 6160, 0), wp(1710, 6190, 0))
  self.studies = Zone:new(wp(1605, 6206, 0), wp(1660, 6260, 0))
  self.redStudy = Zone:new(wp(1641, 6241, 0), wp(1655, 6255, 0))
  self.towerFloors = {}
  for level = 0, 3 do
    self.towerFloors[level] = Zone:new(wp(1151, 4800, level), wp(1215, 4870, level))
  end
end

function RuneMemories:setupRequirements()
  self.prepared, self.glowing, self.placed = {}, {}, {}
  for _, rune in ipairs(RUNES) do
    self.prepared[rune] = ItemRequirement:new("Prepared " .. rune .. " rune", id.Obj["ARIANE2_RUNE_" .. rune:upper() .. "_EMPTY"])
      :setHighlightInInventory(true)
    self.glowing[rune] = ItemRequirement:new("Glowing " .. rune .. " rune", id.Obj["ARIANE2_RUNE_" .. rune:upper()])
      :setHighlightInInventory(true)
  end
  self.fragments = {}
  for n = 1, 5 do
    self.fragments[n] = ItemRequirement:new("Document fragment (" .. n .. "/5)", id.Obj["ARIANE2_DOCUMENT_FRAGMENT_" .. n])
  end
  self.diary = ItemRequirement:new("Diary", id.Obj.ARIANE2_DIARY)
  self.shelfFragments = Logic.AND(self.fragments[1], self.fragments[3])
  self.crateFragments = Logic.AND(self.fragments[2], self.fragments[4], self.fragments[5], self.diary)
  self.freeSlots = FreeInvSlot:new(14)

  self.inTheRuins = ZoneRequirement:new(self.ruins, false, "In the ruins")
  self.inTheShrine = ZoneRequirement:new(self.shrine, false, "In the shrine room")
  self.inTheStairwell = ZoneRequirement:new(self.stairwell, false, "In the stairwell room")
  self.inTheLibrary = ZoneRequirement:new(self.library, false, "In the library")
  self.inTheStudies = ZoneRequirement:new(self.studies, false, "In the studies")
  self.inTheRedStudy = ZoneRequirement:new(self.redStudy, false, "In the Red Order's study")
  self.onTheFloor = {}
  for level = 0, 3 do
    self.onTheFloor[level] = ZoneRequirement:new(self.towerFloors[level], false, "On floor " .. level .. " of the tower")
  end
end

---@param spot string
---@param rune string
---@return VarRequirement
function RuneMemories:runeOn(spot, rune)
  self.placed[spot] = self.placed[spot] or {}
  local placed = self.placed[spot][rune]
  if placed == nil then
    placed = VarRequirement:new(SPOTS[spot].var, RUNE_CODE[rune])
    self.placed[spot][rune] = placed
  end
  return placed
end

---A step that puts a glowing rune on a spot, carrying the requirement that says it is there.
---@param text string
---@param spot string
---@param rune string
---@return Placement
function RuneMemories:placement(text, spot, rune)
  local step = LocStep:new(self, text, SPOTS[spot].ids, SPOTS[spot].at, self.glowing[rune]) --[[@as Placement]]
  step.placed = self:runeOn(spot, rune)
  return step
end

---@param default Step
---@param placements Placement[]
---@return ConditionalStep
function RuneMemories:untilAllPlaced(default, placements)
  local ladder = ConditionalStep:new(self, default)
  for _, p in ipairs(placements) do
    ladder:addStep(Logic.NOT(p.placed), p)
  end
  return ladder
end

---@param text string
---@param rune string
---@param vortex integer
---@return NpcStep
function RuneMemories:fill(text, rune, vortex) return NpcStep:new(self, text, vortex, BEAM_TILE, self.prepared[rune]) end

---Everything in the ruins goes through the shrine room and the stairwell first.
---@param chamberStep Step
---@return ConditionalStep
function RuneMemories:inTheRuinsThen(chamberStep)
  return ConditionalStep:new(self, self.enterTheRuins)
    :addStep(self.inTheShrine, self.throughTheDoors)
    :addStep(self.inTheStairwell, self.crossToTheChamber)
    :addStep(self.inTheRuins, chamberStep)
end

---@param talkStep Step
---@return ConditionalStep
function RuneMemories:backToAriane(talkStep)
  return self:inTheRuinsThen(
    ConditionalStep:new(self, talkStep):addStep(self.inTheLibrary, self.leaveTheLibrary):addStep(self.inTheStudies, self.leaveTheStudies)
  )
end

function RuneMemories:setupSteps()
  self.enterTheRuins = LocStep:new(self, "Enter the ruins beneath the Wizards' Tower.", SEASHORE_DOORS, SEASHORE_DOOR)
  self.throughTheDoors = LocStep:new(
    self,
    "Pass through the two doors in the ruins, cross the fallen statue and climb down the staircase.",
    WAY_IN,
    GUARDIANS_DOOR
  )
  self.crossToTheChamber = LocStep:new(self, "Cross the fallen statue and climb down the staircase.", STATUE_AND_STAIRS, SPIRAL_STAIRS)
  self.talkToAriane = talk(ariane(self, "Talk to Ariane.", ARIANE_BEFORE, ARIANE_TILE), {
    { "What do you need help with?", "cast a spell on the source of the power beam" },
    "I'd be happy to help.",
    "Accept Quest",
    { "How can I get you out?", "released if you can disrupt" },
    "Okay, what do you want me to do?",
  })
  self.freeYourPack = DetailedStep:new(
    self,
    "Free up 14 backpack spaces before going down. Ariane hands you eight runes, and there are papers to carry later."
  )
  self.startTheQuest = ConditionalStep:new(self, self:inTheRuinsThen(self.talkToAriane))
    :addStep(Logic.NOT(self.freeSlots), self.freeYourPack)

  self.fillTheFireRune = self:fill("Use the prepared fire rune on a red vortex.", "fire", RED_VORTEX)
  self.fillTheAirRune = self:fill("Use the prepared air rune on a grey vortex.", "air", GREY_VORTEX)
  self.talkToArianeWithTwoRunes = ariane(self, "Talk to Ariane.", ARIANE_IN_THE_BEAM, BEAM_TILE):addDialogStep("OK, I'll do that now.")
  self.fillTheFirstRunes = self:inTheRuinsThen(
    ConditionalStep:new(self, self.talkToArianeWithTwoRunes)
      :addStep(Logic.NOT(self.glowing.fire), self.fillTheFireRune)
      :addStep(Logic.NOT(self.glowing.air), self.fillTheAirRune)
  )

  self.goToTheLibrary = LocStep:new(self, "Head through the east library door.", LIBRARY_DOORS, LIBRARY_DOOR_TILE)
    :addDialogStep("OK, I'll do that now.")
    :addDialogStep("OK.")
  self.leaveTheLibrary = LocStep:new(self, "Head west back through the door.", LIBRARY_DOORS, BACK_DOOR_TILE)
  self.goToTheStudies = LocStep:new(self, "Head through the north studies door.", STUDIES_DOORS, STUDIES_DOOR_TILE):addDialogStep("OK.")
  self.leaveTheStudies = LocStep:new(self, "Head back south through the studies door.", STUDIES_DOORS, STUDIES_DOOR_INSIDE)
  self.waitForTheMemory = DetailedStep:new(self, "Watch the memory. The runes come back to you when it ends.")

  self.placeFireOnTheRedChair = self:placement("Put the glowing fire rune on the red chair.", "redChair", "fire")
  self.placeAirOnTheGreyChair = self:placement("Put the glowing air rune on the grey chair.", "greyChair", "air")
  self.theFirstMemory = self:inTheRuinsThen(
    ConditionalStep:new(self, self.goToTheLibrary)
      :addStep(self.inTheLibrary, self:untilAllPlaced(self.waitForTheMemory, { self.placeFireOnTheRedChair, self.placeAirOnTheGreyChair }))
  )
  self.reportTheFirstMemory = talk(ariane(self, "Talk to Ariane.", ARIANE_IN_THE_BEAM, BEAM_TILE), {
    { "I saw them talking about the 'teleportation problem'.", "Amazing! I wish I could have seen it" },
    "So, what now?",
  })
  self.reportTheTeleportationProblem = self:backToAriane(self.reportTheFirstMemory)

  self.fillTheChaosRune = self:fill("Use the prepared chaos rune on the other red vortex.", "chaos", RED_VORTEX)
  self.fillTheCosmicRune = self:fill("Use the prepared cosmic rune on the other grey vortex.", "cosmic", GREY_VORTEX)
  self.fillTheNatureRune = self:fill("Use the prepared nature rune on a green vortex.", "nature", GREEN_VORTEX)
  self.fillTheEarthRune = self:fill("Use the prepared earth rune on the other green vortex.", "earth", GREEN_VORTEX)
  self.fillTheLawRune = self:fill("Use the prepared law rune on a blue vortex.", "law", BLUE_VORTEX)
  self.fillTheWaterRune = self:fill("Use the prepared water rune on the other blue vortex.", "water", BLUE_VORTEX)
  self.talkToArianeWithAllRunes = ariane(self, "Talk to Ariane.", ARIANE_IN_THE_BEAM, BEAM_TILE):addDialogStep("OK, I'll do that now.")
  self.fillTheRestOfTheRunes = self:inTheRuinsThen(
    ConditionalStep:new(self, self.talkToArianeWithAllRunes)
      :addStep(Logic.NOT(self.glowing.chaos), self.fillTheChaosRune)
      :addStep(Logic.NOT(self.glowing.cosmic), self.fillTheCosmicRune)
      :addStep(Logic.NOT(self.glowing.nature), self.fillTheNatureRune)
      :addStep(Logic.NOT(self.glowing.earth), self.fillTheEarthRune)
      :addStep(Logic.NOT(self.glowing.law), self.fillTheLawRune)
      :addStep(Logic.NOT(self.glowing.water), self.fillTheWaterRune)
  )

  self.climbTheStairsUp =
    LocStep:new(self, "Head west and climb up the staircase to go back to the room with the Rune guardian.", STAIRS_UP, CHAMBER_STAIRS)
      :addDialogStep("OK, I'll do that now.")
  self.upThroughTheDoors = LocStep:new(
    self,
    "Cross the fallen statue and go east through the doors to the room with the Rune guardian.",
    DOORS_AND_STATUE,
    STAIRWELL_DOOR
  )
  self.placeCosmicAtArmadyl = self:placement("Use the Cosmic rune with the Armadyl statue (north-west).", "greyBowl", "cosmic")
  self.placeNatureAtGuthix = self:placement("Use the Nature rune with the Guthix statue (north-east).", "greenBowl", "nature")
  self.placeLawAtSaradomin = self:placement("Use the Law rune with the Saradomin statue (south-east).", "blueBowl", "law")
  self.placeChaosAtZamorak = self:placement("Use the Chaos rune with the Zamorak statue (south-west).", "redBowl", "chaos")
  self.theShrineMemory = ConditionalStep:new(self, self.enterTheRuins)
    :addStep(
      self.inTheShrine,
      self:untilAllPlaced(
        self.waitForTheMemory,
        { self.placeCosmicAtArmadyl, self.placeNatureAtGuthix, self.placeLawAtSaradomin, self.placeChaosAtZamorak }
      )
    )
    :addStep(self.inTheStairwell, self.upThroughTheDoors)
    :addStep(self.inTheRuins, self.climbTheStairsUp)
  self.reportTheShrineMemory = talk(ariane(self, "Go back down to the main chamber and talk to Ariane.", ARIANE_IN_THE_BEAM, BEAM_TILE), {
    { "The Green master stole the Red apprentice's idea!", "Surely the wizards of the old tower were above such" },
    "Okay, so what do we do now?",
    "OK.",
  })
  self.reportTheMeeting = self:backToAriane(self.reportTheShrineMemory)

  self.goToTheRedStudy = DetailedStep:new(self, "Head into the north-east room.", RED_STUDY_TILE)
  self.placeChaosOnTheMastersChair = self:placement("Use the Glowing chaos rune on the large chair.", "mastersChair", "chaos")
  self.placeFireOnTheApprenticesChair = self:placement("Use the Glowing fire rune on the middle-west chair.", "apprenticesChair", "fire")
  self.theStudyMemory = self:inTheRuinsThen(
    ConditionalStep:new(self, self.goToTheStudies)
      :addStep(
        self.inTheRedStudy,
        self:untilAllPlaced(self.waitForTheMemory, { self.placeChaosOnTheMastersChair, self.placeFireOnTheApprenticesChair })
      )
      :addStep(self.inTheStudies, self.goToTheRedStudy)
  )
  self.reportTheStudyMemory = talk(ariane(self, "Return to the main chamber and talk to Ariane.", ARIANE_IN_THE_BEAM, BEAM_TILE), {
    { "The Red master summoned a demon!", "I knew that some of the Red wizards were demonologists" },
    "So what do we do now?",
    "OK.",
  })
  self.reportTheDemon = self:backToAriane(self.reportTheStudyMemory)

  self.placeAirOnTheGreyChairAgain = self:placement("Use the glowing air rune on the grey chair.", "greyChair", "air")
  self.placeFireOnTheRedChairAgain = self:placement("Use the glowing fire rune on the red chair.", "redChair", "fire")
  self.placeEarthOnTheGreenChair = self:placement("Use the glowing earth rune on the green chair.", "greenChair", "earth")
  self.placeWaterOnTheBlueChair = self:placement("Use the glowing water rune on the blue chair.", "blueChair", "water")
  self.placeChaosOnTheTable = self:placement("Use the glowing chaos rune on the table.", "table", "chaos")
  self.theLibraryMemory = self:inTheRuinsThen(
    ConditionalStep:new(self, self.goToTheLibrary):addStep(
      self.inTheLibrary,
      self:untilAllPlaced(self.waitForTheMemory, {
        self.placeAirOnTheGreyChairAgain,
        self.placeFireOnTheRedChairAgain,
        self.placeEarthOnTheGreenChair,
        self.placeWaterOnTheBlueChair,
        self.placeChaosOnTheTable,
      })
    )
  )
  self.reportTheLibraryMemory = talk(ariane(self, "Return to the main chamber and talk to Ariane.", ARIANE_IN_THE_BEAM, BEAM_TILE), {
    { "The wizards were about to start the ritual.", "The ritual would have taken place in this room" },
    "OK, what now?",
    "OK.",
  })
  self.reportTheRitual = self:backToAriane(self.reportTheLibraryMemory)

  self.searchTheNorthWestShelves = LocStep:new(
    self,
    "Search the shelves in the north-west corner of the library for document fragment (1/5).",
    NORTH_WEST_SHELVES,
    NORTH_WEST_SHELF
  ):addCoords({ NORTH_WEST_SHELF })
  self.searchTheEastShelves = LocStep:new(
    self,
    "Search the shelves on the east wall, straight past the table, for document fragment (3/5).",
    EAST_SHELVES,
    EAST_SHELF
  )
  self.searchTheShelves = ConditionalStep:new(self, self.searchTheEastShelves)
    :addStep(Logic.NOT(self.fragments[1]), self.searchTheNorthWestShelves)
  self.searchTheGreyStudyCrate =
    LocStep:new(self, "Search the crate in the Grey study for document fragment (2/5).", GREY_STUDY_CRATES, GREY_STUDY_CRATE)
  self.searchTheBlueStudyChest =
    LocStep:new(self, "Search the chest in the Blue study for document fragment (4/5).", BLUE_STUDY_CHESTS, BLUE_STUDY_CHEST)
  self.searchTheRedStudyCrate =
    LocStep:new(self, "Search the crate in the Red study for document fragment (5/5) and the diary.", RED_STUDY_CRATES, RED_STUDY_CRATE)
  self.searchTheCrates = ConditionalStep:new(self, self.searchTheRedStudyCrate)
    :addStep(Logic.NOT(self.fragments[2]), self.searchTheGreyStudyCrate)
    :addStep(Logic.NOT(self.fragments[4]), self.searchTheBlueStudyChest)
  self.talkToArianeWithTheDocuments = talk(ariane(self, "Return to the main chamber and talk to Ariane.", ARIANE_IN_THE_BEAM, BEAM_TILE), {
    { "I found some document fragments.", "Using the information in these fragments" },
    { "I found a diary in the ruins.", "plot to destroy the old Tower" },
    "Enough about the diary.",
    { "OK." },
  })
  self.findTheShelfFragments = ConditionalStep:new(self, self.goToTheLibrary)
    :addStep(self.inTheLibrary, self.searchTheShelves)
    :addStep(self.inTheStudies, self.leaveTheStudies)
  self.findTheCrateFragments = ConditionalStep:new(self, self.goToTheStudies)
    :addStep(self.inTheStudies, self.searchTheCrates)
    :addStep(self.inTheLibrary, self.leaveTheLibrary)
  self.findTheDocuments = self:inTheRuinsThen(
    ConditionalStep:new(self, self:backToAriane(self.talkToArianeWithTheDocuments))
      :addStep(Logic.NOT(self.shelfFragments), self.findTheShelfFragments)
      :addStep(Logic.NOT(self.crateFragments), self.findTheCrateFragments)
  )

  self.beamPlacements = {}
  for _, p in ipairs({
    { "North: Law", "north", "law" },
    { "North-east: Fire", "northEast", "fire" },
    { "East: Nature", "east", "nature" },
    { "South-east: Air", "southEast", "air" },
    { "South: Chaos", "south", "chaos" },
    { "South-west: Water", "southWest", "water" },
    { "West: Cosmic", "west", "cosmic" },
    { "North-west: Earth", "northWest", "earth" },
  }) do
    local step = self:placement("Place the glowing runes on the floor round the beam. " .. p[1] .. ".", p[2], p[3])
    self.beamPlacements[#self.beamPlacements + 1] = step:addCoords({ SPOTS[p[2]].at })
  end
  talk(self.beamPlacements[1], {
    { "I found a diary in the ruins.", "plot to destroy the old Tower" },
    "Enough about the diary.",
    { "OK." },
  })
  self.waitForTheRitual = DetailedStep:new(self, "Watch the ritual. If nothing happens a rune is in the wrong place.")
  self.placeTheRunesRoundTheBeam = self:inTheRuinsThen(
    ConditionalStep:new(self, self:untilAllPlaced(self.waitForTheRitual, self.beamPlacements))
      :addStep(self.inTheLibrary, self.leaveTheLibrary)
      :addStep(self.inTheStudies, self.leaveTheStudies)
  )

  self.leaveTheChamber = LocStep:new(self, "Climb the staircase on the west side of the chamber.", STAIRS_UP, CHAMBER_STAIRS)
  self.backThroughTheDoors =
    LocStep:new(self, "Cross the fallen statue and go back east through the doors to the shrine room.", DOORS_AND_STATUE, STAIRWELL_DOOR)
  self.climbOutOfTheRuins =
    LocStep:new(self, "Take the exit at the east end of the shrine room and go back to the tower.", RUINS_EXIT, EXIT_STAIRS)
  self.talkToEllaron = talk(NpcStep:new(self, "Talk to Wizard Ellaron at the Wizards' Tower entrance.", ELLARON, ELLARON_TILE), {
    { "Ariane is hurt in the ruins of the old Tower!", "You were right to come to me" },
    { "I didn't say she was in a coma.", "Did I let on that I know more than I should" },
    "Enough talk! Prepare to fight, Red wizard!",
  })
  self.findEllaron = ConditionalStep:new(self, self.talkToEllaron)
    :addStep(self.inTheShrine, self.climbOutOfTheRuins)
    :addStep(self.inTheStairwell, self.backThroughTheDoors)
    :addStep(self.inTheLibrary, self.leaveTheLibrary)
    :addStep(self.inTheStudies, self.leaveTheStudies)
    :addStep(self.inTheRuins, self.leaveTheChamber)

  self.goToTheTower = DetailedStep:new(self, "Go back into the Wizards' Tower and find Ariane at the beam.", TOWER_ENTRANCE)
  self.talkToArianeToFinish = talk(ariane(self, "Talk to Ariane.", ARIANE_FREED, burningTowerBeam(3)), {
    { "Are you OK?", "contained that energy" },
    { "So...what now?", "found out who released the vortices" },
    "So, is there a reward?",
    "We did find out what happened to the old tower.",
  })
  local soulsByFloor = {
    { { "cosmic", "the thick, spinning grey beam" }, { "water", "the simple blue beam" } },
    { { "earth", "the simple green beam" }, { "fire", "the simple red beam" } },
    { { "law", "the thick, spinning blue beam" }, { "nature", "the thick, spinning green beam" } },
    { { "chaos", "the thick, spinning red beam" }, { "air", "the simple grey beam" } },
  }
  self.draws, self.ascendTheBeam = {}, {}
  self.freeAriane = ConditionalStep:new(self, self.goToTheTower)
  for level = 0, 3 do
    local beam = burningTowerBeam(level)
    local after = self.talkToArianeToFinish
    if level < 3 then
      local ops = burningTowerBeamOps(level)
      after = LocStep:new(self, "Ascend the beam and follow Ariane up.", BEAM_OPS[level], ops):addCoords({ ops })
      self.ascendTheBeam[level] = after
    end
    local floor = ConditionalStep:new(self, after)
    for _, soul in ipairs(soulsByFloor[level + 1]) do
      local rune, look = soul[1], soul[2]
      local draw =
        LocStep
          :new(self, "Wait for " .. look .. " and use the prepared " .. rune .. " rune on it.", SOUL_BEAMS[rune], beam, self.prepared[rune])
          :addCoords({ beam })
      self.draws[#self.draws + 1] = draw
      floor:addStep(self.prepared[rune], draw)
    end
    self.freeAriane:addStep(self.onTheFloor[level], floor)
  end
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function RuneMemories:loadSteps()
  local steps = {
    [0] = self.startTheQuest,
    [5] = self.fillTheFirstRunes,
    [10] = self.theFirstMemory,
    [15] = self.reportTheTeleportationProblem,
    [16] = self.fillTheRestOfTheRunes,
    [20] = self.theShrineMemory,
    [25] = self.reportTheMeeting,
    [30] = self.theStudyMemory,
    [35] = self.reportTheDemon,
    [40] = self.theLibraryMemory,
    [45] = self.reportTheRitual,
    [50] = self.findTheDocuments,
    [60] = self.placeTheRunesRoundTheBeam,
    [70] = self.findEllaron,
    [80] = self.freeAriane,
    [90] = self.talkToArianeToFinish,
    [120] = self.questComplete,
  }
  for v = 1, 119 do
    steps[v] = steps[v] or steps[v - 1]
  end
  return steps
end

function RuneMemories:getRequiredItems() return { self.freeSlots } end

function RuneMemories:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.experience(SkillType.MAGIC, 300),
    Rewards.experience(SkillType.RUNECRAFTING, 300),
    Rewards.item("First tower robes", 1, id.Obj.ARIANE2_REWARD_TORSO_BLUE),
    Rewards.unlock("Archmage Sedridor's rune essence chest"),
  }
end

function RuneMemories:getSections()
  return {
    Section:new("Getting started", {
      self.freeYourPack,
      self.enterTheRuins,
      self.throughTheDoors,
      self.crossToTheChamber,
      self.talkToAriane,
      self.fillTheFireRune,
      self.fillTheAirRune,
      self.talkToArianeWithTwoRunes,
    }),
    Section:new("Memories", {
      self.goToTheLibrary,
      self.placeFireOnTheRedChair,
      self.placeAirOnTheGreyChair,
      self.waitForTheMemory,
      self.leaveTheLibrary,
      self.reportTheFirstMemory,
    }),
    Section:new("The meeting of the head wizards", {
      self.fillTheChaosRune,
      self.fillTheCosmicRune,
      self.fillTheNatureRune,
      self.fillTheEarthRune,
      self.fillTheLawRune,
      self.fillTheWaterRune,
      self.talkToArianeWithAllRunes,
      self.climbTheStairsUp,
      self.upThroughTheDoors,
      self.placeCosmicAtArmadyl,
      self.placeNatureAtGuthix,
      self.placeLawAtSaradomin,
      self.placeChaosAtZamorak,
      self.reportTheShrineMemory,
    }),
    Section:new("Memories of the Abyss", {
      self.goToTheStudies,
      self.goToTheRedStudy,
      self.placeChaosOnTheMastersChair,
      self.placeFireOnTheApprenticesChair,
      self.leaveTheStudies,
      self.reportTheStudyMemory,
    }),
    Section:new("The teleportation debate", {
      self.placeAirOnTheGreyChairAgain,
      self.placeFireOnTheRedChairAgain,
      self.placeEarthOnTheGreenChair,
      self.placeWaterOnTheBlueChair,
      self.placeChaosOnTheTable,
      self.reportTheLibraryMemory,
      self.searchTheNorthWestShelves,
      self.searchTheEastShelves,
      self.searchTheGreyStudyCrate,
      self.searchTheBlueStudyChest,
      self.searchTheRedStudyCrate,
      self.talkToArianeWithTheDocuments,
    }),
    Section:new(
      "The beam",
      join(self.beamPlacements, {
        self.waitForTheRitual,
        self.leaveTheChamber,
        self.backThroughTheDoors,
        self.climbOutOfTheRuins,
        self.talkToEllaron,
      })
    ),
    Section:new(
      "The burning tower",
      join({ self.goToTheTower }, self.draws, {
        self.ascendTheBeam[0],
        self.ascendTheBeam[1],
        self.ascendTheBeam[2],
        self.talkToArianeToFinish,
        self.questComplete,
      })
    ),
  }
end

return RuneMemories
