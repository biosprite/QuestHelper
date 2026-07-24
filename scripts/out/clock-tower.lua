local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class ClockTower: QuestHelper
local ClockTower = QuestHelper:new("Clock Tower", "clock_tower")

function ClockTower:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function ClockTower:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "Quest start: speak to Brother Kojo at the Clock Tower which is located South of Ardougne")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("clocktower_bluecog", 1, "<="), DetailedStep:new(self, "Talk to Brother Kojo and claim my reward"))
    steps[0] = cond
  end
  steps[8] = DetailedStep:new(self, "Completed quest")
  return steps
end

function ClockTower:getRequiredItems() return self.itemReqs end

return ClockTower
