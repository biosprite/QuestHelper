local CheckRequirement = require("quests/mournings-end-part-ii/check-requirement")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local Data = require("quests/mournings-end-part-ii/data")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local PuzzleLogic = require("quests/mournings-end-part-ii/puzzle-logic")
local RoomNetwork = require("quests/shared/room-network")
local RoomRouteStep = require("quests/shared/room-route-step")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")

---@class ME2Pillar
---@field id integer   Object id of the pillar
---@field loc CoordGrid

---@class ME2PuzzleStep
---@field puzzle integer         Puzzle number (1-7)
---@field step integer           Index of the step within the puzzle
---@field type string            Key into PuzzleLogic.puzzleItems ("mirror", "yellow crystal", ...)
---@field pillar ME2Pillar
---@field position string        Human-readable pillar location
---@field rotate string          Human-readable rotation guidance (may be "")
---@field nearPillar Requirement Player is within 2 tiles of the pillar
---@field hasReqObject Requirement Pillar holds the required item (or puzzle complete)
---@field complete Requirement   Step is fully done (item placed + configured, or puzzle complete)

---@alias ME2PillarAction "add"|"rotate"|"remove"

local Navigation = {}
local wp = Coords.worldPoint

-- mournerOutfitStep - reusable step for ensuring player has full mourner outfit on
local function mournerOutfitStep(self)
  local step = Step:new(self, "Equip your full mourner outfit and remove all other equipment.")
  step:addRequirements(table.unpack(self.wornreq_MournerOutfitEquipped))
  step:addRequirements(self.wornreq_MournerOutfitOnly)
  return step
end

-- Applies the settings shared by every pillar step.
---@param step LocStep
---@return LocStep
local function applyPillarDefaults(step)
  step:setHeightOffset(10)
  step:allowMultipleHighlights(false)
  step:setMaxDistance(60)
  step:addDialogComponents(id.Component.LIGHTTEMPLE_PILLER__MIRROR_ROTATE)
  return step
end

-- Turn the corner mirror at a light door, then pass through
---@param self MourningsEndPartII
---@param direction "east"|"south"
---@param door ME2Pillar
---@return ConditionalStep
local function rotateThroughDoor(self, direction, door)
  local rotate = LocStep:parent(
    self,
    "Rotate the mirror in the pillar so the light shines " .. direction .. ".",
    Data.loc_Pillar1_1.id,
    Data.loc_Pillar1_1.loc
  ):addDialogStep("Rotate")
  applyPillarDefaults(rotate)

  local pass = LocStep:new(self, "Pass-through the " .. direction .. "ern light door.", door.id, door.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(100)

  local lit = VarRequirement:new("MOURNING_LIGHT_TEMPLE_1_1_" .. direction:upper(), 0, "~=")
  return ConditionalStep:new(self, rotate):addStep(lit, pass)
end

-- pillarStep allows pillar interaction steps to be created more easily.
-- For mirrors, "add" returns a ConditionalStep: placing phase (inventory highlight + icon)
-- until the mirror is on the pillar, then a rotating phase (no icon).
---@param self MourningsEndPartII
---@param puzzleStep ME2PuzzleStep
---@param action ME2PillarAction
---@return LocStep|ConditionalStep
local function pillarStep(self, puzzleStep, action)
  ---@type ME2PuzzleRequirement
  local definition = PuzzleLogic.puzzleItems[puzzleStep.type]
  local prefix = "Pillar " .. puzzleStep.step .. ": "

  ---@param text string
  ---@return LocStep
  local function newPillarStep(text) return LocStep:parent(self, text, puzzleStep.pillar.id, puzzleStep.pillar.loc) end

  local itemText = puzzleStep.type == "mirror" and "a hand mirror" or "the " .. definition.name:lower()

  if action == "rotate" then
    local step = newPillarStep(prefix .. "Rotate the mirror in " .. puzzleStep.position .. " " .. puzzleStep.rotate)
    step:addDialogStepWithExclusion("Rotate", Logic.OR(Logic.NOT(puzzleStep.nearPillar), puzzleStep.complete))
    return applyPillarDefaults(step)
  end

  if action == "remove" then
    local step = newPillarStep(prefix .. "Remove " .. itemText .. " from " .. puzzleStep.position .. ".")
    step:addDialogStepWithExclusion("Take", Logic.OR(Logic.NOT(puzzleStep.nearPillar), puzzleStep.complete))
    return applyPillarDefaults(step)
  end

  -- action == "add"
  if puzzleStep.type == "mirror" then
    -- Phase 1: place the mirror
    local placeStep = newPillarStep(prefix .. "Use " .. itemText .. " on " .. puzzleStep.position .. ".")
    placeStep:addDialogStepWithExclusion("Take the crystal", Logic.OR(Logic.NOT(puzzleStep.nearPillar), puzzleStep.complete))
    placeStep:addRequirements(self[definition.requirement]:copy():setHighlightInInventory(true))
    placeStep:addIcon(definition.id)

    -- Phase 2: the mirror is on the pillar
    local rotateStep = newPillarStep(prefix .. "Rotate the mirror in " .. puzzleStep.position .. " " .. puzzleStep.rotate)
    rotateStep:addDialogStepWithExclusion("Rotate", Logic.OR(Logic.NOT(puzzleStep.nearPillar), puzzleStep.complete))

    applyPillarDefaults(placeStep)
    applyPillarDefaults(rotateStep)

    -- hasReqObject = "mirror is on this pillar (or puzzle complete)"
    return ConditionalStep:new(self, placeStep):addStep(puzzleStep.hasReqObject, rotateStep)
  end

  -- Crystals: placement only
  local step = newPillarStep(prefix .. "Use " .. itemText .. " on " .. puzzleStep.position .. ".")
  step:addDialogStepWithExclusion("Take the mirror", Logic.OR(Logic.NOT(puzzleStep.nearPillar), puzzleStep.complete))
  step:addRequirements(self[definition.requirement]:copy():setHighlightInInventory(true))
  step:addIcon(definition.id)
  return applyPillarDefaults(step)
end

function Navigation.setup(quest)
  ---@class MourningsEndPartII
  local self = quest
  -- No navigation (outside of Mourner HQ / Temple)
  self.step_InformArianwyn =
    NpcStep:new(self, "Inform Arianwyn in Lletya about findings from Mourning's End Part I.", Data.npc_Arianwyn.id, Data.npc_Arianwyn.loc)
  self.step_EquipMournerOutfit = mournerOutfitStep(self)
  self.step_GoToArianwyn1 = NpcStep:new(self, "Return and talk to Arianwyn in Lletya.", Data.npc_Arianwyn.id, Data.npc_Arianwyn.loc)
  self.step_GiveEluned = NpcStep:new(
    self,
    "Use the blackened crystal on Eluned in Lletya.",
    Data.npc_Eluned.id,
    Data.npc_Eluned.loc,
    self.objreq_BlackenedCrystal:copy():setHighlightInInventory(true)
  ):addIcon(Data.obj_BlackenedCrystal)
  self.step_TalkToEluned = NpcStep:new(self, "Talk to Eluned in Lletya.", Data.npc_Eluned.id, Data.npc_Eluned.loc)
  self.step_TalkToArianwyn = NpcStep:new(self, "Talk to Arianwyn in Lletya.", Data.npc_Arianwyn.id, Data.npc_Arianwyn.loc)
  self.step_Final =
    LocStep:new(self, "Final step.", Data.loc_Chest3.id, Data.loc_Chest3.loc):allowMultipleHighlights(false):setHeightOffset(100)

  self.roomNetwork = RoomNetwork:new()
  local network = self.roomNetwork

  network:addRoom("tunnel", self.zonereq_inTunnel)
  network:addRoom("basement-head-mourner", self.zonereq_inHeadMournerRoom)
  network:addRoom("basement-general", self.zonereq_inBasementGeneral)
  network:addRoom("hq-ground-2", self.zonereq_inHQGround2)
  network:addRoom("hq-ground-1", self.zonereq_inHQGround1)
  network:addRoom("hq-upper", self.zonereq_inHQUpper)
  network:addRoom("hq-garden", self.zonereq_inHQGarden)

  network:addRoom("bottom-death-altar", self.zonereq_inBottomDeathAltar)
  network:addRoom("bottom-final-between", self.zonereq_inBottomFinalBetween)
  network:addRoom("bottom-final-stairs", self.zonereq_inBottomFinalStairs)
  network:addRoom("bottom-south-east", self.zonereq_inBottomSouthEast)
  network:addRoom("bottom-south-east-north", self.zonereq_inBottomChest5)
  network:addRoom("bottom-north-west", self.zonereq_inBottomNorthWest)
  network:addRoom("bottom-north-west-south", self.zonereq_inBottomChest3)
  network:addRoom("bottom-south-west", self.zonereq_inBottomChest4)
  network:addRoom("bottom-south-west-north", self.zonereq_inBottomSouthWestNorth)
  network:addRoom("bottom-general", self.zonereq_inBottomGeneral)

  network:addRoom("middle-rope", self.zonereq_inMiddleRope)
  network:addRoom("middle-square", self.zonereq_inMiddleSquare)
  network:addRoom("middle-wall-supports", self.zonereq_inMiddleWallSupports)
  network:addRoom("middle-chest1", self.zonereq_inMiddleChest1)
  network:addRoom("middle-chest2", self.zonereq_inMiddleChest2)
  network:addRoom("middle-general", self.zonereq_inMiddleGeneral)

  network:addRoom("top-north", self.zonereq_inTopNorth)
  network:addRoom("top-south", self.zonereq_inTopSouth)
  network:addRoom("top-west", self.zonereq_inTopWest)
  network:addRoom("top-crystal", self.zonereq_inTopCrystal)

  network:addRoom("death-altar", self.zonereq_inDeathAltar)

  local mappedRoomCount = #network.rooms
  self.zonereq_HQOutside = CheckRequirement:new("Outside the mapped self areas", function()
    if not Player.IsAvailable() or not Player.GetEntity() or not Player.GetEntity().coordGrid then return false end
    for index = 1, mappedRoomCount do
      if network.rooms[index].location:check() then return false end
    end
    return true
  end)
  network:addRoom("hq-outside", self.zonereq_HQOutside)

  -- All ways to move between the given two locations
  self.nav_Bottom_GeneralToMiddle_General =
    LocStep:new(self, "Go upstairs to the middle floor.", Data.loc_MainStairsBottom.id, Data.loc_MainStairsBottom.loc)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Bottom_GeneralToBottom_North_West = LocStep:new(
    self,
    "Go to the north-west corner and pass-through the light door.",
    Data.loc_LightDoorFloor0NWEast.id,
    Data.loc_LightDoorFloor0NWEast.loc
  )
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(100)
  self.nav_Bottom_GeneralToBottom_South_East =
    LocStep:new(self, "Pass-through light door in the south-east.", Data.loc_LightDoorFloor0SEWest.id, Data.loc_LightDoorFloor0SEWest.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Bottom_North_WestToBottom_General = rotateThroughDoor(self, "east", Data.loc_LightDoorFloor0NWEast)
  self.nav_Bottom_North_WestToBottom_North_West_South = rotateThroughDoor(self, "south", Data.loc_LightDoorFloor0NWSouth)
  self.nav_Bottom_North_West_SouthToBottom_North_West =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor0NWSouth.id, Data.loc_LightDoorFloor0NWSouth.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Bottom_South_EastToBottom_General =
    LocStep:new(self, "Pass-through the western light door.", Data.loc_LightDoorFloor0SEWest.id, Data.loc_LightDoorFloor0SEWest.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Bottom_South_EastToBottom_South_East_North =
    LocStep:new(self, "Pass-through the northern light door.", Data.loc_LightDoorFloor0SENorth.id, Data.loc_LightDoorFloor0SENorth.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Bottom_South_East_NorthToBottom_South_East =
    LocStep:new(self, "Pass-through the southern light door.", Data.loc_LightDoorFloor0SENorth.id, Data.loc_LightDoorFloor0SENorth.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Bottom_South_West_NorthToBottom_South_West =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor0SWNorth.id, Data.loc_LightDoorFloor0SWNorth.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Bottom_South_West_NorthToMiddle_Rope = LocStep:new(self, "Climb up the rope.", Data.loc_Rope.id, Data.loc_Rope.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Bottom_South_WestToBottom_South_West_North =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor0SWNorth.id, Data.loc_LightDoorFloor0SWNorth.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Middle_GeneralToBottom_General =
    LocStep:new(self, "Use the stairs to go to the bottom floor.", Data.loc_MainStairsMiddle.id, Data.loc_MainStairsMiddle.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_GeneralToMiddle_Rope = LocStep:new(self, "Cross over the low wall.", Data.loc_LowWall.id, Data.loc_LowWall.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Middle_GeneralToTop_South =
    LocStep
      :new(self, "Use the ladder on the south wall to go to the top floor.", Data.loc_SouthLadderMiddle.id, Data.loc_SouthLadderMiddle.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_GeneralToTop_North =
    LocStep
      :new(self, "Use the ladder on the north wall to go to the top floor.", Data.loc_NorthLadderMiddle.id, Data.loc_NorthLadderMiddle.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_GeneralToMiddle_Wall_Supports =
    LocStep:new(self, "Cross the wall supports.", Data.loc_WallSupport1.id, Data.loc_WallSupport1.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_GeneralToMiddle_Chest2 =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor1NEWest.id, Data.loc_LightDoorFloor1NEWest.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Middle_RopeToMiddle_General = LocStep:new(self, "Cross over the low wall.", Data.loc_LowWall.id, Data.loc_LowWall.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Middle_RopeToBottom_South_West_North = LocStep:new(self, "Climb down the rope.", Data.loc_RopeRock.id, Data.loc_RopeRock.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Middle_Wall_SupportsToMiddle_General =
    LocStep:new(self, "Cross the wall supports.", Data.loc_WallSupport2.id, Data.loc_WallSupport2.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_Wall_SupportsToMiddle_Chest1 =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor1SEWest.id, Data.loc_LightDoorFloor1SEWest.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
      :setHeightOffset(100)
  self.nav_Middle_Chest1ToMiddle_Wall_Supports =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor1SEWest.id, Data.loc_LightDoorFloor1SEWest.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Middle_Chest2ToMiddle_General =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor1NEWest.id, Data.loc_LightDoorFloor1NEWest.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(100)
  self.nav_Top_SouthToMiddle_General =
    LocStep
      :new(self, "Use the ladder on the south wall to go to the middle floor.", Data.loc_SouthLadderTop.id, Data.loc_SouthLadderTop.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Top_SouthToMiddle_Square = LocStep:new(self, "Go down the stairs.", Data.loc_SouthStairsTop.id, Data.loc_SouthStairsTop.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Top_SouthToTop_West = LocStep:parent(self, "Go to the far west passageway.", Data.loc_Pillar3_8.id, Data.loc_Pillar3_8.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Top_NorthToMiddle_General =
    LocStep:new(self, "Go down the ladder on the north wall.", Data.loc_NorthLadderTop.id, Data.loc_NorthLadderTop.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_SquareToTop_South =
    LocStep:new(self, "Go up the southern stairs.", Data.loc_SouthStairsMiddle.id, Data.loc_SouthStairsMiddle.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_SquareToTop_Crystal =
    LocStep:new(self, "Go up the northern stairs.", Data.loc_NorthStairsMiddle.id, Data.loc_NorthStairsMiddle.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Middle_SquareToBottom_Final_Stairs =
    LocStep:new(self, "Go down the western stairs.", Data.loc_WestStairsMiddle.id, Data.loc_WestStairsMiddle.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Top_CrystalToMiddle_Square = LocStep:new(self, "Go down the stairs.", Data.loc_NorthStairsTop.id, Data.loc_NorthStairsTop.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Top_CrystalToTop_West = LocStep:parent(self, "Go to the far west passageway.", Data.loc_Pillar3_8.id, Data.loc_Pillar3_8.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Top_WestToTop_South = LocStep:new(self, "Go east towards the stairs.", Data.loc_SouthStairsTop.id, Data.loc_SouthStairsTop.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Top_WestToTop_Crystal = LocStep:new(self, "Go east towards the stairs.", Data.loc_NorthStairsTop.id, Data.loc_NorthStairsTop.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Bottom_Final_StairsToMiddle_Square =
    LocStep:new(self, "Go upstairs to the middle floor.", Data.loc_FinalStairsBottom.id, Data.loc_FinalStairsBottom.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Bottom_Final_StairsToBottom_Final_Between =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor0BottomStairs.id, Data.loc_LightDoorFloor0BottomStairs.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Bottom_Final_BetweenToBottom_Final_Stairs =
    LocStep
      :new(self, "Pass-through the eastern light door.", Data.loc_LightDoorFloor0BottomStairs.id, Data.loc_LightDoorFloor0BottomStairs.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Bottom_Final_BetweenToBottom_Death_Altar =
    LocStep:new(self, "Pass through the light door.", Data.loc_LightDoorFinal.id, Data.loc_LightDoorFinal.loc[2])
      :addCoords(Data.loc_LightDoorFinal.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Bottom_Death_AltarToBottom_Final_Between =
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFinal.id, Data.loc_LightDoorFinal.loc[2])
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Bottom_Death_AltarToDeath_Altar = LocStep:new(self, "Enter the death altar.", Data.loc_DeathRuins.id, Data.loc_DeathRuins.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Death_AltarToBottom_Death_Altar = LocStep
    :new(self, "Leave the death altar.", Data.loc_DeathAltarExit.id, Data.loc_DeathAltarExit.lo)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Hq_OutsideToHq_Ground_1 = LocStep:new(
    self,
    "Enter the Mourner Headquarters in the north-east of West Ardougne.",
    Data.loc_MournerHQFrontDoor.id,
    Data.loc_MournerHQFrontDoor.loc
  )
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Hq_GardenToHq_Ground_1 = LocStep:new(self, "Enter the building.", Data.loc_MournerHQBackDoor.id, Data.loc_MournerHQBackDoor.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_Hq_UpperToHq_Ground_1 =
    LocStep:new(self, "Go downstairs in the Mourner HQ.", Data.loc_MournerHQStairsTop.id, Data.loc_MournerHQStairsTop.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Hq_Ground_1ToHq_Ground_2 =
    LocStep:new(self, "Go through to the next room.", Data.loc_MournerHQInnerDoorClosed.id, Data.loc_MournerHQInnerDoorClosed.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_Hq_Ground_2ToBasement =
    LocStep
      :new(self, "Go down the trapdoor in the north-west of the building.", Data.loc_MournerHQTrapdoor.id, Data.loc_MournerHQTrapdoor.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)
  self.nav_BasementToTunnel = LocStep
    :new(self, "Go through the door to the tunnels.", Data.loc_MournerHQKeyDoor.id, Data.loc_MournerHQKeyDoor.loc)
    :allowMultipleHighlights(false)
    :setMaxDistance(60)
    :setHeightOffset(0)
  self.nav_TunnelToBottom_General =
    LocStep:new(self, "Continue west to the Temple of Light.", Data.loc_MainStairsBottom.id, Data.loc_MainStairsBottom.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0)

  -- Below step snavigate Head Mourner room - triggers you to get a newk key if ever you don't have one after starting self
  self.nav_OpenHeadMournerDoor = LocStep:new(
    self,
    "Open the door of the Head Mourner's room.",
    Data.loc_MournerHQHeadMournerDoorClosed.id,
    Data.loc_MournerHQHeadMournerDoorClosed.loc
  ):setHeightOffset(0)

  self.nav_GetNewKey = LocStep:new(self, "Search the desk to retrieve the new key.", Data.loc_NewKeyDesk.id, Data.loc_NewKeyDesk.loc)
    :setHeightOffset(0)
    :addDialogStep("Take a new key.")

  local speakToHeadMourner =
    NpcStep
      :new(self, "Talk to the Head Mourner, accept the self, and receive the new key.", Data.npc_HeadMourner.id, Data.npc_HeadMourner.loc)
      :addDialogStep("Accept Quest")
  self.nav_EnterHeadMournerRoom = ConditionalStep:new(self, self.nav_GetNewKey)
    :addStep(self.locreq_MournerHQHeadMournerDoorClosed, self.nav_OpenHeadMournerDoor)
    :addStep(Logic.NOT(self.varreq_QuestStateStarted), speakToHeadMourner)

  self.nav_LeaveHeadMournerRoom = ConditionalStep:new(self, self.nav_BasementToTunnel)
    :addStep(Logic.NOT(self.objreq_NewKey), self.nav_GetNewKey)
    :addStep(self.locreq_MournerHQHeadMournerDoorClosed, self.nav_OpenHeadMournerDoor)

  network:connect("bottom-general", "middle-general", self.nav_Bottom_GeneralToMiddle_General)
  network:connect("bottom-general", "bottom-north-west", self.nav_Bottom_GeneralToBottom_North_West)
  network:connect("bottom-general", "bottom-south-east", self.nav_Bottom_GeneralToBottom_South_East)
  network:connect("bottom-north-west", "bottom-general", self.nav_Bottom_North_WestToBottom_General)
  network:connect("bottom-north-west", "bottom-north-west-south", self.nav_Bottom_North_WestToBottom_North_West_South)
  network:connect("bottom-north-west-south", "bottom-north-west", self.nav_Bottom_North_West_SouthToBottom_North_West)
  network:connect("bottom-south-east", "bottom-general", self.nav_Bottom_South_EastToBottom_General)
  network:connect("bottom-south-east", "bottom-south-east-north", self.nav_Bottom_South_EastToBottom_South_East_North)
  network:connect("bottom-south-east-north", "bottom-south-east", self.nav_Bottom_South_East_NorthToBottom_South_East)
  network:connect("bottom-south-west-north", "bottom-south-west", self.nav_Bottom_South_West_NorthToBottom_South_West)
  network:connect("bottom-south-west-north", "middle-rope", self.nav_Bottom_South_West_NorthToMiddle_Rope)
  network:connect("bottom-south-west", "bottom-south-west-north", self.nav_Bottom_South_WestToBottom_South_West_North)
  network:connect("middle-general", "bottom-general", self.nav_Middle_GeneralToBottom_General)
  network:connect("middle-general", "middle-rope", self.nav_Middle_GeneralToMiddle_Rope)
  network:connect("middle-general", "top-south", self.nav_Middle_GeneralToTop_South)
  network:connect("middle-general", "top-north", self.nav_Middle_GeneralToTop_North)
  network:connect("middle-general", "middle-wall-supports", self.nav_Middle_GeneralToMiddle_Wall_Supports)
  network:connect("middle-general", "middle-chest2", self.nav_Middle_GeneralToMiddle_Chest2)
  network:connect("middle-rope", "middle-general", self.nav_Middle_RopeToMiddle_General)
  network:connect("middle-rope", "bottom-south-west-north", self.nav_Middle_RopeToBottom_South_West_North)
  network:connect("middle-wall-supports", "middle-general", self.nav_Middle_Wall_SupportsToMiddle_General)
  network:connect("middle-wall-supports", "middle-chest1", self.nav_Middle_Wall_SupportsToMiddle_Chest1)
  network:connect("middle-chest1", "middle-wall-supports", self.nav_Middle_Chest1ToMiddle_Wall_Supports)
  network:connect("middle-chest2", "middle-general", self.nav_Middle_Chest2ToMiddle_General)
  network:connect("top-south", "middle-general", self.nav_Top_SouthToMiddle_General)
  network:connect("top-south", "middle-square", self.nav_Top_SouthToMiddle_Square)
  network:connect("top-south", "top-west", self.nav_Top_SouthToTop_West)
  network:connect("top-north", "middle-general", self.nav_Top_NorthToMiddle_General)
  network:connect("middle-square", "top-south", self.nav_Middle_SquareToTop_South)
  network:connect("middle-square", "top-crystal", self.nav_Middle_SquareToTop_Crystal)
  network:connect("middle-square", "bottom-final-stairs", self.nav_Middle_SquareToBottom_Final_Stairs)
  network:connect("top-crystal", "middle-square", self.nav_Top_CrystalToMiddle_Square)
  network:connect("top-crystal", "top-west", self.nav_Top_CrystalToTop_West)
  network:connect("top-west", "top-south", self.nav_Top_WestToTop_South)
  network:connect("top-west", "top-crystal", self.nav_Top_WestToTop_Crystal)
  network:connect("bottom-final-stairs", "middle-square", self.nav_Bottom_Final_StairsToMiddle_Square)
  network:connect("bottom-final-stairs", "bottom-final-between", self.nav_Bottom_Final_StairsToBottom_Final_Between)
  network:connect("bottom-final-between", "bottom-final-stairs", self.nav_Bottom_Final_BetweenToBottom_Final_Stairs)
  network:connect("bottom-final-between", "bottom-death-altar", self.nav_Bottom_Final_BetweenToBottom_Death_Altar)
  network:connect("bottom-death-altar", "bottom-final-between", self.nav_Bottom_Death_AltarToBottom_Final_Between)
  network:connect("death-altar", "bottom-death-altar", self.nav_Death_AltarToBottom_Death_Altar)
  network:connect("bottom-death-altar", "death-altar", self.nav_Bottom_Death_AltarToDeath_Altar)
  network:connect("hq-outside", "hq-ground-1", self.nav_Hq_OutsideToHq_Ground_1)
  network:connect("hq-garden", "hq-ground-1", self.nav_Hq_GardenToHq_Ground_1)
  network:connect("hq-upper", "hq-ground-1", self.nav_Hq_UpperToHq_Ground_1)
  network:connect("hq-ground-1", "hq-ground-2", self.nav_Hq_Ground_1ToHq_Ground_2)
  network:connect("hq-ground-2", "basement-general", self.nav_Hq_Ground_2ToBasement)
  network:connect("basement-general", "basement-head-mourner", self.nav_EnterHeadMournerRoom)
  network:connect("basement-head-mourner", "basement-general", self.nav_LeaveHeadMournerRoom)
  network:connect("basement-general", "tunnel", self.nav_BasementToTunnel)
  network:connect("tunnel", "bottom-general", self.nav_TunnelToBottom_General)

  -- Fallbacks
  self.backToHQBasement = DetailedStep:new(self, "Return to the main basement of Mourner Headquarters.", Data.loc_MournerHQKeyDoor.loc)
  self.backToHeadMournerRoom = DetailedStep:new(self, "Return to the Head Mourner's room in the basement.", Data.npc_HeadMourner.loc)
  self.backToTunnel = DetailedStep:new(self, "Return to the tunnel leading to the Temple of Light.", wp(1935, 4641, 0))
  self.backToTopCrystal = DetailedStep:new(self, "Return to the northern top floor of the Temple of Light.", Data.loc_BlackCrystal.loc)
  self.backToMiddleGeneral = DetailedStep:new(self, "Return to the middle floor of the Temple of Light.", Data.loc_Lever.loc)
  self.backToMiddleWallSupports = DetailedStep:new(self, "Return to the wall supports on the middle floor.", Data.loc_WallSupport2.loc)
  self.backToMiddleChest1 = DetailedStep:new(self, "Return to the south-east light door room on the middle floor.", Data.loc_Chest1.loc)
  self.backToMiddleChest2 = DetailedStep:new(self, "Return to the north-east light door room on the middle floor.", Data.loc_Chest2.loc)
  self.backToBottomFinalStairs =
    DetailedStep:new(self, "Return to the bottom floor of the Temple of Light via the central stairs.", Data.loc_WestStairsMiddle.loc)
  self.backToBottomGeneral = DetailedStep:new(self, "Return to the bottom floor of the Temple of Light.", Data.loc_MainStairsBottom.loc)
  self.backToBottomNorthWest = DetailedStep:new(self, "Return to the north-west corner of the bottom floor.", Data.loc_Pillar1_1.loc)
  self.backToBottomNorthWestSouth = DetailedStep:new(self, "Return to the lower north-west chest area.", Data.loc_Chest3.loc)
  self.backToMiddleRope = DetailedStep:new(self, "Return to the rope rock on the middle floor.", Data.loc_RopeRock.loc)
  self.backToBottomSouthWestNorth = DetailedStep:new(
    self,
    "Return to the south-west area on the bottom floor by descending the rope on the middle floor.",
    Data.loc_RopeRock.loc
  )
  self.backToBottomSouthWest =
    DetailedStep:new(self, "Return to the south-west chest area on the bottom floor.", Data.loc_LightDoorFloor0SWNorth.loc)
  self.backToBottomSouthEast =
    DetailedStep:new(self, "Return to the south-east light door room area on the bottom floor.", Data.loc_LightDoorFloor0SEWest.loc)
  self.backToBottomSouthEastNorth = DetailedStep:new(
    self,
    "Return to the area north of the south-east light door room on the bottom floor.",
    Data.loc_LightDoorFloor0SENorth.loc
  )
  self.backToBottomFinalBetween =
    DetailedStep:new(self, "Return to the area before the light door to the death altar.", Data.loc_PillarFinal.loc)
  self.backToBottomDeathAltar = DetailedStep:new(self, "Return to the death altar ruins.", Data.loc_LightDoorFinal.loc[2])
  self.backToDeathAltar = DetailedStep:new(self, "Return to the death altar.", Data.loc_DeathRuins.loc)
  self.backToTopNorth = DetailedStep:new(self, "Return to the north section of the top floor.", Data.loc_Pillar3_3.loc)
  self.backToTopWest = DetailedStep:new(self, "Return to the west passageway on the top floor.", Data.loc_Pillar3_8.loc)
  self.backToTopSouth = DetailedStep:new(self, "Return to the south section of the top floor.", Data.loc_Pillar3_15.loc)

  self.reach_EnterMournerHQBasement = RoomRouteStep:new(
    self,
    network,
    "basement-general",
    LocStep:new(
      self,
      "Enter the Mourner Headquarters basement in the north-east of West Ardougne.",
      Data.loc_MournerHQFrontDoor.id,
      Data.loc_MournerHQFrontDoor.loc
    ):allowMultipleHighlights(false),
    self.backToHQBasement
  )
  self.reach_GetKeyHeadMourner = RoomRouteStep:new(self, network, "basement-head-mourner", speakToHeadMourner, self.backToHeadMournerRoom)

  local watchCutsceneStep = LocStep:new(self, "Go to the Temple of Light and watch the cutscene.", 0, wp(1935, 4641, 0))
  local tunnelRoute = RoomRouteStep:new(self, network, "tunnel", watchCutsceneStep, self.backToTunnel)
  local recoverKeyRoute = RoomRouteStep:new(self, network, "basement-head-mourner", self.nav_GetNewKey, self.backToHeadMournerRoom)

  -- Check whether the "Take all the items" dialogue option is visible.
  local takeAllAvailable = WidgetTextRequirement:new("interface", {
    id.Interface.CHOICE_V2,
    id.Interface.MODAL_CHOICE,
    id.Interface.CHAT_V2_LEFT,
    id.Interface.CHAT_V2_RIGHT,
  }, { "Take all the items" }, true, false)

  self.reach_WatchCutscene = ConditionalStep:new(self, tunnelRoute, watchCutsceneStep:getActiveText())
    :addStep(Logic.NOT(self.objreq_NewKey), recoverKeyRoute)

  self.reach_GetBlackenedCrystal = RoomRouteStep:new(
    self,
    network,
    "top-crystal",
    LocStep:new(
      self,
      "Get a blackened crystal from the crystal on the top floor of the Temple of Light.",
      Data.loc_BlackCrystal.id,
      Data.loc_BlackCrystal.loc
    )
      :addDialogStep("Try to chisel a shard off the crystal.")
      :setHeightOffset(0),
    self.backToTopCrystal
  )

  -- Puzzle 1
  self.reach_PullCrystalPuzzle1 = ConditionalStep:new(
    self,
    RoomRouteStep:new(
      self,
      network,
      "middle-general",
      LocStep:new(self, "Return to the Temple of Light and pull the crystal collector.", Data.loc_Lever.id, Data.loc_Lever.loc)
        :setHeightOffset(-150),
      self.backToMiddleGeneral
    ),
    "Return to the Temple of Light and pull the crystal collector."
  ):addStep(Logic.NOT(self.objreq_NewKey), recoverKeyRoute)
  self.reach_CollectCrystalPuzzle1 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Collect the items from the crystal collector.", Data.loc_Collector.id, Data.loc_Collector.loc)
      :addDialogStepWithExclusion("Take all the items", Logic.NOT(takeAllAvailable))
      :addDialogStepWithExclusion("Take", takeAllAvailable)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_AddMirrorPuzzle1Step1 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle1.step1, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle1Step2 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle1.step2, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle1Step3 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle1.step3, "add"), self.backToMiddleGeneral)
  self.reach_AddCrystalPuzzle1Step4 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle1.step4, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle1Step5 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle1.step5, "add"), self.backToMiddleGeneral)
  self.reach_CrossWallSupportsPuzzle1 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Cross the wall supports.", Data.loc_WallSupport1.id, Data.loc_WallSupport1.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_EnterLightDoor1 = RoomRouteStep:new(
    self,
    network,
    "middle-wall-supports",
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor1SEWest.id, Data.loc_LightDoorFloor1SEWest.loc)
      :allowMultipleHighlights(false),
    self.backToMiddleWallSupports
  )
  self.reach_OpenChest1 = RoomRouteStep:new(
    self,
    network,
    "middle-chest1",
    LocStep:new(self, "Open and search the chest.", Data.loc_Chest1.id, Data.loc_Chest1.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToMiddleChest1
  )

  -- Puzzle 2
  self.reach_LeaveLightDoor = RoomRouteStep:new(
    self,
    network,
    "middle-chest1",
    LocStep:new(self, "Pass-through the western light door.", Data.loc_LightDoorFloor1SEWest.id, Data.loc_LightDoorFloor1SEWest.loc)
      :allowMultipleHighlights(false),
    self.backToMiddleChest1
  )
  self.reach_CrossWallSupportsPuzzle2 = RoomRouteStep:new(
    self,
    network,
    "middle-wall-supports",
    LocStep:new(self, "Cross the wall supports.", Data.loc_WallSupport2.id, Data.loc_WallSupport2.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0),
    self.backToMiddleWallSupports
  )
  self.reach_PullCrystalPuzzle2 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Pull the crystal collector.", Data.loc_Lever.id, Data.loc_Lever.loc):setHeightOffset(-150),
    self.backToMiddleGeneral
  )
  self.reach_CollectCrystalPuzzle2 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Collect the items from the crystal collector.", Data.loc_Collector.id, Data.loc_Collector.loc)
      :addDialogStepWithExclusion("Take all the items", Logic.NOT(takeAllAvailable))
      :addDialogStepWithExclusion("Take", takeAllAvailable)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_RemoveMirrorPuzzle2Step1 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step1, "remove"), self.backToMiddleGeneral)
  self.reach_RemoveCrystalPuzzle2Step2 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step2, "remove"), self.backToMiddleGeneral)
  self.reach_RemoveMirrorPuzzle2Step3 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step3, "remove"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle2Step4 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step4, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle2Step5 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step5, "add"), self.backToMiddleGeneral)
  self.reach_AddCrystalPuzzle2Step6 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step6, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle2Step7 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step7, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle2Step8 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step8, "add"), self.backToMiddleGeneral)
  self.reach_AddCrystalPuzzle2Step9 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle2.step9, "add"), self.backToMiddleGeneral)
  self.reach_EnterLightDoor2 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor1NEWest.id, Data.loc_LightDoorFloor1NEWest.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(100),
    self.backToMiddleGeneral
  )
  self.reach_OpenChest2 = RoomRouteStep:new(
    self,
    network,
    "middle-chest2",
    LocStep:new(self, "Open and search the chest.", Data.loc_Chest2.id, Data.loc_Chest2.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToMiddleChest2
  )

  -- Puzzle 3
  self.reach_PullCrystalPuzzle3 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Pull the crystal collector.", Data.loc_Lever.id, Data.loc_Lever.loc):setHeightOffset(-150),
    self.backToMiddleGeneral
  )
  self.reach_CollectCrystalPuzzle3 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Collect the items from the crystal collector.", Data.loc_Collector.id, Data.loc_Collector.loc)
      :addDialogStepWithExclusion("Take all the items", Logic.NOT(takeAllAvailable))
      :addDialogStepWithExclusion("Take", takeAllAvailable)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_AddMirrorPuzzle3Step1 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle3.step1, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle3Step2 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle3.step2, "add"), self.backToMiddleGeneral)
  self.reach_AddCrystalPuzzle3Step3 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle3.step3, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle3Step4 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle3.step4, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle3Step5 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle3.step5, "add"), self.backToMiddleGeneral)
  self.reach_RemoveCrystalPuzzle3Step6 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle3.step6, "remove"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle3Step7 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle3.step7, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle3Step8 =
    RoomRouteStep:new(self, network, "top-north", pillarStep(self, self.puzzle3.step8, "add"), self.backToTopNorth)
  self.reach_AddMirrorPuzzle3Step9 =
    RoomRouteStep:new(self, network, "top-west", pillarStep(self, self.puzzle3.step9, "add"), self.backToTopWest)
  self.reach_EnterLightDoor3 = RoomRouteStep:new(
    self,
    network,
    "bottom-general",
    LocStep:new(
      self,
      "Go to the north-west corner on the bottom floor and pass-through the light door.",
      Data.loc_LightDoorFloor0NWEast.id,
      Data.loc_LightDoorFloor0NWEast.loc
    )
      :allowMultipleHighlights(false)
      :setHeightOffset(100)
      :setMaxDistance(60),
    self.backToBottomGeneral
  )
  self.reach_RotateMirrorPuzzle3Step10 =
    RoomRouteStep:new(self, network, "bottom-north-west", pillarStep(self, self.puzzle3.step10, "rotate"), self.backToBottomNorthWest)
  self.reach_EnterLightDoor4 = RoomRouteStep:new(
    self,
    network,
    "bottom-north-west",
    LocStep:new(self, "Pass-through the southern light door.", Data.loc_LightDoorFloor0NWSouth.id, Data.loc_LightDoorFloor0NWSouth.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(100),
    self.backToBottomNorthWest
  )
  self.reach_OpenChest3 = RoomRouteStep:new(
    self,
    network,
    "bottom-north-west-south",
    LocStep:new(self, "Open and search the chest to the east.", Data.loc_Chest3.id, Data.loc_Chest3.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToBottomNorthWestSouth
  )

  -- Puzzle 4
  self.reach_PullCrystalPuzzle4 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Pull the crystal collector.", Data.loc_Lever.id, Data.loc_Lever.loc):setHeightOffset(-150),
    self.backToMiddleGeneral
  )
  self.reach_CollectCrystalPuzzle4 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Collect the items from the crystal collector.", Data.loc_Collector.id, Data.loc_Collector.loc)
      :addDialogStepWithExclusion("Take all the items", Logic.NOT(takeAllAvailable))
      :addDialogStepWithExclusion("Take", takeAllAvailable)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_AddMirrorPuzzle4Step1 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle4.step1, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle4Step2 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle4.step2, "add"), self.backToMiddleGeneral)
  self.reach_RemoveCrystalPuzzle4Step3 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle4.step3, "remove"), self.backToMiddleGeneral)
  self.reach_AddCrystalPuzzle4Step4 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle4.step4, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle4Step5 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle4.step5, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle4Step6 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle4.step6, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle4Step7 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle4.step7, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle4Step8 =
    RoomRouteStep:new(self, network, "top-north", pillarStep(self, self.puzzle4.step8, "add"), self.backToTopNorth)
  self.reach_AddMirrorPuzzle4Step9 =
    RoomRouteStep:new(self, network, "top-west", pillarStep(self, self.puzzle4.step9, "add"), self.backToTopWest)
  self.reach_AddMirrorPuzzle4Step10 =
    RoomRouteStep:new(self, network, "top-west", pillarStep(self, self.puzzle4.step10, "add"), self.backToTopWest)
  self.reach_CrossWall = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Climb over the low wall on the south side of the middle floor.", Data.loc_LowWall.id, Data.loc_LowWall.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0),
    self.backToMiddleRope
  )
  self.reach_AttachRope = RoomRouteStep:new(
    self,
    network,
    "middle-rope",
    LocStep:new(
      self,
      "Use a rope on the rock.",
      Data.loc_RopeRock.id,
      Data.loc_RopeRock.loc,
      self.objreq_Rope:copy():setHighlightInInventory(true)
    )
      :addIcon(Data.obj_Rope)
      :setMaxDistance(60)
      :setHeightOffset(0),
    self.backToMiddleRope
  )
  self.reach_DescendRope = RoomRouteStep:new(
    self,
    network,
    "middle-rope",
    LocStep:new(self, "Climb-down the rock to the bottom floor.", Data.loc_RopeRock.id, Data.loc_RopeRock.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0),
    self.backToBottomSouthWestNorth
  )
  self.reach_EnterLightDoor5 = RoomRouteStep:new(
    self,
    network,
    "bottom-south-west-north",
    LocStep:new(self, "Enter the light door to the south-west.", Data.loc_LightDoorFloor0SWNorth.id, Data.loc_LightDoorFloor0SWNorth.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(100),
    self.backToBottomSouthWest
  )
  self.reach_OpenChest4 = RoomRouteStep:new(
    self,
    network,
    "bottom-south-west",
    LocStep:new(self, "Open and search the chest.", Data.loc_Chest4.id, Data.loc_Chest4.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToBottomSouthWest
  )

  -- Puzzle 5
  self.reach_PullCrystalPuzzle5 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Return to the Temple of Light and pull the crystal collector.", Data.loc_Lever.id, Data.loc_Lever.loc)
      :setHeightOffset(-150),
    self.backToMiddleGeneral
  )
  self.reach_CollectCrystalPuzzle5 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Collect the items from the crystal collector.", Data.loc_Collector.id, Data.loc_Collector.loc)
      :addDialogStepWithExclusion("Take all the items", Logic.NOT(takeAllAvailable))
      :addDialogStepWithExclusion("Take", takeAllAvailable)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_AddMirrorPuzzle5Step1 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle5.step1, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle5Step2 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle5.step2, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle5Step3 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle5.step3, "add"), self.backToMiddleGeneral)
  self.reach_AddCrystalPuzzle5Step4 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle5.step4, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle5Step5 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle5.step5, "add"), self.backToMiddleGeneral)
  self.reach_CrossWallSupportsPuzzle5 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Cross the wall supports.", Data.loc_WallSupport1.id, Data.loc_WallSupport1.loc)
      :allowMultipleHighlights(false)
      :setMaxDistance(60)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_EnterLightDoor6 = RoomRouteStep:new(
    self,
    network,
    "middle-wall-supports",
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor1SEWest.id, Data.loc_LightDoorFloor1SEWest.loc)
      :allowMultipleHighlights(false),
    self.backToMiddleWallSupports
  )
  self.reach_AddCrystalPuzzle5Step6 =
    RoomRouteStep:new(self, network, "middle-chest1", pillarStep(self, self.puzzle5.step6, "add"), self.backToMiddleChest1)

  -- Puzzle 6
  self.reach_RemoveMirrorPuzzle6Step1 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle6.step1, "remove"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle6Step2 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle6.step2, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle6Step3 =
    RoomRouteStep:new(self, network, "top-crystal", pillarStep(self, self.puzzle6.step3, "add"), self.backToTopCrystal)
  self.reach_AddCrystalPuzzle6Step4 =
    RoomRouteStep:new(self, network, "top-south", pillarStep(self, self.puzzle6.step4, "add"), self.backToTopSouth)
  self.reach_AddMirrorPuzzle6Step5 =
    RoomRouteStep:new(self, network, "top-south", pillarStep(self, self.puzzle6.step5, "add"), self.backToTopSouth)
  self.reach_AddMirrorPuzzle6Step6 =
    RoomRouteStep:new(self, network, "top-south", pillarStep(self, self.puzzle6.step6, "add"), self.backToTopSouth)
  self.reach_AddMirrorPuzzle6Step7 =
    RoomRouteStep:new(self, network, "top-south", pillarStep(self, self.puzzle6.step7, "add"), self.backToTopSouth)
  self.reach_AddMirrorPuzzle6Step8 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle6.step8, "add"), self.backToBottomGeneral)
  self.reach_AddMirrorPuzzle6Step9 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle6.step9, "add"), self.backToBottomGeneral)
  self.reach_EnterLightDoor7 = RoomRouteStep:new(
    self,
    network,
    "bottom-general",
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFloor0SEWest.id, Data.loc_LightDoorFloor0SEWest.loc)
      :allowMultipleHighlights(false),
    self.backToBottomSouthEast
  )
  self.reach_AddMirrorPuzzle6Step10 =
    RoomRouteStep:new(self, network, "bottom-south-east", pillarStep(self, self.puzzle6.step10, "add"), self.backToBottomSouthEast)
  self.reach_EnterLightDoor8 = RoomRouteStep:new(
    self,
    network,
    "bottom-south-east",
    LocStep:new(self, "Pass-through the northern light door.", Data.loc_LightDoorFloor0SENorth.id, Data.loc_LightDoorFloor0SENorth.loc)
      :allowMultipleHighlights(false),
    self.backToBottomSouthEast
  )
  self.reach_OpenChest5 = RoomRouteStep:new(
    self,
    network,
    "bottom-south-east-north",
    LocStep:new(self, "Open and search the chest.", Data.loc_Chest5.id, Data.loc_Chest5.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToBottomSouthEastNorth
  )

  -- Puzzle 7
  self.reach_PullCrystalPuzzle7 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Return to the Temple of Light and pull the crystal collector.", Data.loc_Lever.id, Data.loc_Lever.loc)
      :setHeightOffset(-150),
    self.backToMiddleGeneral
  )
  self.reach_CollectCrystalPuzzle7 = RoomRouteStep:new(
    self,
    network,
    "middle-general",
    LocStep:new(self, "Collect the items from the crystal collector.", Data.loc_Collector.id, Data.loc_Collector.loc)
      :addDialogStepWithExclusion("Take all the items", Logic.NOT(takeAllAvailable))
      :addDialogStepWithExclusion("Take", takeAllAvailable)
      :setHeightOffset(0),
    self.backToMiddleGeneral
  )
  self.reach_AddMirrorPuzzle7Step1 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle7.step1, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle7Step2 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle7.step2, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle7Step3 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle7.step3, "add"), self.backToBottomGeneral)
  self.reach_AddCrystalPuzzle7Step4 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle7.step4, "add"), self.backToBottomGeneral)
  self.reach_AddMirrorPuzzle7Step5 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle7.step5, "add"), self.backToBottomGeneral)
  self.reach_AddCrystalPuzzle7Step6 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle7.step6, "add"), self.backToBottomGeneral)
  self.reach_AddMirrorPuzzle7Step7 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle7.step7, "add"), self.backToBottomGeneral)
  self.reach_AddMirrorPuzzle7Step8 =
    RoomRouteStep:new(self, network, "bottom-general", pillarStep(self, self.puzzle7.step8, "add"), self.backToBottomGeneral)
  self.reach_AddCrystalPuzzle7Step9 =
    RoomRouteStep:new(self, network, "middle-general", pillarStep(self, self.puzzle7.step9, "add"), self.backToMiddleGeneral)
  self.reach_AddMirrorPuzzle7Step10 =
    RoomRouteStep:new(self, network, "top-north", pillarStep(self, self.puzzle7.step10, "add"), self.backToTopNorth)
  self.reach_AddMirrorPuzzle7Step11 =
    RoomRouteStep:new(self, network, "top-south", pillarStep(self, self.puzzle7.step11, "add"), self.backToTopSouth)
  self.reach_AddMirrorPuzzle7Step12 =
    RoomRouteStep:new(self, network, "top-south", pillarStep(self, self.puzzle7.step12, "add"), self.backToTopSouth)
  self.reach_AddMirrorPuzzle7Step13 =
    RoomRouteStep:new(self, network, "top-south", pillarStep(self, self.puzzle7.step13, "add"), self.backToTopSouth)
  self.reach_AddMirrorPuzzle7Step14 =
    RoomRouteStep:new(self, network, "top-crystal", pillarStep(self, self.puzzle7.step14, "add"), self.backToTopCrystal)
  self.reach_AddCrystalPuzzle7Step15 =
    RoomRouteStep:new(self, network, "top-crystal", pillarStep(self, self.puzzle7.step15, "add"), self.backToTopCrystal)
  self.reach_AddMirrorPuzzle7Step16 =
    RoomRouteStep:new(self, network, "top-west", pillarStep(self, self.puzzle7.step16, "add"), self.backToTopWest)
  self.reach_AddMirrorPuzzle7Step17 =
    RoomRouteStep:new(self, network, "top-west", pillarStep(self, self.puzzle7.step17, "add"), self.backToTopWest)

  -- End of puzzles
  self.reach_EnterLightDoor9 = RoomRouteStep:new(
    self,
    network,
    "bottom-final-stairs",
    LocStep:new(
      self,
      "Pass-through the light door at the bottom at the central stairs.",
      Data.loc_LightDoorFloor0BottomStairs.id,
      Data.loc_LightDoorFloor0BottomStairs.loc
    )
      :allowMultipleHighlights(false)
      :setHeightOffset(100),
    self.backToBottomFinalStairs
  )
  self.reach_RotateMirrorDeathAltar1 = RoomRouteStep:new(
    self,
    network,
    "bottom-final-between",
    LocStep:parent(self, "Rotate the mirror in the pillar next to the light door.", Data.loc_PillarFinal.id, Data.loc_PillarFinal.loc)
      :allowMultipleHighlights(false)
      :addDialogStep("Rotate")
      :addDialogComponents(id.Component.LIGHTTEMPLE_PILLER__MIRROR_ROTATE)
      :setHeightOffset(0),
    self.backToBottomFinalBetween
  )
  self.reach_EnterLightDoor10 = RoomRouteStep:new(
    self,
    network,
    "bottom-final-between",
    LocStep:new(
      self,
      "Pass-through the light door at the west side of the room and complete the conversation with Thorgel.",
      Data.loc_LightDoorFinal.id,
      Data.loc_LightDoorFinal.loc[2]
    )
      :addCoords(Data.loc_LightDoorFinal.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(100),
    self.backToBottomDeathAltar
  )
  self.reach_TalkToThorgel = RoomRouteStep:new(
    self,
    network,
    "bottom-death-altar",
    NpcStep
      :new(
        self,
        "IMPORTANT: Go back and rotate the pillar in the previous room to unlock the route back here through the Temple of Light. Obtain a death talisman or the 50 items on the Thorgel's item list and return to Thorgel.",
        Data.npc_Thorgel.id,
        Data.npc_Thorgel.loc
      )
      :addDialogStep("I've got")
      :addDialogStep("Yeah"),
    self.backToBottomDeathAltar
  )
  self.reach_EnterDeathAltar = RoomRouteStep:new(
    self,
    network,
    "bottom-death-altar",
    LocStep:new(self, "Enter the death ruins with the newly made crystal.", Data.loc_DeathRuins.id, Data.loc_DeathRuins.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToBottomDeathAltar
  )
  self.reach_UseNewlyMadeCrystal = RoomRouteStep:new(
    self,
    network,
    "death-altar",
    LocStep:new(
      self,
      "Use the newly made crystal on the death altar.",
      Data.loc_DeathAltar.id,
      Data.loc_DeathAltar.loc,
      self.objreq_NewlyMadeCrystal:copy():setHighlightInInventory(true)
    )
      :addIcon(Data.obj_NewlyMadeCrystal)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToDeathAltar
  )
  self.reach_LeaveDeathAltar = RoomRouteStep:new(
    self,
    network,
    "death-altar",
    LocStep:new(self, "Leave the death altar.", Data.loc_DeathAltarExit.id, Data.loc_DeathAltarExit.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToDeathAltar
  )

  self.reach_EnterLightDoor11 = RoomRouteStep:new(
    self,
    network,
    "bottom-death-altar",
    LocStep:new(self, "Pass-through the light door.", Data.loc_LightDoorFinal.id, Data.loc_LightDoorFinal.loc[2])
      :addCoords(Data.loc_LightDoorFinal.loc)
      :allowMultipleHighlights(false)
      :setHeightOffset(100),
    self.backToBottomDeathAltar
  )
  self.reach_RotateMirrorDeathAltar2 = RoomRouteStep:new(
    self,
    network,
    "bottom-final-between",
    LocStep:parent(self, "Rotate the mirror in the pillar next to the light door.", Data.loc_PillarFinal.id, Data.loc_PillarFinal.loc)
      :allowMultipleHighlights(false)
      :addDialogStep("Rotate")
      :addDialogComponents(id.Component.LIGHTTEMPLE_PILLER__MIRROR_ROTATE)
      :setHeightOffset(0),
    self.backToBottomFinalBetween
  )
  self.reach_EnterLightDoor12 = RoomRouteStep:new(
    self,
    network,
    "bottom-final-between",
    LocStep:new(
      self,
      "Pass-through the light door at the bottom at the central stairs.",
      Data.loc_LightDoorFloor0BottomStairs.id,
      Data.loc_LightDoorFloor0BottomStairs.loc
    )
      :allowMultipleHighlights(false)
      :setHeightOffset(100),
    self.backToBottomFinalBetween
  )
  self.reach_PowerSafeguards = RoomRouteStep:new(
    self,
    network,
    "top-crystal",
    LocStep:new(
      self,
      "Go to the crystal on the top floor of the Temple of Light and use the powered newly made crystal on it.",
      Data.loc_BlackCrystal.id,
      Data.loc_BlackCrystal.loc,
      self.objreq_PoweredCrystal:copy():setHighlightInInventory(true)
    )
      :addIcon(Data.obj_PoweredCrystal)
      :allowMultipleHighlights(false)
      :setHeightOffset(0),
    self.backToTopCrystal
  )

  self.step_ReturnToArianwyn = NpcStep:new(self, "Return and talk to Arianwyn in LLetya.", Data.npc_Arianwyn.id, Data.npc_Arianwyn.loc)
end

return Navigation
