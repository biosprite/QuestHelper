--[[ 
!SETVAR grandtree 0 
to reset ]]

local CombatEncounter = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest") -- For fairy ring accesibility check
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local loc_GrandTreeLadder =
  { id = { id.Loc.GNOME_GRAND_TREE_LADDERTOP, id.Loc.GNOME_GRAND_TREE_LADDERMIDDLE, id.Loc.GNOME_GRAND_TREE_LADDERBOTTOM } }

-- Zones used for defining where letters should be placed
---@type Zone
local zone_OZone = Zone:new(wp(2488, 3467, 2))
---@type Zone
local zone_TZone = Zone:new(wp(2485, 3467, 2))
---@type Zone
local zone_UZone = Zone:new(wp(2486, 3467, 2))
---@type Zone
local zone_ZZone = Zone:new(wp(2487, 3467, 2))

---@class GrandTree: QuestHelper
local GrandTree = QuestHelper:new("The Grand Tree", "GRAND_TREE")

---@return nil
function GrandTree:setupRequirements()
  self.reqs = {
    combatreq_BlackDemon = CombatEncounter:new("Black demon", id.NPC.GRANDTREE_BLACKDEMON, 96),
    ifacereq_GloughSentMe = WidgetTextRequirement:new(
      "interface",
      { id.Interface.CHOICE_V2, id.Interface.CHOICE_V2_OVERLAY, id.Interface.CHOICE_V2_FREM },
      { "Glough" },
      true,
      false
    ),
    ifacereq_KingsSealDaconia = WidgetTextRequirement:new(
      "interface",
      { id.Interface.CHOICE_V2, id.Interface.CHOICE_V2_OVERLAY, id.Interface.CHOICE_V2_FREM },
      { "A man came to me with the King's seal", "Daconia" },
      true,
      false
    ),
    locreq_CupboardClosed = LocRequirement:new("", id.Loc.GRANDTREE_CUPBOARDCLOSED),
    locreq_NorthTerrorbirdGateClosed = LocRequirement:new("", id.Loc.GNOME_AREA_IMP_FENCE_GATE):addCoords({ wp(2383, 3433) }),
    locreq_SouthTerrorbirdGateClosed = LocRequirement:new("", id.Loc.GNOME_AREA_IMP_FENCE_GATE):addCoords({ wp(2380, 3425) }),
    locreq_TwigsOPillarIncorrect = GroundItemRequirement:new(
      { id.Obj.GRANDTREE_TWIGT, id.Obj.GRANDTREE_TWIGU, id.Obj.GRANDTREE_TWIGZ },
      zone_OZone
    ),
    locreq_TwigsOPlaced = GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGO, zone_OZone),
    locreq_TwigsOPlacedIncorrectly = Logic.AND(
      GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGO),
      Logic.NOT(GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGO, zone_OZone))
    ),
    locreq_TwigsTPillarIncorrect = GroundItemRequirement:new(
      { id.Obj.GRANDTREE_TWIGU, id.Obj.GRANDTREE_TWIGZ, id.Obj.GRANDTREE_TWIGO },
      zone_TZone
    ),
    locreq_TwigsTPlaced = GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGT, zone_TZone),
    locreq_TwigsTPlacedIncorrectly = Logic.AND(
      GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGT),
      Logic.NOT(GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGT, zone_TZone))
    ),
    locreq_TwigsUPillarIncorrect = GroundItemRequirement:new(
      { id.Obj.GRANDTREE_TWIGT, id.Obj.GRANDTREE_TWIGZ, id.Obj.GRANDTREE_TWIGO },
      zone_UZone
    ),
    locreq_TwigsUPlaced = GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGU, zone_UZone),
    locreq_TwigsUPlacedIncorrectly = Logic.AND(
      GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGU),
      Logic.NOT(GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGU, zone_UZone))
    ),
    locreq_TwigsZPillarIncorrect = GroundItemRequirement:new(
      { id.Obj.GRANDTREE_TWIGT, id.Obj.GRANDTREE_TWIGU, id.Obj.GRANDTREE_TWIGO },
      zone_ZZone
    ),
    locreq_TwigsZPlaced = GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGZ, zone_ZZone),
    locreq_TwigsZPlacedIncorrectly = Logic.AND(
      GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGZ),
      Logic.NOT(GroundItemRequirement:new(id.Obj.GRANDTREE_TWIGZ, zone_ZZone))
    ),
    npcreq_Narnode = NpcRequirement:new("", id.NPC.GRANDTREE_NARNODE, Zone:new(wp(2462, 3493, 3), wp(2468, 3506, 3))),
    objreq_BarkSample = ItemRequirement:new("Bark sample", id.Obj.GRANDTREE_BARKSAMPLE),
    objreq_DaconiaRock = ItemRequirement:new("Daconia rock", id.Obj.GRANDTREE_DACONIAROCK),
    questreq_Fairy3 = QuestRequirement:new("FAIRY_TALE_III", ""),
    varreq_UnlockedFairyRings = VarRequirement:new("FAIRY2_QUEENCURE_QUEST", 45, ">="),
    objreq_GloughsKey = ItemRequirement:new("Glough's key", id.Obj.GRANDTREE_GLOUGHSKEY):setHighlightInInventory(),
    objreq_InvasionPlans = ItemRequirement:new("Invasion plans", id.Obj.GRANDTREE_INVASIONPLANS),
    objreq_Journal = ItemRequirement:new("Glough's journal", id.Obj.GRANDTREE_JOURNAL),
    objreq_OTwig = ItemRequirement:new("O twig", id.Obj.GRANDTREE_TWIGO):setHighlightInInventory(),
    objreq_TTwig = ItemRequirement:new("T twig", id.Obj.GRANDTREE_TWIGT):setHighlightInInventory(),
    objreq_UTwig = ItemRequirement:new("U twig", id.Obj.GRANDTREE_TWIGU):setHighlightInInventory(),
    objreq_ZTwig = ItemRequirement:new("Z twig", id.Obj.GRANDTREE_TWIGZ):setHighlightInInventory(),
    req_Food = Requirement:new("Food"):setGearPreference("food"),
    req_Weapons = Requirement:new("Combat gear"):setGearPreference("combat"),
    skillreq_Agility25 = SkillRequirement:new(SkillType.AGILITY, 25, false, "25 Agility"),
    skillreq_Agility61 = SkillRequirement:new(SkillType.AGILITY, 61, true, ""),
    zonereq_InAnitasHouse = ZoneRequirement:new(Zone:new(wp(2387, 3513, 1), wp(2391, 3516, 1))),
    zonereq_InEastKaramja = ZoneRequirement:new({
      Zone:new(wp(2889, 3087), wp(2894, 3097)),
      Zone:new(wp(2893, 3110), wp(2894, 3120)),
      Zone:new(wp(2895, 3085), wp(2904, 3120)),
      Zone:new(wp(2905, 3077), wp(2944, 3120)),
      Zone:new(wp(2907, 3046), wp(2944, 3076)),
      Zone:new(wp(2910, 2990), wp(2916, 3006)),
      Zone:new(wp(2911, 3031), wp(2916, 3045)),
      Zone:new(wp(2914, 2960), wp(2916, 2989)),
      Zone:new(wp(2917, 3021), wp(2944, 3045)),
      Zone:new(wp(2917, 2950), wp(2949, 3020)),
      Zone:new(wp(2945, 3021), wp(2945, 3032)),
      Zone:new(wp(2945, 3048), wp(2946, 3069)),
      Zone:new(wp(2946, 3021), wp(2947, 3028)),
      Zone:new(wp(2947, 3053)),
      Zone:new(wp(2947, 3060), wp(2948, 3067)),
      Zone:new(wp(2950, 3015), wp(2951, 3017)),
      Zone:new(wp(2950, 2950), wp(2979, 3014)),
      Zone:new(wp(2952, 3015), wp(2954, 3016)),
      Zone:new(wp(2960, 3015), wp(2977, 3017)),
      Zone:new(wp(2962, 3018), wp(2976, 3019)),
      Zone:new(wp(2965, 3020), wp(2972, 3020)),
      Zone:new(wp(2968, 3021), wp(2971, 3021)),
    }),
    zonereq_InGloughMainFloor = ZoneRequirement:new(Zone:new(wp(2475, 3462, 1), wp(2485, 3466, 1))),
    zonereq_InGloughTopFloor = ZoneRequirement:new(Zone:new(wp(2485, 3462, 2), wp(2489, 3467, 2))),
    zonereq_InGrandTreeFloorBottom = ZoneRequirement:new(Zone:new(wp(2462, 3492), wp(2469, 3499))),
    zonereq_InGrandTreeFloorMiddle = ZoneRequirement:new({
      Zone:new(wp(2438, 3478, 1), wp(2493, 3513, 1)),
      Zone:new(wp(2448, 3480, 2), wp(2483, 3510, 2)),
    }),
    zonereq_InGrandTreeFloorTop = ZoneRequirement:new(Zone:new(wp(2462, 3493, 3), wp(2468, 3506, 3))),
    zonereq_InGrandTreeRoots = ZoneRequirement:new(Zone:new(wp(2433, 9857), wp(2494, 9918))),
    zonereq_InHazelmereHouse = ZoneRequirement:new(Zone:new(wp(2675, 3086, 1), wp(2679, 3089, 1))),
    zonereq_InKaramjaShipyard = ZoneRequirement:new({
      Zone:new(wp(2945, 3034), wp(2946, 3047)),
      Zone:new(wp(2946, 3029), wp(2946, 3033)),
      Zone:new(wp(2947, 3028), wp(2947, 3052)),
      Zone:new(wp(2947, 3054), wp(2948, 3059)),
      Zone:new(wp(2948, 3022), wp(2948, 3053)),
      Zone:new(wp(2949, 3020), wp(3006, 3067)),
      Zone:new(wp(2950, 3018), wp(2961, 3019)),
      Zone:new(wp(2952, 3017), wp(2960, 3017)),
      Zone:new(wp(2955, 3015), wp(2959, 3016)),
    }),
    zonereq_InOutsideTerrorbirdPenNorth = ZoneRequirement:new({
      Zone:new(wp(2375, 3439), wp(2383, 3457)),
      Zone:new(wp(2376, 3458), wp(2381, 3459)),
      Zone:new(wp(2378, 3460), wp(2382, 3461)),
      Zone:new(wp(2380, 3462), wp(2384, 3462)),
      Zone:new(wp(2381, 3463), wp(2384, 3465)),
      Zone:new(wp(2384, 3429), wp(2387, 3441)),
    }),
    zonereq_InOutsideTerrorbirdPenSouth = ZoneRequirement:new({
      Zone:new(wp(2369, 3423), wp(2369, 3431)),
      Zone:new(wp(2370, 3422), wp(2370, 3432)),
      Zone:new(wp(2371, 3420), wp(2372, 3443)),
      Zone:new(wp(2373, 3418), wp(2383, 3431)),
      Zone:new(wp(2375, 3414), wp(2375, 3417)),
      Zone:new(wp(2376, 3412), wp(2376, 3417)),
      Zone:new(wp(2377, 3411), wp(2377, 3417)),
      Zone:new(wp(2378, 3410), wp(2383, 3417)),
      Zone:new(wp(2380, 3408), wp(2383, 3409)),
      Zone:new(wp(2384, 3407), wp(2386, 3426)),
    }),
    zonereq_InOZone = ZoneRequirement:new(zone_OZone),
    zonereq_InPrison = ZoneRequirement:new(Zone:new(wp(2464, 3496, 3))),

    -- This is the zone that defines if the player is within the stronghold not including terrorbird pen area.
    zonereq_InTreeGnomeStrongholdOutsideAreaInsideGates = ZoneRequirement:new({
      Zone:new(wp(2373, 3431), wp(2378, 3443)),
      Zone:new(wp(2374, 3427), wp(2388, 3428)),
      Zone:new(wp(2374, 3429), wp(2383, 3437)),
      Zone:new(wp(2376, 3488), wp(2376, 3498)),
      Zone:new(wp(2377, 3479), wp(2386, 3483)),
      Zone:new(wp(2377, 3484), wp(2382, 3506)),
      Zone:new(wp(2378, 3495), wp(2387, 3507)),
      Zone:new(wp(2379, 3425), wp(2382, 3439)),
      Zone:new(wp(2379, 3440), wp(2380, 3441)),
      Zone:new(wp(2380, 3445), wp(2384, 3458)),
      Zone:new(wp(2380, 3473), wp(2384, 3486)),
      Zone:new(wp(2380, 3493), wp(2386, 3519)),
      Zone:new(wp(2381, 3466), wp(2384, 3467)),
      Zone:new(wp(2381, 3489), wp(2383, 3520)),
      Zone:new(wp(2383, 3491), wp(2384, 3521)),
      Zone:new(wp(2384, 3459), wp(2384, 3460)),
      Zone:new(wp(2385, 3440), wp(2404, 3480)),
      Zone:new(wp(2385, 3496), wp(2405, 3522)),
      Zone:new(wp(2387, 3481)),
      Zone:new(wp(2389, 3412), wp(2493, 3438)),
      Zone:new(wp(2389, 3439), wp(2495, 3472)),
      Zone:new(wp(2394, 3523), wp(2403, 3523)),
      Zone:new(wp(2395, 3481), wp(2397, 3482)),
      Zone:new(wp(2395, 3494), wp(2397, 3495)),
      Zone:new(wp(2400, 3524), wp(2402, 3524)),
      Zone:new(wp(2405, 3473), wp(2407, 3482)),
      Zone:new(wp(2405, 3494), wp(2408, 3521)),
      Zone:new(wp(2407, 3483)),
      Zone:new(wp(2407, 3492), wp(2461, 3499)),
      Zone:new(wp(2408, 3473), wp(2492, 3491)),
      Zone:new(wp(2409, 3500), wp(2427, 3532)),
      Zone:new(wp(2411, 3411), wp(2454, 3519)),
      Zone:new(wp(2412, 3410), wp(2430, 3520)),
      Zone:new(wp(2413, 3409), wp(2494, 3411)),
      Zone:new(wp(2414, 3401), wp(2493, 3408)),
      Zone:new(wp(2415, 3400), wp(2496, 3400)),
      Zone:new(wp(2416, 3398), wp(2497, 3399)),
      Zone:new(wp(2417, 3396), wp(2498, 3398)),
      Zone:new(wp(2419, 3394), wp(2420, 3395)),
      Zone:new(wp(2421, 3393), wp(2495, 3402)),
      Zone:new(wp(2428, 3392), wp(2429, 3522)),
      Zone:new(wp(2429, 3391), wp(2505, 3395)),
      Zone:new(wp(2433, 3389), wp(2441, 3390)),
      Zone:new(wp(2435, 3388), wp(2438, 3388)),
      Zone:new(wp(2447, 3390), wp(2448, 3390)),
      Zone:new(wp(2455, 3500), wp(2469, 3513)),
      Zone:new(wp(2456, 3390), wp(2466, 3390)),
      Zone:new(wp(2457, 3385), wp(2465, 3389)),
      Zone:new(wp(2459, 3384), wp(2463, 3384)),
      Zone:new(wp(2470, 3492), wp(2492, 3513)),
      Zone:new(wp(2472, 3390), wp(2485, 3390)),
      Zone:new(wp(2477, 3389), wp(2480, 3389)),
      Zone:new(wp(2477, 3514), wp(2488, 3516)),
      Zone:new(wp(2486, 3389), wp(2487, 3390)),
      Zone:new(wp(2494, 3390), wp(2500, 3397)),
      Zone:new(wp(2494, 3412), wp(2495, 3431)),
      Zone:new(wp(2496, 3417), wp(2497, 3429)),
    }),
    zonereq_InTZone = ZoneRequirement:new(zone_TZone),
    zonereq_InUZone = ZoneRequirement:new(zone_UZone),
    zonereq_InZZone = ZoneRequirement:new(zone_ZZone),
  }

  -- Reqs requiring other reqs
  self.reqs.objreq_FairyRingStaff =
    ItemRequirement:new("Dramen or Lunar staff for Fairy Rings", { id.Obj.DRAMEN_STAFF, id.Obj.LUNAR_MOONCLAN_LIMINAL_STAFF })
      :hideConditioned(Logic.OR(self.reqs.questreq_Fairy3, Logic.NOT(self.reqs.varreq_UnlockedFairyRings)))
  self.reqs.req_NeedTwigs = Logic.NOT(
    Logic.AND(
      Logic.OR(self.reqs.locreq_TwigsTPlaced, self.reqs.locreq_TwigsTPlacedIncorrectly, self.reqs.objreq_TTwig),
      Logic.OR(self.reqs.locreq_TwigsUPlaced, self.reqs.locreq_TwigsUPlacedIncorrectly, self.reqs.objreq_UTwig),
      Logic.OR(self.reqs.locreq_TwigsZPlaced, self.reqs.locreq_TwigsZPlacedIncorrectly, self.reqs.objreq_ZTwig),
      Logic.OR(self.reqs.locreq_TwigsOPlaced, self.reqs.locreq_TwigsOPlacedIncorrectly, self.reqs.objreq_OTwig)
    )
  )
  self.reqs.zonereq_InGrandTree = Logic.OR(
    self.reqs.zonereq_InGrandTreeFloorBottom,
    self.reqs.zonereq_InGrandTreeFloorMiddle,
    self.reqs.zonereq_InGrandTreeFloorTop,
    self.reqs.zonereq_InGrandTreeRoots
  )

  -- Thiz zone is the true check if they are in the stronghold and don't need to open the terrorbird gate
  self.reqs.zonereq_InTreeGnomeStrongholdNotInBuildings = Logic.OR(
    self.reqs.zonereq_InTreeGnomeStrongholdOutsideAreaInsideGates,
    Logic.AND(self.reqs.zonereq_InOutsideTerrorbirdPenSouth, Logic.NOT(self.reqs.locreq_SouthTerrorbirdGateClosed)),
    Logic.AND(self.reqs.zonereq_InOutsideTerrorbirdPenNorth, Logic.NOT(self.reqs.locreq_NorthTerrorbirdGateClosed))
  )
  self.reqs.zonereq_InTreeGnomeStrongholdAllAreas = Logic.OR(
    self.reqs.zonereq_InTreeGnomeStrongholdNotInBuildings,
    self.reqs.zonereq_InGrandTree,
    self.reqs.zonereq_InGloughTopFloor,
    self.reqs.zonereq_InGloughMainFloor,
    self.reqs.zonereq_InAnitasHouse
  )
end

---@return Requirement[]
function GrandTree:getRequiredItems()
  return {
    self.reqs.req_Weapons,
  }
end

---@return Requirement[]
function GrandTree:getRecommendedItems()
  return {
    self.reqs.objreq_FairyRingStaff,
    self.reqs.req_Food,
  }
end

---@return Requirement[]
function GrandTree:getSkillRequirements()
  return {
    self.reqs.skillreq_Agility25,
  }
end

---@return CombatEncounter[]
function GrandTree:getCombatRequirements()
  return {
    self.reqs.combatreq_BlackDemon,
  }
end

---@return nil
function GrandTree:setupSteps()
  local reqs = self.reqs -- Literally just to reduce number of characters

  -- Guard steps (using to ensure in the right area / have the right items before progressing with the guarded step)
  local guard_ReturnToGrandTreeAnyLevel = function(action, text)
    return ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_InGrandTree), self.step_GoToStrongholdThenToGrandTree)(
      action,
      text ~= nil and text or action:getText()[1]
    )
  end
  local guard_ReturnToGrandTreeBottomFloor = function(action, text)
    return ConditionalStep:gated(
      self,
      Logic.NOT(reqs.zonereq_InGrandTreeFloorBottom),
      self.step_GoToStrongholdThenToGrandTreeThenToBottomFloor
    )(action, text ~= nil and text or action:getText()[1])
  end
  local guard_ReturnToStronghold = function(action, text)
    return ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_InTreeGnomeStrongholdAllAreas), self.step_GoToStrongholdOutsideNotInBuildings)(
      action,
      text ~= nil and text or action:getText()[1]
    )
  end
  local guard_LeaveGrandTreeToStronghold = function(action, text)
    return ConditionalStep:gated(self, reqs.zonereq_InGrandTree, self.step_LeaveGrandTreeToStronghold)(
      action,
      text ~= nil and text or action:getText()[1]
    )
  end
  local guard_ReturnToGloughMainRoomFromStronghold = function(action, text)
    return ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_InGloughMainFloor), self.step_EnterGloughsHouseMainRoomFromStronghold)(
      action,
      text ~= nil and text or action:getText()[1]
    )
  end
  local guard_RetrieveInvasionPlans = function(action, text)
    return ConditionalStep:gated(self, Logic.NOT(reqs.objreq_InvasionPlans), self.step_Stage100_OpenGloughChest)(
      action,
      text ~= nil and text or action:getText()[1]
    )
  end

  -- Library steps
  self.step_OpenTreeDoor =
    LocStep:new(self, "Open the door to enter the Grand Tree.", { id.Loc.GNOME_IMP_TREEDOORL, id.Loc.GNOME_IMP_TREEDOORR }, wp(2465, 3492))

  self.step_DescendGrandTreeLadder = LocStep
    :new(self, "Right-click the ladder and choose to go to the bottom floor.", loc_GrandTreeLadder.id)
    :addDialogStep("all the way down")
    :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })

  self.step_TalkToNarnode = NpcStep:new(self, "Talk to King Narnode Shareen.", id.NPC.GRANDTREE_NARNODE, wp(2465, 3496))
  self.step_AscendGrandTreeLadder = LocStep:new(self, "Right-click the ladder and choose to go to the top floor.", loc_GrandTreeLadder.id)
    :addDialogStep("all the way down")
    :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })

  self.step_AscendHazelmereLadder = LocStep:new(
    self,
    "Climb up the ladder to Hazelmere's house east of Yanille; fairy ring CLS is right outside.",
    id.Loc.GNOME_AREA_IMP_LADDER_BOTTOM,
    wp(2677, 3087)
  )
    :setMaxRange(5)
    :addTele()
    :addRequirements(reqs.objreq_BarkSample)

  self.step_TalkToHazelmere = NpcStep:new(self, "Talk to Hazelmere.", id.NPC.GRANDTREE_HAZELMERE_MULTI, wp(2676, 3086, 1))
    :addRequirements(reqs.objreq_BarkSample)

  self.step_TalkToGlough = NpcStep:new(self, "Talk to Glough.", id.NPC.GRANDTREE_GLOUGH, wp(2478, 3463, 1))
  self.step_ClimbDownGnomeLadder =
    LocStep:new(self, "Climb down the ladder.", { id.Loc.GNOME_AREA_IMP_PLATFORM_LADDER_TOP, id.Loc.GNOME_AREA_IMP_LADDER_TOP_VAR3 })
      :setMaxRange(1)

  self.step_TalkToCharlie = NpcStep:new(self, "Talk to Charlie.", id.NPC.GRANDTREE_CHARLIE_MULTI, wp(2464, 3495, 3))
  self.step_OpenCupboard = LocStep:new(self, "Open the cupboard.", id.Loc.GRANDTREE_CUPBOARDCLOSED, wp(2476, 3465, 1))
    :addRequirements(FreeInventorySlotRequirement:new(1))

  self.step_SearchCupboard = LocStep:new(self, "Search the cupboard.", id.Loc.GRANDTREE_CUPBOARDOPEN, wp(2476, 3465, 1))
    :addRequirements(FreeInventorySlotRequirement:new(1))

  self.step_TalkToCaptainErrdo = NpcStep:new(
    self,
    "Talk to Captain Errdo. Low-level players beware that you will crash in an area surrounded by level 57 jogres.",
    id.NPC.PILOT_GRAND_TREE,
    wp(2464, 3502, 3)
  ):addDialogStep("Karamja")

  self.step_OpenMainStrongholdGate = LocStep:new(
    self,
    "Open the gate to the Tree Gnome Stronghold.",
    { id.Loc.GNOME_AREA_IMP_GATE, id.Loc.GNOME_AREA_IMP_GATE_OPEN },
    wp(2459, 3383)
  ):addTele()

  self.step_ClimbStile1 = LocStep
    :new(
      self,
      "Climb over the stile to enter the Tree Gnome Stronghold.<br><br>If you haven't entered the stronghold before you may need to go to the main gate instead.",
      id.Loc.GNOME_AREA_IMP_FENCE_STYLE,
      wp(2380, 3467)
    )
    :setMaxRange(1)
    :addTele()

  self.step_ClimbStile2 = LocStep
    :new(
      self,
      "Climb over the stile to enter the Tree Gnome Stronghold.<br><br>If you haven't entered the stronghold before you may need to go to the main gate instead.",
      id.Loc.GNOME_AREA_IMP_FENCE_STYLE,
      wp(2368, 3425)
    )
    :setMaxRange(1)
    :addTele()

  self.step_ClimbStile3 = LocStep
    :new(
      self,
      "Climb over the stile to enter the Tree Gnome Stronghold.<br><br>If you haven't entered the stronghold before you may need to go to the main gate instead.",
      id.Loc.GNOME_AREA_IMP_FENCE_STYLE,
      wp(2496, 3414)
    )
    :setMaxRange(1)
    :addTele()

  self.step_OpenGnomeballGate = LocStep:new(self, "Open the gate.", id.Loc.GATE_GNOMEBALL_GAME, wp(2382, 3488))
  self.step_OpenTerrorbirdPenGateSouth =
    LocStep:new(self, "Open the terrorbird pen gate.", id.Loc.GNOME_AREA_IMP_FENCE_GATE, wp(2380, 3425)):setMaxRange(1)
  self.step_OpenTerrorbirdPenGateNorth =
    LocStep:new(self, "Open the terrorbird pen gate.", id.Loc.GNOME_AREA_IMP_FENCE_GATE, wp(2383, 3433)):setMaxRange(1)
  self.step_GoToStrongholdOutsideNotInBuildings = ConditionalStep
    :new(self, self.step_OpenMainStrongholdGate, "Enter the Tree Gnome Stronghold.")
    :addStep(Logic.AND(ZoneRequirement:new(Zone:new(wp(2318, 3434), wp(2380, 3508))), reqs.skillreq_Agility61), self.step_ClimbStile1)
    :addStep(
      Logic.AND(
        ZoneRequirement:new(Zone:new(wp(2318, 3387), wp(2380, 3508))),
        Logic.NOT(reqs.zonereq_InOutsideTerrorbirdPenNorth),
        Logic.NOT(reqs.zonereq_InOutsideTerrorbirdPenSouth)
      ),
      self.step_ClimbStile2
    )
    :addStep(ZoneRequirement:new(Zone:new(wp(2494, 3370), wp(2550, 3421))), self.step_ClimbStile3)
    :addStep(ZoneRequirement:new(Zone:new(wp(2383, 3481), wp(2407, 3495))), self.step_OpenGnomeballGate)
    :addStep(
      Logic.AND(reqs.zonereq_InOutsideTerrorbirdPenSouth, reqs.locreq_SouthTerrorbirdGateClosed),
      self.step_OpenTerrorbirdPenGateSouth
    )
    :addStep(
      Logic.AND(reqs.zonereq_InOutsideTerrorbirdPenNorth, reqs.locreq_NorthTerrorbirdGateClosed),
      self.step_OpenTerrorbirdPenGateNorth
    )

  self.step_AscendHazelmereLadderNoFairyRing =
    self.step_AscendHazelmereLadder:copy():setText("Climb up the ladder to Hazelmere's house east of Yanille.")

  self.step_GoToStrongholdThenToGrandTree = ConditionalStep:new(self, self.step_OpenTreeDoor)
    :addStep(Logic.NOT(reqs.zonereq_InTreeGnomeStrongholdAllAreas), self.step_GoToStrongholdOutsideNotInBuildings)
    :addStep(Logic.OR(reqs.zonereq_InGloughMainFloor, reqs.zonereq_InGloughTopFloor), self.step_ClimbDownGnomeLadder)

  self.step_OpenShipyardGate = LocStep:new(
    self,
    "Open the gate to the shipyard and give the worker the password.",
    { id.Loc.GRANDTREE_FENCEGATE_R, id.Loc.GRANDTREE_FENCEGATE_L },
    wp(2945, 3042)
  ):addDialogStep("Glough")

  self.step_TalkToForeman = NpcStep:new(
    self,
    "Go to the foreman on the docks, talk to him, and answer his questions; alternatively you can kill him.",
    id.NPC.GRANDTREE_FOREMAN,
    wp(2998, 3041)
  )

  self.step_ClimbUpGloughLadder =
    LocStep:new(self, "Climb up the ladder to Glough's house.", id.Loc.GNOME_AREA_IMP_LADDER_BOTTOM, wp(2476, 3463)):setMaxRange(1)

  self.step_ClimbUpGloughLadderToTrapdoor =
    LocStep:new(self, "Climb up the ladder to the top floor.", id.Loc.GNOME_AREA_IMP_PLATFORM_LADDER):setMaxRange(1)

  self.step_OpenGrandTreeTrapdoor = LocStep:new(self, "Open the trap door.", id.Loc.GRANDTREE_TRAPDOORUNDER, wp(2463, 3497))
  self.step_SearchRoots = LocStep
    :new(
      self,
      "Search the roots in the Grand Tree mine until you find the hidden Daconia rock. Ensure you confirm the message that pops up so you receive the rock.",
      { id.Loc.GNOME_AREA_IMP_MINE_LARGE_ROOT_VAR1, id.Loc.GNOME_AREA_IMP_MINE_LARGE_ROOT_VAR2 },
      wp(2481, 9904)
    )
    :hideArrow()
    :addRequirements(FreeInventorySlotRequirement:new(1))

  self.step_GoToStrongholdThenToGrandTree = ConditionalStep:new(self, self.step_OpenTreeDoor)
    :addStep(Logic.NOT(reqs.zonereq_InTreeGnomeStrongholdAllAreas), self.step_GoToStrongholdOutsideNotInBuildings)
    :addStep(Logic.OR(reqs.zonereq_InGloughMainFloor, reqs.zonereq_InGloughTopFloor), self.step_ClimbDownGnomeLadder)

  self.step_GoToStrongholdThenToGrandTreeThenToBottomFloor =
    ConditionalStep:new(self, self.step_DescendGrandTreeLadder)
      :addStep(Logic.NOT(reqs.zonereq_InGrandTree), self.step_GoToStrongholdThenToGrandTree)

  self.step_TalkToNarnodeRetrieveTwigs = guard_ReturnToGrandTreeBottomFloor(
    self.step_TalkToNarnode:copy():setText("Talk to King Narnode Shareen to retrieve the twigs.")
  ):setVisibleWhen(reqs.req_NeedTwigs)

  self.step_TalkToNarnodeRetrieveBark = guard_ReturnToGrandTreeBottomFloor(
    self.step_TalkToNarnode
      :copy()
      :setText("Talk to King Narnode Shareen to retrieve another bark sample.")
      :addRequirements(FreeInventorySlotRequirement:new(1))
  )

  self.step_TalkToNarnodeInformDaconia = self.step_TalkToNarnode
    :copy()
    :setText("Return to King Narnode Shareen and tell him what Hazelmere's note says.")
    :addDialogStep("I think so")
    :addDialogStepWithExclusion("None of the above", reqs.ifacereq_KingsSealDaconia)
    :addDialogStep("King's seal", "Daconia")

  self.step_TalkToNarnodeDaconiaPuzzle = self.step_TalkToNarnode
    :copy()
    :setText("Decode the message on Hazelmere's scroll then talk to King Narnode Shareen and choose the correct options.")
    :addDialogStep("I think so")

  self.step_OpenTreeDoor2 = self.step_OpenTreeDoor:copy():setText("Open the door to exit the grand tree.")

  self.step_ClimbUpGnomeLadder =
    LocStep:new(self, "Climb up the ladder to Glough's house.", id.Loc.GNOME_AREA_IMP_LADDER_BOTTOM, wp(2476, 3463)):setMaxRange(1)

  self.step_EnterGloughsHouseMainRoomFromStronghold = ConditionalStep:new(self, self.step_ClimbUpGnomeLadder)
    :addStep(reqs.zonereq_InGloughTopFloor, self.step_ClimbDownGnomeLadder)

  self.step_TalkToGlough2 = guard_ReturnToGloughMainRoomFromStronghold(self.step_TalkToGlough:copy())
  self.step_OpenTreeDoor3 = self.step_OpenTreeDoor2
  self.step_OpenShipyardGate1 =
    self.step_OpenShipyardGate:copy():addDialogStep("Ka", "Lu"):addDialogStepWithExclusion("Min", reqs.ifacereq_GloughSentMe)

  self.step_OpenShipyardGate2 =
    self.step_OpenShipyardGate:copy():setText("Open the gate to the shipyard and give the worker the password Charlie told you.")

  self.step_TalkToCharlie2 = self.step_TalkToCharlie:copy():setText("Talk to Charlie and remember the password he tells you.")

  self.step_TalkToNarnodeInvasionPlans = guard_ReturnToGrandTreeBottomFloor(
    self.step_TalkToNarnode
      :copy()
      :setText("Talk to King Narnode Shareen with the invasion plans.")
      :addRequirements({ reqs.objreq_InvasionPlans, FreeInventorySlotRequirement:new(4) })
  )

  self.step_TalkToForeman1 = self.step_TalkToForeman:copy():addDialogStep("Sadly", "Worm", "Anita")

  self.step_TalkToForeman2 = self.step_TalkToForeman:copy():setText(
    "Go to the foreman on the docks, talk to him, and answer his questions using the information received throughout the quest; alternatively you can kill him."
  )

  self.step_LeaveGrandTreeToStronghold = ConditionalStep:new(self, self.step_OpenTreeDoor2)
    :addStep(Logic.NOT(reqs.zonereq_InGrandTreeFloorBottom), self.step_DescendGrandTreeLadder)

  self.step_ClimbUpStairs = guard_ReturnToStronghold(
    guard_LeaveGrandTreeToStronghold(
      LocStep:new(
        self,
        "Climb up the stairs in the north-west of the stronghold to Anita's house",
        id.Loc.GNOME_AREA_IMP_STAIRS_BOTTOM_VAR1,
        wp(2388, 3512)
      ):setMaxRange(1)
    )
  )
  self.step_OpenChest = guard_ReturnToGloughMainRoomFromStronghold(
    LocStep:new(self, "Use Glough's key on the chest.", id.Loc.GRANDTREE_CHESTCLOSED, wp(2482, 3462, 1))
      :addRequirements(reqs.objreq_GloughsKey)
      :addIcon(id.Obj.GRANDTREE_GLOUGHSKEY)
  )

  self.step_TalkToNarnodeAcceptQuest =
    self.step_TalkToNarnode:copy():addDialogStep("You seem worried", "Accept Quest"):addRequirements(FreeInventorySlotRequirement:new(2))

  self.step_TalkToNarnodeReceiveBark = self.step_TalkToNarnode:copy():addRequirements(FreeInventorySlotRequirement:new(2))
  self.step_TalkToNarnodeGiveDaconia = self.step_TalkToNarnode:copy():addRequirements(reqs.objreq_DaconiaRock)

  self.step_UseTwigsOnPillarHint = LocStep
    :new(
      self,
      "Use your translation manual to find an appropriate word you can spell out with the twigs (by placing them on the pillars) that will unlock the trapdoor.",
      { id.Loc.GRANDTREE_PILLART, id.Loc.GRANDTREE_PILLARU, id.Loc.GRANDTREE_PILLARZ, id.Loc.GRANDTREE_PILLARO },
      wp(2488, 3467, 2)
    )
    :hideArrow()
    :addRequirements({ reqs.objreq_OTwig, reqs.objreq_TTwig, reqs.objreq_UTwig, reqs.objreq_ZTwig })

  self.step_UseTwigsOnPillarO = LocStep:new(self, "Use the O twig on the last pillar.", id.Loc.GRANDTREE_PILLARO, wp(2488, 3467, 2))
    :addRequirements(reqs.objreq_OTwig)
    :addIcon(id.Obj.GRANDTREE_TWIGO)

  self.step_PickUpTwigO = ObjStep:new(self, "Pick up the O twig.", id.Obj.GRANDTREE_TWIGO, wp(2486, 3467, 2))
  self.step_PlaceO = ConditionalStep:new(self, self.step_UseTwigsOnPillarO)
    :addStep(reqs.locreq_TwigsOPlacedIncorrectly, self.step_PickUpTwigO)

  self.step_UseTwigsOnPillarT = LocStep:new(self, "Use the T twig on the first pillar.", id.Loc.GRANDTREE_PILLART, wp(2485, 3467, 2))
    :addRequirements(reqs.objreq_TTwig)
    :addIcon(id.Obj.GRANDTREE_TWIGT)

  self.step_PickUpTwigT = ObjStep:new(self, "Pick up the T twig.", id.Obj.GRANDTREE_TWIGT, wp(2486, 3467, 2))
  self.step_PickUpTwigPillar1 = ObjStep:new(
    self,
    "Pick up the twig on the first pillar.",
    { id.Obj.GRANDTREE_TWIGU, id.Obj.GRANDTREE_TWIGZ, id.Obj.GRANDTREE_TWIGO },
    wp(2485, 3467, 2)
  )

  self.step_PlaceT = ConditionalStep:new(self, self.step_UseTwigsOnPillarT)
    :addStep(reqs.locreq_TwigsTPlacedIncorrectly, self.step_PickUpTwigT)
    :addStep(reqs.locreq_TwigsTPillarIncorrect, self.step_PickUpTwigPillar1)

  self.step_UseTwigsOnPillarU = LocStep:new(self, "Use the U twig on the second pillar.", id.Loc.GRANDTREE_PILLARU, wp(2486, 3467, 2))
    :addRequirements(reqs.objreq_UTwig)
    :addIcon(id.Obj.GRANDTREE_TWIGU)

  self.step_PickUpTwigU = ObjStep:new(self, "Pick up the U twig.", id.Obj.GRANDTREE_TWIGU, wp(2486, 3467, 2))
  self.step_PickUpTwigPillar2 =
    ObjStep:new(self, "Pick up the twig on the second pillar.", { id.Obj.GRANDTREE_TWIGZ, id.Obj.GRANDTREE_TWIGO }, wp(2486, 3467, 2))

  self.step_PlaceU = ConditionalStep:new(self, self.step_UseTwigsOnPillarU)
    :addStep(reqs.locreq_TwigsUPlacedIncorrectly, self.step_PickUpTwigU)
    :addStep(reqs.locreq_TwigsUPillarIncorrect, self.step_PickUpTwigPillar2)

  self.step_UseTwigsOnPillarZ = LocStep:new(self, "Use the Z twig on the third pillar.", id.Loc.GRANDTREE_PILLARZ, wp(2487, 3467, 2))
    :addRequirements(reqs.objreq_ZTwig)
    :addIcon(id.Obj.GRANDTREE_TWIGZ)

  self.step_PickUpTwigZ = ObjStep:new(self, "Pick up the Z twig.", id.Obj.GRANDTREE_TWIGZ, wp(2486, 3467, 2))
  self.step_PickUpTwigPillar3 = ObjStep:new(self, "Pick up the twig on the third pillar.", id.Obj.GRANDTREE_TWIGO, wp(2487, 3467, 2))
  self.step_PlaceZ = ConditionalStep:new(self, self.step_UseTwigsOnPillarZ)
    :addStep(reqs.locreq_TwigsZPlacedIncorrectly, self.step_PickUpTwigZ)
    :addStep(reqs.locreq_TwigsZPillarIncorrect, self.step_PickUpTwigPillar3)

  self.step_AddTwigsToPillars = ConditionalStep:new(self, self.step_PlaceO)
    :addStep(Logic.NOT(reqs.locreq_TwigsTPlaced), self.step_PlaceT)
    :addStep(Logic.NOT(reqs.locreq_TwigsUPlaced), self.step_PlaceU)
    :addStep(Logic.NOT(reqs.locreq_TwigsZPlaced), self.step_PlaceZ)

  self.step_PuzzleTwigsContainer = PuzzleWrapperStep:new(self, self.step_AddTwigsToPillars, self.step_UseTwigsOnPillarHint)
  self.step_PlaceTwigs = guard_ReturnToStronghold(
    guard_LeaveGrandTreeToStronghold(
      ConditionalStep
        :new(self, self.step_PuzzleTwigsContainer, "Go to the top floor of Glough's house and use the twigs to unlock the trapdoor.")
        :addStep(Logic.NOR(reqs.zonereq_InGloughMainFloor, reqs.zonereq_InGloughTopFloor), self.step_ClimbUpGloughLadder)
        :addStep(reqs.zonereq_InGloughMainFloor, self.step_ClimbUpGloughLadderToTrapdoor)
    )
  )

  self.step_PuzzleShipyardGate = PuzzleWrapperStep:new(self, self.step_OpenShipyardGate1, self.step_OpenShipyardGate2)
  self.step_FlyToKaramja =
    ConditionalStep
      :new(self, self.step_TalkToCaptainErrdo, "Go to the top floor of the Grand Tree and speak to Captain Errdo to fly to Karamja.")
      :addStep(Logic.NOT(reqs.zonereq_InGrandTree), self.step_GoToStrongholdThenToGrandTree)
      :addStep(Logic.NOT(reqs.zonereq_InGrandTreeFloorTop), self.step_AscendGrandTreeLadder)

  self.step_EnterShipyard = ConditionalStep:new(
    self,
    self.step_PuzzleShipyardGate,
    "Go to the top floor of the Grand Tree, speak to Captain Errdo to fly to Karamja, and enter the shipyard."
  ):addStep(Logic.NOT(reqs.zonereq_InEastKaramja), self.step_FlyToKaramja)

  self.step_PuzzleForemanQuestions = PuzzleWrapperStep:new(self, self.step_TalkToForeman1, self.step_TalkToForeman2)
  self.step_PuzzleForemanQuestions =
    ConditionalStep:new(self, self.step_PuzzleForemanQuestions, "Talk to the foreman on the docks and answer his questions, or defeat him.")

  self.step_PuzzleCharliePassword = PuzzleWrapperStep:new(self, self.step_TalkToCharlie, self.step_TalkToCharlie2)
  self.step_GoToRoots = ConditionalStep:new(self, self.step_OpenGrandTreeTrapdoor)
    :addStep(Logic.NOT(reqs.zonereq_InGrandTree), self.step_OpenTreeDoor)
    :addStep(Logic.NOT(reqs.zonereq_InGrandTreeFloorBottom), self.step_DescendGrandTreeLadder)

  self.step_TalkToAnita = NpcStep:new(self, "Talk to Anita.", id.NPC.GRANDTREE_ANITA, wp(2391, 3513, 1))
  self.step_ClimbDownStairs = LocStep:new(self, "Climb down the stairs.", id.Loc.GNOME_AREA_IMP_STAIRS_TOP_VAR1, wp(2389, 3513, 1))
    :setMaxRange(1)

  self.step_DefeatDemon = NpcStep:new(self, "Defeat the black demon.", id.NPC.GRANDTREE_BLACKDEMON):addSafeTiles(wp(2487, 9859, 0))
  self.step_OpenTrapdoor = LocStep:new(self, "Open the trapdoor.", id.Loc.GRANDTREE_TRAPDOORCLOSED, wp(2487, 3464, 2))

  self.step_TalkToNarnodeAfterDemon = NpcStep:new(
    self,
    "Talk to King Narnode Shareen. There is a break in the conversation you need to wait for when he calls for the guard.",
    id.NPC.GRANDTREE_NARNODE,
    wp(2464, 9900)
  )

  -- Stage Holders
  self.step_Stage0_Stage5_StartQuest =
    ConditionalStep
      :new(self, self.step_TalkToNarnodeAcceptQuest, "Enter the Grand Tree in the Tree Gnome Stronghold and speak to King Narnode Shareen.")
      :addStep(
        Logic.NOR(reqs.zonereq_InGrandTreeFloorBottom, reqs.zonereq_InGrandTreeRoots),
        self.step_GoToStrongholdThenToGrandTreeThenToBottomFloor
      )
      :addStep(reqs.zonereq_InGrandTreeFloorBottom, self.step_TalkToNarnodeAcceptQuest)

  self.step_Stage10_Hazelmere =
    ConditionalStep
      :new(self, self.step_TalkToHazelmere, "Go to Hazelmere's house to the east of Yanille with the bark sample and speak to him.")
      :addStep(Logic.NOT(reqs.objreq_BarkSample), self.step_TalkToNarnodeRetrieveBark)
      :addStep(Logic.AND(Logic.NOT(reqs.zonereq_InHazelmereHouse), reqs.varreq_UnlockedFairyRings), self.step_AscendHazelmereLadder)
      :addStep(Logic.NOR(reqs.zonereq_InHazelmereHouse, reqs.varreq_UnlockedFairyRings), self.step_AscendHazelmereLadderNoFairyRing)

  self.step_Stage20_DaconiaPuzzleContainer = guard_ReturnToGrandTreeBottomFloor(
    PuzzleWrapperStep:new(self, self.step_TalkToNarnodeInformDaconia, self.step_TalkToNarnodeDaconiaPuzzle),
    "Return to King Narnode Shareen and tell him what Hazelmere's note says."
  )

  self.step_Stage30_GloughSaysCharlieCaught = guard_ReturnToStronghold(
    ConditionalStep:new(self, self.step_TalkToGlough, "Talk to Glough in the house south-east of the Grand Tree.")
      :addStep(reqs.zonereq_InGrandTree, self.step_LeaveGrandTreeToStronghold)
      :addStep(Logic.NOT(reqs.zonereq_InGloughMainFloor), self.step_EnterGloughsHouseMainRoomFromStronghold)
  )

  self.step_Stage40_TalkToNarnodeCharlieCaught = guard_ReturnToGrandTreeBottomFloor(self.step_TalkToNarnode:copy())
  self.step_Stage50_TalkToCharlieOutsidePrison = guard_ReturnToGrandTreeAnyLevel(
    ConditionalStep:new(self, self.step_TalkToCharlie, "Climb to the top floor of the Grand Tree and talk to Charlie.")
      :addStep(Logic.NOT(reqs.zonereq_InGrandTreeFloorTop), self.step_AscendGrandTreeLadder)
  )

  self.step_Stage60_GetGloughJournal = guard_ReturnToStronghold(
    guard_LeaveGrandTreeToStronghold(
      guard_ReturnToGloughMainRoomFromStronghold(
        ConditionalStep:new(self, self.step_SearchCupboard, "Return to Glough's house and search the cupboard.")
          :addStep(Logic.AND(reqs.locreq_CupboardClosed, Logic.NOT(reqs.objreq_Journal)), self.step_OpenCupboard)
      )
    )
  )

  self.step_Stage70_GetArrested = guard_ReturnToStronghold(
    ConditionalStep:new(self, self.step_TalkToNarnode, "Talk to Glough who will have you arrested.")
      :addStep(
        Logic.AND(
          reqs.zonereq_InGrandTree,
          Logic.NOT(reqs.zonereq_InGrandTreeFloorBottom),
          Logic.NOT(reqs.zonereq_InPrison),
          Logic.NOT(reqs.npcreq_Narnode)
        ),
        self.step_DescendGrandTreeLadder
      )
      :addStep(reqs.zonereq_InGrandTreeFloorBottom, self.step_OpenTreeDoor3)
      :addStep(Logic.OR(Logic.NOR(reqs.zonereq_InPrison, reqs.npcreq_Narnode), reqs.zonereq_InGloughMainFloor), self.step_TalkToGlough2)
      :addStep(Logic.AND(reqs.zonereq_InPrison, Logic.NOT(reqs.npcreq_Narnode)), self.step_PuzzleCharliePassword)
  )

  self.step_Stage80_EnterShipyard = ConditionalStep
    :new(self, self.step_PuzzleForemanQuestions, "Enter the Karamja Shipyard and speak to the foreman.")
    :addStep(Logic.NOT(reqs.zonereq_InKaramjaShipyard), self.step_EnterShipyard)

  self.step_Stage90_TalkToCharlieOutsidePrison = guard_ReturnToGrandTreeAnyLevel(
    ConditionalStep:new(self, self.step_TalkToCharlie, "Climb to the top floor of the Grand Tree and talk to Charlie.")
      :addStep(Logic.NOT(reqs.zonereq_InGrandTreeFloorTop), self.step_AscendGrandTreeLadder)
  )

  self.step_Stage100_OpenGloughChest =
    ConditionalStep:new(self, self.step_OpenChest, "Get the key to Glough's chest from Anita then open the chest in Glough's house.")
      :addStep(Logic.NOR(reqs.zonereq_InAnitasHouse, reqs.objreq_GloughsKey), self.step_ClimbUpStairs)
      :addStep(Logic.NOT(reqs.objreq_GloughsKey), self.step_TalkToAnita)
      :addStep(reqs.zonereq_InAnitasHouse, self.step_ClimbDownStairs)

  self.step_Stage110_ShowNarnodeInvasionPlans = guard_ReturnToStronghold(
    guard_RetrieveInvasionPlans(
      ConditionalStep:new(self, self.step_TalkToNarnodeInvasionPlans, "Talk to King Narnode Shareen with the invasion plans.")
        :addStep(Logic.OR(reqs.zonereq_InGloughMainFloor, reqs.zonereq_InGloughTopFloor), self.step_ClimbDownGnomeLadder)
    )
  )

  self.step_Stage120_PlaceTwigs = ConditionalStep:new(self, self.step_TalkToNarnodeRetrieveTwigs)
    :addStep(Logic.NOT(reqs.req_NeedTwigs), self.step_PlaceTwigs)

  self.step_Stage130_DefeatDemon = guard_ReturnToStronghold(
    ConditionalStep:new(self, self.step_DefeatDemon, "Open the trapdoor on the top floor of Glough's house, then defeat the black demon.")
      :addStep(
        Logic.NOR(reqs.zonereq_InGloughMainFloor, reqs.zonereq_InGloughTopFloor, reqs.zonereq_InGrandTreeRoots),
        self.step_ClimbUpGloughLadder
      )
      :addStep(Logic.NOR(reqs.zonereq_InGloughTopFloor, reqs.zonereq_InGrandTreeRoots), self.step_ClimbUpGloughLadderToTrapdoor)
      :addStep(reqs.zonereq_InGloughTopFloor, self.step_OpenTrapdoor)
      :addRequirements(reqs.req_Weapons)
      :addRecommended(reqs.req_Food)
  )

  self.step_Stage140_SpeakToKingInRoots = guard_ReturnToStronghold(
    ConditionalStep
      :new(self, self.step_TalkToNarnodeAfterDemon, "In the roots area underneath the Grand Tree, speak to King Narnode Shareen.")
      :addStep(Logic.NOT(reqs.zonereq_InGrandTreeRoots), self.step_GoToRoots)
  )

  -- There is no identifier for which root the Daconia is in (that I could see)
  self.step_Stage150_FindDaconia = guard_ReturnToStronghold(
    guard_ReturnToGrandTreeAnyLevel(
      ConditionalStep:new(
        self,
        self.step_TalkToNarnodeGiveDaconia,
        "Search the roots in the Grand Tree mine to find the hidden Daconia rock and give it to King Narnode."
      ):addStep(Logic.NOT(reqs.objreq_DaconiaRock), self.step_SearchRoots)
    )
  )
end

---@return table<integer, Step>
function GrandTree:loadSteps()
  return {
    [0] = self.step_Stage0_Stage5_StartQuest,
    [5] = self.step_Stage0_Stage5_StartQuest,
    [10] = self.step_Stage10_Hazelmere,
    [20] = self.step_Stage20_DaconiaPuzzleContainer,
    [30] = self.step_Stage30_GloughSaysCharlieCaught,
    [40] = self.step_Stage40_TalkToNarnodeCharlieCaught,
    [50] = self.step_Stage50_TalkToCharlieOutsidePrison,
    [60] = self.step_Stage60_GetGloughJournal,
    [70] = self.step_Stage70_GetArrested,
    [80] = self.step_Stage80_EnterShipyard,
    [90] = self.step_Stage90_TalkToCharlieOutsidePrison,
    [100] = self.step_Stage100_OpenGloughChest,
    [110] = self.step_Stage110_ShowNarnodeInvasionPlans,
    [120] = self.step_Stage120_PlaceTwigs,
    [130] = self.step_Stage130_DefeatDemon,
    [140] = self.step_Stage140_SpeakToKingInRoots,
    [150] = self.step_Stage150_FindDaconia,
  }
end

---@return Section[]
function GrandTree:getSections()
  return {
    Section:new("Getting to the root of the problem", {
      self.step_Stage0_Stage5_StartQuest,
      self.step_Stage10_Hazelmere,
      self.step_Stage20_DaconiaPuzzleContainer,
      self.step_Stage30_GloughSaysCharlieCaught,
      self.step_Stage40_TalkToNarnodeCharlieCaught,
      self.step_Stage50_TalkToCharlieOutsidePrison,
      self.step_Stage60_GetGloughJournal,
      self.step_Stage70_GetArrested,
    }, {}, {
      self.reqs.objreq_FairyRingStaff,
    }),
    Section:new("Uncovering Glough's plans", {
      self.step_Stage80_EnterShipyard,
      self.step_Stage90_TalkToCharlieOutsidePrison,
      self.step_Stage100_OpenGloughChest,
      self.step_Stage110_ShowNarnodeInvasionPlans,
    }, {}, {
      self.reqs.req_Food,
    }),
    Section:new("Healing the grand tree", {
      self.step_TalkToNarnodeRetrieveTwigs,
      self.step_PlaceTwigs,
      self.step_Stage130_DefeatDemon,
      self.step_Stage140_SpeakToKingInRoots,
      self.step_Stage150_FindDaconia,
    }, {
      self.reqs.req_Weapons,
    }, {
      self.reqs.req_Food,
    }),
  }
end

---@return Reward[]
function GrandTree:getRewards()
  return {
    Reward:questPoints(5),
    Reward:new("18,400 XP lamp in either Attack, Strength, Defence, Constitution, Ranged, Magic, or Necromancy"),
    Reward:experience(SkillType.AGILITY, 7900, true),
    Reward:experience(SkillType.MAGIC, 2150, true),
    Reward:new("Ability to use the Grand Tree mine"),
    Reward:new("Ability to use the gnome glider transportation system"),
    Reward:new("Ability to use the shortcut from the Grand Tree to the Barbarian Outpost at 37 Agility"),
    Reward:new("Ability to teleport using the spirit tree in the Tree Gnome Stronghold."),
  }
end

return GrandTree
