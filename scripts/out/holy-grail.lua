local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class HolyGrail: QuestHelper
local HolyGrail = QuestHelper:new("Holy Grail", "holy_grail")

function HolyGrail:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function HolyGrail:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to King Arthur at Camelot Castle, north-west of Catherby")
  steps[2] = DetailedStep:new(self, "Start my quest by speaking to Merlin in his study next to the Camelot library for directions to it")
  steps[3] = DetailedStep:new(self, "Spoke to someone on a 'Holy Island' he can't remember")
  steps[7] = DetailedStep:new(self, "Found a weapon that can defeat him somehow")
  steps[8] = DetailedStep:new(self, "King Arthur gave me a magic golden feather to help locate Sir Percival - I should use it to find him!")
  steps[9] = DetailedStep:new(self, "Take it to Arthur")
  steps[10] = DetailedStep:new(self, "Completed quest")
  return steps
end

function HolyGrail:getRequiredItems() return self.itemReqs end

return HolyGrail
