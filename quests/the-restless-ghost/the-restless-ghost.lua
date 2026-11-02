local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")

local wp = Coords.worldPoint

local COFFIN_SHUT = {
  id.Loc.RESTLESS_GHOST_COFFIN_CLOSED,
  id.Loc.RESTLESS_GHOST_COFFIN_CLOSED_NO_HEAD,
  id.Loc.RESTLESS_GHOST_COFFIN_CLOSED_WITH_HEAD,
}
local COFFIN_OPEN = {
  id.Loc.RESTLESS_GHOST_COFFIN_OPEN,
  id.Loc.RESTLESS_GHOST_COFFIN_OPEN_NO_HEAD,
  id.Loc.RESTLESS_GHOST_COFFIN_OPEN_WITH_HEAD,
}
local SKULL_ROCKS = {
  id.Loc.RESTLESS_GHOST_ROCK_WITH_SKULL,
  id.Loc.RESTLESS_GHOST_ROCK_WITHOUT_SKULL,
}

local COFFIN = wp(3250, 3193, 0)

---@class TheRestlessGhost: QuestHelper
local TheRestlessGhost = QuestHelper:new("The Restless Ghost", "RESTLESS_GHOST")

function TheRestlessGhost:setupRequirements()
  self.ghostSpeak = ItemRequirement:new("Ghostspeak amulet", id.Obj.AMULET_OF_GHOSTSPEAK):equipped():setHighlightInInventory(true)

  self.skull = ItemRequirement:new("Ghost's skull", id.Obj.GHOSTSKULL):setHighlightInInventory(true)

  self.itemReqs = { self.ghostSpeak }
  self.ghostIsUp = NpcRequirement:new("The ghost is out of its coffin", { id.NPC.GHOSTX })
  self.rewardTaken = VarRequirement:new("RESTLESS_GHOST_GOTEXTRA_REWARDS", 1)
end

function TheRestlessGhost:setupZones() end

function TheRestlessGhost:setupSteps()
  self.talkToAereck = NpcStep:new(self, "Talk to Father Aereck in Lumbridge church.", id.NPC.FATHER_AERECK, wp(3246, 3205, 0))
    :addDialogStep("I'm looking for a quest!")
    :addDialogStep("Yes.")

  self.talkToUrhney = NpcStep:new(
    self,
    "Talk to Father Urhney in the hut west of Lumbridge Swamp. Leave through the graveyard's south "
      .. "gate, follow the shore to the mining site, then head west.",
    id.NPC.FATHER_URHNEY,
    wp(3208, 3150, 0)
  )
    :addDialogStep("Father Aereck sent me to talk to you.")
    :addDialogStep("A ghost is haunting his graveyard.")

  self.openCoffin = LocStep:new(self, "Open the coffin in the Lumbridge graveyard.", COFFIN_SHUT, COFFIN)

  self.speakToGhost = NpcStep:new(self, "Wear the Ghostspeak amulet and talk to the ghost.", id.NPC.GHOSTX, wp(3250, 3195, 0))
    :addDialogStep("Yep. Now, tell me what the problem is.")
    :addRequirements(self.ghostSpeak)

  self.searchRocks = LocStep:new(
    self,
    "Search the rocks south-east of the mining site for the skull. A skeleton attacks; you can run.",
    SKULL_ROCKS,
    wp(3235, 3146, 0)
  )

  self.reopenCoffin = LocStep:new(self, "Open the coffin again.", COFFIN_SHUT, COFFIN)

  self.putSkullInCoffin = LocStep:new(self, "Use the ghost's skull on the open coffin.", COFFIN_OPEN, COFFIN)
    :addRequirements(self.skull)
    :setOverlayText("Use the Ghost's skull on the coffin")

  self.openThenTalk = ConditionalStep:new(self, self.openCoffin)
  self.openThenTalk:addStep(self.ghostIsUp, self.speakToGhost)
  self.openThenFill = ConditionalStep:new(self, self.reopenCoffin)
  self.openThenFill:addStep(self.ghostIsUp, self.putSkullInCoffin)

  self.collectReward = NpcStep:new(
    self,
    "Talk to Father Aereck for the reward: a 125 Prayer experience lamp and 5 Ancient bones, " .. "worth 200 Prayer experience each.",
    id.NPC.FATHER_AERECK,
    wp(3246, 3205, 0)
  ):setOverlayText("Collect the lamp and bones from Father Aereck")

  self.allDone = DetailedStep:new(self, "Quest complete. Nothing left to collect.")
  self.rewardOrDone = ConditionalStep:new(self, self.collectReward)
  self.rewardOrDone:addStep(self.rewardTaken, self.allDone)
end

function TheRestlessGhost:loadSteps()
  local steps = {}

  steps[0] = self.talkToAereck
  steps[1] = self.talkToUrhney
  steps[2] = self.openThenTalk
  steps[3] = self.searchRocks
  steps[4] = self.openThenFill
  steps[5] = self.rewardOrDone
  self._varQuestEndState = 6

  return steps
end

function TheRestlessGhost:getRequiredItems() return self.itemReqs end

function TheRestlessGhost:getSkillRequirements() return {} end

function TheRestlessGhost:getGeneralRequirements() return {} end

function TheRestlessGhost:getSections()
  return {
    Section:new("Talk to Father Aereck", { self.talkToAereck }),
    Section:new("Get a ghostspeak amulet", { self.talkToUrhney }),
    Section:new("Talk to the ghost", { self.openCoffin, self.speakToGhost }),
    Section:new("Return the ghost's skull", { self.searchRocks, self.reopenCoffin, self.putSkullInCoffin }),
    Section:new("Collect the reward", { self.collectReward }),
  }
end

function TheRestlessGhost:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("125 Prayer XP lamp", 1, id.Obj.RESTLESS_GHOST_REWARD_PRAYER_LAMP),
    Reward:item("Ancient bones (200 Prayer XP each)", 5, id.Obj.RESTLESS_BONES),
    Reward:item("Ghostspeak amulet", 1, id.Obj.AMULET_OF_GHOSTSPEAK),
  }
end

---@return Requirement[]
function TheRestlessGhost:getRecommendedItems()
  return {
    ItemRequirement:new("Lumbridge teleports", id.Obj.POH_TABLET_LUMBRIDGETELEPORT, 2),
    Requirement:new("Lumbridge lodestone (alternative to teleport tablets)"),
  }
end

---@return Requirement[]
function TheRestlessGhost:getCombatRequirements()
  return { Combat:new("Skeleton warlock, you can run away from it", id.NPC.SKULL_SKELETON, 7) }
end

return TheRestlessGhost
