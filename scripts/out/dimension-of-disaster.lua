local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Q200: QuestHelper
local Q200 = QuestHelper:new("Dimension of Disaster", "q200")

function Q200:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Q200:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Aris in her tent south-west of Varrock square")
  steps[5] = DetailedStep:new(self, "Give Aris a coin")
  steps[10] = DetailedStep:new(self, "There's something odd about the coin she gave me")
  steps[15] = DetailedStep:new(self, "Talk to the Aris about the double-headed coin")
  steps[20] = DetailedStep:new(self, "Go to Varrock square and make a wish")
  steps[30] = DetailedStep:new(self, "Enter the portal")
  steps[35] = DetailedStep:new(self, "I must speak to the image of Zemouregal in New Varrock square")
  steps[45] = DetailedStep:new(self, "Talk to Aris in her tent south-west of Varrock square")
  steps[50] = DetailedStep:new(self, "Quest complete")
  return steps
end

function Q200:getRequiredItems() return self.itemReqs end

return Q200
