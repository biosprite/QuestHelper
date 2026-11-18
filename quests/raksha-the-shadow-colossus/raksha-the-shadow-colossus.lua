local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local LANIAKEA_AT = wp(5668, 2138, 0)
local POOLS_AT = wp(5634, 2125, 0)
local DOOR_AT = wp(5630, 2127, 0)
local ZAROS_AT = wp(5725, 2846, 1)
local KEEPER_AT = wp(5728, 2847, 1)

local DUNGEON_DOOR = {
  id.Loc.DINO_BOSS_DUNGEON_ENTRANCE,
  id.Loc.DINO_BOSS_DUNGEON_ENTRANCE_LOCKED,
  id.Loc.DINO_BOSS_DUNGEON_ENTRANCE_UNLOCKED,
}

---@class RakshaTheShadowColossus: QuestHelper
local RakshaTheShadowColossus = QuestHelper:new("Raksha, the Shadow Colossus", "DINO_BOSS")

function RakshaTheShadowColossus:setupRequirements()
  self.baseCampTutorial =
    VarRequirement:new("CHEEVO_DINO_BASECAMP_TUT_COMPLETE", 1, "==", nil, "Completed the Anachronia base camp tutorial")

  self.itemRecs = {
    Requirement:new("Food (if you have less than 1000 life points)"):setGearPreference("food"),
    Requirement:new("Slayer cape or Slayer master cape, to teleport to Laniakea"),
  }
end

function RakshaTheShadowColossus:setupZones()
  self.atSouthEastRuins = ZoneRequirement:new(Zone:new(wp(5600, 2090, 0), wp(5710, 2180, 0)))
  self.inOubliette = ZoneRequirement:new({
    Zone:new(wp(5696, 2816, 0), wp(5759, 2879, 0)),
    Zone:new(wp(5696, 2816, 1), wp(5759, 2879, 1)),
  })
end

function RakshaTheShadowColossus:setupSteps()
  self.talkToLaniakea = NpcStep:new(
    self,
    "Talk to Laniakea in the south-eastern ruins of Anachronia and ask about the doorway.",
    id.NPC.SLAYER_MASTER_8_DINO_ISLAND,
    LANIAKEA_AT
  ):addDialogStep("The doorway at the top of the ruins.", "Accept Quest", "Zaros?", "Can we open the door somehow?")
  self.goToRuins = DetailedStep:new(
    self,
    "Travel to the ruins in south-east Anachronia. A Slayer cape or Slayer master cape teleports you there.",
    LANIAKEA_AT
  )
  -- Laniakea also stands in base camp as a Slayer master with the same NPC id; only target her in the ruins.
  self.startQuest = ConditionalStep:new(self, self.goToRuins, "Talk to Laniakea in the south-eastern ruins of Anachronia.")
    :addStep(self.atSouthEastRuins, self.talkToLaniakea)

  self.siphonPools = NpcStep:new(
    self,
    "Go west and up the stairs, then siphon the shadow anima pools five times in total. You can't siphon the same pool twice in a row. Each siphon deals 200 damage.",
    id.NPC.DINO_BOSS_MINIQUEST_SHADOW_POOL,
    POOLS_AT
  )

  self.unlockDoor = LocStep:new(self, "Unlock the door next to the pools.", DUNGEON_DOOR, DOOR_AT)

  self.talkToZaros = NpcStep:new(
    self,
    "Talk to Zaros east of the oubliette's entrance. You can skip the cutscene.",
    id.NPC.DINO_BOSS_MINIQUEST_ZAROS,
    ZAROS_AT
  )

  self.talkToKeeper =
    NpcStep:new(self, "Watch the cutscene and finish talking to The Keeper in the oubliette.", id.NPC.DINO_BOSS_DRAGONKIN, KEEPER_AT)

  local enterText = "Enter the oubliette through the door next to the shadow anima pools."
  self.enterForZaros = LocStep:new(self, enterText, DUNGEON_DOOR, DOOR_AT)
  self.enterForKeeper = LocStep:new(self, enterText, DUNGEON_DOOR, DOOR_AT)

  self.goTalkToZaros = ConditionalStep:new(self, self.enterForZaros, "Talk to Zaros in the oubliette.")
    :addStep(self.inOubliette, self.talkToZaros)
  self.finishDialogue = ConditionalStep:new(self, self.enterForKeeper, "Finish talking to The Keeper in the oubliette.")
    :addStep(self.inOubliette, self.talkToKeeper)
end

function RakshaTheShadowColossus:loadSteps()
  return {
    [0] = self.startQuest,
    [5] = self.startQuest,
    [10] = self.startQuest,
    [15] = self.siphonPools,
    [20] = self.siphonPools,
    [25] = self.siphonPools,
    [30] = self.siphonPools,
    [35] = self.siphonPools,
    [40] = self.unlockDoor,
    [45] = self.goTalkToZaros,
    [50] = self.goTalkToZaros,
    [55] = self.finishDialogue,
    [60] = self.finishDialogue,
  }
end

function RakshaTheShadowColossus:getGeneralRequirements() return { self.baseCampTutorial } end

function RakshaTheShadowColossus:getRecommendedItems() return self.itemRecs end

function RakshaTheShadowColossus:getSections()
  return {
    Section:new("Opening the door", { self.startQuest, self.siphonPools, self.unlockDoor }),
    Section:new("The oubliette", { self.goTalkToZaros, self.finishDialogue }),
  }
end

function RakshaTheShadowColossus:getRewards()
  return {
    Reward:new("Access to Raksha, the Shadow Colossus boss encounter."),
  }
end

return RakshaTheShadowColossus
