local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local ShopStep = require("src/steps/shop")
local SkillRequirement = require("src/requirements/skill")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  chadwell = { id = id.NPC.CHADWELL, loc = wp(2464, 3285, 0) },
  koftik = {
    id = {
      id.NPC.CAVEGUIDE1,
      id.NPC.CAVEGUIDE1_VIS,
      id.NPC.CAVEGUIDE2,
      id.NPC.CAVEGUIDE3,
      id.NPC.CAVEGUIDE5,
      id.NPC.CAVEGUIDE6,
      id.NPC.CAVEGUIDE7,
    },
    loc = wp(2452, 9715, 0),
  },
}

local loc = {
  castleStairsMiddle = { id = id.Loc.AREA_ARDOUGNE_CASTLE_SPIRAL_STAIRS_MIDDLE, loc = wp(2571, 3285, 1) },
  westArdougneDoor = { id = { id.Loc.ARDOUGNEDOOR_L, id.Loc.ARDOUGNEDOOR_R }, loc = wp(2558, 3300, 0) },
  fallAreaObstacles = {
    id = { id.Loc.CAVEROCKPILE, id.Loc.ROCKSLIDE2_OBSTACLE_UPASS },
    locs = {
      wp(2479, 9629, 0),
      wp(2467, 9646, 0),
      wp(2456, 9633, 0),
      wp(2455, 9647, 0),
      wp(2448, 9650, 0),
      wp(2442, 9651, 0),
    },
  },
  northernRockslide1 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2478, 9721, 0) },
  northernRockslide2 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2478, 9724, 0) },
  northernRockslide3 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2467, 9723, 0) },
  northernRockslide4 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2460, 9720, 0) },
  southernRockslide2 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2471, 9706, 0) },
  southernRockslide3 = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2458, 9712, 0) },
  guideRope = { id = id.Loc.OLDBRIDGE_GUIDEROPE, loc = wp(2443, 9718, 0) },
  bridgeShootingSpot = { loc = wp(2451, 9723, 0) },
  caveEntrance = { id = id.Loc.UPASS_CAVEENTRANCE2, loc = wp(2433, 3313, 0) },
  plankSpawn = { loc = wp(2435, 9726, 0) },
  oldSpike = { id = id.Loc.DI2_TIGHTROPE_ANCHOR1, loc = wp(2462, 9699, 0) },
  rockslideAfterPit = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2491, 9691, 0) },
  rockslideToGrid = { id = id.Loc.ROCKSLIDE2_OBSTACLE_UPASS, loc = wp(2482, 9679, 0) },
  gridLever = { id = id.Loc.PORTCULLIS_LEVER_UP },
  gridPitRocks = { id = id.Loc.UPASS_GRILLTRAP_HAND_HOLDS, loc = wp(2395, 9560, 0) },
  well = { id = id.Loc.DI2_CAVE_WELL, loc = wp(2416, 9674, 0) },
  flatRock4 = { id = id.Loc.UPASS_DOUBLE_SPRINGTRAP_TRIGGER, loc = wp(2406, 9719, 0) },
  spearTrap1 = { id = id.Loc.UPASS_SPEARTRAP, loc = wp(2443, 9677, 0) },
  spearTrap2 = { loc = wp(2440, 9677, 0) },
  spearTrap3 = { loc = wp(2435, 9675, 0) },
  spearTrap4 = { loc = wp(2432, 9675, 0) },
  spearTrap5 = { loc = wp(2430, 9675, 0) },
  pipe = { id = id.Loc.UPASS_PIPE6, loc = wp(2418, 9605, 0) },
  ledge = { id = id.Loc.UPASS_LEDGE, loc = wp(2374, 9644, 0) },
  swampCage1 = { id = id.Loc.CAVE_RAILINGS5, loc = wp(2380, 9619, 0) },
  swampCage2 = { id = id.Loc.CAVE_RAILINGS5, loc = wp(2404, 9620, 0) },
  mazeBridge1 = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2380, 9634, 0) },
  mazeBridge2 = { loc = wp(2387, 9631, 0) },
  mazeBridge3 = { loc = wp(2392, 9627, 0) },
  mazeBridge4 = { loc = wp(2399, 9632, 0) },
  mazeBridge5 = { loc = wp(2406, 9637, 0) },
  mazeBridgeBack = { id = id.Loc.WALKWAY_UPASS_NARROW_MID_TOP, loc = wp(2406, 9632, 0) },
  mud = { id = id.Loc.UPASS_MUD, loc = wp(2393, 9650, 0) },
  cellLock = { id = id.Loc.CAVE_RAILINGS2, loc = wp(2393, 9655, 0) },
  ibansDoor = { id = { id.Loc.CAVETEMPLEDOOR2L, id.Loc.CAVETEMPLEDOOR2R }, loc = wp(2368, 9718, 0) },
  unicornTunnel = { id = id.Loc.UPASS_UNICORN_DOORR, loc = wp(2375, 9611, 0) },
  templeDoor = {
    id = { id.Loc.UPASS_TEMPLEDOOR_CLOSED_RIGHT, id.Loc.UPASS_TEMPLEDOOR_CLOSED_LEFT },
    loc = wp(2143, 4648, 1),
  },
  cavernStairsUpNorthWest = { id = id.Loc.CAVEWALLTUNNEL_UPASS_UP, loc = wp(2304, 9915, 0) },
  spadeSpawn = { loc = wp(2566, 3330, 0) },
  cavernBridge5 = { id = id.Loc.BRIDGECOLLAPSED2, loc = wp(2121, 4686, 1) },
  cavernBridge6 = { id = id.Loc.BRIDGECOLLAPSED1, loc = wp(2162, 4663, 1) },
  cavernBridge7 = { id = id.Loc.BRIDGECOLLAPSED2, loc = wp(2161, 4654, 1) },
}

local metalArrows = {
  id.Obj.BRONZE_ARROW,
  id.Obj.IRON_ARROW,
  id.Obj.STEEL_ARROW,
  id.Obj.MITHRIL_ARROW,
  id.Obj.ADAMANT_ARROW,
  id.Obj.RUNE_ARROW,
  id.Obj.DRAGON_ARROW,
}

---@class PassGridStep: DetailedStep
local PassGridStep = setmetatable({}, DetailedStep)
PassGridStep.__index = PassGridStep

function PassGridStep:startUp()
  DetailedStep.startUp(self)
  self._highlightZones = {}
  for i = 0, 24 do
    if var.VarPlayer["UPASS_GRILL_" .. i + 1].value == 1 then
      local x, z = 2475 - i // 5 * 2, 9681 - i % 5 * 2
      self:addHighlightZones(Zone:new(wp(x, z, 0), wp(x + 1, z + 1, 0)))
    end
  end
end

local Pass = {}

function Pass.addRequirements(self)
  self.inWestArdougne = ZoneRequirement:new({
    Zone:new(wp(2433, 3264, 0), wp(2557, 3337, 0)),
    Zone:new(wp(2433, 3264, 1), wp(2557, 3337, 1)),
    Zone:new(wp(2433, 3264, 2), wp(2557, 3337, 2)),
  })
  self.inFallArea = ZoneRequirement:new(Zone:new(wp(2440, 9628, 0), wp(2486, 9657, 0)))
  self.inGridPit = ZoneRequirement:new(Zone:new(wp(2394, 9558, 0), wp(2397, 9561, 0)))
  self.eastOfBridge = ZoneRequirement:new(Zone:new(wp(2445, 9704, 0), wp(2500, 9728, 0)))
  self.inFirstRoom = ZoneRequirement:new({
    Zone:new(wp(2473, 9713, 0), wp(2500, 9718, 0)),
    Zone:new(wp(2478, 9719, 0), wp(2500, 9721, 0)),
  })
  self.inNorthernEastPassage = ZoneRequirement:new(Zone:new(wp(2479, 9722, 0), wp(2490, 9728, 0)))
  self.inNorthernMiddlePassage = ZoneRequirement:new(Zone:new(wp(2468, 9719, 0), wp(2478, 9728, 0)))
  self.inNorthernWestPassage = ZoneRequirement:new(Zone:new(wp(2457, 9720, 0), wp(2467, 9728, 0)))
  self.beforeRockslide2 = ZoneRequirement:new(Zone:new(wp(2471, 9705, 0), wp(2481, 9712, 0)))
  self.beforeRockslide3 = ZoneRequirement:new(Zone:new(wp(2457, 9704, 0), wp(2470, 9712, 0)))
  self.bridgeLedge = Zone:new(wp(2447, 9722, 0), wp(2454, 9724, 0))
  self.onBridgeLedge = ZoneRequirement:new(self.bridgeLedge)
  self.beforeThePit = ZoneRequirement:new({
    Zone:new(wp(2431, 9719, 0), wp(2443, 9728, 0)),
    Zone:new(wp(2431, 9691, 0), wp(2443, 9718, 0)),
    Zone:new(wp(2431, 9684, 0), wp(2442, 9690, 0)),
    Zone:new(wp(2444, 9691, 0), wp(2462, 9703, 0)),
  })
  self.afterThePit = ZoneRequirement:new({
    Zone:new(wp(2463, 9691, 0), wp(2484, 9703, 0)),
    Zone:new(wp(2463, 9690, 0), wp(2481, 9690, 0)),
    Zone:new(wp(2485, 9691, 0), wp(2494, 9709, 0)),
  })
  self.beforeTheGrid = ZoneRequirement:new(Zone:new(wp(2482, 9668, 0), wp(2494, 9690, 0)))
  self.atTheGrid = ZoneRequirement:new(Zone:new(wp(2467, 9668, 0), wp(2481, 9689, 0)))
  self.afterTheGrid = ZoneRequirement:new(Zone:new(wp(2466, 9668, 0), wp(2466, 9689, 0)))
  self.beforeTheTraps = ZoneRequirement:new({
    Zone:new(wp(2443, 9668, 0), wp(2465, 9689, 0)),
    Zone:new(wp(2440, 9676, 0), wp(2442, 9678, 0)),
    Zone:new(wp(2435, 9675, 0), wp(2439, 9683, 0)),
    Zone:new(wp(2430, 9675, 0), wp(2434, 9677, 0)),
  })
  self.nearFirstWell = ZoneRequirement:new({
    Zone:new(wp(2409, 9663, 0), wp(2429, 9681, 0)),
    Zone:new(wp(2414, 9682, 0), wp(2422, 9698, 0)),
    Zone:new(wp(2380, 9663, 0), wp(2408, 9692, 0)),
  })
  self.inLowerPass = ZoneRequirement:new(Zone:new(wp(2365, 9590, 0), wp(2430, 9661, 0)))
  self.insideCell = ZoneRequirement:new(Zone:new(wp(2392, 9650, 0), wp(2394, 9654, 0)))
  self.beforeLedge = ZoneRequirement:new(Zone:new(wp(2374, 9639, 0), wp(2395, 9647, 0)))
  self.fellOffLedge = ZoneRequirement:new({
    Zone:new(wp(2369, 9640, 0), wp(2373, 9648, 0)),
    Zone:new(wp(2369, 9649, 0), wp(2391, 9661, 0)),
  })
  self.thieving50 = SkillRequirement:new(SkillType.THIEVING, 50, true, "50 Thieving")
  self.canTakeShortcut = Logic.AND(ZoneRequirement:new(Zone:new(wp(2369, 9616, 0), wp(2380, 9638, 0))), self.thieving50)
  self.inShortcut = ZoneRequirement:new(Zone:new(wp(2381, 9617, 0), wp(2403, 9621, 0)))
  self.afterShortcut = ZoneRequirement:new(Zone:new(wp(2404, 9615, 0), wp(2420, 9624, 0)))
  self.inMaze = ZoneRequirement:new({
    Zone:new(wp(2369, 9616, 0), wp(2415, 9638, 0)),
    Zone:new(wp(2398, 9639, 0), wp(2404, 9646, 0)),
  })
  self.inMazeDeadEnd = ZoneRequirement:new(Zone:new(wp(2406, 9632, 0), wp(2410, 9635, 0)))
  self.afterMaze = ZoneRequirement:new(Zone:new(wp(2416, 9597, 0), wp(2432, 9645, 0)))
  self.inUnicornArea = ZoneRequirement:new(Zone:new(wp(2366, 9586, 0), wp(2390, 9612, 0)))
  self.beforeFlatRock = ZoneRequirement:new(Zone:new(wp(2407, 9716, 0), wp(2429, 9727, 0)))
  self.beforeIbansDoor = ZoneRequirement:new({
    Zone:new(wp(2367, 9709, 0), wp(2386, 9727, 0)),
    Zone:new(wp(2387, 9716, 0), wp(2406, 9727, 0)),
  })
  self.beforeKnightsTunnel = ZoneRequirement:new({
    Zone:new(wp(2369, 9666, 0), wp(2379, 9708, 0)),
    Zone:new(wp(2380, 9693, 0), wp(2429, 9715, 0)),
  })
  self.inDwarfCavern = ZoneRequirement:new(Zone:new(wp(2304, 9789, 0), wp(2365, 9921, 0)))
  self.inIbansCavern = ZoneRequirement:new(Zone:new(wp(2110, 4544, 1), wp(2177, 4739, 1)))
  self.nearIbansTemple = ZoneRequirement:new(Zone:new(wp(2124, 4640, 1), wp(2165, 4690, 1)))
  self.pastTempleBridges = ZoneRequirement:new(Zone:new(wp(2143, 4640, 1), wp(2165, 4653, 1)))

  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):costs(18)
  self.ropeToUse = ItemRequirement:new("Rope", id.Obj.ROPE):setHighlightInInventory()
  self.spareRopes = ItemRequirement:new("Rope", id.Obj.ROPE, 3):costs(18):setNote("Spares in case you fall at the spike")
  self.bow = ItemRequirement:category("Shortbow or longbow", id.Category.WEAPON_BOW):costs(80):includeWorn()
  self.bowEquipped = ItemRequirement:category("Shortbow or longbow", id.Category.WEAPON_BOW):equipped()
  self.oneArrow = ItemRequirement:new("Arrows (metal)", metalArrows):costs(7):includeWorn()
  self.arrows = ItemRequirement:new("Arrows (metal)", metalArrows, 10):costs(7):includeWorn():setNote("Spares in case you miss")
  self.arrowToUse = ItemRequirement:new("Arrows (metal)", metalArrows):setHighlightInInventory():setRightClick()
  self.dampCloth = ItemRequirement:new("Damp cloth", id.Obj.DAMP_CLOTH):setHighlightInInventory()
  self.fireArrow = ItemRequirement:new("Fire arrow", {
    id.Obj.UNLITARROW,
    id.Obj.IRON_UNLITARROW,
    id.Obj.STEEL_UNLITARROW,
    id.Obj.MITHRIL_UNLITARROW,
    id.Obj.ADAMANT_UNLITARROW,
    id.Obj.RUNE_UNLITARROW,
    id.Obj.DRAGON_UNLITARROW,
  })
    :setHighlightInInventory()
    :setRightClick()
  local litArrows = {
    id.Obj.LITARROW,
    id.Obj.IRON_LITARROW,
    id.Obj.STEEL_LITARROW,
    id.Obj.MITHRIL_LITARROW,
    id.Obj.ADAMANT_LITARROW,
    id.Obj.RUNE_LITARROW,
    id.Obj.DRAGON_LITARROW,
  }
  self.litArrow = ItemRequirement:new("Lit arrow", litArrows):includeWorn()
  self.litArrowEquipped = ItemRequirement:new("Lit arrow", litArrows):equipped()
  self.tinderbox = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX):includeToolBelt("TOOLBELT_TINDERBOX"):costs(1)
  self.tinderboxToUse = ItemRequirement:new("Tinderbox", id.Obj.TINDERBOX):setHighlightInInventory():includeToolBelt("TOOLBELT_TINDERBOX")
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE):includeToolBelt("TOOLBELT_SPADE")
  self.plank = ItemRequirement:new("Plank", id.Obj.WOODPLANK)
  self.plankToBring = self.plank:copy():setObtainableDuringQuest()
  self.plankToUse = ItemRequirement:new("Plank", id.Obj.WOODPLANK):setHighlightInInventory()
  self.agilityPotions = ItemRequirement:new("Agility potions", {
    id.Obj._4DOSE1AGILITY,
    id.Obj._3DOSE1AGILITY,
    id.Obj._2DOSE1AGILITY,
    id.Obj._1DOSE1AGILITY,
  })
  self.needsRope = Logic.NOT(self.rope)
  self.needsSpade = Logic.NOT(self.spade)
  self.needsSupplies = Logic.NAND(self.rope, self.bow, self.tinderbox, self.oneArrow)
  self.missingBridgeSupplies =
    Logic.NAND(self.rope, self.bow, Logic.OR(self.litArrow, Logic.AND(self.tinderbox, Logic.OR(self.oneArrow, self.fireArrow))))
  self.suppliesCost = CostRequirement:new({ self.rope, self.bow, self.tinderbox, self.arrows })
  self.oneFreeSlot = FreeInventorySlotRequirement:new(1)
  self.passSlots = FreeSlotsRequirement:new({ self.plank, self.dampCloth })
  self.shopOpen = WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false)

  return {
    required = {
      self.rope:copy():setObtainableDuringQuest(),
      self.bow:copy():setObtainableDuringQuest(),
      self.oneArrow:copy():setObtainableDuringQuest(),
      self.tinderbox:copy():setObtainableDuringQuest(),
      self.spade:copy():setObtainableDuringQuest(),
      self.plankToBring,
    },
    toBring = { self.rope, self.bow, self.oneArrow, self.tinderbox, self.spade, self.plankToBring },
    extras = { self.spareRopes, self.arrows },
    agilityPotions = self.agilityPotions,
    tinderbox = self.tinderbox,
    oneFreeSlot = self.oneFreeSlot,
    shopOpen = self.shopOpen,
  }
end

function Pass.addSteps(self, inCastleUpstairs)
  self.goDownCastleStairs = LocStep:new(self, "Climb down the castle stairs.", loc.castleStairsMiddle.id, loc.castleStairsMiddle.loc)
    :setRightClick()
    :addCoords({ loc.castleStairsMiddle.loc })
    :addDialogStep("Climb down the stairs.")
  self.enterWestArdougne = LocStep
    :new(self, "Open the wall door to enter West Ardougne.", loc.westArdougneDoor.id, loc.westArdougneDoor.loc)
    :allowMultipleHighlights()
    :addTele()
  self.tradeChadwell = NpcStep:new(
    self,
    "Trade Chadwell at the general store in the south-west of West Ardougne.",
    npc.chadwell.id,
    npc.chadwell.loc,
    self.suppliesCost,
    self.oneFreeSlot
  )
    :setRightClick()
    :addTele()
  self.buyRope = ShopStep:new(self, "Buy a rope.", id.Obj.ROPE, npc.chadwell.loc, self.suppliesCost, self.oneFreeSlot)
  self.buyLongbow = ShopStep:new(self, "Buy a longbow.", id.Obj.LONGBOW, npc.chadwell.loc, self.suppliesCost, self.oneFreeSlot)
  self.buyTinderbox = ShopStep:new(self, "Buy a tinderbox.", id.Obj.TINDERBOX, npc.chadwell.loc, self.suppliesCost, self.oneFreeSlot)
  self.buyArrows = ShopStep:new(
    self,
    "Buy bronze arrows until you have 10 arrows.",
    id.Obj.BRONZE_ARROW,
    npc.chadwell.loc,
    self.suppliesCost,
    self.oneFreeSlot
  )
  self.takeSpade = ObjStep:new(
    self,
    "Take the spade in Edmond's garden in East Ardougne.<br><br>You can add it to your tool belt.",
    id.Obj.SPADE,
    loc.spadeSpawn.loc,
    self.oneFreeSlot
  ):addTele()
  self.getSupplies = ConditionalStep:new(self, self.tradeChadwell, "Buy the missing supplies from Chadwell in West Ardougne.")
    :addRecommended(self.spareRopes)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.rope)), self.buyRope)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.bow)), self.buyLongbow)
    :addStep(Logic.AND(self.shopOpen, Logic.NOT(self.tinderbox)), self.buyTinderbox)
    :addStep(self.shopOpen, self.buyArrows)
  self.leaveFallArea = LocStep:new(self, "Climb west over the rockslides, then climb the pile of rocks to leave.", loc.fallAreaObstacles.id)
    :addCoords(loc.fallAreaObstacles.locs)
    :hideArrow()
    :addRoute({
      wp(2485, 9649, 0),
      wp(2485, 9646, 0),
      wp(2483, 9643, 0),
      wp(2483, 9637, 0),
      wp(2481, 9629, 0),
      wp(2477, 9629, 0),
      wp(2476, 9635, 0),
      wp(2474, 9637, 0),
      wp(2471, 9635, 0),
      wp(2467, 9636, 0),
      wp(2467, 9639, 0),
      wp(2471, 9642, 0),
      wp(2471, 9645, 0),
      wp(2468, 9646, 0),
      wp(2465, 9646, 0),
      wp(2460, 9640, 0),
      wp(2460, 9634, 0),
      wp(2457, 9633, 0),
      wp(2455, 9633, 0),
      wp(2452, 9636, 0),
      wp(2452, 9640, 0),
      wp(2454, 9641, 0),
      wp(2459, 9645, 0),
      wp(2459, 9647, 0),
      wp(2454, 9647, 0),
      wp(2449, 9650, 0),
      wp(2446, 9650, 0),
      wp(2443, 9651, 0),
    }, true)
  self.climbNorthernRockslide1 =
    LocStep
      :new(self, "Climb over the rockslide in the north-west corner of the room.", loc.northernRockslide1.id, loc.northernRockslide1.loc)
      :addCoords({ loc.northernRockslide1.loc })
  self.climbNorthernRockslide2 =
    LocStep:new(self, "Climb west over the rockslide along the northern passage.", loc.northernRockslide2.id, loc.northernRockslide2.loc)
      :addCoords({ loc.northernRockslide2.loc })
  self.climbNorthernRockslide3 = LocStep
    :new(self, "Continue west over the next rockslide.", loc.northernRockslide3.id, loc.northernRockslide3.loc)
    :addCoords({ loc.northernRockslide3.loc })
  self.climbNorthernRockslide4 = LocStep:new(
    self,
    "Climb south over the rockslide to reach Koftik's camp by the bridge.",
    loc.northernRockslide4.id,
    loc.northernRockslide4.loc
  ):addCoords({ loc.northernRockslide4.loc })
  self.climbOverRockslide2 = LocStep:new(
    self,
    "Follow the path south, then climb over the next rockslide to the west.",
    loc.southernRockslide2.id,
    loc.southernRockslide2.loc
  ):addCoords({ loc.southernRockslide2.loc })
  self.climbOverRockslide3 = LocStep:new(
    self,
    "Follow the path west, then climb over the rockslide to the north to reach Koftik's camp.",
    loc.southernRockslide3.id,
    loc.southernRockslide3.loc
  ):addCoords({ loc.southernRockslide3.loc })
  self.shootBridgeRope =
    LocStep:new(self, "Shoot the guide-rope.", loc.guideRope.id, loc.guideRope.loc, self.bowEquipped, self.litArrowEquipped)
  self.walkNorthEastOfBridge = DetailedStep:new(self, "Walk to the ledge north of Koftik.", loc.bridgeShootingSpot.loc, self.litArrow)
    :addHighlightZones(self.bridgeLedge)
  self.lightArrow = DetailedStep:new(self, "Right-click light the fire arrow.", nil, self.fireArrow, self.tinderboxToUse)
  self.useClothOnArrow = DetailedStep:new(self, "Use the damp cloth on an arrow.", nil, self.dampCloth, self.arrowToUse)
    :addDialogStep("Not to worry, probably just litter.")
  self.talkToKoftikAtBridge =
    NpcStep:new(self, "Talk to Koftik at the bridge for a damp cloth.", npc.koftik.id, npc.koftik.loc, self.oneFreeSlot)
  self.climbOutOfGridPit = LocStep:new(self, "Climb the protruding rocks to get out of the pit.", loc.gridPitRocks.id, loc.gridPitRocks.loc)
  self.enterTheDungeon = LocStep:new(
    self,
    "Enter the dungeon.",
    loc.caveEntrance.id,
    loc.caveEntrance.loc,
    self.rope,
    self.bow,
    self.oneArrow,
    self.tinderbox,
    self.spade,
    self.passSlots
  )
    :addCoords({ loc.caveEntrance.loc })
    :addDialogStep("I'll take my chances.")
    :addRecommended(self.spareRopes, self.arrows)
  self.lowerTheBridge = ConditionalStep:new(self, self.talkToKoftikAtBridge, "Lower the bridge.")
    :addStep(Logic.AND(self.onBridgeLedge, self.litArrow), self.shootBridgeRope)
    :addStep(self.litArrow, self.walkNorthEastOfBridge)
    :addStep(self.fireArrow, self.lightArrow)
    :addStep(self.dampCloth, self.useClothOnArrow)
  self.bridgePuzzle = PuzzleWrapperStep:new(self, self.lowerTheBridge, "Figure out how to lower the bridge.")
  self.collectPlank = DetailedStep:new(self, "Pick up the plank in the north room.", loc.plankSpawn.loc, self.oneFreeSlot)
    :addGroundItems(id.Obj.WOODPLANK)
  self.crossThePit = LocStep:new(self, "Use the rope on the old spike to cross the pit.", loc.oldSpike.id, loc.oldSpike.loc, self.ropeToUse)
    :addCoords({ loc.oldSpike.loc })
    :addIcon(id.Obj.ROPE)
  self.climbOverRockslide4 = LocStep:new(
    self,
    "Follow the path east and climb over the rockslide at the end of the path.",
    loc.rockslideAfterPit.id,
    loc.rockslideAfterPit.loc
  ):addCoords({ loc.rockslideAfterPit.loc })
  self.climbOverRockslide5 = LocStep:new(
    self,
    "Follow the passage south, then climb over the rockslide to the west to reach the grid.",
    loc.rockslideToGrid.id,
    loc.rockslideToGrid.loc
  ):addCoords({ loc.rockslideToGrid.loc })
  self.crossTheGrid = PassGridStep:new(self, "Cross the grid over the safe squares.")
  self.pullLeverAfterGrid = LocStep:new(self, "Pull the lever to raise the gate.", loc.gridLever.id, nil)
  self.climbDownWell = LocStep:new(self, "Climb down the well.", loc.well.id, loc.well.loc):addCoords({ loc.well.loc })
  self.disarmTraps = LocStep:new(self, "Search the odd markings on the wall to disarm the traps, then continue west.", loc.spearTrap1.id)
    :addCoords({ loc.spearTrap1.loc, loc.spearTrap2.loc, loc.spearTrap3.loc, loc.spearTrap4.loc, loc.spearTrap5.loc })
    :hideArrow()
    :addDialogStep("Try to disarm it.")
  self.gridPuzzle = PuzzleWrapperStep:new(
    self,
    self.crossTheGrid,
    LocStep:new(self, "Find a way across the grid.<br><br>The pattern should be the same as Underground Pass.", loc.gridLever.id, nil)
  )
  self.goThroughPipe = LocStep:new(self, "Head south and enter the pipe to the next section.", loc.pipe.id, loc.pipe.loc)
    :addCoords({ loc.pipe.loc })
  self.goThroughPipeAfterShortcut = LocStep
    :new(self, "Head east, then south and enter the pipe to the next section.", loc.pipe.id, loc.pipe.loc)
    :addCoords({ loc.pipe.loc })
  self.navigateMaze = LocStep
    :new(self, "Cross the bridges east. Go south at the first junction, then north at the next two.", loc.mazeBridge1.id)
    :addCoords({ loc.mazeBridge1.loc, loc.mazeBridge2.loc, loc.mazeBridge3.loc, loc.mazeBridge4.loc, loc.mazeBridge5.loc })
    :hideArrow()
  self.crossBackToMaze = LocStep:new(self, "Cross the wooden bridge back to the maze.", loc.mazeBridgeBack.id, loc.mazeBridgeBack.loc)
    :addCoords({ loc.mazeBridgeBack.loc })
  self.pickShortcutLock = LocStep
    :new(self, "Pick the lock on the cage to the south.", loc.swampCage1.id, loc.swampCage1.loc, self.thieving50)
    :addCoords({ loc.swampCage1.loc })
  self.crossShortcutSwamp = LocStep:new(
    self,
    "Pick the lock on the cage across the swamp.<br><br>Avoid clicking on the bubbles, they send you back to the start of the dungeon.",
    loc.swampCage2.id,
    loc.swampCage2.loc,
    self.thieving50
  ):addCoords({ loc.swampCage2.loc })
  self.crossLedge = LocStep:new(self, "Head west and cross the ledge.", loc.ledge.id, loc.ledge.loc):addCoords({ loc.ledge.loc })
  self.digMud = LocStep:new(self, "Dig the loose mud.", loc.mud.id, loc.mud.loc, self.spade):addCoords({ loc.mud.loc })
  self.pickCellLock = LocStep:new(self, "Head west and pick the lock to enter the cell.", loc.cellLock.id, loc.cellLock.loc)
    :addCoords({ loc.cellLock.loc })
  self.pickCellLockAgain = LocStep:new(self, "Head back to the cell and pick the lock.", loc.cellLock.id, loc.cellLock.loc)
    :addCoords({ loc.cellLock.loc })
  self.openIbansDoor = LocStep:new(self, "Open the door at the end of the path.", loc.ibansDoor.id, loc.ibansDoor.loc)
    :allowMultipleHighlights()
  self.plankRock4 =
    LocStep:new(self, "Follow the path and use a plank on the flat rock to cross it.", loc.flatRock4.id, loc.flatRock4.loc, self.plankToUse)
      :addCoords({ loc.flatRock4.loc })
      :addIcon(id.Obj.WOODPLANK)
  self.enterUnicornTunnel =
    LocStep:new(self, "Go past the smashed cage and enter the tunnel in the north.", loc.unicornTunnel.id, loc.unicornTunnel.loc)
      :addCoords({ loc.unicornTunnel.loc })
  self.climbNorthWestStairsAfterFall = LocStep:new(
    self,
    "Head back up the stairs in the north-west corner of the cavern.",
    loc.cavernStairsUpNorthWest.id,
    loc.cavernStairsUpNorthWest.loc
  ):addCoords({ loc.cavernStairsUpNorthWest.loc })
  self.crossNorthWestBridge = LocStep:new(self, "Follow the edge west, then south, and cross the bridge east.", loc.cavernBridge5.id)
    :addCoords({ loc.cavernBridge5.loc })
    :hideArrow()
  self.getThroughMaze = ConditionalStep:new(self, self.navigateMaze):addStep(self.inMazeDeadEnd, self.crossBackToMaze)
  self.mazePuzzle = PuzzleWrapperStep:new(self, self.getThroughMaze, "Find a way through the maze.")
  self.crossTempleBridges = LocStep:new(
    self,
    "Follow the walkways south-east and cross the two bridges to Iban's temple.",
    { loc.cavernBridge6.id, loc.cavernBridge7.id }
  )
    :addCoords({ loc.cavernBridge6.loc, loc.cavernBridge7.loc })
    :hideArrow()
  self.enterTemple = LocStep:new(self, "Enter Iban's temple.", loc.templeDoor.id, loc.templeDoor.loc):allowMultipleHighlights()

  self.climbNorthernRockslide1:addRoute({ wp(2496, 9715, 0), wp(2486, 9719, 0), wp(2480, 9719, 0), wp(2479, 9721, 0) }, true)
  self.climbNorthernRockslide2:addRoute({ wp(2485, 9722, 0), wp(2484, 9724, 0), wp(2479, 9724, 0) }, true)
  self.climbNorthernRockslide3:addRoute({ wp(2477, 9721, 0), wp(2475, 9723, 0), wp(2468, 9723, 0) }, true)
  self.climbNorthernRockslide4:addRoute({ wp(2466, 9723, 0), wp(2464, 9722, 0), wp(2460, 9721, 0) }, true)
  self.climbOverRockslide2:addRoute({ wp(2480, 9712, 0), wp(2480, 9710, 0), wp(2472, 9706, 0) }, true)
  self.climbOverRockslide3:addRoute({ wp(2470, 9706, 0), wp(2466, 9706, 0), wp(2458, 9709, 0), wp(2458, 9711, 0) }, true)
  self.collectPlank:addRoute({ wp(2442, 9716, 0), wp(2438, 9715, 0), wp(2435, 9715, 0), wp(2434, 9717, 0), wp(2435, 9725, 0) }, true)
  self.crossThePit:addRoute({ wp(2441, 9716, 0), wp(2435, 9713, 0), wp(2435, 9703, 0), wp(2440, 9699, 0), wp(2462, 9699, 0) }, true)
  self.climbOverRockslide4:addRoute({
    wp(2466, 9699, 0),
    wp(2471, 9696, 0),
    wp(2478, 9700, 0),
    wp(2485, 9702, 0),
    wp(2488, 9701, 0),
    wp(2491, 9692, 0),
  }, true)
  self.climbOverRockslide5:addRoute({ wp(2491, 9690, 0), wp(2491, 9689, 0), wp(2487, 9679, 0), wp(2483, 9679, 0) }, true)
  self.climbDownWell:addRoute({ wp(2429, 9676, 0), wp(2421, 9674, 0), wp(2419, 9675, 0) }, true)
  self.disarmTraps:addRoute({
    wp(2464, 9675, 0),
    wp(2457, 9674, 0),
    wp(2453, 9677, 0),
    wp(2449, 9678, 0),
    wp(2434, 9676, 0),
    wp(2429, 9676, 0),
  }, true)
  self.goThroughPipe:addRoute({ wp(2418, 9637, 0), wp(2422, 9630, 0), wp(2422, 9607, 0), wp(2419, 9605, 0) }, true)
  self.goThroughPipeAfterShortcut:addRoute(
    { wp(2405, 9620, 0), wp(2419, 9620, 0), wp(2422, 9617, 0), wp(2422, 9607, 0), wp(2419, 9605, 0) },
    true
  )
  self.navigateMaze:addRoute({
    wp(2374, 9638, 0),
    wp(2374, 9634, 0),
    wp(2384, 9634, 0),
    wp(2384, 9631, 0),
    wp(2389, 9631, 0),
    wp(2389, 9627, 0),
    wp(2395, 9627, 0),
    wp(2395, 9632, 0),
    wp(2403, 9632, 0),
    wp(2403, 9637, 0),
    wp(2418, 9637, 0),
  }, true)
  self.crossBackToMaze:addRoute({ wp(2406, 9635, 0), wp(2406, 9634, 0), wp(2410, 9634, 0), wp(2410, 9632, 0), wp(2407, 9632, 0) }, true)
  self.pickShortcutLock:addRoute({ wp(2374, 9638, 0), wp(2372, 9626, 0), wp(2375, 9624, 0), wp(2376, 9620, 0), wp(2379, 9619, 0) }, true)
  self.crossShortcutSwamp:addRoute({
    wp(2381, 9619, 0),
    wp(2393, 9619, 0),
    wp(2393, 9618, 0),
    wp(2395, 9618, 0),
    wp(2396, 9619, 0),
    wp(2400, 9619, 0),
    wp(2400, 9620, 0),
    wp(2403, 9620, 0),
  }, true)
  self.crossLedge:addRoute({
    wp(2392, 9646, 0),
    wp(2392, 9645, 0),
    wp(2387, 9645, 0),
    wp(2381, 9646, 0),
    wp(2377, 9644, 0),
    wp(2375, 9644, 0),
  }, true)
  self.pickCellLock:addRoute(
    { wp(2423, 9660, 0), wp(2423, 9657, 0), wp(2420, 9653, 0), wp(2403, 9652, 0), wp(2397, 9655, 0), wp(2393, 9655, 0) },
    true
  )
  self.pickCellLockAgain:addRoute({ wp(2373, 9642, 0), wp(2372, 9647, 0), wp(2373, 9653, 0), wp(2379, 9655, 0), wp(2393, 9655, 0) }, true)
  self.plankRock4:addRoute({
    wp(2371, 9666, 0),
    wp(2371, 9667, 0),
    wp(2375, 9689, 0),
    wp(2387, 9703, 0),
    wp(2387, 9704, 0),
    wp(2392, 9706, 0),
    wp(2401, 9703, 0),
    wp(2414, 9707, 0),
    wp(2420, 9706, 0),
    wp(2423, 9710, 0),
    wp(2425, 9719, 0),
    wp(2425, 9721, 0),
    wp(2421, 9722, 0),
    wp(2409, 9721, 0),
    wp(2407, 9719, 0),
  }, true)
  self.enterUnicornTunnel:addRoute({ wp(2387, 9605, 0), wp(2381, 9605, 0), wp(2378, 9607, 0), wp(2376, 9610, 0) }, true)
  self.climbNorthWestStairsAfterFall:addRoute(
    { wp(2333, 9866, 0), wp(2312, 9907, 0), wp(2309, 9908, 0), wp(2309, 9915, 0), wp(2305, 9915, 0) },
    true
  )
  self.crossNorthWestBridge:addRoute({
    wp(2174, 4725, 1),
    wp(2160, 4730, 1),
    wp(2144, 4732, 1),
    wp(2121, 4731, 1),
    wp(2117, 4727, 1),
    wp(2116, 4705, 1),
    wp(2116, 4687, 1),
    wp(2118, 4686, 1),
    wp(2124, 4686, 1),
  }, true)
  self.crossTempleBridges:addRoute({
    wp(2124, 4686, 1),
    wp(2128, 4686, 1),
    wp(2130, 4685, 1),
    wp(2132, 4686, 1),
    wp(2134, 4686, 1),
    wp(2134, 4689, 1),
    wp(2140, 4689, 1),
    wp(2140, 4685, 1),
    wp(2152, 4685, 1),
    wp(2153, 4681, 1),
    wp(2153, 4678, 1),
    wp(2155, 4676, 1),
    wp(2160, 4676, 1),
    wp(2160, 4670, 1),
    wp(2165, 4670, 1),
    wp(2165, 4667, 1),
    wp(2162, 4667, 1),
    wp(2162, 4662, 1),
    wp(2161, 4657, 1),
    wp(2161, 4653, 1),
  }, true)
  self.enterTemple:addRoute({ wp(2161, 4653, 1), wp(2159, 4653, 1), wp(2159, 4649, 1), wp(2145, 4648, 1) }, true)

  self.reachTheBridge = ConditionalStep:new(self, self.bridgePuzzle)
    :addStep(self.missingBridgeSupplies, self.getSupplies)
    :addStep(self.inFirstRoom, self.climbNorthernRockslide1)
    :addStep(self.inNorthernEastPassage, self.climbNorthernRockslide2)
    :addStep(self.inNorthernMiddlePassage, self.climbNorthernRockslide3)
    :addStep(self.inNorthernWestPassage, self.climbNorthernRockslide4)
    :addStep(self.beforeRockslide2, self.climbOverRockslide2)
    :addStep(self.beforeRockslide3, self.climbOverRockslide3)
  self.crossLowerPass = ConditionalStep:new(self, self.pickCellLock)
    :addStep(self.afterShortcut, self.goThroughPipeAfterShortcut)
    :addStep(self.afterMaze, self.goThroughPipe)
    :addStep(self.inShortcut, self.crossShortcutSwamp)
    :addStep(self.canTakeShortcut, self.pickShortcutLock)
    :addStep(self.inMaze, self.mazePuzzle)
    :addStep(self.beforeLedge, self.crossLedge)
    :addStep(Logic.AND(self.insideCell, self.needsSpade), self.takeSpade)
    :addStep(self.insideCell, self.digMud)
    :addStep(self.fellOffLedge, self.pickCellLockAgain)
  self.crossIbansCavern = ConditionalStep:new(self, self.crossNorthWestBridge)
    :addStep(self.pastTempleBridges, self.enterTemple)
    :addStep(self.nearIbansTemple, self.crossTempleBridges)
  self.travelThroughPass = ConditionalStep:new(self, self.enterWestArdougne)
    :addStep(self.inIbansCavern, self.crossIbansCavern)
    :addStep(self.inDwarfCavern, self.climbNorthWestStairsAfterFall)
    :addStep(self.beforeFlatRock, self.plankRock4)
    :addStep(self.beforeIbansDoor, self.openIbansDoor)
    :addStep(self.beforeKnightsTunnel, self.plankRock4)
    :addStep(self.inUnicornArea, self.enterUnicornTunnel)
    :addStep(self.inLowerPass, self.crossLowerPass)
    :addStep(Logic.AND(self.beforeThePit, self.needsRope), self.getSupplies)
    :addStep(Logic.AND(self.beforeThePit, Logic.NOT(self.plank)), self.collectPlank)
    :addStep(self.beforeThePit, self.crossThePit)
    :addStep(self.afterThePit, self.climbOverRockslide4)
    :addStep(self.beforeTheGrid, self.climbOverRockslide5)
    :addStep(self.atTheGrid, self.gridPuzzle)
    :addStep(self.afterTheGrid, self.pullLeverAfterGrid)
    :addStep(self.beforeTheTraps, self.disarmTraps)
    :addStep(self.nearFirstWell, self.climbDownWell)
    :addStep(self.inFallArea, self.leaveFallArea)
    :addStep(self.inGridPit, self.climbOutOfGridPit)
    :addStep(self.eastOfBridge, self.reachTheBridge)
    :addStep(inCastleUpstairs, self.goDownCastleStairs)
    :addStep(self.needsSpade, self.takeSpade)
    :addStep(Logic.AND(self.inWestArdougne, self.needsSupplies), self.getSupplies)
    :addStep(self.inWestArdougne, self.enterTheDungeon)

  self.suppliesRow = DetailedStep:new(self, "Head to West Ardougne and buy any missing supplies from Chadwell."):addSubSteps(
    self.goDownCastleStairs,
    self.takeSpade,
    self.enterWestArdougne,
    self.tradeChadwell,
    self.buyRope,
    self.buyLongbow,
    self.buyTinderbox,
    self.buyArrows
  )
  self.passRow = DetailedStep:new(self, "Travel through the Underground Pass to Iban's temple."):addSubSteps(self.travelThroughPass)

  return { step = self.travelThroughPass, suppliesRow = self.suppliesRow, passRow = self.passRow }
end

return Pass
