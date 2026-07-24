local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Trail: QuestHelper
local Trail = QuestHelper:new("You Are It", "trail")

function Trail:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Trail:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: investigate McGrubor's Wood")
  steps[5] = DetailedStep:new(self, "Found the mysterious clue and met the double agent")
  steps[10] = DetailedStep:new(self, "Accepted the clue scroll trail and set out to investigate it")
  steps[15] = DetailedStep:new(self, "Showed the clue to Reldo, who signed it and revealed the next stage")
  steps[20] = DetailedStep:new(self, "Solved the Lumbridge Castle clue and saw Uri's first memory")
  steps[25] = DetailedStep:new(self, "Dug up the casket in Lumbridge graveyard and faced the double agent again")
  steps[30] = DetailedStep:new(self, "Followed the map clue to the Rimmington house portal and saw another vision")
  steps[35] = DetailedStep:new(self, "Found the hidden key in Draynor Manor and opened the duchess's casket")
  do
    local default = DetailedStep:new(self, "Used the clue and necklace scan to find Charos's hidden chamber")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("quest_trail_charos_entrance_found", 0, "<="), DetailedStep:new(self, "Hidden entrance not found yet"))
    cond:addStep(VarRequirement:player("quest_trail_charos_entrance_found", 1, "<="), DetailedStep:new(self, "Found the hidden entrance"))
    cond:addStep(VarRequirement:player("quest_trail_charos_entrance_found", 2, "<="), DetailedStep:new(self, "Secured a rope and opened a safe way down"))
    steps[40] = cond
  end
  steps[45] = DetailedStep:new(self, "Entered the chamber and uncovered Charos's coffin and Uri's theft")
  steps[50] = DetailedStep:new(self, "Questioned the double agent and learned a wishbringer must be destroyed")
  steps[55] = DetailedStep:new(self, "Smashed the correct jade wishbringer and restored Uri")
  steps[60] = DetailedStep:new(self, "Quest complete: spoke to Uri and learned Charos cursed him")
  return steps
end

function Trail:getRequiredItems() return self.itemReqs end

return Trail
