local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local Production = require("quests/elemental-workshop-ii/production")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarCountRequirement = require("src/requirements/varcount")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local NOT, AND, OR = Logic.NOT, Logic.AND, Logic.OR
local function atLeast(name, value) return VarCountRequirement:new("", name, value) end
local function state(name, value) return AND(atLeast(name, value), NOT(atLeast(name, value + 1))) end
local function ewState(name, value) return state("ELEMENTAL_QUEST_2_" .. name, value) end

local FURNACE = wp(2725, 9874, 0)
local EARTH_ROOM = wp(2703, 9887, 0)
local WORKBENCH = wp(2717, 9887, 0)
local ROCK_ELEMENTAL = id.NPC.ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION

---@class ElementalWorkshopII: QuestHelper
local ElementalWorkshopII = QuestHelper:new("Elemental Workshop II", "ELEMENTAL_WORKSHOP_II")

function ElementalWorkshopII:setupZones()
  self.workshop = Coords.Zone:new(wp(2688, 9856, 0), wp(2751, 9919, 0))
  self.factory = Coords.Zone:new(wp(1920, 5120, 2), wp(1983, 5183, 2))
  self.gantry = Coords.Zone:new(wp(1920, 5120, 3), wp(1983, 5183, 3))
  self.basement = Coords.Zone:new(wp(1920, 5120, 0), wp(1983, 5183, 0))
  self.mindRoom = Coords.Zone:new(wp(1953, 5120, 0), wp(1983, 5183, 0))
  self.stairwell = Coords.Zone:new(wp(2708, 3496, 0), wp(2711, 3499, 0))
end

function ElementalWorkshopII:setupRequirements()
  self.book = ItemRequirement:new("Beaten book", id.Obj.ELEMENTAL_WORKSHOP_HELM_BOOK)
    :setObtainableDuringQuest(true)
    :setHighlightInInventory()
    :setTooltip("Search the Exam Centre's south-east bookcase. Read it for the scroll, and keep it to make the mind helmet.")
  self.scroll = ItemRequirement:new("Scroll", id.Obj.ELEMENTAL_WORKSHOP_2_NOTE):setHighlightInInventory()
  self.key = ItemRequirement:new("Key", id.Obj.ELEMENTAL_WORKSHOP_2_KEY):setHighlightInInventory()
  self.batteredKey = ItemRequirement:new("Battered key (or keyring)", id.Obj.ELEMENTAL_WORKSHOP_KEY)
    :setTooltip("The key from Elemental Workshop I opens the smithy's odd-looking wall. A keyring also works.")
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.pickaxe = ItemRequirement:new("Pickaxe", {
    id.Obj.BRONZE_PICKAXE,
    id.Obj.IRON_PICKAXE,
    id.Obj.STEEL_PICKAXE,
    id.Obj.MITHRIL_PICKAXE,
    id.Obj.ADAMANT_PICKAXE,
    id.Obj.RUNE_PICKAXE,
    id.Obj.DRAGON_PICKAXE,
  })
    :includeWorn()
    :includeToolBelt("TOOLBELT_PICKAXE")
  self.coal = ItemRequirement:new("Coal", id.Obj.COAL, 8)
    :setTooltip("Bring eight unnoted coal for two elemental bars. Metal bank coal does not count.")
  self.coalPerBar = ItemRequirement:new("Coal", id.Obj.COAL, 4)
  self.ore = ItemRequirement:new("Elemental ore", id.Obj.ELEMENTAL_WORKSHOP_ORE)
    :setObtainableDuringQuest(true)
    :setHighlightInInventory()
    :setTooltip("Mine a rock in the west room, kill the elemental it becomes, and pick up its ore. Roaming elementals drop ordinary rocks.")
  self.bar = ItemRequirement:new("Elemental bar", id.Obj.ELEMENTAL_WORKSHOP_BAR):setHighlightInInventory()
  self.cranePlan = ItemRequirement:new("Crane schematic", id.Obj.ELEMENTAL_WORKSHOP_CLAW_BOOK):setHighlightInInventory()
  self.leverPlan = ItemRequirement:new("Lever schematic", id.Obj.ELEMENTAL_WORKSHOP_LEVER_BOOK):setHighlightInInventory()
  self.claw = ItemRequirement:new("Crane claw", id.Obj.ELEM_BROKEN_FINGER):setHighlightInInventory()
  self.pipe = ItemRequirement:new("Pipe", id.Obj.ELEM2_SPARE_PIPE):setHighlightInInventory()
  self.smallCog = ItemRequirement:new("Small cog", id.Obj.ELEM2_SMALLGEAR):setHighlightInInventory()
  self.mediumCog = ItemRequirement:new("Medium cog", id.Obj.ELEM2_MEDGEAR):setHighlightInInventory()
  self.largeCog = ItemRequirement:new("Large cog", id.Obj.ELEM2_BIGGEAR):setHighlightInInventory()
  self.primedBar = ItemRequirement:new("Primed bar", id.Obj.ELEM_PRIMED_BAR):setHighlightInInventory()
  self.mindBar = ItemRequirement:new("Mind bar", id.Obj.ELEM_MIND_BAR):setHighlightInInventory()
  self.helmet = ItemRequirement:new("Mind helmet", id.Obj.ELEM_MIND_HELM):includeWorn()
  self.makingClaw = Production.Production:new(id.Obj.ELEM_BROKEN_FINGER)
  self.makingHelmet = Production.Production:new(id.Obj.ELEM_MIND_HELM)
  self.makingBar = OR(Production.Production:new(id.Obj.ELEMENTAL_WORKSHOP_BAR), Production.Smelting:new(self))
  self.scrollRead = OR(atLeast("ELEMENTAL_QUEST_2_MAIN", 3), ewState("HIDE_KEY", 1))
  self.hatchOpen = ewState("HATCH", 1)
  self.craneFixed = atLeast("ELEMENTAL_QUEST_2_FIRE_STATE", 1)
  -- EARTH_FIXED can remain set with an empty junction; require all three connections.
  self.pressFixed = AND(
    ewState("EARTH_PIPE_1_STATE", 5),
    atLeast("ELEMENTAL_QUEST_2_EARTH_PIPE_2_STATE", 1),
    atLeast("ELEMENTAL_QUEST_2_EARTH_PIPE_3_STATE", 1)
  )
  self.pipeFixed = ewState("WATER_STATE", 1)
  self.smallInstalled = ewState("AIR_COG1", 1)
  self.mediumInstalled = ewState("AIR_COG2", 2)
  self.largeInstalled = ewState("AIR_COG3", 3)
  -- Count parts already fitted (even on a wrong pin), so consumed items are not searched for again.
  local function haveCog(item, size) return OR(item, ewState("AIR_COG1", size), ewState("AIR_COG2", size), ewState("AIR_COG3", size)) end
  self.haveRepairParts =
    AND(OR(self.pipe, self.pipeFixed), haveCog(self.smallCog, 1), haveCog(self.mediumCog, 2), haveCog(self.largeCog, 3))
  self.craneTrackUp = ewState("FIRE_POS", 0)
  self.craneTrackDown = ewState("FIRE_POS", 1)
  self.craneLavaUp = ewState("FIRE_POS", 2)
  self.craneLavaDown = ewState("FIRE_POS", 3)
  self.craneEmpty = ewState("FIRE_STATE", 1)
  self.craneCold = ewState("FIRE_STATE", 2)
  self.craneHot = ewState("FIRE_STATE", 3)
  self.fanRunning = ewState("AIR_FAN_STATE", 1)
  self.wheelRunning = state("ELEMENTAL_WORKSHOP_SWITCH", 1)
  self.bellowsRunning = state("ELEMENTAL_WORKSHOP_BELLOWS_SWITCH", 1)
  self.westValveOpen = state("ELEMENTAL_WORKSHOP_GATE1", 1)
  self.eastValveOpen = state("ELEMENTAL_WORKSHOP_GATE2", 1)
  self.tankWestOpen = ewState("WATER_VALVE_1", 1)
  self.tankDraining = ewState("WATER_VALVE_2", 1)
  self.tankFull = ewState("WATER_LEVEL", 1)
  self.cartAtCrane = ewState("JIG_POS", 0)
  self.cartAtPress = ewState("JIG_POS", 1)
  self.cartAtTank = ewState("JIG_POS", 2)
  self.cartAtFan = ewState("JIG_POS", 3)
  self.cartEmpty = ewState("JIG_STATE", 0)
  self.cartCold = ewState("JIG_STATE", 1)
  self.cartHot = ewState("JIG_STATE", 2)
  self.cartFlat = ewState("JIG_STATE", 3)
  self.cartCooled = ewState("JIG_STATE", 4)
  self.cartDry = ewState("JIG_STATE", 5)
  self.primedOnGun = ewState("MIND_JIG", 1)
  self.mindOnGun = ewState("MIND_JIG", 2)
  self.inWorkshop = ZoneRequirement:new(self.workshop)
  self.inFactory = ZoneRequirement:new(self.factory)
  self.inGantry = ZoneRequirement:new(self.gantry)
  self.inBasement = ZoneRequirement:new(self.basement)
  self.inMindRoom = ZoneRequirement:new(self.mindRoom)
  self.mindDoorOpen = LocRequirement:new("Mind door open", { id.Loc.ELEM2_DOOR_MIND_OPEN, id.Loc.ELEM2_DOOR_MINDL_OPEN })
  self.inStairwell = ZoneRequirement:new(self.stairwell)
  self.underground = OR(self.inWorkshop, self.inFactory, self.inGantry, self.inBasement)
  self.oreOnGround = GroundItemRequirement:new(id.Obj.ELEMENTAL_WORKSHOP_ORE, self.workshop)
  self.elementalPresent = NpcRequirement:exact("Earth elemental raised from a rock", ROCK_ELEMENTAL, self.workshop)
  self.mindBarOnGround = GroundItemRequirement:new(id.Obj.ELEM_MIND_BAR, self.basement)
  self.pipesOpen = WidgetRequirement:new("static", id.Component.ELEM_MAGICPRESS_PIPES__CONTENT_LAYER, true, false)
end

-- Route through the workshop's real entrances; its three floors use two map areas.
---@private
function ElementalWorkshopII:toWorkshop(step)
  return ConditionalStep:new(self, self.openWall)
    :addStep(self.inWorkshop, step)
    :addStep(self.inGantry, self.downGantry)
    :addStep(self.inFactory, self.upFactory)
    :addStep(self.inBasement, self.upBasement)
    :addStep(self.inStairwell, self.downWorkshop)
end

---@private
function ElementalWorkshopII:toFactory(step)
  return ConditionalStep:new(self, self:toWorkshop(self.downFactory))
    :addStep(self.inFactory, step)
    :addStep(self.inGantry, self.downGantry)
    :addStep(self.inBasement, self.upBasement)
end

---@private
function ElementalWorkshopII:toGantry(step) return ConditionalStep:new(self, self:toFactory(self.upGantry)):addStep(self.inGantry, step) end

---@private
function ElementalWorkshopII:toMindRoom(step)
  return ConditionalStep:new(self, self:toFactory(self.downBasement))
    :addStep(OR(self.inMindRoom, AND(self.inBasement, self.mindDoorOpen)), step)
    :addStep(self.inBasement, self.openMindDoor)
end

---@private
function ElementalWorkshopII:setupTravel()
  self.openWall = LocStep
    :new(
      self,
      "Go to the Seers' Village smithy and open or pass through the odd-looking wall. Bring the battered key from EW1 (a keyring works). If lost, get a replacement from the bookcase south of the smithy.",
      {
        id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_R,
        id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_L,
        id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_R_OPEN,
        id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_L_OPEN,
        id.Loc.ELEMENTAL_WORKSHOP_INVISWALL,
      },
      wp(2710, 3495, 0)
    )
    :addTele()
  self.downWorkshop =
    LocStep:new(self, "Climb down into the elemental workshop.", id.Loc.ELEMENTAL_WORKSHOP_SPIRALSTAIRSTOP, wp(2710, 3497, 0))
  self.upWorkshop = LocStep:new(
    self,
    "Climb up the central stairs and return to the Exam Centre for your beaten book. Check your bank first if you stored it.",
    id.Loc.ELEMENTAL_WORKSHOP_SPIRALSTAIRS,
    wp(2714, 9887, 0)
  )
  self.downFactory = LocStep:new(
    self,
    "Open the hatch in the centre of the workshop and climb down.",
    { id.Loc.ELEM2_STAIRS_DOOR, id.Loc.ELEM2_STAIRS_DOOR_CLOSE, id.Loc.ELEM2_STAIRS_DOOR_OPEN },
    wp(2719, 9890, 0)
  )
  self.upFactory = LocStep:new(self, "Climb up the central stairs to the original workshop.", id.Loc.ELEM2_STAIRS1, wp(1953, 5154, 2))
  self.upGantry =
    LocStep:new(self, "Climb the stairs at the edge of the room onto the gantry.", id.Loc.ELEM_GANTRY_STAIRS, wp(1949, 5149, 2))
  self.downGantry =
    LocStep:new(self, "Climb down from the gantry to the machinery floor.", id.Loc.ELEM_GANTRY_STAIRS_TOP, wp(1949, 5149, 3))
  self.downBasement = LocStep:new(
    self,
    "Climb down the stairwell north-west of the central stairs to the mind workshop.",
    id.Loc.ELEM2_STAIRS_DOOR_OPEN_NO_HATCH,
    wp(1948, 5158, 2)
  )
  self.upBasement = LocStep:new(self, "Climb the north-west stairs back to the machinery floor.", id.Loc.ELEM2_STAIRS2, wp(1948, 5159, 0))
  self.openMindDoor = LocStep:new(self, "Open the mind door to the east.", {
    id.Loc.ELEM2_DOOR_MIND,
    id.Loc.ELEM2_DOOR_MINDL,
  }, wp(1952, 5150, 0))
end

---@private
function ElementalWorkshopII:setupSupplies()
  self.searchBookcase = LocStep
    :new(
      self,
      "Search the south-east bookcase in the Exam Centre south of the Archaeology Guild. Accept Elemental Workshop II and take the beaten book. If you stored it, withdraw it from your bank.",
      id.Loc.ELEMENTAL_WORKSHOP_2_BOOKCASE,
      wp(3366, 3346, 0)
    )
    :addDialogStep("Accept quest")
    :addTele()
  self.getBook = ConditionalStep:new(self, self.searchBookcase):addStep(self.underground, self:toWorkshop(self.upWorkshop))
  self.readBook = DetailedStep
    :new(
      self,
      "Read the beaten book, then read the scroll that falls out. Keep the book for the mind helmet. If you lost the scroll, replace the book at the Exam Centre (banked copies also prevent a replacement)."
    )
    :addRequirements(self.book)
  self.readScroll = DetailedStep:new(self, "Read the scroll for the clue to the key in the workshop's water room.")
    :addRequirements(self.scroll)
  self.findKey = LocStep:new(
    self,
    "Search the machinery in the south-west of the water room for a key.",
    { id.Loc.ELEMENTAL_WORKSHOP_2_BOILER_MULTI, id.Loc.ELEMENTAL_WORKSHOP_2_BOILER_FOR_KEY },
    wp(2715, 9902, 0)
  )
  self.unlockHatch = LocStep:new(
    self,
    "Use the key on the hatch in the centre of the workshop, then climb down.",
    { id.Loc.ELEM2_STAIRS_DOOR, id.Loc.ELEM2_STAIRS_DOOR_CLOSE },
    wp(2719, 9890, 0)
  ):addRequirements(self.key)
  self.getSchematics = LocStep:new(
    self,
    "Take the crane and lever schematics from the schematic crate in the south of the machinery floor. Read the crane schematic.",
    id.Loc.ELEM2_MAINTENANCE_BOOK_CRATE,
    wp(1952, 5148, 2)
  )
  self.mineRock = NpcStep
    :exact(
      self,
      "Mine an elemental rock in the west room. Defeat the elemental it becomes, then pick up its ore. Two bars are needed overall: one for the claw, one for the helmet.",
      id.NPC.ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION_ROCK,
      EARTH_ROOM
    )
    :addRequirements(self.pickaxe)
    :setAllowMultipleHighlights(false)
  self.fightElemental =
    NpcStep:exact(self, "Defeat the earth elemental raised from the rock, then pick up its elemental ore.", ROCK_ELEMENTAL, EARTH_ROOM)
  self.takeOre = ObjStep:new(self, "Pick up the elemental ore.", id.Obj.ELEMENTAL_WORKSHOP_ORE, EARTH_ROOM)
  self.obtainOre =
    ConditionalStep:new(self, self.mineRock):addStep(self.oreOnGround, self.takeOre):addStep(self.elementalPresent, self.fightElemental)
  local valves = {
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_1,
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_2,
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_1_RED,
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_1_GREEN,
  }
  self.openEastValve = LocStep
    :new(self, "Turn the east water controls in the north room until the indicator is green.", valves, wp(2726, 9908, 0))
    :addCoords(wp(2726, 9908, 0))
  self.openWestValve = LocStep:new(self, "Turn the west water controls until the indicator is green.", valves, wp(2713, 9908, 0))
    :addCoords(wp(2713, 9908, 0))
  self.startWater = LocStep:new(self, "Pull the lever to start the water wheel.", id.Loc.ELEMENTAL_WORKSHOP_WATER_LEVER, wp(2722, 9906, 0))
  self.restoreWater = PuzzleWrapperStep:new(
    self,
    ConditionalStep:new(self, self.startWater)
      :addStep(NOT(self.eastValveOpen), self.openEastValve)
      :addStep(NOT(self.westValveOpen), self.openWestValve),
    "Restart the water wheel in the north room."
  )
  self.startBellows = LocStep:new(
    self,
    "Pull the east room's lever to start the bellows repaired during EW1.",
    id.Loc.ELEMENTAL_WORKSHOP_AIR_LEVER,
    wp(2734, 9887, 0)
  )
  self.fetchCoal =
    DetailedStep:new(self, "Bring four unnoted coal for this bar. Eight are needed for both bars; coal in the metal bank does not count.")
      :addRequirements(self.coalPerBar)
  self.smeltBar = LocStep:new(
    self,
    "Use elemental ore on the lit furnace with four coal in your inventory, and wait for the bar.",
    { id.Loc.ELEMENTAL_WORKSHOP_FURNACE, id.Loc.ELEMENTAL_WORKSHOP_FURNACE_LIT },
    FURNACE
  )
    :addRequirements({ self.ore, self.coalPerBar })
    :makes(id.Obj.ELEMENTAL_WORKSHOP_BAR)
  self.waitForBar = DetailedStep:new(self, "Wait for the furnace to finish smelting your elemental bar.")
  self.makeBar = self:toWorkshop(
    ConditionalStep:new(self, self.smeltBar)
      :addStep(self.makingBar, self.waitForBar)
      :addStep(NOT(self.wheelRunning), self.restoreWater)
      :addStep(NOT(self.bellowsRunning), self.startBellows)
      :addStep(NOT(self.ore), self.obtainOre)
      :addStep(NOT(self.coalPerBar), self.fetchCoal)
  )
  self.smithClaw = LocStep:new(
    self,
    "Read the crane schematic, then use the workbench. Select Crane claw and make it with one elemental bar.",
    id.Loc.ELEMENTAL_WORKSHOP_WORKBENCH,
    WORKBENCH
  )
    :addRequirements({ self.bar, self.cranePlan, self.hammer })
    :makes(id.Obj.ELEM_BROKEN_FINGER)
  self.waitForClaw = DetailedStep:new(self, "Wait for the crane claw to finish, then close the production window.")
end

---@private
function ElementalWorkshopII:setupRepairs()
  self.lowerCrane =
    LocStep:new(self, "Once the crane stops moving, pull the western lever once to lower it.", id.Loc.ELEM2_FIRE_LEVER_2, wp(1953, 5148, 2))
  self.raiseCrane =
    LocStep:new(self, "Once the crane stops moving, pull the western lever once to raise it.", id.Loc.ELEM2_FIRE_LEVER_2, wp(1953, 5148, 2))
  self.rotateCrane = LocStep:new(
    self,
    "Once the raised crane stops moving, pull the eastern lever once to rotate it.",
    id.Loc.ELEM2_FIRE_LEVER_1,
    wp(1955, 5148, 2)
  )
  self.attachClaw = LocStep:new(self, "Use the crane claw on the lowered crane to repair it.", {
    id.Loc.ELEM2_CRANE_TRACK_DOWN_BROKEN,
    id.Loc.ELEM2_CRANE_LAVA_DOWN_BROKEN,
  }, wp(1954, 5147, 2)):addRequirements(self.claw)
  self.repairCrane = ConditionalStep:new(self, self.makeBar)
    :addStep(
      self.claw,
      self:toFactory(ConditionalStep:new(self, self.attachClaw):addStep(OR(self.craneTrackUp, self.craneLavaUp), self.lowerCrane))
    )
    :addStep(self.makingClaw, self.waitForClaw)
    :addStep(NOT(self.cranePlan), self:toFactory(self.getSchematics))
    :addStep(self.bar, self:toWorkshop(self.smithClaw))

  local crates = {
    id.Loc.ELEM_CRATE_1,
    id.Loc.ELEM_CRATE_2,
    id.Loc.ELEM_CRATE_3,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_1,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_2,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_3,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_4,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_5,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_6,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_7,
    id.Loc.ELEMENTAL_WORKSHOP_2_BOX_8,
    id.Loc.ELEM_GANTRY_STAIRS,
  }
  self.searchCrates = LocStep:new(
    self,
    "Search the highlighted machinery-floor crates for a pipe and small, medium and large cogs. Keep all four parts. If parts are still missing, use the highlighted side stairs to search the gantry above. Banked parts must be withdrawn.",
    crates,
    wp(1951, 5148, 2)
  )
  local upperCrates = { table.unpack(crates, 1, #crates - 1) }
  upperCrates[#upperCrates + 1] = id.Loc.ELEM_GANTRY_STAIRS_TOP
  self.searchUpperCrates = LocStep:new(
    self,
    "Search the highlighted gantry crates for the remaining pipe or cogs. Use the highlighted stairs DOWN to check the machinery-floor crates. Keep all four parts before starting the repairs.",
    upperCrates,
    wp(1941, 5158, 3)
  )
  self.findParts = ConditionalStep:new(self, self:toFactory(self.searchCrates)):addStep(self.inGantry, self.searchUpperCrates)
  self.fitPipe = LocStep:new(self, "Use the pipe on the broken pipe along the north side of the gantry.", {
    id.Loc.ELEMENTAL_PIPING_BLUE_BROKEN_MULTI,
    id.Loc.ELEMENTAL_PIPING_BLUE_BROKEN,
  }, wp(1953, 5168, 3)):addRequirements(self.pipe)
  self.repairPipe = ConditionalStep:new(self, self.findParts):addStep(self.pipe, self:toGantry(self.fitPipe))
  self.openJunction =
    LocStep:new(self, "Open the junction box on the west side of the gantry.", id.Loc.ELEM2_PRESS_JUNCTION_BOX, wp(1943, 5153, 3))
  self.connectPipes = DetailedStep:new(
    self,
    "Connect the junction box pipes by clicking each pair of endpoints: "
      .. "top-left to bottom-right; top-middle to top-right; bottom-left to bottom-middle. "
      .. "Reconnect any wrong pairs, then close the junction box."
  )
  self.solvePress =
    PuzzleWrapperStep:new(self, self.connectPipes, "Connect the junction box pipes to restore the press, then close the window.")
  self.repairPress = ConditionalStep:new(self, self:toGantry(self.openJunction)):addStep(self.pipesOpen, self.solvePress)

  self.stopFan = LocStep:new(self, "Pull the wind tunnel lever to switch the fan off.", id.Loc.ELEM2_AIR_LEVER, wp(1959, 5154, 2))
  self.startFan =
    LocStep:new(self, "Pull the wind tunnel lever to switch the fan on and dry the bar.", id.Loc.ELEM2_AIR_LEVER, wp(1959, 5154, 2))
  self.fitSmallCog = LocStep:new(
    self,
    "Use the small cog on the upper-left pin of the wind tunnel.",
    { id.Loc.ELEM2_WIND_PIN_HIGH_MULTI, id.Loc.ELEM2_WIND_PIN_HIGH },
    wp(1959, 5157, 2)
  ):addRequirements(self.smallCog)
  self.fitMediumCog = LocStep:new(
    self,
    "Use the medium cog on the lower-left pin of the wind tunnel.",
    { id.Loc.ELEM2_WIND_PIN_LOW_MULTI, id.Loc.ELEM2_WIND_PIN_LOW },
    wp(1959, 5157, 2)
  ):addRequirements(self.mediumCog)
  self.fitLargeCog = LocStep:new(
    self,
    "Use the large cog on the remaining pin on the right.",
    { id.Loc.ELEM2_WIND_PIN_LEFT_MULTI, id.Loc.ELEM2_WIND_PIN_LEFT },
    wp(1959, 5156, 2)
  ):addRequirements(self.largeCog)
  self.removeSmallPin = LocStep:new(
    self,
    "Take the incorrectly sized cog off the upper-left pin.",
    { id.Loc.ELEM2_WIND_COG_HIGH_MEDIUM, id.Loc.ELEM2_WIND_COG_HIGH_LARGE },
    wp(1959, 5157, 2)
  )
  self.removeMediumPin = LocStep:new(
    self,
    "Take the incorrectly sized cog off the lower-left pin.",
    { id.Loc.ELEM2_WIND_COG_LOW_SMALL, id.Loc.ELEM2_WIND_COG_LOW_LARGE },
    wp(1959, 5157, 2)
  )
  self.removeLargePin = LocStep:new(
    self,
    "Take the incorrectly sized cog off the right pin.",
    { id.Loc.ELEM2_WIND_COG_LEFT_SMALL, id.Loc.ELEM2_WIND_COG_LEFT_MEDIUM },
    wp(1959, 5156, 2)
  )
  -- Recover misplaced cogs before searching for parts that are already installed.
  self.repairFan = ConditionalStep:new(self, self.findParts)
    :addStep(self.fanRunning, self:toFactory(self.stopFan))
    :addStep(AND(NOT(self.smallInstalled), atLeast("ELEMENTAL_QUEST_2_AIR_COG1", 1)), self:toFactory(self.removeSmallPin))
    :addStep(AND(NOT(self.mediumInstalled), atLeast("ELEMENTAL_QUEST_2_AIR_COG2", 1)), self:toFactory(self.removeMediumPin))
    :addStep(AND(NOT(self.largeInstalled), atLeast("ELEMENTAL_QUEST_2_AIR_COG3", 1)), self:toFactory(self.removeLargePin))
    :addStep(AND(NOT(self.smallInstalled), self.smallCog), self:toFactory(self.fitSmallCog))
    :addStep(AND(NOT(self.mediumInstalled), self.mediumCog), self:toFactory(self.fitMediumCog))
    :addStep(AND(NOT(self.largeInstalled), self.largeCog), self:toFactory(self.fitLargeCog))
end

---@private
function ElementalWorkshopII:setupProcessing()
  self.advanceCart = LocStep:new(
    self,
    "Pull the old lever beside the track to move the jig cart to the next station.",
    id.Loc.ELEM2_LEVER_3WAY,
    wp(1953, 5151, 2)
  )
  self.loadCart = NpcStep:new(self, "Use an elemental bar on the jig cart beneath the crane.", id.NPC.ELEM2_CART_NPC, wp(1954, 5149, 2))
    :addRequirements(self.bar)
  self.waitForMachine = DetailedStep:new(self, "Wait for the machinery to finish moving. Leave the bar in the machine.")
  self.waitForHeat = DetailedStep:new(
    self,
    "Wait for the bar to heat in the lava. The western lever will be highlighted when it is ready to lift.",
    wp(1954, 5147, 2)
  )
  -- The saved state survives hidden/missing scenery models during the crane animations.
  self.craneSequence = ConditionalStep:new(self, self.waitForMachine)
    :addStep(AND(self.craneLavaDown, self.craneCold), self.waitForHeat)
    :addStep(OR(self.craneTrackDown, self.craneLavaDown), self.raiseCrane)
    :addStep(AND(self.craneTrackUp, self.craneCold), self.rotateCrane)
    :addStep(AND(self.craneLavaUp, OR(self.craneHot, self.craneEmpty)), self.rotateCrane)
    :addStep(AND(self.craneLavaUp, self.craneCold), self.lowerCrane)
    :addStep(AND(self.craneTrackUp, self.craneHot), self.lowerCrane)
    :addStep(AND(self.cartHot, self.craneTrackUp, self.craneEmpty), self.advanceCart)
    :addStep(AND(self.cartCold, self.craneTrackUp, self.craneEmpty), self.lowerCrane)
  self.pressBar = LocStep:new(self, "Pull the lever at the press to flatten the heated bar.", id.Loc.ELEM2_EARTH_LEVER_1, wp(1950, 5153, 2))

  self.openTank = LocStep:new(self, "Pull the north lever to open the water tank door.", id.Loc.ELEM2_WATER_LEVER, wp(1953, 5161, 2))
  self.closeTank = LocStep:new(self, "Pull the north lever to close the water tank door.", id.Loc.ELEM2_WATER_LEVER, wp(1953, 5161, 2))
  self.extendRack =
    LocStep:new(self, "Turn the corkscrew to extend the rack towards the jig cart.", id.Loc.ELEM2_CORKSCREW, wp(1955, 5161, 2))
  self.retractRack = LocStep:new(self, "Turn the corkscrew again to retract the rack.", id.Loc.ELEM2_CORKSCREW, wp(1955, 5161, 2))
  self.openTankWest = LocStep:new(self, "Open the western water valve.", id.Loc.ELEM2_VALVE_1, wp(1949, 5161, 2))
  self.fillTank =
    LocStep:new(self, "Close the eastern drain valve so the tank can fill and cool the bar.", id.Loc.ELEM2_VALVE_2, wp(1957, 5161, 2))
  self.drainTank = LocStep:new(self, "Turn the eastern water valve again to drain the tank.", id.Loc.ELEM2_VALVE_2, wp(1957, 5161, 2))
  self.closeTankWest = LocStep:new(self, "Close the western water valve.", id.Loc.ELEM2_VALVE_1, wp(1949, 5161, 2))
  self.closeTankEast = LocStep:new(
    self,
    "The tank is empty. Turn the EASTERN valve again to close the drain before opening the tank door.",
    id.Loc.ELEM2_VALVE_2,
    wp(1957, 5161, 2)
  )
  self.waitForWater = DetailedStep:new(self, "Wait for the water level to finish changing and the bar to cool.")

  local tankClosedEmpty = ewState("WATER_DOOR", 0)
  local tankOpenEmpty = ewState("WATER_DOOR", 1)
  local rackEmpty = ewState("WATER_DOOR", 2)
  local tankClosedHot = ewState("WATER_DOOR", 3)
  local tankOpenHot = ewState("WATER_DOOR", 4)
  local rackHot = ewState("WATER_DOOR", 5)
  local tankClosedCold = ewState("WATER_DOOR", 6)
  local tankOpenCold = ewState("WATER_DOOR", 7)
  local rackCold = ewState("WATER_DOOR", 8)
  local drain = ConditionalStep:new(self, self.openTank)
    :addStep(self.tankWestOpen, self.closeTankWest)
    :addStep(AND(self.tankFull, NOT(self.tankDraining)), self.drainTank)
    :addStep(self.tankFull, self.waitForWater)
    :addStep(self.tankDraining, self.closeTankEast)
  local fill = ConditionalStep:new(self, self.waitForWater)
    :addStep(self.tankDraining, self.fillTank)
    :addStep(NOT(self.tankWestOpen), self.openTankWest)
  self.coolBar = ConditionalStep:new(self, self.waitForMachine)
    :addStep(AND(tankClosedEmpty, OR(self.tankFull, self.tankWestOpen, self.tankDraining)), drain)
    :addStep(tankClosedCold, drain)
    :addStep(tankOpenCold, self.extendRack)
    :addStep(rackCold, self.retractRack)
    :addStep(tankClosedHot, fill)
    :addStep(tankOpenHot, self.closeTank)
    :addStep(rackHot, self.retractRack)
    :addStep(rackEmpty, self.retractRack)
    :addStep(AND(self.cartCooled, tankOpenEmpty), self.closeTank)
    :addStep(AND(self.cartCooled, tankClosedEmpty), self.advanceCart)
    :addStep(AND(self.cartFlat, tankClosedEmpty), self.openTank)
    :addStep(AND(self.cartFlat, tankOpenEmpty), self.extendRack)
  self.waitForFan = DetailedStep:new(self, "Wait for the fan to finish drying the bar.")
  self.dryBar = ConditionalStep:new(self, self.waitForFan)
    :addStep(AND(self.cartDry, self.fanRunning), self.stopFan)
    :addStep(self.cartDry, self.advanceCart)
    :addStep(NOT(self.fanRunning), self.startFan)
  self.takePrimedBar =
    NpcStep:new(self, "Take the primed bar from the jig cart beneath the crane.", id.NPC.ELEM2_CART_NPC, wp(1954, 5149, 2))
  self.processBar = ConditionalStep:new(self, self.waitForMachine)
    :addStep(AND(self.cartAtCrane, self.cartDry), self.takePrimedBar)
    :addStep(AND(self.cartAtCrane, OR(self.cartFlat, self.cartCooled)), self.advanceCart)
    :addStep(self.cartAtCrane, self.craneSequence)
    :addStep(AND(self.cartAtPress, self.cartHot), self.pressBar)
    :addStep(self.cartAtPress, self.advanceCart)
    :addStep(self.cartAtTank, self.coolBar)
    :addStep(self.cartAtFan, self.dryBar)
  -- WATER_DOOR 3..8 retains the bar while the cart is empty, even off this map.
  self.barInMachine = OR(
    NOT(self.cartEmpty),
    atLeast("ELEMENTAL_QUEST_2_FIRE_STATE", 2),
    AND(atLeast("ELEMENTAL_QUEST_2_WATER_DOOR", 3), NOT(atLeast("ELEMENTAL_QUEST_2_WATER_DOOR", 9)))
  )
  self.prepareCart = ConditionalStep:new(self, self:toFactory(self.loadCart))
    :addStep(NOT(self.cartAtCrane), self:toFactory(self.advanceCart))
    :addStep(OR(self.craneTrackDown, self.craneLavaDown), self:toFactory(self.raiseCrane))
    :addStep(self.craneLavaUp, self:toFactory(self.rotateCrane))
    :addStep(NOT(self.bar), self.makeBar)
end

---@private
function ElementalWorkshopII:setupMindEquipment()
  self.loadMindGun = LocStep:new(self, "Use the primed bar on the extractor gun on the east side of the mind workshop.", {
    id.Loc.ELEM_EXTRACTOR_GUN,
    id.Loc.ELEM_EXTRACTOR_GUN_NO_BAR,
  }, wp(1962, 5148, 0)):addRequirements(self.primedBar)
  self.useExtractor = LocStep:new(
    self,
    "Operate the extractor hat next to the gun to infuse the bar with mind energy. This drains 20 Magic levels.",
    id.Loc.ELEM_EXTRACTOR_HAT,
    wp(1962, 5150, 0)
  )
  self.restoreMagic =
    DetailedStep:new(self, "Restore your current Magic to at least 20 before operating the extractor hat. Keep the primed bar in the gun.")
  self.takeMindBar = LocStep:new(
    self,
    "Take the mind bar from the extractor gun. Leave a free inventory slot.",
    { id.Loc.ELEM_EXTRACTOR_GUN, id.Loc.ELEM_EXTRACTOR_GUN_BAR_MIND },
    wp(1962, 5148, 0)
  )
  self.pickUpMindBar =
    ObjStep:new(self, "Pick up the mind bar. Make space in your inventory if needed.", id.Obj.ELEM_MIND_BAR, wp(1962, 5148, 0))
  self.makeMindBar = self:toMindRoom(
    ConditionalStep:new(self, self.loadMindGun)
      :addStep(self.mindBarOnGround, self.pickUpMindBar)
      :addStep(self.mindOnGun, self.takeMindBar)
      :addStep(AND(self.primedOnGun, NOT(SkillRequirement:new(SkillType.MAGIC, 20, true))), self.restoreMagic)
      :addStep(self.primedOnGun, self.useExtractor)
  )
  self.smithHelmet = LocStep
    :new(
      self,
      "Use a workbench in the original workshop. Select Mind helmet and make it with the mind bar, hammer and beaten book. Finish the quest reward dialogue.",
      id.Loc.ELEMENTAL_WORKSHOP_WORKBENCH,
      WORKBENCH
    )
    :addRequirements({ self.mindBar, self.book, self.hammer })
    :makes(id.Obj.ELEM_MIND_HELM)
  self.waitForHelmet =
    DetailedStep:new(self, "Finish making the mind helmet, then close the production window and finish the reward dialogue.")
end

function ElementalWorkshopII:setupSteps()
  self:setupTravel()
  self:setupSupplies()
  self:setupRepairs()
  self:setupProcessing()
  self:setupMindEquipment()
  self.startQuest = self.getBook
  self.readBeatenBook = ConditionalStep:new(self, self.readBook):addStep(NOT(self.book), self.getBook)
  self.readKeyClue =
    ConditionalStep:new(self, self.readScroll):addStep(NOT(self.book), self.getBook):addStep(NOT(self.scroll), self.readBook)
  self.findHatchKey = ConditionalStep:new(self, self:toWorkshop(self.findKey))
    :addStep(NOT(self.book), self.getBook)
    :addStep(NOT(self.scrollRead), self.readKeyClue)

  self.openHatch = ConditionalStep:new(self, self:toWorkshop(self.unlockHatch))
    :addStep(NOT(self.book), self.getBook)
    :addStep(self.hatchOpen, self:toWorkshop(self.downFactory))
    :addStep(NOT(self.key), self.findHatchKey)
  self.workshopTasks = ConditionalStep:new(self, self.prepareCart)
    :addStep(NOT(self.craneFixed), self.repairCrane)
    :addStep(self.pipesOpen, self.solvePress)
    :addStep(AND(NOT(self.pressFixed), NOT(self.haveRepairParts)), self.findParts)
    :addStep(NOT(self.pressFixed), self.repairPress)
    :addStep(NOT(self.pipeFixed), self.repairPipe)
    :addStep(NOT(AND(self.smallInstalled, self.mediumInstalled, self.largeInstalled)), self.repairFan)
    :addStep(self.barInMachine, self:toFactory(self.processBar))

  self.doQuest = ConditionalStep:new(self, self.workshopTasks)
    :addStep(NOT(self.book), self.getBook)
    :addStep(self.makingHelmet, self.waitForHelmet)
    :addStep(self.mindBar, self:toWorkshop(self.smithHelmet))
    :addStep(OR(self.primedBar, self.primedOnGun, self.mindOnGun, self.mindBarOnGround), self.makeMindBar)
    :addStep(NOT(self.hatchOpen), self.openHatch)
  self.searchBookcase:addSubSteps(self.readBook, self.readScroll)
  self.smeltBar:addSubSteps(self.waitForBar, self.fetchCoal)
  self.smithClaw:addSubSteps(self.waitForClaw)
  self.searchCrates:addSubSteps(self.searchUpperCrates)
  self.smithHelmet:addSubSteps(self.waitForHelmet)
end

function ElementalWorkshopII:loadSteps()
  local steps = {
    [0] = self.startQuest,
    [1] = self.readBeatenBook,
    [2] = self.readKeyClue,
    [3] = self.findHatchKey,
    [4] = self.openHatch,
  }
  for stage = 5, 10 do
    steps[stage] = self.doQuest
  end

  return steps
end

function ElementalWorkshopII:getRequiredItems() return { self.coal, self.hammer, self.pickaxe, self.batteredKey, self.book } end
function ElementalWorkshopII:getRecommendedItems()
  return { Requirement:new("Combat equipment and food for earth elementals"):setGearPreference("combat_food") }
end
function ElementalWorkshopII:getSkillRequirements()
  return { SkillRequirement:new(SkillType.MAGIC, 20, true), SkillRequirement:new(SkillType.SMITHING, 30, true) }
end
function ElementalWorkshopII:getCombatRequirements() return { Combat:new("Earth elemental raised from a rock", ROCK_ELEMENTAL, 44) } end

function ElementalWorkshopII:getSections()
  return {
    Section:new("The beaten book", { self.searchBookcase, self.openWall, self.downWorkshop, self.findKey, self.unlockHatch }),
    Section:new("Repair the crane", {
      self.getSchematics,
      self.mineRock,
      self.fightElemental,
      self.takeOre,
      self.smeltBar,
      self.smithClaw,
      self.lowerCrane,
      self.attachClaw,
    }, { self.hammer, self.pickaxe, self.coal }),
    Section:new(
      "Repair the machinery",
      { self.searchCrates, self.openJunction, self.solvePress, self.fitPipe, self.fitSmallCog, self.fitMediumCog, self.fitLargeCog }
    ),
    Section:new(
      "Heat and flatten the bar",
      { self.smeltBar, self.loadCart, self.lowerCrane, self.raiseCrane, self.rotateCrane, self.advanceCart, self.pressBar }
    ),
    Section:new("Cool the bar", {
      self.openTank,
      self.extendRack,
      self.retractRack,
      self.closeTank,
      self.openTankWest,
      self.fillTank,
      self.drainTank,
      self.closeTankWest,
      self.closeTankEast,
    }),
    Section:new("Dry the bar", { self.startFan, self.waitForFan, self.stopFan, self.takePrimedBar }),
    Section:new(
      "Make a mind helmet",
      { self.downBasement, self.openMindDoor, self.loadMindGun, self.useExtractor, self.takeMindBar, self.smithHelmet },
      { self.book, self.hammer }
    ),
  }
end
function ElementalWorkshopII:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.CRAFTING, 7500),
    Reward:experience(SkillType.SMITHING, 7500),
    Reward:item("Mind helmet", 1, id.Obj.ELEM_MIND_HELM),
    Reward:new("Ability to make elemental helmets and mind equipment"),
  }
end

return ElementalWorkshopII
