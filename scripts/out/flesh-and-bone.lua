local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class NecromancyCityBand: QuestHelper
local NecromancyCityBand = QuestHelper:new("Flesh and Bone", "necromancy_city_band")

function NecromancyCityBand:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function NecromancyCityBand:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "Quest start: ask Lady Grey about the missing pianist")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_pianist_hint", 0, "<="), DetailedStep:new(self, "Still need Lady Grey's clue for how to find Zommy"))
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_pianist_hint", 1, "<="), DetailedStep:new(self, "Know Zommy will appear later with the Former Master Crafter"))
    steps[0] = cond
  end
  steps[1] = DetailedStep:new(self, "Found Zommy and learned the piano needs a full set of replacement keys")
  do
    local default = DetailedStep:new(self, "Work with the Former Master Crafter to make replacement piano keys")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_piano_keys_earned_black", 35, "<="), DetailedStep:new(self, "Still need more black piano keys from the Former Master Crafter"))
    cond:addStep(VarRequirement:player("quest_necromancy_city_band_piano_keys_earned_black", 36, "<="), DetailedStep:new(self, "All 36 black piano keys have been made"))
    steps[2] = cond
  end
  steps[3] = DetailedStep:new(self, "Returned the finished keys and repaired Zommy's piano")
  return steps
end

function NecromancyCityBand:getRequiredItems() return self.itemReqs end

return NecromancyCityBand
