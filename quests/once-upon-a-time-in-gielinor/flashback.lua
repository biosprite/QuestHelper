--[[To reset:
!setvar MINIQUEST_OUT2_PERM_VAR1 0
!setvar MINIQUEST_OUT2_TEMP_VAR1 0

I recommend doing a run on less than full assistance too with this one
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class Flashback: QuestHelper
local Flashback = QuestHelper:new("Once Upon a Time in Gielinor: Flashback", "OUT2")

local closure = id.NPC.MINIQUEST_OUT1_CLOSURE_MULTI
local closureLoc = wp(482, 675, 0)
local introClosure = id.NPC.MINIQUEST_OUT2_CLOSURE
local relomia = id.NPC.MINIQUEST_OUT2_RELOMIA_MULTI
local relomiaLoc = wp(3275, 3490, 0)
local merlin = id.NPC.MINIQUEST_OUT2_MERLIN_WAITING_MULTI
local merlinLoc = wp(486, 656, 0)
local ozan = id.NPC.MINIQUEST_OUT2_OZAN_WAITING_MULTI
local ozanLoc = wp(477, 657, 0)
local ava = id.NPC.MINIQUEST_OUT2_AVA_WAITING_MULTI
local avaLoc = wp(477, 661, 0)
local pastSelf = { id.NPC.MINIQUEST_OUT2_PLAYER_CLONE, id.NPC.MINIQUEST_OUT2_PLAYER_CLONE_F }
local merlinPastSelfLoc = wp(2768, 3492, 2)
local ozanPastSelfLoc = wp(3271, 3163, 2)
local avaPastSelfLoc = wp(3094, 3357, 0)
local memoryOzan = id.NPC.MINIQUEST_OUT2_MEMORY_3_OZAN
local memoryOzanLoc = wp(3270, 3163, 2)

local hourglass = id.Loc.BSLAY_2014_PORTAL_TIMER_OP
local hourglassLoc = wp(3101, 3311, 0)
local studyDoor = id.Loc.MINIQUEST_OUT1_DOOR_CLICKZONE
local studyDoorLoc = wp(422, 677, 0)
local crystal = { id.Loc.MINIQUEST_OUT2_MEMORY_1_NILREMS_CRYSTAL, id.Loc.MINIQUEST_OUT2_MEMORY_1_WOMS_CRYSTAL }
local crystalLoc = wp(2767, 3493, 2)
local shield = { id.Loc.MINIQUEST_OUT2_MEMORY_1_MERLIN_SHIELD, id.Loc.MINIQUEST_OUT2_MEMORY_1_GOBLIN_BANNER }
local shieldLoc = wp(2765, 3493, 2)
local portalDown = id.Loc.MINIQUEST_OUT2_MEMORY_3_PORTAL_TOP
local portalDownLoc = wp(3272, 3161, 2)
local portalUp = id.Loc.MINIQUEST_OUT2_MEMORY_3_PORTAL_BOTTOM
local portalUpLoc = wp(3274, 3158, 0)
local cart = { id.Loc.MINIQUEST_OUT2_MEMORY_3_EMPTY, id.Loc.MINIQUEST_OUT2_MEMORY_3_ROCK }
local cartLoc = wp(3269, 3159, 0)
local lever = { id.Loc.MINIQUEST_OUT2_MEMORY_2_LEVER_RED, id.Loc.MINIQUEST_OUT2_MEMORY_2_LEVER_CANDLE }
local leverLoc = wp(3096, 3357, 0)
local clock = { id.Loc.MINIQUEST_OUT2_MEMORY_2_CLOCK, id.Loc.MINIQUEST_OUT2_MEMORY_2_BOOKCASE }
local clockLoc = wp(3090, 3358, 0)

local choice = { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }

function Flashback:setupZones()
  self.deathsOffice = Zone:new(wp(397, 648, 0), wp(435, 689, 0))
  self.study = Zone:new(wp(474, 650, 0), wp(488, 688, 0))
  self.merlinMemory = Zone:new(wp(2765, 3490, 2), wp(2770, 3495, 2))
  self.ozanMemoryTop = Zone:new(wp(3268, 3161, 2), wp(3272, 3173, 2))
  self.ozanMemoryBottom = Zone:new(wp(3264, 3149, 0), wp(3281, 3164, 0))
  self.avaMemory = Zone:new(wp(3090, 3354, 0), wp(3096, 3363, 0))
end

function Flashback:setupRequirements()
  self.manipulator = ItemRequirement:new("Oneiric manipulator", id.Obj.MINIQUEST_OUT2_MEMORY_CONTROL_DEVICE)

  self.inDeathsOffice = ZoneRequirement:new(self.deathsOffice)
  self.inStudy = ZoneRequirement:new(self.study)
  self.inMerlinMemory = ZoneRequirement:new(self.merlinMemory)
  self.inOzanMemoryTop = ZoneRequirement:new(self.ozanMemoryTop)
  self.inOzanMemoryBottom = ZoneRequirement:new(self.ozanMemoryBottom)
  self.inOzanMemory = Logic.OR(self.inOzanMemoryTop, self.inOzanMemoryBottom)
  self.inAvaMemory = ZoneRequirement:new(self.avaMemory)

  self.closureMemoryPlaying = VarRequirement:new("MINIQUEST_OUT2_MEMORY0_STATE", 3)
  self.notPlayedYet = VarRequirement:new("MINIQUEST_OUT2_MEMORY_PLAYED_ONCE", 0)
  self.wrongRun = DialogRequirement:new({
    "right",
    "wrong",
    "I enjoyed that one",
    "Interesting change",
    "Relomia is very creative",
    "Relomia has quite the imagination",
    "Wow, okay then",
  }, true, false) --only way I could see to detect a 'wrong' memory run that needs resetting.
  --added the groupings in case player started the quest before the helper and is midway through or smth
  --I was thinking of using the VISIBLE var, but realized they don't have to talk to the NPCs afterwards, so those don't have to flip until quest is done, technically
  self.merlinDone = Logic.OR( --merlin is 1
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 1),
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 3),
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 5),
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 7)
  )
  self.avaDone = Logic.OR( --ava is 2
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 2),
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 3),
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 6),
    VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 7)
  )
  self.ozanDone = VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 4, ">=") --ozan is 4
  self.allMemoriesDone = VarRequirement:new("MINIQUEST_OUT2_MEMORIES_COMPLETE", 7)

  self.giantCrystal = LocRequirement:new("Giant crystal", {
    id.Loc.MINIQUEST_OUT2_MEMORY_1_MERLINS_CRYSTAL,
    id.Loc.MINIQUEST_OUT2_MEMORY_1_CRYSTAL_SMASHED, --to prevent it flickering to the 'fix this' step during the memory
  })
  self.wallshield = LocRequirement:new("Wallshield", id.Loc.MINIQUEST_OUT2_MEMORY_1_WALLSHIELD_WHITE)
  self.strawCart = LocRequirement:new("Cart", id.Loc.MINIQUEST_OUT2_MEMORY_3_CART)
  self.leverPlaced = LocRequirement:new("Lever", id.Loc.MINIQUEST_OUT2_MEMORY_2_LEVER) --this flickers too, but I can't find the 'pulled' ID anywhere
  self.wardrobe = LocRequirement:new("Wardrobe", id.Loc.MINIQUEST_OUT2_MEMORY_2_WARDROBE)

  -- the memories don't send a var for a reset or an answer, so these trip once the menu holding that option has been seen AND closed
  self.memoryLatches = {}
  local function chosen(option)
    local menu = WidgetTextRequirement:new("interface", choice, { option }, true, false)
    local seen = Logic.ONCEOR(menu)
    local closed = Logic.ONCEAND(seen, Logic.NOT(menu))
    table.insert(self.memoryLatches, seen)
    table.insert(self.memoryLatches, closed)
    return closed
  end
  self.memoryReset = chosen("Reset the memory")
  self.merlinAnswered = chosen("Excalibur")
  self.ozanAnswered = chosen("Cry because") --had to choose the third option for both, since the first two options are shared between this and next var
  self.ozanPastSelfAnswered = chosen("Kill Ozan")
  self.avaAnswered = chosen("Undead chickens")
end

function Flashback:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Closure.", closure, closureLoc):addDialogStep("Accept quest")
  self.talkToRelomia = NpcStep:new(
    self,
    "Talk to Relomia in the Jolly Boar Inn, north-east of Varrock.",
    relomia,
    relomiaLoc,
    FreeInventorySlotRequirement:new(1)
  )
  self.giveBooks = NpcStep:new(self, "Give Closure his biographies.", closure, closureLoc)
  self.talkToMerlin = NpcStep:new(self, "Talk to Merlin to enter his memory.", merlin, merlinLoc, FreeInventorySlotRequirement:new(1))
  self.talkToOzan = NpcStep:new(self, "Talk to Ozan to enter his memory.", ozan, ozanLoc, FreeInventorySlotRequirement:new(1))
  self.talkToAva = NpcStep:new(self, "Talk to Ava to enter her memory.", ava, avaLoc, FreeInventorySlotRequirement:new(1))
  self.answerMerlinPastSelf = NpcStep:new(self, "Talk to your past self.", pastSelf, merlinPastSelfLoc):addDialogStep("Excalibur")
  self.answerOzan = NpcStep:new(self, "Talk to Ozan.", memoryOzan, memoryOzanLoc):addDialogStep("Jump second.")
  self.answerOzanPastSelf = NpcStep:new(self, "Talk to your past self.", pastSelf, ozanPastSelfLoc):addDialogStep("Jump first.")
  self.answerAvaPastSelf = NpcStep:new(self, "Talk to your past self.", pastSelf, avaPastSelfLoc):addDialogStep("Undead chickens")
  self.finishQuest = NpcStep:new(self, "Talk to Closure.", closure, closureLoc)
  self.talkToClosure = NpcStep:new(self, "Talk to Closure.", { closure, introClosure })

  self.watchClosureMemory = DetailedStep:new(self, "Watch the memory.")
  self.talkToBartender = DetailedStep:new(
    self,
    "Walk into the Blue Moon Inn in Varrock and finish the conversation that starts.<br>Leave and re-enter if you clicked away.",
    wp(3223, 3397, 0),
    FreeInventorySlotRequirement:new(1)
  ):addDialogStep("Yes.") --wiki seems adamant this is an option, but I couldn't get it. I'll keep it just in case, it shouldn't do harm.
  self.watchMemory = DetailedStep:new( --right-click play broke restarting
    self,
    "Left-click the oneiric manipulator, choose to play the memory and watch it to the end.",
    nil,
    self.manipulator:copy():setHighlightInInventory(true)
  ):addDialogStep("Play the memory")
  self.resetMemory = DetailedStep:new( --couldn't figure out how to detect right-click resets, as I rely on seeing the menu option to reset.
    self,
    "Left-click the oneiric manipulator and choose to reset the memory.",
    nil,
    self.manipulator:copy():setHighlightInInventory(true)
  ):addDialogStep("Reset the memory")
  self.merlinHint = DetailedStep:new(
    self,
    "Change the memory to match how you freed Merlin in Merlin's Crystal, then play it.",
    nil,
    self.manipulator:copy():setHighlightInInventory(true)
  ):addDialogStep("Play the memory")
  self.ozanHint = DetailedStep:new(
    self,
    "Change the memory to match how you and Ozan got down from the Al Kharid bank in Diamond in the Rough, then play it.",
    nil,
    self.manipulator:copy():setHighlightInInventory(true)
  ):addDialogStep("Play the memory")
  self.avaHint = DetailedStep:new(
    self,
    "Change the memory to match how you helped Ava in Animal Magnetism, then play it.",
    nil,
    self.manipulator:copy():setHighlightInInventory(true)
  ):addDialogStep("Play the memory")

  self.enterDeathsOffice = LocStep:new(self, "Enter Death's Hourglass, north of the Draynor lodestone.", hourglass, hourglassLoc)
  self.enterStudy = LocStep:new(self, "Enter Closure's Study, east of Death.", studyDoor, studyDoorLoc)
  self.fixCrystal = LocStep:new(self, "Interact with the crystal until it becomes a Giant crystal.", crystal, crystalLoc)
  self.fixShield = LocStep:new(self, "Interact with the shield on the western wall until it becomes a Wallshield.", shield, shieldLoc)
  self.goDownPortal = LocStep:new(self, "Enter the portal to go down.", portalDown, portalDownLoc)
  self.goUpPortal = LocStep:new(self, "Enter the portal to go back up.", portalUp, portalUpLoc)
  self.fixCart = LocStep:new(self, "Interact with the cart until it becomes a straw-filled Cart.", cart, cartLoc)
  self.fixLever = LocStep:new(self, "Investigate Lever B until it becomes a Lever.", lever, leverLoc)
  self.fixClock = LocStep:new(self, "Investigate the Spooky clock until it becomes a Wardrobe.", clock, clockLoc)

  local latches = self.memoryLatches
  function self.resetMemory:startUp() --a reset releases the latched one by one, otherwise the dialogsteps would never get highlighted again
    for _, latch in ipairs(latches) do
      latch:reset()
    end
    DetailedStep.startUp(self)
  end

  self.toStartQuest = ConditionalStep:new(self, self.enterDeathsOffice, "Start the quest with Closure.")
    :addStep(self.inStudy, self.startQuest)
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.watchIntro = ConditionalStep:new(self, self.enterDeathsOffice, "Watch Closure's memory of the theft.")
    :addStep(self.closureMemoryPlaying, self.watchClosureMemory)
    :addStep(self.inStudy, self.talkToClosure)
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.toGiveBooks = ConditionalStep:new(self, self.enterDeathsOffice, "Return the biographies to Closure.")
    :addStep(self.inStudy, self.giveBooks)
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.findRelomia = PuzzleWrapperStep:new(self, self.talkToRelomia, "Work out where Relomia has gone from her note.") --figuring out where she is is technically a puzzle
  self.merlinFixes = ConditionalStep:new(self, self.watchMemory)
    :addStep(Logic.NOT(self.giantCrystal), self.fixCrystal)
    :addStep(Logic.NOT(self.wallshield), self.fixShield)
    :addStep(Logic.NOT(self.merlinAnswered), self.answerMerlinPastSelf)
  self.ozanFixes = ConditionalStep:new(self, self.watchMemory)
    :addStep(Logic.AND(self.inOzanMemoryBottom, Logic.NOT(self.ozanPastSelfAnswered)), self.goUpPortal)
    :addStep(Logic.NOT(self.ozanAnswered), self.answerOzan)
    :addStep(Logic.NOT(self.ozanPastSelfAnswered), self.answerOzanPastSelf)
    :addStep(Logic.AND(self.inOzanMemoryTop, Logic.NOT(self.strawCart)), self.goDownPortal)
    :addStep(Logic.NOT(self.strawCart), self.fixCart)
  self.avaFixes = ConditionalStep:new(self, self.watchMemory)
    :addStep(Logic.NOT(self.leverPlaced), self.fixLever)
    :addStep(Logic.NOT(self.wardrobe), self.fixClock)
    :addStep(Logic.NOT(self.avaAnswered), self.answerAvaPastSelf)
  local function toStudy(step)
    return ConditionalStep:new(self, self.enterDeathsOffice):addStep(self.inStudy, step):addStep(self.inDeathsOffice, self.enterStudy)
  end
  self.fixMerlin = ConditionalStep
    :new(self, PuzzleWrapperStep:new(self, self.merlinFixes, self.merlinHint), "Fix Merlin's memory.") --puzzlewrapped each solution, but enabled the 'needs reset' detection etc
    :addStep(Logic.NOT(self.inMerlinMemory), toStudy(self.talkToMerlin))
    :addStep(self.wrongRun, self.resetMemory)
    :addStep(self.notPlayedYet, self.watchMemory)
    :addStep(Logic.NOT(self.memoryReset), self.resetMemory)
  self.fixOzan = ConditionalStep:new(self, PuzzleWrapperStep:new(self, self.ozanFixes, self.ozanHint), "Fix Ozan's memory.")
    :addStep(Logic.NOT(self.inOzanMemory), toStudy(self.talkToOzan))
    :addStep(self.wrongRun, self.resetMemory)
    :addStep(self.notPlayedYet, self.watchMemory)
    :addStep(Logic.NOT(self.memoryReset), self.resetMemory)
  self.fixAva = ConditionalStep:new(self, PuzzleWrapperStep:new(self, self.avaFixes, self.avaHint), "Fix Ava's memory.")
    :addStep(Logic.NOT(self.inAvaMemory), toStudy(self.talkToAva))
    :addStep(self.wrongRun, self.resetMemory)
    :addStep(self.notPlayedYet, self.watchMemory)
    :addStep(Logic.NOT(self.memoryReset), self.resetMemory)

  self.fixMemories = ConditionalStep:new(self, self.fixAva)
    :addStep(self.inMerlinMemory, self.fixMerlin)
    :addStep(self.inOzanMemory, self.fixOzan)
    :addStep(self.inAvaMemory, self.fixAva)
    :addStep(Logic.NOT(self.merlinDone), self.fixMerlin)
    :addStep(Logic.NOT(self.ozanDone), self.fixOzan)
  self.toFinish = ConditionalStep:new(self, self.enterDeathsOffice, "Report back to Closure.")
    :addStep(self.inStudy, self.finishQuest)
    :addStep(self.inDeathsOffice, self.enterStudy)
  self.restoreMemories = ConditionalStep:new(self, self.fixMemories):addStep(self.allMemoriesDone, self.toFinish)
end

function Flashback:loadSteps()
  local steps = {}
  steps[0] = self.toStartQuest
  steps[5] = self.watchIntro
  steps[10] = self.watchIntro
  steps[15] = self.talkToBartender
  steps[20] = self.findRelomia
  steps[25] = self.findRelomia
  steps[30] = self.toGiveBooks
  steps[35] = self.toGiveBooks
  steps[40] = self.toGiveBooks
  steps[45] = self.restoreMemories
  steps[50] = self.restoreMemories
  return steps
end

function Flashback:getSections()
  return {
    Section:new("Getting started", { self.toStartQuest, self.watchIntro, self.talkToBartender, self.findRelomia }),
    Section:new("Fixing memories", { self.toGiveBooks, self.fixMerlin, self.fixOzan, self.fixAva }),
    Section:new("Closure", { self.toFinish }),
  }
end

function Flashback:getRewards()
  return {
    Reward:item("Medium XP lamp"),
    Reward:new("Closure's ghost biography cosmetic override"),
  }
end

function Flashback:getReplayAction() return "Next subquest: Fortunes" end

function Flashback:startReplay() UI.onSelectHelper("quest", "Once Upon a Time in Gielinor: Fortunes") end

return Flashback
