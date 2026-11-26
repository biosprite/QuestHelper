local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint

local KILI = { id.NPC.NECRO_HUB_SMITH_MULTI, id.NPC.NECRO_HUB_SMITH }
-- Kili, beside the soul forge in the north-east corner of the city
local KILI_TILE = wp(1148, 1807, 1)
local CHICKENS = { id.NPC.CHICKEN, id.NPC.CHICKEN_BROWN }

-- the ritual site on the west side of the city, the same one Necromancy! uses
local PEDESTAL = {
  id.Loc.NECRO_RITUAL_SITE_CITY_PEDESTAL,
  id.Loc.NECRO_RITUAL_PEDESTAL_EMPTY,
  id.Loc.QUEST_NECROMANCY_CITY_SMITH_PEDESTAL_ENSOUL_MATERIAL,
}
local PEDESTAL_TILE = wp(1038, 1776, 1)
local PLATFORM = { id.Loc.NECRO_RITUAL_PLATFORM, id.Loc.NECRO_RITUAL_PLATFORM_NOT_STARTED }
local PLATFORM_TILE = wp(1038, 1770, 1)
-- the eastern of the two chests in the site's south-west corner
local RITUAL_CHEST = id.Loc.NECRO_RITUAL_REWARD_CHEST
local RITUAL_CHEST_TILE = wp(1033, 1762, 1)
local TOOLS_ON_PEDESTAL = id.Loc.QUEST_NECROMANCY_CITY_SMITH_PEDESTAL_ENSOUL_MATERIAL
-- DBRow QUEST_NECROMANCY_CITY_SMITH_RECIPE_ENSOUL_MATERIAL, the ritual Kili's tools go through
local ENSOUL_TOOLS_RECIPE = 7584

local URN_FULL_VAR = "QUEST_NECROMANCY_CITY_SMITH_URN_FULL_MES"

---@class KiliRow: QuestHelper
local KiliRow = QuestHelper:new("Kili Row", "NECROMANCY_CITY_SMITH")

function KiliRow:setupZones()
  self.cityOfUm = {
    Coords.Zone:new(wp(1024, 1664, 1), wp(1215, 1919, 1)),
    Coords.Zone:new(wp(1024, 1664, 2), wp(1215, 1919, 2)),
    Coords.Zone:new(wp(1024, 1664, 3), wp(1215, 1919, 3)),
  }
end

function KiliRow:setupRequirements()
  self.regularInk = ItemRequirement:new("Regular ghostly ink", id.Obj.REGULAR_GHOSTLY_INK, 2)
    :setNote("Not needed if the Change I glyphs are already drawn.")
  self.basicInk = ItemRequirement:new("Basic ghostly ink", id.Obj.BASIC_GHOSTLY_INK, 7)
    :setNote("Not needed if the Elemental I and Change I glyphs are already drawn.")
  self.lightSources = ItemRequirement:category("Light sources for rituals", id.Category.NECRO_RITUAL_LIGHT_SOURCE, 4)
    :setNote("Not needed if the ritual site's light sources are already set up.")
  self.necroWeapon = ItemRequirement:new("Necromancy weapons", nil)
    :setNote("To kill chickens for the soul urn. The kill only counts if most of the damage is from Necromancy.")

  self.kiliTools = ItemRequirement:new("Kili's tools", id.Obj.QUEST_NECROMANCY_CITY_SMITH_KILI_TOOLS):setHighlightInInventory(true)
  self.ensouledTools = ItemRequirement:new("Kili's tools (ensouled)", id.Obj.QUEST_NECROMANCY_CITY_SMITH_KILI_TOOLS_ENSOULED)
    :setHighlightInInventory(true)
  self.soulUrn = ItemRequirement:new("Soul urn", id.Obj.QUEST_NECROMANCY_CITY_SMITH_SOUL_URN)

  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.inCityOfUm = ZoneRequirement:new(self.cityOfUm, false, "In the City of Um")
  self.urnFull = VarRequirement:new(URN_FULL_VAR, 1, ">=")
  -- Finishing the ritual leaves the quest at 15, so "set up but not done" has to be read from the
  -- ritual itself: its active recipe while it's set up, or the tools still on the pedestal.
  self.ritualSetUp = Logic.OR(
    VarRequirement:new("NECRO_RITUAL_ACTIVE_RECIPE", ENSOUL_TOOLS_RECIPE, "=="),
    LocRequirement:new("Kili's tools are on the pedestal", TOOLS_ON_PEDESTAL):addCoords({ PEDESTAL_TILE })
  )

  self.itemReqs = { self.regularInk, self.basicInk, self.lightSources }
  self.recommendedItems = { self.necroWeapon }
  self.skillReqs = { SkillRequirement:new(SkillType.NECROMANCY, 20, false) }
  -- Necromancy! comes from the quest config. The robes only have to have been collected once; the
  -- flag goes from 0 to 1 when Sostratus hands them over, so banked or upgraded robes still count.
  self.generalReqs = {
    VarRequirement:new("NECRO_HUB_GIVEN_EQUIPMENT", 1, ">=", nil, "Collected the Deathwarden robes from Sostratus in the City of Um"),
  }
end

---Kili's step, sent to the City of Um first if the player is elsewhere.
---@param text string
---@param ... Requirement
function KiliRow:kiliStep(text, ...)
  local talk = NpcStep:new(self, text, KILI, KILI_TILE, ...)
  local step = ConditionalStep:new(self, self.travelToUm, talk:getActiveText()):addStep(self.inCityOfUm, talk)
  return step, talk
end

function KiliRow:setupSteps()
  self.travelToUm =
    DetailedStep:new(self, "Teleport to the City of Um lodestone, or enter the Underworld portal north of the Draynor lodestone.")

  -- Starting out
  local talk
  self.startQuest, talk = self:kiliStep("Talk to Kili in the north-east corner of the City of Um to start the quest.")
  talk:addDialogStep("Accept Quest")
  -- one conversation runs 5 to 15 and ends with her tools; 13 only appears with a full backpack
  self.continueWithKili = self:kiliStep("Continue talking to Kili to get her tools.", self.freeSlot)

  -- Lesser ensoul material ritual
  self.placeTools = LocStep:new(
    self,
    "At the ritual site on the west side of the city, place Kili's tools on the pedestal and select the lesser ensoul material ritual.",
    PEDESTAL,
    PEDESTAL_TILE,
    self.kiliTools
  )
  self.performRitual = LocStep:new(
    self,
    "Draw the Elemental I and Change I glyphs and set up 4 light sources if they aren't already there, then stand on the platform to perform the ritual.",
    PLATFORM,
    PLATFORM_TILE,
    self.regularInk,
    self.basicInk,
    self.lightSources
  )
  self.takeEnsouledTools = LocStep:new(
    self,
    "Take Kili's tools (ensouled) out of the ritual chest in the south-west corner of the ritual site.",
    RITUAL_CHEST,
    RITUAL_CHEST_TILE,
    self.freeSlot
  )
  self.returnTools = self:kiliStep("Bring the ensouled tools back to Kili.", self.ensouledTools)
  -- wherever the tools are decides the step
  self.ensoulTools = ConditionalStep:new(self, self.takeEnsouledTools)
    :addStep(self.ensouledTools, self.returnTools)
    :addStep(self.kiliTools, self.placeTools)
    :addStep(self.ritualSetUp, self.performRitual)

  -- Soul urn
  self.getUrn = self:kiliStep("Talk to Kili to get the empty soul urn.", self.freeSlot)

  self.fillUrn = NpcStep:new(
    self,
    "With the soul urn in your backpack, kill 5 chickens with Necromancy, or perform one lesser communion ritual at the ritual site.",
    CHICKENS,
    nil,
    self.soulUrn,
    self.necroWeapon
  ):setAllowMultipleHighlights(true)
  self.returnUrn = self:kiliStep("Bring the full soul urn back to Kili.", self.soulUrn)
  self.urnStep = ConditionalStep:new(self, self.fillUrn):addStep(self.urnFull, self.returnUrn)

  -- Finishing up
  self.finishWithKili = self:kiliStep("Finish the conversation with Kili about the soul forge.")
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function KiliRow:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.continueWithKili
  steps[10] = self.continueWithKili
  steps[13] = self.continueWithKili
  steps[15] = self.ensoulTools
  -- 20 only lasts between handing over the tools and taking the urn, in the same conversation
  steps[20] = self.getUrn
  steps[23] = self.getUrn
  steps[25] = self.urnStep
  steps[30] = self.finishWithKili
  steps[34] = self.finishWithKili
  steps[35] = self.questComplete
  return steps
end

function KiliRow:getRequiredItems() return self.itemReqs end

function KiliRow:getRecommendedItems() return self.recommendedItems end

function KiliRow:getSkillRequirements() return self.skillReqs end

function KiliRow:getGeneralRequirements() return self.generalReqs end

function KiliRow:getSections()
  return {
    Section:new("Starting out", { self.startQuest, self.continueWithKili }),
    Section:new("Lesser ensoul material ritual", { self.placeTools, self.performRitual, self.takeEnsouledTools }),
    Section:new("Soul urn", { self.returnTools, self.getUrn, self.fillUrn, self.returnUrn }),
    Section:new("Finishing up", { self.finishWithKili, self.questComplete }),
  }
end

function KiliRow:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("Access to lesser, regular, and greater ensoul material rituals"),
    Reward:new("Ability to upgrade Death Skull equipment and Deathwarden robe armour to tier 20"),
    Reward:new("Ability to learn further equipment upgrades from Kili"),
    Reward:new("Ability to access Thalmund and Thalmund's Wares"),
  }
end

return KiliRow
