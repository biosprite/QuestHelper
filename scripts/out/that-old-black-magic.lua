local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class NecromancyCityBand: QuestHelper
local NecromancyCityBand = QuestHelper:new("That Old Black Magic", "necromancy_city_band")

function NecromancyCityBand:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function NecromancyCityBand:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Lady Grey at the City of Um bandstand")
  steps[1] = DetailedStep:new(self, "Met Lady Grey and started helping the band recover each missing instrument")
  steps[2] = DetailedStep:new(self, "Quest complete: reunited the band and got them playing again")
  return steps
end

function NecromancyCityBand:getRequiredItems() return self.itemReqs end

return NecromancyCityBand
