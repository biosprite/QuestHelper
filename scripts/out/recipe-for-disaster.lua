local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class RecipeForDisaster: QuestHelper
local RecipeForDisaster = QuestHelper:new("Recipe for Disaster", "recipe_for_disaster")

function RecipeForDisaster:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function RecipeForDisaster:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to The Cook in Lumbridge Castle")
  steps[1] = DetailedStep:new(self, "Spoke to the Cook in Lumbridge, who has asked for my help again in preparing a feast")
  steps[2] = DetailedStep:new(self, "Go into the Dining Room next to the kitchen and see what this Feast he was telling me about is like!")
  steps[4] = DetailedStep:new(self, "Follow the Culinaromancer into the portal and put an end to his schemes once and for all!")
  steps[5] = DetailedStep:new(self, "Spoke to the Cook in Lumbridge, who asked for my help again in preparing a feast for")
  return steps
end

function RecipeForDisaster:getRequiredItems() return self.itemReqs end

return RecipeForDisaster
