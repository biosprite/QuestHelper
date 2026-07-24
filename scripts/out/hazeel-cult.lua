local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class HazeelCult: QuestHelper
local HazeelCult = QuestHelper:new("Hazeel Cult", "hazeel_cult")

function HazeelCult:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function HazeelCult:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "Quest start: speak to Sir Ceril Carnillean at the house due West of Ardougne Zoo")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("hazeelcult", 0, "<="), DetailedStep:new(self, "I spoke to Sir Ceril Carnillean at his house, and agreed to help him investigate the theft of a family heirloom."))
    cond:addStep(VarRequirement:player("hazeelcult", 1, "<="), DetailedStep:new(self, "I spoke to Sir Ceril Carnillean at his house, and agreed to help him investigate the theft of a family heirloom."))
    steps[0] = cond
  end
  steps[2] = DetailedStep:new(self, "The Cult who were responsible live in a cave South of the Carnillean Mansion near the start of the forest")
  steps[3] = DetailedStep:new(self, "He told me a pack of lies about the Carnilleans, then asked me to join the cult")
  steps[4] = DetailedStep:new(self, "He gave me some poison to put into the family's food")
  steps[5] = DetailedStep:new(self, "Report back to Clivet")
  steps[6] = DetailedStep:new(self, "Alomone told me to find a spell scroll that is hidden somewhere within the Carnillean household")
  steps[9] = DetailedStep:new(self, "Completed quest")
  return steps
end

function HazeelCult:getRequiredItems() return self.itemReqs end

return HazeelCult
