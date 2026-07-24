local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class DruidicRitual: QuestHelper
local DruidicRitual = QuestHelper:new("Druidic Ritual", "druidic_ritual")

function DruidicRitual:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function DruidicRitual:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Kaqemeex at the Druids Circle north of Taverley")
  steps[2] = DetailedStep:new(self, "Agreed to help Kaqemeex and were sent to assist Sanfew in Taverley")
  do
    local default = DetailedStep:new(self, "Spoke to Sanfew and started gathering the three ritual ingredients for him")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("druid_scales_delivered", 0, "<="), DetailedStep:new(self, "The stone scales have not yet been handed to Sanfew"))
    cond:addStep(VarRequirement:player("druid_scales_delivered", 1, "<="), DetailedStep:new(self, "Handed the stone scales to Sanfew"))
    steps[4] = cond
  end
  steps[6] = DetailedStep:new(self, "Delivered the ingredients to Sanfew and received the potion for Kaqemeex")
  steps[8] = DetailedStep:new(self, "Delivered the potion to Kaqemeex and completed the ritual")
  return steps
end

function DruidicRitual:getRequiredItems() return self.itemReqs end

return DruidicRitual
