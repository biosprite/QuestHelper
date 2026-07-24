local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class DeathPlateau: QuestHelper
local DeathPlateau = QuestHelper:new("Death Plateau", "death_plateau")

function DeathPlateau:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function DeathPlateau:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Denulth, commander of the Guard at the Burthorpe training ground")
  steps[5] = DetailedStep:new(self, "Once I am past that point I need to go north and look for the cave set into the wall of the cliff")
  steps[10] = DetailedStep:new(self, "Sabbot the dwarf thinks there could be an underground route to the plateau")
  steps[15] = DetailedStep:new(self, "Deliver her boots to Dunstan the smith at his house east of the castle in Burthorpe for repairs")
  steps[30] = DetailedStep:new(self, "Dunstan has given me the boots to return to Freda")
  steps[35] = DetailedStep:new(self, "Have a copy of the geological survey and should head to Sabbot's cave to find a good")
  steps[40] = DetailedStep:new(self, "I have a pickaxe on my tool belt to clear the rocks covering the passageway")
  steps[45] = DetailedStep:new(self, "I have opened up the passageway in Sabbot's cave, and I should explore it to the end to discover if it leads up to Death Plateau")
  steps[50] = DetailedStep:new(self, "However, there is a troll there, and I should look into dealing with them before I report back")
  steps[55] = DetailedStep:new(self, "Kill him, and quickly, before they alert any other trolls in the area")
  steps[60] = DetailedStep:new(self, "Head back through the tunnel, teleport or some other means and report my findings to Denulth")
  steps[65] = DetailedStep:new(self, "Have agreed to scout Death Plateau to try and find a new passage for the Imperial Guard")
  return steps
end

function DeathPlateau:getRequiredItems() return self.itemReqs end

return DeathPlateau
