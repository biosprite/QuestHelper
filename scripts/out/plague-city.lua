local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class PlagueCity: QuestHelper
local PlagueCity = QuestHelper:new("Plague City", "plague_city")

function PlagueCity:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function PlagueCity:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Edmond who is in East Ardougne")
  steps[1] = DetailedStep:new(self, "Get some Dwellberries for Alrena so she can make me a Gasmask.I'm told I'll find some")
  steps[2] = DetailedStep:new(self, "Talk to Edmond about getting into West Ardougne")
  steps[7] = DetailedStep:new(self, "Used Water to soften the ground in Edmond's garden before I can dig into it")
  steps[8] = DetailedStep:new(self, "Find a way out of the sewers and into West Ardougne")
  steps[9] = DetailedStep:new(self, "I've tied a rope to the sewer grill but I need help to pull it off")
  steps[20] = DetailedStep:new(self, "Edmond told me to look out for an old family friend named Jethick")
  steps[22] = DetailedStep:new(self, "I've spoken to Jethick, he thinks Elena was staying with the Rehnison Family, in a timber house to the north of the city")
  steps[23] = DetailedStep:new(self, "Milli said it was to the south of the city")
  steps[24] = DetailedStep:new(self, "I need clearance from either the Head Mourner or Bravek to get into the Plague House")
  steps[27] = DetailedStep:new(self, "Bring Bravek the Hangover Cure when I work it out / Get into the Plague House and find Elena")
  steps[28] = DetailedStep:new(self, "Go and spoke to Edmond again")
  steps[29] = DetailedStep:new(self, "Completed quest")
  return steps
end

function PlagueCity:getRequiredItems() return self.itemReqs end

return PlagueCity
