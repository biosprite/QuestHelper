--[[To reset:
To mimic a normal replay:
!setvar Q200_SOA_BASEVAR1 0

to mimic a 'fresh account' run:
!setvar Q200_SOA_BASEVAR1 0
!setvar Q200_ACHIEVEMENT_GANG_BA 0
!setvar Q200_ACHIEVEMENT_GANG_PH 0
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NewVarrock = require("quests/dimension-of-disaster/new-varrock")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class DoDShieldOfArrav: QuestHelper
local DoDShieldOfArrav = QuestHelper:new("Dimension of Disaster: Shield of Arrav", "Q200_SOA")

local orlando = id.NPC.Q200_ORLANDO_MULTI
local orlandoLoc = wp(3775, 9084, 0)
local charlie = id.NPC.Q200_CHARLIE
local katrine = NewVarrock.npc.katrine
local katrineLoc = NewVarrock.loc.katrine
local jonny = id.NPC.Q200_JONNY_THE_BEARD_MULTI
local jonnyFighting = id.NPC.Q200_JONNY_THE_BEARD_ATTACK
local jonnyLoc = wp(3735, 9027, 0)
local moira = id.NPC.Q200_BLACKARM_FORGER
local moiraLoc = wp(3697, 9025, 0)
local baraek = id.NPC.Q200_BARAEK
local straven = NewVarrock.npc.straven
local stravenLoc = NewVarrock.loc.straven
local lowe = id.NPC.Q200_LOWE
local loweLoc = wp(3744, 9055, 0)
local molly = id.NPC.Q200_PHOENIX_FORGER
local mollyLoc = wp(3755, 9013, 0)
local westClerk = id.NPC.Q200_CLERK_WEST
local westClerkLoc = wp(3702, 9071, 0)
local eastClerk = id.NPC.Q200_CLERK_EAST
local eastClerkLoc = wp(3762, 9053, 1)

local blackArmDoor = id.Loc.Q200_BLACKARM_DOOR
local blackArmDoorLoc = wp(3697, 9020, 0)
local phoenixDoor = id.Loc.Q200_PHOENIX_DOOR
local phoenixDoorLoc = wp(3753, 9014, 0)
local loweLadder = id.Loc.Q200_LOWE_LADDER
local loweLadderLoc = wp(3745, 9056, 0)
local movingEgg = id.Loc.Q200_PHOENIX_EGG_MOVING
local movingEggLoc = wp(3748, 9052, 1)
local eastBankStairsUp = id.Loc.VARROCK_SPIRALSTAIRS
local eastBankStairsUpLoc = wp(3767, 9053, 0)
local eastBankStairsDown = id.Loc.VARROCK_SPIRALSTAIRSTOP
local eastBankStairsDownLoc = wp(3767, 9053, 1)

function DoDShieldOfArrav:setupZones()
  self.moiraRoom = Zone:new(wp(3694, 9020, 0), wp(3701, 9030, 0))
  self.mollyRoom = Zone:new(wp(3754, 9012, 0), wp(3756, 9015, 0))
  self.loweUpstairs = Zone:new(wp(3742, 9052, 1), wp(3748, 9059, 1))
  self.eastBankUpstairs = Zone:new(wp(3762, 9048, 1), wp(3769, 9055, 1))
end

function DoDShieldOfArrav:setupRequirements()
  self.zemomarks = NewVarrock.zemomarks(2)
  self.blackArm = ItemRequirement:new("Black arm", id.Obj.Q200_BLACKARM)
  self.phoenixEgg = ItemRequirement:new("Phoenix egg", id.Obj.Q200_PHOENIX_EGG)
  self.forgedDocument = ItemRequirement:new("Forged document", id.Obj.Q200_FORGED_DOCUMENT)
  self.westShieldPiece = ItemRequirement:new("Broken shield (west)", id.Obj.Q200_WEST_SHIELDOFARRAV)
  self.eastShieldPiece = ItemRequirement:new("Broken shield (east)", id.Obj.Q200_EAST_SHIELDOFARRAV)
  self.shield = ItemRequirement:new("Shield of Arrav", id.Obj.Q200_SHIELDOFARRAV)

  self.itemReqs = {
    self.zemomarks,
  }

  self.inNewVarrock = NewVarrock.inNewVarrock()
  self.inMoiraRoom = ZoneRequirement:new(self.moiraRoom)
  self.inMollyRoom = ZoneRequirement:new(self.mollyRoom)
  self.inLoweUpstairs = ZoneRequirement:new(self.loweUpstairs)
  self.inEastBankUpstairs = ZoneRequirement:new(self.eastBankUpstairs)

  -- Orlando only sets a gang's var to 5 if the player did that gang in the original quest, otherwise it stays 0
  self.phoenixUnknown = VarRequirement:new("Q200_SOA_PHOENIX", 0)
  self.blackArmUnknown = VarRequirement:new("Q200_SOA_BLACKARM", 0)

  -- the game sets Q200_SOA_BLACKARM and Q200_SOA_PHOENIX to 5 at the end of the first talk if the player did that gang in the original quest. This is to make sure they finish that talk.
  self.orlandoTalkDone = Logic.OR(Logic.NOT(self.phoenixUnknown), Logic.NOT(self.blackArmUnknown))

  -- joining one gang closes the other: Phoenix 30 after joining Black Arm, Black Arm 40 after joining Phoenix. the limit makes sure the closed gang doesn't take over.
  self.onPhoenixPath = Logic.AND(VarRequirement:new("Q200_SOA_PHOENIX", 10, ">="), VarRequirement:new("Q200_SOA_PHOENIX", 30, "~="))
  self.phoenixGettingEgg = VarRequirement:new("Q200_SOA_PHOENIX", 15)
  self.phoenixHasEgg = VarRequirement:new("Q200_SOA_PHOENIX", 20, ">=")
  self.eggHatched = VarRequirement:new("Q200_SOA_PHOENIX", 25)
  self.phoenixJoined = VarRequirement:new("Q200_SOA_PHOENIX", 35)
  self.onBlackArmPath = Logic.AND(VarRequirement:new("Q200_SOA_BLACKARM", 10, ">="), VarRequirement:new("Q200_SOA_BLACKARM", 40, "~="))
  self.fightingJonny = VarRequirement:new("Q200_SOA_BLACKARM", 20)
  self.jonnyDefeated = VarRequirement:new("Q200_SOA_BLACKARM", 25)
  self.blackArmHasArm = VarRequirement:new("Q200_SOA_BLACKARM", 30, ">=")
  self.armHandedIn = VarRequirement:new("Q200_SOA_BLACKARM", 35)
  self.blackArmJoined = VarRequirement:new("Q200_SOA_BLACKARM", 45)
  self.phoenixHasDocuments = VarRequirement:new("Q200_SOA_PHOENIX", 40, ">=")
  self.hasDocuments = Logic.OR(self.phoenixHasDocuments, VarRequirement:new("Q200_SOA_BLACKARM", 50, ">="))
  self.westShieldTaken = VarRequirement:new("Q200_SOA_WEST_SHIELD", 1)
  self.eastShieldTaken = VarRequirement:new("Q200_SOA_EAST_SHIELD", 1)
  self.shieldHandedIn = VarRequirement:new("Q200_SOA", 10)
  self.armTaken = VarRequirement:new("Q200_SOA_BLACKARM", 30)
  self.eggTaken = VarRequirement:new("Q200_SOA_PHOENIX", 20)
  self.bothPiecesTaken = Logic.OR(VarRequirement:new("Q200_SOA_PHOENIX", 45), VarRequirement:new("Q200_SOA_BLACKARM", 55))
  self.needsWestPiece = Logic.NOT(Logic.OR(self.westShieldPiece, self.shield))
  self.needsEastPiece = Logic.NOT(Logic.OR(self.eastShieldPiece, self.shield))
  self.needsDocument = Logic.AND(
    Logic.NOT(self.bothPiecesTaken), --if you have had both docs before, then you can reclaim without the documents
    Logic.OR(
      Logic.AND(Logic.NOT(self.westShieldTaken), Logic.NOT(self.eastShieldTaken), Logic.NOT(self.forgedDocument:quantity(2))), --otherwise you need 2 documents
      Logic.AND(Logic.OR(Logic.NOT(self.westShieldTaken), Logic.NOT(self.eastShieldTaken)), Logic.NOT(self.forgedDocument)) --unless you already have one of the shield halves
    )
  )
  self.confirmOpen = NewVarrock.confirmOpen()
end

function DoDShieldOfArrav:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Orlando Smith in the museum.", orlando, orlandoLoc):addDialogStep("Accept")
  self.chooseBaraekOrKatrine = NpcStep
    :new(
      self,
      "Choose a gang to join:<br>Phoenix Gang:<br>Talk to Baraek in New Varrock Square.<br>Black Arm Gang:<br>Talk to Katrine, west of the south gate.",
      { baraek, katrine },
      nil,
      self.zemomarks
    )
    :addDialogStep(
      "Can you tell me where I can find the Phoenix Gang?",
      "Sure, I have 2 zemomarks.",
      "I've heard you're the Black Arm Gang.",
      "I'd rather not reveal my sources.",
      "I want to join your gang."
    )
  self.chooseStravenOrCharlie = NpcStep
    :new(
      self,
      "Choose a gang to join:<br>Phoenix Gang:<br>Talk to Straven by the south wall.<br>Black Arm Gang:<br>Talk to Charlie the Tramp by the south gate.",
      { straven, charlie },
      nil,
      self.zemomarks
    )
    :addDialogStep(
      "I know who you are!",
      "I want to join your gang.",
      "What do I have to do to join the Phoenix gang?",
      "Any idea where the Black Arm Gang hideout is?",
      "Sure. Have 2 zemomarks."
    )
  self.chooseStravenOrKatrine = NpcStep
    :new(
      self,
      "Choose a gang to join:<br>Phoenix Gang:<br>Talk to Straven by the south wall.<br>Black Arm Gang:<br>Talk to Katrine, west of the south gate.",
      { straven, katrine }
    )
    :addDialogStep(
      "I know who you are!",
      "I want to join your gang.",
      "What do I have to do to join the Phoenix gang?",
      "I've heard you're the Black Arm Gang.",
      "I'd rather not reveal my sources."
    )
  self.talkToLowe = NpcStep:new(self, "Talk to Lowe in the bow shop.", lowe, loweLoc)
  self.giveStravenEgg = NpcStep
    :new(self, "Bring the phoenix egg back to Straven.", straven, stravenLoc, self.phoenixEgg:copy():hideConditioned(self.eggHatched)) --removes requirement if its handed over, in case player drops dialog before joining
    :addDialogStep("I've got your phoenix eggling.", "Clap at the egg.", "I want to join the Phoenix Gang.")
  self.talkToMolly = NpcStep:new(self, "Talk to Molly for the forged documents.", molly, mollyLoc)
  self.talkToJonny = NpcStep:new(self, "Talk to Jonny the Beard in the Blue Moon Inn twice to start a fight.", jonny, jonnyLoc)
  self.killJonny = NpcStep:new(self, "Fight Jonny the Beard.", jonnyFighting, jonnyLoc)
  self.talkToDefeatedJonny = NpcStep:new(self, "Talk to Jonny the Beard to get the black arm.", jonny, jonnyLoc)
  self.giveKatrineArm = NpcStep:new(
    self,
    "Give Katrine the arm and join the Black Arm Gang.",
    katrine,
    katrineLoc,
    self.blackArm:copy():hideConditioned(self.armHandedIn) --removes the requirement if its handed over, in case player drops dialog before joining
  ):addDialogStep("I've got your arm.", "I want to join the Black Arm Gang.")
  self.talkToMoira = NpcStep:new(self, "Talk to Moira for the forged documents.", moira, moiraLoc)
  self.talkToWestClerk = NpcStep:new(
    self,
    "Talk to the Skeleton clerk in the west bank.",
    westClerk,
    westClerkLoc,
    self.forgedDocument:copy():hideConditioned(self.bothPiecesTaken)
  ):addDialogStep("I'm here for the Shield of Arrav.")
  self.talkToEastClerk =
    NpcStep
      :new(self, "Talk to the Skeleton clerk.", eastClerk, eastClerkLoc, self.forgedDocument:copy():hideConditioned(self.bothPiecesTaken))
      :addDialogStep("I'm here for the Shield of Arrav.")
  self.returnToOrlando = NpcStep:new(
    self,
    "Bring the Shield of Arrav to Orlando Smith.",
    orlando,
    orlandoLoc,
    self.shield:copy():hideConditioned(self.shieldHandedIn)
  )

  self.combineShield = DetailedStep:new(
    self,
    "Use the two broken shield pieces on each other.",
    nil,
    self.westShieldPiece:copy():setHighlightInInventory(true),
    self.eastShieldPiece:copy():setHighlightInInventory(true)
  )

  self.climbLoweLadder = LocStep:new(self, "Climb up the ladder.", loweLadder, loweLadderLoc)
  self.takeEgg = LocStep:new(self, "Walk the marked route to the moving egg, then take it.", movingEgg, movingEggLoc):addRoute(
    wp(3746, 9056, 1),
    wp(3746, 9055, 1),
    wp(3748, 9055, 1),
    wp(3748, 9058, 1),
    wp(3745, 9058, 1),
    wp(3745, 9057, 1),
    wp(3743, 9057, 1),
    wp(3743, 9055, 1),
    wp(3742, 9055, 1),
    wp(3742, 9053, 1),
    wp(3743, 9053, 1),
    wp(3743, 9052, 1),
    wp(3745, 9052, 1),
    wp(3745, 9053, 1),
    wp(3747, 9053, 1),
    wp(3747, 9052, 1),
    wp(3748, 9052, 1)
  )
  self.openMollyDoor = LocStep:new(self, "Go through the door west of Straven to Molly's room.", phoenixDoor, phoenixDoorLoc)
  self.openMoiraDoor = LocStep:new(self, "Go through the door north of Katrine to Moira's room.", blackArmDoor, blackArmDoorLoc)
  self.climbUpEastBank = LocStep:new(self, "Climb up the stairs in the east bank.", eastBankStairsUp, eastBankStairsUpLoc)
  self.climbDownEastBank = LocStep:new(self, "Climb down the stairs.", eastBankStairsDown, eastBankStairsDownLoc)

  self.confirmJoinPhoenix = NewVarrock.confirmStep(self, "Click Yes to join the Phoenix Gang.")
  self.confirmJoinBlackArm = NewVarrock.confirmStep(self, "Click Yes to join the Black Arm Gang.")

  self.enterNewVarrock = NewVarrock.enterStep(self)

  self.chooseGang = ConditionalStep:new(self, self.chooseStravenOrKatrine, "Choose a gang to join.")
    :addStep(self.phoenixUnknown, self.chooseBaraekOrKatrine)
    :addStep(self.blackArmUnknown, self.chooseStravenOrCharlie)
  self.getEgg = ConditionalStep:new(self, self.climbLoweLadder, "Take the moving egg upstairs in the bow shop.")
    :addStep(self.inLoweUpstairs, self.takeEgg)
  self.getMollyDocuments = ConditionalStep:new(self, self.openMollyDoor, "Get the forged documents from Molly.")
    :addStep(self.inMollyRoom, self.talkToMolly)
  self.phoenixPath = ConditionalStep
    :new(self, self.talkToLowe, "Join the Phoenix Gang.")
    :addStep(self.confirmOpen, self.confirmJoinPhoenix)
    :addStep(self.phoenixJoined, self.getMollyDocuments)
    :addStep(self.eggHatched, self.giveStravenEgg) --registers eggHatched so the egg's hideConditioned updates
    :addStep(Logic.AND(self.eggTaken, Logic.NOT(self.phoenixEgg)), self.talkToLowe) --egg destroyed, Lowe gives it back
    :addStep(self.phoenixHasEgg, self.giveStravenEgg)
    :addStep(self.phoenixGettingEgg, self.getEgg)
  self.getMoiraDocuments = ConditionalStep:new(self, self.openMoiraDoor, "Get the forged documents from Moira.")
    :addStep(self.inMoiraRoom, self.talkToMoira)
  self.blackArmPath = ConditionalStep
    :new(self, self.talkToJonny, "Join the Black Arm Gang.")
    :addStep(self.confirmOpen, self.confirmJoinBlackArm)
    :addStep(self.blackArmJoined, self.getMoiraDocuments)
    :addStep(self.armHandedIn, self.giveKatrineArm) --registers armHandedIn so the arm's hideConditioned updates
    :addStep(Logic.AND(self.armTaken, Logic.NOT(self.blackArm)), self.talkToDefeatedJonny) --arm destroyed, Jonny gives it back
    :addStep(self.blackArmHasArm, self.giveKatrineArm)
    :addStep(self.jonnyDefeated, self.talkToDefeatedJonny)
    :addStep(self.fightingJonny, self.killJonny)
  -- west first because the east bank is closer to the museum at the end
  self.restoreShield = ConditionalStep
    :new(self, self.returnToOrlando, "Restore the Shield of Arrav.")
    :addStep(self.shieldHandedIn, self.returnToOrlando) --registers shieldHandedIn so the shield's hideConditioned updates
    :addStep(Logic.AND(self.inEastBankUpstairs, Logic.NOT(self.needsEastPiece)), self.climbDownEastBank)
    :addStep(Logic.AND(self.westShieldPiece, self.eastShieldPiece), self.combineShield)
    :addStep(self.inEastBankUpstairs, self.talkToEastClerk)
    :addStep(Logic.AND(self.needsDocument, self.phoenixHasDocuments), self.getMollyDocuments)
    :addStep(self.needsDocument, self.getMoiraDocuments)
    :addStep(self.needsWestPiece, self.talkToWestClerk)
    :addStep(self.needsEastPiece, self.climbUpEastBank)
  self.mainQuest = ConditionalStep
    :new(self, self.chooseGang, "Restore the Shield of Arrav.")
    :addStep(Logic.NOT(self.orlandoTalkDone), self.startQuest)
    :addStep(self.hasDocuments, self.restoreShield)
    :addStep(self.onPhoenixPath, self.phoenixPath) --technically, the player could be on both paths, but then we just default to phoenix
    :addStep(self.onBlackArmPath, self.blackArmPath)
end

function DoDShieldOfArrav:loadSteps()
  local insideNewVarrock = ConditionalStep:gated(self, Logic.NOT(self.inNewVarrock), self.enterNewVarrock)
  local steps = {}
  steps[0] = insideNewVarrock(self.startQuest)
  steps[5] = insideNewVarrock(self.mainQuest)
  steps[10] = insideNewVarrock(self.restoreShield)

  return steps
end

function DoDShieldOfArrav:getCombatRequirements()
  return {
    Combat:new("Jonny the Beard (Black Arm Gang only)", jonnyFighting),
  }
end

function DoDShieldOfArrav:getRequiredItems() return self.itemReqs end

function DoDShieldOfArrav:getSections()
  return {
    Section:new("Getting started", { self.enterNewVarrock, self.startQuest, self.chooseGang }),
    Section:new("Phoenix Gang", {
      self.talkToLowe,
      self.climbLoweLadder,
      self.takeEgg,
      self.giveStravenEgg,
      self.confirmJoinPhoenix,
      self.openMollyDoor,
      self.talkToMolly,
    }),
    Section:new("Black Arm Gang", {
      self.talkToJonny,
      self.killJonny,
      self.talkToDefeatedJonny,
      self.giveKatrineArm,
      self.confirmJoinBlackArm,
      self.openMoiraDoor,
      self.talkToMoira,
    }),
    Section:new("Finishing up", {
      self.talkToWestClerk,
      self.climbUpEastBank,
      self.talkToEastClerk,
      self.climbDownEastBank,
      self.combineShield,
      self.returnToOrlando,
    }),
  }
end

function DoDShieldOfArrav:getRewards()
  return {
    Reward:new("First time:"),
    Reward:questPoints(1),
    Reward:experience(SkillType.THIEVING, 100),
    Reward:item("Zemomarks", 60, id.Obj.Q200_ZEMOMARK),
    Reward:item("Lockpick", 1, id.Obj.Q200_LOCKPICK),
    Reward:item("Mithril grapple", 1, id.Obj.Q200_GRAPPLE),
    Reward:item("Mithril crossbow", 1, id.Obj.Q200_CROSSBOW),
    Reward:new("On repeats:"),
    Reward:item("Zemomarks", 60, id.Obj.Q200_ZEMOMARK),
    Reward:item("Lockpick", 1, id.Obj.Q200_LOCKPICK),
    Reward:item("Mithril grapple", 1, id.Obj.Q200_GRAPPLE),
    Reward:item("Mithril crossbow", 1, id.Obj.Q200_CROSSBOW),
  }
end

function DoDShieldOfArrav:getReplayAction() return "Next subquest: Demon Slayer" end

function DoDShieldOfArrav:startReplay() UI.onSelectHelper("quest", "Dimension of Disaster: Demon Slayer") end

return DoDShieldOfArrav
