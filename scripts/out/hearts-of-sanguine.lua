local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class QuestWendleSanguine: QuestHelper
local QuestWendleSanguine = QuestHelper:new("Hearts of Sanguine", "quest_wendle_sanguine")

function QuestWendleSanguine:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function QuestWendleSanguine:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Adam at his house in Wendlewick")
  steps[3] = DetailedStep:new(self, "Told Adam about the vision and agreed to investigate strange events around Wendlewick")
  do
    local default = DetailedStep:new(self, "Finished investigating Raz and Gefen's leads and reported the findings to Adam")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_wendle_sanguine_speak_to_gefen", 0, "<="), DetailedStep:new(self, "Need to question Gefen at the Burnt Lobster Tavern"))
    cond:addStep(VarRequirement:player("quest_wendle_sanguine_speak_to_gefen", 1, "<="), DetailedStep:new(self, "Gefen sent you to question Matthew, Jacob, and Miriam"))
    cond:addStep(VarRequirement:player("quest_wendle_sanguine_speak_to_gefen", 2, "<="), DetailedStep:new(self, "Finished Gefen's lead and learned a mysterious woman recently arrived in town"))
    steps[6] = cond
  end
  steps[9] = DetailedStep:new(self, "Spoke to Farmer Rachel and learned her sheep were vanishing mysteriously")
  steps[12] = DetailedStep:new(self, "Followed the blood trail from the farm to the blighted cave and encountered Anya")
  steps[15] = DetailedStep:new(self, "Spoke to Anya and learned she claims to be fighting the Sanguine, not serving it")
  steps[18] = DetailedStep:new(self, "Esther agreed to help create a potion that resists the Sanguine")
  steps[21] = DetailedStep:new(self, "Gathered the potion ingredients and brought them back to Esther")
  steps[24] = DetailedStep:new(self, "Brewed the antisanguine in Esther's study")
  steps[27] = DetailedStep:new(self, "Tested a small dose of antisanguine and got a violent failure")
  steps[30] = DetailedStep:new(self, "Tested a large dose of antisanguine and got an explosive failure")
  steps[33] = DetailedStep:new(self, "Tested a medium dose of antisanguine successfully")
  steps[36] = DetailedStep:new(self, "Returned to Anya and planned the next move")
  steps[39] = DetailedStep:new(self, "Found Liat and secured help forging a havensilver weapon")
  steps[42] = DetailedStep:new(self, "Spoke to Gidon at the Highweald Forest mine")
  steps[45] = DetailedStep:new(self, "Delivered the copper and tin ore that Liat needed")
  steps[48] = DetailedStep:new(self, "Spoke to Liat again after bringing the ore")
  steps[51] = DetailedStep:new(self, "Returned to Gidon after he exposed the mine's inner passage")
  steps[54] = DetailedStep:new(self, "Mined havensilver ore and brought it back to Liat")
  steps[57] = DetailedStep:new(self, "Learned how to forge a traditional havensilver greatsword")
  steps[60] = DetailedStep:new(self, "Forged the havensilver greatsword")
  steps[63] = DetailedStep:new(self, "Returned to the cave and regrouped with Anya, Adam, Esther, and Zeke")
  steps[66] = DetailedStep:new(self, "Destroyed the Sanguine heart with the havensilver greatsword")
  steps[69] = DetailedStep:new(self, "Spoke to Anya and Zeke outside the cave after the victory")
  steps[72] = DetailedStep:new(self, "Reported the victory to Adam in Wendlewick")
  steps[75] = DetailedStep:new(self, "Quest complete: Wendlewick is safe from the Sanguine for now")
  return steps
end

function QuestWendleSanguine:getRequiredItems() return self.itemReqs end

return QuestWendleSanguine
