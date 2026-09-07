local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local NpcStep = require("src/steps/npc")
local LocStep = require("src/steps/loc")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")

---@class ClockTower: QuestHelper
local ClockTower = QuestHelper:new("Clock Tower", "CLOCK_TOWER")

function ClockTower:setupRequirements()

  self.itemReqs = { }
end

function ClockTower:setupZones()

end

function ClockTower:setupSteps()
    do
      local default = DetailedStep:new(self, "Quest start: speak to Brother Kojo at the Clock Tower which is located South of Ardougne")

      local cond = ConditionalStep:new(self, default)
      cond:addStep(VarRequirement:player("clocktower_bluecog", 1, "<="), DetailedStep:new(self, "Talk to Brother Kojo and claim my reward"))
      self.step0 = cond
    end
    self.step8 = DetailedStep:new(self, "Completed quest")
end

function ClockTower:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[8] = self.step8

  return steps
end

function ClockTower:getRequiredItems() return self.itemReqs end

function ClockTower:getSections()
  return {
  }
end

function ClockTower:getRewards()
  return {
  }
end

return ClockTower
