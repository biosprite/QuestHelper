--[[To reset:
!setvar MINIQUEST_AFTERMATH_BASEVAR1 0
!setvar ADRASTEIA_LIBRARY_STATE 1

if you want to run the dungeon too:
!setvar EGWD_ZAMORAK_BOSS_COMPLETED_STORYMODE 0
!setvar BSLAY_KILLS_EGWD_ZAMORAK_BOSS 0
!setvar BSLAY_KILLS_EGWD_ZAMORAK_BOSS_SOLO 0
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
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local Undercity = require("quests/aftermath/undercity")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  adrasteia = {
    id = { id.NPC.ADRASTEIA_LIBRARY_MULTI, id.NPC.ADRASTEIA_THRONE_ROOM_MULTI, id.NPC.ADRASTEIA },
    loc = wp(2976, 3334, 1),
  },
  sirCadian = { id = id.NPC.EGWD_ZAMORAK_BOSS_ENTRANCE_NPC, loc = wp(1670, 1570, 0) },
  saradomin = { id = id.NPC.QUEST_ENDGAME_SURFACE_SARADOMIN_VISIBLE_NOCROWN, loc = wp(2980, 3341, 2) },
  throneScene = {
    id = { id.NPC.MINIQUEST_AFTERMATH_SARADOMIN, id.NPC.MINIQUEST_AFTERMATH_ADRASTEIA, id.NPC.MINIQUEST_AFTERMATH_ZILYANA },
    loc = wp(2981, 3341, 2),
  },
  drNabanik = { id = id.NPC.ARCH_KHARIDET_MANAGER, loc = wp(3352, 3195, 0) },
  zarosians = {
    id = {
      id.NPC.MINIQUEST_AFTERMATH_AZZANADRA,
      id.NPC.MINIQUEST_AFTERMATH_WAHISIETEL,
      id.NPC.MINIQUEST_AFTERMATH_TRINDINE,
      id.NPC.MINIQUEST_AFTERMATH_NEX,
    },
    loc = wp(2656, 7585, 0),
  },
}

local loc = {
  ancientDoor = { id = id.Loc.EGWD_SURFACE_ENTRANCE_DOOR, loc = wp(3332, 3452, 0) },
  planningMap = { id = id.Loc.ARCH_PLANNING_MAP, loc = wp(3327, 3373, 0) },
  undercityLift = { id = id.Loc.EGWD_ZAMORAK_DUNGEON_ENTRANCE, loc = wp(1762, 1343, 0) },
  eastLadder = { id = id.Loc.FAI_FALADOR_CASTLE_LADDER_UP, loc = wp(2994, 3341, 0) },
  throneStairs = { id = id.Loc.FAI_FALADOR_CASTLE_STAIRS, loc = wp(2984, 3337, 1) },
  throneStairsTop = { id = id.Loc.FAI_FALADOR_CASTLE_STAIRSTOP_GLOFFSET, loc = wp(2984, 3338, 2) },
  towerStone = { id = id.Loc._6AWE2_ARMADYL_TOWER_GF_STAIRS, loc = wp(2987, 3272, 0) },
  towerStairs = { id = id.Loc._6AWE2_ARMADYL_TOWER_1F_STAIRS_UP, loc = wp(2984, 698, 2) },
  armadyl = {
    id = { id.Loc.QUEST_ENDGAME_SURFACE_ARMADYL, id.Loc.QUEST_ENDGAME_SURFACE_ARMADYL_VISIBLE },
    loc = wp(3004, 716, 3),
  },
}

---@class Aftermath: QuestHelper
local Aftermath = QuestHelper:new("Aftermath", "AFTERMATH")

function Aftermath:setupZones()
  self.senntisten = Zone:new(wp(1600, 962, 0), wp(2046, 1408, 0))
  self.journalLanding = Zone:new(wp(3315, 3365, 0), wp(3339, 3391, 0))
  self.castleFirst = Zone:new(wp(2953, 3327, 1), wp(2999, 3354, 1))
  self.castleSecond = Zone:new(wp(2953, 3327, 2), wp(2999, 3354, 2))
  self.towerGround = Zone:new(wp(2985, 695, 2), wp(2996, 703, 2))
  self.towerTop = Zone:new(wp(2970, 690, 3), wp(3006, 721, 3))
  self.praetorium = Zone:new(wp(2641, 7563, 0), wp(2664, 7593, 0))
end

function Aftermath:setupRequirements()
  self.inInstance = RegionRequirement:new()
  self.inSenntisten = ZoneRequirement:new(self.senntisten)
  self.inJournalLanding = ZoneRequirement:new(self.journalLanding)
  self.inCastleFirst = ZoneRequirement:new(self.castleFirst)
  self.inCastleSecond = ZoneRequirement:new(self.castleSecond)
  self.inThroneScene = Logic.AND(self.inCastleSecond, self.inInstance)
  self.inTowerGround = ZoneRequirement:new(self.towerGround)
  self.inTowerTop = ZoneRequirement:new(self.towerTop)
  self.inPraetorium = ZoneRequirement:new(self.praetorium)
  self.nearAncientDoor = DistanceRequirement:new("Near the ancient door", loc.ancientDoor.loc, 110)
  self.nearKharidEt = DistanceRequirement:new("Near Kharid-et", npc.drNabanik.loc, 60)

  self.zamorakKilled = Logic.OR(
    VarRequirement:new("EGWD_ZAMORAK_BOSS_COMPLETED_STORYMODE", 1), --saw this one
    VarRequirement:new("BSLAY_KILLS_EGWD_ZAMORAK_BOSS_SOLO", 1, ">="), --saw this one too
    VarRequirement:new("BSLAY_KILLS_EGWD_ZAMORAK_BOSS", 1, ">=") --didn't see this one, but it didn't get set in solo
  )
  self.armadylGone = VarRequirement:new("MINIQUEST_AFTERMATH_ARMADYL_SAID_GOODBYE", 1)
  self.archTutorialDone = VarRequirement:new("ARCH_TUTORIAL", 100, ">=")
  self.siteMapOpen = WidgetRequirement:new("static", id.Component.ARCH_SITE_MAP__MAINMODAL_WINDOW, true, false)
  self.fastTravelShown = Logic.AND(self.siteMapOpen, WidgetRequirement:new("static", id.Component.ARCH_SITE_MAP__POPUP_WINDOW, true, false))
  self.askedToContinue = WidgetTextRequirement:new(
    "dynamic",
    { { interfaceId = 1188, staticId = 3, categoryId = 0, dynamicId = 14 } },
    { "continue where you left off" },
    true,
    false
  )

  self.journal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL)
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.archTutorialDone))
  self.journalAwayFromDoor = Logic.AND(self.journal, Logic.NOT(self.nearAncientDoor))
  self.journalAwayFromKharidEt = Logic.AND(self.journal, Logic.NOT(self.nearKharidEt))
  self.ringOfRespawn = ItemRequirement:new("Ring of respawn", {
    id.Obj.ENCHANTED_JADE_RING_USED,
    id.Obj.ENCHANTED_JADE_RING_NEW,
    id.Obj.ENCHANTED_JADE_RING_CHARGED,
  })
  self.combatGear = Requirement:new("Combat gear")
  self.food = Requirement:new("Food")
  self.twoSlots = FreeInventorySlotRequirement:new(2)

  self.itemRecs = { self.journal, self.ringOfRespawn, self.combatGear, self.food }
end

function Aftermath:setupSteps()
  local undercity = Undercity.setup(self)
  self.clearStreets = undercity.clearStreets
  self.huntMefis = undercity.huntMefis
  self.crossScaffolding = undercity.crossScaffolding
  self.clearChurch = undercity.clearChurch
  self.clearWasteland = undercity.clearWasteland
  self.defeatZamorak = undercity.defeatZamorak

  local function toLibrary(target, text)
    return ConditionalStep:new(self, self.climbEastLadder, text)
      :addStep(self.inCastleSecond, self.leaveThroneRoom)
      :addStep(self.inCastleFirst, target)
  end

  self.journalToGuild = DetailedStep:new(self, "Teleport with your Archaeology journal.", nil, self.journal)

  self.readPlanningMap = LocStep:new(self, "Click the planning map.", loc.planningMap.id, loc.planningMap.loc)
  self.enterAncientDoor = LocStep
    :new(self, "Enter the ancient door north of the Archaeology Guild.", loc.ancientDoor.id, loc.ancientDoor.loc)
    :addDialogStep("Yes.")
    :addRecommended(self.journal)
    :addTele()
  self.operateLift = LocStep:new(self, "Take the Zamorakian Undercity lift in story mode.", loc.undercityLift.id, loc.undercityLift.loc)
    :addDialogStep("Story mode", "Yes.")
    :addDialogStepWithExclusion("No.", self.askedToContinue)
    :addRecommended(self.combatGear, self.food)
  self.climbEastLadder = LocStep
    :new(self, "Climb the ladder in the east of the White Knights' Castle.", loc.eastLadder.id, loc.eastLadder.loc)
    :addCoords(loc.eastLadder.loc)
    :addRecommended(self.ringOfRespawn)
    :addDialogStep("Falador")
    :addTele()
  self.climbThroneStairs = LocStep:new(self, "Climb the stairs to the throne room.", loc.throneStairs.id, loc.throneStairs.loc)
    :addCoords(loc.throneStairs.loc)
    :addDialogStep("Aftermath.")
  self.leaveThroneRoom = LocStep:new(self, "Go down the stairs.", loc.throneStairsTop.id, loc.throneStairsTop.loc)
    :addCoords(loc.throneStairsTop.loc)
  self.useTowerStone =
    LocStep:new(self, "Use the teleport stone north and slightly west of the Port Sarim lodestone.", loc.towerStone.id, loc.towerStone.loc)
      :addDialogStep("Aftermath.")
      :addTele()
  self.climbTowerStairs = LocStep:new(self, "Climb the stairs of Armadyl's Tower.", loc.towerStairs.id, loc.towerStairs.loc)
  self.talkToArmadyl = LocStep:new(self, "Talk to Armadyl at the top of the tower.", loc.armadyl.id, loc.armadyl.loc)

  self.acceptQuest = NpcStep:new(self, "Talk to Adrasteia in the library on the castle's first floor.", npc.adrasteia.id, npc.adrasteia.loc)
    :addDialogStep("Accept quest")
  self.talkToCadian = NpcStep:new(self, "Talk to Sir Cadian.", npc.sirCadian.id, npc.sirCadian.loc)
  self.talkInLibrary =
    NpcStep:new(self, "Talk to Adrasteia in the library on the castle's first floor.", npc.adrasteia.id, npc.adrasteia.loc)
  self.enterThroneScene = NpcStep:new(self, "Talk to Saradomin in the throne room.", npc.saradomin.id, npc.saradomin.loc)
    :addDialogStep("Yes.")
  self.talkInThroneScene = NpcStep:new(self, "Talk to Saradomin, Adrasteia or Commander Zilyana.", npc.throneScene.id, npc.throneScene.loc)
    :addDialogStep("The honour is mine.", "This world is safer without you.", "Aftermath.")
  self.talkToNabanik = NpcStep:new(self, "Talk to Dr Nabanik at the Kharid-et Dig Site.", npc.drNabanik.id, npc.drNabanik.loc)
    :addDialogStep("Yes.")
    :addRecommended(self.journal)
    :addTele()
  self.talkToZarosians = NpcStep:new(self, "Talk to one of the Zarosians.", npc.zarosians.id, npc.zarosians.loc)
  self.finishInLibrary =
    NpcStep:new(self, "Talk to Adrasteia in the library on the castle's first floor.", npc.adrasteia.id, npc.adrasteia.loc, self.twoSlots)
      :addDialogStep("It was the only choice we had.", "This world is better off without their influence.")

  self.clickKharidEt =
    WidgetStep:new(self, "Click Kharid-et on the map.", { { interfaceId = 667, staticId = 11, categoryId = 0, dynamicId = 0 } }, "dynamic")
  self.fastTravel = WidgetStep:new(self, "Click Fast travel.", { id.Component.ARCH_SITE_MAP__TELEPORT_BUTTON_CONTROL_LAYER })

  self.beginQuest = toLibrary(self.acceptQuest, "Talk to Adrasteia in the White Knights' Castle library.")
  self.enterUndercity = ConditionalStep:new(self, self.enterAncientDoor, "Enter the Zamorakian Undercity in story mode.")
    :addStep(self.inSenntisten, self.operateLift)
    :addStep(self.journalAwayFromDoor, self.journalToGuild)
  self.meetCadian = ConditionalStep:new(self, self.enterUndercity):addStep(undercity.inUndercity, self.talkToCadian)
  self.returnToAdrasteia = toLibrary(self.talkInLibrary, "Return to Adrasteia in the White Knights' Castle library.")
  self.throughUndercity = ConditionalStep:new(self, self.enterUndercity)
    :addStep(self.zamorakKilled, self.returnToAdrasteia)
    :addStep(undercity.inArena, self.defeatZamorak)
    :addStep(undercity.inWasteland, self.clearWasteland)
    :addStep(Logic.AND(undercity.inUndercity, Logic.NOT(undercity.streetsCleared)), self.clearStreets)
    :addStep(Logic.AND(undercity.inUndercity, Logic.NOT(undercity.mefisKilled)), self.huntMefis)
    :addStep(
      Logic.AND(undercity.inUndercity, Logic.OR(Logic.NOT(undercity.churchReached), undercity.beforeScaffolding)),
      self.crossScaffolding
    )
    :addStep(undercity.inUndercity, self.clearChurch)
  self.visitThroneRoom = ConditionalStep
    :new(self, self.climbEastLadder, "Say goodbye to Saradomin in the White Knights' Castle throne room.")
    :addStep(self.inThroneScene, self.talkInThroneScene)
    :addStep(self.inCastleSecond, self.enterThroneScene)
    :addStep(self.inCastleFirst, self.climbThroneStairs)
  self.visitArmadyl = ConditionalStep:new(self, self.useTowerStone, "Say goodbye to Armadyl at the top of his tower near Port Sarim.")
    :addStep(self.inTowerTop, self.talkToArmadyl)
    :addStep(self.inTowerGround, self.climbTowerStairs)
  self.visitZarosians = ConditionalStep:new(self, self.talkToNabanik, "Say goodbye to the Zarosians at the Kharid-et Dig Site.")
    :addStep(self.inPraetorium, self.talkToZarosians)
    :addStep(self.fastTravelShown, self.fastTravel)
    :addStep(self.siteMapOpen, self.clickKharidEt)
    :addStep(self.inJournalLanding, self.readPlanningMap)
    :addStep(self.journalAwayFromKharidEt, self.journalToGuild)
  self.sayGoodbyes = ConditionalStep:new(self, self.visitZarosians):addStep(Logic.NOT(self.armadylGone), self.visitArmadyl)
  self.finishQuest =
    toLibrary(self.finishInLibrary, "Talk to Adrasteia in the White Knights' Castle library to finish the quest."):addRequirements({
      self.twoSlots,
    })
end

function Aftermath:loadSteps()
  return {
    [0] = self.beginQuest,
    [5] = self.beginQuest,
    [10] = self.meetCadian,
    [15] = self.throughUndercity,
    [20] = self.visitThroneRoom,
    [25] = self.sayGoodbyes,
    [30] = self.sayGoodbyes,
    [35] = self.finishQuest,
    [39] = self.finishQuest, --turn in quest with full inv to get this one
  }
end

function Aftermath:getCombatRequirements() return Undercity.encounters() end

function Aftermath:getRecommendedItems() return self.itemRecs end

function Aftermath:getSections()
  return {
    Section:new("Starting out", { self.beginQuest, self.enterUndercity, self.talkToCadian }, nil, { self.ringOfRespawn, self.journal }),
    Section:new(
      "The Zamorakian Undercity",
      { self.clearStreets, self.huntMefis, self.crossScaffolding, self.clearChurch, self.clearWasteland },
      nil,
      { self.combatGear, self.food }
    ),
    Section:new("Zamorak, Lord of Chaos", { self.defeatZamorak }, nil, { self.combatGear, self.food }),
    Section:new(
      "Saying goodbye",
      { self.returnToAdrasteia, self.visitThroneRoom, self.visitArmadyl, self.visitZarosians },
      nil,
      { self.ringOfRespawn, self.journal }
    ),
    Section:new("Finishing up", { self.finishQuest }, { self.twoSlots }, { self.ringOfRespawn }),
  }
end

function Aftermath:getRewards()
  return {
    Reward:new("Small XP lamp"),
    Reward:item("Chaos die reroll token", 1, id.Obj.MINIQUEST_AFTERMATH_REWARD_REROLL),
  }
end

return Aftermath
