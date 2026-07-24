local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Vib2: QuestHelper
local Vib2 = QuestHelper:new("Violet is Blue Too", "vib2")

function Vib2:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Vib2:loadSteps()
  local steps = {}
  steps[5] = DetailedStep:new(self, "Quest start: speak to Postie Pete at the base of White wolf mountain")
  steps[10] = DetailedStep:new(self, "Head into the portal and see if I can help Pete out")
  steps[15] = DetailedStep:new(self, "Visit Violet's house, just up the the hill, to wish her a merry Christmas")
  steps[20] = DetailedStep:new(self, "Knock to see if Violet is home")
  steps[25] = DetailedStep:new(self, "Spoke to Violet and her parents")
  steps[30] = DetailedStep:new(self, "Violet wanted to show me her very own Christmas tree and then play some games")
  steps[35] = DetailedStep:new(self, "Violet can tell me my clue again if I need it")
  steps[40] = DetailedStep:new(self, "Violet rushed off out to the yard after explaining that we may be able to stop the snowmen getting away with her map")
  steps[45] = DetailedStep:new(self, "Go out the gates to the abandoned farm where the snow imps mentioned they were last playing with the missing snow imp,")
  steps[50] = DetailedStep:new(self, "Search the abandoned farm for the missing snow imp,")
  steps[55] = DetailedStep:new(self, "See what the problem is in Yeti town")
  steps[60] = DetailedStep:new(self, "See what the problem is in Yeti town")
  steps[65] = DetailedStep:new(self, "Said we could help fix the town in time for Christmas by talking to his assistants")
  steps[70] = DetailedStep:new(self, "Let know that we've helped out all the assistants and see what he wants us to do with the tree")
  steps[75] = DetailedStep:new(self, "Spoke to before getting Violet back home")
  steps[100] = DetailedStep:new(self, "Violet returned home to find her very own Christmas tree as a gift from Taylor and Brad")
  return steps
end

function Vib2:getRequiredItems() return self.itemReqs end

return Vib2
