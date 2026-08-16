local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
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

local BLAZE = { id.NPC.FIREDUP_TENDER1_CHILD_POST }

local ROALD = { id.NPC.KING_ROALD }

local SILVAREA = wp(3393, 3469, 0)

local FIRST_BEACON_VAR, FIRST_BEACON_LOGS_IN, FIRST_BEACON_LIT = "FIREDUP_LOC1", 1, 2
local SECOND_BEACON_VAR, SECOND_BEACON_LOGS_IN, SECOND_BEACON_LIT = "FIREDUP_LOC2", 1, 2

---@class AllFiredUp: QuestHelper
local AllFiredUp = QuestHelper:new("All Fired Up", "ALL_FIRED_UP")

function AllFiredUp:setupRequirements()
  self.firemakingReq = SkillRequirement:new(SkillType.FIREMAKING, 43, false, "43")

  -- TODO: Once we get INV Type Bank working we need to replace this with a bank check instead of inventory check.
  self.logs = ItemRequirement:category("Logs (any)", id.Category.LOGS, 45):setHighlightInInventory(true)
  self.logs20 = self.logs:quantity(20)
  self.logs5 = self.logs:quantity(5)

  self.hatchet = ItemRequirement:new("Hatchet", id.Obj.BRONZE_AXE):addAlternates(id.Obj.IRON_AXE)

  self.itemReqs = { self.logs }
  self.recommendedReqs = { self.hatchet }
end

function AllFiredUp:setupZones() end

function AllFiredUp:setupSteps()
  self.talkToKing = NpcStep:new(self, "Talk to King Roald in Varrock Palace.", ROALD, wp(3222, 3471, 0))
    :addDialogStep("Greet the king.")
    :addDialogStep("Tell me more")

  self.talkToBlaze = NpcStep:new(self, "Talk to Blaze Sharpeye in Silvarea, north-east of the Varrock Dig Site.", BLAZE, SILVAREA)

  local first = wp(3393, 3465, 0)
  self.collectFirst = DetailedStep:new(self, "Collect 20 logs of one kind for the beacon."):setOverlayText("Collect 20 logs of one kind")

  --Fill first/light first
  self.fillFirst = LocStep:new(self, "Add twenty logs of one kind to the beacon.", FIRST_BEACON.unlit, first)
    :addRequirement(self.logs:quantity(20))
    :addDialogStep("Yes.")
    :setOverlayText("Add twenty logs of one kind")
  self.lightFirst = LocStep:new(self, "Light the beacon.", FIRST_BEACON.logs, first):setOverlayText("Light the beacon")

  self.blazeAgain = NpcStep:new(self, "Talk to Blaze Sharpeye again.", BLAZE, wp(3394, 3468, 0)):addDialogStep("Okay.")

  --lit/logs in/light
  self.firstLogsIn = VarRequirement:player(FIRST_BEACON_VAR, FIRST_BEACON_LOGS_IN)
  self.firstLit = VarRequirement:player(FIRST_BEACON_VAR, FIRST_BEACON_LIT)
  self.firstBeacon = ConditionalStep:new(self, self.collectFirst)
  self.firstBeacon:addStep(self.firstLit, self.blazeAgain)
  self.firstBeacon:addStep(self.firstLogsIn, self.lightFirst)
  self.firstBeacon:addStep(self.logs20, self.fillFirst)

  local second = wp(3343, 3511, 0)
  self.collectSecond = DetailedStep:new(self, "Collect 20 Logs of One Kind for the Beacon."):setOverlayText("Collect 20 logs of one kind")
  self.fillSecond = LocStep
    :new(self, "Add twenty logs of one kind to the beacon north-west of the Odd Old Man.", SECOND_BEACON.unlit, second)
    :addDialogStep("Yes.")
    :addRequirement(self.logs20)
    :setOverlayText("Add twenty logs of one kind")
  self.lightSecond = LocStep:new(self, "Light the beacon.", SECOND_BEACON.logs, second):setOverlayText("Light the beacon")
  self.blazeThird = NpcStep:new(self, "Go back and talk to Blaze.", BLAZE, SILVAREA):addDialogStep("Oh, alright, then.")

  self.secondLogsIn = VarRequirement:player(SECOND_BEACON_VAR, SECOND_BEACON_LOGS_IN)
  self.secondLit = VarRequirement:player(SECOND_BEACON_VAR, SECOND_BEACON_LIT)
  self.secondBeacon = ConditionalStep:new(self, self.collectSecond)
  self.secondBeacon:addStep(self.secondLit, self.blazeThird)
  self.secondBeacon:addStep(self.secondLogsIn, self.lightSecond)
  self.secondBeacon:addStep(self.logs20, self.fillSecond)

  self.addFiveLogs = LocStep:new(self, "Add logs to the beacon. It needs five.", FIRST_BEACON.dying, wp(3396, 3461, 0))
    :addDialogStep("Yes.")
    :addRequirement(self.logs5)
    :setOverlayText("Five more logs on the beacon")

  self.blazeLast = NpcStep:new(self, "Talk to Blaze.", BLAZE, SILVAREA)

  self.relight = ConditionalStep:new(self, self.addFiveLogs)
  self.relight:addStep(self.firstLit, self.blazeLast)

  self.backToKing = NpcStep:new(self, "Return to King Roald in Varrock Palace.", ROALD, wp(3220, 3472, 0))
    :addDialogStep("Talk about All Fired Up.")

  self.finished = DetailedStep:new(self, "Quest complete.")
end

function AllFiredUp:loadSteps()
  local steps = {}

  steps[0] = self.talkToKing
  steps[10] = self.talkToBlaze
  steps[20] = self.firstBeacon
  steps[30] = self.blazeAgain
  steps[40] = self.secondBeacon
  steps[50] = self.blazeThird
  steps[60] = self.relight
  steps[70] = self.blazeLast
  steps[80] = self.backToKing
  steps[90] = self.finished

  return steps
end

function AllFiredUp:getRequiredItems() return self.itemReqs end
function AllFiredUp:getRecommendedItems() return self.recommendedReqs end

function AllFiredUp:getSkillRequirements()
  return {
    self.firemakingReq,
  }
end

function AllFiredUp:getGeneralRequirements() return {} end

function AllFiredUp:getSections()
  return {
    Section:new("Start the quest", { self.talkToKing, self.talkToBlaze }),
    Section:new("Light the first beacon", { self.collectFirst, self.fillFirst, self.lightFirst, self.blazeAgain }, { self.logs20 }),
    Section:new("Light the second", { self.collectSecond, self.fillSecond, self.lightSecond, self.blazeThird }, { self.logs20 }),
    Section:new("Keep the first alight", { self.addFiveLogs, self.blazeLast }, { self.logs5 }),
    Section:new("Finish", { self.backToKing }),
  }
end

function AllFiredUp:getRewards()
  return {
    "1 Quest Point",
    "5,500 Firemaking XP",
    "20,000 coins",
    "Access to the All Fired Up beacon network",
  }
end

return AllFiredUp
