local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class ShieldOfArrav: QuestHelper
local ShieldOfArrav = QuestHelper:new("Shield of Arrav", "shield_of_arrav")

function ShieldOfArrav:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function ShieldOfArrav:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Reldo in Varrock palace library")
  steps[1] = DetailedStep:new(self, "Reldo says there is a quest hidden in one of the books in his library somewhere")
  steps[2] = DetailedStep:new(self, "Ask Reldo in the Varrock palace library if he knows anything more about this")
  steps[3] = DetailedStep:new(self, "Reldo told me that a Varrock fur trader, named Baraek, knows about the Phoenix Gang")
  do
    local default = DetailedStep:new(self, "Find the leader of the Phoenix Gang and join")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("blackarmgang", 2, "<="), DetailedStep:new(self, "Get two phoenix crossbows from the Phoenix Gang weapon stash and give them to Katrine"))
    steps[4] = cond
  end
  steps[5] = DetailedStep:new(self, "Take the intelligence report back to Straven in the Phoenix Gang hideout.")
  steps[6] = DetailedStep:new(self, "Joined the Phoenix Gang and gained access to its stash")
  steps[7] = DetailedStep:new(self, "I was able to retrieve both parts of the fabled Shield of Arrav")
  return steps
end

function ShieldOfArrav:getRequiredItems() return self.itemReqs end

return ShieldOfArrav
