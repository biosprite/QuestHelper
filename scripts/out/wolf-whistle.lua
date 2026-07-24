local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class WolfWhistle: QuestHelper
local WolfWhistle = QuestHelper:new("Wolf Whistle", "wolf_whistle")

function WolfWhistle:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function WolfWhistle:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "I can begin this quest by talking to Pikkupstix, who lives in Taverley")
  steps[5] = DetailedStep:new(self, "Having spoken to Pikkupstix, I need to find Scalectrix and Bowloftrix, who are somewhere near the old dry well in west Taverley, opposite the watermill.")
  steps[10] = DetailedStep:new(self, "Found Scalectrix near the old well in Taverley, and she has warned me that there")
  steps[15] = DetailedStep:new(self, "Pikkupstix has sent me to look for some items to make a giant wolpertinger pouch")
  steps[20] = DetailedStep:new(self, "Have taken all of the items I was requested to collect and brought them to Pikkupstix")
  steps[25] = DetailedStep:new(self, "Took the pouch back to Pikkupstix for checking")
  steps[30] = DetailedStep:new(self, "Pikkupstix has told me that the pouch is working correctly")
  steps[35] = DetailedStep:new(self, "Have saved the druids in Taverley from a surprise attack by the trolls")
  return steps
end

function WolfWhistle:getRequiredItems() return self.itemReqs end

return WolfWhistle
