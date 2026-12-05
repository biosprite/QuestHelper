local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Step = require("src/steps/step")

local Coords = require("src/coords")
local FollowerRequirement = require("src/requirements/follower")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local RegionRequirement = require("src/requirements/region")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Settings = require("src/core/settings")

local GoebieAt = require("quests/call-of-the-ancestors/goebie-at")
local PatternShown = require("quests/call-of-the-ancestors/pattern-shown")
local TileSequence = require("quests/call-of-the-ancestors/tile-sequence")

local wp = Coords.worldPoint
local Zone = Coords.Zone

---@param helper Helper
---@param text string
---@param locIds integer|integer[]
---@param at CoordGrid
---@return LocStep
local function locAt(helper, text, locIds, at) return LocStep:new(helper, text, locIds, at):addCoords(at) end

---@generic T: Step
---@param row Step
---@param step T
---@return T
local function travelFor(row, step)
  row:addSubSteps(step)
  return step
end

---@param helper Helper
---@param text string
---@return Step
local function solversOffHint(helper, text)
  local hint = Step:new(helper, text)
  local isVisible = hint.isVisible
  function hint:isVisible() return not Settings.get("solvePuzzles") and isVisible(self) end
  return hint
end

local TUNKS_START = { id.NPC.GOEBIE1_QUEST_START, id.NPC.GOEBIE1_QUEST_START_VIS }
local TUNKS_START_AT = wp(3110, 2854, 0)
local WORLD_WINDOW = id.Loc.TUSKA_RAIDS_BACK_PORTAL_CRASH
local WORLD_WINDOW_AT = wp(3086, 2869, 0)
local ACCA = id.NPC.RAID1_KANATAH_ELDER
local ACCA_AT = wp(4377, 793, 0)
local GOEBIES_BEACH = {
  id.NPC.GOEBIE1_AGILE_GOEBIE,
  id.NPC.GOEBIE1_REBUILDATHON_AGILE_INTRO_PICKAXE,
  id.NPC.GOEBIE1_REBUILDATHON_AGILE_INTRO_SCARED,
  id.NPC.GOEBIE1_REBUILDATHON_SMALL_INTRO_CRY,
  id.NPC.GOEBIE1_REBUILDATHON_HENCH_INTRO_PRESWING,
  id.NPC.GOEBIE1_REBUILDATHON_HENCH_INTRO_POSTSWING,
}
local BEACH_AT = wp(4399, 785, 0)

local CHASM = id.Loc.GOEBIE1_JUMP
local CHASM_AT = wp(4847, 866, 0)
local LOGS = id.Loc.GOEBIE1_REBUILDATHON_LOGS
local CHASM_LOGS_AT = wp(4847, 869, 0)
local CRACKED_WALL = id.Loc.GOEBIE1_CRACKED_WALL_CLICKZONE
local SMALL_GAP = id.Loc.GOEBIE1_CAVE_GAP_CLICKZONE
local WALL_AT = wp(4818, 866, 0)
local WALL_LOGS_AT = wp(4818, 872, 0)
local PECK_CONTROLLABLE = id.NPC.GOEBIE1_CONTROLLED_SMALL_NOPAINT
local LUNCH_CONTROLLABLE = id.NPC.GOEBIE1_CONTROLLED_HEAVY_NOPAINT
local PECK_AT = wp(4816, 859, 0)

---@return LocRequirement
local function gapOpen() return LocRequirement:new("Cracked wall broken", SMALL_GAP) end

local FOREST_ENTRANCE_AT = wp(4208, 789, 0)
local ANCIENT_GOEBIE = id.NPC.GOEBIE1_ANCIENT
local ANCIENT_GOEBIE_AT = wp(4703, 803, 0)
local TEMPLE_ENTRANCE = id.Loc.GOEBIE1_TEMPLE_ENTRANCE
local TEMPLE_ENTRANCE_AT = wp(4707, 819, 0)
local XINACHTO = id.NPC.GOEBIE1_SPIRIT_GUARDIAN
local XINACHTO_AT = wp(4913, 720, 0)

local TRIAL_DOOR = id.Loc.GOEBIE1_TEMPLE_WALL_DOOR_3X1_CLICKZONE
local TRIAL_ONE_DOOR_AT = wp(4905, 722, 0)
local TRIAL_ONE_EXIT_AT = wp(4876, 706, 0)
local TRIAL_LUNCH = id.NPC.GOEBIE1_CONTROLLED_HEAVY
local TRIAL_TUNKS = id.NPC.GOEBIE1_CONTROLLED_AGILE
local TRIAL_PECK = id.NPC.GOEBIE1_CONTROLLED_SMALL
local PARTY = { TRIAL_LUNCH, TRIAL_TUNKS, TRIAL_PECK }
local TRIAL_ONE_CHASM_AT = wp(4877, 712, 0)
local TRIAL_ONE_WALL_AT = wp(4870, 709, 0)
local TRIAL_ONE_NORTH_GAP_AT = wp(4870, 721, 0)
local TRIAL_MAGIC = id.Loc.GOEBIE1_TEMPLE_END_PAD_NOACTIVE
local TRIAL_ONE_MAGIC_AT = wp(4880, 720, 0)
local TRIAL_PLATES = {
  {
    x = 4874,
    name = "westernmost",
    idle = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_ANGRY_NOACTIVE,
    lit = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_ANGRY_ACTIVE,
  },
  {
    x = 4876,
    name = "second from the west",
    idle = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_HAPPY_NOACTIVE,
    lit = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_HAPPY_ACTIVE,
  },
  {
    x = 4878,
    name = "second from the east",
    idle = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_NEUTRAL_NOACTIVE,
    lit = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_NEUTRAL_ACTIVE,
  },
  {
    x = 4880,
    name = "easternmost",
    idle = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_SHOCK_NOACTIVE,
    lit = id.Loc.GOEBIE1_PRESSURE_PLATE_BASE_SHOCK_ACTIVE,
  },
}
local PLATE_ADVICE = "Walk round the other plates rather than over them."
local LUNCH_PLATE_ROW_Z = 709
local TUNKS_PLATE_ROW_Z = 714
local TRIAL_ONE_WEST_PLATE_AT = wp(TRIAL_PLATES[1].x, LUNCH_PLATE_ROW_Z, 0)

local TRIAL_TWO_DOOR_AT = wp(4925, 722, 0)
local TRIAL_TWO_EXIT_AT = wp(4914, 743, 0)
local TRIAL_TWO_SOUTH_CHASM_AT = wp(4912, 749, 0)
local TRIAL_TWO_NORTH_CHASM_AT = wp(4912, 757, 0)
local TRIAL_TWO_WALL_AT = wp(4908, 746, 0)
local TRIAL_TWO_NORTH_GAP_AT = wp(4908, 760, 0)
local TRIAL_TWO_SOUTH_LEVER_AT = wp(4905, 746, 0)
local TRIAL_TWO_NORTH_LEVER_AT = wp(4905, 760, 0)
local TRIAL_TWO_MAGIC_AT = wp(4913, 764, 0)
local HEAVY_BLOCK = id.NPC.GOEBIE1_TEMPLE_BLOCK
local HEAVY_BLOCK_AT = wp(4922, 755, 0)
local TRIAL_TWO_PLATE = TRIAL_PLATES[3].idle
local CENTRE_PLATE_AT = wp(4907, 753, 0)
local NE_PLATE_AT = wp(4922, 760, 0)
local SE_PLATE_AT = wp(4922, 750, 0)
local NW_PLATE_WEST_AT = wp(4913, 760, 0)
local NW_PLATE_EAST_AT = wp(4915, 760, 0)

local TRIAL_THREE_STAGE = 50
local TRIAL_THREE_DOOR_AT = wp(4915, 734, 0)
local TRIAL_THREE_EXIT_AT = wp(4881, 734, 0)
local TRIAL_THREE_WALL_AT = wp(4876, 736, 0)
local TRIAL_THREE_LEVER_AT = wp(4868, 736, 0)
local TRIAL_THREE_CHASM_AT = wp(4881, 743, 0)
local TRIAL_THREE_MAGIC_AT = wp(4885, 735, 0)
local TEMPLE_EXIT_AT = wp(4915, 706, 0)
local FOREST_EXIT_AT = wp(4716, 781, 0)
local AIRUT_AND_CHARGERS = { id.NPC.GOEBIE1_AIRUT_MELEE, id.NPC.GOEBIE1_AIRUT_RANGED, id.NPC.GOEBIE1_CHARGER, id.NPC.GOEBIE1_DOG }
local SMALL_TILES = {
  N = wp(4881, 746, 0),
  NE = wp(4882, 746, 0),
  E = wp(4882, 745, 0),
  SE = wp(4882, 744, 0),
  S = wp(4881, 744, 0),
  SW = wp(4880, 744, 0),
  W = wp(4880, 745, 0),
  NW = wp(4880, 746, 0),
}
local LARGE_TILES = {
  NW = { at = wp(4877, 749, 0), plate = TRIAL_PLATES[1] },
  NE = { at = wp(4885, 749, 0), plate = TRIAL_PLATES[2] },
  SE = { at = wp(4885, 741, 0), plate = TRIAL_PLATES[3] },
  SW = { at = wp(4877, 741, 0), plate = TRIAL_PLATES[4] },
}
local DIRECTION_NAMES = {
  N = "northern",
  NE = "north-eastern",
  E = "eastern",
  SE = "south-eastern",
  S = "southern",
  SW = "south-western",
  W = "western",
  NW = "north-western",
}
local TILE_PATTERN = {
  { { "NE", "SE" } },
  { { "NW", "SE" }, { "SE", "NW" } },
  { { "S", "NW" }, { "SW", "SE" }, { "N", "SW" } },
  { { "NW", "SW" }, { "NE", "SE" }, { "E", "NE" }, { "SE", "NW" } },
}

---@class CallOfTheAncestors: QuestHelper
local CallOfTheAncestors = QuestHelper:new("Call of the Ancestors", "GOEBIE1")

function CallOfTheAncestors:setupZones()
  self.chasmRoom = Zone:new(wp(4832, 856, 0), wp(4855, 871, 0))
  self.chasmFarSide = Zone:new(wp(4832, 867, 0), wp(4855, 871, 0))
  self.wallRoom = Zone:new(wp(4808, 848, 0), wp(4823, 879, 0))
  self.wallFarSide = Zone:new(wp(4808, 867, 0), wp(4823, 879, 0))
  self.mazcab = { Zone:new(wp(4160, 704, 0), wp(4479, 959, 0)), self.chasmRoom, self.wallRoom }
  self.forest = Zone:new(wp(4672, 768, 0), wp(4735, 831, 0))
  self.temple = Zone:new(wp(4864, 704, 0), wp(4927, 767, 0))

  self.trialOneRoom = Zone:new(wp(4864, 704, 0), wp(4886, 724, 0))
  self.trialOnePastChasm = Zone:new(wp(4871, 713, 0), wp(4886, 717, 0))
  self.trialOneWestSide = Zone:new(wp(4864, 704, 0), wp(4869, 724, 0))
  self.trialOneNorthSide = Zone:new(wp(4871, 719, 0), wp(4886, 724, 0))

  self.trialTwoRoom = Zone:new(wp(4904, 744, 0), wp(4923, 766, 0))
  self.trialTwoWestAlcove = Zone:new(wp(4904, 744, 0), wp(4907, 748, 0))
  self.trialTwoCentrePlatform = Zone:new(wp(4905, 750, 0), wp(4914, 756, 0))
  self.trialTwoNorthSide = Zone:new(wp(4909, 758, 0), wp(4923, 762, 0))
  self.trialTwoNorthWestRoom = Zone:new(wp(4904, 758, 0), wp(4907, 762, 0))
  self.trialTwoMagicAlcove = Zone:new(wp(4909, 763, 0), wp(4918, 766, 0))
  self.trialTwoNwPlates = { Zone:new(NW_PLATE_WEST_AT), Zone:new(NW_PLATE_EAST_AT) }

  self.trialThreeRoom = Zone:new(wp(4864, 733, 0), wp(4897, 758, 0))
  self.trialThreeWestSide = Zone:new(wp(4864, 733, 0), wp(4875, 738, 0))
  self.trialThreePlatform = Zone:new(SMALL_TILES.SW, SMALL_TILES.NE)
end

---@param text string
---@param npcId integer
---@param zones Zone | Zone[]
---@return GoebieAt
local function goebieAt(text, npcId, zones) return GoebieAt:new(text, npcId, zones, PARTY) end

function CallOfTheAncestors:setupRequirements()
  self.noFollower = FollowerRequirement:none()
  self.poisonStalks = ItemRequirement:new("Poisonous nemi stalks", id.Obj.GOEBIE1_POISON)

  self.onMazcab = ZoneRequirement:new(self.mazcab)
  self.inForest = ZoneRequirement:new(self.forest)
  self.inTemple = ZoneRequirement:new(self.temple)

  self.inChasmRoom = ZoneRequirement:new(self.chasmRoom)
  self.pastChasm = ZoneRequirement:new(self.chasmFarSide)
  self.inWallRoom = ZoneRequirement:new(self.wallRoom)
  self.pastWall = ZoneRequirement:new(self.wallFarSide)
  self.gapOpen = gapOpen()
  self.playingPeck = NPCRequirement:exact("Playing as Peck", LUNCH_CONTROLLABLE)

  self.lunchNearby = NPCRequirement:new("Lunch nearby", TRIAL_LUNCH)
  self.tunksNearby = NPCRequirement:new("Tunks nearby", TRIAL_TUNKS)
  self.peckNearby = NPCRequirement:new("Peck nearby", TRIAL_PECK)

  self.inTrialOne = ZoneRequirement:new(self.trialOneRoom)
  self.trialOneGapOpen = gapOpen():addCoords(TRIAL_ONE_WALL_AT)
  self.tunksPastTrialOneChasm = goebieAt("Tunks across the chasm", TRIAL_TUNKS, self.trialOnePastChasm)
  self.peckTrialOneWestSide = goebieAt("Peck behind the cracked wall", TRIAL_PECK, self.trialOneWestSide)
  self.peckTrialOneNorthSide = goebieAt("Peck on the north side", TRIAL_PECK, self.trialOneNorthSide)
  self.lunchOnTrialOneWestPlate = goebieAt("Lunch on the westernmost plate", TRIAL_LUNCH, Zone:new(TRIAL_ONE_WEST_PLATE_AT))

  self.inTrialTwo = ZoneRequirement:new(self.trialTwoRoom)
  self.trialTwoGapOpen = gapOpen():addCoords(TRIAL_TWO_WALL_AT)
  local doorOpen = { id.Loc.GOEBIE1_RETRACTABLE_DOOR_OPEN, id.Loc.GOEBIE1_RETRACTABLE_DOOR_CLOSEDTOOPEN }
  self.trialTwoLeverPulled = LocRequirement:new("East door open", doorOpen):addCoords({ wp(4919, 746, 0), wp(4919, 754, 0) })
  self.trialTwoMagicOpen = LocRequirement:new("Magic doors open", doorOpen)
    :addCoords({ wp(4913, 763, 0), wp(4914, 763, 0), wp(4915, 763, 0) })
  self.tunksOnPlatform = goebieAt("Tunks on the centre platform", TRIAL_TUNKS, self.trialTwoCentrePlatform)
  self.tunksOnCentrePlate = goebieAt("Tunks on the centre plate", TRIAL_TUNKS, Zone:new(CENTRE_PLATE_AT))
  self.tunksNorth = goebieAt("Tunks across the northern chasm", TRIAL_TUNKS, self.trialTwoNorthSide)
  self.tunksOnNwPlate = goebieAt("Tunks on a north-western plate", TRIAL_TUNKS, self.trialTwoNwPlates)
  self.lunchOnNePlate = goebieAt("Lunch on the north-eastern plate", TRIAL_LUNCH, Zone:new(NE_PLATE_AT))
  self.lunchOnNwPlate = goebieAt("Lunch on a north-western plate", TRIAL_LUNCH, self.trialTwoNwPlates)
  self.peckInAlcove = goebieAt("Peck behind the cracked wall", TRIAL_PECK, self.trialTwoWestAlcove)
  self.peckInNwRoom = goebieAt("Peck in the north-western room", TRIAL_PECK, self.trialTwoNorthWestRoom)
  self.peckNorth = goebieAt("Peck on the north side", TRIAL_PECK, { self.trialTwoNorthSide, self.trialTwoMagicAlcove })
  self.blockOnNePlate = GoebieAt:new("Block on the north-eastern plate", HEAVY_BLOCK, Zone:new(NE_PLATE_AT))
  self.blockOnSePlate = GoebieAt:new("Block on the south-eastern plate", HEAVY_BLOCK, Zone:new(SE_PLATE_AT))

  self.inTrialThree = ZoneRequirement:new(self.trialThreeRoom)
  self.trialThreeGapOpen = gapOpen():addCoords(TRIAL_THREE_WALL_AT)
  self.peckBehindTrialThreeWall = goebieAt("Peck behind the cracked wall", TRIAL_PECK, self.trialThreeWestSide)
  self.tunksOnTrialThreePlatform = goebieAt("Tunks on the platform", TRIAL_TUNKS, self.trialThreePlatform)
  self.trialThreeTileRevealed = PatternShown:new(self.trialThreePlatform, id.Loc.GOEBIE1_PRESSUREPLATE_FLIPPED, {
    id.Loc.GOEBIE1_PRESSURE_PLATE_SMALL_NEUTRAL_NOACTIVE,
    id.Loc.GOEBIE1_PRESSURE_PLATE_SMALL_ANGRY_NOACTIVE,
    id.Loc.GOEBIE1_PRESSURE_PLATE_SMALL_HAPPY_NOACTIVE,
    id.Loc.GOEBIE1_PRESSURE_PLATE_SMALL_SHOCK_NOACTIVE,
  })
end

---@return LocStep
function CallOfTheAncestors:worldWindowStep()
  return LocStep:new(self, "Pass through the world window to Mazcab.", WORLD_WINDOW, WORLD_WINDOW_AT)
end

---@return DetailedStep
function CallOfTheAncestors:forestEntranceStep()
  return DetailedStep
    :new(
      self,
      "Walk out of Mazcab's western edge into Nemi Forest. With enough reputation, the Mazcab guide by the city entrance can take you to the forest entrance.",
      FOREST_ENTRANCE_AT
    )
    :addDialogStep("Enter Nemi Forest for Call of the Ancestors.", "Forest Entrance")
end

---@return LocStep
function CallOfTheAncestors:templeEntranceStep()
  return LocStep:new(self, "Enter the temple to the north.", TEMPLE_ENTRANCE, TEMPLE_ENTRANCE_AT)
end

function CallOfTheAncestors:setupSteps()
  self.talkToTunks = NpcStep
    :new(self, "Talk to Tunks at the desert goebie camp, north-west of the Menaphos gates.", TUNKS_START, TUNKS_START_AT)
    :addDialogStep("Accept Quest")

  self.enterWorldWindow = self:worldWindowStep()

  self.talkToAcca = NpcStep:new(self, "Head north, then east, to Kanatah and talk to Acca Kanatah.", ACCA, ACCA_AT):addDialogStep(
    "I've simply come to help.",
    "Talk about Call of the Ancestors.",
    "The airut are gathering to completely wipe out Kanatah.",
    "Ok, I'm done talking. What do I need to do?"
  )
  self.meetAcca = ConditionalStep:new(self, self.enterWorldWindow):addStep(self.onMazcab, self.talkToAcca)

  self.dismissFollower = Step:new(self, "Dismiss your pet or follower before going to the beach.")
  self.goToBeach = NpcStep:new(
    self,
    "Go east to the beach, where Tunks, Peck and Lunch are collecting wood. Walking up to them starts a cutscene.",
    GOEBIES_BEACH,
    BEACH_AT,
    self.noFollower
  ):addDialogStep("No problem.")

  self.jumpChasm = LocStep:new(self, "As Tunks, jump over the chasm.", CHASM, CHASM_AT)
  self.collectTunksLogs = LocStep:new(self, "Collect the bundle of logs.", LOGS, CHASM_LOGS_AT)
  self.headbuttWall = LocStep:new(self, "As Lunch, headbutt the cracked wall.", CRACKED_WALL, WALL_AT)
  self.controlPeck = NpcStep:new(self, "Click Peck to take control of him.", PECK_CONTROLLABLE, PECK_AT)
  self.squeezeGap = LocStep:new(self, "As Peck, squeeze through the small gap.", SMALL_GAP, WALL_AT)
  self.collectPeckLogs = LocStep:new(self, "Collect the bundle of logs.", LOGS, WALL_LOGS_AT)

  self.meetGoebies = ConditionalStep:new(self, self.enterWorldWindow)
    :addStep(self.pastChasm, self.collectTunksLogs)
    :addStep(self.inChasmRoom, self.jumpChasm)
    :addStep(Logic.AND(self.pastWall, self.playingPeck), self.collectPeckLogs)
    :addStep(Logic.AND(self.inWallRoom, self.playingPeck), self.squeezeGap)
    :addStep(Logic.AND(self.inWallRoom, self.gapOpen), self.controlPeck)
    :addStep(self.inWallRoom, self.headbuttWall)
    :addStep(Logic.AND(self.onMazcab, Logic.NOT(self.noFollower)), self.dismissFollower)
    :addStep(self.onMazcab, self.goToBeach)

  self.talkToAccaAgain = NpcStep:new(self, "Talk to Acca Kanatah in Kanatah.", ACCA, ACCA_AT)
    :addDialogStep("Talk about Call of the Ancestors.", "Great, where do I get more?")
  self.reportToAcca = ConditionalStep:new(self, travelFor(self.talkToAccaAgain, self:worldWindowStep()))
    :addStep(self.onMazcab, self.talkToAccaAgain)

  self.enterForest = self:forestEntranceStep()
  self.talkToAncientGoebie = NpcStep:new(self, "Talk to the Ancient goebie in Nemi Forest.", ANCIENT_GOEBIE, ANCIENT_GOEBIE_AT)
    :addDialogStep("Acca Kanatah needs to create more poison.", "Friend?", "Looks like we're visiting a temple then.")
  self.enterTemple = self:templeEntranceStep()
  self.talkToXinachto = NpcStep:new(self, "Talk to Xinachto inside the temple.", XINACHTO, XINACHTO_AT)
    :addDialogStep("I'm an adventurer!", "Goodbye.")

  self.findAncientGoebie = self:viaForest(self.talkToAncientGoebie, self.enterForest)
  self.goToTemple = self:viaForest(self.enterTemple, self.enterForest)
  self.meetXinachto = self:viaForest(self.enterTemple, self.enterForest):addStep(self.inTemple, self.talkToXinachto)

  self.trialControlLunch = NpcStep:new(self, "Click Lunch to take control of him.", TRIAL_LUNCH)
  self.trialControlTunks = NpcStep:new(self, "Click Tunks to take control of him.", TRIAL_TUNKS)
  self.trialControlPeck = NpcStep:new(self, "Click Peck to take control of him.", TRIAL_PECK)
  self.asLunch = ConditionalStep:gated(self, self.lunchNearby, self.trialControlLunch)
  self.asTunks = ConditionalStep:gated(self, self.tunksNearby, self.trialControlTunks)
  self.asPeck = ConditionalStep:gated(self, self.peckNearby, self.trialControlPeck)

  self:setupTrialOne()
  self:setupTrialTwo()
  self:setupTrialThree()
  self:setupFighting()
  self:setupWrappingUp()
end

---@param step Step
---@param row Step?
---@return ConditionalStep
function CallOfTheAncestors:viaForest(step, row)
  row = row or step
  local forest = row == self.enterForest and row or travelFor(row, self:forestEntranceStep())
  return ConditionalStep:new(self, travelFor(row, self:worldWindowStep())):addStep(self.inForest, step):addStep(self.onMazcab, forest)
end

---@param row Step
---@return ConditionalStep
function CallOfTheAncestors:viaTemple(row) return self:viaForest(travelFor(row, self:templeEntranceStep()), row) end

---@param who string
---@param rowZ integer
---@param order integer[]
---@return ConditionalStep row
---@return Requirement done
function CallOfTheAncestors:plateRow(who, rowZ, order)
  local lit, steps, names = {}, {}, {}
  for i, index in ipairs(order) do
    local plate = TRIAL_PLATES[index]
    local at = wp(plate.x, rowZ, 0)
    lit[i] = LocRequirement:new(nil, plate.lit):addCoords(at)
    steps[i] = locAt(self, ("As %s, step on the %s plate (%d of 4). %s"):format(who, plate.name, i, PLATE_ADVICE), plate.idle, at)
    names[i] = plate.name
  end

  local text = ("As %s, step on the four plates in order: %s. %s"):format(who, table.concat(names, ", "), PLATE_ADVICE)
  local row = ConditionalStep:new(self, steps[1], text)
  for i = #order, 2, -1 do
    row:addStep(Logic.AND(table.unpack(lit, 1, i - 1)), steps[i])
  end

  return row, Logic.AND(table.unpack(lit))
end

---@param step Step
---@param as (fun(s: Step, text: string?): ConditionalStep)?
---@return PuzzleWrapperStep
function CallOfTheAncestors:solution(step, as)
  if as then step = as(step, step:getText()[1]) end
  return PuzzleWrapperStep:new(self, step):withNoHelpHiddenInSidebar(true)
end

---Wrap a trial's solution so that with puzzle solvers off, the player only sees a prompt to solve it.
---@param ordinal string
---@param solve Step
---@return PuzzleWrapperStep
---@return Step
function CallOfTheAncestors:trial(ordinal, solve)
  local hint =
    solversOffHint(self, ("Solve the %s trial. Enable puzzle solvers in Quest Helper settings for the solution."):format(ordinal))
  return PuzzleWrapperStep:new(self, solve, hint), hint
end

function CallOfTheAncestors:setupTrialOne()
  local asLunch, asTunks, asPeck = self.asLunch, self.asTunks, self.asPeck
  self.enterTrialOne = locAt(self, "Enter the first door on the temple's western wall.", TRIAL_DOOR, TRIAL_ONE_DOOR_AT)

  local lunchRow, lunchDone = self:plateRow("Lunch", LUNCH_PLATE_ROW_Z, { 2, 3, 4, 1 })
  local tunksRow, tunksDone = self:plateRow("Tunks", TUNKS_PLATE_ROW_Z, { 4, 3, 1, 2 })

  local jump = self:solution(locAt(self, "As Tunks, jump over the chasm.", CHASM, TRIAL_ONE_CHASM_AT), asTunks)
  local headbutt =
    self:solution(locAt(self, "As Lunch, headbutt the cracked wall on the western wall.", CRACKED_WALL, TRIAL_ONE_WALL_AT), asLunch)
  local west = TRIAL_PLATES[1]
  local backOnPlate =
    self:solution(locAt(self, "As Lunch, step back on the westernmost plate.", { west.idle, west.lit }, TRIAL_ONE_WEST_PLATE_AT), asLunch)
  local westGap = self:solution(locAt(self, "As Peck, squeeze through the gap Lunch opened.", SMALL_GAP, TRIAL_ONE_WALL_AT), asPeck)
  local northGap =
    self:solution(locAt(self, "As Peck, squeeze through the small gap to the north.", SMALL_GAP, TRIAL_ONE_NORTH_GAP_AT), asPeck)
  local magic = self:solution(locAt(self, "As Peck, investigate the magic.", TRIAL_MAGIC, TRIAL_ONE_MAGIC_AT), asPeck)
  local lunchPlates = self:solution(lunchRow, asLunch)
  local tunksPlates = self:solution(tunksRow, asTunks)

  local peckToMagic =
    ConditionalStep:new(self, westGap):addStep(self.peckTrialOneNorthSide, magic):addStep(self.peckTrialOneWestSide, northGap)

  local solveTrialOne = ConditionalStep:new(self, lunchPlates)
    :addStep(Logic.OR(self.peckTrialOneWestSide, self.peckTrialOneNorthSide), peckToMagic)
    :addStep(Logic.AND(self.trialOneGapOpen, self.lunchOnTrialOneWestPlate), peckToMagic)
    :addStep(tunksDone, ConditionalStep:new(self, headbutt):addStep(self.trialOneGapOpen, backOnPlate))
    :addStep(lunchDone, ConditionalStep:new(self, jump):addStep(self.tunksPastTrialOneChasm, tunksPlates))
  local hint
  self.trialOne, hint = self:trial("first", solveTrialOne)

  self.doTrialOne = self:viaTemple(self.enterTrialOne):addStep(self.inTrialOne, self.trialOne):addStep(self.inTemple, self.enterTrialOne)

  local exit = "As Lunch, leave through the southern door."
  self.exitTrialOne = asLunch(locAt(self, exit, TRIAL_DOOR, TRIAL_ONE_EXIT_AT), exit)

  self.trialOneSteps = {
    self.enterTrialOne,
    hint,
    lunchPlates,
    jump,
    tunksPlates,
    headbutt,
    backOnPlate,
    westGap,
    northGap,
    magic,
    self.exitTrialOne,
  }
end

function CallOfTheAncestors:setupTrialTwo()
  local asLunch, asTunks, asPeck = self.asLunch, self.asTunks, self.asPeck
  self.enterTrialTwo = locAt(self, "Enter the door on the temple's eastern wall.", TRIAL_DOOR, TRIAL_TWO_DOOR_AT)

  local jumpSouth = self:solution(locAt(self, "As Tunks, jump over the chasm to the north once.", CHASM, TRIAL_TWO_SOUTH_CHASM_AT), asTunks)
  local headbutt = self:solution(locAt(self, "As Lunch, headbutt the cracked wall to the west.", CRACKED_WALL, TRIAL_TWO_WALL_AT), asLunch)
  local westGap = self:solution(locAt(self, "As Peck, squeeze through the gap Lunch opened.", SMALL_GAP, TRIAL_TWO_WALL_AT), asPeck)
  local southLever = self:solution(locAt(self, "As Peck, pull the lever.", id.Loc.GOEBIE1_LEVER_TRIAL_3, TRIAL_TWO_SOUTH_LEVER_AT), asPeck)
  local pushBlock = self:solution(
    NpcStep:new(
      self,
      "As Lunch, go through the door on the east side and push the heavy block north onto the north-eastern plate.",
      HEAVY_BLOCK,
      HEAVY_BLOCK_AT
    ):addTileMarkers(NE_PLATE_AT),
    asLunch
  )
  local centrePlate =
    self:solution(locAt(self, "As Tunks, stand on the plate on the centre platform.", TRIAL_TWO_PLATE, CENTRE_PLATE_AT), asTunks)
  local pullBlock = self:solution(
    NpcStep:new(self, "As Lunch, pull the heavy block south onto the south-eastern plate.", HEAVY_BLOCK, NE_PLATE_AT)
      :addTileMarkers(SE_PLATE_AT),
    asLunch
  )
  local lunchNePlate =
    self:solution(locAt(self, "As Lunch, stand on the north-eastern plate to release Tunks.", TRIAL_TWO_PLATE, NE_PLATE_AT), asLunch)
  local jumpNorth = self:solution(locAt(self, "As Tunks, jump over the chasm to the north.", CHASM, TRIAL_TWO_NORTH_CHASM_AT), asTunks)
  local tunksNwPlate =
    self:solution(locAt(self, "As Tunks, stand on the western north-western plate.", TRIAL_TWO_PLATE, NW_PLATE_WEST_AT), asTunks)
  local peckBack = self:solution(locAt(self, "As Peck, squeeze back out through the cracked wall.", SMALL_GAP, TRIAL_TWO_WALL_AT), asPeck)
  local northGap = self:solution(
    locAt(self, "As Peck, walk round to the north side and squeeze through the north-western gap.", SMALL_GAP, TRIAL_TWO_NORTH_GAP_AT),
    asPeck
  )
  local lunchNwPlate = self:solution(
    locAt(self, "As Lunch, walk past the three pillars and stand on the other north-western plate.", TRIAL_TWO_PLATE, NW_PLATE_EAST_AT),
    asLunch
  )
  local northLever = self:solution(locAt(self, "As Peck, pull the lever.", id.Loc.GOEBIE1_LEVER_TRIAL_2, TRIAL_TWO_NORTH_LEVER_AT), asPeck)
  local northGapBack = self:solution(locAt(self, "As Peck, squeeze back through the gap.", SMALL_GAP, TRIAL_TWO_NORTH_GAP_AT), asPeck)
  local magic = self:solution(locAt(self, "As Peck, investigate the magic.", TRIAL_MAGIC, TRIAL_TWO_MAGIC_AT), asPeck)

  local peckToNorthRoom = ConditionalStep:new(self, northGap):addStep(self.peckInAlcove, peckBack)
  local peckToMagic = ConditionalStep:new(self, magic)
    :addStep(Logic.AND(self.peckInNwRoom, self.trialTwoMagicOpen), northGapBack)
    :addStep(self.peckInNwRoom, northLever)
    :addStep(Logic.NOT(self.trialTwoMagicOpen), northGap)
  local tunksToNorth = ConditionalStep:new(self, jumpNorth):addStep(self.tunksNorth, tunksNwPlate)

  local bothNwPlates = Logic.AND(self.tunksOnNwPlate, self.lunchOnNwPlate)

  local solveTrialTwo = ConditionalStep:new(self, jumpSouth)
    :addStep(Logic.AND(bothNwPlates, Logic.OR(self.peckInNwRoom, self.peckNorth)), peckToMagic)
    :addStep(Logic.AND(self.tunksOnNwPlate, self.peckInNwRoom), lunchNwPlate)
    :addStep(self.tunksOnNwPlate, peckToNorthRoom)
    :addStep(self.tunksNorth, tunksToNorth)
    :addStep(Logic.AND(self.blockOnSePlate, self.lunchOnNePlate), tunksToNorth)
    :addStep(
      Logic.OR(self.blockOnSePlate, self.tunksOnCentrePlate),
      ConditionalStep:new(self, pullBlock):addStep(self.blockOnSePlate, lunchNePlate)
    )
    :addStep(self.blockOnNePlate, centrePlate)
    :addStep(self.trialTwoLeverPulled, pushBlock)
    :addStep(self.trialTwoGapOpen, ConditionalStep:new(self, westGap):addStep(self.peckInAlcove, southLever))
    :addStep(self.tunksOnPlatform, headbutt)
  local hint
  self.trialTwo, hint = self:trial("second", solveTrialTwo)

  self.leaveTrialOne = self
    :viaTemple(self.enterTrialTwo)
    :addStep(self.inTrialOne, self.exitTrialOne)
    :addStep(self.inTrialTwo, self.trialTwo)
    :addStep(self.inTemple, self.enterTrialTwo)

  self.exitTrialTwo = locAt(self, "Leave through the southern door as any of the goebies.", TRIAL_DOOR, TRIAL_TWO_EXIT_AT)
  self.trialTwoSteps = {
    self.enterTrialTwo,
    hint,
    jumpSouth,
    headbutt,
    westGap,
    southLever,
    pushBlock,
    centrePlate,
    pullBlock,
    lunchNePlate,
    jumpNorth,
    tunksNwPlate,
    peckBack,
    northGap,
    lunchNwPlate,
    northLever,
    northGapBack,
    magic,
    self.exitTrialTwo,
  }
end

function CallOfTheAncestors:setupTrialThree()
  local asLunch, asTunks, asPeck = self.asLunch, self.asTunks, self.asPeck
  self.enterTrialThree = locAt(self, "Enter the door on the temple's northern wall.", TRIAL_DOOR, TRIAL_THREE_DOOR_AT)

  local headbutt =
    self:solution(locAt(self, "As Lunch, headbutt the cracked wall to the west.", CRACKED_WALL, TRIAL_THREE_WALL_AT), asLunch)
  local westGap = self:solution(locAt(self, "As Peck, squeeze through the gap Lunch opened.", SMALL_GAP, TRIAL_THREE_WALL_AT), asPeck)
  local lever = self:solution(
    locAt(
      self,
      "As Peck, pull the lever to reveal the first tile. You can pull it again any time to see the pattern.",
      id.Loc.GOEBIE1_LEVER_TRIAL_1,
      TRIAL_THREE_LEVER_AT
    ),
    asPeck
  )
  local jump = self:solution(locAt(self, "As Tunks, jump over the chasm onto the platform.", CHASM, TRIAL_THREE_CHASM_AT), asTunks)
  local magic = self:solution(locAt(self, "As Peck, investigate the magic.", TRIAL_MAGIC, TRIAL_THREE_MAGIC_AT), asPeck)

  local tunksOn, lunchOn = {}, {}
  for dir, at in pairs(SMALL_TILES) do
    tunksOn[dir] = goebieAt(("Tunks on the %s small tile"):format(DIRECTION_NAMES[dir]), TRIAL_TUNKS, Zone:new(at))
  end
  for dir, tile in pairs(LARGE_TILES) do
    lunchOn[dir] = goebieAt(("Lunch on the %s large tile"):format(DIRECTION_NAMES[dir]), TRIAL_LUNCH, Zone:new(tile.at))
  end

  local tiles, steps = {}, {}
  for leverNb, round in ipairs(TILE_PATTERN) do
    for n, pair in ipairs(round) do
      local small, large = pair[1], pair[2]
      local smallAt, big = SMALL_TILES[small], LARGE_TILES[large]
      local prefix = ("Lever %d (%d of %d): "):format(leverNb, n, #round)
      tiles[#tiles + 1] = { tunks = tunksOn[small], lunch = lunchOn[large] }
      steps[#steps + 1] = {
        tunks = DetailedStep:new(self, prefix .. ("as Tunks, stand on the %s small tile."):format(DIRECTION_NAMES[small]), smallAt)
          :addTileMarkers(smallAt),
        lunch = locAt(
          self,
          prefix .. ("as Lunch, step onto the %s large tile. If he's already on it, step off and back on."):format(DIRECTION_NAMES[large]),
          { big.plate.idle, big.plate.lit },
          big.at
        ),
      }
    end
  end
  self.tileSequence = TileSequence.new(self.trialThreeRoom, tiles)

  local copyPattern = ConditionalStep:new(
    self,
    self.trialControlTunks,
    "Copy the tile pattern: as Tunks, stand on each small tile it shows, then as Lunch, step onto the matching large tile."
  )
  for i, step in ipairs(steps) do
    local tunksTurn, lunchTurn = self.tileSequence:at(i, "tunks"), self.tileSequence:at(i, "lunch")
    copyPattern
      :addStep(Logic.AND(tunksTurn, self.tunksNearby), self.trialControlTunks)
      :addStep(tunksTurn, step.tunks)
      :addStep(Logic.AND(lunchTurn, self.lunchNearby), self.trialControlLunch)
      :addStep(lunchTurn, step.lunch)
  end

  local copyRow = self:solution(copyPattern)

  local solveTrialThree = ConditionalStep:new(self, headbutt)
    :addStep(self.tileSequence:done(), magic)
    :addStep(self.tunksOnTrialThreePlatform, copyRow)
    :addStep(self.trialThreeTileRevealed, jump)
    :addStep(
      Logic.OR(self.peckBehindTrialThreeWall, self.trialThreeGapOpen),
      ConditionalStep:new(self, westGap):addStep(self.peckBehindTrialThreeWall, lever)
    )
  local hint
  self.trialThree, hint = self:trial("third", solveTrialThree)

  self.leaveTrialTwo = self
    :viaTemple(self.enterTrialThree)
    :addStep(self.inTrialTwo, self.exitTrialTwo)
    :addStep(self.inTrialThree, self.trialThree)
    :addStep(self.inTemple, self.enterTrialThree)

  self.exitTrialThree = locAt(self, "Leave through the southern door as any of the goebies.", TRIAL_DOOR, TRIAL_THREE_EXIT_AT)
  self.trialThreeSteps = { self.enterTrialThree, hint, headbutt, westGap, lever, jump, copyRow, magic, self.exitTrialThree }
  self.freeXinachto = NpcStep:new(self, "Talk to Xinachto and break the shackles.", XINACHTO, XINACHTO_AT)
    :addDialogStep("Why is Xinachto allowing this to happen?", "You're right, break the shackles!")
  self.leaveTrialThree =
    self:viaTemple(self.freeXinachto):addStep(self.inTrialThree, self.exitTrialThree):addStep(self.inTemple, self.freeXinachto)

  self.exitTemple = locAt(self, "Leave the temple through the southern door.", TRIAL_DOOR, TEMPLE_EXIT_AT)
  self.talkToAncientGoebieAgain = NpcStep:new(self, "Talk to the Ancient goebie outside the temple.", ANCIENT_GOEBIE, ANCIENT_GOEBIE_AT)
  self.returnToAncientGoebie = self:viaForest(self.talkToAncientGoebieAgain):addStep(self.inTemple, self.exitTemple)
end

function CallOfTheAncestors:setupWrappingUp()
  self.getPoison = NpcStep:new(self, "Talk to the Ancient goebie to get the poisonous nemi stalks.", ANCIENT_GOEBIE, ANCIENT_GOEBIE_AT)
  self.collectPoison = self:viaForest(self.getPoison)

  self.leaveForest = DetailedStep:new(
    self,
    "Run south-east to leave Nemi Forest. With enough reputation, the Mazcab guide outside the forest can take you back to Kanatah.",
    FOREST_EXIT_AT,
    self.poisonStalks
  ):addDialogStep("Kanatah")
  self.bringPoisonToAcca = NpcStep:new(self, "Run east to Kanatah and talk to Acca Kanatah.", ACCA, ACCA_AT, self.poisonStalks)
    :addDialogStep(
      "Talk about Call of the Ancestors.",
      "I found the poison.",
      "We explored a lost temple, freed a spirit and used forgotten magic to defeat airut."
    )
  self.finishQuest = ConditionalStep:new(self, travelFor(self.bringPoisonToAcca, self:worldWindowStep()))
    :addStep(self.inForest, self.leaveForest)
    :addStep(self.onMazcab, self.bringPoisonToAcca)
end

function CallOfTheAncestors:setupFighting()
  -- the fight is an instance copied from the forest, so the forest zone matches it too
  local inFight = RegionRequirement:new("In the fight")

  self.restartWaves = NpcStep:new(
    self,
    "Talk to the Ancient goebie to start the fight. If you lose, talk to him again to restart the waves.",
    ANCIENT_GOEBIE,
    ANCIENT_GOEBIE_AT
  )

  -- the sidebar row; each wave's own step, numbered by the quest stage, is the current step
  self.fightWaves = Step:new(self, "Kill the three waves of airut and chargers. Attack by clicking the ground or the minimap.")
  self.waves = {}
  for wave = 1, 3 do
    local step = NpcStep:new(
      self,
      ("Kill wave %d of 3 of airut and chargers. Attack by clicking the ground or the minimap."):format(wave),
      AIRUT_AND_CHARGERS
    )
    self.waves[wave] = self:viaForest(ConditionalStep:new(self, self.restartWaves):addStep(inFight, step), self.restartWaves)
    self.fightWaves:addSubSteps(step)
  end
end

function CallOfTheAncestors:loadSteps()
  local steps = {}

  steps[0] = self.talkToTunks
  steps[5] = self.meetAcca
  steps[10] = self.meetGoebies
  steps[15] = self.reportToAcca
  steps[20] = self.findAncientGoebie
  steps[25] = self.findAncientGoebie
  steps[30] = self.goToTemple
  steps[35] = self.meetXinachto
  steps[40] = self.doTrialOne
  steps[45] = self.leaveTrialOne
  steps[TRIAL_THREE_STAGE] = self.leaveTrialTwo
  steps[55] = self.leaveTrialThree
  steps[60] = self.returnToAncientGoebie
  steps[65] = self.waves[1]
  steps[70] = self.waves[2]
  steps[75] = self.waves[3]
  steps[80] = self.waves[3]
  steps[85] = self.collectPoison
  steps[90] = self.finishQuest

  return steps
end

function CallOfTheAncestors:tick()
  if self._currentVarValue == TRIAL_THREE_STAGE then self.tileSequence:update() end
  QuestHelper.tick(self)
end

function CallOfTheAncestors:getSections()
  return {
    Section:new("Getting started", {
      self.talkToTunks,
      self.enterWorldWindow,
      self.talkToAcca,
      self.dismissFollower,
      self.goToBeach,
    }),
    Section:new("Gathering the bundles of logs", {
      self.jumpChasm,
      self.collectTunksLogs,
      self.headbuttWall,
      self.controlPeck,
      self.squeezeGap,
      self.collectPeckLogs,
      self.talkToAccaAgain,
    }),
    Section:new("Nemi poison", {
      self.enterForest,
      self.talkToAncientGoebie,
      self.enterTemple,
      self.talkToXinachto,
    }),
    Section:new("First trial", self.trialOneSteps),
    Section:new("Second trial", self.trialTwoSteps),
    Section:new("Third trial", self.trialThreeSteps),
    Section:new("Freeing Xinachto", {
      self.freeXinachto,
      self.exitTemple,
      self.talkToAncientGoebieAgain,
    }),
    Section:new("Fighting", {
      self.restartWaves,
      self.fightWaves,
    }),
    Section:new("Finishing up", {
      self.getPoison,
      self.leaveForest,
      self.bringPoisonToAcca,
    }),
  }
end

function CallOfTheAncestors:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.MAGIC, 1000, true),
    Reward:new("Goebie Warpaint outfit overrides"),
    Reward:new("Mazcab Poker and Mazcab Cudgel weapon override"),
    Reward:new("3 Liberation of Mazcab reroll tokens"),
  }
end

return CallOfTheAncestors
