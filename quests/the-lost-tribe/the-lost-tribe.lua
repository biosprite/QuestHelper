local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local EmoteStep = require("src/steps/emote")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc_Mistag = { id = id.NPC.LOST_TRIBE_MISTAG, loc = wp(3318, 9618) }
local npc_Sigmund = { id = id.NPC.LOST_TRIBE_SIGMUND, loc = wp(3212, 3220, 1) }
local var_SwampHole = "LOST_TRIBE_HOLE_2_DUG"
local loc = {
  BobDoorClosed = { id = id.Loc.BUILD_IMP_LUMBRIDGE_DOOR1_CLOSED, loc = wp(3234, 3203) },
  ChurchDoorClosed = { id = { id.Loc.FAI_LUMBRIDGE_CHURCH_DOOR_L, id.Loc.FAI_LUMBRIDGE_CHURCH_DOOR_R }, loc = wp(3239, 3210) },
  DukesBedroomDoorClosed = { id = id.Loc.FAI_LUMBRIDGE_DOOR1_CLOSED, loc = wp(3207, 3222, 1) },
  GoblinVillageDoorClosed = {
    id = { id.Loc.GOB_VILLAGE_2012_MAKESHIFT_DOOR_VAR1_CLOSED, id.Loc.GOB_VILLAGE_2012_MAKESHIFT_DOOR_VAR2_CLOSED },
    loc = wp(2958, 3511),
  },
  LibraryDoorClosed = { id = id.Loc.FAI_VARROCK_CASTLE_DOOR, loc = wp(3210, 3490) },
}

---@class LostTribe: QuestHelper
---@field reqs table<string, any>
local LostTribe = QuestHelper:new("The Lost Tribe", "LOST_TRIBE")

---@return nil
function LostTribe:setupRequirements()
  self.reqs = {
    ifacereq_GoblinBook = WidgetRequirement:new("interface", id.Interface.LOST_TRIBE_SYMBOL_BOOK, true, false),
    locreq_BobDoorClosed = LocRequirement:new("", loc.BobDoorClosed.id):addCoords({ wp(3234, 3203) }),
    locreq_ChurchDoorClosed = LocRequirement:new("", loc.ChurchDoorClosed.id):addCoords({ wp(3239, 3210) }),
    locreq_DukesBedroomDoorClosed = LocRequirement:new("", loc.DukesBedroomDoorClosed.id):addCoords({ wp(3207, 3222, 1) }),
    locreq_GoblinVillageDoorClosed = LocRequirement:new("", loc.GoblinVillageDoorClosed.id):addCoords({ wp(2957, 3511), wp(2958, 3511) }),
    locreq_GoblinVillageDoorOpen = LocRequirement:new(
      "",
      { id.Loc.GOB_VILLAGE_2012_MAKESHIFT_DOOR_VAR1_OPEN, id.Loc.GOB_VILLAGE_2012_MAKESHIFT_DOOR_VAR2_OPEN }
    ):addCoords({ wp(2957, 3511), wp(2958, 3511) }),
    locreq_HAMTrapdoorOpen = LocRequirement:new("", id.Loc.HAM_TRAPDOOR_OPEN):addCoords({ wp(3165, 3252) }),
    locreq_LibraryDoorClosed = LocRequirement:new("", loc.LibraryDoorClosed.id):addCoords({ wp(3210, 3490) }),
    objreq_Brooch = ItemRequirement:new("Brooch", id.Obj.LOST_TRIBE_BROOCH),
    objreq_GoblinBook = ItemRequirement:new("Goblin symbol book", id.Obj.LOST_TRIBE_BOOK):setHighlightInInventory(),
    objreq_LightSource = ItemRequirement:new("Lit light source, or a cape or headband that acts as one", {
      id.Obj.TORCH_LIT,
      id.Obj.LIT_CANDLE,
      id.Obj.LIT_BLACK_CANDLE,
      id.Obj.OIL_LAMP_LIT,
      id.Obj.CANDLE_LANTERN_LIT,
      id.Obj.CANDLE_LANTERN_BLACK_LIT,
      id.Obj.OIL_LANTERN_LIT,
      id.Obj.BULLSEYE_LANTERN_LIT,
      id.Obj.TOG_SAPPHIRE_LANTERN_LIT,
      id.Obj.BULLSEYE_LANTERN_LIT_LUNAR_QUEST,
      id.Obj.CAVE_GOBLIN_MINING_HELMET_LIT,
      id.Obj.ATSEER_SEERS_HEADBAND,
      id.Obj.ATSEER_SEERS_HEADBAND2,
      id.Obj.ATSEER_SEERS_HEADBAND3,
      id.Obj.ATSEER_SEERS_HEADBAND4,
      id.Obj.TRH46_FLAMING_HEAD,
      id.Obj.INVENT_LIGHTBULB_HAT,
      id.Obj.SKILLCAPE_FIREMAKING,
      id.Obj.SKILLCAPE_FIREMAKING_TRIMMED_HOODED,
      id.Obj.SKILLCAPE_120_FIREMAKING,
      id.Obj.SKILLCAPE_INVERTED_120_FIREMAKING,
      id.Obj.SKILLCAPE_MAX,
    }),
    objreq_PeaceTreaty = ItemRequirement:new("Peace treaty", id.Obj.LOST_TRIBE_TREATY),
    objreq_Pickaxe = ItemRequirement:new("Any pickaxe", {
      id.Obj.BRONZE_PICKAXE,
      id.Obj.IRON_PICKAXE,
      id.Obj.STEEL_PICKAXE,
      id.Obj.MITHRIL_PICKAXE,
      id.Obj.ADAMANT_PICKAXE,
      id.Obj.RUNE_PICKAXE,
      id.Obj.DRAGON_PICKAXE,
      id.Obj.CRYSTAL_PICKAXE,
      id.Obj.ORIKALKUM_PICKAXE,
      id.Obj.NECRONIUM_PICKAXE,
      id.Obj.BANE_PICKAXE,
      id.Obj.ELDER_RUNE_PICKAXE,
      id.Obj.PRIMAL_PICKAXE,
      id.Obj.RA5_IMCANDO_PICKAXE,
      id.Obj.EARTH_SONG_PICKAXE,
      id.Obj.LIFE_DEATH_PICKAXE,
    }):includeToolBelt("TOOLBELT_PICKAXE"),
    objreq_Silverware = ItemRequirement:new("Silverware", id.Obj.LOST_TRIBE_SILVERWARE),
    textreq_NotAereck = DialogRequirement:new("The castle is even older than this church"),
    textreq_NotBob = DialogRequirement:new("But we should find whoever is responsible and slay them!"),
    textreq_NotCook = DialogRequirement:new({ "There was rock dust everywhere", "it got on all my ingredients!" }),
    textreq_NotDuke = DialogRequirement:new("I'm waiting for a team of builders to come and repair it."),
    textreq_NotHans = DialogRequirement:new("I had to spend all day clearing it up!"),
    zonereq_InBedroom = ZoneRequirement:new(Zone:new(wp(3208, 3218, 1), wp(3213, 3225, 1))),
    zonereq_InBobsAxes = ZoneRequirement:new(Zone:new(wp(3227, 3201), wp(3233, 3205))),
    zonereq_InCellar = ZoneRequirement:new(Zone:new(wp(3208, 9615), wp(3219, 9625))),
    zonereq_InCellarAndTunnels = ZoneRequirement:new(Zone:new(wp(3208, 9600), wp(3325, 9657))),
    zonereq_InChurch = ZoneRequirement:new({ Zone:new(wp(3240, 3208), wp(3241, 3211)), Zone:new(wp(3242, 3204), wp(3249, 3215)) }),
    zonereq_InFlag = ZoneRequirement:new(Zone:new(wp(3207, 3215, 3), wp(3210, 3222, 3))),
    zonereq_InHAMHideout = ZoneRequirement:new(Zone:new(wp(3140, 9606), wp(3188, 9658))),
    zonereq_InMiddleFloor = ZoneRequirement:new(Zone:new(wp(3204, 3207, 1), wp(3216, 3230, 1))),
    zonereq_InMines = ZoneRequirement:new(Zone:new(wp(3307, 9602), wp(3325, 9657))),
    zonereq_InStartOfTunnel = ZoneRequirement:new(Zone:new(wp(3222, 9603), wp(3272, 9618))),
    zonereq_InSwampCaves = ZoneRequirement:new(Zone:new(wp(3136, 9538), wp(3259, 9599))),
    zonereq_InTopFloor = ZoneRequirement:new(Zone:new(wp(3204, 3207, 2), wp(3213, 3230, 2))),
  }
  self.reqs.req_CanEnterBedroom =
    Logic.OR(Logic.AND(Logic.NOT(self.reqs.locreq_DukesBedroomDoorClosed), self.reqs.zonereq_InMiddleFloor), self.reqs.zonereq_InBedroom)
  self.reqs.zonereq_InCastleNotBottomFloor =
    Logic.OR(self.reqs.zonereq_InMiddleFloor, self.reqs.zonereq_InTopFloor, self.reqs.zonereq_InFlag)
  self.reqs.zonereq_InCellarTunnelsSwamp = Logic.OR(self.reqs.zonereq_InCellarAndTunnels, self.reqs.zonereq_InSwampCaves)
  self.reqs.zonereq_InTunnels = Logic.AND(Logic.NOT(self.reqs.zonereq_InCellar), self.reqs.zonereq_InCellarAndTunnels)
end

---@return Requirement[]
function LostTribe:getRequiredItems()
  return {
    self.reqs.ifacereq_GoblinBook,
    self.reqs.objreq_LightSource,
  }
end

---@return nil
function LostTribe:setupSteps()
  local reqs = self.reqs
  -- Helper Steps --
  self.step_TalkToDuke = NpcStep:new(self, "Talk to Duke Horacio.", id.NPC.DUKE_OF_LUMBRIDGE, wp(3212, 3220, 1))
  self.step_ClimbDownStairs = LocStep:new(self, "Climb down the staircase.", {
    id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_TOP,
    id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_TOP_MIRROR,
    id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_MIDDLE,
    id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_MIDDLE_MIRROR,
  }, wp(3204, 3207, 1)):addDialogStep("Go down")

  self.step_OpenBedroomDoor =
    LocStep:new(self, "Open the Duke's bedroom door.", loc.DukesBedroomDoorClosed.id, loc.DukesBedroomDoorClosed.loc):setMaxRange(1)

  self.step_ClimbOutOfCellar = LocStep:new(self, "Climb the ladder to leave the cellar.", id.Loc.DI1_LADDER_FROM_CELLAR, wp(3209, 9616))
  self.step_EnterLumbridgeSwampCaveHole =
    LocStep:new(self, "Squeeze through the hole back to the tunnels.", id.Loc.TOG2012_IMP_SWAMP_LOST_TRIBE_ENTRANCE, wp(3224, 9600))
      :addRequirements(reqs.objreq_LightSource)

  self.step_EnterLumbridgeCellarFromTunnel = LocStep:new(
    self,
    "Squeeze through the hole back to the cellar.",
    id.Loc.GOBLIN_MINE2012_CAVE_LOST_TRIBE_CELLER_ENTRANCE_RUBBLE_POLY,
    wp(3221, 9618)
  ):addRequirements(reqs.objreq_LightSource)

  self.step_FollowMistag =
    NpcStep:new(self, "Right-click Mistag and follow her back to the start of the tunnels.", npc_Mistag.id, npc_Mistag.loc):setRightClick()

  self.step_LeaveCavesAndCellar = ConditionalStep:new(self, self.step_ClimbOutOfCellar)
    :addStep(Logic.AND(reqs.zonereq_InSwampCaves, VarRequirement:new(var_SwampHole, 1)), self.step_EnterLumbridgeSwampCaveHole)
    :addStep(reqs.zonereq_InStartOfTunnel, self.step_EnterLumbridgeCellarFromTunnel)
    :addStep(reqs.zonereq_InMines, self.step_FollowMistag)

  self.step_ClimbUpStairsBottomFloor = LocStep:new(
    self,
    "Climb up the staircase in Lumbridge Castle.",
    { id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_BOTTOM, id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_BOTTOM_MIRROR },
    wp(3204, 3207)
  ):addTele()

  self.step_ClimbDownLadder = LocStep:new(self, "Climb down the ladder.", id.Loc.FAI_LUMBRIDGE_FLAG_LADDER_DOWN, wp(3207, 3223, 3))
  self.step_OpenChurchDoor = LocStep:new(self, "Open the doors to the church.", loc.ChurchDoorClosed.id, loc.ChurchDoorClosed.loc)
    :allowMultipleHighlights()

  self.step_OpenBobsDoor = LocStep:new(self, "Open the door of Bob's Axes.", loc.BobDoorClosed.id, loc.BobDoorClosed.loc)
  self.step_GoToMiddleFloor = ConditionalStep:new(self, self.step_ClimbUpStairsBottomFloor)
    :addStep(reqs.zonereq_InFlag, self.step_ClimbDownLadder)
    :addStep(reqs.zonereq_InTopFloor, self.step_ClimbDownStairs)
    :addStep(Logic.AND(reqs.zonereq_InChurch, reqs.locreq_ChurchDoorClosed), self.step_OpenChurchDoor)
    :addStep(Logic.AND(reqs.zonereq_InBobsAxes, reqs.locreq_BobDoorClosed), self.step_OpenBobsDoor)

  self.step_ReturnToDukesBedroomFromQuest = ConditionalStep:new(self, self.step_OpenBedroomDoor)
    :addStep(reqs.zonereq_InCellarTunnelsSwamp, self.step_LeaveCavesAndCellar)
    :addStep(Logic.NOT(reqs.zonereq_InMiddleFloor), self.step_GoToMiddleFloor)

  self.step_ReturnToGroundFloorFromCastleUpstairs1 = ConditionalStep
    :new(self, self.step_ClimbDownStairs, "Go to the bottom floor of the castle.")
    :addStep(Logic.AND(reqs.zonereq_InBedroom, reqs.locreq_DukesBedroomDoorClosed), self.step_OpenBedroomDoor)
    :addStep(reqs.zonereq_InFlag, self.step_ClimbDownLadder)

  self.step_GoDownTrapdoor =
    LocStep:new(self, "Climb down the trapdoor in the Lumbridge Castle kitchen.", id.Loc.QIP_COOK_TRAPDOOR_OPEN, wp(3209, 3216)):addTele()

  self.step_EnterHole = LocStep
    :new(self, "Squeeze through the hole to the tunnels.", id.Loc.LOST_TRIBE_CAVEWALL_HOLE_WALLDECOR, wp(3219, 9618))
    :addRequirements(reqs.objreq_LightSource)

  self.step_EnterLumbridgeSwampCaveHole1 = self.step_EnterLumbridgeSwampCaveHole:copy()
  self.step_ReturnToGroundFloorFromCastleUpstairs = ConditionalStep
    :new(self, self.step_ClimbDownStairs, "Go to the bottom floor of the castle.")
    :addStep(Logic.AND(reqs.zonereq_InBedroom, reqs.locreq_DukesBedroomDoorClosed), self.step_OpenBedroomDoor)
    :addStep(reqs.zonereq_InFlag, self.step_ClimbDownLadder)

  self.step_EnterCellarFromCastle =
    ConditionalStep:new(self, self.step_GoDownTrapdoor, "Enter the cellar using the ladder in the Lumbridge Castle kitchen."):addStep(
      Logic.AND(reqs.zonereq_InCastleNotBottomFloor, Logic.NOT(reqs.zonereq_InCellarAndTunnels)),
      self.step_ReturnToGroundFloorFromCastleUpstairs
    )

  self.step_EnterTunnels = ConditionalStep:new(self, self.step_EnterHole)
    :addStep(Logic.AND(reqs.zonereq_InSwampCaves, VarRequirement:new("LOST_TRIBE_HOLE_2_DUG", 1)), self.step_EnterLumbridgeSwampCaveHole1)
    :addStep(Logic.NOT(reqs.zonereq_InCellar), self.step_EnterCellarFromCastle)

  self.step_GoblinBowMistag = EmoteStep
    :new(self, "Perform the goblin bow emote when you are standing near Mistag.", "Goblin Bow", npc_Mistag.id)
    :addRequirements(reqs.objreq_LightSource)

  self.step_DigWall2 = LocStep
    :new(
      self,
      "Mine the rubble on the southern wall to the Lumbridge swamp caves so you can return to the tunnels easily if you fall in the next step.",
      id.Loc.GOBLIN_MINE2012_CAVE_LOST_TRIBE_ENTRANCE,
      wp(3224, 9602)
    )
    :addRequirements({ reqs.objreq_Pickaxe, reqs.objreq_LightSource })

  self.step_PuzzleNavigateCaveHint = Step:new(
    self,
    "Find a safe path through the cave to get to the Dorgeshuun mines on the east side. The symbols at the intersections can be referenced with the goblin symbol book to help decide which way to go. [Puzzle solution hidden]"
  )

  self.step_PuzzleNavigateCaveSolution = NpcStep:new(
    self,
    "Follow the path through the cave.<br><br>Don't click too far ahead as you may stray off the safe route.",
    npc_Mistag.id,
    npc_Mistag.loc
  )
    :addRoute(
      wp(3238, 9610, 0),
      wp(3251, 9616, 0),
      wp(3251, 9631, 0),
      wp(3234, 9631, 0),
      wp(3230, 9635, 0),
      wp(3230, 9644, 0),
      wp(3240, 9650, 0),
      wp(3246, 9646, 0),
      wp(3241, 9643, 0),
      wp(3241, 9640, 0),
      wp(3243, 9639, 0),
      wp(3249, 9639, 0),
      wp(3253, 9643, 0),
      wp(3255, 9654, 0),
      wp(3260, 9656, 0),
      wp(3269, 9657, 0),
      wp(3277, 9653, 0),
      wp(3278, 9649, 0),
      wp(3275, 9646, 0),
      wp(3272, 9645, 0),
      wp(3267, 9643, 0),
      wp(3269, 9638, 0),
      wp(3282, 9639, 0),
      wp(3286, 9645, 0),
      wp(3293, 9645, 0),
      wp(3298, 9642, 0),
      wp(3303, 9638, 0),
      wp(3305, 9632, 0),
      wp(3300, 9628, 0),
      wp(3298, 9628, 0),
      wp(3295, 9624, 0),
      wp(3291, 9616, 0),
      wp(3297, 9608, 0),
      wp(3304, 9608, 0),
      wp(3308, 9612, 0),
      wp(3311, 9613, 0),
      wp(3315, 9613, 0)
    )
    :addTiles({
      wp(3238, 9622, 0),
      wp(3239, 9622, 0),
      wp(3255, 9616, 0),
      wp(3260, 9636, 0),
      wp(3260, 9637, 0),
      wp(3244, 9635, 0),
      wp(3244, 9636, 0),
      wp(3250, 9646, 0),
      wp(3249, 9646, 0),
      wp(3273, 9641, 0),
      wp(3273, 9642, 0),
      wp(3275, 9630, 0),
      wp(3275, 9631, 0),
      wp(3269, 9617, 0),
      wp(3269, 9618, 0),
      wp(3287, 9631, 0),
      wp(3288, 9631, 0),
      wp(3301, 9618, 0),
      wp(3302, 9618, 0),
    }, { colour = 0xFF0000, fill = 0x702828, cross = true, lineWidth = 3, blocksRoute = true })

  self.step_PuzzleNavigateCaveContainer = PuzzleWrapperStep
    :new(self, self.step_PuzzleNavigateCaveSolution, self.step_PuzzleNavigateCaveHint)
    :addRequirements(reqs.objreq_LightSource)

  local guard_ReturnToTunnels = ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_InTunnels), self.step_EnterTunnels)
  self.step_Stage7 = guard_ReturnToTunnels(
    ConditionalStep:new(self, self.step_GoblinBowMistag)
      :addStep(VarRequirement:new("LOST_TRIBE_HOLE_2_DUG"), self.step_DigWall2)
      :addStep(Logic.AND(reqs.zonereq_InSwampCaves, VarRequirement:new(var_SwampHole, 1)), self.step_EnterLumbridgeSwampCaveHole)
      :addStep(Logic.NOT(reqs.zonereq_InMines), self.step_PuzzleNavigateCaveContainer),
    "Return to the tunnels via Lumbridge Castle cellar, make your way through the cave until you reach the mines, and perform the Goblin Bow emote near Mistag."
  )

  local guard_ReturnToBedroom = ConditionalStep:gated(self, Logic.NOT(reqs.req_CanEnterBedroom), self.step_ReturnToDukesBedroomFromQuest)

  self.step_TalkToDuke4 = guard_ReturnToBedroom(self.step_TalkToDuke:copy():addDialogStep("I've made contact"), "Talk to Duke Horacio.")

  self.step_TalkToMistag = NpcStep:new(self, "Talk to Mistag.", npc_Mistag.id, npc_Mistag.loc):addRequirements(reqs.objreq_PeaceTreaty)

  self.step_TalkToDuke6 = guard_ReturnToBedroom(
    self.step_TalkToDuke:copy():setText("Talk to Duke Horacio to retrieve the peace treaty."):addDialogStep("What was I doing again?"),
    "Talk to Duke Horacio to retrieve the peace treaty."
  )

  self.step_FollowKazgar = guard_ReturnToTunnels(
    NpcStep:new(self, "Right-click Kazgar and follow him to the mines.", id.NPC.LOST_TRIBE_GUIDE, wp(3232, 9607))
      :setRightClick()
      :addRequirements(reqs.objreq_PeaceTreaty),
    "Right-click Kazgar and follow him to the mines."
  )

  self.step_Stage10 =
    ConditionalStep
      :new(self, self.step_TalkToMistag, "Return to the tunnels via Lumbridge Castle cellar, follow Kazgar and talk to Mistag.")
      :addStep(Logic.NOT(reqs.objreq_PeaceTreaty), self.step_TalkToDuke6)
      :addStep(Logic.NOT(reqs.zonereq_InMines), self.step_FollowKazgar)

  -- Remaining steps --
  -- Stage 0 Steps
  self.step_TalkToSigmund = NpcStep:new(self, "Talk to Sigmund.", npc_Sigmund.id, npc_Sigmund.loc):addDialogStep("quest", "Accept Quest")

  self.step_Stage0 = ConditionalStep:new(self, self.step_TalkToSigmund, "Go to the middle floor of Lumbridge Castle and speak to Sigmund.")
    :addStep(Logic.NOT(reqs.req_CanEnterBedroom), self.step_ReturnToDukesBedroomFromQuest)

  -- Stage 1 Steps
  self.step_TalkToBob = NpcStep:new(self, "Talk to Bob in the axe shop.", id.NPC.BOB, wp(3228, 3203)):addDialogStep("cellar")

  self.step_TalkToDuke1 = guard_ReturnToBedroom(self.step_TalkToDuke:copy():addDialogStep("cellar"), "Talk to Duke Horacio.")

  self.step_TalkToCook = NpcStep:new(self, "Talk to the Lumbridge Castle cook.", id.NPC.COOK, wp(3209, 3215))
    :addDialogStep("cellar", "Talk about quests.", "Talk about 'The Lost Tribe'.")

  self.step_TalkToHans = NpcStep:new(self, "Talk to Hans.", id.NPC.HANS, wp(3202, 3216)):addDialogStep("something else", "cellar")

  self.step_TalkToFatherAereck = NpcStep:new(self, "Talk to Father Aereck in the church.", id.NPC.FATHER_AERECK, wp(3246, 3205))
    :addDialogStep("cellar", "Talk about 'The Lost Tribe'.")

  self.step_Stage1 = ConditionalStep:new(
    self,
    self.step_TalkToBob,
    "Ask various people in Lumbridge what happened in the castle cellar until one mentions seeing a goblin."
  )
    :addStep(Logic.NOT(reqs.textreq_NotDuke), self.step_TalkToDuke1)
    :addStep(reqs.zonereq_InCastleNotBottomFloor, self.step_ReturnToGroundFloorFromCastleUpstairs1)
    :addStep(Logic.NOT(reqs.textreq_NotCook), self.step_TalkToCook)
    :addStep(Logic.NOT(reqs.textreq_NotHans), self.step_TalkToHans)
    :addStep(
      Logic.OR(
        Logic.AND(reqs.locreq_ChurchDoorClosed, Logic.NOT(reqs.zonereq_InChurch), Logic.NOT(reqs.textreq_NotAereck)),
        Logic.AND(reqs.locreq_ChurchDoorClosed, reqs.zonereq_InChurch, reqs.textreq_NotAereck)
      ),
      self.step_OpenChurchDoor
    )
    :addStep(Logic.NOT(reqs.textreq_NotAereck), self.step_TalkToFatherAereck)
    :addStep(
      Logic.OR(
        Logic.AND(reqs.locreq_BobDoorClosed, Logic.NOT(reqs.zonereq_InBobsAxes), Logic.NOT(reqs.textreq_NotBob)),
        Logic.AND(reqs.locreq_BobDoorClosed, reqs.zonereq_InBobsAxes, reqs.textreq_NotBob)
      ),
      self.step_OpenBobsDoor
    )

  -- Stage 2 Steps
  self.step_TalkToDuke2 = guard_ReturnToBedroom(self.step_TalkToDuke:copy():addDialogStep("cellar"), "Talk to Duke Horacio.")

  -- Stage 3 Steps
  self.step_DigWall =
    LocStep:new(self, "Mine the rubble on the eastern wall of the cellar.", id.Loc.LOST_TRIBE_CELLAR_HOLE_BLOCKING, wp(3219, 9618))
      :addRequirements(reqs.objreq_Pickaxe)

  self.step_ClimbDownStairs2 = self.step_ClimbDownStairs:copy()
  self.step_OpenBedroomDoor3 = self.step_OpenBedroomDoor:copy()
  self.step_ClimbDownLadder2 = self.step_ClimbDownLadder:copy()
  self.step_ReturnToGroundFloorFromCastleUpstairs2 = ConditionalStep
    :new(self, self.step_ClimbDownStairs2, "Go to the bottom floor of the castle.")
    :addStep(Logic.AND(reqs.zonereq_InBedroom, reqs.locreq_DukesBedroomDoorClosed), self.step_OpenBedroomDoor3)
    :addStep(reqs.zonereq_InFlag, self.step_ClimbDownLadder2)

  self.step_EnterCellarFromCastle1 =
    ConditionalStep:new(self, self.step_GoDownTrapdoor, "Enter the cellar using the ladder in the Lumbridge Castle kitchen."):addStep(
      Logic.AND(reqs.zonereq_InCastleNotBottomFloor, Logic.NOT(reqs.zonereq_InCellarAndTunnels)),
      self.step_ReturnToGroundFloorFromCastleUpstairs2
    )

  self.step_Stage3 = ConditionalStep:new(
    self,
    self.step_DigWall,
    "Enter the cellar using the ladder in the Lumbridge Castle kitchen and mine the rubble on the eastern wall."
  ):addStep(Logic.NOT(reqs.zonereq_InCellar), self.step_EnterCellarFromCastle1)

  -- Stage 4 Steps
  self.step_TalkToDuke3 = guard_ReturnToBedroom(
    self.step_TalkToDuke:copy():addDialogStep("I dug through"):addRequirements(reqs.objreq_Brooch),
    "Talk to Duke Horacio."
  )

  self.step_PickUpBrooch = ObjStep:new(self, "Pick up the brooch on the ground.", id.Obj.LOST_TRIBE_BROOCH, wp(3230, 9610))
    :setMaxDistance(15)
    :addRequirements(reqs.objreq_LightSource)

  self.step_RetrieveBrooch = ConditionalStep:new(
    self,
    self.step_PickUpBrooch,
    "Squeeze through the hole in the wall in Lumbridge Castle cellar and pick up the brooch on the floor."
  ):addStep(Logic.NOT(reqs.zonereq_InTunnels), self.step_EnterTunnels)

  self.step_Stage4 = ConditionalStep:new(
    self,
    self.step_TalkToDuke3,
    "Squeeze through the hole in the wall in Lumbridge Castle cellar, pick up the brooch on the floor, and show it to the Duke."
  ):addStep(Logic.NOT(reqs.objreq_Brooch), self.step_RetrieveBrooch)

  -- Stage 5 Steps
  self.step_ReadBook = WidgetStep:new(self, "Read the book to the end.", id.Component.LOST_TRIBE_SYMBOL_BOOK__LOST_TRIBE_RIGHT_ARROW)
    :addRequirements(reqs.objreq_GoblinBook)

  self.step_OpenLibraryDoor = LocStep:new(self, "Open the door to the library.", loc.LibraryDoorClosed.id, loc.LibraryDoorClosed.loc)
    :setMaxRange(1)

  self.step_SearchBookcase =
    LocStep:new(self, "Search the north-western bookcase in Varrock Castle library.", id.Loc.LOST_TRIBE_BOOKCASE, wp(3207, 3496)):addTele()

  self.step_Stage5 = ConditionalStep
    :new(self, self.step_ReadBook, "Search the bookcase in Varrock Library and read the goblin symbol book.")
    :addStep(
      Logic.AND(
        reqs.locreq_LibraryDoorClosed,
        Logic.NOT(ZoneRequirement:new({ Zone:new(wp(3207, 3490), wp(3214, 3497)), Zone:new(wp(3215, 3494), wp(3217, 3497)) }))
      ),
      self.step_OpenLibraryDoor
    )
    :addStep(Logic.NOT(reqs.objreq_GoblinBook), self.step_SearchBookcase)

  -- Stage 6 Steps
  self.step_TalkToGoblinGenerals = NpcStep:new(
    self,
    "Talk to either of the goblin generals in Goblin Village north of Falador.",
    { id.NPC.GENERAL_BENTNOZE_RED, id.NPC.GENERAL_WARTFACE_GREEN },
    wp(2958, 3512)
  )
    :addTele(Lodestones.Falador)
    :addDialogStep(
      "heard of the Dorgeshuun",
      "It doesn't really matter",
      "Well either way they refused to fight",
      "Well I found a brooch",
      "Well why not show me both"
    )

  self.step_CloseBook = WidgetStep:new(self, "Close the book.", id.Component.LOST_TRIBE_SYMBOL_BOOK__COM_47)
  self.step_OpenGoblinVillageDoor =
    LocStep:new(self, "Open the door to the general's hut.", loc.GoblinVillageDoorClosed.id, loc.GoblinVillageDoorClosed.loc)
      :setMaxRange(2)
      :allowMultipleHighlights()

  self.step_Stage6 = ConditionalStep
    :new(self, self.step_TalkToGoblinGenerals, "Speak to the Goblin Generals in Goblin Village north of Falador.")
    :addStep(reqs.ifacereq_GoblinBook, self.step_CloseBook)
    :addStep(
      Logic.AND(
        Logic.NOT(ZoneRequirement:new(Zone:new(wp(2954, 3512), wp(2960, 3515)))),
        reqs.locreq_GoblinVillageDoorClosed,
        Logic.NOT(reqs.locreq_GoblinVillageDoorOpen)
      ),
      self.step_OpenGoblinVillageDoor
    )

  -- Stage 9 Steps
  self.step_TalkToDuke5 = guard_ReturnToBedroom(
    self.step_TalkToDuke:copy():setText("Return to the Duke."):addDialogStep("missing silverware"):addRequirements(reqs.objreq_Silverware),
    "Return to the Duke."
  )

  self.step_LeaveHAMHideout = LocStep:new(self, "Climb the ladder to leave the H.A.M. hideout.", id.Loc.OSF_HAM_LADDER, wp(3149, 9653))
    :addRequirements(reqs.objreq_Silverware)

  self.step_ReturnToDuke = ConditionalStep:new(self, self.step_TalkToDuke5, "Return to the Duke.")
    :addStep(reqs.zonereq_InHAMHideout, self.step_LeaveHAMHideout)
    :addRequirements(reqs.objreq_Silverware)

  self.step_OpenSilverwareChest =
    LocStep:new(self, "Open the chest in the bedroom next to the Duke's room.", id.Loc.LOST_TRIBE_CHEST, wp(3209, 3217, 1))

  self.step_PickpocketSigmund = guard_ReturnToBedroom(
    NpcStep:new(self, "Right-click Sigmund and pickpocket him.", npc_Sigmund.id, npc_Sigmund.loc):setRightClick(),
    "Right-click Sigmund and pickpocket him."
  )

  self.step_RetrieveChestKey =
    ConditionalStep
      :new(self, self.step_OpenSilverwareChest, "Pickpocket Sigmund for a key and open the chest in the bedroom next to the Duke's room.")
      :addStep(Logic.NOT(ItemRequirement:new("", id.Obj.LOST_TRIBE_CHEST_KEY)), self.step_PickpocketSigmund)
      :addStep(Logic.NOT(reqs.zonereq_InMiddleFloor), self.step_GoToMiddleFloor)
      :addStep(Logic.AND(reqs.zonereq_InBedroom, reqs.locreq_DukesBedroomDoorClosed), self.step_OpenBedroomDoor)

  self.step_SearchSilverwareCrate = LocStep:new(self, "Search the crate for the silverware.", id.Loc.LOST_TRIBE_CRATE, wp(3152, 9645))
  self.step_PickHAMTrapdoorLock =
    LocStep:new(self, "Go to the H.A.M. hideout and pick the lock / open the trapdoor.", id.Loc.HAM_TRAPDOOR_CLOSED, wp(3165, 3252))

  self.step_EnterHAMHideout = LocStep:new(self, "Climb down the trapdoor.", id.Loc.HAM_TRAPDOOR_OPEN, wp(3165, 3252))
  local guard_ReturnToGroundFloor =
    ConditionalStep:gated(self, reqs.zonereq_InCastleNotBottomFloor, self.step_ReturnToGroundFloorFromCastleUpstairs1)

  self.step_RetrieveSilverware = guard_ReturnToGroundFloor(
    ConditionalStep:new(self, self.step_SearchSilverwareCrate)
      :addStep(Logic.NOR(reqs.zonereq_InHAMHideout, reqs.locreq_HAMTrapdoorOpen), self.step_PickHAMTrapdoorLock)
      :addStep(Logic.NOT(reqs.zonereq_InHAMHideout), self.step_EnterHAMHideout),
    "Go to the H.A.M. hideout and search the crate near the entrance."
  )

  self.step_Stage9 = ConditionalStep:new(self, self.step_ReturnToDuke)
    :addStep(VarRequirement:new("LOST_TRIBE_HAM"), self.step_RetrieveChestKey)
    :addStep(Logic.AND(VarRequirement:new("LOST_TRIBE_HAM", 1, ">="), Logic.NOT(reqs.objreq_Silverware)), self.step_RetrieveSilverware)
  self.step_Stage7:setOverviewStep(self.step_Stage7)
  self.step_TalkToDuke4:setOverviewStep(self.step_TalkToDuke4)
  self.step_Stage10:setOverviewStep(self.step_Stage10)
end

---@return table<integer, Step>
function LostTribe:loadSteps()
  return {
    [0] = self.step_Stage0,
    [1] = self.step_Stage1,
    [2] = self.step_TalkToDuke2,
    [3] = self.step_Stage3,
    [4] = self.step_Stage4,
    [5] = self.step_Stage5,
    [6] = self.step_Stage6,
    [7] = self.step_Stage7,
    [8] = self.step_TalkToDuke4,
    [9] = self.step_Stage9,
    [10] = self.step_Stage10,
  }
end

---@return Section[]
function LostTribe:getSections()
  return {
    Section:new("Cause of the damage", {
      self.step_Stage0,
      self.step_Stage1,
      self.step_TalkToDuke2,
      self.step_Stage3,
      self.step_RetrieveBrooch,
    }, {
      self.reqs.objreq_LightSource,
    }),
    Section:new("Goblin Tribes", {
      self.step_Stage4,
      self.step_Stage5,
      self.step_CloseBook,
      self.step_Stage6,
      self.step_Stage7,
    }, {
      self.reqs.objreq_LightSource,
    }),
    Section:new("The Missing Silverware", {
      self.step_TalkToDuke4,
      self.step_RetrieveChestKey,
      self.step_RetrieveSilverware,
      self.step_ReturnToDuke,
      self.step_Stage10,
    }, {
      self.reqs.objreq_LightSource,
    }),
  }
end

---@return Reward[]
function LostTribe:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.MINING, 3000),
    Reward:item("Ring of life", 1, id.Obj.RING_OF_LIFE),
    Reward:new("Access to the Dorgeshuun mining area"),
    Reward:new("Two new emotes (Goblin Dance and Bow)"),
  }
end

return LostTribe
