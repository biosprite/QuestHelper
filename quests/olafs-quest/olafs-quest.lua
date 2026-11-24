--[[ To reset state:

!setvar OLAF_QUEST_VAR 0
!setvar OLAF_EXTRA_VAR 0
!setvar OLAF2_EXTRA_VAR 0 ]]

local CombatEncounter = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local loc_DeepSnow = { id = id.Loc.OLAF_SNOW_SPOT_DIG, loc = wp(2746, 3734, 0) }
local npc_Olaf = { id = id.NPC.OLAF, loc = wp(2724, 3729, 0) }
local obj_KeyOnGround =
  { id = { id.Obj.OLAF2_GATE_KEY_1, id.Obj.OLAF2_GATE_KEY_2, id.Obj.OLAF2_GATE_KEY_3, id.Obj.OLAF2_GATE_KEY_4, id.Obj.OLAF2_GATE_KEY_5 } }
local var_Disk1 = "OLAF2_GATE_DISK_1"
local var_Disk2 = "OLAF2_GATE_DISK_2"
local var_Disk3 = "OLAF2_GATE_DISK_3"
local var_Disk4 = "OLAF2_GATE_DISK_4"

---@class OlafsQuest: QuestHelper
local OlafsQuest = QuestHelper:new("Olaf's Quest", "OLAFS")

---@return nil
function OlafsQuest:setupRequirements()
  self.combatreq_Skeleton = CombatEncounter:new("Skeleton fremennik", id.NPC.OLAF2_UNDEAD_VIKING_LVL60, 30)
  self.combatreq_Ulfric = CombatEncounter:new("Ulfric", id.NPC.OLAF2_ULFRIC, 49)
  self.zonereq_InBrine1 = ZoneRequirement:new(
    { Zone:new(wp(2690, 10117, 0), wp(2706, 10138, 0)), Zone:new(wp(2707, 10120, 0), wp(2739, 10147, 0)) },
    false,
    "zonereq_InBrine1"
  )
  self.zonereq_InBrine2 = ZoneRequirement:new(
    { Zone:new(wp(2694, 10144, 0), wp(2706, 10175, 0)), Zone:new(wp(2707, 10153, 0), wp(2725, 10175, 0)) },
    false,
    "zonereq_InBrine2"
  )
  self.zonereq_InBrine3 = ZoneRequirement:new(Zone:new(wp(2726, 10152, 0), wp(2749, 10176, 0)), false, "zonereq_InBrine3")
  self.inCaveZone = Logic.OR(self.zonereq_InBrine1, self.zonereq_InBrine2, self.zonereq_InBrine3)
  self.freeSlots = FreeInventorySlotRequirement:new(9):hideConditioned(self.inCaveZone)
  self.interfacereq_Key = WidgetRequirement:new("static", id.Component.OLAF2_LOCK_GATE__OLAF2_CLOSE, true, false)
  self.interfacereq_SkullPuzzle = WidgetRequirement:new("static", id.Component.OLAF2_SKULL_PUZZLE__CONTENT_LAYER, true, false)
  self.npcreq_Ulfric = NpcRequirement:new("npcreq_Ulfric", id.NPC.OLAF2_ULFRIC)
  self.objreq_3xRope = ItemRequirement:new("Rope", id.Obj.ROPE, 3)
  self.objreq_6xRope = ItemRequirement:new("Rope", id.Obj.ROPE, 6)
  self.objreq_CrudeCarving = ItemRequirement:new("Crude carving", id.Obj.OLAF_WOODCARVINGA, 1)
  self.objreq_CruderCarving = ItemRequirement:new("Cruder carving", id.Obj.OLAF_WOODCARVINGB, 1)
  self.objreq_DampPlanks = ItemRequirement:new("Damp planks", id.Obj.OLAF_WOODPLANK, 1)
  self.objreq_Food = Requirement:new("Food (for low level players)"):setGearPreference("food")
  self.objreq_Key = ItemRequirement:new(
    "Key",
    { id.Obj.OLAF2_GATE_KEY_1, id.Obj.OLAF2_GATE_KEY_2, id.Obj.OLAF2_GATE_KEY_3, id.Obj.OLAF2_GATE_KEY_4, id.Obj.OLAF2_GATE_KEY_5 },
    1
  )
  self.objreq_KeyOnGround = GroundItemRequirement:new(obj_KeyOnGround.id, nil)
  self.objreq_RottenBarrel = ItemRequirement:new("Rotten barrel", id.Obj.OLAF2_WALKWAY_REPAIR_BARREL_INV, 1)
  self.objreq_2xRottenBarrel = ItemRequirement:new("Rotten barrel", id.Obj.OLAF2_WALKWAY_REPAIR_BARREL_INV, 2)
  self.objreq_Weapons = Requirement:new("Combat gear"):setGearPreference("combat")
  self.skillreq_Firemaking = SkillRequirement:new(SkillType.FIREMAKING, 40, false, "40 Firemaking")
  self.skillreq_Woodcutting = SkillRequirement:new(SkillType.WOODCUTTING, 50, false, "50 Woodcutting")
  self.varreq_Bridge1Repaired = VarRequirement:new("OLAF2_WALKWAY_1", 1, "==", "VarPlayer", "varreq_Bridge1Repaired")
  self.varreq_Bridge2Repaired = VarRequirement:new("OLAF2_WALKWAY_2", 1, "==", "VarPlayer", "varreq_Bridge2Repaired")
  self.varreq_GateCompleted = VarRequirement:new("OLAF2_GATE_COMPLETED", 1, "==", "VarPlayer", "varreq_GateCompleted")
  self.zonereq_InBridge = ZoneRequirement:new(Zone:new(wp(2719, 10168, 0), wp(2731, 10168)), false, "zonereq_InBridge")
  self.req_RestoreRun =
    Logic.AND(self.zonereq_InBrine3, Logic.NOT(self.zonereq_InBridge), VarRequirement:new("OPTION_RUN", 0, "==", "VarPlayer"))
end

---@return Requirement[]
function OlafsQuest:getRequiredItems()
  return {
    self.freeSlots,
    self.objreq_Weapons,
  }
end

---@return Requirement[]
function OlafsQuest:getRecommendedItems()
  return {
    self.objreq_Food,
  }
end

---@return Requirement[]
function OlafsQuest:getSkillRequirements()
  return {
    self.skillreq_Firemaking,
    self.skillreq_Woodcutting,
  }
end

---@return CombatEncounter[]
function OlafsQuest:getCombatRequirements()
  return {
    self.combatreq_Skeleton,
    self.combatreq_Ulfric,
  }
end

---@return nil
function OlafsQuest:setupSteps()
  self.step_ChopTree = LocStep:new(
    self,
    "Go east up the mountain and chop down the windswept tree until you receive windswept logs.",
    id.Loc.OLAF_WINDSWEPT_TREE,
    wp(2748, 3734, 0)
  )
  self.step_GiveOlafLogs = NpcStep:new(self, "Give Olaf the windswept logs.", npc_Olaf.id, npc_Olaf.loc)
    :addRequirements({ ItemRequirement:new("Windswept logs", id.Obj.OLAF_WINDSWEPT_LOGS, 1) })
  self.step_RetrieveCarvings = NpcStep:new(self, "Retrieve the undelivered carvings from Olaf.", npc_Olaf.id, npc_Olaf.loc)
    :setVisibleWhen(Logic.OR(Logic.NOT(self.objreq_CrudeCarving), Logic.NOT(self.objreq_CruderCarving)))
  self.step_Ingrid = NpcStep:new(
    self,
    "Deliver the crude carving to Ingrid Hradson in Rellekka; finish the conversation with her to receive bread.",
    id.NPC.OLAF_INGRID,
    wp(2669, 3662, 0)
  ):addRequirements({ self.objreq_CrudeCarving })
  self.step_Volf = NpcStep:new(
    self,
    "Deliver the cruder carving to Volf Olafson in Rellekka; finish the conversation with him to receive a shark.",
    id.NPC.OLAF_VOLF,
    wp(2656, 3698, 0)
  ):addRequirements({ self.objreq_CruderCarving })
  self.step_UsePlanks = LocStep:new(self, "Use-driftwood on the embers next to Olaf.", id.Loc.OLAF_EMBERS, wp(2724, 3728, 0))
    :addRequirements({ self.objreq_DampPlanks })
  self.step_SearchPicture = LocStep:new(self, "Search the picture wall.", id.Loc.OLAF2_SKULL_PUZZLE_WALL, wp(2707, 10147, 0))
  self.puzzlewrapperstep_SkullPuzzleHint =
    self:sidebarPuzzleHint("Solve the skull puzzle to unlock the door. Enable puzzle solvers in Quest Helper settings for the solution.")
  self.step_PuzzleReset = Step:new(self, "The puzzle steps have not been followed correctly. Close the interface to reset the puzzle.")
  self.step_PullBottomLever = WidgetStep:new(self, "Pull the bottom lever.", id.Component.OLAF2_SKULL_PUZZLE__OLAF2_LEVER_BOTTOM, "static")
  self.step_PullRightLever =
    WidgetStep:new(self, "Pull the right-hand side lever.", id.Component.OLAF2_SKULL_PUZZLE__OLAF2_LEVER_RIGHT, "static")
  self.step_PullLeftLever =
    WidgetStep:new(self, "Pull the left-hand side lever.", id.Component.OLAF2_SKULL_PUZZLE__OLAF2_LEVER_LEFT, "static")
  self.step_PullTopLever = WidgetStep:new(self, "Pull the top lever.", id.Component.OLAF2_SKULL_PUZZLE__OLAF2_LEVER_TOP, "static")
  self.step_PullConfirmLever =
    WidgetStep:new(self, "Pull the unlock lever.", id.Component.OLAF2_SKULL_PUZZLE__OLAF2_LEVER_CONFIRM, "static")
  self.condstep_SkullPuzzle = ConditionalStep:new(self, self.step_PuzzleReset, "")
    :addStep(
      Logic.AND(
        self.interfacereq_SkullPuzzle,
        VarRequirement:new(var_Disk1, 3, "==", "VarPlayer"),
        VarRequirement:new(var_Disk2, 2, "==", "VarPlayer"),
        VarRequirement:new(var_Disk3, 1, "==", "VarPlayer"),
        VarRequirement:new(var_Disk4, 2, "==", "VarPlayer")
      ),
      self.step_PullBottomLever
    )
    :addStep(
      Logic.AND(
        self.interfacereq_SkullPuzzle,
        VarRequirement:new(var_Disk1, 3, "==", "VarPlayer"),
        VarRequirement:new(var_Disk2, 3, "==", "VarPlayer"),
        VarRequirement:new(var_Disk3, 1, "==", "VarPlayer"),
        VarRequirement:new(var_Disk4, 3, "==", "VarPlayer")
      ),
      self.step_PullRightLever
    )
    :addStep(
      Logic.AND(
        self.interfacereq_SkullPuzzle,
        VarRequirement:new(var_Disk1, 4, "==", "VarPlayer"),
        VarRequirement:new(var_Disk2, 3, "==", "VarPlayer"),
        VarRequirement:new(var_Disk3, 2, "==", "VarPlayer"),
        VarRequirement:new(var_Disk4, 3, "==", "VarPlayer")
      ),
      self.step_PullLeftLever
    )
    :addStep(
      Logic.AND(
        self.interfacereq_SkullPuzzle,
        VarRequirement:new(var_Disk1, 4, "==", "VarPlayer"),
        VarRequirement:new(var_Disk2, 4, "==", "VarPlayer"),
        VarRequirement:new(var_Disk3, 3, "==", "VarPlayer"),
        VarRequirement:new(var_Disk4, 3, "==", "VarPlayer")
      ),
      self.step_PullTopLever
    )
    :addStep(
      Logic.AND(
        self.interfacereq_SkullPuzzle,
        VarRequirement:new(var_Disk1, 4, "==", "VarPlayer"),
        VarRequirement:new(var_Disk2, 4, "==", "VarPlayer"),
        VarRequirement:new(var_Disk3, 4, "==", "VarPlayer"),
        VarRequirement:new(var_Disk4, 4, "==", "VarPlayer")
      ),
      self.step_PullConfirmLever
    )
  self.puzzlewrapperstep_SkullPuzzle = PuzzleWrapperStep:new(self, self.condstep_SkullPuzzle, self.puzzlewrapperstep_SkullPuzzleHint)
  function self.puzzlewrapperstep_SkullPuzzle:getText() return { "Solve the wall puzzle." } end
  self.step_OpenSkullDoor =
    LocStep:new(self, "Search the picture wall to go through it.", id.Loc.OLAF2_SKULL_PUZZLE_WALL, wp(2707, 10147, 0))
  self.step_KillSkeleton = NpcStep:new(self, "Kill a skeleton fremennik to the north.", {
    id.NPC.OLAF2_UNDEAD_VIKING_LVL50,
    id.NPC.OLAF2_UNDEAD_VIKING_LVL50_B,
    id.NPC.OLAF2_UNDEAD_VIKING_LVL50_C,
    id.NPC.OLAF2_UNDEAD_VIKING_LVL60,
    id.NPC.OLAF2_UNDEAD_VIKING_LVL60_B,
  }, wp(2713, 10159, 0)):setAllowMultipleHighlights(false)
  self.step_Key = ObjStep:new(
    self,
    "Pick up the key the skeleton dropped.",
    { id.Obj.OLAF2_GATE_KEY_1, id.Obj.OLAF2_GATE_KEY_2, id.Obj.OLAF2_GATE_KEY_3, id.Obj.OLAF2_GATE_KEY_4, id.Obj.OLAF2_GATE_KEY_5 }
  )
  self.puzzlewrapperstep_BridgeHint = self:sidebarPuzzleHint("Figure out a way to cross the bridge and reach the next section of the cave.")
  self.step_BridgeCollectRope = ObjStep:new(self, "Pick up 6 ropes from the spawns on the ground.", id.Obj.OLAF2_WALKWAY_REPAIR_ROPE)
    :setAllowMultiple(true)
    :addRequirements({ self.objreq_6xRope })
  self.puzzlewrapperstep_BridgeCollectRope = PuzzleWrapperStep:new(self, self.step_BridgeCollectRope):withNoHelpHiddenInSidebar(true)
  self.step_BridgeCollectBarrel = ObjStep
    :new(self, "Pick up 2 rotten barrels from the spawns on the ground.", id.Obj.OLAF2_WALKWAY_REPAIR_BARREL)
    :setAllowMultiple(true)
    :addRequirements({ self.objreq_2xRottenBarrel })
  self.puzzlewrapperstep_BridgeCollectBarrel = PuzzleWrapperStep:new(self, self.step_BridgeCollectBarrel):withNoHelpHiddenInSidebar(true)
  self.step_TurnOffRun =
    WidgetStep:new(self, "Toggle run off so that you are walking.", id.Component.TOPLEVEL_V2_MINIMAP__RUN_BACKGROUND, "static")
  self.puzzlewrapperstep_TurnOffRun = PuzzleWrapperStep:new(self, self.step_TurnOffRun):withNoHelpHiddenInSidebar(true)
  self.step_BridgeRepair1 =
    LocStep:new(self, "Use a rotten barrel on the gap in the walkway to repair it.", id.Loc.OLAF2_INVIS_HOTSPOT_BARREL1, wp(2722, 10168, 0))
      :addRequirements({
        ItemRequirement:new("Rotten barrel", id.Obj.OLAF2_WALKWAY_REPAIR_BARREL_INV, 1):setHighlightInInventory(true),
        ItemRequirement:new("Rope", id.Obj.ROPE, 3),
      })
      :addLocIcon(id.Loc.OLAF2_INVIS_HOTSPOT_BARREL1, id.Obj.OLAF2_WALKWAY_REPAIR_BARREL_INV)
  self.puzzlewrapperstep_BridgeRepair1 = PuzzleWrapperStep:new(self, self.step_BridgeRepair1):withNoHelpHiddenInSidebar(true)
  self.step_Collect3Ropes = ObjStep:new(self, "Pick up 3 ropes from the spawns on the ground.", id.Obj.OLAF2_WALKWAY_REPAIR_ROPE)
    :setAllowMultiple(true)
    :addRequirements({ self.objreq_3xRope })
  self.puzzlewrapperstep_Collect3Rope = PuzzleWrapperStep:new(self, self.step_Collect3Ropes):withNoHelpHiddenInSidebar(true):setVisibleWhen(
    Logic.AND(self.varreq_Bridge1Repaired, Logic.NOT(self.varreq_Bridge2Repaired), Logic.NOT(self.objreq_3xRope))
  )
  self.step_Collect1Barrel = ObjStep:new(self, "Pick up 1 rotten barrel from the spawns on the ground.", id.Obj.OLAF2_WALKWAY_REPAIR_BARREL)
    :setAllowMultiple(true)
    :addRequirements({ self.objreq_RottenBarrel })
  self.puzzlewrapperstep_Collect1Barrel = PuzzleWrapperStep:new(self, self.step_Collect1Barrel)
    :withNoHelpHiddenInSidebar(true)
    :setVisibleWhen(Logic.AND(self.varreq_Bridge1Repaired, Logic.NOT(self.varreq_Bridge2Repaired), Logic.NOT(self.objreq_RottenBarrel)))
  self.step_BridgeRepair2 = LocStep:new(
    self,
    "Use a rotten barrel on the other gap in the walkway to repair it.",
    id.Loc.OLAF2_INVIS_HOTSPOT_BARREL2,
    wp(2724, 10168, 0)
  )
    :addRequirements({
      ItemRequirement:new("Rotten barrel", id.Obj.OLAF2_WALKWAY_REPAIR_BARREL_INV, 1):setHighlightInInventory(true),
      ItemRequirement:new("Rope", id.Obj.ROPE, 3),
    })
    :addLocIcon(id.Loc.OLAF2_INVIS_HOTSPOT_BARREL2, id.Obj.OLAF2_WALKWAY_REPAIR_BARREL_INV)
  self.puzzlewrapperstep_BridgeRepair2 = PuzzleWrapperStep:new(self, self.step_BridgeRepair2):withNoHelpHiddenInSidebar(true)
  self.step_OpenGate = LocStep:new(self, "Open the gate on the walkway.", id.Loc.OLAF2_RUSTY_GATE_PUZZLE, wp(2725, 10168, 0))
    :addRequirements({ self.objreq_Key })
  self.puzzlewrapperstep_OpenGate = PuzzleWrapperStep:new(self, self.step_OpenGate):withNoHelpHiddenInSidebar(true)
  self.step_CorrectKey = Step:new(self, "Select the correct keyhole.")
  self.step_CrossKey = WidgetStep:new(self, "Select the cross keyhole.", id.Component.OLAF2_LOCK_GATE__OLAF2_CROSS_LOCK, "static")
    :setBoxLayer(id.Component.OLAF2_LOCK_GATE__OLAF2_CROSS_LOCK)
  self.step_SquareKey = WidgetStep:new(self, "Select the square keyhole.", id.Component.OLAF2_LOCK_GATE__OLAF2_SQUARE_LOCK, "static")
    :setBoxLayer(id.Component.OLAF2_LOCK_GATE__OLAF2_SQUARE_LOCK)
  self.step_TriangleKey = WidgetStep:new(self, "Select the triangle keyhole.", id.Component.OLAF2_LOCK_GATE__OLAF2_TRIANGLE_LOCK, "static")
    :setBoxLayer(id.Component.OLAF2_LOCK_GATE__OLAF2_TRIANGLE_LOCK)
  self.step_CircleKey = WidgetStep:new(self, "Select the circle keyhole.", id.Component.OLAF2_LOCK_GATE__OLAF2_CIRCLE_LOCK, "static")
    :setBoxLayer(id.Component.OLAF2_LOCK_GATE__OLAF2_CIRCLE_LOCK)
  self.step_StarKey = WidgetStep:new(self, "Select the star keyhole.", id.Component.OLAF2_LOCK_GATE__OLAF2_STAR_LOCK, "static")
    :setBoxLayer(id.Component.OLAF2_LOCK_GATE__OLAF2_STAR_LOCK)
  self.condstep_UseKey = ConditionalStep:new(self, self.step_CorrectKey, "")
    :addStep(ItemRequirement:new("id.Obj.OLAF2_GATE_KEY_1", id.Obj.OLAF2_GATE_KEY_1, 1), self.step_CrossKey)
    :addStep(ItemRequirement:new("id.Obj.OLAF2_GATE_KEY_2", id.Obj.OLAF2_GATE_KEY_2, 1), self.step_SquareKey)
    :addStep(ItemRequirement:new("id.Obj.OLAF2_GATE_KEY_3", id.Obj.OLAF2_GATE_KEY_3, 1), self.step_TriangleKey)
    :addStep(ItemRequirement:new("id.Obj.OLAF2_GATE_KEY_4", id.Obj.OLAF2_GATE_KEY_4, 1), self.step_CircleKey)
    :addStep(ItemRequirement:new("id.Obj.OLAF2_GATE_KEY_5", id.Obj.OLAF2_GATE_KEY_5, 1), self.step_StarKey)
  self.puzzlewrapperstep_UseKey = PuzzleWrapperStep:new(self, self.condstep_UseKey):withNoHelpHiddenInSidebar(true)
  self.step_KeepWalk = WidgetStep:new(
    self,
    "Keep run mode switched off until you are off the walkway.",
    id.Component.TOPLEVEL_V2_MINIMAP__RUN_BACKGROUND,
    "static"
  )
  self.step_TurnOnRun = WidgetStep:new(self, "Turn run mode back on.", id.Component.TOPLEVEL_V2_MINIMAP__RUN_BACKGROUND, "static")
    :setVisibleWhen(self.req_RestoreRun)
  self.step_OpenChest = LocStep:new(self, "Open the chest in the shipwreck.", id.Loc.OLAF2_CHEST_CLOSED, wp(2740, 10164, 0))
  self.step_KillUlfric = NpcStep:new(self, "Defeat Ulfric.", id.NPC.OLAF2_ULFRIC)
    :hideArrow(true)
    :addRequirements({ self.objreq_Weapons })
    :addRecommended(self.objreq_Food)
  self.step_OpenChestAgain = LocStep
    :new(self, "Open the chest again.", { id.Loc.OLAF2_CHEST_CLOSED, id.Loc.OLAF2_CHEST_OPEN }, wp(2740, 10164, 0))
    :addRequirements({ FreeInventorySlotRequirement:new(5) })
  self.condstep_CrossBridge = ConditionalStep:new(self, self.condstep_UseKey, "Fallback")
    :addStep(
      Logic.AND(Logic.NOT(self.objreq_6xRope), Logic.NOT(self.varreq_Bridge1Repaired), Logic.NOT(self.varreq_Bridge2Repaired)),
      self.step_BridgeCollectRope
    )
    :addStep(
      Logic.AND(Logic.NOT(self.objreq_2xRottenBarrel), Logic.NOT(self.varreq_Bridge1Repaired), Logic.NOT(self.varreq_Bridge2Repaired)),
      self.step_BridgeCollectBarrel
    )
    :addStep(VarRequirement:new("OPTION_RUN", 1, "==", "VarPlayer"), self.step_TurnOffRun)
    :addStep(Logic.NOT(self.varreq_Bridge1Repaired), self.step_BridgeRepair1)
    :addStep(Logic.AND(Logic.NOT(self.varreq_Bridge2Repaired), Logic.NOT(self.objreq_3xRope)), self.step_Collect3Ropes)
    :addStep(Logic.AND(Logic.NOT(self.varreq_Bridge2Repaired), Logic.NOT(self.objreq_RottenBarrel)), self.step_Collect1Barrel)
    :addStep(Logic.NOT(self.varreq_Bridge2Repaired), self.step_BridgeRepair2)
    :addStep(Logic.AND(self.varreq_Bridge2Repaired, Logic.NOT(self.interfacereq_Key)), self.step_OpenGate)
  self.puzzlewrapperstep_Bridge = PuzzleWrapperStep:new(self, self.condstep_CrossBridge, self.puzzlewrapperstep_BridgeHint)
  self.step_StartQuest = NpcStep:new(self, "Speak to Olaf Hradson on the coast to the north-west of Rellekka.", npc_Olaf.id, npc_Olaf.loc)
    :addDialogStep("Accept quest")
  self.step_ReturnToOlaf = NpcStep:new(self, "Return and talk to Olaf.", npc_Olaf.id, npc_Olaf.loc)
  self.step_GiveFood = NpcStep:new(self, "Talk to Olaf again.", npc_Olaf.id, npc_Olaf.loc):addDialogStep("Not a chance.")
  self.step_DigSnow =
    LocStep:new(self, "Go east up the mountain and dig the Deep Snow next to the windswept tree.", loc_DeepSnow.id, loc_DeepSnow.loc)
  self.condstep_DeliverLogs =
    ConditionalStep:new(self, self.step_GiveOlafLogs, "")
      :addStep(Logic.NOT(ItemRequirement:new("id.Obj.OLAF_WINDSWEPT_LOGS", id.Obj.OLAF_WINDSWEPT_LOGS, 1)), self.step_ChopTree)
  self.condstep_DeliverCarvings = ConditionalStep:new(self, self.step_Volf, "")
    :addStep(
      Logic.OR(
        Logic.AND(Logic.NOT(self.objreq_CrudeCarving), VarRequirement:new("OLAF_INGRID_QUEST", 0, "==", "VarPlayer")),
        Logic.AND(Logic.NOT(self.objreq_CruderCarving), VarRequirement:new("OLAF_VOLF_QUEST", 0, "==", "VarPlayer"))
      ),
      self.step_RetrieveCarvings
    )
    :addStep(Logic.OR(self.objreq_CrudeCarving, VarRequirement:new("OLAF_INGRID_QUEST", 2, "<", "VarPlayer")), self.step_Ingrid)
  self.condstep_Fire = ConditionalStep:new(self, self.step_UsePlanks, ""):addStep(Logic.NOT(self.objreq_DampPlanks), self.step_ReturnToOlaf)
  self.condstep_FinishQuest = ConditionalStep:new(self, self.step_OpenChestAgain, "")
    :addStep(Logic.NOT(self.inCaveZone), self.step_DigSnow)
    :addStep(
      Logic.AND(self.zonereq_InBrine1, Logic.NOT(self.interfacereq_SkullPuzzle), Logic.NOT(self.varreq_GateCompleted)),
      self.step_SearchPicture
    )
    :addStep(self.interfacereq_SkullPuzzle, self.puzzlewrapperstep_SkullPuzzle)
    :addStep(Logic.AND(self.varreq_GateCompleted, self.zonereq_InBrine1, Logic.NOT(self.zonereq_InBrine2)), self.step_OpenSkullDoor)
    :addStep(Logic.AND(Logic.NOT(self.objreq_Key), Logic.NOT(self.objreq_KeyOnGround), self.zonereq_InBrine2), self.step_KillSkeleton)
    :addStep(Logic.AND(self.objreq_KeyOnGround, Logic.NOT(self.objreq_Key), self.zonereq_InBrine2), self.step_Key)
    :addStep(Logic.AND(self.objreq_Key, self.zonereq_InBrine2), self.puzzlewrapperstep_Bridge)
    :addStep(Logic.AND(self.zonereq_InBridge, VarRequirement:new("OPTION_RUN", 1, "==", "VarPlayer")), self.step_KeepWalk)
    :addStep(self.req_RestoreRun, self.step_TurnOnRun)
    :addStep(
      Logic.AND(self.zonereq_InBrine3, Logic.NOT(self.npcreq_Ulfric), VarRequirement:new("OLAF2_KILLED_ULFRIC", 0, "==", "VarPlayer")),
      self.step_OpenChest
    )
    :addStep(self.npcreq_Ulfric, self.step_KillUlfric)
end

---@return table<integer, Step>
function OlafsQuest:loadSteps()
  return {
    [0] = self.step_StartQuest,
    [10] = self.condstep_DeliverLogs,
    [20] = self.condstep_DeliverCarvings,
    [30] = self.step_ReturnToOlaf,
    [40] = self.condstep_Fire,
    [50] = self.step_GiveFood,
    [60] = self.step_DigSnow,
    [70] = self.condstep_FinishQuest,
  }
end

---@return Section[]
function OlafsQuest:getSections()
  return {
    Section:new("Helping Olaf", {
      self.step_StartQuest,
      self.step_ChopTree,
      self.step_GiveOlafLogs,
      self.step_RetrieveCarvings,
      self.step_Ingrid,
      self.step_Volf,
      self.step_ReturnToOlaf,
      self.step_UsePlanks,
      self.step_GiveFood,
    }, {}, {}),
    Section:new("Exploring the Cave", {
      self.step_DigSnow,
      self.step_SearchPicture,
      self.puzzlewrapperstep_SkullPuzzle,
      self.step_OpenSkullDoor,
      self.step_KillSkeleton,
      self.step_Key,
      self.puzzlewrapperstep_BridgeHint,
      self.puzzlewrapperstep_BridgeCollectRope,
      self.puzzlewrapperstep_BridgeCollectBarrel,
      self.puzzlewrapperstep_TurnOffRun,
      self.puzzlewrapperstep_BridgeRepair1,
      self.puzzlewrapperstep_Collect3Rope,
      self.puzzlewrapperstep_Collect1Barrel,
      self.puzzlewrapperstep_BridgeRepair2,
      self.puzzlewrapperstep_OpenGate,
      self.puzzlewrapperstep_UseKey,
      self.step_KeepWalk,
      self.step_TurnOnRun,
      self.step_OpenChest,
      self.step_KillUlfric,
      self.step_OpenChestAgain,
    }, {
      self.freeSlots,
      self.objreq_Weapons,
    }, {
      self.objreq_Food,
    }),
  }
end

---@return Reward[]
function OlafsQuest:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.DEFENCE, 12000),
    Reward:item("coins", 20000, id.Obj.COINS),
    Reward:item("ruby", 4, id.Obj.RUBY),
    Reward:new("Access to brine rat cave"),
  }
end

function OlafsQuest:sidebarPuzzleHint(hintText)
  local Settings = require("src/core/settings")
  local hintStep = Step:new(self, hintText)
  local originalIsVisible = hintStep.isVisible

  function hintStep:isVisible() return not Settings.get("solvePuzzles") and originalIsVisible(self) end

  return hintStep
end

return OlafsQuest
