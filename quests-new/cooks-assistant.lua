local ItemRequirement = require("src/requirements/item")
local NpcStep = require("src/steps/npcstep")
local QuestHelper = require("src/core/helpers/quest")

local Coords = require("src/coords")

---@class CooksAssistant: QuestHelper
local CooksAssistant = QuestHelper:new("Cook's Assistant", "COOKS_ASSISTANT")

function CooksAssistant:setupRequirements()
  self.eggReq = ItemRequirement:new("Egg", id.Obj.EGG)
  self.milkReq = ItemRequirement:new("Bucket of Milk", id.Obj.BUCKET_MILK)
  self.flourReq = ItemRequirement:new("Pot of Flour", id.Obj.POT_FLOUR)
end

function CooksAssistant:loadSteps()
  local steps = {}

  local start = NpcStep:new(self, "Speak with the cook in the Lumbridge kitchen.", 278, Coords.worldPoint(3209, 3215))
  start:addDialogStep("What's wrong?")
  steps[0] = start

  local finish = NpcStep:new(self, "Hand in the ingredients to the cook.", 278, Coords.worldPoint(3209, 3215))

  finish:addRequirement(self.eggReq)
  finish:addRequirement(self.milkReq)
  finish:addRequirement(self.flourReq)

  steps[1] = finish

  for k, v in pairs(steps) do
    log(k, v.text)
  end
  return steps
end

function CooksAssistant:getItemRequirements()
  return {
    self.eggReq,
    self.milkReq,
    self.flourReq,
  }
end

return CooksAssistant
