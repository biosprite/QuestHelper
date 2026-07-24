local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class QuestDuck: QuestHelper
local QuestDuck = QuestHelper:new("Duck Quest", "quest_duck")

function QuestDuck:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function QuestDuck:loadSteps()
  local steps = {}
  steps[10] = DetailedStep:new(self, "Tracked the nest debris to the next clue")
  steps[25] = DetailedStep:new(self, "I found both a vial of water and some duck food, which I have made into the duckspeak potion. I should talk to Breadstix to see what I should do next.")
  steps[30] = DetailedStep:new(self, "Drink the duckspeak potion")
  steps[105] = DetailedStep:new(self, "See if the duckling's family are on the top level of Paddlington")
  steps[110] = DetailedStep:new(self, "Now that I'm a human again, I should catch up with Breadstix")
  return steps
end

function QuestDuck:getRequiredItems() return self.itemReqs end

return QuestDuck
