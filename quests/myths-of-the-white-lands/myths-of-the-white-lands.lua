local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Coords = require("src/coords")
local IceMaze = require("quests/myths-of-the-white-lands/ice-maze")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local paths = require("quests/myths-of-the-white-lands/ice-paths")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint

local jack = id.NPC.ATLUM_EXPLORER_JACK
local jackLoc = wp(3204, 3241, 0)
local wizardIsidor = id.NPC.ARIANE1_ISIDOR
local wizardIsidorLoc = wp(3093, 3157, 1)
local beam = {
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
local beamLoc = wp(3101, 3154, 0)
local cavernEntrance = id.Loc.MOTWL_CREVICE_ENTRANCE
local cavernEntranceLoc = wp(2094, 5795, 0)
local sixthCavernArchway = id.Loc.MOTWL_ARCHWAY
local lowerLedgeCrevice = id.Loc.MOTWL_CREVICE_56
local upperLedgeCrevice = id.Loc.MOTWL_CREVICE_67_2
local megaphone = {
  id.Loc.MOTWL_MEGAPHONE,
  id.Loc.MOTWL_MEGAPHONE_EXAMINE,
  id.Loc.MOTWL_MEGAPHONE_NO_EXAMINE,
}
local seventhCavernCrevice = id.Loc.MOTWL_CREVICE_67
local sixthCavernCrevice = id.Loc.MOTWL_CREVICE_56_2
local yetiPoop = {
  id.Loc.MOTWL_YETI_DROPPINGS_BASE,
  id.Loc.MOTWL_YETI_DROPPINGS,
}
local enchantedPoop = id.Obj.MOTWL_YETI_DUNG_ENCHANTED

---@class MythsOfTheWhiteLands: QuestHelper
local MythsOfTheWhiteLands = QuestHelper:new("Myths of the White Lands", "MYTHS_OF_THE_WHITE_LANDS")

function MythsOfTheWhiteLands:setupRequirements()
  self.itemReqs = {}

  self.skillReqs = {}

  self.onFloorZero = ZoneRequirement:new(self.wizardsTowerFloor1)
  self.inWhiteLands = ZoneRequirement:new(self.whiteLands)
  self.cavernEntranceReq = ZoneRequirement:new(self.cavernEntrance)
  self.inFifthCavernZone = ZoneRequirement:new(self.fifthCavern)
  self.outsideCavernsReq = VarRequirement:new("MOTWL_LAKEVIEW", 1, "==")
  self.inNoCavern = VarRequirement:new("MOTWL_ROOM", 0, "==")
  self.inFirstCavern = Logic.AND(VarRequirement:new("MOTWL_ROOM", 1, "=="), ZoneRequirement:new(self.firstCavern))
  self.inSecondCavern = VarRequirement:new("MOTWL_ROOM", 2, "==")
  self.inThirdCavern = VarRequirement:new("MOTWL_ROOM", 3, "==")
  self.inFourthCavern = VarRequirement:new("MOTWL_ROOM", 4, "==")
  self.inFifthCavern = VarRequirement:new("MOTWL_ROOM", 5, "==")
  self.inSixthCavern = VarRequirement:new("MOTWL_ROOM", 6, "==")
  self.inSeventhCavern = VarRequirement:new("MOTWL_ROOM", 7, "==")
  self.firstIceBlockSolved = VarRequirement:new("MOTWL_STONE2", 1, "==")
  self.secondIceBlockSolved = VarRequirement:new("MOTWL_STONE1", 1, "==")
  self.bothIceBlocksSolved = Logic.AND(self.firstIceBlockSolved, self.secondIceBlockSolved)
  self.atSixthCavernEntrance = ZoneRequirement:new(self.sixthCavernEntrance)
  self.atUpperPathEntrance = ZoneRequirement:new(self.upperPathEntrance)
  self.onUpperLedge = VarRequirement:new("MOTWL_UPPER_PATH", 1, "==")
  self.poopPickedUp = VarRequirement:new("MOTWL_LUMPS", 1, "==")
  self.enchantedPoop = ItemRequirement:new("Enchanted stones", enchantedPoop)
end

function MythsOfTheWhiteLands:setupZones()
  self.upperPathEntrance = Zone:new(CoordGrid.new(0, 31, 89, 14, 30), CoordGrid.new(0, 31, 89, 14, 30))
  self.sixthCavernEntrance = Zone:new(CoordGrid.new(0, 31, 89, 17, 23), CoordGrid.new(0, 31, 89, 17, 23))
  self.fifthCavern = Zone:new(CoordGrid.new(0, 31, 89, 1, 17), CoordGrid.new(0, 31, 89, 14, 30))
  self.whiteLands = Zone:new(CoordGrid.new(0, 31, 89, 0, 0), CoordGrid.new(0, 32, 90, 58, 60))
  self.firstCavern = Zone:new(CoordGrid.new(0, 31, 89, 1, 1), CoordGrid.new(0, 31, 89, 14, 14))
  self.cavernEntrance = Zone:new(CoordGrid.new(0, 32, 90, 39, 34), CoordGrid.new(0, 32, 90, 46, 36))
  self.wizardsTowerFloor1 = Zone:new(CoordGrid.new(0, 47, 48, 60, 51), CoordGrid.new(0, 48, 49, 58, 57))
end

function MythsOfTheWhiteLands:setupSteps()
  self.questStart = NpcStep:new(self, "Talk to Explorer Jack in Lumbridge.", jack, jackLoc)
    :addDialogStep("You mentioned a quest?")
    :addDialogStep("Accept quest")
    :addDialogStep("About Myths of the White Lands...", "How do I get to the Land of Snow?")

  self.ascendBeam = LocStep:new(self, "Ascend the beam.", beam, beamLoc)
  self.talkToWizardIsidor = NpcStep:new(self, "Talk to Wizard Isidor at the Wizards Tower south of Draynor.", wizardIsidor, wizardIsidorLoc)
    :addDialogStep("I'm a friend of Explorer Jack and need teleporting.")
    :addDialogStep("Can you teleport me to the Land of Snow?")
    :addSubSteps(self.ascendBeam)

  self.finishWithJack = NpcStep:new(self, "Talk to Explorer Jack back in Lumbridge.", jack, jackLoc)
    :addDialogStep("About Myths of the White Lands...")
    :addDialogStep("Tell the truth about what the stones are.", "Carry on with the imps' prank.")

  self.talkOrAscend = ConditionalStep:new(self, self.talkToWizardIsidor):addStep(self.onFloorZero, self.ascendBeam)

  self.enterCavern = LocStep:new(self, "Squeeze through the cave entrance.", cavernEntrance, cavernEntranceLoc)

  self.firstStep = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Make your way into the caverns.", paths.outsideSteps):addSubSteps(self.enterCavern),
    "Make your way into the caverns."
  )

  self.firstCavernSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Solve the first cavern puzzle by getting to the other side of the room.", paths.firstCavernSteps),
    "Solve the first cavern puzzle by getting to the other side of the room."
  )
  self.secondCavernSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Solve the second cavern puzzle by getting to the other side of the room.", paths.secondCavernSteps),
    "Solve the second cavern puzzle by getting to the other side of the room."
  )
  self.thirdCavernSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Solve the third cavern puzzle by getting to the other side of the room.", paths.thirdCavernSteps),
    "Solve the third cavern puzzle by getting to the other side of the room."
  )
  self.fourthCavernSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Solve the fourth cavern puzzle by getting to the other side of the room.", paths.fourthCavernSteps),
    "Solve the fourth cavern puzzle by getting to the other side of the room."
  )
  self.fifthCavernSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Solve the fifth cavern puzzle by getting to the other side of the room.", paths.fifthCavernSteps),
    "Solve the fifth cavern puzzle by getting to the other side of the room."
  )
  self.sixthCavernSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Solve the sixth cavern puzzle by getting to the other side of the room.", paths.sixthCavernSteps),
    "Solve the sixth cavern puzzle by getting to the other side of the room."
  )
  self.firstIceBlockSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Push the first ice block in place.", paths.firstIceBlockSteps),
    "Push the first ice block in place."
  )
  self.secondIceBlockSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Push the second ice block in place.", paths.secondIceBlockSteps),
    "Push the second ice block in place."
  )
  self.backToFifthStepsSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Make your way back to the entrance.", paths.backToFifthSteps),
    "Make your way back to the entrance."
  )
  self.upTheLedgeSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Make your way to the crevice to the north.", paths.upTheLedgeSteps),
    "Make your way to the crevice to the north."
  )
  self.backToSixth = LocStep:new(self, "Return via the crevice.", seventhCavernCrevice)
  self.backToFifth = LocStep:new(self, "Return via the crevice.", sixthCavernCrevice)
  self.pickUpStonesSolve = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Make your way to the troll cavern.", paths.pickUpStones):addSubSteps(self.backToFifth, self.backToSixth),
    "Make your way to the troll cavern."
  )
  self.backToSixthWithStones = PuzzleWrapperStep:new(
    self,
    IceMaze:new(self, "Head back through the archway.", paths.backToSixthWithStones),
    "Head back through the archway."
  )

  self.finalPathSolve = PuzzleWrapperStep:new(self, IceMaze:new(self, "Head back west.", paths.finalPath), "Head back west.")
  self.exitSixthCavern = LocStep:new(self, "Click exit-room on the entry archway.", sixthCavernArchway):addDialogStep("Yes.")
  self.toUpperLedge = LocStep:new(self, "Squeeze through the crevice.", lowerLedgeCrevice)
  self.goToRoomSeven = LocStep:new(self, "Make your way to the crevice on the other side.", upperLedgeCrevice)
  self.shoutInPipe = LocStep:new(self, "Study the wall, then blow the horn.", megaphone)
  self.pickUpPoop = LocStep:new(self, "Pick up the stones.", yetiPoop)
  self.exitCave = LocStep:new(self, "Right-click exit-cave on the entry archway.", sixthCavernArchway)
    :addDialogStep("Yes.")
    :addSubSteps(self.backToSixthWithStones)
  self.finishDialogue = DetailedStep:new(self, "Finish the dialogue with the imps.")
  self.stepsToTroll = ConditionalStep:new(self, self.firstStep)
    :addStep(Logic.NOT(self.inWhiteLands), self.talkOrAscend)
    :addStep(self.cavernEntranceReq, self.enterCavern)
    :addStep(self.inFirstCavern, self.firstCavernSolve)
    :addStep(self.inSecondCavern, self.secondCavernSolve)
    :addStep(self.inThirdCavern, self.thirdCavernSolve)
    :addStep(self.inFourthCavern, self.fourthCavernSolve)
    :addStep(self.inFifthCavern, self.fifthCavernSolve)
    :addStep(self.inSixthCavern, self.sixthCavernSolve)
    :addStep(self.outsideCavernsReq, self.firstStep)

  self.iceBlockSteps = ConditionalStep:new(self, self.firstIceBlockSolve)
    :addStep(Logic.NOT(self.inWhiteLands), self.talkOrAscend)
    :addStep(Logic.AND(self.onUpperLedge, self.inSeventhCavern), self.shoutInPipe)
    :addStep(Logic.AND(self.onUpperLedge, self.inSixthCavern), self.goToRoomSeven)
    :addStep(self.atUpperPathEntrance, self.toUpperLedge)
    :addStep(Logic.AND(self.inFifthCavernZone, self.bothIceBlocksSolved), self.upTheLedgeSolve)
    :addStep(Logic.AND(self.atSixthCavernEntrance, self.bothIceBlocksSolved), self.exitSixthCavern)
    :addStep(Logic.AND(self.inSixthCavern, self.bothIceBlocksSolved), self.backToFifthStepsSolve)
    :addStep(self.firstIceBlockSolved, self.secondIceBlockSolve)
  self.pickUpStones = ConditionalStep:new(self, self.backToSixth)
    :addStep(Logic.NOT(self.inWhiteLands), self.talkOrAscend)
    :addStep(Logic.AND(self.inNoCavern, self.poopPickedUp), self.finishDialogue)
    :addStep(Logic.AND(self.inSixthCavern, self.poopPickedUp), self.exitCave)
    :addStep(Logic.AND(self.inSeventhCavern, self.poopPickedUp), self.finalPathSolve)
    :addStep(Logic.AND(self.inSeventhCavern, Logic.NOT(self.onUpperLedge)), self.pickUpPoop)
    :addStep(Logic.AND(self.inSixthCavern, self.onUpperLedge), self.backToFifth)
    :addStep(Logic.AND(self.inFifthCavern, self.poopPickedUp), self.backToSixthWithStones)
    :addStep(Logic.OR(self.inFifthCavern, Logic.AND(self.inSixthCavern, Logic.NOT(self.onUpperLedge))), self.pickUpStonesSolve)
  self.shoutStep = ConditionalStep:new(self, self.shoutInPipe):addStep(Logic.NOT(self.inWhiteLands), self.talkOrAscend)
  self.finishing = ConditionalStep:new(self, self.finishDialogue):addStep(self.enchantedPoop, self.finishWithJack)
end

function MythsOfTheWhiteLands:loadSteps()
  local steps = {}
  steps[0] = self.questStart
  steps[5] = self.questStart
  steps[10] = self.stepsToTroll
  steps[20] = self.iceBlockSteps
  steps[30] = self.shoutStep
  steps[40] = self.pickUpStones
  steps[50] = self.finishing
  return steps
end

function MythsOfTheWhiteLands:getCombatRequirements() return {} end

function MythsOfTheWhiteLands:getRequiredItems() return self.itemReqs end

function MythsOfTheWhiteLands:getSkillRequirements() return self.skillReqs end

function MythsOfTheWhiteLands:getSections()
  return {
    Section:new("Getting started", { self.questStart, self.talkToWizardIsidor }),
    Section:new("Sliding around", {
      self.firstStep,
      self.firstCavernSolve,
      self.secondCavernSolve,
      self.thirdCavernSolve,
      self.fourthCavernSolve,
      self.fifthCavernSolve,
      self.sixthCavernSolve,
    }),
    Section:new("Creating a path", { self.firstIceBlockSolve, self.secondIceBlockSolve }),
    Section:new("From up above", {
      self.backToFifthStepsSolve,
      self.exitSixthCavern,
      self.upTheLedgeSolve,
      self.toUpperLedge,
      self.goToRoomSeven,
      self.shoutInPipe,
    }),
    Section:new("Fetch quest", {
      self.pickUpStonesSolve,
      self.pickUpPoop,
    }),
    Section:new("Finishing up", { self.finalPathSolve, self.exitCave, self.finishDialogue, self.finishWithJack }),
  }
end

function MythsOfTheWhiteLands:getRewards()
  return {
    Reward:questPoints(2),
    Reward:new("Antique lamp (500 experience)"),
    Reward:new("Coins (if you talk to Jack after logging out or speaking to Explorer Jack later on)"),
    Reward:new("Access to Land of Snow", "UNLOCK"),
  }
end

return MythsOfTheWhiteLands
