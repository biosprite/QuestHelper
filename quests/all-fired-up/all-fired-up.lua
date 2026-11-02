local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")

local wp = Coords.worldPoint
--TODO: Ask whether or not Blaze needs some of his options read.
-- Because the state changes and forwards to the next making dialog not needed?
-- Will come back to it if I have to. - Techpure
---@class BeaconStates -- Why am I doing this? Because I want to.
---@field unlit integer[]
---@field logs integer[]
---@field dying integer[]

---@type BeaconStates
local FIRST_BEACON = {
  unlit = { id.Loc.FIREDUP_FIRE_BEACON_PATERDOMUS_UNLIT },
  logs = { id.Loc.FIREDUP_FIRE_BEACON_PATERDOMUS_LOGS },
  dying = { id.Loc.FIREDUP_FIRE_BEACON_PATERDOMUS_DYING_DOWN },
}

---@type BeaconStates
local SECOND_BEACON = {
  unlit = { id.Loc.FIREDUP_FIRE_BEACON_UNLIT_GREY },
  logs = { id.Loc.FIREDUP_FIRE_BEACON_LOGS_GREY },
  dying = { id.Loc.FIREDUP_FIRE_BEACON_DYING_DOWN_GREY },
}

local BLAZE = { id.NPC.FIREDUP_TENDER1_CHILD_PRE, id.NPC.FIREDUP_TENDER1_CHILD_POST, id.NPC.FIREDUP_TENDER1 }

local ROALD = { id.NPC.KING_ROALD }

local SILVAREA = wp(3393, 3469, 0)

local FIRST_BEACON_VAR, FIRST_BEACON_LOGS_IN, FIRST_BEACON_LIT = "FIREDUP_LOC1", 1, 2
local SECOND_BEACON_VAR, SECOND_BEACON_LOGS_IN, SECOND_BEACON_LIT = "FIREDUP_LOC2", 1, 2

---@class AllFiredUp: QuestHelper
local AllFiredUp = QuestHelper:new("All Fired Up", "ALL_FIRED_UP")

---@return nil
function AllFiredUp:setupRequirements()
  self.firemakingReq = SkillRequirement:new(SkillType.FIREMAKING, 43, false, "43")

  self.logs =
    ItemRequirement:category("Logs (any)", id.Category.LOGS, 45):setHighlightInInventory(true):setObtainableDuringQuest():setTooltip(
      "45 logs in total, gathered in batches: two loads of 20 of one kind, then five more. Start with a full inventory and cut nearby trees for the rest."
    )
  self.logs20 = self.logs:quantity(20)
  self.logs5 = self.logs:quantity(5)

  self.hatchet = ItemRequirement:new("Hatchet", id.Obj.BRONZE_AXE):addAlternates(id.Obj.IRON_AXE)
  self.startingLogs = ItemRequirement:category("A full inventory of logs (one kind)", id.Category.LOGS, 28)
    :setTooltip("Bring as many as you can carry to save time. Gather the remaining logs near the beacons.")

  self.itemReqs = { self.logs }
  self.recommendedReqs = { self.hatchet, self.startingLogs }
end

function AllFiredUp:setupZones() end

---@return nil
function AllFiredUp:setupSteps()
  self.talkToKing = NpcStep
    :new(
      self,
      "Talk to King Roald in Varrock Palace. Bring a full inventory of logs of one kind to save time, then cut nearby trees for the rest. You need 45 logs in total, gathered in batches.",
      ROALD,
      wp(3222, 3471, 0)
    )
    :addDialogStep("Greet the king.")
    :addDialogStep("Oh? Tell me more!")

  self.talkToBlaze = NpcStep:new(self, "Talk to Blaze Sharpeye in Silvarea, north-east of the Varrock Dig Site.", BLAZE, SILVAREA)

  local first = wp(3393, 3465, 0)
  self.collectFirst = DetailedStep:new(self, "Collect 20 logs of one kind for the first beacon.", first, self.logs20)

  --Fill first/light first
  self.fillFirst =
    LocStep:new(self, "Add the twenty logs to the beacon.", FIRST_BEACON.unlit, first):addRequirements(self.logs20):addDialogStep("Yes.")
  self.lightFirst = LocStep:new(self, "Light the beacon.", FIRST_BEACON.logs, first)

  self.blazeAgain = NpcStep:new(self, "Talk to Blaze Sharpeye again.", BLAZE, wp(3394, 3468, 0)):addDialogStep("Okay.")

  --lit/logs in/light
  self.firstLogsIn = VarRequirement:new(FIRST_BEACON_VAR, FIRST_BEACON_LOGS_IN)
  self.firstLit = VarRequirement:new(FIRST_BEACON_VAR, FIRST_BEACON_LIT)
  self.firstBeacon = ConditionalStep:new(self, self.collectFirst)
  self.firstBeacon:addStep(self.firstLit, self.blazeAgain)
  self.firstBeacon:addStep(self.firstLogsIn, self.lightFirst)
  self.firstBeacon:addStep(self.logs20, self.fillFirst)

  local second = wp(3343, 3511, 0)
  self.collectSecond = DetailedStep:new(self, "Collect another 20 logs of one kind for the second beacon.", second, self.logs20)
  self.fillSecond = LocStep
    :new(self, "Add twenty logs of one kind to the beacon north-west of the Odd Old Man.", SECOND_BEACON.unlit, second)
    :addDialogStep("Yes.")
    :addRequirements(self.logs20)
  self.lightSecond = LocStep:new(self, "Light the beacon.", SECOND_BEACON.logs, second)
  self.blazeThird = NpcStep:new(self, "Go back and talk to Blaze.", BLAZE, SILVAREA):addDialogStep("Oh, alright, then.")

  self.secondLogsIn = VarRequirement:new(SECOND_BEACON_VAR, SECOND_BEACON_LOGS_IN)
  self.secondLit = VarRequirement:new(SECOND_BEACON_VAR, SECOND_BEACON_LIT)
  self.secondBeacon = ConditionalStep:new(self, self.collectSecond)
  self.secondBeacon:addStep(self.secondLit, self.blazeThird)
  self.secondBeacon:addStep(self.secondLogsIn, self.lightSecond)
  self.secondBeacon:addStep(self.logs20, self.fillSecond)

  self.addFiveLogs = LocStep:new(self, "Add five more logs to the beacon.", FIRST_BEACON.dying, wp(3396, 3461, 0))
    :addDialogStep("Yes.")
    :addRequirements(self.logs5)

  self.blazeLast = NpcStep:new(self, "Talk to Blaze.", BLAZE, SILVAREA)

  self.relight = ConditionalStep:new(self, self.addFiveLogs)
  self.relight:addStep(self.firstLit, self.blazeLast)

  self.backToKing = NpcStep:new(self, "Return to King Roald in Varrock Palace.", ROALD, wp(3220, 3472, 0))
    :addDialogStep("Talk about All Fired Up.")
end

---@return table<integer, Step>
function AllFiredUp:loadSteps()
  local steps = {}

  steps[0] = self.talkToKing
  steps[5] = self.talkToKing
  steps[10] = self.talkToBlaze
  steps[15] = self.talkToBlaze
  steps[20] = self.firstBeacon
  steps[30] = self.blazeAgain
  steps[40] = self.secondBeacon
  steps[50] = self.blazeThird
  steps[60] = self.relight
  steps[70] = self.blazeLast
  steps[80] = self.backToKing

  return steps
end

function AllFiredUp:getRequiredItems() return self.itemReqs end
function AllFiredUp:getRecommendedItems() return self.recommendedReqs end

function AllFiredUp:getSkillRequirements()
  return {
    self.firemakingReq,
  }
end

function AllFiredUp:getSections()
  return {
    Section:new("Start the quest", { self.talkToKing, self.talkToBlaze }, {}, { self.hatchet, self.startingLogs }),
    Section:new("Light the first beacon", { self.collectFirst, self.fillFirst, self.lightFirst, self.blazeAgain }, { self.logs20 }),
    Section:new("Light the second", { self.collectSecond, self.fillSecond, self.lightSecond, self.blazeThird }, { self.logs20 }),
    Section:new("Keep the first alight", { self.addFiveLogs, self.blazeLast }, { self.logs5 }),
    Section:new("Finish", { self.backToKing }),
  }
end

function AllFiredUp:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.FIREMAKING, 5500),
    Reward:item("Coins", 20000, id.Obj.COINS),
    Reward:new("Access to the All Fired Up beacon network"),
  }
end

return AllFiredUp
