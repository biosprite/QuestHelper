local CombatRequirement = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local ZEALOT_AT = wp(3444, 3258, 0)
local PANEL_AT = wp(2769, 4522, 0)
local LADDER_RANGE = 5
local STAIR_RANGE = 8
local PUZZLE_HINT =
  "Pull levers until the tracks are lined up to take the cart to the north-west corner (the panel's map UI shows north as pointing to the right)"
local VALVE_WARNING = " Make sure you have some run energy as you'll need to race to the lift afterwards."

local MINE_CART_LEVERS = {
  { var = "HAUNTEDMINE_LEVER_B", wrong = 0, loc = id.Loc.HAUNTEDMINE_POINT_LEVER1, at = wp(2785, 4517, 0) },
  { var = "HAUNTEDMINE_LEVER_A", wrong = 0, loc = id.Loc.HAUNTEDMINE_POINT_LEVER2, at = wp(2784, 4517, 0) },
  { var = "HAUNTEDMINE_LEVER_C", wrong = 1, loc = id.Loc.HAUNTEDMINE_POINT_LEVER3, at = wp(2786, 4517, 0) },
  { var = "HAUNTEDMINE_LEVER_D", wrong = 1, loc = id.Loc.HAUNTEDMINE_POINT_LEVER4, at = wp(2786, 4515, 0) },
  { var = "HAUNTEDMINE_LEVER_E", wrong = 0, loc = id.Loc.HAUNTEDMINE_POINT_LEVER5, at = wp(2785, 4515, 0) },
  { var = "HAUNTEDMINE_LEVER_I", wrong = 0, loc = id.Loc.HAUNTEDMINE_POINT_LEVER6, at = wp(2768, 4533, 0) },
  { var = "HAUNTEDMINE_LEVER_J", wrong = 1, loc = id.Loc.HAUNTEDMINE_POINT_LEVER7, at = wp(2769, 4533, 0) },
  { var = "HAUNTEDMINE_LEVER_K", wrong = 1, loc = id.Loc.HAUNTEDMINE_POINT_LEVER8, at = wp(2770, 4533, 0) },
}

local function box(x1, z1, x2, z2) return Zone:new(wp(x1, z1, 0), wp(x2, z2, 0)) end

local function inArea(a, ...)
  if type(a) == "number" then return ZoneRequirement:new(box(a, ...)) end
  return ZoneRequirement:new({ a, ... })
end

---@class HauntedMine: QuestHelper
local HauntedMine = QuestHelper:new("Haunted Mine", "HAUNTED_MINE")

function HauntedMine:setupRequirements()
  self.zealotsKey = ItemRequirement:new("Zealot's key", id.Obj.HAUNTEDMINE_LIFT_KEY)
  self.chisel = ItemRequirement:new("Chisel", id.Obj.CHISEL):includeToolBelt("TOOLBELT_CHISEL")
  self.glowingFungus = ItemRequirement:new("Glowing fungus", id.Obj.GLOWING_FUNGUS)
  self.crystalMineKey = ItemRequirement:new("Crystal-mine key", id.Obj.HAUNTEDMINE_REWARD_KEY):includeKeyring("Crystal-mine key")
  self.emptyInvSpot = FreeInventorySlotRequirement:new(1)
  self.emptyInvSpots = FreeInventorySlotRequirement:new(3)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food"):setGearPreference("food")
end

function HauntedMine:setupConditions()
  self.inMainEntrance = inArea(box(3435, 3223, 3444, 3237), box(3435, 3238, 3441, 3239), box(3445, 3224, 3445, 3233))
  self.inBackEntrance = inArea(3425, 3218, 3433, 3248)
  self.inLevel1North = inArea(3404, 9628, 3439, 9662)
  self.inLevel1South = inArea(3408, 9616, 3431, 9627)
  self.inLevel2South = inArea(2780, 4558, 2815, 4576)
  self.inLevel2North = inArea(box(2765, 4577, 2814, 4605), box(2770, 4575, 2775, 4576))
  self.inLevel3South = inArea(box(2725, 4485, 2741, 4517), box(2718, 4484, 2729, 4490), box(2710, 4491, 2718, 4495))
  self.inLevel3North =
    inArea(box(2709, 4518, 2744, 4543), box(2693, 4496, 2724, 4517), box(2694, 4493, 2698, 4495), box(2721, 4492, 2724, 4496))
  self.inLiftRoom = inArea(box(2798, 4489, 2812, 4532), box(2794, 4524, 2797, 4532))
  self.inCartRoom = inArea(2757, 4483, 2795, 4545)
  self.inCollectRoom = inArea(2772, 4535, 2776, 4542)
  self.inFloodedRoom = inArea(2688, 4432, 2753, 4472)
  self.inDaythRoom = inArea(box(2779, 4441, 2815, 4474), box(2774, 4457, 2779, 4465))
  self.inCrystalRoom = inArea(box(2762, 4418, 2780, 4449), box(2762, 4421, 2810, 4439), box(2797, 4440, 2808, 4450))
  self.inCrystalEntrance = inArea(2755, 4450, 2776, 4456)
  self.inDarkCrystalRoom = inArea(2708, 4588, 2736, 4599)
  self.inDarkDaythRoom = inArea(2716, 4559, 2734, 4569)

  self.askedAboutKey = VarRequirement:new("HAUNTEDMINE_HEARDABOUTKEY", 1)
  self.valveOpened = VarRequirement:new("HAUNTEDMINE_LIFTPOWEREDONCE", 1)
  self.valveOpen = VarRequirement:new("HAUNTEDMINE_LIFTPOWEREDNOW", 1)
  self.fungusInCart = VarRequirement:new("HAUNTEDMINE_BEGINCART_FUNGUS", 1)
  self.fungusOnOtherSide = VarRequirement:new("HAUNTEDMINE_ENDCART_FUNGUS", 1)
  self.killedDayth = VarRequirement:new("HAUNTEDMINE", 9, ">=")
  self.controlsOpen = WidgetRequirement:new("static", id.Component.HAUNTEDMINE_CONTROLS__START_BUTTON, true, false)
  self.daythNearby = NpcRequirement:new("Treus Dayth", { id.NPC.HAUNTEDMINE_BOSS_GHOST, id.NPC.HAUNTEDMINE_BOSS_GHOST_FADED })

  self.hasKeyOrOpenedValve = Logic.OR(self.zealotsKey, self.valveOpened)
  self.hasFungusAndAccess = Logic.AND(self.glowingFungus, self.hasKeyOrOpenedValve)
  self.readyForLift = Logic.AND(self.glowingFungus, self.inLiftRoom, self.chisel)
end

function HauntedMine:setupSteps()
  local function loc(text, locId, at, ...) return LocStep:new(self, text, locId, at, ...) end
  local function ladder(text, locId, at, ...) return loc(text, locId, at, ...):setMaxRange(LADDER_RANGE) end
  local function stair(text, locId, at, ...) return loc(text, locId, at, ...):setMaxRange(STAIR_RANGE) end
  local function leaveDarkRoom(at)
    return stair("You need a glowing fungus. Go back up to the flooded area.", id.Loc.HAUNTEDMINE_DARK_STAIRS_BOTTOM, at)
  end
  local function returnToFlooded(at) return stair("Go back up to the flooded area.", id.Loc.HAUNTEDMINE_LIGHT_STAIRS_BOTTOM, at) end

  self.talkToZealot =
    NpcStep:new(self, "Talk to the Zealot outside the Abandoned Mine in south-west Morytania.", id.NPC.SARADOMINIST_ZEALOT, ZEALOT_AT)
      :addDialogStep(
        "I follow the path of Saradomin.",
        "I come seeking challenges and quests.",
        "And what sort of purpose would that be?",
        "Accept quest",
        "Is there any other way into the mines?",
        "Can I borrow your key?"
      )
      :addTele(Lodestones.Canifis)

  self.pickpocketZealot = NpcStep:new(
    self,
    "Right-click Pickpocket the Zealot outside the Abandoned Mine in south-west Morytania.",
    id.NPC.SARADOMINIST_ZEALOT,
    ZEALOT_AT,
    self.emptyInvSpot
  )
    :setRightClick(true)
    :addTele(Lodestones.Canifis)
    :addGroundItems(id.Obj.HAUNTEDMINE_LIFT_KEY)

  self.climbOverCart =
    loc("Climb over the mine cart south of the Zealot.", id.Loc.HAUNTEDMINE_OBSTACLE_CART, wp(3445, 3236, 0)):addTele(Lodestones.Canifis)
  self.enterMainMine = loc("Crawl through the cart tunnel into the mine.", id.Loc.HAUNTEDMINE_SECONDARY_ENTRANCE, wp(3440, 3232, 0))
  self.leaveLevel1North =
    loc("Crawl through the west cart tunnel to reach the southern entrance.", id.Loc.HAUNTEDMINE_BACK_ENTRANCE1_INSIDE, wp(3404, 9631, 0))
  self.enterMine = loc("Enter the south cart tunnel around the back of the mine.", id.Loc.HAUNTEDMINE_BACK_ENTRANCE2, wp(3429, 3225, 0))

  self.goDownFromLevel1South = ladder("Climb down the ladder to the east.", id.Loc.HAUNTEDMINE_LADDERTOP, wp(3422, 9625, 0))
  self.goDownFromLevel2South = ladder("Climb down another ladder to the east.", id.Loc.HAUNTEDMINE_LADDERTOP_1SW, wp(2798, 4567, 0))
  self.goDownFromLevel2North = ladder("Climb down the ladder to the north-east.", id.Loc.HAUNTEDMINE_LADDERTOP_1SW, wp(2797, 4599, 0))
  self.goDownFromLevel3NorthEast =
    ladder("Climb down the ladder in the room in the north-east.", id.Loc.HAUNTEDMINE_LADDERTOP_1E, wp(2732, 4529, 0))
  self.goDownToFungusRoom = ladder(
    "Go down the ladder to the south, making sure to avoid the moving mine cart.",
    id.Loc.HAUNTEDMINE_LADDERTOP_1E,
    wp(2725, 4486, 0)
  )

  local clickStart =
    WidgetStep:new(self, "Click the 'Start' button in the Points Settings interface.", id.Component.HAUNTEDMINE_CONTROLS__START_BUTTON)
  self.readPanel = loc(
    "Check the Points Settings panel in the centre of the room and click the 'Start' button in the interface.",
    id.Loc.HAUNTEDMINE_POINTS_INFO,
    PANEL_AT
  ):addSubSteps(clickStart)

  local solveMineCartsInner = ConditionalStep:new(self, self.readPanel)
  local solvePuzzleHint = DetailedStep:new(self, PUZZLE_HINT .. ", then click Start on the Points Settings panel.", PANEL_AT)
  self.solvePuzzle = DetailedStep:new(self, PUZZLE_HINT .. ".")

  for _, lever in ipairs(MINE_CART_LEVERS) do
    local step = loc("Pull the marked lever.", lever.loc, lever.at)
    solveMineCartsInner:addStep(VarRequirement:new(lever.var, lever.wrong), step)
    self.solvePuzzle:addSubSteps(step)
  end
  solveMineCartsInner:addStep(self.controlsOpen, clickStart)
  self.solvePuzzle:addSubSteps(solvePuzzleHint)
  local solveMineCarts = PuzzleWrapperStep:new(self, solveMineCartsInner, solvePuzzleHint)

  local openValve = loc("Turn the valve." .. VALVE_WARNING, id.Loc.HAUNTEDMINE_LIFT_VALVE, wp(2808, 4496, 0))
  self.useKeyOnValve = openValve
    :copy()
    :setText("Use the Zealot's key on the water valve." .. VALVE_WARNING)
    :addRequirements(self.zealotsKey:copy():setHighlightInInventory(true))
    :addIcon(id.Obj.HAUNTEDMINE_LIFT_KEY)
    :addSubSteps(openValve)

  self.goDownLift =
    loc("Race to the lift before the ghost turns off the valve.", { id.Loc.LIFT_SIDE_R, id.Loc.LIFT_SIDE_L }, wp(2808, 4493, 0))
  local goUpFromLiftRoom = ladder("Go back up the ladder.", id.Loc.HAUNTEDMINE_LADDER_1W, wp(2796, 4529, 0))
  self.goDownToCollectFungus =
    ladder("Go down the north-west ladder to collect the glowing fungus.", id.Loc.HAUNTEDMINE_LADDERTOP_1E, wp(2710, 4540, 0)):addSubSteps(
      goUpFromLiftRoom
    )
  self.collectFungus = ladder(
    "Search the mine cart for the glowing fungus.",
    id.Loc.HAUNTEDMINE_PUZZLE_CART,
    wp(2774, 4537, 0),
    self.emptyInvSpot
  ):addDialogStep("Take it.")
  self.goUpFromCollectRoom = ladder("Take the fungus back upstairs.", id.Loc.HAUNTEDMINE_LADDER_1W, wp(2774, 4540, 0))
  self.pickUpChisel = ObjStep:new(self, "Pick up the chisel nearby.", id.Obj.CHISEL, wp(2800, 4500, 0), self.emptyInvSpot)
  self.pickFungus =
    loc("Pick a glowing fungus.", { id.Loc.GLOWING_MUSHROOM2, id.Loc.GLOWING_MUSHROOM }, wp(2793, 4493, 0), self.emptyInvSpot)
  self.putFungusInCart = ladder(
    "Put the glowing fungus into the mine cart north-west of the ladder.",
    id.Loc.HAUNTEDMINE_PUZZLE_CART,
    wp(2778, 4506, 0),
    self.glowingFungus:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.GLOWING_FUNGUS)

  local climbToSurface = "Climb back up to the surface."
  local goUpFromLevel3South = loc(climbToSurface, id.Loc.HAUNTEDMINE_LADDER_1NE, wp(2734, 4503, 0))
  local goUpFromLevel2South = loc(climbToSurface, id.Loc.HAUNTEDMINE_LADDER, wp(2782, 4569, 0))
  local leaveLevel1South = loc(
    "Leave through the cart tunnel.",
    { id.Loc.LOTR_BACK_ENTRANCE1_INSIDE, id.Loc.HAUNTEDMINE_BACK_ENTRANCE2_INSIDE },
    wp(3408, 9623, 0)
  )
  self.goUpFromFungusRoom = ladder(climbToSurface, id.Loc.HAUNTEDMINE_LADDER_1W, wp(2789, 4486, 0)):addSubSteps(
    goUpFromLevel3South,
    goUpFromLevel2South,
    leaveLevel1South
  )

  local climbOverCartNorth = self.climbOverCart:copy():setText(
    "Make sure you're prepared to fight Treus Dayth (level 63), then climb over the mine cart south of the Zealot."
  )
  local enterMainMineNorth = self.enterMainMine:copy()
  self.enterMineNorth = loc(
    "Make sure you're prepared to fight Treus Dayth (level 63), then enter the north area of the Abandoned Mine.",
    id.Loc.HAUNTEDMINE_BACK_ENTRANCE1,
    wp(3430, 3233, 0)
  ):addSubSteps(climbOverCartNorth, enterMainMineNorth)

  self.goDownLevel1North = ladder("Climb down the west ladder.", id.Loc.HAUNTEDMINE_LADDERTOP, wp(3413, 9633, 0))
  self.goDownToDayth = stair("Go down the east stairs.", id.Loc.HAUNTEDMINE_DARK_STAIRS_TOP, wp(2746, 4436, 0))
  self.goDownToCrystals = stair("Go down the west stairs.", id.Loc.HAUNTEDMINE_DARK_STAIRS_TOP, wp(2692, 4436, 0))

  local killDayth = NpcStep:new(self, "Kill Treus Dayth.", id.NPC.HAUNTEDMINE_BOSS_GHOST, wp(2788, 4450, 0)):hideArrow()
  self.pickUpKey = NpcStep:new(self, "Pick up the innocent-looking key.", id.NPC.HAUNTEDMINE_BOSS_KEY, wp(2788, 4455, 0))
  self.tryToPickUpKey = self.pickUpKey
    :copy()
    :setText("Attempt to pick up the innocent-looking key. Treus Dayth (level 63) will spawn. Kill him.")
    :addSubSteps(killDayth)
  self.pickUpKey:addRequirements(self.emptyInvSpot)

  self.goUpFromDayth = returnToFlooded(wp(2811, 4453, 0))
  local leaveCrystalRoom = returnToFlooded(wp(2756, 4453, 0))
  local leaveDarkCrystalRoom = leaveDarkRoom(wp(2710, 4593, 0))
  local leaveDarkDaythRoom = leaveDarkRoom(wp(2732, 4563, 0))
  local goBackUpLift = loc("Go back up the lift.", { id.Loc.LIFT_FLOODED, id.Loc.LIFT_FLOODED_GL_WATER }, wp(2726, 4456, 0))

  local openCrystalDoor = loc(
    "Open the large door with the crystal-mine key.",
    { id.Loc.HAUNTEDMINE_REWARDDOOR_L, id.Loc.HAUNTEDMINE_REWARDDOOR_R },
    wp(2773, 4450, 0),
    self.crystalMineKey
  )
  self.cutCrystal = loc(
    "Cut from a crystal outcrop in the south room to finish the quest. Consider cutting an extra crystal afterwards for a spare salve amulet.",
    { id.Loc.CRYSTALCORNER, id.Loc.CRYSTALEDGING, id.Loc.LARGECRYSTALS },
    wp(2787, 4428, 0),
    self.chisel,
    self.emptyInvSpot
  ):addSubSteps(openCrystalDoor)

  local goCollectFungus = ConditionalStep:new(self, climbOverCartNorth)
    :addStep(self.inCollectRoom, self.collectFungus)
    :addStep(self.inLevel3North, self.goDownToCollectFungus)
    :addStep(self.inLiftRoom, goUpFromLiftRoom)
    :addStep(self.inLevel2North, self.goDownFromLevel2North)
    :addStep(self.inLevel1North, self.goDownLevel1North)
    :addStep(self.inLevel1South, leaveLevel1South)
    :addStep(self.inLevel2South, goUpFromLevel2South)
    :addStep(self.inLevel3South, goUpFromLevel3South)
    :addStep(self.inCartRoom, self.goUpFromFungusRoom)
    :addStep(self.inBackEntrance, self.enterMineNorth)
    :addStep(self.inMainEntrance, enterMainMineNorth)

  local doCartRoom =
    ConditionalStep:new(self, self.pickFungus):addStep(self.fungusInCart, solveMineCarts):addStep(self.glowingFungus, self.putFungusInCart)

  local enterMineSouth = ConditionalStep:new(self, self.climbOverCart)
    :addStep(self.inCollectRoom, self.goUpFromCollectRoom)
    :addStep(self.inCartRoom, doCartRoom)
    :addStep(self.inLevel3South, self.goDownToFungusRoom)
    :addStep(self.inLevel2South, self.goDownFromLevel2South)
    :addStep(self.inLevel1South, self.goDownFromLevel1South)
    :addStep(self.inLevel1North, self.leaveLevel1North)
    :addStep(self.inBackEntrance, self.enterMine)
    :addStep(self.inMainEntrance, self.enterMainMine)

  self.exploreMine = ConditionalStep:new(self, self.talkToZealot)
    :addStep(self.inCrystalRoom, self.cutCrystal)
    :addStep(self.inDarkCrystalRoom, leaveDarkCrystalRoom)
    :addStep(self.inDarkDaythRoom, leaveDarkDaythRoom)
    :addStep(Logic.AND(self.glowingFungus, self.inCrystalEntrance, self.crystalMineKey, self.chisel), openCrystalDoor)
    :addStep(Logic.AND(self.glowingFungus, self.inFloodedRoom, self.crystalMineKey, self.chisel), self.goDownToCrystals)
    :addStep(Logic.AND(self.inFloodedRoom, self.crystalMineKey), goBackUpLift)
    :addStep(Logic.AND(self.inDaythRoom, self.crystalMineKey), self.goUpFromDayth)
    :addStep(Logic.AND(self.inDaythRoom, self.killedDayth), self.pickUpKey)
    :addStep(self.daythNearby, killDayth)
    :addStep(Logic.AND(self.glowingFungus, self.inDaythRoom), self.tryToPickUpKey)
    :addStep(self.inDaythRoom, self.goUpFromDayth)
    :addStep(Logic.AND(self.glowingFungus, self.inFloodedRoom), self.goDownToDayth)
    :addStep(self.inFloodedRoom, goBackUpLift)
    :addStep(self.inCrystalEntrance, leaveCrystalRoom)
    :addStep(Logic.AND(self.readyForLift, self.valveOpen), self.goDownLift)
    :addStep(Logic.AND(self.readyForLift, self.valveOpened), openValve)
    :addStep(Logic.AND(self.readyForLift, self.zealotsKey), self.useKeyOnValve)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLiftRoom), self.pickUpChisel)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inCollectRoom), self.goUpFromCollectRoom)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLevel3North), self.goDownFromLevel3NorthEast)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLevel2North), self.goDownFromLevel2North)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLevel1North), self.goDownLevel1North)
    :addStep(Logic.AND(self.fungusOnOtherSide, self.hasKeyOrOpenedValve), goCollectFungus)
    :addStep(self.hasKeyOrOpenedValve, enterMineSouth)
    :addStep(self.askedAboutKey, self.pickpocketZealot)
end

function HauntedMine:loadSteps()
  local steps = { [0] = self.talkToZealot }
  for stage = 1, 10 do
    steps[stage] = self.exploreMine
  end
  return steps
end

function HauntedMine:getRequiredItems() return { self.combatGear } end
function HauntedMine:getRecommendedItems() return { self.food, self.chisel } end
function HauntedMine:getSkillRequirements()
  return { SkillRequirement:new(SkillType.AGILITY, 15, true), SkillRequirement:new(SkillType.CRAFTING, 35, false) }
end
function HauntedMine:getCombatRequirements() return { CombatRequirement:new("Treus Dayth", id.NPC.HAUNTEDMINE_BOSS_GHOST, 63) } end

function HauntedMine:getSections()
  local combatReq = { self.combatGear, self.emptyInvSpots }
  local combatRec = { self.food, self.chisel }
  return {
    Section:new("Starting off", { self.talkToZealot, self.pickpocketZealot }, combatReq, combatRec),
    Section:new("Getting a light source", {
      self.climbOverCart,
      self.enterMainMine,
      self.leaveLevel1North,
      self.enterMine,
      self.goDownFromLevel1South,
      self.goDownFromLevel2South,
      self.goDownToFungusRoom,
      self.pickFungus,
      self.putFungusInCart,
      self.solvePuzzle,
      self.readPanel,
      self.goUpFromFungusRoom,
    }, { self.emptyInvSpot }),
    Section:new("Getting the salve crystals", {
      self.enterMineNorth,
      self.goDownLevel1North,
      self.goDownFromLevel2North,
      self.goDownToCollectFungus,
      self.collectFungus,
      self.goUpFromCollectRoom,
      self.goDownFromLevel3NorthEast,
      self.pickUpChisel,
      self.useKeyOnValve,
      self.goDownLift,
      self.goDownToDayth,
      self.tryToPickUpKey,
      self.pickUpKey,
      self.goUpFromDayth,
      self.goDownToCrystals,
      self.cutCrystal,
    }, combatReq, combatRec),
  }
end

function HauntedMine:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.STRENGTH, 22000, true),
    Reward:item("Crystal-mine key", 1, id.Obj.HAUNTEDMINE_REWARD_KEY),
    Reward:new("Ability to create the Salve amulet"),
    Reward:new("Access to the Lair of Tarn Razorlor miniquest"),
  }
end

return HauntedMine
