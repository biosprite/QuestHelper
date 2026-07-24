local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Ozan1: QuestHelper
local Ozan1 = QuestHelper:new("Stolen Hearts", "ozan1")

function Ozan1:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Ozan1:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Ozan can be found standing outside the Skullery in north-west Draynor Village")
  steps[5] = DetailedStep:new(self, "Convince Khnum to let me join the Skulls - a collective of thieves and mercenaries")
  steps[10] = DetailedStep:new(self, "Talk to Khnum and pass his theory test before he'll consider me to join his gang")
  steps[15] = DetailedStep:new(self, "Now that I'm a Skulls recruit, I need to find out from Khnum what jobs they have in the works.")
  steps[20] = DetailedStep:new(self, "Khnum has now set me a practical test")
  steps[25] = DetailedStep:new(self, "Ozan has suggested that we should trail Khnum to the Skulls' HQ")
  steps[30] = DetailedStep:new(self, "Ozan and I need to confront Khnum in Draynor's old jail in south-east Draynor Village,")
  steps[35] = DetailedStep:new(self, "Use threats to interrogate Khnum in order to get him to spill the beans")
  steps[40] = DetailedStep:new(self, "Now that Khnum is broken, I need to pump him for information about the kidnapping of Prince Ali .")
  steps[45] = DetailedStep:new(self, "Ozan and I need to head south of the jail to confront the kidnappers")
  steps[50] = DetailedStep:new(self, "Ozan, Leela and I need to defeat the three Skulls mercenaries on Draynor's shoreline")
  steps[55] = DetailedStep:new(self, "Ozan, Leela and I need to figure out what to do next, now that the kidnappers have escaped with Prince Ali. I should talk to them on Draynor's shoreline, south of the old jail .")
  steps[60] = DetailedStep:new(self, "Ozan and I need to travel together to Al Kharid, which is east of Draynor, beyond")
  steps[65] = DetailedStep:new(self, "We need to get into Al Kharid palace and find Spymaster Osman")
  steps[70] = DetailedStep:new(self, "Ozan has come up with a plan to break into the palace")
  steps[72] = DetailedStep:new(self, "We made it as far as the bank roof, but we need to find a way into the palace from there")
  steps[75] = DetailedStep:new(self, "When we reached the emir's bedroom window, Ozan thought he heard something worth listening to. We should make our way back up there .")
  steps[80] = DetailedStep:new(self, "Ozan thinks we should steal the Kharid-ib ourselves")
  steps[85] = DetailedStep:new(self, "In the diamond room is a complicated-looking security mechanism")
  steps[90] = DetailedStep:new(self, "Now we have the diamond, Ozan and I must try to make our escape")
  steps[95] = DetailedStep:new(self, "I'm not sure if we've entirely convinced Osman of our intentions, but he's asked us to recount our story to the emir ! If the emir doesn't believe us, we're done for.")
  steps[100] = DetailedStep:new(self, "Osman now believes us, and is trying to think up a plan to rescue Prince Ali that does not conflict with the emir's final order. I should go to the palace throne room and talk to him .")
  steps[105] = DetailedStep:new(self, "Completed quest")
  return steps
end

function Ozan1:getRequiredItems() return self.itemReqs end

return Ozan1
