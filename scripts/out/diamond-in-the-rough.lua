local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Ozan2: QuestHelper
local Ozan2 = QuestHelper:new("Diamond in the Rough", "ozan2")

function Ozan2:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Ozan2:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Osman in Al Kharid palace")
  steps[5] = DetailedStep:new(self, "Tell him that Osman might have a plan")
  steps[10] = DetailedStep:new(self, "Ozan and I need to go to Al Kharid palace's diamond vault and spoke to Osman")
  steps[15] = DetailedStep:new(self, "We're back where we were! Ozan and I need to steal the Kharid-ib from Al Kharid Palace, but the real one this time")
  steps[20] = DetailedStep:new(self, "Ozan suggested that I should talk with Shantay at Shantay Pass, south of Al Kharid Palace")
  steps[25] = DetailedStep:new(self, "Head through Shantay Pass into the desert")
  steps[30] = DetailedStep:new(self, "Talk to Ozan just south of Shantay Pass")
  steps[35] = DetailedStep:new(self, "Ozan might have some ideas if I get stuck")
  steps[40] = DetailedStep:new(self, "Collect Ozan, then head south-west from the Het sundial to see what has been uncovered")
  steps[45] = DetailedStep:new(self, "I must search nearby the second sundial for the broken gnomon")
  steps[50] = DetailedStep:new(self, "One of them is carrying the broken part of the second sundial")
  steps[55] = DetailedStep:new(self, "Fix the second sundial")
  steps[57] = DetailedStep:new(self, "Solve the second sundial, much like I did the first")
  steps[60] = DetailedStep:new(self, "Collect Ozan and search for whatever was uncovered by the Apmeken sundial")
  steps[65] = DetailedStep:new(self, "Lost the third sundial's gnomon and the Kharid-ib in the quicksand; recover the gnomon.")
  steps[67] = DetailedStep:new(self, "I've got to solve the third sundial - the one in the small underground chamber beneath the quicksand trap.")
  steps[70] = DetailedStep:new(self, "Slowly lead Ozan through the long, dark tunnel leading away from the third sundial")
  steps[75] = DetailedStep:new(self, "Ozan thinks the Kharid-ib was rolled up by one of them, so I need to start slicing them open")
  steps[80] = DetailedStep:new(self, "When the Kharid-ib was freed from its disgusting prison, it let off another screech")
  steps[85] = DetailedStep:new(self, "I should talk with Leela and Ozan by the fourth sundial to see what she's been up to while Ozan and I were in Al Kharid.")
  steps[90] = DetailedStep:new(self, "Of course, the fourth sundial is also broken")
  steps[92] = DetailedStep:new(self, "Solve the fourth and - hopefully - final sundial")
  steps[95] = DetailedStep:new(self, "Ozan and I need to head where the final sundial pointed and confront the kidnappers")
  steps[100] = DetailedStep:new(self, "Ozan and Leela will assist me from the sidelines")
  steps[105] = DetailedStep:new(self, "With Apep and Heru defeated, I am free to rescue Prince Ali")
  steps[110] = DetailedStep:new(self, "Talk with Osman in Al Kharid Palace about the prince's safe return")
  steps[112] = DetailedStep:new(self, "Talk with Osman in Al Kharid Palace about what the future might bring")
  steps[115] = DetailedStep:new(self, "Talk to Osman about any rewards I can claim for my part in rescuing Prince Ali")
  steps[120] = DetailedStep:new(self, "Completed quest")
  return steps
end

function Ozan2:getRequiredItems() return self.itemReqs end

return Ozan2
