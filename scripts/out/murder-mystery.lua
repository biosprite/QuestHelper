local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class MurderMystery: QuestHelper
local MurderMystery = QuestHelper:new("Murder Mystery", "murder_mystery")

function MurderMystery:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function MurderMystery:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to one of the guards at Sinclair Mansion")
  do
    local default = DetailedStep:new(self, "Started investigating Lord Sinclair's murder and gathering evidence from the mansion")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("fingerprints", 0, "<="), DetailedStep:new(self, "Do not yet have the fingerprint evidence"))
    cond:addStep(VarRequirement:player("fingerprints", 1, "<="), DetailedStep:new(self, "Collected fingerprint evidence that can identify the killer"))
    steps[1] = cond
  end
  steps[2] = DetailedStep:new(self, "Quest complete: identified the killer and gave the guards the evidence")
  return steps
end

function MurderMystery:getRequiredItems() return self.itemReqs end

return MurderMystery
