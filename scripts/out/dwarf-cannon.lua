local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class DwarfCannon: QuestHelper
local DwarfCannon = QuestHelper:new("Dwarf Cannon", "dwarf_cannon")

function DwarfCannon:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function DwarfCannon:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: he is defending an area north-west of the Fishing Guild against goblin attack")
  do
    local default = DetailedStep:new(self, "Have repaired all the damaged stone walls.I should report back to Captain Lawgof")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("mcannon_railing1_fixed", 0, "<="), DetailedStep:new(self, "Wall section 1 is still damaged"))
    cond:addStep(VarRequirement:player("mcannon_railing1_fixed", 1, "<="), DetailedStep:new(self, "Wall section 1 has been repaired"))
    steps[1] = cond
  end
  steps[2] = DetailedStep:new(self, "Captain Lawgof has asked me to check up on his guards at the watchtower to the south of his camp")
  steps[3] = DetailedStep:new(self, "I went to the watchtower where I found the remains of Gilob")
  steps[4] = DetailedStep:new(self, "He sent me to find the goblin base, south-east of the camp")
  steps[5] = DetailedStep:new(self, "Next, I need to find the dwarf child, Lollk")
  steps[6] = DetailedStep:new(self, "I rescued Lollk and sent him back to the captain")
  steps[7] = DetailedStep:new(self, "Captain Lawgof has asked me to fix the multicannon")
  steps[8] = DetailedStep:new(self, "I've fixed the broken multicannon")
  steps[9] = DetailedStep:new(self, "He needs to know what ammunition the multicannon fires")
  steps[10] = DetailedStep:new(self, "Spoke to Captain Lawgof again")
  steps[11] = DetailedStep:new(self, "I helped the dwarves keep out the goblins, and found the remains of their friend")
  steps[12] = DetailedStep:new(self, "Quest complete")
  return steps
end

function DwarfCannon:getRequiredItems() return self.itemReqs end

return DwarfCannon
