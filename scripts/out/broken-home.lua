local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class BrokenHome: QuestHelper
local BrokenHome = QuestHelper:new("Broken Home", "broken_home")

function BrokenHome:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function BrokenHome:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Start: talk to Maria, who is by the entrance to the Mansion to the North of the Dig")
  steps[5] = DetailedStep:new(self, "A ghost is killing people inside the haunted mansion")
  steps[45] = DetailedStep:new(self, "Talk to Maria to let her know what has happened")
  steps[50] = DetailedStep:new(self, "I can replay this quest once each week for a large prismatic lamp")
  return steps
end

function BrokenHome:getRequiredItems() return self.itemReqs end

return BrokenHome
