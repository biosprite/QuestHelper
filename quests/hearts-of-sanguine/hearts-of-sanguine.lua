-- Tracked via QUEST_WENDLE_SANGUINE_MAIN (varbit in QUEST_WENDLE_SANGUINE, mask 0xFF), values 0 -> 75 in 3s.
-- Reset by setting QUEST_WENDLE_SANGUINE and QUEST_WENDLE_SANGUINE_TEMP to 0.
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint

local adam = id.NPC.WENDLE_LEADER_CARPENTER
local adamLoc = wp(3482, 1573, 0)
local raz = id.NPC.WENDLE_LORESMAN
local razLoc = wp(3576, 1640, 0)
local deadBear = id.NPC.QUEST_WENDLE_SANGUINE_DEAD_BEAR_MULTI
local deadBearLoc = wp(3572, 1675, 0)
local gefen = id.NPC.WENDLE_BARTENDER
local gefenLoc = wp(3499, 1498, 0)
local matthew = id.NPC.WENDLE_PUB_PATRON_2_M
local matthewLoc = wp(3496, 1505, 0)
local miriam = id.NPC.WENDLE_MUSICIAN
local miriamLoc = wp(3492, 1507, 0)
local jacob = id.NPC.WENDLE_PUB_PATRON_1_M
local jacobLoc = wp(3490, 1502, 0)
local rachel = id.NPC.WENDLE_FARMER_SHEEP_MULTI
local rachelLoc = wp(3611, 1438, 0)
local anya = id.NPC.QUEST_WENDLE_SANGUINE_ANYA_EXTERIOR_MULTI
local anyaLoc = wp(3633, 1475, 0)
local anyaInCave = id.NPC.QUEST_WENDLE_SANGUINE_ANYA_INTERIOR_MULTI
local anyaInCaveLoc = wp(3424, 7895, 0)
local anyaFollower = id.NPC.QUEST_WENDLE_SANGUINE_ANYA_FOLLOWER
local esther = id.NPC.WENDLE_LEADER_HERBALIST
local estherLoc = wp(3456, 1498, 1)
local wildHedgehog = id.NPC.QUEST_WENDLE_SANGUINE_WILD_HEDGEHOG_MULTI
local wildHedgehogLoc = wp(3530, 1390, 0)
-- Exact ids: once tested, the hedgehog is hidden and a combat one spawns in its place.
local testHedgehog = { id.NPC.QUEST_WENDLE_SANGUINE_TEST_CRITTER_1, id.NPC.QUEST_WENDLE_SANGUINE_TEST_CRITTER_1_COMBAT }
local testHedgehogLoc = wp(3573, 1378, 0)
local testDuck = id.NPC.QUEST_WENDLE_SANGUINE_TEST_CRITTER_2_MULTI
local testDuckLoc = wp(3590, 1363, 0)
local testBadger = id.NPC.QUEST_WENDLE_SANGUINE_TEST_CRITTER_3_MULTI
local testBadgerLoc = wp(3614, 1385, 0)
local liat = id.NPC.WENDLE_SMITH
local liatLoc = wp(3511, 1539, 0)
local gidonOutside = id.NPC.WENDLE_MINER_OUTSIDE_MULTI
local gidonOutsideLoc = wp(3517, 1691, 0)
local gidonInside = id.NPC.WENDLE_MINER_INSIDE_MULTI
local gidonInsideLoc = wp(3487, 8095, 0)
local heart = id.NPC.QUEST_WENDLE_SANGUINE_BOSS
local tumour = id.NPC.QUEST_WENDLE_SANGUINE_BOSS_SLIME

-- Most of these are multilocs that switch on QUEST_WENDLE_SANGUINE_MAIN; these are the locs shown at the quest's stage.
local caveEntrance = id.Loc.WENDLE_SANGUINE_CAVE_ENTRANCE_ACTIVE
local caveEntranceLoc = wp(3639, 1477, 0)
local caveExit = id.Loc.WENDLE_SANGUINE_CAVE_EXIT
local caveExitLoc = wp(3423, 7875, 0)
local lighthouseStairs = id.Loc.WENDLE_LIGHTHOUSE_STAIRS_UP
local lighthouseStairsLoc = wp(3449, 1495, 0)
local poppies = id.Loc.QUEST_WENDLE_SANGUINE_WILD_FLOWER
local poppiesLoc = wp(3454, 1454, 0)
local mushrooms = {
  id.Loc.QUEST_WENDLE_SANGUINE_WILD_MUSHROOM_1,
  id.Loc.QUEST_WENDLE_SANGUINE_WILD_MUSHROOM_2,
  id.Loc.QUEST_WENDLE_SANGUINE_WILD_MUSHROOM_3,
}
local mushroomsLoc = wp(3600, 1406, 0)
local vialCabinet = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_VIALS
local vialCabinetLoc = wp(3456, 1503, 1)
local oilVat = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_OIL
local oilVatLoc = wp(3454, 1497, 1)
local fireplace = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_FIRE
local fireplaceLoc = wp(3457, 1501, 1)
local spineBucket = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_HEDGEHOG_SPINES
local spineBucketLoc = wp(3458, 1499, 1)
local flowerSack = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_FLOWERS
local flowerSackLoc = wp(3457, 1498, 1)
local press = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_BOOK_PRESS
local pressLoc = wp(3454, 1499, 1)
local mushroomSack = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_MUSHROOMS
local mushroomSackLoc = wp(3456, 1497, 1)
local scales = id.Loc.QUEST_WENDLE_SANGUINE_LABORATORY_SCALES
local scalesLoc = wp(3453, 1502, 1)
local copperRock = id.Loc.MINING_ROCK_COPPER_SMALL_DARKGREY_01
local copperRockLoc = wp(3519, 1681, 0)
local tinRock = id.Loc.MINING_ROCK_TIN_SMALL_DARKGREY_01
local tinRockLoc = wp(3526, 1681, 0)
local mineEntrance = id.Loc.WENDLE_MINE_ENTRANCE_OPEN
local mineEntranceLoc = wp(3513, 1694, 0)
local mineExit = id.Loc.WENDLE_MINE_EXIT
local mineExitLoc = wp(3486, 8066, 0)
local havensilverRock = id.Loc.MINING_ROCK_HAVENSILVER_SMALL_MIDGREY_01
local havensilverRockLoc = wp(3491, 8090, 0)
local furnace = id.Loc.SMITHING_HUMAN_FURNACE
local furnaceLoc = wp(3513, 1540, 0)
local anvil = id.Loc.SMITHING_HUMAN_ANVIL
local anvilLoc = wp(3514, 1536, 0)
local forge = id.Loc.SMITHING_HUMAN_FORGE
local forgeLoc = wp(3517, 1538, 0)

local spines = id.Obj.QUEST_WENDLE_SANGUINE_HEDGEHOG_SPINES
local antisanguine = id.Obj.QUEST_WENDLE_SANGUINE_ANTISANGUINE

---@class QuestWendleSanguine: QuestHelper
local QuestWendleSanguine = QuestHelper:new("Hearts of Sanguine", "QUEST_WENDLE_SANGUINE")

function QuestWendleSanguine:setupRequirements()
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS):includeMoneyPouch()
  self.copperOre = ItemRequirement:new("Copper ore", id.Obj.COPPER_ORE, 10)
    :setObtainableDuringQuest()
    :setTooltip("Mine it at the Highweald mine, next to Gidon.")
  self.tinOre = ItemRequirement:new("Tin ore", id.Obj.TIN_ORE, 10)
    :setObtainableDuringQuest()
    :setTooltip("Mine it at the Highweald mine, next to Gidon.")
  self.ale = ItemRequirement:new("Wendlewick ale", id.Obj.WENDLEWICK_ALE)
    :setObtainableDuringQuest()
    :setTooltip("Buy one from Bartender Gefen in the Burnt Lobster Tavern.")
  self.meleeGear = Requirement:new("Melee armour"):setGearPreference("melee")
  self.fairyRing = Requirement:new("Dramen or lunar staff for the fairy ring (BKS), unless A Fairy Tale III is complete")

  self.itemReqs = { self.coins, self.copperOre, self.tinOre, self.ale }
  self.itemRecs = { self.meleeGear, self.fairyRing }

  self.razTold = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_RAZ", 1, ">=")
  self.bearInspected = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_RAZ", 2, ">=")
  self.razDone = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_RAZ", 3)
  self.gefenTold = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_GEFEN", 1, ">=")
  self.gefenDone = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_GEFEN", 2)
  self.matthewIntroduced = VarRequirement:new("QUEST_WENDLE_SANGUINE_MATTHEW_INTRODUCTION", 1)
  self.matthewDone = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_MATTHEW", 1)
  self.miriamDone = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_MIRIAM", 1)
  self.jacobDone = VarRequirement:new("QUEST_WENDLE_SANGUINE_SPEAK_TO_JACOB", 1)
  self.shopOpen = WidgetRequirement:new("interface", { id.Interface.SHOP_MAIN }, true, false)

  self.poppy = ItemRequirement:new("Wendlewick poppy", id.Obj.QUEST_WENDLE_SANGUINE_FLOWER)
  self.spines = ItemRequirement:new("Hedgehog spines", spines)
  self.spinesOnGround = GroundItemRequirement:new(spines)
  self.mushroom = ItemRequirement:new("Wolf's tongue", id.Obj.QUEST_WENDLE_SANGUINE_MUSHROOM)

  self.emptyVial = ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY)
  self.vialOfOil = ItemRequirement:new("Vial of oil", id.Obj.QUEST_WENDLE_SANGUINE_VIAL_OIL)
  self.sterileOil = ItemRequirement:new("Vial of oil (s)", id.Obj.QUEST_WENDLE_SANGUINE_VIAL_OIL_S):setHighlightInInventory(true)
  self.crushedSpines = ItemRequirement:new("Crushed hedgehog spines", id.Obj.QUEST_WENDLE_SANGUINE_CRUSHED_HEDGEHOG_SPINES)
    :setHighlightInInventory(true)
  self.oilWithSpines = ItemRequirement
    :new("Vial of oil (crushed hedgehog spine)", id.Obj.QUEST_WENDLE_SANGUINE_VIAL_OIL_S_CRUSHED_HEDGEHOG_SPINES)
    :setHighlightInInventory(true)
  self.pressedPoppy = ItemRequirement:new("Pressed Wendlewick poppy", id.Obj.QUEST_WENDLE_SANGUINE_PRESSED_FLOWER)
    :setHighlightInInventory(true)
  self.oilWithPoppy = ItemRequirement:new(
    "Vial of oil (crushed hedgehog spine, pressed Wendlewick poppy)",
    id.Obj.QUEST_WENDLE_SANGUINE_VIAL_OIL_S_CRUSHED_HEDGEHOG_SPINES_PRESSED_FLOWER
  ):setHighlightInInventory(true)
  self.weighedMushroom = ItemRequirement:new("Wolf's tongue (30g)", id.Obj.QUEST_WENDLE_SANGUINE_MUSHROOM_30G):setHighlightInInventory(true)
  self.antisanguine = ItemRequirement:new("Antisanguine", antisanguine)

  self.havensilverOre = ItemRequirement:new("Havensilver ore", id.Obj.HAVENSILVER_ORE, 4)
  self.havensilverBars = ItemRequirement:new("Havensilver bar", id.Obj.HAVENSILVER_BAR, 4)
  self.unfinishedSword = ItemRequirement:new("Unfinished havensilver greatsword", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.greatsword =
    ItemRequirement:new("Havensilver greatsword", id.Obj.HAVENSILVER_GREATSWORD_T1):includeWorn(true):setHighlightInInventory(true)
  self.greatswordEquipped = ItemRequirement:new("Havensilver greatsword", id.Obj.HAVENSILVER_GREATSWORD_T1):equipped()
  self.antisanguineActive = VarRequirement:new("ANTISANGUINE_TIMER", 0, ">")

  self.inInstance = RegionRequirement:new()
  self.onLighthouseFloor1 = ZoneRequirement:new(self.lighthouseFloor1)
  self.inMine = ZoneRequirement:new(self.highwealdMine)
  self.inSanguineCave = ZoneRequirement:new(self.sanguineCave)
end

function QuestWendleSanguine:setupZones()
  self.lighthouseFloor1 = Zone:new(wp(3443, 1488, 1), wp(3463, 1508, 1))
  self.highwealdMine = Zone:new(wp(3470, 8055, 0), wp(3510, 8110, 0))
  self.sanguineCave = Zone:new(wp(3400, 7860, 0), wp(3450, 7920, 0))
end

function QuestWendleSanguine:setupSteps()
  -- Creepy behind
  self.startQuest = NpcStep:new(self, "Talk to Adam at his house in Wendlewick, north of the well.", adam, adamLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.", "Accept quest")

  self.talkToRaz = NpcStep:new(self, "Talk to Raz in her cabin at the foot of the rapids in Highweald Forest.", raz, razLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")
  self.inspectBear = NpcStep:new(self, "Inspect the dead bear on the east bank of the river, north of Raz's cabin.", deadBear, deadBearLoc)
  self.reportToRaz = NpcStep:new(self, "Tell Raz about the dead bear.", raz, razLoc):addDialogStep("Talk about 'Hearts of Sanguine'.")

  -- Local gossip
  self.talkToGefen = NpcStep:new(self, "Talk to Bartender Gefen in the Burnt Lobster Tavern.", gefen, gefenLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")
  self.buyAle = ShopStep:new(self, "Buy a Wendlewick ale.", id.Obj.WENDLEWICK_ALE, gefenLoc, self.coins)
  self.tradeGefen = NpcStep:new(self, "Buy a Wendlewick ale from Bartender Gefen.", gefen, gefenLoc, self.coins):addSubSteps(self.buyAle)
  self.talkToMatthew =
    NpcStep:new(self, "Talk to Matthew at the north-west table of the tavern and give him the ale.", matthew, matthewLoc, self.ale)
      :addDialogStep("Talk about 'Hearts of Sanguine'.", "Yes.")
  self.talkToMiriam = NpcStep:new(self, "Talk to Miriam, the musician by the tavern.", miriam, miriamLoc)
  self.talkToJacob = NpcStep:new(self, "Talk to Jacob, sitting outside the tavern.", jacob, jacobLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")
  self.reportToGefen = NpcStep:new(self, "Tell Bartender Gefen what her regulars said.", gefen, gefenLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")
  self.reportToAdam = NpcStep:new(self, "Report back to Adam in Wendlewick.", adam, adamLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")

  self.getAle = ConditionalStep:new(self, self.tradeGefen):addStep(self.shopOpen, self.buyAle)

  self.investigate = ConditionalStep:new(self, self.reportToAdam)
    :addStep(Logic.NOT(self.razTold), self.talkToRaz)
    :addStep(Logic.NOT(self.bearInspected), self.inspectBear)
    :addStep(Logic.NOT(self.razDone), self.reportToRaz)
    :addStep(Logic.NOT(self.gefenTold), self.talkToGefen)
    :addStep(Logic.AND(Logic.NOT(self.matthewIntroduced), Logic.NOT(self.ale)), self.getAle)
    :addStep(Logic.NOT(self.matthewDone), self.talkToMatthew)
    :addStep(Logic.NOT(self.miriamDone), self.talkToMiriam)
    :addStep(Logic.NOT(self.jacobDone), self.talkToJacob)
    :addStep(Logic.NOT(self.gefenDone), self.reportToGefen)

  -- To the farm
  self.talkToRachel = NpcStep:new(self, "Talk to Farmer Rachel at Eastfold Farm. Fairy ring BKS lands nearby.", rachel, rachelLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")
  self.enterCave = LocStep:new(
    self,
    "Follow the blood trail from the broken fence north of the farm to the cave, and enter it.",
    caveEntrance,
    caveEntranceLoc
  )
  self.talkToAnya = NpcStep:new(self, "Talk to Anya in the cave.", anyaInCave, anyaInCaveLoc)
    :addDialogStep("What are we dealing with? (Continue Quest)", "What do I need to do? (Continue Quest)")

  -- Gathering ingredients
  self.climbToEsther = LocStep:new(self, "Climb up the stairs of the Wendlewick lighthouse.", lighthouseStairs, lighthouseStairsLoc)
  self.talkToEsther = NpcStep:new(self, "Take Anya to Esther at the top of the Wendlewick lighthouse.", esther, estherLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.", "(Continue Quest)")
    :addSubSteps(self.climbToEsther)
  self.leaveCaveForEsther = LocStep:new(self, "Leave the cave.", caveExit, caveExitLoc)
  self.talkToEsther:addSubSteps(self.leaveCaveForEsther)
  self.esther = ConditionalStep:new(self, self.climbToEsther)
    :addStep(self.inSanguineCave, self.leaveCaveForEsther)
    :addStep(self.onLighthouseFloor1, self.talkToEsther)

  self.pickPoppy = LocStep:new(self, "Pick a poppy by the marker stone on the hill south of the lighthouse.", poppies, poppiesLoc)
  self.pickUpSpines = ObjStep:new(self, "Pick up the hedgehog spines.", spines)
  self.killHedgehog =
    NpcStep:new(self, "Kill a hedgehog near the jackalope burrows, south-west of the Shrine of Inanna.", wildHedgehog, wildHedgehogLoc)
      :addSubSteps(self.pickUpSpines)
  self.pickMushroom =
    LocStep:new(self, "Pick wolf's tongue mushrooms by the fairy ring east of the Shrine of Inanna.", mushrooms, mushroomsLoc)
  self.climbWithIngredients = LocStep:new(self, "Climb up the stairs of the Wendlewick lighthouse.", lighthouseStairs, lighthouseStairsLoc)
  self.giveIngredients = NpcStep:new(self, "Bring the ingredients to Esther.", esther, estherLoc, self.poppy, self.spines, self.mushroom)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")
    :addSubSteps(self.climbWithIngredients)

  self.getSpines = ConditionalStep:new(self, self.killHedgehog):addStep(self.spinesOnGround, self.pickUpSpines)
  self.returnIngredients = ConditionalStep:new(self, self.climbWithIngredients):addStep(self.onLighthouseFloor1, self.giveIngredients)
  self.gatherIngredients = ConditionalStep:new(self, self.returnIngredients)
    :addStep(Logic.NOT(self.poppy), self.pickPoppy)
    :addStep(Logic.NOT(self.spines), self.getSpines)
    :addStep(Logic.NOT(self.mushroom), self.pickMushroom)

  -- Anti-sanguine scientifically
  self.climbToLab =
    LocStep:new(self, "Climb up to Esther's laboratory in the Wendlewick lighthouse.", lighthouseStairs, lighthouseStairsLoc)
  self.takeVial =
    LocStep:new(self, "Take a vial from the vial cabinet. If an ingredient is ruined, start again here.", vialCabinet, vialCabinetLoc)
      :addSubSteps(self.climbToLab)
  self.fillOil = LocStep:new(self, "Fill the vial at the vat of oil.", oilVat, oilVatLoc, self.emptyVial):addDialogStep("Yes.")
  self.sterilise = LocStep:new(self, "Sterilise the vial of oil at the fireplace.", fireplace, fireplaceLoc, self.vialOfOil)
    :addDialogStep("Yes.")
  self.takeSpines = LocStep:new(self, "Take hedgehog spines from the bucket.", spineBucket, spineBucketLoc)
  self.grindSpines = DetailedStep:new(self, "Grind the hedgehog spines.", nil, self.spines:copy():setHighlightInInventory(true))
  self.mixSpines = DetailedStep
    :new(self, "Mix the vial of oil (s) with the crushed hedgehog spines.", nil, self.sterileOil, self.crushedSpines)
    :makes(id.Obj.QUEST_WENDLE_SANGUINE_VIAL_OIL_S_CRUSHED_HEDGEHOG_SPINES)
  self.takePoppy = LocStep:new(self, "Take a poppy from the sack of flowers.", flowerSack, flowerSackLoc)
  self.pressPoppy = LocStep:new(self, "Press the poppy on the ingredient table.", press, pressLoc, self.poppy)
    :addDialogStep("Press Wendlewick poppy.")
  self.mixPoppy = DetailedStep:new(self, "Mix the vial of oil with the pressed poppy.", nil, self.oilWithSpines, self.pressedPoppy)
    :makes(id.Obj.QUEST_WENDLE_SANGUINE_VIAL_OIL_S_CRUSHED_HEDGEHOG_SPINES_PRESSED_FLOWER)
  self.takeMushroom = LocStep:new(self, "Take wolf's tongue from the sack of mushrooms.", mushroomSack, mushroomSackLoc)
  self.weighMushroom = LocStep:new(self, "Weigh out 30g of wolf's tongue at the desk.", scales, scalesLoc, self.mushroom)
    :addDialogStep("Weigh wolf's tongue.", "Weigh out 30g.")
  self.mixMushroom = DetailedStep
    :new(self, "Mix the vial of oil with the 30g of wolf's tongue.", nil, self.oilWithPoppy, self.weighedMushroom)
    :makes(antisanguine)
  self.showEsther =
    NpcStep:new(self, "Show the antisanguine to Esther.", esther, estherLoc, self.antisanguine:copy():setHighlightInInventory(true))
      :addDialogStep("Talk about 'Hearts of Sanguine'.")

  -- Each branch is the next ingredient for whatever the vial holds now.
  self.mixAntisanguine = ConditionalStep:new(self, self.takeVial)
    :addStep(self.antisanguine, self.showEsther)
    :addStep(Logic.AND(self.oilWithPoppy, self.weighedMushroom), self.mixMushroom)
    :addStep(Logic.AND(self.oilWithPoppy, self.mushroom), self.weighMushroom)
    :addStep(self.oilWithPoppy, self.takeMushroom)
    :addStep(Logic.AND(self.oilWithSpines, self.pressedPoppy), self.mixPoppy)
    :addStep(Logic.AND(self.oilWithSpines, self.poppy), self.pressPoppy)
    :addStep(self.oilWithSpines, self.takePoppy)
    :addStep(Logic.AND(self.sterileOil, self.crushedSpines), self.mixSpines)
    :addStep(Logic.AND(self.sterileOil, self.spines), self.grindSpines)
    :addStep(self.sterileOil, self.takeSpines)
    :addStep(self.vialOfOil, self.sterilise)
    :addStep(self.emptyVial, self.fillOil)
  self.brewAntisanguine = ConditionalStep:new(self, self.climbToLab):addStep(self.onLighthouseFloor1, self.mixAntisanguine)

  -- Animal experiments
  self.testHedgehog = NpcStep:exact(
    self,
    "Test the antisanguine on the hedgehog by the lake south of the Shrine of Inanna, then kill it.",
    testHedgehog,
    testHedgehogLoc,
    self.antisanguine
  )
  self.testDuck = NpcStep:new(self, "Test the antisanguine on the duck south-east of the pond.", testDuck, testDuckLoc, self.antisanguine)
  self.testBadger =
    NpcStep:new(self, "Test the antisanguine on the badger north-east of the pond.", testBadger, testBadgerLoc, self.antisanguine)

  self.talkToAnyaAfterTests = NpcStep:new(self, "Talk to Anya.", anyaFollower):addDialogStep("Talk about 'Hearts of Sanguine'.")

  -- Getting a havensilver weapon
  self.talkToLiat = NpcStep:new(self, "Talk to Liat in the smithy in eastern Wendlewick.", liat, liatLoc)
  self.talkToGidon = NpcStep:new(self, "Talk to Gidon at the Highweald mine, north of the smithy.", gidonOutside, gidonOutsideLoc)
  self.mineCopper = LocStep:new(self, "Mine 10 copper ore near Gidon.", copperRock, copperRockLoc)
  self.mineTin = LocStep:new(self, "Mine 10 tin ore near Gidon.", tinRock, tinRockLoc)
  self.giveOres = NpcStep:new(self, "Give Liat the ore in the smithy.", liat, liatLoc, self.copperOre, self.tinOre)
    :addSubSteps(self.mineCopper, self.mineTin)
  self.enterMine = LocStep:new(self, "Enter the cave at the Highweald mine.", mineEntrance, mineEntranceLoc)
  self.talkToGidonInMine = NpcStep:new(self, "Talk to Gidon inside the mine.", gidonInside, gidonInsideLoc):addSubSteps(self.enterMine)
  self.returnToMine = LocStep:new(self, "Enter the cave at the Highweald mine.", mineEntrance, mineEntranceLoc)
  self.mineHavensilver = LocStep:new(self, "Mine 4 havensilver ore by the stairs.", havensilverRock, havensilverRockLoc)
    :addSubSteps(self.returnToMine)
  self.exitMine = LocStep:new(self, "Leave the mine.", mineExit, mineExitLoc)
  self.showLiat = NpcStep:new(self, "Take the havensilver ore to Liat in the smithy.", liat, liatLoc, self.havensilverOre)
    :addSubSteps(self.exitMine)
  self.smeltBars = LocStep
    :new(self, "Smelt the ore into havensilver bars at the furnace in the smithy.", furnace, furnaceLoc, self.havensilverOre)
    :makes(id.Obj.HAVENSILVER_BAR)
  self.finishSword =
    LocStep:new(self, "Keep smithing the greatsword at the anvil, heating it at the forge when it cools.", { anvil, forge }, anvilLoc)
      :allowMultipleHighlights(true)
  self.smithSword = LocStep
    :new(self, "Start the havensilver greatsword at the forge, so it begins heated.", forge, forgeLoc, self.havensilverBars)
    :makes(id.Obj.HAVENSILVER_GREATSWORD_T1)
    :addSubSteps(self.finishSword)

  self.deliverOres = ConditionalStep:new(self, self.giveOres)
    :addStep(Logic.NOT(self.copperOre), self.mineCopper)
    :addStep(Logic.NOT(self.tinOre), self.mineTin)
  self.findGidon = ConditionalStep:new(self, self.enterMine):addStep(self.inMine, self.talkToGidonInMine)
  self.getHavensilver = ConditionalStep:new(self, self.returnToMine)
    :addStep(Logic.AND(self.havensilverOre, self.inMine), self.exitMine)
    :addStep(self.havensilverOre, self.showLiat)
    :addStep(self.inMine, self.mineHavensilver)
  self.forgeSword =
    ConditionalStep:new(self, self.smeltBars):addStep(self.unfinishedSword, self.finishSword):addStep(self.havensilverBars, self.smithSword)

  -- Fight
  self.wieldSword = DetailedStep:new(self, "Wield the havensilver greatsword.", nil, self.greatsword)
  self.meetAnya = NpcStep:new(self, "Talk to Anya outside the cave east of Marigold Farm.", anya, anyaLoc, self.greatswordEquipped)
    :addRecommended(self.meleeGear)
    :addDialogStep("I have no reason not to trust her.", "I don't know if I can trust her or not.", "I don't trust her either.")
    :addSubSteps(self.wieldSword)
  self.enterHeartCave = LocStep:new(self, "Enter the cave.", caveEntrance, caveEntranceLoc, self.greatswordEquipped)
  self.drinkAntisanguine = DetailedStep:new(self, "Drink the antisanguine.", nil, self.antisanguine:copy():setHighlightInInventory(true))
  self.killHeart = NpcStep:new(
    self,
    "Kill the Sanguine heart. Destroy its tumours first, and move off your tile when it launches a pustule.",
    { heart, tumour }
  )
    :addRequirements(self.greatswordEquipped)
    :addSubSteps(self.enterHeartCave, self.drinkAntisanguine)
  self.exitCave = LocStep:new(self, "Leave the cave.", caveExit, caveExitLoc)
  self.reportToAnya = NpcStep:new(self, "Talk to Anya outside the cave.", anya, anyaLoc)
    :addDialogStep("I'll be keeping an eye on you.", "You could have some of my blood.", "Farewell.")
    :addSubSteps(self.exitCave)
  self.finishWithAdam = NpcStep:new(self, "Talk to Adam in Wendlewick to finish the quest.", adam, adamLoc)
    :addDialogStep("Talk about 'Hearts of Sanguine'.")

  self.armForFight = ConditionalStep:new(self, self.wieldSword):addStep(self.greatswordEquipped, self.meetAnya)
  self.fightHeart = ConditionalStep:new(self, self.enterHeartCave)
    :addStep(Logic.AND(self.inInstance, Logic.NOT(self.antisanguineActive)), self.drinkAntisanguine)
    :addStep(self.inInstance, self.killHeart)
  self.leaveCave = ConditionalStep:new(self, self.reportToAnya):addStep(self.inSanguineCave, self.exitCave)
end

function QuestWendleSanguine:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[3] = self.startQuest
  steps[6] = self.investigate
  steps[9] = self.talkToRachel
  steps[12] = self.enterCave
  steps[15] = self.talkToAnya
  steps[18] = self.esther
  steps[21] = self.gatherIngredients
  steps[24] = self.brewAntisanguine
  steps[27] = self.testHedgehog
  steps[30] = self.testDuck
  steps[33] = self.testBadger
  steps[36] = self.talkToAnyaAfterTests
  steps[39] = self.talkToLiat
  steps[42] = self.talkToGidon
  steps[45] = self.deliverOres
  steps[48] = self.giveOres
  steps[51] = self.findGidon
  steps[54] = self.getHavensilver
  steps[57] = self.showLiat
  steps[60] = self.forgeSword
  steps[63] = self.armForFight
  steps[66] = self.fightHeart
  steps[69] = self.leaveCave
  steps[72] = self.finishWithAdam

  return steps
end

function QuestWendleSanguine:getCombatRequirements() return { Combat:new("Sanguine heart", heart, 500) } end

function QuestWendleSanguine:getRequiredItems() return self.itemReqs end

function QuestWendleSanguine:getRecommendedItems() return self.itemRecs end

function QuestWendleSanguine:getSections()
  return {
    Section:new("Creepy behind", {
      self.startQuest,
      self.talkToRaz,
      self.inspectBear,
      self.reportToRaz,
    }),
    Section:new("Local gossip", {
      self.talkToGefen,
      self.tradeGefen,
      self.talkToMatthew,
      self.talkToMiriam,
      self.talkToJacob,
      self.reportToGefen,
      self.reportToAdam,
    }, { self.coins, self.ale }),
    Section:new("To the farm", { self.talkToRachel, self.enterCave, self.talkToAnya }),
    Section:new("Gathering ingredients", {
      self.talkToEsther,
      self.pickPoppy,
      self.killHedgehog,
      self.pickMushroom,
      self.giveIngredients,
    }),
    Section:new("Anti-sanguine scientifically", {
      self.takeVial,
      self.fillOil,
      self.sterilise,
      self.takeSpines,
      self.grindSpines,
      self.mixSpines,
      self.takePoppy,
      self.pressPoppy,
      self.mixPoppy,
      self.takeMushroom,
      self.weighMushroom,
      self.mixMushroom,
      self.showEsther,
    }),
    Section:new("Animal experiments", { self.testHedgehog, self.testDuck, self.testBadger, self.talkToAnyaAfterTests }),
    Section:new("Getting a havensilver weapon", {
      self.talkToLiat,
      self.talkToGidon,
      self.giveOres,
      self.talkToGidonInMine,
      self.mineHavensilver,
      self.showLiat,
      self.smeltBars,
      self.smithSword,
    }, { self.copperOre, self.tinOre }),
    Section:new("Fight", {
      self.meetAnya,
      self.killHeart,
      self.reportToAnya,
      self.finishWithAdam,
    }, { self.meleeGear }),
  }
end

function QuestWendleSanguine:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.HERBLORE, 250, true),
    Reward:experience(SkillType.SMITHING, 250, true),
    Reward:new("Elegant parasol"),
    Reward:new("Access to havensilver smithing"),
    Reward:new("Ability to mix antisanguine potions (members)"),
    Reward:new("Access to Silverquill, the Dreadhog (members)"),
  }
end

return QuestWendleSanguine
