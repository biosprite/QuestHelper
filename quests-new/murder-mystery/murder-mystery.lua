local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint

local GUARD = wp(2741, 3561, 0)
local GOSSIP = wp(2741, 3557, 0)
local SALESMAN = wp(2694, 3493, 0)
local MURDER_SCENE = wp(2746, 3578, 0)
local WINDOW = wp(2748, 3577, 0)
local FLOUR_BARREL = wp(2733, 3582, 0)
local SACKS = wp(2731, 3582, 0)
local STAIRS_UP = wp(2736, 3581, 0)
local STAIRS_DOWN = wp(2736, 3581, 1)
local DOG_GATE = wp(2749, 3578, 0)

local SINCLAIRS = {
  {
    name = "Anna",
    poisonLine = "compost heap fester",
    npc = id.NPC.ANNA_SINCLAIR,
    multi = id.NPC.KR_ANNA_SINCLAIR_MULTI,
    at = wp(2734, 3575, 0),
    barrel = id.Loc.MURDERBARRELA,
    barrelAt = wp(2733, 3575, 0),
    silver = id.Obj.MURDERNECKLACE,
    dusted = id.Obj.MURDERNECKLACEDUST,
    print = id.Obj.MURDERFINGERPRINTA,
    alibi = "the compost heap",
    alibiLoc = id.Loc.MURDERCOMPOST,
    alibiAt = wp(2730, 3572, 0),
  },
  {
    name = "Bob",
    poisonLine = "problem with the beehive",
    npc = id.NPC.BOB_SINCLAIR,
    multi = id.NPC.KR_BOB_SINCLAIR_MULTI,
    at = wp(2748, 3559, 0),
    barrel = id.Loc.MURDERBARRELB,
    barrelAt = wp(2735, 3579, 0),
    silver = id.Obj.MURDERCUP,
    dusted = id.Obj.MURDERCUPDUST,
    print = id.Obj.MURDERFINGERPRINTB,
    alibi = "the beehive",
    alibiLoc = id.Loc.MURDERHIVE,
    alibiAt = wp(2730, 3559, 0),
  },
  {
    name = "Carol",
    poisonLine = "unblock a simple drain",
    npc = id.NPC.CAROL_SINCLAIR,
    multi = id.NPC.KR_CAROL_SINCLAIR_MULTI,
    at = wp(2734, 3581, 1),
    barrel = id.Loc.MURDERBARRELC,
    barrelAt = wp(2733, 3580, 1),
    silver = id.Obj.MURDERBOTTLE,
    dusted = id.Obj.MURDERBOTTLEDUST,
    print = id.Obj.MURDERFINGERPRINTC,
    alibi = "the drain",
    alibiLoc = id.Loc.MURDERDRAIN,
    alibiAt = wp(2736, 3573, 0),
  },
  {
    name = "David",
    poisonLine = "nest of spiders upstairs",
    npc = id.NPC.DAVID_SINCLAIR,
    multi = id.NPC.KR_DAVID_SINCLAIR_MULTI,
    at = wp(2739, 3581, 0),
    barrel = id.Loc.MURDERBARRELD,
    barrelAt = wp(2733, 3577, 1),
    silver = id.Obj.MURDERBOOK,
    dusted = id.Obj.MURDERBOOKDUST,
    print = id.Obj.MURDERFINGERPRINTD,
    alibi = "the nest of spiders upstairs",
    alibiLoc = id.Loc.MURDERWEB,
    alibiAt = wp(2740, 3574, 1),
  },
  {
    name = "Elizabeth",
    poisonLine = "nest of mosquitos under the fountain",
    npc = id.NPC.ELIZABETH_SINCLAIR,
    multi = id.NPC.KR_ELIZABETH_SINCLAIR_MULTI,
    at = wp(2746, 3581, 1),
    barrel = id.Loc.MURDERBARRELE,
    barrelAt = wp(2747, 3581, 1),
    silver = id.Obj.MURDERNEEDLE,
    dusted = id.Obj.MURDERNEEDLEDUST,
    print = id.Obj.MURDERFINGERPRINTE,
    alibi = "the fountain",
    alibiLoc = id.Loc.MURDERFOUNTAIN,
    alibiAt = wp(2747, 3563, 0),
  },
  {
    name = "Frank",
    poisonLine = "clean that family crest",
    npc = id.NPC.FRANK_SINCLAIR,
    multi = id.NPC.KR_FRANK_SINCLAIR_MULTI,
    at = wp(2742, 3577, 0),
    barrel = id.Loc.MURDERBARRELF,
    barrelAt = wp(2747, 3577, 1),
    silver = id.Obj.MURDERPOT,
    dusted = id.Obj.MURDERPOTDUST,
    print = id.Obj.MURDERFINGERPRINTF,
    alibi = "the family crest",
    alibiLoc = id.Loc.MURDERSIGN,
    alibiAt = wp(2746, 3573, 0),
  },
}

local WINDOWS = {
  id.Loc.MURDERWINDOW,
  id.Loc.KR_MANSION_WINDOW_MULTI_01,
  id.Loc.KR_MANSION_WINDOW_MULTI_02,
  id.Loc.KR_MANSION_WINDOW_MULTI_03,
}
local GUARDS = { id.NPC.MURDERGUARD, id.NPC.KR_MURDERGUARD_HOUSE_MULTI }

local THREADS = {
  { colour = "red", obj = id.Obj.MURDERTHREADR, owners = { 2, 3 } },
  { colour = "green", obj = id.Obj.MURDERTHREADG, owners = { 1, 4 } },
  { colour = "blue", obj = id.Obj.MURDERTHREADB, owners = { 5, 6 } },
}

local ASK_POISON = "Why'd you buy poison the other day?"

-- MURDERSUS holds the murderer, 1 to 6 in the family's own order. Every value read off the var in
-- game, so the six candidates collapse to one and the thread and the elimination are only a fallback
-- for a var that will not read.

local UPSTAIRS = Coords.Zone:new(wp(2728, 3555, 1), wp(2752, 3585, 1))

---@class MurderMystery: QuestHelper
local MurderMystery = QuestHelper:new("Murder Mystery", "MURDER_MYSTERY")

function MurderMystery:setupRequirements()
  self.pot = ItemRequirement:new("Pot", id.Obj.POT_EMPTY):setHighlightInInventory(true)
    :setObtainableDuringQuest()
  self.flour = ItemRequirement:new("Pot of flour", id.Obj.POT_FLOUR):setHighlightInInventory(true)
  self.flypaper = ItemRequirement:new("Flypaper", id.Obj.MURDERPAPER):setHighlightInInventory(true)
  self.pungentPot = ItemRequirement:new("Pungent pot", id.Obj.MURDERPOT2):setHighlightInInventory(true)

  self.cleanDagger = ItemRequirement:new("Criminal's dagger", id.Obj.MURDERWEAPON):setHighlightInInventory(true)
  self.dustedDagger = ItemRequirement:new("Criminal's dagger", id.Obj.MURDERWEAPONDUST):setHighlightInInventory(true)
  self.dagger =
    ItemRequirement:new("Criminal's dagger", id.Obj.MURDERWEAPON):addAlternates(id.Obj.MURDERWEAPONDUST):setHighlightInInventory(true)

  self.threadIs = {}
  for _, t in ipairs(THREADS) do
    self.threadIs[#self.threadIs + 1] = ItemRequirement:new("Criminal's thread", t.obj)
  end

  self.thread = ItemRequirement:new("Criminal's thread", id.Obj.MURDERTHREADR):addAlternates(id.Obj.MURDERTHREADG, id.Obj.MURDERTHREADB)

  self.unknownPrint = ItemRequirement:new("Unknown print", id.Obj.MURDERFINGERPRINT1):setHighlightInInventory(true)
  self.killersPrint = ItemRequirement:new("Killer's print", id.Obj.MURDERFINGERPRINT):setHighlightInInventory(true)

  local clean = ItemRequirement:new("A silver item", SINCLAIRS[1].silver)
  local dusted = ItemRequirement:new("A floured silver item", SINCLAIRS[1].dusted)
  local either = ItemRequirement:new("A silver item", SINCLAIRS[1].silver):addAlternates(SINCLAIRS[1].dusted)
  local prints = ItemRequirement:new("A suspect's print", SINCLAIRS[1].print)
  for i, s in ipairs(SINCLAIRS) do
    if i > 1 then
      clean:addAlternates(s.silver)
      dusted:addAlternates(s.dusted)
      either:addAlternates(s.silver, s.dusted)
      prints:addAlternates(s.print)
    end
  end
  self.cleared, self.guilty = {}, {}
  self.cleanOf, self.dustedOf, self.printOf = {}, {}, {}
  for _, s in ipairs(SINCLAIRS) do
    self.cleared[#self.cleared + 1] = DialogRequirement:new({ "clears " .. s.name }, true, true)
    self.guilty[#self.guilty + 1] = DialogRequirement:new({ "exact match to " .. s.name }, true, true)
    self.cleanOf[#self.cleanOf + 1] = ItemRequirement:new(s.name .. "'s silver", s.silver)
    self.dustedOf[#self.dustedOf + 1] = ItemRequirement:new(s.name .. "'s floured silver", s.dusted)
    self.printOf[#self.printOf + 1] = ItemRequirement:new(s.name .. "'s print", s.print):setHighlightInInventory(true)
  end

  self.handled, self.tested = {}, {}
  for _, s in ipairs(SINCLAIRS) do
    self.handled[#self.handled + 1] = ItemRequirement:new(s.name .. "'s silver", s.silver):addAlternates(s.dusted, s.print)
    self.tested[#self.tested + 1] = ItemRequirement:new(s.name .. "'s print", s.print):setHighlightInInventory(true)
  end

  self.cleanSilver = clean:setHighlightInInventory(true)
  self.dustedSilver = dusted:setHighlightInInventory(true)
  self.anySilver = either:setHighlightInInventory(true)
  self.anyPrint = prints:setHighlightInInventory(true)
  self.upstairs = ZoneRequirement:new(UPSTAIRS, false, "Upstairs in the mansion")

  self.heardOfTheSalesman = DialogRequirement:new({ "made a big sale" }, true, true)
  self.heardWhoBought = DialogRequirement:new({ "all bought a bottle" }, true, true)
  self.heardTheDog = DialogRequirement:message({ "someone the dog knew" }, true, true)
  self.threadOwned = DialogRequirement:new({ "trousers" }, true, true)

  self.saidWhy = {}
  for _, s in ipairs(SINCLAIRS) do
    self.saidWhy[#self.saidWhy + 1] = DialogRequirement:new({ s.poisonLine }, true, true)
  end

  self.foundTheLie = DialogRequirement:message({
    "nobody's used poison here",
    "nobody's cleaned it recently",
    "don't seem poisoned at all",
  }, true, true)
end

function MurderMystery:setupSteps()
  self.talkToGuard = NpcStep:new(self, "Talk to a guard outside Sinclair Mansion, north-east of Seers' Village.", GUARDS, GUARD)
    :addDialogStep("[Accept Quest]")

  self.searchTheScene = ObjStep:new(
    self,
    "Search the murder scene in the north-east of the mansion, and take the criminal's dagger and the pungent pot.",
    { id.Obj.MURDERWEAPON, id.Obj.MURDERPOT2 },
    MURDER_SCENE
  )
  self.searchTheWindow = LocStep:new(self, "Investigate the smashed window for the criminal's thread.", WINDOWS, WINDOW)
  self.investigateTheGate = LocStep:new(
    self,
    "Investigate the sturdy wooden gate east of the mansion. The dog barks at strangers, so whoever did it was " .. "someone it knew.",
    { id.Loc.MURDERDOGGATEL, id.Loc.MURDERDOGGATER },
    DOG_GATE
  )
  self.takeFlypaper = LocStep:new(
    self,
    "Take two sheets of flypaper from the sacks in the gardener's shed, north-west of the mansion: one for the "
      .. "dagger and one for the suspect's silver. Come back for another sheet if a suspect comes up clean.",
    id.Loc.MURDERSACKS,
    SACKS
  ):addDialogStep("Yes, it might be useful")
  self.fillThePot =
    LocStep:new(self, "Fill your pot with flour from the barrel in the kitchen.", id.Loc.FLOURBARREL, FLOUR_BARREL, self.pot)

  self.climbTheStairs =
    LocStep:new(self, "Climb the spiral staircase: what you want next is upstairs.", id.Loc.MURDER_QIP_SPIRALSTAIRS, STAIRS_UP)
  self.descendTheStairs = LocStep:new(self, "Go back down the spiral staircase.", id.Loc.MURDER_QIP_SPIRALSTAIRSTOP, STAIRS_DOWN)

  local function onItsFloor(step, at, going)
    if at.level == 1 then
      local up = self.climbTheStairs
      if going then up = LocStep:new(self, "Go upstairs " .. going .. ".", id.Loc.MURDER_QIP_SPIRALSTAIRS, STAIRS_UP) end
      return ConditionalStep:new(self, up):addStep(self.upstairs, step)
    end
    local down = self.descendTheStairs
    if going then down = LocStep:new(self, "Go back down " .. going .. ".", id.Loc.MURDER_QIP_SPIRALSTAIRSTOP, STAIRS_DOWN) end
    return ConditionalStep:new(self, step):addStep(self.upstairs, down)
  end

  self.barrels = {}
  for i, s in ipairs(SINCLAIRS) do
    self.barrels[i] =
      onItsFloor(LocStep:new(self, "Search " .. s.name .. "'s barrel for the silver item inside.", s.barrel, s.barrelAt), s.barrelAt)
  end
  self.searchTheBarrels =
    ConditionalStep:new(self, self.barrels[#SINCLAIRS], "Search the six suspects' barrels for the silver item inside each.")
  for i = 1, #SINCLAIRS do
    self.searchTheBarrels:addStep(Logic.NOT(self.handled[i]), self.barrels[i])
  end

  self.flourTheDagger = DetailedStep:new(self, "Use the pot of flour on the criminal's dagger.", nil, self.cleanDagger, self.flour)
  self.printTheDagger = DetailedStep:new(
    self,
    "Use the floured dagger on a blank sheet of flypaper to lift the killer's print off it.",
    nil,
    self.dustedDagger,
    self.flypaper
  )
  self.comparePrints = DetailedStep:new(
    self,
    "Use the suspect's print on the unknown print. A match names the murderer; a miss clears them and " .. "destroys the print.",
    nil,
    self.unknownPrint
  )

  self.flourSilver, self.paperSilver, self.testSibling = {}, {}, {}
  for i, sib in ipairs(SINCLAIRS) do
    self.flourSilver[i] = DetailedStep:new(self, "Use the pot of flour on " .. sib.name .. "'s silver.", nil, self.cleanOf[i], self.flour)
    self.paperSilver[i] =
      DetailedStep:new(self, "Use " .. sib.name .. "'s floured silver on a blank sheet of flypaper.", nil, self.dustedOf[i], self.flypaper)
    self.testSibling[i] = ConditionalStep:new(self, self.barrels[i], "Test " .. sib.name .. "'s silver against the print.")
    self.testSibling[i]:addStep(self.printOf[i], self.comparePrints)
    self.testSibling[i]:addStep(Logic.AND(self.dustedOf[i], self.flypaper), self.paperSilver[i])
    self.testSibling[i]:addStep(self.dustedOf[i], self.takeFlypaper)
    self.testSibling[i]:addStep(Logic.AND(self.cleanOf[i], self.flour), self.flourSilver[i])
    self.testSibling[i]:addStep(self.cleanOf[i], self.fillThePot)
  end
  self.findTheMurderer =
    ConditionalStep:new(self, self.testSibling[1], "Dust each suspect's silver in turn and compare the print, until one matches.")
  for i, sib in ipairs(SINCLAIRS) do
    self.findTheMurderer:addStep(
      Logic.AND(VarRequirement:new("MURDERSUS", i, "==", "VarPlayer", sib.name), Logic.NOT(self.cleared[i])),
      self.testSibling[i]
    )
  end

  for i, t in ipairs(THREADS) do
    for _, owner in ipairs(t.owners) do
      self.findTheMurderer:addStep(Logic.AND(self.threadIs[i], Logic.NOT(self.cleared[owner])), self.testSibling[owner])
    end
  end
  for i = 1, #SINCLAIRS do
    self.findTheMurderer:addStep(Logic.NOT(self.cleared[i]), self.testSibling[i])
  end

  self.talkToGossip = NpcStep:new(self, "Talk to the Gossip by the mansion gate.", id.NPC.GOSSIPY_MAN, GOSSIP)
    :addDialogStep("Who do you think was responsible?")
  self.talkToSalesman = NpcStep:new(self, "Talk to the Poison Salesman in the Seers' Village pub.", id.NPC.POISON_SALESMAN, SALESMAN)
    :addDialogStep("Who did you sell Poison to at the house?")

  self.tellTheGuard = NpcStep:new(self, "Tell a guard you know who did it.", GUARDS, GUARD, self.thread, self.killersPrint)
    :addDialogStep("I know who did it!")

  self.askSuspect, self.askOf, self.checkTheSource = {}, {}, {}
  for i, s in ipairs(SINCLAIRS) do
    local ask = NpcStep:new(self, "Ask " .. s.name .. " what the poison was for.", { s.npc, s.multi }, s.at):addDialogStep(ASK_POISON)
    self.askOf[i] = ask
    self.checkTheSource[i] = LocStep:new(
      self,
      "Look at " .. s.alibi .. ", which " .. s.name .. " says the poison went on. The murderer's will show no sign of it.",
      s.alibiLoc,
      s.alibiAt
    )
    self.askSuspect[i] = ConditionalStep:new(self, onItsFloor(ask, s.at, "to talk to " .. s.name))
      :addStep(self.saidWhy[i], onItsFloor(self.checkTheSource[i], s.alibiAt, "to look at " .. s.alibi))
  end
  self.threadSteps = {}
  for i, t in ipairs(THREADS) do
    local a, b = SINCLAIRS[t.owners[1]], SINCLAIRS[t.owners[2]]
    self.threadSteps[i] = NpcStep:new(
      self,
      "Show the " .. t.colour .. " thread to " .. a.name .. " and " .. b.name .. ": it matches one of their trousers.",
      { a.npc, a.multi, b.npc, b.multi },
      a.at
    ):addDialogStep("Do you recognise this thread?")
  end
  self.showTheThread = ConditionalStep:new(
    self,
    self.threadSteps[1],
    "Show the criminal's thread to the suspects. Only the one whose trousers match will say so."
  )
  for i = 1, #THREADS do
    self.showTheThread:addStep(self.threadIs[i], self.threadSteps[i])
  end

  self.askAboutThePoison =
    ConditionalStep:new(self, self.askSuspect[1], "Ask the suspects what the poison was for, and look at the thing each of them names.")
  for i, sib in ipairs(SINCLAIRS) do
    self.askAboutThePoison:addStep(VarRequirement:new("MURDERSUS", i, "==", "VarPlayer", sib.name), self.askSuspect[i])
  end
  for i = 1, #SINCLAIRS do
    self.askAboutThePoison:addStep(self.guilty[i], self.askSuspect[i])
  end
end

function MurderMystery:getRequiredItems() return { self.pot } end

function MurderMystery:loadSteps()
  local investigate = ConditionalStep:new(self, self.searchTheScene)
  investigate:addStep(Logic.AND(self.thread, self.killersPrint, self.foundTheLie), self.tellTheGuard)
  investigate:addStep(Logic.AND(self.thread, self.killersPrint, self.heardOfTheSalesman, self.heardWhoBought), self.askAboutThePoison)
  investigate:addStep(Logic.AND(self.thread, self.killersPrint, self.heardOfTheSalesman), self.talkToSalesman)
  investigate:addStep(Logic.AND(self.thread, self.killersPrint), self.talkToGossip)
  investigate:addStep(Logic.AND(self.thread, self.unknownPrint), self.findTheMurderer)
  investigate:addStep(Logic.AND(self.thread, Logic.NOT(self.threadOwned), Logic.NOT(self.unknownPrint)), self.showTheThread)
  investigate:addStep(Logic.AND(self.thread, self.dustedDagger, self.flypaper), self.printTheDagger)
  investigate:addStep(Logic.AND(self.thread, self.cleanDagger, self.flour), self.flourTheDagger)
  investigate:addStep(Logic.AND(self.thread, self.dagger, self.flypaper), self.fillThePot)
  investigate:addStep(Logic.AND(self.thread, self.dagger), self.takeFlypaper)
  investigate:addStep(Logic.AND(self.dagger, self.pungentPot), self.searchTheWindow)
  investigate:addStep(Logic.AND(Logic.NOT(self.dagger), Logic.NOT(self.heardTheDog)), self.investigateTheGate)

  return {
    [0] = self.talkToGuard,
    [1] = investigate,
  }
end

function MurderMystery:getRewards()
  return {
    Rewards:questPoints(3),
    Rewards:experience(SkillType.CRAFTING, 1406),
    Rewards:item("Coins", 2000, id.Obj.COINS),
  }
end

function MurderMystery:getSections()
  return {
    Section:new("The crime scene", {
      self.talkToGuard,
      self.searchTheScene,
      self.investigateTheGate,
      self.searchTheWindow,
      self.showTheThread,
      self.climbTheStairs,
    }),
    Section:new("Fingerprints", {
      self.takeFlypaper,
      self.fillThePot,
      self.flourTheDagger,
      self.printTheDagger,
      self.findTheMurderer,
      self.comparePrints,
    }),
    Section:new("The poison", {
      self.talkToGossip,
      self.talkToSalesman,
      self.askAboutThePoison,
      self.tellTheGuard,
    }),
  }
end

return MurderMystery
