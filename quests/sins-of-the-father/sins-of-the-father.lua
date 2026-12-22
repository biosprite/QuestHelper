--[[To reset:
!setvar KERAPAC_DND_QUEST_MAIN 0
!setvar KERAPAC_DND_TEMP_VAR_1 0
!setvar KERAPAC_DND_TEMP_VAR_2 0
!setvar QUEST_EGW_FINALE_BASEVAR1 0
!setvar QUEST_ZAMORAK_PERM 0
!setvar MINIQUEST_AFTERMATH_BASEVAR1 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RegionRequirement = require("src/requirements/region")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local Lodestones = require("src/data/lodestones")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Settings = require("src/core/settings")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local effigyLevel = 85

local npc = {
  mordaut = { id = { id.NPC.DINO_BASE_CAMP_MORDAUT_MULTI, id.NPC.DINO_BASE_CAMP_MORDAUT }, loc = wp(5467, 2336, 0) },
  archaeologists = {
    id = {
      id.NPC.DINO_BASE_CAMP_ARCHAEOLOGIST_1_MULTI,
      id.NPC.DINO_BASE_CAMP_ARCHAEOLOGIST_1,
      id.NPC.DINO_BASE_CAMP_ARCHAEOLOGIST_2_MULTI,
      id.NPC.DINO_BASE_CAMP_ARCHAEOLOGIST_2,
    },
    loc = wp(5432, 2334, 0),
  },
  vicendithas = { id = id.NPC.KERAPAC_DND_VICENDITHAS, loc = wp(5526, 2979, 1) },
  vicendithasInTutorial = { id = id.NPC.KERAPAC_DND_VICENDITHAS_TUTORIAL, loc = wp(5526, 2979, 1) },
}

local loc = {
  cliffFace = { loc = wp(5428, 2384, 0) },
  statue = {
    id = {
      id.Loc.KERAPAC_DND_SURFACE_ENTRACE_MULTI,
      id.Loc.KERAPAC_DND_SURFACE_ENTRANCE_CLOSED,
      id.Loc.KERAPAC_DND_SURFACE_ENTRANCE_INVESTIGATE,
      id.Loc.KERAPAC_DND_SURFACE_ENTRANCE_OPEN,
    },
    loc = wp(5407, 2404, 0),
  },
  casings = { id = id.Loc.KERAPAC_DND_RESOURCE_SPOT_CASINGS, loc = wp(5544, 2975, 1) },
  dragonflesh = { id = id.Loc.KERAPAC_DND_RESOURCE_SPOT_CRAFTING, loc = wp(5545, 2963, 1) },
  animaNuggets = { id = id.Loc.KERAPAC_DND_RESOURCE_SPOT_RUNECRAFT, loc = wp(5548, 2971, 1) },
  scrapMetal = { id = id.Loc.KERAPAC_DND_RESOURCE_SPOT_SMITHING, loc = wp(5548, 2979, 1) },
  nicknacks = { id = id.Loc.KERAPAC_DND_RESOURCE_SPOT_INVENTION, loc = wp(5542, 2974, 1) },
  workbench = { id = id.Loc.KERAPAC_DND_WORKBENCH, loc = wp(5537, 2971, 1) },
  redValve = {
    id = { id.Loc.KERAPAC_DND_VALVE_RED_MULTI, id.Loc.KERAPAC_DND_VALVE_RED, id.Loc.KERAPAC_DND_VALVE_RED_OFF },
    loc = wp(5530, 2968, 1),
  },
  yellowValve = {
    id = { id.Loc.KERAPAC_DND_VALVE_YELLOW_MULTI, id.Loc.KERAPAC_DND_VALVE_YELLOW, id.Loc.KERAPAC_DND_VALVE_YELLOW_OFF },
    loc = wp(5519, 2982, 1),
  },
  orangeValve = {
    id = { id.Loc.KERAPAC_DND_VALVE_ORANGE_MULTI, id.Loc.KERAPAC_DND_VALVE_ORANGE, id.Loc.KERAPAC_DND_VALVE_ORANGE_OFF },
    loc = wp(5523, 2983, 1),
  },
  greenValve = {
    id = { id.Loc.KERAPAC_DND_VALVE_GREEN_MULTI, id.Loc.KERAPAC_DND_VALVE_GREEN, id.Loc.KERAPAC_DND_VALVE_GREEN_OFF },
    loc = wp(5526, 2961, 1),
  },
  hatch = {
    id = { id.Loc.KERAPAC_DND_MACHINE_MULTI, id.Loc.KERAPAC_DND_MACHINE, id.Loc.KERAPAC_DND_MACHINE_ON },
    loc = wp(5525, 2976, 1),
  },
}

local piles = {
  { skill = SkillType.CRAFTING, id = loc.dragonflesh.id },
  { skill = SkillType.RUNECRAFTING, id = loc.animaNuggets.id },
  { skill = SkillType.SMITHING, id = loc.scrapMetal.id },
  { skill = SkillType.INVENTION, id = loc.nicknacks.id },
}

--Lights only the piles the player has the level for
---@class PileStep: LocStep
local PileStep = setmetatable({}, { __index = LocStep })
PileStep.__index = PileStep

function PileStep:getActiveStep()
  self.locIdMap = {}
  for _, pile in ipairs(piles) do
    if Player.GetLevelUncapped(pile.skill) >= effigyLevel then self.locIdMap[pile.id] = true end
  end
  return self
end

---@class KerapacDnd: QuestHelper
local KerapacDnd = QuestHelper:new("Sins of the Father", "KERAPAC_DND")

function KerapacDnd:setupZones()
  self.clueArea = Zone:new(wp(5417, 2395, 0), wp(5421, 2400, 0))
  self.statueArea = Zone:new(wp(5409, 2402, 0), wp(5412, 2409, 0))
  self.lab = Zone:new(wp(5504, 2944, 1), wp(5567, 3007, 1))
end

function KerapacDnd:setupRequirements()
  self.inLab = ZoneRequirement:new(self.lab)
  self.inTutorial = Logic.AND(RegionRequirement:new(), self.inLab)

  self.tutorialNotStarted = VarRequirement:new("KERAPAC_DND_TUTORIAL_PROGRESS", 0)
  self.intoGathering = VarRequirement:new("KERAPAC_DND_TUTORIAL_PROGRESS", 2)
  self.valvesNext = VarRequirement:new("KERAPAC_DND_TUTORIAL_PROGRESS", 4)
  self.valvesTurned = VarRequirement:new("KERAPAC_DND_TUTORIAL_PROGRESS", 5)
  self.effigyCollected = VarRequirement:new("KERAPAC_DND_TUTORIAL_PROGRESS", 6)
  self.effigyInIncubator = VarRequirement:new("KERAPAC_DND_TUTORIAL_EFFIGY_IN_INCUBATOR", 1)
  self.yellowNext = VarRequirement:new("KERAPAC_DND_NEXT_BUTTON", 2)
  self.orangeNext = VarRequirement:new("KERAPAC_DND_NEXT_BUTTON", 3)
  self.greenNext = VarRequirement:new("KERAPAC_DND_NEXT_BUTTON", 4)

  self.casing = ItemRequirement:new("Effigy casing", id.Obj.KERAPAC_DND_RESOURCE_EFFIGY_CASING)
  self.dragonflesh = ItemRequirement:new("Enriched dragonflesh", id.Obj.KERAPAC_DND_RESOURCE_CRAFTING, 20)
  self.animaNuggets = ItemRequirement:new("Enriched anima nugget", id.Obj.KERAPAC_DND_RESOURCE_RUNECRAFT, 20)
  self.scrapMetal = ItemRequirement:new("Enriched scrap metal", id.Obj.KERAPAC_DND_RESOURCE_SMITHING, 20)
  self.nicknacks = ItemRequirement:new("Enriched nicknacks", id.Obj.KERAPAC_DND_RESOURCE_INVENTION, 20)
  self.someDragonflesh = ItemRequirement:new("Enriched dragonflesh", id.Obj.KERAPAC_DND_RESOURCE_CRAFTING)
  self.someAnimaNuggets = ItemRequirement:new("Enriched anima nugget", id.Obj.KERAPAC_DND_RESOURCE_RUNECRAFT)
  self.someScrapMetal = ItemRequirement:new("Enriched scrap metal", id.Obj.KERAPAC_DND_RESOURCE_SMITHING)
  self.someNicknacks = ItemRequirement:new("Enriched nicknacks", id.Obj.KERAPAC_DND_RESOURCE_INVENTION)
  self.resourcesGathered = Logic.OR(self.dragonflesh, self.animaNuggets, self.scrapMetal, self.nicknacks):setName("20 enriched resources")
  self.unchargedEffigy = ItemRequirement:new("Uncharged effigy", {
    id.Obj.KERAPAC_DND_EFFIGY_VOLATILE_UNCHARGED,
    id.Obj.KERAPAC_DND_EFFIGY_ERRATIC_UNCHARGED,
    id.Obj.KERAPAC_DND_EFFIGY_EXPLOSIVE_UNCHARGED,
    id.Obj.KERAPAC_DND_EFFIGY_UNSTABLE_UNCHARGED,
  })
  self.twoSlots = FreeInventorySlotRequirement:new(2)

  self.generalReqs = {
    Logic.OR(
      SkillRequirement:new(SkillType.CRAFTING, effigyLevel, nil, "Crafting"),
      SkillRequirement:new(SkillType.RUNECRAFTING, effigyLevel, nil, "Runecrafting"),
      SkillRequirement:new(SkillType.SMITHING, effigyLevel, nil, "Smithing"),
      SkillRequirement:new(SkillType.INVENTION, effigyLevel, nil, "Invention")
    ):setName(formatStr("Level {} in one of these skills", effigyLevel)),
  }
end

function KerapacDnd:setupSteps()
  local cross = { colour = Settings.get("warningColour") >> 8, cross = true }

  self.findClue =
    DetailedStep
      :new(self, "Take the stairs north out of the base camp and walk towards the igneous jadinkos.", self.clueArea:centre(), self.twoSlots)
      :addTiles({ loc.cliffFace.loc }, cross)
      :addTele(Lodestones.Anachronia)
      :addHighlightZones(self.clueArea)
  self.approachStatue = DetailedStep
    :new(self, "Go up the stairs to the north and walk west to the dragonkin statue.", self.statueArea:centre())
    :addTiles({ loc.cliffFace.loc }, cross)
    :addTele(Lodestones.Anachronia)
    :addHighlightZones(self.statueArea)

  self.investigateStatue = LocStep:new(self, "Investigate the bottom of the dragonkin statue.", loc.statue.id, loc.statue.loc)
    :addTiles({ loc.cliffFace.loc }, cross)
    :addTele(Lodestones.Anachronia)
  self.enterLab = LocStep
    :new(self, "Enter the door in the dragonkin statue north of the base camp.", loc.statue.id, loc.statue.loc, self.twoSlots)
    :addTiles({ loc.cliffFace.loc }, cross)
    :addTele(Lodestones.Anachronia)
  self.returnToTutorial =
    LocStep:new(self, "Enter the door in the dragonkin statue north of the base camp.", loc.statue.id, loc.statue.loc, self.twoSlots)
      :addTiles({ loc.cliffFace.loc }, cross)
      :addTele(Lodestones.Anachronia)
  self.returnToLab = LocStep:new(self, "Enter the door in the dragonkin statue north of the base camp.", loc.statue.id, loc.statue.loc)
    :addTiles({ loc.cliffFace.loc }, cross)
    :addTele(Lodestones.Anachronia)
  self.takeCasing =
    LocStep:new(self, "Take an effigy casing from the pile in the middle of the room.", loc.casings.id, loc.casings.loc, self.twoSlots)
  self.gatherResources = PileStep:new(self, "Gather 20 resources from a pile you have level 85 in.", {})
  self.gatherDragonflesh =
    LocStep:new(self, "Gather 20 enriched dragonflesh from a dragonflesh pile.", loc.dragonflesh.id, loc.dragonflesh.loc, self.dragonflesh)
      :allowMultipleHighlights()
  self.gatherAnimaNuggets = LocStep:new(
    self,
    "Gather 20 enriched anima nuggets from an anima nuggets pile.",
    loc.animaNuggets.id,
    loc.animaNuggets.loc,
    self.animaNuggets
  ):allowMultipleHighlights()
  self.gatherScrapMetal =
    LocStep:new(self, "Gather 20 enriched scrap metal from a scrap metal pile.", loc.scrapMetal.id, loc.scrapMetal.loc, self.scrapMetal)
      :allowMultipleHighlights()
  self.gatherNicknacks =
    LocStep:new(self, "Gather 20 enriched nicknacks from a nicknacks pile.", loc.nicknacks.id, loc.nicknacks.loc, self.nicknacks)
      :allowMultipleHighlights()
  self.makeVolatileEffigy =
    LocStep:new(self, "Make an effigy at Kerapac's workbench.", loc.workbench.id, loc.workbench.loc, self.casing, self.dragonflesh)
      :makes(id.Obj.KERAPAC_DND_EFFIGY_VOLATILE_UNCHARGED)
      :allowMultipleHighlights()
  self.makeErraticEffigy =
    LocStep:new(self, "Make an effigy at Kerapac's workbench.", loc.workbench.id, loc.workbench.loc, self.casing, self.animaNuggets)
      :makes(id.Obj.KERAPAC_DND_EFFIGY_ERRATIC_UNCHARGED)
      :allowMultipleHighlights()
  self.makeExplosiveEffigy =
    LocStep:new(self, "Make an effigy at Kerapac's workbench.", loc.workbench.id, loc.workbench.loc, self.casing, self.scrapMetal)
      :makes(id.Obj.KERAPAC_DND_EFFIGY_EXPLOSIVE_UNCHARGED)
      :allowMultipleHighlights()
  self.makeUnstableEffigy =
    LocStep:new(self, "Make an effigy at Kerapac's workbench.", loc.workbench.id, loc.workbench.loc, self.casing, self.nicknacks)
      :makes(id.Obj.KERAPAC_DND_EFFIGY_UNSTABLE_UNCHARGED)
      :allowMultipleHighlights()
  self.turnRedValve = LocStep:new(self, "Turn the red valve.", loc.redValve.id, loc.redValve.loc)
  self.turnYellowValve = LocStep:new(self, "Turn the yellow valve.", loc.yellowValve.id, loc.yellowValve.loc)
  self.turnOrangeValve = LocStep:new(self, "Turn the orange valve.", loc.orangeValve.id, loc.orangeValve.loc)
  self.turnGreenValve = LocStep:new(self, "Turn the green valve.", loc.greenValve.id, loc.greenValve.loc)
  self.incubateEffigy = LocStep:new(self, "Put the effigy in the incubator hatch.", loc.hatch.id, loc.hatch.loc, self.unchargedEffigy)
  self.collectEffigy = LocStep:new(self, "Take the effigy out of the incubator hatch.", loc.hatch.id, loc.hatch.loc)

  self.acceptQuest = NpcStep:new(self, "Talk to Mr Mordaut at the Anachronia base camp.", npc.mordaut.id, npc.mordaut.loc)
    :addDialogStep("Anachronia.", "Talk about Kerapac.", "Accept quest")
    :addTele(Lodestones.Anachronia)
  self.talkToArchaeologists =
    NpcStep:new(self, "Talk to Eliza or Alpheus south of the Anachronia lodestone.", npc.archaeologists.id, npc.archaeologists.loc)
      :addDialogStep("Talk about Kerapac.")
      :addTele(Lodestones.Anachronia)
  self.talkToVicendithas = NpcStep:new(self, "Talk to Vicendithas.", npc.vicendithas.id, npc.vicendithas.loc)
    :addDialogStep("What are you doing here?", "Can I help with the machine?", "Play tutorial.")
  self.playTutorial = NpcStep:new(self, "Talk to Vicendithas and play the tutorial.", npc.vicendithas.id, npc.vicendithas.loc)
    :addDialogStep("What are you doing here?", "Can I help with the machine?", "Play tutorial.")
  self.startTutorial = NpcStep:new(self, "Talk to Vicendithas.", npc.vicendithasInTutorial.id, npc.vicendithasInTutorial.loc)
  self.showResources =
    NpcStep:new(self, "Talk to Vicendithas.", npc.vicendithasInTutorial.id, npc.vicendithasInTutorial.loc, self.resourcesGathered)
  self.showEffigy =
    NpcStep:new(self, "Show the effigy to Vicendithas.", npc.vicendithasInTutorial.id, npc.vicendithasInTutorial.loc, self.unchargedEffigy)
  self.endTutorial =
    NpcStep:new(self, "Talk to Vicendithas to end the tutorial.", npc.vicendithasInTutorial.id, npc.vicendithasInTutorial.loc)
  self.talkToVicendithasAgain = NpcStep:new(self, "Talk to Vicendithas again.", npc.vicendithas.id, npc.vicendithas.loc)

  self.meetVicendithas = ConditionalStep:new(self, self.enterLab, "Enter the door in the dragonkin statue and talk to Vicendithas.")
    :addStep(self.inLab, self.talkToVicendithas)
  self.gather = ConditionalStep:new(self, self.gatherResources, "Gather 20 resources from a pile you have level 85 in.")
    :addStep(self.someDragonflesh, self.gatherDragonflesh)
    :addStep(self.someAnimaNuggets, self.gatherAnimaNuggets)
    :addStep(self.someScrapMetal, self.gatherScrapMetal)
    :addStep(self.someNicknacks, self.gatherNicknacks)
  self.makeEffigy = ConditionalStep:new(self, self.makeVolatileEffigy, "Make an effigy at Kerapac's workbench.")
    :addStep(self.animaNuggets, self.makeErraticEffigy)
    :addStep(self.scrapMetal, self.makeExplosiveEffigy)
    :addStep(self.nicknacks, self.makeUnstableEffigy)
  self.turnValves = ConditionalStep:new(self, self.turnRedValve, "Turn the valves Vicendithas asks for.")
    :addStep(self.yellowNext, self.turnYellowValve)
    :addStep(self.orangeNext, self.turnOrangeValve)
    :addStep(self.greenNext, self.turnGreenValve)
  self.tutorial = ConditionalStep:new(self, self.gather)
    :addStep(self.effigyCollected, self.endTutorial)
    :addStep(self.tutorialNotStarted, self.startTutorial)
    :addStep(self.effigyInIncubator, self.collectEffigy)
    :addStep(Logic.AND(self.unchargedEffigy, self.valvesTurned), self.incubateEffigy)
    :addStep(Logic.AND(self.unchargedEffigy, self.valvesNext), self.turnValves)
    :addStep(self.unchargedEffigy, self.showEffigy)
    :addStep(Logic.NOT(self.casing), self.takeCasing)
    :addStep(Logic.AND(self.resourcesGathered, self.intoGathering), self.showResources)
    :addStep(self.resourcesGathered, self.makeEffigy)
  self.effigyTutorial =
    ConditionalStep:new(self, self.returnToTutorial):addStep(self.inTutorial, self.tutorial):addStep(self.inLab, self.playTutorial)
  self.finishQuest = ConditionalStep:new(self, self.returnToLab, "Talk to Vicendithas again in the laboratory.")
    :addStep(self.inLab, self.talkToVicendithasAgain)

  self.playTutorial:addSubSteps(self.returnToTutorial)
  self.showEffigy:addSubSteps(self.showResources)
end

function KerapacDnd:loadSteps()
  return {
    [0] = self.acceptQuest,
    [1] = self.talkToArchaeologists,
    [2] = self.findClue,
    [3] = self.approachStatue,
    [4] = self.investigateStatue,
    [5] = self.meetVicendithas,
    [6] = self.meetVicendithas,
    [7] = self.meetVicendithas,
    [8] = self.effigyTutorial,
    [9] = self.finishQuest,
  }
end

function KerapacDnd:getGeneralRequirements() return self.generalReqs end

function KerapacDnd:getSections()
  return {
    Section:new("Getting started", { self.acceptQuest, self.talkToArchaeologists }),
    Section:new(
      "Finding the laboratory",
      { self.findClue, self.approachStatue, self.investigateStatue, self.meetVicendithas },
      { self.twoSlots }
    ),
    Section:new("Effigy tutorial", {
      self.playTutorial,
      self.startTutorial,
      self.takeCasing,
      self.gather,
      self.makeEffigy,
      self.showEffigy,
      self.turnValves,
      self.incubateEffigy,
      self.collectEffigy,
      self.endTutorial,
    }, { self.twoSlots }),
    Section:new("Finishing up", { self.finishQuest }),
  }
end

function KerapacDnd:getRewards()
  return {
    Reward:new("Access to the Effigy Incubator Distraction and Diversion"),
  }
end

return KerapacDnd
