local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")

---@class CooksAssistant: QuestHelper
local CooksAssistant = QuestHelper:new("Cook's Assistant", "COOKS_ASSISTANT")

function CooksAssistant:setupRequirements()
  local eggReq = ItemRequirement:new("Egg", id.Obj.EGG)
  local milkReq = ItemRequirement:new("Bucket of Milk", id.Obj.BUCKET_MILK)
  local flourReq = ItemRequirement:new("Pot of Flour", id.Obj.POT_FLOUR)

  self.itemReqs = { eggReq, milkReq, flourReq }
end

function CooksAssistant:loadSteps()
  local steps = {}
  local cookCoord = Coords.worldPoint(3209, 3215)
  local cookId = id.NPC.COOK

  local start = NpcStep:new(self, "Speak with the cook in the Lumbridge kitchen.", cookId, cookCoord):addDialogStep("What's wrong?")
  steps[0] = start

  local finish = NpcStep:new(self, "Hand in the ingredients to the cook.", id.NPC.COW)
    :addItemRequirements(self.itemReqs)
    :addSafeTiles(CoordGrid.new(0, 50, 50, 27, 42))
  steps[1] = finish

  return steps
end

function CooksAssistant:getRequiredItems() return self.itemReqs end

return CooksAssistant
