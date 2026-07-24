local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Qbd1: QuestHelper
local Qbd1 = QuestHelper:new("Song from the Depths", "qbd1")

function Qbd1:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Qbd1:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Lucille in Rimmington")
  steps[5] = DetailedStep:new(self, "Received the Restless Sleep potion and prepared to follow the Raptor into the dream world")
  steps[10] = DetailedStep:new(self, "Drank the potion, found Waylan's soul, and started following the dreaming souls")
  steps[15] = DetailedStep:new(self, "Tracked the souls into the caverns north-east of Rimmington")
  steps[16] = DetailedStep:new(self, "Navigated the caverns while racing the Raptor to find Waylan")
  steps[20] = DetailedStep:new(self, "Solved the cave-maze clues and the sea-creature song path")
  steps[22] = DetailedStep:new(self, "Found the dreaming souls again as they led further into the depths")
  steps[30] = DetailedStep:new(self, "Crossed the floor-symbol cave and kept following the dreaming souls")
  steps[35] = DetailedStep:new(self, "Followed the souls deeper after they moved on again")
  steps[45] = DetailedStep:new(self, "Found a way across the gap to continue through the sealed door route")
  steps[55] = DetailedStep:new(self, "Jumped into the chasm after the dreaming souls and the Raptor")
  steps[60] = DetailedStep:new(self, "Escaped the dragon's stomach and reached the source of the song")
  steps[75] = DetailedStep:new(self, "Quest complete: checked on Waylan and the other sleepers after escaping the dream")
  return steps
end

function Qbd1:getRequiredItems() return self.itemReqs end

return Qbd1
