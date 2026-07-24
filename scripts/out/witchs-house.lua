local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class WitchsHouse: QuestHelper
local WitchsHouse = QuestHelper:new("Witch's House", "witchs_house")

function WitchsHouse:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function WitchsHouse:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Harvey, the little boy standing by the long garden just west of Falador")
  steps[1] = DetailedStep:new(self, "Found a way into the garden, where the boy's ball is")
  steps[2] = DetailedStep:new(self, "Avoid the witch as I make my way to the shed, where the boy's ball is")
  steps[5] = DetailedStep:new(self, "Avoid the witch as I make my way to the shed, where the boy's ball is")
  steps[6] = DetailedStep:new(self, "Now the shapeshifter is dead, I should return the boy's ball")
  steps[7] = DetailedStep:new(self, "Completed quest")
  return steps
end

function WitchsHouse:getRequiredItems() return self.itemReqs end

return WitchsHouse
