local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class BloodPact: QuestHelper
local BloodPact = QuestHelper:new("The Blood Pact", "blood_pact")

function BloodPact:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function BloodPact:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Xenia in Lumbridge Graveyard")
  steps[10] = DetailedStep:new(self, "Xenia, an old adventurer, said she had seen some Zamorakian cultists entering the catacombs beneath Lumbridge Church. She asked me to go with her into the catacombs to deal with them.")
  steps[15] = DetailedStep:new(self, "Reached the first cultist with Xenia")
  steps[25] = DetailedStep:new(self, "Defeated the first cultist")
  steps[30] = DetailedStep:new(self, "Chose the first cultist's fate")
  steps[35] = DetailedStep:new(self, "Defeated the second cultist")
  steps[40] = DetailedStep:new(self, "Chose the second cultist's fate")
  steps[45] = DetailedStep:new(self, "Defeated the third cultist")
  steps[50] = DetailedStep:new(self, "Chose the third cultist's fate")
  steps[55] = DetailedStep:new(self, "Freed the prisoner and escaped")
  steps[60] = DetailedStep:new(self, "Escaped the catacombs and regrouped with Xenia")
  return steps
end

function BloodPact:getRequiredItems() return self.itemReqs end

return BloodPact
