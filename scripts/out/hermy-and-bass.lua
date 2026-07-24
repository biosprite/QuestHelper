local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class NecromancyCityBandDrums: QuestHelper
local NecromancyCityBandDrums = QuestHelper:new("Hermy and Bass", "necromancy_city_band_drums")

function NecromancyCityBandDrums:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function NecromancyCityBandDrums:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: ask Lady Grey where to find the drummer")
  do
    local default = DetailedStep:new(self, "Started hunting Hermod for the Spirit of Rhythm's animated drumsticks")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_drummer_state", 0, "<="), DetailedStep:new(self, "The Spirit of Rhythm is not at the bandstand yet"))
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_drummer_state", 1, "<="), DetailedStep:new(self, "The Spirit of Rhythm is at the bandstand"))
    steps[1] = cond
  end
  do
    local default = DetailedStep:new(self, "Using the drumsticks to track down and recover the four lost drums")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_drum1_found", 0, "<="), DetailedStep:new(self, "The first drum is still missing"))
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_drum1_found", 1, "<="), DetailedStep:new(self, "Recovered the first drum"))
    steps[2] = cond
  end
  steps[3] = DetailedStep:new(self, "Returned all four drums and set the kit back up at the bandstand")
  return steps
end

function NecromancyCityBandDrums:getRequiredItems() return self.itemReqs end

return NecromancyCityBandDrums
