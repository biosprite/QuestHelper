--[[To reset:
!setvar MINIQUEST_OUT1_MAIN 0
!setvar MINIQUEST_OUT1_DRINK_TAKEN 0
!setvar MINIQUEST_OUT1_HAT_TAKEN 0
!setvar MINIQUEST_OUT1_DRINK_DRANK 0
!setvar MINIQUEST_OUT1_RELOMIA_GONE 0
!setvar MINIQUEST_OUT1_PARTYGOERS_GONE 0
!setvar MINIQUEST_OUT1_MORGAN_CONVINCED 0
!setvar MINIQUEST_OUT1_GIDEON_CONVINCED 0
!setvar MINIQUEST_OUT1_GUILDMASTER_CONVINCED 0
!setvar MINIQUEST_OUT1_COUNT_DRAYNOR_GONE 0
!setvar MINIQUEST_OUT1_DELRITH_GONE 0
!setvar MINIQUEST_OUT1_ELVARG_GONE 0
!setvar MINIQUEST_OUT1_CLOSURE_GONE 0
!setvar MINIQUEST_OUT1_CLOSURE_HAT_DIALOGUE_SEEN 0
!setvar MINIQUEST_OUT1_COUNT_DRAYNOR_SUBQUEST 0
!setvar MINIQUEST_OUT1_DELRITH_SUBQUEST 0
!setvar MINIQUEST_OUT1_ELVARG_SUBQUEST 0
!setvar MINIQUEST_OUT1_ELVARG_TREASURE_PEEKED 0
!setvar MINIQUEST_OUT1_TEMP1 0
!setvar QUEST_OUT0_MAIN 0

MINIQUEST_OUT1_PERM1 isn't reset as a whole, as it also holds the QUEST_SENNTISTEN_REMARK flags.

To reset the whole of Once Upon a Time in Gielinor instead:
!setvar MINIQUEST_OUT1_MAIN 0
!setvar MINIQUEST_OUT1_DRINK_TAKEN 0
!setvar MINIQUEST_OUT1_HAT_TAKEN 0
!setvar MINIQUEST_OUT1_DRINK_DRANK 0
!setvar MINIQUEST_OUT1_RELOMIA_GONE 0
!setvar MINIQUEST_OUT1_PARTYGOERS_GONE 0
!setvar MINIQUEST_OUT1_MORGAN_CONVINCED 0
!setvar MINIQUEST_OUT1_GIDEON_CONVINCED 0
!setvar MINIQUEST_OUT1_GUILDMASTER_CONVINCED 0
!setvar MINIQUEST_OUT1_COUNT_DRAYNOR_GONE 0
!setvar MINIQUEST_OUT1_DELRITH_GONE 0
!setvar MINIQUEST_OUT1_ELVARG_GONE 0
!setvar MINIQUEST_OUT1_CLOSURE_GONE 0
!setvar MINIQUEST_OUT1_CLOSURE_HAT_DIALOGUE_SEEN 0
!setvar MINIQUEST_OUT1_COUNT_DRAYNOR_SUBQUEST 0
!setvar MINIQUEST_OUT1_DELRITH_SUBQUEST 0
!setvar MINIQUEST_OUT1_ELVARG_SUBQUEST 0
!setvar MINIQUEST_OUT1_ELVARG_TREASURE_PEEKED 0
!setvar MINIQUEST_OUT1_TEMP1 0
!setvar QUEST_OUT0_MAIN 0
!setvar MINIQUEST_OUT2_PERM_VAR1 0
!setvar MINIQUEST_OUT2_TEMP_VAR1 0
!setvar MINIQUEST_OUT3_PERM1 0
!setvar MINIQUEST_OUT3_PERM2 0
!setvar MINIQUEST_OUT3_RELOMIA_KNOCKBACK_COOLDOWN 0
!setvar MINIQUEST_OUT3_RELOMIA_KNOCKBACK_COUNTER 0
!setvar MINIQUEST_OUT4_PERM1 0
!setvar MINIQUEST_OUT4_TEMP1 0
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class Foreshadowing: QuestHelper
local Foreshadowing = QuestHelper:new("Once Upon a Time in Gielinor: Foreshadowing", "OUT1")

local relomia = id.NPC.MINIQUEST_OUT1_RELOMIA_MULTI
local relomiaLoc = wp(3220, 3402, 0)
local death = id.NPC.DEATH_OFFICE_MULTI
local deathLoc = wp(413, 679, 0)
local delrith = id.NPC.MINIQUEST_OUT1_DELRITH_MULTI
local delrithLoc = wp(480, 660, 0)
local countDraynor = id.NPC.MINIQUEST_OUT1_COUNT_DRAYNOR_MULTI
local countDraynorLoc = wp(487, 661, 0)
local elvarg = id.NPC.MINIQUEST_OUT1_ELVARG_MULTI
local elvargLoc = wp(476, 656, 0)
local closure = id.NPC.MINIQUEST_OUT1_CLOSURE_MULTI
local closureLoc = wp(482, 675, 0)
local bankers = {
  id.NPC.BUILD_IMP_DRAYNOR_BANKER_FEMALE_1,
  id.NPC.BUILD_IMP_DRAYNOR_BANKER_MALE_1,
  id.NPC.BUILD_IMP_DRAYNOR_BANKER_MALE_2,
  id.NPC.BUILD_IMP_DRAYNOR_BANKER_FEMALE_2,
}
local bankersLoc = wp(3090, 3243, 0)

local partyTable = { id.Loc.MINIQUEST_OUT1_PARTY_TABLE_FULL, id.Loc.MINIQUEST_OUT1_PARTY_TABLE_EMPTY }
local partyTableLoc = wp(3218, 3400, 0)
local studyDoor = id.Loc.MINIQUEST_OUT1_DOOR_CLICKZONE
local studyDoorLoc = wp(422, 677, 0)
local studyExit = id.Loc.MINIQUEST_OUT1_CLOSURES_OFFICE_EXIT
local studyExitLoc = wp(480, 650, 0)
local hourglass = id.Loc.BSLAY_2014_PORTAL_TIMER_OP
local hourglassLoc = wp(3101, 3311, 0)
local hourglassExit = id.Loc.BSLAY_2014_PORTAL_TIMER_OP_EXIT
local hourglassExitLoc = wp(414, 651, 0)
local range = id.Loc.MINIQUEST_OUT1_COUNT_DRAYNOR_STOVE_OP
local rangeLoc = wp(3097, 3367, 0)

local choice = { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }
local incantation = { "Carlem.", "Aber.", "Camerinthum.", "Purchai.", "Gabindo." }
local ordinals = { "first", "second", "third", "fourth", "fifth" }

function Foreshadowing:setupZones()
  self.deathsOffice = Zone:new(wp(397, 648, 0), wp(435, 689, 0))
  self.study = Zone:new(wp(474, 650, 0), wp(488, 688, 0))
end

function Foreshadowing:setupRequirements()
  self.punch = ItemRequirement:new("Punch", { id.Obj.MINIQUEST_OUT1_PUNCH_ALCOHOLIC, id.Obj.MINIQUEST_OUT1_PUNCH_VIRGIN })
  self.hat = ItemRequirement:new("Party hat", id.Obj.MINIQUEST_OUT1_PARTY_HAT)
  self.hatEquipped = self.hat:copy():equipped()
  self.will = ItemRequirement:new("Last Will and Testament", id.Obj.MINIQUEST_OUT1_ELVARG_WILL)
  self.hoard = ItemRequirement:new("Elvarg's treasure hoard", id.Obj.MINIQUEST_OUT1_ELVARG_TREASURE)
  self.contract = ItemRequirement:new("Death contract", id.Obj.MINIQUEST_OUT1_CONTRACT)

  self.inDeathsOffice = ZoneRequirement:new(self.deathsOffice)
  self.inStudy = ZoneRequirement:new(self.study)

  self.drankPunch = VarRequirement:new("MINIQUEST_OUT1_DRINK_DRANK", 1)
  self.contractNeeded = VarRequirement:new("MINIQUEST_OUT1_MAIN", 50)
  self.delrithNotDone = VarRequirement:new("MINIQUEST_OUT1_DELRITH_SUBQUEST", 3, "<")
  self.countNotAsked = VarRequirement:new("MINIQUEST_OUT1_COUNT_DRAYNOR_SUBQUEST", 0)
  self.rangeOn = VarRequirement:new("MINIQUEST_OUT1_COUNT_DRAYNOR_SUBQUEST", 1)
  self.countWaiting = VarRequirement:new("MINIQUEST_OUT1_COUNT_DRAYNOR_SUBQUEST", 2)
  self.elvargNotDone = VarRequirement:new("MINIQUEST_OUT1_ELVARG_SUBQUEST", 3, "<")
  self.needWill = Logic.AND(self.elvargNotDone, Logic.NOT(self.will))
  self.needStudy = Logic.OR(self.delrithNotDone, self.countNotAsked, self.needWill, self.hoard, self.countWaiting)

  self.pickingWord = WidgetTextRequirement:new("interface", choice, { "word." }, false, false)
end

function Foreshadowing:setupSteps()
  self.talkToRelomia = NpcStep:new(self, "Talk to Relomia in the Blue Moon Inn in Varrock.", relomia, relomiaLoc)
    :addDialogStep("Accept quest")
  self.talkToRelomiaInHat = NpcStep:new(self, "Talk to Relomia.", relomia, relomiaLoc, self.hatEquipped)
  self.correctStories = NpcStep:new(self, "Talk to Relomia and correct her stories.", relomia, relomiaLoc)
    :addDialogStep("It was a wooden stake", "It wasn't called Blacklight!", "It had one head, not three!")
  self.talkToDeath = NpcStep:new(self, "Talk to Death.", death, deathLoc):addDialogStep("Talk about 'Foreshadowing'")
  self.talkToDelrith = NpcStep:new(self, "Talk to Delrith and recite the incantation.", delrith, delrithLoc)
  self.talkToCountDraynor = NpcStep:new(self, "Talk to Count Draynor.", countDraynor, countDraynorLoc)
  self.talkToElvarg = NpcStep:new(self, "Talk to Elvarg to get her will.", elvarg, elvargLoc)
  self.talkToBanker = NpcStep:new(
    self,
    "Right-click talk to a banker in Draynor to exchange the will for Elvarg's treasure hoard.",
    bankers,
    bankersLoc,
    self.will
  )
  self.giveElvargHoard = NpcStep:new(self, "Give Elvarg her treasure hoard.", elvarg, elvargLoc, self.hoard)
    :addDialogStep("Yes, I peeked.", "I didn't peek!")
  self.tellCountDraynor = NpcStep:new(self, "Tell Count Draynor his range is off.", countDraynor, countDraynorLoc)
  self.talkToClosure = NpcStep:new(self, "Talk to Closure.", closure, closureLoc)
  self.reclaimContract = NpcStep:new(self, "Talk to Closure to get a new death contract.", closure, closureLoc)
  self.trickRelomia =
    NpcStep:new(self, "Head back to Varrock and talk to Relomia in the Blue Moon Inn.", relomia, relomiaLoc, self.hatEquipped)
  self.giveContract = NpcStep:new(self, "Give Closure the signed contract.", closure, closureLoc)

  self.drinkPunch = DetailedStep:new(self, "Drink the punch.", nil, self.punch:copy():setHighlightInInventory(true))
  self.wearHat = DetailedStep:new(self, "Wear the party hat.", nil, self.hat:copy():setHighlightInInventory(true))
  self.removeHat = DetailedStep:new(self, "Take off the party hat to skip some dialogue.")

  self.takeFromTable = LocStep:new(self, "Take a drink and a party hat from the party table.", partyTable, partyTableLoc)
    :addDialogStep("Alcoholic.", "Non-alcoholic.")
  self.takeHatAgain = self.takeFromTable:copy():setText("Take a new party hat from the party table in the Blue Moon Inn.")
  self.enterStudy = LocStep:new(self, "Enter Closure's Study, east of Death.", studyDoor, studyDoorLoc)
  self.enterDeathsOffice = LocStep:new(self, "Enter Death's Hourglass, north of the Draynor lodestone.", hourglass, hourglassLoc)
  self.goToDeathsOffice = self.enterDeathsOffice:copy()
  self.leaveStudy = LocStep:new(self, "Leave the study through the doorway.", studyExit, studyExitLoc)
  self.leaveDeathsOffice = LocStep:new(self, "Leave through Death's Hourglass.", hourglassExit, hourglassExitLoc)
  self.turnOffRange = LocStep:new(self, "Turn off the range in the north-west corner of Draynor Manor.", range, rangeLoc)

  for i, word in ipairs(incantation) do
    local thisWord = WidgetTextRequirement:new("interface", choice, { "pick " .. ordinals[i] .. " word" }, false, false)
    self.talkToDelrith:addDialogStepWithExclusion(word, Logic.AND(self.pickingWord, Logic.NOT(thisWord)))
  end

  function self.trickRelomia:startUp()
    local name = Player.GetEntity().displayName
    self:setDialogSteps({ "Hello, " .. name .. ".", "I'm " .. name .. "'s biggest fan!", "Can I get your autograph?" })
    NpcStep.startUp(self)
  end
  self.talkToCountDraynor:addSubSteps(self.turnOffRange, self.tellCountDraynor)
  self.talkToElvarg:addSubSteps(self.talkToBanker, self.giveElvargHoard)

  self.getPartyGear = ConditionalStep
    :new(self, self.takeFromTable, "Take a drink and a party hat from the party table, drink the punch and wear the hat.")
    :addStep(Logic.AND(self.drankPunch, self.hat), self.wearHat)
    :addStep(self.punch, self.drinkPunch)
  self.joinParty = ConditionalStep:new(self, self.getPartyGear)
    :addStep(Logic.AND(self.drankPunch, self.hatEquipped), self.talkToRelomiaInHat)
  self.tellStories = ConditionalStep:new(self, self.takeHatAgain, "Talk to Relomia and correct her stories.")
    :addStep(self.hatEquipped, self.correctStories)
    :addStep(self.hat, self.wearHat)
  self.goToDeath = ConditionalStep:new(self, self.goToDeathsOffice):addStep(self.inDeathsOffice, self.talkToDeath)
  self.goToStudy = ConditionalStep:new(self, self.enterDeathsOffice, "Enter Closure's Study, east of Death.")
    :addStep(Logic.AND(self.inDeathsOffice, self.hatEquipped), self.removeHat)
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.helpTheQueue = ConditionalStep:new(self, self.enterDeathsOffice, "Help the queue move along a bit quicker.")
    :addStep(Logic.AND(self.inStudy, self.delrithNotDone), self.talkToDelrith)
    :addStep(Logic.AND(self.inStudy, self.countNotAsked), self.talkToCountDraynor)
    :addStep(Logic.AND(self.inStudy, self.hoard), self.giveElvargHoard)
    :addStep(Logic.AND(self.inStudy, self.needWill), self.talkToElvarg)
    :addStep(Logic.AND(self.inStudy, self.countWaiting), self.tellCountDraynor)
    :addStep(self.inStudy, self.leaveStudy)
    :addStep(Logic.AND(self.inDeathsOffice, self.needStudy), self.enterStudy)
    :addStep(self.inDeathsOffice, self.leaveDeathsOffice)
    :addStep(self.rangeOn, self.turnOffRange)
    :addStep(self.will, self.talkToBanker)
  self.toClosure = ConditionalStep:new(self, self.enterDeathsOffice, "Talk to Closure in his study, east of Death.")
    :addStep(self.inStudy, self.talkToClosure)
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.getNewContract = ConditionalStep:new(self, self.enterDeathsOffice, "Get a new death contract from Closure.")
    :addStep(self.inStudy, self.reclaimContract)
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.trickRelomiaWithHat = ConditionalStep:new(self, self.takeHatAgain, "Head back to Varrock and talk to Relomia in the Blue Moon Inn.")
    :addStep(Logic.AND(self.contractNeeded, Logic.NOT(self.contract)), self.getNewContract)
    :addStep(self.hatEquipped, self.trickRelomia)
    :addStep(self.hat, self.wearHat)
  self.toGiveContract = ConditionalStep:new(self, self.enterDeathsOffice, "Give Closure the signed contract.")
    :addStep(self.inStudy, self.giveContract)
    :addStep(self.inDeathsOffice, self.enterStudy)
end

function Foreshadowing:loadSteps()
  local steps = {}
  steps[0] = self.talkToRelomia
  steps[5] = self.joinParty
  steps[10] = self.tellStories
  steps[15] = self.tellStories
  steps[20] = self.tellStories
  steps[25] = self.goToDeath
  steps[30] = self.goToStudy
  steps[35] = self.helpTheQueue
  steps[40] = self.toClosure
  steps[45] = self.toClosure
  steps[50] = self.trickRelomiaWithHat
  steps[55] = self.trickRelomiaWithHat
  steps[60] = self.toGiveContract
  steps[65] = self.toGiveContract
  return steps
end

function Foreshadowing:getSections()
  return {
    Section:new("Getting started", { self.talkToRelomia, self.getPartyGear, self.talkToRelomiaInHat, self.tellStories }),
    Section:new("Death's office", { self.goToDeathsOffice, self.talkToDeath, self.goToStudy }),
    Section:new("The queue", { self.talkToDelrith, self.talkToCountDraynor, self.talkToElvarg, self.helpTheQueue }),
    Section:new("Closure", { self.toClosure, self.trickRelomiaWithHat, self.toGiveContract }),
  }
end

function Foreshadowing:getRewards()
  return {
    Reward:item("Medium XP lamp"),
    Reward:new("Relomia's party hat cosmetic override"),
  }
end

function Foreshadowing:getReplayAction() return "Next subquest: Flashback" end

function Foreshadowing:startReplay() UI.onSelectHelper("quest", "Once Upon a Time in Gielinor: Flashback") end

return Foreshadowing
