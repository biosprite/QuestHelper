--[[To reset:
!setvar MINIQUEST_OUT3_PERM1 0
!setvar MINIQUEST_OUT3_PERM2 0
!setvar MINIQUEST_OUT3_RELOMIA_KNOCKBACK_COOLDOWN 0
!setvar MINIQUEST_OUT3_RELOMIA_KNOCKBACK_COUNTER 0
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Coords = require("src/coords")
local FollowerRequirement = require("src/requirements/follower")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class Fortunes: QuestHelper
local Fortunes = QuestHelper:new("Once Upon a Time in Gielinor: Fortunes", "OUT3")

local closure = id.NPC.MINIQUEST_OUT1_CLOSURE_MULTI
local closureLoc = wp(482, 675, 0)
local ariane = id.NPC.MINIQUEST_OUT3_ARIANE_MULTI
local arianeLoc = wp(476, 658, 0)
local tiffy = id.NPC.MINIQUEST_OUT3_TIFFY_MULTI
local tiffyLoc = wp(476, 661, 0)
local zanik = id.NPC.MINIQUEST_OUT3_ZANIK_MULTI
local zanikLoc = wp(483, 660, 0)
local studyDeath = id.NPC.MINIQUEST_OUT3_DEATH_MULTI
local studyDeathLoc = wp(480, 674, 0)
local relomia = id.NPC.MINIQUEST_OUT3_RELOMIA_MULTI
local relomiaInstance = id.NPC.MINIQUEST_OUT3_RELOMIA_INSTANCE_MULTI
local relomiaInnLoc = wp(3266, 3388, 0)
local relomiaCombat = id.NPC.MINIQUEST_OUT3_RELOMIA_COMBAT
local relomiaCombatLoc = wp(3078, 3313, 0)
local escortDeath = id.NPC.MINIQUEST_OUT3_DEATH_INSTANCE

local hourglass = id.Loc.BSLAY_2014_PORTAL_TIMER_OP
local hourglassLoc = wp(3101, 3311, 0)
local studyDoor = id.Loc.MINIQUEST_OUT1_DOOR_CLICKZONE
local studyDoorLoc = wp(422, 677, 0)
local fieldScarecrow = id.Loc.MINIQUEST_OUT3_FIELD_SCARECROW
local fieldScarecrowLoc = wp(3121, 3273, 0)
local marker = id.Loc.MINIQUEST_OUT3_WOODS_MARKER_MARKED
local markerLoc = wp(3088, 3313, 0)
local swordSpot = id.Loc.MINIQUEST_OUT3_SWORD_HIDING_SPOT_MARKED
local swordSpotLoc = wp(3077, 3311, 0)
local bankChest = id.Loc.CASTLEWARS_IMP_BANKCHEST
local bankChestLoc = wp(415, 677, 0)
local studyExit = id.Loc.MINIQUEST_OUT1_CLOSURES_OFFICE_EXIT
local studyExitLoc = wp(480, 650, 0)
local hourglassExit = id.Loc.BSLAY_2014_PORTAL_TIMER_OP_EXIT
local hourglassExitLoc = wp(414, 651, 0)
local choice = { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }

function Fortunes:setupZones()
  self.deathsOffice = Zone:new(wp(397, 648, 0), wp(435, 689, 0))
  self.study = Zone:new(wp(474, 650, 0), wp(488, 688, 0))
end

function Fortunes:setupRequirements()
  self.scarecrow = ItemRequirement:new("Spooky scarecrow", id.Obj.MINIQUEST_OUT3_SCARECROW)
  self.sword = ItemRequirement:new("Confiscated sword", id.Obj.MINIQUEST_OUT3_SWORD)

  self.inDeathsOffice = ZoneRequirement:new(self.deathsOffice)
  self.inStudy = ZoneRequirement:new(self.study)

  self.emptyBackpack = FreeInventorySlotRequirement:new(28)
  self.emptyBackpack.text = "Empty backpack"
  self.nothingEquipped = WornRequirement:except("Nothing equipped")
  self.noFollower = FollowerRequirement:none()
  self.readyForStory = Logic.AND(self.emptyBackpack, self.nothingEquipped, self.noFollower)

  self.visitorsHere = VarRequirement:new("MINIQUEST_OUT3_SETUP_BEGINNING_NPC_VISIBLE", 1)
  self.metAriane = VarRequirement:new("MINIQUEST_OUT3_SETUP_BEGINNING_NPC_ARIANE", 1)
  self.metTiffy = VarRequirement:new("MINIQUEST_OUT3_SETUP_BEGINNING_NPC_TIFFY", 1)
  self.metZanik = VarRequirement:new("MINIQUEST_OUT3_SETUP_BEGINNING_NPC_ZANIK", 1)
  self.scarecrowPhase = VarRequirement:new("MINIQUEST_OUT3_SETUP_MIDDLE", 2, ">=")
  self.allScarecrowsPicked = Logic.AND(
    VarRequirement:new("MINIQUEST_OUT3_SETUP_MIDDLE_PICKUP_SCARECROW1", 1),
    VarRequirement:new("MINIQUEST_OUT3_SETUP_MIDDLE_PICKUP_SCARECROW2", 1),
    VarRequirement:new("MINIQUEST_OUT3_SETUP_MIDDLE_PICKUP_SCARECROW3", 1)
  )
  self.allScarecrowsPlaced = VarRequirement:new("MINIQUEST_OUT3_SETUP_MIDDLE", 5)
  self.swordPhase = VarRequirement:new("MINIQUEST_OUT3_SETUP_MIDDLE", 6)
  self.swordHidden = VarRequirement:new("MINIQUEST_OUT3_SETUP_SWORD_HIDDEN", 2)
  self.swordNotGiven = VarRequirement:new("MINIQUEST_OUT3_SETUP_SWORD_HIDDEN", 0)

  self.relomiaWalking = Logic.OR(
    VarRequirement:new("MINIQUEST_OUT3_SUBQUEST_PROGRESSION", 3),
    VarRequirement:new("MINIQUEST_OUT3_SUBQUEST_PROGRESSION", 5),
    VarRequirement:new("MINIQUEST_OUT3_SUBQUEST_PROGRESSION", 7),
    VarRequirement:new("MINIQUEST_OUT3_SUBQUEST_PROGRESSION", 9)
  )
  self.relomiaStopped = Logic.AND(
    VarRequirement:new("MINIQUEST_OUT3_SUBQUEST_PROGRESSION", 1, ">="),
    VarRequirement:new("MINIQUEST_OUT3_SUBQUEST_PROGRESSION", 12, "<=")
  )
  self.relomiaFighting = VarRequirement:new("MINIQUEST_OUT3_SUBQUEST_PROGRESSION", 13)
  self.firstQuestion = WidgetTextRequirement:new("interface", choice, { "save death" }, true, false)
  self.lastQuestion = WidgetTextRequirement:new("interface", choice, { "who did you save" }, true, false)
end

function Fortunes:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Closure.", closure, closureLoc):addDialogStep("Accept quest")
  self.talkToAriane = NpcStep:new(self, "Talk to Ariane.", ariane, arianeLoc)
  self.talkToTiffy = NpcStep:new(self, "Talk to Sir Tiffy.", tiffy, tiffyLoc)
  self.talkToZanik = NpcStep:new(self, "Talk to Zanik.", zanik, zanikLoc)
  self.answerClosure = NpcStep:new(self, "Talk to Closure.", closure, closureLoc)
    :addDialogStep("Sliske")
    :addDialogStepWithExclusion("Icthlarin", self.lastQuestion)
    :addDialogStepWithExclusion("Death", self.firstQuestion)
  self.getScarecrowsBack = NpcStep:new(self, "Talk to Closure to get the missing scarecrows back.", closure, closureLoc)
  self.getSword = NpcStep:new(self, "Talk to Closure.", closure, closureLoc)
  self.getSwordBack = NpcStep:new(self, "Talk to Death to get the sword back.", studyDeath, studyDeathLoc)
  self.reportToClosure = NpcStep:new(self, "Talk to Closure.", closure, closureLoc)
  self.findRelomia = NpcStep:new(self, "Talk to Relomia in the Dancing Donkey Inn, in south-east Varrock.", relomia, relomiaInnLoc)
  self.convinceRelomia = NpcStep
    :new(self, "Talk to Relomia again.", relomia, relomiaInnLoc) --the character stays in an infinite 'dizzy' animation if you don't click again
    :addDialogStep("Untold riches!", "A thrilling adventure!", "Forbidden knowledge!", "A quest point!")
  self.startStory = NpcStep:new(self, "Talk to Closure.", closure, closureLoc, self.emptyBackpack, self.nothingEquipped, self.noFollower)
    :addDialogStep("Yes!")
  self.followRelomia = NpcStep:new(self, "Talk to Relomia, then follow her.", relomiaInstance)
  self.talkToRelomia = NpcStep:new(self, "Talk to Relomia.", relomiaInstance)
  self.loseToRelomia = NpcStep:new(self, "Let Relomia defeat you.", relomiaCombat, relomiaCombatLoc)
  self.talkToDeath = NpcStep:new(self, "Talk to Death.", escortDeath)
  self.finishQuest = NpcStep:new(self, "Talk to Closure.", closure, closureLoc)
  self.emptyEverything = DetailedStep:new(
    self,
    "Bank everything you're carrying and wearing, and dismiss any follower.",
    nil,
    self.emptyBackpack,
    self.nothingEquipped,
    self.noFollower
  )

  self.enterDeathsOffice = LocStep:new(self, "Enter Death's Hourglass, north of the Draynor lodestone.", hourglass, hourglassLoc)
  self.enterStudy = LocStep:new(self, "Enter Closure's Study, east of Death.", studyDoor, studyDoorLoc)
  self.leaveStudy = LocStep:new(self, "Leave the study through the doorway.", studyExit, studyExitLoc)
  self.leaveDeathsOffice = LocStep:new(self, "Leave through Death's Hourglass.", hourglassExit, hourglassExitLoc)
  self.pickUpScarecrows = LocStep:new(
    self,
    "Pick up the three spooky scarecrows in the wheat field south-east of the Draynor lodestone.",
    fieldScarecrow,
    fieldScarecrowLoc
  )
  self.placeScarecrows =
    LocStep
      :new(self, "Place a scarecrow on each marker by the trees north-west of the Draynor lodestone.", marker, markerLoc, self.scarecrow)
      :allowMultipleHighlights(true)
  self.hideSword = LocStep:new(self, "Hide the sword at the marker just west of the scarecrows.", swordSpot, swordSpotLoc, self.sword)
  self.bankAtChest = LocStep:new(
    self,
    "Bank everything you're carrying and wearing at the bank chest, and dismiss any follower.",
    bankChest,
    bankChestLoc,
    self.emptyBackpack,
    self.nothingEquipped,
    self.noFollower
  )

  local function toStudy(step)
    return ConditionalStep:new(self, self.enterDeathsOffice):addStep(self.inStudy, step):addStep(self.inDeathsOffice, self.enterStudy)
  end
  local function fromStudy(step)
    return ConditionalStep:new(self, step):addStep(self.inStudy, self.leaveStudy):addStep(self.inDeathsOffice, self.leaveDeathsOffice)
  end

  self.toStartQuest = ConditionalStep:new(self, toStudy(self.startQuest), "Start the quest with Closure.")
  self.meetVisitors = ConditionalStep:new(self, toStudy(self.answerClosure), "Meet Closure's candidates.")
    :addStep(Logic.AND(self.inStudy, self.visitorsHere, Logic.NOT(self.metAriane)), self.talkToAriane)
    :addStep(Logic.AND(self.inStudy, self.visitorsHere, Logic.NOT(self.metTiffy)), self.talkToTiffy)
    :addStep(Logic.AND(self.inStudy, self.visitorsHere, Logic.NOT(self.metZanik)), self.talkToZanik)
  self.toPickUpScarecrows = ConditionalStep:new(
    self,
    fromStudy(self.pickUpScarecrows),
    "Pick up three spooky scarecrows in the wheat field south-east of the Draynor lodestone."
  )
  self.toPlaceScarecrows =
    ConditionalStep:new(self, fromStudy(self.placeScarecrows), "Place the scarecrows on the markers north-west of the Draynor lodestone.")
      :addStep(Logic.NOT(self.scarecrow), toStudy(self.getScarecrowsBack))
  self.toGetSword = ConditionalStep:new(self, toStudy(self.getSword), "Get a sword from Closure.")
  self.toHideSword = ConditionalStep:new(self, fromStudy(self.hideSword), "Hide the sword just west of the scarecrows.")
    :addStep(Logic.NOT(self.sword), toStudy(self.getSwordBack))
  self.toReportReady = ConditionalStep:new(self, toStudy(self.reportToClosure), "Tell Closure the story is ready.")
  self.setUpScarecrows = ConditionalStep:new(self, self.toPickUpScarecrows)
    :addStep(self.allScarecrowsPlaced, self.toGetSword)
    :addStep(self.allScarecrowsPicked, self.toPlaceScarecrows)
  self.setUpSword =
    ConditionalStep:new(self, self.toHideSword):addStep(self.swordHidden, self.toReportReady):addStep(self.swordNotGiven, self.toGetSword)
  self.setUpStory = ConditionalStep:new(self, self.meetVisitors)
    :addStep(self.swordPhase, self.setUpSword)
    :addStep(self.scarecrowPhase, self.setUpScarecrows)
  self.bankEverything =
    ConditionalStep:new(self, self.emptyEverything):addStep(self.inDeathsOffice, self.bankAtChest):addStep(self.inStudy, self.leaveStudy)
  self.playRelomiasStory = ConditionalStep
    :new(self, toStudy(self.startStory), "Play along with Relomia's story.")
    :addStep(Logic.AND(self.inStudy, Logic.NOT(self.readyForStory)), self.bankEverything)
    :addStep(self.inStudy, self.startStory) --relog takes you into study
    :addStep(self.relomiaFighting, self.loseToRelomia)
    :addStep(self.relomiaWalking, self.followRelomia)
    :addStep(self.relomiaStopped, self.talkToRelomia)
    :addStep(Logic.NOT(self.readyForStory), self.bankEverything)
  self.reportToDeath = ConditionalStep
    :new(self, self.talkToDeath, "Report to Death.")
    :addStep(self.inStudy, self.startStory) --relog takes you into study
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.toFinish = ConditionalStep:new(self, toStudy(self.finishQuest), "Report back to Closure.")
end

function Fortunes:loadSteps()
  local steps = {}
  steps[0] = self.toStartQuest
  steps[1] = self.toStartQuest
  steps[5] = self.setUpStory
  steps[10] = self.setUpSword
  steps[15] = self.findRelomia
  steps[20] = self.convinceRelomia
  steps[25] = self.playRelomiasStory
  steps[30] = self.reportToDeath
  steps[35] = self.reportToDeath
  steps[40] = self.toFinish
  return steps
end

function Fortunes:getSections()
  return {
    Section:new("Getting started", { self.toStartQuest, self.meetVisitors }),
    Section:new(
      "Setting up the story",
      { self.toPickUpScarecrows, self.toPlaceScarecrows, self.toGetSword, self.toHideSword, self.toReportReady }
    ),
    Section:new("Relomia's story", { self.findRelomia, self.convinceRelomia, self.playRelomiasStory, self.reportToDeath }),
    Section:new("Closure", { self.toFinish }),
  }
end

function Fortunes:getRewards()
  return {
    Reward:item("Medium XP lamp"),
    Reward:new("Relomia's wand cosmetic override"),
  }
end

function Fortunes:getReplayAction() return "Next subquest: Finale" end

function Fortunes:startReplay() UI.onSelectHelper("quest", "Once Upon a Time in Gielinor: Finale") end

return Fortunes
