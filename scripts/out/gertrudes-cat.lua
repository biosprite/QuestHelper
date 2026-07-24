local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class GertrudesCat: QuestHelper
local GertrudesCat = QuestHelper:new("Gertrude's Cat", "gertrudes_cat")

function GertrudesCat:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function GertrudesCat:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Gertrude west of Varrock")
  steps[1] = DetailedStep:new(self, "Talk to Gertrude's sons, Shilop and Wilough, in Varrock Marketplace")
  do
    local default = DetailedStep:new(self, "Gertrude suggested that Fluffs might like doogle sardines to eat and a bucket of milk to drink. Doogle sardines are made by wrapping a raw sardine in a doogle leaf. Gertrude has a doogle bush in her garden.")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("fluffs_gertrude_suggested_stuff", 0, "<="), DetailedStep:new(self, "Gertrude has not suggested supplies yet"))
    cond:addStep(VarRequirement:player("fluffs_gertrude_suggested_stuff", 1, "<="), DetailedStep:new(self, "Gertrude suggested milk and doogle sardines"))
    cond:addStep(VarRequirement:player("fluffs_interacted_with_cat", 0, "<="), DetailedStep:new(self, "Fluffs has not been found yet"))
    cond:addStep(VarRequirement:player("fluffs_interacted_with_cat", 1, "<="), DetailedStep:new(self, "Found Fluffs in the hideout"))
    steps[2] = cond
  end
  steps[3] = DetailedStep:new(self, "I found Fluffs and fed her some milk but she still won't come back")
  steps[4] = DetailedStep:new(self, "Fed Fluffs and started searching the house for the real problem")
  steps[5] = DetailedStep:new(self, "Returned the kittens to Fluffs and headed back to Gertrude")
  steps[6] = DetailedStep:new(self, "Completed quest")
  return steps
end

function GertrudesCat:getRequiredItems() return self.itemReqs end

return GertrudesCat
