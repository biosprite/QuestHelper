local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PadStep = require("quests-new/song-from-the-depths/pad-step")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint

local LUCILLES_HOUSE = wp(2945, 3207, 0)
-- Lucille's corner of Rimmington. From the Raptor on you are in the dream cave, so standing here
-- at all means the dream ended.
local LUCILLES_CORNER = Coords.Zone:new(wp(2938, 3200, 0), wp(2955, 3216, 0))
local CAVE_ENTRANCE_TILE = wp(2974, 3224, 0)
local RAPTOR_TILE = wp(1063, 6177, 0)
local RAPTORS_DOORWAY = wp(1066, 6174, 0)
-- One right-hand door a chamber, and the nearest pair of them is 50 tiles apart against a step's
-- reach of 35, so range picks the chamber you are standing in and nothing has to track which.
local MAZE_DOORS = {
  id.Loc.QBD1_MUSICMAZE_DOOR1_RIGHT,
  id.Loc.QBD1_MUSICMAZE_DOOR2_RIGHT,
  id.Loc.QBD1_MUSICMAZE_DOOR3_RIGHT,
  id.Loc.QBD1_MUSICMAZE_DOOR4_RIGHT,
  id.Loc.QBD1_MUSICMAZE_DOOR5_RIGHT,
}
local FINAL_ENTRANCE = wp(1440, 6509, 0)
-- A symbol pad is 3x3 and the cache gives its south-west corner, so every tile below is that
-- corner plus one: the middle of the pad, rather than a corner of it.
local FIRST_ROOM = wp(1120, 6112, 0)
local FIRST_ROOM_SOUTH = wp(1123, 6105, 0)
local FIRST_ROOM_NORTH_EAST = wp(1127, 6118, 0)
local FIRST_ROOM_NORTH_WEST = wp(1114, 6118, 0)
local SECOND_ROOM = wp(1182, 6112, 0)
local SECOND_ROOM_CENTRE = wp(1176, 6113, 0)
local SECOND_ROOM_NORTH = wp(1178, 6121, 0)
local SECOND_ROOM_EAST = wp(1189, 6115, 0)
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
local SECOND_OPENING = wp(1110, 6600, 0)
local SIREN_OPENING = wp(1272, 6610, 0)
-- Which chamber you are standing in. They are hundreds of tiles apart, so the boxes only have to
-- be roughly right and cannot be confused for one another.
local SECOND_CHAMBER_ZONE = Coords.Zone:new(wp(1090, 6595, 0), wp(1145, 6658, 0))
local THIRD_CHAMBER_ZONE = Coords.Zone:new(wp(1218, 6598, 0), wp(1285, 6650, 0))
-- Techpure's own run through the first chamber, bent off the acid where it cut a corner: same
-- forty-four tiles, none of them on a pool.
local FIRST_CHAMBER = {
  wp(977, 6631, 0),
  wp(982, 6631, 0),
  wp(988, 6625, 0),
  wp(989, 6625, 0),
  wp(995, 6631, 0),
  wp(998, 6631, 0),
  wp(999, 6630, 0),
  wp(999, 6628, 0),
  wp(1001, 6626, 0),
  wp(1003, 6626, 0),
  wp(1004, 6627, 0),
  wp(1006, 6627, 0),
  wp(1007, 6628, 0),
  wp(1007, 6626, 0),
  wp(1008, 6625, 0),
  wp(1008, 6623, 0),
  wp(1009, 6622, 0),
  wp(1007, 6622, 0),
  wp(1006, 6621, 0),
  wp(1005, 6621, 0),
  wp(1004, 6620, 0),
}
-- The second, likewise: the run down the east side clipped a pool for five tiles, so it goes a
-- column west of it.
local SECOND_CHAMBER = {
  wp(1127, 6647, 0),
  wp(1128, 6647, 0),
  wp(1133, 6642, 0),
  wp(1133, 6630, 0),
  wp(1132, 6629, 0),
  wp(1126, 6629, 0),
  wp(1125, 6630, 0),
  wp(1124, 6630, 0),
  wp(1123, 6631, 0),
  wp(1121, 6631, 0),
  wp(1119, 6633, 0),
  wp(1116, 6630, 0),
  wp(1116, 6627, 0),
  wp(1119, 6624, 0),
  wp(1119, 6618, 0),
  wp(1118, 6618, 0),
  wp(1116, 6616, 0),
  wp(1115, 6616, 0),
  wp(1111, 6612, 0),
  wp(1111, 6609, 0),
  wp(1112, 6608, 0),
  wp(1112, 6605, 0),
  wp(1111, 6604, 0),
}
-- And the third, off the run that swings south before doubling back up to the siren's opening.
local SIREN_APPROACH = {
  wp(1231, 6645, 0),
  wp(1227, 6645, 0),
  wp(1225, 6643, 0),
  wp(1225, 6633, 0),
  wp(1229, 6633, 0),
  wp(1234, 6628, 0),
  wp(1237, 6628, 0),
  wp(1238, 6629, 0),
  wp(1240, 6629, 0),
  wp(1241, 6630, 0),
  wp(1243, 6628, 0),
  wp(1243, 6627, 0),
  wp(1242, 6626, 0),
  wp(1242, 6622, 0),
  wp(1245, 6622, 0),
  wp(1246, 6623, 0),
  wp(1252, 6623, 0),
  wp(1252, 6622, 0),
  wp(1254, 6620, 0),
  wp(1248, 6614, 0),
  wp(1254, 6608, 0),
  wp(1262, 6608, 0),
  wp(1264, 6606, 0),
  wp(1264, 6612, 0),
  wp(1265, 6613, 0),
  wp(1266, 6613, 0),
  wp(1268, 6615, 0),
  wp(1269, 6615, 0),
  wp(1271, 6613, 0),
}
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

-- What a pot holds. 0 is empty and its own number is the element it starts with, so only these are
-- the sapling. Healthy is the multi's fallback rather than a listed value, hence anything past 7.
local BURNING, DEAD, BUDDING, HEALTHY = 5, 6, 7, 8

---@param n integer which pot, anticlockwise from the south-west
---@param state integer
---@return Requirement
local function potHolds(n, state)
  -- healthy is the multi's fallback rather than a listed value, so it is anything past budding
  local op = state == HEALTHY and ">=" or "=="
  return VarRequirement:new("QBD1_MULTIROOM_CAULDRON" .. n .. "_VAR", state, op, "VarPlayer", "pot " .. n)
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
  -- Where you are, not QBD1_DREAMEFFECT: that bit is the dreamer's cave screen effect and reads 0
  -- in the dragon, which had the belly asking Lucille for a potion. The cave is a region and the
  -- requirement translates back to source coords, so being in Rimmington means the dream ended.
  self.awake = ZoneRequirement:new(LUCILLES_CORNER, false, "Awake")
  self.potion = ItemRequirement:new("Restless sleep potion", id.Obj.QBD1_RESTLESS_SLEEP_POTION):setHighlightInInventory(true)
  self.burningSapling = ItemRequirement:new("Burning sapling", id.Obj.QBD1_SPROUT_BURNING):setHighlightInInventory(true)
  self.deadSapling = ItemRequirement:new("Dead sapling", id.Obj.QBD1_SPROUT_DEAD):setHighlightInInventory(true)
  self.buddingSapling = ItemRequirement:new("Budding sapling", id.Obj.QBD1_SPROUT_HUNGRY):setHighlightInInventory(true)
  self.healthySapling = ItemRequirement:new("Healthy sapling", id.Obj.QBD1_SPROUT_YOUNG):setHighlightInInventory(true)
end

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
  ):addRoute(wp(2949, 3205, 0), wp(2954, 3205, 0), wp(2954, 3207, 0), wp(2956, 3209, 0), wp(2956, 3223, 0), wp(2975, 3223, 0))

  -- Logging out ends the dream and puts you back in the house, so every rung inside it needs a way
  -- back: Lucille hands out another potion, and a potion already in the pack means drink it.
  self.askLucilleForAPotion = talk(
    NpcStep:new(self, "You have woken up. Ask Lucille for another restless sleep potion.", LUCILLE, LUCILLES_HOUSE),
    { "Can I have some more Restless Sleep potion?" }
  )
  self.backToSleep = ConditionalStep:new(self, self.askLucilleForAPotion):addStep(self.potion, self.drinkThePotion)

  self.talkToTheRaptor = NpcStep:new(self, "Cross the bridge and follow the cave to the Raptor.", RAPTOR_IN_THE_DREAM, RAPTOR_TILE)
    :addDialogStep("I'm here to save Waylan.")
  self.walkTheMaze = LocStep:new(self, "Follow the souls through the passage out of this chamber.", MAZE_DOORS, RAPTORS_DOORWAY)
  self.followTheSoulsNorth =
    LocStep:new(self, "Follow the souls through the final entrance to the north.", id.Loc.QBD1_MUSICMAZE_DOOR5_RIGHT, FINAL_ENTRANCE)

  -- Three symbols to a room and the main var holds across all of them, so the pads' own vars are
  -- what says which is left. Each pad is gated on the var of the same number, and the cutscene
  -- into the room lights the southern one on the way past.
  self.findTheFirstSymbols = PadStep:new(self, "Stand on the symbols in the room, in any order.", {
    { at = FIRST_ROOM_SOUTH, var = "QBD1_PAD1_VAR" },
    { at = FIRST_ROOM_NORTH_EAST, var = "QBD1_PAD2_VAR" },
    { at = FIRST_ROOM_NORTH_WEST, var = "QBD1_PAD3_VAR" },
  })
  self.enterTheFirstDoorway =
    LocStep:new(self, "Enter the sparkling doorway. It opens in a different corner for everyone.", SPARKLING_DOORWAY, FIRST_ROOM)
  -- The var does not move when the symbols are found, only when the doorway is entered, so one
  -- value has to carry both.
  self.firstSymbolRoom = ConditionalStep:new(self, self.findTheFirstSymbols)
    :addStep(self.findTheFirstSymbols:allFound(), self.enterTheFirstDoorway)
  -- The same three pad vars: there are only three, one bit each, so the second room can only be
  -- reusing them.
  self.findTheSecondSymbols = PadStep:new(self, "Stand on the symbols in the room, in any order.", {
    { at = SECOND_ROOM_CENTRE, var = "QBD1_PAD1_VAR" },
    { at = SECOND_ROOM_NORTH, var = "QBD1_PAD2_VAR" },
    { at = SECOND_ROOM_EAST, var = "QBD1_PAD3_VAR" },
  })
  self.enterTheSecondDoorway =
    LocStep:new(self, "Enter the sparkling doorway. It opens in a different corner for everyone.", SPARKLING_DOORWAY, SECOND_ROOM)
  self.secondSymbolRoom = ConditionalStep:new(self, self.findTheSecondSymbols)
    :addStep(self.findTheSecondSymbols:allFound(), self.enterTheSecondDoorway)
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
  self.enterTheWaterDoor = LocStep:new(self, "Go through the doorway with the waterfall, to the north-east.", doorway(1), WATER_DOOR)
  self.takeTheDeadSapling = LocStep:new(self, "Take the dead sapling back out of the water pot.", pot(1), WATER_POT)
  self.plantInTheFungi =
    LocStep:new(self, "Plant the dead sapling in the pot with living fungi, to the north-west.", pot(2), FUNGI_POT, self.deadSapling)
  self.enterTheFungusDoor = LocStep:new(self, "Go through the doorway surrounded by fungus, to the south-west.", doorway(2), FUNGUS_DOOR)
  self.takeTheBuddingSapling = LocStep:new(self, "Take the budding sapling back out of the fungi pot.", pot(2), FUNGI_POT)
  self.plantInTheIvy =
    LocStep:new(self, "Plant the budding sapling in the pot with ivy round it, to the south-east.", pot(3), IVY_POT, self.buddingSapling)
  self.enterTheIvyDoor = LocStep:new(self, "Go through the doorway surrounded by ivy, to the west.", doorway(3), IVY_DOOR)
  self.takeTheHealthySapling = LocStep:new(self, "Take the healthy sapling back out of the ivy pot.", pot(3), IVY_POT)
  self.plantInTheCobwebs = LocStep:new(
    self,
    "Plant the healthy sapling in the pot covered in cobwebs, to the north-east.",
    pot(4),
    COBWEB_POT,
    self.healthySapling
  )
  self.enterTheCobwebDoor = LocStep:new(self, "Go through the doorway covered in cobwebs, to the east.", doorway(4), COBWEB_DOOR)
  self.enterTheNorthDoorway = LocStep:new(self, "Cross the roots north and enter the doorway.", id.Loc.QBD1_MULTIROOM_DOOR5, NORTH_DOORWAY)

  -- The main var does not move anywhere in this room, so the pots are what says where you are.
  -- A sapling in the pack always wins: with it there is only ever one place to plant it, and the
  -- pots only have to answer for what to do with empty hands.
  self.saplingRoom = ConditionalStep:new(self, self.takeTheBurningSapling)
    :addStep(self.healthySapling, self.plantInTheCobwebs)
    :addStep(self.buddingSapling, self.plantInTheIvy)
    :addStep(self.deadSapling, self.plantInTheFungi)
    :addStep(self.burningSapling, self.plantInTheWater)
    :addStep(potHolds(4, HEALTHY), self.enterTheCobwebDoor)
    :addStep(potHolds(3, HEALTHY), self.takeTheHealthySapling)
    :addStep(potHolds(3, BUDDING), self.enterTheIvyDoor)
    :addStep(potHolds(2, BUDDING), self.takeTheBuddingSapling)
    :addStep(potHolds(2, DEAD), self.enterTheFungusDoor)
    :addStep(potHolds(1, DEAD), self.takeTheDeadSapling)
    :addStep(potHolds(1, BURNING), self.enterTheWaterDoor)

  self.jumpIntoTheChasm = LocStep:new(self, "After the cutscene, jump into the chasm after the Raptor.", CHASM_EDGE, CHASM)
  -- One step a chamber rather than one for the belly. Each names only its own opening and carries
  -- only its own route, so crossing into the next chamber takes the last one's line with it.
  local function chamber(text, opening, at, route) return LocStep:new(self, text, opening, at):addRoute(table.unpack(route)) end
  local acidText = "Cross to the opening on the far side, keeping off the acid. Running through it costs a little health."
  self.passTheAcid = chamber(acidText, id.Loc.QBD1_STOMACH_1TO2, FIRST_OPENING, FIRST_CHAMBER)
  self.passTheSecondAcid = chamber(acidText, id.Loc.QBD1_STOMACH_2TO3, SECOND_OPENING, SECOND_CHAMBER)
  self.passTheLastAcid = chamber(
    "Cross to the siren, keeping off the acid. Running through it costs a little health.",
    id.Loc.QBD1_STOMACH_TO_SIREN,
    SIREN_OPENING,
    SIREN_APPROACH
  )
  self.crossTheBelly = ConditionalStep:new(self, self.passTheAcid)
    :addStep(ZoneRequirement:new(THIRD_CHAMBER_ZONE, false, "Third chamber"), self.passTheLastAcid)
    :addStep(ZoneRequirement:new(SECOND_CHAMBER_ZONE, false, "Second chamber"), self.passTheSecondAcid)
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
  -- Talking to the Raptor does not move the main var, so one value covers the camp and the walk
  -- back. His own bit does, 0 before the conversation and 1 after, and the server keeps it, so
  -- nothing here has to latch or care about a reload.
  self.talkedToTheRaptor = VarRequirement:new("QBD1_RAPTOR_CAMP_VAR", 1, "==", "VarPlayer", "Talked to the Raptor")
  self.backToRimmington = ConditionalStep:new(self, self.talkToTheRaptorAtTheCamp):addStep(self.talkedToTheRaptor, self.reportToLucille)
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function SongFromTheDepths:loadSteps()
  local steps = {
    [0] = self.talkToLucille,
    [5] = self.drinkThePotion,
    [10] = self.followTheSoulsToTheCave,
    [15] = self.talkToTheRaptor,
    [16] = self.walkTheMaze,
    [20] = self.followTheSoulsNorth,
    [22] = self.firstSymbolRoom,
    [25] = self.secondSymbolRoom,
    [30] = self.followTheSoulsToTheSapling,
    [35] = self.saplingRoom,
    [37] = self.enterTheNorthDoorway,
    [45] = self.jumpIntoTheChasm,
    [55] = self.crossTheBelly,
    -- Spaced on the gaps so far rather than packed, and complete sits just under the config's own
    -- end state of 75. A rung keyed too low is worse than one keyed wide: past the last key the
    -- helper calls the quest finished and shows nothing, where a gap only holds the step below.
    [60] = self.freeRemora,
    [70] = self.backToRimmington,
    -- Never reached if the quest finishes on the config's own end state of 75, which is what
    -- reports it done. Keyed under that so a value in between still shows something.
    [74] = self.questComplete,
  }
  -- From 15 the dream is all inside the cave, so standing in Rimmington means it ended. 10 is left
  -- out because that rung walks you across Rimmington awake or not, and the zone cannot tell. The
  -- siren at 60 is the last of it: 70 is the camp, awake.
  local dreaming = ConditionalStep:gated(self, self.awake, self.backToSleep)
  for v = 15, 69 do
    if steps[v] ~= nil then steps[v] = dreaming(steps[v]) end
  end

  for v = 1, 73 do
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
      self.askLucilleForAPotion,
      self.followTheSoulsToTheCave,
    }),
    Section:new("Dreamer's cave", {
      self.talkToTheRaptor,
      self.walkTheMaze,
      self.followTheSoulsNorth,
    }),
    Section:new("Symbols on the floor", {
      self.findTheFirstSymbols,
      self.enterTheFirstDoorway,
      self.findTheSecondSymbols,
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
      self.passTheSecondAcid,
      self.passTheLastAcid,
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
