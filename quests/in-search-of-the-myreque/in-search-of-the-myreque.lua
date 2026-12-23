local CombatRequirement = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local SpokenToMemberReq = require("quests/in-search-of-the-myreque/spoken-to-member-req")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new
local wp = Coords.worldPoint
local Zone = Coords.Zone

local CYREG = wp(3522, 3284, 0)
local CANIFIS_TAVERN = wp(3495, 3477, 0)

---@class InSearchOfTheMyreque: QuestHelper
local InSearchOfTheMyreque = QuestHelper:new("In Search of the Myreque", "IN_SEARCH_OF_THE_MYREQUE")

---@return nil
function InSearchOfTheMyreque:setupZones()
  self.morttonZone = Zone:new(C(0, 54, 51, 1, 52), C(0, 55, 50, 9, 59))
  self.bridgeZone = Zone:new(C(0, 54, 53, 46, 38), C(0, 54, 53, 46, 35))
  self.hideoutZone = Zone:new(C(2, 54, 153, 44, 56), C(2, 54, 153, 61, 36))
  self.hideoutZonePostCutscene = Zone:new(C(0, 54, 153, 44, 56), C(0, 54, 153, 61, 36))
end

---@return nil
function InSearchOfTheMyreque:setupRequirements()
  self.steelDaggerReq = ItemRequirement:new("Steel dagger", id.Obj.STEEL_DAGGER)
  self.steelMaceReq = ItemRequirement:new("Steel mace", id.Obj.STEEL_MACE)
  self.steelSword2Req = ItemRequirement:new("Steel sword", id.Obj.STEEL_SWORD, 2)
  self.steelLongswordReq = ItemRequirement:new("Steel longsword", id.Obj.STEEL_LONGSWORD)
  self.steelWarhammerReq = ItemRequirement:new("Steel warhammer", id.Obj.STEEL_WARHAMMER)
  self.steelNail75Req = ItemRequirement:new("Steel nail", id.Obj.NAILS, 75)
  self.druidPouch5Req = ItemRequirement:new("Druid pouch (at least 5 charges)", id.Obj.DRUID_POUCH, 5)
  self.plank6Req = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 6)
  self.plank3Req = ItemRequirement:new("Plank", id.Obj.WOODPLANK, 3)

  self.steelWeapons = Logic.AND(self.steelDaggerReq, self.steelMaceReq, self.steelSword2Req, self.steelLongswordReq, self.steelWarhammerReq)
    :setText("Steel weapons")

  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food for low-leveled players"):setGearPreference("food")

  self.itemReqs = {
    self.steelDaggerReq,
    self.steelMaceReq,
    self.steelSword2Req,
    self.steelLongswordReq,
    self.steelWarhammerReq,
    self.steelNail75Req,
    self.druidPouch5Req,
    self.plank6Req,
    self.combatGear,
    self.food,
  }
  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 25, false),
  }
  self.combatReqs = {
    CombatRequirement:new("Skeleton Hellhound", id.NPC.SKELETON_HELLHOUND, 44),
  }

  self.isStartQuestHelpOptionVisible = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2 },
    { "Perhaps I could help you out here." }
  )

  self.isInMortton = ZoneRequirement:new(self.morttonZone)
  self.isOnBridge = ZoneRequirement:new(self.bridgeZone)
  self.isInHideout = ZoneRequirement:new({ self.hideoutZone, self.hideoutZonePostCutscene })

  self.bridge1Repaired = VarRequirement:new("BRIDGERUNG1", 1)
  self.bridge2Repaired = VarRequirement:new("BRIDGERUNG2", 1)
  self.bridge3Repaired = VarRequirement:new("BRIDGERUNG3", 1)
end

---@return Requirement[]
function InSearchOfTheMyreque:getCombatRequirements() return self.combatReqs end

---@return Requirement[]
function InSearchOfTheMyreque:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function InSearchOfTheMyreque:getSkillRequirements() return self.skillReqs end

---@return nil
function InSearchOfTheMyreque:setupConditions()
  ---@param text string
  ---@return WidgetTextRequirement
  local function curpileQuestionContains(text)
    return WidgetTextRequirement:new("interface", { id.Interface.CHOICE_V2 }, { text }, true, false)
  end

  self.curpileQuestionFemale = curpileQuestionContains("female")
  self.curpileQuestionYoungest = curpileQuestionContains("youngest")
  self.curpileQuestionLeader = curpileQuestionContains("leader")
  self.curpileQuestionBoatman = curpileQuestionContains("boatman")
  self.curpileQuestionFamily = curpileQuestionContains("family")
  self.curpileQuestionScholar = curpileQuestionContains("scholar")
  self.curpileQuestionMeaning = curpileQuestionContains("mean")

  self.spokenToSani = SpokenToMemberReq:new("Sani Piliu", 1)
  self.spokenToHarold = SpokenToMemberReq:new("Harold Evans", 2)
  self.spokenToRadigad = SpokenToMemberReq:new("Radigad Ponfit", 4)
  self.spokenToPolmafi = SpokenToMemberReq:new("Polmafi Ferdygris", 8)
  self.spokenToIvan = SpokenToMemberReq:new("Ivan Strom", 16)
end

---@return nil
function InSearchOfTheMyreque:setupSteps()
  self.startQuest = NpcStep
    :new(self, "Talk to Vanstrom Klause in the Canifis Tavern.", id.NPC.MULTI_VANSTROM_STRANGER_ENTITY, CANIFIS_TAVERN)
    :addDialogStepWithExclusion("Why do they need help? Are they in trouble?", self.isStartQuestHelpOptionVisible)
    :addDialogStep("Perhaps I could help you out here.", "Yes, I'll do it!", "Accept quest")

  self.goToMortton = DetailedStep
    :new(
      self,
      "Go to Mort'ton by either running through the swamp or using fairy ring BKR and taking the boat south-east of the fairy ring. Alternatively, use a portal at War's Retreat tuned to the Barrows Brothers for fast access.",
      CYREG
    )
    :addRequirements({ self.steelWeapons, self.druidPouch5Req, self.plank6Req, self.steelNail75Req })

  self.talkToCyreg = NpcStep:new(self, "Talk to Cyreg Paddlehorn", id.NPC.ROUTE_CYREG_PADDLEHORN, CYREG)
    :addDialogStep(
      "Well, I guess they'll just die without weapons.",
      "Resourceful enough to get their own steel weapons?",
      "If you don't tell me, their deaths are on your head!",
      "What kind of a man are you to say that you don't care?",
      "Give wooden planks to Cyreg"
    )
    :addRequirements({ self.steelWeapons, self.druidPouch5Req, self.plank6Req, self.steelNail75Req })

  self.goToMorttonTalkToCyreg = ConditionalStep:new(self, self.goToMortton):addStep(self.isInMortton, self.talkToCyreg)

  self.takeBoatToHollows = LocStep:new(self, "Use the boat to get to the Hollows.", id.Loc.ROUTE_ROWBOAT_MORTTON, CYREG)
    :addDialogStep("yes")
    :addRequirements({ self.plank3Req, self.steelNail75Req })

  self.climbUpTree = LocStep:new(
    self,
    "Go north and climb up the strange tree. Look for a bridge on the map.",
    id.Loc.SPOOKY_TREE_BASE_FORBRIDGE,
    wp(3502, 3426, 0)
  )
    :addCoords(wp(3502, 3426, 0))
    :addRequirements({ self.plank3Req, self.steelNail75Req })

  self.breakBridgeStepBase = LocStep
    :new(
      self,
      "Left click the bridge one step north, the bridge will break. Click it again to repair it. You can also right click and select the Repair option. Repeat until the bridge is fully repaired.",
      id.Loc.SWAMP_BRIDGE1,
      wp(3502, 3426, 0)
    )
    :addRequirements({ self.plank3Req, self.steelNail75Req })

  ---@param coord CoordGrid
  ---@return LocStep
  local function bridgePiece(coord)
    return LocStep:new(
      self,
      "Click the bridge piece to break it, then click it again to repair it. You can also right click and select the Repair option.",
      { id.Loc.SWAMP_BRIDGE1, id.Loc.SWAMP_BRIDGEBROKEN },
      coord
    ):addCoords(coord)
  end

  self.repairBridge1 = bridgePiece(wp(3502, 3428, 0))
  self.repairBridge2 = bridgePiece(wp(3502, 3429, 0))
  self.repairBridge3 = bridgePiece(wp(3502, 3430, 0))

  self.repairBridge1:addSubSteps(self.repairBridge2, self.repairBridge3)

  self.climbDownTree = LocStep:new(self, "Climb down the tree.", id.Loc.SPOOKY_TREE_BASE_FORBRIDGE, wp(3502, 3431, 0))
    :addCoords(wp(3502, 3431, 0))

  self.repairBridge = ConditionalStep:new(self, self.repairBridge1)
    :addStep(self.bridge3Repaired, self.climbDownTree)
    :addStep(self.bridge2Repaired, self.repairBridge3)
    :addStep(self.bridge1Repaired, self.repairBridge2)

  self.talkToCurpile = NpcStep:new(self, "Talk to Curpile Fyod and answer his questions.", id.NPC.ROUTE_CURPILE_FYOD, wp(3508, 3440, 0))
    :addDialogStep("I've come to help the Myreque. I've brought weapons.")
    :addRequirements({ self.steelWeapons })

  self.findAndTalkToCurpile = ConditionalStep:new(self, self.climbUpTree)
    :addStep(self.isOnBridge, self.repairBridge)
    :addStep(self.bridge3Repaired, self.talkToCurpile)
    :addRequirements({ self.plank3Req, self.steelNail75Req })

  ---@param answer string
  ---@return NpcStep
  local function answerCurpileQuestion(answer)
    return NpcStep:new(self, "Answer Curpile Fyod's questions.", id.NPC.ROUTE_CURPILE_FYOD, wp(3508, 3440, 0)):addDialogStep(answer)
  end

  self.answerCurpileFemale = answerCurpileQuestion("Sani Piliu")
  self.answerCurpileYoungest = answerCurpileQuestion("Ivan Strom")
  self.answerCurpileLeader = answerCurpileQuestion("Veliaf Hurtz")
  self.answerCurpileBoatman = answerCurpileQuestion("Cyreg Paddlehorn")
  self.answerCurpileFamily = answerCurpileQuestion("Drakan")
  self.answerCurpileScholar = answerCurpileQuestion("Polmafi Ferdygris")
  self.answerCurpileMeaning = answerCurpileQuestion("Hidden in Myre")

  self.answerCurpileQuestions = ConditionalStep:new(self, self.talkToCurpile)
    :addStep(self.curpileQuestionFemale, self.answerCurpileFemale)
    :addStep(self.curpileQuestionYoungest, self.answerCurpileYoungest)
    :addStep(self.curpileQuestionLeader, self.answerCurpileLeader)
    :addStep(self.curpileQuestionBoatman, self.answerCurpileBoatman)
    :addStep(self.curpileQuestionFamily, self.answerCurpileFamily)
    :addStep(self.curpileQuestionScholar, self.answerCurpileScholar)
    :addStep(self.curpileQuestionMeaning, self.answerCurpileMeaning)

  self.talkToCurpile:addSubSteps(
    self.answerCurpileFemale,
    self.answerCurpileYoungest,
    self.answerCurpileLeader,
    self.answerCurpileBoatman,
    self.answerCurpileFamily,
    self.answerCurpileScholar,
    self.answerCurpileMeaning
  )

  self.enterRockDoors = LocStep:new(self, "Open the doors on the rock behind the tree", id.Loc.FREEDOMFIGHTERENTRANCE, wp(3508, 3444, 0))

  self.squeezeStalagmite =
    LocStep:new(self, "Squeeze past the stalagmite next to the stone brazier.", id.Loc.ROUTE_STALAGMITE_CAVE_ENTRACE, wp(3492, 9824, 0))

  self.speakToVeliaf = NpcStep:new(self, "Speak to Veliaf Hurtz", id.NPC.ROUTE_VELIAF_HURTZ, wp(3506, 9838, 2))

  self.enterHideoutSpeakToVeliaf = ConditionalStep:new(self, self.squeezeStalagmite):addStep(self.isInHideout, self.speakToVeliaf)

  ---@param name string
  ---@param npcId integer
  ---@return NpcStep
  local function memberStep(name, npcId) return NpcStep:new(self, "Speak to " .. name, npcId):addDialogStep("Ok, thanks.") end

  self.speakToHarold = memberStep("Harold Evans", id.NPC.ROUTE_HAROLD_EVANS)
  self.speakToRadigad = memberStep("Radigad Ponfit", id.NPC.ROUTE_RADIGAD_PONFIT)
  self.speakToSani = memberStep("Sani Piliu", id.NPC.ROUTE_SANI_PILIU)
  self.speakToPolmafi = memberStep("Polmafi Ferdygris", id.NPC.ROUTE_POLMAFI_FERDYGRIS)
  self.speakToIvan = memberStep("Ivan Strom", id.NPC.ROUTE_IVAN_STROM)

  self.returnToVeliaf =
    NpcStep:new(self, "Return to Veliaf Hurtz after speaking to all five members.", id.NPC.ROUTE_VELIAF_HURTZ, wp(3506, 9838, 2))

  self.speakToRemainingMembers = ConditionalStep:new(self, self.returnToVeliaf)
    :addStep(Logic.NOT(self.spokenToHarold), self.speakToHarold)
    :addStep(Logic.NOT(self.spokenToRadigad), self.speakToRadigad)
    :addStep(Logic.NOT(self.spokenToSani), self.speakToSani)
    :addStep(Logic.NOT(self.spokenToPolmafi), self.speakToPolmafi)
    :addStep(Logic.NOT(self.spokenToIvan), self.speakToIvan)

  self.killSkeletonHellhound = NpcStep:new(self, "Kill the Skeleton Hellhound.", id.NPC.SKELETON_HELLHOUND, wp(3506, 9838, 2))

  self.learnExit = NpcStep
    :new(self, "Return to Veliaf Hurtz after killing the Skeleton Hellhound.", id.NPC.ROUTE_VELIAF_HURTZ, wp(3506, 9838, 2))
    :addDialogStep("How do I get out of here?")

  self.doExit = LocStep:new(self, "Leave the hideout", id.Loc.ROUTE_CAVEWALLTUNNEL, wp(3505, 9831, 0)):addCoords(wp(3505, 9831, 0))

  self.unlockWall = LocStep:new(self, "Search the wall", id.Loc.THRTTAVERNBASEMENTFALSEWALL, wp(3480, 9837, 0))

  self.leaveHideout = ConditionalStep:new(self, self.doExit):addStep(Logic.NOT(self.isInHideout), self.unlockWall)

  self.leaveBasement = LocStep:new(self, "Climb the ladder", id.Loc.THRTTAVERNBASEMENTLADDER, wp(3477, 9846, 0))

  self.speakToStranger = NpcStep:new(
    self,
    "Speak to the stranger where Vanstrom Klause was previously located.",
    { id.NPC.MULTI_VANSTROM_STRANGER_ENTITY, id.NPC.CANAFIS_STRANGER },
    wp(3503, 3477, 0)
  )
end

---@return table<integer, Step>
function InSearchOfTheMyreque:loadSteps()
  local steps = {
    [0] = self.startQuest,
    [5] = self.goToMorttonTalkToCyreg,
    [10] = self.talkToCyreg,
    [15] = self.talkToCyreg,
    [20] = self.takeBoatToHollows,
    [25] = self.findAndTalkToCurpile,
    [52] = self.answerCurpileQuestions,
    [55] = self.enterRockDoors,
    [60] = self.enterHideoutSpeakToVeliaf,
    [65] = self.speakToRemainingMembers,
    [85] = self.learnExit,
    [90] = self.leaveHideout,
    [95] = self.leaveBasement,
    [97] = self.speakToStranger,
  }

  for progress = 67, 70 do
    steps[progress] = self.speakToRemainingMembers
  end

  for progress = 71, 80 do
    steps[progress] = self.killSkeletonHellhound
  end

  return steps
end

---@return Section[]
function InSearchOfTheMyreque:getSections()
  return {
    Section:new("Getting started", {
      self.startQuest,
    }),
    Section:new("Swamp trekking", {
      self.goToMortton,
    }, {
      self.steelDaggerReq,
      self.steelMaceReq,
      self.steelSword2Req,
      self.steelLongswordReq,
      self.steelWarhammerReq,
      self.steelNail75Req,
      self.druidPouch5Req,
      self.plank6Req,
      self.combatGear,
      self.food,
    }),
    Section:new("The hideout", {
      self.talkToCyreg,
      self.takeBoatToHollows,
      self.climbUpTree,
      self.repairBridge1,
      self.climbDownTree,
      self.talkToCurpile,
      self.enterRockDoors,
      self.squeezeStalagmite,
      self.speakToVeliaf,
      self.speakToHarold,
      self.speakToRadigad,
      self.speakToSani,
      self.speakToPolmafi,
      self.speakToIvan,
      self.returnToVeliaf,
    }, {
      self.combatGear,
      self.food,
      self.plank3Req,
      self.steelNail75Req,
    }),
    Section:new("Finishing up", {
      self.killSkeletonHellhound,
      self.learnExit,
      self.doExit,
      self.unlockWall,
      self.leaveBasement,
      self.speakToStranger,
    }),
  }
end

---@return Reward[]
function InSearchOfTheMyreque:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.ATTACK, 600),
    Reward:experience(SkillType.DEFENCE, 600),
    Reward:experience(SkillType.STRENGTH, 600),
    Reward:experience(SkillType.HITPOINTS, 600),
    Reward:experience(SkillType.CRAFTING, 600),
    Reward:new("Access to the area under the Hair of the Dog tavern through the trapdoor"),
    Reward:new("The ability to take the Swamp Boat from Mort'ton to The Hollows"),
    Reward:new("2 uncut rubies and 4 big bones from the Skeleton Hellhound"),
  }
end

return InSearchOfTheMyreque
