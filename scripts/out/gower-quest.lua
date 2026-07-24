local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Gower: QuestHelper
local Gower = QuestHelper:new("Gower Quest", "gower")

function Gower:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Gower:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Andrew at the Gower cabbage farm")
  steps[8] = DetailedStep:new(self, "Learned the cabbages have stopped growing and agreed to investigate")
  steps[10] = DetailedStep:new(self, "Made the cabbagespeak amulet from parts found on the farm")
  steps[15] = DetailedStep:new(self, "Spoke to the cabbages and learned they wanted partyhats before helping")
  steps[20] = DetailedStep:new(self, "Ian Gower gave you cabbage-sized partyhats for the field cabbages")
  steps[25] = DetailedStep:new(self, "Handed over the partyhats and won the cabbages over")
  steps[30] = DetailedStep:new(self, "Crispy revealed the cabbages come from Behind the Scenes")
  do
    local default = DetailedStep:new(self, "Got a disk of returning from Andrew")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("gower_black_hole_first_visit", 0, "<="), DetailedStep:new(self, "Have not yet entered the Black Hole Experience"))
    cond:addStep(VarRequirement:player("gower_black_hole_first_visit", 1, "<="), DetailedStep:new(self, "Entered the Black Hole Experience and need to work out how to escape it"))
    steps[35] = cond
  end
  steps[40] = DetailedStep:new(self, "Passed through the black hole and reached Behind the Scenes")
  steps[45] = DetailedStep:new(self, "Met Thordur after crossing the black hole")
  steps[50] = DetailedStep:new(self, "Entered Behind the Scenes proper through Thordur's door")
  do
    local default = DetailedStep:new(self, "Learned the life altar exploded and stopped new cabbages from growing")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("gower_bank_standing_progress", 999, "<="), DetailedStep:new(self, "Bankstanding is still below Max's required level 99 threshold"))
    cond:addStep(VarRequirement:player("gower_bank_standing_progress", 1000, "<="), DetailedStep:new(self, "Reached Max's Bankstanding requirement for the third fragment"))
    steps[55] = cond
  end
  steps[65] = DetailedStep:new(self, "Recovered the three altar fragments and restored the life altar")
  steps[70] = DetailedStep:new(self, "Triggered the Black Knight Titan trap after restoring the life altar")
  do
    local default = DetailedStep:new(self, "Defeated the Black Knight Titan")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("gower_bkt_in_pub", 0, "<="), DetailedStep:new(self, "Still need to deal with the life altar aftermath directly after the Black Knight Titan fight"))
    cond:addStep(VarRequirement:player("gower_bkt_in_pub", 1, "<="), DetailedStep:new(self, "The Black Knight Titan has been sent to Gielinor and you should return to the Gowers at the life altar"))
    steps[75] = cond
  end
  do
    local default = DetailedStep:new(self, "Quest complete: resolved the life altar crisis and finished with the Gowers")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("gower_reward_lamp_1", 0, "<="), DetailedStep:new(self, "This post-quest reward lamp has not been claimed yet"))
    cond:addStep(VarRequirement:player("gower_reward_lamp_1", 1, "<="), DetailedStep:new(self, "Claimed this post-quest reward lamp"))
    steps[80] = cond
  end
  return steps
end

function Gower:getRequiredItems() return self.itemReqs end

return Gower
