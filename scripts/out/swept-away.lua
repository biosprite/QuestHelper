local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class SweptAway: QuestHelper
local SweptAway = QuestHelper:new("Swept Away", "swept_away")

function SweptAway:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function SweptAway:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("swept_puzzle1", 0, "<="), DetailedStep:new(self, "Have not started Hetty's newt-and-crates broom task"))
    cond:addStep(VarRequirement:player("swept_puzzle1", 1, "<="), DetailedStep:new(self, "Spoke to Hetty and learned she wants a newt from her basement"))
    cond:addStep(VarRequirement:player("swept_puzzle1", 2, "<="), DetailedStep:new(self, "Spoke to Gus about the mixed-up newt and toad crates"))
    cond:addStep(VarRequirement:player("swept_puzzle1", 3, "<="), DetailedStep:new(self, "Working out the correct crate labels in Hetty's basement"))
    cond:addStep(VarRequirement:player("swept_puzzle1", 4, "<="), DetailedStep:new(self, "Sorted the crate labels and need to take a newt to Hetty"))
    cond:addStep(VarRequirement:player("swept_puzzle1", 5, "<="), DetailedStep:new(self, "Received broom ointment from Hetty and need to use it on Maggie's broom"))
    cond:addStep(VarRequirement:player("swept_puzzle1", 6, "<="), DetailedStep:new(self, "Completed Hetty's broom enchantment"))
    steps[20] = cond
  end
  do
    local default = DetailedStep:new(self, "Quest complete: Maggie thanked you and offered bowls of goulash as your reward")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("swept_member_enchant1", 0, "<="), DetailedStep:new(self, "Still need the Sorceress's Apprentice post-quest broom enchantment"))
    cond:addStep(VarRequirement:player("swept_member_enchant1", 1, "<="), DetailedStep:new(self, "Received the Sorceress's Apprentice post-quest broom enchantment"))
    steps[50] = cond
  end
  steps[60] = DetailedStep:new(self, "Quest complete: finished Maggie's goulash reward")
  return steps
end

function SweptAway:getRequiredItems() return self.itemReqs end

return SweptAway
