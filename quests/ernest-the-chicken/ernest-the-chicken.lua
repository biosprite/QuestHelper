local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local C = CoordGrid.new

---@class ErnestTheChicken: QuestHelper
local ErnestTheChicken = QuestHelper:new("Ernest the Chicken", "ERNEST_THE_CHICKEN")

function ErnestTheChicken:setupRequirements()
  self.poison = ItemRequirement:new("Poison", id.Obj.POISON)
  self.poisonedFishFood = ItemRequirement:new("Poisoned fish food", id.Obj.POISONED_FISH_FOOD)
  self.fishFood = ItemRequirement:new("Fish food", id.Obj.FISH_FOOD)
  self.pressureGauge = ItemRequirement:new("Pressure Gauge", id.Obj.PRESSURE_GAUGE)
  self.key = ItemRequirement:new("Grimy key", id.Obj.CLOSET_KEY)
  self.rubberTube = ItemRequirement:new("Rubber Tube", id.Obj.RUBBER_TUBE)
  self.oilCan = ItemRequirement:new("Oil can", id.Obj.OIL_CAN)

  self.inManor = ZoneRequirement:new(self.manorZone)
  self.inManorLvl1 = ZoneRequirement:new(self.manorZoneLvl1)
  self.inKitchen = ZoneRequirement:new(self.kitchen)
  self.nearFountain = ZoneRequirement:new(self.fountainArea)
  self.inCandleRoom = ZoneRequirement:new(self.candleRoom)
  self.inPuzzleRoom = ZoneRequirement:new(self.puzzleRoom)
  self.inProfRoom = ZoneRequirement:new(self.profRoom)

  self.levers = {}
  for _, x in ipairs({ "A", "B", "C", "D", "E", "F" }) do
    self.levers[x] = VarRequirement:new("ERNESTLEVER_" .. x, 1)
  end
end

function ErnestTheChicken:setupZones()
  self.manorZone = Coords.Zone:new(C(0, 48, 52, 54, 26), C(0, 48, 52, 18, 46))
  self.manorZoneLvl1 = Coords.Zone:new(C(1, 48, 52, 54, 26), C(1, 48, 52, 18, 46))
  self.kitchen = Coords.Zone:new(C(1, 48, 52, 35, 34), C(1, 48, 52, 38, 26))
  self.fountainArea = Coords.Zone:new(C(0, 48, 52, 13, 11), C(0, 48, 52, 20, 3))
  self.candleRoom = Coords.Zone:new(C(0, 48, 52, 18, 35), C(0, 48, 52, 24, 26))
  self.puzzleRoom = Coords.Zone:new(C(0, 48, 152, 46, 15), C(0, 48, 152, 12, 42))
  self.profRoom = Coords.Zone:new(C(2, 48, 52, 40, 42), C(2, 48, 52, 32, 34))
end

function ErnestTheChicken:setupSteps()
  self.step0 = NpcStep:new(self, "Talk to Veronica located just inside the gate to Draynor Manor.", id.NPC.VERONICA, C(0, 48, 52, 37, 4))

  self.enterManor = LocStep:new(
    self,
    "Enter the Manor.",
    { id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_DOOR_CLOSED, id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_DOOR_MIRROR_CLOSED },
    C(0, 48, 52, 36, 25)
  ):addDialogStep("Yes")
  self.goUpGroundFloor = LocStep:new(self, "Go up the stairs to the first floor.", id.Loc.FAI_DRAYNOR_GRAND_STAIRS, C(0, 48, 52, 36, 33))
  self.pickupFishFood = ObjStep:new(self, "Pick up the fish food from the table in the southern room.", id.Obj.FISH_FOOD)

  self.takeFishFood =
    ConditionalStep:new(self, self.goUpGroundFloor, "Go up to the first floor and take the fish food from the table in southern room.")
  self.takeFishFood:addStep(self.inManorLvl1, self.pickupFishFood)

  self.goDownGroundFloor = LocStep:new(self, "Go back down the staircase.", id.Loc.FAI_DRAYNOR_GRAND_STAIRS_TOP)
  self.pickupPoison = ObjStep:new(self, "Pick up the poison in the room south of the ktichen.", id.Obj.POISON, C(0, 48, 52, 28, 36))

  self.takePoison = ConditionalStep:new(
    self,
    self.goDownGroundFloor,
    "Go back down to the ground floor and take the poison from the room south of the kitchen."
  )
  self.takePoison:addStep(self.inManor, self.pickupPoison)

  self.makePoisonedFood = DetailedStep:new(self, "Use the poison on the fish food.")
    :addRequirements({ self.fishFood:setHighlightInInventory(), self.poison:setHighlightInInventory() })

  self.exitManor = LocStep:new(
    self,
    "Exit manor through the eastern-most room, or by teleporting to Draynor lodestone.",
    id.Loc.FAI_DRAYNOR_EXTERIOR_WALL_KITCHEN_DOOR_CLOSED,
    C(0, 48, 52, 17, 7)
  )
  self.usePoisonFountain = LocStep:new(
    self,
    "Use the poisoned fish food on the fountain in the southwest corner of the yard.",
    id.Loc.HAUNTEDFOUNTAIN,
    C(0, 48, 52, 17, 7)
  ):addRequirements(self.poisonedFishFood:setHighlightInInventory())

  self.poisonFountain = ConditionalStep:new(self, self.usePoisonFountain)
  self.poisonFountain:addStep(self.inManor, self.exitManor)
  self.searchFountain = LocStep:new(self, "Search the fountain for the pressure gauge.", id.Loc.HAUNTEDFOUNTAIN, C(0, 48, 52, 17, 7))

  self.getKey = LocStep:new(
    self,
    "Walk north along the west side and search the compost heap for a key.",
    id.Loc.HAUNTEDCOMPOSTHEAP,
    C(0, 48, 52, 14, 32)
  )

  self.getRubber = ConditionalStep:new(
    self,
    self.enterManor:copy(),
    "Go back inside the manor, enter the small room behind the staircase and take the rubber tube."
  )
  self.getRubber:addStep(
    self.inManor,
    ObjStep:new(self, "Enter the small room behind the staircase and pick up the rubber tube.", id.Obj.RUBBER_TUBE, C(0, 48, 52, 40, 40))
  )

  local reenter = self.enterManor:copy()
  self.searchCandle =
    LocStep
      :new(self, "Search the candle sconce in the room west of the manor entrance.", id.Loc.FAI_DRAYNOR_CANDLE_LEVER, C(0, 48, 52, 25, 32))
      :addSubSteps(reenter)
  self.goDownPuzzleroom = LocStep:new(self, "Climb down the trap door ladder.", id.Loc.PUZZLE_LADDER_TOP)

  self.getOil = ConditionalStep:new(self, self.searchCandle)
  self.getOil:addStep(Logic.NOT(self.inManor), reenter)
  self.getOil:addStep(self.inCandleRoom, self.goDownPuzzleroom)

  -- PUZZLE
  ---------------

  self.puzzleSteps = {}

  local function leverLoc(x, dir) return id.Loc["ERNEST_LEVER_" .. x .. "_" .. (dir == "up" and "DOWN" or "UP")] end

  -- up: these must be up
  -- free: doesn't matter
  -- all others assumed down
  local function leverState(up, free)
    local upSet, freeSet, reqs = {}, {}, {}
    for _, x in ipairs(up) do
      upSet[x] = true
    end
    for _, x in ipairs(free or {}) do
      freeSet[x] = true
    end

    for _, x in ipairs({ "A", "B", "C", "D", "E", "F" }) do
      if upSet[x] then
        reqs[#reqs + 1] = self.levers[x]
      elseif not freeSet[x] then
        reqs[#reqs + 1] = Logic.NOT(self.levers[x])
      end
    end
    return Logic.AND(table.unpack(reqs))
  end

  local phases = {
    {
      text = "If you mess up throughout the puzzle, you can reset the puzzle by leaving and re-entering the basement. Pull levers A and B up. ",
      pull = { { "A", "up" }, { "B", "up" } },
      up = {},
      free = { "A", "B" },
    },
    { text = "Pull lever D up.", pull = { { "D", "up" } }, up = { "A", "B" } },
    {
      text = "Pull levers A and B back down.",
      pull = { { "A", "down" }, { "B", "down" } },
      up = { "D" },
      free = { "A", "B" },
    },
    {
      text = "Pull levers E and F up.",
      pull = { { "E", "up" }, { "F", "up" } },
      up = { "D" },
      free = { "E", "F" },
    },
    { text = "Pull lever C up.", pull = { { "C", "up" } }, up = { "D", "E", "F" } },
    { text = "Pull lever E down.", pull = { { "E", "down" } }, up = { "C", "D", "E", "F" } },
    {
      text = "The door of the oil can is now open. Pick up the oil can.",
      pull = {},
      up = { "C", "D", "F" },
    },
  }

  for i, ph in ipairs(phases) do
    if #ph.pull > 0 then
      local ids = {}
      for _, pl in ipairs(ph.pull) do
        ids[#ids + 1] = leverLoc(pl[1], pl[2])
      end
      ph.step = PuzzleWrapperStep:new(self, LocStep:new(self, ph.text, ids)):withNoHelpHiddenInSidebar(true)
    else
      ph.step = PuzzleWrapperStep:new(self, ObjStep:new(self, ph.text, id.Obj.OIL_CAN))
    end
    self.puzzleSteps[i] = ph.step
  end

  local p = ConditionalStep:new(self, phases[1].step)
  for i = #phases, 1, -1 do
    p:addStep(leverState(phases[i].up, phases[i].free), phases[i].step)
  end

  self.endQuest = ConditionalStep:new(
    self,
    self.goUpGroundFloor:copy(),
    "Exit the basement, pull the lever on the eastern wall, go all the way up to and talk to Professor Oddenstein twice."
  ):addRequirements({ self.pressureGauge, self.rubberTube, self.oilCan })
  self.endQuest:addStep(self.inPuzzleRoom, LocStep:new(self, "Go out the basement.", id.Loc.DI2_LADDER_BASE))
  self.endQuest:addStep(self.inCandleRoom, LocStep:new(self, "Pull the lever.", id.Loc.HAUNTEDLEVERUP))
  self.endQuest:addStep(self.inManorLvl1, LocStep:new(self, "Go up the ladder.", id.Loc.FAI_DRAYNOR_LADDER_BOTTOM))
  self.endQuest:addStep(
    self.inProfRoom,
    NpcStep:new(self, "Talk to Professor Oddenstein twice.", id.NPC.PROFESSOR_ODDENSTEIN)
      :addDialogStep("I'm looking for a guy called Ernest", "Change him back this instant")
  )

  self.doQuest = ConditionalStep:new(self, self.takeFishFood)
  self.doQuest:addStep(Logic.AND(self.pressureGauge, self.rubberTube, self.oilCan), self.endQuest)
  self.doQuest:addStep(Logic.AND(self.pressureGauge, self.rubberTube, self.inPuzzleRoom), p)
  self.doQuest:addStep(Logic.AND(self.pressureGauge, self.rubberTube), self.getOil)
  self.doQuest:addStep(Logic.AND(self.key, self.pressureGauge), self.getRubber)
  self.doQuest:addStep(self.pressureGauge, self.getKey)
  --TODO: we cannot reliably detect if a player used poison on the fountain
  self.doQuest:addStep(Logic.AND(self.nearFountain, Logic.NOT(self.poisonedFishFood)), self.searchFountain)
  self.doQuest:addStep(self.poisonedFishFood, self.poisonFountain)
  self.doQuest:addStep(Logic.NOR(self.inManor, self.inManorLvl1), self.enterManor)
  self.doQuest:addStep(Logic.AND(self.fishFood, self.poison), self.makePoisonedFood)
  self.doQuest:addStep(self.fishFood, self.takePoison)
end

function ErnestTheChicken:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[1] = self.doQuest
  steps[2] = self.doQuest
  return steps
end

function ErnestTheChicken:getCombatRequirements() return { Combat:new("Skeleton", id.NPC.DRAYNOR_SKELETON, 11) } end

function ErnestTheChicken:getRequiredItems() return {} end

function ErnestTheChicken:getSections()
  return {
    Section:new("Getting started", { self.step0 }),
    Section:new("Obtaining the items", {
      self.enterManor,
      self.takeFishFood,
      self.takePoison,
      self.makePoisonedFood,
      self.exitManor,
      self.usePoisonFountain,
      self.searchFountain,
      self.getKey,
      self.getRubber,
      self.searchCandle,
      self.goDownPuzzleroom,
    }),
    Section:new("Puzzle", self.puzzleSteps),
    Section:new("Finishing up", { self.endQuest }),
  }
end

function ErnestTheChicken:getRewards()
  return {
    Reward:questPoints(4),
    Reward:item("Coins", 3000, id.Obj.COINS),
    Reward:item("Eggs", 10, id.Obj.EGG),
    Reward:item("Feathers", 300, id.Obj.FEATHER),
  }
end

return ErnestTheChicken
