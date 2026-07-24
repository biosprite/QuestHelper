local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Observatory: QuestHelper
local Observatory = QuestHelper:new("Observatory Quest", "observatory")

function Observatory:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Observatory:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to the professor, in the Observatory reception, south-west of Ardougne")
  steps[1] = DetailedStep:new(self, "Seems the observatory telescope needs repairing, due to the nearby goblins")
  steps[2] = DetailedStep:new(self, "Seems the Observatory telescope needs repairing, due to the nearby goblins")
  steps[3] = DetailedStep:new(self, "Seems the Observatory telescope needs repairing, due to the nearby goblins")
  steps[4] = DetailedStep:new(self, "Seems the observatory telescope needs repairing due to the nearby goblins")
  steps[5] = DetailedStep:new(self, "The professor was pleased to have all the pieces needed to fix the telescope")
  steps[6] = DetailedStep:new(self, "The professor has gone ahead to the Observatory")
  steps[7] = DetailedStep:new(self, "Probably see what the assistant thinks of all this")
  steps[8] = DetailedStep:new(self, "Completed quest")
  return steps
end

function Observatory:getRequiredItems() return self.itemReqs end

return Observatory
