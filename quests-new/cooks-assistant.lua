local ItemRequirement = require("src/requirements/item")
local NpcStep = require("src/steps/npcstep")
local QuestHelper = require("src/core/helpers/quest")
local Step = require("src/steps/step")

local Coords = require("src/coords")

local CooksAssistant = QuestHelper.new("Cook's Assistant", "COOKS_ASSISTANT")

function CooksAssistant:loadSteps()
  log("in loadsteps")
  local steps = {}

  local start = NpcStep.new(self, 278, Coords.worldPoint(3209, 3215), "Speak with the cook in the Lumbridge kitchen.")
  start:addDialogStep("What's wrong?")
  steps[0] = start

  -- local reqs = {
  --   ItemRequirement.new("Egg", id.Obj.EGG),
  --   ItemRequirement.new("Bucket of Milk", id.Obj.BUCKET_MILK),
  --   ItemRequirement.new("Pot of Flour", id.Obj.POT_FLOUR),
  -- }
  local finish = Step.new(self, "Hand in the ingredients to the cook.")

  -- for _, r in ipairs(reqs) do
  --   finish:addRequirement(r)
  -- end
  --
  steps[1] = finish

  return steps
end

return CooksAssistant
