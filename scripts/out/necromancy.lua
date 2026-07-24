local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class QuestNecromancyTutorial: QuestHelper
local QuestNecromancyTutorial = QuestHelper:new("Necromancy!", "quest_necromancy_tutorial")

function QuestNecromancyTutorial:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function QuestNecromancyTutorial:loadSteps()
  local steps = {}
  steps[5] = DetailedStep:new(self, "Quest start: inspect the white-light portal north of Draynor")
  steps[10] = DetailedStep:new(self, "Tried entering the portal and triggered the floating sword")
  steps[15] = DetailedStep:new(self, "Arrived in Death's office after the sword attack")
  steps[20] = DetailedStep:new(self, "Spoke to Death about the sword and necromantic aura")
  steps[25] = DetailedStep:new(self, "Confront Rasial in the City of Um")
  steps[30] = DetailedStep:new(self, "Talk to Death about Rasial")
  steps[35] = DetailedStep:new(self, "Learned Rasial chose me as his necromancy apprentice")
  steps[40] = DetailedStep:new(self, "Meet Lupe and Sostratus")
  steps[45] = DetailedStep:new(self, "Meet Malignius and learn rituals")
  steps[50] = DetailedStep:new(self, "Perform the communion ritual")
  steps[55] = DetailedStep:new(self, "Brought Ted to Um with a communion ritual")
  steps[60] = DetailedStep:new(self, "Unlocked a necromancy talent after defeating ghost trolls")
  steps[65] = DetailedStep:new(self, "Discussed the fight ahead with Death and the Um residents")
  steps[70] = DetailedStep:new(self, "Completed the tutorial quest")
  return steps
end

function QuestNecromancyTutorial:getRequiredItems() return self.itemReqs end

return QuestNecromancyTutorial
