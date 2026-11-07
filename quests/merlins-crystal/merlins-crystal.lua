--[[To reset:
!setvar ARTHUR 0
!setvar MERLINSCRYSTAL_CANDLE 0
!setvar MERLINSCRYSTAL_BEE 0
!setvar MERLINSCRYSTAL_ALTAR 0
!setvar GRAIL 0
!setvar GRAIL_KILLEDBLACKKNIGHTTITAN 0
!setvar GRAIL_HADNAPKIN 0
!setvar HOLYGRAIL_ALREADY_COMPLETED 0
!setvar KR_VARP1 0
!setvar KR_VARP2 0
!setvar KR_VARP3 0
!setvar KR_ALREADY_COMPLETED 0
!setvar TOOLBELT_INSECT_REPELLENT 0

Holy Grail and King's Ransom need Merlin's Crystal, so they're reset too (a finished King's Ransom makes Arthur skip the quest start).
make sure you don't have an excalibur in the bank or the lady of the lake step won't work.
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local ShopStep = require("src/steps/shop")
local Step = require("src/steps/step")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class MerlinsCrystal: QuestHelper
local MerlinsCrystal = QuestHelper:new("Merlin's Crystal", "MERLINS_CRYSTAL")

local arthur = { id.NPC.KING_ARTHUR, id.NPC.KR_MULTI_KING_ARTHUR }
local arthurLoc = wp(2766, 3511, 0)
local gawain = id.NPC.SIR_GAWAIN
local gawainLoc = wp(2765, 3504, 0)
local lancelot = id.NPC.SIR_LANCELOT
local lancelotLoc = wp(2761, 3514, 1)
local mordred = id.NPC.SIR_MORDRED
local mordredLoc = wp(2770, 3403, 2)
local morgan = id.NPC.MORGAN_LE_FAYE
local bat = id.NPC.BAT
local batLoc = wp(2762, 3401, 0)
local candleMaker = id.NPC.CANDLE_MAKER
local candleMakerLoc = wp(2795, 3428, 0)
local beekeeper = id.NPC.RAME_BEEKEEPER
local beekeeperLoc = wp(2762, 3448, 0)
local lady = id.NPC.LADYOFTHELAKE
local ladyLoc = wp(2925, 3404, 0)
local wydin = id.NPC.WYDIN
local wydinLoc = wp(3016, 3204, 0)

local camelotStairs = id.Loc.KR_CAM_WOODENSTAIRS
local camelotStairsLoc = wp(2750, 3509, 0)
local camelotGates = { id.Loc.KR_CAMELOT_METALGATECLOSEDL, id.Loc.KR_CAMELOT_METALGATECLOSEDR }
local camelotGatesLoc = wp(2757, 3482, 0)
local towerLadder = id.Loc.KR_CAM_LADDER
local towerLadderLoc = wp(2769, 3493, 0)
local towerLadderUpperLoc = wp(2767, 3491, 1)
local towerLadderDown = id.Loc.KR_CAM_LADDERTOP
local towerLadderDownLoc = wp(2767, 3491, 2)
local towerLadderDownLowerLoc = wp(2769, 3493, 1)
local crystal = id.Loc.MERLINS_CRYSTAL
local crystalLoc = wp(2767, 3493, 2)
local crate = id.Loc.MERLINCRATE_EMPTY
local crateLoc = wp(2792, 3427, 0)
local keepStairs = id.Loc.KR_STAIRS
local keepStairsLoc = wp(2769, 3404, 0)
local keepStairsUpperLoc = wp(2769, 3398, 1)
local keepStairsDown = id.Loc.KR_STAIRSTOP
local keepStairsDownLoc = wp(2769, 3399, 2)
local keepStairsDownLowerLoc = wp(2769, 3405, 1)
local keepDoors = { id.Loc.LEFAYEUNOPENABLEDOORL, id.Loc.LEFAYEUNOPENABLEDOORR }
local keepDoorsLoc = wp(2763, 3402, 0)
local beehive = id.Loc.HUMAN_FARM_BEEHIVE_V1
local beehiveLoc = wp(2762, 3440, 0)
local jewellersDoor = id.Loc.JEWELLERSDOOR
local jewellersDoorLoc = wp(3016, 3246, 0)
local altar = id.Loc.THRANTAXALTAR
local altarLoc = wp(3259, 3381, 0)
local bucketLoc = wp(2766, 3441, 0)
local starLoc = wp(2780, 3515, 0)

function MerlinsCrystal:setupZones()
  self.camelotGrounds = Zone:new(wp(2744, 3483, 0), wp(2773, 3517, 0))
  self.ritualArea = Zone:new(wp(2774, 3512, 0), wp(2783, 3517, 0))
  self.star = Zone:new(starLoc)
  self.camelotFirstFloor = Zone:new(wp(2746, 3490, 1), wp(2770, 3517, 1))
  self.towerTop = Zone:new(wp(2765, 3490, 2), wp(2770, 3495, 2))
  self.crate = Zone:new(wp(2778, 9839, 0))
  self.keepGround = Zone:new(wp(2764, 3395, 0), wp(2780, 3409, 0))
  self.keepFirstFloor = Zone:new(wp(2763, 3395, 1), wp(2775, 3409, 1))
  self.keepSecondFloor = Zone:new(wp(2765, 3399, 2), wp(2774, 3404, 2))
end

function MerlinsCrystal:setupRequirements()
  self.batBones = ItemRequirement:new("Bat bones", id.Obj.BAT_BONES)
  self.bucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY)
  self.repellent =
    ItemRequirement:new("Insect repellent", id.Obj.INSECT_REPELLENT):includeToolBelt("TOOLBELT_INSECT_REPELLENT"):setObtainableDuringQuest()
  self.repellentInPack = ItemRequirement:new("Insect repellent", id.Obj.INSECT_REPELLENT)
  self.repellentOnBelt = VarRequirement:new("TOOLBELT_INSECT_REPELLENT", 1)
  self.wax = ItemRequirement:new("Bucket of wax", id.Obj.BUCKET_WAX)
  self.unlitCandle = ItemRequirement:new("Black candle", id.Obj.UNLIT_BLACK_CANDLE)
  self.litCandle = ItemRequirement:new("Lit black candle", id.Obj.LIT_BLACK_CANDLE)
  self.blackCandle = ItemRequirement:new("Black candle", { id.Obj.UNLIT_BLACK_CANDLE, id.Obj.LIT_BLACK_CANDLE })
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 24):includeMoneyPouch()
  self.bread = ItemRequirement:new("Bread", id.Obj.BREAD):setObtainableDuringQuest()
  self.excalibur = ItemRequirement:new("Excalibur", id.Obj.EXCALIBUR)
  self.combatGear = Requirement:new("Combat gear")
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.inCamelotGrounds = ZoneRequirement:new(self.camelotGrounds)
  self.inRitualArea = ZoneRequirement:new(self.ritualArea)
  self.inCamelotFirstFloor = ZoneRequirement:new(self.camelotFirstFloor)
  self.inTowerTop = ZoneRequirement:new(self.towerTop)
  self.inCrate = ZoneRequirement:new(self.crate)
  self.inKeepGround = ZoneRequirement:new(self.keepGround)
  self.inKeepFirstFloor = ZoneRequirement:new(self.keepFirstFloor)
  self.inKeepSecondFloor = ZoneRequirement:new(self.keepSecondFloor)

  self.morganHere = NpcRequirement:new("Morgan popped out", morgan)
  --TODO: if the engine supports isOwner property for ground items, use it for bonesOnGround instead of just checking if they exist to avoid Ironmen not being able to pick up someone elses bones
  self.bonesOnGround = GroundItemRequirement:new(id.Obj.BAT_BONES)
  self.shopOpen = WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false)
  self.altarRead = VarRequirement:new("MERLINSCRYSTAL_ALTAR", 1)
  self.candleAsked = VarRequirement:new("MERLINSCRYSTAL_CANDLE", 1)
  self.hiveSprayed = VarRequirement:new("MERLINSCRYSTAL_BEE", 1)
  self.talkedToLady = DialogRequirement:new("upstairs room of the jeweller", true, true)

  self.itemReqs = {
    self.batBones:copy():setObtainableDuringQuest(),
    self.bucket:copy():setObtainableDuringQuest(),
    self.repellent,
    self.bread,
    self.coins,
  }
  self.itemRecs = { self.combatGear }
end

function MerlinsCrystal:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to King Arthur in Camelot, east of Seers Village.", arthur, arthurLoc)
    :addDialogStep("I'm looking for a quest.", "Accept quest")
  self.talkToGawain = NpcStep:new(self, "Talk to Sir Gawain.", gawain, gawainLoc):addDialogStep("Do you know how Merlin got trapped?")
  self.talkToLancelot = NpcStep:new(self, "Talk to Sir Lancelot.", lancelot, lancelotLoc)
    :addDialogStep("Any ideas on how to get into Morgan Le Faye's stronghold?")
  self.attackMordred = NpcStep:new(self, "Defeat Sir Mordred. Try to not use DoT or familiars.", mordred, mordredLoc)
  self.talkToMorgan = NpcStep:new(self, "Talk to Morgan Le Faye.", morgan, mordredLoc)
    :addDialogStep("Tell me how to untrap Merlin and I might.")
  self.killBat = NpcStep:new(self, "Kill a giant bat just west of the keep.", bat, batLoc)
  self.askForCandle = NpcStep:new(self, "Ask the candle-maker in Catherby for a black candle.", candleMaker, candleMakerLoc)
    :addDialogStep("Have you got any black candles?")
  self.talkToBeekeeper = NpcStep:new(
    self,
    "Talk to the beekeeper at the beehives north-west of Catherby for some insect repellent.",
    beekeeper,
    beekeeperLoc,
    self.freeSlot
  )
  self.giveWax = NpcStep:new(self, "Give the bucket of wax to the candle-maker.", candleMaker, candleMakerLoc, self.wax)
  self.talkToLady = NpcStep:new(self, "Make your way to Taverley and talk to the Lady of the Lake. At the lake.", lady, ladyLoc)
    :addDialogStep("I seek the sword Excalibur.")
  self.tradeWydin = NpcStep:new(
    self,
    "Trade Wydin for a loaf of bread, just south of the Port Sarim lodestone.",
    wydin,
    wydinLoc,
    self.coins,
    self.freeSlot
  )
  self.talkToArthur = NpcStep:new(self, "Talk to King Arthur.", arthur, arthurLoc)

  self.climbCamelotStairs = LocStep:new(self, "Go upstairs in Camelot.", camelotStairs, camelotStairsLoc)
  --felt like people might try to walk directly there and get stuck, so I added the gate step for the ritual site.
  self.enterCamelot = LocStep:new(self, "Go through the gates of Camelot.", camelotGates, camelotGatesLoc)
  self.enterCamelotForQuest = LocStep:new(self, "Go through the gates of Camelot.", camelotGates, camelotGatesLoc)
  self.enterCamelotForArthur = LocStep:new(self, "Go through the gates of Camelot.", camelotGates, camelotGatesLoc)
  self.climbTowerLadder = LocStep:new(self, "Climb the ladder in the south-east corner of the castle.", towerLadder, towerLadderLoc)
    :addCoords(towerLadderLoc)
  self.climbTowerLadderUpper = LocStep:new(self, "Climb the ladder.", towerLadder, towerLadderUpperLoc):addCoords(towerLadderUpperLoc)
  self.leaveTowerTop = LocStep:new(self, "Climb down the ladder.", towerLadderDown, towerLadderDownLoc):addCoords(towerLadderDownLoc)
  self.leaveTower = LocStep:new(self, "Climb down the ladder.", towerLadderDown, towerLadderDownLowerLoc):addCoords(towerLadderDownLowerLoc)
  self.smashCrystal = LocStep:parent(self, "Smash the giant crystal.", crystal, crystalLoc, self.excalibur)
  self.hideInCrate = LocStep:new(self, "Make your way to Catherby and hide in the crate west of the candle-maker.", crate, crateLoc)
    :addRecommended(self.combatGear)
    :addDialogStep("Yes.")
  self.climbKeepStairs = LocStep:new(self, "Go upstairs.", keepStairs, keepStairsLoc):addCoords(keepStairsLoc)
  self.climbKeepStairsUpper = LocStep:new(self, "Go upstairs.", keepStairs, keepStairsUpperLoc):addCoords(keepStairsUpperLoc)
  self.leaveKeepSecondFloor = LocStep:new(self, "Go downstairs.", keepStairsDown, keepStairsDownLoc):addCoords(keepStairsDownLoc)
  self.leaveKeepFirstFloor = LocStep:new(self, "Go downstairs.", keepStairsDown, keepStairsDownLowerLoc):addCoords(keepStairsDownLowerLoc)
  self.openKeepDoors = LocStep:new(self, "Leave the keep through the large doors on the west side.", keepDoors, keepDoorsLoc)
  self.sprayHive = LocStep:new(self, "Take from a beehive to spray it with your insect repellent.", beehive, beehiveLoc, self.bucket)
  self.takeWax = LocStep:new(self, "Take from the beehive again to fill your bucket with wax.", beehive, beehiveLoc, self.bucket)
  self.openJewellersDoor = LocStep:new(self, "Open the door to the jewellers shop in Port Sarim.", jewellersDoor, jewellersDoorLoc)
    :addDialogStep("Yes certainly.")
  self.checkAltar =
    LocStep:new(self, "Right-click Check the chaos altar in the Temple of Zamorak, south of Varrock east bank.", altar, altarLoc)

  self.pickUpBones = ObjStep:new(self, "Pick up the bat bones.", id.Obj.BAT_BONES, nil, self.freeSlot)
  self.pickUpBucket = ObjStep:new(self, "Pick up the bucket by the beehives.", id.Obj.BUCKET_EMPTY, bucketLoc, self.freeSlot)

  self.buyBread = ShopStep:new(self, "Buy a loaf of bread.", id.Obj.BREAD, wydinLoc, self.coins, self.freeSlot)

  self.goToGazebo = DetailedStep:new(self, "Go to the gazebo in the north-east corner of the castle grounds.", starLoc)
    :addHighlightZones(self.star)
  self.dropBones =
    DetailedStep
      :new(self, "Stand on the star and DROP the bat bones (don't bury them).", starLoc, self.batBones:copy():setHighlightInInventory())
      :addHighlightZones(self.star)
      :addDialogStep("Snarthon Candtrick Termanto")
  self.dropBonesHint = DetailedStep:new(
    self,
    "Stand on the star, DROP the bat bones (don't bury them) and say the words from the chaos altar.",
    starLoc,
    self.batBones:copy():setHighlightInInventory()
  ):addHighlightZones(self.star)
  self.bindThrantax = PuzzleWrapperStep:new(self, self.dropBones, self.dropBonesHint)

  self.rideCrate = Step:new(self, "Go through the dialog. If you clicked away, climb out and hide in it again."):addDialogStep("Yes.")
  self.addRepellentToBelt =
    Step:new(self, "Right-click the insect repellent and add it to your tool belt.", self.repellentInPack:copy():setHighlightInInventory())
  self.lightCandle = Step:new(self, "Light the black candle.", self.unlitCandle:copy():setHighlightInInventory())

  self.beginQuest = ConditionalStep:new(self, self.enterCamelotForQuest):addStep(self.inCamelotGrounds, self.startQuest)
  self.startQuest:addSubSteps(self.enterCamelotForQuest)
  self.askLancelot = ConditionalStep:new(self, self.climbCamelotStairs, "Talk to Sir Lancelot upstairs.")
    :addStep(self.inCamelotFirstFloor, self.talkToLancelot)
  self.enterTheKeep = ConditionalStep:new(self, self.hideInCrate)
    :addStep(self.morganHere, self.talkToMorgan)
    :addStep(self.inKeepSecondFloor, self.attackMordred)
    :addStep(self.inKeepFirstFloor, self.climbKeepStairsUpper)
    :addStep(self.inKeepGround, self.climbKeepStairs)
    :addStep(self.inCrate, self.rideCrate)
  self.hideInCrate:addSubSteps(self.rideCrate)
  self.attackMordred:addSubSteps(self.climbKeepStairs, self.climbKeepStairsUpper, self.talkToMorgan)

  local needsBones = Logic.NOT(self.batBones)
  local needsCandle = Logic.NOT(self.blackCandle)
  local needsExcalibur = Logic.NOT(self.excalibur)
  self.prepareRitual = ConditionalStep
    :new(self, self.enterCamelot)
    :addStep(Logic.AND(needsBones, self.inKeepSecondFloor), self.leaveKeepSecondFloor)
    :addStep(Logic.AND(needsBones, self.inKeepFirstFloor), self.leaveKeepFirstFloor)
    :addStep(Logic.AND(needsBones, self.inKeepGround), self.openKeepDoors)
    :addStep(Logic.AND(needsBones, self.bonesOnGround), self.pickUpBones)
    :addStep(needsBones, self.killBat)
    :addStep(Logic.AND(needsCandle, self.wax, self.candleAsked), self.giveWax)
    :addStep(Logic.AND(needsCandle, self.wax), self.askForCandle)
    :addStep(Logic.AND(needsCandle, self.bucket, self.hiveSprayed), self.takeWax)
    :addStep(Logic.AND(needsCandle, self.bucket, self.repellentOnBelt), self.sprayHive)
    :addStep(Logic.AND(needsCandle, self.bucket, self.repellentInPack), self.addRepellentToBelt) --rather than deal with different steps for 'on toolbelt vs not', just make everyone put it on toolbelt
    :addStep(Logic.AND(needsCandle, self.bucket), self.talkToBeekeeper)
    :addStep(needsCandle, self.pickUpBucket)
    :addStep(Logic.AND(needsExcalibur, self.talkedToLady, self.bread), self.openJewellersDoor)
    :addStep(Logic.AND(needsExcalibur, self.talkedToLady, self.shopOpen), self.buyBread)
    :addStep(Logic.AND(needsExcalibur, self.talkedToLady), self.tradeWydin)
    :addStep(needsExcalibur, self.talkToLady)
    :addStep(Logic.NOT(self.altarRead), self.checkAltar)
    :addStep(Logic.AND(self.inRitualArea, self.litCandle), self.bindThrantax)
    :addStep(self.inRitualArea, self.lightCandle)
    :addStep(self.inCamelotGrounds, self.goToGazebo)
  self.killBat:addSubSteps(self.leaveKeepSecondFloor, self.leaveKeepFirstFloor, self.openKeepDoors, self.pickUpBones)
  self.askForCandle:addSubSteps(
    self.pickUpBucket,
    self.talkToBeekeeper,
    self.addRepellentToBelt,
    self.sprayHive,
    self.takeWax,
    self.giveWax
  )
  self.talkToLady:addSubSteps(self.tradeWydin, self.buyBread, self.openJewellersDoor)
  self.lightCandle:addSubSteps(self.enterCamelot, self.goToGazebo)

  self.freeMerlin = ConditionalStep:new(self, self.enterCamelot, "Smash Merlin's crystal at the top of the south-east tower.")
    :addStep(Logic.AND(needsExcalibur, self.talkedToLady, self.bread), self.openJewellersDoor)
    :addStep(Logic.AND(needsExcalibur, self.talkedToLady, self.shopOpen), self.buyBread)
    :addStep(Logic.AND(needsExcalibur, self.talkedToLady), self.tradeWydin)
    :addStep(needsExcalibur, self.talkToLady)
    :addStep(self.inTowerTop, self.smashCrystal)
    :addStep(self.inCamelotFirstFloor, self.climbTowerLadderUpper)
    :addStep(Logic.OR(self.inCamelotGrounds, self.inRitualArea), self.climbTowerLadder)
  self.finishQuest = ConditionalStep:new(self, self.enterCamelotForArthur, "Tell King Arthur that Merlin is free.")
    :addStep(self.inTowerTop, self.leaveTowerTop)
    :addStep(self.inCamelotFirstFloor, self.leaveTower)
    :addStep(self.inCamelotGrounds, self.talkToArthur)
end

function MerlinsCrystal:loadSteps()
  local steps = {}
  steps[0] = self.beginQuest
  steps[1] = self.talkToGawain
  steps[2] = self.askLancelot
  steps[3] = self.enterTheKeep
  steps[4] = self.prepareRitual
  steps[5] = self.freeMerlin
  steps[6] = self.finishQuest
  return steps
end

function MerlinsCrystal:getCombatRequirements()
  return {
    Combat:new("Sir Mordred", mordred, 23),
    Combat:new("Thrantax the Mighty (only if you say the wrong words)", id.NPC.THRANTAX, 70),
  }
end

function MerlinsCrystal:getRequiredItems() return self.itemReqs end

function MerlinsCrystal:getRecommendedItems() return self.itemRecs end

function MerlinsCrystal:getSections()
  return {
    Section:new("Getting started", { self.startQuest, self.talkToGawain, self.askLancelot }),
    Section:new("Keep Le Faye", { self.hideInCrate, self.attackMordred }),
    Section:new("Preparing the ritual", { self.killBat, self.askForCandle, self.talkToLady, self.checkAltar }),
    Section:new("Freeing Merlin", { self.lightCandle, self.bindThrantax, self.freeMerlin, self.finishQuest }),
  }
end

function MerlinsCrystal:getRewards()
  return {
    Reward:questPoints(6),
    Reward:item("Excalibur", 1, id.Obj.EXCALIBUR),
    Reward:new("Can talk to Historian Minas at the Varrock Museum to receive 5 Kudos and a 1,000 XP antique lamp"),
  }
end

return MerlinsCrystal
