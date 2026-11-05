--[[To reset:
To mimic a normal replay:
!setvar Q200_DOV_BASEVAR1 0
!setvar Q200_ARRAV 0
!setvar Q200_WATERING_CAN 0

to mimic a 'fresh account' run:
!setvar Q200_DOV_BASEVAR1 0
!setvar Q200_ARRAV 0
!setvar Q200_WATERING_CAN 0
!setvar Q200_DOV_STRIP1 0
!setvar Q200_DOV_STRIP2 0
!setvar Q200_DOV_STRIP3 0
!setvar Q200_DOV_STRIP4 0
!setvar Q200_ZOMBIE_OVERRIDE 0
!setvar Q200_ACHIEVEMENT_SCRY 0
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local ShopStep = require("src/steps/shop")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NewVarrock = require("quests/dimension-of-disaster/new-varrock")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class DoDDefenderOfVarrock: QuestHelper
local DoDDefenderOfVarrock = QuestHelper:new("Dimension of Disaster: Defender of Varrock", "Q200_DOV")

local reldo = id.NPC.Q200_RELDO
local reldoLoc = wp(3713, 9121, 0)
local arrav = NewVarrock.npc.arrav
local arravLoc = NewVarrock.loc.arrav
local armouredZombies = NewVarrock.npc.armouredZombies
local tinSoldier = id.NPC.Q200_PALACE_LVL1_BOT
local tinSoldierLoc = wp(3708, 9115, 1)
local trialAnnouncer = id.NPC.Q200_BOTOFF
local trialAnnouncerLoc = wp(3764, 9058, 0)
local auburyLoc = NewVarrock.loc.aubury
local saniLoc = NewVarrock.loc.sani

local bookshelf = id.Loc.Q200_PALACE_LVL0_WALL_INNER_SHELVES_02
local bookshelfLoc = wp(3706, 9122, 0)
local balcony = id.Loc.Q200_PALACE_LVL1_LANDING_CLICKZONE
local balconyLoc = wp(3724, 9134, 1)
local redBarrierNoKeystone = id.Loc.Q200_PALACE_DOOR_RED_NO_KEYSTONE_CHILD
local redBarrier = id.Loc.Q200_PALACE_DOOR_RED_CHILD
local firstBarrierLoc = wp(3732, 9119, 1)
local secondBarrierLoc = wp(3716, 9119, 1)
local operatingRoomBarrierLoc = wp(3712, 9115, 1)
local scryingRoomBarrierLoc = wp(3717, 9136, 1)
local scryingPool = id.Loc.Q200_SCRYING_POOL
local scryingPoolLoc = wp(3715, 9140, 1)
local humanDetectionSpell = id.Loc.Q200_HUMAN_DETECTION_SPELL
local humanDetectionSpellLoc = wp(3712, 9123, 1)
local labDesk = id.Loc.Q200_PALACE_LVL1_CONTAINER_CODE_KEY
local labDeskLoc = wp(3707, 9123, 1)
local safe = {
  id.Loc.Q200_PALACE_LVL1_RELIQUARY_DECODER_DOOR_LOCKED,
  id.Loc.Q200_PALACE_LVL1_RELIQUARY_DECODER_DOOR_UNLOCKED,
}
local safeLoc = wp(3707, 9140, 1)
local blackPrism = {
  id.Loc.Q200_PALACE_LVL1_RELIQUARY_BLACK_PRISM_INTACT,
  id.Loc.Q200_PALACE_LVL1_RELIQUARY_BLACK_PRISM_SMASHED,
}
local blackPrismLoc = wp(3705, 9142, 1)

function DoDDefenderOfVarrock:setupZones()
  self.afterFirstBarrier = Zone:new(wp(3717, 9112, 1), wp(3732, 9126, 1))
  self.afterSecondBarrier = Zone:new(wp(3713, 9112, 1), wp(3716, 9126, 1))
  self.operatingRoom = Zone:new(wp(3706, 9112, 1), wp(3712, 9118, 1))
  self.scryingRoom = Zone:new(wp(3702, 9128, 1), wp(3717, 9145, 1))
  self.lab = Zone:new(wp(3706, 9120, 1), wp(3712, 9126, 1))
end

function DoDDefenderOfVarrock:setupRequirements()
  self.zemomarks = NewVarrock.zemomarks(500)
  self.outfit = NewVarrock.zombieOutfit()
  self.heartNotes = ItemRequirement:new("Heart magic notes", id.Obj.Q200_HEART_NOTES)
  self.emptyVial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY)
  self.redMistVial = ItemRequirement:new("Vial of red mist", id.Obj.Q200_VIAL_MIST_RED)
  self.tinSoldierHead = ItemRequirement:new("Tin soldier head", id.Obj.Q200_BOT_HEAD)
  self.tinOre = ItemRequirement:new("Tin ore", id.Obj.TIN_ORE, 3)
  self.fireRunes = ItemRequirement:new("Fire rune", id.Obj.FIRERUNE, 4)
  self.fireStaff = ItemRequirement:new("Staff of fire", id.Obj.STAFF_OF_FIRE)
  self.fireRunesOrStaff = Logic.OR("4 fire runes or a staff of fire", self.fireRunes, self.fireStaff)
  self.fireRunesOrEquippedStaff = Logic.OR("4 fire runes or an equipped fire staff", self.fireRunes, self.fireStaff:copy():equipped())
  self.natureRune = ItemRequirement:new("Nature rune", id.Obj.NATURERUNE)
  self.decoderStrips = NewVarrock.decoderStrips()

  self.itemReqs = { --copies so they don't set obtainable on task view
    self.zemomarks:copy():setNote("Not needed with the New Varrock Zombie override"),
    self.emptyVial:quantity(2):setObtainableDuringQuest(),
    self.tinOre:copy():setObtainableDuringQuest(),
    Logic.OR("4 fire runes or a staff of fire", self.fireRunes:copy():setObtainableDuringQuest(), self.fireStaff),
    self.natureRune:copy():setObtainableDuringQuest(),
  }
  for _, piece in ipairs(self.outfit.itemReqs()) do
    table.insert(self.itemReqs, piece)
  end
  self.skillReqs = {
    SkillRequirement:new(SkillType.MAGIC, 43, false),
  }

  self.inNewVarrock = NewVarrock.inNewVarrock()
  self.inAfterFirstBarrier = ZoneRequirement:new(self.afterFirstBarrier)
  self.inAfterSecondBarrier = ZoneRequirement:new(self.afterSecondBarrier)
  self.inOperatingRoom = ZoneRequirement:new(self.operatingRoom)
  self.inScryingRoom = ZoneRequirement:new(self.scryingRoom)
  self.inLab = ZoneRequirement:new(self.lab)

  self.eavesdropped = VarRequirement:new("Q200_DOV_EAVESDROP1", 1)
  self.soldierUntouched = VarRequirement:new("Q200_DOV_BOT", 0)
  self.soldierNeedsHead = VarRequirement:new("Q200_DOV_BOT", 2)
  self.soldierNeedsRepair = VarRequirement:new("Q200_DOV_BOT", 4)
  self.soldierNeedsParts = Logic.OR(self.soldierNeedsHead, self.soldierNeedsRepair)
  self.controllingSoldier = VarRequirement:new("Q200_DOV_BOT", 10)
  self.codeSeen = VarRequirement:new("Q200_DOV_BOT", 12)
  self.soldierDoused = VarRequirement:new("Q200_DOV_BOT_DOUSED", 1)
  self.replaying = VarRequirement:new("Q200_COMPLETE", 1)

  -- the barriers need a vial of red mist, and dousing the tin soldier uses one up, so 2 until then
  self.enoughRedMist = Logic.OR(self.redMistVial:quantity(2), Logic.AND(self.soldierDoused, self.redMistVial))
  self.enoughVials = Logic.OR(
    self.enoughRedMist,
    Logic.AND(self.redMistVial, self.emptyVial),
    self.emptyVial:quantity(2),
    Logic.AND(self.soldierDoused, self.emptyVial)
  )

  self.auburyShopOpen = NewVarrock.shopOpenAt("Aubury's rune shop", auburyLoc)
  self.saniShopOpen = NewVarrock.shopOpenAt("Sani's ore shop", saniLoc)
  self.dialogOpen = DialogRequirement:active(true, false)
end

function DoDDefenderOfVarrock:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Reldo in the palace library.", reldo, reldoLoc):addDialogStep("Accept quest", "Arrav?")
  self.talkToArrav = NpcStep:new(self, "Talk to Arrav in the courtyard.", arrav, arravLoc)
    :addDialogStep("Would you be willing to bring down Zemouregal?")
  self.showReldoNotes = NpcStep:new(self, "Talk to Reldo again.", reldo, reldoLoc, self.heartNotes)
  self.inspectTinSoldier = NpcStep:new(self, "Inspect the tin soldier on the operating table.", tinSoldier, tinSoldierLoc)
  self.talkToTrialAnnouncer =
    NpcStep:new(self, "Talk to the Trial announcer by the east bank for a tin soldier head.", trialAnnouncer, trialAnnouncerLoc)
      :addDialogStep("Can I have a tin soldier head?", "I'd like to get ahead of the competition.")
  self.tradeAubury = NewVarrock.tradeAubury(self)
  self.tradeSani = NewVarrock.tradeSani(self)
  self.attachHead = NpcStep:new(self, "Inspect the tin soldier to attach its head.", tinSoldier, tinSoldierLoc, self.tinSoldierHead)
    :addDialogStep("Yes.")
  self.repairTinSoldier = NpcStep:new(
    self,
    "Inspect the tin soldier to repair it.",
    tinSoldier,
    tinSoldierLoc,
    self.tinOre,
    self.fireRunesOrEquippedStaff,
    self.natureRune
  ):addDialogStep("Go-go, roboto!")
  self.douseTinSoldier = NpcStep:new(self, "Inspect the tin soldier to douse it in red mist.", tinSoldier, tinSoldierLoc, self.redMistVial)
    :addDialogStep("Yes.")
  self.finishWithArrav = NpcStep:new(self, "Talk to Arrav in the courtyard.", arrav, arravLoc)

  self.watchEavesdrop = DetailedStep:new(self, "Watch the cutscene and continue the dialogue.")
  self.equipFireStaff = DetailedStep:new(self, "Equip the staff of fire.", nil, self.fireStaff:copy():equipped())

  self.searchBookshelf = LocStep:new(self, "Search the northern-most bookshelf on the west wall of the library.", bookshelf, bookshelfLoc)
  self.listenToZemouregal = LocStep:new(self, "Go north and listen to Zemouregal over the balcony.", balcony, balconyLoc)
  self.enterFirstBarrier =
    LocStep:new(self, "Go west through the red barrier in the hallway.", redBarrierNoKeystone, firstBarrierLoc, self.redMistVial)
      :addCoords(firstBarrierLoc)
  self.enterSecondBarrier = LocStep
    :new(self, "Go west through the next red barrier.", redBarrierNoKeystone, secondBarrierLoc, self.redMistVial)
    :addCoords(secondBarrierLoc)
  self.enterOperatingRoom =
    LocStep:new(self, "Go west through the red barrier into the operating room.", redBarrier, operatingRoomBarrierLoc, self.redMistVial)
      :addCoords(operatingRoomBarrierLoc)
  self.enterScryingRoom =
    LocStep:new(self, "Go west through the red barrier next to the balcony.", redBarrier, scryingRoomBarrierLoc, self.redMistVial)
      :addCoords(scryingRoomBarrierLoc)
  self.leaveOperatingRoom = LocStep:new(self, "Go east through the red barrier.", redBarrier, operatingRoomBarrierLoc, self.redMistVial)
    :addCoords(operatingRoomBarrierLoc)
  self.leaveSecondBarrier = LocStep:new(self, "Go east through the red barrier.", redBarrierNoKeystone, secondBarrierLoc, self.redMistVial)
    :addCoords(secondBarrierLoc)
  self.leaveFirstBarrier =
    LocStep:new(self, "Go east through the red barrier to the hallway.", redBarrierNoKeystone, firstBarrierLoc, self.redMistVial)
      :addCoords(firstBarrierLoc)
  self.leaveScryingRoom = LocStep
    :new(self, "Go east through the red barrier to the hallway.", redBarrier, scryingRoomBarrierLoc, self.redMistVial)
    :addCoords(scryingRoomBarrierLoc)
  self.searchStripsCrate = NewVarrock.stripsCrateStep(self)
  self.controlTinSoldier = LocStep:new(
    self,
    "Use the scrying pool in the north-east corner of the room to take control of the tin soldier.",
    scryingPool,
    scryingPoolLoc
  ):addDialogStep("Control the tin soldier")
  self.passHumanDetectionSpell =
    LocStep:new(self, "As the tin soldier, go through the human-detection spell.", humanDetectionSpell, humanDetectionSpellLoc)
  self.searchLabDesk = LocStep:new(self, "As the tin soldier, search Zemouregal's lab desk for the code.", labDesk, labDeskLoc)
  self.enterCode =
    NewVarrock.decoderCodeStep(self, "Q200_DOV_STRIP", "the treasure room safe in the north-west corner", safe, safeLoc, self.decoderStrips)
  self.enterFoundCode = LocStep:new(self, "Open the treasure room safe in the north-west corner.", safe, safeLoc, self.decoderStrips)
  self.smashPrism = LocStep:new(self, "Click the safe again to go inside, then smash the black prism.", blackPrism, blackPrismLoc)

  self.takeVials = NewVarrock.kitchenVialsStep(self, "Take 2 vials from the table in the palace kitchen, on the east side.")
  self.takeVial = NewVarrock.kitchenVialsStep(self, "Take a vial from the table in the palace kitchen, on the east side.")

  self.buyFireRunes =
    NewVarrock.freeStockStep(self, "Take 4 fire runes. If you're out of free ones, buy them instead.", id.Obj.FIRERUNE, auburyLoc)
  self.buyNatureRune = ShopStep:new(self, "Buy a nature rune.", id.Obj.NATURERUNE, auburyLoc)
  self.buyTinOre = ShopStep:new(self, "Buy 3 tin ore.", id.Obj.TIN_ORE, saniLoc)

  self.enterNewVarrock = NewVarrock.enterStep(self)
  self.palace = NewVarrock.palaceStairs(self, self.outfit)

  -- the palace's upper floor is split by red barriers, so each target walks the player there from wherever they are
  local function toHallway(step, text)
    return ConditionalStep:new(self, self.palace.toUpstairs(step), text)
      :addStep(self.inOperatingRoom, self.leaveOperatingRoom)
      :addStep(self.inAfterSecondBarrier, self.leaveSecondBarrier)
      :addStep(self.inAfterFirstBarrier, self.leaveFirstBarrier)
      :addStep(self.inScryingRoom, self.leaveScryingRoom)
  end
  local function toOperatingRoom(step, text)
    return ConditionalStep:new(self, self.palace.toUpstairs(self.enterFirstBarrier), text)
      :addStep(self.inOperatingRoom, step)
      :addStep(self.inAfterSecondBarrier, self.enterOperatingRoom)
      :addStep(self.inAfterFirstBarrier, self.enterSecondBarrier)
      :addStep(self.inScryingRoom, self.leaveScryingRoom)
  end
  local function toScryingRoom(step, text)
    return ConditionalStep:new(self, self.palace.toUpstairs(self.enterScryingRoom), text)
      :addStep(self.inScryingRoom, step)
      :addStep(self.inOperatingRoom, self.leaveOperatingRoom)
      :addStep(self.inAfterSecondBarrier, self.leaveSecondBarrier)
      :addStep(self.inAfterFirstBarrier, self.leaveFirstBarrier)
  end
  local function toGroundFloor(step, text)
    return ConditionalStep:new(self, self.palace.toDownstairs(step), text)
      :addStep(self.inOperatingRoom, self.leaveOperatingRoom)
      :addStep(self.inAfterSecondBarrier, self.leaveSecondBarrier)
      :addStep(self.inAfterFirstBarrier, self.leaveFirstBarrier)
      :addStep(self.inScryingRoom, self.leaveScryingRoom)
  end

  self.beforeStart = ConditionalStep:new(self, self.startQuest, "Talk to Reldo in the palace library.")
    :addStep(Logic.NOT(self.outfit.has), self.palace.buyOutfit)
  self.getHeartNotes = ConditionalStep:new(self, self.searchBookshelf, "Find the Heart magic notes and show them to Reldo.")
    :addStep(self.heartNotes, self.showReldoNotes)

  self.getVials = toGroundFloor(self.takeVials, "Take 2 vials from the palace kitchen.")
  self.getVial = toGroundFloor(self.takeVial, "Take a vial from the palace kitchen.")
  self.getRedMist = toHallway(NewVarrock.redMistStep(self), "Kill armoured zombies and collect their red mist.")
  self.goListen = toHallway(self.listenToZemouregal, "Listen to Zemouregal over the balcony."):addStep(self.dialogOpen, self.watchEavesdrop)
  self.goInspectTinSoldier = toOperatingRoom(self.inspectTinSoldier, "Inspect the tin soldier.")
  self.getTinSoldierHead = toGroundFloor(self.talkToTrialAnnouncer, "Get a tin soldier head from the Trial announcer.")
  self.goAttachHead = toOperatingRoom(self.attachHead, "Attach the tin soldier's head.")
  self.buyRunes = toGroundFloor(
    ConditionalStep:new(self, self.tradeAubury)
      :addStep(Logic.AND(self.auburyShopOpen, Logic.NOT(self.fireRunesOrStaff)), self.buyFireRunes)
      :addStep(Logic.AND(self.auburyShopOpen, Logic.NOT(self.natureRune)), self.buyNatureRune),
    "Buy 4 fire runes and a nature rune from Aubury."
  )
  self.buyOre = toGroundFloor(
    ConditionalStep:new(self, self.tradeSani):addStep(Logic.AND(self.saniShopOpen, Logic.NOT(self.tinOre)), self.buyTinOre),
    "Buy 3 tin ore from Sani."
  )
  self.goRepair = toOperatingRoom(
    ConditionalStep:new(self, self.repairTinSoldier):addStep(Logic.NOT(self.fireRunesOrEquippedStaff), self.equipFireStaff),
    "Repair the tin soldier."
  )
  self.goDouse = toOperatingRoom(self.douseTinSoldier, "Douse the tin soldier in red mist.")
  self.getDecoderStrips = toHallway(self.searchStripsCrate, "Get the decoder strips.")

  -- with puzzle solvers on, the safe step shows the code from the strip vars; otherwise the player reads it off the decoder
  self.openSafe = PuzzleWrapperStep:new(self, self.enterCode, self.enterFoundCode)
  self.goControlSoldier = toScryingRoom(self.controlTinSoldier, "Take control of the tin soldier.")
  self.goOpenSafe = toScryingRoom(self.openSafe, "Open the treasure room safe.")
  self.findCode = ConditionalStep:new(self, self.goControlSoldier, "Find the code to Zemouregal's safe.")
    :addStep(Logic.AND(self.controllingSoldier, self.inLab), self.searchLabDesk)
    :addStep(self.controllingSoldier, self.passHumanDetectionSpell)
    :addStep(self.codeSeen, self.goOpenSafe)
  self.replayPalace = ConditionalStep:new(self, self.goOpenSafe, "Open Zemouregal's safe.")
    :addStep(Logic.NOT(Logic.OR(self.redMistVial, self.emptyVial)), self.getVial)
    :addStep(Logic.NOT(self.redMistVial), self.getRedMist)
    :addStep(Logic.NOT(self.decoderStrips), self.getDecoderStrips)
  self.infiltratePalace = ConditionalStep:new(self, self.goDouse, "Find the code to Zemouregal's safe.")
    :addStep(self.replaying, self.replayPalace)
    :addStep(Logic.NOT(self.enoughVials), self.getVials)
    :addStep(Logic.NOT(self.enoughRedMist), self.getRedMist)
    :addStep(Logic.AND(self.soldierDoused, Logic.NOT(self.decoderStrips)), self.getDecoderStrips)
    :addStep(self.soldierDoused, self.findCode)
    :addStep(Logic.NOT(self.eavesdropped), self.goListen)
    :addStep(self.soldierUntouched, self.goInspectTinSoldier)
    :addStep(Logic.AND(self.soldierNeedsHead, Logic.NOT(self.tinSoldierHead)), self.getTinSoldierHead)
    :addStep(Logic.AND(self.soldierNeedsParts, Logic.NOT(Logic.AND(self.fireRunesOrStaff, self.natureRune))), self.buyRunes)
    :addStep(Logic.AND(self.soldierNeedsParts, Logic.NOT(self.tinOre)), self.buyOre)
    :addStep(self.soldierNeedsHead, self.goAttachHead)
    :addStep(self.soldierNeedsRepair, self.goRepair)

  self.goSmashPrism = toScryingRoom(self.smashPrism, "Smash the black prism.")
  self.goFinish = toGroundFloor(self.finishWithArrav, "Talk to Arrav in the courtyard.")
end

function DoDDefenderOfVarrock:loadSteps()
  local insideNewVarrock = ConditionalStep:gated(self, Logic.NOT(self.inNewVarrock), self.enterNewVarrock)
  local steps = {}
  steps[0] = insideNewVarrock(self.beforeStart)
  steps[5] = insideNewVarrock(self.startQuest)
  steps[10] = insideNewVarrock(self.talkToArrav)
  steps[15] = insideNewVarrock(self.getHeartNotes)
  steps[20] = insideNewVarrock(self.getHeartNotes)
  steps[25] = insideNewVarrock(self.infiltratePalace)
  steps[30] = insideNewVarrock(self.goSmashPrism)
  steps[35] = insideNewVarrock(self.goFinish)
  steps[40] = insideNewVarrock(self.goFinish)

  return steps
end

function DoDDefenderOfVarrock:getCombatRequirements()
  return {
    Combat:new("2 Armoured zombies", armouredZombies, 42),
  }
end

function DoDDefenderOfVarrock:getRequiredItems() return self.itemReqs end

function DoDDefenderOfVarrock:getSkillRequirements() return self.skillReqs end

function DoDDefenderOfVarrock:getSections()
  return {
    Section:new("Getting started", {
      self.enterNewVarrock,
      self.palace.buyOutfit,
      self.startQuest,
      self.talkToArrav,
      self.getHeartNotes,
      self.getVials,
      self.getVial,
      self.getRedMist,
    }),
    Section:new("Fixing the tin soldier", {
      self.goListen,
      self.goInspectTinSoldier,
      self.getTinSoldierHead,
      self.buyRunes,
      self.buyOre,
      self.goAttachHead,
      self.goRepair,
      self.goDouse,
    }),
    Section:new("Freeing Arrav", {
      self.getDecoderStrips,
      self.goControlSoldier,
      self.passHumanDetectionSpell,
      self.searchLabDesk,
      self.goOpenSafe,
      self.goSmashPrism,
    }),
    Section:new("Finishing up", { self.goFinish }),
  }
end

function DoDDefenderOfVarrock:getRewards()
  return {
    Reward:questPoints(2),
    Reward:new("15,000 XP lamp (any combat skill)"),
    Reward:experience(SkillType.THIEVING, 10000),
    Reward:experience(SkillType.MAGIC, 10000),
    Reward:experience(SkillType.DEFENCE, 10000),
    Reward:experience(SkillType.CONSTRUCTION, 2000),
    Reward:item("Zemomarks", 600, id.Obj.Q200_ZEMOMARK),
  }
end

function DoDDefenderOfVarrock:getReplayAction() return "Next subquest: Curse of Arrav" end

function DoDDefenderOfVarrock:startReplay() UI.onSelectHelper("quest", "Dimension of Disaster: Curse of Arrav") end

return DoDDefenderOfVarrock
