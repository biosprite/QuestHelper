-- To reset (MOURNING_QUEST is Part I's var, 8 leaves Part I done):
-- !setvar MOURNING_QUEST 8
-- !setvar MOURNING_QUEST_PART2 0
-- !setvar MOURNING_PART2_BASEVAR1 0
-- !setvar MOURNING_PART2_BASEVAR2 0
-- !setvar MOURNING_QUEST_PILLERS0 0
-- !setvar MOURNING_QUEST_PILLERS1 0
-- !setvar MOURNING_QUEST_PILLERS2 0
-- !setvar MOURNING_QUEST_PILLERS3 0
-- !setvar MOURNING_QUEST_LIGHT_DOORS 0
-- !setvar MOURNING_QUEST_BEAMS1 0
-- !setvar MOURNING_QUEST_BEAMS2 0
-- !setvar MOURNING_QUEST_BEAMS3 0
-- !setvar MOURNING_QUEST_BEAMS4 0
-- !setvar MOURNING_QUEST_BEAMS5 0
-- !setvar MOURNING_QUEST_BEAMS6 0
-- !setvar MOURNING_QUEST_VERT_BEAMS1 0
-- !setvar MOURNING_QUEST_VERT_BEAMS2 0
-- !setvar MOURNING_QUEST_VERT_BEAMS3 0
-- !setvar MOURNING_QUEST_VERT_BEAMS4 0
-- !setvar MOURNING_QUEST_VERT_BEAMS5 0
-- !setvar MOURNING_QUEST_BEAM_CROSS1 0
-- !setvar MOURNING_QUEST_BEAM_CROSS2 0

local QuestHelper = require("src/core/helpers/quest")

local InventoryTracker = require("quests/mournings-end-part-ii/inventory-tracker")
local Navigation = require("quests/mournings-end-part-ii/navigation")
local PuzzleLogic = require("quests/mournings-end-part-ii/puzzle-logic")

local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local Data = require("quests/mournings-end-part-ii/data")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class MourningsEndPartII: QuestHelper
---@field puzzle1 table
---@field puzzle2 table
---@field puzzle3 table
---@field puzzle4 table
---@field puzzle5 table
---@field puzzle6 table
---@field puzzle7 table
local MourningsEndPartII = QuestHelper:new("Mourning's End Part II", "MOURNINGS_END_PART_2")

local function needsRemoving(step, puzzle) return Logic.AND(step.hasReqObject, Logic.NOT(puzzle.complete)) end

local function needsCompleting(step) return Logic.NOT(step.complete) end

function MourningsEndPartII:setupZones()
  ---- Inside the Mourner HQ Building (bottom floor (not basement) and top floor).
  self.zone_MournerHQBottomFloorRoom1 = Zone:new(wp(2547, 3321, 0), wp(2555, 3327, 0))
  self.zone_MournerHQBottomFloorRoom2 = Zone:new(wp(2542, 3324, 0), wp(2546, 3327, 0))
  self.zone_MournerHQTopFloor = Zone:new(wp(2542, 3321, 1), wp(2555, 3327, 1))
  self.zone_MournerHQBackGarden = Zone:new(wp(2542, 3328, 0), wp(2555, 3333, 0))

  ---- Inside Mourner HQ Basement + tunnels to Temple of Light
  self.zone_MournerHQBasement = Zone:new(wp(2034, 4628, 0), wp(2065, 4651, 0))
  self.zone_MournerHQHeadMournerRoom = Zone:new(wp(2039, 4628, 0), wp(2045, 4633, 0))
  self.zone_Tunnel1 = Zone:new(wp(1918, 4608, 0), wp(2033, 4670, 0))
  self.zone_Tunnel2 = Zone:new(wp(2034, 4655, 0), wp(2040, 4670, 0))

  ---- Temple of Light
  self.zone_TempleBottomFloor = Zone:new(wp(1855, 4607, 0), wp(1919, 4670, 0))
  self.zone_TempleBottomFloorFinalStairs = Zone:new(wp(1885, 4638, 0), wp(1889, 4640, 0))
  self.zone_TempleBottomFloorFinalBetween1 = Zone:new(wp(1865, 4625, 0), wp(1883, 4653, 0))
  self.zone_TempleBottomFloorFinalBetween2 = Zone:new(wp(1884, 4637, 0), wp(1884, 4641, 0))
  self.zone_TempleBottomFloorDeathAltar = Zone:new(wp(1858, 4635, 0), wp(1864, 4643, 0))
  self.zone_TempleBottomFloorNorthWestArea = Zone:new(wp(1858, 4662, 0), wp(1863, 4667, 0))
  self.zone_TempleBottomFloorNorthWestAreaSouth1 = Zone:new(wp(1858, 4649, 0), wp(1866, 4661, 0))
  self.zone_TempleBottomFloorNorthWestAreaSouth2 = Zone:new(wp(1867, 4656, 0), wp(1880, 4661, 0))
  self.zone_TempleBottomFloorSouthEastArea = Zone:new(wp(1912, 4611, 0), wp(1917, 4616, 0))
  self.zone_TempleBottomFloorSouthEastAreaNorth = Zone:new(wp(1908, 4617, 0), wp(1916, 4622, 0))
  self.zone_TempleBottomFloorSouthWestArea = Zone:new(wp(1858, 4611, 0), wp(1863, 4616, 0))
  self.zone_TempleBottomFloorSouthWestAreaNorth1 = Zone:new(wp(1858, 4617, 0), wp(1881, 4624, 0))
  self.zone_TempleBottomFloorSouthWestAreaNorth2 = Zone:new(wp(1858, 4625, 0), wp(1864, 4627, 0))

  self.zone_TempleMiddleFloor = Zone:new(wp(1855, 4607, 1), wp(1919, 4670, 1))
  self.zone_TempleMiddleFloorSquare = Zone:new(wp(1890, 4638, 1), wp(1892, 4640, 1))
  self.zone_TempleMiddleFloorRope = Zone:new(wp(1874, 4617, 1), wp(1883, 4623, 1))
  self.zone_TempleMiddleFloorAfterWallSupports = Zone:new(wp(1910, 4612, 1), wp(1912, 4614, 1))
  self.zone_TempleMiddleFloorChest1Area = Zone:new(wp(1913, 4611, 1), wp(1917, 4615, 1))
  self.zone_TempleMiddleFloorChest2Area = Zone:new(wp(1913, 4663, 1), wp(1917, 4667, 1))

  self.zone_TempleTopFloor = Zone:new(wp(1855, 4607, 2), wp(1919, 4670, 2))
  self.zone_TempleTopFloorNorth = Zone:new(wp(1891, 4659, 2), wp(1918, 4668, 2))
  self.zone_TempleTopFloorSouth = Zone:new(wp(1873, 4610, 2), wp(1917, 4634, 2))
  self.zone_TempleTopFloorWest1 = Zone:new(wp(1856, 4610, 2), wp(1872, 4668, 2))
  self.zone_TempleTopFloorWest2 = Zone:new(wp(1873, 4664, 2), wp(1882, 4668, 2))

  self.zone_DeathAltar = Zone:new(wp(2182, 4814, 0), wp(2233, 4861, 0))
end

function MourningsEndPartII:setupRequirements()
  ------ OBJECT REQUIREMENTS -------------------------------------------------------------------------------------------------
  self.locreq_MournerHQInnerDoorClosed = LocRequirement:new("MHGDC", Data.loc_MournerHQInnerDoorClosed.id)
    :addCoords({ Data.loc_MournerHQInnerDoorClosed.loc })
  self.locreq_MournerHQHeadMournerDoorClosed = LocRequirement:new("MHTDC", Data.loc_MournerHQHeadMournerDoorClosed.id)
    :addCoords({ Data.loc_MournerHQHeadMournerDoorClosed.loc })

  ------ WORN REQUIREMENTS ---------------------------------------------------------------------------------------------------
  local outfit = {
    { "GasMask", "Gas mask" },
    { "MournerBoots", "Mourner boots" },
    { "MournerCloak", "Mourner cloak" },
    { "MournerGloves", "Mourner gloves" },
    { "MournerLegs", "Mourner legs" },
    { "MournerTop", "Mourner top" },
  }
  local allowed, worn = {}, {}
  self.startQuestReqs = {}

  -- Adds each item in moruners outfit to start quest reqs and checks if it is equipped
  for _, item in ipairs(outfit) do
    local id = Data["obj_" .. item[1]]
    local required = ItemRequirement:new(item[2], id, 1)
    self["objreq_" .. item[1]] = required
    self.startQuestReqs[#self.startQuestReqs + 1] = required
    allowed[#allowed + 1] = id
    worn[#worn + 1] = required:equipped()
  end

  self.wornreq_MournerOutfitEquipped = worn
  self.wornreq_MournerOutfitOnly = WornRequirement:only("Remove all other worn equipment.", allowed)
  self.wornreq_MournerOutfitCondensed = Logic.AND(Logic.AND(table.unpack(worn)), self.wornreq_MournerOutfitOnly)
    :setText("Full mourner outfit with gas mask and nothing else equipped")

  ------ ITEM REQUIREMENTS ---------------------------------------------------------------------------------------------------
  self.objreq_BlackenedCrystal = ItemRequirement:new("Blackened crystal", Data.obj_BlackenedCrystal, 1)
  self.objreq_DeathTalisman = ItemRequirement:new("Death talisman", Data.obj_DeathTalisman, 1)
  self.objreq_NewlyMadeCrystal = ItemRequirement:new("Newly made crystal", Data.obj_NewlyMadeCrystal, 1)
  self.objreq_NewKey = ItemRequirement:new("New key", Data.obj_MournerNewKey, 1):includeKeyring("New key")
  self.objreq_PoweredCrystal = ItemRequirement:new("Powered newly made crystal", Data.obj_PoweredCrystal, 1)
  self.objreq_Rope = ItemRequirement:new("Rope", Data.obj_Rope, 1)

  self.startQuestReqs[#self.startQuestReqs + 1] = self.objreq_Rope

  for _, item in pairs(PuzzleLogic.puzzleItems) do
    self[item.requirement] = ItemRequirement:new(item.name, item.id, 1)
  end

  self.food = Requirement:new("Food")
    :setGearPreference("food")
    :setTooltip("Bring food to restore health while travelling through the Temple of Light.")

  self.recommendedItems = { self.food }

  ------ VARIABLE REQUIREMENTS -----------------------------------------------------------------------------------------------
  self.varreq_QuestStateStarted = VarRequirement:new("MOURNING_QUEST_MAIN", 10, ">=")
  self.varreq_ArianwynInformed = VarRequirement:new("MOURNING_QUEST", 9, "==")
  self.varreq_ArianwynTold = VarRequirement:new("MOURNING_ARIANWYN_TOLD", 1, "==")
  self.varreq_ElunedVisible = VarRequirement:new("MOURNING_CAN_SEE_ELUNED", 1, "==")
  self.varreq_RopeTied = VarRequirement:new("MOURNING_TEMPLE_ROPE", 1, "==")
  self.varreq_FinalLightDoorOpen = VarRequirement:new("MOURNING_LIGHT_TEMPLE_1_D_WEST", 7, "==")
  self.varreq_ThorgelStarted = VarRequirement:new("MOURNING_DWARF_STARTEDTASK", 1, "==")

  ------ ZONE REQUIREMENTS ---------------------------------------------------------------------------------------------------
  ------ Bigger zones after zones it contains

  self.zonereq_inDeathAltar = ZoneRequirement:new(self.zone_DeathAltar)

  self.zonereq_inBottomChest3 = ZoneRequirement:new({
    self.zone_TempleBottomFloorNorthWestAreaSouth1,
    self.zone_TempleBottomFloorNorthWestAreaSouth2,
  })
  self.zonereq_inBottomChest4 = ZoneRequirement:new(self.zone_TempleBottomFloorSouthWestArea)
  self.zonereq_inBottomChest5 = ZoneRequirement:new(self.zone_TempleBottomFloorSouthEastAreaNorth)
  self.zonereq_inBottomDeathAltar = ZoneRequirement:new(self.zone_TempleBottomFloorDeathAltar)
  self.zonereq_inBottomFinalBetween =
    ZoneRequirement:new({ self.zone_TempleBottomFloorFinalBetween1, self.zone_TempleBottomFloorFinalBetween2 })
  self.zonereq_inBottomFinalStairs = ZoneRequirement:new(self.zone_TempleBottomFloorFinalStairs)
  self.zonereq_inBottomNorthWest = ZoneRequirement:new(self.zone_TempleBottomFloorNorthWestArea)
  self.zonereq_inBottomFinal = ZoneRequirement:new({
    self.zone_TempleBottomFloorFinalBetween1,
    self.zone_TempleBottomFloorFinalBetween2,
    self.zone_TempleBottomFloorDeathAltar,
  })

  self.zonereq_inBottomSouthEast = ZoneRequirement:new(self.zone_TempleBottomFloorSouthEastArea)
  self.zonereq_inBottomSouthWestNorth =
    ZoneRequirement:new({ self.zone_TempleBottomFloorSouthWestAreaNorth1, self.zone_TempleBottomFloorDeathAltar })
  self.zonereq_inBottomGeneral = ZoneRequirement:new(self.zone_TempleBottomFloor)

  self.zonereq_inMiddleRope = ZoneRequirement:new(self.zone_TempleMiddleFloorRope)
  self.zonereq_inMiddleSquare = ZoneRequirement:new(self.zone_TempleMiddleFloorSquare)
  self.zonereq_inMiddleWallSupports = ZoneRequirement:new(self.zone_TempleMiddleFloorAfterWallSupports)
  self.zonereq_inMiddleChest1 = ZoneRequirement:new(self.zone_TempleMiddleFloorChest1Area)
  self.zonereq_inMiddleChest2 = ZoneRequirement:new(self.zone_TempleMiddleFloorChest2Area)
  self.zonereq_inMiddleGeneral = ZoneRequirement:new(self.zone_TempleMiddleFloor)

  self.zonereq_inTopNorth = ZoneRequirement:new(self.zone_TempleTopFloorNorth)
  self.zonereq_inTopSouth = ZoneRequirement:new(self.zone_TempleTopFloorSouth)
  self.zonereq_inTopWest = ZoneRequirement:new({ self.zone_TempleTopFloorWest1, self.zone_TempleTopFloorWest2 })
  self.zonereq_inTopCrystal = ZoneRequirement:new(self.zone_TempleTopFloor)

  self.zonereq_inTemple = ZoneRequirement:new({ self.zone_TempleBottomFloor, self.zone_TempleMiddleFloor, self.zone_TempleTopFloor })
  self.zonereq_inTunnel = ZoneRequirement:new({ self.zone_Tunnel1, self.zone_Tunnel2 })
  self.zonereq_inHeadMournerRoom = ZoneRequirement:new(self.zone_MournerHQHeadMournerRoom)
  self.zonereq_inBasementGeneral = Logic.AND(ZoneRequirement:new(self.zone_MournerHQBasement), Logic.NOT(self.zonereq_inHeadMournerRoom))
  self.zonereq_inHQGround2 = Logic.OR(
    ZoneRequirement:new(self.zone_MournerHQBottomFloorRoom2),
    Logic.AND(ZoneRequirement:new(self.zone_MournerHQBottomFloorRoom1), Logic.NOT(self.locreq_MournerHQInnerDoorClosed))
  )
  self.zonereq_inHQGround1 = Logic.AND(ZoneRequirement:new(self.zone_MournerHQBottomFloorRoom1), self.locreq_MournerHQInnerDoorClosed)
  self.zonereq_inHQUpper = ZoneRequirement:new(self.zone_MournerHQTopFloor)
  self.zonereq_inHQGarden = ZoneRequirement:new(self.zone_MournerHQBackGarden)

  -- Set up pillar inventory tracker, dwarf items tracker, and puzzle logic
  InventoryTracker.setup(self)
  InventoryTracker.setupDwarfRequirements(self)
  PuzzleLogic.setup(self)
end

-- Set up the existing quest-state priority order and conditional steps.
function MourningsEndPartII:setupSteps()
  Navigation.setup(self)

  self.mainstep_StartingOut1 = ConditionalStep:new(self, self.reach_GetKeyHeadMourner)
    :addStep(Logic.NOT(self.varreq_ArianwynInformed), self.step_InformArianwyn)
    :addStep(Logic.NOT(self.wornreq_MournerOutfitCondensed), self.step_EquipMournerOutfit)
    :addStep(Logic.NOT(Logic.OR(self.zonereq_inBasementGeneral, self.zonereq_inHeadMournerRoom)), self.reach_EnterMournerHQBasement)

  self.mainstep_StartingOut2 = self.reach_WatchCutscene

  self.mainstep_StartingOut3 = ConditionalStep:new(self, self.step_GiveEluned)
    :addStep(Logic.NOT(self.objreq_BlackenedCrystal), self.reach_GetBlackenedCrystal)
    :addStep(Logic.NOT(self.varreq_ElunedVisible), self.step_GoToArianwyn1)

  self.mainstep_StartingOut4 = self.step_TalkToEluned

  self.mainstep_Puzzles = ConditionalStep
    :new(self, self.reach_PowerSafeguards)
    :addStep(Logic.NOT(self.varreq_ArianwynTold), self.step_TalkToArianwyn)
    -- Puzzle 1
    :addStep(self.puzzle1.CollectorNeedsPulling, self.reach_PullCrystalPuzzle1)
    :addStep(self.puzzle1.CollectorNeedsCollecting, self.reach_CollectCrystalPuzzle1)
    :addStep(needsCompleting(self.puzzle1.step1), self.reach_AddMirrorPuzzle1Step1)
    :addStep(needsCompleting(self.puzzle1.step2), self.reach_AddMirrorPuzzle1Step2)
    :addStep(needsCompleting(self.puzzle1.step3), self.reach_AddMirrorPuzzle1Step3)
    :addStep(needsCompleting(self.puzzle1.step4), self.reach_AddCrystalPuzzle1Step4)
    :addStep(needsCompleting(self.puzzle1.step5), self.reach_AddMirrorPuzzle1Step5)
    :addStep(
      Logic.AND(Logic.NOT(self.puzzle1.complete), Logic.NOT(self.zonereq_inMiddleWallSupports), Logic.NOT(self.zonereq_inMiddleChest1)),
      self.reach_CrossWallSupportsPuzzle1
    )
    :addStep(Logic.AND(Logic.NOT(self.puzzle1.complete), Logic.NOT(self.zonereq_inMiddleChest1)), self.reach_EnterLightDoor1)
    :addStep(Logic.NOT(self.puzzle1.complete), self.reach_OpenChest1)
    -- Puzzle 2
    :addStep(Logic.AND(Logic.NOT(self.puzzle2.complete), self.zonereq_inMiddleChest1), self.reach_LeaveLightDoor)
    :addStep(Logic.AND(Logic.NOT(self.puzzle2.complete), self.zonereq_inMiddleWallSupports), self.reach_CrossWallSupportsPuzzle2)
    :addStep(self.puzzle2.CollectorNeedsPulling, self.reach_PullCrystalPuzzle2)
    :addStep(self.puzzle2.CollectorNeedsCollecting, self.reach_CollectCrystalPuzzle2)
    :addStep(needsRemoving(self.puzzle2.step1, self.puzzle2), self.reach_RemoveMirrorPuzzle2Step1)
    :addStep(needsRemoving(self.puzzle2.step2, self.puzzle2), self.reach_RemoveCrystalPuzzle2Step2)
    :addStep(needsRemoving(self.puzzle2.step3, self.puzzle2), self.reach_RemoveMirrorPuzzle2Step3)
    :addStep(needsCompleting(self.puzzle2.step4), self.reach_AddMirrorPuzzle2Step4)
    :addStep(needsCompleting(self.puzzle2.step5), self.reach_AddMirrorPuzzle2Step5)
    :addStep(needsCompleting(self.puzzle2.step6), self.reach_AddCrystalPuzzle2Step6)
    :addStep(needsCompleting(self.puzzle2.step7), self.reach_AddMirrorPuzzle2Step7)
    :addStep(needsCompleting(self.puzzle2.step8), self.reach_AddMirrorPuzzle2Step8)
    :addStep(needsCompleting(self.puzzle2.step9), self.reach_AddCrystalPuzzle2Step9)
    :addStep(Logic.AND(Logic.NOT(self.puzzle2.complete), Logic.NOT(self.zonereq_inMiddleChest2)), self.reach_EnterLightDoor2)
    :addStep(Logic.NOT(self.puzzle2.complete), self.reach_OpenChest2)
    -- Puzzle 3
    :addStep(self.puzzle3.CollectorNeedsPulling, self.reach_PullCrystalPuzzle3)
    :addStep(self.puzzle3.CollectorNeedsCollecting, self.reach_CollectCrystalPuzzle3)
    :addStep(needsCompleting(self.puzzle3.step1), self.reach_AddMirrorPuzzle3Step1)
    :addStep(needsCompleting(self.puzzle3.step2), self.reach_AddMirrorPuzzle3Step2)
    :addStep(needsCompleting(self.puzzle3.step3), self.reach_AddCrystalPuzzle3Step3)
    :addStep(needsCompleting(self.puzzle3.step4), self.reach_AddMirrorPuzzle3Step4)
    :addStep(needsCompleting(self.puzzle3.step5), self.reach_AddMirrorPuzzle3Step5)
    :addStep(needsRemoving(self.puzzle3.step6, self.puzzle3), self.reach_RemoveCrystalPuzzle3Step6)
    :addStep(needsCompleting(self.puzzle3.step7), self.reach_AddMirrorPuzzle3Step7)
    :addStep(needsCompleting(self.puzzle3.step8), self.reach_AddMirrorPuzzle3Step8)
    :addStep(needsCompleting(self.puzzle3.step9), self.reach_AddMirrorPuzzle3Step9)
    :addStep(Logic.AND(Logic.NOT(self.puzzle3.step10.complete), Logic.NOT(self.zonereq_inBottomNorthWest)), self.reach_EnterLightDoor3)
    :addStep(needsCompleting(self.puzzle3.step10), self.reach_RotateMirrorPuzzle3Step10)
    :addStep(
      Logic.AND(self.puzzle3.step10.complete, self.zonereq_inBottomNorthWest, Logic.NOT(self.puzzle3.complete)),
      self.reach_EnterLightDoor4
    )
    :addStep(Logic.AND(self.puzzle3.step10.complete, self.zonereq_inBottomChest3, Logic.NOT(self.puzzle3.complete)), self.reach_OpenChest3)
    -- Puzzle 4
    :addStep(self.puzzle4.CollectorNeedsPulling, self.reach_PullCrystalPuzzle4)
    :addStep(self.puzzle4.CollectorNeedsCollecting, self.reach_CollectCrystalPuzzle4)
    :addStep(needsCompleting(self.puzzle4.step1), self.reach_AddMirrorPuzzle4Step1)
    :addStep(needsCompleting(self.puzzle4.step2), self.reach_AddMirrorPuzzle4Step2)
    :addStep(
      Logic.AND(Logic.NOT(self.puzzle4.step3.complete), Logic.NOT(self.puzzle4.step4.complete)),
      self.reach_RemoveCrystalPuzzle4Step3
    )
    :addStep(needsCompleting(self.puzzle4.step4), self.reach_AddCrystalPuzzle4Step4)
    :addStep(needsCompleting(self.puzzle4.step5), self.reach_AddMirrorPuzzle4Step5)
    :addStep(needsCompleting(self.puzzle4.step6), self.reach_AddMirrorPuzzle4Step6)
    :addStep(needsCompleting(self.puzzle4.step7), self.reach_AddMirrorPuzzle4Step7)
    :addStep(needsCompleting(self.puzzle4.step8), self.reach_AddMirrorPuzzle4Step8)
    :addStep(needsCompleting(self.puzzle4.step9), self.reach_AddMirrorPuzzle4Step9)
    :addStep(needsCompleting(self.puzzle4.step10), self.reach_AddMirrorPuzzle4Step10)
    :addStep(
      Logic.AND(
        Logic.NOT(self.puzzle4.complete),
        Logic.NOT(self.zonereq_inMiddleRope),
        Logic.NOT(self.zonereq_inBottomChest4),
        Logic.NOT(self.zonereq_inBottomSouthWestNorth)
      ),
      self.reach_CrossWall
    )
    :addStep(Logic.NOT(self.varreq_RopeTied), self.reach_AttachRope)
    :addStep(
      Logic.AND(
        Logic.NOT(self.puzzle4.complete),
        self.varreq_RopeTied,
        Logic.NOT(self.zonereq_inBottomChest4),
        Logic.NOT(self.zonereq_inBottomSouthWestNorth)
      ),
      self.reach_DescendRope
    )
    :addStep(Logic.AND(Logic.NOT(self.puzzle4.complete), Logic.NOT(self.zonereq_inBottomChest4)), self.reach_EnterLightDoor5)
    :addStep(Logic.AND(Logic.NOT(self.puzzle4.complete), self.zonereq_inBottomChest4), self.reach_OpenChest4)
    -- Puzzle 5
    :addStep(self.puzzle5.CollectorNeedsPulling, self.reach_PullCrystalPuzzle5)
    :addStep(self.puzzle5.CollectorNeedsCollecting, self.reach_CollectCrystalPuzzle5)
    :addStep(needsCompleting(self.puzzle5.step1), self.reach_AddMirrorPuzzle5Step1)
    :addStep(needsCompleting(self.puzzle5.step2), self.reach_AddMirrorPuzzle5Step2)
    :addStep(needsCompleting(self.puzzle5.step3), self.reach_AddMirrorPuzzle5Step3)
    :addStep(needsCompleting(self.puzzle5.step4), self.reach_AddCrystalPuzzle5Step4)
    :addStep(needsCompleting(self.puzzle5.step5), self.reach_AddMirrorPuzzle5Step5)
    :addStep(
      Logic.AND(Logic.NOT(self.puzzle5.complete), Logic.NOT(self.zonereq_inMiddleWallSupports), Logic.NOT(self.zonereq_inMiddleChest1)),
      self.reach_CrossWallSupportsPuzzle5
    )
    :addStep(Logic.AND(Logic.NOT(self.puzzle5.complete), Logic.NOT(self.zonereq_inMiddleChest1)), self.reach_EnterLightDoor6)
    :addStep(needsCompleting(self.puzzle5.step6), self.reach_AddCrystalPuzzle5Step6)
    -- Puzzle 6
    :addStep(needsRemoving(self.puzzle6.step1, self.puzzle6), self.reach_RemoveMirrorPuzzle6Step1)
    :addStep(needsCompleting(self.puzzle6.step2), self.reach_AddMirrorPuzzle6Step2)
    :addStep(needsCompleting(self.puzzle6.step3), self.reach_AddMirrorPuzzle6Step3)
    :addStep(needsCompleting(self.puzzle6.step4), self.reach_AddCrystalPuzzle6Step4)
    :addStep(needsCompleting(self.puzzle6.step5), self.reach_AddMirrorPuzzle6Step5)
    :addStep(needsCompleting(self.puzzle6.step6), self.reach_AddMirrorPuzzle6Step6)
    :addStep(needsCompleting(self.puzzle6.step7), self.reach_AddMirrorPuzzle6Step7)
    :addStep(needsCompleting(self.puzzle6.step8), self.reach_AddMirrorPuzzle6Step8)
    :addStep(needsCompleting(self.puzzle6.step9), self.reach_AddMirrorPuzzle6Step9)
    :addStep(Logic.AND(needsCompleting(self.puzzle6.step10), Logic.NOT(self.zonereq_inBottomSouthEast)), self.reach_EnterLightDoor7)
    :addStep(needsCompleting(self.puzzle6.step10), self.reach_AddMirrorPuzzle6Step10)
    :addStep(Logic.AND(Logic.NOT(self.puzzle6.complete), Logic.NOT(self.zonereq_inBottomChest5)), self.reach_EnterLightDoor8)
    :addStep(Logic.AND(Logic.NOT(self.puzzle6.complete), self.zonereq_inBottomChest5), self.reach_OpenChest5)
    -- Puzzle 7
    :addStep(
      Logic.OR(
        self.puzzle7.CollectorNeedsPulling,
        Logic.AND(
          self.puzzle7.complete,
          self.varreq_FinalLightDoorOpen,
          Logic.NOT(self.zonereq_inBottomFinal),
          Logic.NOT(self.zonereq_inDeathAltar),
          self.zonereq_inTemple
        )
      ),
      self.reach_PullCrystalPuzzle7
    )
    :addStep(self.puzzle7.CollectorNeedsCollecting, self.reach_CollectCrystalPuzzle7)
    :addStep(needsCompleting(self.puzzle7.step1), self.reach_AddMirrorPuzzle7Step1)
    :addStep(needsCompleting(self.puzzle7.step2), self.reach_AddMirrorPuzzle7Step2)
    :addStep(needsCompleting(self.puzzle7.step3), self.reach_AddMirrorPuzzle7Step3)
    :addStep(needsCompleting(self.puzzle7.step4), self.reach_AddCrystalPuzzle7Step4)
    :addStep(needsCompleting(self.puzzle7.step5), self.reach_AddMirrorPuzzle7Step5)
    :addStep(needsCompleting(self.puzzle7.step6), self.reach_AddCrystalPuzzle7Step6)
    :addStep(needsCompleting(self.puzzle7.step7), self.reach_AddMirrorPuzzle7Step7)
    :addStep(needsCompleting(self.puzzle7.step8), self.reach_AddMirrorPuzzle7Step8)
    :addStep(needsCompleting(self.puzzle7.step9), self.reach_AddCrystalPuzzle7Step9)
    :addStep(needsCompleting(self.puzzle7.step10), self.reach_AddMirrorPuzzle7Step10)
    :addStep(needsCompleting(self.puzzle7.step11), self.reach_AddMirrorPuzzle7Step11)
    :addStep(needsCompleting(self.puzzle7.step12), self.reach_AddMirrorPuzzle7Step12)
    :addStep(needsCompleting(self.puzzle7.step13), self.reach_AddMirrorPuzzle7Step13)
    :addStep(needsCompleting(self.puzzle7.step14), self.reach_AddMirrorPuzzle7Step14)
    :addStep(needsCompleting(self.puzzle7.step15), self.reach_AddCrystalPuzzle7Step15)
    :addStep(needsCompleting(self.puzzle7.step16), self.reach_AddMirrorPuzzle7Step16)
    :addStep(needsCompleting(self.puzzle7.step17), self.reach_AddMirrorPuzzle7Step17)
    -- Powered crystal
    :addStep(
      Logic.AND(
        self.puzzle7.complete,
        Logic.NOT(self.objreq_PoweredCrystal),
        Logic.NOT(self.zonereq_inBottomFinalBetween),
        Logic.NOT(self.zonereq_inBottomDeathAltar),
        Logic.NOT(self.zonereq_inDeathAltar)
      ),
      self.reach_EnterLightDoor9
    )
    :addStep(
      Logic.AND(
        Logic.NOT(self.zonereq_inBottomDeathAltar),
        Logic.NOT(self.objreq_PoweredCrystal),
        Logic.NOT(self.varreq_FinalLightDoorOpen)
      ),
      self.reach_RotateMirrorDeathAltar1
    )
    :addStep(
      Logic.AND(self.varreq_FinalLightDoorOpen, Logic.NOT(self.objreq_DeathTalisman), Logic.NOT(self.zonereq_inBottomDeathAltar)),
      self.reach_EnterLightDoor10
    )
    :addStep(Logic.AND(self.zonereq_inBottomDeathAltar, Logic.NOT(self.objreq_DeathTalisman)), self.reach_TalkToThorgel)
    :addStep(
      Logic.AND(self.objreq_DeathTalisman, Logic.NOT(self.objreq_PoweredCrystal), Logic.NOT(self.zonereq_inDeathAltar)),
      self.reach_EnterDeathAltar
    )
    :addStep(Logic.AND(Logic.NOT(self.objreq_PoweredCrystal), self.zonereq_inDeathAltar), self.reach_UseNewlyMadeCrystal)
    :addStep(Logic.AND(self.objreq_PoweredCrystal, self.zonereq_inDeathAltar), self.reach_LeaveDeathAltar)
    :addStep(Logic.AND(self.objreq_PoweredCrystal, self.zonereq_inBottomDeathAltar), self.reach_EnterLightDoor11)
    :addStep(
      Logic.AND(self.objreq_PoweredCrystal, self.zonereq_inBottomFinalBetween, self.varreq_FinalLightDoorOpen),
      self.reach_RotateMirrorDeathAltar2
    )
    :addStep(
      Logic.AND(self.objreq_PoweredCrystal, self.zonereq_inBottomFinalBetween, Logic.NOT(self.varreq_FinalLightDoorOpen)),
      self.reach_EnterLightDoor12
    )

  self.mainstep_FinishQuest = self.step_ReturnToArianwyn
end

function MourningsEndPartII:loadSteps()
  return {
    [0] = self.mainstep_StartingOut1,
    [10] = self.mainstep_StartingOut2,
    [20] = self.mainstep_StartingOut3,
    [30] = self.mainstep_StartingOut4,
    [40] = self.mainstep_Puzzles,
    [50] = self.mainstep_FinishQuest,
  }
end

function MourningsEndPartII:getRequiredItems()
  local result = { table.unpack(self.startQuestReqs or {}) }
  for _, req in ipairs(self.objreq_DwarfItems or {}) do
    result[#result + 1] = req
  end
  for _, req in ipairs(self.req_DwarfRandomItems or {}) do
    result[#result + 1] = req
  end
  return result
end

function MourningsEndPartII:getRecommendedItems() return self.recommendedItems end

-- Keep requirements updated regardless of the active quest state.
function MourningsEndPartII:getAllRequirements()
  local requirements = QuestHelper.getAllRequirements(self)

  ---@type Requirement[]
  local extra = {
    self.wornreq_MournerOutfitOnly,
    self.objreq_NewKey,
  }
  for _, hidden in ipairs(self.dwarfHideRequirements or {}) do
    extra[#extra + 1] = hidden
  end

  -- Add reqs wheree they don't already exist
  for _, requirement in ipairs(extra) do
    if requirement then
      local exists = false

      for _, existing in ipairs(requirements) do
        if existing == requirement then
          exists = true
          break
        end
      end

      if not exists then requirements[#requirements + 1] = requirement end
    end
  end

  return requirements
end

function MourningsEndPartII:getSections()
  local outfitRequirements = { table.unpack(self.wornreq_MournerOutfitEquipped) }
  outfitRequirements[#outfitRequirements + 1] = self.wornreq_MournerOutfitOnly

  return {
    Section:new("Starting out", {
      self.step_InformArianwyn,
      self.step_EquipMournerOutfit,
      self.reach_EnterMournerHQBasement,
      self.reach_GetKeyHeadMourner,
      self.reach_WatchCutscene,
      self.reach_GetBlackenedCrystal,
      self.step_GoToArianwyn1,
      self.step_GiveEluned,
      self.step_TalkToEluned,
      self.step_TalkToArianwyn,
    }, outfitRequirements, {}),

    Section:new("Light Puzzle 1", {
      self.reach_PullCrystalPuzzle1,
      self.reach_CollectCrystalPuzzle1,
      self.reach_AddMirrorPuzzle1Step1,
      self.reach_AddMirrorPuzzle1Step2,
      self.reach_AddMirrorPuzzle1Step3,
      self.reach_AddCrystalPuzzle1Step4,
      self.reach_AddMirrorPuzzle1Step5,
      self.reach_CrossWallSupportsPuzzle1,
      self.reach_EnterLightDoor1,
      self.reach_OpenChest1,
    }, {
      self.wornreq_MournerOutfitCondensed,
      self.objreq_NewKey,
      self.objreq_Rope,
    }, {
      self.food,
    }),

    Section:new("Light Puzzle 2", {
      self.reach_LeaveLightDoor,
      self.reach_CrossWallSupportsPuzzle2,
      self.reach_PullCrystalPuzzle2,
      self.reach_CollectCrystalPuzzle2,
      self.reach_RemoveMirrorPuzzle2Step1,
      self.reach_RemoveCrystalPuzzle2Step2,
      self.reach_RemoveMirrorPuzzle2Step3,
      self.reach_AddMirrorPuzzle2Step4,
      self.reach_AddMirrorPuzzle2Step5,
      self.reach_AddCrystalPuzzle2Step6,
      self.reach_AddMirrorPuzzle2Step7,
      self.reach_AddMirrorPuzzle2Step8,
      self.reach_AddCrystalPuzzle2Step9,
      self.reach_EnterLightDoor2,
      self.reach_OpenChest2,
    }, {}, {}),

    Section:new("Light Puzzle 3", {
      self.reach_PullCrystalPuzzle3,
      self.reach_CollectCrystalPuzzle3,
      self.reach_AddMirrorPuzzle3Step1,
      self.reach_AddMirrorPuzzle3Step2,
      self.reach_AddCrystalPuzzle3Step3,
      self.reach_AddMirrorPuzzle3Step4,
      self.reach_AddMirrorPuzzle3Step5,
      self.reach_RemoveCrystalPuzzle3Step6,
      self.reach_AddMirrorPuzzle3Step7,
      self.reach_AddMirrorPuzzle3Step8,
      self.reach_AddMirrorPuzzle3Step9,
      self.reach_EnterLightDoor3,
      self.reach_RotateMirrorPuzzle3Step10,
      self.reach_EnterLightDoor4,
      self.reach_OpenChest3,
    }, {}, {}),

    Section:new("Light Puzzle 4", {
      self.reach_PullCrystalPuzzle4,
      self.reach_CollectCrystalPuzzle4,
      self.reach_AddMirrorPuzzle4Step1,
      self.reach_AddMirrorPuzzle4Step2,
      self.reach_RemoveCrystalPuzzle4Step3,
      self.reach_AddCrystalPuzzle4Step4,
      self.reach_AddMirrorPuzzle4Step5,
      self.reach_AddMirrorPuzzle4Step6,
      self.reach_AddMirrorPuzzle4Step7,
      self.reach_AddMirrorPuzzle4Step8,
      self.reach_AddMirrorPuzzle4Step9,
      self.reach_AddMirrorPuzzle4Step10,
      self.reach_CrossWall,
      self.reach_AttachRope,
      self.reach_DescendRope,
      self.reach_EnterLightDoor5,
      self.reach_OpenChest4,
    }, {
      self.objreq_Rope,
    }, {}),

    Section:new("Light Puzzle 5", {
      self.reach_PullCrystalPuzzle5,
      self.reach_CollectCrystalPuzzle5,
      self.reach_AddMirrorPuzzle5Step1,
      self.reach_AddMirrorPuzzle5Step2,
      self.reach_AddMirrorPuzzle5Step3,
      self.reach_AddCrystalPuzzle5Step4,
      self.reach_AddMirrorPuzzle5Step5,
      self.reach_CrossWallSupportsPuzzle5,
      self.reach_EnterLightDoor6,
      self.reach_AddCrystalPuzzle5Step6,
    }, {}, {}),

    Section:new("Light Puzzle 6", {
      self.reach_RemoveMirrorPuzzle6Step1,
      self.reach_AddMirrorPuzzle6Step2,
      self.reach_AddMirrorPuzzle6Step3,
      self.reach_AddCrystalPuzzle6Step4,
      self.reach_AddMirrorPuzzle6Step5,
      self.reach_AddMirrorPuzzle6Step6,
      self.reach_AddMirrorPuzzle6Step7,
      self.reach_AddMirrorPuzzle6Step8,
      self.reach_AddMirrorPuzzle6Step9,
      self.reach_EnterLightDoor7,
      self.reach_AddMirrorPuzzle6Step10,
      self.reach_EnterLightDoor8,
      self.reach_OpenChest5,
    }, {}, {}),

    Section:new("Light Puzzle 7", {
      self.reach_PullCrystalPuzzle7,
      self.reach_CollectCrystalPuzzle7,
      self.reach_AddMirrorPuzzle7Step1,
      self.reach_AddMirrorPuzzle7Step2,
      self.reach_AddMirrorPuzzle7Step3,
      self.reach_AddCrystalPuzzle7Step4,
      self.reach_AddMirrorPuzzle7Step5,
      self.reach_AddCrystalPuzzle7Step6,
      self.reach_AddMirrorPuzzle7Step7,
      self.reach_AddMirrorPuzzle7Step8,
      self.reach_AddCrystalPuzzle7Step9,
      self.reach_AddMirrorPuzzle7Step10,
      self.reach_AddMirrorPuzzle7Step11,
      self.reach_AddMirrorPuzzle7Step12,
      self.reach_AddMirrorPuzzle7Step13,
      self.reach_AddMirrorPuzzle7Step14,
      self.reach_AddCrystalPuzzle7Step15,
      self.reach_AddMirrorPuzzle7Step16,
      self.reach_AddMirrorPuzzle7Step17,
      self.reach_EnterLightDoor9,
      self.reach_RotateMirrorDeathAltar1,
      self.reach_EnterLightDoor10,
    }, {}, {}),

    Section:new(
      "Acquiring a death talisman",
      {
        self.reach_TalkToThorgel,
        self.reach_EnterDeathAltar,
        self.reach_UseNewlyMadeCrystal,
        self.reach_LeaveDeathAltar,
      },
      (function()
        local reqs = { self.req_DeathTalismanOrDwarf, self.objreq_NewlyMadeCrystal }
        for _, req in ipairs(self.objreq_DwarfItems or {}) do
          reqs[#reqs + 1] = req
        end
        for _, req in ipairs(self.req_DwarfRandomItems or {}) do
          reqs[#reqs + 1] = req
        end
        return reqs
      end)(),
      {}
    ),

    Section:new("Powering the safeguards", {
      self.reach_EnterLightDoor11,
      self.reach_RotateMirrorDeathAltar2,
      self.reach_EnterLightDoor12,
      self.reach_PowerSafeguards,
      self.step_ReturnToArianwyn,
    }, {}, {}),
  }
end

function MourningsEndPartII:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.AGILITY, 20000),
    Reward:item("Crystal trinket", 1),
    Reward:new("Access to the Death altar"),
    Reward:new("Access to dark beasts (unlocked during the quest)"),
  }
end

function MourningsEndPartII:stop()
  InventoryTracker.shutdown()
  return QuestHelper.stop(self)
end

-- CReset inventory tracker when quest resets (for dev only)
function MourningsEndPartII:reconcileSave(value)
  QuestHelper.reconcileSave(self, value)
  if value == 0 then InventoryTracker.reset() end
end

return MourningsEndPartII
