--[[To reset:
!setvar MINIQUEST_OUT4_PERM1 0
!setvar MINIQUEST_OUT4_TEMP1 0
!setvar QUEST_OUT0_MAIN 1
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Coords = require("src/coords")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class Finale: QuestHelper
local Finale = QuestHelper:new("Once Upon a Time in Gielinor: Finale", "OUT4")

local closure = id.NPC.MINIQUEST_OUT1_CLOSURE_MULTI
local closureLoc = wp(482, 675, 0)
local kami = id.NPC.MINIQUEST_OUT4_KAMI_MULTI
local kamiLoc = wp(476, 664, 0)
local meg = id.NPC.MINIQUEST_OUT4_MEG_MULTI
local megLoc = wp(483, 658, 0)
local philipe = id.NPC.MINIQUEST_OUT4_PHILIPE_MULTI
local philipeLoc = wp(485, 665, 0)
local relomia = id.NPC.MINIQUEST_OUT4_RELOMIA_MEMORY
local relomiaKamiLoc = wp(1433, 11555, 0)
local relomiaMegLoc = wp(3024, 3531, 0)
local relomiaPhilipeLoc = wp(2366, 3365, 0)
local patrol = id.NPC.MINIQUEST_OUT4_BKF_CAPTURED
local patrolLoc = wp(3015, 3523, 0)
local inquisitor = id.NPC.MINIQUEST_OUT4_BRIGHT_INQUISITOR
local inquisitorLoc = wp(2367, 3354, 0)

local hourglass = id.Loc.BSLAY_2014_PORTAL_TIMER_OP
local hourglassLoc = wp(3101, 3311, 0)
local studyDoor = id.Loc.MINIQUEST_OUT1_DOOR_CLICKZONE
local studyDoorLoc = wp(422, 677, 0)
local bigDoor = id.Loc.MINIQUEST_OUT4_KAMI_SHIMA_DOOR
local bigDoorLoc = wp(1438, 11565, 0)
local intricateLock = {
  id.Loc.MINIQUEST_OUT4_KAMI_SHIMA_PUZZLE_INITIAL,
  id.Loc.MINIQUEST_OUT4_KAMI_SHIMA_PUZZLE_MOVED,
  id.Loc.MINIQUEST_OUT4_KAMI_SHIMA_PUZZLE_STACKED,
}
local intricateLockLoc = wp(1437, 11547, 0)
local symbols = id.Loc.MINIQUEST_OUT4_KAMI_SHIMA_SYMBOLS
local symbolsLoc = wp(1451, 11550, 0)
local frontDoor = id.Loc.MINIQUEST_OUT4_BKF_FRONT_DOOR
local frontDoorLoc = wp(3022, 3538, 0)
local roofAccess = id.Loc.MINIQUEST_OUT4_BKF_ROOF_ROPE
local roofAccessLoc = wp(3030, 3520, 0)
local gateControls = { id.Loc.MINIQUEST_OUT4_WORLD_GATE_GATE_RIGHT, id.Loc.MINIQUEST_OUT4_WORLD_GATE_GATE_LEFT }
local gateControlsLoc = wp(2367, 3357, 0)
local defenderPosition = id.Loc.MINIQUEST_OUT4_WORLD_GATE_DEFENCE
local defenderPositionLoc = wp(2365, 3358, 0)

function Finale:setupZones()
  self.deathsOffice = Zone:new(wp(397, 648, 0), wp(435, 689, 0))
  self.study = Zone:new(wp(474, 650, 0), wp(488, 688, 0))
  self.kamiMemory = Zone:new(wp(1418, 11536, 0), wp(1462, 11571, 0))
  self.megMemory = Zone:new(wp(3008, 3520, 0), wp(3035, 3538, 0))
  self.philipeMemory = Zone:new(wp(2304, 3328, 0), wp(2431, 3391, 0))
end

function Finale:setupRequirements()
  self.inDeathsOffice = ZoneRequirement:new(self.deathsOffice)
  self.inStudy = ZoneRequirement:new(self.study)
  self.inKamiMemory = ZoneRequirement:new(self.kamiMemory)
  self.inMegMemory = ZoneRequirement:new(self.megMemory)
  self.inPhilipeMemory = ZoneRequirement:new(self.philipeMemory)

  self.kamiPlayedBack = VarRequirement:new("MINIQUEST_OUT4_SUBQUEST_PROGRESS_KAMI", 2)
  self.kamiDone = VarRequirement:new("MINIQUEST_OUT4_SUBQUEST_PROGRESS_KAMI", 3)
  self.megPlayedBack = VarRequirement:new("MINIQUEST_OUT4_SUBQUEST_PROGRESS_MEG", 2)
  self.megDone = VarRequirement:new("MINIQUEST_OUT4_SUBQUEST_PROGRESS_MEG", 3)
  self.philipePlayedBack = VarRequirement:new("MINIQUEST_OUT4_SUBQUEST_PROGRESS_PHILIPE", 2)

  self.freeAgentAssigned = VarRequirement:new("MINIQUEST_OUT4_FREE_AGENT_ASSIGNMENT", 4) --free agent is always 4
  self.sojoboOnSymbols = VarRequirement:new("MINIQUEST_OUT4_TASK1_ASSIGNEE", 3)
  self.kamiOnDoor = VarRequirement:new("MINIQUEST_OUT4_TASK2_ASSIGNEE", 1)
  self.honoviOnLock = VarRequirement:new("MINIQUEST_OUT4_TASK3_ASSIGNEE", 2)
  self.megOnDoor = VarRequirement:new("MINIQUEST_OUT4_TASK1_ASSIGNEE", 1)
  self.higgsOnRoof = VarRequirement:new("MINIQUEST_OUT4_TASK2_ASSIGNEE", 3)
  self.evaOnPatrol = VarRequirement:new("MINIQUEST_OUT4_TASK3_ASSIGNEE", 2)
  self.philipeOnControls = VarRequirement:new("MINIQUEST_OUT4_TASK1_ASSIGNEE", 1)
  self.zilyanaOnDefence = VarRequirement:new("MINIQUEST_OUT4_TASK2_ASSIGNEE", 2)
  self.nymoraOnInquisitor = VarRequirement:new("MINIQUEST_OUT4_TASK3_ASSIGNEE", 3)
  self.storyFinished = VarRequirement:new("QUEST_OUT0_MAIN", 2, ">=")
end

function Finale:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Closure.", closure, closureLoc):addDialogStep("Accept quest")
  self.talkToKami = NpcStep:new(self, "Talk to Kami in the waiting area.", kami, kamiLoc):addDialogStep("Yes.")
  self.talkToMeg = NpcStep:new(self, "Talk to Meg.", meg, megLoc):addDialogStep("Yes.")
  self.talkToPhilipe = NpcStep:new(self, "Talk to Philipe Carnillean.", philipe, philipeLoc):addDialogStep("Yes.")
  self.kamiFreeAgent = NpcStep:new(self, "Talk to Relomia and send Fraji to fend off the Tiger's Claw.", relomia, relomiaKamiLoc)
    :addDialogStep("Assign a task to Fraji.", "Fend off the Tiger's Claw!")
  self.megFreeAgent = NpcStep:new(self, "Talk to Relomia and send the Raptor to delay Sutcliffe's return.", relomia, relomiaMegLoc)
    :addDialogStep("Assign a task to the Raptor.", "Delay Sutcliffe's return!")
  self.philipeFreeAgent = NpcStep:new(self, "Talk to Relomia and send Oreb to taunt the Bright Inquisitor.", relomia, relomiaPhilipeLoc)
    :addDialogStep("Assign a task to Oreb.", "Taunt the Bright Inquisitor!")
  self.assignEva = NpcStep:new(self, "Assign Eva Cashien to the Black Knight patrol west of the bridge.", patrol, patrolLoc)
    :addDialogStep("Eva Cashien.")
  self.assignNymora = NpcStep:new(self, "Assign Nymora to the Bright Inquisitor up the stairs.", inquisitor, inquisitorLoc)
    :addDialogStep("Nymora.")
  self.playBackKami = NpcStep:new(self, "Talk to Relomia and play back the memory.", relomia, relomiaKamiLoc)
    :addDialogStep("Play back memory.")
  self.playBackMeg = NpcStep:new(self, "Talk to Relomia and play back the memory.", relomia, relomiaMegLoc)
    :addDialogStep("Play back memory.")
  self.playBackPhilipe = NpcStep:new(self, "Talk to Relomia and play back the memory.", relomia, relomiaPhilipeLoc)
    :addDialogStep("Play back memory.")
  self.sendKamiOff = NpcStep:new(self, "Talk to Kami again.", kami, kamiLoc)
  self.sendMegOff = NpcStep:new(self, "Talk to Meg again.", meg, megLoc)
  self.sendPhilipeOff = NpcStep:new(self, "Talk to Philipe Carnillean again.", philipe, philipeLoc)
  self.finishQuest = NpcStep:new(self, "Talk to Closure.", closure, closureLoc)
  self.finishConversation = NpcStep:new(self, "Finish the conversation with Closure.", closure, closureLoc)

  self.assignHint = DetailedStep:new(
    self,
    "Assign each ally to a task. Then talk to Relomia to play back the memory; if it goes wrong, reassign and play it again."
  ):addDialogStep("Play back memory.")

  self.enterDeathsOffice = LocStep:new(self, "Enter Death's Hourglass, north of the Draynor lodestone.", hourglass, hourglassLoc)
  self.enterStudy = LocStep:new(self, "Enter Closure's Study, east of Death.", studyDoor, studyDoorLoc)
  self.assignKami = LocStep:new(self, "Assign Kami to the Big door to the north-east.", bigDoor, bigDoorLoc):addDialogStep("Kami.")
  self.assignHonovi = LocStep:new(self, "Assign Honovi to the Intricate lock in the centre.", intricateLock, intricateLockLoc)
    :addDialogStep("Honovi.")
  self.assignSojobo = LocStep:new(self, "Assign Sojobo to the Strange symbols to the east.", symbols, symbolsLoc):addDialogStep("Sojobo.")
  self.assignMeg = LocStep:new(self, "Assign Meg to the Front door of the fortress.", frontDoor, frontDoorLoc):addDialogStep("Meg.")
  self.assignHiggs = LocStep:new(self, "Assign Captain Higgs to the Roof access east of the bridge.", roofAccess, roofAccessLoc)
    :addDialogStep("Captain Higgs.")
  self.assignPhilipe = LocStep:new(self, "Assign Philipe to the World Gate controls.", gateControls, gateControlsLoc)
    :addDialogStep("Philipe.")
  self.assignZilyana = LocStep:new(self, "Assign Commander Zilyana to the Defender position.", defenderPosition, defenderPositionLoc)
    :addDialogStep("Commander Zilyana.")

  local function toStudy(step)
    return ConditionalStep:new(self, self.enterDeathsOffice):addStep(self.inStudy, step):addStep(self.inDeathsOffice, self.enterStudy)
  end

  self.toStartQuest = ConditionalStep:new(self, toStudy(self.startQuest), "Start the quest with Closure.")

  self.solveKami = ConditionalStep:new(self, self.playBackKami)
    :addStep(Logic.NOT(self.freeAgentAssigned), self.kamiFreeAgent)
    :addStep(Logic.NOT(self.kamiOnDoor), self.assignKami)
    :addStep(Logic.NOT(self.honoviOnLock), self.assignHonovi)
    :addStep(Logic.NOT(self.sojoboOnSymbols), self.assignSojobo)
  self.solveMeg = ConditionalStep:new(self, self.playBackMeg)
    :addStep(Logic.NOT(self.freeAgentAssigned), self.megFreeAgent)
    :addStep(Logic.NOT(self.megOnDoor), self.assignMeg)
    :addStep(Logic.NOT(self.higgsOnRoof), self.assignHiggs)
    :addStep(Logic.NOT(self.evaOnPatrol), self.assignEva)
  self.solvePhilipe = ConditionalStep:new(self, self.playBackPhilipe)
    :addStep(Logic.NOT(self.freeAgentAssigned), self.philipeFreeAgent)
    :addStep(Logic.NOT(self.philipeOnControls), self.assignPhilipe)
    :addStep(Logic.NOT(self.zilyanaOnDefence), self.assignZilyana)
    :addStep(Logic.NOT(self.nymoraOnInquisitor), self.assignNymora)

  self.reliveKami = ConditionalStep:new(self, toStudy(self.talkToKami), "Relive Kami's memory.")
    :addStep(self.inKamiMemory, PuzzleWrapperStep:new(self, self.solveKami, self.assignHint))
    :addStep(self.kamiPlayedBack, toStudy(self.sendKamiOff))
  self.reliveMeg = ConditionalStep:new(self, toStudy(self.talkToMeg), "Relive Meg's memory.")
    :addStep(self.inMegMemory, PuzzleWrapperStep:new(self, self.solveMeg, self.assignHint))
    :addStep(self.megPlayedBack, toStudy(self.sendMegOff))
  self.relivePhilipe = ConditionalStep:new(self, toStudy(self.talkToPhilipe), "Relive Philipe's memory.")
    :addStep(self.inPhilipeMemory, PuzzleWrapperStep:new(self, self.solvePhilipe, self.assignHint))
    :addStep(self.philipePlayedBack, toStudy(self.sendPhilipeOff))
  self.reliveMemories = ConditionalStep:new(self, self.relivePhilipe, "Help Relomia's allies relive their memories.")
    :addStep(self.inKamiMemory, self.reliveKami)
    :addStep(self.inMegMemory, self.reliveMeg)
    :addStep(self.inPhilipeMemory, self.relivePhilipe)
    :addStep(Logic.NOT(self.kamiDone), self.reliveKami)
    :addStep(Logic.NOT(self.megDone), self.reliveMeg)

  self.toFinish = ConditionalStep:new(self, toStudy(self.finishQuest), "Report back to Closure.")
  self.finishStory = ConditionalStep:new(self, toStudy(self.finishConversation), "Close the book on Once Upon a Time in Gielinor.")
end

function Finale:loadSteps()
  local steps = {}
  steps[0] = self.toStartQuest
  steps[5] = self.toStartQuest
  steps[10] = self.toStartQuest
  steps[15] = self.toStartQuest
  steps[20] = self.toStartQuest
  steps[25] = self.reliveMemories
  steps[30] = self.toFinish
  steps[35] = self.toFinish
  return steps
end

--override the 'Quest Complete' to add an extra step to finish off the entire questline
function Finale:isComplete()
  if self._currentVarValue == 40 and not self.storyFinished:check() then return false end
  return QuestHelper.isComplete(self)
end

function Finale:resolveTopStep()
  if self._currentVarValue == 40 and not self.storyFinished:check() then return self.finishStory end
  return QuestHelper.resolveTopStep(self)
end

function Finale:tick()
  if self._currentVarValue == 40 and self:resolveTopStep() ~= self.topStep then self:activateTopStep() end
  QuestHelper.tick(self)
end

function Finale:getWatchedRequirements() return { self.storyFinished } end

function Finale:getSections()
  return {
    Section:new("Getting started", { self.toStartQuest }),
    Section:new("Memories", { self.reliveKami, self.reliveMeg, self.relivePhilipe, self.reliveMemories }),
    Section:new("Closure", { self.toFinish, self.finishStory }),
  }
end

function Finale:getRewards()
  return {
    Reward:item("Medium XP lamp"),
    Reward:new("Shadow Rip Teleport cosmetic override"),
    Reward:questPoints(4), --adding the rewards from the metaquest here too, since this quest finishes it.
    Reward:new("Access to the Once Upon a Time in Gielinor epilogue clue (Closure's robes cosmetic override)"),
  }
end

return Finale
