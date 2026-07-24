local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class QuestWendleConnections: QuestHelper
local QuestWendleConnections = QuestHelper:new("Visions of Havenhythe", "quest_wendle_connections")

function QuestWendleConnections:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function QuestWendleConnections:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to the bartender at the Rusty Anchor Tavern in Port Sarim")
  steps[3] = DetailedStep:new(self, "Spoke to the bartender and got a free mug of dragonfire mead")
  steps[6] = DetailedStep:new(self, "Drank the mead, passed out, and saw a vision of Havenhythe")
  steps[9] = DetailedStep:new(self, "Asked about the vision and learned Sullivan has heard of Havenhythe")
  steps[12] = DetailedStep:new(self, "Spoke to Sullivan, who also wants to travel to Havenhythe")
  steps[15] = DetailedStep:new(self, "Convinced Captain Lorris to take the voyage to Havenhythe")
  steps[18] = DetailedStep:new(self, "Arrived in Wendlewick and got directions to Adam from a local villager")
  steps[21] = DetailedStep:new(self, "Spoke to Adam and learned about the plan to build a lodestone")
  steps[24] = DetailedStep:new(self, "Met Shrine Tender Joanna at the Shrine of Inanna")
  steps[27] = DetailedStep:new(self, "Prayed at Inanna's altar and received her blessing")
  steps[30] = DetailedStep:new(self, "Returned to Joanna and discussed the blessing at the shrine")
  steps[33] = DetailedStep:new(self, "Reported back to Adam and convinced him to support the lodestone")
  steps[36] = DetailedStep:new(self, "Spoke to Zeke, who asked for help clearing juvenile boulder crabs")
  steps[39] = DetailedStep:new(self, "Killed 10 juvenile boulder crabs and brought Zeke 10 chunks of limestone")
  steps[42] = DetailedStep:new(self, "Spoke to Esther in the lighthouse and learned the best spot for the lodestone")
  steps[45] = DetailedStep:new(self, "Built the lodestone north of the Wendlewick lighthouse")
  steps[48] = DetailedStep:new(self, "Met the village leaders at the new lodestone and heard their thanks")
  steps[51] = DetailedStep:new(self, "Quest complete: helped Wendlewick form closer ties with the outside world")
  return steps
end

function QuestWendleConnections:getRequiredItems() return self.itemReqs end

return QuestWendleConnections
