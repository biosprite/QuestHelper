local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class VampyreSlayer: QuestHelper
local VampyreSlayer = QuestHelper:new("Vampyre Slayer", "vampyre_slayer")

function VampyreSlayer:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function VampyreSlayer:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Morgan in Draynor Village")
  steps[1] = DetailedStep:new(self, "Spoke to Morgan and learned a vampyre is attacking Draynor locals")
  do
    local default = DetailedStep:new(self, "Found Dr Harlow in Varrock and started preparing to kill Count Draynor")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("vampire_killed", 0, "<="), DetailedStep:new(self, "Count Draynor is still alive in the Draynor Manor basement"))
    cond:addStep(VarRequirement:player("vampire_killed", 1, "<="), DetailedStep:new(self, "Killed Count Draynor and should report back to Morgan"))
    steps[2] = cond
  end
  steps[3] = DetailedStep:new(self, "Quest complete: killed Count Draynor and made Draynor Village safe again")
  return steps
end

function VampyreSlayer:getRequiredItems() return self.itemReqs end

return VampyreSlayer
