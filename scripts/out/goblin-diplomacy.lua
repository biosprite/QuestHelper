local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class GoblinDiplomacy: QuestHelper
local GoblinDiplomacy = QuestHelper:new("Goblin Diplomacy", "goblin_diplomacy")

function GoblinDiplomacy:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function GoblinDiplomacy:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Generals Wartface and Bentnoze in the Goblin Village")
  steps[2] = DetailedStep:new(self, "Spoke to the Rusty Anchor's bartender, and he told me there is some kind of commotion")
  steps[3] = DetailedStep:new(self, "Have some Orange Goblin Armour")
  steps[4] = DetailedStep:new(self, "Have some Blue Goblin Armour")
  steps[5] = DetailedStep:new(self, "Have some Brown Goblin Armour")
  steps[6] = DetailedStep:new(self, "Completed quest")
  return steps
end

function GoblinDiplomacy:getRequiredItems() return self.itemReqs end

return GoblinDiplomacy
