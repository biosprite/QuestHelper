local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class MonksFriend: QuestHelper
local MonksFriend = QuestHelper:new("Monk's Friend", "monks_friend")

function MonksFriend:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function MonksFriend:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Brother Omad in the Monastery south of Ardougne")
  steps[10] = DetailedStep:new(self, "Found a secret cave that is hidden under a ring of stones in the forest south of Ardougne")
  steps[20] = DetailedStep:new(self, "I found the secret cave and gave back the blanket")
  steps[30] = DetailedStep:new(self, "He is somewhere in the forest south of Ardougne")
  steps[40] = DetailedStep:new(self, "I found Brother Cedric in the forest south of Ardougne")
  steps[50] = DetailedStep:new(self, "I found Brother Cedric in the forest south of Ardougne")
  steps[60] = DetailedStep:new(self, "I found Brother Cedric in the forest south of Ardougne")
  steps[70] = DetailedStep:new(self, "Brother Cedric said that I should tell Brother Omad that he is on the way")
  steps[80] = DetailedStep:new(self, "Completed quest")
  return steps
end

function MonksFriend:getRequiredItems() return self.itemReqs end

return MonksFriend
