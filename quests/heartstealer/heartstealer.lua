--[[To reset:
!setvar HEARTSTEALER_MAIN 0
!setvar HEARTSTEALER_TEMP_PLAYER 0
!setvar HEARTSTEALER_MUSEUM_CAELYN_UID 0
]]

local ConditionalStep = require("src/steps/conditional")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Step = require("src/steps/step")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SneakStep = require("quests/heartstealer/sneak-step")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class Heartstealer: QuestHelper
local Heartstealer = QuestHelper:new("Heartstealer", "HEARTSTEALER")

local caelyn = id.NPC.HEARTSTEALER_MULTI_CAELYN_EDGEVILLE
local caelynLoc = wp(3090, 3510, 1)
local caelynMuseum = id.NPC.HEARTSTEALER_MULTI_CAELYN_VARROCK
local caelynMuseumLoc = wp(3251, 3450, 0)
local thessalia = id.NPC.THESSALIA
local thessaliaLoc = wp(3204, 3414, 0)
local curator = id.NPC.CURATOR
local curatorLoc = wp(3257, 3445, 0)
local dwarf = id.NPC.HEARTSTEALER_DRUNKEN_DWARF_MUSEUM
local dwarfLoc = wp(1256, 6751, 1)
local bartender = id.NPC.HEARTSTEALER_BARTENDER_MUSEUM
local bartenderLoc = wp(1258, 6761, 0)
local attendees = {
  id.NPC.HEARTSTEALER_ATTENDEE_2_MUSEUM,
  id.NPC.HEARTSTEALER_ATTENDEE_4_MUSEUM,
}
local maskedWoman = id.NPC.HEARTSTEALER_ANNETTE_MUSEUM
local maskedWomanLoc = wp(1249, 6755, 1)
local mordaut = id.NPC.HEARTSTEALER_MORDAUT_MUSEUM
local mordautLoc = wp(1247, 6758, 1)

local ladderUp = id.Loc.EDGE_LADDER_UP
local ladderUpLoc = wp(3096, 3511, 0)
local workbench = id.Loc.HEARTSTEALER_SMOKE_BOMBS_WORKBENCH
local workbenchLoc = wp(3091, 3507, 1)
local partsCrate = id.Loc.HEARTSTEALER_SMOKE_BOMBS_PARTS_CRATE
local partsCrateLoc = wp(3091, 3513, 1)
local fishBarrel = id.Loc.HEARTSTEALER_SMOKE_BOMBS_FISH_BARREL
local fishBarrelLoc = wp(3094, 3513, 1)
local powderBarrel = id.Loc.HEARTSTEALER_SMOKE_BOMBS_GUNPOWDER_BARREL
local powderBarrelLoc = wp(3094, 3507, 1)
local basementStairs = id.Loc.VM_BASEMENT_WALL_STAIRS_DOWN
local basementStairsLoc = wp(1249, 6758, 0)
local stairsUp = id.Loc.FAI_VARROCK_WOODENSTAIRS_CASTLE
local stairsUpLoc = wp(1260, 6759, 0)
local stairsDown = id.Loc.FAI_VARROCK_STAIRS_TOP
local stairsDownLoc = wp(1260, 6760, 1)
local cheeseCrate = id.Loc.HEARTSTEALER_CHEESE_BARREL
local cheeseCrateLoc = wp(1259, 6759, 0)
local westLever = id.Loc.HEARTSTEALER_MUSEUM_LEVER1
local westLeverLoc = wp(1284, 6763, 0)
local northLever = id.Loc.HEARTSTEALER_MUSEUM_LEVER2
local northLeverLoc = wp(1295, 6777, 0)
local eastLever = id.Loc.HEARTSTEALER_MUSEUM_LEVER3
local eastLeverLoc = wp(1323, 6758, 0)
local displayCase = id.Loc.HEARTSTEALER_DISPLAYCASE
local displayCaseOpen = id.Loc.HEARTSTEALER_DISPLAYCASE_OPEN
local displayCaseLoc = wp(1311, 6732, 0)

function Heartstealer:setupZones()
  self.upstairs = Zone:new(wp(3089, 3507, 1), wp(3100, 3513, 1))
  self.galaGround = Zone:new(wp(1247, 6749, 0), wp(1261, 6762, 0))
  self.galaUpper = Zone:new(wp(1247, 6749, 1), wp(1261, 6762, 1))
  self.basement = Zone:new(wp(1280, 6720, 0), wp(1343, 6783, 0))
end

function Heartstealer:setupRequirements()
  self.maskPair = ItemRequirement:new("Masquerade masks", id.Obj.HEARTSTEALER_MASK_DISGUISE_PAIR)
  self.smokeBombs = ItemRequirement:new("Smoke bombs", id.Obj.HEARTSTEALER_SMOKE_BOMBS)
  self.paperAndCrayons = ItemRequirement:new("Paper and crayons", id.Obj.HEARTSTEALER_PAPER_AND_CRAYON)
  self.galaPlans = ItemRequirement:new("Crudely drawn gala plans", id.Obj.HEARTSTEALER_GALA_PLANS)
  self.mask = ItemRequirement:new("Scarlet Thief's mask", id.Obj.HEARTSTEALER_MASK_DISGUISE)
  self.maskWorn = self.mask:copy():equipped()

  self.inUpstairs = ZoneRequirement:new(self.upstairs)
  self.inGalaUpper = ZoneRequirement:new(self.galaUpper)
  self.inGalaGround = ZoneRequirement:new(self.galaGround)
  self.inBasement = ZoneRequirement:new(self.basement)
  self.inGala = ZoneRequirement:new({ self.galaGround, self.galaUpper, self.basement })

  self.disguisesTask = VarRequirement:new("HEARTSTEALER_ACTIVE_TASK", 1)
  self.casingTask = VarRequirement:new("HEARTSTEALER_ACTIVE_TASK", 2)
  self.smokeBombsTask = VarRequirement:new("HEARTSTEALER_ACTIVE_TASK", 3)
  self.disguisesDone = VarRequirement:new("HEARTSTEALER_TASK_DISGUISES_COMPLETE", 1)
  self.masksGiven = VarRequirement:new("HEARTSTEALER_TASK_DISGUISES_MASKS_GIVEN", 1)
  self.smokeBombsDone = VarRequirement:new("HEARTSTEALER_TASK_SMOKE_BOMBS_COMPLETE", 1)
  self.makingBombs = VarRequirement:new("HEARTSTEALER_SMOKE_BOMBS_ACTIVE", 1)
  self.easyMode = VarRequirement:new("HEARTSTEALER_SMOKE_BOMBS_PUZZLE_EASY_MODE", 1)
  self.workbenchCalled = VarRequirement:new("HEARTSTEALER_SMOKE_BOMBS_ACTIVE_STATION", 1)
  self.partsCalled = VarRequirement:new("HEARTSTEALER_SMOKE_BOMBS_ACTIVE_STATION", 2)
  self.fishCalled = VarRequirement:new("HEARTSTEALER_SMOKE_BOMBS_ACTIVE_STATION", 3)
  self.powderCalled = VarRequirement:new("HEARTSTEALER_SMOKE_BOMBS_ACTIVE_STATION", 4)

  self.ownToken = VarRequirement:new("HEARTSTEALER_OWN_DRINK_TOKEN", 1)
  self.pickpocketedToken = VarRequirement:new("HEARTSTEALER_PICKPOCKETED_DRINK_TOKEN", 1)
  self.danceToken = VarRequirement:new("HEARTSTEALER_DANCE_BATTLE_DRINK_TOKEN", 1)
  self.cheeseRequested = VarRequirement:new("HEARTSTEALER_MORDAUT_REQUESTED_CHEESE", 1)
  self.cheeseObtained = VarRequirement:new("HEARTSTEALER_CHEESE_OBTAINED", 1)
  self.mordautToken = VarRequirement:new("HEARTSTEALER_MORDAUT_DRINK_TOKEN", 1)

  self.westLeverPulled = VarRequirement:new("HEARTSTEALER_BASEMENT_WEST_LEVER", 1)
  self.eastLeverPulled = VarRequirement:new("HEARTSTEALER_BASEMENT_EAST_LEVER", 1)
  self.lampClaimed = VarRequirement:new("HEARTSTEALER_POSTQUEST_LAMP", 1)
end

function Heartstealer:setupSteps()
  self.talkToStart = NpcStep:new(self, "Talk to Caelyn.", caelyn, caelynLoc)
    :addDialogStep("I'm listening...", "What do you need?", "Accept quest", "Let's get the disguises.")
  self.askForDisguises = NpcStep:new(self, "Talk to Caelyn.", caelyn, caelynLoc):addDialogStep("Let's get the disguises.")
  self.giveMasks = NpcStep:new(self, "Give the masquerade masks to Caelyn.", caelyn, caelynLoc, self.maskPair)
  self.askForBombs = NpcStep:new(self, "Talk to Caelyn.", caelyn, caelynLoc):addDialogStep("Let's create some Smoke bombs.", "I'm ready.")
  self.startBombs = NpcStep:new(self, "Talk to Caelyn to start making the smoke bombs.", caelyn, caelynLoc)
    :addDialogStep("That was tougher than I expected.", "Yes.", "I'm ready.")
  self.giveBombs = NpcStep:new(self, "Talk to Caelyn to hand over the smoke bombs.", caelyn, caelynLoc, self.smokeBombs)
  self.talkAboutPlans = NpcStep:new(self, "Talk to Caelyn.", caelyn, caelynLoc)
    :addDialogStep("I've lost those 'specialist tools' you gave me.")
  self.givePlans = NpcStep:new(self, "Give the gala plans to Caelyn.", caelyn, caelynLoc, self.galaPlans)
  self.talkToFinish = NpcStep:new(self, "Talk to Caelyn.", caelyn, caelynLoc):addDialogStep("Is this all?")
  self.getMasks = NpcStep:new(self, "Talk to Thessalia in her clothes shop in Varrock.", thessalia, thessaliaLoc)
    :addDialogStep("Talk about Heartstealer.")
  self.pickpocketCurator = NpcStep:new(self, "Pickpocket Curator Haig Halen in the Varrock Museum.", curator, curatorLoc)
    :addDialogStep("Lie", "Rat Caelyn out")
  self.pepTalk = NpcStep:new(self, "Talk to Caelyn outside the Varrock Museum.", caelynMuseum, caelynMuseumLoc)
    :addDialogStep("Give her a pep talk.", "Yes")
  self.getMaskBack = NpcStep:new(self, "Talk to Caelyn outside the museum for a new Scarlet Thief's mask.", caelynMuseum, caelynMuseumLoc)
  self.enterGala = NpcStep:new(self, "Talk to Caelyn and tell her you're ready.", caelynMuseum, caelynMuseumLoc, self.maskWorn)
    :addDialogStep("Yes.")
  self.talkToDwarf = NpcStep:new(self, "Talk to the Drunken Dwarf to the south.", dwarf, dwarfLoc)
  self.getOwnToken = NpcStep:new(self, "Talk to the Bartender for a drink token.", bartender, bartenderLoc)
  self.pickpocketAttendee = NpcStep:new(self, "Pickpocket an attendee to the south-west for a drink token.", attendees)
  self.danceOff = NpcStep:new(self, "Talk to the masked woman to the west and accept the dance-off.", maskedWoman, maskedWomanLoc)
    :addDialogStep("We accept.")
  self.askMordaut = NpcStep:new(self, "Talk to Mr Mordaut, the dragon.", mordaut, mordautLoc)
  self.giveCheese = NpcStep:new(self, "Give Mr Mordaut the cheese tray.", mordaut, mordautLoc)
  self.startDistraction = NpcStep:new(self, "Give the Drunken Dwarf the drink tokens.", dwarf, dwarfLoc)
    :addDialogStep("Start the distraction.")

  self.wearMask = Step:new(self, "Wear the Scarlet Thief's mask.", self.mask:copy():setHighlightInInventory())
  self.watchIntro = Step:new(self, "Don't click anything until the conversation is over, it carries on after the cutscene.")
    :addDialogStep("What was that about?", "That was ominous.", "I know who that is.")
  self.waitForCaelyn = Step:new(self, "Wait for Caelyn's next instruction.")
  self.listenToCaelyn = Step:new(self, "Listen to the conversation.")

  self.climbUp = LocStep:new(self, "Climb up the ladder in the house north of Edgeville bank.", ladderUp, ladderUpLoc)
    :addCoords(ladderUpLoc)
  self.useWorkbench = LocStep:new(self, "Click the Workbench.", workbench, workbenchLoc)
  self.usePartsCrate = LocStep:new(self, "Click the Crate of parts.", partsCrate, partsCrateLoc)
  self.useFishBarrel = LocStep:new(self, "Click the Barrel of fish.", fishBarrel, fishBarrelLoc)
  self.usePowderBarrel = LocStep:new(self, "Click the Barrel of powder.", powderBarrel, powderBarrelLoc)
  self.tryBasement = LocStep:new(self, "Try to walk down the stairs to the basement.", basementStairs, basementStairsLoc)
  self.enterBasement = LocStep:new(self, "Walk down the stairs to the basement.", basementStairs, basementStairsLoc)
  self.climbStairs = LocStep:new(self, "Climb up the staircase to the east.", stairsUp, stairsUpLoc)
  self.goDownstairs = LocStep:new(self, "Climb down the staircase.", stairsDown, stairsDownLoc)
  self.getCheese = LocStep:new(self, "Search the crate next to the Bartender for a cheese tray.", cheeseCrate, cheeseCrateLoc)
  self.westLeverHint = LocStep:new(self, "Sneak past the guards to the lever in the west room and pull it.", westLever, westLeverLoc)
  self.eastLeverHint = LocStep:new(self, "Sneak past the guards to the lever in the east room and pull it.", eastLever, eastLeverLoc)
  self.northLeverHint = LocStep:new(self, "Sneak past the guards to the lever in the north room and pull it.", northLever, northLeverLoc)
  self.openCase = LocStep:new(self, "Open the display case at the south end of the basement.", displayCase, displayCaseLoc)
  self.takeHeart = LocStep:new(self, "Take the heart from the display case.", displayCaseOpen, displayCaseLoc)
    :addDialogStep("What?!", "Are you sure?", "I knew it.", "What a twist!", "That's so sweet.")
    :setAllowInCutscene()

  local function toCaelyn(step) return ConditionalStep:new(self, self.climbUp):addStep(self.inUpstairs, step) end

  local function upstairs(step, text) return ConditionalStep:new(self, self.climbStairs, text):addStep(self.inGalaUpper, step) end

  local function downstairs(step, text) return ConditionalStep:new(self, step, text):addStep(self.inGalaUpper, self.goDownstairs) end

  local function toBasement(step) return ConditionalStep:new(self, self.enterBasement):addStep(self.inBasement, step) end

  -- if the player ends up outside the museum, back in through Caelyn
  local reenterGala = ConditionalStep:new(self, self.getMaskBack):addStep(self.maskWorn, self.enterGala):addStep(self.mask, self.wearMask)
  local function inGala(step, text) return ConditionalStep:new(self, reenterGala, text):addStep(self.inGala, step) end

  self.startQuest = ConditionalStep:new(self, toCaelyn(self.talkToStart), "Talk to Caelyn upstairs in the house north of Edgeville bank.")

  self.getDisguises = ConditionalStep:new(self, toCaelyn(self.askForDisguises), "Get disguises from Thessalia in Varrock.")
    :addStep(Logic.AND(self.disguisesTask, self.masksGiven, self.maskPair), toCaelyn(self.giveMasks))
    :addStep(self.disguisesTask, self.getMasks)

  self.solveSmokeBombs = ConditionalStep
    :new(self, self.waitForCaelyn) --each call flips a var that identifies where to click, real easy
    :addStep(Logic.AND(self.easyMode, self.workbenchCalled), self.useWorkbench:copy():hideArrow()) --easymode draws arrow ingame for you, which doubled the arrow
    :addStep(Logic.AND(self.easyMode, self.partsCalled), self.usePartsCrate:copy():hideArrow())
    :addStep(Logic.AND(self.easyMode, self.fishCalled), self.useFishBarrel:copy():hideArrow())
    :addStep(Logic.AND(self.easyMode, self.powderCalled), self.usePowderBarrel:copy():hideArrow())
    :addStep(self.workbenchCalled, self.useWorkbench)
    :addStep(self.partsCalled, self.usePartsCrate)
    :addStep(self.fishCalled, self.useFishBarrel)
    :addStep(self.powderCalled, self.usePowderBarrel)
  self.makeSmokeBombs = ConditionalStep:new(self, toCaelyn(self.askForBombs), "Make smoke bombs with Caelyn.")
    :addStep(Logic.AND(self.smokeBombsTask, self.smokeBombs), toCaelyn(self.giveBombs))
    :addStep(
      Logic.AND(self.smokeBombsTask, self.makingBombs),
      PuzzleWrapperStep:new(self, self.solveSmokeBombs, "Click the object Caelyn calls out before time runs out, ten times in a row.")
    )
    :addStep(self.smokeBombsTask, toCaelyn(self.startBombs))

  self.caseTheMuseum = ConditionalStep:new(self, toCaelyn(self.talkAboutPlans), "Copy the gala plans from the Varrock Museum curator.")
    :addStep(self.galaPlans, toCaelyn(self.givePlans))
    :addStep(Logic.AND(self.casingTask, self.paperAndCrayons), self.pickpocketCurator)

  self.prepare = ConditionalStep:new(self, self.caseTheMuseum)
    :addStep(self.disguisesTask, self.getDisguises)
    :addStep(self.smokeBombsTask, self.makeSmokeBombs)
    :addStep(self.casingTask, self.caseTheMuseum)
    :addStep(Logic.NOT(self.disguisesDone), self.getDisguises)
    :addStep(Logic.NOT(self.smokeBombsDone), self.makeSmokeBombs)

  self.joinGala = inGala(self.watchIntro, "Join the gala at the Varrock Museum.")

  self.findBasement = inGala(self.tryBasement, "Find a way into the basement.")
  self.meetDwarf = inGala(upstairs(self.talkToDwarf), "Talk to the Drunken Dwarf upstairs.")

  self.findMordautsPrice = upstairs(self.askMordaut, "Find out what Mr Mordaut wants for his drink token.")
  self.winDanceOff = upstairs(self.danceOff, "Win a drink token in a dance-off with the masked woman.")
  self.getBartenderToken = downstairs(self.getOwnToken, "Get a drink token from the Bartender.")
  self.stealToken = downstairs(self.pickpocketAttendee, "Steal a drink token from one of the attendees.")
  self.tradeCheese = ConditionalStep:new(self, upstairs(self.giveCheese), "Trade Mr Mordaut a cheese tray for his drink token.")
    :addStep(Logic.NOT(self.cheeseObtained), downstairs(self.getCheese))

  self.collectTokens = inGala(
    ConditionalStep:new(self, upstairs(self.startDistraction))
      :addStep(Logic.NOT(self.cheeseRequested), self.findMordautsPrice)
      :addStep(Logic.NOT(self.danceToken), self.winDanceOff)
      :addStep(Logic.NOT(self.ownToken), self.getBartenderToken)
      :addStep(Logic.NOT(self.pickpocketedToken), self.stealToken)
      :addStep(Logic.NOT(self.mordautToken), self.tradeCheese),
    "Give the four drink tokens to the Drunken Dwarf."
  )

  self.goToBasement = inGala(toBasement(self.listenToCaelyn), "Head down to the basement.")

  self.pullWestLever =
    inGala(toBasement(PuzzleWrapperStep:new(self, SneakStep:new(self, "west"), self.westLeverHint)), "Pull the lever in the west room.")
  self.pullEastLever =
    inGala(toBasement(PuzzleWrapperStep:new(self, SneakStep:new(self, "east"), self.eastLeverHint)), "Pull the lever in the east room.")
  self.pullNorthLever =
    inGala(toBasement(PuzzleWrapperStep:new(self, SneakStep:new(self, "north"), self.northLeverHint)), "Pull the lever in the north room.")
  self.pullLevers = ConditionalStep
    :new(self, self.pullNorthLever) --north has potentially long wait times :/
    :addStep(Logic.NOT(self.westLeverPulled), self.pullWestLever) --west is easiest and shows the player kinda how it works
    :addStep(Logic.NOT(self.eastLeverPulled), self.pullEastLever) --east is harder, but builds trust a bit

  self.openTheCase = inGala(toBasement(self.openCase), "Open the display case in the basement.")
  self.takeTheHeart = ConditionalStep:new(self, self.takeHeart, "Steal the heart from the display case.")
    :addStep(self.inGalaGround, self.enterBasement)

  self.finishQuest = ConditionalStep:new(self, toCaelyn(self.talkToFinish), "Talk to Caelyn back in Edgeville.")
end

function Heartstealer:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.startQuest
  steps[10] = self.startQuest
  steps[15] = self.startQuest
  steps[20] = self.prepare
  steps[25] = self.pepTalk
  steps[30] = self.joinGala
  steps[35] = self.joinGala
  steps[40] = self.findBasement
  steps[45] = self.meetDwarf
  steps[50] = self.collectTokens
  steps[55] = self.collectTokens
  steps[60] = self.goToBasement
  steps[65] = self.pullLevers
  steps[70] = self.openTheCase
  steps[75] = self.takeTheHeart
  steps[80] = self.takeTheHeart
  steps[85] = self.finishQuest
  return steps
end

function Heartstealer:getCompletionNote()
  if self.lampClaimed:check() then return nil end
  return "Members with level 20 Thieving can talk to Caelyn for a Thieving XP lamp."
end

function Heartstealer:getWatchedRequirements() return { self.lampClaimed } end

function Heartstealer:getSections()
  return {
    Section:new("Preparations of the heist", { self.startQuest, self.getDisguises, self.makeSmokeBombs, self.caseTheMuseum }),
    Section:new("The gala", {
      self.pepTalk,
      self.joinGala,
      self.findBasement,
      self.meetDwarf,
      self.findMordautsPrice,
      self.winDanceOff,
      self.getBartenderToken,
      self.stealToken,
      self.tradeCheese,
      self.collectTokens,
    }),
    Section:new("The heist", {
      self.goToBasement,
      self.pullWestLever,
      self.pullEastLever,
      self.pullNorthLever,
      self.openTheCase,
      self.takeTheHeart,
      self.finishQuest,
    }),
  }
end

function Heartstealer:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("Heartstealer [Name] title"),
    Reward:new("Scarlet Thief's mask cosmetic override"),
    Reward:new("Scarlet Thief's outfit cosmetic override"),
    Reward:experience(SkillType.THIEVING, 2500, true),
  }
end

return Heartstealer
