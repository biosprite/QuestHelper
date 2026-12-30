local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")

local wp = Coords.worldPoint

local loc = {
  still = { id = id.Loc.RIMM_IMP_FRACTIONALIZING_STILL, loc = wp(2927, 3212, 0) },
}

-- bits of REGICIDE_STILL_SETTINGS, one lit per group: pressure 0-12, heat 13-25, pressure valve 26-28, tar regulator 29-31
local lowPressure = (1 << 6) - (1 << 0)
local greenPressure = (1 << 13) - (1 << 7)
local coldHeat = 1 << 13
local coalHeat = 1 << 19
local hotHeat = (1 << 26) - (1 << 20)
local valveClosed = 1 << 26
local valveTooFar = 1 << 28
local regulatorOpen = 1 << 31

local Still = {}

function Still.setup(self, tarInStill, barrelOfTar, barrel, coal)
  self.stillOpen = WidgetRequirement:new("static", id.Component.REGICIDE_STILL__MAINMODAL_WINDOW, true, false)
  self.stillFinished = VarRequirement:new("REGICIDE_STILL_TOTAL", 26, ">=")
  self.stillLowPressure = VarRequirement:new("REGICIDE_STILL_SETTINGS", lowPressure, "&")
  self.stillGreenPressure = VarRequirement:new("REGICIDE_STILL_SETTINGS", greenPressure, "&")
  self.stillCold = VarRequirement:new("REGICIDE_STILL_SETTINGS", coldHeat, "&")
  self.stillNeedsCoal = VarRequirement:new("REGICIDE_STILL_SETTINGS", coalHeat, "&")
  self.stillWasHot = Logic.ONCEAND(VarRequirement:new("REGICIDE_STILL_SETTINGS", hotHeat, "&"))
  self.stillValveClosed = VarRequirement:new("REGICIDE_STILL_SETTINGS", valveClosed, "&")
  self.stillValveTooFar = VarRequirement:new("REGICIDE_STILL_SETTINGS", valveTooFar, "&")
  self.stillRegulatorOpen = VarRequirement:new("REGICIDE_STILL_SETTINGS", regulatorOpen, "&")

  self.fillStill = LocStep:new(self, "Use the barrel of coal-tar on the still.", loc.still.id, loc.still.loc, barrelOfTar, coal)
    :addIcon(id.Obj.REGICIDE_BARREL_TAR)
    :addTele()
  self.operateStill = LocStep:new(self, "Operate the still.", loc.still.id, loc.still.loc, barrel, coal):addTele()
  self.openRegulator =
    WidgetStep:new(self, "Turn the tar regulator to the right twice.", id.Component.REGICIDE_STILL__REGICIDE_TAR_VALVE_UP)
  self.waitForPressure = DetailedStep:new(self, "Wait for the pressure to reach the green.")
  self.openValve =
    WidgetStep:new(self, "Turn the pressure valve to the right once.", id.Component.REGICIDE_STILL__REGICIDE_PRESSURE_VALVE_UP)
  self.closeValve =
    WidgetStep:new(self, "Turn the pressure valve to the left once.", id.Component.REGICIDE_STILL__REGICIDE_PRESSURE_VALVE_DOWN)
  self.addThreeCoal = WidgetStep:new(self, "Add 3 coal.", id.Component.REGICIDE_STILL__REGICIDE_ADD_COAL)
  local stillWasHot = self.stillWasHot
  function self.addThreeCoal:startUp() --the heat passes 7 on the way up too
    stillWasHot:reset()
    WidgetStep.startUp(self)
  end
  self.addOneCoal = WidgetStep:new(self, "Add 1 coal.", id.Component.REGICIDE_STILL__REGICIDE_ADD_COAL)
  self.waitForHeat = DetailedStep:new(self, "Wait for the heat to change.")
  self.closeStill =
    WidgetStep:new(self, "Close the window to get the barrel of naphtha.", id.Component.REGICIDE_STILL__MAINMODAL_WINDOW_CLOSE_BUTTON)

  self.solveStill = ConditionalStep:new(self, self.waitForHeat)
    :addStep(self.stillFinished, self.closeStill)
    :addStep(Logic.NOT(self.stillRegulatorOpen), self.openRegulator)
    :addStep(self.stillValveTooFar, self.closeValve)
    :addStep(Logic.AND(self.stillValveClosed, self.stillGreenPressure), self.openValve)
    :addStep(self.stillValveClosed, self.waitForPressure)
    :addStep(self.stillLowPressure, self.closeValve)
    :addStep(self.stillCold, self.addThreeCoal)
    :addStep(Logic.AND(self.stillWasHot, self.stillNeedsCoal), self.addOneCoal)
  self.stillPuzzle = PuzzleWrapperStep:new(self, self.solveStill, "Distil the coal-tar.")
  self.distilTar = ConditionalStep:new(self, self.fillStill, "Distil the coal-tar at the still.")
    :addStep(Logic.AND(tarInStill, self.stillOpen), self.stillPuzzle)
    :addStep(tarInStill, self.operateStill)

  return { step = self.distilTar }
end

return Still
