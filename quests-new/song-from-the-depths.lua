local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint

local LUCILLES_HOUSE = wp(2945, 3207, 0)
local CAVE_ENTRANCE_TILE = wp(2974, 3224, 0)
local BRIDGE = wp(1047, 6167, 0)
local RAPTOR_TILE = wp(1063, 6177, 0)
local RAPTORS_DOORWAY = wp(1066, 6174, 0)
local NORTH_PASSAGE = wp(1180, 6182, 0)
local WEST_PASSAGE = wp(1236, 6173, 0)
local SOUTH_PASSAGE = wp(1127, 6232, 0)
local EAST_PASSAGE = wp(1070, 6241, 0)
local FINAL_ENTRANCE = wp(1440, 6509, 0)
local FIRST_ROOM = wp(1120, 6112, 0)
local FIRST_ROOM_NORTH_EAST = wp(1126, 6118, 0)
local FIRST_ROOM_NORTH_WEST = wp(1113, 6118, 0)
local SECOND_ROOM = wp(1182, 6112, 0)
local SECOND_ROOM_CENTRE = wp(1175, 6113, 0)
local SECOND_ROOM_NORTH = wp(1177, 6121, 0)
local SECOND_ROOM_EAST = wp(1188, 6115, 0)
local SAPLING_PASSAGE = wp(1436, 6573, 0)
local SAPLING = wp(1438, 6115, 0)
local WATER_POT = wp(1436, 6113, 0)
local FUNGI_POT = wp(1436, 6117, 0)
local IVY_POT = wp(1440, 6113, 0)
local COBWEB_POT = wp(1440, 6117, 0)
local WATER_DOOR = wp(1444, 6123, 0)
local FUNGUS_DOOR = wp(1431, 6104, 0)
local IVY_DOOR = wp(1429, 6115, 0)
local COBWEB_DOOR = wp(1446, 6111, 0)
local NORTH_DOORWAY = wp(1437, 6127, 0)
local CHASM = wp(1301, 6238, 0)
local FIRST_OPENING = wp(1002, 6616, 0)
local WHITE_KNIGHT_CAMP = wp(2994, 3231, 0)

local LUCILLE = { id.NPC.QBD1_LUCILLE, id.NPC.QBD1_LUCILLE_STANDING }
local RAPTOR_IN_THE_DREAM = { id.NPC.QBD1_RAPTOR_MUSIC_PRE, id.NPC.QBD1_RAPTOR_SHOWN }
local RAPTOR_AT_THE_CAMP = id.NPC.QBD1_RAPTOR_CAMP

local CAVE_ENTRANCE = { id.Loc.QBD1_CAVE_ENTRANCE, id.Loc.QBD1_CAVE_ENTRANCE_HIDDEN, id.Loc.QBD1_CAVE_ENTRANCE_SHOWN }
---@type integer[] the open doorway child and the eight wall multis it can open in, a random corner each time
local SPARKLING_DOORWAY = { id.Loc.QBD1_DREAMERS_CAVE_DOORWAY }
for n = 1, 8 do
  SPARKLING_DOORWAY[#SPARKLING_DOORWAY + 1] = id.Loc["QBD1_DREAMSCAVE_DOOR" .. n]
end
local SAPLING_ON_THE_FLOOR = { id.Loc.QBD1_MULTIROOM_POT, id.Loc.QBD1_MULTIROOM_POT_VISIBLE }
local CHASM_EDGE = { id.Loc.QBD1_JUMPHERO_JUMP, id.Loc.QBD1_JUMPHERO_JUMP_USABLE }
local STOMACH_OPENINGS = { id.Loc.QBD1_STOMACH_1TO2, id.Loc.QBD1_STOMACH_2TO3, id.Loc.QBD1_STOMACH_TO_SIREN }

---A plant pot in the sapling room: its multi, empty, with its element, then the sapling in each
---state as it grows. 1 water, 2 fungi, 3 ivy, 4 cobwebs, anticlockwise from the south-west.
---@param n integer
---@return integer[]
local function pot(n)
  local ids = { id.Loc["QBD1_MULTIROOM_CAULDRON" .. n], id.Loc["QBD1_MULTIROOM_CAULDRON_EMPTY_" .. n] }
  ids[#ids + 1] = id.Loc[({
    "QBD1_MULTIROOM_CAULDRON_WATER",
    "QBD1_MULTIROOM_CAULDRON_BREATH",
    "QBD1_MULTIROOM_CAULDRON_SOIL",
    "QBD1_MULTIROOM_CAULDRON_SAND",
  })[n]]
  for _, state in ipairs({ "BURNING", "DEAD", "HUNGRY", "YOUNG" }) do
    ids[#ids + 1] = id.Loc["QBD1_MULTIROOM_CAULDRON_" .. state .. "_" .. n]
  end
  return ids
end

---A doorway out of the sapling room, with the door that blocks it until the pot beside it is right.
---@param n integer
---@return integer[]
local function doorway(n)
  local stem = "QBD1_MULTIROOM_DOOR" .. n
  return { id.Loc[stem], id.Loc[stem .. "_DOOR_MULTI"], id.Loc[stem .. "_DOOR_OPEN"] }
end

---@param step Step
---@param lines (string | string[])[] a bare line is always lit, { line, reply } retires once the reply shows
---@return Step
local function talk(step, lines)
  for _, line in ipairs(lines) do
    if type(line) == "string" then
      step:addDialogStep(line)
    else
      step:addDialogStepWithExclusion(line[1], DialogRequirement:new({ line[2] }, true, true))
    end
  end
  return step
end

---@class SongFromTheDepths: QuestHelper
local SongFromTheDepths = QuestHelper:new("Song from the Depths", "QBD1")

function SongFromTheDepths:setupRequirements()
  self.potion = ItemRequirement:new("Restless sleep potion", id.Obj.QBD1_RESTLESS_SLEEP_POTION):setHighlightInInventory(true)
  self.burningSapling = ItemRequirement:new("Burning sapling", id.Obj.QBD1_SPROUT_BURNING):setHighlightInInventory(true)
  self.deadSapling = ItemRequirement:new("Dead sapling", id.Obj.QBD1_SPROUT_DEAD):setHighlightInInventory(true)
  self.buddingSapling = ItemRequirement:new("Budding sapling", id.Obj.QBD1_SPROUT_HUNGRY):setHighlightInInventory(true)
  self.healthySapling = ItemRequirement:new("Healthy sapling", id.Obj.QBD1_SPROUT_YOUNG):setHighlightInInventory(true)
end

---Take a sapling out of one pot and plant it in the next: the planting step until the sapling is
---in the pack, the taking step before that.
---@param take LocStep
---@param sapling ItemRequirement
---@param plant LocStep
---@return ConditionalStep
function SongFromTheDepths:move(take, sapling, plant) return ConditionalStep:new(self, plant):addStep(Logic.NOT(sapling), take) end

function SongFromTheDepths:setupSteps()
  self.talkToLucille = talk(NpcStep:new(self, "Talk to Lucille in the house west of the Rimmington well.", LUCILLE, LUCILLES_HOUSE), {
    { "Is everything okay?", "Everything is not okay" },
    "Can I help?",
    "Accept Quest",
  })
  self.drinkThePotion =
    DetailedStep:new(self, "Stay inside Lucille's house and drink the restless sleep potion.", LUCILLES_HOUSE, self.potion)
  self.followTheSoulsToTheCave = LocStep:new(
    self,
    "Follow the souls north-east to the cave south of the Rimmington mine and enter it. Wander too far and you wake up.",
    CAVE_ENTRANCE,
    CAVE_ENTRANCE_TILE
  )

  self.crossTheBridge = DetailedStep:new(self, "Cross the bridge and listen to the voice.", BRIDGE)
  self.continueThroughTheCave = DetailedStep:new(self, "Continue through the cave to the Raptor.", RAPTOR_TILE)
  self.talkToTheRaptor = NpcStep:new(self, "Talk to the Raptor.", RAPTOR_IN_THE_DREAM, RAPTOR_TILE)
    :addDialogStep("I'm here to save Waylan.")
  self.followTheRaptor = LocStep:new(self, "Follow the Raptor through the doorway.", id.Loc.QBD1_MUSICMAZE_DOOR1_RIGHT, RAPTORS_DOORWAY)
  self.goNorth = LocStep:new(self, "Go through the north passage.", id.Loc.QBD1_MUSICMAZE_DOOR2_RIGHT, NORTH_PASSAGE)
  self.goWest = LocStep:new(self, "Go through the west passage.", id.Loc.QBD1_MUSICMAZE_DOOR3_RIGHT, WEST_PASSAGE)
  self.goSouth = LocStep:new(self, "Go through the south passage.", id.Loc.QBD1_MUSICMAZE_DOOR5_RIGHT, SOUTH_PASSAGE)
  self.goEast = LocStep:new(self, "Go through the east passage.", id.Loc.QBD1_MUSICMAZE_DOOR4_RIGHT, EAST_PASSAGE)
  self.followTheSoulsNorth =
    LocStep:new(self, "Follow the souls through the final entrance to the north.", id.Loc.QBD1_MUSICMAZE_DOOR5_RIGHT, FINAL_ENTRANCE)

  self.findTheNorthEastSymbol = DetailedStep:new(
    self,
    "After the cutscene, stand on the symbol in the north-east corner: two steps south of the wall feature and two east of the fissure.",
    FIRST_ROOM_NORTH_EAST
  )
  self.findTheNorthWestSymbol =
    DetailedStep:new(self, "Stand on the symbol in the north-west corner, just south-west of the wavy ground.", FIRST_ROOM_NORTH_WEST)
  self.enterTheFirstDoorway =
    LocStep:new(self, "Enter the sparkling doorway. It opens in a different corner for everyone.", SPARKLING_DOORWAY, FIRST_ROOM)
  self.findTheCentreSymbol = DetailedStep:new(self, "Stand on the symbol just west of the central fissure.", SECOND_ROOM_CENTRE)
  self.findTheNorthSymbol = DetailedStep:new(self, "Stand on the symbol west of the northern fissure.", SECOND_ROOM_NORTH)
  self.findTheEastSymbol = DetailedStep:new(self, "Stand on the last symbol, just north-west of the eastern fissure.", SECOND_ROOM_EAST)
  self.enterTheSecondDoorway =
    LocStep:new(self, "Enter the sparkling doorway. It opens in a different corner for everyone.", SPARKLING_DOORWAY, SECOND_ROOM)
  self.followTheSoulsToTheSapling =
    LocStep:new(self, "Follow the souls through the passage to the north.", id.Loc.QBD1_MUSICMAZE_DOOR5_RIGHT, SAPLING_PASSAGE)

  self.takeTheBurningSapling = LocStep:new(self, "Take the burning sapling from the centre of the room.", SAPLING_ON_THE_FLOOR, SAPLING)
  self.plantInTheWater = LocStep:new(
    self,
    "Plant the burning sapling in the pot overflowing with water, to the south-west.",
    pot(1),
    WATER_POT,
    self.burningSapling
  )
  self.nurseTheBurningSapling = self:move(self.takeTheBurningSapling, self.burningSapling, self.plantInTheWater)
  self.enterTheWaterDoor = LocStep:new(self, "Go through the doorway with the waterfall, to the north-east.", doorway(1), WATER_DOOR)
  self.takeTheDeadSapling = LocStep:new(self, "Take the dead sapling back out of the water pot.", pot(1), WATER_POT)
  self.plantInTheFungi =
    LocStep:new(self, "Plant the dead sapling in the pot with living fungi, to the north-west.", pot(2), FUNGI_POT, self.deadSapling)
  self.nurseTheDeadSapling = self:move(self.takeTheDeadSapling, self.deadSapling, self.plantInTheFungi)
  self.enterTheFungusDoor = LocStep:new(self, "Go through the doorway surrounded by fungus, to the south-west.", doorway(2), FUNGUS_DOOR)
  self.takeTheBuddingSapling = LocStep:new(self, "Take the budding sapling back out of the fungi pot.", pot(2), FUNGI_POT)
  self.plantInTheIvy =
    LocStep:new(self, "Plant the budding sapling in the pot with ivy round it, to the south-east.", pot(3), IVY_POT, self.buddingSapling)
  self.nurseTheBuddingSapling = self:move(self.takeTheBuddingSapling, self.buddingSapling, self.plantInTheIvy)
  self.enterTheIvyDoor = LocStep:new(self, "Go through the doorway surrounded by ivy, to the west.", doorway(3), IVY_DOOR)
  self.takeTheHealthySapling = LocStep:new(self, "Take the healthy sapling back out of the ivy pot.", pot(3), IVY_POT)
  self.plantInTheCobwebs = LocStep:new(
    self,
    "Plant the healthy sapling in the pot covered in cobwebs, to the north-east.",
    pot(4),
    COBWEB_POT,
    self.healthySapling
  )
  self.nurseTheHealthySapling = self:move(self.takeTheHealthySapling, self.healthySapling, self.plantInTheCobwebs)
  self.enterTheCobwebDoor = LocStep:new(self, "Go through the doorway covered in cobwebs, to the east.", doorway(4), COBWEB_DOOR)
  self.enterTheNorthDoorway = LocStep:new(self, "Cross the roots north and enter the doorway.", id.Loc.QBD1_MULTIROOM_DOOR5, NORTH_DOORWAY)

  self.jumpIntoTheChasm = LocStep:new(self, "After the cutscene, jump into the chasm after the Raptor.", CHASM_EDGE, CHASM)
  self.passTheAcid = LocStep:new(
    self,
    "Go through the three openings, keeping out of the acid where you can. Running straight through costs a little health.",
    STOMACH_OPENINGS,
    FIRST_OPENING
  )
  self.freeRemora = DetailedStep:new(self, "Talk the siren, Remora, out of her illusion, then the Raptor out of killing her.")
    :addDialogStep("We're not on an island.")
    :addDialogStep("What you're talking about isn't real.")
    :addDialogStep("Don't you know how you got here?")
    :addDialogStep("You have been stealing the souls of villagers.")
    :addDialogStep("Alright.")
    :addDialogStep("Wait, don't kill her!")
    :addDialogStep("We need her to escape.")

  self.talkToTheRaptorAtTheCamp =
    NpcStep:new(self, "Talk to the Raptor at the White Knight camp north of Rimmington.", RAPTOR_AT_THE_CAMP, WHITE_KNIGHT_CAMP)
      :addDialogStep("What now?")
      :addDialogStep("We should talk to Lucille.")
  self.reportToLucille = NpcStep:new(self, "Head south-west to Rimmington and talk to Lucille.", LUCILLE, LUCILLES_HOUSE)
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function SongFromTheDepths:loadSteps()
  local steps = {
    [0] = self.talkToLucille,
    [5] = self.drinkThePotion,
    [7] = self.followTheSoulsToTheCave,
    [9] = self.crossTheBridge,
    [11] = self.continueThroughTheCave,
    [13] = self.talkToTheRaptor,
    [15] = self.followTheRaptor,
    [17] = self.goNorth,
    [19] = self.goWest,
    [21] = self.goSouth,
    [23] = self.goEast,
    [25] = self.followTheSoulsNorth,
    [27] = self.findTheNorthEastSymbol,
    [29] = self.findTheNorthWestSymbol,
    [31] = self.enterTheFirstDoorway,
    [33] = self.findTheCentreSymbol,
    [35] = self.findTheNorthSymbol,
    [37] = self.findTheEastSymbol,
    [39] = self.enterTheSecondDoorway,
    [41] = self.followTheSoulsToTheSapling,
    [43] = self.nurseTheBurningSapling,
    [45] = self.enterTheWaterDoor,
    [47] = self.nurseTheDeadSapling,
    [49] = self.enterTheFungusDoor,
    [51] = self.nurseTheBuddingSapling,
    [53] = self.enterTheIvyDoor,
    [55] = self.nurseTheHealthySapling,
    [57] = self.enterTheCobwebDoor,
    [59] = self.enterTheNorthDoorway,
    [61] = self.jumpIntoTheChasm,
    [63] = self.passTheAcid,
    [65] = self.freeRemora,
    [67] = self.talkToTheRaptorAtTheCamp,
    [69] = self.reportToLucille,
    [75] = self.questComplete,
  }
  for v = 1, 74 do
    steps[v] = steps[v] or steps[v - 1]
  end
  return steps
end

function SongFromTheDepths:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.item("Constitution XP lamp", 1, id.Obj.QBD1_REWARD_CONSTITUTION_LAMP),
    Rewards.item("Coral crossbow", 1, id.Obj.QBD1_CORAL_CROSSBOW),
    Rewards.item("Coral bolts", 50, id.Obj.QBD1_CORAL_CROSSBOW_BOLTS),
    Rewards.item("Remora's necklace", 1, id.Obj.QBD1_SIRENS_NECKLACE),
    Rewards.unlock("The song 'Wending Through the Willows'"),
  }
end

function SongFromTheDepths:getSections()
  return {
    Section:new("Dreaming souls", {
      self.talkToLucille,
      self.drinkThePotion,
      self.followTheSoulsToTheCave,
    }),
    Section:new("Dreamer's cave", {
      self.crossTheBridge,
      self.continueThroughTheCave,
      self.talkToTheRaptor,
      self.followTheRaptor,
      self.goNorth,
      self.goWest,
      self.goSouth,
      self.goEast,
      self.followTheSoulsNorth,
    }),
    Section:new("Symbols on the floor", {
      self.findTheNorthEastSymbol,
      self.findTheNorthWestSymbol,
      self.enterTheFirstDoorway,
      self.findTheCentreSymbol,
      self.findTheNorthSymbol,
      self.findTheEastSymbol,
      self.enterTheSecondDoorway,
    }),
    Section:new("A sapling", {
      self.followTheSoulsToTheSapling,
      self.takeTheBurningSapling,
      self.plantInTheWater,
      self.enterTheWaterDoor,
      self.takeTheDeadSapling,
      self.plantInTheFungi,
      self.enterTheFungusDoor,
      self.takeTheBuddingSapling,
      self.plantInTheIvy,
      self.enterTheIvyDoor,
      self.takeTheHealthySapling,
      self.plantInTheCobwebs,
      self.enterTheCobwebDoor,
      self.enterTheNorthDoorway,
    }),
    Section:new("Enter the dragon", {
      self.jumpIntoTheChasm,
      self.passTheAcid,
      self.freeRemora,
    }),
    Section:new("Resurfacing", {
      self.talkToTheRaptorAtTheCamp,
      self.reportToLucille,
      self.questComplete,
    }),
  }
end

return SongFromTheDepths
