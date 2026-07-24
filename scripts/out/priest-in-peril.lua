local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class PriestInPeril: QuestHelper
local PriestInPeril = QuestHelper:new("Priest in Peril", "priest_in_peril")

function PriestInPeril:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function PriestInPeril:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: talk to King Roald in Varrock Palace")
  steps[1] = DetailedStep:new(self, "Head there and investigate what's happened to him")
  steps[2] = DetailedStep:new(self, "He told me that there was an annoying dog below the temple, and has asked me to kill it for him")
  steps[3] = DetailedStep:new(self, "Tell King Roald everything's fine with Drezel now I have killed that dog for him, and claim my reward")
  steps[4] = DetailedStep:new(self, "I must return to the temple and find out what happened to the real Drezel, or the King will have me executed!")
  steps[5] = DetailedStep:new(self, "Found the key to his cell and free him!")
  steps[6] = DetailedStep:new(self, "Drezel has blessed for me some water from the River Salve")
  steps[7] = DetailedStep:new(self, "Spoke to Drezel again")
  steps[8] = DetailedStep:new(self, "Head downstairs to the monument like Drezel asked me to, and assess what damage has been done")
  steps[60] = DetailedStep:new(self, "Completed quest")
  return steps
end

function PriestInPeril:getRequiredItems() return self.itemReqs end

return PriestInPeril
