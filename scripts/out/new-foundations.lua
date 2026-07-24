local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class QuestFortIntro: QuestHelper
local QuestFortIntro = QuestHelper:new("New Foundations", "quest_fort_intro")

function QuestFortIntro:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function QuestFortIntro:loadSteps()
  local steps = {}
  steps[15] = DetailedStep:new(self, "Travel to the Vale in the Wilderness, north of the King's Road")
  steps[20] = DetailedStep:new(self, "Speak to Bill")
  steps[25] = DetailedStep:new(self, "Build the Workshop, as directed by Bill")
  steps[30] = DetailedStep:new(self, "Spoke to Bill to find out what to do next")
  steps[35] = DetailedStep:new(self, "Find Aster Dunnet")
  steps[40] = DetailedStep:new(self, "Find Overseer Siv")
  steps[45] = DetailedStep:new(self, "Find Father Flint")
  steps[50] = DetailedStep:new(self, "Spoke to Bill at the Fort")
  steps[55] = DetailedStep:new(self, "Build the Walls, as directed by Bill")
  steps[60] = DetailedStep:new(self, "Spoke to Bill to find out what to do next")
  return steps
end

function QuestFortIntro:getRequiredItems() return self.itemReqs end

return QuestFortIntro
