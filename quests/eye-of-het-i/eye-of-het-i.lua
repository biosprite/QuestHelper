--[[To reset:
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_BASEVAR1 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_BASEVAR2 0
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

local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local QuestRequirement = require("src/requirements/quest")
local RegionRequirement = require("src/requirements/region")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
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
  icthlarinAtStatue = { id = id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_ICTHLARIN_INSTANCED, loc = wp(3364, 3232, 0) },
  unstableRift = { id = id.NPC.MINIQUEST_DUEL_ARENA_REMOVAL_UNSTABLE_RIFT, loc = wp(3369, 3234, 0) },
}

local loc = {
  masonry1 = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_A, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_BLOCKER_A },
    loc = wp(3339, 3242, 0),
  },
  palmTreeA = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_A, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_A_CHILD },
    loc = wp(3339, 3242, 0),
  },
  palmTreeB = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_B, loc = wp(3364, 3241, 0) },
  masonry2 = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_C, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_BLOCKER_C },
    loc = wp(3367, 3236, 0),
  },
  ropeLadder = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_C, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_C_CHILD },
    loc = wp(3367, 3236, 0),
  },
  gap = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_D, loc = wp(3368, 3236, 1) },
  stonePillar = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_E, loc = wp(3376, 3236, 1) },
  rockWall = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_F, loc = wp(3385, 3242, 0) },
  palmTreeG = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_G, loc = wp(3391, 3239, 0) },
  masonry3 = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_H, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_BLOCKER_H },
    loc = wp(3390, 3226, 0),
  },
  smallGap = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_H, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_H_CHILD },
    loc = wp(3390, 3226, 0),
  },
  mediumGap = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_I, loc = wp(3381, 3223, 0) },
  palmTreeJ = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_J, loc = wp(3369, 3223, 0) },
  masonry4 = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_K, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_BLOCKER_K },
    loc = wp(3349, 3223, 0),
  },
  collapsedWalls = {
    id = { id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_K, id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_K_CHILD },
    loc = wp(3349, 3223, 0),
  },
  largeRocks = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_L, loc = wp(3329, 3223, 0) },
  ledgeUp = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_M, loc = wp(3329, 3226, 0) },
  lastGap = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_N, loc = wp(3327, 3232, 0) },
  ledgeDown = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_O, loc = wp(3329, 3240, 0) },
  largeRock = { id = id.Loc.DUEL_ARENA_REMOVAL_AGILITY_OBSTACLE_P, loc = wp(3330, 3242, 0) },
  rift1 = {
    id = { id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT1, id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT_CHILD },
    loc = wp(3319, 3234, 0),
  },
  rift2 = {
    id = { id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT2, id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT_CHILD },
    loc = wp(3386, 3253, 0),
  },
  rift3 = {
    id = { id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT3, id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT_CHILD },
    loc = wp(3386, 3209, 0),
  },
  rift4 = {
    id = { id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT4, id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_MAGIC_RIFT_CHILD },
    loc = wp(3376, 3232, 0),
  },
  hiddenDoor = { id = { id.Loc.OZAN2_TOMB_ENTRANCE_HET_MULTI, id.Loc.OZAN2_TOMB_ENTRANCE_HET_CLICKZONE }, loc = wp(3372, 3232, 0) },
  eyeOfHet = {
    id = { id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_EYE_OF_HET_MULTI, id.Loc.MINIQUEST_DUEL_ARENA_REMOVAL_EYE_OF_HET },
    loc = wp(1265, 5907, 0),
  },
}

---@class DuelArenaRemovalPart1: QuestHelper
local DuelArenaRemovalPart1 = QuestHelper:new("Eye of Het I", "DUEL_ARENA_REMOVAL_PART1")

function DuelArenaRemovalPart1:setupZones()
  self.beforeSecondPalmTree = Zone:new(wp(3343, 3238, 0), wp(3369, 3261, 0))
  self.statueIsland = Zone:new(wp(3363, 3226, 0), wp(3377, 3238, 0))
  self.ladderTop = Zone:new(wp(3366, 3235, 1), wp(3368, 3237, 1))
  self.beforePillar = Zone:new(wp(3370, 3236, 1), wp(3376, 3236, 1))
  self.beforeRockWall = Zone:new(wp(3373, 3236, 0), wp(3386, 3242, 0))
  self.beforeThirdPalmTree = Zone:new(wp(3390, 3239, 0), wp(3391, 3243, 0))
  self.eastWalkway = Zone:new(wp(3390, 3226, 0), wp(3391, 3233, 0))
  self.beforeMediumGap = Zone:new(wp(3382, 3220, 0), wp(3391, 3225, 0))
  self.beforeLastPalmTree = Zone:new(wp(3372, 3222, 0), wp(3379, 3223, 0))
  self.southWalkway =
    { --its such an annoying shape but the lower level is walkable so I also couldn't make it bigger like the northern side
      Zone:new(wp(3350, 3222, 0), wp(3368, 3223, 0)),
      Zone:new(wp(3351, 3224, 0), wp(3353, 3226, 0)),
      Zone:new(wp(3357, 3221, 0), wp(3364, 3221, 0)),
      Zone:new(wp(3358, 3220, 0), wp(3363, 3220, 0)),
      Zone:new(wp(3359, 3219, 0), wp(3362, 3219, 0)),
      Zone:new(wp(3360, 3211, 0), wp(3361, 3218, 0)),
    }
  self.tomb = Zone:new(wp(1261, 5899, 0), wp(1268, 5909, 0))
  self.beforeLargeRocks = { Zone:new(wp(3329, 3222, 0), wp(3342, 3223, 0)), Zone:new(wp(3329, 3216, 0), wp(3330, 3221, 0)) }
  self.beforeLedge = Zone:new(wp(3329, 3225, 0), wp(3329, 3225, 0))
  self.beforeLastGap = Zone:new(wp(3327, 3227, 0), wp(3331, 3232, 0))
  self.beforeLastLedge = Zone:new(wp(3327, 3234, 0), wp(3331, 3240, 0))
  self.beforeLastRock = Zone:new(wp(3329, 3241, 0), wp(3330, 3241, 0))
end

function DuelArenaRemovalPart1:setupRequirements()
  self.inBeforeSecondPalmTree = ZoneRequirement:new(self.beforeSecondPalmTree)
  self.onStatueIsland = ZoneRequirement:new(self.statueIsland)
  self.onLadderTop = ZoneRequirement:new(self.ladderTop)
  self.inBeforePillar = ZoneRequirement:new(self.beforePillar)
  self.inBeforeRockWall = ZoneRequirement:new(self.beforeRockWall)
  self.inBeforeThirdPalmTree = ZoneRequirement:new(self.beforeThirdPalmTree)
  self.onEastWalkway = ZoneRequirement:new(self.eastWalkway)
  self.inBeforeMediumGap = ZoneRequirement:new(self.beforeMediumGap)
  self.inBeforeLastPalmTree = ZoneRequirement:new(self.beforeLastPalmTree)
  self.onSouthWalkway = ZoneRequirement:new(self.southWalkway)
  self.inBeforeLargeRocks = ZoneRequirement:new(self.beforeLargeRocks)
  self.inBeforeLedge = ZoneRequirement:new(self.beforeLedge)
  self.inBeforeLastGap = ZoneRequirement:new(self.beforeLastGap)
  self.inBeforeLastLedge = ZoneRequirement:new(self.beforeLastLedge)
  self.inBeforeLastRock = ZoneRequirement:new(self.beforeLastRock)
  self.inTomb = ZoneRequirement:new(self.tomb)
  self.inInstance = RegionRequirement:new()
  self.riftAppeared = NpcRequirement:new("Unstable rift", npc.unstableRift.id)
  self.beginLine = DialogRequirement:new("Then let us begin", true, false)
  self.riftsStarted = Logic.ONCEOR(self.beginLine, self.riftAppeared)
  self.nearEntrance = DistanceRequirement:new("Near the oasis entrance", npc.icthlarin.loc, 20)
  self.awayFromEntrance = Logic.OR(
    self.inBeforeSecondPalmTree,
    self.onStatueIsland,
    self.onLadderTop,
    self.inBeforePillar,
    self.inBeforeRockWall,
    self.inBeforeThirdPalmTree,
    self.onEastWalkway,
    self.inBeforeMediumGap,
    self.inBeforeLastPalmTree,
    self.onSouthWalkway,
    self.inInstance
  )

  self.pile1Left = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_RUBBLE_PILE1_CLEARED")
  self.pile2Left = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_RUBBLE_PILE2_CLEARED")
  self.pile3Left = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_RUBBLE_PILE3_CLEARED")
  self.pile4Left = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_RUBBLE_PILE4_CLEARED")
  self.rubbleCleared = Logic.NOR(self.pile1Left, self.pile2Left, self.pile3Left, self.pile4Left)
  self.rift1Open = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_RIFT1_OPEN", 1)
  self.rift2Open = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_RIFT2_OPEN", 1)
  self.rift3Open = VarRequirement:new("MINIQUEST_DUEL_ARENA_REMOVAL_RIFT3_OPEN", 1)
  self.statueNotRepaired = VarRequirement:new("DUEL_ARENA_REMOVAL_STATUE_HET_PROGRESS", 4, "<")

  self.ring = ItemRequirement:new("Ring of duelling", {
    id.Obj.RING_OF_DUELING_8,
    id.Obj.RING_OF_DUELING_7,
    id.Obj.RING_OF_DUELING_6,
    id.Obj.RING_OF_DUELING_5,
    id.Obj.RING_OF_DUELING_4,
    id.Obj.RING_OF_DUELING_3,
    id.Obj.RING_OF_DUELING_2,
    id.Obj.RING_OF_DUELING_1,
    id.Obj.RING_OF_DUELING_CHARGED,
  }):setHighlightInInventory()
  self.ringAway = Logic.AND(self.ring, Logic.NOT(self.nearEntrance))
  self.eye = ItemRequirement:new("Eye of Het", id.Obj.MINIQUEST_DUEL_ARENA_REMOVAL_EYE_OF_HET_RELIC)
  self.oneSlot = FreeInventorySlotRequirement:new(1)

  self.skillReqs = { SkillRequirement:new(SkillType.AGILITY, 65) }
  self.itemRecs = { self.ring }
end

function DuelArenaRemovalPart1:setupSteps()
  local function returnTo(target, text)
    return ConditionalStep:new(self, target, text)
      :addStep(self.ringAway, self.teleportWithRing)
      :addStep(self.awayFromEntrance, self.teleportToLodestone)
  end

  self.teleportWithRing = DetailedStep:new(self, "Use your ring of duelling to teleport to Het's Oasis.", nil, self.ring)
    :addDialogStep("Het's Oasis")
  self.teleportToLodestone = DetailedStep:new(self, "Teleport to the Al Kharid lodestone."):addTele(Lodestones.AlKharid)
  self.waitForRift = DetailedStep:new(self, "Wait for an unstable rift to appear.")

  self.crossPalmTreeA =
    LocStep:new(self, "Run across the fallen palm tree at the start of the agility course.", loc.palmTreeA.id, loc.palmTreeA.loc)
  self.crossPalmTreeB = LocStep:new(self, "Run across the next fallen palm tree.", loc.palmTreeB.id, loc.palmTreeB.loc)
  self.climbLadder = LocStep:new(self, "Climb the rope ladder.", loc.ropeLadder.id, loc.ropeLadder.loc)
  self.jumpGap = LocStep:new(self, "Jump over the gap.", loc.gap.id, loc.gap.loc)
  self.climbDownPillar = LocStep:new(self, "Climb down the stone pillar.", loc.stonePillar.id, loc.stonePillar.loc)
  self.crossRockWall = LocStep:new(self, "Walk across the rock wall.", loc.rockWall.id, loc.rockWall.loc)
  self.crossPalmTreeG = LocStep:new(self, "Run across the fallen palm tree.", loc.palmTreeG.id, loc.palmTreeG.loc)
  self.hopSmallGap = LocStep:new(self, "Hop over the small gap.", loc.smallGap.id, loc.smallGap.loc)
  self.leapMediumGap = LocStep:new(self, "Leap over the medium gap.", loc.mediumGap.id, loc.mediumGap.loc)
  self.crossPalmTreeJ = LocStep:new(self, "Run across the fallen palm tree.", loc.palmTreeJ.id, loc.palmTreeJ.loc)
  self.jumpCollapsedWalls = LocStep:new(self, "Jump across the collapsed walls.", loc.collapsedWalls.id, loc.collapsedWalls.loc)
  self.jumpCollapsedWallsOrTeleport = LocStep:new(
    self,
    "Jump across the collapsed walls.<br><br>Or teleport out with a ring of duelling.",
    loc.collapsedWalls.id,
    loc.collapsedWalls.loc,
    self.ring
  ):addDialogStep("Het's Oasis")
  self.climbLargeRocks = LocStep:new(self, "Climb up the large rocks.", loc.largeRocks.id, loc.largeRocks.loc)
  self.climbLargeRocksOrTeleport = LocStep:new(
    self,
    "Climb up the large rocks.<br><br>Or teleport out with a ring of duelling.",
    loc.largeRocks.id,
    loc.largeRocks.loc,
    self.ring
  ):addDialogStep("Het's Oasis")
  self.climbLedge = LocStep:new(self, "Climb up the ledge.", loc.ledgeUp.id, loc.ledgeUp.loc)
  self.jumpLastGap = LocStep:new(self, "Jump over the gap.", loc.lastGap.id, loc.lastGap.loc)
  self.climbDownLedge = LocStep:new(self, "Climb down the ledge.", loc.ledgeDown.id, loc.ledgeDown.loc)
  self.climbDownLargeRock = LocStep:new(self, "Climb down the large rock.", loc.largeRock.id, loc.largeRock.loc)
  self.clearMasonry1 = LocStep:new(self, "Clear the fallen masonry at the start of the agility course.", loc.masonry1.id, loc.masonry1.loc)
  self.clearMasonry2 = LocStep:new(self, "Clear the fallen masonry at the rope ladder.", loc.masonry2.id, loc.masonry2.loc)
  self.clearMasonry3 = LocStep:new(self, "Clear the fallen masonry on the walkway.", loc.masonry3.id, loc.masonry3.loc)
  self.clearMasonry4 = LocStep:new(self, "Clear the fallen masonry at the end of the walkway.", loc.masonry4.id, loc.masonry4.loc)
  self.closeRift1 = LocStep:new(self, "Close the rift next to Icthlarin.", loc.rift1.id, loc.rift1.loc)
  self.closeRift2 = LocStep:new(self, "Close the rift in the north-east corner of the oasis.", loc.rift2.id, loc.rift2.loc)
  self.closeRift3 = LocStep:new(self, "Close the rift in the south-east corner of the oasis.", loc.rift3.id, loc.rift3.loc)
  self.closeRift4 = LocStep:new(self, "Close the rift behind the Statue of Het.", loc.rift4.id, loc.rift4.loc)
  self.pryDoorRightClick = LocStep:new(
    self,
    "Right-click pry open the hidden door on the ground behind the Statue of Het.",
    loc.hiddenDoor.id,
    loc.hiddenDoor.loc,
    self.oneSlot
  ):addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
  self.pryDoor = LocStep:new(
    self,
    "Pry open the hidden door on the ground behind the Statue of Het.",
    loc.hiddenDoor.id,
    loc.hiddenDoor.loc,
    self.oneSlot
  )
  self.takeEye = LocStep:new(self, "Take the Eye of Het from the statue's left hand.", loc.eyeOfHet.id, loc.eyeOfHet.loc, self.oneSlot)

  self.acceptQuest = NpcStep:new(self, "Talk to Icthlarin at the entrance to Het's Oasis.", npc.icthlarin.id, npc.icthlarin.loc)
    :addDialogStep("Accept quest", "Continue...")
    :addRecommended(self.ring)
    :addTele()
  self.reportRubble = NpcStep:new(self, "Talk to Icthlarin at the entrance to Het's Oasis.", npc.icthlarin.id, npc.icthlarin.loc)
    :addRecommended(self.ring)
    :addTele()
  self.reportRifts = NpcStep:new(self, "Talk to Icthlarin at the entrance to Het's Oasis.", npc.icthlarin.id, npc.icthlarin.loc)
    :addRecommended(self.ring)
    :addTele()
  self.askToReturn =
    NpcStep
      :new(self, "Talk to Icthlarin at the entrance to Het's Oasis to return to the Statue of Het.", npc.icthlarin.id, npc.icthlarin.loc)
      :addRecommended(self.ring)
      :addTele()
  local riftsStarted = self.riftsStarted
  function self.askToReturn:startUp() --coming back into the instance stops the rifts until Icthlarin is asked again
    riftsStarted:reset()
    NpcStep.startUp(self)
  end
  self.agreeToBegin = NpcStep:new(self, "Talk to Icthlarin by the Statue of Het.", npc.icthlarinAtStatue.id, npc.icthlarinAtStatue.loc)
    :addDialogStep("Yes!")
  self.stabiliseRift = NpcStep:new(self, "Stabilise the unstable rift.", npc.unstableRift.id, npc.unstableRift.loc)
  self.talkAfterRifts = NpcStep:new(self, "Talk to Icthlarin by the Statue of Het.", npc.icthlarinAtStatue.id, npc.icthlarinAtStatue.loc)
  self.giveEye = NpcStep:new(self, "Give the Eye of Het to Icthlarin at the entrance to Het's Oasis.", npc.icthlarin.id, npc.icthlarin.loc)
    :addRecommended(self.ring)
    :addTele()

  self.startQuest = returnTo(self.acceptQuest, "Talk to Icthlarin at the entrance to Het's Oasis.")
  self.clearRubble = ConditionalStep:new(self, self.crossPalmTreeA, "Clear the four piles of fallen masonry along the agility course.")
    :addStep(self.onSouthWalkway, self.clearMasonry4)
    :addStep(self.inBeforeLastPalmTree, self.crossPalmTreeJ)
    :addStep(self.inBeforeMediumGap, self.leapMediumGap)
    :addStep(Logic.AND(self.onEastWalkway, self.pile3Left), self.clearMasonry3)
    :addStep(self.onEastWalkway, self.hopSmallGap)
    :addStep(self.inBeforeThirdPalmTree, self.crossPalmTreeG)
    :addStep(self.inBeforeRockWall, self.crossRockWall)
    :addStep(self.inBeforePillar, self.climbDownPillar)
    :addStep(self.onLadderTop, self.jumpGap)
    :addStep(Logic.AND(self.onStatueIsland, self.pile2Left), self.clearMasonry2)
    :addStep(self.onStatueIsland, self.climbLadder)
    :addStep(self.inBeforeSecondPalmTree, self.crossPalmTreeB)
    :addStep(self.pile1Left, self.clearMasonry1)
  self.returnAfterRubble = ConditionalStep:new(self, self.reportRubble, "Return to Icthlarin at the entrance to Het's Oasis.")
    :addStep(Logic.AND(self.onSouthWalkway, self.ring), self.jumpCollapsedWallsOrTeleport)
    :addStep(self.onSouthWalkway, self.jumpCollapsedWalls)
    :addStep(Logic.AND(self.inBeforeLargeRocks, self.ring), self.climbLargeRocksOrTeleport)
    :addStep(self.inBeforeLargeRocks, self.climbLargeRocks)
    :addStep(self.inBeforeLedge, self.climbLedge)
    :addStep(self.inBeforeLastGap, self.jumpLastGap)
    :addStep(self.inBeforeLastLedge, self.climbDownLedge)
    :addStep(self.inBeforeLastRock, self.climbDownLargeRock)
  self.rubble = ConditionalStep:new(self, self.clearRubble):addStep(self.rubbleCleared, self.returnAfterRubble)
  self.closeStatueRift = ConditionalStep:new(self, self.crossPalmTreeA, "Close the rift behind the Statue of Het.")
    :addStep(self.onStatueIsland, self.closeRift4)
    :addStep(self.inBeforeSecondPalmTree, self.crossPalmTreeB)
  self.closeRifts = ConditionalStep:new(self, self.closeStatueRift)
    :addStep(self.rift1Open, self.closeRift1)
    :addStep(self.rift2Open, self.closeRift2)
    :addStep(self.rift3Open, self.closeRift3)
  self.returnAfterRifts = returnTo(self.reportRifts, "Return to Icthlarin at the entrance to Het's Oasis.")
  self.returnToStatue = returnTo(self.askToReturn)
  self.beginWards = ConditionalStep:new(self, self.returnToStatue, "Talk to Icthlarin by the Statue of Het.")
    :addStep(Logic.AND(self.inInstance, self.riftsStarted), self.waitForRift)
    :addStep(self.inInstance, self.agreeToBegin)
  self.stabiliseRifts = ConditionalStep:new(self, self.returnToStatue, "Stabilise the three unstable rifts around the Statue of Het.")
    :addStep(Logic.AND(self.inInstance, self.riftsStarted, self.riftAppeared), self.stabiliseRift)
    :addStep(Logic.AND(self.inInstance, self.riftsStarted), self.waitForRift)
    :addStep(self.inInstance, self.agreeToBegin)
  self.reportWards = ConditionalStep:new(self, self.returnToStatue, "Talk to Icthlarin once the rifts are stable.")
    :addStep(self.inInstance, self.talkAfterRifts)
  self.getEye = ConditionalStep
    :new(self, self.crossPalmTreeA, "Get the Eye of Het from the tomb behind the Statue of Het.")
    :addStep(self.inTomb, self.takeEye)
    :addStep(Logic.AND(self.onStatueIsland, self.statueNotRepaired), self.pryDoorRightClick) --if you don't have the thing repaired, it covers the whole hidden door clickbox
    :addStep(self.onStatueIsland, self.pryDoor)
    :addStep(self.inBeforeSecondPalmTree, self.crossPalmTreeB)
  self.returnWithEye = returnTo(self.giveEye, "Give the Eye of Het to Icthlarin at the entrance to Het's Oasis.")
  self.findEye = ConditionalStep:new(self, self.getEye):addStep(self.eye, self.returnWithEye)
end

function DuelArenaRemovalPart1:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.startQuest,
    [3] = self.startQuest,
    [5] = self.rubble,
    [10] = self.returnAfterRubble,
    [15] = self.closeRifts,
    [20] = self.returnAfterRifts,
    [25] = self.beginWards,
    [35] = self.stabiliseRifts,
    [40] = self.reportWards,
    [45] = self.findEye,
    [49] = self.returnWithEye,
  }
end

function DuelArenaRemovalPart1:getSkillRequirements() return self.skillReqs end

function DuelArenaRemovalPart1:getQuestRequirements()
  local reqs = QuestHelper.getQuestRequirements(self)
  reqs[#reqs + 1] = QuestRequirement:new("OZAN2", "Diamond in the Rough")
  return reqs
end

function DuelArenaRemovalPart1:getRecommendedItems() return self.itemRecs end

function DuelArenaRemovalPart1:getSections()
  return {
    Section:new("Earthquake aftermath", { self.startQuest }, nil, { self.ring }),
    Section:new("Clearing the rubble", { self.clearRubble, self.returnAfterRubble }, nil, { self.ring }),
    Section:new(
      "Closing the rifts",
      { self.closeRift1, self.closeRift2, self.closeRift3, self.closeStatueRift, self.returnAfterRifts },
      nil,
      { self.ring }
    ),
    Section:new(
      "Stabilise the rifts",
      { self.beginWards, self.stabiliseRifts, self.reportWards, self.getEye, self.returnWithEye },
      { self.oneSlot },
      { self.ring }
    ),
  }
end

function DuelArenaRemovalPart1:getRewards()
  return {
    Reward:item("Medium XP lamp"),
  }
end

return DuelArenaRemovalPart1
