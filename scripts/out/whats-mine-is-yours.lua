local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class WhatsMineIsYours: QuestHelper
local WhatsMineIsYours = QuestHelper:new("What's Mine is Yours", "whats_mine_is_yours")

function WhatsMineIsYours:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function WhatsMineIsYours:loadSteps()
  local steps = {}
  steps[4] = DetailedStep:new(self, "Quest start: speak to Doric just outside the gates of Taverley")
  steps[6] = DetailedStep:new(self, "Asked Doric what he needs me to do first")
  steps[10] = DetailedStep:new(self, "I must bring the ore bag with me to hold the high-quality ore")
  steps[15] = DetailedStep:new(self, "Create a bronze dagger and bronze sword using the ores I collected and then show them to Doric")
  steps[20] = DetailedStep:new(self, "I have to get the assistance of a dwarf named Aksel in the Artisans' Workshop in Falador to finish the weapons and then present them to Sir Amik")
  steps[25] = DetailedStep:new(self, "Present the weapons to Squire Cerlyn in Falador Castle on the ground floor")
  steps[30] = DetailedStep:new(self, "Spoke to Squire Cerlyn in Falador Castle for an audience with Sir Amik")
  steps[35] = DetailedStep:new(self, "Spoke to Doric about Boric's involvement in this")
  steps[40] = DetailedStep:new(self, "Spoke to Doric and Boric to see if I can resolve the family conflict")
  steps[45] = DetailedStep:new(self, "Spoke to Doric to find out what he plans to do next")
  steps[50] = DetailedStep:new(self, "Smith the following and then hand them to Doric:")
  steps[55] = DetailedStep:new(self, "Tell Doric the shop is ready to be reopened")
  return steps
end

function WhatsMineIsYours:getRequiredItems() return self.itemReqs end

return WhatsMineIsYours
