local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class SheepHerder: QuestHelper
local SheepHerder = QuestHelper:new("Sheep Herder", "sheep_herder")

function SheepHerder:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function SheepHerder:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Councillor Halgrive near the Zoo in East Ardougne")
  steps[1] = DetailedStep:new(self, "Accepted Halgrive's job and need protective clothing from Dr Orbon")
  do
    local default = DetailedStep:new(self, "Bought the protective clothing and started disposing of the four diseased sheep")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("sheepherder_sheep_a", 0, "<="), DetailedStep:new(self, "The first sheep is still loose and needs herding to the pen"))
    cond:addStep(VarRequirement:player("sheepherder_sheep_a", 1, "<="), DetailedStep:new(self, "Herded the first sheep into the pen"))
    cond:addStep(VarRequirement:player("sheepherder_sheep_a", 2, "<="), DetailedStep:new(self, "Killed the first sheep; its bones still need incinerating"))
    cond:addStep(VarRequirement:player("sheepherder_sheep_a", 3, "<="), DetailedStep:new(self, "Transient pen state for the first sheep; script normalises this back to herded"))
    cond:addStep(VarRequirement:player("sheepherder_sheep_a", 7, "<="), DetailedStep:new(self, "Fully disposed of the first sheep and incinerated its bones"))
    steps[2] = cond
  end
  steps[3] = DetailedStep:new(self, "Quest complete: reported back to Councillor Halgrive after destroying all four sheep")
  return steps
end

function SheepHerder:getRequiredItems() return self.itemReqs end

return SheepHerder
