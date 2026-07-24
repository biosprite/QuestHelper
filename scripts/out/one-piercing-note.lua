local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class OnePiercingNote: QuestHelper
local OnePiercingNote = QuestHelper:new("One Piercing Note", "one_piercing_note")

function OnePiercingNote:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function OnePiercingNote:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Sister Catherina outside the Abbey of Saint Elspeth Citharede")
  do
    local default = DetailedStep:new(self, "Reported to Abbess Benita and began investigating Sister Anna's murder")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("opn_clue_broken_glass", 0, "<="), DetailedStep:new(self, "Have not yet inspected the broken glass in Sister Anna's cell"))
    cond:addStep(VarRequirement:player("opn_clue_broken_glass", 1, "<="), DetailedStep:new(self, "Inspected the broken glass in Sister Anna's cell"))
    steps[10] = cond
  end
  steps[30] = DetailedStep:new(self, "Finished the first investigation and returned to Abbess Benita")
  do
    local default = DetailedStep:new(self, "Followed the scream and reached the abbey basement")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("opn_clue_cecilia_details", 0, "<="), DetailedStep:new(self, "Have not yet pressed Sister Cecilia for more details"))
    cond:addStep(VarRequirement:player("opn_clue_cecilia_details", 1, "<="), DetailedStep:new(self, "Pressed Sister Cecilia for more details"))
    steps[31] = cond
  end
  steps[50] = DetailedStep:new(self, "Finished the second investigation and reported back to Abbess Benita")
  steps[61] = DetailedStep:new(self, "Brought Sister Catherina inside and found her murdered at the abbey gate")
  steps[70] = DetailedStep:new(self, "Inspected Sister Catherina's body and returned to Abbess Benita")
  steps[71] = DetailedStep:new(self, "Started the dummy trap by moving the candelabrum in the basement")
  steps[72] = DetailedStep:new(self, "Added the cabbage head to the dummy applicant")
  steps[73] = DetailedStep:new(self, "Dressed the dummy with robes from the robe cabinet")
  steps[74] = DetailedStep:new(self, "Hid in the robe cabinet to wait for the killer")
  steps[80] = DetailedStep:new(self, "Drew the killer out and began the chase through the abbey")
  steps[83] = DetailedStep:new(self, "Caught up with the killer and followed her up the tower")
  steps[84] = DetailedStep:new(self, "Reached the tower top confrontation with Sister Debora in danger")
  steps[85] = DetailedStep:new(self, "Defeated the killer without letting her harm Sister Debora")
  steps[92] = DetailedStep:new(self, "Decided the killer's fate and prepared to report back to Abbess Benita")
  steps[100] = DetailedStep:new(self, "Quest complete: returned to Abbess Benita and solved the murders")
  return steps
end

function OnePiercingNote:getRequiredItems() return self.itemReqs end

return OnePiercingNote
