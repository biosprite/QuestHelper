local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogContinued = require("quests/theres-no-place-like-home/dialog-continued")
local DialogRequirement = require("src/requirements/dialog")
local ItemRequirement = require("src/requirements/item")
local JunkStep = require("quests/theres-no-place-like-home/junk-step")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local OuterDoorwayStep = require("quests/theres-no-place-like-home/outer-doorway-step")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Reward = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local SpriteShowing = require("quests/theres-no-place-like-home/sprite-showing")
local SpriteStep = require("quests/theres-no-place-like-home/sprite-step")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local WidgetStep = require("src/steps/widget")
local WindowShowing = require("quests/theres-no-place-like-home/window-showing")
local wp = Coords.worldPoint

local ALFRED = id.NPC.CONSTRUCTION_HOUSE_HUB_TUTOR
local ALFRED_RIMMINGTON = wp(2946, 3228, 0)
local ESTATE_AGENT = wp(2950, 3223, 0)
local HOUSE_PORTAL = wp(2937, 3221, 0)
local EXIT_PORTAL = wp(5143, 72, 0)
local ROOM_ARROW = wp(5144, 90, 0)
local SAWMILL = wp(2942, 3219, 0)
local WORKBENCH = wp(2941, 3229, 0)
local FURNITURE_STORAGE = wp(2939, 3220, 0)

local CHAIR = id.Obj.CONSTRUCTION_HOUSE_TUTORIAL_FURNITURE_CHAIR_CRUDE
local CHAIR_LOC = id.Loc.CONSTRUCTION_HOUSE_TUTORIAL_FURNITURE_CHAIR_CRUDE
local PLANKS = id.Obj.CONSTRUCTION_HOUSE_TUTORIAL_PLANKS
local CATALOGUE_ITEMS = id.Component.HOUSE_FURNITURE_CATALOGUE__ITEMS_OBJ
local SQUARE_ROOM = id.Sprite.CONSTRUCTION_HOUSE_SQUARE_8X8
local DOORWAYS = {
  id.Loc.CONSTRUCTION_HOUSE_DOOR_INTERIOR_BASIC,
  id.Loc.CONSTRUCTION_HOUSE_DOOR_INTERIOR_BASIC_CHILD,
  id.Loc.CONSTRUCTION_HOUSE_DOOR_INTERIOR_BASIC_CHILD_HOTSPOT,
}

---@class TheresNoPlaceLikeHome: QuestHelper
local TheresNoPlaceLikeHome = QuestHelper:new("There's No Place Like Home...", "QUEST_CONSTRUCTION_TUTORIAL")

---@return nil
function TheresNoPlaceLikeHome:setupRequirements()
  self.logs = ItemRequirement:new("Logs", id.Obj.CONSTRUCTION_HOUSE_TUTORIAL_LOGS, 2):setHighlightInInventory()
  self.planks = ItemRequirement:new("Plank", PLANKS, 2):setHighlightInInventory()
  self.crudeChair = ItemRequirement:new("Crude wooden chair", CHAIR):setHighlightInInventory()

  self.inHouse = RegionRequirement:new("In your house")
  local editing = VarRequirement:new("CONSTRUCTION_HOUSE_EDIT_MODE_STATE", 1)
  self.removingFurniture = Logic.AND(editing, VarRequirement:new("CONSTRUCTION_HOUSE_FURNITURE_OP_MODE", 1))
  self.buildMode = Logic.AND(editing, VarRequirement:new("CONSTRUCTION_HOUSE_FURNITURE_OP_MODE", 0))
  self.placingFurniture = VarRequirement:new("CONSTRUCTION_HOUSE_FURNITURE_PLACEMENT_ID", 0, ">")
  -- The furniture and room counts House Controls shows. Two pieces are left once the junk is
  -- cleared, so the chair makes three; the house starts as one room, so the new one makes two.
  self.chairPlaced = VarRequirement:new("CONSTRUCTION_HOUSE_FURNITURE_LIMIT_CLIENT", 3, ">=", "VarClient")
  self.movingChair = VarRequirement:new("CONSTRUCTION_HOUSE_EDIT_MODE_LOC_MOVE_LOC", CHAIR_LOC)
  self.placingRoom = VarRequirement:new("CONSTRUCTION_HOUSE_ROOM_PLACEMENT_ID", 0, ">")
  self.roomAdded = VarRequirement:new("CONSTRUCTION_HOUSE_ROOM_LIMIT_CLIENT", 2, ">=", "VarClient")
  self.roomsListed = SpriteShowing:new("Room shapes listed", CATALOGUE_ITEMS, SQUARE_ROOM)
  self.workbenchOpen = WindowShowing:new("Furniture workbench open", id.Component.HOUSE_FURNITURE_MAKEX__MAINMODAL_WINDOW)
  self.storageOpen = WindowShowing:new("Furniture storage open", id.Component.HOUSE_FURNITURE_TRUNK__MAINMODAL_WINDOW)
  self.lookedAround = VarRequirement:new("CONSTRUCTION_HOUSE_TUTORIAL_LOOKED_AROUND", 1)
  self.sentToLookAround = DialogContinued:new("Sent to look around", "take a look around inside")
  self.toldToStore = DialogRequirement:new("store your new chair in the furniture", true, true)
  self.junkRemoved = VarCountRequirement:new("Broken furniture and cobwebs removed", "CONSTRUCTION_HOUSE_TUTORIAL_REMOVAL_PROGRESS", 7)
end

---@return nil
function TheresNoPlaceLikeHome:setupSteps()
  ---@param text string
  ---@param coord CoordGrid?
  ---@return NpcStep
  local function alfred(text, coord) return NpcStep:new(self, text, ALFRED, coord) end

  local enterHouse =
    LocStep:new(self, "Enter your house through the house portal.", id.Loc.CONSTRUCTION_HOUSING_ACCESS_PORTAL_RIMMINGTON, HOUSE_PORTAL)
  local leaveHouse = DetailedStep:new(self, "Leave your house through the exit portal.", EXIT_PORTAL)
  local enterBuildMode =
    WidgetStep:new(self, "Select Build Mode in House Controls.", id.Component.POH_HOUSE_CONTROLS__EDIT_HOUSE_BUTTON_LAYER)

  local inHouse = ConditionalStep:gated(self, Logic.NOT(self.inHouse), enterHouse)
  local outside = ConditionalStep:gated(self, self.inHouse, leaveHouse)
  local inBuildMode = ConditionalStep:gated(self, Logic.NOT(self.buildMode), enterBuildMode)

  ---@param text string
  ---@return ConditionalStep
  local function backToAlfred(text) return outside(alfred(text, ALFRED_RIMMINGTON), text) end

  self.talkToAlfred = alfred("Talk to Alfred Stonemason in Rimmington.", ALFRED_RIMMINGTON)
  self.talkToEstateAgent = NpcStep:new(self, "Talk to the estate agent to claim a plot of land.", id.NPC.POH_ESTATE_AGENT, ESTATE_AGENT)

  local walkToArrow = DetailedStep:new(self, "Walk to the arrow in the middle of the room.", ROOM_ARROW):addTileMarkers(ROOM_ARROW)
  self.lookAround = inHouse(
    ConditionalStep:new(self, alfred("Talk to Alfred Stonemason."))
      :addStep(self.lookedAround, alfred("Talk to Alfred Stonemason again."))
      :addStep(self.sentToLookAround, walkToArrow),
    "Enter your house and have a look around with Alfred Stonemason."
  )

  local removeJunk = JunkStep:new(self, "Remove the broken furniture and cobwebs.", {
    { slot = 5, at = wp(5143, 87, 0) },
    { slot = 3, at = wp(5145, 87, 0) },
    { slot = 6, at = wp(5145, 90, 0) },
    { slot = 4, at = wp(5146, 90, 0) },
    { slot = 7, at = wp(5146, 84, 0) },
    { slot = 8, at = wp(5140, 91, 0) },
    { slot = 9, at = wp(5140, 85, 0) },
  }):addRequirements(self.junkRemoved)
  local selectRemove =
    WidgetStep:new(self, "Select Remove Furniture in House Controls.", id.Component.POH_HOUSE_CONTROLS__FURNITURE_REMOVE_BUTTON_LAYER)
  self.clearHouse = inHouse(
    ConditionalStep:new(self, selectRemove):addStep(self.removingFurniture, removeJunk),
    "Clear the broken furniture and cobwebs out of your house."
  )

  self.returnToAlfred = backToAlfred("Talk to Alfred Stonemason in Rimmington to get some logs.")

  self.cutPlanks = LocStep:new(self, "Cut the logs into planks at the sawmill.", id.Loc.CONSTRUCTION_HOUSING_SAWMILL, SAWMILL)
    :addRequirements(self.logs)
    :makes(PLANKS)
  local sentToWorkbench = alfred("Talk to Alfred Stonemason to be sent to the furniture workbench.", ALFRED_RIMMINGTON)
  self.planksStage = ConditionalStep:new(self, self.cutPlanks):addStep(self.planks, sentToWorkbench)

  local buildChairText = "Construct a crude wooden chair at the furniture workbench."
  local useWorkbench = LocStep:new(self, buildChairText, id.Loc.CONSTRUCTION_HOUSING_WORKBENCH, WORKBENCH):addRequirements(self.planks)
  self.buildChair = ConditionalStep:new(self, useWorkbench, buildChairText)
    :addStep(self.workbenchOpen, WidgetStep:new(self, "Click Construct.", id.Component.HOUSE_FURNITURE_MAKEX__MAKE_BUTTON))
    :addSubSteps(sentToWorkbench)

  local depositChair = ShopStep:new(self, "Click the crude wooden chair to deposit it.", CHAIR)
    :setShop(id.Interface.HOUSE_FURNITURE_TRUNK, { id.Component.HOUSE_FURNITURE_TRUNK__INVENTORY_BUILD & 0xFFFF })
  local openStorage = LocStep:new(self, "Open the furniture storage.", id.Loc.CONSTRUCTION_HOUSING_FURNITURE_TRUNK, FURNITURE_STORAGE)
    :addRequirements(self.crudeChair)
  self.storeChair =
    ConditionalStep
      :new(self, alfred("Talk to Alfred Stonemason.", ALFRED_RIMMINGTON), "Store the crude wooden chair in the furniture storage.")
      :addStep(self.storageOpen, depositChair)
      :addStep(self.toldToStore, openStorage)

  local selectChair = ShopStep:new(self, "Select the crude wooden chair from your stored furniture.", CHAIR)
    :setShop(id.Interface.HOUSE_FURNITURE_CATALOGUE, { CATALOGUE_ITEMS & 0xFFFF })
  self.placeChair = inHouse(
    inBuildMode(
      ConditionalStep:new(self, selectChair)
        :addStep(self.movingChair, DetailedStep:new(self, "Click where you want the chair to go."))
        :addStep(self.chairPlaced, LocStep:new(self, "Click the crude wooden chair again to move it.", CHAIR_LOC))
        :addStep(self.placingFurniture, DetailedStep:new(self, "Click inside your house to place the chair."))
    ),
    "Place the crude wooden chair in your house and move it."
  )

  local addRoom = LocStep:new(self, "Edit a doorway and select 'Add a room'.", DOORWAYS):addDialogStep("Add a room")
  local sealDoorway = OuterDoorwayStep:new(
    self,
    "Edit a doorway that leads outside, select 'Customise this doorway' and choose to seal it up or turn it into a window.",
    DOORWAYS
  ):addDialogStep("Customise this doorway", "A wall")
  local selectSquareRoom = SpriteStep:new(self, "Select the square room.", CATALOGUE_ITEMS, SQUARE_ROOM)
  self.addRoom = inHouse(
    inBuildMode(
      ConditionalStep:new(self, addRoom)
        :addStep(self.roomAdded, sealDoorway)
        :addStep(self.placingRoom, DetailedStep:new(self, "Rotate the room with your scroll wheel if you like, then click to place it."))
        :addStep(self.roomsListed, selectSquareRoom)
    ),
    "Add a room to your house and customise a doorway."
  )

  self.finishQuest = backToAlfred("Talk to Alfred Stonemason in Rimmington to finish the quest.")
end

---@param value integer
---@protected
function TheresNoPlaceLikeHome:reconcileSave(value)
  QuestHelper.reconcileSave(self, value)
  if value < (self._currentVarValue or 0) then
    self.sentToLookAround:reset()
    self.toldToStore:reset()
  end
end

function TheresNoPlaceLikeHome:loadSteps()
  local steps = {}
  steps[0] = self.talkToAlfred
  steps[5] = self.talkToEstateAgent
  steps[10] = self.lookAround
  steps[15] = self.clearHouse
  steps[20] = self.returnToAlfred
  steps[25] = self.planksStage
  steps[30] = self.buildChair
  steps[35] = self.storeChair
  steps[40] = self.placeChair
  steps[45] = self.addRoom
  steps[50] = self.finishQuest
  return steps
end

function TheresNoPlaceLikeHome:getSections()
  return {
    Section:new("Getting started", { self.talkToAlfred, self.talkToEstateAgent }),
    Section:new("Housewarming", {
      self.lookAround,
      self.clearHouse,
      self.returnToAlfred,
      self.cutPlanks,
      self.buildChair,
      self.storeChair,
      self.placeChair,
      self.addRoom,
      self.finishQuest,
    }),
  }
end

function TheresNoPlaceLikeHome:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.CONSTRUCTION, 250, true),
    Reward:item("Construction supplies", 1, id.Obj.QUEST_CONSTRUCTION_TUTORIAL_REWARD_BOX),
    Reward:item("There's no place like home painting", 1, id.Obj.CONSTRUCTION_HOUSE_FURNITURE_PAINTING_CLASSIC_CONSTRUCTION_LOADING_SCREEN),
    Reward:new("Access to player-owned housing"),
    Reward:new("Ability to cast House Teleport spell"),
  }
end

return TheresNoPlaceLikeHome
