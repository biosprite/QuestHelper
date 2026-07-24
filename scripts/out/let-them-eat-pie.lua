local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class LetThemEatPie: QuestHelper
local LetThemEatPie = QuestHelper:new("Let Them Eat Pie", "let_them_eat_pie")

function LetThemEatPie:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function LetThemEatPie:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "I can begin this quest by speaking to Nails Newton outside of the Taverley Tavern")
  steps[5] = DetailedStep:new(self, "With the seal he'll be able to forge a note that will let all the food be released from storage for free")
  steps[6] = DetailedStep:new(self, "Make some maggoty flour")
  steps[9] = DetailedStep:new(self, "Make a manky crayfish")
  steps[10] = DetailedStep:new(self, "Made the stinking potato")
  steps[11] = DetailedStep:new(self, "Made the terrible pie")
  steps[12] = DetailedStep:new(self, "I need to cook the terrible pie I made on an oven, such as the one in the Pick and Lute tavern in Taverley.")
  steps[13] = DetailedStep:new(self, "In order to do this, I will give him a case of food poisoning from the horrible pie I have made. Having completed this pie, I should show it to Nails for his approval.")
  steps[15] = DetailedStep:new(self, "In order to do this, I will give him a case of food poisoning from the horrible pie I have made. Having completed this pie, I should show it to Nails for his approval.")
  steps[20] = DetailedStep:new(self, "In order to do this, I will give him a case of food poisoning from the horrible pie I have made. Having completed this pie, I should show it to Nails for his approval.")
  steps[25] = DetailedStep:new(self, "Having poisoned Rolo with my terrifying affront to cookery, I now need to go upstairs and pick the lock on his chest.")
  steps[30] = DetailedStep:new(self, "With the seal he'll be able to forge a note that will let all the food be released from storage for free")
  steps[35] = DetailedStep:new(self, "Have convinced Foppish Pierre to release the food to the people of Taverley and the")
  steps[40] = DetailedStep:new(self, "Have saved the people of Taverley and Burthorpe from starvation and the tyranny of")
  return steps
end

function LetThemEatPie:getRequiredItems() return self.itemReqs end

return LetThemEatPie
