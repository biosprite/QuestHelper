--[[To reset:
!setvar HAZEELCULTQUEST 0
!setvar HAZEELCULT 0
!setvar SEWERVALVES 0
!setvar HAZEELCULT_DEADDOG 0
!setvar HAZEELCULT_ALOMONECOMBAT 0
!setvar HAZEELCULT_COOKINGRANGE 0
!setvar CARNILLEANRISING 0

A completed Carnillean Rising stops the wardrobe cutscene on the Carnillean side, hence the CARNILLEANRISING reset.
Make sure to drop all items inbetween runs, some steps are tied to items
]]

local ConditionalStep = require("src/steps/conditional")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class HazeelCult: QuestHelper
local HazeelCult = QuestHelper:new("Hazeel Cult", "HAZEEL_CULT")

local ceril = id.NPC.SIR_CERIL_CARNILLEAN
local cerilLoc = wp(2565, 3268, 0)
local clivet = id.NPC.CLIVET_HAZEEL_CULTIST
local clivetLoc = wp(2567, 9680, 0)
local alomone = id.NPC.ALOMONE_HAZEEL_CULTIST
local alomoneFighting = id.NPC.HAZEELCULT_ALOMONE_MULTIFORCOMBAT
local alomoneLoc = wp(2610, 9671, 0)

local valve1 = id.Loc.SEWERVALVE1
local valve1Loc = wp(2562, 3247, 0)
local valve2 = id.Loc.SEWERVALVE2
local valve2Loc = wp(2572, 3263, 0)
local valve3 = id.Loc.SEWERVALVE3
local valve3Loc = wp(2585, 3245, 0)
local valve4 = id.Loc.SEWERVALVE4
local valve4Loc = wp(2597, 3263, 0)
local valve5 = id.Loc.SEWERVALVE5
local valve5Loc = wp(2611, 3242, 0)
local caveEntrance = id.Loc.HAZEELCULTCAVE
local caveEntranceLoc = wp(2585, 3233, 0)
local caveStairs = id.Loc.HAZEELCULTSTAIRS
local caveStairsLoc = wp(2570, 9683, 0)
local raft = id.Loc.HAZEELSEWERRAFT
local raftLoc = wp(2567, 9679, 0)
local raftBackLoc = wp(2606, 9693, 0)

local stairsUp = id.Loc.CARNI_MANSION_STAIRS_BOTTOM
local stairsUpLoc = wp(2568, 3267, 0)
local stairsDown = id.Loc.CARNI_MANSION_STAIRS_TOP
local stairsDownLoc = wp(2568, 3267, 1)
local trapdoor = id.Loc.AREA_ARDOUGNE_TRAPDOOR_OPEN
local trapdoorLoc = wp(2569, 3267, 0)
local basementLadder = id.Loc.AREA_ARDOUGNE_TRAPDOOR_LADDER_BASE
local basementLadderLoc = wp(2569, 9667, 0)
local cookingRange = id.Loc.CARNILLEANRANGE
local cookingRangeLoc = wp(2567, 9671, 0)
local crate = id.Loc.CARNILLEANCRATE
local crateLoc = wp(2572, 9668, 0)
local oddWall = id.Loc.CARNILLEANBOOKCASE
local oddWallLoc = wp(2566, 3274, 1)
local hiddenLadderUp = id.Loc.AREA_ARDOUGNE_LADDER_UP
local hiddenLadderUpLoc = wp(2565, 3275, 1)
local hiddenLadderDown = id.Loc.AREA_ARDOUGNE_LADDER_DOWN
local hiddenLadderDownLoc = wp(2565, 3275, 2)
local chest = id.Loc.CARNILLEANSHUTCHEST
local chestLoc = wp(2565, 3272, 2)
local wardrobeShut = id.Loc.HAZEELCBSHUT
local wardrobeOpen = id.Loc.HAZEELCBOPEN
local wardrobeLoc = wp(2572, 3267, 1)

function HazeelCult:setupZones()
  self.cave = Zone:new(wp(2565, 9680, 0), wp(2571, 9685, 0))
  self.hideout = Zone:new(wp(2597, 9665, 0), wp(2617, 9692, 0))
  self.basement = Zone:new(wp(2564, 9667, 0), wp(2574, 9672, 0))
  self.firstFloor = Zone:new(wp(2564, 3267, 1), wp(2576, 3275, 1))
  self.hiddenRoom = Zone:new(wp(2566, 3275, 1))
  self.attic = Zone:new(wp(2564, 3272, 2), wp(2567, 3275, 2))
end

function HazeelCult:setupRequirements()
  self.armour = ItemRequirement:new("Carnillean armour", id.Obj.CARNILLEAN_ARMOUR)
  self.poison = ItemRequirement:new("Poison", id.Obj.POISON)
  self.mark = ItemRequirement:new("Hazeel's mark", id.Obj.MARK_OF_HAZEEL)
  self.markReceived = Logic.ONCEOR(self.mark) --the mark is purely cosmetic, so if you lose it, ohwell
  self.chestKey = ItemRequirement:new("Chest key", id.Obj.CARNILLEANCHESTKEY)
  self.scroll = ItemRequirement:new("Hazeel scroll", id.Obj.HAZEEL_SCROLL)
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.inCave = ZoneRequirement:new(self.cave)
  self.inHideout = ZoneRequirement:new(self.hideout)
  self.inBasement = ZoneRequirement:new(self.basement)
  self.inFirstFloor = ZoneRequirement:new(self.firstFloor)
  self.inHiddenRoom = ZoneRequirement:new(self.hiddenRoom)
  self.inAttic = ZoneRequirement:new(self.attic)

  self.cultSide = VarRequirement:new("HAZEELCULT", 1)
  self.valve1Turned = VarRequirement:new("SEWERVALVES1", 1)
  self.valve2Turned = VarRequirement:new("SEWERVALVES2", 1)
  self.valve3Turned = VarRequirement:new("SEWERVALVES3", 1)
  self.valve4Turned = VarRequirement:new("SEWERVALVES4", 1)
  self.valve5Turned = VarRequirement:new("SEWERVALVES5", 1)
  self.valvesTurned = Logic.AND(self.valve1Turned, self.valve2Turned, self.valve3Turned, self.valve4Turned, self.valve5Turned)
  self.alomoneAttacking = VarRequirement:new("HAZEELCULT_ALOMONECOMBAT", 1)
  self.armourOnGround = GroundItemRequirement:new(id.Obj.CARNILLEAN_ARMOUR)
  self.wardrobeIsOpen = LocRequirement:new(nil, wardrobeOpen)
end

function HazeelCult:setupSteps()
  self.talkToCeril = NpcStep:new(self, "Talk to Ceril Carnillean in his house, just south of Ardougne Castle.", ceril, cerilLoc)
    :addDialogStep("What's wrong?", "Accept quest")
  self.talkToClivet = NpcStep:new(
    self,
    "Talk to Clivet. Choose:<br>Carnillean side:<br>I will never help you.<br>Cultist side:<br>So, what would I have to do?",
    clivet,
    clivetLoc,
    self.freeSlot
  ):addDialogStep("What do you mean?", "I will never help you.", "So, what would I have to do?", "Okay, count me in.")
  self.talkToAlomone = NpcStep:new(self, "Talk to Alomone, to the south.", alomone, alomoneLoc)
  self.killAlomone = NpcStep:new(self, "Kill Alomone.", alomoneFighting, alomoneLoc)
  self.giveArmour = NpcStep:new(self, "Give the armour to Ceril Carnillean.", ceril, cerilLoc, self.armour)
  self.getPoisonBack = NpcStep:new(self, "Talk to Clivet for a new bottle of poison.", clivet, clivetLoc, self.freeSlot)
  self.getMark = NpcStep:new(self, "Talk to Clivet.", clivet, clivetLoc, self.freeSlot)
  self.giveScroll = NpcStep:new(self, "Give the Hazeel scroll to Alomone.", alomone, alomoneLoc, self.scroll)

  self.turnValve1 =
    LocStep:parent(self, "Right-click and turn the sewer valve west of the clock tower, across the bridge.", valve1, valve1Loc)
  self.turnValve2 = LocStep:parent(self, "Right-click and turn the sewer valve behind the Carnilleans' house.", valve2, valve2Loc)
  self.turnValve3 = LocStep:parent(self, "Right-click and turn the sewer valve east of the clock tower.", valve3, valve3Loc)
  self.turnValve4 = LocStep:parent(self, "Right-click and turn the sewer valve south of the zoo's penguin enclosure.", valve4, valve4Loc)
  self.turnValve5 =
    LocStep:parent(self, "Right-click and turn the sewer valve near Brother Cedric, south-east of the zoo.", valve5, valve5Loc)
  self.enterCave = LocStep:new(self, "Enter the cave entrance just south-east of the clock tower.", caveEntrance, caveEntranceLoc)
  self.leaveCave = LocStep:new(self, "Climb the stairs.", caveStairs, caveStairsLoc)
  self.boardRaft = LocStep:new(self, "Board the raft.", raft, raftLoc):addCoords(raftLoc)
  self.boardRaftBack = LocStep:new(self, "Board the raft back to the cave entrance.", raft, raftBackLoc):addCoords(raftBackLoc)
  self.climbStairs = LocStep:new(self, "Go upstairs.", stairsUp, stairsUpLoc)
  self.climbDownStairs = LocStep:new(self, "Climb down the stairs.", stairsDown, stairsDownLoc)
  self.enterBasement = LocStep
    :new(self, "Climb down the ladder in the Carnilleans' house, just south of Ardougne Castle.", trapdoor, trapdoorLoc)
    :addCoords(trapdoorLoc)
  self.leaveBasement = LocStep:new(self, "Climb up the ladder.", basementLadder, basementLadderLoc)
  self.usePoison = LocStep:parent(self, "Use the poison on the range.", cookingRange, cookingRangeLoc):addIcon(id.Obj.POISON)
  self.searchCrate = LocStep:new(self, "Search the crates for a chest key.", crate, crateLoc, self.freeSlot)
  self.knockOnWall = LocStep:new(self, "Knock on the odd wall on the north side of the north-west room.", oddWall, oddWallLoc)
  self.leaveHiddenRoom = LocStep:new(self, "Knock on the wall to leave the hidden room.", oddWall, oddWallLoc)
  self.climbHiddenLadder = LocStep:new(self, "Climb up the ladder.", hiddenLadderUp, hiddenLadderUpLoc)
  self.leaveAttic = LocStep:new(self, "Climb down the ladder.", hiddenLadderDown, hiddenLadderDownLoc)
  self.openChest = LocStep:new(self, "Open the chest.", chest, chestLoc, self.chestKey, self.freeSlot)
  self.openWardrobe = LocStep:new(self, "Open the wardrobe in the eastern room.", wardrobeShut, wardrobeLoc)
  self.searchWardrobe = LocStep:new(self, "Search the wardrobe.", wardrobeOpen, wardrobeLoc)

  self.pickUpArmour = ObjStep:new(self, "Pick up the Carnillean armour.", id.Obj.CARNILLEAN_ARMOUR, nil, self.freeSlot)

  self.turnTheValves = ConditionalStep:new(self, self.turnValve5)
    :addStep(self.inCave, self.leaveCave)
    :addStep(Logic.NOT(self.valve2Turned), self.turnValve2)
    :addStep(Logic.NOT(self.valve1Turned), self.turnValve1)
    :addStep(Logic.NOT(self.valve3Turned), self.turnValve3)
    :addStep(Logic.NOT(self.valve4Turned), self.turnValve4)
  self.reachHideout = PuzzleWrapperStep:new(
    self,
    ConditionalStep:new(self, self.enterCave)
      :addStep(Logic.AND(self.inCave, self.valvesTurned), self.boardRaft)
      :addStep(Logic.NOT(self.valvesTurned), self.turnTheValves),
    "Find a way to reach the cult's hideout."
  )

  local function toHideout(step, text)
    return ConditionalStep:new(self, self.reachHideout, text):addStep(self.inHideout, step):addStep(self.inBasement, self.leaveBasement)
  end
  self.chooseSide = PuzzleWrapperStep:new(
    self,
    ConditionalStep:new(self, self.enterCave, "Turn the sewer valves, then talk to Clivet in the cave and choose a side.")
      :addStep(Logic.AND(self.inCave, self.valvesTurned), self.talkToClivet)
      :addStep(Logic.NOT(self.valvesTurned), self.turnTheValves),
    ConditionalStep:new(self, self.enterCave, "Talk to Clivet in the cave and choose a side."):addStep(self.inCave, self.talkToClivet)
  )

  self.fightAlomone = ConditionalStep:new(self, self.talkToAlomone):addStep(self.alomoneAttacking, self.killAlomone)
  self.confrontAlomone = toHideout(self.fightAlomone, "Confront Alomone in the cult's hideout.")
  self.getArmour = toHideout(
    ConditionalStep:new(self, self.fightAlomone):addStep(self.armourOnGround, self.pickUpArmour),
    "Pick up the armour Alomone drops."
  )
  self.returnArmour = ConditionalStep:new(self, self.giveArmour, "Return the armour to Ceril Carnillean.")
    :addStep(Logic.NOT(self.armour), self.getArmour)
    :addStep(self.inHideout, self.boardRaftBack)
    :addStep(self.inCave, self.leaveCave)
  self.findEvidence = ConditionalStep:new(self, self.climbStairs, "Find evidence against Butler Jones upstairs.")
    :addStep(Logic.AND(self.inFirstFloor, self.wardrobeIsOpen), self.searchWardrobe)
    :addStep(self.inFirstFloor, self.openWardrobe)

  self.poisonTheFood = ConditionalStep:new(self, self.enterBasement, "Poison the Carnilleans' food in the basement.")
    :addStep(
      Logic.NOT(self.poison),
      ConditionalStep:new(self, self.enterCave):addStep(self.inCave, self.getPoisonBack):addStep(self.inBasement, self.leaveBasement)
    )
    :addStep(self.inBasement, self.usePoison)
    :addStep(self.inCave, self.leaveCave)
  self.getTheMark = ConditionalStep:new(self, self.enterCave, "Report back to Clivet.")
    :addStep(self.inCave, self.getMark)
    :addStep(self.inBasement, self.leaveBasement)
  self.meetAlomone = toHideout(self.talkToAlomone, "Meet Alomone in the cult's hideout.")
  self.reportBack = ConditionalStep:new(self, self.meetAlomone):addStep(Logic.NOT(self.markReceived), self.getTheMark)
  self.findKey = ConditionalStep:new(self, self.enterBasement, "Search the basement crates for a chest key.")
    :addStep(self.inBasement, self.searchCrate)
    :addStep(self.inHideout, self.boardRaftBack)
    :addStep(self.inCave, self.leaveCave)
  self.getScroll = ConditionalStep:new(self, self.climbStairs, "Find the Hazeel scroll behind the odd wall upstairs.")
    :addStep(Logic.NOT(self.chestKey), self.findKey)
    :addStep(self.inAttic, self.openChest)
    :addStep(self.inHiddenRoom, self.climbHiddenLadder)
    :addStep(self.inFirstFloor, self.knockOnWall)
    :addStep(self.inBasement, self.leaveBasement)
    :addStep(self.inHideout, self.boardRaftBack)
    :addStep(self.inCave, self.leaveCave)
  self.reviveHazeel = ConditionalStep:new(self, toHideout(self.giveScroll), "Take the scroll to Alomone.")
    :addStep(Logic.NOT(self.scroll), self.getScroll)
    :addStep(self.inAttic, self.leaveAttic)
    :addStep(self.inHiddenRoom, self.leaveHiddenRoom)
    :addStep(self.inFirstFloor, self.climbDownStairs)

  self.confrontOrPoison = ConditionalStep:new(self, self.confrontAlomone):addStep(self.cultSide, self.poisonTheFood)
  self.armourOrScroll = ConditionalStep:new(self, self.returnArmour):addStep(self.cultSide, self.getScroll)
  self.evidenceOrRevival = ConditionalStep:new(self, self.findEvidence):addStep(self.cultSide, self.reviveHazeel)
end

function HazeelCult:loadSteps()
  local steps = {}
  steps[0] = self.talkToCeril
  steps[2] = self.chooseSide
  steps[3] = self.chooseSide --technically, the convo just continues, you get poison and auto-increments to 4
  steps[4] = self.confrontOrPoison
  steps[5] = self.reportBack
  steps[6] = self.armourOrScroll
  steps[7] = self.evidenceOrRevival
  return steps
end

function HazeelCult:getCombatRequirements()
  return {
    Combat:new("Alomone (Carnillean side)", alomoneFighting, 9),
  }
end

function HazeelCult:getSections()
  return {
    Section:new("Starting out", { self.talkToCeril, self.chooseSide }),
    Section:new("Carnillean's Side", { self.confrontAlomone, self.getArmour, self.returnArmour, self.findEvidence }),
    Section:new("The Cult's Side", {
      self.poisonTheFood,
      self.getTheMark,
      self.meetAlomone,
      self.findKey,
      self.getScroll,
      self.reviveHazeel,
    }),
  }
end

function HazeelCult:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.THIEVING, 1500),
    Reward:new("Can talk to Historian Minas at the Varrock Museum to receive 5 Kudos"),
    Reward:new("Carnillean side:"),
    Reward:item("Coins", 2005, id.Obj.COINS),
    Reward:item("Carnillean armour", 1, id.Obj.CARNILLEAN_ARMOUR),
    Reward:new("Cult side:"),
    Reward:item("Coins", 2000, id.Obj.COINS),
    Reward:item("Hazeel's mark", 1, id.Obj.MARK_OF_HAZEEL),
  }
end

return HazeelCult
