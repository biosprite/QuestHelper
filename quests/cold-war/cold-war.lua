local CombatEncounter = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local UI = require("src/ui/main")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local var_BuildMode = "CONSTRUCTION_HOUSE_EDIT_MODE_STATE"
local var_EmotePuzzleStatus = "PENG_EMOTE_CHECK"
---@type Zone
local zone_ChickenPen = Zone:new(wp(3203, 3284), wp(3211, 3287))
---@type Zone
local zone_FarmhouseRoom1 = Zone:new(wp(3203, 3288), wp(3207, 3293))
local npc = {
  Fred = { id = id.NPC.FRED_THE_FARMER, loc = wp(3204, 3292) },
  LarryIceberg = { id = id.NPC.PENG_MULTI_LARRY_ICE, loc = wp(2661, 3990, 1) },
  LarryLumbridge = { id = id.NPC.PENG_MULTI_LARRY_LUMB, loc = wp(3185, 3292) },
  LarryZoo = { id = id.NPC.PENG_MULTI_LARRY_ZOO, loc = wp(2596, 3266) },
}
local obj = {
  MoltenGlass = id.Obj.MOLTEN_GLASS,
  OakPlank = id.Obj.PLANK_OAK,
  RingOfCharos = { id.Obj.RING_OF_CHAROS, id.Obj.RING_OF_CHAROS_UNLOCKED, id.Obj.MOB_RING_OF_CHAROS_UNLOCKED },
}
local loc = {
  BoatToIceberg = { id = id.Loc.PENG_BOAT_RELL, loc = wp(2708, 3732) },
  ClockmakersBench3or4 = {
    id = { id.Loc.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_3, id.Loc.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_4 },
  },
  ConstructionWorkbench = { id = id.Loc.CONSTRUCTION_HOUSING_WORKBENCH, loc = wp(2941, 3229) },
  PenguinBaseDoor = { id = id.Loc.PENG_BASE_DOOR, loc = wp(2654, 10382) },
  PenguinWarDoor = { id = id.Loc.PENG_BASE_WAR_DOOR, loc = wp(2671, 10418) },
  SnowyBirdHide = { id = id.Loc.PENG_OBSERVER_CABIN_BUILT_SNOWY, loc = wp(2664, 3990, 1) },
}

local textMap_PENG_EMOTE_1 = {
  values = {
    [1] = "Shiver",
    [2] = "Twirl",
    [3] = "Clap",
    [4] = "Bow",
    [5] = "Cheer",
    [6] = "Wave",
    [7] = "Preen",
    [8] = "Flap",
  },
  components = {
    [1] = id.Component.PENG_EMOTE__EMOTE_BUTTON_1,
    [2] = id.Component.PENG_EMOTE__EMOTE_BUTTON_2,
    [3] = id.Component.PENG_EMOTE__EMOTE_BUTTON_3,
    [4] = id.Component.PENG_EMOTE__EMOTE_BUTTON_4,
    [5] = id.Component.PENG_EMOTE__EMOTE_BUTTON_5,
    [6] = id.Component.PENG_EMOTE__EMOTE_BUTTON_6,
    [7] = id.Component.PENG_EMOTE__EMOTE_BUTTON_7,
    [8] = id.Component.PENG_EMOTE__EMOTE_BUTTON_8,
  },
}

local textVariables = {
  ["PENG_EMOTE_1"] = {
    varType = "VarPlayer",
    config = "PENG_EMOTE_1",
    fallback = "UNKNOWN",
    mapping = textMap_PENG_EMOTE_1,
  },
  ["PENG_EMOTE_2"] = {
    varType = "VarPlayer",
    config = "PENG_EMOTE_2",
    fallback = "UNKNOWN",
    mapping = textMap_PENG_EMOTE_1,
  },
  ["PENG_EMOTE_3"] = {
    varType = "VarPlayer",
    config = "PENG_EMOTE_3",
    fallback = "UNKNOWN",
    mapping = textMap_PENG_EMOTE_1,
  },
}

local function fnMappedValue(token)
  local mapping = textVariables[token]
  local source = mapping and var and var[mapping.varType]
  local variable = source and source[mapping.config]
  return mapping, variable and variable.value
end

local function fnBindVarMapping(step, instruction, buttonToken)
  local previousRefresh = step.refresh
  if instruction then
    function step:getActiveText()
      return (
        instruction:gsub("{{([%a_][%w_]*)}}", function(token)
          local mapping, value = fnMappedValue(token)
          if not mapping then return "{{" .. token .. "}}" end
          return mapping.mapping.values[value] or mapping.fallback
        end)
      )
    end
  end
  function step:refresh(...)
    if previousRefresh then previousRefresh(self, ...) end
    if buttonToken then
      local mapping, value = fnMappedValue(buttonToken)
      local componentId = mapping and mapping.mapping.components[value] or nil
      if self._questBuilderWidgetButton ~= componentId then
        self:clear()
        self.staticIds = componentId and { componentId } or {}
        self._questBuilderWidgetButton = componentId
      end
    end
    if instruction then
      local activeText = self:getActiveText()
      if self._questBuilderCurrentText ~= activeText then
        self._questBuilderCurrentText = activeText
        UI:refreshDetail()
      end
    end
  end
end

---@class ColdWar: QuestHelper
---@field reqs table<string, any>
local ColdWar = QuestHelper:new("Cold War", "COLD_WAR")

---@return nil
function ColdWar:setupRequirements()
  self.reqs = {
    ifacereq_FurnitureStorageOpen = WidgetRequirement:new("interface", id.Interface.HOUSE_FURNITURE_DROPDOWN, true, false),
    invreq_1Slot = FreeInventorySlotRequirement:new(1),
    locreq_ClockmakersBench3or4 = LocRequirement:new("Access to a clockmakers bench 3 or 4", loc.ClockmakersBench3or4.id),
    locreq_FarmFrontDoorClosed = LocRequirement:new("Farm door closed", id.Loc.BUILD_IMP_LUMBRIDGE_DOOR1_CLOSED)
      :addCoords({ wp(3206, 3287) }),
    locreq_FarmRoomDoorClosed = LocRequirement:new("Farm room door closed", id.Loc.BUILD_IMP_LUMBRIDGE_DOOR1_CLOSED)
      :addCoords({ wp(3207, 3291) }),
    locreq_HouseExitPortal = LocRequirement:new("House exit portal visible", {
      id.Loc.CONSTRUCTION_HOUSE_FURNITURE_EXIT_PORTAL,
      id.Loc.CONSTRUCTION_HOUSE_FURNITURE_EXIT_PORTAL_TEAK,
      id.Loc.CONSTRUCTION_HOUSE_FURNITURE_EXIT_PORTAL_MAHOGANY,
      id.Loc.CONSTRUCTION_HOUSE_FURNITURE_EXIT_PORTAL_MARBLE,
    }),
    locreq_PenguinFirstDoorClosed = LocRequirement:new("Penguin first door closed", loc.PenguinBaseDoor.id):addCoords({ wp(2654, 10382) }),
    npcreq_FredInChickenPen = NpcRequirement:new("Fred in chicken pen", npc.Fred.id, zone_ChickenPen),
    npcreq_FredInRoom1 = NpcRequirement:new("Fred in room 1", npc.Fred.id, zone_FarmhouseRoom1),
    objreq_Bongos = ItemRequirement:new("Penguin bongos", id.Obj.PENG_BONGOS),
    objreq_ClockmakerBench3or4 = ItemRequirement:new(
      "Clockmaker's bench 3 or 4",
      { id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_3, id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_4 }
    ),
    objreq_Clockwork = ItemRequirement:new("Clockwork", id.Obj.POH_CLOCKWORK_MECHANISM),
    objreq_ClockworkSuit = ItemRequirement:new("Clockwork suit", id.Obj.PENG_SUIT_UNWOUND),
    objreq_ClockworkSuitBank = ItemRequirement:new("Clockwork suit in bank", id.Obj.PENG_SUIT_UNWOUND):alsoCheckBank(),
    objreq_Cowbell = ItemRequirement:new("Cowbell", id.Obj.PENG_COWBELL),
    objreq_Featherx5 = ItemRequirement:new("Feathers", id.Obj.FEATHER, 5),
    objreq_KGPID = ItemRequirement:new("Kgp id card", id.Obj.PENG_ID),
    objreq_Leather = ItemRequirement:new("Leather", id.Obj.LEATHER),
    objreq_MahoganyPlank = ItemRequirement:new("Mahogany plank", id.Obj.PLANK_MAHOGANY),
    objreq_MissionReportLumbridge = ItemRequirement:new("Mission report (Lumbridge)", id.Obj.PENG_REPORT_2),
    objreq_MissionReportNoodle = ItemRequirement:new("Mission report (Noodle)", id.Obj.PENG_REPORT_3),
    objreq_MissionReportZoo = ItemRequirement:new("Mission report (Zoo)", id.Obj.PENG_REPORT_1),
    objreq_OakPlankx4 = ItemRequirement:new("Oak plank", obj.OakPlank, 4),
    objreq_OakPlankx10 = ItemRequirement:new("Oak planks", obj.OakPlank, 10),
    objreq_Plank = ItemRequirement:new("Plank", id.Obj.WOODPLANK),
    objreq_Silk = ItemRequirement:new("Silk", id.Obj.SILK),
    objreq_SteelBar = ItemRequirement:new("Steel bar", id.Obj.STEEL_BAR),
    objreq_SteelNailsx10 = ItemRequirement:new("Steel nails", id.Obj.NAILS, 10),
    objreq_SwampTar = ItemRequirement:new("Swamp tar", id.Obj.SWAMP_TAR),
    questreq_Construction = QuestRequirement:new("QUEST_CONSTRUCTION_TUTORIAL", "Completion of the There's No Place Like Home... quest"),
    questreq_Creature = QuestRequirement:new("CREATURE_OF_FENKENSTRAIN", "completion of the Creature of Fenkenstrain quest"),
    req_zFood = Requirement:new("Food (for low-level players)"):setGearPreference("food"),
    req_zWeapons = Requirement:new("Combat gear"):setGearPreference("combat"),
    skillreq_Fishing = SkillRequirement:new(SkillType.FISHING, 23, false, "23 Fishing"):ironman():setNote("To easily obtain a raw cod."),
    skillreq_Thieving = SkillRequirement:new(SkillType.THIEVING, 15, true, "15 Thieving"),
    varreq_IsPenguin = VarRequirement:new("PENG_TRANSMOG", 1, "==", "VarPlayer", "Is penguin"),
    varreq_NotUsedTeleport = VarRequirement:new("PENG_TELEPORT_CHECK", 0, "==", "VarPlayer", "Not used teleport"),
    varreq_PerformingEmote = VarRequirement:new("PENG_DOING_GREETING", 1, "==", "VarPlayer", "Performing emotes"),
    wornreq_RingOfCharos = WornRequirement:new("Ring of Charos (equipped)", obj.RingOfCharos, { "RING" }),
    zonereq_InAgilityCourse = ZoneRequirement:new(
      { Zone:new(wp(2624, 4032, 1), wp(2671, 4088, 1)), Zone:new(wp(2624, 4032), wp(2671, 4088)) },
      false,
      "In agility course"
    ),
    zonereq_InAgilityCourseEnd = ZoneRequirement:new(Zone:new(wp(2652, 4024, 1), wp(2671, 4042, 1)), false, "At end of course"),
    zonereq_InAgilityStartingArea = ZoneRequirement:new({
      Zone:new(wp(2637, 4032, 1), wp(2651, 4057, 1)),
      Zone:new(wp(2623, 4028, 1), wp(2636, 4055, 1)),
      Zone:new(wp(2652, 4043), wp(2652, 4057)),
    }, false, "In agility starting area"),
    zonereq_InCrusherArea = ZoneRequirement:new(Zone:new(wp(2630, 4054), wp(2635, 4055)), false, "In crusher area"),
    zonereq_InFarmhouseRoom1 = ZoneRequirement:new(zone_FarmhouseRoom1, false, "In farmhouse room 1"),
    zonereq_InFarmhouseRoom2 = ZoneRequirement:new(Zone:new(wp(3208, 3288), wp(3211, 3293)), false, "In farmhouse room 2"),
    zonereq_InFirstRoomPenguinBase = ZoneRequirement:new(Zone:new(wp(2640, 10378), wp(2653, 10385)), false, "In first room penguin base"),
    zonereq_InLumbridgeSheepPen = ZoneRequirement:new(
      { Zone:new(wp(3184, 3288), wp(3202, 3296)), Zone:new(wp(3190, 3287), wp(3202, 3287)) },
      false,
      "In sheep pen"
    ),
    zonereq_InPenguinBase = ZoneRequirement:new(Zone:new(wp(2631, 10370), wp(2684, 10430)), false, "In penguin base"),
    zonereq_InPenguinEnclosureZoo = ZoneRequirement:new(
      { Zone:new(wp(2592, 3267), wp(2595, 3274)), Zone:new(wp(2594, 3275)), Zone:new(wp(2596, 3268), wp(2597, 3271)) },
      false,
      "In penguin enclosure at zoo"
    ),
    zonereq_InPingPongRoom = ZoneRequirement:new(Zone:new(wp(2663, 10393), wp(2672, 10399)), false, "In Ping and Pong's room"),
    zonereq_InSecondRoomPenguinBase = ZoneRequirement:new(Zone:new(wp(2632, 10381), wp(2639, 10403)), false, "In penguin base second room"),
    zonereq_OnIceberg = ZoneRequirement:new(Zone:new(wp(2626, 3978, 1), wp(2681, 4016, 1)), false, "On iceberg"),
    zonereq_PassedBlastDoors = ZoneRequirement:new(Zone:new(wp(2635, 10409), wp(2684, 10430)), false, "Passed blast doors in penguin base"),
  }
  self.reqs.req_CreateMahoganyPlank = Logic.AND(
    SkillRequirement:new(SkillType.CONSTRUCTION, 60, true, "60 Construction"),
    SkillRequirement:new(SkillType.WOODCUTTING, 60, true, "60 Woodcutting")
  )
    :ironman()
    :setNote("To easily obtain mahogany and convert into a plank; alternatively obtain a mahogany plank from the Carnillean Rising quest.")
  self.reqs.req_RawCodOrRing = Logic.OR(ItemRequirement:new("Raw cod", id.Obj.RAW_COD), self.reqs.wornreq_RingOfCharos)
  self.reqs.req_ReturnToMainCorridorFromAgility = Logic.OR(
    Logic.OR(self.reqs.zonereq_InAgilityCourse, self.reqs.zonereq_InSecondRoomPenguinBase),
    Logic.AND(self.reqs.zonereq_InFirstRoomPenguinBase, self.reqs.locreq_PenguinFirstDoorClosed)
  )
  self.reqs.req_SmithSteelBar = Logic.AND(
    SkillRequirement:new(SkillType.SMITHING, 20, true, "20 Smithing"),
    SkillRequirement:new(SkillType.MINING, 20, true, "20 Mining")
  )
    :ironman()
    :setNote("To be able to smelt a steel bar from scratch; alternatively there is a steel bar spawn in the Wilderness west ruins.")
  self.reqs.req_SteelBarOrClockwork = Logic.OR(self.reqs.objreq_SteelBar, self.reqs.objreq_Clockwork)
  self.reqs.req_zClockmakersBench = Logic.OR(
    Logic.AND(ItemRequirement:new("Oak planks", obj.OakPlank, 12), ItemRequirement:new("Molten glass", obj.MoltenGlass, 3)),
    self.reqs.locreq_ClockmakersBench3or4
  )
  self.reqs.zonereq_OnIcebergOrInPenguinBaseOrInAgilityCourse =
    Logic.OR(self.reqs.zonereq_OnIceberg, self.reqs.zonereq_InPenguinBase, self.reqs.zonereq_InAgilityCourse)
end

---@return Requirement[]
function ColdWar:getRequiredItems()
  return {
    self.reqs.objreq_Featherx5,
    self.reqs.objreq_Leather,
    self.reqs.objreq_MahoganyPlank,
    self.reqs.objreq_OakPlankx10,
    self.reqs.objreq_Plank,
    self.reqs.objreq_Silk,
    self.reqs.objreq_SteelNailsx10,
    self.reqs.objreq_SwampTar,
    self.reqs.req_RawCodOrRing,
    self.reqs.req_SteelBarOrClockwork,
    self.reqs.req_zWeapons,
  }
end

---@return Requirement[]
function ColdWar:getRecommendedItems()
  return {
    self.reqs.req_zFood,
  }
end

---@return SkillRequirement[]
function ColdWar:getSkillRequirements()
  return {
    SkillRequirement:new(SkillType.AGILITY, 30, false, "30 Agility"),
    SkillRequirement:new(SkillType.CONSTRUCTION, 34, false, "34 Construction"),
    SkillRequirement:new(SkillType.CRAFTING, 30, false, "30 Crafting"),
    self.reqs.skillreq_Fishing,
    SkillRequirement:new(SkillType.HUNTER, 10, false, "10 Hunter"),
    self.reqs.skillreq_Thieving,
  }
end

---@return Requirement[]
function ColdWar:getGeneralRequirements()
  return {
    self.reqs.questreq_Construction,
    self.reqs.req_CreateMahoganyPlank,
    self.reqs.req_SmithSteelBar,
  }
end

---@return CombatEncounter[]
function ColdWar:getCombatRequirements()
  return {
    CombatEncounter:new(
      "Icelord",
      { id.NPC.PENG_ICELORD_WARRIOR01, id.NPC.PENG_ICELORD_WARRIOR02, id.NPC.PENG_ICELORD_WARRIOR03, id.NPC.PENG_ICELORD_WARRIOR04 },
      42
    ),
  }
end

---@return nil
function ColdWar:setupSteps()
  local reqs = self.reqs
  -- Helper Steps --
  self.step_ClimbStile = LocStep
    :new(self, "Climb over the stile into the Lumbridge sheep pen.", id.Loc.HUMAN_WOODEN_FENCE_STY_V1, wp(3199, 3286))
    :addCoords({ wp(3199, 3286) })
    :addTele()

  self.step_InvestigateAvalanche =
    LocStep:new(self, "Investigate the avalanche to enter the penguin base.", id.Loc.PENG_AVAL_L, wp(2636, 4010, 1))

  self.step_OpenPenguinAgilityDoor = LocStep:new(self, "Open the western door.", id.Loc.PENG_BASE_DOOR_AGILITY, wp(2640, 10382))
  self.step_OpenPenguinBaseDoor = LocStep:new(self, "Open the door.", loc.PenguinBaseDoor.id, loc.PenguinBaseDoor.loc)
  self.step_OpenPenguinBaseDoor3 = LocStep:new(self, "Open the first door to the west.", loc.PenguinBaseDoor.id, loc.PenguinBaseDoor.loc)
  self.step_ReturnToIceberg =
    LocStep
      :new(self, "Travel to the iceberg using the boat on the docks north-east of Rellekka.", loc.BoatToIceberg.id, loc.BoatToIceberg.loc)
      :addTele()

  self.step_ReturnToIceberg2 =
    LocStep
      :new(self, "Travel to the iceberg using the boat on the docks north-east of Rellekka.", loc.BoatToIceberg.id, loc.BoatToIceberg.loc)
      :addTele()
      :addDialogStep("Yes")

  self.step_ReturnToIceberg6 =
    LocStep
      :new(self, "Travel to the iceberg using the boat on the docks north-east of Rellekka.", loc.BoatToIceberg.id, loc.BoatToIceberg.loc)
      :addTele()
      :addRequirements(reqs.objreq_ClockworkSuit)

  self.step_TalkToKGPAgent = NpcStep:new(self, "Talk to the KGP agent.", id.NPC.PENG_MULTI_KGP_AVALANCHE, wp(2639, 4008, 1))
  self.step_TalkToKGPAgentInBase = NpcStep:new(self, "Talk to the KGP agent.", id.NPC.PENG_KGP_INTERROGATION_ROOM, wp(2641, 10381))
  self.step_TalkToLarryIceberg = NpcStep:new(self, "Talk to Larry on the iceberg.", npc.LarryIceberg.id, npc.LarryIceberg.loc)
  self.step_TalkToLarryLumbridge =
    NpcStep:new(self, "Talk to Larry in the Lumbridge sheep pen.", npc.LarryLumbridge.id, npc.LarryLumbridge.loc)

  self.step_TalkToLarryRellekka =
    NpcStep:new(self, "Talk to Larry on the docks north-east of Rellekka.", id.NPC.PENG_MULTI_LARRY_RELL, wp(2707, 3734)):addTele()

  self.step_TalkToLarryZoo = NpcStep:new(self, "Talk to Larry at Ardougne Zoo.", npc.LarryZoo.id, npc.LarryZoo.loc):addTele()

  self.step_TalkToNoodle = NpcStep:new(self, "Talk to Noodle.", id.NPC.PENG_NOODLE_MULTI, wp(2645, 4002, 1))
  self.step_TalkToPenguinEnclosure = NpcStep:new(self, "Talk to the penguin in the enclosure.", id.NPC.PENG_ZOO, wp(2596, 3270))
  self.step_TalkToPingPong = NpcStep:new(self, "Talk to Ping or Pong.", { id.NPC.PENG_PONG_MULTI, id.NPC.PENG_PING_MULTI }, wp(2671, 10396))
    :setAllowMultipleHighlights(false)

  self.step_TalkToSheepPenguin =
    NpcStep:new(self, "Talk to the penguins that are disguised as a sheep.", id.NPC.SHEEP_SHEARER_THE_THING, wp(3198, 3294)):setRightClick()

  self.step_ToggleBuildMode = WidgetStep:new(self, "Toggle build mode.", id.Component.POH_HOUSE_CONTROLS__EDIT_HOUSE_BUTTON_LAYER_BUILD)
  self.step_TuxedoTimeLarryZoo = NpcStep
    :new(self, "Right-click Larry and select the Tuxedo-time option.", npc.LarryZoo.id, npc.LarryZoo.loc)
    :setRightClick()
    :addTele()
    :addRequirements(reqs.objreq_ClockworkSuit)

  self.step_UseEnclosureDoor =
    LocStep:new(self, "Open the door to the penguin enclosure.", id.Loc.PENG_ARDOUGNE_ENCLOSURE_DOOR, wp(2594, 3266))

  self.step_TalkToLarryZoo3 = self.step_TalkToLarryZoo:copy():addDialogStep("Cold War", "Yes"):addRequirements({
    reqs.objreq_ClockworkSuit,
    WornRequirement:except("Nothing equipped in hands or cape slots", nil, { "MAINHAND", "OFFHAND", "CAPE" }),
    reqs.invreq_1Slot,
  })

  self.step_EnterPenguinEnclosureZoo1 =
    ConditionalStep
      :new(self, self.step_UseEnclosureDoor, "Have Larry put you into the penguin suit at Ardougne Zoo then enter the penguin enclosure.")
      :addStep(Logic.AND(VarRequirement:new("PENG_EMOTE_CHAT"), Logic.NOT(reqs.varreq_IsPenguin)), self.step_TalkToLarryZoo3)
      :addStep(Logic.AND(VarRequirement:new("PENG_EMOTE_CHAT", 1), Logic.NOT(reqs.varreq_IsPenguin)), self.step_TuxedoTimeLarryZoo)

  self.step_PuzzleEmoteHint = Step:new(self, "Perform the emotes that you saw in the earlier cutscene.")
  self.step_PuzzleEmote1 = WidgetStep:new(self, "Perform the correct emote.", {})
  fnBindVarMapping(self.step_PuzzleEmote1, "Perform the {{PENG_EMOTE_1}} emote.", "PENG_EMOTE_1")

  self.step_PuzzleEmote2 = WidgetStep:new(self, "Perform the correct emote.", {})
  fnBindVarMapping(self.step_PuzzleEmote2, "Perform the {{PENG_EMOTE_2}} emote.", "PENG_EMOTE_2")

  self.step_PuzzleEmote3 = WidgetStep:new(self, "Perform the correct emote.", {})
  fnBindVarMapping(self.step_PuzzleEmote3, "Perform the {{PENG_EMOTE_3}} emote.", "PENG_EMOTE_3")

  self.step_ClimbStileExit = self.step_ClimbStile:copy():setText("Climb over the stile to exit the Lumbridge sheep pen.")

  self.step_TalkToPenguinEnclosure4 = self.step_TalkToPenguinEnclosure:copy():addDialogStep("I lost"):addRequirements(reqs.invreq_1Slot)

  self.step_UseEnclosureDoor5 = self.step_UseEnclosureDoor:copy():addRequirements(reqs.invreq_1Slot)

  self.step_TuxedoTimeLarryZoo3 =
    self.step_TuxedoTimeLarryZoo:copy():setText("Right-click Larry at Ardougne Zoo and select the Tuxedo-time option.")

  self.step_EnterPenguinEnclosureZoo3 =
    ConditionalStep
      :new(self, self.step_UseEnclosureDoor5, "Have Larry put you into the penguin suit at Ardougne Zoo then enter the penguin enclosure.")
      :addStep(Logic.AND(VarRequirement:new("PENG_EMOTE_CHAT"), Logic.NOT(reqs.varreq_IsPenguin)), self.step_TalkToLarryZoo)
      :addStep(Logic.AND(VarRequirement:new("PENG_EMOTE_CHAT", 1), Logic.NOT(reqs.varreq_IsPenguin)), self.step_TuxedoTimeLarryZoo3)

  self.step_LostZooMissionReport =
    ConditionalStep:new(self, self.step_TalkToPenguinEnclosure4, "Retrieve the mission report from the penguin at Ardougne Zoo.")
      :addStep(Logic.AND(reqs.zonereq_OnIceberg, reqs.varreq_IsPenguin), self.step_TalkToLarryIceberg)
      :addStep(Logic.AND(reqs.zonereq_InLumbridgeSheepPen, reqs.varreq_IsPenguin), self.step_TalkToLarryLumbridge)
      :addStep(Logic.NOT(reqs.zonereq_InPenguinEnclosureZoo), self.step_EnterPenguinEnclosureZoo3)
      :setVisibleWhen(Logic.NOT(reqs.objreq_MissionReportZoo))

  self.step_LeavePenguinBaseToIceberg =
    LocStep:new(self, "Leave the base using the southern door.", id.Loc.PENG_BASE_DOUBLE_DOOR_MID, wp(2658, 10370))

  self.step_PuzzleAgilityHint = Step:new(self, "Complete the penguin agility course.")
  self.step_TuxedoTimeLarryLumbridge =
    NpcStep:new(self, "Right-click Larry and select the Tuxedo-time option.", npc.LarryLumbridge.id, npc.LarryLumbridge.loc)
      :setRightClick()
      :addRequirements(reqs.objreq_ClockworkSuit)

  self.step_TalkToSheepPenguin4 = self.step_TalkToSheepPenguin:copy():addRequirements(reqs.invreq_1Slot)

  self.step_RemovePenguinSuitZoo = ConditionalStep
    :new(self, self.step_TalkToLarryZoo, "Have Larry remove the penguin suit in Ardougne Zoo.")
    :addStep(reqs.zonereq_InPenguinEnclosureZoo, self.step_UseEnclosureDoor)

  self.step_EnterSheepPenAndPenguinify4 =
    ConditionalStep:new(self, self.step_TuxedoTimeLarryLumbridge, "Enter the Lumbridge sheep pen and have Larry turn you into a penguin.")
      :addStep(Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), self.step_ClimbStileExit)

  self.step_LostLumbridgeMissionReport =
    ConditionalStep:new(self, self.step_TalkToSheepPenguin4, "Retrieve the mission report from the Lumbridge penguins.")
      :addStep(
        Logic.AND(reqs.varreq_IsPenguin, Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), Logic.NOT(reqs.zonereq_OnIceberg)),
        self.step_RemovePenguinSuitZoo
      )
      :addStep(Logic.AND(reqs.zonereq_OnIceberg, reqs.varreq_IsPenguin), self.step_TalkToLarryIceberg)
      :addStep(
        Logic.OR(Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), Logic.AND(reqs.zonereq_InLumbridgeSheepPen, Logic.NOT(reqs.varreq_IsPenguin))),
        self.step_EnterSheepPenAndPenguinify4
      )
      :setVisibleWhen(Logic.NOT(reqs.objreq_MissionReportLumbridge))

  self.step_OpenPenguinBardDoor = LocStep:new(self, "Open the door.", id.Loc.PENG_BASE_DOOR_BARD, wp(2662, 10396))
  self.step_ReturnToIceberg4 = self.step_ReturnToIceberg:copy():addDialogStep("Yes"):addRequirements(reqs.objreq_ClockworkSuit)

  self.step_RetrieveClockworkSuitFromBank = Step:new(self, "Retrieve the clockwork suit from the bank.")
    :setVisibleWhen(Logic.AND(reqs.objreq_ClockworkSuitBank, Logic.NOT(reqs.objreq_ClockworkSuit)))

  self.step_PlaceBench = Step:new(self, "Place a clockmaker's bench 3 or 4 into the house.")
  self.step_ConstructBench1 = LocStep:new(
    self,
    "Construct a clockmaker's bench 1 on the construction workbench in Rimmington.",
    loc.ConstructionWorkbench.id,
    loc.ConstructionWorkbench.loc
  )
    :addTele()
    :addRequirements(reqs.objreq_OakPlankx4)
    :makes(id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_1)

  self.step_ConstructBench2 = LocStep:new(
    self,
    "Construct a clockmaker's bench 2 on the construction workbench.",
    loc.ConstructionWorkbench.id,
    loc.ConstructionWorkbench.loc
  )
    :addRequirements({
      reqs.objreq_OakPlankx4,
      ItemRequirement:new("Molten glass", obj.MoltenGlass),
      ItemRequirement:new("Clockmaker's bench 1", id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_1),
    })
    :makes(id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_2)

  self.step_ConstructBench3 = LocStep:new(
    self,
    "Construct a clockmaker's bench 3 on the construction workbench.",
    loc.ConstructionWorkbench.id,
    loc.ConstructionWorkbench.loc
  )
    :addRequirements({
      reqs.objreq_OakPlankx4,
      ItemRequirement:new("Molten glass", obj.MoltenGlass, 2),
      ItemRequirement:new("Clockmaker's bench 2", id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_2),
    })
    :makes(id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_3)

  self.step_OpenFurnitureStorage = LocStep
    :new(self, "Open the furniture storage.", id.Loc.CONSTRUCTION_HOUSING_FURNITURE_TRUNK, wp(2939, 3220))
    :addRequirements(reqs.objreq_ClockmakerBench3or4)

  self.step_DepositFurniture =
    WidgetStep:new(self, "Deposit the clockmaker's bench into furniture storage.", id.Component.HOUSE_FURNITURE_TRUNK__DEPOSIT_INV_LAYER)
      :addRequirements(reqs.objreq_ClockmakerBench3or4)

  self.step_EnterHouse = LocStep:new(
    self,
    "Go to a house portal and enter a house that will have a clockmaker's bench 3 or 4.",
    id.Loc.CONSTRUCTION_HOUSING_ACCESS_PORTAL_RIMMINGTON,
    wp(2937, 3221)
  )
    :addTele()
    :addRequirements({ reqs.objreq_Plank, reqs.objreq_Silk, reqs.req_SteelBarOrClockwork })

  self.step_ToggleBuildMode1 = self.step_ToggleBuildMode:copy():setText("Toggle build mode on.")

  self.step_GetClockmakerBench = ConditionalStep
    :new(self, self.step_PlaceBench, "Enter a player-owned house that has a clockmaker's bench 3 or 4.")
    :addStep(
      Logic.AND(
        reqs.objreq_OakPlankx4,
        Logic.NOT(
          ItemRequirement:new(
            "id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_1",
            { id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_1, id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_2 }
          )
        ),
        Logic.NOT(reqs.objreq_ClockmakerBench3or4)
      ),
      self.step_ConstructBench1
    )
    :addStep(
      Logic.AND(
        reqs.objreq_OakPlankx4,
        ItemRequirement:new("", obj.MoltenGlass),
        ItemRequirement:new("id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_1", id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_1),
        Logic.NOT(ItemRequirement:new("", id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_2)),
        Logic.NOT(reqs.objreq_ClockmakerBench3or4)
      ),
      self.step_ConstructBench2
    )
    :addStep(
      Logic.OR(
        Logic.AND(reqs.objreq_OakPlankx4, ItemRequirement:new("", obj.MoltenGlass, 2)),
        Logic.AND(ItemRequirement:new("", id.Obj.CONSTRUCTION_HOUSE_FURNITURE_CRAFTING_TABLE_2), Logic.NOT(reqs.objreq_ClockmakerBench3or4))
      ),
      self.step_ConstructBench3
    )
    :addStep(
      Logic.AND(reqs.objreq_ClockmakerBench3or4, Logic.NOT(reqs.locreq_HouseExitPortal), Logic.NOT(reqs.ifacereq_FurnitureStorageOpen)),
      self.step_OpenFurnitureStorage
    )
    :addStep(Logic.AND(reqs.objreq_ClockmakerBench3or4, reqs.ifacereq_FurnitureStorageOpen), self.step_DepositFurniture)
    :addStep(Logic.NOT(reqs.locreq_HouseExitPortal), self.step_EnterHouse)
    :addStep(VarRequirement:new(var_BuildMode), self.step_ToggleBuildMode1)

  self.step_ConstructClockworkSuit = LocStep
    :new(self, "Use the clockmaker's bench to create a clockwork suit.", loc.ClockmakersBench3or4.id)
    :addRequirements({ reqs.objreq_Clockwork, reqs.objreq_Plank, reqs.objreq_Silk })
    :makes(id.Obj.PENG_SUIT_UNWOUND)

  self.step_ToggleBuildMode2 = self.step_ToggleBuildMode:copy():setText("Toggle build mode off.")

  self.step_ConstructClockwork = LocStep:new(self, "Use the clockmaker's bench to make a piece of clockwork.", loc.ClockmakersBench3or4.id)
    :addRequirements(reqs.objreq_SteelBar)
    :makes(id.Obj.POH_CLOCKWORK_MECHANISM)

  self.step_ConstructClockworkSuitSteps =
    ConditionalStep:new(self, self.step_ConstructClockworkSuit, "Construct a clockwork suit on the clockmaker's bench.")
      :addStep(VarRequirement:new(var_BuildMode, 1), self.step_ToggleBuildMode2)
      :addStep(Logic.AND(reqs.objreq_SteelBar, Logic.NOT(reqs.objreq_Clockwork)), self.step_ConstructClockwork)

  self.step_ObtainClockworkSuit = ConditionalStep:new(self, self.step_RetrieveClockworkSuitFromBank)
    :addStep(Logic.NOR(reqs.locreq_ClockmakersBench3or4, reqs.objreq_ClockworkSuitBank), self.step_GetClockmakerBench)
    :addStep(Logic.AND(reqs.locreq_ClockmakersBench3or4, Logic.NOT(reqs.objreq_ClockworkSuitBank)), self.step_ConstructClockworkSuitSteps)

  self.step_TuxedoTimeLarryIceberg =
    NpcStep:new(self, "Right-click Larry and select the Tuxedo-time option.", npc.LarryIceberg.id, npc.LarryIceberg.loc)
      :setRightClick()
      :addRequirements(reqs.objreq_ClockworkSuit)

  self.step_ExitAgilityCourseGate = LocStep:new(self, "Exit via the gate.", id.Loc.PENG_AGILITY_FENCING_DOOR, wp(2652, 4039, 1))
  self.step_EnterCliffDoor = LocStep:new(self, "Enter the door in the cliff.", id.Loc.PENG_CLIFFWALL_DOOR_MID, wp(2643, 4032, 1))
  self.step_OpenPenguinAgilityDoor2 = self.step_OpenPenguinAgilityDoor:copy():setText("Open the door at the southern end of the corridor.")

  self.step_ReturnToMainBaseFromAgility = ConditionalStep:new(self, self.step_OpenPenguinBaseDoor)
    :addStep(
      ZoneRequirement:new({
        Zone:new(wp(2624, 4052), wp(2635, 4057)),
        Zone:new(wp(2624, 4058, 1), wp(2673, 4089, 1)),
        Zone:new(wp(2653, 4042, 1), wp(2673, 4057, 1)),
        Zone:new(wp(2624, 4052, 1), wp(2635, 4057, 1)),
      }),
      self.step_PuzzleAgilityHint
    )
    :addStep(reqs.zonereq_InAgilityCourseEnd, self.step_ExitAgilityCourseGate)
    :addStep(reqs.zonereq_InAgilityStartingArea, self.step_EnterCliffDoor)
    :addStep(reqs.zonereq_InSecondRoomPenguinBase, self.step_OpenPenguinAgilityDoor2)

  self.step_StealCowbell = LocStep:new(
    self,
    "Go to a dairy cow (there is one north-west of the Lumbridge sheep pen) and steal a cowbell from it.",
    { id.Loc.DAIRY_COW, id.Loc.FAIRY_DAIRY_COW },
    wp(3172, 3317)
  )
    :setRightClick()
    :addTele()

  self.step_RemovePenguinSuitZoo2 = ConditionalStep
    :new(self, self.step_TalkToLarryZoo, "Have Larry remove the penguin suit in Ardougne Zoo.")
    :addStep(reqs.zonereq_InPenguinEnclosureZoo, self.step_UseEnclosureDoor)

  self.step_GetCowbellRequirement = Step:new(self, "Train Thieving to level 15 to be able to steal a cowbell.")
  self.step_ObtainCowbell = ConditionalStep:new(self, self.step_StealCowbell, "Obtain a cowbell.")
    :addStep(
      Logic.AND(reqs.varreq_IsPenguin, Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), Logic.NOT(reqs.zonereq_OnIceberg)),
      self.step_RemovePenguinSuitZoo2
    )
    :addStep(Logic.NOT(reqs.skillreq_Thieving), self.step_GetCowbellRequirement)

  self.step_GiveReport = ConditionalStep
    :new(self, self.step_TalkToKGPAgentInBase, "Enter the first room on the west and speak to the KGP Agent.")
    :addStep(Logic.AND(reqs.locreq_PenguinFirstDoorClosed, Logic.NOT(reqs.zonereq_InFirstRoomPenguinBase)), self.step_OpenPenguinBaseDoor)

  -- Remaining steps --
  -- Stage 0 Steps
  self.step_TalkToLarryZoo1 =
    self.step_TalkToLarryZoo:copy():setText("Talk to Larry at Ardougne Zoo and accept the quest."):addDialogStep("Cold War", "Accept Quest")

  -- Stage 5 Steps
  self.step_CoverBirdHide =
    LocStep:new(self, "Attempt to enter the bird hide structure to cover it in snow.", id.Loc.PENG_OBSERVER_CABIN_BUILT, wp(2664, 3990, 1))
      :addDialogStep("Yes")

  self.step_TalkToLarryZoo2 = self.step_TalkToLarryZoo
    :copy()
    :setText("Talk to Larry at Ardougne Zoo with the required materials.")
    :addDialogStep("Cold War", "Yes")
    :addRequirements({ reqs.objreq_OakPlankx10, reqs.objreq_SteelNailsx10 })

  self.step_ReturnToIceberg1 =
    self.step_ReturnToIceberg:copy():addDialogStep("Yes"):addRequirements({ reqs.objreq_OakPlankx10, reqs.objreq_SteelNailsx10 })

  self.step_BuildBirdHide = LocStep
    :new(self, "Use an oak plank on the firm snow patch.", id.Loc.PENG_OBSERVER_CABIN_NOTBUILD, wp(2664, 3990, 1))
    :addRequirements({ reqs.objreq_OakPlankx10, reqs.objreq_SteelNailsx10 })
    :addIcon(id.Obj.PLANK_OAK)

  self.step_Stage5 = ConditionalStep:new(self, self.step_CoverBirdHide)
    :addStep(Logic.AND(reqs.varreq_NotUsedTeleport, Logic.NOT(reqs.zonereq_OnIceberg)), self.step_TalkToLarryZoo2)
    :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg1)
    :addStep(VarRequirement:new("PENG_MULTI_HIDE"), self.step_BuildBirdHide)

  -- Stage 10 Steps
  self.step_CutscenePuzzleHint = LocStep:new(
    self,
    "Enter the snowy bird hide, watch the cutscene, and note down the emotes that you see the penguin perform.",
    loc.SnowyBirdHide.id,
    loc.SnowyBirdHide.loc
  )

  self.step_CutscenePuzzleSolution =
    LocStep:new(self, "Enter the snowy bird hide and watch the cutscene.", loc.SnowyBirdHide.id, loc.SnowyBirdHide.loc)

  self.step_CutscenePuzzle = PuzzleWrapperStep:new(self, self.step_CutscenePuzzleSolution, self.step_CutscenePuzzleHint)
  self.step_Stage10 = ConditionalStep
    :new(self, self.step_CutscenePuzzle, "Enter the snowy bird hide on the iceberg and watch the cutscene.")
    :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg2)

  -- Stage 15 Steps
  self.step_TalkToLarryIceberg1 = self.step_TalkToLarryIceberg:copy():addDialogStep("That's crazy", "It did seem rather suspicious")

  self.step_Stage15 = ConditionalStep:new(self, self.step_TalkToLarryIceberg1, "Talk to Larry on the iceberg.")
    :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg2)

  -- Stage 20 Steps
  self.step_LeaveIceberg =
    LocStep
      :new(self, "Travel using the boat to return to the docks north-east of Rellekka.", id.Loc.PENG_ROW_BOAT_CLICKZONE, wp(2654, 3985, 1))
      :addDialogStep("Yes")

  self.step_Stage20 = ConditionalStep:new(self, self.step_TalkToLarryRellekka, "Talk to Larry on the docks north-east of Rellekka.")
    :addStep(reqs.zonereq_OnIceberg, self.step_LeaveIceberg)

  -- Stage 25 Steps
  self.step_TalkToLarryRellekka2 = self.step_TalkToLarryRellekka:copy():addDialogStep("Yes"):addRequirements(reqs.objreq_ClockworkSuit)

  self.step_Stage25 = ConditionalStep:new(self, self.step_TalkToLarryRellekka2)
    :addStep(Logic.NOT(reqs.objreq_ClockworkSuit), self.step_ObtainClockworkSuit)

  -- Stage 30 Steps
  self.step_TalkToLarryIceberg2 = self.step_TalkToLarryIceberg:copy():addDialogStep("I don't think", "It looks like")

  local guard_ObtainClockworkSuit = ConditionalStep:gated(self, Logic.NOT(reqs.objreq_ClockworkSuit), self.step_ObtainClockworkSuit)
  self.step_Stage30 = guard_ObtainClockworkSuit(
    ConditionalStep:new(self, self.step_TalkToLarryIceberg2):addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg4),
    "Talk to Larry on the iceberg."
  )

  -- Stage 35 Steps
  self.step_PuzzleEmoteSolution1 = ConditionalStep:new(self, self.step_PuzzleEmote3, "Perform the emotes from the earlier cutscene.")
    :addStep(VarRequirement:new(var_EmotePuzzleStatus), self.step_PuzzleEmote1)
    :addStep(VarRequirement:new(var_EmotePuzzleStatus, 1), self.step_PuzzleEmote2)

  self.step_PuzzleEmoteContainer1 = PuzzleWrapperStep:new(self, self.step_PuzzleEmoteSolution1, self.step_PuzzleEmoteHint)
  self.step_Stage35 = guard_ObtainClockworkSuit(
    ConditionalStep:new(self, self.step_PuzzleEmoteContainer1)
      :addStep(Logic.NOT(reqs.zonereq_InPenguinEnclosureZoo), self.step_EnterPenguinEnclosureZoo1)
      :addStep(Logic.AND(reqs.zonereq_InPenguinEnclosureZoo, Logic.NOT(reqs.varreq_PerformingEmote)), self.step_TalkToPenguinEnclosure)
  )

  -- Stage 40 Steps
  local guard_EnterPenguinEnclosureZoo =
    ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_InPenguinEnclosureZoo), self.step_EnterPenguinEnclosureZoo1)

  self.step_TalkToPenguinEnclosure2 = guard_ObtainClockworkSuit(
    guard_EnterPenguinEnclosureZoo(
      self.step_TalkToPenguinEnclosure
        :copy()
        :setText("Talk to the penguin in the enclosure to receive a mission report.")
        :addRequirements(reqs.invreq_1Slot)
    ),
    "Talk to the penguin in the enclosure to receive a mission report."
  )

  -- Stage 45 Steps
  self.step_PuzzleEmoteSolution2 = ConditionalStep:new(self, self.step_PuzzleEmote3, "Perform the emotes from the earlier cutscene.")
    :addStep(VarRequirement:new(var_EmotePuzzleStatus), self.step_PuzzleEmote1)
    :addStep(VarRequirement:new(var_EmotePuzzleStatus, 1), self.step_PuzzleEmote2)

  self.step_PuzzleEmoteContainer2 = PuzzleWrapperStep:new(self, self.step_PuzzleEmoteSolution2, self.step_PuzzleEmoteHint)
  self.step_TalkToLarryZoo4 = NpcStep:new(self, "Talk to Larry at Ardougne Zoo.", npc.LarryZoo.id, npc.LarryZoo.loc)
  self.step_RemovePenguinSuitZoo1 = ConditionalStep
    :new(self, self.step_TalkToLarryZoo4, "Have Larry remove the penguin suit in Ardougne Zoo.")
    :addStep(reqs.zonereq_InPenguinEnclosureZoo, self.step_UseEnclosureDoor)

  self.step_EnterSheepPenAndPenguinify1 =
    ConditionalStep:new(self, self.step_TuxedoTimeLarryLumbridge, "Enter the Lumbridge sheep pen and have Larry turn you into a penguin.")
      :addStep(Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), self.step_ClimbStileExit)

  self.step_Stage45 = guard_ObtainClockworkSuit(
    ConditionalStep:new(self, self.step_PuzzleEmoteContainer2)
      :addStep(
        Logic.AND(reqs.varreq_IsPenguin, Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), Logic.NOT(reqs.zonereq_OnIceberg)),
        self.step_RemovePenguinSuitZoo1
      )
      :addStep(Logic.NOT(reqs.varreq_IsPenguin), self.step_EnterSheepPenAndPenguinify1)
      :addStep(
        Logic.AND(reqs.varreq_IsPenguin, reqs.zonereq_InLumbridgeSheepPen, Logic.NOT(reqs.varreq_PerformingEmote)),
        self.step_TalkToSheepPenguin
      )
  )

  -- Stage 50 Steps
  self.step_TalkToPenguinEnclosure3 = self.step_TalkToPenguinEnclosure
    :copy()
    :addDialogStep("The penguins in Lumbridge", "phrase", "Rumpelstiltskin", "Sure")
    :addRequirements(reqs.req_RawCodOrRing)

  self.step_EquipRing = Step:new(self, "Equip your Ring of Charos.")
    :addRequirements(ItemRequirement:new("Ring of Charos", obj.RingOfCharos):setHighlightInInventory())

  self.step_TuxedoTimeLarryZoo2 = self.step_TuxedoTimeLarryZoo3
  self.step_EnterPenguinEnclosureZoo2 =
    ConditionalStep
      :new(self, self.step_UseEnclosureDoor, "Have Larry put you into the penguin suit at Ardougne Zoo then enter the penguin enclosure.")
      :addStep(Logic.AND(VarRequirement:new("PENG_EMOTE_CHAT"), Logic.NOT(reqs.varreq_IsPenguin)), self.step_TalkToLarryZoo)
      :addStep(Logic.AND(VarRequirement:new("PENG_EMOTE_CHAT", 1), Logic.NOT(reqs.varreq_IsPenguin)), self.step_TuxedoTimeLarryZoo2)
      :addRequirements(reqs.req_RawCodOrRing)

  self.step_TalkToPenguinEnclosure5 = self.step_TalkToPenguinEnclosure:copy():addDialogStep("I lost your")

  self.step_GetBribeEnterPen = ConditionalStep:new(
    self,
    self.step_TalkToPenguinEnclosure3,
    "Enter the penguin enclosure in Ardougne Zoo with a raw cod or your Ring of Charos (equipped) and speak to the penguin."
  )
    :addStep(
      Logic.AND(Logic.NOT(reqs.wornreq_RingOfCharos), ItemRequirement:new("Ring of charos in inventory", obj.RingOfCharos)),
      self.step_EquipRing
    )
    :addStep(Logic.NOT(reqs.zonereq_InPenguinEnclosureZoo), self.step_EnterPenguinEnclosureZoo2)
    :addStep(Logic.NOT(reqs.objreq_MissionReportZoo), self.step_TalkToPenguinEnclosure5)

  self.step_ClimbStile2 =
    self.step_ClimbStile:copy():setText("Climb over the stile to leave the Lumbridge sheep pen."):addRequirements(reqs.objreq_ClockworkSuit)

  self.step_Stage50 = guard_ObtainClockworkSuit(
    ConditionalStep:new(self, self.step_GetBribeEnterPen)
      :addStep(Logic.AND(reqs.varreq_IsPenguin, reqs.zonereq_InLumbridgeSheepPen), self.step_ClimbStile2)
  )

  -- Stage 55 Steps
  self.step_RemovePenguinSuitZoo3 = ConditionalStep
    :new(self, self.step_TalkToLarryZoo, "Have Larry remove the penguin suit in Ardougne Zoo.")
    :addStep(reqs.zonereq_InPenguinEnclosureZoo, self.step_UseEnclosureDoor)

  self.step_EnterSheepPenAndPenguinify2 =
    ConditionalStep:new(self, self.step_TuxedoTimeLarryLumbridge, "Enter the Lumbridge sheep pen and have Larry turn you into a penguin.")
      :addStep(Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), self.step_ClimbStileExit)

  self.step_TellSheepPenguinsPassphrase =
    ConditionalStep:new(self, self.step_TalkToSheepPenguin, "Return to the penguins in Lumbridge and tell them the passphrase.")
      :addStep(
        Logic.AND(reqs.varreq_IsPenguin, Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), Logic.NOT(reqs.zonereq_OnIceberg)),
        self.step_RemovePenguinSuitZoo3
      )
      :addStep(Logic.NOT(reqs.varreq_IsPenguin), self.step_EnterSheepPenAndPenguinify2)

  self.step_Stage55 = guard_ObtainClockworkSuit(
    ConditionalStep:new(self, self.step_TellSheepPenguinsPassphrase):addStep(Logic.NOT(reqs.objreq_Cowbell), self.step_ObtainCowbell)
  )

  -- Stage 60 Steps
  self.step_TalkToFred = NpcStep:new(self, "Talk to Fred the Farmer.", npc.Fred.id, npc.Fred.loc):addDialogStep("about penguins", "Fred")

  self.step_GoDownstairsFarmhouse = LocStep:new(self, "Go downstairs.", id.Loc.BUILD_IMP_LUMBRIDGE_STAIRS1_TOP_MIRROR, wp(3208, 3293, 1))
  self.step_OpenFarmGate = LocStep:new(
    self,
    "Open the gate to the chicken pen.",
    { id.Loc.BUILD_IMP_DRAYNOR_GATE1_LEFT, id.Loc.BUILD_IMP_DRAYNOR_GATE1_RIGHT },
    wp(3207, 3284)
  )
    :setMaxRange(2)
    :allowMultipleHighlights()

  self.step_OpenFarmFrontDoor =
    LocStep:new(self, "Open the door to the farmhouse.", id.Loc.BUILD_IMP_LUMBRIDGE_DOOR1_CLOSED, wp(3206, 3287)):setMaxRange(1)

  self.step_OpenFarmRoomDoor = LocStep:new(self, "Open the door to the next room.", id.Loc.BUILD_IMP_LUMBRIDGE_DOOR1_CLOSED, wp(3207, 3291))
    :setMaxRange(1)

  self.step_Stage60 = ConditionalStep:new(self, self.step_TalkToFred, "Enter the farmhouse in Lumbridge and talk to Fred the Farmer.")
    :addStep(reqs.zonereq_InLumbridgeSheepPen, self.step_ClimbStileExit)
    :addStep(ZoneRequirement:new(Zone:new(wp(3203, 3288, 1), wp(3211, 3293, 1))), self.step_GoDownstairsFarmhouse)
    :addStep(
      Logic.AND(
        LocRequirement:new("Farm gate closed", id.Loc.BUILD_IMP_DRAYNOR_GATE1_LEFT):addCoords({ wp(3207, 3284) }),
        Logic.NOT(ZoneRequirement:new(zone_ChickenPen, false, "In chicken pen")),
        Logic.NOT(reqs.zonereq_InFarmhouseRoom1),
        Logic.NOT(reqs.zonereq_InFarmhouseRoom2)
      ),
      self.step_OpenFarmGate
    )
    :addStep(
      Logic.OR(
        Logic.AND(
          reqs.locreq_FarmFrontDoorClosed,
          Logic.NOT(reqs.npcreq_FredInChickenPen),
          Logic.NOT(reqs.zonereq_InFarmhouseRoom1),
          Logic.NOT(reqs.zonereq_InFarmhouseRoom2)
        ),
        Logic.AND(reqs.zonereq_InFarmhouseRoom1, reqs.locreq_FarmFrontDoorClosed, reqs.npcreq_FredInChickenPen),
        Logic.AND(
          reqs.zonereq_InFarmhouseRoom2,
          reqs.locreq_FarmFrontDoorClosed,
          reqs.npcreq_FredInChickenPen,
          Logic.NOT(reqs.locreq_FarmRoomDoorClosed)
        )
      ),
      self.step_OpenFarmFrontDoor
    )
    :addStep(
      Logic.OR(
        Logic.AND(
          Logic.NOT(reqs.npcreq_FredInChickenPen),
          Logic.NOT(reqs.npcreq_FredInRoom1),
          Logic.NOT(reqs.zonereq_InFarmhouseRoom2),
          reqs.locreq_FarmRoomDoorClosed
        ),
        Logic.AND(reqs.zonereq_InFarmhouseRoom2, reqs.locreq_FarmRoomDoorClosed, reqs.npcreq_FredInChickenPen),
        Logic.AND(reqs.zonereq_InFarmhouseRoom2, reqs.locreq_FarmRoomDoorClosed, reqs.npcreq_FredInRoom1)
      ),
      self.step_OpenFarmRoomDoor
    )

  -- Stage 65 Steps
  self.step_TalkToSheepPenguin3 = self.step_TalkToSheepPenguin:copy():addDialogStep("The Farmer")

  self.step_EnterSheepPenAndPenguinify3 =
    ConditionalStep:new(self, self.step_TuxedoTimeLarryLumbridge, "Enter the Lumbridge sheep pen and have Larry turn you into a penguin.")
      :addStep(Logic.NOT(reqs.zonereq_InLumbridgeSheepPen), self.step_ClimbStileExit)

  self.step_Stage65 = guard_ObtainClockworkSuit(
    ConditionalStep:new(self, self.step_TalkToSheepPenguin3)
      :addStep(Logic.NAND(reqs.varreq_IsPenguin, reqs.zonereq_InLumbridgeSheepPen), self.step_EnterSheepPenAndPenguinify3),
    "Talk to the penguins in the sheep pen in Lumbridge."
  )

  -- Stage 70 Steps
  self.step_PuzzleEmoteSolution3 = ConditionalStep:new(self, self.step_PuzzleEmote3, "Perform the emotes from the earlier cutscene.")
    :addStep(VarRequirement:new(var_EmotePuzzleStatus), self.step_PuzzleEmote1)
    :addStep(VarRequirement:new(var_EmotePuzzleStatus, 1), self.step_PuzzleEmote2)

  self.step_PuzzleEmoteContainer3 = PuzzleWrapperStep:new(self, self.step_PuzzleEmoteSolution3, self.step_PuzzleEmoteHint)
  self.step_TalkToLarryLumbridge1 = self.step_TalkToLarryLumbridge:copy():addDialogStep("Yes")

  local guard_ObtainCowbell = ConditionalStep:gated(self, Logic.NOT(reqs.objreq_Cowbell), self.step_ObtainCowbell)
  self.step_TellLarryGoToIceberg = guard_ObtainCowbell(
    ConditionalStep:new(self, self.step_ReturnToIceberg2)
      :addStep(
        Logic.AND(
          Logic.NOT(reqs.zonereq_InLumbridgeSheepPen),
          reqs.varreq_NotUsedTeleport,
          Logic.NOT(LocRequirement:new("Boat to iceberg", loc.BoatToIceberg.id))
        ),
        self.step_ClimbStileExit
      )
      :addStep(
        Logic.OR(
          Logic.AND(reqs.zonereq_InLumbridgeSheepPen, reqs.varreq_NotUsedTeleport),
          Logic.AND(reqs.zonereq_InLumbridgeSheepPen, reqs.varreq_IsPenguin)
        ),
        self.step_TalkToLarryLumbridge1
      ),
    "Make your way back to the iceberg."
  )

  self.step_Stage70 = guard_ObtainClockworkSuit(
    ConditionalStep:new(self, self.step_PuzzleEmoteContainer3)
      :addStep(Logic.NOT(reqs.objreq_MissionReportZoo), self.step_LostZooMissionReport)
      :addStep(Logic.NOT(reqs.objreq_MissionReportLumbridge), self.step_LostLumbridgeMissionReport)
      :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_TellLarryGoToIceberg)
      :addStep(Logic.NOT(reqs.varreq_IsPenguin), self.step_TuxedoTimeLarryIceberg)
      :addStep(Logic.AND(reqs.varreq_IsPenguin, Logic.NOT(reqs.varreq_PerformingEmote)), self.step_TalkToKGPAgent)
  )

  -- Stage 75 Steps
  local guard_ReturnToIcebergWithClockworkSuit =
    ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_OnIcebergOrInPenguinBaseOrInAgilityCourse), self.step_ReturnToIceberg4)

  local guard_BecomePenguinIceberg = ConditionalStep:gated(self, Logic.NOT(reqs.varreq_IsPenguin), self.step_TuxedoTimeLarryIceberg)
  self.step_TalkToNoodle1 = guard_ObtainClockworkSuit(
    guard_ReturnToIcebergWithClockworkSuit(guard_BecomePenguinIceberg(self.step_TalkToNoodle:copy())),
    "Talk to Noodle."
  )

  -- Stage 80 Steps
  self.step_TalkToNoodle2 = guard_ObtainClockworkSuit(
    self.step_TalkToNoodle:copy():setText("Talk to Noodle with the required items."):addDialogStep("Yeah"),
    "Talk to Noodle with the required items."
  )

  local guard_RetrieveZooReport = ConditionalStep:gated(self, Logic.NOT(reqs.objreq_MissionReportZoo), self.step_LostZooMissionReport)
  local guard_RetrieveLumbridgeReport =
    ConditionalStep:gated(self, Logic.NOT(reqs.objreq_MissionReportLumbridge), self.step_LostLumbridgeMissionReport)

  self.step_TalkToNoodleWithItems = guard_ObtainClockworkSuit(
    guard_RetrieveZooReport(
      guard_RetrieveLumbridgeReport(
        ConditionalStep:new(self, self.step_TalkToNoodle2)
          :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg6)
          :addStep(Logic.NOT(reqs.varreq_IsPenguin), self.step_TuxedoTimeLarryIceberg)
          :addRequirements({ reqs.objreq_SwampTar, reqs.objreq_Featherx5 })
      )
    ),
    "Talk to Noodle with the required items."
  )

  -- Stage 85 Steps
  self.step_TalkToKGPAgent2 = self.step_TalkToKGPAgent:copy():setText("Talk to the KGP agent and show your ID card.")

  self.step_TalkToNoodle3 = self.step_TalkToNoodle:copy():setText("Talk to Noodle to retrieve the mission report and KGP ID.")

  self.step_Stage85 = ConditionalStep:new(self, self.step_TalkToKGPAgent2, "Talk to the KGP Agent.")
    :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg6)
    :addStep(Logic.NOT(reqs.varreq_IsPenguin), self.step_TuxedoTimeLarryIceberg)
    :addStep(Logic.NAND(reqs.objreq_KGPID, reqs.objreq_MissionReportNoodle), self.step_TalkToNoodle3)
    :addRequirements(reqs.objreq_KGPID)

  -- Stage 90 Steps
  self.step_InvestigateAvalanche1 = self.step_InvestigateAvalanche:copy():addRequirements(reqs.objreq_KGPID)

  self.step_TalkToNoodle4 = self.step_TalkToNoodle:copy():setText("Talk to Noodle to retrieve the KGP ID.")

  self.step_EnterPenguinBase =
    ConditionalStep:new(self, self.step_InvestigateAvalanche1, "Investigate the avalanche on the iceberg to enter the penguin base.")
      :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg)
      :addStep(Logic.NOT(reqs.varreq_IsPenguin), self.step_TuxedoTimeLarryIceberg)
      :addStep(Logic.NOT(reqs.objreq_KGPID), self.step_TalkToNoodle4)

  self.step_LeavePenguinBase = ConditionalStep
    :new(self, self.step_LeavePenguinBaseToIceberg, "Leave the penguin base by the double door to the south.")
    :addStep(Logic.AND(reqs.locreq_PenguinFirstDoorClosed, reqs.zonereq_InFirstRoomPenguinBase), self.step_OpenPenguinBaseDoor)
    :setVisibleWhen(Logic.AND(reqs.zonereq_InPenguinBase, Logic.NOT(reqs.objreq_KGPID)))

  self.step_TalkToNoodle5 =
    self.step_TalkToNoodle:copy():setText("Talk to Noodle to retrieve the required items."):addRequirements(reqs.invreq_1Slot)

  self.step_Stage90 = guard_ObtainClockworkSuit(
    guard_RetrieveZooReport(
      guard_RetrieveLumbridgeReport(
        ConditionalStep:new(self, self.step_GiveReport)
          :addStep(
            Logic.AND(Logic.NOT(reqs.zonereq_InPenguinBase), reqs.objreq_KGPID, reqs.objreq_MissionReportNoodle),
            self.step_EnterPenguinBase
          )
          :addStep(
            Logic.AND(reqs.zonereq_InPenguinBase, Logic.NAND(reqs.objreq_KGPID, reqs.objreq_MissionReportNoodle)),
            self.step_LeavePenguinBase
          )
          :addStep(
            Logic.AND(reqs.zonereq_OnIceberg, Logic.NAND(reqs.objreq_KGPID, reqs.objreq_MissionReportNoodle)),
            self.step_TalkToNoodle5
          )
          :addRequirements({
            reqs.objreq_KGPID,
            reqs.objreq_MissionReportZoo,
            reqs.objreq_MissionReportLumbridge,
            reqs.objreq_MissionReportNoodle,
          })
      )
    )
  )

  -- Stage 95 Steps
  self.step_TalkToKGPAgentInBase2 = guard_ObtainClockworkSuit(
    guard_ReturnToIcebergWithClockworkSuit(
      guard_BecomePenguinIceberg(self.step_TalkToKGPAgentInBase:copy():setText("Speak to the KGP Agent in the penguin base."))
    ),
    "Speak to the KGP Agent in the penguin base."
  )

  self.step_GoToFirstRoom1 = ConditionalStep:new(self, self.step_OpenPenguinBaseDoor3)
    :addStep(reqs.zonereq_OnIceberg, self.step_InvestigateAvalanche)

  self.step_Stage95 = guard_ObtainClockworkSuit(
    guard_ReturnToIcebergWithClockworkSuit(
      guard_BecomePenguinIceberg(
        ConditionalStep:new(self, self.step_TalkToKGPAgentInBase2)
          :addStep(Logic.OR(reqs.locreq_PenguinFirstDoorClosed, reqs.zonereq_OnIceberg), self.step_GoToFirstRoom1)
      )
    ),
    "Speak to the KGP Agent in the penguin base."
  )

  -- Stage 100 Steps
  self.step_TalkToAgilityInstructor =
    NpcStep:new(self, "Talk to the Agility Instructor at the end of the course.", id.NPC.PENG_AGILITY_INSTRUCTOR, wp(2653, 4040, 1))

  self.step_ExitBaseToAgility = LocStep:new(
    self,
    "Exit the base using the door at the north end of the western corridor.",
    id.Loc.PENG_BASE_DOUBLE_DOOR_MID_AGILITY,
    wp(2633, 10404)
  )

  self.step_GoToFirstRoom2 = ConditionalStep:new(self, self.step_OpenPenguinBaseDoor3)
    :addStep(reqs.zonereq_OnIceberg, self.step_InvestigateAvalanche)

  self.step_GoToAgilityCourse = ConditionalStep
    :new(self, self.step_ExitBaseToAgility, "Go to the penguin agility course via the penguin base.")
    :addStep(
      Logic.OR(
        Logic.AND(
          reqs.locreq_PenguinFirstDoorClosed,
          Logic.NOT(reqs.zonereq_InFirstRoomPenguinBase),
          Logic.NOT(reqs.zonereq_InSecondRoomPenguinBase)
        ),
        reqs.zonereq_OnIceberg
      ),
      self.step_GoToFirstRoom2
    )
    :addStep(Logic.NOT(reqs.zonereq_InSecondRoomPenguinBase), self.step_OpenPenguinAgilityDoor)

  self.step_AgilityCrossIce14 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS09, wp(2664, 4069, 1)):setMaxRange(1)

  self.step_AgilityStart = DetailedStep:new(self, "Go to the starting area of the agility course.", wp(2637, 4052, 1))
  self.step_AgilityWaitForCrushersToBeSafe = Step:new(self, "Wait for the crushers to move into a safe location.")
  self.step_AgilityDodgeCrushers1 = DetailedStep:new(self, "Dodge the crushers.", wp(2633, 4055)):addSafeTiles(wp(2633, 4055, 0))

  self.step_AgilityDodgeCrushers2 = DetailedStep:new(self, "Dodge the crushers.", wp(2631, 4055)):addSafeTiles(wp(2631, 4055, 0))

  self.step_AgilityDodgeCrushers3 = DetailedStep:new(self, "Dodge the crushers.", wp(2629, 4055)):addSafeTiles(wp(2629, 4055, 0))

  self.step_DodgeCrushersContainer = ConditionalStep:new(self, self.step_AgilityWaitForCrushersToBeSafe)
    :addStep(
      Logic.AND(
        ZoneRequirement:new(Zone:new(wp(2634, 4054), wp(2635, 4055))),
        NpcRequirement:new("Crusher 1 safe position", id.NPC.PENG_AGILITY_CRUSHCOURSE_CRUSHBLOCK04_NPC, Zone:new(wp(2634, 4056)))
      ),
      self.step_AgilityDodgeCrushers1
    )
    :addStep(
      Logic.AND(
        ZoneRequirement:new(Zone:new(wp(2632, 4054), wp(2633, 4055))),
        NpcRequirement:new("Crusher 2 safe position", id.NPC.PENG_AGILITY_CRUSHCOURSE_CRUSHBLOCK02_NPC, Zone:new(wp(2632, 4056)))
      ),
      self.step_AgilityDodgeCrushers2
    )
    :addStep(
      Logic.AND(
        ZoneRequirement:new(Zone:new(wp(2630, 4054), wp(2631, 4055))),
        NpcRequirement:new("Crusher 3 safe position", id.NPC.PENG_AGILITY_CRUSHCOURSE_CRUSHBLOCK02_NPC, Zone:new(wp(2630, 4056)))
      ),
      self.step_AgilityDodgeCrushers3
    )

  self.step_AgilitySteppingStone1 =
    LocStep:new(self, "Climb on to the stepping stone.", id.Loc.PENG_AGILITY_CRUSHCOURSE_STEPSTONE01, wp(2630, 4057))

  self.step_AgilitySteppingStone2 =
    LocStep:new(self, "Jump to the next stepping stone.", id.Loc.PENG_JUMP_STONE_CLICKZONE_01, wp(2630, 4057, 1))

  self.step_AgilitySteppingStone3 =
    LocStep:new(self, "Jump to the next stepping stone.", id.Loc.PENG_JUMP_STONE_CLICKZONE_02, wp(2631, 4059, 1))

  self.step_AgilitySteppingStone4 =
    LocStep:new(self, "Jump to the next stepping stone.", id.Loc.PENG_JUMP_STONE_CLICKZONE_03, wp(2633, 4059, 1))

  self.step_AgilitySteppingStone5 =
    LocStep:new(self, "Jump to the next stepping stone.", id.Loc.PENG_JUMP_STONE_CLICKZONE_04, wp(2635, 4059, 1))

  self.step_AgilitySteppingStone6 =
    LocStep:new(self, "Jump to the next stepping stone.", id.Loc.PENG_JUMP_STONE_CLICKZONE_05, wp(2635, 4061, 1))

  self.step_AgilitySteppingStone7 =
    LocStep:new(self, "Jump to the next stepping stone.", id.Loc.PENG_JUMP_STONE_CLICKZONE_06, wp(2635, 4063, 1))

  self.step_AgilitySteppingStone8 = LocStep:new(self, "Jump to the ledge.", id.Loc.PENG_JUMP_STONE_CLICKZONE_07, wp(2635, 4065, 1))
  self.step_AgilityIcicles1 = LocStep
    :new(self, "Tread-softly on the icicles to pass them.", id.Loc.PENG_ICICLEPILLAR_CLICKZONE, wp(2644, 4084, 1))
    :setMaxRange(3)
    :allowMultipleHighlights()

  self.step_AgilityIcicles2 = LocStep
    :new(self, "Tread-softly on the icicles to pass them.", id.Loc.PENG_ICICLEPILLAR_CLICKZONE, wp(2652, 4080, 1))
    :setMaxRange(3)
    :allowMultipleHighlights()

  self.step_AgilityIcicles3 = LocStep
    :new(self, "Tread-softly on the icicles to pass them.", id.Loc.PENG_ICICLEPILLAR_CLICKZONE, wp(2658, 4082, 1))
    :setMaxRange(3)
    :allowMultipleHighlights()

  self.step_AgilityIcicles4 = LocStep
    :new(self, "Tread-softly on the icicles to pass them.", id.Loc.PENG_ICICLEPILLAR_CLICKZONE, wp(2662, 4083, 1))
    :setMaxRange(3)
    :allowMultipleHighlights()

  self.step_AgilityCrossIce1 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS01, wp(2665, 4077, 1)):setMaxRange(1)

  self.step_AgilityCrossIce2 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS02, wp(2665, 4076, 1)):setMaxRange(1)

  self.step_AgilityCrossIce3 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS03, wp(2665, 4075, 1)):setMaxRange(1)

  self.step_AgilityCrossIce4 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS04, wp(2665, 4074, 1)):setMaxRange(1)

  self.step_AgilityCrossIce5 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS05, wp(2665, 4073, 1)):setMaxRange(1)

  self.step_AgilityCrossIce6 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS05, wp(2664, 4073, 1)):setMaxRange(1)

  self.step_AgilityCrossIce7 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS06, wp(2665, 4072, 1)):setMaxRange(1)

  self.step_AgilityCrossIce8 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS06, wp(2664, 4072, 1)):setMaxRange(1)

  self.step_AgilityCrossIce9 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS07, wp(2664, 4071, 1)):setMaxRange(1)

  self.step_AgilityCrossIce10 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS08, wp(2666, 4070, 1)):setMaxRange(1)

  self.step_AgilityCrossIce11 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS08, wp(2665, 4070, 1)):setMaxRange(1)

  self.step_AgilityCrossIce12 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS09, wp(2665, 4069, 1)):setMaxRange(1)

  self.step_AgilityCrossIce13 =
    LocStep:new(self, "Cross all of the patches of ice.", id.Loc.PENG_AGILITY_SLIPPERY_GLITTERS08, wp(2664, 4070, 1)):setMaxRange(1)

  self.step_CompleteAgilityCourse = ConditionalStep:new(self, self.step_AgilityCrossIce14, "Complete the penguin agility course.")
    :addStep(reqs.zonereq_InAgilityStartingArea, self.step_AgilityStart)
    :addStep(reqs.zonereq_InCrusherArea, self.step_DodgeCrushersContainer)
    :addStep(
      Logic.AND(
        Logic.NOT(reqs.zonereq_InCrusherArea),
        VarRequirement:new("PENG_AGILITY_STATE", 1, "<="),
        Logic.NOT(ZoneRequirement:new(Zone:new(wp(2630, 4057, 1), wp(2636, 4064, 1))))
      ),
      self.step_AgilitySteppingStone1
    )
    :addStep(ZoneRequirement:new(Zone:new(wp(2630, 4057, 1))), self.step_AgilitySteppingStone2)
    :addStep(ZoneRequirement:new(Zone:new(wp(2631, 4057, 1))), self.step_AgilitySteppingStone3)
    :addStep(ZoneRequirement:new(Zone:new(wp(2631, 4059, 1))), self.step_AgilitySteppingStone4)
    :addStep(ZoneRequirement:new(Zone:new(wp(2633, 4059, 1))), self.step_AgilitySteppingStone5)
    :addStep(ZoneRequirement:new(Zone:new(wp(2635, 4059, 1))), self.step_AgilitySteppingStone6)
    :addStep(ZoneRequirement:new(Zone:new(wp(2635, 4061, 1))), self.step_AgilitySteppingStone7)
    :addStep(ZoneRequirement:new(Zone:new(wp(2635, 4063, 1))), self.step_AgilitySteppingStone8)
    :addStep(ZoneRequirement:new(Zone:new(wp(2633, 4064, 1), wp(2644, 4087, 1))), self.step_AgilityIcicles1)
    :addStep(ZoneRequirement:new(Zone:new(wp(2645, 4077, 1), wp(2652, 4087, 1))), self.step_AgilityIcicles2)
    :addStep(ZoneRequirement:new(Zone:new(wp(2653, 4079, 1), wp(2658, 4085, 1))), self.step_AgilityIcicles3)
    :addStep(ZoneRequirement:new(Zone:new(wp(2659, 4081, 1), wp(2662, 4087, 1))), self.step_AgilityIcicles4)
    :addStep(
      ZoneRequirement:new({
        Zone:new(wp(2663, 4078, 1), wp(2669, 4087, 1)),
        Zone:new(wp(2666, 4077, 1)),
        Zone:new(wp(2661, 4077, 1), wp(2664, 4079, 1)),
      }),
      self.step_AgilityCrossIce1
    )
    :addStep(
      ZoneRequirement:new({ Zone:new(wp(2665, 4077, 1)), Zone:new(wp(2664, 4076, 1)), Zone:new(wp(2666, 4076, 1)) }),
      self.step_AgilityCrossIce2
    )
    :addStep(
      ZoneRequirement:new({ Zone:new(wp(2665, 4076, 1)), Zone:new(wp(2666, 4075, 1)), Zone:new(wp(2664, 4075, 1)) }),
      self.step_AgilityCrossIce3
    )
    :addStep(ZoneRequirement:new({ Zone:new(wp(2665, 4075, 1)), Zone:new(wp(2666, 4074, 1)) }), self.step_AgilityCrossIce4)
    :addStep(ZoneRequirement:new({ Zone:new(wp(2665, 4074, 1)), Zone:new(wp(2666, 4073, 1)) }), self.step_AgilityCrossIce5)
    :addStep(
      ZoneRequirement:new({ Zone:new(wp(2664, 4074, 1)), Zone:new(wp(2665, 4073, 1)), Zone:new(wp(2663, 4073, 1)) }),
      self.step_AgilityCrossIce6
    )
    :addStep(ZoneRequirement:new(Zone:new(wp(2666, 4072, 1))), self.step_AgilityCrossIce7)
    :addStep(
      ZoneRequirement:new({ Zone:new(wp(2665, 4072, 1)), Zone:new(wp(2664, 4073, 1)), Zone:new(wp(2663, 4072, 1)) }),
      self.step_AgilityCrossIce8
    )
    :addStep(ZoneRequirement:new({ Zone:new(wp(2664, 4072, 1)), Zone:new(wp(2663, 4071, 1)) }), self.step_AgilityCrossIce9)
    :addStep(ZoneRequirement:new(Zone:new(wp(2666, 4071, 1))), self.step_AgilityCrossIce10)
    :addStep(ZoneRequirement:new({ Zone:new(wp(2665, 4071, 1)), Zone:new(wp(2666, 4070, 1)) }), self.step_AgilityCrossIce11)
    :addStep(ZoneRequirement:new({ Zone:new(wp(2665, 4070, 1)), Zone:new(wp(2666, 4069, 1)) }), self.step_AgilityCrossIce12)
    :addStep(ZoneRequirement:new({ Zone:new(wp(2664, 4071, 1)), Zone:new(wp(2663, 4070, 1)) }), self.step_AgilityCrossIce13)

  self.step_PuzzleAgilityContainer = PuzzleWrapperStep:new(self, self.step_CompleteAgilityCourse, self.step_PuzzleAgilityHint)
  self.step_Stage100 = guard_ObtainClockworkSuit(
    guard_ReturnToIcebergWithClockworkSuit(
      guard_BecomePenguinIceberg(
        ConditionalStep:new(self, self.step_TalkToAgilityInstructor)
          :addStep(Logic.NOT(reqs.zonereq_InAgilityCourse), self.step_GoToAgilityCourse)
          :addStep(Logic.NOT(reqs.zonereq_InAgilityCourseEnd), self.step_PuzzleAgilityContainer)
      )
    ),
    "Talk to the agility instructor at the end of the course."
  )

  -- Stage 105 Steps
  self.step_Stage105 = guard_ObtainClockworkSuit(
    guard_ReturnToIcebergWithClockworkSuit(
      ConditionalStep:new(self, self.step_TalkToLarryIceberg)
        :addStep(reqs.req_ReturnToMainCorridorFromAgility, self.step_ReturnToMainBaseFromAgility)
        :addStep(reqs.zonereq_InPenguinBase, self.step_LeavePenguinBaseToIceberg)
    ),
    "Return to Larry on the iceberg and talk to him."
  )

  -- Stage 110 Steps
  local guard_ReturnToMainCorridorFromAgility =
    ConditionalStep:gated(self, reqs.req_ReturnToMainCorridorFromAgility, self.step_ReturnToMainBaseFromAgility)

  self.step_IcebergToPingPong1 = guard_ObtainClockworkSuit(
    guard_ReturnToIcebergWithClockworkSuit(
      guard_BecomePenguinIceberg(
        guard_ReturnToMainCorridorFromAgility(
          ConditionalStep:new(self, self.step_TalkToPingPong)
            :addStep(reqs.zonereq_OnIceberg, self.step_InvestigateAvalanche)
            :addStep(Logic.NOT(reqs.zonereq_InPingPongRoom), self.step_OpenPenguinBardDoor)
        )
      )
    ),
    "Talk to Ping and Pong in the penguin base."
  )

  -- Stage 115 Steps
  self.step_TalkToPingPong2 = self.step_TalkToPingPong:copy():addDialogStep("Yes")

  self.step_IcebergToPingPong2 = ConditionalStep:new(self, self.step_TalkToPingPong2, "Talk to Ping and Pong in the penguin base.")
    :addStep(reqs.zonereq_OnIceberg, self.step_InvestigateAvalanche)
    :addStep(Logic.NOT(reqs.zonereq_InPingPongRoom), self.step_OpenPenguinBardDoor)
    :addRequirements({ reqs.objreq_Bongos, reqs.objreq_Cowbell })

  self.step_MakeBongos =
    Step:new(self, "Use a mahogany plank on a piece of leather.")
      :addRequirements({ reqs.objreq_MahoganyPlank:copy():setHighlightInInventory(), reqs.objreq_Leather:copy():setHighlightInInventory() })

  self.step_GetBongos = ConditionalStep:new(
    self,
    self.step_MakeBongos,
    "Return to Larry and then use a mahogany plank on some leather when you are not in the penguin suit."
  )
    :addStep(reqs.zonereq_InPingPongRoom, self.step_OpenPenguinBardDoor)
    :addStep(reqs.zonereq_InPenguinBase, self.step_LeavePenguinBaseToIceberg)
    :addStep(reqs.varreq_IsPenguin, self.step_TalkToLarryIceberg)

  self.step_Stage115 = guard_ObtainClockworkSuit(
    guard_ObtainCowbell(
      guard_ReturnToIcebergWithClockworkSuit(
        ConditionalStep:new(self, self.step_IcebergToPingPong2)
          :addStep(Logic.NOT(reqs.objreq_Bongos), self.step_GetBongos)
          :addStep(Logic.NOT(reqs.varreq_IsPenguin), self.step_TuxedoTimeLarryIceberg)
      )
    )
  )

  -- Stage 120 Steps
  self.step_EnterWarRoom = DetailedStep:new(self, "Enter the war room.", wp(2673, 10418))
  self.step_OperateControlPanel = LocStep:new(self, "Operate the control panel.", id.Loc.PENG_BASE_BOOTH_FRONT, wp(2655, 10407))
  self.step_OpenPenguinWarDoor = LocStep:new(self, "Open the door.", loc.PenguinWarDoor.id, loc.PenguinWarDoor.loc)
  self.step_Stage120 = guard_ObtainClockworkSuit(
    guard_ReturnToIcebergWithClockworkSuit(
      guard_BecomePenguinIceberg(
        guard_ReturnToMainCorridorFromAgility(
          ConditionalStep:new(self, self.step_EnterWarRoom)
            :addStep(reqs.zonereq_OnIceberg, self.step_InvestigateAvalanche)
            :addStep(Logic.AND(reqs.zonereq_InPenguinBase, Logic.NOT(reqs.zonereq_PassedBlastDoors)), self.step_OperateControlPanel)
            :addStep(
              Logic.AND(
                LocRequirement:new("Penguin war door closed", loc.PenguinWarDoor.id):addCoords({ wp(2671, 10418) }),
                reqs.zonereq_PassedBlastDoors
              ),
              self.step_OpenPenguinWarDoor
            )
        )
      )
    ),
    "Operate the control panel at the northern end of the corridor then enter the room to the north-east."
  )

  -- Stage 125 Steps
  self.step_KillIcelord = guard_ReturnToIcebergWithClockworkSuit(
    NpcStep:new(
      self,
      "Kill an icelord.",
      { id.NPC.PENG_ICELORD_WARRIOR01, id.NPC.PENG_ICELORD_WARRIOR02, id.NPC.PENG_ICELORD_WARRIOR03, id.NPC.PENG_ICELORD_WARRIOR04 },
      wp(2645, 10427)
    )
      :addRequirements(reqs.req_zWeapons)
      :addRecommended(reqs.req_zFood),
    "Kill an icelord."
  )

  -- Stage 130 Steps
  self.step_OpenIcelordGate = LocStep:new(self, "Open the door to the Icelord cage.", id.Loc.PENG_ICELORD_PEN_DOOR, wp(2639, 10424))
  self.step_ExitChasm = LocStep:new(self, "Climb the chasm on the eastern wall.", id.Loc.PENG_BASE_CHASM, wp(2657, 10423))
  self.step_Stage130 = ConditionalStep:new(self, self.step_TalkToLarryIceberg, "Leave the penguin base and talk to Larry on the iceberg.")
    :addStep(
      ZoneRequirement:new({
        Zone:new(wp(2640, 10421), wp(2641, 10421)),
        Zone:new(wp(2639, 10422), wp(2652, 10428)),
        Zone:new(wp(2653, 10424), wp(2653, 10425)),
      }),
      self.step_OpenIcelordGate
    )
    :addStep(reqs.zonereq_PassedBlastDoors, self.step_ExitChasm)
    :addStep(Logic.NOT(reqs.zonereq_OnIceberg), self.step_ReturnToIceberg2)
  self.step_Stage95:setOverviewStep(self.step_GiveReport)
end

---@return table<integer, Step>
function ColdWar:loadSteps()
  return {
    [0] = self.step_TalkToLarryZoo1,
    [5] = self.step_Stage5,
    [10] = self.step_Stage10,
    [15] = self.step_Stage15,
    [20] = self.step_Stage20,
    [25] = self.step_Stage25,
    [30] = self.step_Stage30,
    [35] = self.step_Stage35,
    [40] = self.step_TalkToPenguinEnclosure2,
    [45] = self.step_Stage45,
    [50] = self.step_Stage50,
    [55] = self.step_Stage55,
    [60] = self.step_Stage60,
    [65] = self.step_Stage65,
    [70] = self.step_Stage70,
    [75] = self.step_TalkToNoodle1,
    [80] = self.step_TalkToNoodleWithItems,
    [85] = self.step_Stage85,
    [90] = self.step_Stage90,
    [95] = self.step_Stage95,
    [100] = self.step_Stage100,
    [105] = self.step_Stage105,
    [110] = self.step_IcebergToPingPong1,
    [115] = self.step_Stage115,
    [120] = self.step_Stage120,
    [125] = self.step_KillIcelord,
    [130] = self.step_Stage130,
  }
end

---@return Section[]
function ColdWar:getSections()
  return {
    Section:new("Birdwatching", {
      self.step_TalkToLarryZoo1,
      self.step_TalkToLarryZoo2,
      self.step_ReturnToIceberg1,
      self.step_BuildBirdHide,
      self.step_CoverBirdHide,
      self.step_Stage10,
      self.step_Stage15,
      self.step_Stage20,
    }, {
      self.reqs.objreq_OakPlankx10,
      self.reqs.objreq_SteelNailsx10,
    }),
    Section:new("Penguin time", {
      self.step_GetClockmakerBench,
      self.step_ConstructClockworkSuitSteps,
      self.step_RetrieveClockworkSuitFromBank,
      self.step_TalkToLarryRellekka2,
      self.step_Stage30,
    }, {
      self.reqs.objreq_Plank,
      self.reqs.objreq_Silk,
      self.reqs.req_SteelBarOrClockwork,
      self.reqs.req_zClockmakersBench,
    }),
    Section:new("Gathering intel", {
      self.step_EnterPenguinEnclosureZoo1,
      self.step_TalkToPenguinEnclosure,
      self.step_PuzzleEmoteContainer1,
      self.step_TalkToPenguinEnclosure2,
      self.step_RemovePenguinSuitZoo1,
      self.step_EnterSheepPenAndPenguinify1,
      self.step_TalkToSheepPenguin,
      self.step_PuzzleEmoteContainer2,
      self.step_ClimbStile2,
      self.step_GetBribeEnterPen,
      self.step_ObtainCowbell,
      self.step_TellSheepPenguinsPassphrase,
      self.step_Stage60,
      self.step_Stage65,
    }, {
      self.reqs.objreq_ClockworkSuit,
      self.reqs.req_RawCodOrRing,
    }),
    Section:new("Infiltration", {
      self.step_LostZooMissionReport,
      self.step_LostLumbridgeMissionReport,
      self.step_TellLarryGoToIceberg,
      self.step_TuxedoTimeLarryIceberg,
      self.step_TalkToKGPAgent,
      self.step_PuzzleEmoteContainer3,
      self.step_TalkToNoodle1,
      self.step_TalkToNoodleWithItems,
      self.step_Stage85,
      self.step_TalkToNoodle5,
      self.step_EnterPenguinBase,
      self.step_LeavePenguinBase,
      self.step_GiveReport,
      self.step_GoToAgilityCourse,
      self.step_CompleteAgilityCourse,
    }, {
      self.reqs.objreq_ClockworkSuit,
      self.reqs.objreq_Featherx5,
      self.reqs.objreq_MissionReportLumbridge,
      self.reqs.objreq_MissionReportZoo,
      self.reqs.objreq_SwampTar,
    }),
    Section:new("Entering the War Room", {
      self.step_Stage105,
      self.step_IcebergToPingPong1,
      self.step_GetBongos,
      self.step_IcebergToPingPong2,
      self.step_Stage120,
      self.step_KillIcelord,
      self.step_Stage130,
    }, {
      self.reqs.objreq_ClockworkSuit,
      self.reqs.objreq_Cowbell,
      self.reqs.objreq_Leather,
      self.reqs.objreq_MahoganyPlank,
      self.reqs.req_zWeapons,
    }, {
      self.reqs.req_zFood,
    }),
  }
end

---@return Reward[]
function ColdWar:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.AGILITY, 5000),
    Reward:experience(SkillType.CRAFTING, 2000),
    Reward:experience(SkillType.CONSTRUCTION, 1500),
    Reward:new("Ability to build a penguin suit"),
    Reward:new("Access to the penguin agility course"),
    Reward:new("Ability to contact Larry through the NPC Contact lunar spell"),
    Reward:new("Ability to steal cowbells and create bongos"),
  }
end

return ColdWar
