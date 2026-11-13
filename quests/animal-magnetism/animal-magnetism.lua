local AnimalMagnetismPuzzleStep = require("quests/animal-magnetism/anma-notes-puzzle")
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local AvaNpc = { id.NPC.ANMA_ASSISTANT, id.NPC.ANMA_ASSISTANT_MULTI, id.NPC.CSI_COURT_WIT_CASE_14 }
local AliceNpc = id.NPC.FARMING_SHOPKEEPER_4
local AlicesHusbandNpc = { id.NPC.ANMA_GHOST_FARMER, id.NPC.ANMA_GHOST_FARMER_MULTI }
local HouseNettyNpc = { id.NPC.AHOY_CRONE, id.NPC.AHOY_CRONE_MULTI }
local NecroPubNettyNpc = { id.NPC.NECRO_HUB_NETTY_MULTI, id.NPC.NECRO_HUB_NETTY }
local HeldaNpc = { id.NPC.ANMA_WITCH, id.NPC.ANMA_WITCH_MULTI }
-- Spria replaces Turael after the fight in WGS
local BurthorpeSlayerMaster =
  { id.NPC.SLAYER_MASTER_1_TUREAL, id.NPC.SLAYER_MASTER_1_MULTI, id.NPC.SLAYER_MASTER_1_SPRIA, id.NPC.SLAYER_MASTER_1_MULTI }
local NastyTreesNpc = { id.NPC.NASTY_TREE_CHOPPABLE, id.NPC.NASTY_TREE }

local IronMine = Zone:new(wp(2971, 3248, 0), wp(2987, 3234, 0))
---@class AnimalMagnetism: QuestHelper
local AnimalMagnetism = QuestHelper:new("Animal Magnetism", "ANIMAL_MAGNETISM")

function AnimalMagnetism:setupRequirements()
  local skillsNecklaceObjIds = {
    id.Obj.JEWL_NECKLACE_OF_SKILLS_4,
    id.Obj.JEWL_NECKLACE_OF_SKILLS_3,
    id.Obj.JEWL_NECKLACE_OF_SKILLS_2,
    id.Obj.JEWL_NECKLACE_OF_SKILLS_1,
  }
  local slayerRingObjIds = {
    id.Obj.SMKI_RING_OF_SLAYING_CHARGED,
    id.Obj.SMKI_RING_OF_SLAYING_8,
    id.Obj.SMKI_RING_OF_SLAYING_7,
    id.Obj.SMKI_RING_OF_SLAYING_6,
    id.Obj.SMKI_RING_OF_SLAYING_5,
    id.Obj.SMKI_RING_OF_SLAYING_4,
    id.Obj.SMKI_RING_OF_SLAYING_3,
    id.Obj.SMKI_RING_OF_SLAYING_2,
    id.Obj.SMKI_RING_OF_SLAYING_1,
  }
  local slayerMaskObjIdsWithSlayerTowerTele = {
    id.Obj.WOF35_SLAYER_MASK_HANDS,
    id.Obj.WOF35_SLAYER_HELM_HANDS,
    id.Obj.WOF35_SLAYER_MASK_ABYSSAL,
    id.Obj.WOF35_SLAYER_HELM_ABYSSAL,
    id.Obj.WOF50_SLAYER_MASK_BANSHEE,
    id.Obj.WOF50_SLAYER_HELM_BANSHEE,
    id.Obj.WOF50_SLAYER_MASK_GARGOYLE,
    id.Obj.WOF50_SLAYER_HELM_GARGOYLE,
    id.Obj.TRH9_SLAYER_MASK_BLOODVELD,
    id.Obj.TRH9_SLAYER_HELM_BLOODVELD,
    id.Obj.TRH9_SLAYER_MASK_ABERRANT_SPECTRE,
    id.Obj.TRH9_SLAYER_HELM_ABERRANT_SPECTRE,
    id.Obj.TRH9_SLAYER_MASK_DARK_BEAST,
    id.Obj.TRH9_SLAYER_HELM_DARK_BEAST,
  }

  -- Quest Required Items; Excludes items provided by the toolbelt
  self.mithrilHatchet = ItemRequirement:new("Mithril hatchet", id.Obj.MITHRIL_AXE)
  self.ironBars = ItemRequirement:new("Iron Bar", id.Obj.IRON_BAR, 5)
  self.ghostspeakAmulet = ItemRequirement:new("Ghostspeak Amulet", id.Obj.AMULET_OF_GHOSTSPEAK)
  self.canSpeakWithGhosts = Logic.OR(
    self.ghostspeakAmulet:copy():equipped(),
    VarRequirement:new("ATMO_HARD_REWARD", 1, "==", "VarPlayer", "Completed the Hard Morytania Achievements")
  )
  self.ectoTokens = ItemRequirement:new("Ecto-tokens", id.Obj.ECTOTOKEN, 20):includeCurrencyPouch()
  self.holySymbol = ItemRequirement:new("Holy Symbol", id.Obj.BLESSEDSTAR)
  self.polishedButtons = ItemRequirement:new("Polished buttons", id.Obj.ANMA_P_BUTTONS)
  self.hardLeather = ItemRequirement:new("Hard leather", id.Obj.HARD_LEATHER)

  -- Items required at some point during the quest
  self.amuletOfHumanspeak = ItemRequirement:new("Altered ghostspeak amulet", id.Obj.AMULET_OF_HUMANSPEAK)
  self.twoUndeadChickens = ItemRequirement:new("Undead chicken", id.Obj.ANMA_CHICKEN_SACK_FULL, 2)
  self.selectedIron = ItemRequirement:new("Selected Iron", id.Obj.ANMA_IRON_BAR)
  self.barMagnet = ItemRequirement:new("Bar magnet", id.Obj.ANMA_MAGNET)
  self.anyHatchet = ItemRequirement:new("Any hatchet", id.Category.WEAPON_AXE):includeToolBelt("TOOLBELT_HATCHET")
  self.blessedAxe = ItemRequirement:new("Blessed axe", id.Obj.ANMA_AXE)
  self.twigs = ItemRequirement:new("Undead twigs", id.Obj.ANMA_WOOD)
  self.researchNotes = ItemRequirement:new("Research notes", id.Obj.ANMA_GARB_NOTES)
  self.translatedNotes = ItemRequirement:new("Translated notes", id.Obj.ANMA_TRANS_NOTES)
  self.pattern = ItemRequirement:new("A pattern", id.Obj.ANMA_PATTERN)
  self.container = ItemRequirement:new("A container", id.Obj.ANMA_CONTAINER)

  self.questItemReqs = {
    self.mithrilHatchet,
    self.ironBars,
    self.ghostspeakAmulet,
    self.holySymbol,
    self.polishedButtons,
    self.hardLeather,
    self.ectoTokens,
  }

  self.ectophial = ItemRequirement:new("Ectophial", id.Obj.ECTOPHIAL)
  self.remorasNecklace = ItemRequirement:new("Remora's necklace", { id.Obj.QBD1_SIRENS_NECKLACE })
  self.recommendedReqs = {
    self.ectophial,
    Requirement:new("Activated Canifis, Draynor, Burthorpe, and Port Sarim lodestones"),
    Requirement:new("Unlocked War's Retreat Teleport"),
    self.remorasNecklace,
    ItemRequirement:new("Skills necklace", skillsNecklaceObjIds),
    ItemRequirement:new("Ring of slaying", slayerRingObjIds),
    ItemRequirement:new("Slayer mask", slayerMaskObjIdsWithSlayerTowerTele),
  }

  self.morytaniaAccess = VarRequirement:new("MORYTANIA_ENTRY_ALLOWED", 1, "==", nil, "Ability to enter Morytania")
  self.inCutscene = VarRequirement:new("CUTSCENE_VAR", 423, "==")

  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 19, false),
    SkillRequirement:new(SkillType.RANGED, 30, false),
    SkillRequirement:new(SkillType.SLAYER, 18, false),
    SkillRequirement:new(SkillType.THIEVING, 15, false),
    SkillRequirement:new(SkillType.WOODCUTTING, 35, false),
  }

  -- Check if the player is an Ironman account, and add smithing req for Iron Bars if so
  if
    var.VarPlayer.HARDCORE_ENABLED.value == 1
    or var.VarPlayer.IRONMAN_ENABLED.value == 1
    or var.VarPlayer.GROUP_IRONMAN_ENABLED.value == 1
  then
    table.insert(self.skillReqs, SkillRequirement:new(SkillType.SMITHING, 10, false))
  end
end

function AnimalMagnetism:setupZones() self.inIronMine = ZoneRequirement:new(IronMine) end

function AnimalMagnetism:setupSteps()
  -- Undead poultry
  self.talkToAva = NpcStep:new(self, "Talk to Ava inside the western room of Draynor Manor.", AvaNpc, wp(3093, 3357, 0))
    :addDialogStep("I would be happy to make your home a better place.", "Accept Quest")
  self.talkToAlicesHusband = NpcStep:new(
    self,
    "Talk to Alice's husband in the cow pen at the farm west of the Ectofuntus.",
    AlicesHusbandNpc,
    wp(3618, 3526, 0),
    self.canSpeakWithGhosts
  )
  self.talkToAlice = NpcStep:new(self, "Talk to Alice in the farmhouse.", AliceNpc, wp(3627, 3526, 0))
    :addDialogStep("I'm here about a quest.")
  self.talkToAlicesHusband1 =
    NpcStep:new(self, "Talk to Alice's husband again.", AlicesHusbandNpc, wp(3618, 3526, 0), self.canSpeakWithGhosts)
  self.talkToAlice1 = NpcStep:new(self, "Talk to Alice again.", AliceNpc, wp(3627, 3526, 0)):addDialogStep("I'm here about a quest.")
  self.talkToAlicesHusband2 = self.talkToAlicesHusband1:copy()
  self.talkToAlice2 = self.talkToAlice1:copy()

  -- This is the quest var that basically gets set as soon as the player accepts the quest from Death and Netty appears in Um
  self.startedVesselOfHarbingerQuest = VarRequirement:new("QUEST_NECROMANCY_HARBINGER_MAIN", 5, ">=", "VarPlayer")
  self.talkToNettyInUm =
    NpcStep:new(self, "Speak with Netty in the Last Call in the City of Um.", NecroPubNettyNpc, wp(1128, 1778, 1), self.ghostspeakAmulet)
      :addDialogStep("Talk about 'Animal Magnetism'")
      :setVisibleWhen(self.startedVesselOfHarbingerQuest)
  self.talkToNettyInUm2 = NpcStep:new(self, "Speak to Netty again.", NecroPubNettyNpc, wp(1128, 1778, 1), self.ghostspeakAmulet)
    :addDialogStep("Talk about 'Animal Magnetism'")
    :setVisibleWhen(self.startedVesselOfHarbingerQuest)

  self.talkToNettyAtHome = NpcStep:new(
    self,
    "Speak with Netty in her house east of the Morytania Slayer Tower.",
    HouseNettyNpc,
    wp(3462, 3559, 0),
    self.ghostspeakAmulet
  )
    :addDialogStep("I'm here about the farmers east of here.")
    :setVisibleWhen(Logic.NOT(self.startedVesselOfHarbingerQuest))
  self.talkToNettyAtHome2 = NpcStep:new(self, "Speak to Netty again.", HouseNettyNpc, wp(3462, 3559, 0), self.ghostspeakAmulet)
    :addDialogStep("I'm here about the farmers east of here.")
    :setVisibleWhen(Logic.NOT(self.startedVesselOfHarbingerQuest))

  self.talkToNetty = ConditionalStep:new(self, self.talkToNettyAtHome):addStep(self.startedVesselOfHarbingerQuest, self.talkToNettyInUm)
  self.talkToNetty2 = ConditionalStep:new(self, self.talkToNettyAtHome2):addStep(self.startedVesselOfHarbingerQuest, self.talkToNettyInUm2)

  self.giveAmuletToAlicesHusband = NpcStep:new(
    self,
    "Talk to Alice's husband and give him the altered ghostspeak amulet.",
    AlicesHusbandNpc,
    wp(3618, 3526, 0),
    self.amuletOfHumanspeak,
    self.canSpeakWithGhosts
  ):addDialogStep("Okay, you need it more than I do, I suppose.")
  self.talkToAlicesHusband3 = self.talkToAlicesHusband1:copy():setText("Talk to Alice's husband and watch the cutscene.")
  self.watchHusbandCutscene = ConditionalStep:new(self, self.talkToAlicesHusband3)
    :addStep(self.inCutscene, DetailedStep:new(self, "Watch the cutscene."):setVisibleWhen(self.inCutscene))
  self.buyUndeadChickens = NpcStep:new(
    self,
    "Talk to Alice's husband and buy two undead chickens for 20 Ecto-tokens",
    AlicesHusbandNpc,
    wp(3618, 3526, 0),
    self.ectoTokens,
    self.canSpeakWithGhosts
  ):addDialogStep("Could I buy those chickens now, then?", "Could I buy 2 chickens?")
  self.giveAvaChickens = NpcStep:new(self, "Give Ava two undead chickens.", AvaNpc, wp(3093, 3357, 0), self.twoUndeadChickens)
  self.undeadChickensToAva = ConditionalStep:new(self, self.buyUndeadChickens):addStep(self.twoUndeadChickens, self.giveAvaChickens)

  -- Create the bar magnet
  self.talkToHelda = NpcStep:new(self, "Talk to Helda in Draynor Manor.", HeldaNpc, wp(3099, 3370, 0))
  self.talkToHelda1 = NpcStep:new(self, "Talk to Helda again and give her 5 iron bars.", HeldaNpc, wp(3099, 3370, 0), self.ironBars)
  self.goToIronMine = DetailedStep:new(self, "Take the selected iron to the Rimmington mine.", wp(2978, 3240, 0), self.selectedIron)
  self.hammerMagnet = DetailedStep:new(
    self,
    "Face north and left click the selected icon to hammer it and make the bar magnet.",
    nil,
    self.selectedIron:setHighlightInInventory(true)
  )
  self.giveAvaMagnet = NpcStep:new(self, "Give the bar magnet to Ava.", AvaNpc, wp(3093, 3357, 0), self.barMagnet)
  self.createBarMagnet = ConditionalStep
    :new(self, self.goToIronMine)
    -- Order here matters, since the match is on the first chronological step, so steps should be added last->first
    :addStep(
      self.barMagnet,
      self.giveAvaMagnet
    )
    :addStep(self.inIronMine, self.hammerMagnet)

  -- Get the undead twigs & blessed hatchet
  self.tryCuttingTree = NpcStep
    :new(self, "Attempt to cut an undead tree with any hatchet.", NastyTreesNpc, wp(3110, 3345, 0), self.anyHatchet)
    :setAllowMultipleHighlights(false)

  self.talkToSlayerMaster =
    NpcStep:new(self, "Talk to Turael (or Spria, after While Guthix Sleeps) in Burthorpe", BurthorpeSlayerMaster, wp(2890, 3548, 0))
      :addDialogStep("I'm here about a quest.")
  self.talkToSlayerMaster1 =
    NpcStep:new(self, "Talk to Turael (or Spria) again.", BurthorpeSlayerMaster, wp(2890, 3548, 0), self.mithrilHatchet, self.holySymbol)
      :addDialogStep("Hello, I'm here about those trees again.", "I'd love one, thanks.")
  self.cutTree = NpcStep:new(
    self,
    "Attempt to cut an undead tree with the blessed hatchet until you receive some undead twigs.",
    NastyTreesNpc,
    wp(3110, 3345, 0),
    self.blessedAxe
  ):setAllowMultipleHighlights(false)
  self.giveTwigsToAva = NpcStep:new(self, "Give Ava the undead twigs.", AvaNpc, wp(3093, 3357, 0), self.twigs)
  self.getTwigs = ConditionalStep:new(self, self.cutTree):addStep(self.twigs, self.giveTwigsToAva)

  -- Finish up; create the container
  self.getNotesFromAva = NpcStep:new(self, "Talk to Ava and get her research notes.", AvaNpc, wp(3093, 3357, 0))
  self.clickNotes =
    DetailedStep:new(self, "Click the research notes to translate them.", nil, self.researchNotes:setHighlightInInventory(true))
  self.translateNotes = PuzzleWrapperStep:new(self, AnimalMagnetismPuzzleStep:new(self), "Translate the research notes.")
  self.translateAvasNotes = ConditionalStep:new(self, self.clickNotes):addStep(Logic.NOT(self.researchNotes), self.getNotesFromAva):addStep(
    Logic.AND(WidgetRequirement:new("static", id.Component.ANMA_RGB__BESPOKE_WINDOW, true, false), self.researchNotes),
    self.translateNotes
  )
  self.giveAvaTranslatedNotes =
    NpcStep:new(self, "Close the window and give Ava the translated notes.", AvaNpc, wp(3093, 3357, 0), self.translatedNotes)
  self.buildPattern = DetailedStep:new(
    self,
    "Combine the pattern with the hard leather to create a container.",
    nil,
    self.pattern:setHighlightInInventory(),
    self.hardLeather:setHighlightInInventory(),
    self.polishedButtons
  )

  self.giveCompletedContainerToAva = NpcStep:new(self, "Give Ava the completed container.", AvaNpc, wp(3093, 3357, 0), self.container)
end

function AnimalMagnetism:loadSteps()
  local steps = {}
  steps[0] = self.talkToAva
  steps[10] = self.talkToAlicesHusband
  steps[20] = self.talkToAlice
  steps[30] = self.talkToAlicesHusband1
  steps[40] = self.talkToAlice1
  steps[50] = self.talkToAlicesHusband2
  steps[60] = self.talkToAlice2
  steps[70] = self.talkToNetty
  steps[73] = self.talkToNetty2
  steps[76] = self.giveAmuletToAlicesHusband
  steps[80] = self.watchHusbandCutscene
  steps[90] = self.watchHusbandCutscene -- Step 90 is a cutscene
  steps[100] = self.undeadChickensToAva
  steps[110] = self.undeadChickensToAva
  steps[120] = self.talkToHelda
  steps[130] = self.talkToHelda1
  steps[140] = self.createBarMagnet
  steps[150] = self.tryCuttingTree
  steps[160] = self.talkToSlayerMaster
  steps[170] = self.talkToSlayerMaster1
  steps[180] = self.getTwigs
  steps[190] = self.translateAvasNotes
  steps[200] = self.translateAvasNotes
  steps[210] = self.giveAvaTranslatedNotes
  steps[220] = self.buildPattern
  steps[230] = self.giveCompletedContainerToAva
  return steps
end

---@return Requirement[]
function AnimalMagnetism:getCombatRequirements() return {} end

---@return Requirement[]
function AnimalMagnetism:getGeneralRequirements() return { self.morytaniaAccess } end

---@return Requirement[]
function AnimalMagnetism:getRecommendedItems() return self.recommendedReqs end

---@return Requirement[]
function AnimalMagnetism:getRequiredItems() return self.questItemReqs end

---@return Requirement[]
function AnimalMagnetism:getSkillRequirements() return self.skillReqs end

function AnimalMagnetism:getSections()
  return {
    Section:new("Getting started", { self.talkToAva }),
    Section:new("Undead poultry", {
      self.talkToAlicesHusband,
      self.talkToAlice,
      self.talkToAlicesHusband1,
      self.talkToAlice1,
      self.talkToAlicesHusband2,
      self.talkToAlice2,
      self.talkToNettyAtHome,
      self.talkToNettyInUm,
      self.talkToNettyAtHome2,
      self.talkToNettyInUm2,
      self.giveAmuletToAlicesHusband,
      self.talkToAlicesHusband3,
      self.watchHusbandCutscene,
      self.buyUndeadChickens,
      self.giveAvaChickens,
    }, { self.ghostspeakAmulet, self.ectoTokens }, { self.ectophial }),
    Section:new("Making a magnet", {
      self.talkToHelda,
      self.talkToHelda1,
      self.goToIronMine,
      self.hammerMagnet,
      self.giveAvaMagnet,
    }, { self.ironBars }),
    Section:new("Blessed hatchet", {
      self.tryCuttingTree,
      self.talkToSlayerMaster,
      self.talkToSlayerMaster1,
      self.cutTree,
      self.giveTwigsToAva,
    }, { self.mithrilHatchet, self.holySymbol }),
    Section:new("Finishing up", {
      self.getNotesFromAva,
      self.clickNotes,
      self.translateNotes,
      self.giveAvaTranslatedNotes,
      self.buildPattern,
      self.giveCompletedContainerToAva,
    }, { self.hardLeather, self.polishedButtons }),
  }
end

function AnimalMagnetism:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.CRAFTING, 1000),
    Reward:experience(SkillType.FLETCHING, 1000),
    Reward:experience(SkillType.SLAYER, 1000),
    Reward:experience(SkillType.WOODCUTTING, 2500),
    Reward:new("Blessed hatchet"),
    Reward:new("Ava's device (Ava's attractor if your Ranged level is less than 50 Ranged or Ava's accumulator if it is 50 or higher)"),
    Reward:new("Access to Ava's Odds and Ends"),
  }
end

return AnimalMagnetism
