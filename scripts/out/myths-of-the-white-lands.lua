local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class MythsOfTheWhiteLands: QuestHelper
local MythsOfTheWhiteLands = QuestHelper:new("Myths of the White Lands", "myths_of_the_white_lands")

function MythsOfTheWhiteLands:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function MythsOfTheWhiteLands:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Start: talk to Explorer Jack in Lumbridge after completing at least five Tasks")
  steps[60] = DetailedStep:new(self, "I was honest with Explorer Jack and told him the truth about the 'riches'")
  steps[61] = DetailedStep:new(self, "I carried on the imps' prank and gave the dung to Explorer Jack")
  steps[70] = DetailedStep:new(self, "I was honest with Explorer Jack and told him the truth about the 'riches'")
  steps[71] = DetailedStep:new(self, "I carried on the imps' prank and gave the dung to Explorer Jack")
  return steps
end

function MythsOfTheWhiteLands:getRequiredItems() return self.itemReqs end

return MythsOfTheWhiteLands
