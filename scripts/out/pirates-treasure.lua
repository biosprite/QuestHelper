local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class PiratesTreasure: QuestHelper
local PiratesTreasure = QuestHelper:new("Pirate's Treasure", "pirates_treasure")

function PiratesTreasure:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function PiratesTreasure:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Redbeard Frank in Port Sarim")
  steps[1] = DetailedStep:new(self, "Agreed to smuggle Karamjan rum past customs")
  steps[2] = DetailedStep:new(self, "Successfully smuggled the rum back from Karamja")
  steps[3] = DetailedStep:new(self, "Read the treasure note and learned the dig location")
  steps[4] = DetailedStep:new(self, "Dug up the treasure and completed the quest")
  return steps
end

function PiratesTreasure:getRequiredItems() return self.itemReqs end

return PiratesTreasure
