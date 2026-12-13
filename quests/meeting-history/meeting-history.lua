local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local TravellersNecklace =
  { id.Obj.ENCHANTED_JADE_NECKLACE_NEW, id.Obj.ENCHANTED_JADE_NECKLACE_USED, id.Obj.ENCHANTED_JADE_NECKLACE_CHARGED }

local InterfacePastA = id.Component.HIST_INTERFACE_KEY__TEETH_LAYER
local InterfacePastB = id.Component.HIST_INTERFACE_KEY__SHAFT_LAYER

local PastA = Zone:new(wp(3269, 5251, 0), wp(3324, 5307, 0))
local PastB = Zone:new(wp(3333, 5187, 0), wp(3388, 5243, 0))

---@class MeetingHistory: QuestHelper
local MeetingHistory = QuestHelper:new("Meeting History", "MEETING_HISTORY")

function MeetingHistory:setupRequirements()
  self.enchantedKey = ItemRequirement:new("Enchanted key", { id.Obj.MAKINGHISTORY_KEY, id.Obj.HIST_KEY_NEW })
  self.enchantedKeyHighlight = self.enchantedKey:copy():setHighlightInInventory()
  self.nothingWorn = WornRequirement:except("Nothing worn")
  --Technically 27 free inventory slots, but Jorral gives notes at the beginning which gets removed the moment you enter the past
  self.onlyKeyInInventory = FreeInventorySlotRequirement:new(26)
  self.itemReqs = { self.enchantedKey, self.nothingWorn, self.onlyKeyInInventory }

  -- Recommended
  self.travellersNecklace = ItemRequirement:new("Traveller's necklace", TravellersNecklace)

  -- Quest Items
  self.keyNotes = ItemRequirement:new("Enchanted key notes", id.Obj.HIST_KEYNOTES)
  self.keyOpen = WidgetRequirement:new("static", id.Component.HIST_INTERFACE_KEY__MAINMODAL_WINDOW, true, false)
  self.guam = ItemRequirement:new("Clean guam", id.Obj.HIST_GUAM):setHighlightInInventory()
  self.groundGuam = ItemRequirement:new("Ground guam", id.Obj.HIST_GROUND_GUAM):setHighlightInInventory()
  self.bucketOfMilk = ItemRequirement:new("Bucket of milk", id.Obj.HIST_MILK):setHighlightInInventory()
  self.pestleAndMortar = ItemRequirement:new("Pestle and mortar", id.Obj.HIST_PESTLE):setHighlightInInventory()
  self.bowl = ItemRequirement:new("Bowl", id.Obj.HIST_BOWL):setHighlightInInventory()
  self.bowlHoney = ItemRequirement:new("Bowl of honey", id.Obj.HIST_BOWL_HONEY):setHighlightInInventory()
  self.bowlHoneyMilk = ItemRequirement:new("Bowl of milk and honey", id.Obj.HIST_BOWL_HONEY_AND_MILK):setHighlightInInventory()
  self.bowlHoneyMilkGuam = ItemRequirement:new("Bowl of milk, honey and guam", id.Obj.HIST_BOWL_HONEY_MILK_GUAM):setHighlightInInventory()

  self.isSpadeOnGround = GroundItemRequirement:new(id.Obj.HIST_SPADE)
  self.spade = ItemRequirement:new("Spade", id.Obj.HIST_SPADE)
  self.spadeHighlight = self.spade:setHighlightInInventory()
  self.papyrus = ItemRequirement:new("Papyrus", id.Obj.HIST_PAPYRUS)
  self.charcoal = ItemRequirement:new("Charcoal", id.Obj.HIST_COAL)
  self.map = ItemRequirement:new("Map", id.Obj.HIST_MAP)
  self.brooch = ItemRequirement:new("Brooch", id.Obj.HIST_BROOCH)
  self.hasPlantPot = ItemRequirement:new("Plant pot", id.Obj.HIST_PLANTPOT_EMPTY)
  self.pearSapling = ItemRequirement:new("Pear sapling", id.Obj.HIST_POT_SAPPLING_PEAR)
  self.mangoSapling = ItemRequirement:new("Mango sapling", id.Obj.HIST_POT_SAPPLING_MANGO)
  self.quinceSapling = ItemRequirement:new("Quince sapling", id.Obj.HIST_POT_SAPPLING_QUINCE)
  self.lemonSapling = ItemRequirement:new("Lemon sapling", id.Obj.HIST_POT_SAPPLING_LEMON)
  self.avocadoSapling = ItemRequirement:new("Avocado sapling", id.Obj.HIST_POT_SAPPLING_AVOCADO)
  self.plumSapling = ItemRequirement:new("Plum sapling", id.Obj.HIST_POT_SAPPLING_PLUM)
  self.isPearEmpty = self:getVarTreeEqual("A", 0)
  self.isMangoEmpty = self:getVarTreeEqual("B", 0)
  self.isQuinceEmpty = self:getVarTreeEqual("C", 0)
  self.isLemonEmpty = self:getVarTreeEqual("D", 0)
  self.isAvocadoEmpty = self:getVarTreeEqual("E", 0)
  self.isPlumEmpty = self:getVarTreeEqual("F", 0)
  self.isPearPlaced = self:getVarTreeEqual("A", 1)
  self.isMangoPlaced = self:getVarTreeEqual("B", 2)
  self.isQuincePlaced = self:getVarTreeEqual("C", 3)
  self.isLemonPlaced = self:getVarTreeEqual("D", 4)
  self.isAvocadoPlaced = self:getVarTreeEqual("E", 5)
  self.isPlumPlaced = self:getVarTreeEqual("F", 6)

  self.allSaplings = { self.quinceSapling, self.plumSapling, self.pearSapling, self.mangoSapling, self.lemonSapling, self.avocadoSapling }
  self.allPlacements =
    { self.isQuincePlaced, self.isPlumPlaced, self.isPearPlaced, self.isMangoPlaced, self.isLemonPlaced, self.isAvocadoPlaced }

  self.jackSolved = self:getVarProgEqual("JACK", 10)
  self.rogerSolved = self:getVarProgEqual("ROGER", 10)
  self.lauraSolved = self:getVarProgEqual("LAURA", 20)
end

function MeetingHistory:setupZones()
  self.inPastA = ZoneRequirement:new(PastA)
  self.inPastB = ZoneRequirement:new(PastB)
end

function MeetingHistory:setupSteps()
  local function getFreeSlotsNeeded(requirements)
    local slotsNeeded = 0
    for _, req in ipairs(requirements) do
      if not req:check() then slotsNeeded = slotsNeeded + 1 end
    end
    return FreeInventorySlotRequirement:new(slotsNeeded)
  end
  self.freeSlotsNeededStart = getFreeSlotsNeeded({ self.enchantedKey, self.keyNotes })
  self.startQuest = NpcStep:new(
    self,
    "Talk to Jorral at the Outpost. Allow him to bank your items if needed.",
    id.NPC.MAKINGHISTORY_JORRAL,
    wp(2436, 3346, 0),
    self.freeSlotsNeededStart
  )
    :addDialogStep("Anything else I can help you with?", "Accept Quest")
    :addTele(Lodestones.Ardougne)

  self.rubKeyAtRightSpot = DetailedStep:new(
    self,
    "Right-click rub the key at the marked location north of Ardougne.",
    wp(2591, 3364, 0),
    self.enchantedKeyHighlight,
    self.onlyKeyInInventory
  )
    :addIcon(id.Obj.HIST_KEY_NEW)
    :addTileMarkers(wp(2591, 3364, 0))

  self.talkToLaura =
    self:getBaseConditionalStep():addStep(self.inPastA, NpcStep:new(self, "Talk to Laura.", id.NPC.HIST_LAURA_01, wp(3304, 5289, 0)))
  self.talkToJorral = NpcStep:new(self, "Return to the Outpost and talk to Jorral.", id.NPC.MAKINGHISTORY_JORRAL, wp(2436, 3346, 0))
  self.rubKey = DetailedStep:new(self, "Right-click rub the enchanted key to return.", nil, self.enchantedKeyHighlight)
  self.rubKeyInPast = self.rubKey:copy():setText("Right-click rub the enchanted key.")
  self.returnToJorral =
    ConditionalStep:new(self, self.talkToJorral):addStep(self.inPastA, self.rubKey):addRecommended(self.travellersNecklace)

  self.talkToJorral2 = self.talkToJorral:copy():addRecommended(self.travellersNecklace)
  self.returnToPresent = self.rubKey:copy()
  self.returnAndCompleteQuest = ConditionalStep:new(self, self.talkToJorral2):addStep(self.inPastB, self.returnToPresent)

  self.choosePastAStep = WidgetStep:new(self, "Choose Past - A.", InterfacePastA, "static")
  self.choosePastBStep = WidgetStep:new(self, "Choose Past - B.", InterfacePastB, "static")

  self.talkToLauraPastB = NpcStep:new(self, "Talk to Laura.", id.NPC.HIST_LAURA_02, wp(3368, 5218, 0))
  self.lauraChoosePastB3 = self.choosePastBStep:copy()
  self.lauraRubKeyInPast5 = self.rubKeyInPast:copy()
  self.watchCutscene = Step:new(self, "Watch the cutscene."):setAllowInCutscene(true)
  self.talkToLauraWithBrooch = self.talkToLauraPastB:copy():setText("Talk to Laura for a cutscene.")
  self.digUpBrooch = LocStep:new(self, "Use the spade on the soil mound for the brooch.", id.Loc.HIST_SOIL_MOUND, wp(3366, 5227, 0))
    :addIcon(id.Obj.HIST_SPADE)
  self.takeSpade2 = ObjStep:new(self, "Take the spade from the shed.", id.Obj.HIST_SPADE, wp(3369, 5225, 0))
  self.digUpBroochForLaura = self
    :getBaseConditionalStep("Give Laura her missing brooch.")
    :addStep(self.keyOpen, self.lauraChoosePastB3)
    :addStep(self.inPastA, self.lauraRubKeyInPast5)
    :addStep(self.brooch, self.talkToLauraWithBrooch)
    :addStep(self.spade, self.digUpBrooch)
    :addStep(Logic.NOT(self.spade), self.takeSpade2)

  self.lauraRubKeyRightSpot2 = self.rubKeyAtRightSpot:copy()
  self.lauraChoosePastA2 = self.choosePastAStep:copy()
  self.lauraRubKeyInPast4 = self.rubKeyInPast:copy()
  self.useBroochOnMound =
    LocStep:new(self, "Use the brooch on the soil mound.", id.Loc.HIST_SOIL_MOUND, wp(3302, 5291, 0), self.brooch:setHighlightInInventory())
      :addIcon(id.Obj.HIST_BROOCH)
  self.searchBedsideTables = LocStep:new(self, "Search the tables for the brooch.", id.Loc.HIST_TABLE_OLD, wp(3291, 5287, 0))
  self.getBroochFromPast = ConditionalStep:new(self, self.lauraRubKeyRightSpot2)
    :addStep(self.keyOpen, self.lauraChoosePastA2)
    :addStep(self.inPastB, self.lauraRubKeyInPast4)
    :addStep(self.brooch, self.useBroochOnMound)
    :addStep(Logic.NOT(self.brooch), self.searchBedsideTables)

  self.talkToLauraPastB2 = self.talkToLauraPastB:copy()
  self.lauraChoosePastB2 = self.choosePastBStep:copy()
  self.lauraRubKeyInPast3 = self.rubKeyInPast:copy()
  self.talkToLauraAboutTravels = self
    :getBaseConditionalStep("Talk to Laura about her travels.")
    :addStep(self.inPastB, self.talkToLauraPastB2)
    :addStep(self.keyOpen, self.lauraChoosePastB2)
    :addStep(self.inPastA, self.lauraRubKeyInPast3)

  self.lauraChoosePastA = self.choosePastAStep:copy()
  self.lauraRubKeyInPast2 = self.rubKeyInPast:copy()
  self.useMapOnLaura = NpcStep
    :new(self, "Use the map on Laura.", id.NPC.HIST_LAURA_01, wp(3304, 5289, 0), self.map:setHighlightInInventory())
    :addIcon(id.Obj.HIST_MAP)
  self.createMap = DetailedStep:new(
    self,
    "Use the charcoal on the papyrus",
    nil,
    self.charcoal:setHighlightInInventory(),
    self.papyrus:setHighlightInInventory()
  )
  self.searchCornerShelves = LocStep:new(self, "Search shelves in the corner.", id.Loc.HIST_SHELF_OLD, wp(3297, 5277, 0))
    :addDialogStepWithExclusion("Papyrus", self.papyrus)
    :addDialogStepWithExclusion("Charcoal", self.charcoal)
    :setMaxRange(0)
  self.createMapForLaura = self
    :getBaseConditionalStep("Create the map for Laura.")
    :addStep(self.keyOpen, self.lauraChoosePastA)
    :addStep(self.inPastB, self.lauraRubKeyInPast2)
    :addStep(self.map, self.useMapOnLaura)
    :addStep(Logic.AND(self.papyrus, self.charcoal), self.createMap)
    :addStep(Logic.NAND(self.papyrus, self.charcoal), self.searchCornerShelves)

  self.lauraChoosePastB = self.choosePastBStep:copy()
  self.lauraRubKeyInPast = self.rubKeyInPast:copy()
  self.talkToLauraInPastB = self
    :getBaseConditionalStep("Talk to Laura about her past.")
    :addStep(self.inPastB, self.talkToLauraPastB)
    :addStep(self.keyOpen, self.lauraChoosePastB)
    :addStep(self.inPastA, self.lauraRubKeyInPast)

  self.helpingLaura = self
    :getBaseConditionalStep()
    :addStep(self:getVarProgEqual("LAURA", 15), self.watchCutscene)
    :addStep(self:getVarProgEqual("LAURA", 10), self.digUpBroochForLaura)
    :addStep(self:getVarProgEqual("LAURA", 7), self.getBroochFromPast)
    :addStep(self:getVarProgEqual("LAURA", 5), self.talkToLauraAboutTravels)
    :addStep(self:getVarProgEqual("LAURA", 2), self.createMapForLaura)
    :addStep(self:getVarProgEqual("LAURA", 0), self.talkToLauraInPastB)

  self.talkToRogerPastA = NpcStep:new(self, "Talk to Roger.", id.NPC.HIST_ROGER_01, wp(3294, 5291, 0))
  -- Technically, this step never triggers b/c Roger's cutscene starts right after curing, but left in case somehow player got out of this
  self.talkToRogerPastACutscene = self.talkToRogerPastA:copy():setText("Talk to Roger again and watch the cutscene.")
  self.sarahChoosePastA2 = self.choosePastAStep:copy()
  self.sarahRubKeyInPast3 = self.rubKeyInPast:copy()
  self.useConcoctionOnBabySarah = NpcStep:new(
    self,
    "Use the bowl of milk, honey and guam on Baby Sarah. Be careful not to use it on the basket by right-clicking on Baby Sarah.",
    id.NPC.HIST_SARAH_01,
    wp(3293, 5291, 0),
    self.bowlHoneyMilkGuam
  ):addIcon(id.Obj.HIST_BOWL_HONEY_MILK_GUAM)
  self.addGuamToHoneyMilk =
    DetailedStep:new(self, "Use the ground guam on the bowl of milk and honey.", nil, self.groundGuam, self.bowlHoneyMilk)
  self.useMilkOnBowlHoney = DetailedStep:new(self, "Use the bucket of milk on the bowl of honey.", nil, self.bucketOfMilk, self.bowlHoney)
  self.makeGroundGuam = DetailedStep:new(self, "Use the clean guam on the pestle and mortar.", nil, self.pestleAndMortar, self.guam)
  self.useBowlOnBeehive =
    LocStep:new(self, "Use the bowl on the beehive to get a bowl of honey.", id.Loc.HIST_BEE_HIVE_MULTI, wp(3284, 5280, 0), self.bowl)
      :addIcon(id.Obj.HIST_BOWL)
  self.searchSideTable = LocStep:new(
    self,
    "Search the side table for a pestle and mortar, bucket of milk, and clean guam.",
    id.Loc.HIST_TABLE_LARGE_OLD,
    wp(3297, 5279, 0)
  )
    :addDialogStepWithExclusion("Pestle and mortar", self.pestleAndMortar)
    :addDialogStepWithExclusion("Bucket of milk", self.bucketOfMilk)
    :addDialogStepWithExclusion("Guam", self.guam)
    :setMaxRange(0)
  self.searchCenterShelves = LocStep:new(self, "Search the shelves for a bowl.", id.Loc.HIST_SHELF2_OLD, wp(3293, 5277, 0)):setMaxRange(0)
  self.talkToRogerPastA2 = self.talkToRogerPastA:copy()
  self.createCureForSarah = self
    :getBaseConditionalStep("Heal Baby Sarah.")
    :addStep(self.keyOpen, self.sarahChoosePastA2)
    :addStep(self.inPastB, self.sarahRubKeyInPast3)
    :addStep(self.bowlHoneyMilkGuam, self.useConcoctionOnBabySarah)
    :addStep(self.bowlHoneyMilk, self.addGuamToHoneyMilk)
    :addStep(self.bowlHoney, self.useMilkOnBowlHoney)
    :addStep(Logic.AND(self.bowl, self.guam), self.makeGroundGuam)
    :addStep(self.bowl, self.useBowlOnBeehive)
    :addStep(Logic.NAND(self.guam, self.pestleAndMortar, self.bucketOfMilk), self.searchSideTable)
    :addStep(Logic.NOT(self.bowl), self.searchCenterShelves)
    :addStep(self.inPastA, self.talkToRogerPastA2)

  self.talkToSarahPastB = NpcStep:new(self, "Talk to Sarah.", id.NPC.HIST_SARAH_02, wp(3349, 5221, 0))
  self.sarahChoosePastB = self.choosePastBStep:copy()
  self.sarahRubKeyInPast2 = self.rubKeyInPast:copy()
  self.talkToSarahInPastB = self
    :getBaseConditionalStep("Talk to Sarah to learn how to help her.")
    :addStep(self.inPastB, self.talkToSarahPastB)
    :addStep(self.keyOpen, self.sarahChoosePastB)
    :addStep(self.inPastA, self.sarahRubKeyInPast2)

  self.sarahChoosePastA = self.choosePastAStep:copy()
  self.sarahRubKeyInPast = self.rubKeyInPast:copy()
  self.talkToRogerInPastA = self
    :getBaseConditionalStep("Talk to Roger about Sarah.")
    :addStep(self.inPastA, self.talkToRogerPastA)
    :addStep(self.keyOpen, self.sarahChoosePastA)
    :addStep(self.inPastB, self.sarahRubKeyInPast)

  self.healingBabySarah = self
    :getBaseConditionalStep()
    :addStep(self:getVarProgEqual("ROGER", 5), self.talkToRogerPastACutscene)
    :addStep(self:getVarProgEqual("ROGER", 3), self.createCureForSarah)
    :addStep(self:getVarProgEqual("ROGER", 2), self.talkToSarahInPastB)
    :addStep(self:getVarProgEqual("ROGER", 0), self.talkToRogerInPastA)

  self.jackChoosePastB2 = self.choosePastBStep:copy()
  self.jackRubKeyInPast = self.rubKeyInPast:copy()
  self.talkToJackPastB2 = NpcStep:new(self, "Talk to Jack.", id.NPC.HIST_JACK_02, wp(3362, 5222, 0))
  self.talkToJackInPastB2 = self
    :getBaseConditionalStep("Return to Jack and watch the cutscene.")
    :addStep(self.keyOpen, self.jackChoosePastB2)
    :addStep(self.inPastA, self.jackRubKeyInPast)
    :addStep(self.inPastB, self.talkToJackPastB2)

  self.jackChoosePastA2 = self.choosePastAStep:copy()
  self.jackRubKeyInPast3 = self.rubKeyInPast:copy()
  self.takeSpade = ObjStep:new(self, "Take the spade on the ground.", id.Obj.HIST_SPADE, wp(3287, 5289, 0))
  self.takePots = LocStep:new(self, "Take 6 plant pots from the pile.", id.Loc.HIST_POTS_PILE, wp(3289, 5286, 0))

  local function placeOnSpot(name, locId, locWorldPoint, requirement)
    return LocStep:parent(self, "Use the " .. name .. " sapling on the marked spot.", locId, locWorldPoint)
      :addRequirements(requirement:setHighlightInInventory())
  end

  self.placeQuince = placeOnSpot("Quince", id.Loc.HIST_QUINCE_TREE_START, wp(3285, 5291, 0), self.quinceSapling)
  self.placePlum = placeOnSpot("Plum", id.Loc.HIST_PLUM_TREE_START, wp(3281, 5291, 0), self.plumSapling)
  self.placePear = placeOnSpot("Pear", id.Loc.HIST_PEAR_TREE_START, wp(3281, 5286, 0), self.pearSapling)
  self.placeMango = placeOnSpot("Mango", id.Loc.HIST_MANGO_TREE_START, wp(3281, 5281, 0), self.mangoSapling)
  self.placeLemon = placeOnSpot("Lemon", id.Loc.HIST_LEMON_TREE_START, wp(3281, 5276, 0), self.lemonSapling)
  self.placeAvocado = placeOnSpot("Avocado", id.Loc.HIST_AVOCADO_TREE_START, wp(3285, 5276, 0), self.avocadoSapling)

  local function takeFromSpot(locId, locWorldPoint)
    return LocStep:parent(self, "Right-click use the spade to get the sapling.", locId, locWorldPoint)
      :addRequirements({ self.hasPlantPot, self.spadeHighlight })
      :addIcon(id.Obj.HIST_SPADE)
  end

  self.takeFromQuinceSpot = takeFromSpot(id.Loc.HIST_QUINCE_TREE_START, wp(3285, 5291, 0))
  self.takeFromPlumSpot = takeFromSpot(id.Loc.HIST_PLUM_TREE_START, wp(3281, 5291, 0))
  self.takeFromPearSpot = takeFromSpot(id.Loc.HIST_PEAR_TREE_START, wp(3281, 5286, 0))
  self.takeFromMangoSpot = takeFromSpot(id.Loc.HIST_MANGO_TREE_START, wp(3281, 5281, 0))
  self.takeFromLemonSpot = takeFromSpot(id.Loc.HIST_LEMON_TREE_START, wp(3281, 5276, 0))
  self.takeFromAvocadoSpot = takeFromSpot(id.Loc.HIST_AVOCADO_TREE_START, wp(3285, 5276, 0))
  self.takeAllSaplings = ConditionalStep:new(self, self.takeFromAvocadoSpot)
    :addStep(Logic.NOT(self.isQuinceEmpty), self.takeFromQuinceSpot)
    :addStep(Logic.NOT(self.isPlumEmpty), self.takeFromPlumSpot)
    :addStep(Logic.NOT(self.isPearEmpty), self.takeFromPearSpot)
    :addStep(Logic.NOT(self.isMangoEmpty), self.takeFromMangoSpot)
    :addStep(Logic.NOT(self.isLemonEmpty), self.takeFromLemonSpot)

  self.placeAllTreesCorrectly = self
    :getBaseConditionalStep("Solve the problems in the garden.")
    :addStep(Logic.AND(self.allPlacements), self.talkToJackInPastB2)
    :addStep(self.keyOpen, self.jackChoosePastA2)
    :addStep(self.inPastB, self.jackRubKeyInPast3)
    :addStep(self.isSpadeOnGround, self.takeSpade)
    :addStep(Logic.AND(Logic.NOT(self.hasPlantPot), Logic.NOR(self.allSaplings), Logic.NOR(self.allPlacements)), self.takePots)
    :addStep(
      Logic.AND(self.isAvocadoPlaced, self.isLemonPlaced, self.isMangoPlaced, self.isPearPlaced, self.isPlumPlaced),
      self.placeQuince
    )
    :addStep(Logic.AND(self.isAvocadoPlaced, self.isLemonPlaced, self.isMangoPlaced, self.isPearPlaced), self.placePlum)
    :addStep(Logic.AND(self.isAvocadoPlaced, self.isLemonPlaced, self.isMangoPlaced), self.placePear)
    :addStep(Logic.AND(self.isAvocadoPlaced, self.isLemonPlaced), self.placeMango)
    :addStep(self.isAvocadoPlaced, self.placeLemon)
    :addStep(Logic.AND(self.isAvocadoEmpty, Logic.NOT(self.isAvocadoPlaced)), self.placeAvocado)
    :addStep(Logic.NAND(self.allSaplings), self.takeAllSaplings)

  self.talkToJackPastB = NpcStep:new(self, "Talk to Jack.", id.NPC.HIST_JACK_02, wp(3362, 5222, 0)):addDialogStep(
    "Perhaps you'd spare the time if I read your mind with magic?",
    "Super Jack the Fantasmic.",
    "Cosmic, mind, body and fire runes.",
    "Misalionar.",
    "Seven.",
    "Trying to create fire.",
    "Create chocolate cakes.",
    "Good.",
    "Strawberry."
  )
  self.jackChoosePastB = self.choosePastBStep:copy()
  self.jackRubKeyInPast2 = self.rubKeyInPast:copy()
  self.talkToJackInPastB = self
    :getBaseConditionalStep("Talk to Jack and answer his questions.")
    :addStep(self.inPastB, self.talkToJackPastB)
    :addStep(self.keyOpen, self.jackChoosePastB)
    :addStep(self.inPastA, self.jackRubKeyInPast2)

  self.jackChoosePastA = self.choosePastAStep:copy()
  self.talkToJackPastA = NpcStep:new(self, "Talk to Jack.", id.NPC.HIST_JACK_01, wp(3301, 5279, 0))
  self.talkToJackInPastA = self
    :getBaseConditionalStep("Talk to Jack to get his story.")
    :addStep(self.keyOpen, self.jackChoosePastA)
    :addStep(self.inPastA, self.talkToJackPastA)

  self.helpingJack = self
    :getBaseConditionalStep()
    :addStep(self:getVarProgEqual("JACK", 5), self.placeAllTreesCorrectly)
    :addStep(self:getVarProgEqual("JACK", 2), self.talkToJackInPastB)
    :addStep(self:getVarProgEqual("JACK", 0), self.talkToJackInPastA)

  self.resolveThePasts = ConditionalStep:new(self, self.rubKeyAtRightSpot:copy())
    :addStep(Logic.AND(self.jackSolved, self.rogerSolved, self.lauraSolved), self.returnAndCompleteQuest)
    :addStep(Logic.AND(self.jackSolved, self.rogerSolved, Logic.NOT(self.lauraSolved)), self.helpingLaura)
    :addStep(Logic.AND(self.jackSolved, Logic.NOT(self.rogerSolved)), self.healingBabySarah)
    :addStep(Logic.NOT(self.jackSolved), self.helpingJack)

  self.questComplete = Step:new(self, "Quest complete!")
end

function MeetingHistory:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.rubKeyAtRightSpot
  steps[7] = self.talkToLaura
  steps[10] = self.returnToJorral
  steps[15] = self.resolveThePasts
  steps[20] = self.questComplete
  return steps
end

function MeetingHistory:getCombatRequirements() return {} end

function MeetingHistory:getRecommendedItems() return { self.travellersNecklace } end

function MeetingHistory:getRequiredItems() return self.itemReqs end

function MeetingHistory:getSkillRequirements() return { SkillRequirement:new(SkillType.HERBLORE, 3, false) } end

function MeetingHistory:getSections()
  return {
    Section:new("Starting out", { self.startQuest }, {}, { self.travellersNecklace }),
    Section:new("The right spot", { self.rubKeyAtRightSpot }, { self.enchantedKey, self.nothingWorn, self.onlyKeyInInventory }),
    Section:new("The past", { self.talkToLaura, self.rubKey, self.talkToJorral }),
    Section:new("Helping Jack", {
      self.talkToJackInPastA,
      self.talkToJackInPastB,
      self.placeAllTreesCorrectly,
      self.talkToJackInPastB2,
    }),
    Section:new("Healing Baby Sarah", {
      self.talkToRogerInPastA,
      self.talkToSarahInPastB,
      self.createCureForSarah,
      self.talkToRogerPastACutscene,
    }),
    Section:new("A map for Laura", {
      self.talkToLauraInPastB,
      self.createMapForLaura,
      self.talkToLauraAboutTravels,
    }),
    Section:new("Laura's brooch", {
      self.getBroochFromPast,
      self.digUpBroochForLaura,
      self.watchCutscene,
    }),
    Section:new("Finishing up", { self.returnToPresent, self.talkToJorral2 }),
  }
end

function MeetingHistory:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new(
      "An old tome giving a total of 2,500 experience across up to 3 skills with level 25 or higher (1,000 experience for the first chapter, 1,000 experience for the second, and 500 experience for the third)."
    ),
    Reward:new("Even more treasure hunting with the enchanted key miniquest."),
    Reward:new("Speak to Historian Minas at the Varrock Museum to earn 5 Kudos."),
  }
end

---@param npcStep string
---@param wanted integer
---@return VarRequirement
function MeetingHistory:getVarProgEqual(npcStep, wanted) return VarRequirement:new("HIST_" .. npcStep .. "_PROG", wanted, "==", "VarPlayer") end

---@param letter string
---@param wanted integer
---@return VarRequirement
function MeetingHistory:getVarTreeEqual(letter, wanted)
  return VarRequirement:new("HIST_LOCATION_" .. letter .. "_TREE", wanted, "==", "VarPlayer")
end

---Creates a conditional step whose default step is to get the player back into one of the pasts by using the key in the over world.
---@param text string?
---@return ConditionalStep
function MeetingHistory:getBaseConditionalStep(text)
  return ConditionalStep:new(self, self.rubKeyAtRightSpot:copy(), text)
    :addStep(Logic.AND(Logic.NOT(self.keyOpen), Logic.NOR(self.inPastA, self.inPastB)), self.rubKeyAtRightSpot:copy())
end

return MeetingHistory
