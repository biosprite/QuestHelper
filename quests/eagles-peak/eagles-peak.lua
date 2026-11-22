local CombatEncounter = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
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
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local loc_Books = { id = id.Loc.EAGLEPEAK_BOOKS_MESSY, loc = wp(2319, 3506, 0) }
local loc_PuzzleLeverPull = { id = id.Loc.EAGLEPEAK_EAGLE_LEVER1 }
local loc_RockyOutcrop = { id = { id.Loc.EAGLEPEAK_NEW_CAVE_ENTRANCE, id.Loc.EAGLEPEAK_NEW_CAVE_ENTRANCE_OPEN }, loc = wp(2328, 3494, 0) }
local loc_StoneDoor = {
  id = {
    id.Loc.EAGLEPEAK_GATE_0_FEATHER_MIRROR,
    id.Loc.EAGLEPEAK_GATE_0_FEATHER,
    id.Loc.EAGLEPEAK_GATE_1_FEATHER_MIRROR,
    id.Loc.EAGLEPEAK_GATE_1_FEATHER,
    id.Loc.EAGLEPEAK_GATE_1B_FEATHER_MIRROR,
    id.Loc.EAGLEPEAK_GATE_2_FEATHER_MIRROR,
  },
  loc = wp(2003, 4948, 3),
}
local loc_TunnelEntrance = { id = id.Loc.DI2_EAGLES_PEAK_ENTRANCE_LIGHT }
local npc_Charlie = { id = id.NPC.EAGLEPEAK_ZOOKEEPER_CHARLIE, loc = wp(2605, 3263, 0) }
local npc_FancyDressOwner = { id = id.NPC.TAILORP, loc = wp(3279, 3399, 0) }
local npc_Nickolaus = { id = { id.NPC.EAGLEPEAK_NICKOLAUS, id.NPC.EAGLEPEAK_NICKOLAUS_CAMPSITE } }
local obj_BirdSeed = id.Obj.EAGLEPEAK_BIRD_SEED
local obj_BronzeFeather = id.Obj.EAGLEPEAK_CRYSTAL_FEATHER3
local obj_EagleCape = id.Obj.HUNTING_EAGLE_CAPE
local obj_EagleFeather = id.Obj.HUNTING_EAGLE_FEATHER
local obj_FakeBeak = id.Obj.HUNTING_FAKE_BEAK
local obj_SilverFeather = id.Obj.EAGLEPEAK_CRYSTAL_FEATHER2
local var_NickolausChat = "EAGLEPEAK_NICKOLAUS_CHAT"
local var_Puzzle2Tracking = "EAGLEPEAK_PUZZLE2_TRACKING"

---@class EaglesPeak: QuestHelper
local EaglesPeak = QuestHelper:new("Eagles' Peak", "EAGLES_PEAK")

---@return nil
function EaglesPeak:setupRequirements()
  self.combatreq_Kebbit = CombatEncounter:new("Kebbit", id.NPC.EAGLEPEAK_UBER_KEBBIT, 14)
  self.itemreq_Gear = Requirement:new("Combat gear"):setGearPreference("combat"):setTooltip("Any attack style is sufficient.")
  self.npcreq_Kebbit = NpcRequirement:new("npcreq_Kebbit", id.NPC.EAGLEPEAK_UBER_KEBBIT)
  self.objreq_2xEagleCape = ItemRequirement:new("objreq_2xEagleCape", obj_EagleCape, 2):includeWorn(true)
  self.objreq_2xFakeBeak = ItemRequirement:new("objreq_2xFakeBeak", obj_FakeBeak, 2):includeWorn(true)
  self.objreq_10xEagleFeathers = ItemRequirement:new("Eagle feathers", obj_EagleFeather, 10)
  self.objreq_50xCoins = ItemRequirement:new("Coins", id.Obj.COINS, 50):includeMoneyPouch(true)
  self.objreq_BirdSeed = ItemRequirement:new("Bird seed", obj_BirdSeed, 1)
  self.objreq_BronzeFeather = ItemRequirement:new("Bronze feather", obj_BronzeFeather, 1)
  self.objreq_EagleCape = ItemRequirement:new("Eagle cape", obj_EagleCape, 1):includeWorn(true)
  self.objreq_FakeBeak = ItemRequirement:new("Fake beak", obj_FakeBeak, 1):includeWorn(true)
  self.objreq_Ferret = ItemRequirement:new("Ferret", id.Obj.HUNTING_FERRET, 1)
  self.objreq_GoldFeather = ItemRequirement:new("Golden feather", id.Obj.EAGLEPEAK_CRYSTAL_FEATHER1, 1)
  self.objreq_MetalFeather = ItemRequirement:new("Metal feather", id.Obj.EAGLEPEAK_METAL_FEATHER, 1)
  self.objreq_SilverFeather = ItemRequirement:new("Silver feather", obj_SilverFeather, 1)
  self.objreq_SilverFeatherOnGround = GroundItemRequirement:new(obj_SilverFeather, nil)
  self.objreq_SwampTar = ItemRequirement:new("Swamp tar", id.Obj.SWAMP_TAR, 1)
  self.objreq_YellowDye = ItemRequirement:new("Yellow dye", id.Obj.YELLOWDYE, 1)
  self.skillreq_Agility25 = SkillRequirement:new(SkillType.AGILITY, 25, true, "25 Agility")
  self.wornreq_Beak = WornRequirement:new("wornreq_Beak", obj_FakeBeak)
  self.wornreq_Cape = WornRequirement:new("wornreq_Cape", obj_EagleCape)
  self.zonereq_InBronzeRoom = ZoneRequirement:new(Zone:new(wp(1970, 4908, 2), wp(1978, 4919, 2)), false, "zonereq_InBronzeRoom")
  self.zonereq_InGoldRoom = ZoneRequirement:new(
    { Zone:new(wp(1924, 4889, 2), wp(1967, 4922, 2)), Zone:new(wp(1968, 4889, 2), wp(1980, 4903, 2)) },
    false,
    "zonereq_InGoldRoom"
  )
  self.zonereq_InMainCave = ZoneRequirement:new(Zone:new(wp(1983, 4944, 3), wp(2030, 4987, 3)), false, "In main cave")
  self.zonereq_InMountainTop = ZoneRequirement:new(Zone:new(wp(2321, 3493, 0), wp(2329, 3498, 0)), false, "On mountain top")
  self.zonereq_InSilverRoom = ZoneRequirement:new(Zone:new(wp(1925, 4868, 2), wp(1978, 4886, 2)), false, "zonereq_InSilverRoom")
  self.zonereq_PassedEagle = ZoneRequirement:new(Zone:new(wp(2003, 4956, 3), wp(2011, 4963, 3)), false, "zonereq_PassedEagle")
  self.zonereq_WithEagles = ZoneRequirement:new(
    { Zone:new(wp(2003, 4944, 3), wp(2030, 4963, 3)), Zone:new(wp(2017, 4964, 3), wp(2030, 4974, 3)) },
    false,
    "zonereq_WithEagles"
  )
end

---@return Requirement[]
function EaglesPeak:getRequiredItems()
  return {
    self.itemreq_Gear,
    self.objreq_50xCoins,
    self.objreq_Ferret,
    self.objreq_GoldFeather,
    self.objreq_SwampTar,
    self.objreq_YellowDye,
  }
end

---@return SkillRequirement[]
function EaglesPeak:getSkillRequirements() return { SkillRequirement:new(SkillType.HUNTER, 27, false) } end

---@return CombatEncounter[]
function EaglesPeak:getCombatRequirements()
  return {
    self.combatreq_Kebbit,
  }
end

---@return nil
function EaglesPeak:setupSteps()
  self.puzzle_Gold = { states = {} }
  self.puzzle_Gold.states.Start = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 0, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step1 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 0, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step2 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 0, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step3 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 0, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step4 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step5 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step6 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step7 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step8 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step9 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step10 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.states.Step11 = Logic.AND(
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD2", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD4", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD5", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE1", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE2", 1, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE3", 0, "==", "VarPlayer"),
    VarRequirement:new("EAGLEPEAK_PUZZLE1_GATE4", 1, "==", "VarPlayer")
  )
  self.puzzle_Gold.valid = Logic.OR(
    self.puzzle_Gold.states.Start,
    self.puzzle_Gold.states.Step1,
    self.puzzle_Gold.states.Step2,
    self.puzzle_Gold.states.Step3,
    self.puzzle_Gold.states.Step4,
    self.puzzle_Gold.states.Step5,
    self.puzzle_Gold.states.Step6,
    self.puzzle_Gold.states.Step7,
    self.puzzle_Gold.states.Step8,
    self.puzzle_Gold.states.Step9,
    self.puzzle_Gold.states.Step10,
    self.puzzle_Gold.states.Step11
  )
  self.puzzle_Gold.invalid = Logic.NOT(self.puzzle_Gold.valid)
  self.step_InspectBooks =
    LocStep:new(self, "Inspect the books at the campsite north-west of the Eagles' Peak lodestone.", loc_Books.id, loc_Books.loc)
  self.step_ReadBook = Step:new(self, "Read the bird book to receive a metal feather."):addRequirements({
    ItemRequirement:new("Bird book", id.Obj.HUNTING_BOOK_OF_BIRDS, 1):setHighlightInInventory(true),
  })
  self.step_RetrieveMetalFeather = LocStep:new(
    self,
    "Inspect the books at the campsite north-west of the Eagles' Peak lodestone to retrieve the metal feather.",
    loc_Books.id,
    loc_Books.loc
  ):setVisibleWhen(Logic.NOT(self.objreq_MetalFeather))
  self.step_ClimbRocks = LocStep:new(self, "Climb the rocks immediately south of the tent.", id.Loc.EP_CLIMBING_ROCKS01, wp(2322, 3501, 0))
    :addRequirements({ self.objreq_MetalFeather })
    :setVisibleWhen(self.skillreq_Agility25)
  self.step_WalkMountain = DetailedStep:new(self, "Go to the top of the mountain.", wp(2328, 3496, 0))
    :addRequirements({ self.objreq_MetalFeather })
    :setVisibleWhen(Logic.NOT(self.skillreq_Agility25))
  self.step_OpenCaveDoor = LocStep:new(self, "Use the metal feather on the rocky outcrop.", loc_RockyOutcrop.id, loc_RockyOutcrop.loc)
    :addRequirements({ self.objreq_MetalFeather:copy():setHighlightInInventory(true) })
    :addLocIcon(id.Loc.EAGLEPEAK_NEW_CAVE_ENTRANCE, id.Obj.EAGLEPEAK_METAL_FEATHER)
  self.step_EnterCave = LocStep:new(self, "Enter the Eagles' Peak cave entrance.", loc_RockyOutcrop.id, loc_RockyOutcrop.loc)
  self.step_ShoutNickolaus =
    NpcStep:new(self, "Walk round to Nickolaus and shout-to him to trigger a cutscene and conversation.", npc_Nickolaus.id)
      :addDialogStep("rescue you")
      :addDialogStep("not really trapped")
      :addDialogStep("help at all")
  self.step_GiantFeathers =
    LocStep:new(self, "Take 10 eagle feathers from the giant feather piles on the ground.", id.Loc.EAGLEPEAK_FEATHER_PILE)
  self.step_CostumeShopInitial = NpcStep:new(
    self,
    "Go the fancy dress shop in south-east Varrock with all the required items and speak to the fancy-dress shop owner.",
    npc_FancyDressOwner.id,
    npc_FancyDressOwner.loc
  )
    :addDialogStep("after a couple of bird")
    :addRequirements({
      self.objreq_10xEagleFeathers,
      self.objreq_50xCoins,
      self.objreq_YellowDye,
      self.objreq_SwampTar,
    })
  self.step_CostumeShopReceiveOutfit =
    NpcStep:new(self, "Talk to the fancy-dress shop owner again with the materials.", npc_FancyDressOwner.id, npc_FancyDressOwner.loc)
      :addDialogStep("got the feathers and materials")
      :addDialogStep("Eagle me up")
      :addRequirements({
        self.objreq_10xEagleFeathers,
        self.objreq_SwampTar,
        self.objreq_YellowDye,
        self.objreq_50xCoins,
      })
  self.step_ReturnToCave = LocStep:new(self, "Return to the Eagles' Peak cave.", loc_RockyOutcrop.id, loc_RockyOutcrop.loc)
  self.step_EnterGoldRoom =
    LocStep:new(self, "Enter the entrance immediately east of the main cave entrance.", loc_TunnelEntrance.id, wp(2023, 4981, 3))
      :setMaxRange(60)
      :allowMultipleHighlights(false)
  self.step_ResetGoldPuzzle = LocStep:new(
    self,
    "The puzzle steps have not been performed correctly. Leave the room and pull the reset lever outside it.",
    { id.Loc.EAGLEPEAK_PUZZLE1_EXITMID, id.Loc.EAGLEPEAK_RESET_LEVER }
  )
    :addDialogStep("pull the reset")
    :setVisibleWhen(self.puzzle_Gold.invalid)
  self.puzzlewrapstep_GoldHint =
    self:sidebarPuzzleHint("Solve the gold feather puzzle. Enable puzzle solvers in Quest Helper settings for the solution.")
  self.puzzlewrapstep_ResetGoldPuzzle =
    PuzzleWrapperStep
      :new(self, self.step_ResetGoldPuzzle, "Solve the puzzle to allow you to retrieve the golden feather from the stone pedestal.")
      :withNoHelpHiddenInSidebar(true)
  self.step_GetBirdseed =
    LocStep:new(self, "Take 6 pieces of birdseed from the birdseed holder near the entrance.", id.Loc.EAGLEPEAK_BIRDSEED_DISPENSER)
  self.puzzlewrapstep_GetBirdseed = PuzzleWrapperStep:new(self, self.step_GetBirdseed):withNoHelpHiddenInSidebar(true)
  self.step_Lever1 = LocStep
    :new(self, "Pull the lever to the north-west of the entrance.", id.Loc.EAGLEPEAK_EAGLE_LEVER1, wp(1943, 4911, 2))
    :allowMultipleHighlights(false)
    :setMaxRange(2)
  self.puzzlewrapstep_Lever1 = PuzzleWrapperStep:new(self, self.step_Lever1):withNoHelpHiddenInSidebar(true)
  self.step_BirdFeeder1 =
    LocStep:new(self, "Put bird seed in the feeder next to the western end of the most southern bird rail.", id.Loc.EAGLEPEAK_BIRD_FEEDER4)
      :addRequirements({ self.objreq_BirdSeed:copy():setHighlightInInventory(true) })
      :addLocIcon(id.Loc.EAGLEPEAK_BIRD_FEEDER4, obj_BirdSeed)
  self.puzzlewrapstep_BirdFeeder1 = PuzzleWrapperStep:new(self, self.step_BirdFeeder1):withNoHelpHiddenInSidebar(true)
  self.step_BirdFeeder2 = LocStep:new(self, "Put bird seed in the feeder south of the entrance.", id.Loc.EAGLEPEAK_BIRD_FEEDER3)
    :addRequirements({ self.objreq_BirdSeed:copy():setHighlightInInventory(true) })
    :addLocIcon(id.Loc.EAGLEPEAK_BIRD_FEEDER3, obj_BirdSeed)
  self.puzzlewrapstep_BirdFeeder2 = PuzzleWrapperStep:new(self, self.step_BirdFeeder2):withNoHelpHiddenInSidebar(true)
  self.step_Lever2 = LocStep:new(self, "Pull the south-eastern lever.", loc_PuzzleLeverPull.id, wp(1978, 4891, 2))
    :allowMultipleHighlights(false)
    :setMaxRange(2)
  self.puzzlewrapstep_Lever2 = PuzzleWrapperStep:new(self, self.step_Lever2):withNoHelpHiddenInSidebar(true)
  self.step_BirdFeeder3 = LocStep:new(self, "Put bird seed in the feeder south-west of the entrance.", id.Loc.EAGLEPEAK_BIRD_FEEDER2)
    :addRequirements({ self.objreq_BirdSeed:copy():setHighlightInInventory(true) })
    :addLocIcon(id.Loc.EAGLEPEAK_BIRD_FEEDER2, obj_BirdSeed)
  self.puzzlewrapstep_BirdFeeder3 = PuzzleWrapperStep:new(self, self.step_BirdFeeder3):withNoHelpHiddenInSidebar(true)
  self.step_Lever3 = LocStep:new(self, "Pull the lever to the west that was previously blocked.", loc_PuzzleLeverPull.id, wp(1935, 4902, 2))
    :allowMultipleHighlights(false)
    :setMaxRange(2)
  self.puzzlewrapstep_Lever3 = PuzzleWrapperStep:new(self, self.step_Lever3):withNoHelpHiddenInSidebar(true)
  self.step_Lever4 = LocStep
    :new(self, "Push-up the lever to the north-west of the entrance.", id.Loc.EAGLEPEAK_EAGLE_LEVER2, wp(1943, 4911, 2))
    :allowMultipleHighlights(false)
    :setMaxRange(2)
  self.puzzlewrapstep_Lever4 = PuzzleWrapperStep:new(self, self.step_Lever4):withNoHelpHiddenInSidebar(true)
  self.step_BirdFeeder4 = LocStep:new(self, "Put bird seed in the feeder north-west of the entrance.", id.Loc.EAGLEPEAK_BIRD_FEEDER1)
    :addRequirements({ self.objreq_BirdSeed:copy():setHighlightInInventory(true) })
    :addLocIcon(id.Loc.EAGLEPEAK_BIRD_FEEDER1, obj_BirdSeed)
  self.puzzlewrapstep_BirdFeeder4 = PuzzleWrapperStep:new(self, self.step_BirdFeeder4):withNoHelpHiddenInSidebar(true)
  self.step_Lever5 = LocStep:new(self, "Pull the most north-western lever.", loc_PuzzleLeverPull.id, wp(1925, 4915, 2))
    :allowMultipleHighlights(false)
    :setMaxRange(2)
  self.puzzlewrapstep_Lever5 = PuzzleWrapperStep:new(self, self.step_Lever5):withNoHelpHiddenInSidebar(true)
  self.step_BirdFeeder5 = LocStep:new(self, "Put bird seed in the most south-western feeder.", id.Loc.EAGLEPEAK_BIRD_FEEDER2A)
    :addRequirements({ self.objreq_BirdSeed:copy():setHighlightInInventory(true) })
    :addLocIcon(id.Loc.EAGLEPEAK_BIRD_FEEDER2A, obj_BirdSeed)
  self.puzzlewrapstep_BirdFeeder5 = PuzzleWrapperStep:new(self, self.step_BirdFeeder5):withNoHelpHiddenInSidebar(true)
  self.step_BirdFeeder6 = LocStep:new(self, "Put bird seed in the feeder south-west of the entrance.", id.Loc.EAGLEPEAK_BIRD_FEEDER2)
    :addRequirements({ self.objreq_BirdSeed:copy():setHighlightInInventory(true) })
    :addLocIcon(id.Loc.EAGLEPEAK_BIRD_FEEDER2, obj_BirdSeed)
  self.puzzlewrapstep_BirdFeeder6 = PuzzleWrapperStep:new(self, self.step_BirdFeeder6):withNoHelpHiddenInSidebar(true)
  self.step_TakeGoldenFeather = LocStep:new(
    self,
    "Go up the unlocked pathway and take the gold feather from the stone pedestal.",
    id.Loc.EAGLEPEAK_DUNGEON_PEDESTAL_PUZZLE1
  )
  self.puzzlewrapstep_TakeGoldenFeather = PuzzleWrapperStep:new(self, self.step_TakeGoldenFeather):withNoHelpHiddenInSidebar(true)
  self.condstep_GoldPuzzle = ConditionalStep:new(self, self.step_ResetGoldPuzzle, "")
    :addStep(Logic.AND(self.zonereq_InMainCave, self.puzzle_Gold.valid), self.step_EnterGoldRoom)
    :addStep(
      Logic.OR(Logic.AND(self.puzzle_Gold.invalid, self.zonereq_InGoldRoom), Logic.AND(self.puzzle_Gold.invalid, self.zonereq_InMainCave)),
      self.step_ResetGoldPuzzle
    )
    :addStep(
      Logic.OR(
        Logic.AND(
          self.zonereq_InGoldRoom,
          Logic.NOT(ItemRequirement:new("Bird seed", obj_BirdSeed, 6)),
          VarRequirement:new("EAGLEPEAK_PUZZLE1_RESET", 0, "==", "VarPlayer")
        ),
        Logic.AND(
          self.zonereq_InGoldRoom,
          VarRequirement:new("EAGLEPEAK_PUZZLE1_MECHBIRD3", 0, "==", "VarPlayer"),
          Logic.NOT(self.objreq_GoldFeather),
          Logic.NOT(ItemRequirement:new("0", obj_BirdSeed, 1))
        )
      ),
      self.step_GetBirdseed
    )
    :addStep(self.puzzle_Gold.states.Start, self.step_Lever1)
    :addStep(self.puzzle_Gold.states.Step1, self.step_BirdFeeder1)
    :addStep(self.puzzle_Gold.states.Step2, self.step_BirdFeeder2)
    :addStep(self.puzzle_Gold.states.Step3, self.step_Lever2)
    :addStep(self.puzzle_Gold.states.Step4, self.step_BirdFeeder3)
    :addStep(self.puzzle_Gold.states.Step5, self.step_Lever3)
    :addStep(self.puzzle_Gold.states.Step6, self.step_Lever4)
    :addStep(self.puzzle_Gold.states.Step7, self.step_BirdFeeder4)
    :addStep(self.puzzle_Gold.states.Step8, self.step_Lever5)
    :addStep(self.puzzle_Gold.states.Step9, self.step_BirdFeeder5)
    :addStep(self.puzzle_Gold.states.Step10, self.step_BirdFeeder6)
    :addStep(self.puzzle_Gold.states.Step11, self.step_TakeGoldenFeather)
  self.step_GoldPuzzle = PuzzleWrapperStep:new(self, self.condstep_GoldPuzzle, self.puzzlewrapstep_GoldHint)
  self.step_LeaveGoldRoom = LocStep:new(self, "Exit the puzzle room via the tunnel you used to enter.", id.Loc.EAGLEPEAK_PUZZLE1_EXITMID)
  self.step_EnterSilverRoom = LocStep
    :new(self, "Enter the middle tunnel entrance on the western wall.", loc_TunnelEntrance.id, wp(1985, 4971, 3))
    :allowMultipleHighlights(false)
  self.puzzlewrapstep_SilverHint =
    self:sidebarPuzzleHint("Solve the silver feather puzzle. Enable puzzle solvers in Quest Helper settings for the solution.")
  self.step_InspectPedestal =
    LocStep:new(self, "Inspect the stone pedestal just east of the cave entrance.", id.Loc.EAGLEPEAK_DUNGEON_PEDESTAL_PUZZLE2)
  self.puzzlewrapstep_InspectPedestal = PuzzleWrapperStep:new(self, self.step_InspectPedestal):withNoHelpHiddenInSidebar(true)
  self.step_InspectRocks1 =
    LocStep:new(self, "Inspect the rocks east of the pedestal.", id.Loc.EAGLEPEAK_HUNTING_TRAIL_SPAWN1, wp(13993, 2379, 2))
  self.puzzlewrapstep_InspectRocks1 = PuzzleWrapperStep:new(self, self.step_InspectRocks1):withNoHelpHiddenInSidebar(true)
  self.step_InspectRocks2 =
    LocStep:new(self, "Inspect the next set of rocks to the north-east.", id.Loc.EAGLEPEAK_HUNTING_TRAIL_SPAWN2, wp(13999, 2383, 2))
  self.puzzlewrapstep_InspectRocks2 = PuzzleWrapperStep:new(self, self.step_InspectRocks2):withNoHelpHiddenInSidebar(true)
  self.step_InspectOpening = LocStep:new(self, "Inspect the opening on the north wall.", id.Loc.EAGLEPEAK_KEBBIT_CAVEMID)
  self.puzzlewrapstep_InspectOpening = PuzzleWrapperStep:new(self, self.step_InspectOpening):withNoHelpHiddenInSidebar(true)
  self.step_DefeatKebbit = NpcStep:new(self, "Defeat the kebbit.", id.NPC.EAGLEPEAK_UBER_KEBBIT)
  self.puzzlewrapstep_DefeatKebbit = PuzzleWrapperStep:new(self, self.step_DefeatKebbit):withNoHelpHiddenInSidebar(true)
  self.step_TakeSilverFeather = ObjStep:new(self, "Take the silver feather.", obj_SilverFeather)
  self.puzzlewrapstep_TakeSilverFeather = PuzzleWrapperStep:new(self, self.step_TakeSilverFeather):withNoHelpHiddenInSidebar(true)
  self.step_LeaveSilverRoom = LocStep:new(self, "Exit the puzzle room via the tunnel you used to enter.", id.Loc.EAGLEPEAK_PUZZLE2_EXITMID)
  self.condstep_SilverPuzzle = ConditionalStep:new(self, self.step_InspectPedestal, "")
    :addStep(Logic.AND(self.zonereq_InSilverRoom, VarRequirement:new(var_Puzzle2Tracking, 0, "==", "VarPlayer")), self.step_InspectPedestal)
    :addStep(Logic.AND(self.zonereq_InSilverRoom, VarRequirement:new(var_Puzzle2Tracking, 1, "==", "VarPlayer")), self.step_InspectRocks1)
    :addStep(Logic.AND(self.zonereq_InSilverRoom, VarRequirement:new(var_Puzzle2Tracking, 2, "==", "VarPlayer")), self.step_InspectRocks2)
    :addStep(
      Logic.OR(
        Logic.AND(
          self.zonereq_InSilverRoom,
          VarRequirement:new(var_Puzzle2Tracking, 3, ">=", "VarPlayer"),
          VarRequirement:new(var_Puzzle2Tracking, 4, "<=", "VarPlayer"),
          Logic.NOT(self.npcreq_Kebbit)
        ),
        Logic.AND(
          self.zonereq_InSilverRoom,
          VarRequirement:new(var_Puzzle2Tracking, 5, ">=", "VarPlayer"),
          Logic.NOT(self.objreq_SilverFeather),
          Logic.NOT(self.objreq_SilverFeatherOnGround)
        )
      ),
      self.step_InspectOpening
    )
    :addStep(Logic.AND(self.zonereq_InSilverRoom, VarRequirement:new(var_Puzzle2Tracking, 4, "==", "VarPlayer")), self.step_DefeatKebbit)
    :addStep(
      Logic.AND(
        self.zonereq_InSilverRoom,
        VarRequirement:new(var_Puzzle2Tracking, 5, "==", "VarPlayer"),
        Logic.NOT(self.objreq_SilverFeather)
      ),
      self.step_TakeSilverFeather
    )
    :addStep(Logic.AND(self.zonereq_InSilverRoom, self.objreq_SilverFeather), self.step_LeaveSilverRoom)
  self.step_SilverPuzzle = PuzzleWrapperStep:new(self, self.condstep_SilverPuzzle, self.puzzlewrapstep_SilverHint)
  self.step_EnterBronzeRoom = LocStep:new(self, "Enter the south-western tunnel entrance.", loc_TunnelEntrance.id, wp(1985, 4948, 3))
    :allowMultipleHighlights(false)
  self.puzzlewrapstep_BronzeHint =
    self:sidebarPuzzleHint("Solve the bronze feather puzzle. Enable puzzle solvers in Quest Helper settings for the solution.")
  self.step_AttemptBronzePedestal =
    LocStep:new(self, "Attempt to take the bronze feather from the stone pedestal.", id.Loc.EAGLEPEAK_NET_TRAP_INACTIVE)
  self.puzzlewrapstep_AttemptBronzePedestal = PuzzleWrapperStep:new(self, self.step_AttemptBronzePedestal):withNoHelpHiddenInSidebar(true)
  self.step_Winch1 = LocStep:new(self, "Operate the south-western winch.", id.Loc.EAGLEPEAK_WINCH3)
  self.puzzlewrapstep_Winch1 = PuzzleWrapperStep:new(self, self.step_Winch1):withNoHelpHiddenInSidebar(true)
  self.step_Winch2 = LocStep:new(self, "Operate the north-western winch.", id.Loc.EAGLEPEAK_WINCH1)
  self.puzzlewrapstep_Winch2 = PuzzleWrapperStep:new(self, self.step_Winch2):withNoHelpHiddenInSidebar(true)
  self.step_Winch3 = LocStep:new(self, "Operate the north-eastern winch.", id.Loc.EAGLEPEAK_WINCH2)
  self.puzzlewrapstep_Winch3 = PuzzleWrapperStep:new(self, self.step_Winch3):withNoHelpHiddenInSidebar(true)
  self.step_Winch4 = LocStep:new(self, "Operate the south-eastern winch.", id.Loc.EAGLEPEAK_WINCH4)
  self.puzzlewrapstep_Winch4 = PuzzleWrapperStep:new(self, self.step_Winch4):withNoHelpHiddenInSidebar(true)
  self.step_TakeBronzeFeather =
    LocStep:new(self, "Take the bronze feather from the stone pedestal.", id.Loc.EAGLEPEAK_DUNGEON_PEDESTAL_PUZZLE3)
  self.puzzlewrapstep_TakeBronzeFeather = PuzzleWrapperStep:new(self, self.step_TakeBronzeFeather):withNoHelpHiddenInSidebar(true)
  self.step_LeaveBronzeRoom = LocStep:new(self, "Exit the puzzle room via the tunnel you used to enter.", id.Loc.EAGLEPEAK_PUZZLE3_EXITMID)
  self.condstep_BronzePuzzle = ConditionalStep:new(self, self.step_AttemptBronzePedestal, "")
    :addStep(
      Logic.AND(
        self.zonereq_InBronzeRoom,
        VarRequirement:new("EAGLEPEAK_PUZZLE3_NETTRAP", 0, "==", "VarPlayer"),
        VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH1", 0, "==", "VarPlayer"),
        VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH2", 0, "==", "VarPlayer"),
        VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH3", 0, "==", "VarPlayer"),
        VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH4", 0, "==", "VarPlayer")
      ),
      self.step_AttemptBronzePedestal
    )
    :addStep(Logic.AND(self.zonereq_InBronzeRoom, VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH3", 0, "==", "VarPlayer")), self.step_Winch1)
    :addStep(Logic.AND(self.zonereq_InBronzeRoom, VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH1", 0, "==", "VarPlayer")), self.step_Winch2)
    :addStep(Logic.AND(self.zonereq_InBronzeRoom, VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH2", 0, "==", "VarPlayer")), self.step_Winch3)
    :addStep(Logic.AND(self.zonereq_InBronzeRoom, VarRequirement:new("EAGLEPEAK_PUZZLE3_WINCH4", 0, "==", "VarPlayer")), self.step_Winch4)
    :addStep(
      Logic.AND(
        self.zonereq_InBronzeRoom,
        VarRequirement:new("EAGLEPEAK_PUZZLE3_NETTRAP", 0, "==", "VarPlayer"),
        Logic.NOT(self.objreq_BronzeFeather)
      ),
      self.step_TakeBronzeFeather
    )
    :addStep(Logic.AND(self.zonereq_InBronzeRoom, self.objreq_BronzeFeather), self.step_LeaveBronzeRoom)
  self.step_BronzePuzzle = PuzzleWrapperStep:new(self, self.condstep_BronzePuzzle, self.puzzlewrapstep_BronzeHint)
  self.step_ReturnToCave2 = LocStep:new(self, "Enter the Eagles' Peak cave.", loc_RockyOutcrop.id, loc_RockyOutcrop.loc)
    :setVisibleWhen(Logic.NOT(self.zonereq_InMainCave))
  self.step_AddBronzeFeather =
    LocStep:new(self, "Use the bronze feather on the stone door in the southern part of the cave.", loc_StoneDoor.id, loc_StoneDoor.loc)
      :addRequirements({ self.objreq_BronzeFeather:copy():setHighlightInInventory(true) })
      :allowMultipleHighlights(true)
      :addLocIcon(loc_StoneDoor.id, obj_BronzeFeather)
  self.step_AddSilverFeather =
    LocStep:new(self, "Use the silver feather on the stone door in the southern part of the save.", loc_StoneDoor.id, loc_StoneDoor.loc)
      :addRequirements({ self.objreq_SilverFeather:copy():setHighlightInInventory(true) })
      :allowMultipleHighlights(true)
      :addLocIcon(loc_StoneDoor.id, obj_SilverFeather)
  self.step_AddGoldFeather =
    LocStep:new(self, "Use the golden feather on the stone door in the southern part of the cave.", loc_StoneDoor.id, loc_StoneDoor.loc)
      :addRequirements({ self.objreq_GoldFeather:copy():setHighlightInInventory(true) })
      :allowMultipleHighlights(true)
      :addLocIcon(loc_StoneDoor.id, id.Obj.EAGLEPEAK_CRYSTAL_FEATHER1)
  self.step_ReobtainFeathers = LocStep
    :new(self, "Reobtain another 5 eagle feathers for creating the eagle outfit.", id.Loc.EAGLEPEAK_FEATHER_PILE)
    :allowMultipleHighlights(true)
    :setVisibleWhen(Logic.NOT(Logic.AND(self.objreq_EagleCape, self.objreq_FakeBeak)))
  self.step_ReobtainEagleOutfit = NpcStep:new(
    self,
    "Go back to the fancy-dress store owner in Varrock with the required items to reobtain an eagle cape and a fake beak.",
    npc_FancyDressOwner.id,
    npc_FancyDressOwner.loc
  )
    :addDialogStep("Could you make another")
    :addDialogStep("eagle me up")
    :addRequirements({
      self.objreq_YellowDye,
      self.objreq_SwampTar,
      ItemRequirement:new("Coins", id.Obj.COINS, 25):includeMoneyPouch(true),
      ItemRequirement:new("Eagle feather", obj_EagleFeather, 5),
    })
    :setVisibleWhen(Logic.NOT(Logic.AND(self.objreq_EagleCape, self.objreq_FakeBeak)))
  self.step_EnterStoneDoor =
    LocStep:new(self, "Enter the stone door.", { id.Loc.EAGLEPEAK_GATE_1_FEATHER, id.Loc.EAGLEPEAK_GATE_2_FEATHER_MIRROR })
      :allowMultipleHighlights(true)
  self.step_EquipEagleOutfit = Step:new(self, "Equip the fake beak and eagle cape."):addRequirements({
    self.objreq_EagleCape:copy():setHighlightInInventory(true),
    self.objreq_FakeBeak:copy():setHighlightInInventory(true),
  })
  self.step_PassEagle = NpcStep:new(self, "Walk-past the eagle near Nickolaus", id.NPC.EAGLEPEAK_EAGLE_GUARD)
  self.step_UnequipGiveNickolaus = NpcStep:new(self, "Unequip your eagle cape and fake beak and give them to Nickolaus.", npc_Nickolaus.id)
    :setVisibleWhen(Logic.OR(Logic.NOT(self.objreq_2xEagleCape), Logic.NOT(self.objreq_2xFakeBeak)))
  self.step_ReturnToCampDoor = LocStep:new(self, "Open the stone door.", loc_StoneDoor.id, loc_StoneDoor.loc)
  self.step_ReturnToCampEntrance =
    LocStep:new(self, "Leave the cave via the north-west entrance.", id.Loc.DI2_EAGLES_PEAK_ENTRANCE_LIGHT, wp(1992, 4982, 3))
      :allowMultipleHighlights(false)
  self.step_ReturnToCampEagle = NpcStep:new(self, "Lodestone to Eagles' Peak' or walk-past the eagle.", id.NPC.EAGLEPEAK_EAGLE_GUARD)
  self.step_ClimbDownRocks = LocStep:new(self, "Climb down the rocks.", id.Loc.EP_CLIMBING_ROCKS01, wp(2324, 3497, 0))
    :allowMultipleHighlights(false)
    :setVisibleWhen(self.skillreq_Agility25)
  self.step_TalkToNickolausAtCamp = NpcStep:new(self, "Talk to Nickolaus at the campsite.", npc_Nickolaus.id)
    :addDialogStep("Well I was originally sent to find you")
    :addDialogStep("That sounds good to me.")
  self.step_CatchFerret = NpcStep:new(
    self,
    "Lay a box trap in the area around the campsite where the ferrets are to catch another ferret.",
    id.NPC.HUNTING_FERRET,
    wp(2315, 3506, 0)
  )
    :addRequirements({ ItemRequirement:new("Box trap", id.Obj.HUNTING_BOX_TRAP, 1):setHighlightInInventory(true) })
    :setAllowMultipleHighlights(false)
  self.step_ReturnToCharlie = NpcStep:new(self, "Return and talk to Charlie at Ardougne Zoo.", npc_Charlie.id, npc_Charlie.loc)
    :addRequirements({ self.objreq_Ferret })
  self.step_GiveNickolaus = NpcStep:new(self, "Give Nickolaus the other eagle cape and fake beak.", npc_Nickolaus.id)
    :setVisibleWhen(Logic.AND(self.objreq_2xEagleCape, self.objreq_2xFakeBeak))
  self.step_TalkToCharlie = NpcStep:new(self, "Talk to Charlie in Ardougne Zoo to begin the quest.", npc_Charlie.id, npc_Charlie.loc)
    :addDialogStep("Ah, you sound like someone who needs a quest doing!")
    :addDialogStep("Accept Quest")
    :setAllowMultipleHighlights(false)
  self.condstep_GetMetalFeather =
    ConditionalStep:new(self, self.step_InspectBooks, "Inspect the books at the campsite north-west of the Eagles' Peak lodestone.")
      :addStep(ItemRequirement:new("Bird book", id.Obj.HUNTING_BOOK_OF_BIRDS, 1), self.step_ReadBook)
  self.condstep_GoToDoor = ConditionalStep:new(self, self.step_OpenCaveDoor, "Use the metal feather on the rocky outcrop.")
    :addStep(Logic.NOT(self.objreq_MetalFeather), self.step_RetrieveMetalFeather)
    :addStep(Logic.AND(self.skillreq_Agility25, Logic.NOT(self.zonereq_InMountainTop), self.objreq_MetalFeather), self.step_ClimbRocks)
    :addStep(Logic.NOT(self.zonereq_InMountainTop), self.step_WalkMountain)
  self.condstep_GettingFeathers =
    ConditionalStep
      :new(self, self.step_AddGoldFeather, "Use the bronze, silver, and gold feathers on the stone door in the southern part of the cave.")
      :addStep(
        Logic.OR(
          Logic.AND(Logic.NOT(self.zonereq_InMainCave), VarRequirement:new(var_NickolausChat, 2, "<=", "VarPlayer")),
          Logic.AND(
            Logic.NOT(self.zonereq_InMainCave),
            VarRequirement:new(var_NickolausChat, 3, "==", "VarPlayer"),
            Logic.NOT(self.objreq_10xEagleFeathers)
          )
        ),
        self.step_EnterCave
      )
      :addStep(Logic.AND(self.zonereq_InMainCave, VarRequirement:new(var_NickolausChat, 2, "<=", "VarPlayer")), self.step_ShoutNickolaus)
      :addStep(
        Logic.AND(Logic.NOT(self.objreq_10xEagleFeathers), VarRequirement:new(var_NickolausChat, 3, "<=", "VarPlayer")),
        self.step_GiantFeathers
      )
      :addStep(
        Logic.AND(self.objreq_10xEagleFeathers, VarRequirement:new(var_NickolausChat, 3, "<=", "VarPlayer")),
        self.step_CostumeShopInitial
      )
      :addStep(VarRequirement:new(var_NickolausChat, 4, "==", "VarPlayer"), self.step_CostumeShopReceiveOutfit)
      :addStep(
        Logic.AND(
          Logic.NOT(self.zonereq_InMainCave),
          VarRequirement:new(var_NickolausChat, 5, "==", "VarPlayer"),
          Logic.NOT(self.zonereq_InGoldRoom),
          Logic.NOT(self.zonereq_InSilverRoom),
          Logic.NOT(self.zonereq_InBronzeRoom)
        ),
        self.step_ReturnToCave
      )
      :addStep(
        Logic.AND(
          self.zonereq_InMainCave,
          Logic.NOT(self.zonereq_InGoldRoom),
          Logic.NOT(self.objreq_GoldFeather),
          VarRequirement:new("EAGLEPEAK_EAGLEDOOR_FEATHER1", 0, "==", "VarPlayer"),
          Logic.NOT(self.zonereq_InSilverRoom),
          Logic.NOT(self.zonereq_InBronzeRoom)
        ),
        self.step_EnterGoldRoom
      )
      :addStep(
        Logic.AND(
          Logic.NOT(self.objreq_GoldFeather),
          VarRequirement:new("EAGLEPEAK_EAGLEDOOR_FEATHER1", 0, "==", "VarPlayer"),
          Logic.NOT(self.zonereq_InSilverRoom),
          Logic.NOT(self.zonereq_InBronzeRoom)
        ),
        self.step_GoldPuzzle
      )
      :addStep(Logic.AND(self.zonereq_InGoldRoom, self.objreq_GoldFeather), self.step_LeaveGoldRoom)
      :addStep(
        Logic.AND(
          self.zonereq_InMainCave,
          self.objreq_GoldFeather,
          Logic.NOT(self.zonereq_InBronzeRoom),
          Logic.NOT(self.objreq_SilverFeather),
          VarRequirement:new("EAGLEPEAK_EAGLEDOOR_FEATHER2", 0, "==", "VarPlayer")
        ),
        self.step_EnterSilverRoom
      )
      :addStep(
        Logic.AND(
          Logic.NOT(self.objreq_SilverFeather),
          VarRequirement:new("EAGLEPEAK_EAGLEDOOR_FEATHER2", 0, "==", "VarPlayer"),
          Logic.NOT(self.zonereq_InBronzeRoom)
        ),
        self.step_SilverPuzzle
      )
      :addStep(Logic.AND(self.zonereq_InSilverRoom, self.objreq_SilverFeather), self.step_LeaveSilverRoom)
      :addStep(
        Logic.AND(
          self.zonereq_InMainCave,
          self.objreq_GoldFeather,
          self.objreq_SilverFeather,
          Logic.NOT(self.objreq_BronzeFeather),
          VarRequirement:new("EAGLEPEAK_EAGLEDOOR_FEATHER3", 0, "==", "VarPlayer")
        ),
        self.step_EnterBronzeRoom
      )
      :addStep(
        Logic.AND(Logic.NOT(self.objreq_BronzeFeather), VarRequirement:new("EAGLEPEAK_EAGLEDOOR_FEATHER3", 0, "==", "VarPlayer")),
        self.step_BronzePuzzle
      )
      :addStep(Logic.AND(self.zonereq_InBronzeRoom, self.objreq_BronzeFeather), self.step_LeaveBronzeRoom)
      :addStep(self.objreq_BronzeFeather, self.step_AddBronzeFeather)
      :addStep(self.objreq_SilverFeather, self.step_AddSilverFeather)
  self.condstep_GiveCostumeToNickolaus = ConditionalStep
    :new(self, self.step_GiveNickolaus, "Give the other eagle cape and fake beak to Nickolaus.")
    :addStep(Logic.AND(Logic.NOT(self.zonereq_InMainCave), self.objreq_EagleCape, self.objreq_FakeBeak), self.step_ReturnToCave2)
    :addStep(
      Logic.AND(
        Logic.OR(Logic.NOT(self.objreq_EagleCape), Logic.NOT(self.objreq_FakeBeak)),
        Logic.NOT(ItemRequirement:new("Eagle feather", obj_EagleFeather, 5))
      ),
      self.step_ReobtainFeathers
    )
    :addStep(Logic.NOT(Logic.AND(self.objreq_EagleCape, self.objreq_FakeBeak)), self.step_ReobtainEagleOutfit)
    :addStep(Logic.NOT(self.zonereq_WithEagles), self.step_EnterStoneDoor)
    :addStep(
      Logic.AND(Logic.OR(Logic.NOT(self.wornreq_Beak), Logic.NOT(self.wornreq_Cape)), Logic.NOT(self.zonereq_PassedEagle)),
      self.step_EquipEagleOutfit
    )
    :addStep(Logic.AND(self.wornreq_Beak, self.wornreq_Cape, Logic.NOT(self.zonereq_PassedEagle)), self.step_PassEagle)
    :addStep(
      Logic.AND(Logic.OR(Logic.NOT(self.objreq_2xEagleCape), Logic.NOT(self.objreq_2xFakeBeak)), self.zonereq_PassedEagle),
      self.step_UnequipGiveNickolaus
    )
  self.condstep_LeaveCave = ConditionalStep:new(self, self.step_ReturnToCampEntrance, "Return to the campsite outside the cave.")
    :addStep(self.zonereq_PassedEagle, self.step_ReturnToCampEagle)
    :addStep(self.zonereq_WithEagles, self.step_ReturnToCampDoor)
  self.condstep_NickolausCamp = ConditionalStep:new(self, self.step_TalkToNickolausAtCamp, "")
    :addStep(Logic.AND(self.skillreq_Agility25, self.zonereq_InMountainTop), self.step_ClimbDownRocks)
  self.condstep_FinishQuest = ConditionalStep:new(self, self.step_ReturnToCharlie, "Return and talk to Charlie at Ardougne Zoo.")
    :addStep(Logic.NOT(ItemRequirement:new("Ferret", id.Obj.HUNTING_FERRET, 1)), self.step_CatchFerret)
end

---@return table<integer, Step>
function EaglesPeak:loadSteps()
  return {
    [0] = self.step_TalkToCharlie,
    [5] = self.condstep_GetMetalFeather,
    [10] = self.condstep_GoToDoor,
    [15] = self.condstep_GettingFeathers,
    [20] = self.condstep_GiveCostumeToNickolaus,
    [25] = self.condstep_LeaveCave,
    [30] = self.condstep_NickolausCamp,
    [35] = self.condstep_FinishQuest,
  }
end

---@return Section[]
function EaglesPeak:getSections()
  return {
    Section:new("Starting out", {
      self.step_TalkToCharlie,
      self.step_InspectBooks,
      self.step_ReadBook,
      self.step_RetrieveMetalFeather,
      self.step_ClimbRocks,
      self.step_WalkMountain,
      self.step_OpenCaveDoor,
      self.step_EnterCave,
    }, {}, {}),
    Section:new("Getting the bird costumes", {
      self.step_ShoutNickolaus,
      self.step_GiantFeathers,
      self.step_CostumeShopInitial,
      self.step_CostumeShopReceiveOutfit,
    }, {
      self.objreq_50xCoins,
      self.objreq_SwampTar,
      self.objreq_YellowDye,
    }, {}),
    Section:new("Gold feather puzzle", {
      self.step_ReturnToCave,
      self.step_EnterGoldRoom,
      self.puzzlewrapstep_GoldHint,
      self.puzzlewrapstep_ResetGoldPuzzle,
      self.puzzlewrapstep_GetBirdseed,
      self.puzzlewrapstep_Lever1,
      self.puzzlewrapstep_BirdFeeder1,
      self.puzzlewrapstep_BirdFeeder2,
      self.puzzlewrapstep_Lever2,
      self.puzzlewrapstep_BirdFeeder3,
      self.puzzlewrapstep_Lever3,
      self.puzzlewrapstep_Lever4,
      self.puzzlewrapstep_BirdFeeder4,
      self.puzzlewrapstep_Lever5,
      self.puzzlewrapstep_BirdFeeder5,
      self.puzzlewrapstep_BirdFeeder6,
      self.puzzlewrapstep_TakeGoldenFeather,
      self.step_LeaveGoldRoom,
    }, {}, {}),
    Section:new("Silver feather puzzle", {
      self.step_EnterSilverRoom,
      self.puzzlewrapstep_SilverHint,
      self.puzzlewrapstep_InspectPedestal,
      self.puzzlewrapstep_InspectRocks1,
      self.puzzlewrapstep_InspectRocks2,
      self.puzzlewrapstep_InspectOpening,
      self.puzzlewrapstep_DefeatKebbit,
      self.puzzlewrapstep_TakeSilverFeather,
      self.step_LeaveSilverRoom,
    }, {
      self.itemreq_Gear,
    }, {}),
    Section:new("Bronze feather puzzle", {
      self.step_EnterBronzeRoom,
      self.puzzlewrapstep_BronzeHint,
      self.puzzlewrapstep_AttemptBronzePedestal,
      self.puzzlewrapstep_Winch1,
      self.puzzlewrapstep_Winch2,
      self.puzzlewrapstep_Winch3,
      self.puzzlewrapstep_Winch4,
      self.puzzlewrapstep_TakeBronzeFeather,
      self.step_LeaveBronzeRoom,
    }, {}, {}),
    Section:new("Rescuing Nickolaus", {
      self.step_ReturnToCave2,
      self.step_AddBronzeFeather,
      self.step_AddSilverFeather,
      self.step_AddGoldFeather,
      self.step_ReobtainFeathers,
      self.step_ReobtainEagleOutfit,
      self.step_EnterStoneDoor,
      self.step_EquipEagleOutfit,
      self.step_PassEagle,
      self.step_UnequipGiveNickolaus,
      self.step_GiveNickolaus,
    }, {
      self.objreq_BronzeFeather,
      self.objreq_EagleCape,
      self.objreq_FakeBeak,
      self.objreq_GoldFeather,
      self.objreq_SilverFeather,
    }, {}),
    Section:new("Finishing up", {
      self.condstep_LeaveCave,
      self.step_ClimbDownRocks,
      self.step_TalkToNickolausAtCamp,
      self.step_CatchFerret,
      self.step_ReturnToCharlie,
    }, {}, {}),
  }
end

---@return Reward[]
function EaglesPeak:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.HUNTER, 2500),
    Reward:new("Ability to capture ferrets using box traps."),
    Reward:new("Ability to use ferrets to hunt multiple rabbits and jackalopes."),
    Reward:new("Access to the Eagle transport system."),
    Reward:new("A ferret is added to Ardougne Zoo."),
    Reward:item("box trap", 1, id.Obj.HUNTING_BOX_TRAP),
  }
end

function EaglesPeak:sidebarPuzzleHint(hintText)
  local Settings = require("src/core/settings")
  local hintStep = Step:new(self, hintText)
  local originalIsVisible = hintStep.isVisible

  function hintStep:isVisible() return not Settings.get("solvePuzzles") and originalIsVisible(self) end

  return hintStep
end

return EaglesPeak
