local Coords = require("src/coords")
local VarRequirement = require("src/requirements/var")
local ItemRequirement = require("src/requirements/item")
local Step = require("src/steps/step")
local NpcStep = require("src/steps/npcstep")
local DetailedStep = require("src/steps/detailed")
local ConditionalStep = require("src/steps/conditional")
local QuestHelper = require("src/core/helpers/quest")

---@class QuestRebirthSanctum: QuestHelper
local QuestRebirthSanctum = QuestHelper:new("Soul Searching", "quest_rebirth_sanctum")

function QuestRebirthSanctum:setupRequirements()
  -- TODO: add requirements and add them in the array below

  self.itemReqs = { }
end

function QuestRebirthSanctum:loadSteps()
  local steps = {}
  steps[5] = DetailedStep:new(self, "Eavesdrop on the Suspicious Stranger's conversation")
  steps[10] = DetailedStep:new(self, "Talk to Death in the City of Um and see if he knows about the Sanctum of Rebirth")
  steps[15] = DetailedStep:new(self, "Talk to the Suspicious Stranger and see what she knows about the Sanctum of Rebirth")
  steps[20] = DetailedStep:new(self, "Talk to Death in the City of Um and see if he can help with the Suspicious Stranger")
  steps[25] = DetailedStep:new(self, "Talk to Malignius in the City of Um and see if he can help make me look undead")
  steps[30] = DetailedStep:new(self, "Gather some items and bring them to Malignius in the City of Um")
  steps[35] = DetailedStep:new(self, "Get the potion from Malignius in the City of Um")
  steps[40] = DetailedStep:new(self, "I need to drink the potion near the Suspicious Stranger in the City of Um and find out what she knows about the Sanctum of Rebirth.")
  steps[45] = DetailedStep:new(self, "Boarded the Suspicious Stranger's gondola for the Sanctum of Rebirth")
  steps[50] = DetailedStep:new(self, "Talk to Icthlarin at the Sanctum of Rebirth, I can use the Suspicious Stranger's")
  steps[55] = DetailedStep:new(self, "Talk to Icthlarin at the Sanctum of Rebirth, I can use the Suspicious Stranger's")
  steps[60] = DetailedStep:new(self, "Talk to Icthlarin at the Sanctum of Rebirth, I can use the Suspicious Stranger's")
  return steps
end

function QuestRebirthSanctum:getRequiredItems() return self.itemReqs end

return QuestRebirthSanctum
