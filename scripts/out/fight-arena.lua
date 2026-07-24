local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class FightArena: QuestHelper
local FightArena = QuestHelper:new("Fight Arena", "fight_arena")

function FightArena:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function FightArena:loadSteps()
  local steps = {}
  do
    local default = DetailedStep:new(self, "Quest start: speak to Lady Servil north-west of the fight arena")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("arena_told_to_get_disguise", 0, "<="), DetailedStep:new(self, "You have not yet learned that Khazard armour is needed as a disguise"))
    cond:addStep(VarRequirement:player("arena_told_to_get_disguise", 1, "<="), DetailedStep:new(self, "A local told you Khazard armour is needed to enter the prison area"))
    cond:addStep(VarRequirement:player("arena_told_to_go_away", 0, "<="), DetailedStep:new(self, "The arena guards have not turned you away yet"))
    cond:addStep(VarRequirement:player("arena_told_to_go_away", 1, "<="), DetailedStep:new(self, "The arena guards refused you entry"))
    steps[0] = cond
  end
  do
    local default = DetailedStep:new(self, "Reached the arena and started looking for Lady Servil's husband and son")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("arena_locked_door_chat", 0, "<="), DetailedStep:new(self, "You have not yet used the armour to get through the prison access door"))
    cond:addStep(VarRequirement:player("arena_locked_door_chat", 1, "<="), DetailedStep:new(self, "Used the Khazard armour disguise to enter the prison area"))
    cond:addStep(VarRequirement:player("arena_told_which_guard", 0, "<="), DetailedStep:new(self, "Sammy has not yet identified the lazy guard with the cell keys"))
    cond:addStep(VarRequirement:player("arena_told_which_guard", 1, "<="), DetailedStep:new(self, "Sammy identified the bald lazy guard who carries the cell keys"))
    steps[2] = cond
  end
  do
    local default = DetailedStep:new(self, "Got Khazard armour and infiltrated the prison area in disguise")

    local cond = ConditionalStep:new(self, default)
    cond:addStep(VarRequirement:player("arena_lazy_guard", 0, "<="), DetailedStep:new(self, "The lazy guard has not yet been plied with Khali brew"))
    cond:addStep(VarRequirement:player("arena_lazy_guard", 1, "<="), DetailedStep:new(self, "Gave Khali brew to the lazy guard and left him drinking"))
    cond:addStep(VarRequirement:player("arena_lazy_guard", 2, "<="), DetailedStep:new(self, "The lazy guard passed out from the Khali brew"))
    steps[3] = cond
  end
  steps[4] = DetailedStep:new(self, "Drugged the lazy guard, stole his keys, and prepared to free the Servils")
  steps[6] = DetailedStep:new(self, "Freed Sammy and learned Sir Servil had been taken into the arena")
  steps[8] = DetailedStep:new(self, "Defeated the ogre while protecting Sammy and Sir Servil")
  steps[10] = DetailedStep:new(self, "Was imprisoned by Khazard and then forced to fight in the arena")
  steps[11] = DetailedStep:new(self, "Defeated the colossal scorpion and were ordered to fight Bouncer next")
  steps[12] = DetailedStep:new(self, "Defeated Bouncer and won freedom for Sammy and Sir Servil")
  steps[13] = DetailedStep:new(self, "Escaped the arena after Khazard agreed to release the Servils")
  steps[14] = DetailedStep:new(self, "Defeated General Khazard and could return to Lady Servil")
  steps[15] = DetailedStep:new(self, "Quest complete: returned to Lady Servil after rescuing her family")
  return steps
end

function FightArena:getRequiredItems() return self.itemReqs end

return FightArena
