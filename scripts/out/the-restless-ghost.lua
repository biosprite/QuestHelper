local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class RestlessGhost: QuestHelper
local RestlessGhost = QuestHelper:new("The Restless Ghost", "restless_ghost")

function RestlessGhost:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function RestlessGhost:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Father Aereck in Lumbridge church")
  steps[1] = DetailedStep:new(self, "Spoke to Father Aereck and was sent to Father Urhney")
  steps[2] = DetailedStep:new(self, "Received the ghostspeak amulet from Father Urhney")
  steps[3] = DetailedStep:new(self, "Spoke to the ghost and learned its skull was missing")
  steps[4] = DetailedStep:new(self, "Recovered the ghost's skull")
  do
    local default = DetailedStep:new(self, "Completed quest by returning the skull to the coffin")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("restless_ghost_gotextra_rewards", 0, "<="), DetailedStep:new(self, "Extra reward not claimed"))
    cond:addStep(VarRequirement:player("restless_ghost_gotextra_rewards", 1, "<="), DetailedStep:new(self, "Extra reward claimed"))
    steps[5] = cond
  end
  return steps
end

function RestlessGhost:getRequiredItems() return self.itemReqs end

return RestlessGhost
