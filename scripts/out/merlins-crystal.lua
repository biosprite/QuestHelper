local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class MerlinsCrystal: QuestHelper
local MerlinsCrystal = QuestHelper:new("Merlin's Crystal", "merlins_crystal")

function MerlinsCrystal:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function MerlinsCrystal:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to King Arthur at Camelot Castle, north-west of Catherby")
  steps[1] = DetailedStep:new(self, "Asked the other Knights if they have any advice for me on how I should go about doing this")
  steps[2] = DetailedStep:new(self, "Gawain thinks this was the work of Morgan Le Faye who lives in an impenetrable fortress south of here full of renegade knights led by the evil Sir Mordred")
  steps[3] = DetailedStep:new(self, "There might be a way to enter with a delivery by sea")
  steps[4] = DetailedStep:new(self, "Summon the spirit Thrantax at a magic symbol as close to the Crystal as I can possibly find")
  steps[5] = DetailedStep:new(self, "He used his magic to weaken the crystal so that a blow from Excalibur would be able to shatter it for good")
  steps[6] = DetailedStep:new(self, "I freed Merlin by shattering the Crystal that trapped him")
  steps[7] = DetailedStep:new(self, "Completed quest")
  return steps
end

function MerlinsCrystal:getRequiredItems() return self.itemReqs end

return MerlinsCrystal
