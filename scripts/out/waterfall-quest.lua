local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Waterfall: QuestHelper
local Waterfall = QuestHelper:new("Waterfall Quest", "waterfall")

function Waterfall:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Waterfall:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to Almera in her house next to the Baxtorian Falls")
  steps[1] = DetailedStep:new(self, "She said I could use the raft at the back of the house to try and find him")
  steps[2] = DetailedStep:new(self, "The boy, Hudon's looking for treasure in the waterfall / Maybe I need to do a little research")
  steps[3] = DetailedStep:new(self, "I found a book in the tourist office about Baxtorian")
  steps[4] = DetailedStep:new(self, "From what I understand Glarial's pebble was hidden in a cave under the Tree Gnome Village by Golrie's ancestors")
  steps[5] = DetailedStep:new(self, "Inside the tomb I found Glarial's amulet / Explore the caverns and see what I can find")
  steps[6] = DetailedStep:new(self, "The door must have been keyed to Glarial's amulet")
  steps[7] = DetailedStep:new(self, "The chalice is suspended in midair just out of reach")
  steps[8] = DetailedStep:new(self, "Putting runes on the pillars activated some ancient magic")
  steps[9] = DetailedStep:new(self, "Maybe I should try to finish casting the prehistoric spell")
  steps[10] = DetailedStep:new(self, "Using the Glarial's ashes as a counterweight, I was able to remove the treasure that had been left in the chalice. QUEST COMPLETE!")
  return steps
end

function Waterfall:getRequiredItems() return self.itemReqs end

return Waterfall
