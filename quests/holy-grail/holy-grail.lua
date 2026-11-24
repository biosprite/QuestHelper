local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")

local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")

local Coords = require("src/coords")
local Lodestones = require("src/data/lodestones")
local Reward = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local KingArthurNpc = { id.NPC.KING_ARTHUR, id.NPC.KR_MULTI_KING_ARTHUR }
local MerlinNpc = { id.NPC.MERLIN2, id.NPC.MERLIN, id.NPC.MERLIN_JUSTFREED, id.NPC.KR_MULTI_MERLIN_JAIL }
local EntranaMonkNpc = { id.NPC.SHIPMONK, id.NPC.SHIPMONK1_B, id.NPC.SHIPMONK1_C }
local BlackKnightTitanNpc = { id.NPC.BLACK_KNIGHT_TITAN, id.NPC.BLACK_KNIGHT_TITAN_MULTI }

local MerlinDoorClosed = { id.Loc.KR_CAM_POSHDOOR }
local MerlinDoorOpen = { id.Loc.KR_CAM_POSHDOOR_OPEN }
local DraynorManorDoor = { id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_DOOR_CLOSED, id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_DOOR_MIRROR_CLOSED }
local WhistleDoor = { id.Loc.WHISTLEDOOR, id.Loc.WHISTLEDOOR_INACTIVE }

local MerlinRoom = Zone:new(wp(2765, 3496, 1), wp(2768, 3505, 1))
local CamelotUpstairs = Zone:new(wp(2748, 3496, 1), wp(2768, 3517, 1))
local Entrana = Zone:new(wp(2794, 3327, 0), wp(2878, 3393, 0))
local ManorFront = Zone:new(wp(3100, 3347, 0), wp(3116, 3353, 0))
local ManorGround = Zone:new(wp(3097, 3354, 0), wp(3119, 3373, 0))
local ManorFirst = Zone:new(wp(3098, 3354, 1), wp(3118, 3373, 1))
local ManorSecond = Zone:new(wp(3104, 3362, 2), wp(3112, 3370, 2))
local WhistleRoom = Zone:new(wp(3104, 3357, 2), wp(3112, 3361, 2))
local WhistleTower = Zone:new(wp(2740, 3234, 0), wp(2743, 3237, 0))
local FisherWest = Zone:new(wp(2752, 4671, 0), wp(2791, 4734, 0))
local FisherEast = Zone:new(wp(2791, 4688, 0), wp(2808, 4707, 0))
local FisherNorth = Zone:new(wp(2781, 4707, 0), wp(2798, 4710, 0))
local BrokenCastle = Zone:new(wp(2756, 4675, 0), wp(2780, 4692, 0))
local BrokenCastleFirst = Zone:new(wp(2756, 4675, 1), wp(2771, 4692, 1))
local RestoredRealm = Zone:new(wp(2625, 4672, 0), wp(2683, 4733, 0))
local RestoredCastle = Zone:new(wp(2628, 4675, 0), wp(2652, 4692, 0))
local RestoredFirst = Zone:new(wp(2646, 4681, 1), wp(2652, 4687, 1))
local RestoredWestFirst = Zone:new(wp(2628, 4675, 1), wp(2645, 4692, 1))
local RestoredWestSecond = Zone:new(wp(2628, 4675, 2), wp(2645, 4692, 2))
local GrailRoom = Zone:new(wp(2647, 4682, 2), wp(2651, 4686, 2))

---@class HolyGrail: QuestHelper
local HolyGrail = QuestHelper:new("Holy Grail", "HOLY_GRAIL")

---@return nil
function HolyGrail:setupZones()
  self.inMerlinRoom = ZoneRequirement:new(MerlinRoom)
  self.inCamelotUpstairs = ZoneRequirement:new(CamelotUpstairs)
  self.onEntrana = ZoneRequirement:new(Entrana)
  self.inRestoredWestFirst = ZoneRequirement:new(RestoredWestFirst)
  self.inRestoredWestSecond = ZoneRequirement:new(RestoredWestSecond)
  self.inFirstFloorBrokenCastle = ZoneRequirement:new(BrokenCastleFirst)
  self.inBrokenCastle = ZoneRequirement:new(BrokenCastle)
  self.inFisherRealm = ZoneRequirement:new({ FisherWest, FisherEast, FisherNorth })
  self.inWhistleTower = ZoneRequirement:new(WhistleTower)
  self.inWhistleRoom = ZoneRequirement:new(WhistleRoom)
  self.inManorFront = ZoneRequirement:new(ManorFront)
  self.inManorGround = ZoneRequirement:new(ManorGround)
  self.inManorFirst = ZoneRequirement:new(ManorFirst)
  self.inManorSecond = ZoneRequirement:new(ManorSecond)
  self.inGrailRoom = ZoneRequirement:new(GrailRoom)
  self.inRestoredFirst = ZoneRequirement:new(RestoredFirst)
  self.inRestoredCastle = ZoneRequirement:new(RestoredCastle)
  self.inRestoredRealm = ZoneRequirement:new(RestoredRealm)
end

---@return nil
function HolyGrail:setupRequirements()
  self.excalibur = ItemRequirement:new("Excalibur", id.Obj.EXCALIBUR):includeWorn()
  self.magicWhistle2 = ItemRequirement:new("Magic whistles", id.Obj.MAGIC_WHISTLE, 2)
  self.holyTableNapkin = ItemRequirement:new("Holy table napkin", id.Obj.HOLY_TABLE_NAPKIN)
  self.grailBell = ItemRequirement:new("Grail bell", id.Obj.GRAIL_BELL)
  self.grailBellHighlight = self.grailBell:copy():setHighlightInInventory()
  self.goldFeather = ItemRequirement:new("Magic gold feather", id.Obj.MAGIC_GOLDEN_FEATHER, 1)
  self.holyGrail = ItemRequirement:new("Holy Grail", id.Obj.HOLY_GRAIL)
  self.magicWhistle = ItemRequirement:new("Magic Whistle", id.Obj.MAGIC_WHISTLE)
  self.magicWhistleHighlight = self.magicWhistle:copy():setHighlightInInventory()
  self.magicGoldenFeather = ItemRequirement:new("Magic gold feather", id.Obj.MAGIC_GOLDEN_FEATHER)
  self.emptyInventorySpot = FreeInventorySlotRequirement:new(1):named("1 free inventory slot")
  self.coins60 = ItemRequirement:new("Coins", id.Obj.COINS, 60):includeMoneyPouch()
  self.food = Requirement:new("Food")
  self.combatEquipment = Requirement:new("Combat equipment")
  self.draynorTeleportTablet = Requirement:new("Draynor Teleport Tablet")
  self.coins30 = ItemRequirement:new("Coins", id.Obj.COINS, 30):includeMoneyPouch()
  self.antipoison = Requirement:new("Antipoison")
  self.talkedToFisherman = DialogRequirement:new("You must be blind then. There's ALWAYS bells there when I go to the castle.", true, true)

  self.isMerlinDoorOpen = LocRequirement:new(nil, MerlinDoorOpen)
  self.isTitanNearby = NpcRequirement:new("", BlackKnightTitanNpc)
end

---@return nil
function HolyGrail:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to King Arthur in Camelot Castle to start the quest.", KingArthurNpc, wp(2763, 3513, 0))
    :addTele(Lodestones.SeersVillage)
    :addDialogStep("Tell me of this quest.", "Yes.", "Accept Quest")
  self.goUpStairsCamelot = LocStep:new(self, "Go upstairs and talk to Merlin.", id.Loc.KR_CAM_WOODENSTAIRS, wp(2750, 3509, 0))
  self.openMerlinDoor = LocStep:new(self, "Go through the door into Merlin's room on this floor.", MerlinDoorClosed, wp(2764, 3503, 1))
  self.talkToMerlin = NpcStep:new(self, "Talk to Merlin in his room.", MerlinNpc, wp(2765, 3497, 1))
    :addSubSteps(self.goUpStairsCamelot, self.openMerlinDoor)

  self.findMerlin = ConditionalStep:new(self, self.goUpStairsCamelot)
    :addStep(Logic.OR(self.inMerlinRoom, self.isMerlinDoorOpen), self.talkToMerlin)
    :addStep(Logic.AND(self.inCamelotUpstairs, Logic.NOT(self.isMerlinDoorOpen)), self.openMerlinDoor)

  self.goToEntrana = NpcStep:new(
    self,
    "Head to Port Sarim and talk to a monk of Entrana for passage to Entrana. Bank all combat gear.",
    EntranaMonkNpc,
    wp(3048, 3236, 0)
  )
    :addTele(Lodestones.PortSarim)
    :addDialogStep("Yes, okay, I'm ready to go.")
  self.talkToHighPriest = NpcStep:new(self, "Talk to the High Priest on Entrana.", id.NPC.HIGH_PRIEST_OF_ENTRANA, wp(2851, 3348, 0))
    :addDialogStep("What can you tell me about this place?", "I will go searching.")
  self.visitEntrana = ConditionalStep:new(self, self.goToEntrana):addStep(self.onEntrana, self.talkToHighPriest)

  self.ringBellHighlighted = DetailedStep:new(
    self,
    "Ring the grail bell while standing directly north of the broken castle wall (Where you picked up the bell)",
    wp(2762, 4694, 0),
    self.grailBellHighlight
  )
  self.talkToGalahad = NpcStep
    :new(self, "Talk to Galahad in his house west of McGrubor's Woods.", id.NPC.BROTHER_GALAHAD, wp(2612, 3475, 0))
    :addDialogStep("I will go searching.", "I seek an item from the realm of the Fisher King.")
  self.talkToFisherKing = NpcStep:new(self, "Talk to The Fisher King.", id.NPC.FISHER_KING, wp(2764, 4692, 1))
    :addDialogStep("You don't look too well.")
  self.goUpStairsBrokenCastle = LocStep:new(self, "Go up the stairs inside of the castle.", id.Loc.SPIRALSTAIRS, wp(2761, 4680, 0))
    :addCoords({ wp(2761, 4680, 0) })
  self.ringBell = DetailedStep:new(
    self,
    "Ring the grail bell while standing directly north of the broken castle wall (Where you picked up the bell)",
    wp(2762, 4694, 0),
    self.grailBellHighlight
  ):addSubSteps(self.ringBellHighlighted)
  self.pickupBell = ObjStep:new(
    self,
    "Pickup the grail bell outside of the castle. If it's not there, return to the fisherman and finish the conversation.",
    id.Obj.GRAIL_BELL,
    wp(2762, 4694, 0),
    self.grailBell
  ):addDialogStep("Any idea how to get into the castle?")
  self.talkToFisherman = NpcStep:new(
    self,
    "Talk to the fisherman by the river. After talking to him walk West to the castle.",
    id.NPC.GRAIL_FISHERMAN,
    wp(2798, 4706, 0)
  ):addDialogStep("Any idea how to get into the castle?")
  self.attackTitan = NpcStep
    :new(
      self,
      "Kill the Black Knight Titan with Excalibur. Melee is recommended as it has high Ranged and Magic defence. (You only need to deal the killing blow with excalibur!)",
      BlackKnightTitanNpc,
      wp(2791, 4722, 0)
    )
    :addRequirements({ self.magicWhistle2, self.excalibur:copy():setHighlightInInventory(true) })
  self.blowWhistle1 = DetailedStep:new(
    self,
    "Blow a magic whistle inside the marked area beneath the tower.",
    wp(2742, 3236, 0),
    self.magicWhistle2:copy():setHighlightInInventory(true),
    self.excalibur
  ):addHighlightZones(WhistleTower)
  self.goGetExcalibur = DetailedStep
    :new(
      self,
      "Go retrieve Excalibur from your bank. If you do not own Excalibur, you can retrieve it from the Lady of the Lake in Taverley for 500 coins.",
      nil
    )
    :addRequirements({ self.magicWhistle2, self.excalibur })
  self.goToTeleportLocation1 = DetailedStep:new(self, "Go to the tower on Karamja near gold mine west of Brimhaven.", wp(2742, 3236, 0))
    :addRequirements({ self.magicWhistle2, self.excalibur })
    :addTele(Lodestones.Karamja)
    :addDialogStep("I'd like to go to Brimhaven.")
    :addHighlightZones(WhistleTower)
    :addIcon(id.Obj.MAGIC_WHISTLE)
    :addSubSteps(self.goGetExcalibur)
  self.takeWhistles = ObjStep:new(self, "Pickup 2 Magic Whistles.", id.Obj.MAGIC_WHISTLE, wp(3107, 3359, 2), self.holyTableNapkin)
  self.openWhistleDoor = LocStep:new(self, "Open the door to the magic whistles.", WhistleDoor, wp(3106, 3361, 2), self.holyTableNapkin)
  self.goUpStairsDraynor2 = LocStep:new(
    self,
    "Climb the ladder to the top floor of Draynor Manor.",
    id.Loc.FAI_DRAYNOR_LADDER_BOTTOM,
    wp(3105, 3363, 1),
    self.holyTableNapkin
  )
  self.goUpStairsDraynor1 =
    LocStep:new(self, "Go up the stairs in Draynor Manor.", id.Loc.FAI_DRAYNOR_GRAND_STAIRS_END, wp(3107, 3362, 0), self.holyTableNapkin)

  self.enterDraynorManor =
    LocStep:new(self, "Open the large door to enter Draynor Manor.", DraynorManorDoor, wp(3108, 3353, 0), self.holyTableNapkin)
      :addDialogStep("Yes.")

  self.goToDraynorManor = DetailedStep:new(self, "Travel to Draynor Manor.", wp(3108, 3350, 0), self.holyTableNapkin)
    :addTele(Lodestones.DraynorVillage)

  self.findFisherKing = ConditionalStep:new(self, self.talkToGalahad)
    :addStep(self.inFirstFloorBrokenCastle, self.talkToFisherKing)
    :addStep(self.inBrokenCastle, self.goUpStairsBrokenCastle)
    :addStep(Logic.AND(self.grailBell, self.inFisherRealm), self.ringBell)
    :addStep(Logic.AND(self.inFisherRealm, self.talkedToFisherman), self.pickupBell)
    :addStep(self.inFisherRealm, self.talkToFisherman)
    :addStep(Logic.AND(self.excalibur, self.isTitanNearby), self.attackTitan)
    :addStep(Logic.AND(self.magicWhistle2, self.excalibur, self.inWhistleTower), self.blowWhistle1)
    :addStep(Logic.AND(self.magicWhistle2, self.excalibur), self.goToTeleportLocation1)
    :addStep(self.magicWhistle2, self.goGetExcalibur)
    :addStep(Logic.AND(self.holyTableNapkin, self.inWhistleRoom), self.takeWhistles)
    :addStep(Logic.AND(self.holyTableNapkin, self.inManorSecond), self.openWhistleDoor)
    :addStep(Logic.AND(self.holyTableNapkin, self.inManorFirst), self.goUpStairsDraynor2)
    :addStep(Logic.AND(self.holyTableNapkin, self.inManorGround), self.goUpStairsDraynor1)
    :addStep(Logic.AND(self.holyTableNapkin, self.inManorFront), self.enterDraynorManor)
    :addStep(self.holyTableNapkin, self.goToDraynorManor)

  self.blowWhistle2 =
    DetailedStep:new(self, "Blow a magic whistle inside the marked area beneath the tower.", wp(2742, 3236, 0), self.magicWhistleHighlight)
      :addHighlightZones(WhistleTower)
  self.talkToKingArthur2 =
    NpcStep:new(self, "Return to Camelot and talk to King Arthur.", KingArthurNpc, wp(2763, 3513, 0), self.emptyInventorySpot)
      :addTele(Lodestones.SeersVillage)
  self.openSack = LocStep:new(
    self,
    "Travel to the Goblin Village, north of Falador. Right click and open the sacks.",
    id.Loc.PERCY_SACKS,
    wp(2962, 3504, 0),
    self.magicWhistle2
  ):addDialogStep("Come with me, I shall make you a king.")
  self.goToTeleportLocation2 = DetailedStep:new(self, "Go to the tower on Karamja near gold mine west of Brimhaven.", wp(2742, 3236, 0))
    :addTele(Lodestones.Karamja)
    :addIcon(id.Obj.MAGIC_WHISTLE)
    :addRequirements({ self.magicWhistle, self.magicGoldenFeather })
    :addDialogStep("I'd like to go to Brimhaven.")
    :addHighlightZones(WhistleTower)
  self.finishQuest =
    NpcStep:new(self, "Return to Camelot and give the Holy Grail to King Arthur.", KingArthurNpc, wp(2763, 3513, 0), self.holyGrail)
      :addTele(Lodestones.SeersVillage)
  self.takeGrail = ObjStep:new(self, "Pickup the Holy grail.", id.Obj.HOLY_GRAIL, wp(2649, 4684, 2), self.holyGrail)
  self.goUpNewCastleLadder = LocStep:new(self, "Climb the ladder to the Holy Grail.", id.Loc.LADDER, wp(2651, 4684, 1))
  self.goDownWestCastleSecond = LocStep:new(
    self,
    "Go down the western staircase. The Holy Grail is reached from the eastern side of the castle.",
    id.Loc.STAIRSTOP,
    wp(2640, 4683, 2)
  ):setVisibleWhen(self.inRestoredWestSecond)
  self.goDownWestCastleFirst = LocStep:new(
    self,
    "Go down to the ground floor, then head to the eastern staircase for the Holy Grail.",
    id.Loc.SPIRALSTAIRSTOP,
    wp(2634, 4681, 1)
  ):setVisibleWhen(self.inRestoredWestFirst)
  self.goUpNewCastleStairs = LocStep
    :new(self, "Go up the eastern staircase to reach the Holy Grail.", id.Loc.SPIRALSTAIRS, wp(2648, 4683, 0))
    :allowMultipleHighlights(false)
    :addSubSteps(self.goDownWestCastleSecond, self.goDownWestCastleFirst)
  self.openFisherKingCastleDoor = LocStep:new(self, "Open the door to the castle and enter.", id.Loc.CASTLEDOUBLEDOORR, wp(2634, 4693, 0))
  self.blowWhistle2 =
    DetailedStep:new(self, "Blow a magic whistle inside the marked area beneath the tower.", wp(2742, 3236, 0), self.magicWhistleHighlight)
      :addHighlightZones(WhistleTower)

  self.findPercival = ConditionalStep:new(self, self.talkToKingArthur2):addStep(self.goldFeather, self.openSack)
  self.retrieveGrail = ConditionalStep:new(self, self.goToTeleportLocation2)
    :addStep(self.holyGrail, self.finishQuest)
    :addStep(self.inGrailRoom, self.takeGrail)
    :addStep(self.inRestoredFirst, self.goUpNewCastleLadder)
    :addStep(self.inRestoredWestSecond, self.goDownWestCastleSecond)
    :addStep(self.inRestoredWestFirst, self.goDownWestCastleFirst)
    :addStep(self.inRestoredCastle, self.goUpNewCastleStairs)
    :addStep(self.inRestoredRealm, self.openFisherKingCastleDoor)
    :addStep(self.inWhistleTower, self.blowWhistle2)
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
function HolyGrail:getRequiredItems() return { self.excalibur } end

---@return Requirement[]
function HolyGrail:getRecommendedItems() return { self.coins60, self.food, self.combatEquipment } end

---@return Requirement[]
function HolyGrail:getSkillRequirements() return { SkillRequirement:new(SkillType.ATTACK, 30, false) } end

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
    Reward:new("Ability to use the King Arthur picture in your POH"),
  }
end

return HolyGrail
