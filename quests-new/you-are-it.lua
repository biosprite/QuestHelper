local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local EmoteStep = require("src/steps/emote")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

local RELDO_SIGNED = 15
local DUKE_SEEN = 20
local PORTAL_SEEN = 30
local AGENT_HEARD = 50

local HOUSE_PORTAL = { 139150, 139151 }

local RELDO = { id.NPC.RELDO_NORMAL, id.NPC.RELDO_WITHBOOK, id.NPC.RELDO }
local URI = { id.NPC.QUEST_TRAIL_URI, id.NPC.QUEST_TRAIL_URI_MULTINPC, id.NPC.QUEST_TRAIL_DOUBLE_AGENT_MULTI }
local DOUBLE_AGENT = { id.NPC.QUEST_TRAIL_DOUBLE_AGENT, id.NPC.QUEST_TRAIL_DOUBLE_AGENT_MULTI }
local HOLE = {
  id.Loc.QUEST_TRAIL_CHAROS_GRAVE_ENTRANCE_MULTILOC,
  id.Loc.QUEST_TRAIL_CHAROS_GRAVE_ENTRANCE,
  id.Loc.QUEST_TRAIL_CHAROS_GRAVE_ENTRANCE_WITH_ROPE,
}
local COFFIN = { id.Loc.QUEST_TRAIL_COFFIN_MULTI, id.Loc.QUEST_TRAIL_COFFIN_OP, id.Loc.QUEST_TRAIL_COFFIN_NO_OP }
local MANTLE = {
  id.Loc.QUEST_TRAIL_SHELF_MULTI,
  id.Loc.QUEST_TRAIL_SHELF,
  id.Loc.QUEST_TRAIL_SHELF_EMPTY,
  id.Loc.QUEST_TRAIL_SHELF_WITH_BROKE_STATUE,
}

---@class NothingWornReq: Requirement
local NothingWornReq = setmetatable({}, Requirement)
NothingWornReq.__index = NothingWornReq

function NothingWornReq:_check()
  local worn = Inventory.Find(config.Inv.WORN)
  return worn ~= nil and worn.isValid and worn.usedSlotCount == 0
end

function NothingWornReq:indeterminate() return false end

local NothingWorn = NothingWornReq:new("Nothing worn")

---@class YouAreIt: QuestHelper
local YouAreIt = QuestHelper:new("You Are It", "TRAIL")

function YouAreIt:setupZones()
  self.dukesRoom = Zone:new(wp(3208, 3218, 1), wp(3213, 3225, 1))
  self.tomb = Zone:new(wp(2240, 9030, 0), wp(2303, 9135, 0))
end

function YouAreIt:setupRequirements()
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):setHighlightInInventory(true)
  self.scroll = ItemRequirement:new("Mysterious clue scroll", id.Obj.QUEST_TRAIL_START_CLUE):setHighlightInInventory(true)
  self.lockedCasket = ItemRequirement:new("Locked casket", id.Obj.QUEST_TRAIL_DUCHESS_CASKET):setHighlightInInventory(true)
  self.casketKey = ItemRequirement:new("Casket key", id.Obj.QUEST_TRAIL_DUCHESS_CASKET_KEY):setHighlightInInventory(true)
  self.necklace = ItemRequirement:new("Old necklace", id.Obj.QUEST_TRAIL_CHAROS_NECKLACE):includeWorn():setHighlightInInventory(true)
  self.journal = ItemRequirement:new("Charos's Journal", id.Obj.QUEST_TRAIL_CHAROS_JOURNAL):setHighlightInInventory(true)

  self.itemReqs = { self.rope }

  self.nothingWorn = NothingWorn
  self.inTheDukesRoom = ZoneRequirement:new(self.dukesRoom, false, "In Duke Horacio's room")
  self.emotesOpen = EmoteStep.tabOpen()
  self.cried = VarRequirement:new("QUEST_TRAIL_EMOTE_STATE", 1, ">=")
  self.inTheTomb = ZoneRequirement:new(self.tomb, false, "In Charos' tomb")
  self.reldoSigned = VarRequirement:new("QUEST_TRAIL_PROGRESS", RELDO_SIGNED, ">=")
  self.dukeSeen = VarRequirement:new("QUEST_TRAIL_PROGRESS", DUKE_SEEN, ">=")
  self.portalSeen = VarRequirement:new("QUEST_TRAIL_PROGRESS", PORTAL_SEEN, ">=")
  self.agentHeard = VarRequirement:new("QUEST_TRAIL_PROGRESS", AGENT_HEARD, ">=")
  self.teethSharpened = DialogRequirement:new({ "sharpening the teeth" }, true, true)
  self.holeFound = VarRequirement:new("QUEST_TRAIL_CHAROS_ENTRANCE_FOUND", 1, ">=")
  self.holeRoped = VarRequirement:new("QUEST_TRAIL_CHAROS_ENTRANCE_FOUND", 2, ">=")
  self.statueSmashed = VarRequirement:new("QUEST_TRAIL_MANTLE_STATE", 2, ">=")
end

function YouAreIt:setupSteps()
  self.chopTheTree = LocStep:new(
    self,
    "Chop the tree at the quest marker in the south-west of McGrubor's Wood, in through the loose railing on the east side. It is a normal tree just south of the ALS fairy ring.",
    id.Loc.QUEST_TRAIL_TREE,
    wp(2644, 3482, 0)
  )
  self.readTheScroll = DetailedStep:new(self, "Read the mysterious clue scroll.", nil, self.scroll):addDialogStep("Accept Quest")
  self.startTheQuest = ConditionalStep:new(self, self.chopTheTree)
  self.startTheQuest:addStep(self.scroll, self.readTheScroll)

  self.talkToReldo =
    NpcStep:new(self, "Talk to Reldo in the Varrock Palace library. He signs the scroll.", RELDO, wp(3208, 3494, 0), self.scroll)
  self.takeEverythingOff = DetailedStep:new(
    self,
    "Take off everything you are wearing and go up to Duke Horacio in Lumbridge Castle.",
    wp(3211, 3220, 1),
    self.nothingWorn
  )
  local duke = wp(3211, 3220, 1)
  self.openTheEmotes = NpcStep:new(self, "Stand next to Duke Horacio and open the Emotes tab.", id.NPC.DUKE_OF_LUMBRIDGE, duke)
  self.cry = EmoteStep:new(self, "Do the Cry emote next to the Duke, then the Panic emote.", "Cry", duke)
  self.panic = EmoteStep:new(self, "Now the Panic emote.", "Panic", duke)
  self.doTheEmotes = ConditionalStep:new(self, self.takeEverythingOff)
  self.doTheEmotes:addStep(Logic.AND(self.nothingWorn, self.inTheDukesRoom, self.emotesOpen, self.cried), self.panic)
  self.doTheEmotes:addStep(Logic.AND(self.nothingWorn, self.inTheDukesRoom, self.emotesOpen), self.cry)
  self.doTheEmotes:addStep(self.nothingWorn, self.openTheEmotes)
  self.digInTheCemetery = DetailedStep:new(
    self,
    "Use the scroll's Dig option on the tile west of the south-west torch in Lumbridge cemetery, beside the Duchess's grave.",
    wp(3241, 3192, 0),
    self.scroll
  ):addTileMarkers(wp(3241, 3192, 0))
  self.enterThePortal =
    LocStep:new(self, "Enter the house portal in Rimmington. It needs There's No Place Like Home... done.", HOUSE_PORTAL, wp(2951, 3223, 0))
      :addDialogStep("Continue.")
  self.searchTheBookcase = LocStep:new(
    self,
    "Search the bookcase in the north-west corner of the room west of Draynor Manor's entrance for the casket key.",
    id.Loc.FAI_DRAYNOR_SMALL_BOOKCASE2_OFFSETX,
    wp(3097, 3362, 0)
  )
  self.openTheCasket =
    DetailedStep:new(self, "Use the casket key on the locked casket for the old necklace.", nil, self.casketKey, self.lockedCasket)
  self.digForTheTomb = DetailedStep:new(
    self,
    "Bring a rope. Two tiles south of the crate south of the house in McGrubor's Wood, Scan then Dig with the old necklace.",
    wp(2658, 3486, 0),
    self.necklace,
    self.rope
  ):addTileMarkers(wp(2658, 3486, 0))
  self.ropeTheHole = LocStep:new(self, "Inspect the mysterious hole with a rope in your backpack.", HOLE, wp(2658, 3486, 0), self.rope)
  self.climbDown = LocStep:new(self, "Climb down the mysterious hole.", HOLE, wp(2658, 3486, 0))
  self.searchTheCoffin = LocStep:new(
    self,
    "Follow the passage and investigate the coffin. Hear the double agent out after the vision.",
    COFFIN,
    wp(2281, 9056, 0)
  )
  self.talkToTheAgent = NpcStep:new(self, "Ask the double agent what happens next.", DOUBLE_AGENT, wp(2281, 9056, 0))
    :addDialogStepWithExclusion("What happens next?", self.teethSharpened)
    :addDialogStepWithExclusion("I'm going to look around.", self.agentHeard)
  self.smashTheStatue =
    LocStep
      :new(self, "Investigate the mantle east of the coffin and destroy The Stone. Any other statue kills you.", MANTLE, wp(2295, 9055, 0))
      :addDialogStep("The Stone")
      :addDialogStep("Yes.")
  self.talkToUri = NpcStep:new(self, "Talk to Uri.", URI, wp(2281, 9056, 0))

  self.followTheClue = ConditionalStep:new(self, self.talkToReldo)
  self.followTheClue:addStep(self.statueSmashed, self.talkToUri)
  self.followTheClue:addStep(Logic.AND(self.journal, self.agentHeard), self.smashTheStatue)
  self.followTheClue:addStep(self.journal, self.talkToTheAgent)
  self.followTheClue:addStep(self.inTheTomb, self.searchTheCoffin)
  self.followTheClue:addStep(self.holeRoped, self.climbDown)
  self.followTheClue:addStep(self.holeFound, self.ropeTheHole)
  self.followTheClue:addStep(self.necklace, self.digForTheTomb)
  self.followTheClue:addStep(self.casketKey, self.openTheCasket)
  self.followTheClue:addStep(Logic.AND(self.lockedCasket, self.portalSeen), self.searchTheBookcase)
  self.followTheClue:addStep(self.lockedCasket, self.enterThePortal)
  self.followTheClue:addStep(self.dukeSeen, self.digInTheCemetery)
  self.followTheClue:addStep(self.reldoSigned, self.doTheEmotes)

  self.questComplete = DetailedStep:new(self, "Quest complete!")
end

function YouAreIt:loadSteps()
  local steps = {}
  steps[0] = self.startTheQuest
  steps[5] = self.startTheQuest
  steps[10] = self.followTheClue
  steps[15] = self.followTheClue
  steps[20] = self.followTheClue
  steps[25] = self.followTheClue
  steps[30] = self.followTheClue
  steps[35] = self.followTheClue
  steps[40] = self.followTheClue
  steps[45] = self.followTheClue
  steps[50] = self.followTheClue
  steps[55] = self.followTheClue
  steps[60] = self.questComplete

  return steps
end

function YouAreIt:getRequiredItems() return self.itemReqs end
function YouAreIt:getRecommendedItems() return {} end
function YouAreIt:getSkillRequirements() return {} end
function YouAreIt:getCombatRequirements() return {} end
function YouAreIt:getGeneralRequirements() return {} end

function YouAreIt:getSections()
  return {
    Section:new("Starting off", { self.chopTheTree, self.readTheScroll }),
    Section:new(
      "The cursed clue",
      { self.talkToReldo, self.takeEverythingOff, self.openTheEmotes, self.cry, self.panic, self.digInTheCemetery }
    ),
    Section:new("Uri's past", { self.enterThePortal, self.searchTheBookcase, self.openTheCasket }),
    Section:new("Charos' tomb", {
      self.digForTheTomb,
      self.ropeTheHole,
      self.climbDown,
      self.searchTheCoffin,
      self.talkToTheAgent,
      self.smashTheStatue,
      self.talkToUri,
      self.questComplete,
    }, { self.rope }),
  }
end

function YouAreIt:getRewards()
  return {
    Rewards.questPoints(1),
    Rewards.item("Sealed clue scroll (easy)", 1, id.Obj.TRAIL17_TRAIL_START_EASY),
    Rewards.item("Sealed clue scroll (medium)", 1, id.Obj.TRAIL17_TRAIL_START_MEDIUM),
    Rewards.item("Sealed clue scroll (hard)", 1, id.Obj.TRAIL17_TRAIL_START_HARD),
    Rewards.item("Puzzle casket", 1, id.Obj.QUEST_TRAIL_SLIDER_PUZZLEBOX),
    Rewards.item("Old necklace", 1, id.Obj.QUEST_TRAIL_CHAROS_NECKLACE),
    Rewards.unlock("Necklace trinkets to find around Gielinor, the Necklace of Charos once all five are combined"),
  }
end

return YouAreIt
