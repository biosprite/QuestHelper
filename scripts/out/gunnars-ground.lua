local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class GunnarsGround: QuestHelper
local GunnarsGround = QuestHelper:new("Gunnar's Ground", "gunnars_ground")

function GunnarsGround:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function GunnarsGround:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Dororan, the dwarf just outside the barbarian village")
  steps[10] = DetailedStep:new(self, "I met an unhappy dwarf named Dororan just outside the barbarian village")
  steps[15] = DetailedStep:new(self, "Ring from Jeffery")
  steps[20] = DetailedStep:new(self, "Dororan wants me to engrave the words 'Gudrun the Fair, Gudrun the Fiery' onto the gold ring with a chisel")
  steps[25] = DetailedStep:new(self, "Show the engraved ring to Dororan, outside the barbarian village")
  steps[30] = DetailedStep:new(self, "He asked that I not reveal that he is a dwarf just yet")
  steps[35] = DetailedStep:new(self, "He can be found at the longhouse in the barbarian village")
  steps[40] = DetailedStep:new(self, "He told me to ask Gudrun in the barbarian village what someone called Gunnar would think")
  steps[45] = DetailedStep:new(self, "Gudrun suggested I see if Dororan, outside the barbarian village, can think of anything to help convince Gunthor")
  steps[65] = DetailedStep:new(self, "Check how he's getting on")
  steps[70] = DetailedStep:new(self, "Take the poem to Gudrun in the barbarian village and ask her to read it to her father")
  steps[75] = DetailedStep:new(self, "Spoke to Gudrun in the barbarian village once I'm ready for her to read the poem to her father")
  steps[100] = DetailedStep:new(self, "Spoke to Gudrun or Dororan in the barbarian village about how the recital went")
  return steps
end

function GunnarsGround:getRequiredItems() return self.itemReqs end

return GunnarsGround
