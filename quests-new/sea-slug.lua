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
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class SeaSlug: QuestHelper
local SeaSlug = QuestHelper:new("Sea Slug", "SEA_SLUG")

---@return nil
function SeaSlug:setupZones()
  self.platformFirstFloor = Zone:new(wp(2760, 3271, 1), wp(2795, 3293, 1))
  self.platformGroundFloor = Zone:new(wp(2760, 3271, 0), wp(2795, 3293, 0))
  self.island = Zone:new(wp(2787, 3312, 0), wp(2802, 3327, 0))
end

---@return nil
function SeaSlug:setupRequirements()
  self.swampPaste = ItemRequirement:new("Swamp paste", id.Obj.SWAMPPASTE, 1)
  self.torchLit = ItemRequirement:new("Torch Lit", id.Obj.TORCH_LIT, 1)
  self.torchUnlit = ItemRequirement:new("Torch Unlit", id.Obj.TORCH_UNLIT, 1)
  self.drySticks = ItemRequirement:new("Dry Sticks", id.Obj.DRY_STICKS, 1)
  self.brokenGlass = ItemRequirement:new("Broken glass", id.Obj.BROKEN_GLASS, 1)
  self.dampSticks = ItemRequirement:new("Damp sticks", id.Obj.DAMP_STICKS, 1)
  self.itemReqs = { self.swampPaste }
  self.itemRecs = {}
end

---@return nil
function SeaSlug:setupSteps()
  self.startQuest = NpcStep
    :new(self, "Talk to Caroline just north of Witchaven, east of East Ardougne.", id.NPC.CAROLINE, wp(2717, 3303, 0))
    :addDialogStep("I suppose so, how do I get there?")
  self.talkToHolgart =
    NpcStep:new(self, "Talk to Holgart nearby and give him some swamp paste.", id.NPC.HOLGARTLAND, wp(2720, 3305, 0), self.swampPaste)
  self.talkToHolgartWithSwampPaste =
    NpcStep:new(self, "Give Holgart some swamp paste.", id.NPC.HOLGARTLAND, wp(2720, 3305, 0), self.swampPaste)
  self.talkToKennith =
    NpcStep:new(self, "Stand on the marked tile inside the cabin and talk to Kennith.", id.NPC.KENNITH_PLATFORM, wp(2766, 3288, 1))
      :addTileMarkers(wp(2765, 3286, 1))
  self.climbLadder = LocStep
    :new(self, "Climb the ladder in the north east corner of the platform.", id.Loc.SEASLUG_LADDER, wp(2784, 3286, 0))
    :addCoords({ wp(2784, 3286, 0) })
  self.travelWithHolgart = NpcStep:new(self, "Travel with Holgart to the fishing platform.", id.NPC.HOLGARTLAND, wp(2721, 3307, 0))
    :addDialogStep("Will you take me there?")
  self.investigateThePlatform = ConditionalStep:new(self, self.travelWithHolgart)
    :addStep(ZoneRequirement:new(self.platformFirstFloor), self.talkToKennith)
    :addStep(ZoneRequirement:new(self.platformGroundFloor), self.climbLadder)
  self.goToIsland = NpcStep:new(self, "Travel with Holgart to a nearby island.", id.NPC.HOLGARTPLATFORM, wp(2781, 3274, 0))
  self.goDownLadder = LocStep:new(self, "Go back down the ladder.", id.Loc.SEASLUG_LADDER_TOP, wp(2784, 3286, 1))
    :addCoords({ wp(2784, 3286, 1) })
  self.goFindKent = ConditionalStep:new(self, self.travelWithHolgart)
    :addStep(ZoneRequirement:new(self.platformGroundFloor), self.goToIsland)
    :addStep(ZoneRequirement:new(self.platformFirstFloor), self.goDownLadder)
  self.talkToKent = NpcStep:new(self, "Talk to Kent on the island.", id.NPC.KENT, wp(2794, 3322, 0))
  self.talkWithKentPart2 = NpcStep:new(self, "Travel with Holgart north of Witchaven to find Kent.", id.NPC.HOLGARTLAND, wp(2721, 3307, 0))
  self.talkWithKent = ConditionalStep:new(self, self.talkWithKentPart2):addStep(ZoneRequirement:new(self.island), self.talkToKent)
  self.returnFromIsland = NpcStep:new(self, "Return to the platform with Holgart.", id.NPC.HOLGARTSUNKBOAT, wp(2801, 3320, 0))
  self.goBackUpLadder = LocStep
    :new(self, "Go up the ladder in the north east corner of the platform.", id.Loc.SEASLUG_LADDER, wp(2784, 3286, 0))
    :addCoords({ wp(2784, 3286, 0) })
  self.rubSticks =
    DetailedStep:new(self, "Rub the dry sticks to light the unlit torch.", nil, self.drySticks:copy():setHighlightInInventory(true))
  self.useGlassOnDampSticks = DetailedStep:new(
    self,
    "Use the broken glass on damp sticks to dry them.",
    nil,
    self.brokenGlass:copy():setHighlightInInventory(true),
    self.dampSticks:copy():setHighlightInInventory(true)
  )
  self.pickupDampSticks = DetailedStep:new(
    self,
    "Pick up the damp sticks in the north east corner of the platform.",
    wp(2784, 3289, 0),
    self.dampSticks:copy():setHighlightInInventory(true)
  ):addTileMarkers(wp(2784, 3289, 0))
  self.pickupGlass =
    DetailedStep
      :new(self, "Pick up the broken glass in the room.", wp(2766, 3277, 0), self.brokenGlass:copy():setHighlightInInventory(true))
      :addTileMarkers(wp(2766, 3277, 0))
  self.talkToBaileyForTorch = NpcStep:new(self, "Talk to Bailey for an unlit torch.", id.NPC.BAILEY, wp(2764, 3275, 0))
  self.travelWithHolgartFreeingKennith =
    NpcStep:new(self, "Travel with Holgart to the fishing platform.", id.NPC.HOLGARTLAND, wp(2721, 3307, 0))
  self.goToFirstFloor = ConditionalStep:new(self, self.travelWithHolgartFreeingKennith)
    :addStep(Logic.AND(self.torchLit), self.goBackUpLadder)
    :addStep(Logic.AND(self.torchUnlit, self.drySticks), self.rubSticks)
    :addStep(Logic.AND(self.torchUnlit, self.brokenGlass, self.dampSticks), self.useGlassOnDampSticks)
    :addStep(Logic.AND(self.torchUnlit, self.brokenGlass), self.pickupDampSticks)
    :addStep(Logic.AND(self.torchUnlit), self.pickupGlass)
    :addStep(
      Logic.OR(ZoneRequirement:new(self.platformFirstFloor), ZoneRequirement:new(self.platformGroundFloor)),
      self.talkToBaileyForTorch
    )
  self.lightTheTorch = ConditionalStep:new(self, self.goToFirstFloor):addStep(ZoneRequirement:new(self.island), self.returnFromIsland)
  self.talkToKennithAgain =
    NpcStep:new(self, "Stand on the marked tile inside the cabin and talk to Kennith.", id.NPC.KENNITH_PLATFORM, wp(2766, 3288, 1))
      :addTileMarkers(wp(2765, 3286, 1))
  self.freeKennith = ConditionalStep:new(self, self.goToFirstFloor)
    :addStep(ZoneRequirement:new(self.platformFirstFloor), self.talkToKennithAgain)
  self.kickWall = LocStep:new(self, "Kick in the badly repaired wall east of Kennith.", id.Loc.SLUG_BREAKABLE_PANEL, wp(2768, 3289, 1))
    :addCoords({ wp(2768, 3289, 1) })
    :addTileMarkers(wp(2768, 3289, 1))
  self.breakWall = ConditionalStep:new(self, self.goToFirstFloor):addStep(ZoneRequirement:new(self.platformFirstFloor), self.kickWall)
  self.talkToKennithAfterKicking =
    NpcStep:new(self, "Stand on the marked tile inside the cabin and talk to Kennith again.", id.NPC.KENNITH_PLATFORM, wp(2766, 3288, 1))
      :addTileMarkers(wp(2765, 3286, 1))
  self.tellKennethYouBrokeWall = ConditionalStep:new(self, self.goToFirstFloor)
    :addStep(ZoneRequirement:new(self.platformFirstFloor), self.talkToKennithAfterKicking)
  self.activateCrane = LocStep:new(self, "Rotate the crane east of Kennith's cabin.", id.Loc.SEASLUG_CRANE, wp(2770, 3287, 1))
    :addCoords({ wp(2770, 3287, 1) })
  self.turnTheCrane = ConditionalStep:new(self, self.goToFirstFloor)
    :addStep(ZoneRequirement:new(self.platformFirstFloor), self.activateCrane)
  self.returnWithHolgart = NpcStep:new(self, "Travel with Holgart back to the mainland.", id.NPC.HOLGARTPLATFORM, wp(2781, 3274, 0))
  self.goDownLadderAgain = LocStep:new(self, "Go back down the ladder.", id.Loc.SEASLUG_LADDER_TOP, wp(2784, 3286, 1))
    :addCoords({ wp(2784, 3286, 1) })
  self.finishQuest = NpcStep:new(self, "Talk to Caroline to complete the quest.", id.NPC.CAROLINE, wp(2717, 3303, 0))
  self.finishUp = ConditionalStep:new(self, self.finishQuest)
    :addStep(ZoneRequirement:new(self.platformGroundFloor), self.returnWithHolgart)
    :addStep(ZoneRequirement:new(self.platformFirstFloor), self.goDownLadderAgain)
  self.talkToHolgart:addSubSteps(self.talkToHolgartWithSwampPaste)
  self.returnFromIsland:addSubSteps(self.travelWithHolgartFreeingKennith)
end

---@return table<integer, Step>
function SeaSlug:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.talkToHolgart,
    [2] = self.talkToHolgartWithSwampPaste,
    [3] = self.investigateThePlatform,
    [4] = self.goFindKent,
    [5] = self.talkWithKent,
    [6] = self.lightTheTorch,
    [7] = self.freeKennith,
    [8] = self.breakWall,
    [9] = self.tellKennethYouBrokeWall,
    [10] = self.turnTheCrane,
    [11] = self.finishUp,
  }
end

---@return Requirement[]
function SeaSlug:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function SeaSlug:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function SeaSlug:getSkillRequirements() return { SkillRequirement:new(SkillType.FIREMAKING, 30, true) } end

---@return Section[]
function SeaSlug:getSections()
  return {
    Section:new("Starting off", { self.startQuest, self.talkToHolgartWithSwampPaste }, { self.swampPaste }, {}),
    Section:new(
      "Investigation",
      { self.talkToHolgart, self.travelWithHolgart, self.climbLadder, self.talkToKennith, self.goDownLadder, self.goToIsland },
      {},
      {}
    ),
    Section:new("Talking with Kent", { self.talkToKent, self.returnFromIsland, self.talkWithKentPart2 }, {}, {}),
    Section:new("Saving Kennith", {
      self.talkToBaileyForTorch,
      self.pickupGlass,
      self.pickupDampSticks,
      self.useGlassOnDampSticks,
      self.rubSticks,
      self.goBackUpLadder,
      self.talkToKennithAgain,
      self.kickWall,
      self.talkToKennithAfterKicking,
      self.activateCrane,
      self.goDownLadderAgain,
      self.returnWithHolgart,
      self.finishQuest,
      self.travelWithHolgartFreeingKennith,
    }, {}, {}),
  }
end

---@return Reward[]
function SeaSlug:getRewards()
  return {
    Reward.questPoints(1),
    Reward.experience(SkillType.FISHING, 7175),
    Reward.item("Oyster pearls", 1, id.Obj.BIGOYSTERPEARLS),
    Reward.unlock("Access to the Fishing Platform"),
  }
end

return SeaSlug
