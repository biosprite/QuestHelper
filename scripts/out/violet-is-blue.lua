local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class Xmas18: QuestHelper
local Xmas18 = QuestHelper:new("Violet is Blue", "xmas18")

function Xmas18:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function Xmas18:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: investigate the Land of Snow portal on White Wolf Mountain")
  steps[5] = DetailedStep:new(self, "Met Violet on White Wolf Mountain and watched her flee through the portal")
  steps[10] = DetailedStep:new(self, "Caught up with Violet after surviving her snowball gauntlet")
  steps[11] = DetailedStep:new(self, "Found Violet safely and discovered her parents are yetis")
  steps[12] = DetailedStep:new(self, "Started hearing Violet's parents explain how they raised her")
  steps[15] = DetailedStep:new(self, "Agreed with Violet's parents to help take her to the festival")
  steps[20] = DetailedStep:new(self, "Told Violet the good news that the trip is happening")
  steps[25] = DetailedStep:new(self, "Started helping Violet pack for the journey")
  steps[30] = DetailedStep:new(self, "Finished packing Violet's things for the festival")
  steps[32] = DetailedStep:new(self, "Told Violet's parents that everyone is ready to leave")
  steps[35] = DetailedStep:new(self, "Set out from Violet's home and began the journey proper")
  steps[40] = DetailedStep:new(self, "Reached the dark forest and started helping frightened Violet through it")
  steps[43] = DetailedStep:new(self, "Tried giving Violet a firefly, but she ate it")
  do
    local default = DetailedStep:new(self, "Worked out the firefly plan and started coating the archways with maple syrup")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("xmas18_quest_fireflies_caught", 0, "<="), DetailedStep:new(self, "No fireflies caught yet for the forest lights"))
    cond:addStep(VarRequirement:player("xmas18_quest_fireflies_caught", 9, "<="), DetailedStep:new(self, "Still catching fireflies for the forest lights"))
    cond:addStep(VarRequirement:player("xmas18_quest_fireflies_caught", 10, "<="), DetailedStep:new(self, "Caught all 10 fireflies and can place them on the syruped trees"))
    steps[44] = cond
  end
  steps[45] = DetailedStep:new(self, "Lit the forest path well enough for Violet to keep moving")
  steps[48] = DetailedStep:new(self, "Reached the clearing at the end of the dark path")
  steps[50] = DetailedStep:new(self, "Found the headless ice golems and started making them new heads")
  steps[55] = DetailedStep:new(self, "Finished the forest challenge and set off toward the icy lake")
  steps[60] = DetailedStep:new(self, "Reached the lake and began solving how to cross the thin ice")
  steps[65] = DetailedStep:new(self, "Built roaring targets for Violet and thickened the ice enough to reach the centre")
  steps[70] = DetailedStep:new(self, "Found a barrel that can help Violet through the ice maze")
  steps[75] = DetailedStep:new(self, "Made it safely across the lake and onto the final stretch")
  steps[82] = DetailedStep:new(self, "Reached the steep slope just outside Yeti Town")
  do
    local default = DetailedStep:new(self, "Started building a sled so Violet can reach Yeti Town in style")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("xmas18_quest_stage_3_sled_progress", 0, "<="), DetailedStep:new(self, "Still need to choose a clear spot for the sled"))
    cond:addStep(VarRequirement:player("xmas18_quest_stage_3_sled_progress", 1, "<="), DetailedStep:new(self, "Picked the build spot and now need suitable sled material"))
    cond:addStep(VarRequirement:player("xmas18_quest_stage_3_sled_progress", 2, "<="), DetailedStep:new(self, "Found the main material and now need something to hold it together"))
    cond:addStep(VarRequirement:player("xmas18_quest_stage_3_sled_progress", 3, "<="), DetailedStep:new(self, "Secured the frame and now need suitable sled runners"))
    cond:addStep(VarRequirement:player("xmas18_quest_stage_3_sled_progress", 4, "<="), DetailedStep:new(self, "Added the runners and now need a light for the sled"))
    cond:addStep(VarRequirement:player("xmas18_quest_stage_3_sled_progress", 5, "<="), DetailedStep:new(self, "Found the lantern and now need fuel to light it"))
    cond:addStep(VarRequirement:player("xmas18_quest_stage_3_sled_progress", 6, "<="), DetailedStep:new(self, "Finished the sled build and should talk to Violet about naming it"))
    steps[85] = cond
  end
  steps[90] = DetailedStep:new(self, "Finished building and naming Violet's sled")
  steps[95] = DetailedStep:new(self, "Rode the sled into Yeti Town and arrived in style")
  steps[120] = DetailedStep:new(self, "Quest complete: introduced Violet to the other yeti children at the festival")
  return steps
end

function Xmas18:getRequiredItems() return self.itemReqs end

return Xmas18
