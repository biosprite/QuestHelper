local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local MissingItemRequirement = require("src/requirements/missingitem")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class Biohazard: QuestHelper
local Biohazard = QuestHelper:new("Biohazard", "BIOHAZARD")

---@return nil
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
end

---@return nil
function Biohazard:setupRequirements()
  self.checkBirdFeed = ItemRequirement:new("Bird feed", { id.Obj.BIRDFEED }, 1):includeWorn()
  self.pigeonCage = ItemRequirement:new("Pigeon cage", id.Obj.PIGEONS, 1)
  self.checkBirdCage = ItemRequirement:new("Pigeon cage", { id.Obj.PIGEONS }, 1):includeWorn()
  self.birdFeed = ItemRequirement:new("Bird feed", id.Obj.BIRDFEED, 1):setHighlightInInventory(true)
  self.pigeonCagePigeons = ItemRequirement:new("Pigeon cage", id.Obj.PIGEONS, 1):setHighlightInInventory(true)
  self.gasMaskEquipped = ItemRequirement:new("Gas mask", id.Obj.GASMASK, 1):equipped()
  self.rottenApple = ItemRequirement:new("Rotten apple", id.Obj.ROTTENAPPLES, 1):setHighlightInInventory(true)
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
  self.checkKey = ItemRequirement:new("Key", { id.Obj.MOURNERKEYTW }, 1):includeWorn()
  self.checkUpstairsInMournerBuilding = ZoneRequirement:new(self.mournersBuildingUpstairs)
  self.checkInMournerBuilding = Logic.OR(ZoneRequirement:new(self.mournerBuilding1), ZoneRequirement:new(self.mournerBuilding2))
  self.medicalGownEquipped = ItemRequirement:new("Medical gown (equipped)", id.Obj.DOCTOR_GOWN, 1):equipped()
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
  self.checkPriestGownBottom = ItemRequirement:new("Priest gown (bottom)", { id.Obj.PRIEST_ROBE }, 1):includeWorn()
  self.checkPriestGownTop = ItemRequirement:new("Priest gown (top)", { id.Obj.PRIEST_GOWN }, 1):includeWorn()
  self.checkHasPriestSet = Logic.AND(self.checkPriestGownBottom, self.checkPriestGownTop)
  self.coins10 = ItemRequirement:new("Coins", id.Obj.COINS, 10):includeMoneyPouch()
  self.checkHasChemicals = Logic.OR(self.checkEthenea, self.checkLiquidHoney, self.checkSulphuricBroline)
  self.checkIsUpstairsArdougneCastle = ZoneRequirement:new(self.upstairsArdougneCastle)
  self.gasMask = ItemRequirement:new("Gas mask", id.Obj.GASMASK, 1):includeWorn()
  self.teleportToArdougne3 = ItemRequirement:new("Teleport to Ardougne", id.Obj.POH_TABLET_ARDOUGNETELEPORT, 3)
  self.portSarimLodestoneForRimmington = Requirement:new("Port Sarim lodestone for Rimmington")
  self.teleportToVarrock = ItemRequirement:new("Teleport to Varrock", id.Obj.POH_TABLET_VARROCKTELEPORT, 1)
  self.itemReqs = { self.gasMask, self.checkPriestGownTop, self.checkPriestGownBottom }
  self.itemRecs = { self.teleportToArdougne3, self.portSarimLodestoneForRimmington, self.teleportToVarrock }
end

---@return nil
function Biohazard:setupSteps()
  self.talkToElena = NpcStep
    :new(self, "Talk to Elena in her house west of the northern Ardougne bank.", id.NPC.ELENA2_VIS, wp(2592, 3336, 0))
    :addDialogStep("Yes.")
  self.talkToJerico = NpcStep:new(self, "Talk to Jerico in his house south of the northern Ardougne bank", id.NPC.JERICO, wp(2612, 3324, 0))
  self.getBirdFeed = LocStep:new(
    self,
    "Get bird feed from the cupboard in Jerico's house.",
    { id.Loc.JERICOSCUPBOARDSHUT, id.Loc.JERICOSCUPBOARDOPEN },
    wp(2611, 3326, 0)
  ):addCoords({ wp(2611, 3326, 0) })
  self.getPigeonCage =
    ObjStep:new(self, "Get a pigeon cage from behind Jerico's house.", id.Obj.PIGEONS, wp(2618, 3323, 0), self.pigeonCage)
  self.investigateWatchtower = LocStep:new(
    self,
    "Use the bird feed on the watchtower fence near the entrance to West Ardougne.",
    id.Loc.BIOWATCHTOWER,
    wp(2562, 3301, 0),
    self.birdFeed,
    self.pigeonCage
  )
    :addCoords({ wp(2562, 3301, 0) })
    :addIcon(id.Obj.BIRDFEED)
  self.prepareADistraction = ConditionalStep:new(self, self.investigateWatchtower)
    :addStep(Logic.NOR(self.checkBirdFeed), self.getBirdFeed)
    :addStep(Logic.NOR(self.checkBirdCage), self.getPigeonCage)
  self.clickPigeonCage = DetailedStep:new(self, "Open the Pigeon cage next to the watchtower.", wp(2562, 3300, 0), self.pigeonCagePigeons)
    :addTileMarkers(wp(2562, 3300, 0))
  self.causeADistraction = ConditionalStep:new(self, self.getPigeonCage):addStep(self.checkBirdCage, self.clickPigeonCage)
  self.talkToOmartToEnterWestArdougne =
    NpcStep
      :new(self, "Talk to Omart, south of the watchtower, to enter West Ardougne.", id.NPC.OMART, wp(2559, 3266, 0), self.gasMaskEquipped)
      :addDialogStep("Ok, lets do it.")
  self.useRottenAppleOnCauldron =
    LocStep:new(self, "Use the rotten apple on the cauldron.", id.Loc.MOURNERCAULDRON, wp(2543, 3332, 0), self.rottenApple)
      :addCoords({ wp(2543, 3332, 0) })
      :addIcon(id.Obj.ROTTENAPPLES)
  self.pickupRottenApple = ObjStep:new(
    self,
    "Pick up a rotten apple outside the headquarters fence, to the west.",
    id.Obj.ROTTENAPPLES,
    wp(2535, 3333, 0),
    self.rottenApple
  )
  self.enterBackyardOfHeadquarters = LocStep:new(
    self,
    "Squeeze through the fence to enter the Mourner's Headquarters yard in the north east of West Ardougne.",
    id.Loc.MOURNERSTEWFENCE,
    wp(2541, 3331, 0)
  ):addCoords({ wp(2541, 3331, 0) })
  self.leaveYardForApple = LocStep:new(
    self,
    "Squeeze back through the fence, then pick up a rotten apple to the west.",
    id.Loc.MOURNERSTEWFENCE,
    wp(2541, 3331, 0)
  )
  self.pickupRottenApple:addSubSteps(self.leaveYardForApple)
  self.poisonFood = ConditionalStep:new(self, self.talkToOmartToEnterWestArdougne)
    :addStep(Logic.AND(self.checkInMournerBackyard, self.checkRottenApple), self.useRottenAppleOnCauldron)
    :addStep(self.checkInMournerBackyard, self.leaveYardForApple)
    :addStep(Logic.AND(self.checkInWestArdougne, self.checkRottenApple), self.enterBackyardOfHeadquarters)
    :addStep(self.checkInWestArdougne, self.pickupRottenApple)
  self.exitBackyardOfHeadquarters =
    LocStep:new(self, "Squeeze back through the fence to leave the headquarters yard.", id.Loc.MOURNERSTEWFENCE, wp(2541, 3331, 0))
      :addCoords({ wp(2541, 3331, 0) })
  self.searchCrateForDistillator =
    LocStep:new(self, "Search the crate in the caged area for Elena's Distillator.", id.Loc.MOURNERCRATEUP, wp(2554, 3327, 1))
      :addCoords({ wp(2554, 3327, 1) })
  self.openDistillatorGate = LocStep:new(
    self,
    "Use the key on the gate to reach the distillator crate.",
    { id.Loc.MOURNERQUATERS_GATEL, id.Loc.MOURNERQUATERS_GATER },
    wp(2552, 3325, 1),
    self.key
  ):addIcon(id.Obj.MOURNERKEYTW)
  self.reachDistillator = ConditionalStep:new(self, self.openDistillatorGate)
    :addStep(self.inDistillatorCage, self.searchCrateForDistillator)
  self.searchCrateForDistillator:addSubSteps(self.openDistillatorGate)
  self.killMourner =
    NpcStep:new(self, "Kill the mourner here for a key to the caged area.", id.NPC.MOURNERSTEW2_APPEARANCE, wp(2549, 3325, 1))
  self.goUpstairsInMournerBuilding =
    LocStep:new(self, "Go upstairs and kill the mourner.", id.Loc.AREA_ARDOUGNE_POSH_SPIRALSTAIRS, wp(2543, 3325, 0))
      :addCoords({ wp(2543, 3325, 0) })
  self.enterMournerHeadquarters = LocStep:new(
    self,
    "Enter the Mourners' Headquarters whilst wearing the medical gown.",
    id.Loc.MOURNERSTEWDOOR,
    wp(2551, 3320, 0),
    self.medicalGownEquipped
  ):addCoords({ wp(2551, 3320, 0) })
  self.searchSarahsCupboard = LocStep:new(
    self,
    "Search the box in Nurse Sarah's house south-west of the West Ardougne church for a medical gown.",
    { id.Loc.BIONURSESCUPBOARDSHUT, id.Loc.BIONURSESCUPBOARDOPEN },
    wp(2516, 3278, 0)
  ):addCoords({ wp(2516, 3278, 0) })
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
    id.Loc.AREA_ARDOUGNE_POSH_SPIRALSTAIRS_TOP,
    wp(2543, 3325, 1),
    self.distillator
  ):addCoords({ wp(2543, 3325, 1) })
  self.talkToKilron = NpcStep:new(
    self,
    "Return to Elena. Talk to Kilron south-east of the West Ardougne church to return back to East Ardougne.",
    id.NPC.KILRON,
    wp(2556, 3266, 0),
    self.distillator
  ):addDialogStep("Yes I do.")
  self.talkToElenaWithDistillator = NpcStep:new(self, "Return to Elena.", id.NPC.ELENA2_VIS, wp(2592, 3336, 0), self.distillator)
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
    NpcStep
      :new(self, "Return to Elena for replacements for the missing plague sample or chemical vials.", id.NPC.ELENA2_VIS, wp(2592, 3336, 0))
      :addDialogStep("I'm afraid I've lost some of the stuff that you gave me...")
  self.checkSuppliesAtBank = LocStep:new(
    self,
    "Check your bank for the plague sample and all three chemical vials. Withdraw the vials and leave the sample banked before teleporting.",
    id.Loc.AREA_ARDOUGNE_BANK_BOOTH,
    wp(2656, 3283, 0)
  )
  self.talkToTheChemist = NpcStep:new(
    self,
    "Take the plague sample to the Chemist in Rimmington.",
    id.NPC.CHEMIST,
    wp(2933, 3210, 0),
    self.plagueSample,
    self.liquidHoney,
    self.sulphuricBroline,
    self.ethenea
  ):addDialogStep("Ask about Biohazard.", "It's ok, I'm Elena's friend.", "I just need some touch paper for a guy called Guidor.")
  self.bankSampleForRimmington = LocStep:new(
    self,
    "Deposit the plague sample in a bank before teleporting. Keep the three chemical vials with you.",
    id.Loc.AREA_ARDOUGNE_BANK_BOOTH,
    wp(2656, 3283, 0),
    self.plagueSample:copy():setHighlightInInventory(true)
  )
  self.teleportToRimmington = DetailedStep:new(
    self,
    "With the plague sample banked, teleport to the Port Sarim lodestone and head west to Rimmington. If the lodestone is inactive, walk there and activate it.",
    wp(3010, 3215, 0)
  )
  self.withdrawSampleInRimmington = LocStep:new(
    self,
    "Withdraw the plague sample and any banked chemical vials from the bank chest in Rimmington, then take them to the Chemist.",
    { id.Loc.BANK_CHEST_CLOSED, id.Loc.BANK_CHEST_OPEN },
    wp(2947, 3222, 0)
  )
  self.travelToChemist = ConditionalStep:new(self, self.teleportToRimmington)
    :addStep(Logic.OR(self.missingSample, self.missingVials), self.replaceSupplies)
    :addStep(Logic.AND(self.inRimmington, self.plagueSample, self.carryingVials), self.talkToTheChemist)
    :addStep(self.inRimmington, self.withdrawSampleInRimmington)
    :addStep(Logic.OR(Logic.NOT(self.sampleAvailable), Logic.NOT(self.carryingVials)), self.checkSuppliesAtBank)
    :addStep(self.plagueSample, self.bankSampleForRimmington)
  self.talkToTheChemist:addSubSteps(
    self.replaceSupplies,
    self.checkSuppliesAtBank,
    self.bankSampleForRimmington,
    self.teleportToRimmington,
    self.withdrawSampleInRimmington
  )
  self.talkToGuidor = NpcStep:new(
    self,
    "Talk to Guidor in his house to the south.",
    id.NPC.GUIDOR,
    wp(3284, 3382, 0),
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
  self.talkToAsyffBuy = NpcStep:new(
    self,
    "Trade the fancy-dress shop owner and buy a priest gown top and bottom for 10 coins total.",
    id.NPC.TAILORP,
    wp(3281, 3397, 0),
    self.coins10
  )
  self.buyPriestTop = ShopStep:new(
    self,
    "Buy the priest gown top for 5 coins.",
    id.Obj.PRIEST_GOWN,
    wp(3281, 3397, 0),
    ItemRequirement:new("Coins", id.Obj.COINS, 5):includeMoneyPouch()
  )
  self.buyPriestBottom = ShopStep:new(
    self,
    "Buy the priest gown bottom for 5 coins.",
    id.Obj.PRIEST_ROBE,
    wp(3281, 3397, 0),
    ItemRequirement:new("Coins", id.Obj.COINS, 5):includeMoneyPouch()
  )
  self.buyPriestRobes = ConditionalStep:new(self, self.talkToAsyffBuy)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.checkPriestGownTop)), self.buyPriestTop)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.checkPriestGownBottom)), self.buyPriestBottom)
  self.talkToAsyffBuy:addSubSteps(self.buyPriestTop, self.buyPriestBottom)
  self.hopsVarrock = NpcStep:new(
    self,
    "Talk to Hops for the sulphuric broline. If he no longer has it and it is not banked, return to Elena for a replacement.",
    id.NPC.DRUNK2,
    wp(3270, 3390, 0)
  )
  self.vinciVarrock = NpcStep:new(
    self,
    "Talk to Da Vinci for the ethenea. If he no longer has it and it is not banked, return to Elena for a replacement.",
    id.NPC.ARTIST2,
    wp(3270, 3390, 0)
  )
  self.chancyVarrock = NpcStep:new(
    self,
    "Talk to Chancy for the liquid honey. If he no longer has it and it is not banked, return to Elena for a replacement.",
    id.NPC.GAMBLER2,
    wp(3270, 3390, 0)
  )
  self.giveHopsBroline = NpcStep:new(self, "Give Hops the Sulphuric Broline.", id.NPC.DRUNK1, wp(2930, 3220, 0), self.sulphuricBroline)
    :addDialogStep("You give him the vial of sulphuric broline...")
  self.giveChancyHoney = NpcStep:new(self, "Give Chancy the Liquid honey.", id.NPC.GAMBLER1, wp(2930, 3220, 0), self.liquidHoney)
    :addDialogStep("You give him the vial of liquid honey...")
  self.giveVinciEthenea = NpcStep:new(self, "Give Da Vinci the Ethenea.", id.NPC.ARTIST1, wp(2930, 3220, 0), self.ethenea)
    :addDialogStep("You give him the vial of ethenea...")
  self.giveChemicals = ConditionalStep:new(self, self.giveHopsBroline)
    :addStep(self.sulphuricBroline, self.giveHopsBroline)
    :addStep(self.liquidHoney, self.giveChancyHoney)
    :addStep(self.ethenea, self.giveVinciEthenea)
  self.withdrawVialsInRimmington = LocStep:new(
    self,
    "Withdraw any banked chemical vials from Rimmington's bank chest, then give them to Hops, Chancy and Da Vinci. Leave the plague sample banked for teleporting.",
    { id.Loc.BANK_CHEST_CLOSED, id.Loc.BANK_CHEST_OPEN },
    wp(2947, 3222, 0)
  )
  self.bankSampleForVarrock = LocStep:new(
    self,
    "Deposit the plague sample in Rimmington's bank chest before teleporting to Varrock.",
    { id.Loc.BANK_CHEST_CLOSED, id.Loc.BANK_CHEST_OPEN },
    wp(2947, 3222, 0),
    self.plagueSample:copy():setHighlightInInventory(true)
  )
  self.goToVarrock = DetailedStep:new(
    self,
    "With the plague sample banked, teleport to the Varrock lodestone, then go to the east bank to withdraw it.",
    wp(3257, 3450, 0)
  )
  self.withdrawSampleInVarrock = LocStep:new(
    self,
    "Withdraw the plague sample and any banked chemical vials from Varrock's east bank, then collect the remaining vials from the couriers in the south-east pub.",
    id.Loc.FAI_VARROCK_BANKBOOTH,
    wp(3254, 3419, 0)
  )
  self.walkToVarrockPub = DetailedStep:new(
    self,
    "Talk to Hops, Da Vinci and Chancy in the south-east Varrock pub to collect the chemicals.",
    wp(3270, 3390, 0),
    self.plagueSample,
    self.touchPaper
  )
  self.travelToVarrock = ConditionalStep:new(self, self.goToVarrock)
    :addStep(Logic.AND(self.inVarrock, self.plagueSample), self.walkToVarrockPub)
    :addStep(self.inVarrock, self.withdrawSampleInVarrock)
    :addStep(self.plagueSample, self.bankSampleForVarrock)
  self.goToVarrock:addSubSteps(
    self.bankSampleForVarrock,
    self.withdrawVialsInRimmington,
    self.withdrawSampleInVarrock,
    self.walkToVarrockPub
  )
  self.replaceTouchPaper =
    NpcStep
      :new(self, "Ask the Chemist in Rimmington for replacement touch paper, then bring it to Guidor.", id.NPC.CHEMIST, wp(2933, 3210, 0))
      :addDialogStep("Ask about Biohazard.", "It's ok, I'm Elena's friend.", "I just need some touch paper for a guy called Guidor.")
  self.bankSampleBeforeChemist = LocStep:new(
    self,
    "Deposit the plague sample in Varrock's east bank before teleporting back to the Chemist for touch paper.",
    id.Loc.FAI_VARROCK_BANKBOOTH,
    wp(3254, 3419, 0),
    self.plagueSample:copy():setHighlightInInventory(true)
  )
  self.returnToChemistForPaper = ConditionalStep:new(self, self.teleportToRimmington)
    :addStep(self.inRimmington, self.replaceTouchPaper)
    :addStep(Logic.AND(self.inVarrock, self.plagueSample), self.bankSampleBeforeChemist)
    :addStep(self.plagueSample, self.bankSampleForRimmington)
  self.checkPaperInArdougne = LocStep:new(
    self,
    "Check your bank for touch paper and withdraw it. If it is missing, get a replacement from the Chemist in Rimmington.",
    id.Loc.AREA_ARDOUGNE_BANK_BOOTH,
    wp(2656, 3283, 0)
  )
  self.withdrawPaperInRimmington = LocStep:new(
    self,
    "Withdraw the touch paper from Rimmington's bank chest to bring to Guidor.",
    { id.Loc.BANK_CHEST_CLOSED, id.Loc.BANK_CHEST_OPEN },
    wp(2947, 3222, 0)
  )
  self.withdrawPaperInVarrock = LocStep:new(
    self,
    "Withdraw the touch paper from Varrock's east bank to bring to Guidor.",
    id.Loc.FAI_VARROCK_BANKBOOTH,
    wp(3254, 3419, 0)
  )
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
  self.smuggleInChemicals = ConditionalStep:new(self, self.travelToVarrock)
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
    :addStep(Logic.AND(self.checkInVarrockSouthEast, self.checkLiquidHoney, self.checkEthenea), self.hopsVarrock)
    :addStep(Logic.AND(self.checkInVarrockSouthEast, self.checkLiquidHoney), self.vinciVarrock)
    :addStep(self.checkInVarrockSouthEast, self.chancyVarrock)
    :addStep(Logic.AND(self.inRimmington, self.checkHasChemicals), self.giveChemicals)
  self.returnToElenaAfterSampling =
    NpcStep:new(self, "Return to Elena and inform her that the plague is a hoax.", id.NPC.ELENA2_VIS, wp(2592, 3336, 0))
  self.informTheKing = NpcStep:new(self, "Tell King Lathas that the Plague is a hoax.", id.NPC.KINGLATHAS_APPEARANCE, wp(2576, 3296, 1))
    :addDialogStep("I don't understand...")
  self.informTheKingGoUpstairs =
    LocStep:new(self, "Tell King Lathas that the Plague is a hoax.", id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_BOTTOM, wp(2571, 3285, 0))
      :addCoords({ wp(2571, 3285, 0) })
  self.talkToTheKing = ConditionalStep:new(self, self.informTheKingGoUpstairs)
    :addStep(self.checkIsUpstairsArdougneCastle, self.informTheKing)
  self.goUpstairsInMournerBuilding:addSubSteps(self.killMourner)
  self.searchSarahsCupboard:addSubSteps(self.exitBackyardOfHeadquarters)
  self.talkToElenaWithDistillator:addSubSteps(self.goBackDownstairsInMournersHeadquarters, self.talkToKilron)
  self.goToVarrock:addSubSteps(self.vinciVarrock, self.hopsVarrock, self.chancyVarrock)
  self.informTheKing:addSubSteps(self.informTheKingGoUpstairs)
  self.prepareADistraction:setText(self.investigateWatchtower:getText())
  self.prepareADistraction:addSubSteps(self.investigateWatchtower, self.getBirdFeed, self.getPigeonCage)
  self.causeADistraction:setText(self.getPigeonCage:getText())
  self.causeADistraction:addSubSteps(self.getPigeonCage, self.clickPigeonCage)
  self.poisonFood:setText(self.talkToOmartToEnterWestArdougne:getText())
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
  self.giveChemicals:setText(self.giveHopsBroline:getText())
  self.giveChemicals:addSubSteps(self.giveHopsBroline, self.giveChancyHoney, self.giveVinciEthenea)
  self.smuggleInChemicals:setText(self.goToVarrock:getText())
  self.smuggleInChemicals:addSubSteps(
    self.goToVarrock,
    self.talkToGuidor,
    self.talkToAsyffBuy,
    self.hopsVarrock,
    self.vinciVarrock,
    self.chancyVarrock,
    self.giveChemicals
  )
  self.talkToTheKing:setText(self.informTheKingGoUpstairs:getText())
  self.talkToTheKing:addSubSteps(self.informTheKingGoUpstairs, self.informTheKing)
end

---@return table<integer, Step>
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

---@return Requirement[]
function Biohazard:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function Biohazard:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function Biohazard:getSkillRequirements() return {} end

---@return Section[]
function Biohazard:getSections()
  return {
    Section:new("Start the quest", { self.talkToElena }, { self.gasMask }, {}),
    Section:new("Getting back into West Ardougne", {
      self.talkToJerico,
      self.getBirdFeed,
      self.getPigeonCage,
      self.investigateWatchtower,
      self.clickPigeonCage,
      self.talkToOmartToEnterWestArdougne,
    }, {}, {}),
    Section:new("Getting the Distillator", {
      self.pickupRottenApple,
      self.enterBackyardOfHeadquarters,
      self.useRottenAppleOnCauldron,
      self.searchSarahsCupboard,
      self.enterMournerHeadquarters,
      self.goUpstairsInMournerBuilding,
      self.searchCrateForDistillator,
      self.talkToElenaWithDistillator,
    }, {}, {}),
    Section:new("Testing the plague sample", {
      self.talkToTheChemist,
      self.giveHopsBroline,
      self.giveChancyHoney,
      self.giveVinciEthenea,
      self.goToVarrock,
      self.talkToAsyffBuy,
      self.talkToGuidor,
    }, { self.plagueSample, self.liquidHoney, self.ethenea, self.sulphuricBroline, self.touchPaper }, {}),
    Section:new("Revealing the truth", { self.returnToElenaAfterSampling, self.informTheKing }, {}, {}),
  }
end

---@return Reward[]
function Biohazard:getRewards()
  return {
    Reward.questPoints(3),
    Reward.experience(SkillType.THIEVING, 1250),
    Reward.unlock("Full West Ardougne Access"),
    Reward.unlock("Combat Training Camp Access"),
  }
end

return Biohazard
