local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class KnightsSword: QuestHelper
local KnightsSword = QuestHelper:new("The Knight's Sword", "knights_sword")

function KnightsSword:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function KnightsSword:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Start: talk to the Squire in the courtyard of the White Knights' Castle in southern")
  steps[1] = DetailedStep:new(self, "Learned Reldo might know about the Imcando dwarves")
  steps[2] = DetailedStep:new(self, "Learned the Imcando dwarves like redberry pie")
  steps[3] = DetailedStep:new(self, "Met Thurgo and raised the sword problem")
  steps[4] = DetailedStep:new(self, "Obtained a picture of the lost sword for Thurgo")
  steps[5] = DetailedStep:new(self, "Took the sword details back to Thurgo for forging")
  steps[6] = DetailedStep:new(self, "Returned the finished sword to the Squire")
  steps[7] = DetailedStep:new(self, "Completed quest")
  return steps
end

function KnightsSword:getRequiredItems() return self.itemReqs end

return KnightsSword
