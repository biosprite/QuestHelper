local CombatRequirement = require("src/requirements")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Req = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new

---@class DemonSlayer: QuestHelper
local DemonSlayer = QuestHelper:new("Demon Slayer", "DEMON_SLAYER")

function DemonSlayer:setupRequirements()
  -- No pre-req items required
  self.bonesReq = ItemRequirement:new("Bones (UNNOTED)", id.Obj.BONES)
  self.bucketOfWaterReq = ItemRequirement:new("Bucket of water", id.Obj.BUCKET_WATER)
  self.silverlightReq = ItemRequirement:new("Silverlight", id.Obj.SILVERLIGHT)
  self.bucketReq = ItemRequirement:new("Bucket", id.Obj.BUCKET_EMPTY)
  self.silverlightKeyReq = ItemRequirement:new("Silverlight key", id.Obj.SILVERLIGHT_KEY_1)
end

function DemonSlayer:setupZones() end

function DemonSlayer:setupSteps()
  local step0 = NpcStep:new(
    self,
    "Talk to Gideon Bede in the Saradominist church in north-east Varrock.",
    id.NPC.DSLAY_GIDEON_BEDE_MULTI,
    C(0, 50, 54, 50, 27)
  )
  self.step0 = step0

  self.step1 = step0:copy()

  do
    local goInCellar = DetailedStep:new(self, "Climb down the trapdoor in the room.", C(0, 50, 54, 50, 20))
    local step2 = ConditionalStep:new(self, goInCellar)
  end
end

function DemonSlayer:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[1] = self.step1
  steps[2] = DetailedStep:new(self, "Gideon Bede explained that the fugitive is Denath")
  steps[3] = DetailedStep:new(
    self,
    "Three spirits watch over Silverlight in the crypt, and in order to reclaim the weapon, I must first pass their three trials."
  )
  steps[4] = DetailedStep:new(self, "Finished the trials and returned to the spirits")
  steps[5] = DetailedStep:new(self, "The spirits dispelled the barrier protecting Silverlight")
  steps[6] = DetailedStep:new(self, "Returned to Gideon with Silverlight")
  steps[7] = DetailedStep:new(self, "Returned with Silverlight, and found a message from Gideon")
  steps[8] = DetailedStep:new(self, "With Gideon's help, I defeated Delrith and we escaped the Zamorakian crypt")
  steps[9] = DetailedStep:new(self, "Spoke to Gideon, who thanked me for saving all of Varrock, and vowed to take more care")
  return steps
end

function DemonSlayer:getRequiredItems() return {} end

function DemonSlayer:getCombatRequirements()
  return {
    Req:new("10 Skeletons (level 1)"),
    Req:new("9 Cultists (level 1)"),
    Req:new("Delrith (level 15, attackable with melee only)"),
  }
end

function DemonSlayer:getRewards()
  return {
    Reward.questPoints(3),
    Reward.item("Silverlight", 1),
  }
end

return DemonSlayer
