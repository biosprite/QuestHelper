local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class TreeGnomeVillage: QuestHelper
local TreeGnomeVillage = QuestHelper:new("Tree Gnome Village", "tree_gnome_village")

function TreeGnomeVillage:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function TreeGnomeVillage:loadSteps()
  local steps = {}
  steps[0] = DetailedStep:new(self, "Quest start: speak to Bolren in the centre of the Tree Gnome maze west of Port Khazard")
  steps[1] = DetailedStep:new(self, "Spoke to Bolren and learned Khazard troops stole an orb of protection")
  steps[2] = DetailedStep:new(self, "Spoke to Commander Montai and learned the orb is inside the Khazard stronghold")
  steps[3] = DetailedStep:new(self, "Brought Montai logs to strengthen the gnome defences")
  do
    local default = DetailedStep:new(self, "Secured the defences and started gathering tracker coordinates for the ballista")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("gnometracker_h", 0, "<="), DetailedStep:new(self, "Still missing the tracker with the height coordinate"))
    cond:addStep(VarRequirement:player("gnometracker_h", 1, "<="), DetailedStep:new(self, "Learned the height coordinate from a gnome tracker"))
    steps[4] = cond
  end
  steps[5] = DetailedStep:new(self, "Fired the ballista into the stronghold after finding the tracker coordinates")
  steps[6] = DetailedStep:new(self, "Recovered the stolen orb of protection from inside the breached stronghold")
  steps[7] = DetailedStep:new(self, "Returned the orb to Bolren and learned the remaining two were stolen in a new attack")
  do
    local default = DetailedStep:new(self, "Defeated the warlord and reclaimed the two remaining orbs")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("bolren_got_orbs", 0, "<="), DetailedStep:new(self, "Still carrying the last two orbs after defeating the warlord"))
    cond:addStep(VarRequirement:player("bolren_got_orbs", 1, "<="), DetailedStep:new(self, "Handed the last two orbs back to Bolren and should speak to him for the reward"))
    steps[8] = cond
  end
  steps[9] = DetailedStep:new(self, "Quest complete: returned the orbs to Bolren and unlocked spirit tree travel")
  return steps
end

function TreeGnomeVillage:getRequiredItems() return self.itemReqs end

return TreeGnomeVillage
