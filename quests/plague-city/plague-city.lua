local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DetailedStep = require("src/steps/detailed")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local EDMOND = wp(2568, 3334, 0)
local ALRENA = wp(2573, 3333, 0)
local DWELLBERRIES = { wp(2645, 3498, 0), wp(2633, 3496, 0), wp(2638, 3479, 0), wp(2664, 3476, 0), wp(2667, 3494, 0) }
local MCGRUBOR_RAILING = wp(2662, 3500, 0)
local PICTURE = wp(2576, 3334, 0)
local MUD_PATCH = wp(2566, 3331, 0)
local MUD_PATCH_NORTH = wp(2566, 3333, 0)
local SINK = wp(2573, 3334, 0)
local BUCKET = wp(2564, 3332, 0)
local SPADE = wp(2566, 3330, 0)
local WARDROBE = wp(2574, 3335, 0)
local AEMADS = { id.NPC.AEMAD, id.NPC.KORTAN }
local AEMAD = wp(2614, 3295, 0)
local WYDIN = wp(3016, 3204, 0)
local JATIX = wp(2919, 3431, 0)
local SNAPE_GRASS = { wp(2906, 3297, 0), wp(2907, 3295, 0), wp(2917, 3274, 0) }
local DAIRY_COW = wp(3254, 3272, 0)
local LUMBRIDGE_BUCKET = wp(3262, 3277, 0)
local EDMOND_BELOW = wp(2517, 9753, 0)
local GRILL = wp(2514, 9739, 0)
local PIPE = wp(2514, 9737, 0)
local MUD_PILE = wp(2519, 9759, 0)
local JETHICK = wp(2540, 3305, 0)
local REHNISON_DOOR = wp(2531, 3328, 0)
local TED = wp(2531, 3331, 0)
local REHNISON_LADDER = wp(2527, 3333, 0)
local REHNISON_LADDER_TOP = wp(2527, 3333, 1)
local MILLI = wp(2531, 3330, 1)
local PLAGUE_HOUSE_DOOR = wp(2540, 3273, 0)
local WEST_PLAGUE_HOUSE_DOOR = wp(2533, 3273, 0)
local CLERK = wp(2526, 3319, 0)
local TOWN_HALL_STAIRS = wp(2528, 3316, 0)
local BRAVEK = wp(2536, 3314, 1)
local KEY_BARREL = wp(2534, 3268, 0)
local STAIRS_DOWN = wp(2536, 3268, 0)
local STAIRS_UP = wp(2536, 9672, 0)
local ELENA = wp(2541, 9671, 0)
local ELENA_GATE = wp(2539, 9672, 0)
local MANHOLE = wp(2529, 3303, 0)

local EDMONDS = { id.NPC.EDMOND_TOP, id.NPC.EDMOND_BOTTOM, id.NPC.EDMOND }
local JETHICKS = { id.NPC.JETHICK, id.NPC.JETHICK_VIS }
local REHNISONS = {
  id.NPC.TED_REHNISON,
  id.NPC.TED_REHNISON_VIS,
  id.NPC.MARTHA_REHNISON,
  id.NPC.MARTHA_REHNISON_VIS,
}
local ELENAS = { id.NPC.ELENAP, id.NPC.ELENAP_VIS }
local MUD_PATCHES = { id.Loc.PLAGUEMUDPATCH2, id.Loc.PLAGUE_MUD, id.Loc.PLAGUE_HOLE }
local GRILLS = { id.Loc.PLAGUE_GRILL, id.Loc.PLAGUE_GRILL_VIS }
local MANHOLES = { id.Loc.PLAGUEMANHOLECLOSED, id.Loc.PLAGUEMANHOLEOPEN }

---@class PlagueCity: QuestHelper
local PlagueCity = QuestHelper:new("Plague City", "PLAGUE_CITY")

---@return nil
function PlagueCity:setupZones()
  self.sewer = Zone:new(wp(2506, 9737, 0), wp(2532, 9781, 0))
  self.plagueHouse = Zone:new(wp(2532, 3268, 0), wp(2541, 3272, 0))
  self.basement = Zone:new(wp(2532, 9668, 0), wp(2544, 9676, 0))
  self.elenasCell = Zone:new(wp(2540, 9669, 0), wp(2542, 9673, 0))
  self.rehnisonsUpstairs = Zone:new(wp(2526, 3328, 1), wp(2534, 3334, 1))
  self.townHallUpstairs = Zone:new(wp(2520, 3308, 1), wp(2542, 3322, 1))
  self.westArdougneNorth = Zone:new(wp(2460, 3279, 0), wp(2556, 3334, 0))
  self.westArdougneWest = Zone:new(wp(2434, 3305, 0), wp(2464, 3323, 0))
  self.westArdougneSouth = Zone:new(wp(2510, 3265, 0), wp(2556, 3280, 0))
  self.mcgruborsWood = {
    Zone:new(wp(2624, 3470, 0), wp(2650, 3507, 0)),
    Zone:new(wp(2651, 3470, 0), wp(2670, 3488, 0)),
    Zone:new(wp(2662, 3489, 0), wp(2676, 3502, 0)),
    Zone:new(wp(2666, 3503, 0), wp(2673, 3507, 0)),
  }
end

---@return nil
function PlagueCity:setupRequirements()
  self.dwellberries = ItemRequirement:new("Dwellberries", id.Obj.DWELLBERRIES)
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):setHighlightInInventory(true):costs(18)
  self.bucketsOfWater = ItemRequirement:new("Bucket of water", id.Obj.BUCKET_WATER, 4)
  self.emptyBucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY)
  self.milk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK):setHighlightInInventory(true)
  self.chocolateDust = ItemRequirement:new("Chocolate dust", id.Obj.CHOCOLATE_DUST):setHighlightInInventory(true)
  self.snapeGrass = ItemRequirement:new("Snape grass", id.Obj.SNAPE_GRASS):setHighlightInInventory(true)
  self.chocolateBar = ItemRequirement:new("Chocolate bar", id.Obj.CHOCOLATE_BAR):costs(20)
  self.pestle = ItemRequirement:new("Pestle and mortar", id.Obj.PESTLE_AND_MORTAR):includeToolBelt("TOOLBELT_PESTLE_MORTAR"):costs(4)
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE):includeToolBelt("TOOLBELT_SPADE")

  self.gasMask = ItemRequirement:new("Gas mask", id.Obj.GASMASK)
  self.wearingMask = ItemRequirement:new("Gas mask", id.Obj.GASMASK):equipped()
  self.picture = ItemRequirement:new("Picture", id.Obj.ELENA_PICTURE)
  self.book = ItemRequirement:new("Book", id.Obj.TURNIP_BOOK)
  self.chocolateyMilk = ItemRequirement:new("Chocolatey milk", id.Obj.CHOCOLATY_MILK):setHighlightInInventory(true):setRightClick()
  self.hangoverCure = ItemRequirement:new("Hangover cure", id.Obj.HANGOVER_CURE)
  self.warrant = ItemRequirement:new("Warrant", id.Obj.WARRANT)
  self.smallKey = ItemRequirement:new("A small key", id.Obj.ELENAKEY)

  self.dwellberriesToBring = self.dwellberries:copy():setObtainableDuringQuest()
  self.ropeToBring = self.rope:copy():setObtainableDuringQuest()
  self.ropeCost = CostRequirement:new({ self.rope })
  self.chocolateCost = CostRequirement:new({ self.chocolateBar })
  self.pestleCost = CostRequirement:new({ self.pestle })
  self.shopOpen = WidgetRequirement:new("interface", id.Interface.SHOP_MAIN, true, false)
  self.atWydin = Logic.AND(self.shopOpen, DistanceRequirement:new("At Wydin's store", WYDIN, 10))
  self.atJatix = Logic.AND(self.shopOpen, DistanceRequirement:new("At Jatix's shop", JATIX, 10))
  -- the shopping trip before the quest counts its slots in one row; the same steps later count one slot each
  self.atTheStart = VarRequirement:new("ELENAQUEST", 0)
  self.chocolate =
    ItemRequirement:new("Chocolate", { id.Obj.CHOCOLATE_BAR, id.Obj.CHOCOLATE_DUST, id.Obj.CHOCOLATY_MILK, id.Obj.HANGOVER_CURE }):costs(20)
  self.milkOrBucket = ItemRequirement:new("Bucket of milk", { id.Obj.BUCKET_EMPTY, id.Obj.BUCKET_MILK })
  self.shoppingSlots = FreeSlotsRequirement:new({
    self.dwellberries,
    self.rope,
    self.chocolate,
    self.pestle,
    self.snapeGrass,
    self.milkOrBucket,
  }):hideConditioned(Logic.NOT(self.atTheStart))
  self.freeSlot = FreeInventorySlotRequirement:new(1):hideConditioned(self.atTheStart)
  self.tripCost = CostRequirement:new({ self.rope, self.chocolate, self.pestle }):hideConditioned(Logic.NOT(self.atTheStart))
  self.ingredientsCost = CostRequirement:new({ self.chocolate, self.pestle }):hideConditioned(VarRequirement:new("ELENAQUEST", 27, ">="))
  self.waterToBring = self.bucketsOfWater:copy():setObtainableDuringQuest()
  self.milkToBring = self.milk:copy():setObtainableDuringQuest()
  self.chocolateDustToBring = self.chocolateDust:copy():setObtainableDuringQuest()
  self.chocolateBarToBring = self.chocolateBar:copy():setObtainableDuringQuest()
  self.pestleToBring = self.pestle:copy():setObtainableDuringQuest()
  self.dustOrBarAndPestle = Logic.OR(self.chocolateDustToBring, Logic.AND(self.chocolateBarToBring, self.pestleToBring))
    :setName("Chocolate dust")
  self.snapeGrassToBring = self.snapeGrass:copy():setObtainableDuringQuest()
  self.spadeToBring = self.spade:copy():setObtainableDuringQuest()
  self.spadeOnToolBelt = VarRequirement:new("TOOLBELT_SPADE", 1, "==", "VarPlayer", "Spade on the tool belt")
  self.spadeForSection = self.spadeToBring:copy():hideConditioned(self.spadeOnToolBelt)
  self.spade:hideConditioned(self.spadeOnToolBelt)
  self.needsDust = Logic.NOT(Logic.OR(self.chocolateDust, self.chocolateyMilk, self.hangoverCure))
  self.needsMilk = Logic.NOT(Logic.OR(self.milk, self.chocolateyMilk, self.hangoverCure))
  self.needsSnapeGrass = Logic.NOT(Logic.OR(self.snapeGrass, self.hangoverCure))
  self.needsIngredients = Logic.OR(self.needsDust, self.needsMilk, self.needsSnapeGrass)
  self.shopForIngredients = Logic.AND(self.atTheStart, self.needsIngredients)
  self.pickBerries = Logic.AND(self.atTheStart, Logic.NOT(self.dwellberries))
  self.buyTheRope = Logic.AND(self.atTheStart, Logic.NOT(self.rope))
  self.needsQuestItems = Logic.OR(self.shopForIngredients, self.pickBerries, self.buyTheRope)

  self.checkedGrill = VarRequirement:new("PLAGUECITY_CHECKED_GRILL", 1, "==", "VarPlayer", "Tried the grill")

  self.inSewer = ZoneRequirement:new(self.sewer, false, "In the sewer")
  self.inMcgruborsWood = ZoneRequirement:new(self.mcgruborsWood, false, "In McGrubor's Wood")
  self.inWestArdougne = ZoneRequirement:new({
    self.westArdougneNorth,
    self.westArdougneWest,
    self.westArdougneSouth,
    self.basement,
    self.rehnisonsUpstairs,
    self.townHallUpstairs,
  }, false, "In West Ardougne")
  self.inPlagueHouse = ZoneRequirement:new(self.plagueHouse, false, "In the plague house")
  self.inBasement = ZoneRequirement:new(self.basement, false, "Below the plague house")
  self.inElenasCell = ZoneRequirement:new(self.elenasCell, false, "In Elena's cell")
  self.upstairsAtRehnisons = ZoneRequirement:new(self.rehnisonsUpstairs, false, "Upstairs at the Rehnisons'")
  self.upstairsInTownHall = ZoneRequirement:new(self.townHallUpstairs, false, "Upstairs in the town hall")
end

function PlagueCity:setupSteps()
  self.talkToEdmond = NpcStep:new(self, "Talk to Edmond in the house north of Ardougne Castle.", EDMONDS, EDMOND)
    :addDialogStep("What's happened to her", "Accept Quest")
    :addTele()
  self.giveAlrenaTheBerries =
    NpcStep:new(self, "Give the dwellberries to Alrena, in the house north of Ardougne Castle.", id.NPC.ALRENA, ALRENA, self.dwellberries)
      :addTele()
  self.getDwellberries = ObjStep
    :new(self, "Pick up some dwellberries.", id.Obj.DWELLBERRIES, DWELLBERRIES[1], self.freeSlot, self.shoppingSlots)
    :setAllowMultiple()
    :addTileMarkers(table.unpack(DWELLBERRIES))
  self.enterTheWood = LocStep:new(
    self,
    "Squeeze through the loose railing on the north side of McGrubor's Wood.",
    id.Loc.MCGRUBORLOOSERAILING,
    MCGRUBOR_RAILING,
    self.freeSlot,
    self.shoppingSlots
  ):addTele()
  self.grabThePicture =
    ObjStep:new(self, "Take the picture from the table in the east room of Edmond's house.", id.Obj.ELENA_PICTURE, PICTURE, self.freeSlot)

  self.talkToEdmondAgain = NpcStep:new(self, "Talk to Edmond.", EDMONDS, EDMOND, self.gasMask)
  self.getAnotherMask = LocStep:new(
    self,
    "Search Alrena's wardrobe for a new gas mask.",
    { id.Loc.ALRENASCUPBOARDSHUT, id.Loc.ALRENASCUPBOARDOPEN },
    WARDROBE,
    self.freeSlot
  ):addTele()
  self.fillTheBuckets = LocStep:new(self, "Fill your empty bucket.", id.Loc.AREA_ARDOUGNE_POSH_SINK, SINK, self.emptyBucket)
    :addCoords(SINK)
    :makes(id.Obj.BUCKET_WATER)
    :makeAmount(4)
  self.takeTheBucket = ObjStep:new(self, "Take the bucket from Edmond's house.", id.Obj.BUCKET_EMPTY, BUCKET, self.freeSlot)
  self.pourWater, self.waterLeft = {}, {}
  for left = 4, 1, -1 do
    local water = ItemRequirement:new("Bucket of water", id.Obj.BUCKET_WATER, left):setHighlightInInventory(true)
    self.waterLeft[#self.waterLeft + 1] = water
    self.pourWater[#self.pourWater + 1] = LocStep:new(
      self,
      "Use a bucket of water on the mud patch in Edmond's garden, between the cabbages and potatoes:<br>" .. left .. " to go.",
      MUD_PATCHES,
      MUD_PATCH,
      water
    ):addIcon(id.Obj.BUCKET_WATER)
  end
  self.digTheHole = LocStep:new(self, "Dig the mud patch.", id.Loc.PLAGUEMUDPATCH1, MUD_PATCH, self.spade)
    :addCoords({ MUD_PATCH, MUD_PATCH_NORTH })
  self.takeTheSpade = ObjStep:new(self, "Take the spade.<br><br>You can add it to your tool belt.", id.Obj.SPADE, SPADE, self.freeSlot)
  self.goDownTheHole = LocStep:new(self, "Go down the hole.", MUD_PATCHES, MUD_PATCH)
  self.climbBackUp =
    LocStep:new(self, "Climb the mud pile back up to Edmond's garden: you still need the picture of Elena.", id.Loc.PLAGUEMUDPILE, MUD_PILE)
  self.climbUpForMask =
    LocStep:new(self, "Climb the mud pile back up to Edmond's garden for a new gas mask.", id.Loc.PLAGUEMUDPILE, MUD_PILE)
  self.climbUpForRope = LocStep:new(self, "Climb the mud pile back up to Edmond's garden to buy a rope.", id.Loc.PLAGUEMUDPILE, MUD_PILE)
  self.tradeAemad =
    NpcStep:new(self, "Trade Aemad, south-west of the Ardougne lodestone.", AEMADS, AEMAD, self.ropeCost, self.freeSlot, self.shoppingSlots)
      :setRightClick()
      :addTele()
  self.buyRope = ShopStep:new(self, "Buy a rope.", id.Obj.ROPE, AEMAD, self.ropeCost, self.freeSlot, self.shoppingSlots)
  self.getRope = ConditionalStep:new(self, self.tradeAemad, "Buy a rope from Aemad in East Ardougne."):addStep(self.shopOpen, self.buyRope)
  self.tradeWydin = NpcStep:new(
    self,
    "Trade Wydin for a chocolate bar, just south of the Port Sarim lodestone.",
    id.NPC.WYDIN,
    WYDIN,
    self.chocolateCost,
    self.freeSlot,
    self.shoppingSlots
  )
    :setRightClick()
    :addTele()
  self.buyChocolate =
    ShopStep:new(self, "Buy a chocolate bar.", id.Obj.CHOCOLATE_BAR, WYDIN, self.chocolateCost, self.freeSlot, self.shoppingSlots)
  self.tradeJatix = NpcStep:new(
    self,
    "Trade Jatix for a pestle and mortar, in Taverley.<br><br>You can add it to your tool belt.",
    id.NPC.OMGE_SKILL_MASTER_HERBLORE,
    JATIX,
    self.pestleCost,
    self.freeSlot,
    self.shoppingSlots
  )
    :setRightClick()
    :addTele()
  self.buyPestle =
    ShopStep:new(self, "Buy a pestle and mortar.", id.Obj.PESTLE_AND_MORTAR, JATIX, self.pestleCost, self.freeSlot, self.shoppingSlots)
  self.powderChocolate = DetailedStep:new(
    self,
    "Right-click the chocolate bar to powder it.",
    nil,
    self.chocolateBar:copy():setHighlightInInventory():setRightClick(),
    self.pestle
  ):makes(id.Obj.CHOCOLATE_DUST)
  self.pickSnapeGrass =
    ObjStep:new(self, "Pick up snape grass west of Rimmington.", id.Obj.SNAPE_GRASS, SNAPE_GRASS[1], self.freeSlot, self.shoppingSlots)
      :setAllowMultiple()
      :addTileMarkers(table.unpack(SNAPE_GRASS))
      :addTele()
  self.milkCow =
    LocStep
      :new(self, "Milk a dairy cow in the Lumbridge cow field.", { id.Loc.DAIRY_COW, id.Loc.COOK_DAIRY_COW }, DAIRY_COW, self.emptyBucket)
      :addCoords({ DAIRY_COW })
      :addTele()
  self.takeLumbridgeBucket =
    ObjStep
      :new(self, "Pick up the bucket in the Lumbridge cow field.", id.Obj.BUCKET_EMPTY, LUMBRIDGE_BUCKET, self.freeSlot, self.shoppingSlots)
      :setMaxDistance(10)
      :addTele()
  self.tryTheGrill = LocStep:new(self, "Try to open the grill on the pipe at the south end of the sewer.", GRILLS, GRILL)
  self.ropeTheGrill = LocStep:new(self, "Use a rope on the grill.", GRILLS, GRILL, self.rope):addIcon(id.Obj.ROPE)
  self.pullTheGrill = NpcStep:new(self, "Talk to Edmond.", EDMONDS, EDMOND_BELOW)
  self.climbThePipe =
    LocStep:new(self, "Wear the gas mask and climb up the pipe into West Ardougne.", id.Loc.PLAGUESEWERPIPE_OPEN, PIPE, self.wearingMask)

  self.talkToJethick = NpcStep:new(self, "Show Jethick the picture of Elena. He walks around the square.", JETHICKS, JETHICK, self.picture)
    :addDialogStep("Hi, I'm looking for a woman from East Ardougne", "Yes, I'll return it for you")
  self.getBookFromJethick = NpcStep:new(self, "Talk to Jethick in the square to get his book.", JETHICKS, JETHICK, self.freeSlot)
    :addDialogStep("Hi, I'm looking for a woman from East Ardougne", "Yes, I'll return it for you")
  self.talkToJethick:addSubSteps(self.getBookFromJethick)
  self.giveTedTheBook = LocStep:new(
    self,
    "Knock at the Rehnisons' house, north of the town hall, to return Jethick's book.",
    id.Loc.REHNISONDOORSHUT,
    REHNISON_DOOR,
    self.book
  )
  self.talkToTheRehnisons = NpcStep:new(self, "Talk to Martha or Ted Rehnison.", REHNISONS, TED)
  self.climbToMilli = LocStep
    :new(self, "Climb the ladder in the Rehnisons' house.", id.Loc.AREA_ARDOUGNE_RUN_DOWN_LADDER_UP, REHNISON_LADDER)
    :addCoords(REHNISON_LADDER)
  self.climbDownFromMilli = LocStep:new(self, "Climb down the ladder.", id.Loc.AREA_ARDOUGNE_RUN_DOWN_LADDER_DOWN, REHNISON_LADDER_TOP)
    :addCoords(REHNISON_LADDER_TOP)
  self.talkToMilli = NpcStep:new(self, "Talk to Milli Rehnison.", id.NPC.MILLI, MILLI)
  self.tryThePlagueHouse = LocStep:new(
    self,
    "Try to open one of the doors with a black cross on the house in the south-east of West Ardougne.",
    id.Loc.PLAGUEELENADOORSHUT,
    PLAGUE_HOUSE_DOOR
  )
    :allowMultipleHighlights(true)
    :addDialogStep("I fear not a mere plague")

  self.talkToClerk = NpcStep:new(self, "Talk to the Clerk in the town hall, north of the square.", id.NPC.CLERK, CLERK)
    :addDialogStep("I need permission to enter a plague house", "This is urgent though")
  self.talkToBravek = NpcStep:new(self, "Talk to Bravek in the east room.", id.NPC.BRAVEK, BRAVEK)
    :addDialogStep("This is really important though", "Do you know what's in the cure")
  self.mixTheChocolate = DetailedStep:new(self, "Use the chocolate dust on the bucket of milk.", nil, self.chocolateDust, self.milk)
    :makes(id.Obj.CHOCOLATY_MILK)
  self.addSnapeGrass = DetailedStep:new(self, "Use the snape grass on the chocolatey milk.", nil, self.snapeGrass, self.chocolateyMilk)
    :makes(id.Obj.HANGOVER_CURE)
  self.giveBravekTheCure = NpcStep:new(self, "Give Bravek the hangover cure.", id.NPC.BRAVEK, BRAVEK, self.hangoverCure)
    :addDialogStep("They won't listen to me")
  self.askForWarrant = NpcStep:new(self, "Talk to Bravek again for the warrant.", id.NPC.BRAVEK, BRAVEK, self.freeSlot)
    :addDialogStep("They won't listen to me")
  self.leaveTownHall =
    LocStep:new(self, "Go downstairs in the town hall, then take the warrant to the plague house.", id.Loc.AREA_ARDOUGNE_BASIC_STAIRS_TOP)
  self.enterThePlagueHouse =
    LocStep:new(self, "Take the warrant to the door with the black cross.", id.Loc.PLAGUEELENADOORSHUT, PLAGUE_HOUSE_DOOR, self.warrant)
      :addCoords({ WEST_PLAGUE_HOUSE_DOOR, PLAGUE_HOUSE_DOOR })
  self.enterThePlagueHouse:addSubSteps(self.leaveTownHall)
  self.searchTheBarrel =
    LocStep:new(self, "Search the barrel in the plague house for a small key.", id.Loc.PLAGUEKEYBARREL, KEY_BARREL, self.freeSlot)
  self.goDownstairs = LocStep:new(self, "Go down the spooky stairs.", id.Loc.PLAGUEHOUSESTAIRSDOWN, STAIRS_DOWN, self.smallKey)
  self.backUpForTheKey =
    LocStep:new(self, "Go back up the stairs: the key is in a barrel on the floor above.", id.Loc.PLAGUEHOUSESTAIRSUP, STAIRS_UP)
  self.unlockTheCell = LocStep:new(self, "Unlock the cell door.", id.Loc.ELENAGATESHUT, ELENA_GATE, self.smallKey)
  self.freeElena = NpcStep:new(self, "Talk to Elena.", ELENAS, ELENA, self.smallKey)

  self.leaveTheBasement = LocStep:new(self, "Go back up the spooky stairs.", id.Loc.PLAGUEHOUSESTAIRSUP, STAIRS_UP)
  self.leaveTheCell = LocStep:new(self, "Leave the cell.", { id.Loc.ELENAGATESHUT, id.Loc.ELENAGATEOPEN }, ELENA_GATE)
  self.downTheManhole = LocStep:new(self, "Open the manhole south of the square and climb down it.", MANHOLES, MANHOLE)
  self.finishWithEdmond = NpcStep:new(self, "Talk to Edmond in the sewer to finish the quest.", EDMONDS, EDMOND_BELOW)

  self.backDownTheHole = LocStep:new(self, "Go back down the hole in Edmond's garden to get into West Ardougne.", MUD_PATCHES, MUD_PATCH)
    :addTele()
  self.backThroughThePipe =
    LocStep:new(self, "Climb back up the pipe into West Ardougne, gas mask on.", id.Loc.PLAGUESEWERPIPE_OPEN, PIPE, self.wearingMask)

  self.getIngredients = ConditionalStep:new(self, self.mixTheChocolate)
    :addStep(Logic.AND(self.needsDust, self.chocolateBar, self.pestle), self.powderChocolate)
    :addStep(Logic.AND(self.needsDust, Logic.NOT(self.pestle), self.atJatix), self.buyPestle)
    :addStep(Logic.AND(self.needsDust, Logic.NOT(self.pestle)), self.tradeJatix)
    :addStep(Logic.AND(self.needsDust, self.atWydin), self.buyChocolate)
    :addStep(self.needsDust, self.tradeWydin)
    :addStep(self.needsSnapeGrass, self.pickSnapeGrass)
    :addStep(Logic.AND(self.needsMilk, self.emptyBucket), self.milkCow)
    :addStep(self.needsMilk, self.takeLumbridgeBucket)
  self.gatherQuestItems = ConditionalStep:new(self, self.talkToEdmond, "Gather the quest items.")
    :addStep(self.shopForIngredients, self.getIngredients)
    :addStep(Logic.AND(self.pickBerries, self.inMcgruborsWood), self.getDwellberries)
    :addStep(self.pickBerries, self.enterTheWood)
    :addStep(self.buyTheRope, self.getRope)
    :setVisibleWhen(self.needsQuestItems)

  self.giveAlrenaTheBerries:addSubSteps(self.getDwellberries, self.enterTheWood)
  self.pourWater[1]:addSubSteps(self.takeTheBucket, self.fillTheBuckets, self.pourWater[2], self.pourWater[3], self.pourWater[4])
  self.digTheHole:addSubSteps(self.takeTheSpade, self.goDownTheHole, self.climbBackUp)
  self.ropeTheGrill:addSubSteps(self.tryTheGrill, self.pullTheGrill, self.climbUpForRope, self.tradeAemad, self.buyRope)
  self.talkToMilli:addSubSteps(self.climbToMilli)
  self.tryThePlagueHouse:addSubSteps(self.climbDownFromMilli)
  self.mixTheChocolate:addSubSteps(
    self.addSnapeGrass,
    self.tradeJatix,
    self.buyPestle,
    self.tradeWydin,
    self.buyChocolate,
    self.powderChocolate,
    self.pickSnapeGrass,
    self.takeLumbridgeBucket,
    self.milkCow
  )
  self.giveBravekTheCure:addSubSteps(self.askForWarrant)
  self.freeElena:addSubSteps(self.searchTheBarrel, self.goDownstairs, self.backUpForTheKey, self.unlockTheCell)
  self.finishWithEdmond:addSubSteps(self.leaveTheCell, self.leaveTheBasement, self.downTheManhole)
  self.talkToEdmondAgain:addSubSteps(self.getAnotherMask, self.climbUpForMask)
end

---@param step Step
---@return ConditionalStep
function PlagueCity:inTheCity(step)
  return ConditionalStep:new(self, self.backDownTheHole)
    :addStep(self.inWestArdougne, step)
    :addStep(Logic.AND(self.inSewer, Logic.NOT(self.gasMask)), self.climbUpForMask)
    :addStep(self.inSewer, self.backThroughThePipe)
    :addStep(Logic.NOT(self.gasMask), self.getAnotherMask)
end

---@param step Step
---@param going string
---@return ConditionalStep
function PlagueCity:upToBravek(step, going, row)
  local stairs = LocStep:new(self, "Climb the town hall stairs " .. going .. ".", id.Loc.AREA_ARDOUGNE_BASIC_STAIRS, TOWN_HALL_STAIRS)
    :addCoords(TOWN_HALL_STAIRS)
  local rowStep = row or step
  rowStep:addSubSteps(stairs)
  return ConditionalStep:new(self, stairs):addStep(self.upstairsInTownHall, step)
end

function PlagueCity:loadSteps()
  local AND = Logic.AND

  -- Old School's ELENAQUEST values, kept: clientscript 8232 frees the book and picture at 21 and the
  -- scruffy note at 27.

  local steps = {
    [0] = ConditionalStep:new(self, self.talkToEdmond):addStep(self.needsQuestItems, self.gatherQuestItems),
    [1] = ConditionalStep:new(self, self.enterTheWood)
      :addStep(self.dwellberries, self.giveAlrenaTheBerries)
      :addStep(self.inMcgruborsWood, self.getDwellberries),
    [2] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(Logic.NOT(self.gasMask), self.getAnotherMask)
      :addStep(self.picture, self.talkToEdmondAgain),
    [7] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(AND(self.picture, Logic.NOT(self.rope)), self.getRope)
      :addStep(AND(self.picture, self.spade), self.digTheHole)
      :addStep(self.picture, self.takeTheSpade),
    [8] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(AND(self.inSewer, self.picture, self.checkedGrill, Logic.NOT(self.rope)), self.climbUpForRope)
      :addStep(AND(self.inSewer, self.picture, self.checkedGrill), self.ropeTheGrill)
      :addStep(AND(self.inSewer, self.picture), self.tryTheGrill)
      :addStep(self.inSewer, self.climbBackUp)
      :addStep(AND(self.picture, Logic.NOT(self.rope)), self.getRope)
      :addStep(self.picture, self.goDownTheHole),
    [9] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(AND(self.inSewer, self.picture), self.pullTheGrill)
      :addStep(self.inSewer, self.climbBackUp)
      :addStep(self.picture, self.goDownTheHole),
    [10] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(AND(self.inWestArdougne, self.picture), self.talkToJethick)
      :addStep(AND(self.inSewer, self.picture, Logic.NOT(self.gasMask)), self.climbUpForMask)
      :addStep(AND(self.inSewer, self.picture), self.climbThePipe)
      :addStep(self.inSewer, self.climbBackUp)
      :addStep(Logic.NOT(self.gasMask), self.getAnotherMask)
      :addStep(self.picture, self.goDownTheHole),

    [20] = self:inTheCity(ConditionalStep:new(self, self.getBookFromJethick):addStep(self.book, self.giveTedTheBook)),
    [21] = self:inTheCity(self.talkToTheRehnisons),
    [22] = self:inTheCity(ConditionalStep:new(self, self.climbToMilli):addStep(self.upstairsAtRehnisons, self.talkToMilli)),
    [23] = self:inTheCity(ConditionalStep:new(self, self.tryThePlagueHouse):addStep(self.upstairsAtRehnisons, self.climbDownFromMilli)),
    [24] = self:inTheCity(self.talkToClerk),
    [25] = self:inTheCity(self:upToBravek(self.talkToBravek, "to Bravek")),
    [26] = ConditionalStep:new(self, self.mixTheChocolate)
      :addStep(self.hangoverCure, self:inTheCity(self:upToBravek(self.giveBravekTheCure, "to give Bravek the cure")))
      :addStep(AND(self.chocolateyMilk, self.snapeGrass), self.addSnapeGrass)
      :addStep(self.needsIngredients, self.getIngredients),
    [27] = self:inTheCity(
      ConditionalStep:new(self, self:upToBravek(self.askForWarrant, "for the warrant", self.giveBravekTheCure))
        :addStep(self.inElenasCell, self.freeElena)
        :addStep(AND(self.inBasement, self.smallKey), self.unlockTheCell)
        :addStep(self.inBasement, self.backUpForTheKey)
        :addStep(AND(self.inPlagueHouse, self.smallKey), self.goDownstairs)
        :addStep(self.inPlagueHouse, self.searchTheBarrel)
        :addStep(AND(self.upstairsInTownHall, self.warrant), self.leaveTownHall)
        :addStep(self.warrant, self.enterThePlagueHouse)
    ),
    -- Edmond goes down for the grill and is still there at the end, so the way back is the manhole
    -- into the sewer rather than up the mud pile to his garden.
    [28] = ConditionalStep:new(self, self.finishWithEdmond)
      :addStep(self.inElenasCell, self.leaveTheCell)
      :addStep(self.inBasement, self.leaveTheBasement)
      :addStep(self.inWestArdougne, self.downTheManhole),
  }
  for i, step in ipairs(self.pourWater) do
    steps[2 + i] = ConditionalStep:new(self, step)
      :addStep(AND(self.emptyBucket, Logic.NOT(self.waterLeft[i])), self.fillTheBuckets)
      :addStep(Logic.NOT(Logic.OR(self.emptyBucket, self.waterLeft[4])), self.takeTheBucket)
  end
  return steps
end

function PlagueCity:getRequiredItems()
  return {
    self.dwellberriesToBring,
    self.ropeToBring,
    self.waterToBring,
    self.spadeToBring,
    self.milkToBring,
    self.dustOrBarAndPestle,
    self.snapeGrassToBring,
    self.tripCost,
  }
end

function PlagueCity:getRewards()
  return {
    Rewards:questPoints(1),
    Rewards:experience(SkillType.MINING, 2425),
    Rewards:item("Gas mask", 1, id.Obj.GASMASK),
    Rewards:item("A magic scroll", 1, id.Obj.ARDOUGNESCROLL),
    Rewards:new("Ardougne Teleport, once the scroll is read"),
    Rewards:new("Access to West Ardougne"),
  }
end

function PlagueCity:getSections()
  return {
    Section:new("Getting started", {
      self.gatherQuestItems,
      self.talkToEdmond,
      self.giveAlrenaTheBerries,
      self.grabThePicture,
    }, {
      self.dwellberriesToBring,
      self.ropeToBring,
      self.dustOrBarAndPestle,
      self.snapeGrassToBring,
      self.milkToBring,
      self.tripCost,
      self.shoppingSlots,
    }),
    Section:new("Breaking in", {
      self.talkToEdmondAgain,
      self.pourWater[1],
      self.digTheHole,
      self.ropeTheGrill,
      self.climbThePipe,
    }, {
      self.gasMask,
      self.picture,
      self.waterToBring,
      self.ropeToBring,
      self.ropeCost,
      self.spadeForSection,
    }),
    Section:new("The search for Elena", {
      self.talkToJethick,
      self.giveTedTheBook,
      self.talkToTheRehnisons,
      self.talkToMilli,
      self.tryThePlagueHouse,
    }, { self.picture }),
    Section:new("Getting to Elena", {
      self.talkToClerk,
      self.talkToBravek,
      self.mixTheChocolate,
      self.giveBravekTheCure,
      self.enterThePlagueHouse,
      self.freeElena,
    }, {
      self.milkToBring,
      self.dustOrBarAndPestle,
      self.snapeGrassToBring,
      self.ingredientsCost,
    }),
    Section:new("Finishing up", { self.finishWithEdmond }),
  }
end

return PlagueCity
