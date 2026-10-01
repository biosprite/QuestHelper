local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")
local VarCountRequirement = require("src/requirements/varcount")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local ACCEPTED = 5
local CULLING_DEMONS = 15
local WATCHING_RECORDING = 20
local MAX_PROGRESS = 29
local DEMONS_NEEDED = 144

local ANNE = wp(3136, 3535, 0)

---@class CivilWarI: QuestHelper
local CivilWarI = QuestHelper:new("Civil War I (miniquest)", "ZAMORAK_CIVIL_WAR_1")

---@return nil
function CivilWarI:setupZones()
  self.castleFirst = Zone:new(wp(2960, 3328, 1), wp(3005, 3356, 1))
  self.castleSecond = Zone:new(wp(2960, 3328, 2), wp(3005, 3356, 2))
end

---@return nil
function CivilWarI:setupRequirements()
  self.demonsSlain =
    VarCountRequirement:new("Demons killed in the Wilderness (Gross Misconduct)", "WILDY_CHEEVO_DEMONS_SLAIN", DEMONS_NEEDED)
  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.inCastleFirst = ZoneRequirement:new(self.castleFirst)
  self.inCastleSecond = ZoneRequirement:new(self.castleSecond)

  self.generalReqs = { self.demonsSlain }
  self.itemReqs = { self.freeSlot }
end

---@return nil
function CivilWarI:setupSteps()
  self.talkToAdrasteia = NpcStep:new(
    self,
    "Talk to Adrasteia in the Falador Castle throne room, and keep talking until she tells you about Anne's letter.",
    { id.NPC.ADRASTEIA_THRONE_ROOM_MULTI, id.NPC.ADRASTEIA },
    wp(2981, 3343, 2)
  )
  self.climbCastleLadder = LocStep:new(
    self,
    "Go to Falador Castle and climb up the ladder in the east wing.",
    id.Loc.FAI_FALADOR_CASTLE_LADDER_UP,
    wp(2994, 3341, 0)
  ):addCoords({ wp(2994, 3341, 0) })
  self.climbCastleStairs = LocStep:new(
    self,
    "Climb up the staircase to the throne room.",
    id.Loc.FAI_FALADOR_CASTLE_STAIRS,
    wp(2984, 3337, 1)
  ):addCoords({ wp(2984, 3337, 1) })
  self.goToAdrasteia = ConditionalStep:new(self, self.climbCastleLadder)
    :addStep(self.inCastleSecond, self.talkToAdrasteia)
    :addStep(self.inCastleFirst, self.climbCastleStairs)

  self.talkToAnne = NpcStep:new(
    self,
    "Talk to Anne Dimitri in the Wilderness, just north of the Grand Exchange underwall tunnel.",
    id.NPC.QUEST_DAUGHTER_TRINDINE_DISGUISE_WILDERNESS_MULTI,
    ANNE
  )

  self.killDemons = DetailedStep:new(
    self,
    formatStr("Kill {} demons anywhere in the Wilderness for the Gross Misconduct achievement.", DEMONS_NEEDED),
    nil,
    self.demonsSlain
  )
  self.returnToAnne = NpcStep:new(
    self,
    "Return to Anne Dimitri for the recording device.",
    id.NPC.QUEST_DAUGHTER_TRINDINE_DISGUISE_WILDERNESS_MULTI,
    ANNE,
    self.freeSlot
  )
  self.cullDemons = ConditionalStep:new(self, self.killDemons):addStep(self.demonsSlain, self.returnToAnne)

  self.watchRecording = Step:new(self, "Watch the recording.")

  self.finishWithAnne = NpcStep:new(
    self,
    "Talk to Anne Dimitri to finish the miniquest.",
    id.NPC.QUEST_DAUGHTER_TRINDINE_DISGUISE_WILDERNESS_MULTI,
    ANNE
  )
end

---@return table<integer, Step>
function CivilWarI:loadSteps()
  local steps = {}
  for i = 0, MAX_PROGRESS do
    if i <= ACCEPTED then
      steps[i] = self.goToAdrasteia
    elseif i < CULLING_DEMONS then
      steps[i] = self.talkToAnne
    elseif i < WATCHING_RECORDING then
      steps[i] = self.cullDemons
    elseif i == WATCHING_RECORDING then
      steps[i] = self.watchRecording
    else
      steps[i] = self.finishWithAnne
    end
  end
  return steps
end

---@return Requirement[]
function CivilWarI:getGeneralRequirements() return self.generalReqs end

---@return Requirement[]
function CivilWarI:getRequiredItems() return self.itemReqs end

---@return Section[]
function CivilWarI:getSections()
  return {
    Section:new(
      "Anne's letter",
      { self.climbCastleLadder, self.climbCastleStairs, self.talkToAdrasteia, self.talkToAnne },
      {},
      {}
    ),
    Section:new("Gross Misconduct", { self.killDemons, self.returnToAnne }, { self.freeSlot }, {}),
    Section:new("The recording", { self.watchRecording, self.finishWithAnne }, {}, {}),
  }
end

---@return Reward[]
function CivilWarI:getRewards()
  return { Reward:item("Small XP lamp", 1), Reward:new("Infernal Puzzle Box tier 3 upgrade") }
end

return CivilWarI
