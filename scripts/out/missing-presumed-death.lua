local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Sliske1: QuestHelper
local Sliske1 = QuestHelper:new("Missing, Presumed Death", "sliske1")

function Sliske1:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Sliske1:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Brother Samwell on the road to the temple north of Varrock Dig Site")
  steps[5] = DetailedStep:new(self, "Spoke to Brother Samwell on the road to the temple north of Varrock Dig Site")
  steps[6] = DetailedStep:new(self, "Found all the clues at the scene of the monks' murder")
  steps[7] = DetailedStep:new(self, "Have interrogated the Odd Old Man")
  steps[10] = DetailedStep:new(self, "See if the killer left a trail when they escaped")
  steps[11] = DetailedStep:new(self, "I have spoken to Blaze Sharpeye, but I should keep searching for clues to who killed the elf")
  steps[12] = DetailedStep:new(self, "Brother Samwell has suggested I seek out Wizard Valina at the Wizards' Tower - south of Draynor Village - so I can ask her about the clues I've found.")
  steps[13] = DetailedStep:new(self, "Make sure I get as much information from her as possible")
  steps[14] = DetailedStep:new(self, "Have gathered all the information from Wizard Valina")
  steps[15] = DetailedStep:new(self, "Continue speaking to Brother Samwell to see what he thinks about the killings")
  steps[20] = DetailedStep:new(self, "Talk to Icthlarin to find out why he is at the crime scene")
  steps[25] = DetailedStep:new(self, "Continue speaking to Icthlarin and join his cause")
  steps[30] = DetailedStep:new(self, "Help defeat the ambush of wights and then speak to Icthlarin")
  steps[31] = DetailedStep:new(self, "Continue speaking to Icthlarin and figure out how Sliske is linked to the crime scenes")
  steps[35] = DetailedStep:new(self, "Talk to Icthlarin about what to do next")
  steps[40] = DetailedStep:new(self, "Used the invitation box in order to teleport to the Empyrean Citadel")
  steps[45] = DetailedStep:new(self, "Talk to Icthlarin or some of the other people present at the citadel")
  steps[46] = DetailedStep:new(self, "Talk to some of the followers at the citadel or tell Icthlarin I am ready to move on")
  steps[50] = DetailedStep:new(self, "Watched Icthlarin enter the scene")
  steps[55] = DetailedStep:new(self, "Work my way through the chambers in search of Death")
  steps[60] = DetailedStep:new(self, "I entered a chamber with some kind of puzzle")
  steps[65] = DetailedStep:new(self, "Light and Shadow told me how to use the shadow puzzle")
  steps[70] = DetailedStep:new(self, "Now move on to the next chamber")
  steps[71] = DetailedStep:new(self, "I entered the next chamber where I found a statue of Death")
  steps[75] = DetailedStep:new(self, "I should solve the riddle given to me by the mask attached to the statue of Death in order to free Death .")
  steps[80] = DetailedStep:new(self, "Used it to enter the inner sanctum of the citadel")
  steps[85] = DetailedStep:new(self, "Rescue Death and return to Icthlarin to escape the citadel")
  steps[90] = DetailedStep:new(self, "Talk to Death and Icthlarin and see what they will do now")
  steps[95] = DetailedStep:new(self, "Talk to Brother Samwell about what happened")
  steps[100] = DetailedStep:new(self, "He gave me some rewards as thanks for helping him find the killer")
  return steps
end

function Sliske1:getRequiredItems() return self.itemReqs end

return Sliske1
