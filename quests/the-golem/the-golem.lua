local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")

local ChatMessageRequirement = require("src/requirements/chat")
local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local MissingItemRequirement = require("src/requirements/missingitem")
local NPCRequirement = require("src/requirements/npc")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")

local wp = Coords.worldPoint
local Zone = Coords.Zone
local C = CoordGrid.new

---@class Golem: QuestHelper
local Golem = QuestHelper:new("The Golem", "GOLEM")

function Golem:setupRequirements()
  self.itemClay = ItemRequirement:new("Soft clay", id.Obj.SOFTCLAY, 4):setHighlightInInventory(true):alsoCheckBank()

  self.itemReqsIncompleteMission = {
    self.itemClay:hideConditioned(VarRequirement:new("GOLEM_CLAY", 4)),
  }

  self.itemEmptyVial = ItemRequirement:new("Empty vial", id.Obj.VIAL_EMPTY, 1):setHighlightInInventory(true):alsoCheckBank()
  self.itemPapyrus = ItemRequirement:new("Papyrus", id.Obj.PAPYRUS, 1):setHighlightInInventory(true):alsoCheckBank()

  self.itemReqs = {
    self.itemEmptyVial,
    self.itemClay,
    self.itemPapyrus,
  }

  self.strangeImplement = ItemRequirement:new("Strange implement", id.Obj.GOLEM_GOLEMKEY):setHighlightInInventory(true):alsoCheckBank()
  self.phoenixFeather = ItemRequirement:new("Phoenix feather", id.Obj.GOLEM_PHOENIXFEATHER):setHighlightInInventory(true)
  self.featherAlreadyOwned = ChatMessageRequirement:new("You already have a phoenix tail-feather.")
  self.blackMushroomInk = ItemRequirement:new("Black mushroom ink", id.Obj.GOLEM_INK, 1):setHighlightInInventory(true)
  self.phoenixQuillPen = ItemRequirement:new("Phoenix quill pen", id.Obj.GOLEM_PEN, 1):setHighlightInInventory(true)
  self.golemProgram = ItemRequirement:new("Golem program", id.Obj.GOLEM_PROGRAM, 1)
  self.blackMushroom = ItemRequirement:new("Black mushroom", id.Obj.GOLEM_MUSHROOM):setHighlightInInventory(true)
  self.varmensNotes = ItemRequirement:new("Varmen's notes", id.Obj.GOLEM_NOTES):setHighlightInInventory(true)
  self.displayCabinetKey = ItemRequirement:new("Display cabinet key", id.Obj.GOLEM_STATUETTEKEY):setHighlightInInventory(true)
  self.golemStatuette = ItemRequirement:new("Statuette", id.Obj.GOLEM_STATUETTE)
  self.letter = ItemRequirement:new("Letter", id.Obj.GOLEM_LETTER)

  self.digsitePendantUnlocked = VarRequirement:new("VM_NECKLACE", 0, "~=")
  self.digsitePendant = ItemRequirement:new("Dig Site pendant (To teleport to Senitizen, near Elissa)", id.Obj.NECKLACE_OF_DIGSITE_1, 1)
    :addAlternates(id.Obj.NECKLACE_OF_DIGSITE_2, id.Obj.NECKLACE_OF_DIGSITE_3, id.Obj.NECKLACE_OF_DIGSITE_4, id.Obj.NECKLACE_OF_DIGSITE_5)
    :hideConditioned(Logic.NOT(self.digsitePendantUnlocked))
    :setTooltip("Teleports you close to Elissa")
    :includeWorn()
    :alsoCheckBank()

  self.archJournal = ItemRequirement:new("Archaeology journal (To teleport to Archaeology site, near Elissa)", id.Obj.ARCH_JOURNAL, 1)
    :includeWorn()
    :alsoCheckBank()
    :hideConditioned(Logic.AND(self.digsitePendantUnlocked, self.digsitePendant))
  self.amuletOfGlory = ItemRequirement:new("Amulet of glory (To teleport to Shantay Pass)", id.Obj.AMULET_OF_GLORY_1, 1)
    :addAlternates(id.Obj.AMULET_OF_GLORY_2, id.Obj.AMULET_OF_GLORY_3, id.Obj.AMULET_OF_GLORY_4)
    :includeWorn()
    :alsoCheckBank()

  self.carriedOrWornGlory = self.amuletOfGlory:copy():includeWorn()
  self.carriedOrWornGlory.checkBank = false
  self.waterTiara = ItemRequirement:new("Enchanted water tiara", id.Obj.SCAB_WATER_TIARA, 1):doNotAggregate():includeWorn():alsoCheckBank()

  self.recommendedItems = {
    ItemRequirement:new("Desert shirt", id.Obj.DESERT_SHIRT, 1):appendToTooltip("test"):includeWorn():alsoCheckBank(),
    ItemRequirement:new("Desert robe", id.Obj.DESERT_ROBE, 1):includeWorn():alsoCheckBank(),
    ItemRequirement:new("Desert boots", id.Obj.DESERT_BOOTS, 1):includeWorn():alsoCheckBank(),
    ItemRequirement:new("Water skin (4)", id.Obj.WATER_SKIN4, 4):hideConditioned(self.waterTiara):alsoCheckBank(),
    self.waterTiara,
    self.amuletOfGlory,
    self.digsitePendant,
    self.archJournal,
  }

  self.recommendedItemsStatuette = {
    self.archJournal,
    self.digsitePendant,
  }

  self.requiredItemsTheGolem = {
    self.blackMushroom:hideConditioned(Logic.OR(self.golemProgram, self.phoenixQuillPen, self.blackMushroomInk)),
    self.phoenixFeather:hideConditioned(Logic.OR(self.golemProgram, self.phoenixQuillPen)),
    self.strangeImplement,
    self.golemProgram,
  }

  self.recommendedItemsThePortal = {
    self.amuletOfGlory,
  }

  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 20, false),
    SkillRequirement:new(SkillType.THIEVING, 25, false),
  }
end

function Golem:setupSteps()
  self:_setupStartQuestSteps()
  self:_setupIncompleteMissionSteps()
  self:_setupStatuetteSteps()
  self:_setupThePortalSteps()
  self:_setupGolemSteps()
end

function Golem:_setupStartQuestSteps()
  self.brokenGolemIDs = {
    id.NPC.GOLEM_GOLEM,
    id.NPC.GOLEM_BROKEN_GOLEM,
  }
  self.startQuest = NpcStep:new(
    self,
    "Head east of the Shantay Pass to Uzer (north-east of the fairy ring D L Q) "
      .. "and talk to the Broken clay golem in the Ruins of Uzer",
    self.brokenGolemIDs,
    wp(3487, 3091, 0)
  ):addDialogStep("Accept quest")
end

function Golem:_setupIncompleteMissionSteps()
  self.useFourClayOnGolem = NpcStep:new(
    self,
    "Use 4 more piece(s) of soft clay on the golem.",
    self.brokenGolemIDs,
    wp(3487, 3091, 0),
    self.itemClay:copy():setQuantity(4):setHighlightInInventory(true)
  ):addIcon(id.Obj.SOFTCLAY)
  self.useThreeClayOnGolem = NpcStep:new(
    self,
    "Use 3 more piece(s) of soft clay on the golem.",
    self.brokenGolemIDs,
    wp(3487, 3091, 0),
    self.itemClay:copy():setQuantity(3):setHighlightInInventory(true)
  ):addIcon(id.Obj.SOFTCLAY)
  self.useTwoClayOnGolem = NpcStep:new(
    self,
    "Use 2 more piece(s) of soft clay on the golem.",
    self.brokenGolemIDs,
    wp(3487, 3091, 0),
    self.itemClay:copy():setQuantity(2):setHighlightInInventory(true)
  ):addIcon(id.Obj.SOFTCLAY)
  self.useOneClayOnGolem = NpcStep:new(
    self,
    "Use 1 more piece of soft clay on the golem.",
    self.brokenGolemIDs,
    wp(3487, 3091, 0),
    self.itemClay:copy():setQuantity(1):setHighlightInInventory(true)
  ):addIcon(id.Obj.SOFTCLAY)

  self.stateGolemRepaired = VarRequirement:new("GOLEM_CLAY", 4)
  self.pickUpLetter = ObjStep:new(self, "Pick up the letter west of the Golem.", id.Obj.GOLEM_LETTER, wp(3479, 3092, 0))
  self.readLetter = DetailedStep:new(self, "Read the letter in your inventory.", nil, self.letter:copy():setHighlightInInventory(true))

  self.stateLetterNotRead = VarRequirement:new("GOLEM_B", 0)
  self.stateLetterRead = VarRequirement:new("GOLEM_B", 1)
  self.locClimbIntoUzerRuins =
    LocStep:new(self, "Climb down the stairs in the ruins east of the golem.", id.Loc.GOLEM_INSIDESTAIRS_TOP_CUSTOM, wp(3492, 3089, 0))
  self.stateReadyToVisitElissa = VarRequirement:new("GOLEM_SEEN_UNDERGROUND", 1)

  self.zoneInsideUzerRuins = Zone:new(wp(2705, 4881, 0), wp(2738, 4917, 0))
  self.insideUzerRuinsZoneReq = ZoneRequirement:new(self.zoneInsideUzerRuins)
  self.pickStrangeImplementObj =
    ObjStep:new(self, "Head to the north-western room and pick up the Strange implement.", id.Obj.GOLEM_GOLEMKEY, wp(2713, 4913, 0))
  self.locPickBlackMushrooms =
    LocStep:new(self, "Pick the black mushrooms, east of the Golem.", id.Loc.GOLEM_BLACK_MUSHROOMS, wp(3495, 3088, 0))

  self.retrieveStrangeImplement = ConditionalStep:new(self, self.locClimbIntoUzerRuins)
    :addStep(self.insideUzerRuinsZoneReq, self.pickStrangeImplementObj)
  self.stepPickupBlackMushroomsAndStrangeImplement = ConditionalStep:new(self, self.locPickBlackMushrooms)
    :addStep(Logic.AND(VarRequirement:new("GOLEM_B", 1, "<="), Logic.NOT(self.letter)), self.pickUpLetter)
    :addStep(Logic.AND(self.stateLetterNotRead, self.letter), self.readLetter)
    :addStep(Logic.AND(Logic.NOT(self.blackMushroom), self.stateLetterRead), self.locPickBlackMushrooms)
    :addStep(Logic.AND(self.stateLetterRead, self.blackMushroom, Logic.NOT(self.strangeImplement)), self.retrieveStrangeImplement)
    :addStep(Logic.AND(Logic.NOT(self.strangeImplement), self.stateReadyToVisitElissa), self.retrieveStrangeImplement)

  self.stage1 = ConditionalStep:new(self, self.useFourClayOnGolem, "Repair the golem with four pieces of soft clay.")
    :addStep(VarRequirement:new("GOLEM_CLAY", 1), self.useThreeClayOnGolem)
    :addStep(VarRequirement:new("GOLEM_CLAY", 2), self.useTwoClayOnGolem)
    :addStep(VarRequirement:new("GOLEM_CLAY", 3), self.useOneClayOnGolem)

  self.stage2 = ConditionalStep:new(self, self.pickUpLetter)
    :addStep(Logic.AND(self.letter, self.stateLetterNotRead), self.readLetter)
    :addStep(self.stateLetterRead, self.stepPickupBlackMushroomsAndStrangeImplement)
end

function Golem:_setupStatuetteSteps()
  self.talkToElissa = NpcStep:new(self, "Talk to Elissa at the Varrock Dig Site.", id.NPC.GOLEM_ELISSA, wp(3377, 3440, 0))
    :addDialogStep("I found a letter in the desert with your name on.")

  local varmensNotesAvailable = self.varmensNotes:copy():alsoCheckBank()
  local withdrawVarmensNotes = DetailedStep:new(
    self,
    "Retrieve Varmen's notes from your bank, then read them. "
      .. "If you no longer have them, get another copy from the Dig Site library bookcase.",
    nil,
    self.varmensNotes:copy()
  )
  self.readVarmensNotes = DetailedStep:new(self, "Read Varmen's notes in your inventory.", nil, self.varmensNotes:copy())
  self.stateLetterGivenToElissa = VarRequirement:new("GOLEM_B", 2)
  self.locDigsiteBookcase = LocStep:new(
    self,
    "Examine the bookcase in the Varrock Dig Site library.",
    id.Loc.QIP_DIGSITE_BOOKCASE_LOW_DIGBOOKCASE_SHORTER_M_O,
    wp(3364, 3342, 0)
  )
  local displayCabinetKeyAvailable = self.displayCabinetKey:copy():alsoCheckBank()
  local withdrawDisplayCabinetKey =
    DetailedStep:new(self, "Retrieve the Display cabinet key from your bank.", nil, self.displayCabinetKey:copy())
  self.locDisplayCase = LocStep:new(self, "Use the Display cabinet key on the display case in the northwestern part of the room.", {
    id.Loc.VM_TIMELINE_TERRACOTTA_STATUE,
    id.Loc.VM_TIMELINE_TERRACOTTA_STATUE_MULTI,
  }, wp(3255, 3453, 1))
    :addRequirements(self.displayCabinetKey:copy():setHighlightInInventory(true))
    :addIcon(id.Obj.GOLEM_STATUETTEKEY)
  self.zoneVarrockMuseum1stFloor = Zone:new(wp(3253, 3442, 1), wp(3267, 3455, 1))
  self.inVarrockMuseum1stFloorZoneReq = ZoneRequirement:new(self.zoneVarrockMuseum1stFloor)
  self.stateReadyToPickpocketCurator = VarRequirement:new("GOLEM_A", 3)
  self.locHeadUpstairsInVarrockMuseum =
    LocStep:new(self, "Head upstairs in the Varrock Museum.", id.Loc.FAI_VARROCK_WOODENSTAIRS_CASTLE, wp(3266, 3452, 0))
      :addRequirements(self.displayCabinetKey:copy())
  self.pickpocketCurator =
    NpcStep:new(self, "Right-click Curator Haig Halen and select Pickpocket for a display cabinet key.", id.NPC.CURATOR, wp(3258, 3449, 0))
  self.talkToCurator = NpcStep:new(self, "Talk to Curator Haig Halen in the Varrock Museum.", id.NPC.CURATOR, wp(3258, 3449, 0))
    :addDialogStep("I'm looking for a statuette recovered from the city of Uzer.", "I want to open a portal to the lair of an elder-demon.")
  self.zoneExamCenter = Zone:new(wp(3351, 3341, 0), wp(3367, 3359, 0))
  self.examCenterZoneReq = ZoneRequirement:new(self.zoneExamCenter)
  self.stateVarmensNotesRead = VarRequirement:new("GOLEM_B", 3)

  self.statuetteRetrieved = Logic.AND(VarRequirement:new("GOLEM_RETRIEVED_STATUETTE", 1), VarRequirement:new("GOLEM_STATUETTESTATUSD", 0))
  local checkStatuetteBank = DetailedStep:new(
    self,
    "Check your bank for the Statuette and withdraw it before continuing.<br>"
      .. "If it is not located in your bank, head back to the Varrock Museum to retrieve another.",
    nil,
    self.golemStatuette:copy():setHighlightInInventory(true)
  )
  local checkDisplayCabinetKeyBank = DetailedStep:new(
    self,
    "Check your bank for the Display cabinet key and withdraw it.<br>"
      .. "If it is not in your bank, travel to the Varrock Museum and pickpocket Curator Haig Halen for another key.",
    wp(3258, 3449, 0),
    self.displayCabinetKey:copy()
  )
  local missingStatuette = VarRequirement:new("GOLEM_A", 3)

  local travelToMuseum = ConditionalStep:new(self, self.talkToCurator)
    :addStep(Logic.AND(self.displayCabinetKey, Logic.NOT(self.inVarrockMuseum1stFloorZoneReq)), self.locHeadUpstairsInVarrockMuseum)
    :addStep(Logic.AND(self.displayCabinetKey, self.inVarrockMuseum1stFloorZoneReq), self.locDisplayCase)
    :addStep(Logic.AND(displayCabinetKeyAvailable, Logic.NOT(self.displayCabinetKey)), withdrawDisplayCabinetKey)
    :addStep(Logic.AND(self.stateReadyToPickpocketCurator, Logic.NOT(displayCabinetKeyAvailable)), self.pickpocketCurator)
  self.statuette = ConditionalStep:new(self, self.retrieveStrangeImplement)
    :addStep(Logic.AND(self.stateLetterRead, self.stateReadyToVisitElissa, Logic.NOT(self.strangeImplement)), self.retrieveStrangeImplement)
    :addStep(Logic.AND(self.stateLetterRead, self.strangeImplement, self.stateReadyToVisitElissa), self.talkToElissa)
    :addStep(Logic.AND(self.stateLetterGivenToElissa, Logic.NOT(varmensNotesAvailable)), self.locDigsiteBookcase)
    :addStep(Logic.AND(self.stateLetterGivenToElissa, varmensNotesAvailable, Logic.NOT(self.varmensNotes)), withdrawVarmensNotes)
    :addStep(Logic.AND(self.stateLetterGivenToElissa, self.varmensNotes), self.readVarmensNotes)
    :addStep(Logic.OR(self.stateVarmensNotesRead, self.stateReadyToPickpocketCurator, displayCabinetKeyAvailable), travelToMuseum)
  self.stepPickupBlackMushroomsAndStrangeImplement.defaultStep = self.statuette
  self.stage2:addStep(VarRequirement:new("GOLEM_B", 2, ">="), self.statuette)

  local recoverDisplayCabinetKey = ConditionalStep:new(self, checkDisplayCabinetKeyBank)
    :addStep(displayCabinetKeyAvailable, withdrawDisplayCabinetKey)
    :addStep(Logic.NOT(displayCabinetKeyAvailable), self.pickpocketCurator)
  self.withdrawStatuette = ConditionalStep:new(self, checkStatuetteBank)
    :addStep(Logic.AND(missingStatuette, self.displayCabinetKey), self.talkToCurator)
    :addStep(Logic.AND(missingStatuette, Logic.NOT(self.displayCabinetKey)), recoverDisplayCabinetKey)
end

function Golem:_setupThePortalSteps()
  local checkFeatherBank = DetailedStep:new(
    self,
    "Check your bank for the Phoenix feather and withdraw it.",
    nil,
    self.phoenixFeather:copy():setHighlightInInventory(true)
  )
  self.desertPhoenixNpcStep = NpcStep:new(
    self,
    "Grab a feather from the Desert Phoenix.<br>"
      .. "Make sure you are not wearing any item porters, Grace of the elves, thieving cape, or thieving master cape<br>"
      .. "as these will cause the Phoenix feather to be banked or noted.",
    id.NPC.GOLEM_PHOENIX,
    wp(3343, 3109, 0)
  )
  self.portalTravel = ConditionalStep:new(self, self.desertPhoenixNpcStep)
    :addStep(Logic.AND(self.featherAlreadyOwned, Logic.NOT(self.phoenixFeather)), checkFeatherBank)

  self.phoenixFeatherSidebar = DetailedStep:new(self, "Grab a feather from the Desert Phoenix."):addSubSteps(self.portalTravel)
  self.phoenixFeatherAvailable = self.phoenixFeather:copy():alsoCheckBank()

  self.locReturnToUzerRuins = LocStep:new(
    self,
    "Head to Uzer and climb down the stairs in the ruins east of the golem.",
    id.Loc.GOLEM_INSIDESTAIRS_TOP_CUSTOM,
    wp(3492, 3089, 0)
  )

  local alcoveLoc = {
    id.Loc.GOLEM_STATUETTED,
    id.Loc.GOLEM_STATUETTE_FACING_RIGHT,
    id.Loc.GOLEM_STATUETTE_FACING_LEFT,
    id.Loc.GOLEM_STATUETTE_MISSING,
  }
  self.useStatuetteOnAlcove =
    LocStep
      :new(self, "Use the Statuette on the alcove.", alcoveLoc, wp(2725, 4896, 0), self.golemStatuette:copy():setHighlightInInventory(true))
      :addCoords(wp(2725, 4896, 0))
      :addIcon(id.Obj.GOLEM_STATUETTE)
  local statuetteDirections = {
    ["South-West"] = {
      ["Coord"] = wp(2718, 4896, 0),
      ["Varbit"] = "GOLEM_STATUETTESTATUSB",
      ["North"] = 1,
    },
    ["South-East"] = {
      ["Coord"] = wp(2725, 4896, 0),
      ["Varbit"] = "GOLEM_STATUETTESTATUSD",
      ["North"] = 2,
    },
    ["North-East"] = {
      ["Coord"] = wp(2725, 4899, 0),
      ["Varbit"] = "GOLEM_STATUETTESTATUSC",
      ["North"] = 0,
    },
    ["North-West"] = {
      ["Coord"] = wp(2718, 4899, 0),
      ["Varbit"] = "GOLEM_STATUETTESTATUSA",
      ["North"] = 1,
    },
  }
  local alcoveOrder = { "South-East", "South-West", "North-East", "North-West" }
  local statuettePlaced = VarRequirement:new("GOLEM_STATUETTESTATUSD", 1, ">=")
  local allStatuettesFacingNorth = VarRequirement:new("GOLEM_A", 5, ">=")
  local positionStatuette = ConditionalStep:new(self, self.useStatuetteOnAlcove)
    :addStep(Logic.AND(self.golemStatuette, Logic.NOT(statuettePlaced)), self.useStatuetteOnAlcove)
  local earlierAlcovesFacingNorth = {}
  self.alcoveSteps = {}
  for _, name in ipairs(alcoveOrder) do
    local direction = statuetteDirections[name]
    local facingNorth = VarRequirement:new(direction.Varbit, direction.North)
    local notFacingNorth = VarRequirement:new(direction.Varbit, direction.North, "~=")
    local alcoveStep = LocStep
      :new(self, "Interact with the " .. name .. " alcove to make the statuette face north.", alcoveLoc, direction.Coord)
      :addCoords(direction.Coord)
    self.alcoveSteps[name] = alcoveStep
    positionStatuette:addStep(
      Logic.AND(statuettePlaced, Logic.NOT(allStatuettesFacingNorth), notFacingNorth, Logic.AND(table.unpack(earlierAlcovesFacingNorth))),
      alcoveStep
    )
    earlierAlcovesFacingNorth[#earlierAlcovesFacingNorth + 1] = facingNorth
  end
  self.locGolemPortal = LocStep:new(self, "Head north, and enter the Door", {
    id.Loc.GOLEM_PORTAL,
    id.Loc.GOLEM_DEMON_DOOR,
    id.Loc.GOLEM_DEMON_DOOR_ALWAYS_OPEN,
  }, wp(2720, 4912, 0))
  positionStatuette:addStep(allStatuettesFacingNorth, self.locGolemPortal)

  self.locPortal = LocStep:new(
    self,
    "Enter the portal to leave the room.<br>"
      .. "Optional achievement: head north to the throne and remove the gems to unlock 'Looting the Demon Throne'.",
    id.Loc.GOLEM_DEMON_PORTAL,
    wp(3551, 4947, 0)
  )
  self.exitThroneRoom = LocStep:new(self, "Exit the throne room via the portal.", id.Loc.GOLEM_DEMON_PORTAL, wp(3551, 4947, 0))
  self.locDemonThrone = LocStep:new(self, "Remove the gems from the throne.", {
    id.Loc.GOLEM_DEMON_THRONE,
    id.Loc.GOLEM_THRONE_WITHGEMS,
    id.Loc.GOLEM_THRONE_NOGEMS,
  }, wp(3551, 4978, 0))
  self.locPortal:addSubSteps(self.locDemonThrone)
  self.locPortal:addSubSteps(self.exitThroneRoom)
  self.stateThroneRoomEntered = VarRequirement:new("GOLEM_A", 6)
  self.stateGemsCollected = VarRequirement:new("GOLEM_THRONE_GEMS", 1)
  self.zoneNearDemonThrone = Zone:new(wp(3540, 4951, 0), wp(3564, 4983, 0))
  self.nearDemonThroneZoneReq = ZoneRequirement:new(self.zoneNearDemonThrone)
  self.zonePortalRoom = Zone:new(wp(3540, 4943, 0), wp(3564, 4983, 0))
  self.inPortalRoomZoneReq = ZoneRequirement:new(self.zonePortalRoom)

  local portalRoomStep = ConditionalStep:new(self, self.locPortal)
    :addStep(Logic.AND(self.nearDemonThroneZoneReq, Logic.NOT(self.stateGemsCollected)), self.locDemonThrone)
    :addStep(self.stateGemsCollected, self.exitThroneRoom)
  self.thePortal = ConditionalStep:new(self, self.statuette)
    :addStep(self.stateLetterNotRead, self.stepPickupBlackMushroomsAndStrangeImplement)
    :addStep(Logic.AND(self.stateLetterRead, Logic.NOT(self.strangeImplement)), self.stepPickupBlackMushroomsAndStrangeImplement)
    :addStep(Logic.AND(self.statuetteRetrieved, Logic.NOT(self.golemStatuette)), self.withdrawStatuette)
    :addStep(Logic.AND(self.statuetteRetrieved, self.golemStatuette, Logic.NOT(self.phoenixFeatherAvailable)), self.portalTravel)
    :addStep(
      Logic.AND(self.statuetteRetrieved, self.golemStatuette, self.phoenixFeatherAvailable, Logic.NOT(self.insideUzerRuinsZoneReq)),
      self.locReturnToUzerRuins
    )
    :addStep(
      Logic.AND(
        self.insideUzerRuinsZoneReq,
        Logic.OR(Logic.AND(self.statuetteRetrieved, self.golemStatuette, self.phoenixFeatherAvailable), statuettePlaced)
      ),
      positionStatuette
    )
    :addStep(Logic.AND(self.inPortalRoomZoneReq, Logic.OR(self.stateThroneRoomEntered, self.stateGemsCollected)), portalRoomStep)
    :addStep(Logic.AND(statuettePlaced, Logic.NOT(self.insideUzerRuinsZoneReq)), self.locReturnToUzerRuins)
end

function Golem:_setupGolemSteps()
  local carriedEmptyVial = self.itemEmptyVial:copy()
  carriedEmptyVial.checkBank = false
  local carriedImplement = self.strangeImplement:copy()
  carriedImplement.checkBank = false
  local inkAvailable = self.blackMushroomInk:copy():alsoCheckBank()
  local missingFeather = MissingItemRequirement:new("No Phoenix feather carried or banked", id.Obj.GOLEM_PHOENIXFEATHER)
  local programAvailable = self.golemProgram:copy():alsoCheckBank()
  local missingImplement = MissingItemRequirement:new("No Strange implement carried or banked", id.Obj.GOLEM_GOLEMKEY)
  self.grindMushroom = DetailedStep:new(
    self,
    "Right-click the black mushroom and select Grind to make black mushroom ink.",
    nil,
    carriedEmptyVial,
    self.blackMushroom
  )
  self.makeQuillPen = DetailedStep:new(
    self,
    "Use the Phoenix feather on the black mushroom ink to make a Phoenix quill pen.",
    nil,
    self.phoenixFeather,
    self.blackMushroomInk
  )
  self.writeGolemProgram =
    DetailedStep:new(self, "Use the Phoenix quill pen on the papyrus to make a Golem program.", nil, self.phoenixQuillPen, self.itemPapyrus)

  local function requireCarriedItems(text, step, ...)
    local items = { ... }
    local retrieve = DetailedStep:new(self, text, nil, table.unpack(items))
    return ConditionalStep:new(self, retrieve):addStep(Logic.AND(table.unpack(items)), step)
  end
  local retrieveEmptyVial = DetailedStep:new(self, "Withdraw another empty vial from the bank.", nil, carriedEmptyVial)
  local retrieveInk = DetailedStep:new(self, "Retrieve the black mushroom ink from the bank.", nil, self.blackMushroomInk)
  local recoverFeather = NpcStep:new(
    self,
    "Take another feather from the Desert Phoenix.<br>"
      .. "Note: Check your bank for feathers before attempting to take one from the Desert Phoenix.<br>"
      .. "Also, remove item porters, Grace of the elves, and thieving capes so the feather is not banked or noted.",
    self.desertPhoenixNpcStep.npcIds,
    self.desertPhoenixNpcStep.coord,
    self.phoenixFeather
  )
  local recoverMushroom = LocStep:new(
    self,
    "Pick another black mushroom from the previous patch, east of the Clay golem.",
    id.Loc.GOLEM_BLACK_MUSHROOMS,
    wp(3495, 3088, 0),
    carriedEmptyVial,
    self.blackMushroom
  )
  self.grindMushroom:addSubSteps(retrieveInk, retrieveEmptyVial, recoverMushroom)
  self.makeQuillPen:addSubSteps(recoverFeather)
  local retrieveProgram = DetailedStep:new(self, "Check your bank for the Golem program and withdraw it.", nil, self.golemProgram)
  local retrieveImplement = DetailedStep:new(self, "Check your bank for the Strange implement and withdraw it.", nil, carriedImplement)
  local returnWithImplement =
    LocStep:new(self, "Climb back upstairs to the Clay golem.", id.Loc.GOLEM_INSIDESTAIRS_BASE, nil, carriedImplement, self.golemProgram)
  self.repairedGolem = {
    id.NPC.GOLEM_GOLEM,
    id.NPC.GOLEM_FIXED_GOLEM,
    id.NPC.AGRITH_GOLEM_WALKING,
  }
  self.unlockGolem = NpcStep:new(
    self,
    "Use the Strange implement on the Clay golem. " .. "Have the Golem program ready to use on the golem before the timer expires.",
    self.repairedGolem,
    wp(3486, 3086, 0),
    carriedImplement,
    self.golemProgram
  ):addIcon(id.Obj.GOLEM_GOLEMKEY)
  self.unlockGolem:addSubSteps(retrieveProgram, retrieveImplement, self.retrieveStrangeImplement, returnWithImplement)
  self.reprogramGolem = NpcStep:new(
    self,
    "Use the Golem program on the Clay golem now, before the timer expires.",
    self.repairedGolem,
    wp(3486, 3086, 0),
    self.golemProgram:copy():setHighlightInInventory(true)
  ):addIcon(id.Obj.GOLEM_PROGRAM)
  self.locExitUzerRuins = LocStep:new(
    self,
    "Climb back upstairs and talk to the Clay golem. You will need an empty vial and a black mushroom.",
    id.Loc.GOLEM_INSIDESTAIRS_BASE,
    nil,
    self.itemEmptyVial,
    self.blackMushroom
  )
  self.reportToGolem = NpcStep:new(
    self,
    "Talk to the Clay golem and finish the conversation.",
    self.repairedGolem,
    wp(3486, 3086, 0),
    self.itemEmptyVial,
    self.blackMushroom
  )

  local makeInk = ConditionalStep:new(self, retrieveEmptyVial)
    :addStep(Logic.AND(self.blackMushroom, carriedEmptyVial), self.grindMushroom)
    :addStep(carriedEmptyVial, recoverMushroom)
  local prepareInk = ConditionalStep:new(self, makeInk):addStep(Logic.AND(inkAvailable, Logic.NOT(self.blackMushroom)), retrieveInk)
  local preparePen =
    ConditionalStep:new(self, recoverFeather):addStep(missingFeather, recoverFeather):addStep(self.phoenixFeather, self.makeQuillPen)
  local prepareProgram = requireCarriedItems(
    "Retrieve the Phoenix quill pen and papyrus from the bank.",
    self.writeGolemProgram,
    self.phoenixQuillPen,
    self.itemPapyrus:alsoCheckBank()
  )
  local prepareGolem = ConditionalStep:new(self, retrieveProgram)
    :addStep(Logic.AND(self.golemProgram, carriedImplement, self.insideUzerRuinsZoneReq), returnWithImplement)
    :addStep(Logic.AND(self.golemProgram, carriedImplement), self.unlockGolem)
    :addStep(Logic.AND(self.golemProgram, missingImplement), self.retrieveStrangeImplement)
    :addStep(self.golemProgram, retrieveImplement)
  local golemHeadOpen = VarRequirement:new("GOLEM_HEAD_OPEN", 1)
  self.programGolem = ConditionalStep:new(self, prepareInk)
    :addStep(Logic.AND(Logic.NOT(golemHeadOpen), programAvailable), prepareGolem)
    :addStep(
      Logic.AND(Logic.NOT(golemHeadOpen), Logic.NOT(self.golemProgram), Logic.NOT(self.phoenixQuillPen), self.blackMushroomInk),
      preparePen
    )
    :addStep(Logic.AND(Logic.NOT(golemHeadOpen), Logic.NOT(self.golemProgram), self.phoenixQuillPen), prepareProgram)
    :addStep(golemHeadOpen, self.reprogramGolem)
  self.returnToGolem = ConditionalStep:new(self, self.reportToGolem):addStep(self.insideUzerRuinsZoneReq, self.locExitUzerRuins)

  local finalConversationComplete = VarRequirement:new("GOLEM_A", 7, ">=")
  local golemUnlocked = VarRequirement:new("GOLEM_HEAD_OPEN", 1)
  local readyToProgramGolem = Logic.OR(finalConversationComplete, golemUnlocked)
  local visitedThroneRoom = Logic.OR(self.stateThroneRoomEntered, self.stateGemsCollected)
  self.stage3 = ConditionalStep:new(self, self.thePortal)
    :addStep(Logic.AND(visitedThroneRoom, Logic.NOT(self.inPortalRoomZoneReq), Logic.NOT(readyToProgramGolem)), self.returnToGolem)
    :addStep(readyToProgramGolem, self.programGolem)
end

function Golem:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.stage1,
    [2] = self.stage2,
    [3] = self.stage3,
    [4] = self.stage3,
    [5] = self.stage3,
    [6] = self.stage3,
    [7] = self.stage3,
    [8] = self.stage3,
    [9] = self.stage3,
  }
end

function Golem:getSections()
  return {
    Section:new("Incomplete Mission", {
      self.startQuest,
      self.stage1,
      self.pickUpLetter,
      self.readLetter,
      self.locPickBlackMushrooms,
      self.locClimbIntoUzerRuins,
      self.pickStrangeImplementObj,
    }, self.itemReqsIncompleteMission),
    Section:new("Statuette", {
      self.talkToElissa,
      self.locDigsiteBookcase,
      self.readVarmensNotes,
      self.talkToCurator,
      self.pickpocketCurator,
      self.locHeadUpstairsInVarrockMuseum,
      self.locDisplayCase,
    }, {}, self.recommendedItemsStatuette),
    Section:new("The portal", {
      self.phoenixFeatherSidebar,
      self.locReturnToUzerRuins,
      self.useStatuetteOnAlcove,
      self.alcoveSteps["South-East"],
      self.alcoveSteps["South-West"],
      self.alcoveSteps["North-East"],
      self.alcoveSteps["North-West"],
      self.locGolemPortal,
      self.locPortal,
    }, {}, self.recommendedItemsThePortal),
    Section:new("The golem", {
      self.locExitUzerRuins,
      self.reportToGolem,
      self.grindMushroom,
      self.makeQuillPen,
      self.writeGolemProgram,
      self.unlockGolem,
      self.reprogramGolem,
    }, self.requiredItemsTheGolem),
  }
end

function Golem:getCombatRequirements() return {} end

function Golem:getRequiredItems() return self.itemReqs end

function Golem:getRecommendedItems() return self.recommendedItems end

function Golem:getSkillRequirements() return self.skillReqs end

function Golem:getWatchedRequirements() return { self.featherAlreadyOwned } end

function Golem:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.THIEVING, 1000),
    Reward:experience(SkillType.CRAFTING, 1000),
    Reward:new(
      "As an extra reward, you may search Thammaron's throne to get six gems - "
        .. "2 rubies, 2 emeralds, and 2 sapphires - if you did not do so during the quest"
    ),
    Reward:new("A new magic carpet route to the ruins of Uzer"),
    Reward:new("Ability to collect multiple phoenix feathers without using the drop trick"),
  }
end

return Golem
