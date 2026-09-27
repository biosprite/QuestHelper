local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class HolyGrail: QuestHelper
local HolyGrail = QuestHelper:new("Holy Grail", "HOLY_GRAIL")

---@return nil
function HolyGrail:setupZones()
  self.merlinRoom = Zone:new(wp(2765, 3496, 1), wp(2768, 3505, 1))
  self.camelotUpstairs = Zone:new(wp(2748, 3496, 1), wp(2768, 3517, 1))
  self.entrana = Zone:new(wp(2794, 3327, 0), wp(2878, 3393, 0))
  self.manorFront = Zone:new(wp(3100, 3347, 0), wp(3116, 3353, 0))
  self.manorGround = Zone:new(wp(3097, 3354, 0), wp(3119, 3373, 0))
  self.manorFirst = Zone:new(wp(3098, 3354, 1), wp(3118, 3373, 1))
  self.manorSecond = Zone:new(wp(3104, 3362, 2), wp(3112, 3370, 2))
  self.whistleRoom = Zone:new(wp(3104, 3357, 2), wp(3112, 3361, 2))
  self.whistleTower = Zone:new(wp(2740, 3234, 0), wp(2743, 3237, 0))
  self.fisherWest = Zone:new(wp(2752, 4671, 0), wp(2791, 4734, 0))
  self.fisherEast = Zone:new(wp(2791, 4688, 0), wp(2808, 4707, 0))
  self.fisherNorth = Zone:new(wp(2781, 4707, 0), wp(2798, 4710, 0))
  self.brokenCastle = Zone:new(wp(2756, 4675, 0), wp(2780, 4692, 0))
  self.brokenCastleFirst = Zone:new(wp(2756, 4675, 1), wp(2771, 4692, 1))
  self.restoredRealm = Zone:new(wp(2625, 4672, 0), wp(2683, 4733, 0))
  self.restoredCastle = Zone:new(wp(2628, 4675, 0), wp(2652, 4692, 0))
  self.restoredFirst = Zone:new(wp(2646, 4681, 1), wp(2652, 4687, 1))
  self.restoredWestFirst = Zone:new(wp(2628, 4675, 1), wp(2645, 4692, 1))
  self.restoredWestSecond = Zone:new(wp(2628, 4675, 2), wp(2645, 4692, 2))
  self.grailRoom = Zone:new(wp(2647, 4682, 2), wp(2651, 4686, 2))
end

---@return nil
function HolyGrail:setupRequirements()
  self.excalibur = ItemRequirement:new("Excalibur", id.Obj.EXCALIBUR, 1):includeWorn()
  self.magicWhistle2 = ItemRequirement:new("Magic whistles", id.Obj.MAGIC_WHISTLE, 2)
  self.holyTableNapkin = ItemRequirement:new("Holy table napkin", id.Obj.HOLY_TABLE_NAPKIN, 1)
  self.grailBell = ItemRequirement:new("Grail bell", id.Obj.GRAIL_BELL, 1)
  self.goldFeather = ItemRequirement:new("Magic gold feather", id.Obj.MAGIC_GOLDEN_FEATHER, 1)
  self.holyGrail = ItemRequirement:new("Holy Grail", id.Obj.HOLY_GRAIL, 1)
  self.magicWhistle = ItemRequirement:new("Magic Whistle", id.Obj.MAGIC_WHISTLE, 1)
  self.magicGoldenFeather = ItemRequirement:new("Magic gold feather", id.Obj.MAGIC_GOLDEN_FEATHER, 1)
  self.emptyInventorySpot = FreeInventorySlotRequirement:new(1):named("1 free inventory slot")
  self.coins60 = ItemRequirement:new("Coins", id.Obj.COINS, 60):includeMoneyPouch()
  self.food = Requirement:new("Food")
  self.combatEquipment = Requirement:new("Combat equipment")
  self.draynorTeleportTablet = Requirement:new("Draynor Teleport Tablet")
  self.coins30 = ItemRequirement:new("Coins", id.Obj.COINS, 30):includeMoneyPouch()
  self.antipoison = Requirement:new("Antipoison")
  self.talkedToFisherman = DialogRequirement:new("You must be blind then. There's ALWAYS bells there when I go to the castle.", true, true)
  self.inRestoredWestFirst = ZoneRequirement:new(self.restoredWestFirst)
  self.inRestoredWestSecond = ZoneRequirement:new(self.restoredWestSecond)
  self.itemReqs = { self.excalibur }
  self.itemRecs = { self.coins60, self.food, self.combatEquipment }
end

---@return nil
function HolyGrail:setupSteps()
  self.attackTitan = NpcStep:new(
    self,
    "Kill the Black Knight Titan with Excalibur. Melee is recommended as it has high Ranged and Magic defence. (You only need to deal the killing blow with excalibur!)",
    id.NPC.BLACK_KNIGHT_TITAN,
    wp(2791, 4722, 0),
    self.magicWhistle2,
    self.excalibur:copy():setHighlightInInventory(true)
  )
  self.blowWhistle1 = DetailedStep:new(
    self,
    "Blow a magic whistle inside the marked area beneath the tower.",
    wp(2742, 3236, 0),
    self.magicWhistle2:copy():setHighlightInInventory(true),
    self.excalibur
  ):addHighlightZones(self.whistleTower)
  self.blowWhistle2 = DetailedStep:new(
    self,
    "Blow a magic whistle inside the marked area beneath the tower.",
    wp(2742, 3236, 0),
    self.magicWhistle:copy():setHighlightInInventory(true)
  ):addHighlightZones(self.whistleTower)
  self.enterDraynorManor = LocStep:new(
    self,
    "Open the large door to enter Draynor Manor.",
    id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_DOOR_CLOSED,
    wp(3108, 3353, 0),
    self.holyTableNapkin
  )
    :addCoords({ wp(3108, 3353, 0) })
    :addDialogStep("Yes.")
  self.finishQuest =
    NpcStep:new(self, "Return to Camelot and give the Holy Grail to King Arthur.", id.NPC.KING_ARTHUR, wp(2763, 3513, 0), self.holyGrail)
  self.goGetExcalibur = DetailedStep:new(
    self,
    "Go retrieve Excalibur from your bank. If you do not own Excalibur, you can retrieve it from the Lady of the Lake in Taverley for 500 coins.",
    nil,
    self.magicWhistle2,
    self.excalibur
  )
  self.goToDraynorManor = DetailedStep:new(self, "Travel to Draynor Manor.", wp(3108, 3350, 0), self.holyTableNapkin)
  self.goToEntrana = NpcStep:new(
    self,
    "Head to Port Sarim and talk to a monk of Entrana for passage to Entrana. Bank all combat gear.",
    id.NPC.SHIPMONK1_C,
    wp(3048, 3236, 0)
  ):addDialogStep("Yes, okay, I'm ready to go.")
  self.goToTeleportLocation1 =
    DetailedStep
      :new(self, "Go to the tower on Karamja near gold mine west of Brimhaven.", wp(2742, 3236, 0), self.magicWhistle2, self.excalibur)
      :addDialogStep("I'd like to go to Brimhaven.")
      :addHighlightZones(self.whistleTower)
  self.goToTeleportLocation2 = DetailedStep:new(
    self,
    "Go to the tower on Karamja near gold mine west of Brimhaven.",
    wp(2742, 3236, 0),
    self.magicWhistle,
    self.magicGoldenFeather
  )
    :addDialogStep("I'd like to go to Brimhaven.")
    :addHighlightZones(self.whistleTower)
  self.goUpNewCastleLadder = LocStep:new(self, "Climb the ladder to the Holy Grail.", id.Loc.LADDER, wp(2651, 4684, 1))
    :addCoords({ wp(2651, 4684, 1) })
  self.goUpNewCastleStairs = LocStep
    :new(self, "Go up the eastern staircase to reach the Holy Grail.", id.Loc.SPIRALSTAIRS, wp(2648, 4683, 0))
    :addCoords({ wp(2648, 4683, 0) })
  self.goDownWestCastleSecond = LocStep:new(
    self,
    "Go down the western staircase. The Holy Grail is reached from the eastern side of the castle.",
    id.Loc.STAIRSTOP,
    wp(2640, 4683, 2)
  )
    :addCoords({ wp(2640, 4683, 2) })
    :setVisibleWhen(self.inRestoredWestSecond)
  self.goDownWestCastleFirst = LocStep:new(
    self,
    "Go down to the ground floor, then head to the eastern staircase for the Holy Grail.",
    id.Loc.SPIRALSTAIRSTOP,
    wp(2634, 4681, 1)
  )
    :addCoords({ wp(2634, 4681, 1) })
    :setVisibleWhen(self.inRestoredWestFirst)
  self.goUpStairsBrokenCastle = LocStep:new(self, "Go up the stairs inside of the castle.", id.Loc.SPIRALSTAIRS, wp(2761, 4680, 0))
    :addCoords({ wp(2761, 4680, 0) })
  self.goUpStairsCamelot = LocStep:new(self, "Go upstairs and talk to Merlin.", id.Loc.KR_CAM_WOODENSTAIRS, wp(2750, 3509, 0))
    :addCoords({ wp(2750, 3509, 0) })
  self.goUpStairsDraynor1 =
    LocStep:new(self, "Go up the stairs in Draynor Manor.", id.Loc.FAI_DRAYNOR_GRAND_STAIRS_END, wp(3107, 3362, 0), self.holyTableNapkin)
      :addCoords({ wp(3107, 3362, 0) })
  self.goUpStairsDraynor2 = LocStep:new(
    self,
    "Climb the ladder to the top floor of Draynor Manor.",
    id.Loc.FAI_DRAYNOR_LADDER_BOTTOM,
    wp(3105, 3363, 1),
    self.holyTableNapkin
  ):addCoords({ wp(3105, 3363, 1) })
  self.openFisherKingCastleDoor = LocStep:new(self, "Open the door to the castle and enter.", id.Loc.CASTLEDOUBLEDOORR, wp(2634, 4693, 0))
    :addCoords({ wp(2634, 4693, 0) })
  self.openMerlinDoor = LocStep:new(
    self,
    "Go through the door into Merlin's room on this floor.",
    { id.Loc.KR_CAM_POSHDOOR, id.Loc.KR_CAM_POSHDOOR_OPEN },
    wp(2764, 3503, 1)
  ):addCoords({ wp(2764, 3503, 1), wp(2765, 3503, 1) })
  self.openSack = LocStep:new(
    self,
    "Travel to the Goblin Village, north of Falador. Right click and open the sacks.",
    id.Loc.PERCY_SACKS,
    wp(2962, 3504, 0),
    self.magicWhistle2
  ):addDialogStep("Come with me, I shall make you a king.")
  self.openWhistleDoor = LocStep:new(
    self,
    "Open the door to the magic whistles.",
    { id.Loc.WHISTLEDOOR, id.Loc.WHISTLEDOOR_INACTIVE },
    wp(3106, 3361, 2),
    self.holyTableNapkin
  ):addCoords({ wp(3106, 3361, 2) })
  self.pickupBell = ObjStep:new(
    self,
    "Pickup the grail bell outside of the castle. If it's not there, return to the fisherman and finish the conversation.",
    id.Obj.GRAIL_BELL,
    wp(2762, 4694, 0),
    self.grailBell
  ):addDialogStep("Any idea how to get into the castle?")
  self.ringBell = DetailedStep:new(
    self,
    "Ring the grail bell while standing directly north of the broken castle wall (Where you picked up the bell)",
    wp(2762, 4694, 0),
    self.grailBell:copy():setHighlightInInventory(true)
  )
  self.ringBellHighlighted = DetailedStep:new(
    self,
    "Ring the grail bell while standing directly north of the broken castle wall (Where you picked up the bell)",
    wp(2762, 4694, 0),
    self.grailBell:copy():setHighlightInInventory(true)
  )
  self.takeGrail = ObjStep:new(self, "Pickup the Holy grail.", id.Obj.HOLY_GRAIL, wp(2649, 4684, 2), self.holyGrail)
  self.takeWhistles = ObjStep:new(self, "Pickup 2 Magic Whistles.", id.Obj.MAGIC_WHISTLE, wp(3107, 3359, 2), self.holyTableNapkin)
  self.talkToFisherKing = NpcStep:new(self, "Talk to The Fisher King.", id.NPC.FISHER_KING, wp(2764, 4692, 1))
    :addDialogStep("You don't look too well.")
  self.talkToFisherman = NpcStep:new(
    self,
    "Talk to the fisherman by the river. After talking to him walk West to the castle.",
    id.NPC.GRAIL_FISHERMAN,
    wp(2798, 4706, 0)
  ):addDialogStep("Any idea how to get into the castle?")
  self.talkToGalahad = NpcStep
    :new(self, "Talk to Galahad in his house west of McGrubor's Woods.", id.NPC.BROTHER_GALAHAD, wp(2612, 3475, 0))
    :addDialogStep("I will go searching.", "I seek an item from the realm of the Fisher King.")
  self.talkToHighPriest = NpcStep:new(self, "Talk to the High Priest on Entrana.", id.NPC.HIGH_PRIEST_OF_ENTRANA, wp(2851, 3348, 0))
    :addDialogStep("What can you tell me about this place?", "I will go searching.")
  self.talkToKingArthur2 =
    NpcStep:new(self, "Return to Camelot and talk to King Arthur.", id.NPC.KING_ARTHUR, wp(2763, 3513, 0), self.emptyInventorySpot)
  self.talkToMerlin = NpcStep:new(self, "Talk to Merlin in his room.", id.NPC.MERLIN, wp(2765, 3497, 1))
  self.startQuest = NpcStep:new(self, "Talk to King Arthur in Camelot Castle to start the quest.", id.NPC.KING_ARTHUR, wp(2763, 3513, 0))
    :addDialogStep("Tell me of this quest.", "Yes.")
  self.findMerlin = ConditionalStep:new(self, self.goUpStairsCamelot)
    :addStep(ZoneRequirement:new(self.merlinRoom), self.talkToMerlin)
    :addStep(ZoneRequirement:new(self.camelotUpstairs), self.openMerlinDoor)
  self.visitEntrana = ConditionalStep:new(self, self.goToEntrana):addStep(ZoneRequirement:new(self.entrana), self.talkToHighPriest)
  self.findFisherKing = ConditionalStep:new(self, self.talkToGalahad)
    :addStep(ZoneRequirement:new(self.brokenCastleFirst), self.talkToFisherKing)
    :addStep(ZoneRequirement:new(self.brokenCastle), self.goUpStairsBrokenCastle)
    :addStep(
      Logic.AND(
        self.grailBell,
        Logic.OR(ZoneRequirement:new(self.fisherWest), ZoneRequirement:new(self.fisherEast), ZoneRequirement:new(self.fisherNorth))
      ),
      self.ringBell
    )
    :addStep(
      Logic.AND(
        Logic.OR(ZoneRequirement:new(self.fisherWest), ZoneRequirement:new(self.fisherEast), ZoneRequirement:new(self.fisherNorth)),
        self.talkedToFisherman
      ),
      self.pickupBell
    )
    :addStep(
      Logic.OR(ZoneRequirement:new(self.fisherWest), ZoneRequirement:new(self.fisherEast), ZoneRequirement:new(self.fisherNorth)),
      self.talkToFisherman
    )
    :addStep(Logic.AND(self.excalibur, NpcRequirement:new("Black knight titan", id.NPC.BLACK_KNIGHT_TITAN)), self.attackTitan)
    :addStep(Logic.AND(self.magicWhistle2, self.excalibur, ZoneRequirement:new(self.whistleTower)), self.blowWhistle1)
    :addStep(Logic.AND(self.magicWhistle2, self.excalibur), self.goToTeleportLocation1)
    :addStep(self.magicWhistle2, self.goGetExcalibur)
    :addStep(Logic.AND(self.holyTableNapkin, ZoneRequirement:new(self.whistleRoom)), self.takeWhistles)
    :addStep(Logic.AND(self.holyTableNapkin, ZoneRequirement:new(self.manorSecond)), self.openWhistleDoor)
    :addStep(Logic.AND(self.holyTableNapkin, ZoneRequirement:new(self.manorFirst)), self.goUpStairsDraynor2)
    :addStep(Logic.AND(self.holyTableNapkin, ZoneRequirement:new(self.manorGround)), self.goUpStairsDraynor1)
    :addStep(Logic.AND(self.holyTableNapkin, ZoneRequirement:new(self.manorFront)), self.enterDraynorManor)
    :addStep(self.holyTableNapkin, self.goToDraynorManor)
  self.findPercival = ConditionalStep:new(self, self.talkToKingArthur2):addStep(self.goldFeather, self.openSack)
  self.retrieveGrail = ConditionalStep:new(self, self.goToTeleportLocation2)
    :addStep(self.holyGrail, self.finishQuest)
    :addStep(ZoneRequirement:new(self.grailRoom), self.takeGrail)
    :addStep(ZoneRequirement:new(self.restoredFirst), self.goUpNewCastleLadder)
    :addStep(self.inRestoredWestSecond, self.goDownWestCastleSecond)
    :addStep(self.inRestoredWestFirst, self.goDownWestCastleFirst)
    :addStep(ZoneRequirement:new(self.restoredCastle), self.goUpNewCastleStairs)
    :addStep(ZoneRequirement:new(self.restoredRealm), self.openFisherKingCastleDoor)
    :addStep(ZoneRequirement:new(self.whistleTower), self.blowWhistle2)

  self.goToTeleportLocation1:addSubSteps(self.goGetExcalibur)
  self.ringBell:addSubSteps(self.ringBellHighlighted)
  self.talkToMerlin:addSubSteps(self.goUpStairsCamelot, self.openMerlinDoor)
  self.goUpNewCastleStairs:addSubSteps(self.goDownWestCastleSecond, self.goDownWestCastleFirst)
end

---@return table<integer, Step>
function HolyGrail:loadSteps()
  return {
    [0] = self.startQuest,
    [2] = self.findMerlin,
    [3] = self.visitEntrana,
    [4] = self.findFisherKing,
    [5] = self.findFisherKing,
    [6] = self.findFisherKing,
    [7] = self.findFisherKing,
    [8] = self.findPercival,
    [9] = self.retrieveGrail,
  }
end

---@return Requirement[]
function HolyGrail:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function HolyGrail:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function HolyGrail:getSkillRequirements() return { SkillRequirement:new(SkillType.ATTACK, 30, false, "30 Attack") } end

---@return Section[]
function HolyGrail:getSections()
  return {
    Section:new("Starting off", { self.startQuest, self.talkToMerlin }, {}, {}),
    Section:new("Getting the Napkin", { self.goToEntrana, self.talkToHighPriest, self.talkToGalahad }, {}, {}),
    Section:new("Getting the Magic Whistles", {
      self.goToDraynorManor,
      self.enterDraynorManor,
      self.goUpStairsDraynor1,
      self.goUpStairsDraynor2,
      self.openWhistleDoor,
      self.takeWhistles,
    }, { self.holyTableNapkin }, { self.draynorTeleportTablet }),
    Section:new("Fisher King Realm Pt.1", {
      self.goToTeleportLocation1,
      self.blowWhistle1,
      self.attackTitan,
      self.talkToFisherman,
      self.pickupBell,
      self.ringBell,
      self.goUpStairsBrokenCastle,
      self.talkToFisherKing,
    }, { self.magicWhistle2, self.excalibur }, { self.coins30, self.antipoison }),
    Section:new("Finding Percival", { self.talkToKingArthur2, self.openSack }, { self.emptyInventorySpot, self.magicWhistle2 }, {}),
    Section:new("Fisher King Realm Pt.2", {
      self.goToTeleportLocation2,
      self.blowWhistle2,
      self.openFisherKingCastleDoor,
      self.goUpNewCastleStairs,
      self.goUpNewCastleLadder,
      self.takeGrail,
    }, { self.magicWhistle }, { self.coins30, self.antipoison }),
    Section:new("Finishing up", { self.finishQuest }, { self.holyGrail }, {}),
  }
end

---@return Reward[]
function HolyGrail:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.PRAYER, 11000),
    Reward:experience(SkillType.DEFENCE, 15300),
    Reward:new("Access to the Fisher Realm"),
  }
end

return HolyGrail
