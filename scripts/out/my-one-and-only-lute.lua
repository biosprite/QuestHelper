local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class NecromancyCityBandGuitar: QuestHelper
local NecromancyCityBandGuitar = QuestHelper:new("My One and Only Lute", "necromancy_city_band_guitar")

function NecromancyCityBandGuitar:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function NecromancyCityBandGuitar:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: ask Lady Grey about her missing guitar")
  steps[1] = DetailedStep:new(self, "Discussed Lady Grey's lost guitar and learned where to retrieve it")
  steps[2] = DetailedStep:new(self, "Defeated Dragith Nurn in the Lumbridge Catacombs and recovered the guitar")
  steps[3] = DetailedStep:new(self, "Returned Lady Grey's guitar and completed her sub-quest")
  return steps
end

function NecromancyCityBandGuitar:getRequiredItems() return self.itemReqs end

return NecromancyCityBandGuitar
