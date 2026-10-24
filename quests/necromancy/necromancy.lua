local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local MALIGNIUS = { id.NPC.QUEST_NECROMANCY_TUTORIAL_MALIGNIUS }
local GLYPH_SPOTS = { id.NPC.NECRO_RITUAL_GLYPH_EMPTY }
local BROKEN_GLYPH = { id.NPC.NECRO_RITUAL_GLYPH_ELEMENTAL_I_BROKEN }
local LIGHT_SPOTS = { id.NPC.NECRO_RITUAL_LIGHT_SOURCE_EMPTY }
local MOUNDS = { id.NPC.NECRO_RITUAL_GLYPH_HIDDEN, id.NPC.NECRO_RITUAL_LIGHT_SOURCE_HIDDEN }
local TROLLS = { id.NPC.QUEST_NECROMANCY_TUTORIAL_TROLL_1, id.NPC.QUEST_NECROMANCY_TUTORIAL_TROLL_2 }

local PEDESTAL = { id.Loc.NECRO_RITUAL_PEDESTAL_EMPTY }
local PLATFORM = { id.Loc.QUEST_NECROMANCY_TUTORIAL_RITUAL_PLATFORM, id.Loc.NECRO_RITUAL_PLATFORM_NOT_STARTED }
local WELL = { id.Loc.NECRO_HUB_VESSEL, id.Loc.NECRO_HUB_VESSEL_STREAM }

local RITUAL_VAR = "QUEST_NECROMANCY_TUTORIAL_RITUAL"
local SKILL_TREE_VAR = "QUEST_NECROMANCY_TUTORIAL_SKILL_TREE"

---@class Necromancy: QuestHelper
local Necromancy = QuestHelper:new("Necromancy!", "QUEST_NECROMANCY_TUTORIAL")

function Necromancy:setupRequirements() self.itemReqs = {} end

function Necromancy:setupZones() self.ritualSite = Zone:new(wp(1031, 1761, 1), wp(1043, 1789, 1)) end

function Necromancy:setupSteps()
  self.interactWithTheUnderworld =
    LocStep:new(self, "Interact with the Underworld portal north of the Draynor lodestone.", id.Loc.UNDERWORLD_ENTRANCE_LOUD)
  self.openingDialogue = DetailedStep:new(self, "Continue the opening conversation.")
  self.rasialSpeaks = DetailedStep:new(self, "Rasial appears with the sword. Listen to him.")
  self.deathsOffice = DetailedStep:new(self, "Speak to Death in her office.")
  self.watchTheCutscene = DetailedStep:new(self, "Answer the audio prompt and watch the cutscene.")
  self.finishWithRasial = DetailedStep:new(self, "Finish the conversation with Rasial.")
  self.finishWithDeath = DetailedStep:new(self, "Finish the conversation with Death.")
  self.meetLupeAndSostratus = DetailedStep:new(self, "Finish the conversation with Lupe and Sostratus.")
  self.moreWithDeath = DetailedStep:new(self, "Continue the conversation with Death, Sostratus and Lupe.")
  self.talkToMalignius = DetailedStep:new(self, "Speak to Malignius Mortifer.")
  self.continueAfterTed = DetailedStep:new(self, "Continue the conversation.")
  self.conjuringTalk = DetailedStep:new(self, "Finish the conversation about conjuring spirits.")
  self.clearTheMoundsOf = NpcStep:new(self, "Clear the mounds of dust around the ritual site.", MOUNDS, wp(1038, 1776, 1))
    :setMaxRoamRange(2)
  self.placeTheBonesOn = LocStep:new(self, "Speak to Malignius, then place the bones on the pedestal.", PEDESTAL, wp(1038, 1776, 1))
  self.placeTheBasicRitual = NpcStep:new(
    self,
    "Place the Basic ritual candles on the four pentagon-shaped Light source spots around the ritual site.",
    LIGHT_SPOTS,
    wp(1038, 1776, 1)
  ):setMaxRoamRange(1)
  self.maligniusAfterCandles = NpcStep:new(self, "Speak to Malignius again.", MALIGNIUS, wp(1036, 1767, 1))
  self.drawTheCommuneI = NpcStep:new(self, "Draw the Commune I glyph on two nearby Glyph spots.", GLYPH_SPOTS, wp(1038, 1776, 1))
    :setMaxRoamRange(2)
  self.speakToMaligniusAgain3 = NpcStep:new(self, "Speak to Malignius again.", MALIGNIUS, wp(1036, 1767, 1))
  self.repairTheBrokenGlyph = NpcStep:new(self, "Repair the broken glyph.", BROKEN_GLYPH, wp(1036, 1776, 1))
  self.standOnTheNearby = LocStep:new(self, "Stand on the nearby Skull Platform.", PLATFORM, wp(1038, 1770, 1))
  self.afterTheDialogueManage = LocStep:new(
    self,
    "After the dialogue, manage the Well of Souls and select the Conjure Skeleton Warrior talent at wait for Ted to intervene.",
    WELL,
    wp(1037, 1786, 1)
  )
  self.wieldTheDeathGuard = DetailedStep:new(self, "Wield the Death guard that Sostratus gives you.")
  self.readyForTheTrolls = DetailedStep:new(self, "Finish the conversation, then go and face the ghost trolls.")
  self.killTheNearbyGhost = NpcStep:new(self, "Kill the nearby Ghost troll brute and Ghost troll lout.", TROLLS)
  self.interactWithTheWell =
    LocStep:new(self, "Interact with the Well of Souls again, and unlock the Conjure Skeleton Warrior talent.", WELL, wp(1037, 1786, 1))
  self.questComplete = DetailedStep:new(self, "Quest complete!")

  local function atRitual(v) return VarRequirement:new(RITUAL_VAR, v, ">=") end
  self.ritual = ConditionalStep:new(self, self.talkToMalignius)
  self.ritual:addStep(atRitual(10), self.standOnTheNearby)
  self.ritual:addStep(atRitual(9), self.speakToMaligniusAgain3)
  self.ritual:addStep(atRitual(8), self.repairTheBrokenGlyph)
  self.ritual:addStep(atRitual(7), self.drawTheCommuneI)
  self.ritual:addStep(atRitual(6), self.maligniusAfterCandles)
  self.ritual:addStep(atRitual(5), self.placeTheBasicRitual)
  self.ritual:addStep(atRitual(2), self.placeTheBonesOn)
  self.ritual:addStep(atRitual(1), self.clearTheMoundsOf)
  local function atSkill(v) return VarRequirement:new(SKILL_TREE_VAR, v, ">=") end

  self.wellAndTrolls = ConditionalStep:new(self, self.afterTheDialogueManage)
  self.wellAndTrolls:addStep(atSkill(5), self.interactWithTheWell)
  self.wellAndTrolls:addStep(atSkill(4), self.killTheNearbyGhost)
  self.wellAndTrolls:addStep(atSkill(3), self.readyForTheTrolls)
  self.wellAndTrolls:addStep(atSkill(2), self.wieldTheDeathGuard)
end

function Necromancy:loadSteps()
  local steps = {}
  steps[0] = self.interactWithTheUnderworld
  steps[5] = self.openingDialogue
  steps[10] = self.rasialSpeaks
  steps[15] = self.deathsOffice
  steps[20] = self.watchTheCutscene
  steps[25] = self.finishWithRasial
  steps[30] = self.finishWithDeath
  steps[35] = self.meetLupeAndSostratus
  steps[40] = self.moreWithDeath
  steps[45] = self.talkToMalignius
  steps[50] = self.ritual
  steps[55] = self.continueAfterTed
  steps[60] = self.wellAndTrolls
  steps[65] = self.conjuringTalk
  steps[70] = self.questComplete
  return steps
end

function Necromancy:getRequiredItems() return self.itemReqs end

function Necromancy:getSkillRequirements() return {} end

function Necromancy:getGeneralRequirements() return {} end

function Necromancy:getSections()
  return {
    Section:new("Reach the Underworld", {
      self.interactWithTheUnderworld,
      self.openingDialogue,
      self.rasialSpeaks,
      self.deathsOffice,
      self.watchTheCutscene,
      self.finishWithRasial,
    }),
    Section:new("Meet the residents of Um", {
      self.finishWithDeath,
      self.meetLupeAndSostratus,
      self.moreWithDeath,
    }),
    Section:new("Prepare the ritual site", {
      self.talkToMalignius,
      self.clearTheMoundsOf,
      self.placeTheBonesOn,
      self.placeTheBasicRitual,
      self.drawTheCommuneI,
    }),
    Section:new("Perform the ritual", {
      self.maligniusAfterCandles,
      self.repairTheBrokenGlyph,
      self.speakToMaligniusAgain3,
      self.standOnTheNearby,
    }),
    Section:new("Ted arrives", { self.continueAfterTed }),
    Section:new("The Well of Souls", {
      self.afterTheDialogueManage,
      self.wieldTheDeathGuard,
    }),
    Section:new("Defeat the ghost trolls", {
      self.readyForTheTrolls,
      self.killTheNearbyGhost,
      self.interactWithTheWell,
    }),
    Section:new("Finish the quest", { self.conjuringTalk, self.questComplete }),
  }
end

function Necromancy:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("The Necromancy skill"),
    Reward:new("Death guard"),
    Reward:new("Skull lantern"),
    Reward:new("Ectoplasm"),
    Reward:new("Access to the City of Um"),
  }
end
return Necromancy
