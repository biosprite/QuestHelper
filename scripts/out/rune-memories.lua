local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Ariane2: QuestHelper
local Ariane2 = QuestHelper:new("Rune Memories", "ariane2")

function Ariane2:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Ariane2:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Ariane in the ruins beneath the Wizards' Tower, south of Draynor")
  steps[3] = DetailedStep:new(self, "Talk to Ariane on a red vortex in the ruins beneath the Wizards' Tower, south of Draynor")
  steps[5] = DetailedStep:new(self, "I should use the prepared fire rune on a red vortex and the prepared air rune on a grey vortex in the ruins beneath the Wizards' Tower.")
  steps[10] = DetailedStep:new(self, "I can do this by using the glowing fire rune on the red chair and the glowing air rune on the grey chair")
  steps[15] = DetailedStep:new(self, "Talk to Ariane in the ruins beneath the Wizards' Tower")
  steps[16] = DetailedStep:new(self, "I should use the prepared runes on the appropriately-coloured vortices in the ruins beneath the Wizards' Tower.")
  steps[20] = DetailedStep:new(self, "I can do this by using the glowing law, nature, chaos and cosmic runes in front of the appropriate statues")
  steps[25] = DetailedStep:new(self, "Talk to Ariane in the ruins beneath the Wizards' Tower")
  steps[30] = DetailedStep:new(self, "Try to trigger a memory in one of the ruined studies beneath the Wizards' Tower")
  steps[35] = DetailedStep:new(self, "Talk to Ariane in the ruins beneath the Wizards' Tower")
  steps[40] = DetailedStep:new(self, "Try to trigger a memory in one of the ruined library beneath the Wizards' Tower")
  steps[45] = DetailedStep:new(self, "Talk to Ariane in the ruins beneath the Wizards' Tower")
  steps[50] = DetailedStep:new(self, "Look for document fragments in the ruins beneath the Wizards' Tower")
  steps[60] = DetailedStep:new(self, "I should try to trigger a memory by using the wraith-runes on the floor of the old tower spellcasting chamber. I should read the document fragments to work out how the glowing runes should be arranged.")
  steps[70] = DetailedStep:new(self, "Ariane has been struck by a magic blast and is in a coma")
  steps[80] = DetailedStep:new(self, "Work out how to draw the soul fragments out of Ariane in the Wizards' Tower")
  steps[90] = DetailedStep:new(self, "Talk to Ariane on the roof of the Wizards' Tower")
  steps[120] = DetailedStep:new(self, "Quest complete")
  return steps
end

function Ariane2:getRequiredItems() return self.itemReqs end

return Ariane2
