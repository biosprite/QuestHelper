local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class QuestNecromancyOrigins: QuestHelper
local QuestNecromancyOrigins = QuestHelper:new("Rune Mythos", "quest_necromancy_origins")

function QuestNecromancyOrigins:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function QuestNecromancyOrigins:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Malignius Mortifer in the City of Um")
  do
    local default = DetailedStep:new(self, "Started Malignius's lesson on the origins of necromancy")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_necromancy_origins_rasial_state", 0, "<="), DetailedStep:new(self, "Rasial is no longer present in the dark portal encounter"))
    cond:addStep(VarRequirement:player("quest_necromancy_origins_rasial_state", 1, "<="), DetailedStep:new(self, "Rasial is waiting inside the dark portal encounter"))
    steps[5] = cond
  end
  steps[10] = DetailedStep:new(self, "Finished the basics lesson and received pure essence from Malignius")
  steps[15] = DetailedStep:new(self, "Learned the necrotising ritual setup and headed to the ritual site")
  steps[20] = DetailedStep:new(self, "Performed the ritual and turned pure essence into impure essence")
  steps[22] = DetailedStep:new(self, "Met Rasial in the dark portal and unlocked necromancy runecrafting")
  steps[25] = DetailedStep:new(self, "Crafted spirit runes with impure essence and returned ready to learn incantations")
  steps[30] = DetailedStep:new(self, "Quest complete: learned Lesser Bone Shield and finished Malignius's lesson")
  return steps
end

function QuestNecromancyOrigins:getRequiredItems() return self.itemReqs end

return QuestNecromancyOrigins
