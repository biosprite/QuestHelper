local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class NecromancyCityBandTrumpet: QuestHelper
local NecromancyCityBandTrumpet = QuestHelper:new("Skelly By Everlight", "necromancy_city_band_trumpet")

function NecromancyCityBandTrumpet:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function NecromancyCityBandTrumpet:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "Quest start: ask Lady Grey where to find Murray the trumpeter")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_trumpeter_hint", 0, "<="), DetailedStep:new(self, "Still need Lady Grey's clue for how to lure Murray out"))
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_trumpeter_hint", 1, "<="), DetailedStep:new(self, "Know to use a speed-alteration ritual to make Murray appear"))
    steps[0] = cond
  end
  steps[1] = DetailedStep:new(self, "Found Murray and learned he wants an Everlight trumpet")
  steps[2] = DetailedStep:new(self, "Retrieved the trumpet and need to ensoul it so Murray accepts it")
  steps[3] = DetailedStep:new(self, "Delivered Murray's new trumpet and completed his sub-quest")
  return steps
end

function NecromancyCityBandTrumpet:getRequiredItems() return self.itemReqs end

return NecromancyCityBandTrumpet
