local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local CLUTTERED_DRAWERS = { id.Loc.WOLF_DRUID_CHEST_OF_DRAWERS_RUINED, id.Loc.WOLF_DRUID_CHEST_OF_DRAWERS_OPEN_2 }
local STIKKLEBRIXS_BODY = { id.Loc.WOLF_STIKKLEBRIX, id.Loc.WOLF_DRUID_DEAD }
---@class WolfWhistle: QuestHelper
local WolfWhistle = QuestHelper:new("Wolf Whistle", "WOLF_WHISTLE")
function WolfWhistle:setupRequirements()
  self.itemReqs = {}

  self.upstairs = ZoneRequirement:new(self.taverleyUpstairs, false, "Upstairs")
  self.embroideredPouch = ItemRequirement:new("Embroidered pouch", id.Obj.WOLF_EMBROIDERED_POUCH):setHighlightInInventory(true)
  self.hareMeat = ItemRequirement:new("White hare meat", id.Obj.WOLF_HARE_MEAT):setHighlightInInventory(true)
  self.boneAmulet = ItemRequirement:new("Ancient wolf bone amulet", id.Obj.WOLF_ANCIENT_WOLF_BONE_AMULET):setHighlightInInventory(true)
  self.everythingHeAskedFor = Logic.AND(self.hareMeat, self.boneAmulet)
  self.atTheBody = LocRequirement:new("At Stikklebrix's body", STIKKLEBRIXS_BODY):addRange(20)
  self.giantWolpertingerPouch = ItemRequirement:new("Giant wolpertinger pouch", id.Obj.WOLF_GIANT_WOLPERTINGER_POUCH)
    :setHighlightInInventory(true)
end
function WolfWhistle:setupZones() self.taverleyUpstairs = Zone:new(wp(2922, 3428, 1), wp(2940, 3455, 1)) end
function WolfWhistle:setupSteps()
  self.talkToPikkupstixIn = NpcStep:new(
    self,
    "Talk to Pikkupstix in his house just north of Taverley's (lodestone: Taverley) east entrance. (Chat 2-OK)",
    id.NPC.WOLF_DRUID_PICCUPSTIX,
    wp(2930, 3448, 0)
  ):addDialogStep("Do you have a quest for me?")
  self.talkToScalectrixLocated = NpcStep:new(
    self,
    "Talk to Scalectrix located south of the Taverley lodestone near the well. No need to finish dialogue.",
    id.NPC.WOLF_SCALECTRIX,
    wp(2881, 3430)
  )
  self.talkToPikkupstixBack = NpcStep:new(
    self,
    "Talk to Pikkupstix back at the east side of Taverley (lodestone: Taverley). (Chat 2)",
    id.NPC.WOLF_DRUID_PICCUPSTIX,
    wp(2930, 3448, 0)
  )
    :addDialogStep("Bowloftrix has been kidnapped by trolls!")
    :addDialogStep("I think I had better go.")
  self.goUpstairsAtPikkupstix =
    LocStep:new(self, "Go upstairs at Pikkupstix's house.", id.Loc.OMGE_TAVERLEY_STAIRS_LOWER, wp(2927, 3445, 0))
  self.searchTheClutteredDrawers =
    LocStep:new(self, "Search the cluttered drawers in the north-west corner.", CLUTTERED_DRAWERS, wp(2927, 3451, 1))

  self.goToThePet = NpcStep:new(
    self,
    "Go back down and south to the pet shop, and ask the owner about White hare meat. (Chat 1)",
    id.NPC.LORE_PETSHOP_OWNER_TAVERLY,
    wp(2931, 3433, 0)
  ):addDialogStep("Ask about the white hare meat.")
  self.talkToPikkupstixAfter =
    NpcStep:new(self, "Take what you have back to Pikkupstix. (Chat 2)", id.NPC.WOLF_DRUID_PICCUPSTIX, wp(2930, 3448, 0))
      :addDialogStep("I need to ask you something about the quest...")
  -- Not a LocStep: these stairs and the loft ones are one config, so naming it boxes both and no id
  -- means "the far pair". The tile is what separates them, so the tile is what gets marked.
  self.goDownFromTheLoft = DetailedStep
    :new(self, "Head south along the upper floor and take the stairs down into the pet shop.", wp(2935, 3434, 1))
    :addTileMarkers(wp(2935, 3434, 1))
  self.headOntoWhiteWolfMountain =
    DetailedStep:new(self, "Go back past the well and west onto White Wolf Mountain, then take the eastern path.", wp(2857, 3479, 0))
  self.searchStikklebrixsBody = LocStep:new(self, "Search Stikklebrix's dead body.", STIKKLEBRIXS_BODY, wp(2857, 3479, 0))

  self.theBoneAmulet = ConditionalStep:new(self, self.headOntoWhiteWolfMountain)
  self.theBoneAmulet:addStep(self.atTheBody, self.searchStikklebrixsBody)

  self.backToThePetShop = ConditionalStep:new(self, self.goToThePet)
  self.backToThePetShop:addStep(self.upstairs, self.goDownFromTheLoft)

  self.theClutteredDrawers = ConditionalStep:new(self, self.goUpstairsAtPikkupstix)
  self.theClutteredDrawers:addStep(self.everythingHeAskedFor, self.talkToPikkupstixAfter)
  self.theClutteredDrawers:addStep(self.hareMeat, self.theBoneAmulet)
  self.theClutteredDrawers:addStep(self.embroideredPouch, self.backToThePetShop)
  self.theClutteredDrawers:addStep(self.upstairs, self.searchTheClutteredDrawers)
  self.infuseThePouchUsing = LocStep:new(
    self,
    "Infuse the pouch at the obelisk on the eastern side of Pikkupstix's house. (Infuse-pouch)",
    id.Loc.OMGE_SKILL_SUMMONING_STONE,
    wp(2932, 3448, 0)
  )
  self.talkToHimAgain =
    NpcStep:new(self, "Talk to Pikkupstix again. (Chat 2-1)", id.NPC.WOLF_DRUID_PICCUPSTIX, wp(2930, 3448, 0), self.giantWolpertingerPouch)
      :addDialogStep("I need to ask you something about the quest...")
      :addDialogStep("I made the giant wolpertinger pouch!")
  self.goWestBackTo = NpcStep:new(
    self,
    "Go west back to the well and talk to Scalectrix. Dismiss your pet first if you have one out.",
    id.NPC.WOLF_SCALECTRIX,
    wp(2881, 3430, 0)
  )
  self.questComplete = DetailedStep:new(self, "Quest complete!")
end
function WolfWhistle:loadSteps()
  local steps = {}
  steps[0] = self.talkToPikkupstixIn
  steps[5] = self.talkToScalectrixLocated
  steps[10] = self.talkToPikkupstixBack
  steps[15] = self.theClutteredDrawers
  steps[20] = self.infuseThePouchUsing
  steps[25] = self.talkToHimAgain
  steps[30] = self.goWestBackTo
  steps[35] = self.questComplete

  return steps
end
function WolfWhistle:getRequiredItems() return self.itemReqs end
function WolfWhistle:getSkillRequirements() return {} end
function WolfWhistle:getGeneralRequirements() return {} end
function WolfWhistle:getSections()
  return {
    Section:new("Pikkupstix and the missing druids", {
      self.talkToPikkupstixIn,
      self.talkToScalectrixLocated,
      self.talkToPikkupstixBack,
    }),
    Section:new("Gathering what the pouch needs", {
      self.goUpstairsAtPikkupstix,
      self.searchTheClutteredDrawers,
      self.goDownFromTheLoft,
      self.goToThePet,
      self.headOntoWhiteWolfMountain,
      self.searchStikklebrixsBody,
      self.talkToPikkupstixAfter,
    }),
    Section:new("Making the giant wolpertinger", {
      self.infuseThePouchUsing,
      self.talkToHimAgain,
      self.goWestBackTo,
      self.questComplete,
    }),
  }
end
function WolfWhistle:getRewards()
  return {
    Rewards:questPoints(1),
    Rewards:item("276 Summoning XP lamp", 1, id.Obj.WOLF_REWARD_SUMMONING_LAMP),
    Rewards:item("Gold Charm", 275, 12158),
  }
end
return WolfWhistle
