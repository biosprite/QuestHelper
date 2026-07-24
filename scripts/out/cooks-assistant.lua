local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class CooksAssistant: QuestHelper
local CooksAssistant = QuestHelper:new("Cook's Assistant", "cooks_assistant")

function CooksAssistant:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function CooksAssistant:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to the Cook in Lumbridge Castle kitchen")
  do
    local default = DetailedStep:new(self, "Gather and hand in the milk, flour and egg")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("cookquest_egg", 0, "<="), DetailedStep:new(self, "Egg not handed in"))
    cond:addStep(VarRequirement:player("cookquest_egg", 1, "<="), DetailedStep:new(self, "Egg handed in"))
    steps[1] = cond
  end
  do
    local default = DetailedStep:new(self, "Completed the quest")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("cookquest_gotextra_rewards", 0, "<="), DetailedStep:new(self, "Extra rewards still waiting"))
    cond:addStep(VarRequirement:player("cookquest_gotextra_rewards", 1, "<="), DetailedStep:new(self, "Extra rewards claimed"))
    steps[2] = cond
  end
  return steps
end

function CooksAssistant:getRequiredItems() return self.itemReqs end

return CooksAssistant
