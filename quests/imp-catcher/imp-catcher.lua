local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local BEAM = wp(3101, 3154, 0)
local MIZGOG = wp(3109, 3148, 1)
local LUMBRIDGE_KITCHEN = wp(3208, 3214, 0)
local KITCHEN_SINK = wp(3205, 3215, 0)
local KITCHEN_RANGE = wp(3212, 3215, 0)
local WATER_IMP = wp(3184, 3166, 0)
local FIRE_IMP = wp(3309, 3257, 0)
local EARTH_IMP = wp(3303, 3478, 0)
local AIR_IMP = wp(3127, 3410, 0)
-- The beads appear on these tiles, which for the air imp is a walk from where he stands.
local WATER_BEAD = wp(3184, 3165, 0)
local FIRE_BEAD = wp(3317, 3252, 0)
local EARTH_BEAD = wp(3303, 3477, 0)
local AIR_BEAD = wp(3123, 3396, 0)

local MIZGOGS = { id.NPC.ARIANE1_MIZGOG, id.NPC.WIZARD_MIZGOG, id.NPC.LOVE_WIZARDSTOWER_MIZGOG }
local WATER_IMPS = { id.NPC.IMP_WHITE_MULTI, id.NPC.IMP_WHITE_SICK, id.NPC.IMP_WHITE_HEALTHY }
local FIRE_IMPS = { id.NPC.IMP_YELLOW_MULTI, id.NPC.IMP_YELLOW_ANGRY, id.NPC.IMP_YELLOW_CALM }
local FIGHTING_FIRE_IMP = id.NPC.IMP_YELLOW_COMBAT
local EARTH_IMPS = { id.NPC.IMP_BLACK_MULTI, id.NPC.IMP_BLACK_SAD, id.NPC.IMP_BLACK_HAPPY }
local AIR_IMPS = {
  id.NPC.IMP_RED_ENERGETIC_MULTI,
  id.NPC.IMP_RED_ENERGETIC,
  id.NPC.IMP_RED_EXERCISED_MULTI,
  id.NPC.IMP_RED_EXERCISED,
}
local RACING_AIR_IMP = id.NPC.IMP_RED_RACER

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
local WATER_VOMIT = { id.Loc.IMP_WHITE_MULTI, id.Loc.IMP_WHITE_VOMIT }
local FIRE_VOMIT = { id.Loc.IMP_YELLOW_MULTI, id.Loc.IMP_YELLOW_VOMIT }
local EARTH_VOMIT = { id.Loc.IMP_BLACK_MULTI, id.Loc.IMP_BLACK_VOMIT }
local AIR_VOMIT = { id.Loc.IMP_RED_MULTI, id.Loc.IMP_RED_VOMIT }
local RACE_CHECKPOINT = id.Loc.IMP_RED_RACE

local HOT_WATER_LINE = "Have you tried a bowl of hot water?"
local CHEER_UP_LINES = {
  "Why would he be disappointed?",
  "Some days you'll have setbacks.",
  "Take your time. No one is rushing you",
}

---@class ImpCatcher: QuestHelper
local ImpCatcher = QuestHelper:new("Imp Catcher", "IMP_CATCHER")

function ImpCatcher:setupZones()
  self.towerFirst = Zone:new(wp(3088, 3134, 1), wp(3118, 3175, 1))
  self.towerSecond = Zone:new(wp(3088, 3134, 2), wp(3118, 3175, 2))
  self.towerRoof = Zone:new(wp(3088, 3134, 3), wp(3118, 3175, 3))
end

function ImpCatcher:setupRequirements()
  self.hotWater = ItemRequirement:new("Bowl of hot water", id.Obj.BOWL_HOT_WATER):setHighlightInInventory(true):setObtainableDuringQuest()
  self.bowlOfWater = ItemRequirement:new("Bowl of water", id.Obj.BOWL_WATER):setHighlightInInventory(true)
  self.bowl = ItemRequirement:new("Bowl", id.Obj.BOWL_EMPTY):setHighlightInInventory(true)
  self.message = ItemRequirement:new("Message from Mizgog", id.Obj.IMP_NOTE):setHighlightInInventory(true)

  self.phlegmaticBead = ItemRequirement:new("Phlegmatic bead", id.Obj.IMP_WHITE_BEAD)
  self.cholericBead = ItemRequirement:new("Choleric bead", id.Obj.IMP_YELLOW_BEAD)
  self.melancholicBead = ItemRequirement:new("Melancholic bead", id.Obj.IMP_BLACK_BEAD)
  self.sanguineBead = ItemRequirement:new("Sanguine bead", id.Obj.IMP_RED_BEAD)
  self.beads = { self.phlegmaticBead, self.cholericBead, self.melancholicBead, self.sanguineBead }
  self.allBeads = Logic.AND(self.phlegmaticBead, self.cholericBead, self.melancholicBead, self.sanguineBead)
  local banked = {}
  for _, bead in ipairs(self.beads) do
    banked[#banked + 1] = Logic.AND(Logic.NOT(bead), bead:copy():alsoCheckBank())
  end
  self.beadsInBank = Logic.OR(table.unpack(banked))

  self.itemReqs = { ItemRequirement:new("Bowl of hot water (or a bowl to make one)", id.Obj.BOWL_HOT_WATER) }

  -- Each imp's var runs 1 (not met), 2 (needs your help), 3 (ready to cough up the bead),
  -- 4 (bead lying in the vomit) and 5 (bead taken).
  self.noteRead = VarRequirement:new("IMP_NOTE", 1)
  local function imp(var)
    return {
      var = var,
      started = Logic.AND(VarRequirement:new(var, 2, ">="), VarRequirement:new(var, 5, "<")),
      done = VarRequirement:new(var, 5, ">="),
    }
  end
  self.waterImp = imp("IMP_WHITE")
  self.fireImp = imp("IMP_YELLOW")
  self.earthImp = imp("IMP_BLACK")
  self.airImp = imp("IMP_RED")
  self.allImpsHelped = Logic.AND(self.waterImp.done, self.fireImp.done, self.earthImp.done, self.airImp.done)
  self.noImpStarted = Logic.AND(
    VarRequirement:new("IMP_WHITE", 2, "<"),
    VarRequirement:new("IMP_YELLOW", 2, "<"),
    VarRequirement:new("IMP_BLACK", 2, "<"),
    VarRequirement:new("IMP_RED", 2, "<")
  )

  self.raceIsOn = NpcRequirement:new("Racing the sanguine imp", RACING_AIR_IMP)

  self.onTheFirstFloor = ZoneRequirement:new(self.towerFirst, false, "On the first floor of the Wizards' Tower")
  self.onTheSecondFloor = ZoneRequirement:new(self.towerSecond)
  self.onTheRoof = ZoneRequirement:new(self.towerRoof)
end

---Mizgog is one beam ride up from the ground floor. From higher up, the beam goes back down.
---@param text string
---@return ConditionalStep
function ImpCatcher:upToMizgog(text)
  ---@param floor integer
  ---@param instruction string
  ---@param option string
  ---@return LocStep
  local function beamOn(floor, instruction, option)
    return LocStep:new(self, instruction, BEAMS, wp(BEAM.x, BEAM.z, floor)):addDialogStep(option)
  end
  local descend = "Descend the beam to the first floor."
  return ConditionalStep:new(self, beamOn(0, text, "Ascend"))
    :addStep(self.onTheSecondFloor, beamOn(2, descend, "Descend"))
    :addStep(self.onTheRoof, beamOn(3, descend, "Descend"))
end

---Every imp goes the same way: talk to it, help it, talk to it again, then take the bead it coughs up.
---@param imp table
---@param talk Step
---@param help Step
---@param talkAgain Step
---@param takeBead Step
---@return ConditionalStep
function ImpCatcher:errand(imp, talk, help, talkAgain, takeBead)
  return ConditionalStep:new(self, talk)
    :addStep(VarRequirement:new(imp.var, 4), takeBead)
    :addStep(VarRequirement:new(imp.var, 3), talkAgain)
    :addStep(VarRequirement:new(imp.var, 2), help)
end

function ImpCatcher:setupSteps()
  self.goToMizgog =
    self:upToMizgog("Go to the Wizards' Tower, south of Draynor Village, and ascend the beam once to reach the first floor.")
  self.talkToMizgog = NpcStep:new(self, "Talk to Wizard Mizgog in the south-east room of the first floor.", MIZGOGS, MIZGOG)
    :addDialogStep("Can I help you?")
    :addDialogStep("Accept quest")
  self.startQuest = ConditionalStep:new(self, self.goToMizgog):addStep(self.onTheFirstFloor, self.talkToMizgog)

  self.readMessage = DetailedStep:new(self, "Read the message from Mizgog in your backpack.", nil, self.message)

  -- Phlegmatic imp, water ruins
  self.talkToWaterImp = NpcStep:new(
    self,
    "Talk to the phlegmatic imp by the water ruins, on the west side of Lumbridge Swamp just east of the Wizards' Tower.",
    WATER_IMPS,
    WATER_IMP
  ):addDialogStep(HOT_WATER_LINE)
  self.getBowl = ObjStep:new(
    self,
    "Pick up the bowl in the Lumbridge Castle kitchen, or buy one from a general store.",
    id.Obj.BOWL_EMPTY,
    LUMBRIDGE_KITCHEN
  )
  self.fillBowl = LocStep:new(
    self,
    "Fill the bowl at the sink in the Lumbridge Castle kitchen, or at any other water source.",
    id.Loc.BUILD_IMP_LUMBRIDGE_SINK,
    KITCHEN_SINK,
    self.bowl
  )
  self.heatWater = LocStep:new(
    self,
    "Use the bowl of water on the cooking range. Without Cook's Assistant, use the range in the house south of Bob's Axes, or any fire.",
    id.Loc.COOKSQUESTRANGE,
    KITCHEN_RANGE,
    self.bowlOfWater
  )
  self.giveHotWater = NpcStep
    :new(self, "Talk to the phlegmatic imp again with the bowl of hot water.", WATER_IMPS, WATER_IMP, self.hotWater)
    :addDialogStep(HOT_WATER_LINE)
  self.makeHotWater = ConditionalStep:new(self, self.getBowl)
    :addStep(self.hotWater, self.giveHotWater)
    :addStep(self.bowlOfWater, self.heatWater)
    :addStep(self.bowl, self.fillBowl)
  self.talkToWaterImpAgain = NpcStep:new(self, "Talk to the phlegmatic imp again.", WATER_IMPS, WATER_IMP):addDialogStep("Yes")
  self.takeWaterBead = LocStep:new(self, "Take the phlegmatic bead from the vomit.", WATER_VOMIT, WATER_BEAD)
  self.waterErrand = self:errand(self.waterImp, self.talkToWaterImp, self.makeHotWater, self.talkToWaterImpAgain, self.takeWaterBead)

  -- Choleric imp, fire ruins
  self.talkToFireImp =
    NpcStep:new(self, "Talk to the choleric imp by the fire ruins, north of Al Kharid. He will attack you.", FIRE_IMPS, FIRE_IMP)
  self.fightFireImp = NpcStep:new(
    self,
    "Defeat the choleric imp (level 5). If he isn't fighting you, talk to him again.",
    { FIGHTING_FIRE_IMP, table.unpack(FIRE_IMPS) },
    FIRE_IMP
  )
  self.talkToFireImpAgain = NpcStep:new(self, "Talk to the choleric imp again.", FIRE_IMPS, FIRE_IMP):addDialogStep("Yes")
  self.takeFireBead = LocStep:new(self, "Take the choleric bead from the vomit.", FIRE_VOMIT, FIRE_BEAD)
  self.fireErrand = self:errand(self.fireImp, self.talkToFireImp, self.fightFireImp, self.talkToFireImpAgain, self.takeFireBead)

  -- Melancholic imp, earth ruins
  self.talkToEarthImp = NpcStep:new(
    self,
    "Talk to the melancholic imp by the earth ruins, north-east of Varrock and just south of Fort Forinthry.",
    EARTH_IMPS,
    EARTH_IMP
  )
  self.cheerUpEarthImp = NpcStep:new(self, "Cheer up the melancholic imp.", EARTH_IMPS, EARTH_IMP)
  for _, line in ipairs(CHEER_UP_LINES) do
    self.talkToEarthImp:addDialogStep(line)
    self.cheerUpEarthImp:addDialogStep(line)
  end
  self.talkToEarthImpAgain = NpcStep:new(self, "Talk to the melancholic imp again.", EARTH_IMPS, EARTH_IMP):addDialogStep("Yes")
  self.takeEarthBead = LocStep:new(self, "Take the melancholic bead from the vomit.", EARTH_VOMIT, EARTH_BEAD)
  self.earthErrand = self:errand(self.earthImp, self.talkToEarthImp, self.cheerUpEarthImp, self.talkToEarthImpAgain, self.takeEarthBead)

  -- Sanguine imp, air ruins
  self.talkToAirImp =
    NpcStep:new(self, "Talk to the sanguine imp by the air ruins, west of Varrock and south-east of Barbarian Village.", AIR_IMPS, AIR_IMP)
  self.startRace = NpcStep:new(self, "Talk to the sanguine imp to start the race around the altar.", AIR_IMPS, AIR_IMP)
  self.runTheRace = LocStep:new(
    self,
    "Run into each checkpoint around the altar as it appears. The imp slows down as he tires, so keep going until you win.",
    RACE_CHECKPOINT,
    AIR_IMP
  )
  self.race = ConditionalStep:new(self, self.startRace):addStep(self.raceIsOn, self.runTheRace)
  self.talkToAirImpAgain = NpcStep:new(self, "Talk to the sanguine imp again.", AIR_IMPS, AIR_IMP):addDialogStep("Yes")
  self.takeAirBead = LocStep:new(self, "Take the sanguine bead from the vomit.", AIR_VOMIT, AIR_BEAD)
  self.airErrand = self:errand(self.airImp, self.talkToAirImp, self.race, self.talkToAirImpAgain, self.takeAirBead)

  -- Back to Mizgog
  self.withdrawBeads = DetailedStep:new(self, "Withdraw the beads from your bank.")
  self.returnToMizgog = self:upToMizgog("Return to the Wizards' Tower and ascend the beam once to reach the first floor.")
  self.handInBeads = NpcStep:new(self, "Give Wizard Mizgog the four beads.", MIZGOGS, MIZGOG, table.unpack(self.beads))
    :addDialogStep("I've got all four beads.")
  self.returnBeads = ConditionalStep:new(self, self.returnToMizgog):addStep(self.onTheFirstFloor, self.handInBeads)

  -- The beads can be fetched in any order. Finish an imp you have started before moving on, then
  -- go round the rest from the tower: water, fire, earth, air.
  self.catchTheImps = ConditionalStep:new(self, self.waterErrand)
    :addStep(Logic.AND(self.allImpsHelped, Logic.NOT(self.allBeads), self.beadsInBank), self.withdrawBeads)
    :addStep(self.allImpsHelped, self.returnBeads)
    :addStep(Logic.AND(self.message, Logic.NOT(self.noteRead), self.noImpStarted), self.readMessage)
    :addStep(self.waterImp.started, self.waterErrand)
    :addStep(self.fireImp.started, self.fireErrand)
    :addStep(self.earthImp.started, self.earthErrand)
    :addStep(self.airImp.started, self.airErrand)
    :addStep(Logic.NOT(self.waterImp.done), self.waterErrand)
    :addStep(Logic.NOT(self.fireImp.done), self.fireErrand)
    :addStep(Logic.NOT(self.earthImp.done), self.earthErrand)
    :addStep(Logic.NOT(self.airImp.done), self.airErrand)
end

function ImpCatcher:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.catchTheImps,
  }
end

function ImpCatcher:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function ImpCatcher:getRecommendedItems()
  return {
    Requirement:new("Lumbridge lodestone, for the water ruins"),
    Requirement:new("Al Kharid lodestone, for the fire ruins"),
    Requirement:new("Fort Forinthry lodestone, for the earth ruins"),
    Requirement:new("Edgeville lodestone, for the air ruins"),
  }
end

---@return Requirement[]
function ImpCatcher:getCombatRequirements() return { Combat:new("Choleric imp", FIGHTING_FIRE_IMP, 5) } end

function ImpCatcher:getSections()
  return {
    Section:new("Starting off", { self.goToMizgog, self.talkToMizgog, self.readMessage }),
    Section:new("Phlegmatic bead", {
      self.talkToWaterImp,
      self.getBowl,
      self.fillBowl,
      self.heatWater,
      self.giveHotWater,
      self.talkToWaterImpAgain,
      self.takeWaterBead,
    }, { self.hotWater }),
    Section:new("Choleric bead", { self.talkToFireImp, self.fightFireImp, self.talkToFireImpAgain, self.takeFireBead }),
    Section:new("Melancholic bead", { self.talkToEarthImp, self.cheerUpEarthImp, self.talkToEarthImpAgain, self.takeEarthBead }),
    Section:new("Sanguine bead", { self.talkToAirImp, self.startRace, self.runTheRace, self.talkToAirImpAgain, self.takeAirBead }),
    Section:new("Returning the beads", { self.withdrawBeads, self.returnToMizgog, self.handInBeads }, self.beads),
  }
end

function ImpCatcher:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.MAGIC, 875),
    Reward:item("Amulet of accuracy", 1, id.Obj.AMULET_OF_ACCURACY),
    Reward:new("Wizard Mizgog will sell you amulets of accuracy for 5,000 coins"),
  }
end

return ImpCatcher
