local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class ErnestTheChicken: QuestHelper
local ErnestTheChicken = QuestHelper:new("Ernest the Chicken", "ernest_the_chicken")

function ErnestTheChicken:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function ErnestTheChicken:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Extra rewards not collected")
  steps[1] = DetailedStep:new(self, "Extra rewards collected")
  steps[2] = DetailedStep:new(self, "In the manor, I've spoken to Professor Oddenstein and discovered that Ernest has been turned into a chicken. The machine to transform him back is broken and the house gremlins have scattered the parts about the manor and its grounds.")
  steps[3] = DetailedStep:new(self, "Collected all the parts for the machine")
  return steps
end

function ErnestTheChicken:getRequiredItems() return self.itemReqs end

return ErnestTheChicken
