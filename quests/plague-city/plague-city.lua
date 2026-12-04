local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local EDMOND = wp(2568, 3334, 0)
local ALRENA = wp(2573, 3333, 0)
local DWELLBERRIES = { wp(2645, 3498, 0), wp(2633, 3496, 0), wp(2638, 3479, 0), wp(2664, 3476, 0), wp(2667, 3494, 0) }
local PICTURE = wp(2576, 3334, 0)
local MUD_PATCH = wp(2566, 3331, 0)
local SINK = wp(2573, 3334, 0)
local EDMOND_BELOW = wp(2517, 9753, 0)
local GRILL = wp(2514, 9739, 0)
local PIPE = wp(2514, 9737, 0)
local MUD_PILE = wp(2519, 9759, 0)
local JETHICK = wp(2540, 3305, 0)
local REHNISON_DOOR = wp(2531, 3328, 0)
local TED = wp(2531, 3331, 0)
local REHNISON_LADDER = wp(2527, 3333, 0)
local MILLI = wp(2531, 3330, 1)
local PLAGUE_HOUSE_DOOR = wp(2540, 3273, 0)
local CLERK = wp(2526, 3319, 0)
local TOWN_HALL_STAIRS = wp(2528, 3316, 0)
local BRAVEK = wp(2536, 3314, 1)
local KEY_BARREL = wp(2534, 3268, 0)
local STAIRS_DOWN = wp(2536, 3268, 0)
local STAIRS_UP = wp(2536, 9672, 0)
local ELENA = wp(2541, 9671, 0)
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
  self.rehnisonsUpstairs = Zone:new(wp(2526, 3328, 1), wp(2534, 3334, 1))
  self.townHallUpstairs = Zone:new(wp(2520, 3308, 1), wp(2542, 3322, 1))
  self.westArdougneNorth = Zone:new(wp(2460, 3279, 0), wp(2556, 3334, 0))
  self.westArdougneWest = Zone:new(wp(2434, 3305, 0), wp(2464, 3323, 0))
  self.westArdougneSouth = Zone:new(wp(2510, 3265, 0), wp(2556, 3280, 0))
end

---@return nil
function PlagueCity:setupRequirements()
  self.dwellberries = ItemRequirement:new("Dwellberries", id.Obj.DWELLBERRIES):setHighlightInInventory(true)
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):setHighlightInInventory(true)
  self.bucketsOfWater = ItemRequirement:new("Bucket of water", id.Obj.BUCKET_WATER, 4)
  self.emptyBucket = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY):setHighlightInInventory(true)
  self.milk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK):setHighlightInInventory(true)
  self.chocolateDust = ItemRequirement:new("Chocolate dust", id.Obj.CHOCOLATE_DUST):setHighlightInInventory(true)
  self.snapeGrass = ItemRequirement:new("Snape grass", id.Obj.SNAPE_GRASS):setHighlightInInventory(true)

  self.gasMask = ItemRequirement:new("Gas mask", id.Obj.GASMASK):setHighlightInInventory(true)
  self.wearingMask = WornRequirement:new("Wearing the gas mask", id.Obj.GASMASK)
  self.picture = ItemRequirement:new("Picture", id.Obj.ELENA_PICTURE):setHighlightInInventory(true)
  self.book = ItemRequirement:new("Book", id.Obj.TURNIP_BOOK):setHighlightInInventory(true)
  self.chocolateyMilk = ItemRequirement:new("Chocolatey milk", id.Obj.CHOCOLATY_MILK):setHighlightInInventory(true)
  self.hangoverCure = ItemRequirement:new("Hangover cure", id.Obj.HANGOVER_CURE):setHighlightInInventory(true)
  self.warrant = ItemRequirement:new("Warrant", id.Obj.WARRANT):setHighlightInInventory(true)
  self.smallKey = ItemRequirement:new("A small key", id.Obj.ELENAKEY):setHighlightInInventory(true)

  self.checkedGrill = VarRequirement:new("PLAGUECITY_CHECKED_GRILL", 1, "==", "VarPlayer", "Tried the grill")

  self.inSewer = ZoneRequirement:new(self.sewer, false, "In the sewer")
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
  self.upstairsAtRehnisons = ZoneRequirement:new(self.rehnisonsUpstairs, false, "Upstairs at the Rehnisons'")
  self.upstairsInTownHall = ZoneRequirement:new(self.townHallUpstairs, false, "Upstairs in the town hall")
end

function PlagueCity:setupSteps()
  self.talkToEdmond = NpcStep:new(self, "Talk to Edmond in the house north of Ardougne Castle.", EDMONDS, EDMOND)
    :addDialogStep("What's happened to her", "Accept Quest")
  self.giveAlrenaTheBerries =
    NpcStep:new(self, "Give the dwellberries to Edmond's wife Alrena, in the same house.", id.NPC.ALRENA, ALRENA, self.dwellberries)
  self.getDwellberries = ObjStep:new(
    self,
    "Get some dwellberries: pick them up in McGrubor's Wood, north of the Rangers' Guild, or buy them on the Grand Exchange.",
    id.Obj.DWELLBERRIES,
    DWELLBERRIES[1]
  ):addTileMarkers(table.unpack(DWELLBERRIES))
  self.grabThePicture =
    ObjStep:new(self, "Take the picture of Elena from the table in the east room of Edmond's house.", id.Obj.ELENA_PICTURE, PICTURE)

  self.talkToEdmondAgain = NpcStep:new(self, "Talk to Edmond again now you have the gas mask.", EDMONDS, EDMOND, self.gasMask)
  self.fillTheBuckets = LocStep:new(
    self,
    "Fill your empty buckets at the sink by Alrena, in Edmond's house.",
    id.Loc.AREA_ARDOUGNE_POSH_SINK,
    SINK,
    self.emptyBucket
  ):addCoords(SINK)
  self.pourWater, self.waterLeft = {}, {}
  for left = 4, 1, -1 do
    local water = ItemRequirement:new("Bucket of water", id.Obj.BUCKET_WATER, left):setHighlightInInventory(true)
    self.waterLeft[#self.waterLeft + 1] = water
    self.pourWater[#self.pourWater + 1] = LocStep:new(
      self,
      "Use a bucket of water on the mud patch in Edmond's garden, between the cabbages and potatoes: " .. left .. " to go.",
      MUD_PATCHES,
      MUD_PATCH,
      water
    ):addIcon(id.Obj.BUCKET_WATER)
  end
  self.digTheHole = LocStep:new(self, "Dig the mud patch.", MUD_PATCHES, MUD_PATCH)
  self.goDownTheHole = LocStep:new(self, "Go down the hole in Edmond's garden.", MUD_PATCHES, MUD_PATCH)
  self.climbBackUp =
    LocStep:new(self, "Climb the mud pile back up to Edmond's garden: you still need the picture of Elena.", id.Loc.PLAGUEMUDPILE, MUD_PILE)
  self.tryTheGrill = LocStep:new(self, "Try to open the grill on the pipe at the south end of the sewer.", GRILLS, GRILL)
  self.ropeTheGrill = LocStep:new(self, "Use a rope on the grill.", GRILLS, GRILL, self.rope):addIcon(id.Obj.ROPE)
  self.pullTheGrill = NpcStep:new(self, "Talk to Edmond so he can help you pull the grill off.", EDMONDS, EDMOND_BELOW)
  self.climbThePipe =
    LocStep:new(self, "Wear the gas mask and climb up the pipe into West Ardougne.", id.Loc.PLAGUESEWERPIPE_OPEN, PIPE, self.wearingMask)

  self.talkToJethick = NpcStep:new(self, "Show Jethick the picture of Elena. He walks around the square.", JETHICKS, JETHICK, self.picture)
    :addDialogStep("Hi, I'm looking for a woman from East Ardougne", "Yes, I'll return it for you")
  self.getBookFromJethick = NpcStep:new(self, "Talk to Jethick in the square to get his book.", JETHICKS, JETHICK)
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
  self.addSnapeGrass = DetailedStep:new(self, "Use the snape grass on the chocolatey milk.", nil, self.snapeGrass, self.chocolateyMilk)
  self.giveBravekTheCure = NpcStep:new(self, "Give Bravek the hangover cure.", id.NPC.BRAVEK, BRAVEK, self.hangoverCure)
    :addDialogStep("They won't listen to me")
  self.askForWarrant = NpcStep:new(self, "Talk to Bravek again for the warrant.", id.NPC.BRAVEK, BRAVEK)
    :addDialogStep("They won't listen to me")
  self.leaveTownHall =
    LocStep:new(self, "Go downstairs in the town hall, then take the warrant to the plague house.", id.Loc.AREA_ARDOUGNE_BASIC_STAIRS_TOP)
  self.enterThePlagueHouse =
    LocStep:new(self, "Take the warrant to the door with the black cross.", id.Loc.PLAGUEELENADOORSHUT, PLAGUE_HOUSE_DOOR, self.warrant)
  self.enterThePlagueHouse:addSubSteps(self.leaveTownHall)
  self.searchTheBarrel = LocStep:new(self, "Search the barrel in the plague house for a small key.", id.Loc.PLAGUEKEYBARREL, KEY_BARREL)
  self.goDownstairs = LocStep:new(self, "Go down the spooky stairs.", id.Loc.PLAGUEHOUSESTAIRSDOWN, STAIRS_DOWN, self.smallKey)
  self.backUpForTheKey =
    LocStep:new(self, "Go back up the stairs: the key is in a barrel on the floor above.", id.Loc.PLAGUEHOUSESTAIRSUP, STAIRS_UP)
  self.freeElena = NpcStep:new(self, "Unlock the cell and talk to Elena.", ELENAS, ELENA, self.smallKey)

  self.leaveTheBasement = LocStep:new(self, "Go back up the spooky stairs.", id.Loc.PLAGUEHOUSESTAIRSUP, STAIRS_UP)
  self.downTheManhole = LocStep:new(self, "Open the manhole south of the square and climb down it.", MANHOLES, MANHOLE)
  self.finishWithEdmond = NpcStep:new(self, "Talk to Edmond in the sewer to finish the quest.", EDMONDS, EDMOND_BELOW)

  self.backDownTheHole = LocStep:new(self, "Go back down the hole in Edmond's garden to get into West Ardougne.", MUD_PATCHES, MUD_PATCH)
  self.backThroughThePipe =
    LocStep:new(self, "Climb back up the pipe into West Ardougne, gas mask on.", id.Loc.PLAGUESEWERPIPE_OPEN, PIPE, self.wearingMask)
end

---@param step Step
---@return ConditionalStep
function PlagueCity:inTheCity(step)
  return ConditionalStep:new(self, self.backDownTheHole):addStep(self.inWestArdougne, step):addStep(self.inSewer, self.backThroughThePipe)
end

---@param step Step
---@param going string
---@return ConditionalStep
function PlagueCity:upToBravek(step, going)
  local stairs = LocStep:new(self, "Climb the town hall stairs " .. going .. ".", id.Loc.AREA_ARDOUGNE_BASIC_STAIRS, TOWN_HALL_STAIRS)
    :addCoords(TOWN_HALL_STAIRS)
  return ConditionalStep:new(self, stairs):addStep(self.upstairsInTownHall, step)
end

function PlagueCity:loadSteps()
  local AND = Logic.AND

  -- Old School's ELENAQUEST values, kept: clientscript 8232 frees the book and picture at 21 and the
  -- scruffy note at 27.

  local steps = {
    [0] = self.talkToEdmond,
    [1] = ConditionalStep:new(self, self.getDwellberries):addStep(self.dwellberries, self.giveAlrenaTheBerries),
    [2] = ConditionalStep:new(self, self.grabThePicture):addStep(self.picture, self.talkToEdmondAgain),
    [7] = ConditionalStep:new(self, self.grabThePicture):addStep(self.picture, self.digTheHole),
    [8] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(AND(self.inSewer, self.picture, self.checkedGrill), self.ropeTheGrill)
      :addStep(AND(self.inSewer, self.picture), self.tryTheGrill)
      :addStep(self.inSewer, self.climbBackUp)
      :addStep(self.picture, self.goDownTheHole),
    [9] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(AND(self.inSewer, self.picture), self.pullTheGrill)
      :addStep(self.inSewer, self.climbBackUp)
      :addStep(self.picture, self.goDownTheHole),
    [10] = ConditionalStep:new(self, self.grabThePicture)
      :addStep(AND(self.inWestArdougne, self.picture), self.talkToJethick)
      :addStep(AND(self.inSewer, self.picture), self.climbThePipe)
      :addStep(self.inSewer, self.climbBackUp)
      :addStep(self.picture, self.goDownTheHole),

    [20] = self:inTheCity(ConditionalStep:new(self, self.getBookFromJethick):addStep(self.book, self.giveTedTheBook)),
    [21] = self:inTheCity(self.talkToTheRehnisons),
    [22] = self:inTheCity(ConditionalStep:new(self, self.climbToMilli):addStep(self.upstairsAtRehnisons, self.talkToMilli)),
    [23] = self:inTheCity(self.tryThePlagueHouse),
    [24] = self:inTheCity(self.talkToClerk),
    [25] = self:inTheCity(self:upToBravek(self.talkToBravek, "to Bravek")),
    [26] = ConditionalStep:new(self, self.mixTheChocolate)
      :addStep(self.hangoverCure, self:inTheCity(self:upToBravek(self.giveBravekTheCure, "to give Bravek the cure")))
      :addStep(self.chocolateyMilk, self.addSnapeGrass),
    [27] = self:inTheCity(
      ConditionalStep:new(self, self:upToBravek(self.askForWarrant, "for the warrant"))
        :addStep(AND(self.inBasement, self.smallKey), self.freeElena)
        :addStep(self.inBasement, self.backUpForTheKey)
        :addStep(AND(self.inPlagueHouse, self.smallKey), self.goDownstairs)
        :addStep(self.inPlagueHouse, self.searchTheBarrel)
        :addStep(AND(self.upstairsInTownHall, self.warrant), self.leaveTownHall)
        :addStep(self.warrant, self.enterThePlagueHouse)
    ),
    -- Edmond goes down for the grill and is still there at the end, so the way back is the manhole
    -- into the sewer rather than up the mud pile to his garden.
    [28] = ConditionalStep:new(self, self.finishWithEdmond)
      :addStep(self.inBasement, self.leaveTheBasement)
      :addStep(self.inWestArdougne, self.downTheManhole),
  }
  for i, step in ipairs(self.pourWater) do
    steps[2 + i] = ConditionalStep:new(self, step):addStep(AND(self.emptyBucket, Logic.NOT(self.waterLeft[i])), self.fillTheBuckets)
  end
  return steps
end

function PlagueCity:getRequiredItems()
  return { self.dwellberries, self.rope, self.bucketsOfWater, self.milk, self.chocolateDust, self.snapeGrass }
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
      self.talkToEdmond,
      self.getDwellberries,
      self.giveAlrenaTheBerries,
      self.grabThePicture,
    }),
    Section:new("Breaking in", {
      self.talkToEdmondAgain,
      self.fillTheBuckets,
      self.pourWater[1],
      self.pourWater[2],
      self.pourWater[3],
      self.pourWater[4],
      self.digTheHole,
      self.goDownTheHole,
      self.climbBackUp,
      self.tryTheGrill,
      self.ropeTheGrill,
      self.pullTheGrill,
      self.climbThePipe,
    }),
    Section:new("The search for Elena", {
      self.talkToJethick,
      self.giveTedTheBook,
      self.talkToTheRehnisons,
      self.climbToMilli,
      self.talkToMilli,
      self.tryThePlagueHouse,
    }),
    Section:new("Getting to Elena", {
      self.talkToClerk,
      self.talkToBravek,
      self.mixTheChocolate,
      self.addSnapeGrass,
      self.giveBravekTheCure,
      self.askForWarrant,
      self.enterThePlagueHouse,
      self.searchTheBarrel,
      self.goDownstairs,
      self.backUpForTheKey,
      self.freeElena,
    }),
    Section:new("Finishing up", {
      self.leaveTheBasement,
      self.downTheManhole,
      self.finishWithEdmond,
    }),
  }
end

return PlagueCity
