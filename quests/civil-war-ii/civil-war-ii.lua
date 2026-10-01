local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local wp = Coords.worldPoint

local BRIEFED = 10
local DEVICE_RECOVERED = 20
local MAX_PROGRESS = 29

local ANNE = wp(3136, 3535, 0)
local DUO = wp(3115, 3520, 0)

---@class CivilWarII: QuestHelper
local CivilWarII = QuestHelper:new("Civil War II (miniquest)", "ZAMORAK_CIVIL_WAR_2")

---@return nil
function CivilWarII:setupRequirements()
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.itemReqs = { self.freeSlot }
end

---@return nil
function CivilWarII:setupSteps()
  self.talkToAnne = NpcStep:new(
    self,
    "Talk to Anne Dimitri in the Wilderness, just north of the Grand Exchange underwall tunnel, "
      .. "and keep talking until she sends you after the device.",
    id.NPC.QUEST_DAUGHTER_TRINDINE_DISGUISE_WILDERNESS_MULTI,
    ANNE
  )

  self.talkToDuo = NpcStep:new(
    self,
    "Talk to Nikkel and the Wandering Ramokee in north-east Edgeville, south of the Wilderness wall. "
      .. "When asked whose forces are better, either answer works.",
    { id.NPC.WILDY_EVENTS_DAEMONHEIM_HOST_MULTINPC, id.NPC.WILDY_EVENTS_DEMON_HOST_MULTINPC },
    DUO
  ):addDialogStep("Discuss Civil War II.")

  self.returnToAnne = NpcStep:new(
    self,
    "Bring the device back to Anne Dimitri and watch the recording.",
    id.NPC.QUEST_DAUGHTER_TRINDINE_DISGUISE_WILDERNESS_MULTI,
    ANNE
  )

  self.finishWithAnne = NpcStep:new(
    self,
    "Talk to Anne Dimitri to finish the miniquest.",
    id.NPC.QUEST_DAUGHTER_TRINDINE_DISGUISE_WILDERNESS_MULTI,
    ANNE,
    self.freeSlot
  )
end

---@return table<integer, Step>
function CivilWarII:loadSteps()
  local steps = {}
  for i = 0, MAX_PROGRESS do
    if i < BRIEFED then
      steps[i] = self.talkToAnne
    elseif i < DEVICE_RECOVERED then
      steps[i] = self.talkToDuo
    elseif i == DEVICE_RECOVERED then
      steps[i] = self.returnToAnne
    else
      steps[i] = self.finishWithAnne
    end
  end
  return steps
end

---@return Requirement[]
function CivilWarII:getRequiredItems() return self.itemReqs end

---@return Section[]
function CivilWarII:getSections()
  return {
    Section:new("Recover the recording", { self.talkToAnne, self.talkToDuo }, {}, {}),
    Section:new("The recording", { self.returnToAnne, self.finishWithAnne }, { self.freeSlot }, {}),
  }
end

---@return Reward[]
function CivilWarII:getRewards()
  return { Reward:item("Small XP lamp", 1), Reward:new("Infernal Puzzle Box tier 4 upgrade") }
end

return CivilWarII
