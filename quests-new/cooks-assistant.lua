local NpcStep = require("src/steps/npcstep")
local QuestHelper = require("src/core/helpers/quest")
local Step = require("src/steps/step")

local Coords = require("src/coords")

---@class CooksAssistant: QuestHelper
local CooksAssistant = QuestHelper.new()

function CooksAssistant:init()
  self.name = "Cook's Assistant"
  self.questConfigName = "COOKS_ASSISTANT"
end

function CooksAssistant:loadSteps()
  local steps = {}

  local start = NpcStep.new(self, 278, Coords.worldpoint())
end
