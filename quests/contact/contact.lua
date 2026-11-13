local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")

local Combat = require("src/requirements/combat")
local ItemRequirement = require("src/requirements/item")
local Requirement = require("src/requirements/requirement")
local ZoneRequirement = require("src/requirements/zone")

local Coords = require("src/coords")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local C = CoordGrid.new

local LIGHT_SOURCES = {
  id.Obj.TORCH_LIT,
  id.Obj.LIT_CANDLE,
  id.Obj.LIT_BLACK_CANDLE,
  id.Obj.OIL_LAMP_LIT,
  id.Obj.CANDLE_LANTERN_LIT,
  id.Obj.CANDLE_LANTERN_BLACK_LIT,
  id.Obj.OIL_LANTERN_LIT,
  id.Obj.BULLSEYE_LANTERN_LIT,
  id.Obj.TOG_SAPPHIRE_LANTERN_LIT,
  id.Obj.BULLSEYE_LANTERN_LIT_LUNAR_QUEST,
  id.Obj.CAVE_GOBLIN_MINING_HELMET_LIT,
  id.Obj.ATSEER_SEERS_HEADBAND,
  id.Obj.ATSEER_SEERS_HEADBAND2,
  id.Obj.ATSEER_SEERS_HEADBAND3,
  id.Obj.ATSEER_SEERS_HEADBAND4,
  id.Obj.TRH46_FLAMING_HEAD,
  id.Obj.INVENT_LIGHTBULB_HAT,
  id.Obj.SKILLCAPE_FIREMAKING,
  id.Obj.SKILLCAPE_FIREMAKING_TRIMMED_HOODED,
  id.Obj.SKILLCAPE_120_FIREMAKING,
  id.Obj.SKILLCAPE_INVERTED_120_FIREMAKING,
  id.Obj.SKILLCAPE_MAX,
}

---@class Contact: QuestHelper
local Contact = QuestHelper:new("Contact!", "CONTACT")

function Contact:setupZones()
  self.sophanemTemple = C(0, 51, 42, 47, 40)
  self.sophanemCity = Coords.Zone:new(C(0, 51, 42, 0, 0), C(0, 51, 44, 63, 63))
  self.sophanemBankLevel = Coords.Zone:new(43 * 256 + 80)
  self.sophanemDungeon = Coords.Zone:new(C(2, 51, 144, 0, 0), C(2, 51, 144, 63, 63))
  self.sophanemDungeonLowerFloor = Coords.Zone:new(C(0, 51, 144, 0, 0), C(0, 51, 144, 63, 63))
  self.kaleefBodyArea = Coords.Zone:new(C(0, 50, 144, 0, 0), C(0, 50, 144, 63, 63))
end

function Contact:setupRequirements()
  self.lightSource = ItemRequirement:new("A lit light source, or a cape or headband that acts as one", LIGHT_SOURCES):includeWorn()
  self.itemReqs = { self.lightSource }
  self.combatGear = Requirement:new("Combat gear for the level 86 Giant Scarab"):setGearPreference("combat")
  self.itemRecs = {
    Requirement:new("Food and antipoison for the level 86 Giant Scarab"),
    Requirement:new("Waterskins for the desert heat"),
  }
  self.parchment = ItemRequirement:new("Kaleef's parchment", id.Obj.CONTACT_KALEEF_SCROLL):setHighlightInInventory(true)
  self.keris = ItemRequirement:new("Keris", id.Obj.CONTACT_KERIS)
end

function Contact:setupSteps()
  local bodyCoord = C(0, 50, 144, 39, 27)
  local highPriest = id.NPC.ICS_LITTLE_HIPRIEST_TOWN
  local jex = id.NPC.CONTACT_JEX
  local maisa = id.NPC.CONTACT_MAISA_MULTI
  local osmanAtGate = id.NPC.CONTACT_OSMAN_DESERT_MULTI
  local osmanAtPalace = { id.NPC.OZAN2_OSMAN, id.NPC.OZAN1_OSMAN_MULTI }
  local giantScarab = id.NPC.CONTACT_SCARAB_BOSS

  self.stepStart = NpcStep:new(self, "Talk to the High Priest to begin the quest and watch cutscene.", highPriest, self.sophanemTemple)
    :addDialogStep("Accept quest")
    :addDialogStep("Is there any way between Menaphos and Sophanem from below?")

  self.stepJex = NpcStep:new(self, "Talk to Jex outside the north-east building in Sophanem.", jex, C(0, 51, 43, 38, 49))

  self.stepEnterBankLevel = LocStep:new(
    self,
    "Open the church trapdoor east of Jex and descend to the bank level.",
    id.Loc.CONTACT_TEMPLE_TRAPDOOR_OPEN,
    C(0, 51, 43, 51, 45)
  )
  self.stepEnterDungeonMaze = DetailedStep
    :new(
      self,
      "Open the trapdoor and climb down to enter the dungeon maze. A Sophanem Guard sells a torch for 200 coins if you need a light source.",
      C(0, 43, 80, 14, 10)
    )
    :addTiles({ C(0, 43, 80, 14, 10) })
  self.stepDungeon = ConditionalStep:new(self, self.stepEnterBankLevel)
    :addStep(ZoneRequirement:new(self.sophanemBankLevel), self.stepEnterDungeonMaze)

  -- Mark non-spear maze hazards red; the spear traps and boss ladder use loc highlights.
  local redMazeHazards = {
    C(2, 51, 144, 7, 6),
    C(2, 51, 144, 10, 5),
    C(2, 51, 144, 11, 5),
    C(2, 51, 144, 12, 4),
    C(2, 51, 144, 13, 4),
    C(2, 51, 144, 14, 5),
    C(2, 51, 144, 15, 5),
    C(2, 51, 144, 19, 4),
    C(2, 51, 144, 20, 4),
    C(2, 51, 144, 21, 5),
    C(2, 51, 144, 22, 5),
    C(2, 51, 144, 12, 29),
    C(2, 51, 144, 13, 30),
    C(2, 51, 144, 14, 30),
    C(2, 51, 144, 9, 30),
    C(2, 51, 144, 10, 30),
    C(2, 51, 144, 11, 29),
    C(2, 51, 144, 32, 13),
    C(2, 51, 144, 32, 14),
    C(2, 51, 144, 33, 11),
    C(2, 51, 144, 33, 12),
    C(2, 51, 144, 21, 33),
    C(2, 51, 144, 22, 52),
    C(2, 51, 144, 25, 27),
    C(2, 51, 144, 26, 27),
    C(2, 51, 144, 27, 26),
    C(2, 51, 144, 28, 26),
    C(2, 51, 144, 29, 27),
    C(2, 51, 144, 30, 27),
    C(2, 51, 144, 36, 51),
    C(2, 51, 144, 36, 52),
    C(2, 51, 144, 37, 51),
    C(2, 51, 144, 37, 52),
    C(2, 51, 144, 46, 51),
    C(2, 51, 144, 46, 52),
    C(2, 51, 144, 47, 51),
    C(2, 51, 144, 47, 52),
    C(2, 51, 144, 36, 32),
    C(2, 51, 144, 43, 35),
    C(2, 51, 144, 45, 43),
    C(2, 51, 144, 46, 43),
    C(2, 51, 144, 47, 44),
    C(2, 51, 144, 48, 44),
    C(2, 51, 144, 49, 43),
    C(2, 51, 144, 50, 43),
    C(2, 51, 144, 51, 44),
    C(2, 51, 144, 52, 44),
    C(2, 51, 144, 53, 43),
    C(2, 51, 144, 54, 43),
    C(2, 51, 144, 49, 21),
    C(2, 51, 144, 49, 22),
    C(2, 51, 144, 50, 19),
    C(2, 51, 144, 50, 20),
    C(2, 51, 144, 52, 17),
    C(2, 51, 144, 53, 17),
    C(2, 51, 144, 54, 16),
    C(2, 51, 144, 55, 16),
    C(2, 51, 144, 56, 17),
  }

  local mazeLocCoords = {
    C(2, 51, 144, 15, 25),
    C(2, 51, 144, 15, 26),
    C(2, 51, 144, 17, 25),
    C(2, 51, 144, 17, 26),
    C(2, 51, 144, 23, 7),
    C(2, 51, 144, 25, 7),
    C(2, 51, 144, 41, 20),
    C(2, 51, 144, 41, 22),
    C(2, 51, 144, 42, 20),
    C(2, 51, 144, 42, 22),
    C(2, 51, 144, 43, 24),
    C(2, 51, 144, 43, 26),
    C(2, 51, 144, 44, 24),
    C(2, 51, 144, 44, 26),
    C(2, 51, 144, 52, 26),
    C(2, 51, 144, 52, 27),
    C(2, 51, 144, 54, 26),
    C(2, 51, 144, 54, 27),
    C(2, 51, 144, 56, 36),
    C(2, 51, 144, 56, 37),
    C(2, 51, 144, 58, 36),
    C(2, 51, 144, 58, 37),
  }

  self.stepClimbBackToMaze = LocStep:new(
    self,
    "If you fall to the lower floor, climb the ladder in the south-west corner to return to the maze next to the boss ladder.",
    id.Loc.CONTACT_UG_LADDER_TWOFLOORS,
    C(0, 51, 144, 3, 5)
  ):addCoords(C(0, 51, 144, 3, 5))

  local mazeRoute = {
    C(2, 51, 144, 54, 57),
    C(2, 51, 144, 54, 49),
    C(2, 51, 144, 50, 49),
    C(2, 51, 144, 49, 56),
    C(2, 51, 144, 42, 57),
    C(2, 51, 144, 41, 58),
    C(2, 51, 144, 32, 58),
    C(2, 51, 144, 32, 52),
    C(2, 51, 144, 34, 52),
    C(2, 51, 144, 35, 51),
    C(2, 51, 144, 39, 51),
    C(2, 51, 144, 39, 49),
    C(2, 51, 144, 42, 48),
    C(2, 51, 144, 42, 47),
    C(2, 51, 144, 45, 44),
    C(2, 51, 144, 46, 44),
    C(2, 51, 144, 47, 43),
    C(2, 51, 144, 49, 44),
    C(2, 51, 144, 50, 44),
    C(2, 51, 144, 51, 43),
    C(2, 51, 144, 53, 44),
    C(2, 51, 144, 57, 44),
    C(2, 51, 144, 57, 30),
    C(2, 51, 144, 49, 30),
    C(2, 51, 144, 48, 33),
    C(2, 51, 144, 45, 36),
    C(2, 51, 144, 41, 36),
    C(2, 51, 144, 41, 38),
    C(2, 51, 144, 39, 39),
    C(2, 51, 144, 34, 39),
    C(2, 51, 144, 33, 38),
    C(2, 51, 144, 33, 36),
    C(2, 51, 144, 34, 34),
    C(2, 51, 144, 37, 34),
    C(2, 51, 144, 37, 22),
    C(2, 51, 144, 38, 21),
    C(2, 51, 144, 45, 21),
    C(2, 51, 144, 45, 18),
    C(2, 51, 144, 44, 17),
    C(2, 51, 144, 34, 17),
    C(2, 51, 144, 34, 14),
    C(2, 51, 144, 34, 10),
    C(2, 51, 144, 32, 9),
    C(2, 51, 144, 22, 9),
    C(2, 51, 144, 18, 11),
    C(2, 51, 144, 16, 11),
    C(2, 51, 144, 14, 10),
    C(2, 51, 144, 12, 10),
    C(2, 51, 144, 9, 12),
    C(2, 51, 144, 7, 12),
    C(2, 51, 144, 6, 13),
    C(2, 51, 144, 4, 13),
  }

  self.bossLadderArea = Coords.Zone:new(C(2, 51, 144, 3, 12), C(2, 51, 144, 5, 14))

  local function mazeRouteStep(text)
    return LocStep:new(self, text, id.Loc.CONTACT_SPEARTRAP, C(2, 51, 144, 54, 57))
      :addCoords(mazeLocCoords)
      :hideArrow()
      :addTiles(redMazeHazards, { colour = 0xFF3030, fill = 0x501010, blocksRoute = true })
      :addRoute(table.unpack(mazeRoute))
  end

  local function mazeStep(text, ladderText)
    local stepLadder = LocStep:new(self, ladderText, id.Loc.CONTACT_UG_BOSS_LADDER, C(2, 51, 144, 4, 13))
    return ConditionalStep:new(self, mazeRouteStep(text))
      :addStep(ZoneRequirement:new(self.bossLadderArea), stepLadder)
      :addSubSteps(self.stepClimbBackToMaze)
  end

  self.stepMaze =
    mazeStep("Follow the marked route through the maze to the boss ladder. Avoid the marked traps.", "Climb down the boss ladder.")

  self.stepDungeon:addStep(ZoneRequirement:new(self.sophanemDungeonLowerFloor), self.stepClimbBackToMaze)
  self.stepDungeon:addStep(ZoneRequirement:new(self.sophanemDungeon), self.stepMaze)

  self.stepSearchBody = LocStep:new(self, "Search Kaleef's body to find the parchment.", id.Loc.CONTACT_DEAD_BODY_KALEEF, bodyCoord)
    :addCoords(bodyCoord)
  self.stepReadParchment = DetailedStep:new(self, "Read Kaleef's parchment.", nil, self.parchment)
  self.stepParchment = ConditionalStep:new(self, self.stepSearchBody):addStep(self.parchment, self.stepReadParchment)

  self.stepDungeon:addStep(ZoneRequirement:new(self.kaleefBodyArea), self.stepParchment)

  self.stepMaisa = NpcStep:new(self, "Talk to Maisa west of Kaleef's body.", maisa, C(0, 50, 144, 18, 30))
    :addDialogStep("Draynor Village")
    :addDialogStep("Ozan and Leela")

  self.stepOsman = NpcStep:new(self, "Talk to Osman in the Al Kharid palace.", osmanAtPalace, C(0, 51, 49, 26, 21))
    :addDialogStep("I want to talk to you about Sophanem")
    :addDialogStep("It would drive a wedge between the Menaphite cities")

  self.stepOsmanGate = NpcStep:new(self, "Talk to Osman outside the northern Sophanem gate.", osmanAtGate, C(0, 51, 44, 28, 5))
    :addDialogStep("I know of a secret entrance to the north")

  self.stepReturnEnterBankLevel =
    LocStep:new(self, "Open the temple trapdoor to reach Sophanem's bank level.", id.Loc.CONTACT_TEMPLE_TRAPDOOR_OPEN, C(0, 51, 43, 51, 45))
  self.stepReturnEnterMaze = DetailedStep
    :new(
      self,
      "Open the trapdoor and climb down to enter the dungeon maze. A Sophanem Guard sells a torch for 200 coins if you need a light source.",
      C(0, 43, 80, 14, 10)
    )
    :addTiles({ C(0, 43, 80, 14, 10) })
  self.stepReturnMaze =
    mazeStep("Retrace the marked route through the maze to the boss ladder. Avoid the marked traps.", "Climb down the boss ladder.")

  self.stepScarab = NpcStep:new(self, "Kill the level 86 Giant Scarab and take the Keris.", giantScarab, bodyCoord)
    :addRequirements(self.combatGear)

  local function returnToKaleefArea(stepAtBody)
    return ConditionalStep:new(self, self.stepReturnEnterBankLevel)
      :addStep(ZoneRequirement:new(self.sophanemDungeonLowerFloor), self.stepClimbBackToMaze)
      :addStep(ZoneRequirement:new(self.sophanemCity), self.stepReturnEnterBankLevel)
      :addStep(ZoneRequirement:new(self.sophanemBankLevel), self.stepReturnEnterMaze)
      :addStep(ZoneRequirement:new(self.sophanemDungeon), self.stepReturnMaze)
      :addStep(ZoneRequirement:new(self.kaleefBodyArea), stepAtBody)
  end

  self.stepReturnMaisa = returnToKaleefArea(self.stepMaisa)
  self.stepReturnBody = returnToKaleefArea(self.stepScarab)

  self.stepPickUpKeris = ObjStep:new(self, "Pick up the Keris dropped by the Giant Scarab.", id.Obj.CONTACT_KERIS, bodyCoord)

  self.stepFinish =
    NpcStep:new(self, "Speak to the High Priest in Sophanem to complete Contact! and claim your reward.", highPriest, self.sophanemTemple)
  self.stepKeris = ConditionalStep:new(self, self.stepPickUpKeris, "Pick up the Keris dropped by the Giant Scarab.")
    :addStep(self.keris, self.stepFinish)
end

function Contact:loadSteps()
  local steps = { [0] = self.stepStart }

  -- Values 10-20 stay with the High Priest dialogue
  steps[10] = self.stepStart
  steps[20] = self.stepStart
  steps[30] = self.stepJex
  steps[40] = self.stepDungeon
  steps[50] = self.stepReturnMaisa
  steps[60] = self.stepOsman
  steps[70] = self.stepOsmanGate
  steps[90] = self.stepReturnBody
  -- Keep the return route active during the fight so leaving Sophanem or the dungeon still guides
  -- the player back to the Giant Scarab.
  steps[100] = self.stepReturnBody
  steps[120] = self.stepKeris

  return steps
end

function Contact:getSections()
  return {
    Section:new("Starting Contact!", { self.stepStart, self.stepJex }),
    Section:new("Sophanem dungeon", {
      self.stepEnterBankLevel,
      self.stepEnterDungeonMaze,
      self.stepMaze,
      self.stepSearchBody,
      self.stepReadParchment,
      self.stepMaisa,
    }, { self.lightSource }),
    Section:new("Osman's help", { self.stepOsman, self.stepOsmanGate }),
    Section:new("The Giant Scarab", {
      self.stepReturnEnterBankLevel,
      self.stepReturnEnterMaze,
      self.stepReturnMaze,
      self.stepScarab,
      self.stepPickUpKeris,
      self.stepFinish,
    }, { self.lightSource }, { self.combatGear }),
  }
end

function Contact:getRequiredItems() return self.itemReqs end

function Contact:getRecommendedItems() return self.itemRecs end

function Contact:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.THIEVING, 7000),
    Reward:new("Two 7,000 XP combat lamps (Summoning requires level 30)"),
    Reward:item("Keris", 1, id.Obj.CONTACT_KERIS),
    Reward:new("Access to the Sophanem bank and one-way passage from Menaphos to Sophanem"),
  }
end

function Contact:getCombatRequirements()
  return {
    Combat:new("Giant Scarab", id.NPC.CONTACT_SCARAB_BOSS, 86),
  }
end

return Contact
