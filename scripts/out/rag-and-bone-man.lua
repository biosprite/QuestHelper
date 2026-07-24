local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class RagAndBoneMan: QuestHelper
local RagAndBoneMan = QuestHelper:new("Rag and Bone Man", "rag_and_bone_man")

function RagAndBoneMan:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function RagAndBoneMan:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to the Odd Old Man near the limestone mine west of Paterdomus")
  steps[1] = DetailedStep:new(self, "Agreed to help the Odd Old Man complete his bone collection")
  do
    local default = DetailedStep:new(self, "Learned how to clean bones and started collecting the first set")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("rag_bear_given", 0, "<="), DetailedStep:new(self, "Have not yet handed in the polished bear bone"))
    cond:addStep(VarRequirement:player("rag_bear_given", 1, "<="), DetailedStep:new(self, "Handed the polished bear bone to the Odd Old Man"))
    steps[2] = cond
  end
  steps[3] = DetailedStep:new(self, "Handed in the first set of polished bones and became due a reward")
  do
    local default = DetailedStep:new(self, "Received the first reward and unlocked the museum wish list")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("rag_baby_basilisk_given", 0, "<="), DetailedStep:new(self, "Have not yet handed in the polished baby basilisk bone"))
    cond:addStep(VarRequirement:player("rag_baby_basilisk_given", 1, "<="), DetailedStep:new(self, "Handed the polished baby basilisk bone to the Odd Old Man"))
    steps[4] = cond
  end
  steps[5] = DetailedStep:new(self, "Finished the wish list and need to speak to the Odd Old Man again")
  do
    local default = DetailedStep:new(self, "Received the final reward for completing the full bone collection")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("rag_bonesack", 0, "<="), DetailedStep:new(self, "Chose the ram skull helm reward instead of the bonesack"))
    cond:addStep(VarRequirement:player("rag_bonesack", 1, "<="), DetailedStep:new(self, "Chose the bonesack reward from the Odd Old Man"))
    steps[6] = cond
  end
  return steps
end

function RagAndBoneMan:getRequiredItems() return self.itemReqs end

return RagAndBoneMan
