local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class MonksFriend: QuestHelper
local MonksFriend = QuestHelper:new("Monk's Friend", "MONKS_FRIEND")

---@return nil
function MonksFriend:setupZones() self.dungeon = Zone:new(wp(2559, 9597, 0), wp(2582, 9623, 0)) end

---@return nil
function MonksFriend:setupRequirements()
  self.childSBlanket = ItemRequirement:new("Child's blanket", id.Obj.CHILDS_BLANKET, 1)
  self.jugOfWater = ItemRequirement:new("Jug of Water", id.Obj.JUG_WATER, 1)
  self.logs = ItemRequirement:new("Logs", id.Obj.LOGS, 1)
  self.ardougneCloak = Requirement:new("Ardougne cloak 1 or higher for teleports to the monastery")
  self.itemReqs = { self.jugOfWater, self.logs }
  self.itemRecs = { self.ardougneCloak }
end

---@return nil
function MonksFriend:setupSteps()
  self.talkToOmad = NpcStep
    :new(self, "Talk to Brother Omad in the monastery south of East Ardougne.", id.NPC.BROTHER_OMAD, wp(2607, 3211, 0))
    :addDialogStep("Why can't you sleep, what's wrong?", "Yes.")
  self.goUpLadder = LocStep:new(self, "Go back up the ladder.", id.Loc.DI2_LADDER_BASE, wp(2561, 9622, 0), self.childSBlanket)
    :addCoords({ wp(2561, 9622, 0) })
  self.returnToOmadWithBlanket = NpcStep:new(
    self,
    "Bring the blanket back to Brother Omad in the monastery.",
    id.NPC.BROTHER_OMAD,
    wp(2607, 3211, 0),
    self.childSBlanket
  )
  self.grabBlanket = DetailedStep:new(self, "Pick up the Child's blanket in the room to the south.", wp(2570, 9604, 0), self.childSBlanket)
    :addTileMarkers(wp(2570, 9604, 0))
  self.goDownLadder =
    LocStep:new(self, "Go down the ladder in a circle of stones west of the monastery.", id.Loc.MONKQUEST_LADDER_MULTI, wp(2561, 3222, 0))
      :addCoords({ wp(2561, 3222, 0) })
  self.getBlanket = ConditionalStep:new(self, self.goDownLadder)
    :addStep(Logic.AND(ZoneRequirement:new(self.dungeon), self.childSBlanket:copy():alsoCheckBank()), self.goUpLadder)
    :addStep(self.childSBlanket:copy():alsoCheckBank(), self.returnToOmadWithBlanket)
    :addStep(ZoneRequirement:new(self.dungeon), self.grabBlanket)
  self.talkToOmadAgain = NpcStep:new(self, "Talk to Brother Omad again.", id.NPC.BROTHER_OMAD, wp(2607, 3211, 0))
    :addDialogStep("Is there anything else I can help with?", "Who's Brother Cedric?", "Where should I look?")
  self.talkToCedric = NpcStep:new(self, "Talk to Brother Cedric north of the monastery.", id.NPC.BROTHER_CEDRIC, wp(2616, 3248, 0))
  self.talkToCedricWithJug = NpcStep:new(self, "Talk to Brother Cedric again.", id.NPC.BROTHER_CEDRIC, wp(2618, 3241, 0), self.jugOfWater)
    :addDialogStep("Yes, I'd be happy to!")
  self.continueTalkingToCedric = NpcStep:new(self, "Talk to Brother Cedric again.", id.NPC.BROTHER_CEDRIC, wp(2618, 3241, 0))
    :addDialogStep("Yes, I'd be happy to!")
  self.talkToCedricWithLog =
    NpcStep:new(self, "Talk to Brother Cedric once again with logs.", id.NPC.BROTHER_CEDRIC, wp(2616, 3243, 0), self.logs)
  self.finishQuest = NpcStep:new(self, "Return to Brother Omad to finish the quest.", id.NPC.BROTHER_OMAD, wp(2607, 3211, 0))
  self.talkToCedricWithJug:addSubSteps(self.continueTalkingToCedric)
end

---@return table<integer, Step>
function MonksFriend:loadSteps()
  return {
    [0] = self.talkToOmad,
    [10] = self.getBlanket,
    [20] = self.talkToOmadAgain,
    [30] = self.talkToCedric,
    [40] = self.talkToCedricWithJug,
    [50] = self.continueTalkingToCedric,
    [60] = self.talkToCedricWithLog,
    [70] = self.finishQuest,
  }
end

---@return Requirement[]
function MonksFriend:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function MonksFriend:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function MonksFriend:getSkillRequirements() return {} end

---@return Section[]
function MonksFriend:getSections()
  return {
    Section:new("Starting off", { self.talkToOmad }, { self.jugOfWater, self.logs }, {}),
    Section:new("Finding the blanket", { self.goDownLadder, self.grabBlanket, self.goUpLadder, self.returnToOmadWithBlanket }, {}, {}),
    Section:new("Help Cedric", {
      self.talkToOmadAgain,
      self.talkToCedric,
      self.talkToCedricWithJug,
      self.continueTalkingToCedric,
      self.talkToCedricWithLog,
      self.finishQuest,
    }, {}, {}),
  }
end

---@return Reward[]
function MonksFriend:getRewards()
  return { Reward.questPoints(1), Reward.experience(SkillType.WOODCUTTING, 2000), Reward.item("Law Runes", 8, id.Obj.LAWRUNE) }
end

return MonksFriend
