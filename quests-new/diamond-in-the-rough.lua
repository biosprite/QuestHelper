local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local Zone = Coords.Zone
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new

---@class DiamondInTheRough : QuestHelper
local DiamondInTheRough = QuestHelper:new("Diamond in the Rough", "OZAN2")

function DiamondInTheRough:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = {}
end

function DiamondInTheRough:setupZones() self.palace = Zone:new(C(0, 51, 49, 39, 13), C(0, 51, 49, 19, 38)) end

function DiamondInTheRough:setupSteps()
  self.step0 = NpcStep:new(self, "Talk to Osman in Al Kharid palace", id.NPC.Osman)
  self.step5 = DetailedStep:new(self, "Tell him that Osman might have a plan")
  self.step10 = DetailedStep:new(self, "Ozan and I need to go to Al Kharid palace's diamond vault and spoke to Osman")
  self.step15 = DetailedStep:new(
    self,
    "We're back where we were! Ozan and I need to steal the Kharid-ib from Al Kharid Palace, but the real one this time"
  )
  self.step20 = DetailedStep:new(self, "Ozan suggested that I should talk with Shantay at Shantay Pass, south of Al Kharid Palace")
  self.step25 = DetailedStep:new(self, "Head through Shantay Pass into the desert")
  self.step30 = DetailedStep:new(self, "Talk to Ozan just south of Shantay Pass")
  self.step35 = DetailedStep:new(self, "Ozan might have some ideas if I get stuck")
  self.step40 = DetailedStep:new(self, "Collect Ozan, then head south-west from the Het sundial to see what has been uncovered")
  self.step45 = DetailedStep:new(self, "I must search nearby the second sundial for the broken gnomon")
  self.step50 = DetailedStep:new(self, "One of them is carrying the broken part of the second sundial")
  self.step55 = DetailedStep:new(self, "Fix the second sundial")
  self.step57 = DetailedStep:new(self, "Solve the second sundial, much like I did the first")
  self.step60 = DetailedStep:new(self, "Collect Ozan and search for whatever was uncovered by the Apmeken sundial")
  self.step65 = DetailedStep:new(self, "Lost the third sundial's gnomon and the Kharid-ib in the quicksand; recover the gnomon.")
  self.step67 =
    DetailedStep:new(self, "I've got to solve the third sundial - the one in the small underground chamber beneath the quicksand trap.")
  self.step70 = DetailedStep:new(self, "Slowly lead Ozan through the long, dark tunnel leading away from the third sundial")
  self.step75 = DetailedStep:new(self, "Ozan thinks the Kharid-ib was rolled up by one of them, so I need to start slicing them open")
  self.step80 = DetailedStep:new(self, "When the Kharid-ib was freed from its disgusting prison, it let off another screech")
  self.step85 = DetailedStep:new(
    self,
    "I should talk with Leela and Ozan by the fourth sundial to see what she's been up to while Ozan and I were in Al Kharid."
  )
  self.step90 = DetailedStep:new(self, "Of course, the fourth sundial is also broken")
  self.step92 = DetailedStep:new(self, "Solve the fourth and - hopefully - final sundial")
  self.step95 = DetailedStep:new(self, "Ozan and I need to head where the final sundial pointed and confront the kidnappers")
  self.step100 = DetailedStep:new(self, "Ozan and Leela will assist me from the sidelines")
  self.step105 = DetailedStep:new(self, "With Apep and Heru defeated, I am free to rescue Prince Ali")
  self.step110 = DetailedStep:new(self, "Talk with Osman in Al Kharid Palace about the prince's safe return")
  self.step112 = DetailedStep:new(self, "Talk with Osman in Al Kharid Palace about what the future might bring")
  self.step115 = DetailedStep:new(self, "Talk to Osman about any rewards I can claim for my part in rescuing Prince Ali")
  self.step120 = DetailedStep:new(self, "Completed quest")
end

function DiamondInTheRough:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[5] = self.step5
  steps[10] = self.step10
  steps[15] = self.step15
  steps[20] = self.step20
  steps[25] = self.step25
  steps[30] = self.step30
  steps[35] = self.step35
  steps[40] = self.step40
  steps[45] = self.step45
  steps[50] = self.step50
  steps[55] = self.step55
  steps[57] = self.step57
  steps[60] = self.step60
  steps[65] = self.step65
  steps[67] = self.step67
  steps[70] = self.step70
  steps[75] = self.step75
  steps[80] = self.step80
  steps[85] = self.step85
  steps[90] = self.step90
  steps[92] = self.step92
  steps[95] = self.step95
  steps[100] = self.step100
  steps[105] = self.step105
  steps[110] = self.step110
  steps[112] = self.step112
  steps[115] = self.step115
  steps[120] = self.step120

  return steps
end

function DiamondInTheRough:getRequiredItems() return self.itemReqs end

function DiamondInTheRough:getSections()
  return {
    Section:new("Stealing the diamond yet again", {}),
    Section:new("Following the sundials", {}),
    Section:new("The Kalphite Nursery", {}),
    Section:new("Encountering Lady Keli", {}),
  }
end

return DiamondInTheRough
