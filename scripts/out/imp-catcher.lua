local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class ImpCatcher: QuestHelper
local ImpCatcher = QuestHelper:new("Imp Catcher", "imp_catcher")

function ImpCatcher:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function ImpCatcher:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Wizard Mizgog on the first floor of the Wizards' Tower")
  do
    local default = DetailedStep:new(self, "Started helping Mizgog recover his four stolen beads from the special imps")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("imp_black", 1, "<="), DetailedStep:new(self, "Need to find the melancholic imp at the earth altar entrance"))
    cond:addStep(VarRequirement:player("imp_black", 2, "<="), DetailedStep:new(self, "Found the melancholic imp and need to cheer him up"))
    cond:addStep(VarRequirement:player("imp_black", 3, "<="), DetailedStep:new(self, "The melancholic imp is ready to cough up the bead if you speak to him again"))
    cond:addStep(VarRequirement:player("imp_black", 4, "<="), DetailedStep:new(self, "The black melancholic bead is on the ground ready to be picked up"))
    cond:addStep(VarRequirement:player("imp_black", 5, "<="), DetailedStep:new(self, "Recovered the black melancholic bead"))
    steps[1] = cond
  end
  steps[2] = DetailedStep:new(self, "Quest complete: recovered all four beads for Wizard Mizgog")
  return steps
end

function ImpCatcher:getRequiredItems() return self.itemReqs end

return ImpCatcher
