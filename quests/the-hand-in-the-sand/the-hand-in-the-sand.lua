--[[To reset:
!setvar HANDSAND_QUEST 0
!setvar HANDSAND_SERUM 0
!setvar HANDSAND_TELE 0
!setvar HANDSAND_COUNTER_MULTI 0
!setvar HANDSAND_COFFEE_MULTI 0
!setvar HANDSAND_SANDY_MULTI 0
!setvar HANDSAND_QUESTION1 0
!setvar HANDSAND_QUESTION2 0
!setvar HANDSAND_QUESTION3 0
!setvar HANDSAND_TRANSMIT 0

Follow-up quests (Back to my Roots, One Foot in the Grave), reset them too if done:
!setvar ROOTS_QUEST 0
!setvar HANDSAND2_QUESTLOG 0

To get the required items:
!give VIAL_EMPTY 2
!give REDBERRIES 1
!give WHITE_BERRIES 1
!give BULLSEYE_LANTERN_LENS 1
!give EARTHRUNE 5
!give BUCKET_SAND 1
]]

local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPCs
local BERT = wp(2550, 3102, 0)
local BARTENDER = wp(2554, 3077, 0)
local GUARD_CAPTAIN = wp(2548, 3079, 0)
local SANDY = wp(2788, 3176, 0)
local BETTY = wp(3013, 3260, 0)
local ENTRANA_MONKS = wp(3043, 3235, 0)
local MAZION = wp(2820, 3342, 0)

-- Locations
local WIZARDS_GUILD_BELL = wp(2598, 3085, 0)
local OUTSIDE_WIZARDS_GUILD = wp(2598, 3087, 0)
local SANDYS_OFFICE = wp(2790, 3175, 0)
local SANDYS_DESK = wp(2788, 3174, 0)
local COFFEE_MUG = wp(2789, 3176, 0)
local BETTYS_COUNTER = wp(3013, 3258, 0)
local BETTYS_DOOR = wp(3017, 3259, 0)
local BETTYS_DOORWAY = wp(3016, 3259, 0)

local SANDY_ID = id.NPC.HANDSAND_SANDY0
local ENTRANA_MONK_IDS = { id.NPC.SHIPMONK, id.NPC.SHIPMONK1_B, id.NPC.SHIPMONK1_C }

local SANDY_PROBLEM = "I have a rather sandy problem that I'd like to palm off on you."
local BETTY_OPTION = "Talk to Betty about The Hand in the Sand."
local DISTRACTIONS = {
  "There's a herd of huge mutant herring about to drop from the sky!",
  "But the pygmy shrews have eaten all the sand!",
  "A small parrot with a pink banana is sitting outside your window!",
}
local BEER_HAND_OVER_LINES = {
  "jus' wha' I need",
  "found a hand in the sand pit",
  "Lucky for him, means he can get even more work done",
  "find out who it",
}
local EARTH_RUNES = 5

---@class TheHandInTheSand: QuestHelper
local TheHandInTheSand = QuestHelper:new("The Hand in the Sand", "HAND_IN_THE_SAND")

function TheHandInTheSand:setupZones()
  self.yanille = Zone:new(wp(2528, 3063, 0), wp(2628, 3122, 0))
  self.sandysOffice = Zone:new(wp(2787, 3174, 0), wp(2792, 3176, 0))
  self.wizardsGuildGround = Zone:new(wp(2585, 3075, 0), wp(2610, 3100, 0))
  self.entrana = Zone:new(wp(2794, 3327, 0), wp(2878, 3393, 0))
end

function TheHandInTheSand:setupRequirements()
  self.beer = ItemRequirement:new("Beer", id.Obj.BEER):costs(2):setObtainableDuringQuest()
  self.beerCoins = ItemRequirement:new("Coins", id.Obj.COINS, 2):includeMoneyPouch()
  self.vial = ItemRequirement:new("Empty vial", id.Obj.VIAL_EMPTY)
  self.redberries = ItemRequirement:new("Redberries", id.Obj.REDBERRIES):setHighlightInInventory(true)
  self.whiteBerries = ItemRequirement:new("White berries", id.Obj.WHITE_BERRIES):setHighlightInInventory(true)
  self.lanternLens = ItemRequirement:new("Lantern lens", id.Obj.BULLSEYE_LANTERN_LENS):setHighlightInInventory(true)
  self.earthRunes = ItemRequirement:new("Earth runes", id.Obj.EARTHRUNE, EARTH_RUNES)
  self.bucketOfSand = ItemRequirement:new("Bucket of sand", id.Obj.BUCKET_SAND)
  self.secondVial = ItemRequirement:new("A second empty vial, to be teleported to Betty", id.Obj.VIAL_EMPTY, 2)

  self.itemReqs = { self.beer, self.vial, self.redberries, self.whiteBerries, self.lanternLens, self.earthRunes, self.bucketOfSand }
  self.itemRecs = { self.secondVial }
  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 49, false),
    SkillRequirement:new(SkillType.THIEVING, 17, false),
  }

  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.sandyHand = ItemRequirement:new("Sandy hand", id.Obj.HANDSAND_SANDYHAND)
  self.beerHand = ItemRequirement:new("Beer-soaked hand", id.Obj.HANDSAND_BEERHAND)
  self.bertsRota = ItemRequirement:new("Bert's rota", id.Obj.HANDSAND_ROTA_BERT)
  self.sandysRota = ItemRequirement:new("Sandy's rota", id.Obj.HANDSAND_ROTA_SANDY)
  self.sand = ItemRequirement:new("Sand", id.Obj.HANDSAND_SAND)
  self.scroll = ItemRequirement:new("A magic scroll", id.Obj.HANDSAND_SCROLL_MAGIC)
  self.emptyOrb = ItemRequirement:new("Magical orb", id.Obj.HANDSAND_ORB_STORAGE):setHighlightInInventory(true)
  self.recordingOrb = ItemRequirement:new("Magical orb (a)", id.Obj.HANDSAND_ORB_RECORDING)
  self.anyOrb = ItemRequirement:new("Magical orb", { id.Obj.HANDSAND_ORB_STORAGE, id.Obj.HANDSAND_ORB_RECORDING })
  self.bottledWater = ItemRequirement:new("Bottled water", id.Obj.HANDSAND_BOTTLE_WATER):setHighlightInInventory(true)
  self.redberryJuice = ItemRequirement:new("Redberry juice", id.Obj.HANDSAND_REDBERRY_JUICE):setHighlightInInventory(true)
  self.pinkDye = ItemRequirement:new("Pink dye", id.Obj.HANDSAND_PINK_DYE):setHighlightInInventory(true)
  self.roseLens = ItemRequirement:new("Rose-tinted lens", id.Obj.HANDSAND_ROSE_LENS)
  self.truthSerum = ItemRequirement:new("Truth serum", id.Obj.HANDSAND_TRUTHSERUM)
  self.wizardsHead = ItemRequirement:new("Wizard's head", id.Obj.HANDSAND_WIZHEAD)

  self.inYanille = ZoneRequirement:new(self.yanille)
  self.inSandysOffice = ZoneRequirement:new(self.sandysOffice)
  self.onEntrana = ZoneRequirement:new(self.entrana)
  -- He normally stands upstairs in the guild, the bell brings him to the ground floor.
  self.zavisticOutside = NpcRequirement:new("Zavistic Rarve is outside", id.NPC.ZOGRE_HUMAN_ZAVISTIC_RARVE, self.wizardsGuildGround)
  self.bettysDoorClosed = LocRequirement:new("Betty's door closed", id.Loc.FAI_PORTSARIM_DOOR_CLOSED):addCoords(BETTYS_DOOR)
  self.counterReady = VarRequirement:new("HANDSAND_COUNTER_MULTI", 1, "==")
  self.sandyDistracted = VarRequirement:new("HANDSAND_SANDY_MULTI", 1, "==")
  self.serumStarted = VarRequirement:new("HANDSAND_SERUM", 1, ">=")

  local function stage(value) return VarRequirement:new("HANDSAND_QUEST", value, "==") end
  local function stages(from, to)
    return Logic.AND(VarRequirement:new("HANDSAND_QUEST", from, ">="), VarRequirement:new("HANDSAND_QUEST", to, "<="))
  end
  local investigating = stages(40, 50)
  local makingSerum = stage(70)

  -- The Guard Captain drinks the beer a few lines before he takes the hand and the stage moves on.
  -- Walking away in between costs the beer, so this only holds while the conversation is open.
  self.handingOverBeer = Logic.OR(
    DialogRequirement:message("You give the beer to the Guard Captain", true, false),
    DialogRequirement:new(BEER_HAND_OVER_LINES, true, false)
  )
  self.needsBeer = Logic.AND(stage(10), Logic.NOT(self.beer), Logic.NOT(self.handingOverBeer))
  self.lostSandyHand = Logic.AND(stage(10), Logic.NOT(self.sandyHand))
  self.lostBeerHand = Logic.AND(stage(20), Logic.NOT(self.beerHand))
  self.lostBertsRota = Logic.AND(investigating, Logic.NOT(self.bertsRota))
  self.lostScroll = Logic.AND(stage(60), Logic.NOT(self.scroll))
  self.needsSand = Logic.AND(makingSerum, self.truthSerum, Logic.NOT(self.sand))
  -- Betty hands out a new bottle for any of the bottle's stages, up to the rose-tinted lens.
  local bottleItems = Logic.OR(self.bottledWater, self.redberryJuice, self.pinkDye, self.roseLens)
  self.lostBottle = Logic.AND(makingSerum, self.serumStarted, VarRequirement:new("HANDSAND_SERUM", 4, "<="), Logic.NOT(bottleItems))
  local serumMade = Logic.OR(Logic.AND(makingSerum, VarRequirement:new("HANDSAND_SERUM", 5, ">=")), stages(80, 90))
  self.lostSerum = Logic.AND(serumMade, Logic.NOT(self.truthSerum))
  self.lostOrb = Logic.AND(stages(80, 110), Logic.NOT(self.anyOrb))
  self.lostHead = Logic.AND(stage(150), Logic.NOT(self.wizardsHead))

  -- Zavistic Rarve only offers the teleport while the orb is in the backpack.
  self.canTeleportToBetty = Logic.AND(
    makingSerum,
    self.inYanille,
    self.secondVial,
    self.emptyOrb,
    VarRequirement:new("HANDSAND_TELE", 0, "=="),
    Logic.NOT(self.serumStarted)
  )
end

function TheHandInTheSand:getRequiredItems() return self.itemReqs end
function TheHandInTheSand:getRecommendedItems() return self.itemRecs end
function TheHandInTheSand:getSkillRequirements() return self.skillReqs end

function TheHandInTheSand:setupSteps()
  ---@param text string
  ---@param ... Requirement
  ---@return LocStep
  local function ringBell(text, ...)
    return LocStep:new(self, text, id.Loc.ZOGRE_OUTDOOR_BELL, WIZARDS_GUILD_BELL, ...):addDialogStep(SANDY_PROBLEM)
  end

  ---Points at Zavistic Rarve while he is outside, at the bell otherwise.
  ---@param bell DetailedStep
  ---@param action string
  ---@param ... Requirement
  ---@return ConditionalStep bellOrTalk
  ---@return NpcStep talk
  local function bellOrZavistic(bell, action, ...)
    local talk = NpcStep:new(
      self,
      "Talk to Zavistic Rarve or ring the bell again, and " .. action,
      id.NPC.ZOGRE_HUMAN_ZAVISTIC_RARVE,
      OUTSIDE_WIZARDS_GUILD,
      ...
    )
      :setAllowMultipleHighlights(false)
      :addDialogStep(SANDY_PROBLEM)
    bell:addSubSteps(talk)
    return ConditionalStep:new(self, bell):addStep(self.zavisticOutside, talk), talk
  end

  -- Starting out
  self.talkToBert = NpcStep
    :new(self, "Talk to Bert in his house by the sand pit in west Yanille.", id.NPC.HANDSAND_BERT, BERT, self.freeSlot)
    :addDialogStep("Eww a hand, in the sand! Why haven't you told the authorities?", "Sure, I'll give you a hand.", "Accept Quest")
    :addTele()
  self.reclaimSandyHand = NpcStep:new(self, "Talk to Bert for another sandy hand.", id.NPC.HANDSAND_BERT, BERT, self.freeSlot)
    :setVisibleWhen(self.lostSandyHand)
  self.buyBeer =
    NpcStep:new(self, "Buy a beer from the bartender in the Dragon Inn.", id.NPC.DRAGON_BARTENDER, BARTENDER, self.beerCoins, self.freeSlot)
      :addDialogStep("One cheap beer please!")
      :setVisibleWhen(self.needsBeer)
  self.giveBeer = NpcStep:new(
    self,
    "Talk to the Guard Captain in the Dragon Inn, south of Bert, with a beer and the sandy hand.",
    id.NPC.HANDSAND_GUARD_CAPTAIN,
    GUARD_CAPTAIN,
    self.beer,
    self.sandyHand
  ):addSubSteps(self.reclaimSandyHand, self.buyBeer)
  self.reclaimBeerHand = NpcStep:new(
    self,
    "Talk to the Guard Captain in the Dragon Inn for another beer-soaked hand.",
    id.NPC.HANDSAND_GUARD_CAPTAIN,
    GUARD_CAPTAIN,
    self.freeSlot
  ):setVisibleWhen(self.lostBeerHand)
  self.showHand = ringBell(
    "Ring the bell on the east side of the Wizards' Guild and show Zavistic Rarve the beer-soaked hand.",
    self.beerHand
  ):addSubSteps(self.reclaimBeerHand)
  self.showHandOutside = bellOrZavistic(self.showHand, "show him the beer-soaked hand.", self.beerHand)

  -- Investigating
  self.getBertsRota = NpcStep:new(self, "Return to Bert for a copy of his rota.", id.NPC.HANDSAND_BERT, BERT, self.freeSlot)
  self.searchDesk = LocStep:new(
    self,
    "Search Sandy's desk in his office in Brimhaven, south of the Shrimp and Parrot.",
    id.Loc.HANDSAND_DESK,
    SANDYS_DESK,
    self.freeSlot
  ):addTele(Lodestones.Karamja)
  self.pickpocketSandy = NpcStep
    :exact(self, "Pickpocket Sandy until you get some sand. It can take a few tries.", SANDY_ID, SANDY, self.freeSlot)
    :setRightClick()
  self.reclaimBertsRota = NpcStep
    :new(self, "Talk to Bert in Yanille for another copy of his rota.", id.NPC.HANDSAND_BERT, BERT, self.freeSlot)
    :setVisibleWhen(self.lostBertsRota)
    :addTele()
  self.talkToBertAboutHours =
    NpcStep
      :new(self, "Return to Bert in Yanille and tell him about his hours.", id.NPC.HANDSAND_BERT, BERT, self.bertsRota, self.sandysRota)
      :addSubSteps(self.reclaimBertsRota)
      :addTele()
  self.reclaimScroll = NpcStep:new(self, "Talk to Bert for another magic scroll.", id.NPC.HANDSAND_BERT, BERT, self.freeSlot)
    :setVisibleWhen(self.lostScroll)
  self.showScroll =
    ringBell("Ring the Wizards' Guild bell again and show Zavistic Rarve the magic scroll.", self.scroll):addSubSteps(self.reclaimScroll)
  self.showScrollOutside = bellOrZavistic(self.showScroll, "show him the magic scroll.", self.scroll)

  -- Making the truth serum
  self.teleportToBetty = ringBell(
      "Ring the Wizards' Guild bell and give Zavistic Rarve your second vial to be teleported to Betty. To skip this, travel to Port Sarim.",
      self.secondVial
    )
    :addDialogStep("Can you help me more?", "Yes, that would be great!")
    :setVisibleWhen(self.canTeleportToBetty)
  local teleportTalk
  self.teleportOutside, teleportTalk = bellOrZavistic(
    self.teleportToBetty,
    "give him your second vial to be teleported to Betty. To skip this, travel to Port Sarim.",
    self.secondVial
  )
  teleportTalk:addDialogStep("Can you help me more?", "Yes, that would be great!")
  self.reclaimBottle = NpcStep:new(self, "Talk to Betty in Port Sarim for another bottle.", id.NPC.BETTY, BETTY, self.freeSlot)
    :addDialogStep(BETTY_OPTION, "I've lost my bottle!")
    :setVisibleWhen(self.lostBottle)
    :addTele()
  self.talkToBetty = NpcStep:new(self, "Talk to Betty in the magic shop in Port Sarim.", id.NPC.BETTY, BETTY, self.vial)
    :addDialogStep(BETTY_OPTION)
    :addSubSteps(self.teleportOutside, self.reclaimBottle)
    :addTele()
  self.addRedberries = DetailedStep:new(self, "Add the redberries to the bottled water.", nil, self.bottledWater, self.redberries)
  self.addWhiteBerries = DetailedStep:new(self, "Add the white berries to the redberry juice.", nil, self.redberryJuice, self.whiteBerries)
  self.dyeLens = DetailedStep:new(self, "Use the pink dye on the lantern lens.", nil, self.pinkDye, self.lanternLens)
  self.showLens = NpcStep:new(self, "Talk to Betty again.", id.NPC.BETTY, BETTY, self.roseLens):addDialogStep(BETTY_OPTION)
  self.openBettysDoor = LocStep:new(self, "Open the shop door.", id.Loc.FAI_PORTSARIM_DOOR_CLOSED, BETTYS_DOOR)
  self.useLensOnCounter = LocStep:parent(
    self,
    "Stand in the marked doorway and use the rose-tinted lens on the counter.",
    id.Loc.HANDSAND_COUNTER_MULTILOC,
    BETTYS_COUNTER,
    self.roseLens:copy():setHighlightInInventory(true)
  )
    :addIcon(id.Obj.HANDSAND_ROSE_LENS)
    :addTileMarkers(BETTYS_DOORWAY)
    :addSubSteps(self.openBettysDoor)
  self.getMoreSand = NpcStep:exact(self, "Pickpocket Sandy in Brimhaven for more sand.", SANDY_ID, SANDY, self.freeSlot)
    :setRightClick()
    :setVisibleWhen(self.needsSand)
    :addTele(Lodestones.Karamja)
  self.addSand = NpcStep
    :new(self, "Talk to Betty again to add Sandy's sand to the truth serum.", id.NPC.BETTY, BETTY, self.truthSerum, self.sand)
    :addDialogStep(BETTY_OPTION)
    :addSubSteps(self.getMoreSand)

  -- Questioning Sandy
  self.reclaimOrb = ringBell("Ring the Wizards' Guild bell in Yanille and ask Zavistic Rarve for a new magical orb.", self.freeSlot)
    :addDialogStep("I've lost my magical scrying orb!")
    :setVisibleWhen(self.lostOrb)
    :addTele()
  local orbTalk
  self.reclaimOrbOutside, orbTalk = bellOrZavistic(self.reclaimOrb, "ask him for a new magical orb.", self.freeSlot)
  orbTalk:addDialogStep("I've lost my magical scrying orb!")
  self.replaceSerum = NpcStep:new(self, "Talk to Betty in Port Sarim for another truth serum.", id.NPC.BETTY, BETTY, self.freeSlot)
    :addDialogStep(BETTY_OPTION, "I've lost it!")
    :setVisibleWhen(self.lostSerum)
    :addTele()
  self.distractSandy = NpcStep:exact(
    self,
    "Talk to Sandy in Brimhaven and pick a distraction. If he doesn't fall for it, talk to him again.",
    SANDY_ID,
    SANDY,
    self.truthSerum
  )
    :addDialogStep(table.unpack(DISTRACTIONS))
    :addSubSteps(self.reclaimOrbOutside, self.replaceSerum)
    :addTele(Lodestones.Karamja)
  self.spikeCoffee = LocStep:parent(
    self,
    "Quickly use the truth serum on Sandy's coffee mug while he looks out of the window.",
    id.Loc.HANDSAND_COFFEE_MULTILOC,
    COFFEE_MUG,
    self.truthSerum:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.HANDSAND_TRUTHSERUM)
  self.goToSandysOffice = DetailedStep:new(self, "Activate the magical orb in Sandy's office in Brimhaven.", SANDYS_OFFICE, self.emptyOrb)
    :addTele(Lodestones.Karamja)
    :addHighlightZones(self.sandysOffice)
  self.activateOrb = DetailedStep:new(self, "Activate the magical orb in Sandy's office.", nil, self.emptyOrb)
    :addSubSteps(self.goToSandysOffice)
  self.questionSandy = NpcStep:exact(self, "Talk to Sandy and ask him all three questions.", SANDY_ID, SANDY, self.recordingOrb)
    :addDialogStep(
      "Why is Bert's rota different from the original?",
      "Why doesn't Bert remember the change in his hours?",
      "What happened to the wizard?"
    )

  -- Finding Clarence
  self.showRecording = ringBell("Ring the Wizards' Guild bell in Yanille and tell Zavistic Rarve what Sandy said."):addTele()
  self.showRecordingStage = bellOrZavistic(self.showRecording, "tell him what Sandy said.")
  self.refillSandpit =
    ringBell("Ring the bell again and give Zavistic Rarve the earth runes and the bucket of sand.", self.earthRunes, self.bucketOfSand)
  self.refillSandpitStage =
    bellOrZavistic(self.refillSandpit, "give him the earth runes and the bucket of sand.", self.earthRunes, self.bucketOfSand)
  self.travelToEntrana = NpcStep
    :new(
      self,
      "Travel to Entrana with a monk of Entrana on the Port Sarim docks. If you carry any banned items, he opens your bank so you can deposit them.",
      ENTRANA_MONK_IDS,
      ENTRANA_MONKS
    )
    :setAllowMultipleHighlights(false)
    :addDialogStep("Yes, okay, I'm ready to go.")
    :addTele()
  self.talkToMazion = NpcStep
    :new(self, "Talk to Mazion by the sand pit in south-west Entrana.", id.NPC.HANDSAND_NAZIOM, MAZION, self.freeSlot)
    :addDialogStep("I've lost my head!")
    :addSubSteps(self.travelToEntrana)
  self.giveHead = ringBell("Ring the Wizards' Guild bell in Yanille and give Zavistic Rarve the wizard's head.", self.wizardsHead):addTele()
  self.giveHeadOutside = bellOrZavistic(self.giveHead, "give him the wizard's head.", self.wizardsHead)

  self.giveBeerStage =
    ConditionalStep:new(self, self.giveBeer):addStep(self.lostSandyHand, self.reclaimSandyHand):addStep(self.needsBeer, self.buyBeer)
  self.showHandStage = ConditionalStep:new(self, self.showHandOutside):addStep(self.lostBeerHand, self.reclaimBeerHand)

  self.investigateStage = ConditionalStep:new(self, self.reclaimBertsRota)
    :addStep(Logic.AND(self.bertsRota, self.sandysRota, self.sand), self.talkToBertAboutHours)
    :addStep(Logic.NOT(self.sandysRota), self.searchDesk)
    :addStep(Logic.NOT(self.sand), self.pickpocketSandy)

  self.showScrollStage = ConditionalStep:new(self, self.showScrollOutside):addStep(self.lostScroll, self.reclaimScroll)

  self.serumStage = ConditionalStep:new(self, self.talkToBetty)
    :addStep(Logic.AND(self.truthSerum, self.sand), self.addSand)
    :addStep(self.truthSerum, self.getMoreSand)
    :addStep(self.lostSerum, self.replaceSerum)
    :addStep(Logic.AND(self.roseLens, self.counterReady, self.bettysDoorClosed), self.openBettysDoor)
    :addStep(Logic.AND(self.roseLens, self.counterReady), self.useLensOnCounter)
    :addStep(self.roseLens, self.showLens)
    :addStep(self.pinkDye, self.dyeLens)
    :addStep(self.redberryJuice, self.addWhiteBerries)
    :addStep(self.bottledWater, self.addRedberries)
    :addStep(self.lostBottle, self.reclaimBottle)
    :addStep(self.canTeleportToBetty, self.teleportOutside)

  self.distractStage =
    ConditionalStep:new(self, self.distractSandy):addStep(self.lostOrb, self.reclaimOrbOutside):addStep(self.lostSerum, self.replaceSerum)
  self.spikeStage = ConditionalStep:new(self, self.distractStage)
    :addStep(Logic.AND(self.sandyDistracted, self.truthSerum), self.spikeCoffee)
  self.activateStage = ConditionalStep:new(self, self.goToSandysOffice)
    :addStep(self.lostOrb, self.reclaimOrbOutside)
    :addStep(self.inSandysOffice, self.activateOrb)
  self.questionStage =
    ConditionalStep:new(self, self.questionSandy):addStep(self.lostOrb, self.reclaimOrbOutside):addStep(self.emptyOrb, self.activateStage)

  self.mazionRoute = ConditionalStep:new(self, self.travelToEntrana):addStep(self.onEntrana, self.talkToMazion)
  self.giveHeadStage = ConditionalStep:new(self, self.giveHeadOutside):addStep(self.lostHead, self.mazionRoute)
end

function TheHandInTheSand:loadSteps()
  return {
    [0] = self.talkToBert,
    [10] = self.giveBeerStage,
    [20] = self.showHandStage,
    [30] = self.getBertsRota,
    [40] = self.investigateStage,
    [50] = self.investigateStage,
    [60] = self.showScrollStage,
    [70] = self.serumStage,
    [80] = self.distractStage,
    [90] = self.spikeStage,
    [100] = self.activateStage,
    [110] = self.questionStage,
    [120] = self.showRecordingStage,
    [130] = self.refillSandpitStage,
    [140] = self.mazionRoute,
    [150] = self.giveHeadStage,
  }
end

function TheHandInTheSand:getSections()
  return {
    Section:new("Starting out", { self.talkToBert, self.giveBeer, self.showHand }, { self.beer, self.freeSlot }),
    Section:new("Investigating", {
      self.getBertsRota,
      self.searchDesk,
      self.pickpocketSandy,
      self.talkToBertAboutHours,
      self.showScroll,
    }, { FreeInventorySlotRequirement:new(3) }),
    Section:new("Making the truth serum", {
      self.talkToBetty,
      self.addRedberries,
      self.addWhiteBerries,
      self.dyeLens,
      self.showLens,
      self.useLensOnCounter,
      self.addSand,
    }, { self.vial, self.redberries, self.whiteBerries, self.lanternLens }, { self.secondVial }),
    Section:new("Questioning Sandy", { self.distractSandy, self.spikeCoffee, self.activateOrb, self.questionSandy }),
    Section:new(
      "Finding Clarence",
      { self.showRecording, self.refillSandpit, self.talkToMazion, self.giveHead },
      { self.earthRunes, self.bucketOfSand, self.freeSlot }
    ),
  }
end

function TheHandInTheSand:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.THIEVING, 1000),
    Reward:experience(SkillType.CRAFTING, 9000),
    Reward:new("Pink dye can be bought from Betty"),
    Reward:new("Weekly buckets of sand from Bert, sent to your bank"),
  }
end

return TheHandInTheSand
