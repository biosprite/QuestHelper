local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class FishingContest: QuestHelper
local FishingContest = QuestHelper:new("Fishing Contest", "fishing_contest")

function FishingContest:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function FishingContest:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to the Dwarves at the tunnel entrances on either side of White Wolf Mountain")
  steps[2] = DetailedStep:new(self, "Fish at the spot by the willow tree and catch the biggest fish")
  steps[3] = DetailedStep:new(self, "Fish at the spot by the pipes and catch the biggest fish")
  steps[4] = DetailedStep:new(self, "Take the Trophy back to the Dwarf at the side of White Wolf Mountain and claim my reward")
  steps[5] = DetailedStep:new(self, "Won the Hemenster Fishing Competition")
  return steps
end

function FishingContest:getRequiredItems() return self.itemReqs end

return FishingContest
