--[[To reset:
!setvar BIOHAZARD 0
!setvar UPASS 0
!setvar REGICIDE_QUEST 0
!setvar ROVING_ELVES_QUEST 0
!setvar MOURNING_QUEST 0
!setvar MOURNING_QUEST_PART2 0
!setvar CATCON_1 0
!setvar WTL_VARP1 0
!setvar ME3_BASE 0
!setvar ME3_BASE2 0
!setvar ME3_BASE3 0
!setvar GLO3_VAR1 0
!setvar SEREN_PERM 0
!setvar FOTG2_PERM 0
]]
local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local MissingItemRequirement = require("src/requirements/missingitem")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  elena = { id = { id.NPC.ELENA2, id.NPC.ELENA2_VIS }, loc = wp(2594, 3337, 0) },
  jerico = { id = id.NPC.JERICO, loc = wp(2612, 3324, 0) },
  omart = { id = id.NPC.OMART, loc = wp(2559, 3266, 0) },
  mourner = { id = { id.NPC.MOURNERSTEW2, id.NPC.MOURNERSTEW2_APPEARANCE }, loc = wp(2550, 3327, 1) },
  kilron = { id = id.NPC.KILRON, loc = wp(2556, 3266, 0) },
  chemist = { id = id.NPC.CHEMIST, loc = wp(2933, 3210, 0) },
  hopsInRimmington = { id = id.NPC.DRUNK1, loc = wp(2930, 3220, 0) },
  chancyInRimmington = { id = id.NPC.GAMBLER1, loc = wp(2930, 3220, 0) },
  daVinciInRimmington = { id = id.NPC.ARTIST1, loc = wp(2930, 3220, 0) },
  hopsInVarrock = { id = id.NPC.DRUNK2, loc = wp(3270, 3390, 0) },
  chancyInVarrock = { id = id.NPC.GAMBLER2, loc = wp(3270, 3390, 0) },
  daVinciInVarrock = { id = id.NPC.ARTIST2, loc = wp(3270, 3390, 0) },
  shopOwner = { id = id.NPC.TAILORP, loc = wp(3281, 3397, 0) },
  guidor = { id = id.NPC.GUIDOR, loc = wp(3284, 3382, 0) },
  kingLathas = { id = { id.NPC.KINGLATHAS, id.NPC.KINGLATHAS_APPEARANCE }, loc = wp(2576, 3296, 1) },
}

local loc = {
  jericosCupboard = { id = { id.Loc.JERICOSCUPBOARDSHUT, id.Loc.JERICOSCUPBOARDOPEN }, loc = wp(2611, 3326, 0) },
  pigeonCage = { loc = wp(2618, 3323, 0) },
  watchtower = { id = id.Loc.BIOWATCHTOWER, loc = wp(2562, 3301, 0) },
  openCageSpot = { loc = wp(2562, 3300, 0) },
  rottenApple = { loc = wp(2535, 3333, 0) },
  fence = { id = id.Loc.MOURNERSTEWFENCE, loc = wp(2541, 3331, 0) },
  cauldron = { id = id.Loc.MOURNERCAULDRON, loc = wp(2543, 3332, 0) },
  sarahsBox = { id = { id.Loc.BIONURSESCUPBOARDSHUT, id.Loc.BIONURSESCUPBOARDOPEN }, loc = wp(2516, 3278, 0) },
  hqDoor = { id = { id.Loc.MOURNERSTEWDOOR, id.Loc.MOURNERSTEWDOOR_NORMAL }, loc = wp(2551, 3320, 0) },
  hqStairs = { id = id.Loc.AREA_ARDOUGNE_POSH_SPIRALSTAIRS, loc = wp(2543, 3325, 0) },
  hqStairsTop = { id = id.Loc.AREA_ARDOUGNE_POSH_SPIRALSTAIRS_TOP, loc = wp(2543, 3325, 1) },
  cageGate = { id = { id.Loc.MOURNERQUATERS_GATEL, id.Loc.MOURNERQUATERS_GATER }, loc = wp(2552, 3325, 1) },
  distillatorCrate = { id = id.Loc.MOURNERCRATEUP, loc = wp(2554, 3327, 1) },
  ardougneBank = { id = id.Loc.AREA_ARDOUGNE_BANK_BOOTH, loc = wp(2656, 3283, 0) },
  rimmingtonBankChest = { id = { id.Loc.BANK_CHEST_CLOSED, id.Loc.BANK_CHEST_OPEN }, loc = wp(2947, 3222, 0) },
  varrockEastBank = { id = id.Loc.FAI_VARROCK_BANKBOOTH, loc = wp(3254, 3419, 0) },
  varrockPub = { loc = wp(3270, 3390, 0) },
  castleStairs = { id = id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_BOTTOM, loc = wp(2571, 3285, 0) },
}

---@type string?
local lastApprentice

---@class LastSpeaker: Requirement
---@field speaker string
---@field said WidgetTextRequirement
local LastSpeaker = setmetatable({}, Requirement)
LastSpeaker.__index = LastSpeaker

---@param speaker string
function LastSpeaker:new(speaker)
  local r = Requirement.new(self, speaker)
  r.speaker = speaker
  r.said = WidgetTextRequirement:new("static", { id.Component.CHAT_V2_LEFT__TITLE_TEXT }, { speaker }, true, false)
  return r
end

function LastSpeaker:_check()
  if self.said:check() then lastApprentice = self.speaker end
  return lastApprentice == self.speaker
end

---@class Biohazard: QuestHelper
local Biohazard = QuestHelper:new("Biohazard", "BIOHAZARD")

function Biohazard:setupZones()
  self.distillatorCage = Zone:new(wp(2552, 3324, 1), wp(2555, 3327, 1))
  self.rimmingtonAndPortSarim = Zone:new(wp(2880, 3200, 0), wp(3071, 3263, 0))
  self.varrock = Zone:new(wp(3200, 3328, 0), wp(3327, 3519, 0))
  self.mournerBackyard = Zone:new(wp(2542, 3328, 0), wp(2555, 3333, 0))
  self.westArdougne10 = Zone:new(wp(2460, 3279, 0), wp(2556, 3334, 0))
  self.westArdougne11 = Zone:new(wp(2460, 3279, 1), wp(2556, 3334, 1))
  self.westArdougne12 = Zone:new(wp(2460, 3279, 2), wp(2556, 3334, 2))
  self.westArdougne20 = Zone:new(wp(2434, 3305, 0), wp(2464, 3323, 0))
  self.westArdougne21 = Zone:new(wp(2434, 3305, 1), wp(2464, 3323, 1))
  self.westArdougne22 = Zone:new(wp(2434, 3305, 2), wp(2464, 3323, 2))
  self.westArdougne30 = Zone:new(wp(2510, 3265, 0), wp(2556, 3280, 0))
  self.westArdougne31 = Zone:new(wp(2510, 3265, 1), wp(2556, 3280, 1))
  self.westArdougne32 = Zone:new(wp(2510, 3265, 2), wp(2556, 3280, 2))
  self.mournersBuildingUpstairs = Zone:new(wp(2542, 3321, 1), wp(2555, 3327, 1))
  self.mournerBuilding1 = Zone:new(wp(2547, 3321, 0), wp(2555, 3327, 0))
  self.mournerBuilding2 = Zone:new(wp(2542, 3324, 0), wp(2546, 3327, 0))
  self.varrockSouthEast0 = Zone:new(wp(3265, 3376, 0), wp(3287, 3407, 0))
  self.varrockSouthEast1 = Zone:new(wp(3265, 3376, 1), wp(3287, 3407, 1))
  self.upstairsArdougneCastle = Zone:new(wp(2570, 3283, 1), wp(2590, 3310, 1))
  self.cageSpotsEastOfTower = Zone:new(wp(2564, 3300, 0), wp(2564, 3306, 0))
  self.cageSpotsSouthOfTower = Zone:new(wp(2559, 3300, 0), wp(2563, 3300, 0))
end

function Biohazard:setupRequirements()
  self.checkBirdFeed = ItemRequirement:new("Bird feed", { id.Obj.BIRDFEED }, 1):includeWorn()
  self.pigeonCage = ItemRequirement:new("Pigeon cage", id.Obj.PIGEONS, 1)
  self.checkBirdCage = ItemRequirement:new("Pigeon cage", { id.Obj.PIGEONS }, 1):includeWorn()
  self.birdFeed = ItemRequirement:new("Bird feed", id.Obj.BIRDFEED, 1):setHighlightInInventory(true)
  self.pigeonCagePigeons = ItemRequirement:new("Pigeon cage", id.Obj.PIGEONS, 1):setHighlightInInventory(true)
  self.rottenApple = ItemRequirement:new("Rotten apple", id.Obj.ROTTENAPPLES, 1):setHighlightInInventory(true):setRightClick()
  self.checkInMournerBackyard = ZoneRequirement:new(self.mournerBackyard)
  self.checkRottenApple = ItemRequirement:new("Rotten apple", { id.Obj.ROTTENAPPLES }, 1):includeWorn()
  self.checkInWestArdougne = Logic.OR(
    Logic.OR(ZoneRequirement:new(self.westArdougne10), ZoneRequirement:new(self.westArdougne11), ZoneRequirement:new(self.westArdougne12)),
    Logic.OR(ZoneRequirement:new(self.westArdougne20), ZoneRequirement:new(self.westArdougne21), ZoneRequirement:new(self.westArdougne22)),
    Logic.OR(ZoneRequirement:new(self.westArdougne30), ZoneRequirement:new(self.westArdougne31), ZoneRequirement:new(self.westArdougne32))
  )
  self.key = ItemRequirement:new("Key", id.Obj.MOURNERKEYTW, 1):setHighlightInInventory(true)
  self.inDistillatorCage = ZoneRequirement:new(self.distillatorCage)
  self.inRimmington = ZoneRequirement:new(self.rimmingtonAndPortSarim)
  self.inVarrock = ZoneRequirement:new(self.varrock)
  self.shopOpen = WidgetRequirement:new("interface", id.Interface.SHOP_MAIN, true, false)
  self.talkingToHops = LastSpeaker:new("Hops")
  self.talkingToChancy = LastSpeaker:new("Chancy")
  self.talkingToDaVinci = LastSpeaker:new("Da Vinci")
  self.checkKey = ItemRequirement:new("Key", { id.Obj.MOURNERKEYTW }, 1):includeWorn()
  self.checkUpstairsInMournerBuilding = ZoneRequirement:new(self.mournersBuildingUpstairs)
  self.checkInMournerBuilding = Logic.OR(ZoneRequirement:new(self.mournerBuilding1), ZoneRequirement:new(self.mournerBuilding2))
  self.medicalGownEquipped = ItemRequirement:new("Medical gown", id.Obj.DOCTOR_GOWN, 1):equipped()
  self.checkMedicalGown = ItemRequirement:new("Medical gown", { id.Obj.DOCTOR_GOWN }, 1):includeWorn()
  self.distillator = ItemRequirement:new("Distillator", id.Obj.DISTILLATOR, 1)
  self.checkDistillator = ItemRequirement:new("Distillator", { id.Obj.DISTILLATOR }, 1):includeWorn()
  self.plagueSample = ItemRequirement:new("Plague sample", id.Obj.PLAGUESAMPLE, 1)
  self.liquidHoney = ItemRequirement:new("Liquid honey", id.Obj.LIQUID_HONEY, 1)
  self.sulphuricBroline = ItemRequirement:new("Sulphuric broline", id.Obj.SULPHURIC_BROLINE, 1)
  self.ethenea = ItemRequirement:new("Ethenea", id.Obj.ETHENEA, 1)
  self.priestGownBottomEquipped = ItemRequirement:new("Priest gown (bottom)", id.Obj.PRIEST_ROBE, 1):equipped()
  self.priestGownTopEquipped = ItemRequirement:new("Priest gown (top)", id.Obj.PRIEST_GOWN, 1):equipped()
  self.sampleAvailable = self.plagueSample:copy():alsoCheckBank()
  self.honeyAvailable = self.liquidHoney:copy():alsoCheckBank()
  self.brolineAvailable = self.sulphuricBroline:copy():alsoCheckBank()
  self.etheneaAvailable = self.ethenea:copy():alsoCheckBank()
  self.missingSample = MissingItemRequirement:new("Plague sample missing from inventory and bank", id.Obj.PLAGUESAMPLE)
  self.missingVials = Logic.OR(
    MissingItemRequirement:new("Liquid honey missing from inventory and bank", id.Obj.LIQUID_HONEY),
    MissingItemRequirement:new("Sulphuric broline missing from inventory and bank", id.Obj.SULPHURIC_BROLINE),
    MissingItemRequirement:new("Ethenea missing from inventory and bank", id.Obj.ETHENEA)
  )
  self.carryingVials = Logic.AND(self.liquidHoney, self.sulphuricBroline, self.ethenea)
  self.bankedVial = Logic.OR(
    Logic.AND(Logic.NOT(self.liquidHoney), self.honeyAvailable),
    Logic.AND(Logic.NOT(self.sulphuricBroline), self.brolineAvailable),
    Logic.AND(Logic.NOT(self.ethenea), self.etheneaAvailable)
  )
  self.touchPaper = ItemRequirement:new("Touch paper", id.Obj.TOUCH_PAPER, 1)
  self.missingTouchPaper = MissingItemRequirement:new("Touch paper missing from inventory and bank", id.Obj.TOUCH_PAPER)
  self.checkInVarrockSouthEast = Logic.OR(ZoneRequirement:new(self.varrockSouthEast0), ZoneRequirement:new(self.varrockSouthEast1))
  self.checkLiquidHoney = ItemRequirement:new("Liquid honey", { id.Obj.LIQUID_HONEY }, 1):includeWorn()
  self.checkEthenea = ItemRequirement:new("Ethenea", { id.Obj.ETHENEA }, 1):includeWorn()
  self.checkSulphuricBroline = ItemRequirement:new("Sulphuric broline", { id.Obj.SULPHURIC_BROLINE }, 1):includeWorn()
  self.checkPriestGownBottom = ItemRequirement:new("Priest gown (bottom)", { id.Obj.PRIEST_ROBE }, 1):includeWorn():costs(5)
  self.checkPriestGownTop = ItemRequirement:new("Priest gown (top)", { id.Obj.PRIEST_GOWN }, 1):includeWorn():costs(5)
  self.priestGownBottomToBring = self.checkPriestGownBottom:copy():setObtainableDuringQuest()
  self.priestGownTopToBring = self.checkPriestGownTop:copy():setObtainableDuringQuest()
  self.priestGownCost = CostRequirement:new({ self.checkPriestGownTop, self.checkPriestGownBottom })
  self.checkHasPriestSet = Logic.AND(self.checkPriestGownBottom, self.checkPriestGownTop)
  self.checkHasChemicals = Logic.OR(self.checkEthenea, self.checkLiquidHoney, self.checkSulphuricBroline)
  self.checkIsUpstairsArdougneCastle = ZoneRequirement:new(self.upstairsArdougneCastle)
  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.threeFreeSlots = FreeInventorySlotRequirement:new(3)
  self.gownSlots = FreeSlotsRequirement:new({ self.checkPriestGownTop, self.checkPriestGownBottom })
  self.vialSlots = FreeSlotsRequirement:new({ self.checkLiquidHoney, self.checkEthenea, self.checkSulphuricBroline })
  self.varrockSlots = FreeSlotsRequirement:new({
    self.checkLiquidHoney,
    self.checkEthenea,
    self.checkSulphuricBroline,
    self.checkPriestGownTop,
    self.checkPriestGownBottom,
  })
  self.itemReqs = { self.priestGownTopToBring, self.priestGownBottomToBring, self.priestGownCost }
end

function Biohazard:setupSteps()
  self.talkToElena = NpcStep:new(self, "Talk to Elena in her house west of the northern Ardougne bank.", npc.elena.id, npc.elena.loc)
    :addDialogStep("Accept quest")
    :addTele()
  self.talkToJerico = NpcStep:new(self, "Talk to Jerico in his house south of the northern Ardougne bank", npc.jerico.id, npc.jerico.loc)
  self.getBirdFeed =
    LocStep:new(self, "Get bird feed from the cupboard in Jerico's house.", loc.jericosCupboard.id, loc.jericosCupboard.loc, self.freeSlot)
      :addCoords({ loc.jericosCupboard.loc })
  self.getPigeonCage = ObjStep:new(self, "Get a pigeon cage from behind Jerico's house.", id.Obj.PIGEONS, loc.pigeonCage.loc, self.freeSlot)
    :setAllowMultiple()
  self.investigateWatchtower = LocStep:new(
    self,
    "Use the bird feed on the watchtower fence near the entrance to West Ardougne.",
    loc.watchtower.id,
    loc.watchtower.loc,
    self.birdFeed,
    self.pigeonCage
  )
    :allowMultipleHighlights()
    :addIcon(id.Obj.BIRDFEED)
  self.prepareADistraction = ConditionalStep:new(self, self.investigateWatchtower, "Cause a distraction to the gate guards.")
    :addStep(Logic.NOR(self.checkBirdFeed), self.getBirdFeed)
    :addStep(Logic.NOR(self.checkBirdCage), self.getPigeonCage)
  self.clickPigeonCage = DetailedStep
    :new(self, "Open the Pigeon cage next to the watchtower.", loc.openCageSpot.loc, self.pigeonCagePigeons)
    :addHighlightZones({ self.cageSpotsEastOfTower, self.cageSpotsSouthOfTower })
  self.causeADistraction = ConditionalStep:new(self, self.getPigeonCage):addStep(self.checkBirdCage, self.clickPigeonCage)
  self.talkToOmartToEnterWestArdougne = NpcStep
    :new(self, "Talk to Omart, south of the watchtower, to enter West Ardougne.", npc.omart.id, npc.omart.loc)
    :addDialogStep("Ok, lets do it.", "Ok, let's do it.") --this angers me irrationally. The first time, it's the wrong spelling, after step 5, it's the correct spelling.
    :addTele()
  self.useRottenAppleOnCauldron = LocStep
    :new(self, "Use the rotten apple on the cauldron.", loc.cauldron.id, loc.cauldron.loc, self.rottenApple)
    :addCoords({ loc.cauldron.loc })
    :addIcon(id.Obj.ROTTENAPPLES)
  self.pickupRottenApple = ObjStep:new(
    self,
    "Pick up a rotten apple outside the headquarters fence, to the west.",
    id.Obj.ROTTENAPPLES,
    loc.rottenApple.loc,
    self.freeSlot
  )
  self.enterBackyardOfHeadquarters =
    LocStep:new(self, "Squeeze through the fence east to enter the Mourner's Headquarters yard.", loc.fence.id, loc.fence.loc)
      :addCoords({ loc.fence.loc })
  self.leaveYardForApple = LocStep:new(self, "Squeeze back through the fence.", loc.fence.id, loc.fence.loc):addCoords({ loc.fence.loc })
  self.pickupRottenApple:addSubSteps(self.leaveYardForApple)
  self.poisonFood = ConditionalStep:new(self, self.talkToOmartToEnterWestArdougne, "Poison the cauldron in Mourners HQ.")
    :addStep(Logic.AND(self.checkInMournerBackyard, self.checkRottenApple), self.useRottenAppleOnCauldron)
    :addStep(self.checkInMournerBackyard, self.leaveYardForApple)
    :addStep(Logic.AND(self.checkInWestArdougne, self.checkRottenApple), self.enterBackyardOfHeadquarters)
    :addStep(self.checkInWestArdougne, self.pickupRottenApple)
  self.exitBackyardOfHeadquarters =
    LocStep:new(self, "Squeeze back through the fence to leave the headquarters yard.", loc.fence.id, loc.fence.loc)
      :addCoords({ loc.fence.loc })
  self.searchCrateForDistillator =
    LocStep:new(self, "Search the crate that looks different.", loc.distillatorCrate.id, loc.distillatorCrate.loc, self.freeSlot)
      :addCoords({ loc.distillatorCrate.loc })
  self.openDistillatorGate = LocStep:new(self, "Use the key on the gate.", loc.cageGate.id, loc.cageGate.loc, self.key)
    :addIcon(id.Obj.MOURNERKEYTW)
    :allowMultipleHighlights()
  self.reachDistillator = ConditionalStep:new(self, self.openDistillatorGate)
    :addStep(self.inDistillatorCage, self.searchCrateForDistillator)
  self.searchCrateForDistillator:addSubSteps(self.openDistillatorGate)
  self.killMourner = NpcStep:new(self, "Kill one of the mourners.", npc.mourner.id, npc.mourner.loc, self.freeSlot)
  self.goUpstairsInMournerBuilding = LocStep:new(self, "Go upstairs.", loc.hqStairs.id, loc.hqStairs.loc):addCoords({ loc.hqStairs.loc })
  self.enterMournerHeadquarters = LocStep
    :new(self, "Enter the Mourners' Headquarters.", loc.hqDoor.id, loc.hqDoor.loc, self.medicalGownEquipped)
    :addCoords({ loc.hqDoor.loc })
  self.searchSarahsCupboard = LocStep:new(
    self,
    "Search the box in Nurse Sarah's house south-west of the West Ardougne church.",
    loc.sarahsBox.id,
    loc.sarahsBox.loc,
    self.freeSlot
  ):addCoords({ loc.sarahsBox.loc })
  self.infiltrateMourners = ConditionalStep:new(self, self.talkToOmartToEnterWestArdougne)
    :addStep(self.checkInMournerBackyard, self.exitBackyardOfHeadquarters)
    :addStep(self.inDistillatorCage, self.searchCrateForDistillator)
    :addStep(Logic.AND(self.checkKey, self.checkUpstairsInMournerBuilding), self.reachDistillator)
    :addStep(self.checkUpstairsInMournerBuilding, self.killMourner)
    :addStep(self.checkInMournerBuilding, self.goUpstairsInMournerBuilding)
    :addStep(Logic.AND(self.checkInWestArdougne, self.checkMedicalGown), self.enterMournerHeadquarters)
    :addStep(self.checkInWestArdougne, self.searchSarahsCupboard)
  self.goBackDownstairsInMournersHeadquarters = LocStep:new(
    self,
    "Return to Elena. Go back downstairs or teleport out.",
    loc.hqStairsTop.id,
    loc.hqStairsTop.loc,
    self.distillator,
    self.threeFreeSlots
  ):addCoords({ loc.hqStairsTop.loc })
  self.talkToKilron = NpcStep:new(
    self,
    "Talk to Kilron, south-east of the church, to get back to East Ardougne.",
    npc.kilron.id,
    npc.kilron.loc,
    self.distillator,
    self.threeFreeSlots
  ):addDialogStep("Yes I do.")
  self.talkToElenaWithDistillator =
    NpcStep:new(self, "Return to Elena.", npc.elena.id, npc.elena.loc, self.distillator, self.threeFreeSlots):addTele()
  self.returnToElenaWithDistillator = ConditionalStep:new(self, self.talkToOmartToEnterWestArdougne)
    :addStep(Logic.AND(self.checkUpstairsInMournerBuilding, self.checkDistillator), self.goBackDownstairsInMournersHeadquarters)
    :addStep(Logic.AND(self.checkDistillator, self.checkInWestArdougne), self.talkToKilron)
    :addStep(self.checkDistillator, self.talkToElenaWithDistillator)
    :addStep(self.inDistillatorCage, self.searchCrateForDistillator)
    :addStep(Logic.AND(self.checkKey, self.checkUpstairsInMournerBuilding), self.reachDistillator)
    :addStep(self.checkUpstairsInMournerBuilding, self.killMourner)
    :addStep(self.checkInMournerBuilding, self.goUpstairsInMournerBuilding)
    :addStep(Logic.AND(self.checkInWestArdougne, self.checkMedicalGown), self.enterMournerHeadquarters)
    :addStep(self.checkInWestArdougne, self.searchSarahsCupboard)
  self.replaceSupplies =
    NpcStep:new(self, "Return to Elena for replacements for the missing plague sample or chemical vials.", npc.elena.id, npc.elena.loc)
      :addDialogStep("I'm afraid I've lost some of the stuff that you gave me...")
  self.checkSuppliesAtBank = LocStep:new(
    self,
    "Please open your bank and check for the required items.",
    loc.ardougneBank.id,
    loc.ardougneBank.loc,
    self.liquidHoney,
    self.sulphuricBroline,
    self.ethenea
  ):allowMultipleHighlights()
  self.findSampleInBank =
    LocStep
      :new(self, "The helper can't tell where your plague sample is, please open your bank.", loc.ardougneBank.id, loc.ardougneBank.loc)
      :allowMultipleHighlights()
  self.talkToTheChemist = NpcStep:new(
    self,
    "Take the plague sample to the Chemist in Rimmington without teleporting with the sample.",
    npc.chemist.id,
    npc.chemist.loc,
    self.plagueSample,
    self.liquidHoney,
    self.sulphuricBroline,
    self.ethenea,
    self.freeSlot
  )
    :addDialogStep("Ask about Biohazard.", "It's ok, I'm Elena's friend.", "I just need some touch paper for a guy called Guidor.")
    :addTele()
  self.bankSampleForRimmington = LocStep:new(
    self,
    "Deposit the plague sample in a bank before teleporting. Keep the three chemical vials with you.",
    loc.ardougneBank.id,
    loc.ardougneBank.loc,
    self.plagueSample:copy():setHighlightInInventory(true)
  ):allowMultipleHighlights()
  self.withdrawSampleInRimmington = LocStep:new(
    self,
    "Withdraw the plague sample from the bank chest in Rimmington.",
    loc.rimmingtonBankChest.id,
    loc.rimmingtonBankChest.loc,
    self.freeSlot
  ):allowMultipleHighlights()
  self.travelToChemist = ConditionalStep:new(self, self.talkToTheChemist)
    :addStep(Logic.OR(self.missingSample, self.missingVials), self.replaceSupplies)
    :addStep(Logic.AND(self.inRimmington, self.plagueSample, self.carryingVials), self.talkToTheChemist)
    :addStep(self.inRimmington, self.withdrawSampleInRimmington)
    :addStep(Logic.NOT(self.sampleAvailable), self.findSampleInBank)
    :addStep(Logic.NOT(self.carryingVials), self.checkSuppliesAtBank)
    :addStep(self.plagueSample, self.bankSampleForRimmington)
  self.talkToTheChemist:addSubSteps(
    self.replaceSupplies,
    self.findSampleInBank,
    self.checkSuppliesAtBank,
    self.bankSampleForRimmington,
    self.withdrawSampleInRimmington
  )
  self.talkToGuidor = NpcStep:new(
    self,
    "Talk to Guidor in his house to the south.",
    npc.guidor.id,
    npc.guidor.loc,
    self.priestGownBottomEquipped,
    self.priestGownTopEquipped,
    self.plagueSample,
    self.sulphuricBroline,
    self.liquidHoney,
    self.ethenea,
    self.touchPaper
  ):addDialogStep(
    "I've come to ask your assistance in stopping a plague.",
    "I've been sent by your old pupil Elena.",
    "That's why Elena wanted you to do it."
  )
  self.talkToAsyffBuy =
    NpcStep:new(self, "Trade the fancy-dress shop owner.", npc.shopOwner.id, npc.shopOwner.loc, self.priestGownCost, self.gownSlots)
      :setRightClick()
  self.buyPriestTop =
    ShopStep:new(self, "Buy the priest gown top.", id.Obj.PRIEST_GOWN, npc.shopOwner.loc, self.priestGownCost, self.gownSlots)
  self.buyPriestBottom =
    ShopStep:new(self, "Buy the priest gown bottom.", id.Obj.PRIEST_ROBE, npc.shopOwner.loc, self.priestGownCost, self.gownSlots)
  self.buyPriestRobes = ConditionalStep:new(self, self.talkToAsyffBuy)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.checkPriestGownTop)), self.buyPriestTop)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.checkPriestGownBottom)), self.buyPriestBottom)
  self.talkToAsyffBuy:addSubSteps(self.buyPriestTop, self.buyPriestBottom)
  self.collectVials = NpcStep:new(
    self,
    "Talk to each apprentice for his liquid. If one no longer has it and it is not banked, return to Elena for a replacement.",
    { npc.hopsInVarrock.id, npc.chancyInVarrock.id, npc.daVinciInVarrock.id },
    npc.hopsInVarrock.loc,
    self.vialSlots
  )
    :setAllowMultipleHighlights()
    :setVarRequirements({
      [npc.hopsInVarrock.id] = self.checkSulphuricBroline,
      [npc.chancyInVarrock.id] = self.checkLiquidHoney,
      [npc.daVinciInVarrock.id] = self.checkEthenea,
    })
  self.giveApprentices = NpcStep:new(
    self,
    "Give each apprentice his liquid.",
    { npc.hopsInRimmington.id, npc.chancyInRimmington.id, npc.daVinciInRimmington.id },
    npc.hopsInRimmington.loc,
    self.sulphuricBroline:copy():hideConditioned(Logic.NOT(self.sulphuricBroline)),
    self.liquidHoney:copy():hideConditioned(Logic.NOT(self.liquidHoney)),
    self.ethenea:copy():hideConditioned(Logic.NOT(self.ethenea))
  )
    :setAllowMultipleHighlights()
    :setVarRequirements({
      [npc.hopsInRimmington.id] = Logic.NOT(self.sulphuricBroline),
      [npc.chancyInRimmington.id] = Logic.NOT(self.liquidHoney),
      [npc.daVinciInRimmington.id] = Logic.NOT(self.ethenea),
    })
    :addDialogStepWithExclusions("You give him the vial of sulphuric broline...", Logic.NOT(self.talkingToHops))
    :addDialogStepWithExclusions("You give him the vial of liquid honey...", Logic.NOT(self.talkingToChancy))
    :addDialogStepWithExclusions("You give him the vial of ethenea...", Logic.NOT(self.talkingToDaVinci))
  self.giveChemicalsPuzzle = PuzzleWrapperStep:new(
    self,
    self.giveApprentices,
    NpcStep:new(
      self,
      "Give each apprentice the liquid you think suits him.",
      { npc.hopsInRimmington.id, npc.chancyInRimmington.id, npc.daVinciInRimmington.id },
      npc.hopsInRimmington.loc
    ):setAllowMultipleHighlights()
  )
  self.withdrawVialsInRimmington = LocStep
    :new(
      self,
      "Withdraw any banked chemical vials from Rimmington's bank chest, then give them to Hops, Chancy and Da Vinci. Leave the plague sample banked for teleporting.",
      loc.rimmingtonBankChest.id,
      loc.rimmingtonBankChest.loc
    )
    :allowMultipleHighlights()
  self.bankSampleForVarrock = LocStep:new(
    self,
    "Deposit the plague sample.",
    loc.rimmingtonBankChest.id,
    loc.rimmingtonBankChest.loc,
    self.plagueSample:copy():setHighlightInInventory(true)
  ):allowMultipleHighlights()
  self.withdrawSampleInVarrock =
    LocStep
      :new(self, "Withdraw the plague sample from Varrock East bank.", loc.varrockEastBank.id, loc.varrockEastBank.loc, self.varrockSlots)
      :allowMultipleHighlights()
      :addTele()
  self.walkToVarrockPub = DetailedStep:new(
    self,
    "Pick up the chemicals from the apprentices in the south-eastern pub in Varrock.",
    loc.varrockPub.loc,
    self.plagueSample,
    self.touchPaper,
    self.varrockSlots
  )
  self.travelToVarrock = ConditionalStep:new(self, self.withdrawSampleInVarrock)
    :addStep(Logic.AND(self.inVarrock, self.plagueSample), self.walkToVarrockPub)
    :addStep(self.inVarrock, self.withdrawSampleInVarrock)
    :addStep(self.plagueSample, self.bankSampleForVarrock)
  self.replaceTouchPaper = NpcStep:new(self, "Talk to the Chemist in Rimmington.", npc.chemist.id, npc.chemist.loc)
    :addDialogStep("Ask about Biohazard.", "It's ok, I'm Elena's friend.", "I just need some touch paper for a guy called Guidor.")
    :addTele()
  self.bankSampleBeforeChemist = LocStep:new(
    self,
    "Deposit the plague sample in Varrock's east bank before teleporting back to the Chemist for touch paper.",
    loc.varrockEastBank.id,
    loc.varrockEastBank.loc,
    self.plagueSample:copy():setHighlightInInventory(true),
    self.freeSlot
  ):allowMultipleHighlights()
  self.returnToChemistForPaper = ConditionalStep:new(self, self.replaceTouchPaper)
    :addStep(self.inRimmington, self.replaceTouchPaper)
    :addStep(Logic.AND(self.inVarrock, self.plagueSample), self.bankSampleBeforeChemist)
    :addStep(self.plagueSample, self.bankSampleForRimmington)
  self.checkPaperInArdougne = LocStep:new(
    self,
    "Check your bank for touch paper and withdraw it. If it is missing, get a replacement from the Chemist in Rimmington.",
    loc.ardougneBank.id,
    loc.ardougneBank.loc
  ):allowMultipleHighlights()
  self.withdrawPaperInRimmington = LocStep:new(
    self,
    "Withdraw the touch paper from Rimmington's bank chest to bring to Guidor.",
    loc.rimmingtonBankChest.id,
    loc.rimmingtonBankChest.loc
  ):allowMultipleHighlights()
  self.withdrawPaperInVarrock =
    LocStep
      :new(self, "Withdraw the touch paper from Varrock's east bank to bring to Guidor.", loc.varrockEastBank.id, loc.varrockEastBank.loc)
      :allowMultipleHighlights()
  self.recoverTouchPaper = ConditionalStep:new(self, self.checkPaperInArdougne)
    :addStep(self.missingTouchPaper, self.returnToChemistForPaper)
    :addStep(self.inRimmington, self.withdrawPaperInRimmington)
    :addStep(self.inVarrock, self.withdrawPaperInVarrock)
  self.talkToGuidor:addSubSteps(
    self.replaceTouchPaper,
    self.bankSampleBeforeChemist,
    self.checkPaperInArdougne,
    self.withdrawPaperInRimmington,
    self.withdrawPaperInVarrock
  )
  self.smuggleInChemicals = ConditionalStep:new(self, self.travelToVarrock, "Ask Guidor in Varrock to check Elena's work.")
    :addStep(self.missingSample, self.replaceSupplies)
    :addStep(Logic.NOT(self.touchPaper), self.recoverTouchPaper)
    :addStep(Logic.AND(self.inRimmington, self.bankedVial), self.withdrawVialsInRimmington)
    :addStep(Logic.AND(self.inVarrock, Logic.OR(Logic.NOT(self.plagueSample), self.bankedVial)), self.withdrawSampleInVarrock)
    :addStep(
      Logic.AND(self.checkInVarrockSouthEast, self.checkLiquidHoney, self.checkEthenea, self.checkSulphuricBroline, self.checkHasPriestSet),
      self.talkToGuidor
    )
    :addStep(
      Logic.AND(self.checkInVarrockSouthEast, self.checkLiquidHoney, self.checkEthenea, self.checkSulphuricBroline),
      self.buyPriestRobes
    )
    :addStep(self.checkInVarrockSouthEast, self.collectVials)
    :addStep(Logic.AND(self.inRimmington, self.checkHasChemicals), self.giveChemicalsPuzzle)
  self.returnToElenaAfterSampling = NpcStep:new(self, "Return to Elena in Ardougne.", npc.elena.id, npc.elena.loc):addTele()
  self.informTheKing = NpcStep:new(self, "Talk to King Lathas in Ardougne Castle.", npc.kingLathas.id, npc.kingLathas.loc)
    :addDialogStep("I don't understand...")
  self.informTheKingGoUpstairs = LocStep:new(self, "Talk to King Lathas in Ardougne Castle.", loc.castleStairs.id, loc.castleStairs.loc)
    :addCoords({ loc.castleStairs.loc })
  self.talkToTheKing = ConditionalStep:new(self, self.informTheKingGoUpstairs)
    :addStep(self.checkIsUpstairsArdougneCastle, self.informTheKing)
  self.goUpstairsInMournerBuilding:addSubSteps(self.killMourner)
  self.searchSarahsCupboard:addSubSteps(self.exitBackyardOfHeadquarters)
  self.talkToElenaWithDistillator:addSubSteps(self.goBackDownstairsInMournersHeadquarters, self.talkToKilron)
  self.informTheKing:addSubSteps(self.informTheKingGoUpstairs)
  self.prepareADistraction:addSubSteps(self.investigateWatchtower, self.getBirdFeed, self.getPigeonCage, self.causeADistraction)
  self.viaOmartRow = DetailedStep:new(self, "Make your way into West Ardougne via Omart."):addSubSteps(self.talkToOmartToEnterWestArdougne)
  self.disguiseRow = DetailedStep:new(self, "Get a disguise from Nurse Sarah's house.")
    :addSubSteps(self.searchSarahsCupboard, self.exitBackyardOfHeadquarters, self.enterMournerHeadquarters)
  self.distillatorRow =
    DetailedStep:new(self, "Reclaim the distillator.")
      :addSubSteps(self.goUpstairsInMournerBuilding, self.killMourner, self.openDistillatorGate, self.searchCrateForDistillator)
  self.causeADistraction:setText(self.getPigeonCage:getText())
  self.causeADistraction:addSubSteps(self.getPigeonCage, self.clickPigeonCage)
  self.poisonFood:addSubSteps(
    self.talkToOmartToEnterWestArdougne,
    self.useRottenAppleOnCauldron,
    self.pickupRottenApple,
    self.enterBackyardOfHeadquarters
  )
  self.infiltrateMourners:setText(self.talkToOmartToEnterWestArdougne:getText())
  self.infiltrateMourners:addSubSteps(
    self.talkToOmartToEnterWestArdougne,
    self.exitBackyardOfHeadquarters,
    self.searchCrateForDistillator,
    self.killMourner,
    self.goUpstairsInMournerBuilding,
    self.enterMournerHeadquarters,
    self.searchSarahsCupboard
  )
  self.returnToElenaWithDistillator:setText(self.talkToOmartToEnterWestArdougne:getText())
  self.returnToElenaWithDistillator:addSubSteps(
    self.talkToOmartToEnterWestArdougne,
    self.goBackDownstairsInMournersHeadquarters,
    self.talkToKilron,
    self.talkToElenaWithDistillator,
    self.searchCrateForDistillator,
    self.killMourner,
    self.goUpstairsInMournerBuilding,
    self.enterMournerHeadquarters,
    self.searchSarahsCupboard
  )
  self.smuggleInChemicals:addSubSteps(self.talkToGuidor, self.talkToAsyffBuy, self.collectVials, self.giveChemicalsPuzzle)
  self.talkToTheKing:setText(self.informTheKingGoUpstairs:getText())
  self.talkToTheKing:addSubSteps(self.informTheKingGoUpstairs, self.informTheKing)
end

function Biohazard:loadSteps()
  return {
    [0] = self.talkToElena,
    [1] = self.talkToJerico,
    [2] = self.prepareADistraction,
    [3] = self.causeADistraction,
    [4] = self.talkToOmartToEnterWestArdougne,
    [5] = self.poisonFood,
    [6] = self.infiltrateMourners,
    [7] = self.returnToElenaWithDistillator,
    [10] = self.travelToChemist,
    [12] = self.smuggleInChemicals,
    [14] = self.returnToElenaAfterSampling,
    [15] = self.talkToTheKing,
  }
end

function Biohazard:getRequiredItems() return self.itemReqs end

function Biohazard:getCombatRequirements() return { Combat:new("Mourner", npc.mourner.id, 33) } end

function Biohazard:getWatchedRequirements() return { self.talkingToHops.said, self.talkingToChancy.said, self.talkingToDaVinci.said } end

function Biohazard:getSections()
  return {
    Section:new("Start the quest", { self.talkToElena }, {}, {}),
    Section:new("Getting back into West Ardougne", {
      self.talkToJerico,
      self.prepareADistraction,
      self.viaOmartRow,
    }, {}, {}),
    Section:new("Getting the Distillator", {
      self.poisonFood,
      self.disguiseRow,
      self.distillatorRow,
      self.talkToElenaWithDistillator,
    }, {}, {}),
    Section:new("Testing the plague sample", {
      self.talkToTheChemist,
      self.giveChemicalsPuzzle,
      self.smuggleInChemicals,
    }, {
      self.plagueSample,
      self.liquidHoney,
      self.ethenea,
      self.sulphuricBroline,
      self.priestGownTopToBring,
      self.priestGownBottomToBring,
    }, {}),
    Section:new("Revealing the truth", { self.returnToElenaAfterSampling, self.informTheKing }, {}, {}),
  }
end

function Biohazard:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.THIEVING, 1250),
    Reward:new("Full West Ardougne Access"),
    Reward:new("Combat Training Camp Access"),
  }
end

return Biohazard
