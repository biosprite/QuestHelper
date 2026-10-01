local ChartStep = require("quests/rune-mysteries/chart-step")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local OrderStep = require("quests/rune-mysteries/order-step")
local OrganStep = require("quests/rune-mysteries/organ-step")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local VortexStep = require("quests/rune-mysteries/vortex-step")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local TOWER_ENTRANCE = wp(3101, 3170, 0)
local BEAM = wp(3101, 3154, 0)
local MINDSPIKE = wp(3101, 3158, 0)
local LURE_TILE = wp(3105, 3155, 0)
local BRIDGE = wp(3104, 3187, 0)
local TRAIBORN = wp(3092, 3159, 2)
local SEDRIDOR = wp(3096, 3147, 2)
local ELLARON = wp(3110, 3159, 2)
local EAST_BOOKCASE = wp(3112, 3155, 0)
local SEASHORE_DOOR = wp(3133, 3167, 0)
local SHRINE_ROOM = wp(1697, 6112, 0)
local GUARDIAN = wp(1683, 6112, 0)
local GUARDIANS_DOOR = wp(1684, 6111, 0)
local BRIDGE_STATUE = wp(1628, 6104, 0)
local SPIRAL_STAIRS = wp(1623, 6111, 0)
local STAIRWELL_DOOR = wp(1637, 6111, 0)
local EXIT_STAIRS = wp(1706, 6111, 0)
local CHAMBER = wp(1620, 6176, 0)
local CIRCLE = wp(1622, 6176, 0)
local CHAMBER_STAIRS = wp(1609, 6174, 0)
local RUINS_ENTRANCE = wp(3129, 3168, 0)

local ARIANE_AT_THE_DOOR = { id.NPC.ARIANE1_ARIANE_APPEARANCE, id.NPC.ARIANE1_ARIANE_AT_ENTRANCE }
local ARIANE_ON_THE_BRIDGE = { id.NPC.ARIANE1_ARIANE_APPEARANCE_DEJECTED, id.NPC.ARIANE1_ARIANE_OUTSIDE_TOWER }
local ARIANE_AT_THE_RUINS = { id.NPC.ARIANE1_ARIANE_APPEARANCE, id.NPC.ARIANE1_ARIANE_OUTSIDE_BASEMENT_ENTRANCE }
local ARIANE_IN_THE_SHRINE = { id.NPC.ARIANE1_ARIANE_IN_SHRINE_ROOM }
local ARIANE_IN_THE_CHAMBER = {
  id.NPC.ARIANE1_ARIANE_IN_SPELLCASTING_CHAMBER,
  id.NPC.ARIANE1_ARIANE_IN_STAIRWELL,
  id.NPC.ARIANE1_ARIANE_STRUCK_DOWN,
}
local TRAIBORNS = { id.NPC.ARIANE1_TRAIBORN_APPEARANCE, id.NPC.ARIANE1_TRAIBORN, id.NPC.LOVE_WIZARDSTOWER_TRAIBORN }
local SEDRIDORS = {
  id.NPC.ARIANE1_SEDRIDOR,
  id.NPC.ARIANE1_SEDRIDOR_STANDING,
  id.NPC.ARIANE1_ARCHMAGE_SEDRIDOR_IN_LIBRARY,
  id.NPC.ARIANE1_ARCHMAGE_SEDRIDOR_STANDING_APPEARANCE,
  id.NPC.LOVE_WIZARDSTOWER_SEDRIDOR,
}
local ELLARONS = { id.NPC.ARIANE1_ELLARON_APPEARANCE, id.NPC.ARIANE1_ELLARON, id.NPC.ARIANE2_ELLARON_SCRIPTED_SEQUENCE }
local LIBRARY_VORTEX = id.NPC.ARIANE1_LIBRARY_WRAITH
local RUNE_GUARDIAN = id.NPC.ARIANE1_RUNE_GUARDIAN

local BEAMS = {
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_APPEARANCE_NORMAL,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_NO_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL3,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL3_WITH_OPS,
}
local BOOKCASE = id.Loc.WIZTOWER2012_LIBRARY_BOOKCASE
local SEASHORE_DOORS = {
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR,
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR_CLOSED,
  id.Loc.ARIANE_WIZTOWER2012_RIVERBANK_ENTRANCE_DOOR_OPENING,
}
local STATUES = {
  id.Loc.ARIANE_STATUE_BRIDGE_MULTI,
  id.Loc.ARIANE_STATUE_BRIDGE_STILL,
  id.Loc.ARIANE_STATUE_BRIDGE_MOVING,
  id.Loc.ARIANE_STATUE_BRIDGE_MOVED,
}
local STAIRS_DOWN = id.Loc.ARIANE_DOOR_SPIRAL_STAIRS_DOWN
local MAGIC_CIRCLE = id.Loc.ARIANE_MAGIC_CIRCLE
local RUINS_EXIT = id.Loc.ARIANE_BASEMENT_RUINS_ENTRANCE_STAIRS_OP
local STAIRS_UP = id.Loc.ARIANE_DOOR_LEVEL1_SPIRAL_STAIRS_1A

local ARIANE_BRIDGE_LINES = {
  "I've spoken to some of the wizards...",
  "Wizard Traiborn said something came through the library floor.",
  "Then let's get down there and investigate!",
  "I'll get right on it.",
}

local WIZARD_LINES = {
  "Have you seen anything unusual lately?",
  "In the power beam?",
  "Where do these things come from?",
  "Ariane says the tower is in danger.",
  "What are you going to do?",
}

---@param helper Helper
---@param text string
---@param ids integer[]
---@param at CoordGrid
---@param ... Requirement
---@return NpcStep
local function ariane(helper, text, ids, at, ...) return NpcStep:new(helper, text, ids, at, ...):setAllowMultipleHighlights(false) end

---@class RuneMysteries: QuestHelper
local RuneMysteries = QuestHelper:new("Rune Mysteries", "ARIANE1")

function RuneMysteries:setupZones()
  self.towerGround = Zone:new(wp(3088, 3134, 0), wp(3118, 3175, 0))
  self.towerFirst = Zone:new(wp(3088, 3134, 1), wp(3118, 3175, 1))
  self.towerTop = Zone:new(wp(3088, 3134, 2), wp(3118, 3175, 2))
  self.towerRoof = Zone:new(wp(3088, 3134, 3), wp(3118, 3175, 3))
  self.ruins = Zone:new(wp(1600, 6090, 0), wp(1710, 6190, 0))
  self.stairwell = Zone:new(wp(1610, 6095, 0), wp(1683, 6125, 0))
  self.chamber = Zone:new(wp(1605, 6150, 0), wp(1660, 6190, 0))
end

function RuneMysteries:setupRequirements()
  self.mindspike = ItemRequirement:new("Tower mindspike (air)", id.Obj.ARIANE1_MINDSPIKE_AIR):includeWorn()
  self.equippedMindspike = self.mindspike:copy():equipped():setHighlightInInventory(true)
  self.basementKey = ItemRequirement:new("Wizards' Tower basement key", id.Obj.ARIANE1_BASEMENT_KEY):setHighlightInInventory(true)
  self.harmonyBook = ItemRequirement:new("The Harmony of the Runes", id.Obj.ARIANE1_MAGIC_MUSIC_BOOK):setHighlightInInventory(true)
  self.waterBook = ItemRequirement:new("The Runes of the Spells of Water", id.Obj.ARIANE1_WATER_SPELLS_BOOK):setHighlightInInventory(true)
  self.bothBooks = Logic.AND(self.harmonyBook, self.waterBook)
  self.openedWaterBook = VarRequirement:new("BOOK_TITLE", "The Runes of the Spells of Water", "==", "VarClient")
  self.readTheHarmonyBook = VarRequirement:new("ARIANE1_QUEST", 70, ">=")

  self.itemReqs = {}

  self.onTheTopFloor = ZoneRequirement:new(self.towerTop, false, "On the second floor of the tower")
  self.onTheFirstFloor = ZoneRequirement:new(self.towerFirst)
  self.onTheRoof = ZoneRequirement:new(self.towerRoof)
  self.onAnUpperFloor = ZoneRequirement:new({ self.towerFirst, self.towerTop, self.towerRoof })
  self.inTheTower = ZoneRequirement:new(self.towerGround, false, "On the ground floor of the tower")
  self.inTheRuins = ZoneRequirement:new(self.ruins, false, "In the ruins")
  self.inTheStairwell = ZoneRequirement:new(self.stairwell, false, "In the stairwell room")
  self.inTheChamber = ZoneRequirement:new(self.chamber, false, "In the spellcasting chamber")

  self.libraryFight = VarRequirement:new("ARIANE1_LIBRARY_SEQUENCE_IN_PROGRESS", 1)
  self.spokenToTraiborn = VarRequirement:new("ARIANE1_SPOKEN_TO_TRAIBORN", 1)
  self.spokenToSedridor = VarRequirement:new("ARIANE1_SPOKEN_TO_SEDRIDOR", 1)
  self.spokenToEllaron = VarRequirement:new("ARIANE1_SPOKEN_TO_ELLARON", 1)
  self.orderJoined = VarRequirement:new("ARIANE1_ORDER_JOINED", 1, ">=")
  self.feltSomething = DialogRequirement:new({ "surely you feel something" }, true, true)
  self.wishedForMoreTime = DialogRequirement:new({ "spend more time exploring the ruins" }, true, true)
end

---@param text string
---@param destination integer
---@param dialog string[]?
---@return ConditionalStep
function RuneMysteries:travelByBeam(text, destination, dialog)
  ---@param floor integer
  ---@return LocStep
  local function fromFloor(floor)
    local option = destination == 0 and "Bottom Floor" or floor > destination and "Descend" or "Ascend"
    local instruction = floor > destination and destination ~= 0 and "Descend the beam to the second floor." or text
    return LocStep:new(self, instruction, BEAMS, wp(BEAM.x, BEAM.z, floor)):addDialogStep(option, table.unpack(dialog or {}))
  end
  return ConditionalStep:new(self, fromFloor(destination == 0 and 2 or 0), text)
    :addStep(self.onTheFirstFloor, fromFloor(1))
    :addStep(self.onTheRoof, fromFloor(3))
end

function RuneMysteries:setupSteps()
  self.talkToAriane = ariane(self, "Talk to Ariane in the entrance to the Wizards' Tower.", ARIANE_AT_THE_DOOR, TOWER_ENTRANCE)
    :addDialogStep("What's happening here?")
    :addDialogStep("What can I do to help?")
    :addDialogStep("Accept Quest")

  self.pickUpMindspike = LocStep:new(
    self,
    "Pick up the Tower mindspike Borann dropped beside the beam.",
    id.Loc.ARIANE1_MINDSPIKE_MULTI,
    MINDSPIKE
  ):addDialogStep("Okay, I'll deal with this!")
  self.equipMindspike = DetailedStep:new(self, "Equip the Tower mindspike from your backpack.", MINDSPIKE, self.equippedMindspike)
  self.lureTheVortex = NpcStep
    :new(
      self,
      "Attack the vortex with a spell, then stand on the marked tile east of the beam to lure it through. Take off any ranged, melee or necromancy armour if it will not come.",
      LIBRARY_VORTEX,
      BEAM,
      self.equippedMindspike
    )
    :addTileMarkers(LURE_TILE)
    :addDialogStep("Okay, I'll deal with this!")
  self.prepareForVortex = ConditionalStep:new(self, self.lureTheVortex)
    :addStep(Logic.NOT(self.mindspike), self.pickUpMindspike)
    :addStep(Logic.NOT(self.equippedMindspike), self.equipMindspike)

  self.talkToArianeOutside = ariane(self, "Talk to Ariane on the bridge outside.", ARIANE_ON_THE_BRIDGE, BRIDGE)
    :addDialogStep("What do you want me to do?")
    :addDialogStep("I'll get on it.")
  self.clearTheLibrary = ConditionalStep:new(self, self.talkToAriane):addStep(self.libraryFight, self.prepareForVortex)

  self.ascendTheBeam = self:travelByBeam("Ascend the beam to the second floor.", 2, { "I'll get on it." })
  self.talkToTraiborn = NpcStep:new(self, "Talk to Wizard Traiborn in the north-west room.", TRAIBORNS, TRAIBORN)
  self.talkToSedridor = NpcStep:new(self, "Talk to Archmage Sedridor in the south room.", SEDRIDORS, SEDRIDOR)
  self.talkToEllaron = NpcStep:new(self, "Talk to Wizard Ellaron in the north-east room.", ELLARONS, ELLARON)
  self.descendTheBeam = self:travelByBeam("Return to the beam and choose Bottom Floor to reach the ground floor.", 0)
  for _, step in ipairs({ self.talkToTraiborn, self.talkToSedridor, self.talkToEllaron }) do
    for _, line in ipairs(WIZARD_LINES) do
      step:addDialogStep(line)
    end
  end
  self.talkToArianeAgain = ariane(self, "Tell Ariane on the bridge what Traiborn saw.", ARIANE_ON_THE_BRIDGE, BRIDGE)
  for _, line in ipairs(ARIANE_BRIDGE_LINES) do
    self.talkToArianeAgain:addDialogStep(line)
  end
  self.askTheWizards = ConditionalStep:new(self, self.ascendTheBeam)
  self.reportToAriane = ConditionalStep:new(self, self.talkToArianeAgain):addStep(self.onAnUpperFloor, self.descendTheBeam)
  local wizards = {
    { self.spokenToTraiborn, self.talkToTraiborn },
    { self.spokenToSedridor, self.talkToSedridor },
    { self.spokenToEllaron, self.talkToEllaron },
  }
  self.askTheWizards:addStep(Logic.AND(self.spokenToTraiborn, self.spokenToSedridor, self.spokenToEllaron), self.reportToAriane)
  for _, w in ipairs(wizards) do
    self.askTheWizards:addStep(Logic.AND(self.onTheTopFloor, Logic.NOT(w[1])), w[2])
  end

  self.askEllaronAboutTheRuins = NpcStep:new(self, "Talk to Wizard Ellaron about getting into the old tower.", ELLARONS, ELLARON)
    :addDialogStep("How can I get into the old tower?")
    :addDialogStep("You do know, though?")
    :addDialogStep("You mean the rumour about Water Surge?")
    :addDialogStep("What do you mean, the key lies in understanding Water Surge?")
    :addDialogStep("It's such a pity you couldn't help me. Maybe I'll visit the library.")
  self.ascendToEllaron = self:travelByBeam("Ascend the beam to Wizard Ellaron on the second floor.", 2, ARIANE_BRIDGE_LINES)
  self.goUpToEllaron = ConditionalStep:new(self, self.ascendToEllaron):addStep(self.onTheTopFloor, self.askEllaronAboutTheRuins)

  self.searchTheBookcase = LocStep:new(
    self,
    "Search the easternmost bookcase on the ground floor for The Harmony of the Runes and The Runes of the Spells of Water.",
    BOOKCASE,
    EAST_BOOKCASE
  ):addCoords(EAST_BOOKCASE)
  self.descendForTheBooks = self:travelByBeam("Return to the beam and choose Bottom Floor to reach the library.", 0, {
    "It's such a pity you couldn't help me. Maybe I'll visit the library.",
  })
  self.readWaterBook = DetailedStep:new(self, "Read The Runes of the Spells of Water in your backpack.", EAST_BOOKCASE, self.waterBook)
  self.readHarmonyBook = DetailedStep:new(self, "Read The Harmony of the Runes in your backpack.", EAST_BOOKCASE, self.harmonyBook)
  self.playTheOrgan = ChartStep:new(
    self,
    "Play the organ at the south end of the ground floor. Press B ten times, A sharp seven times, G sharp once and G once, in any order, then take the key. The small black keys are the sharps.",
    self.harmonyBook,
    self.waterBook
  )
  self.readTheBooks = ConditionalStep:new(self, self.readWaterBook)
    :addStep(self.readTheHarmonyBook, self.playTheOrgan)
    :addStep(self.openedWaterBook, self.readHarmonyBook)
  self.talkToArianeWithTheKey =
    ariane(self, "Head to the north side of the island and talk to Ariane.", ARIANE_ON_THE_BRIDGE, BRIDGE, self.basementKey)
      :addDialogStep("I've got the key to the ruins.")
      :addDialogStep("We should find out all we can.")
  self.findTheKey = ConditionalStep:new(self, self.searchTheBookcase)
    :addStep(self.onAnUpperFloor, self.descendForTheBooks)
    :addStep(self.basementKey, self.talkToArianeWithTheKey)
    :addStep(self.bothBooks, self.readTheBooks)

  self.enterTheSeashoreDoor = LocStep
    :new(self, "Head east and enter the door on the seashore.", SEASHORE_DOORS, SEASHORE_DOOR, self.basementKey)
    :addTileMarkers(SEASHORE_DOOR)
  self.talkToArianeInTheShrine = ariane(self, "Talk to Ariane.", ARIANE_IN_THE_SHRINE, SHRINE_ROOM)
    :addDialogStepWithExclusion("We should keep our minds on the job.", self.feltSomething)
    :addDialogStepWithExclusion("Yes, it's inspiring.", self.wishedForMoreTime)
    :addDialogStep("Okay, what should we do now?")

  self.enterTheRuins = ConditionalStep:new(self, self.enterTheSeashoreDoor):addStep(self.inTheRuins, self.talkToArianeInTheShrine)
  self.talkToTheGuardian = OrderStep
    :new(
      self,
      "Talk to the rune guardian. Its questions pick your order, title and hat. Answers are marked B, G, R or GR for Blue, Green, Red or Grey, so choose the title you want.",
      RUNE_GUARDIAN,
      GUARDIAN
    )
    :addDialogStep("Okay, what should we do now?")
    :addDialogStep("I'm ready to be tested.")
  self.enterTheGuardiansDoor = LocStep:new(self, "Enter the door behind the rune guardian.", id.Loc.ARIANE_DOOR_OP, GUARDIANS_DOOR)
    :addCoords(GUARDIANS_DOOR)
  self.climbBehindTheStatue = LocStep:new(
    self,
    "Walk down the stairs to the gap in front of Ariane, then climb behind the statue on the wall above it and push it down.",
    STATUES,
    BRIDGE_STATUE
  )
    :addDialogStep("I'm making us a bridge.")
    :addDialogStep("Do you have a better idea?")
  self.crossAndClimbDown =
    LocStep:new(self, "Cross the fallen statue and climb down the staircase.", { STAIRS_DOWN, table.unpack(STATUES) }, SPIRAL_STAIRS)
  self.testWithTheGuardian = ConditionalStep:new(self, self.enterTheSeashoreDoor)
    :addStep(self.inTheStairwell, self.climbBehindTheStatue)
    :addStep(Logic.AND(self.inTheRuins, self.orderJoined), self.enterTheGuardiansDoor)
    :addStep(self.inTheRuins, self.talkToTheGuardian)
  self.goDownToTheChamber = ConditionalStep:new(self, self.enterTheSeashoreDoor)
    :addStep(self.inTheStairwell, self.crossAndClimbDown)
    :addStep(self.inTheRuins, self.enterTheGuardiansDoor)

  self.talkToArianeBelow = ariane(self, "Talk to Ariane.", ARIANE_IN_THE_CHAMBER, CHAMBER):addDialogStep("I wish I could have seen it.")
  self.lureAVortexIntoTheCircle = VortexStep:new(
    self,
    "Use magic to lure a vortex into Ariane's circle and keep it there until the circle disappears. Attacking one draws it to you.",
    MAGIC_CIRCLE,
    CIRCLE
  )
  ---@diagnostic disable-next-line: inject-field
  self.lureTheVortex.markerArrows = false
  self.talkToArianeAfterTheVortex = ariane(self, "Talk to Ariane again.", ARIANE_IN_THE_CHAMBER, CHAMBER)
    :addDialogStep("Never mind the history, what does that mean for us?")
    :addDialogStep("Okay, so what do we do?")
    :addDialogStep("Okay, I'll do that now.")
  local function downInTheChamber(step) return ConditionalStep:new(self, self.goDownToTheChamber):addStep(self.inTheChamber, step) end
  self.meetArianeBelow = downInTheChamber(self.talkToArianeBelow)
  self.trapAVortex = downInTheChamber(self.lureAVortexIntoTheCircle)
  self.hearArianeOut = downInTheChamber(self.talkToArianeAfterTheVortex)

  self.distractSedridor = OrganStep:new(
    self,
    "Go back to the organ on the ground floor of the tower and play any key on the bottom row, over and over, until the cutscenes have run.",
    OrganStep.BOTTOM_ROW
  )
  self.leaveTheChamber = LocStep:new(self, "Climb the staircase on the west side of the chamber.", STAIRS_UP, CHAMBER_STAIRS)
  self.backThroughTheDoors = LocStep:new(
    self,
    "Cross the fallen statue and go back east through the doors to the shrine room.",
    { id.Loc.ARIANE_DOOR_OP, table.unpack(STATUES) },
    STAIRWELL_DOOR
  )
  self.climbOutOfTheRuins =
    LocStep:new(self, "Take the exit at the east end of the shrine room and go back to the tower.", RUINS_EXIT, EXIT_STAIRS)
  self.talkToArianeToFinish = ariane(
    self,
    "Talk to Ariane on the east side of the island, at the entrance to the ruins.",
    ARIANE_AT_THE_RUINS,
    RUINS_ENTRANCE
  ):addDialogStep("Is there a reward?")
  self.delaySedridor = ConditionalStep:new(self, self.distractSedridor)
    :addStep(self.inTheChamber, self.leaveTheChamber)
    :addStep(self.inTheStairwell, self.backThroughTheDoors)
    :addStep(self.inTheRuins, self.climbOutOfTheRuins)
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function RuneMysteries:loadSteps()
  local steps = {
    [0] = self.talkToAriane,
    [10] = self.clearTheLibrary,
    [20] = self.talkToArianeOutside,
    [30] = self.talkToArianeOutside,
    [40] = self.askTheWizards,
    [50] = self.goUpToEllaron,
    [60] = self.findTheKey,
    [90] = self.enterTheRuins,
    [101] = self.testWithTheGuardian,
    [120] = self.meetArianeBelow,
    [130] = self.trapAVortex,
    [140] = self.hearArianeOut,
    [150] = self.delaySedridor,
    [160] = self.talkToArianeToFinish,
    [170] = self.questComplete,
  }
  -- There alot of weird bumps to the main var...So this accounts for those by 1 incremental bumps
  for v = 1, 169 do
    steps[v] = steps[v] or steps[v - 1]
  end
  return steps
end

function RuneMysteries:getRequiredItems() return self.itemReqs end
function RuneMysteries:getRecommendedItems() return {} end

function RuneMysteries:getRewards()
  return {
    Rewards:questPoints(1),
    Rewards:item("Magic lamp (250 xp)", 1, id.Obj.ARIANE1_MAGIC_LAMP),
    Rewards:experience(SkillType.RUNECRAFTING, 250),
    Rewards:item("Tower mindspike", 1, id.Obj.ARIANE1_MINDSPIKE_AIR),
    Rewards:item("First tower hat", 1, id.Obj.ARIANE1_REWARD_HAT_BLUE),
    Rewards:item("Air talisman", 1, id.Obj.AIR_TALISMAN),
    Rewards:item("Mind rune", 70, id.Obj.MINDRUNE),
    Rewards:new("The Blue, the Green, the Grey or the Red title, from the rune guardian"),
  }
end

function RuneMysteries:getSections()
  return {
    Section:new("Getting started", { self.talkToAriane, self.pickUpMindspike, self.equipMindspike, self.lureTheVortex }),
    Section:new("The old tower", {
      self.talkToArianeOutside,
      self.ascendTheBeam,
      self.talkToTraiborn,
      self.talkToSedridor,
      self.talkToEllaron,
      self.descendTheBeam,
      self.talkToArianeAgain,
    }),
    Section:new(
      "The hidden key",
      {
        self.ascendToEllaron,
        self.askEllaronAboutTheRuins,
        self.descendForTheBooks,
        self.searchTheBookcase,
        self.readWaterBook,
        self.readHarmonyBook,
        self.playTheOrgan,
        self.talkToArianeWithTheKey,
      }
    ),
    Section:new("Descent", {
      self.enterTheSeashoreDoor,
      self.talkToArianeInTheShrine,
      self.talkToTheGuardian,
      self.enterTheGuardiansDoor,
      self.climbBehindTheStatue,
      self.crossAndClimbDown,
      self.talkToArianeBelow,
      self.lureAVortexIntoTheCircle,
      self.talkToArianeAfterTheVortex,
    }),
    Section:new("Finishing up", {
      self.leaveTheChamber,
      self.backThroughTheDoors,
      self.climbOutOfTheRuins,
      self.distractSedridor,
      self.talkToArianeToFinish,
      self.questComplete,
    }),
  }
end

return RuneMysteries
