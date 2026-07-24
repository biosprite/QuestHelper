local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Owen1: QuestHelper
local Owen1 = QuestHelper:new("The Death of Chivalry", "owen1")

function Owen1:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Owen1:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "Quest start: speak to Sir Owen in the Edgeville Monastery garden")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("owen1_saradomin", 0, "<="), DetailedStep:new(self, "Saradomin has not appeared in the monastery garden"))
    cond:addStep(VarRequirement:player("owen1_saradomin", 1, "<="), DetailedStep:new(self, "Saradomin has appeared in the monastery garden"))
    steps[0] = cond
  end
  steps[5] = DetailedStep:new(self, "Accepted Saradomin's mission and need the Black Knight captain disguise")
  steps[10] = DetailedStep:new(self, "Spoke to Saradomin in disguise and were teleported to the Black Knights' Fortress")
  steps[15] = DetailedStep:new(self, "Entered the fortress and bluffed your way up to the first floor")
  steps[20] = DetailedStep:new(self, "Reached the first floor and kept the disguise intact")
  steps[25] = DetailedStep:new(self, "Reached the second floor and gained access to the ritual chamber tower")
  steps[30] = DetailedStep:new(self, "Brought Sir Owen to the ritual chamber in the tallest tower")
  steps[35] = DetailedStep:new(self, "Completed the ritual and started opening the portal")
  steps[40] = DetailedStep:new(self, "Entered the portal and reached the Black Knight campsite in the frozen tomb")
  steps[45] = DetailedStep:new(self, "Defeated the attacking Black Knights at the campsite")
  steps[50] = DetailedStep:new(self, "Looted a key and unlocked Dawn's cage")
  steps[55] = DetailedStep:new(self, "Rescued Dawn and learned her name")
  steps[60] = DetailedStep:new(self, "Spoke to Dawn again and heard more of her story")
  steps[65] = DetailedStep:new(self, "Learned about the blood sacrifice and moved into the crypt")
  steps[70] = DetailedStep:new(self, "Stepped on the pressure plate deeper in the tomb")
  steps[75] = DetailedStep:new(self, "Opened the crypt portcullis")
  steps[80] = DetailedStep:new(self, "Entered the artefact chamber with the Wand of Resurrection")
  steps[85] = DetailedStep:new(self, "Spoke to Fern, the centaur guardian")
  steps[90] = DetailedStep:new(self, "Defeated Fern and broke the first ward")
  steps[95] = DetailedStep:new(self, "Reached the wand pedestal behind the first ward")
  steps[100] = DetailedStep:new(self, "Solved the puzzle and broke the second ward")
  steps[105] = DetailedStep:new(self, "Fed blood to the final ward with Sir Owen")
  steps[110] = DetailedStep:new(self, "Spoke to Dawn after she stole the wand")
  steps[115] = DetailedStep:new(self, "Followed Dawn to the arena for the final confrontation")
  steps[120] = DetailedStep:new(self, "Defeated zombie Sir Owen and the other zombies")
  steps[125] = DetailedStep:new(self, "Forced open the wardroom portcullis")
  steps[130] = DetailedStep:new(self, "Returned to the crypt to pursue Dawn")
  steps[135] = DetailedStep:new(self, "Confronted Dawn in the crypt before the boss fight")
  steps[140] = DetailedStep:new(self, "Defeated Dawn and her undead army")
  steps[145] = DetailedStep:new(self, "Recovered the Wand of Resurrection from Dawn's corpse")
  steps[150] = DetailedStep:new(self, "Returned to Sir Owen's body with the wand")
  do
    local default = DetailedStep:new(self, "Faced Saradomin and chose what to do with the wand")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("owen1_wand", 1, "<="), DetailedStep:new(self, "Chose to give Saradomin the Wand of Resurrection"))
    cond:addStep(VarRequirement:player("owen1_wand", 2, "<="), DetailedStep:new(self, "Refused to hand over the wand, so Saradomin took it by force"))
    steps[155] = cond
  end
  steps[160] = DetailedStep:new(self, "Watched Saradomin resurrect Sir Owen and spoke with him")
  steps[165] = DetailedStep:new(self, "Sir Owen and Fern departed after the resurrection")
  steps[170] = DetailedStep:new(self, "Quest complete: finished The Death of Chivalry")
  return steps
end

function Owen1:getRequiredItems() return self.itemReqs end

return Owen1
