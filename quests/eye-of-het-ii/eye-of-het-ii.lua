--[[To reset:
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_PART2_MAIN 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_BASEVAR3 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_ICTHLARIN_VISIBLE 1
!setvar QUEST_EGW_FINALE_BASEVAR1 0
!setvar QUEST_ZAMORAK_PERM 0
!setvar MINIQUEST_AFTERMATH_BASEVAR1 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  icthlarin = {
    id = { id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_ICTHLARIN_MULTI, id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_ICTHLARIN },
    loc = wp(3322, 3237, 0),
  },
  stranger = { id = id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_SPY, loc = wp(3376, 3267, 0) },
  azzanadra = {
    id = { id.NPC.EGWD_WEN_BOSS_MECHANIC_SWITCH_HARDMODE_MULTI, id.NPC.EGWD_WEN_BOSS_MECHANIC_SWITCH_HARDMODE },
    loc = wp(1758, 1112, 0),
  },
  saradomin = { id = { id.NPC.EGWD_CATHEDRAL_SARADOMIN }, loc = wp(1759, 1240, 0) },
  armadyl = { id = { id.NPC.EGWD_CATHEDRAL_ARMADYL }, loc = wp(1767, 1248, 0) },
  seren = {
    id = {
      id.NPC.EGWD_CATHEDRAL_SEREN_MULTI,
      id.NPC.EGWD_CATHEDRAL_SEREN_SIMPLE,
      id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_FINALE_SEREN_MULTI,
    },
    loc = wp(1751, 1248, 0),
  },
  zamorak = { id = { id.NPC.EGWD_CATHEDRAL_ZAMORAK, id.NPC.EGWD_CATHEDRAL_ZAMORAK_VIS }, loc = wp(1759, 1256, 0) },
  trindineNorth = {
    id = { id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE_COORD1_MULTI, id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE },
    loc = wp(1759, 1268, 0),
  },
  trindineWest = {
    id = { id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE_COORD2_MULTI, id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE },
    loc = wp(1718, 1255, 0),
  },
  trindineSouth = {
    id = { id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE_COORD3_MULTI, id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE },
    loc = wp(1758, 1217, 0),
  },
  trindineEast = {
    id = { id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE_COORD4_MULTI, id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE },
    loc = wp(1835, 1248, 0),
  },
  trindineAtDigSite = {
    id = { id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE_FINAL_COORD_MULTI, id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_TRINDINE },
    loc = wp(1788, 1319, 0),
  },
  azzanadraInCathedral = { id = id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_FINALE_AZZANADRA, loc = wp(1753, 1243, 0) },
}

local loc = {
  chest = { id = id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_SEARCH_CHEST, loc = wp(3378, 3273, 0) },
  planningMap = { id = id.Loc.ARCH_PLANNING_MAP, loc = wp(3327, 3373, 0) },
  ancientDoor = { id = id.Loc.EGWD_SURFACE_ENTRANCE_DOOR, loc = wp(3332, 3452, 0) },
  barrier = { id = id.Loc.EGWD_OVERLOOK_MAGIC_BARRIER, loc = wp(1756, 1120, 0) },
  cathedral = { loc = wp(1759, 1248, 0) },
}

local gods = {
  { spokenTo = "MINIQUEST_DUEL_ARENA_REMOVAL_PART2_SEREN_SPOKEN_TO", ids = npc.seren.id },
  { spokenTo = "MINIQUEST_DUEL_ARENA_REMOVAL_PART2_ZAMORAK_SPOKEN_TO", ids = npc.zamorak.id },
  { spokenTo = "MINIQUEST_DUEL_ARENA_REMOVAL_PART2_ARMADYL_SPOKEN_TO", ids = npc.armadyl.id },
  { spokenTo = "MINIQUEST_DUEL_ARENA_REMOVAL_PART2_SARADOMIN_SPOKEN_TO", ids = npc.saradomin.id },
}

--Lights only the gods that haven't been asked yet
---@class GodStep: NpcStep
local GodStep = setmetatable({}, { __index = NpcStep })
GodStep.__index = GodStep

function GodStep:getActiveStep()
  self.npcIds = {}
  for _, god in ipairs(gods) do
    if var.VarPlayer[god.spokenTo].value == 0 then
      for _, npcId in ipairs(god.ids) do
        self.npcIds[#self.npcIds + 1] = npcId
      end
    end
  end
  return self
end

--The dig sites map stays loaded with its visible flags after closing; only its size shows it's open
---@class SiteMapOpen: Requirement
local SiteMapOpen = setmetatable({}, { __index = Requirement })
SiteMapOpen.__index = SiteMapOpen

function SiteMapOpen:_check()
  local window = ui.Interfaces:GetComponent(id.Component.ARCH_SITE_MAP__MAINMODAL_WINDOW)
  return window ~= nil and window.width > 0 and window.height > 0
end

---@class DuelArenaRemovalPart2: QuestHelper
local DuelArenaRemovalPart2 = QuestHelper:new("Eye of Het II", "DUEL_ARENA_REMOVAL_PART2")

function DuelArenaRemovalPart2:setupZones()
  self.senntisten = Zone:new(wp(1664, 960, 0), wp(2110, 1406, 0))
  self.glacorOverlook = Zone:new(wp(1749, 1099, 0), wp(1769, 1119, 0))
  self.croesusFront = Zone:new(wp(1800, 1200, 0), wp(1900, 1290, 0))
  self.journalLanding = Zone:new(wp(3315, 3365, 0), wp(3339, 3391, 0))
end

function DuelArenaRemovalPart2:setupRequirements()
  self.inSenntisten = ZoneRequirement:new(self.senntisten)
  self.onGlacorOverlook = ZoneRequirement:new(self.glacorOverlook)
  self.atCroesusFront = ZoneRequirement:new(self.croesusFront)
  self.inJournalLanding = ZoneRequirement:new(self.journalLanding)
  self.inInstance = RegionRequirement:new()
  self.nearOasis = DistanceRequirement:new("Near Het's Oasis", npc.icthlarin.loc, 80)
  self.siteMapOpen = SiteMapOpen:new("Dig sites map open")
  self.fastTravelShown = Logic.AND(self.siteMapOpen, WidgetRequirement:new("static", id.Component.ARCH_SITE_MAP__POPUP_WINDOW, true, false))
  self.archTutorialDone = VarRequirement:new("ARCH_TUTORIAL", 100, ">=")

  self.trindineAtNorthDoor = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_PART2_TRINDINE_COORD1", 1)
  self.trindineAtNodonFront = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_PART2_TRINDINE_COORD2", 1)
  self.trindineAtGlacorFront = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_PART2_TRINDINE_COORD3", 1)
  self.trindineAtCroesusFront = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_PART2_TRINDINE_COORD4", 1)
  self.trindineAtDigSite = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_PART2_TRINDINE_FINAL_LOCATION", 1)
  self.accusationMade = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_FINALE_ACCUSATION_MADE", 1)

  self.duellingRing = ItemRequirement:new("Ring of duelling", {
    id.Obj.RING_OF_DUELING_8,
    id.Obj.RING_OF_DUELING_7,
    id.Obj.RING_OF_DUELING_6,
    id.Obj.RING_OF_DUELING_5,
    id.Obj.RING_OF_DUELING_4,
    id.Obj.RING_OF_DUELING_3,
    id.Obj.RING_OF_DUELING_2,
    id.Obj.RING_OF_DUELING_1,
    id.Obj.RING_OF_DUELING_CHARGED,
  })
    :setHighlightInInventory()
    :setNote("Teleports to Het's Oasis, next to Icthlarin.")
  self.duellingRingAway = Logic.AND(self.duellingRing, Logic.NOT(self.nearOasis))
  self.shadowRing = ItemRequirement:new("Pontifex shadow ring", id.Obj.QUEST_SENNTISTEN_RING)
    :setHighlightInInventory()
    :setNote("Teleports to the Senntisten cathedral.")
  self.journal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL)
    :setHighlightInInventory()
    :setNote("Teleports to the Archaeology Guild; its dig sites map goes to Senntisten.")
    :hideConditioned(Logic.NOT(self.archTutorialDone))
  self.shard = ItemRequirement:new("Shard of Erebus", id.Obj.EGWD_PRERELEASE_SHARD)
    :equipped()
    :setNote("Stops glacors attacking you on the way to Azzanadra.")
  self.notes = ItemRequirement:new("Badly-hidden notes", id.Obj.MINIQUEST_DUEL_ARENA_REMOVAL_INCRIMINATING_NOTES):setHighlightInInventory()
  self.oneSlot = FreeInventorySlotRequirement:new(1)
  self.twoSlots = FreeInventorySlotRequirement:new(2)

  self.itemRecs = { self.shadowRing, self.journal, self.shard, self.duellingRing }
end

function DuelArenaRemovalPart2:setupSteps()
  local function toOasis(target, text)
    return ConditionalStep:new(self, target, text)
      :addStep(self.duellingRingAway, self.teleportWithDuellingRing)
      :addStep(Logic.OR(self.inSenntisten, self.inInstance), self.teleportToLodestone)
  end

  local function toSenntisten(target, text)
    return ConditionalStep:new(self, self.enterSenntisten, text)
      :addStep(self.inSenntisten, target)
      :addStep(self.fastTravelShown, self.fastTravel)
      :addStep(self.siteMapOpen, self.clickSenntisten)
      :addStep(self.inJournalLanding, self.readPlanningMap)
      :addStep(self.shadowRing, self.teleportWithShadowRing)
      :addStep(self.journal, self.teleportWithJournal)
  end

  self.teleportWithDuellingRing = DetailedStep:new(self, "Use your ring of duelling to teleport to Het's Oasis.", nil, self.duellingRing)
    :addDialogStep("Het's Oasis")
  self.teleportToLodestone = DetailedStep:new(self, "Teleport to the Al Kharid lodestone."):addTele(Lodestones.AlKharid)
  self.teleportWithShadowRing =
    DetailedStep:new(self, "Use your pontifex shadow ring to teleport to the Senntisten cathedral.", nil, self.shadowRing)
  self.teleportWithJournal = DetailedStep:new(self, "Teleport with your Archaeology journal.", nil, self.journal)
  self.readNotes = DetailedStep:new(self, "Read the badly-hidden notes.", nil, self.notes)

  self.clickSenntisten =
    WidgetStep:new(self, "Click Senntisten on the map.", { { interfaceId = 667, staticId = 11, categoryId = 0, dynamicId = 6 } }, "dynamic")
  self.fastTravel = WidgetStep:new(self, "Click Fast travel.", { id.Component.ARCH_SITE_MAP__TELEPORT_BUTTON_CONTROL_LAYER })

  self.searchChest = LocStep:new(self, "Search the chest next to the stranger's tent.", loc.chest.id, loc.chest.loc, self.oneSlot):addTele()
  self.readPlanningMap = LocStep:new(self, "Click the planning map.", loc.planningMap.id, loc.planningMap.loc)
  self.enterSenntisten =
    LocStep:new(self, "Enter Senntisten through the ancient door north of the Archaeology Guild.", loc.ancientDoor.id, loc.ancientDoor.loc)
      :addDialogStep("Yes.")
      :addRecommended(self.shadowRing, self.journal)
      :addTele()
  self.passBarrier = LocStep
    :new(self, "Pass through the barrier at the Glacor Front, south of the cathedral.", loc.barrier.id, loc.barrier.loc)
    :addRecommended(self.shard)
  self.leaveOverlook = LocStep:new(self, "Pass back through the barrier.", loc.barrier.id, loc.barrier.loc)

  self.acceptQuest = NpcStep:new(self, "Talk to Icthlarin at the entrance to Het's Oasis.", npc.icthlarin.id, npc.icthlarin.loc)
    :addDialogStep("Accept quest")
    :addRecommended(self.duellingRing)
    :addTele()
  self.talkToStranger =
    NpcStep:new(self, "Talk to the stranger by the tents in the north-east of Het's Oasis.", npc.stranger.id, npc.stranger.loc)
  self.talkToAzzanadra = NpcStep:new(self, "Show the notes to Azzanadra.", npc.azzanadra.id, npc.azzanadra.loc, self.notes)
    :addDialogStep("Talk about the Duel Arena.", "Yes, it was him!", "No, it can't be.")
  self.talkToGods = GodStep
    :new(self, "Ask Seren, Zamorak, Armadyl and Saradomin in the cathedral about the Duel Arena.", nil, loc.cathedral.loc)
    :addDialogStep("Talk about the Duel Arena.")
  self.talkToTrindineNorth =
    NpcStep:new(self, "Talk to Trindine at the north door of the cathedral.", npc.trindineNorth.id, npc.trindineNorth.loc)
  self.talkToTrindineWest = NpcStep:new(
    self,
    "Talk to Trindine west of the cathedral, at the stairs to the Nodon Front.",
    npc.trindineWest.id,
    npc.trindineWest.loc
  )
  self.talkToTrindineSouth =
    NpcStep:new(self, "Talk to Trindine south of the cathedral, at the Glacor Front.", npc.trindineSouth.id, npc.trindineSouth.loc)
  self.talkToTrindineEast = NpcStep:new(
    self,
    "Talk to Trindine east of the cathedral, over the bridge to the Croesus Front.",
    npc.trindineEast.id,
    npc.trindineEast.loc
  )
  self.gatherEveryone = NpcStep:new(
    self,
    "Talk to Trindine under the scaffolding north of the Senntisten Dig Site bank chest.",
    npc.trindineAtDigSite.id,
    npc.trindineAtDigSite.loc
  )
    :addDialogStep("Yes.")
    :addRecommended(self.journal, self.shadowRing)
  self.accuse = NpcStep:new(self, "Talk to Azzanadra and accuse anyone.", npc.azzanadraInCathedral.id, npc.azzanadraInCathedral.loc)
    :addDialogStep("Seren", "Azzanadra", "Armadyl", "Saradomin", "Zamorak")
  self.continueAccusation = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadraInCathedral.id, npc.azzanadraInCathedral.loc)
  self.askAzzanadraToGather =
    NpcStep:new(self, "Talk to Azzanadra to gather everyone in the cathedral again.", npc.azzanadra.id, npc.azzanadra.loc)
      :addDialogStep("Talk about the Duel Arena.", "Yes.")
  self.reportToIcthlarin =
    NpcStep:new(self, "Talk to Icthlarin at the entrance to Het's Oasis.", npc.icthlarin.id, npc.icthlarin.loc, self.twoSlots)
      :addRecommended(self.duellingRing)
      :addTele()

  self.startQuest = toOasis(self.acceptQuest, "Talk to Icthlarin at the entrance to Het's Oasis.")
  self.findNotes = toOasis(self.searchChest, "Search the chest next to the stranger's tent.")
  self.readOrders = ConditionalStep:new(self, self.findNotes, "Read the badly-hidden notes."):addStep(self.notes, self.readNotes)
  self.reachAzzanadra = ConditionalStep:new(self, self.passBarrier):addStep(self.onGlacorOverlook, self.talkToAzzanadra)
  self.travelToAzzanadra = toSenntisten(self.reachAzzanadra)
  self.showNotes = ConditionalStep
    :new(self, self.findNotes, "Show the notes to Azzanadra at the Glacor Front, south of the Senntisten cathedral.")
    :addStep(self.notes, self.travelToAzzanadra)
  self.returnToCathedral = ConditionalStep:new(self, self.talkToGods)
    :addStep(Logic.AND(self.onGlacorOverlook, self.shadowRing), self.teleportWithShadowRing)
    :addStep(self.onGlacorOverlook, self.leaveOverlook)
  self.questionGods = toSenntisten(self.returnToCathedral, "Ask the four gods in the Senntisten cathedral about the Duel Arena.")
  self.chaseTrindine = ConditionalStep:new(self, self.talkToGods)
    :addStep(self.trindineAtNorthDoor, self.talkToTrindineNorth)
    :addStep(self.trindineAtNodonFront, self.talkToTrindineWest)
    :addStep(self.trindineAtGlacorFront, self.talkToTrindineSouth)
    :addStep(self.trindineAtCroesusFront, self.talkToTrindineEast)
  self.followTrindine = toSenntisten(self.chaseTrindine, "Follow Trindine around the cathedral.")
  self.travelToDigSite = ConditionalStep:new(self, self.gatherEveryone)
    :addStep(Logic.AND(self.atCroesusFront, self.journal), self.teleportWithJournal)
    :addStep(Logic.AND(self.atCroesusFront, self.shadowRing), self.teleportWithShadowRing)
  self.meetTrindine = toSenntisten(self.travelToDigSite, "Talk to Trindine at the Senntisten Dig Site and gather everyone.")
  self.trindine = ConditionalStep:new(self, self.followTrindine):addStep(self.trindineAtDigSite, self.meetTrindine)
  self.reachAzzanadraAgain = ConditionalStep:new(self, self.passBarrier):addStep(self.onGlacorOverlook, self.askAzzanadraToGather)
  self.resumeAccusation = toSenntisten(self.reachAzzanadraAgain)
  self.accusation = ConditionalStep:new(self, self.resumeAccusation, "Accuse someone in front of the gods.")
    :addStep(Logic.AND(self.inInstance, self.accusationMade), self.continueAccusation)
    :addStep(self.inInstance, self.accuse)
    :addStep(self.trindineAtDigSite, self.meetTrindine)
  self.finishQuest = toOasis(self.reportToIcthlarin, "Tell Icthlarin what happened.")
end

function DuelArenaRemovalPart2:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.startQuest,
    [10] = self.talkToStranger,
    [15] = self.findNotes,
    [20] = self.readOrders,
    [25] = self.showNotes,
    [30] = self.showNotes,
    [35] = self.questionGods,
    [40] = self.trindine,
    [42] = self.meetTrindine,
    [45] = self.accusation,
    [55] = self.accusation,
    [56] = self.accusation,
    [57] = self.finishQuest,
    [59] = self.finishQuest,
  }
end

function DuelArenaRemovalPart2:getRecommendedItems() return self.itemRecs end

function DuelArenaRemovalPart2:getSections()
  return {
    Section:new("Getting started", { self.startQuest }, nil, { self.duellingRing }),
    Section:new(
      "Gather more information",
      { self.talkToStranger, self.findNotes, self.readOrders, self.showNotes, self.questionGods },
      { self.oneSlot },
      { self.duellingRing, self.shadowRing, self.journal, self.shard }
    ),
    Section:new(
      "Following Trindine",
      { self.followTrindine, self.meetTrindine, self.accusation },
      nil,
      { self.shadowRing, self.journal, self.shard }
    ),
    Section:new("Finishing up", { self.finishQuest }, { self.twoSlots }, { self.duellingRing }),
  }
end

function DuelArenaRemovalPart2:getRewards()
  return {
    Reward:item("Medium XP lamp"),
    Reward:item("Eye of Het (broken)", 1, id.Obj.ARCH_RELIC_EYE_OF_HET),
  }
end

return DuelArenaRemovalPart2
