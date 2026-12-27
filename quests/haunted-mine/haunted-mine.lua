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

local function ladderStep(helper, text, locId, at) return LocStep:new(helper, text, locId, at):setMaxRange(LADDER_RANGE) end

local function stairStep(helper, text, locId, at) return LocStep:new(helper, text, locId, at):setMaxRange(STAIR_RANGE) end

local function leaveDarkRoomStep(helper, at)
  return stairStep(helper, "You need a glowing fungus. Go back up to the flooded area.", id.Loc.HAUNTEDMINE_DARK_STAIRS_BOTTOM, at)
end

local function returnToFloodedStep(helper, at)
  return stairStep(helper, "Go back up to the flooded area.", id.Loc.HAUNTEDMINE_LIGHT_STAIRS_BOTTOM, at)
end

---@class HauntedMine: QuestHelper
local HauntedMine = QuestHelper:new("Haunted Mine", "HAUNTED_MINE")

function HauntedMine:setupZones()
  self.mainEntrance1 = Zone:new(wp(3435, 3223, 0), wp(3444, 3237, 0))
  self.mainEntrance2 = Zone:new(wp(3435, 3238, 0), wp(3441, 3239, 0))
  self.mainEntrance3 = Zone:new(wp(3445, 3224, 0), wp(3445, 3233, 0))
  self.backEntrance = Zone:new(wp(3425, 3218, 0), wp(3433, 3248, 0))

  self.level1North = Zone:new(wp(3404, 9628, 0), wp(3439, 9662, 0))
  self.level1South = Zone:new(wp(3408, 9616, 0), wp(3431, 9627, 0))

  self.level2South = Zone:new(wp(2780, 4558, 0), wp(2815, 4576, 0))
  self.level2North = Zone:new(wp(2765, 4577, 0), wp(2814, 4605, 0))
  self.level2North2 = Zone:new(wp(2770, 4575, 0), wp(2775, 4576, 0))

  self.level3North1 = Zone:new(wp(2709, 4518, 0), wp(2744, 4543, 0))
  self.level3North2 = Zone:new(wp(2693, 4496, 0), wp(2724, 4517, 0))
  self.level3North3 = Zone:new(wp(2694, 4493, 0), wp(2698, 4495, 0))
  self.level3North4 = Zone:new(wp(2721, 4492, 0), wp(2724, 4496, 0))

  self.level3South1 = Zone:new(wp(2725, 4485, 0), wp(2741, 4517, 0))
  self.level3South2 = Zone:new(wp(2718, 4484, 0), wp(2729, 4490, 0))
  self.level3South3 = Zone:new(wp(2710, 4491, 0), wp(2718, 4495, 0))

  self.liftRoom1 = Zone:new(wp(2798, 4489, 0), wp(2812, 4532, 0))
  self.liftRoom2 = Zone:new(wp(2794, 4524, 0), wp(2797, 4532, 0))
  self.cartRoom = Zone:new(wp(2757, 4483, 0), wp(2795, 4545, 0))
  self.collectRoom = Zone:new(wp(2772, 4535, 0), wp(2776, 4542, 0))

  self.floodedRoom = Zone:new(wp(2688, 4432, 0), wp(2753, 4472, 0))

  self.daythRoom1 = Zone:new(wp(2779, 4441, 0), wp(2815, 4474, 0))
  self.daythRoom2 = Zone:new(wp(2774, 4457, 0), wp(2779, 4465, 0))
  self.daythRoomDark = Zone:new(wp(2716, 4559, 0), wp(2734, 4569, 0))

  self.crystalRoom1 = Zone:new(wp(2762, 4418, 0), wp(2780, 4449, 0))
  self.crystalRoom2 = Zone:new(wp(2762, 4421, 0), wp(2810, 4439, 0))
  self.crystalRoom3 = Zone:new(wp(2797, 4440, 0), wp(2808, 4450, 0))

  self.crystalEntrance = Zone:new(wp(2755, 4450, 0), wp(2776, 4456, 0))
  self.crystalEntranceDark = Zone:new(wp(2708, 4588, 0), wp(2736, 4599, 0))
end

function HauntedMine:setupRequirements()
  self.zealotsKey = ItemRequirement:new("Zealot's key", id.Obj.HAUNTEDMINE_LIFT_KEY)
  self.zealotsKeyHighlighted = self.zealotsKey:copy():setHighlightInInventory(true)

  self.chisel = ItemRequirement:new("Chisel", id.Obj.CHISEL):includeToolBelt("TOOLBELT_CHISEL")
  self.glowingFungus = ItemRequirement:new("Glowing fungus", id.Obj.GLOWING_FUNGUS)
  self.glowingFungusHighlighted = self.glowingFungus:copy():setHighlightInInventory(true)

  self.crystalMineKey = ItemRequirement:new("Crystal-mine key", id.Obj.HAUNTEDMINE_REWARD_KEY):includeKeyring("Crystal-mine key")

  self.emptyInvSpot = FreeInventorySlotRequirement:new(1)
  self.emptyInvSpots = FreeInventorySlotRequirement:new(3)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food"):setGearPreference("food")

  self.itemReqs = {
    self.combatGear,
  }

  self.recommendedItems = {
    self.food,
    self.chisel,
  }

  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 15, true),
    SkillRequirement:new(SkillType.CRAFTING, 35, false),
  }

  self.combatReqs = {
    CombatRequirement:new("Treus Dayth", id.NPC.HAUNTEDMINE_BOSS_GHOST, 63),
  }
end

function HauntedMine:setupConditions()
  self.askedAboutKey = VarRequirement:new("HAUNTEDMINE_HEARDABOUTKEY", 1)

  self.inMainEntrance = ZoneRequirement:new({ self.mainEntrance1, self.mainEntrance2, self.mainEntrance3 })
  self.inBackEntrance = ZoneRequirement:new(self.backEntrance)
  self.inLevel1North = ZoneRequirement:new(self.level1North)
  self.inLevel1South = ZoneRequirement:new(self.level1South)
  self.inLevel2South = ZoneRequirement:new(self.level2South)
  self.inLevel2North = ZoneRequirement:new({ self.level2North, self.level2North2 })
  self.inLevel3South = ZoneRequirement:new({ self.level3South1, self.level3South2, self.level3South3 })
  self.inLevel3North = ZoneRequirement:new({ self.level3North1, self.level3North2, self.level3North3, self.level3North4 })
  self.inLiftRoom = ZoneRequirement:new({ self.liftRoom1, self.liftRoom2 })
  self.inCartRoom = ZoneRequirement:new(self.cartRoom)
  self.inCollectRoom = ZoneRequirement:new(self.collectRoom)
  self.inFloodedRoom = ZoneRequirement:new(self.floodedRoom)
  self.inDaythRoom = ZoneRequirement:new({ self.daythRoom1, self.daythRoom2 })
  self.inCrystalRoom = ZoneRequirement:new({ self.crystalRoom1, self.crystalRoom2, self.crystalRoom3 })
  self.inCrystalEntrance = ZoneRequirement:new(self.crystalEntrance)
  self.inDarkCrystalRoom = ZoneRequirement:new(self.crystalEntranceDark)
  self.inDarkDaythRoom = ZoneRequirement:new(self.daythRoomDark)

  self.valveOpened = VarRequirement:new("HAUNTEDMINE_LIFTPOWEREDONCE", 1)
  self.valveOpen = VarRequirement:new("HAUNTEDMINE_LIFTPOWEREDNOW", 1)
  self.hasKeyOrOpenedValve = Logic.OR(self.zealotsKey, self.valveOpened)

  self.fungusInCart = VarRequirement:new("HAUNTEDMINE_BEGINCART_FUNGUS", 1)
  self.fungusOnOtherSide = VarRequirement:new("HAUNTEDMINE_ENDCART_FUNGUS", 1)

  self.hasFungusAndAccess = Logic.AND(self.glowingFungus, self.hasKeyOrOpenedValve)
  self.readyForLift = Logic.AND(self.glowingFungus, self.inLiftRoom, self.chisel)
  self.readyToCollectFungus = Logic.AND(self.fungusOnOtherSide, self.hasKeyOrOpenedValve)

  self.controlsOpen = WidgetRequirement:new("static", id.Component.HAUNTEDMINE_CONTROLS__START_BUTTON, true, false)

  self.daythNearby = NpcRequirement:new("Treus Dayth", {
    id.NPC.HAUNTEDMINE_BOSS_GHOST,
    id.NPC.HAUNTEDMINE_BOSS_GHOST_FADED,
  })
  self.killedDayth = VarRequirement:new("HAUNTEDMINE", 9, ">=")
end

function HauntedMine:setupSteps()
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
    ZEALOT_AT
  )
    :setRightClick(true)
    :addTele(Lodestones.Canifis)
    :addGroundItems(id.Obj.HAUNTEDMINE_LIFT_KEY)
    :addRequirements(self.emptyInvSpot)

  self.climbOverCart = LocStep
    :new(self, "Climb over the mine cart south of the Zealot.", id.Loc.HAUNTEDMINE_OBSTACLE_CART, wp(3445, 3236, 0))
    :addTele(Lodestones.Canifis)

  self.enterMainMine =
    LocStep:new(self, "Crawl through the cart tunnel into the mine.", id.Loc.HAUNTEDMINE_SECONDARY_ENTRANCE, wp(3440, 3232, 0))

  self.leaveLevel1North = LocStep:new(
    self,
    "Crawl through the west cart tunnel to reach the southern entrance.",
    id.Loc.HAUNTEDMINE_BACK_ENTRANCE1_INSIDE,
    wp(3404, 9631, 0)
  )

  self.enterMine =
    LocStep:new(self, "Enter the south cart tunnel around the back of the mine.", id.Loc.HAUNTEDMINE_BACK_ENTRANCE2, wp(3429, 3225, 0))

  self.goDownFromLevel1South = ladderStep(self, "Climb down the ladder to the east.", id.Loc.HAUNTEDMINE_LADDERTOP, wp(3422, 9625, 0))

  self.goDownFromLevel2South =
    ladderStep(self, "Climb down another ladder to the east.", id.Loc.HAUNTEDMINE_LADDERTOP_1SW, wp(2798, 4567, 0))

  self.goDownFromLevel2North =
    ladderStep(self, "Climb down the ladder to the north-east.", id.Loc.HAUNTEDMINE_LADDERTOP_1SW, wp(2797, 4599, 0))

  self.goDownFromLevel3NorthEast =
    ladderStep(self, "Climb down the ladder in the room in the north-east.", id.Loc.HAUNTEDMINE_LADDERTOP_1E, wp(2732, 4529, 0))

  self.goDownToFungusRoom = ladderStep(
    self,
    "Go down the ladder to the south, making sure to avoid the moving mine cart.",
    id.Loc.HAUNTEDMINE_LADDERTOP_1E,
    wp(2725, 4486, 0)
  )

  self.clickStart =
    WidgetStep:new(self, "Click the 'Start' button in the Points Settings interface.", id.Component.HAUNTEDMINE_CONTROLS__START_BUTTON)

  self.readPanel = LocStep:new(
    self,
    "Check the Points Settings panel in the centre of the room and click the 'Start' button in the interface.",
    id.Loc.HAUNTEDMINE_POINTS_INFO,
    PANEL_AT
  ):addSubSteps(self.clickStart)

  self.solveMineCartsInner = ConditionalStep:new(self, self.readPanel)
  self.solvePuzzleHint = DetailedStep:new(self, PUZZLE_HINT .. ", then click Start on the Points Settings panel.", PANEL_AT)
  self.solvePuzzle = DetailedStep:new(self, PUZZLE_HINT .. ".")

  for _, lever in ipairs(MINE_CART_LEVERS) do
    local step = LocStep:new(self, "Pull the marked lever.", lever.loc, lever.at)
    self.solveMineCartsInner:addStep(VarRequirement:new(lever.var, lever.wrong), step)
    self.solvePuzzle:addSubSteps(step)
  end
  self.solveMineCartsInner:addStep(self.controlsOpen, self.clickStart)
  self.solvePuzzle:addSubSteps(self.solvePuzzleHint)
  self.solveMineCarts = PuzzleWrapperStep:new(self, self.solveMineCartsInner, self.solvePuzzleHint)

  self.openValve = LocStep:new(self, "Turn the valve." .. VALVE_WARNING, id.Loc.HAUNTEDMINE_LIFT_VALVE, wp(2808, 4496, 0))

  self.useKeyOnValve = self.openValve
    :copy()
    :setText("Use the Zealot's key on the water valve." .. VALVE_WARNING)
    :addRequirements(self.zealotsKeyHighlighted)
    :addIcon(id.Obj.HAUNTEDMINE_LIFT_KEY)
    :addSubSteps(self.openValve)

  self.goDownLift = LocStep:new(
    self,
    "Race to the lift before the ghost turns off the valve.",
    { id.Loc.LIFT_SIDE_R, id.Loc.LIFT_SIDE_L },
    wp(2808, 4493, 0)
  )

  self.goUpFromLiftRoom = ladderStep(self, "Go back up the ladder.", id.Loc.HAUNTEDMINE_LADDER_1W, wp(2796, 4529, 0))

  self.goDownToCollectFungus = ladderStep(
    self,
    "Go down the north-west ladder to collect the glowing fungus.",
    id.Loc.HAUNTEDMINE_LADDERTOP_1E,
    wp(2710, 4540, 0)
  ):addSubSteps(self.goUpFromLiftRoom)

  self.collectFungus = LocStep:new(self, "Search the mine cart for the glowing fungus.", id.Loc.HAUNTEDMINE_PUZZLE_CART, wp(2774, 4537, 0))
    :setMaxRange(LADDER_RANGE)
    :addDialogStep("Take it.")
    :addRequirements(self.emptyInvSpot)

  self.goUpFromCollectRoom = ladderStep(self, "Take the fungus back upstairs.", id.Loc.HAUNTEDMINE_LADDER_1W, wp(2774, 4540, 0))

  self.pickUpChisel = ObjStep:new(self, "Pick up the chisel nearby.", id.Obj.CHISEL, wp(2800, 4500, 0)):addRequirements(self.emptyInvSpot)

  self.pickFungus = LocStep:new(self, "Pick a glowing fungus.", { id.Loc.GLOWING_MUSHROOM2, id.Loc.GLOWING_MUSHROOM }, wp(2793, 4493, 0))
    :addRequirements(self.emptyInvSpot)

  self.putFungusInCart =
    LocStep
      :new(self, "Put the glowing fungus into the mine cart north-west of the ladder.", id.Loc.HAUNTEDMINE_PUZZLE_CART, wp(2778, 4506, 0))
      :setMaxRange(LADDER_RANGE)
      :addRequirements(self.glowingFungusHighlighted)
      :addIcon(id.Obj.GLOWING_FUNGUS)

  local climbToSurface = "Climb back up to the surface."
  self.goUpFromLevel3South = LocStep:new(self, climbToSurface, id.Loc.HAUNTEDMINE_LADDER_1NE, wp(2734, 4503, 0))
  self.goUpFromLevel2South = LocStep:new(self, climbToSurface, id.Loc.HAUNTEDMINE_LADDER, wp(2782, 4569, 0))
  self.leaveLevel1South = LocStep:new(
    self,
    "Leave through the cart tunnel.",
    { id.Loc.LOTR_BACK_ENTRANCE1_INSIDE, id.Loc.HAUNTEDMINE_BACK_ENTRANCE2_INSIDE },
    wp(3408, 9623, 0)
  )

  self.goUpFromFungusRoom = ladderStep(self, climbToSurface, id.Loc.HAUNTEDMINE_LADDER_1W, wp(2789, 4486, 0)):addSubSteps(
    self.goUpFromLevel3South,
    self.goUpFromLevel2South,
    self.leaveLevel1South
  )

  self.climbOverCartNorth = self.climbOverCart:copy():setText(
    "Make sure you're prepared to fight Treus Dayth (level 63), then climb over the mine cart south of the Zealot."
  )

  self.enterMainMineNorth = self.enterMainMine:copy()

  self.enterMineNorth = LocStep:new(
    self,
    "Make sure you're prepared to fight Treus Dayth (level 63), then enter the north area of the Abandoned Mine.",
    id.Loc.HAUNTEDMINE_BACK_ENTRANCE1,
    wp(3430, 3233, 0)
  ):addSubSteps(self.climbOverCartNorth, self.enterMainMineNorth)

  self.goDownLevel1North = ladderStep(self, "Climb down the west ladder.", id.Loc.HAUNTEDMINE_LADDERTOP, wp(3413, 9633, 0))

  self.goDownToDayth = stairStep(self, "Go down the east stairs.", id.Loc.HAUNTEDMINE_DARK_STAIRS_TOP, wp(2746, 4436, 0))
  self.goDownToCrystals = stairStep(self, "Go down the west stairs.", id.Loc.HAUNTEDMINE_DARK_STAIRS_TOP, wp(2692, 4436, 0))

  self.killDayth = NpcStep:new(self, "Kill Treus Dayth.", id.NPC.HAUNTEDMINE_BOSS_GHOST, wp(2788, 4450, 0)):hideArrow()

  self.pickUpKey = NpcStep:new(self, "Pick up the innocent-looking key.", id.NPC.HAUNTEDMINE_BOSS_KEY, wp(2788, 4455, 0))

  self.tryToPickUpKey = self.pickUpKey
    :copy()
    :setText("Attempt to pick up the innocent-looking key. Treus Dayth (level 63) will spawn. Kill him.")
    :addSubSteps(self.killDayth)

  self.pickUpKey:addRequirements(self.emptyInvSpot)

  self.goUpFromDayth = returnToFloodedStep(self, wp(2811, 4453, 0))

  self.openCrystalDoor = LocStep:new(
    self,
    "Open the large door with the crystal-mine key.",
    { id.Loc.HAUNTEDMINE_REWARDDOOR_L, id.Loc.HAUNTEDMINE_REWARDDOOR_R },
    wp(2773, 4450, 0)
  ):addRequirements(self.crystalMineKey)

  self.cutCrystal = LocStep
    :new(
      self,
      "Cut from a crystal outcrop in the south room to finish the quest. Consider cutting an extra crystal afterwards for a spare salve amulet.",
      { id.Loc.CRYSTALCORNER, id.Loc.CRYSTALEDGING, id.Loc.LARGECRYSTALS },
      wp(2787, 4428, 0)
    )
    :addRequirements(self.chisel, self.emptyInvSpot)
    :addSubSteps(self.openCrystalDoor)

  self.leaveCrystalRoom = returnToFloodedStep(self, wp(2756, 4453, 0))

  self.goBackUpLift = LocStep:new(self, "Go back up the lift.", { id.Loc.LIFT_FLOODED, id.Loc.LIFT_FLOODED_GL_WATER }, wp(2726, 4456, 0))

  self.leaveDarkCrystalRoom = leaveDarkRoomStep(self, wp(2710, 4593, 0))
  self.leaveDarkDaythRoom = leaveDarkRoomStep(self, wp(2732, 4563, 0))

  self.goCollectFungus = ConditionalStep:new(self, self.climbOverCartNorth)
    :addStep(self.inLevel3North, self.goDownToCollectFungus)
    :addStep(self.inLiftRoom, self.goUpFromLiftRoom)
    :addStep(self.inLevel2North, self.goDownFromLevel2North)
    :addStep(self.inLevel1North, self.goDownLevel1North)
    :addStep(self.inLevel1South, self.leaveLevel1South)
    :addStep(self.inLevel2South, self.goUpFromLevel2South)
    :addStep(self.inLevel3South, self.goUpFromLevel3South)
    :addStep(self.inCartRoom, self.goUpFromFungusRoom)
    :addStep(self.inBackEntrance, self.enterMineNorth)
    :addStep(self.inMainEntrance, self.enterMainMineNorth)

  self.doCartRoom = ConditionalStep:new(self, self.pickFungus)
    :addStep(self.fungusInCart, self.solveMineCarts)
    :addStep(self.glowingFungus, self.putFungusInCart)

  self.enterMineSouth = ConditionalStep:new(self, self.climbOverCart)
    :addStep(self.inCollectRoom, self.goUpFromCollectRoom)
    :addStep(self.inCartRoom, self.doCartRoom)
    :addStep(self.inLevel3South, self.goDownToFungusRoom)
    :addStep(self.inLevel2South, self.goDownFromLevel2South)
    :addStep(self.inLevel1South, self.goDownFromLevel1South)
    :addStep(self.inLevel1North, self.leaveLevel1North)
    :addStep(self.inBackEntrance, self.enterMine)
    :addStep(self.inMainEntrance, self.enterMainMine)

  self.exploreMine = ConditionalStep:new(self, self.talkToZealot)
    :addStep(self.inCrystalRoom, self.cutCrystal)
    :addStep(self.inDarkCrystalRoom, self.leaveDarkCrystalRoom)
    :addStep(self.inDarkDaythRoom, self.leaveDarkDaythRoom)
    :addStep(Logic.AND(self.glowingFungus, self.inCrystalEntrance, self.crystalMineKey, self.chisel), self.openCrystalDoor)
    :addStep(Logic.AND(self.glowingFungus, self.inFloodedRoom, self.crystalMineKey, self.chisel), self.goDownToCrystals)
    :addStep(Logic.AND(self.inFloodedRoom, self.crystalMineKey), self.goBackUpLift)
    :addStep(Logic.AND(self.inDaythRoom, self.crystalMineKey), self.goUpFromDayth)
    :addStep(Logic.AND(self.inDaythRoom, self.killedDayth), self.pickUpKey)
    :addStep(self.daythNearby, self.killDayth)
    :addStep(Logic.AND(self.glowingFungus, self.inDaythRoom), self.tryToPickUpKey)
    :addStep(self.inDaythRoom, self.goUpFromDayth)
    :addStep(Logic.AND(self.glowingFungus, self.inFloodedRoom), self.goDownToDayth)
    :addStep(self.inFloodedRoom, self.goBackUpLift)
    :addStep(self.inCrystalEntrance, self.leaveCrystalRoom)
    :addStep(Logic.AND(self.readyForLift, self.valveOpen), self.goDownLift)
    :addStep(Logic.AND(self.readyForLift, self.valveOpened), self.openValve)
    :addStep(Logic.AND(self.readyForLift, self.zealotsKey), self.useKeyOnValve)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLiftRoom), self.pickUpChisel)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inCollectRoom), self.goUpFromCollectRoom)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLevel3North), self.goDownFromLevel3NorthEast)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLevel2North), self.goDownFromLevel2North)
    :addStep(Logic.AND(self.hasFungusAndAccess, self.inLevel1North), self.goDownLevel1North)
    :addStep(Logic.AND(self.readyToCollectFungus, self.inCollectRoom), self.collectFungus)
    :addStep(self.readyToCollectFungus, self.goCollectFungus)
    :addStep(self.hasKeyOrOpenedValve, self.enterMineSouth)
    :addStep(self.askedAboutKey, self.pickpocketZealot)
end

function HauntedMine:loadSteps()
  ---@type table<integer, Step>
  local steps = {}

  steps[0] = self.talkToZealot
  for stage = 1, 10 do
    steps[stage] = self.exploreMine
  end

  return steps
end

function HauntedMine:getRequiredItems() return self.itemReqs end

function HauntedMine:getRecommendedItems() return self.recommendedItems end

function HauntedMine:getSkillRequirements() return self.skillReqs end

function HauntedMine:getCombatRequirements() return self.combatReqs end

function HauntedMine:getSections()
  return {
    Section:new("Starting off", {
      self.talkToZealot,
      self.pickpocketZealot,
    }, {
      self.combatGear,
      self.emptyInvSpots,
    }, {
      self.food,
      self.chisel,
    }),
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
    }, {
      self.emptyInvSpot,
    }),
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
    }, {
      self.combatGear,
      self.emptyInvSpots,
    }, {
      self.food,
      self.chisel,
    }),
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
