local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Heartstealer: QuestHelper
local Heartstealer = QuestHelper:new("Heartstealer", "heartstealer")

function Heartstealer:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Heartstealer:loadSteps()
  local steps = {}
  steps[15] = DetailedStep:new(self, "Quest start: speak to Caelyn on the first floor of the house north of Edgeville bank")
  steps[25] = DetailedStep:new(self, "Help Caelyn in Edgeville with preparing for the heist")
  steps[40] = DetailedStep:new(self, "We should check out the basement at the Varrock museum gala")
  steps[45] = DetailedStep:new(self, "We need to find someone on the first floor at the Varrock museum gala who is willing to start a distraction .")
  steps[50] = DetailedStep:new(self, "We need to find more drink for the Drunken Dwarf at the Varrock museum gala")
  steps[55] = DetailedStep:new(self, "We need to ask the Drunken Dwarf at the Varrock museum gala to start a distraction")
  steps[60] = DetailedStep:new(self, "We should head down into the basement at the Varrock museum gala whilst the guards are distracted .")
  steps[65] = DetailedStep:new(self, "We need to remove the defences around the display case in the basement at the Varrock museum gala by disabling the power sources .")
  steps[85] = DetailedStep:new(self, "We should grab the ruby from the display case in the basement at the Varrock museum gala whilst the defences are down")
  return steps
end

function Heartstealer:getRequiredItems() return self.itemReqs end

return Heartstealer
