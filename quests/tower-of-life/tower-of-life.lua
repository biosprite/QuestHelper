-- Quest framework modules and step helpers.
local CagePuzzleStep = require("quests/tower-of-life/cage-puzzle-step")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local PipePuzzleStep = require("quests/tower-of-life/pipe-puzzle-step")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")

-- Short alias for world-point coordinates.
local wp = Coords.worldPoint

-- NPC IDs and positions around the tower.
local EFFIGY = id.NPC.TOL_NPC_EFERGY01
local EFFIGY_POS = wp(2641, 3219, 0)
local BONAFIDO = id.NPC.TOL_NPC_BARRY01
local BONAFIDO_POS = wp(2650, 3227, 0)

local BLACK_EYE = id.NPC.TOL_NPC_BUILDER01
local BLACK_EYE_POS = wp(2645, 3229, 0)
local THE_GUNS = id.NPC.TOL_NPC_BUILDER04
local THE_GUNS_POS = wp(2643, 3226, 0)
local NO_FINGERS = id.NPC.TOL_NPC_BUILDER02
local NO_FINGERS_POS = wp(2645, 3224, 0)
local TROUSERS_POS = wp(2654, 3211, 0)

-- Tower door and pressure machine IDs and positions.
local TOWER_DOOR = id.Loc.TOL_TOWER_WALL_DOOR
local TOWER_DOOR_POS = wp(2649, 3225, 0)
local PRESSURE_MACHINE = id.Loc.TOL_PRESSURE_MACHINE01
local PRESSURE_MACHINE_POS = wp(2648, 3222, 1)

-- Exact ground-floor crate IDs and positions.
local METAL_SHEET_CRATE = id.Loc.TOL_CRATE06
local METAL_SHEET_CRATE_POS = wp(2643, 3219, 0)
local COLOURED_BALL_CRATE = id.Loc.TOL_CRATE07
local COLOURED_BALL_CRATE_POS = wp(2644, 3216, 0)
local VALVE_WHEEL_CRATE = id.Loc.TOL_CRATE05
local VALVE_WHEEL_CRATE_POS = wp(2655, 3217, 0)
local CRATE_HINT_POS = wp(2649, 3218, 0)

-- Stairs and ladders by the floor they stand on.
local UP = {
  [0] = { text = "Climb the stairs to the first floor.", loc = id.Loc.TOL_STAIRS01, pos = wp(2644, 3219, 0) },
  [1] = { text = "Climb the stairs to the second floor.", loc = id.Loc.TOL_STAIRS01, pos = wp(2652, 3219, 1) },
  [2] = { text = "Climb the ladder to the top floor.", loc = id.Loc.AREA_SANGUINE_GHETTO_LADDER_UP, pos = wp(2647, 3221, 2) },
}
local DOWN = {
  [1] = { text = "Climb down the stairs to the ground floor.", loc = id.Loc.TOL_GAPFILL01, pos = wp(2644, 3219, 1) },
  [2] = { text = "Climb down the stairs to the first floor.", loc = id.Loc.TOL_GAPFILL01, pos = wp(2652, 3219, 2) },
  [3] = { text = "Climb down the ladder to the second floor.", loc = id.Loc.AREA_SANGUINE_GHETTO_LADDER_DOWN, pos = wp(2647, 3221, 3) },
}

-- Pipe machine crates and machine positions.
local PIPE_CRATE = id.Loc.TOL_CRATE02
local PIPE_CRATE_POS = wp(2648, 3222, 0)
local PIPE_RING_CRATE = id.Loc.TOL_CRATE03
local PIPE_RING_CRATE_POS = wp(2652, 3222, 0)
local RIVET_CRATE = id.Loc.TOL_CRATE04
local RIVET_CRATE_POS = wp(2654, 3220, 0)
local PIPE_MACHINE = { id.Loc.TOL_PIPE_MACHINE01, id.Loc.TOL_PIPE_MACHINE_MULTI }
local PIPE_MACHINE_POS = wp(2649, 3214, 2)

-- Cage machine crates and machine positions.
local BAR_CRATE = id.Loc.TOL_CRATE01
local BAR_CRATE_POS = wp(2647, 3223, 0)
local GLUE_CRATE = id.Loc.TOL_CRATE08
local GLUE_CRATE_POS = wp(2651, 3213, 0)
local CAGE_MACHINE = { id.Loc.TOL_CAGE_BROKEN, id.Loc.TOL_CAGE_MULTI }
local CAGE_MACHINE_POS = wp(2648, 3217, 3)

local EFFIGY_IDS = { EFFIGY, id.NPC.TOL_NPC_EFERGY01_MULTI }
local HOMUNCULUS_IDS = { id.NPC.TOL_HOMONCULUS_CAGE_BROKEN, id.NPC.TOL_HOMONCULUS }
local HOMUNCULUS_TOP_POS = wp(2648, 3217, 3)
local HOMUNCULUS_BASEMENT = id.NPC.TOL_HOMONCULUS_NOCAGE
local HOMUNCULUS_BASEMENT_POS = wp(3038, 4395, 0)
local TRAPDOOR_POS = wp(2647, 3213, 0)

-- The logical answer to each Homunculus question.
local LOGIC_ANSWERS = {
  "logs and a tinderbox",
  "ignition of gas",
  "Fletching, Crafting",
  "Bury them",
  "Run, run as fast",
  "nutrients will help",
  "rune stone to an altar",
  "Use your brain",
  "simple case of combining",
  "Coincidence",
  "Mining followed by Smithing",
  "sun is not actually there",
  "Everything has a reason",
  "Logic.",
}

-- Quest definition and setup entry points.
---@class TowerOfLife: QuestHelper
local TowerOfLife = QuestHelper:new("Tower of Life", "TOWER_OF_LIFE")

-- Pressure, pipe, and cage floor zones used for arrival checks.
function TowerOfLife:setupZones()
  self.pressureFloor = Coords.Zone:new(wp(2638, 3208, 1), wp(2660, 3228, 1))
  self.pipeFloor = Coords.Zone:new(wp(2638, 3208, 2), wp(2660, 3228, 2))
  self.cageFloor = Coords.Zone:new(wp(2638, 3208, 3), wp(2660, 3228, 3))
  self.dungeon = Coords.Zone:new(wp(3008, 4352, 0), wp(3071, 4479, 0))
end

-- Item, outfit, and machine requirements.
function TowerOfLife:setupRequirements()
  -- Beer needed for The Guns' builder shirt.
  self.beer = ItemRequirement:new("Beer", id.Obj.BEER):setTooltip("Sold at the Poison Arrow pub in East Ardougne.")
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.saw = ItemRequirement:new("Saw", { id.Obj.POH_SAW, id.Obj.EYEGLO_CRYSTAL_SAW }):includeToolBelt("TOOLBELT_SAW")

  -- Each outfit piece: owned anywhere, and worn.
  local function outfitPiece(name, objId)
    local piece = ItemRequirement:new(name, objId)
    return piece:copy():alsoCheckBank(), piece:setHighlightInInventory():equipped()
  end
  self.hardHat, self.wornHardHat = outfitPiece("Hard hat", id.Obj.TOL_PLAYER_CONSTRUCTION_HARDHAT)
  self.shirt, self.wornShirt = outfitPiece("Builder's shirt", id.Obj.TOL_PLAYER_CONSTRUCTION_SHIRT)
  self.boots, self.wornBoots = outfitPiece("Builder's boots", id.Obj.TOL_PLAYER_CONSTRUCTION_BOOTS)
  self.trousers, self.wornTrousers = outfitPiece("Builder's trousers", id.Obj.TOL_PLAYER_CONSTRUCTION_TROUSERS)
  self.outfitSlots = FreeSlotsRequirement:new({ self.hardHat, self.shirt, self.boots, self.trousers })

  -- Must talk to No fingers before pickpocketing the boots.
  self.noFingersAsked = VarRequirement:new("TOL_NOFINGERS_ASKED", 1, "==", "VarPlayer", "Asked 'No fingers' about the boots")

  -- Pressure machine parts collected from the exact crates.
  self.metalSheet = ItemRequirement:new("Metal sheet", id.Obj.TOL_METAL_SHEET, 3)
  self.pressureBall = ItemRequirement:new("Coloured ball", id.Obj.TOL_PRESSURE_BALL, 4)
  self.valveWheel = ItemRequirement:new("Valve wheel", id.Obj.TOL_WHEEL, 4)

  -- Pipe puzzle materials collected from the exact crates.
  self.pipeItem = ItemRequirement:new("Pipe", id.Obj.TOL_PIPE, 4)
  self.pipeRing = ItemRequirement:new("Pipe ring", id.Obj.TOL_RING, 5)
  self.rivets = ItemRequirement:new("Rivets", id.Obj.TOL_RIVETS, 6)

  -- Cage materials collected from the exact crates.
  self.metalBar = ItemRequirement:new("Metal bar", id.Obj.TOL_BAR, 5)
  self.bindingFluid = ItemRequirement:new("Binding fluid", id.Obj.TOL_GLUE, 4)

  -- Room for the parts still to collect.
  self.pressureSlots = FreeSlotsRequirement:new({ self.metalSheet, self.pressureBall, self.valveWheel })
  self.pipeSlots = FreeSlotsRequirement:new({ self.pipeItem, self.pipeRing, self.rivets })
  self.cageSlots = FreeSlotsRequirement:new({ self.metalBar, self.bindingFluid })

  -- Pressure, pipe, and cage interface and floor detection requirements.
  self.pressureUiOpen = WidgetRequirement:new("static", id.Component.TOL_PRESSURE_MACHINE__CONTENT_LAYER, true, false)
  self.onPressureFloor = ZoneRequirement:new(self.pressureFloor)
  self.pipeUiOpen = WidgetRequirement:new("static", id.Component.TOL_PIPE_MACHINE__TOL_PIPE_MACHINE01, true, false)
  self.onPipeFloor = ZoneRequirement:new(self.pipeFloor)
  self.cageUiOpen = WidgetRequirement:new("static", id.Component.TOL_CAGE_PUZZLE__LAYER_1, true, false)
  self.onCageFloor = ZoneRequirement:new(self.cageFloor)
  self.inDungeon = ZoneRequirement:new(self.dungeon)
  self.trapdoorOpen = VarRequirement:new("TOL_TRAPDOOR_OPEN", 1)

  -- Pressure machine solved flags and lever states.
  self.pressureSolved1 = VarRequirement:new("TOL_PRES_SOLVED1", 1)
  self.pressureSolved2 = VarRequirement:new("TOL_PRES_SOLVED2", 1)
  self.pressureSolved3 = VarRequirement:new("TOL_PRES_SOLVED3", 1)
  self.pressureSolved4 = VarRequirement:new("TOL_PRES_SOLVED4", 1)
  self.pressureLever1Pulled = VarRequirement:new("TOL_LEVER1", 1)
  self.pressureLever2Pulled = VarRequirement:new("TOL_LEVER2", 1)
  self.pressureLever1Up = VarRequirement:new("TOL_LEVER1", 0)
  self.pressureLever2Up = VarRequirement:new("TOL_LEVER2", 0)

  -- Requirements shown by the quest helper.
  self.itemReqs = { self.beer, self.hammer, self.saw }
  self.skillReqs = { SkillRequirement:new(SkillType.CONSTRUCTION, 10, false) }
end

-- Quest steps, highlights, and puzzle logic.
function TowerOfLife:setupSteps()
  -- Getting started: talk to Effigy and Bonafido.
  self.talkToEffigy = NpcStep:exact(self, "Talk to Effigy outside the Tower of Life, south of East Ardougne.", EFFIGY, EFFIGY_POS)
    :addDialogStep("Sure, why not.", "Accept Quest")
    :addTele()

  self.talkToBonafido = NpcStep:exact(self, "Talk to Bonafido, lying north of the tower entrance.", BONAFIDO, BONAFIDO_POS)

  -- Builder's outfit pieces from the striking builders.
  self.getHardHat = NpcStep
    :exact(self, "Talk to 'Black-eye' and answer his questions for the builder's hard hat.", BLACK_EYE, BLACK_EYE_POS)
    :addDialogStep("Three", "Torn curtains", "10 clay pieces")

  self.getShirt =
    NpcStep:exact(self, "Talk to 'The Guns' with a beer in your backpack to get the builder's shirt.", THE_GUNS, THE_GUNS_POS, self.beer)

  self.talkToNoFingers = NpcStep:exact(self, "Talk to 'No fingers' about the builder's boots.", NO_FINGERS, NO_FINGERS_POS)

  self.pickpocketBoots =
    NpcStep:exact(self, "Pickpocket 'No fingers' for the builder's boots. It may take a few attempts.", NO_FINGERS, NO_FINGERS_POS)
      :setRightClick(true)

  self.getBoots = ConditionalStep:new(self, self.pickpocketBoots, "Get the builder's boots.")
    :addStep(Logic.NOT(self.noFingersAsked), self.talkToNoFingers)

  -- Trousers from the plants around the tower.
  self.getTrousers = LocStep:new(
    self,
    "Search the plants around the tower for the builder's trousers. Start with the ones south-east of it.",
    id.Loc.TOL_PLANT4,
    TROUSERS_POS
  ):allowMultipleHighlights(true)

  -- Wear the outfit and answer Bonafido to enter.
  self.talkToBonafidoInDisguise = NpcStep
    :exact(self, "Wear the builder's outfit and talk to Bonafido to enter the tower.", BONAFIDO, BONAFIDO_POS)
    :addRequirements({ self.wornHardHat, self.wornShirt, self.wornBoots, self.wornTrousers })
    :addDialogStep("Tea", "Whistle for attention", "Your legs are getting a bit cold", "Carry on, it'll fix itself")

  self.getBuilderOutfit = ConditionalStep:new(self, self.talkToBonafidoInDisguise, "Get the builder's outfit.")
    :addStep(Logic.NOT(self.hardHat), self.getHardHat)
    :addStep(Logic.NOT(self.shirt), self.getShirt)
    :addStep(Logic.NOT(self.boots), self.getBoots)
    :addStep(Logic.NOT(self.trousers), self.getTrousers)

  self.enterTower = LocStep:new(self, "Enter the Tower of Life.", TOWER_DOOR, TOWER_DOOR_POS)

  local floors = { self.onPressureFloor, self.onPipeFloor, self.onCageFloor }

  -- The way to a floor from any other, then the step there.
  local function onFloor(level, step, title)
    local route = ConditionalStep:new(self, step, title)
    for floor, standing in ipairs(floors) do
      local way = floor > level and DOWN[floor] or UP[floor]
      if floor ~= level then route:addStep(standing, LocStep:new(self, way.text, way.loc, way.pos)) end
    end
    if level > 0 then route:addStep(Logic.NOT(floors[level]), LocStep:new(self, UP[0].text, UP[0].loc, UP[0].pos)) end
    return route
  end

  local function crateStep(item, slots, qty, crate, pos, label)
    local wanted = qty .. " " .. label
    local search = PuzzleWrapperStep:new(
      self,
      LocStep:new(self, "Search the highlighted crate for " .. wanted .. ".", crate, pos, item, slots),
      DetailedStep:new(
        self,
        "Search the ground-floor crates for " .. wanted .. ". Enable puzzle solvers for the exact crate.",
        CRATE_HINT_POS,
        item,
        slots
      )
    )
    return onFloor(0, search, "Search the ground-floor crates for " .. wanted .. ".")
  end

  -- Collect the three pressure machine part types.
  self.getMetalSheets = crateStep(self.metalSheet, self.pressureSlots, 3, METAL_SHEET_CRATE, METAL_SHEET_CRATE_POS, "metal sheets")
  self.getColouredBalls =
    crateStep(self.pressureBall, self.pressureSlots, 4, COLOURED_BALL_CRATE, COLOURED_BALL_CRATE_POS, "coloured balls")
  self.getValveWheels = crateStep(self.valveWheel, self.pressureSlots, 4, VALVE_WHEEL_CRATE, VALVE_WHEEL_CRATE_POS, "valve wheels")

  -- Repair and open the pressure machine interface.
  local fixPressure =
    LocStep:new(self, "Fix the pressure machine on the first floor.", PRESSURE_MACHINE, PRESSURE_MACHINE_POS, self.hammer, self.saw)
      :addDialogStep("Yes")
  self.fixPressureMachine = onFloor(1, fixPressure, "Fix the pressure machine on the first floor.")

  self.openPressureMachine = LocStep:new(self, "Open the pressure machine.", PRESSURE_MACHINE, PRESSURE_MACHINE_POS)

  -- Build a widget step that highlights one control.
  local function pressureControl(text, component)
    return WidgetStep:new(self, text, { id.Component.TOL_PRESSURE_MACHINE__BESPOKE_WINDOW, component })
  end

  -- Helpers for reading pressure wheel water levels.
  local function pressureLevel(n, value, comparator) return VarRequirement:new("TOL_PRES" .. n .. "_LEVEL", value, comparator) end

  -- Pressure puzzle guard requirements and water level thresholds.
  local unsolved1 = Logic.NOT(self.pressureSolved1)
  local unsolved2 = Logic.NOT(self.pressureSolved2)
  local unsolved3 = Logic.NOT(self.pressureSolved3)
  local unsolved4 = Logic.NOT(self.pressureSolved4)

  local pres3BelowLeak = pressureLevel(3, 3, "<")
  local pres3AtLeak = pressureLevel(3, 3, ">=")
  local pres4BelowLeak = pressureLevel(4, 4, "<")
  local pres4AtLeak = pressureLevel(4, 4, ">=")
  local pres1NotFull = pressureLevel(1, 5, "<")
  local pres2NotFull = pressureLevel(2, 5, "<")
  local pres3NotFull = pressureLevel(3, 5, "<")
  local pres4NotFull = pressureLevel(4, 5, "<")
  local pres2Full = pressureLevel(2, 5, ">=")
  local pres3Full = pressureLevel(3, 5, ">=")
  local pres4Full = pressureLevel(4, 5, ">=")

  -- Repair wheel holes in wiki order, gated by lever states.
  self.pressureWheel1Lever1Up = pressureControl("Pull the left lever up to free wheel 1.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER01_1)
  self.pressureWheel1Lever2Down =
    pressureControl("Pull the right lever down to free wheel 1.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER02)
  self.pressureWheel1Left =
    pressureControl("Turn wheel 1 left until the ball plugs the hole.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_LEFT01)

  self.pressureWheel2Lever1Down =
    pressureControl("Pull the left lever down to free wheel 2.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER01)
  self.pressureWheel2Lever2Up =
    pressureControl("Pull the right lever up to free wheel 2.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER02_1)
  self.pressureWheel2Left =
    pressureControl("Turn wheel 2 left until the ball plugs the hole.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_LEFT02)

  self.pressureWheel3Lever1Down =
    pressureControl("Pull the left lever down to free wheel 3.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER01)
  self.pressureWheel3Lever2Up =
    pressureControl("Pull the right lever up to free wheel 3.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER02_1)
  self.pressureWheel3Right =
    pressureControl("Turn wheel 3 right until water leaks.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_RIGHT03)
  self.pressureWheel3Left =
    pressureControl("Turn wheel 3 left until the ball plugs the hole.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_LEFT03)

  self.pressureWheel4Lever2Down =
    pressureControl("Pull the right lever down to free wheel 4.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER02)
  self.pressureWheel4Right =
    pressureControl("Turn wheel 4 right until water leaks.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_RIGHT04)
  self.pressureWheel4Left =
    pressureControl("Turn wheel 4 left until the ball plugs the hole.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_LEFT04)

  -- Fill steps once every ball is in its hole.
  self.pressureFillWheel4 =
    pressureControl("Turn wheel 4 right until its water level reaches the top.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_RIGHT04)
  self.pressureFillLever2UpFor3 =
    pressureControl("Pull the right lever up to free wheel 3.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER02_1)
  self.pressureFillWheel3 =
    pressureControl("Turn wheel 3 right until its water level reaches the top.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_RIGHT03)
  self.pressureFillLever2UpFor2 =
    pressureControl("Pull the right lever up to free wheel 2.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER02_1)
  self.pressureFillWheel2 =
    pressureControl("Turn wheel 2 right until its water level reaches the top.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_RIGHT02)
  self.pressureFillLever1Up = pressureControl("Pull the left lever up to free wheel 1.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER01_1)
  self.pressureFillLever2Down =
    pressureControl("Pull the right lever down to free wheel 1.", id.Component.TOL_PRESSURE_MACHINE__TOL_LEVER02)
  self.pressureFillWheel1 =
    pressureControl("Turn wheel 1 right until its water level reaches the top.", id.Component.TOL_PRESSURE_MACHINE__TOL_VALVE_TURN_RIGHT01)

  -- Choose the next pressure action from live varbits.
  self.pressurePuzzleSolution = ConditionalStep
    :new(self, self.pressureFillWheel1, "Solve the pressure machine.")
    -- Wheel 1: right lever down and left lever up.
    :addStep(
      Logic.AND(unsolved1, self.pressureLever1Pulled),
      self.pressureWheel1Lever1Up
    )
    :addStep(Logic.AND(unsolved1, self.pressureLever1Up, self.pressureLever2Up), self.pressureWheel1Lever2Down)
    :addStep(Logic.AND(unsolved1, self.pressureLever1Up, self.pressureLever2Pulled), self.pressureWheel1Left)
    -- Wheel 2: left lever down and right lever up.
    :addStep(Logic.AND(unsolved2, self.pressureLever1Up), self.pressureWheel2Lever1Down)
    :addStep(Logic.AND(unsolved2, self.pressureLever1Pulled, self.pressureLever2Pulled), self.pressureWheel2Lever2Up)
    :addStep(Logic.AND(unsolved2, self.pressureLever1Pulled, self.pressureLever2Up), self.pressureWheel2Left)
    -- Wheel 3 uses the same lever setting as wheel 2.
    :addStep(
      Logic.AND(self.pressureSolved2, unsolved3, self.pressureLever1Up),
      self.pressureWheel3Lever1Down
    )
    :addStep(Logic.AND(self.pressureSolved2, unsolved3, self.pressureLever1Pulled, self.pressureLever2Pulled), self.pressureWheel3Lever2Up)
    :addStep(
      Logic.AND(self.pressureSolved2, unsolved3, self.pressureLever1Pulled, self.pressureLever2Up, pres3BelowLeak),
      self.pressureWheel3Right
    )
    :addStep(
      Logic.AND(self.pressureSolved2, unsolved3, self.pressureLever1Pulled, self.pressureLever2Up, pres3AtLeak),
      self.pressureWheel3Left
    )
    -- Wheel 4: pull the right lever down.
    :addStep(
      Logic.AND(self.pressureSolved3, unsolved4, self.pressureLever2Up),
      self.pressureWheel4Lever2Down
    )
    :addStep(Logic.AND(self.pressureSolved3, unsolved4, self.pressureLever2Pulled, pres4BelowLeak), self.pressureWheel4Right)
    :addStep(Logic.AND(self.pressureSolved3, unsolved4, self.pressureLever2Pulled, pres4AtLeak), self.pressureWheel4Left)
    -- Fill wheel 4, then wheels 3 and 2, then wheel 1.
    :addStep(
      Logic.AND(self.pressureSolved4, pres4NotFull, self.pressureLever2Up),
      self.pressureFillLever2Down
    )
    :addStep(Logic.AND(self.pressureSolved4, pres4NotFull, self.pressureLever2Pulled), self.pressureFillWheel4)
    :addStep(Logic.AND(pres4Full, pres3NotFull, self.pressureLever2Pulled), self.pressureFillLever2UpFor3)
    :addStep(Logic.AND(pres4Full, pres3NotFull, self.pressureLever2Up), self.pressureFillWheel3)
    :addStep(Logic.AND(pres4Full, pres3Full, pres2NotFull, self.pressureLever2Pulled), self.pressureFillLever2UpFor2)
    :addStep(Logic.AND(pres4Full, pres3Full, pres2NotFull, self.pressureLever2Up), self.pressureFillWheel2)
    :addStep(Logic.AND(pres4Full, pres3Full, pres2Full, pres1NotFull, self.pressureLever1Pulled), self.pressureFillLever1Up)
    :addStep(
      Logic.AND(pres4Full, pres3Full, pres2Full, pres1NotFull, self.pressureLever1Up, self.pressureLever2Up),
      self.pressureFillLever2Down
    )

  -- Hide the exact valve sequence when puzzle solvers are disabled.
  self.pressurePuzzle = PuzzleWrapperStep:new(
    self,
    self.pressurePuzzleSolution,
    "Use the levers and valves to plug every leak, then fill all four pipes. Enable puzzle solvers for exact steps."
  )

  -- Open the machine or show the pressure puzzle.
  self.solvePressure = onFloor(
    1,
    ConditionalStep:new(self, self.openPressureMachine):addStep(self.pressureUiOpen, self.pressurePuzzle),
    "Solve the pressure machine."
  )

  -- Full pressure stage from parts collection to finish.
  self.pressureStage = ConditionalStep:new(self, self.fixPressureMachine, "Repair the pressure machine.")
    :addStep(VarRequirement:new("TOL_PRES_PROG", 1), self.solvePressure)
    :addStep(Logic.NOT(self.metalSheet), self.getMetalSheets)
    :addStep(Logic.NOT(self.pressureBall), self.getColouredBalls)
    :addStep(Logic.NOT(self.valveWheel), self.getValveWheels)

  -- Pipe machine material collection and puzzle steps.
  self.getPipes = crateStep(self.pipeItem, self.pipeSlots, 4, PIPE_CRATE, PIPE_CRATE_POS, "pipes")
  self.getPipeRings = crateStep(self.pipeRing, self.pipeSlots, 5, PIPE_RING_CRATE, PIPE_RING_CRATE_POS, "pipe rings")
  self.getRivets = crateStep(self.rivets, self.pipeSlots, 6, RIVET_CRATE, RIVET_CRATE_POS, "rivets")

  local fixPipes = LocStep:new(self, "Fix the pipe machine on the second floor.", PIPE_MACHINE, PIPE_MACHINE_POS, self.hammer, self.saw)
    :addDialogStep("Yes")
  self.fixPipeMachine = onFloor(2, fixPipes, "Fix the pipe machine on the second floor.")

  self.openPipeMachine = LocStep:new(self, "Open the pipe machine.", PIPE_MACHINE, PIPE_MACHINE_POS)

  self.pipePuzzleSolution = PipePuzzleStep:new(self)
  self.pipePuzzle = PuzzleWrapperStep:new(
    self,
    self.pipePuzzleSolution,
    "Select each pipe, move it into place with the arrows, and rotate the large pipe. Enable puzzle solvers for exact moves."
  )

  self.solvePipe =
    onFloor(2, ConditionalStep:new(self, self.openPipeMachine):addStep(self.pipeUiOpen, self.pipePuzzle), "Solve the pipe puzzle.")

  self.pipeStage = ConditionalStep:new(self, self.fixPipeMachine, "Repair the pipe machine.")
    :addStep(VarRequirement:new("TOL_PIPE_PROG", 1), self.solvePipe)
    :addStep(Logic.NOT(self.pipeItem), self.getPipes)
    :addStep(Logic.NOT(self.pipeRing), self.getPipeRings)
    :addStep(Logic.NOT(self.rivets), self.getRivets)

  -- Cage machine material collection and puzzle steps.
  self.getMetalBars = crateStep(self.metalBar, self.cageSlots, 5, BAR_CRATE, BAR_CRATE_POS, "metal bars")
  self.getBindingFluid = crateStep(self.bindingFluid, self.cageSlots, 4, GLUE_CRATE, GLUE_CRATE_POS, "binding fluid")

  local fixCage = LocStep:new(self, "Fix the cage on the top floor.", CAGE_MACHINE, CAGE_MACHINE_POS, self.hammer, self.saw)
    :addDialogStep("Yes")
  self.fixCageMachine = onFloor(3, fixCage, "Fix the cage on the top floor.")

  self.openCageMachine = LocStep:new(self, "Open the cage.", CAGE_MACHINE, CAGE_MACHINE_POS)

  self.cagePuzzleSolution = CagePuzzleStep:new(self)
  self.cagePuzzle = PuzzleWrapperStep:new(
    self,
    self.cagePuzzleSolution,
    "Use the Horizontal/Vertical buttons, increase the bar length, then place it. Turn the cage after each side."
  )

  self.solveCage =
    onFloor(3, ConditionalStep:new(self, self.openCageMachine):addStep(self.cageUiOpen, self.cagePuzzle), "Solve the cage puzzle.")

  -- Effigy and Homunculus steps.
  local function effigyOutside(words) return onFloor(0, NpcStep:exact(self, words, EFFIGY_IDS, EFFIGY_POS), words) end

  self.tellEffigyItWorks = effigyOutside("Tell Effigy outside that the tower is working.")

  self.climbToTop = onFloor(
    2,
    LocStep:new(self, "Climb the ladder to the top floor and watch the cutscene.", UP[2].loc, UP[2].pos),
    "Climb to the top of the tower."
  )
  self.talkToEffigyAfterCutscene = effigyOutside("Talk to Effigy outside about the Homunculus.")

  local homunculus = NpcStep:exact(self, "Talk to the Homunculus at the top of the tower.", HOMUNCULUS_IDS, HOMUNCULUS_TOP_POS)
  self.talkToHomunculus = onFloor(3, homunculus, "Talk to the Homunculus.")

  -- the wiki's logic answers, either side works
  local align = PuzzleWrapperStep:new(
    self,
    NpcStep:exact(self, "Talk to the Homunculus and give the logical answer each time.", HOMUNCULUS_IDS, HOMUNCULUS_TOP_POS)
      :setDialogSteps(LOGIC_ANSWERS),
    NpcStep:exact(
      self,
      "Talk to the Homunculus and push his mind all the way to magic or all the way to logic. Either works.",
      HOMUNCULUS_IDS,
      HOMUNCULUS_TOP_POS
    )
  )
  self.alignHomunculus = onFloor(3, align, "Answer the Homunculus.")

  self.talkToEffigyAfterAlignment = effigyOutside("Return to Effigy outside one last time.")

  self.openTrapdoor =
    LocStep:new(self, "Open the trapdoor in the tower's south wall.", { id.Loc.TOL_TRAPDOOR01, id.Loc.TOL_TRAPDOOR_MULTI }, TRAPDOOR_POS)
  self.climbDownTrapdoor = LocStep:new(
    self,
    "Climb down the trapdoor to the basement.",
    { id.Loc.TOL_TRAPDOOR01, id.Loc.TOL_TRAPDOOR_OPEN, id.Loc.TOL_TRAPDOOR_MULTI },
    TRAPDOOR_POS
  )
  self.homunculusBasement = NpcStep:exact(self, "Talk to the Homunculus in the basement.", HOMUNCULUS_BASEMENT, HOMUNCULUS_BASEMENT_POS)
  self.goToBasement = ConditionalStep:new(self, self.homunculusBasement, "Talk to the Homunculus in the basement.")
    :addStep(Logic.AND(Logic.NOT(self.inDungeon), Logic.NOT(self.trapdoorOpen)), self.openTrapdoor)
    :addStep(Logic.NOT(self.inDungeon), self.climbDownTrapdoor)

  self.cageStage = ConditionalStep:new(self, self.fixCageMachine, "Repair the cage.")
    :addStep(VarRequirement:new("TOL_CAGE_STATE", 1), self.tellEffigyItWorks)
    :addStep(VarRequirement:new("TOL_CAGE_PROG", 2), self.tellEffigyItWorks)
    :addStep(VarRequirement:new("TOL_CAGE_PROG", 1), self.solveCage)
    :addStep(Logic.NOT(self.metalBar), self.getMetalBars)
    :addStep(Logic.NOT(self.bindingFluid), self.getBindingFluid)

  -- Tower repair stage: pressure, then pipe, then cage.
  self.towerRepair = ConditionalStep:new(self, self.pressureStage, "Repair the tower.")
    :addStep(Logic.AND(VarRequirement:new("TOL_PRES_PROG", 2), VarRequirement:new("TOL_PIPE_PROG", 2)), self.cageStage)
    :addStep(VarRequirement:new("TOL_PRES_PROG", 2), self.pipeStage)
end

-- Map quest progression stages to their active step.
function TowerOfLife:loadSteps()
  local steps = {}
  steps[0] = self.talkToEffigy
  steps[2] = self.talkToBonafido
  steps[4] = self.getBuilderOutfit
  steps[6] = self.enterTower
  steps[8] = self.towerRepair
  steps[10] = self.climbToTop
  steps[11] = self.talkToEffigyAfterCutscene
  steps[12] = self.talkToHomunculus
  steps[14] = self.alignHomunculus
  steps[16] = self.talkToEffigyAfterAlignment
  steps[17] = self.goToBasement
  return steps
end

-- Quest metadata: combat, items, and skill requirements.
function TowerOfLife:getCombatRequirements() return {} end

function TowerOfLife:getRequiredItems() return self.itemReqs end

function TowerOfLife:getSkillRequirements() return self.skillReqs end

-- Sidebar sections grouping all quest steps.
function TowerOfLife:getSections()
  return {
    Section:new("Getting started", { self.talkToEffigy, self.talkToBonafido }),
    Section:new("Builder's outfit", {
      self.getHardHat,
      self.getShirt,
      self.talkToNoFingers,
      self.pickpocketBoots,
      self.getTrousers,
    }, { self.outfitSlots }),
    Section:new("Gaining entry", { self.talkToBonafidoInDisguise, self.enterTower }),
    Section:new("Pressure machine parts", { self.getMetalSheets, self.getColouredBalls, self.getValveWheels }, { self.pressureSlots }),
    Section:new("Pressure machine", { self.fixPressureMachine, self.solvePressure }),
    Section:new("Pipe machine parts", { self.getPipes, self.getPipeRings, self.getRivets }, { self.pipeSlots }),
    Section:new("Pipe machine", { self.fixPipeMachine, self.solvePipe }),
    Section:new("Cage machine parts", { self.getMetalBars, self.getBindingFluid }, { self.cageSlots }),
    Section:new("Cage machine", { self.fixCageMachine, self.solveCage }),
    Section:new("The Homunculus", {
      self.tellEffigyItWorks,
      self.climbToTop,
      self.talkToEffigyAfterCutscene,
      self.talkToHomunculus,
      self.alignHomunculus,
      self.talkToEffigyAfterAlignment,
      self.goToBasement,
    }),
  }
end

-- Quest rewards shown in the helper.
function TowerOfLife:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.CONSTRUCTION, 1000),
    Reward:experience(SkillType.CRAFTING, 500),
    Reward:experience(SkillType.THIEVING, 500),
    Reward:new("Builder's costume"),
    Reward:new("Access to Creature Creation"),
  }
end

return TowerOfLife
