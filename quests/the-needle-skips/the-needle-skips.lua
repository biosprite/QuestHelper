--[[To reset:
!setvar TNS_VAR_1 0
!setvar TNS_VAR_ROOM_1 0
!setvar TNS_VAR_ROOM_2 0
!setvar TNS_VAR_ROOM_3 0
!setvar TNS_VAR_ROOM_1_WORDS_1 0
!setvar TNS_VAR_ROOM_1_WORDS_2 0
!setvar TNS_VAR_ROOM_1_WORDS_3 0
!setvar TNS_VAR_ROOM_2_WORDS_1 0
!setvar TNS_VAR_ROOM_2_WORDS_2 0
!setvar TNS_VAR_ROOM_2_WORDS_3 0
!setvar TNS_VAR_ROOM_3_WORDS_1 0
!setvar TNS_VAR_ROOM_3_WORDS_2 0
!setvar TNS_FRUIT_VAR 0
!setvar QUEST_DM_MAIN 0
!setvar QUEST_CHAROS_MAIN 0
!setvar QUEST_CHAROS_NEEDLE 0

Desperate Measures and Desperate Times need The Needle Skips, so they're reset too (after Desperate Times the Needle is rubble).
]]

local ConditionalStep = require("src/steps/conditional")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Step = require("src/steps/step")

local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RegionRequirement = require("src/requirements/region")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local keywords = require("quests/the-needle-skips/keywords")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class TheNeedleSkips: QuestHelper
local TheNeedleSkips = QuestHelper:new("The Needle Skips", "TNS")

local needle = id.Loc.TNS_NEEDLE
local needleLoc = wp(2221, 3655, 0)
local fireplace = id.Loc.TNS_ROOM1_FIREPIT_MULTI
local fireplaceLoc = wp(2197, 3697, 0)
local chapterTwoPortal = id.Loc.TNS_CHAPTER_2_PORTAL_VIS
local chapterThreePortal = id.Loc.TNS_CHAPTER_3_PORTAL_VIS
local portalLoc = wp(2227, 3660, 0)
local stairsDown = id.Loc.TNS_HOUSE_LVL1_STAIRS_2X4
local stairsDownLoc = wp(2204, 3691, 1)
local stairsUp = id.Loc.TNS_HOUSE_LVL0_STAIRS_2X4
local stairsUpLoc = wp(2204, 3691, 0)
local bush = id.Loc.TNS_ROOM4_BUCKTHORN_MULTI
local bushLoc = wp(2203, 3670, 0)
local bookcase = id.Loc.TNS_ROOM4_BOOKCASE
local bookcaseLoc = wp(2199, 3697, 0)
local stove = id.Loc.TNS_HOUSE_KITCHEN_OVEN
local stoveLoc = wp(2190, 3691, 0)
local primrose = id.NPC.TNS_FINALE_PRIMROSE
local primroseLoc = wp(2197, 3694, 1)
local megan = id.NPC.TNS_FINALE_MEGAN
local meganLoc = wp(2196, 3693, 0)
local gail = id.NPC.TNS_FINALE_GAIL
local gailLoc = wp(2225, 3658, 0)
local note = id.Obj.TNS_FINALE_NOTE
local noteLoc = wp(2224, 3658, 0)

local function addKeywordSteps(helper, step, words)
  for _, word in ipairs(words) do
    step:addStep(
      Logic.NOT(VarRequirement:new(word[2], 1)),
      Step:new(helper, 'Commune with the shard and enter "' .. word[1] .. '".', helper.shardToCommune)
    )
  end
  return step
end

local function allKeywordsSet(words)
  local flags = {}
  for _, word in ipairs(words) do
    flags[#flags + 1] = VarRequirement:new(word[2], 1)
  end
  return Logic.AND(flags)
end

function TheNeedleSkips:setupZones() self.upstairs = Zone:new(wp(2190, 3687, 1), wp(2205, 3697, 1)) end

function TheNeedleSkips:setupRequirements()
  self.shard =
    ItemRequirement:new("Shard of the needle", { id.Obj.TNS_NEEDLE_1, id.Obj.TNS_NEEDLE_2, id.Obj.TNS_NEEDLE_3, id.Obj.TNS_NEEDLE_PQ })
  self.shardToCommune = self.shard:copy():setHighlightInInventory()
  self.leaf = ItemRequirement:new("Buckthorn leaf", id.Obj.TNS_BUCKTHORN_LEAF)
  self.berry = ItemRequirement:new("Buckthorn berry", id.Obj.TNS_BUCKTHORN_BERRY)
  self.salts = ItemRequirement:new("Buckthorn smelling salts", id.Obj.TNS_BUCKTHORN_SMELLING_SALTS)
  self.crushedBerries = ItemRequirement:new("Bottle of crushed berries", id.Obj.TNS_BUCKTHORN_CRUSHED_BERRIES)
  self.salve = ItemRequirement:new("Buckthorn salve", id.Obj.TNS_BUCKTHORN_HEALING_SALVE)
  self.note = ItemRequirement:new("Note from gail", id.Obj.TNS_FINALE_NOTE)
  self.freeSlot = FreeInventorySlotRequirement:new(1)
  self.twoFreeSlots = FreeInventorySlotRequirement:new(2)

  self.inUpstairs = ZoneRequirement:new(self.upstairs)

  self.inChapterOne = VarRequirement:new("TNS_ACTIVE_CHAPTER", 1)
  self.inChapterTwo = VarRequirement:new("TNS_ACTIVE_CHAPTER", 2)
  self.inChapterThree = VarRequirement:new("TNS_ACTIVE_CHAPTER", 3)
  self.chapterOneFull = VarRequirement:new("TNS_ROOM1_WIZARDS", 1)
  self.chapterOneQuick = VarRequirement:new("TNS_ROOM1_FIREPLACE", 1)
  self.chapterTwoFull = VarRequirement:new("TNS_ROOM2_LIAR", 1)
  self.chapterThreeFull = VarRequirement:new("TNS_ROOM3_NEEDLE", 1)
  self.chapterThreeQuick = VarRequirement:new("TNS_ROOM3_WENLA", 1)
  self.portalOneOpen = VarRequirement:new("TNS_ROOM1_PORTAL_APPEARED", 1)
  self.portalTwoOpen = VarRequirement:new("TNS_ROOM2_PORTAL_APPEARED", 1)
  self.primroseWoken = VarRequirement:new("TNS_FINALE_PRIMROSE_WOKEN", 1)
  self.foundDemonName = VarRequirement:new("TNS_FINALE_FOUND_DEMON_NAME", 1)
  self.meganExorcised = VarRequirement:new("TNS_FINALE_MEGAN_EXORCISED", 1)
  self.gailHealed = VarRequirement:new("TNS_FINALE_GAIL_HEALED", 1)
  self.chapterOneDone = allKeywordsSet(keywords.chapterOne)
  self.chapterTwoDone = allKeywordsSet(keywords.chapterTwo)
  self.chapterThreeDone = allKeywordsSet(keywords.chapterThree)
  self.allKeywordsFound = Logic.AND(self.chapterOneDone, self.chapterTwoDone, self.chapterThreeDone)
  self.lampsClaimed = Logic.AND(VarRequirement:new("TNS_REWARD_CHAPTER_COMPLETE", 1), VarRequirement:new("TNS_REWARD_WORDS_COMPLETE", 1))
  self.inReplay = RegionRequirement:new()
  self.questFinished = VarRequirement:new("TNS_REWARD_QUEST_COMPLETE", 1)

  self.finaleMenu = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { "Continue to the finale" },
    true,
    false
  )
  self.saltsMenu = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { "Use the smelling salts" },
    true,
    false
  )
  self.salveMenu = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { "Use the healing salve" },
    true,
    false
  )
  self.replayMenu = WidgetTextRequirement:new(
    "interface",
    { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
    { "Replay a section" },
    true,
    false
  )

  self.itemRecs = { FreeInventorySlotRequirement:new(4) }
end

function TheNeedleSkips:setupSteps()
  self.startQuest = LocStep:parent(self, "Search the Needle, west of the Piscatoris Fishing Colony.", needle, needleLoc, self.freeSlot)
    :addDialogStep("Accept quest")
  self.watchCutscene = LocStep:parent(self, "Watch the cutscene.", needle, needleLoc, self.freeSlot)
  self.getShard = LocStep:parent(self, "Search the Needle for a new shard.", needle, needleLoc, self.freeSlot)
  self.exploreFireplace = LocStep:parent(self, "Explore the fireplace in the house.", fireplace, fireplaceLoc)
  self.enterChapterTwo =
    LocStep:new(self, "Enter the temporal portal by the Needle. You can keep looking for keywords first.", chapterTwoPortal, portalLoc)
      :addDialogStep("Continue to chapter 2")
  self.goDownstairs = LocStep:new(self, "Go down the stairs to the east.", stairsDown, stairsDownLoc)
  self.enterChapterThree =
    LocStep:new(self, "Enter the temporal portal by the Needle. You can keep looking for keywords first.", chapterThreePortal, portalLoc)
      :addDialogStep("Continue to chapter 3")
  self.continueToFinale = LocStep:parent(self, "Search the Needle and continue to the finale.", needle, needleLoc)
    :addDialogStepWithExclusion("Yes", Logic.NOT(self.finaleMenu))
  self.harvestBush =
    LocStep:parent(self, "Harvest the buckthorn bush by the river, south-east of the house.", bush, bushLoc, self.twoFreeSlots)
  self.goUpstairs = LocStep:new(self, "Go upstairs in the house.", stairsUp, stairsUpLoc)
  self.goDownstairsFromPrimrose = LocStep:new(self, "Go down the stairs.", stairsDown, stairsDownLoc)
  self.searchBookcase = LocStep:new(self, "Search the bookcase north-east of Megan.", bookcase, bookcaseLoc)
  self.makeSalve = LocStep:new(self, "Use the bottle of crushed berries on the stove on the west side of the house.", stove, stoveLoc)
    :addIcon(id.Obj.TNS_BUCKTHORN_CRUSHED_BERRIES)
  self.startChapterReplay = LocStep:parent(self, "Search the Needle and replay a chapter.", needle, needleLoc)
    :addDialogStepWithExclusion("Yes", Logic.NOT(self.replayMenu))
    :addDialogStepWithExclusion("Replay Chapter 1", self.chapterOneDone)
    :addDialogStepWithExclusion("Replay Chapter 2", self.chapterTwoDone)
    :addDialogStepWithExclusion("Replay Chapter 3", self.chapterThreeDone)
  self.leaveReplay = LocStep:parent(self, "Search the Needle and return to normal time.", needle, needleLoc)
    :addDialogStep("Return to normal time", "Yes - Leave The Quest")
    :addDialogStepWithExclusion("Yes", Logic.NOT(self.replayMenu))

  self.wakePrimrose = NpcStep:new(self, "Wake Primrose with the smelling salts.", primrose, primroseLoc)
    :addDialogStepWithExclusion("Yes", Logic.NOT(self.saltsMenu))
  self.nameDemon = NpcStep:new(self, "Talk to Megan and name the demon.", megan, meganLoc):addDialogStep("Name the demon", "Metum")
  self.healGail = NpcStep:new(self, "Heal Gail at the Needle with the buckthorn salve.", gail, gailLoc)
    :addDialogStepWithExclusion("Yes", Logic.NOT(self.salveMenu))
  self.finishTalkingToGail = NpcStep:new(self, "Finish talking to Gail.", gail, gailLoc)
  self.talkToMeganAfterGail = NpcStep:new(self, "Finish talking to Megan.", megan, meganLoc)
  self.finishQuest = NpcStep:new(self, "Talk to Megan in the house to finish the quest.", megan, meganLoc, self.freeSlot)
    :addRecommended(self.twoFreeSlots)
  self.claimLamps = NpcStep:new(self, "Talk to Megan in the house for your XP lamps.", megan, meganLoc, self.twoFreeSlots)

  self.pickUpNote = ObjStep:new(self, "Pick up the note from Gail by the Needle.", note, noteLoc, self.freeSlot)

  self.chooseChapterOnePath =
    Step:new(self, "Commune with the shard. For the quickest path, type<br>fire<br>For all keywords, type<br>wizards", self.shardToCommune)
  self.chapterOneHint = Step:new(
    self,
    "Commune with the shard and enter keywords from Megan's story. The body by the Needle is a good first clue.",
    self.shardToCommune
  )
  self.chooseChapterTwoPath =
    Step:new(self, "Commune with the shard. For the quickest path, type<br>birthday<br>For all keywords, type<br>liar", self.shardToCommune)
  self.chapterTwoHint = Step:new(self, "Commune with the shard and enter keywords from Primrose's story.", self.shardToCommune)
  self.chooseChapterThreePath =
    Step:new(self, "Commune with the shard. For the quickest path, type<br>wenla<br>For all keywords, type<br>needle", self.shardToCommune)
  self.chapterThreeHint = Step:new(
    self,
    "Commune with the shard and enter keywords from Gail's story. Once you reach the end of it, search the Needle.",
    self.shardToCommune
  )
  self.grindLeaf = Step:new(self, "Grind the buckthorn leaf.", self.leaf:copy():setHighlightInInventory())
  self.crushBerry = Step:new(self, "Crush the buckthorn berry.", self.berry:copy():setHighlightInInventory())
  self.finaleHint = Step:new(self, "Heal Primrose and Gail, and free Megan from the demon. The memories tell you how.")
  self.readNote = Step:new(self, "Read the note from Gail.", self.note:copy():setHighlightInInventory())
  self.replayHint = Step:new(self, "Commune with the shard and enter the keywords you haven't found yet.", self.shardToCommune)

  local needsShard = Logic.NOT(self.shard)

  self.startQuest:addSubSteps(self.watchCutscene)

  self.chapterOneWords = addKeywordSteps(self, ConditionalStep:new(self, self.exploreFireplace), keywords.chapterOne)
  self.solveChapterOne =
    ConditionalStep --the player picks one word or the other to write in. Which one he writes determines the path he takes.
      :new(self, self.chooseChapterOnePath, "Find the keywords of Megan's story and explore the fireplace.")
      :addStep(self.chapterOneFull, self.chapterOneWords)
      :addStep(self.chapterOneQuick, self.exploreFireplace)
  self.chapterOne = PuzzleWrapperStep:new(self, self.solveChapterOne, self.chapterOneHint)
  self.chapterOneStage =
    ConditionalStep:new(self, self.chapterOne):addStep(self.portalOneOpen, self.enterChapterTwo):addStep(needsShard, self.getShard)

  self.chapterTwoWords = addKeywordSteps(self, ConditionalStep:new(self, self.chooseChapterTwoPath), keywords.chapterTwo)
  self.solveChapterTwo = ConditionalStep:new(self, self.chooseChapterTwoPath, "Find the keywords of Primrose's story.")
    :addStep(self.chapterTwoFull, self.chapterTwoWords) --I let them redecide if they still wanna do full or not each chapter.
  self.chapterTwo = PuzzleWrapperStep:new(self, self.solveChapterTwo, self.chapterTwoHint)
  self.enterChapterThree:addSubSteps(self.goDownstairs)
  self.chapterTwoStage = ConditionalStep
    :new(self, self.chapterTwo)
    :addStep(self.inChapterOne, self.enterChapterTwo) --the stage moves, but player can stay behind, technically
    :addStep(Logic.AND(Logic.OR(self.portalTwoOpen, needsShard), self.inUpstairs), self.goDownstairs)
    :addStep(self.portalTwoOpen, self.enterChapterThree)
    :addStep(needsShard, self.getShard)

  self.chapterThreeWords = addKeywordSteps(self, ConditionalStep:new(self, self.continueToFinale), keywords.chapterThree)
  self.solveChapterThree = ConditionalStep
    :new(self, self.chooseChapterThreePath, "Find the keywords of Gail's story and continue to the finale.")
    :addStep(self.chapterThreeFull, self.chapterThreeWords)
    :addStep(self.chapterThreeQuick, self.continueToFinale)
  self.chapterThree = PuzzleWrapperStep:new(self, self.solveChapterThree, self.chapterThreeHint)
  self.chapterThreeStage =
    ConditionalStep:new(self, self.chapterThree):addStep(self.inChapterTwo, self.enterChapterThree):addStep(needsShard, self.getShard)

  local primroseAsleep = Logic.NOT(self.primroseWoken)
  self.solveFinale = ConditionalStep:new(
    self,
    self.harvestBush,
    "Harvest the buckthorn bush, wake Primrose with smelling salts, name Megan's demon and heal Gail with a salve."
  )
    :addStep(Logic.AND(primroseAsleep, self.leaf), self.grindLeaf)
    :addStep(self.berry, self.crushBerry)
    :addStep(Logic.AND(primroseAsleep, self.salts, self.inUpstairs), self.wakePrimrose)
    :addStep(Logic.AND(primroseAsleep, self.salts), self.goUpstairs)
    :addStep(primroseAsleep, self.harvestBush)
    :addStep(self.inUpstairs, self.goDownstairsFromPrimrose)
    :addStep(Logic.NOT(self.foundDemonName), self.searchBookcase)
    :addStep(Logic.NOT(self.meganExorcised), self.nameDemon)
    :addStep(self.salve, self.healGail)
    :addStep(self.crushedBerries, self.makeSalve)
  self.finale = PuzzleWrapperStep:new(self, self.solveFinale, self.finaleHint)
  self.finaleStage = ConditionalStep:new(self, self.finale):addStep(self.gailHealed, self.finishTalkingToGail)
  self.talkToMeganAfterGail:addSubSteps(self.finishTalkingToGail)

  self.getNote = ConditionalStep:new(self, self.pickUpNote, "Pick up and read the note from Gail by the Needle.")
    :addStep(self.note, self.readNote)

  self.replayWords = ConditionalStep:new(self, self.chapterThreeWords, "Enter the keywords you haven't found yet.")
    :addStep(self.inChapterOne, self.chapterOneWords)
    :addStep(self.inChapterTwo, self.chapterTwoWords)
  self.replayKeywords = PuzzleWrapperStep:new(self, self.replayWords, self.replayHint)
  local replayedChapterDone = Logic.OR(
    Logic.AND(self.inChapterOne, self.chapterOneDone),
    Logic.AND(self.inChapterTwo, self.chapterTwoDone),
    Logic.AND(self.inChapterThree, self.chapterThreeDone)
  )
  self.replay = ConditionalStep:new(self, self.startChapterReplay, "Replay chapters to find all remaining keywords.")
    :addStep(Logic.AND(self.inReplay, self.allKeywordsFound), self.leaveReplay)
    :addStep(Logic.AND(self.inReplay, replayedChapterDone), self.startChapterReplay)
    :addStep(self.inReplay, self.replayKeywords)
    :addStep(self.allKeywordsFound, self.claimLamps)
  self.startChapterReplay:addSubSteps(self.leaveReplay)
  self.startChapterReplay:setVisibleWhen(self.questFinished)
  self.replayKeywords:setVisibleWhen(self.questFinished)
  self.claimLamps:setVisibleWhen(self.questFinished)
end

function TheNeedleSkips:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[10] = self.watchCutscene
  steps[20] = self.chapterOneStage
  steps[30] = self.chapterTwoStage
  steps[40] = self.chapterThreeStage
  steps[50] = self.finaleStage
  steps[60] = self.talkToMeganAfterGail
  steps[70] = self.getNote
  steps[80] = self.finishQuest
  return steps
end

function TheNeedleSkips:getRecommendedItems() return self.itemRecs end

function TheNeedleSkips:getSections()
  return {
    Section:new("The past", {
      self.startQuest,
      self.chapterOne,
      self.enterChapterTwo,
      self.chapterTwo,
      self.enterChapterThree,
      self.chapterThree,
    }),
    Section:new("The present", { self.finale, self.talkToMeganAfterGail, self.getNote, self.finishQuest }),
    Section:new("After the quest", { self.startChapterReplay, self.replayKeywords, self.claimLamps }),
  }
end

function TheNeedleSkips:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("Small XP lamp"),
    Reward:new("After the quest, Megan gives a medium XP lamp for every memory and a large XP lamp for every keyword"),
  }
end

--replay steps only show if you have something to be helped with on a replay
function TheNeedleSkips:getReplayAction()
  if self.lampsClaimed:check() then return nil end
  return "Replay to find all remaining keywords"
end

function TheNeedleSkips:startReplay()
  self._replayRequested = true
  self:activateTopStep()
end

function TheNeedleSkips:isComplete()
  if self._replayRequested then return false end
  return QuestHelper.isComplete(self)
end

function TheNeedleSkips:resolveTopStep()
  if self._replayRequested then return self.replay end
  return QuestHelper.resolveTopStep(self)
end

function TheNeedleSkips:syncToVar()
  self._replayRequested = nil
  QuestHelper.syncToVar(self)
end

function TheNeedleSkips:tick()
  if self._replayRequested and self.lampsClaimed:check() then
    self._replayRequested = nil
    self:activateTopStep()
  end
  QuestHelper.tick(self)
end

function TheNeedleSkips:getWatchedRequirements() return { self.lampsClaimed, self.questFinished } end

return TheNeedleSkips
