local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Ariane1: QuestHelper
local Ariane1 = QuestHelper:new("Rune Mysteries", "ariane1")

function Ariane1:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Ariane1:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "Start: talk to Ariane in the entrance of the Wizards' Tower, south of Draynor")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("ariane1_speak_to_traiborn_hint", 1, "<="), DetailedStep:new(self, "Ariane asked me to speak to other wizards in case one of them knows something useful"))
    steps[0] = cond
  end
  steps[10] = DetailedStep:new(self, "Deal with the magic vortex that appeared in the Wizards' Tower library")
  steps[20] = DetailedStep:new(self, "Talk to Ariane in the Wizards' Tower library")
  steps[30] = DetailedStep:new(self, "Talk to Ariane outside the Wizards' Tower")
  steps[40] = DetailedStep:new(self, "Talk to wizards in the Wizards' Tower")
  do
    local default = DetailedStep:new(self, "Talk to Wizard Ellaron in the Wizards' Tower and find out how to get into the ruins of")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("ariane1_spoken_to_ellaron", 0, "<="), DetailedStep:new(self, "Ariane asked me to speak to Wizard Ellaron"))
    steps[50] = cond
  end
  steps[60] = DetailedStep:new(self, "Look for a book about magic and music in the Wizards' Tower library")
  steps[70] = DetailedStep:new(self, "Using information from the magic and music book and objects in the Wizards' Tower I should work out how to get the key to the ruins.")
  steps[80] = DetailedStep:new(self, "Take the old tower key to Ariane, who is outside the Wizards' Tower")
  steps[90] = DetailedStep:new(self, "I should open the door to the ruins of the old tower, which is on the east side of the Wizards' Tower island.")
  steps[100] = DetailedStep:new(self, "Talk to Ariane, who is in the ruins of the old Wizards' Tower")
  steps[101] = DetailedStep:new(self, "Find a way past the rune guardian in the ruins of the old Wizards' Tower")
  steps[110] = DetailedStep:new(self, "Find a way across the gap in the stairwell in the ruins of the old Wizards' Tower")
  steps[120] = DetailedStep:new(self, "Talk to Ariane in the spellcasting chamber in the old Wizards' Tower ruins")
  steps[130] = DetailedStep:new(self, "I need to draw a magical vortex into Ariane's magic circle and keep it there until she has examined it. I can attract the vortex by casting spells at it.")
  steps[140] = DetailedStep:new(self, "Talk to Ariane in the spellcasting chamber in the old Wizards' Tower ruins")
  steps[150] = DetailedStep:new(self, "Realised Sedridor's ritual had to be delayed")
  steps[160] = DetailedStep:new(self, "Delayed Sedridor and returned to Ariane")
  steps[170] = DetailedStep:new(self, "Quest complete")
  return steps
end

function Ariane1:getRequiredItems() return self.itemReqs end

return Ariane1
