local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class DemonSlayer: QuestHelper
local DemonSlayer = QuestHelper:new("Demon Slayer", "demon_slayer")

function DemonSlayer:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function DemonSlayer:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Start: talk to Gideon Bede in the Saradominist church in north-east Varrock")
  steps[1] = DetailedStep:new(self, "Heard Gideon's warning about Denath and the demonic tome")
  steps[2] = DetailedStep:new(self, "Gideon Bede explained that the fugitive is Denath")
  steps[3] = DetailedStep:new(self, "Three spirits watch over Silverlight in the crypt, and in order to reclaim the weapon, I must first pass their three trials.")
  steps[4] = DetailedStep:new(self, "Finished the trials and returned to the spirits")
  steps[5] = DetailedStep:new(self, "The spirits dispelled the barrier protecting Silverlight")
  steps[6] = DetailedStep:new(self, "Returned to Gideon with Silverlight")
  steps[7] = DetailedStep:new(self, "Returned with Silverlight, and found a message from Gideon")
  steps[8] = DetailedStep:new(self, "With Gideon's help, I defeated Delrith and we escaped the Zamorakian crypt")
  steps[9] = DetailedStep:new(self, "Spoke to Gideon, who thanked me for saving all of Varrock, and vowed to take more care")
  return steps
end

function DemonSlayer:getRequiredItems() return self.itemReqs end

return DemonSlayer
