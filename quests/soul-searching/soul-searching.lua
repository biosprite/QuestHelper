--[[To reset:
!setvar QUEST_REBIRTH_SANCTUM_PERM 0
]]

local ConditionalStep = require("src/steps/conditional")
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
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class QuestRebirthSanctum: QuestHelper
local QuestRebirthSanctum = QuestHelper:new("Soul Searching", "QUEST_REBIRTH_SANCTUM")

local trista = id.NPC.REBIRTH_SANCTUM_VICTIM_NPC_MULTI
local stranger = id.NPC.REBIRTH_SANCTUM_FERRY_NPC_MULTI
local strangerLoc = wp(1080, 1817, 1)
local death = id.NPC.NECRO_HUB_DEATH
local deathLoc = wp(1102, 1775, 1)
local malignius = id.NPC.NECRO_HUB_MALIGNIUS
local maligniusLoc = wp(1035, 1763, 1)
local icthlarin = id.NPC.QUEST_REBIRTH_SANCTUM_ICTHLARIN
local icthlarinLoc = wp(1011, 9618, 0)

local gondola = id.Loc.REBIRTH_SANCTUM_GONDOLA
local gondolaLoc = wp(1078, 1821, 1)

function QuestRebirthSanctum:setupZones()
  self.drinkArea = {
    Zone:new(wp(1088, 1811, 1), wp(1105, 1818, 1)),
    Zone:new(wp(1080, 1804, 1), wp(1085, 1810, 1)),
  }
  self.sanctum = Zone:new(wp(990, 9601, 0), wp(1025, 9641, 0))
end

function QuestRebirthSanctum:setupRequirements()
  self.cadavaBerries = ItemRequirement:new("Cadava berries", id.Obj.CADAVABERRIES, 3)
  self.fishingBait = ItemRequirement:new("Fishing bait", id.Obj.FISHING_BAIT, 10)
  self.antipoison = ItemRequirement:new("Antipoison (3)", id.Obj._3DOSEANTIPOISON)
  self.charcoal = ItemRequirement:new("Charcoal", id.Obj.CHARCOAL)
  self.papyrus = ItemRequirement:new("Papyrus", id.Obj.PAPYRUS)
  self.potion = ItemRequirement:new("Potion of zombification", id.Obj.QUEST_REBIRTH_SANCTUM_POTION)

  self.itemReqs = { self.cadavaBerries, self.fishingBait, self.antipoison, self.charcoal, self.papyrus }

  self.spokenToNpc = VarRequirement:new("QUEST_REBIRTH_SANCTUM_SPOKEN_TO_NPC", 1)
  self.convinced = VarRequirement:new("QUEST_REBIRTH_SANCTUM_NPC_CONVINCE", 1)
  self.persuaded = VarRequirement:new("QUEST_REBIRTH_SANCTUM_NPC_PERSUADE", 1)
  self.threatened = VarRequirement:new("QUEST_REBIRTH_SANCTUM_NPC_THREATEN", 1)
  self.waiverMenu = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { "Sign the waiver" },
    true,
    false
  )
  self.runeMythosMenu = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { "Rune Mythos" },
    true,
    false
  )
  self.inSanctum = ZoneRequirement:new(self.sanctum)
end

function QuestRebirthSanctum:setupSteps()
  self.talkToStart =
    NpcStep:new(self, "Talk to Trista or the Suspicious Stranger on the dock north of Soul Supplies.", { trista, stranger }, strangerLoc)
  self.eavesdrop = NpcStep:new(self, "Right-click Eavesdrop on Trista or the Suspicious Stranger.", { trista, stranger }, strangerLoc)
    :addDialogStep("Accept quest")
  self.talkToDeath = NpcStep:new(self, "Talk to Death in the main plaza.", death, deathLoc):addDialogStep("Talk about 'Soul Searching'")
  self.questionStranger = NpcStep:new(self, "Talk to the Suspicious Stranger on the dock.", stranger, strangerLoc)
    :addDialogStepWithExclusion("Convince", self.convinced)
    :addDialogStepWithExclusion("Persuade.", self.persuaded)
    :addDialogStepWithExclusion("Threaten.", self.threatened)
  self.talkToDeathAgain = NpcStep:new(self, "Talk to Death in the main plaza.", death, deathLoc)
    :addDialogStep("Talk about 'Soul Searching'")
  self.talkToMalignius = NpcStep:new(
    self,
    "Talk to Malignius Mortifer at the Um ritual site.",
    malignius,
    maligniusLoc,
    self.cadavaBerries,
    self.fishingBait,
    self.antipoison,
    self.charcoal,
    self.papyrus
  )
    :addDialogStep("Quests.", "Soul Searching")
    :addDialogStepWithExclusion("No.", Logic.NOT(self.runeMythosMenu))
  self.signWaiver = NpcStep:new(self, "Talk to Malignius Mortifer and sign the waiver.", malignius, maligniusLoc)
    :addDialogStep("Quests.", "Soul Searching")
    :addDialogStepWithExclusion("Yes.", Logic.NOT(self.waiverMenu))
    :addDialogStepWithExclusion("No.", Logic.NOT(self.runeMythosMenu))
  self.drinkAndTalk = NpcStep:new(
    self,
    "Drink the potion of zombification in the marked area on the dock, then talk to the Suspicious Stranger.",
    stranger,
    strangerLoc,
    self.potion:copy():setHighlightInInventory()
  ):addHighlightZones(self.drinkArea)
  self.getPotionBack = NpcStep:new(self, "Talk to Malignius Mortifer for a new potion of zombification.", malignius, maligniusLoc)
    :addDialogStep("Quests.", "Soul Searching")
    :addDialogStepWithExclusion("No.", Logic.NOT(self.runeMythosMenu))
  self.getPotionBackForGondola = self.getPotionBack:copy()
  self.talkToIcthlarin = NpcStep:new(self, "Talk to Icthlarin.", icthlarin, icthlarinLoc):addDialogStep("What now?")

  self.boardGondolaAsZombie = LocStep:new(
    self,
    "Board the northern gondola as a zombie. If you've changed back, drink the potion in the marked area first.",
    gondola,
    gondolaLoc,
    self.potion:copy():setHighlightInInventory()
  ):addHighlightZones(self.drinkArea)
  self.boardGondola = LocStep:new(self, "Board the northern gondola.", gondola, gondolaLoc)

  self.startQuest = ConditionalStep:new(self, self.talkToStart, "Start the quest on the City of Um docks.")
    :addStep(self.spokenToNpc, self.eavesdrop)
  self.becomeZombie = ConditionalStep:new(self, self.drinkAndTalk, "Approach the Suspicious Stranger as a zombie.")
    :addStep(Logic.NOT(self.potion), self.getPotionBack)
  self.becomeZombie:addSubSteps(self.getPotionBack)
  self.rideGondola = ConditionalStep:new(self, self.boardGondolaAsZombie, "Take the gondola to the Sanctum of Rebirth.")
    :addStep(Logic.NOT(self.potion), self.getPotionBackForGondola)
  self.rideGondola:addSubSteps(self.getPotionBackForGondola)
  self.meetIcthlarin = ConditionalStep:new(self, self.boardGondola, "Speak with Icthlarin."):addStep(self.inSanctum, self.talkToIcthlarin)
end

function QuestRebirthSanctum:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.startQuest
  steps[10] = self.talkToDeath
  steps[15] = self.questionStranger
  steps[20] = self.talkToDeathAgain
  steps[25] = self.talkToMalignius
  steps[30] = self.talkToMalignius
  steps[35] = self.signWaiver
  steps[40] = self.becomeZombie
  steps[45] = self.rideGondola
  steps[50] = self.meetIcthlarin
  steps[55] = self.meetIcthlarin
  steps[60] = self.meetIcthlarin
  return steps
end

function QuestRebirthSanctum:getRequiredItems() return self.itemReqs end

function QuestRebirthSanctum:getSections()
  return {
    Section:new("Suspicious Stranger", { self.startQuest }),
    Section:new(
      "Death and Malignius",
      { self.talkToDeath, self.questionStranger, self.talkToDeathAgain, self.talkToMalignius, self.signWaiver }
    ),
    Section:new("Zombification", { self.becomeZombie, self.rideGondola, self.meetIcthlarin }),
  }
end

function QuestRebirthSanctum:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("Access to the Sanctum of Rebirth dungeon"),
  }
end

return QuestRebirthSanctum
