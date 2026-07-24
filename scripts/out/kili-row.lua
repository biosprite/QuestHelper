local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class NecromancyCitySmith: QuestHelper
local NecromancyCitySmith = QuestHelper:new("Kili Row", "necromancy_city_smith")

function NecromancyCitySmith:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function NecromancyCitySmith:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Kili in the City of Um's smithy")
  steps[5] = DetailedStep:new(self, "Met Kili and started discussing necromantic equipment upgrades")
  steps[10] = DetailedStep:new(self, "Learned Kili is an Imcando dwarf and that the upgrades need specialised materials")
  steps[13] = DetailedStep:new(self, "Need to make space and take Kili's tools from her")
  steps[15] = DetailedStep:new(self, "Kili gave you her tools and asked you to ensoul them with a lesser ensoul ritual")
  steps[20] = DetailedStep:new(self, "Ensouled Kili's tools with a lesser ensoul ritual")
  steps[23] = DetailedStep:new(self, "Need to make space and take the empty soul urn from Kili")
  do
    local default = DetailedStep:new(self, "Kili gave you the soul urn and asked you to fill it with weak souls")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_necromancy_city_smith_urn_full_mes", 0, "<="), DetailedStep:new(self, "The urn-full message has not fired yet while collecting souls"))
    cond:addStep(VarRequirement:player("quest_necromancy_city_smith_urn_full_mes", 1, "<="), DetailedStep:new(self, "Triggered the urn-full message after collecting enough souls"))
    steps[25] = cond
  end
  steps[30] = DetailedStep:new(self, "Filled the soul urn and returned it to Kili")
  steps[34] = DetailedStep:new(self, "Kili taught you how to perform the tier 20 equipment upgrade at her soul forge")
  steps[35] = DetailedStep:new(self, "Quest complete: unlocked Kili's tier 20 necromancy equipment upgrade process")
  return steps
end

function NecromancyCitySmith:getRequiredItems() return self.itemReqs end

return NecromancyCitySmith
