local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInvSlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local RuneRequirement = require("src/requirements/rune")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local SpellRequirement = require("src/requirements/spell")
local Spells = require("src/data/spells")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local BEN = { id.NPC.WENDLE_FARMER_CROPS_SON, id.NPC.QUEST_WIZARD_CHILD_BEN }
local BEN_TILE = wp(3559, 1478, 0)
local BEN_LESSON_TILE = wp(3566, 1486, 0)
local WINDMILL_LADDER = wp(3565, 1499, 0)
local BEN_WINDMILL_TILE = wp(3568, 1501, 2)
local STOOL = { id.Loc.QUEST_WIZARD_CHILD_STOOL_MULTI, id.Loc.QUEST_WIZARD_CHILD_STOOL }
local STOOL_TILE = wp(3571, 1486, 0)
local FLOWERS_LOC = { id.Loc.QUEST_WIZARD_CHILD_FLOWERS_MULTI, id.Loc.QUEST_WIZARD_CHILD_FLOWERS }
local FLOWERS_LOC_TILE = wp(3566, 1468, 0)
local FLOWERS = { id.Obj.QUEST_WIZARD_CHILD_BUNCH_OF_FLOWERS, id.Obj.QUEST_WIZARD_CHILD_FLOWER }
-- crow bones from the quest, or ordinary bones brought by the player
local BONES = { id.Obj.QUEST_WIZARD_CHILD_BIRD_BONES, id.Obj.BONES, id.Obj.BIG_BONES, id.Obj.BAT_BONES, id.Obj.WOLF_BONES }
local DIRT_PATCH = { id.Loc.QUEST_WIZARD_CHILD_DIRT_PATCH_MULTI, id.Loc.QUEST_WIZARD_CHILD_DIRT_PATCH }
local DIRT_PATCH_TILE = wp(3548, 1467, 0)

local BEAM = wp(3101, 3154, 0)
local BEAMS = {
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_APPEARANCE_NORMAL,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL0_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_WITH_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL1_NO_OPS,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL3,
  id.Loc.WIZTOWER2012_CENTRAL_PORTAL_BEAM_LVL3_WITH_OPS,
}
local SEDRIDOR_TILE = wp(3097, 3147, 2)
local ISIDOR_TILE = wp(3095, 3155, 1)
local BEN_AND_ISIDOR = {
  id.NPC.WENDLE_FARMER_CROPS_SON,
  id.NPC.QUEST_WIZARD_CHILD_BEN,
  id.NPC.QUEST_WIZARD_CHILD_ISIDOR_MULTI,
  id.NPC.QUEST_WIZARD_CHILD_ISIDOR,
}
local BEN_AND_ISIDOR_TILE = wp(3564, 1476, 0)
local WIZ_KID_TOPIC = "Talk about 'Wiz Kid'."

---@class WizKid: QuestHelper
local WizKid = QuestHelper:new("Wiz Kid", "QUEST_WIZARD_CHILD")

function WizKid:setupZones()
  self.stool = Zone:new(STOOL_TILE, STOOL_TILE)
  self.windmillMiddle = Zone:new(wp(3561, 1495, 1), wp(3572, 1506, 1))
  self.windmillTop = Zone:new(wp(3561, 1495, 2), wp(3572, 1506, 2))
  self.towerFirst = Zone:new(wp(3088, 3134, 1), wp(3118, 3175, 1))
  self.towerSecond = Zone:new(wp(3088, 3134, 2), wp(3118, 3175, 2))
  self.towerRoof = Zone:new(wp(3088, 3134, 3), wp(3118, 3175, 3))
end

function WizKid:setupRequirements()
  -- half for Ben, half for the player's own casts: Wendlewick Teleport, Telekinetic Grab, Bones to Bananas
  self.airRunes = RuneRequirement:new("AIR", 8)
  self.waterRunes = RuneRequirement:new("WATER", 6)
  self.earthRunes = RuneRequirement:new("EARTH", 4)
  self.natureRunes = RuneRequirement:new("NATURE", 2)
  self.lawRunes = RuneRequirement:new("LAW", 4)
  self.itemReqs = { self.airRunes, self.waterRunes, self.earthRunes, self.natureRunes, self.lawRunes }
  self.skillReqs = { SkillRequirement:new(SkillType.MAGIC, 33, false) }
  self.castWendlewickTeleport = SpellRequirement:new(Spells.WENDLEWICK_TELEPORT)
  self.onWindmillMiddle = ZoneRequirement:new(self.windmillMiddle)
  self.onWindmillTop = ZoneRequirement:new(self.windmillTop)
  self.castTelekineticGrab = SpellRequirement:new(Spells.TELEKINETIC_GRAB)
  self.flowers = ItemRequirement:new("Bunch of flowers", FLOWERS):setHighlightInInventory(true)
  self.flowersOnStool = GroundItemRequirement:new(FLOWERS, self.stool)
  self.castBonesToBananas = SpellRequirement:new(Spells.BONES_TO_BANANAS)
  self.bones = ItemRequirement:new("Bones", BONES):setHighlightInInventory(true)
  -- one for Ben on the stool, one for the player's own cast; the dirt mound gives two
  self.twoBones = ItemRequirement:new("Bones", BONES, 2):setObtainableDuringQuest()
  self.requiredItems = { self.airRunes, self.waterRunes, self.earthRunes, self.natureRunes, self.lawRunes, self.twoBones }
  self.boneOnStool = GroundItemRequirement:new(BONES, self.stool)
  self.onTowerFirst = ZoneRequirement:new(self.towerFirst)
  self.onTowerSecond = ZoneRequirement:new(self.towerSecond)
  self.onTowerRoof = ZoneRequirement:new(self.towerRoof)
  self.inTheFarmInstance = RegionRequirement:new("In the farm training instance")
end

function WizKid:beam(floor, text, option) return LocStep:new(self, text, BEAMS, wp(BEAM.x, BEAM.z, floor)):addDialogStep(option) end

function WizKid:setupSteps()
  local EITHER_ANSWER = { "I'm not sure I want to teach you without their permission.", "What could go wrong? Let's learn!" }
  -- accepting can go either way; the quest var is already 5 by the time the conversation ends
  self.talkToBen = NpcStep:new(self, "Talk to Ben on Marigold Farm, east of Wendlewick, and accept the quest.", BEN, BEN_TILE)
    :addDialogStep("Accept Quest", EITHER_ANSWER[1], EITHER_ANSWER[2])
    :addTele(Lodestones.Wendlewick)

  -- the var jumps from 5 to 10 during the same conversation while Ben takes the runes
  self.giveBenRunes = NpcStep:new(self, "Talk to Ben again to give him his share of the runes.", BEN, BEN_TILE)
    :addDialogStep(EITHER_ANSWER[1], EITHER_ANSWER[2], "Yes, I brought enough runes for me too.")

  self.talkToBenToStart = NpcStep:new(self, "Talk to Ben again to start his training.", BEN, BEN_TILE)
    :addDialogStep("Yes, I brought enough runes for me too.", "Yes.")
    :addRequirements(self.itemReqs)

  -- one per stage, under that stage's row: a shared one would light the first row it sits under
  local function reenterFarm(row)
    local step = NpcStep:new(self, "Return to Marigold Farm and talk to Ben to re-enter the training.", BEN, BEN_TILE)
      :addDialogStep("Yes")
      :addTele(Lodestones.Wendlewick)
    row:addSubSteps(step)
    return step
  end

  local function atFarm(step) return ConditionalStep:new(self, reenterFarm(step)):addStep(self.inTheFarmInstance, step) end

  -- Teleportation
  self.talkToBenAboutTeleport = NpcStep:new(self, "Talk to Ben.", BEN, BEN_LESSON_TILE)
  self.castTeleport = DetailedStep:new(self, "Cast Wendlewick Teleport next to Ben.", BEN_LESSON_TILE)
    :addRequirements(self.castWendlewickTeleport)
  self.talkToBenAfterTeleport = NpcStep:new(self, "Talk to Ben again.", BEN, BEN_LESSON_TILE)
  self.climbWindmill = LocStep:new(
    self,
    "Climb the ladder to the top floor of the windmill, north of the farm.",
    { id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UP, id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UPDOWN },
    WINDMILL_LADDER
  ):addDialogStep("Go up the ladder.")
  self.talkToBenInWindmill = NpcStep:new(self, "Talk to Ben on the top floor of the windmill.", BEN, BEN_WINDMILL_TILE)
  self.findBenInWindmill = ConditionalStep:new(self, reenterFarm(self.climbWindmill))
    :addStep(self.onWindmillTop, self.talkToBenInWindmill)
    :addStep(self.inTheFarmInstance, self.climbWindmill)
  self.climbDownWindmill = LocStep:new(
    self,
    "Climb back down to the bottom floor of the windmill.",
    { id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_DOWN, id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UPDOWN },
    Coords.dz(WINDMILL_LADDER, 2)
  ):addDialogStep("Go down the ladder.")
  self.talkToBenOutside = NpcStep:new(self, "Talk to Ben outside, back by the stool east of the farmhouse.", BEN, BEN_LESSON_TILE)
  self.returnToBen = ConditionalStep:new(self, reenterFarm(self.talkToBenOutside))
    :addStep(self.onWindmillTop, self.climbDownWindmill)
    :addStep(self.onWindmillMiddle, self.climbDownWindmill)
    :addStep(self.inTheFarmInstance, self.talkToBenOutside)

  -- Telekinetic Grab
  self.takeFlowers = LocStep:new(self, "Take the flowers from the counter.", FLOWERS_LOC, FLOWERS_LOC_TILE)
    :addRequirements(FreeInvSlotRequirement:new(1))
  self.placeFlowers = LocStep:new(self, "Place the flowers on the stool east of Ben.", STOOL, STOOL_TILE, self.flowers)
  self.castGrab = ObjStep:new(self, "Cast Telekinetic Grab on the flowers on the stool.", FLOWERS, STOOL_TILE)
    :addRequirements(self.castTelekineticGrab)
  self.grabFlowers = ConditionalStep:new(self, reenterFarm(self.takeFlowers))
    :addStep(self.flowersOnStool, self.castGrab)
    :addStep(Logic.AND(self.inTheFarmInstance, self.flowers), self.placeFlowers)
    :addStep(self.inTheFarmInstance, self.takeFlowers)

  -- the var moves on with the cast; Ben's turn needs the flowers back on the stool first
  self.placeFlowersBack = LocStep:new(self, "Place the flowers on the stool again, for Ben's turn.", STOOL, STOOL_TILE, self.flowers)
  self.talkToBenAfterGrab = NpcStep:new(self, "Talk to Ben.", BEN, BEN_LESSON_TILE)
  self.bensGrab = ConditionalStep:new(self, reenterFarm(self.placeFlowersBack))
    :addStep(self.flowersOnStool, self.talkToBenAfterGrab)
    :addStep(Logic.AND(self.inTheFarmInstance, self.flowers), self.placeFlowersBack)
    :addStep(self.inTheFarmInstance, self.takeFlowers)

  -- Bones to Bananas
  self.digBones = LocStep:new(self, "Dig in the dirt mound west of the farmhouse for crow bones.", DIRT_PATCH, DIRT_PATCH_TILE)
    :addRequirements(FreeInvSlotRequirement:new(2))
  self.placeBone = LocStep:new(self, "Place a bone on the stool east of Ben.", STOOL, STOOL_TILE, self.bones)
  self.castBananas = DetailedStep:new(self, "Cast Bones to Bananas on the bones in your backpack.", nil)
    :addRequirements(self.castBonesToBananas)
  self.bananaLesson = ConditionalStep:new(self, reenterFarm(self.placeBone))
    :addStep(Logic.AND(self.boneOnStool, self.bones), self.castBananas)
    :addStep(Logic.AND(self.inTheFarmInstance, self.bones), self.placeBone)
    :addStep(self.inTheFarmInstance, self.digBones)

  self.talkToBenAfterBananas = NpcStep:new(self, "Talk to Ben.", BEN, BEN_LESSON_TILE)
  self.bensBananas = ConditionalStep:new(self, reenterFarm(self.talkToBenAfterBananas))
    :addStep(self.boneOnStool, self.talkToBenAfterBananas)
    :addStep(Logic.AND(self.inTheFarmInstance, self.bones), self.placeBone)
    :addStep(self.inTheFarmInstance, self.digBones)

  self.lessonTalkAboutTeleport = atFarm(self.talkToBenAboutTeleport)
  self.lessonCastTeleport = atFarm(self.castTeleport)
  self.lessonTalkAfterTeleport = atFarm(self.talkToBenAfterTeleport)
  self.lessonTalkAfterGrab = atFarm(self.talkToBenAfterGrab)
  self.lessonTalkAfterBananas = atFarm(self.talkToBenAfterBananas)

  -- Finding a Mentor
  local descendToFirst = "Descend the beam to the first floor."
  self.goToSedridor = ConditionalStep:new(
    self,
    self
      :beam(0, "Go to the Wizards' Tower, south of Draynor Village, and ascend the beam to the second floor.", "Ascend")
      :addTele(Lodestones.DraynorVillage)
  )
    :addStep(self.onTowerFirst, self:beam(1, "Ascend the beam again to the second floor.", "Ascend"))
    :addStep(self.onTowerRoof, self:beam(3, "Descend the beam to the second floor.", "Descend"))
  self.talkToSedridor = NpcStep:new(self, "Talk to Archmage Sedridor.", id.NPC.ARIANE1_SEDRIDOR, SEDRIDOR_TILE)
    :addDialogStep(WIZ_KID_TOPIC)
    :addSubSteps(self.goToSedridor)
  self.askSedridor = ConditionalStep:new(self, self.goToSedridor):addStep(self.onTowerSecond, self.talkToSedridor)

  self.goToIsidor =
    ConditionalStep
      :new(self, self:beam(0, "Ascend the beam in the Wizards' Tower to the first floor.", "Ascend"):addTele(Lodestones.DraynorVillage))
      :addStep(self.onTowerSecond, self:beam(2, descendToFirst, "Descend"))
      :addStep(self.onTowerRoof, self:beam(3, descendToFirst, "Descend"))
  self.talkToIsidor = NpcStep:new(self, "Talk to Wizard Isidor.", id.NPC.ARIANE1_ISIDOR, ISIDOR_TILE)
    :addDialogStep(WIZ_KID_TOPIC)
    :addSubSteps(self.goToIsidor)
  self.askIsidor = ConditionalStep:new(self, self.goToIsidor):addStep(self.onTowerFirst, self.talkToIsidor)

  self.returnToMarigoldFarm = NpcStep:new(self, "Return to Marigold Farm and speak to Ben and Isidor.", BEN_AND_ISIDOR, BEN_AND_ISIDOR_TILE)
    :addDialogStep("Yes.")
    :addTele(Lodestones.Wendlewick)
  self.finishQuest = NpcStep:new(self, "Talk to Ben to finish the quest.", BEN, BEN_AND_ISIDOR_TILE)
    :addRequirements(FreeInvSlotRequirement:new(3))
end

function WizKid:loadSteps()
  return {
    [0] = self.talkToBen,
    -- the var jumps to 10 within the same conversation while Ben takes the runes
    [5] = self.giveBenRunes,
    [10] = self.talkToBenToStart,
    [15] = self.lessonTalkAboutTeleport,
    [20] = self.lessonCastTeleport,
    [25] = self.lessonTalkAfterTeleport,
    [30] = self.findBenInWindmill,
    [35] = self.returnToBen,
    [40] = self.grabFlowers,
    [45] = self.bensGrab,
    -- 50 and 55 pass during Ben's attempt at Telekinetic Grab
    [50] = self.lessonTalkAfterGrab,
    [55] = self.lessonTalkAfterGrab,
    [60] = self.bananaLesson,
    [65] = self.bensBananas,
    -- passes by during Ben's turn, once the bone on the stool is used up
    [70] = self.lessonTalkAfterBananas,
    [75] = self.askSedridor,
    [80] = self.askIsidor,
    [85] = self.returnToMarigoldFarm,
    [90] = self.finishQuest,
  }
end

function WizKid:getRequiredItems() return self.requiredItems end
function WizKid:getSkillRequirements() return self.skillReqs end

function WizKid:getSections()
  return {
    Section:new("Training Ben", { self.talkToBen, self.giveBenRunes, self.talkToBenToStart }, self.itemReqs),
    Section:new("Teleportation", {
      self.talkToBenAboutTeleport,
      self.castTeleport,
      self.talkToBenAfterTeleport,
      self.climbWindmill,
      self.talkToBenInWindmill,
      self.climbDownWindmill,
      self.talkToBenOutside,
    }, { self.castWendlewickTeleport }),
    Section:new(
      "Telekinetic Grab",
      { self.takeFlowers, self.placeFlowers, self.castGrab, self.placeFlowersBack, self.talkToBenAfterGrab },
      { self.castTelekineticGrab }
    ),
    Section:new(
      "Bones to Bananas",
      { self.digBones, self.placeBone, self.castBananas, self.talkToBenAfterBananas },
      { self.castBonesToBananas, self.twoBones }
    ),
    Section:new("Finding a Mentor", { self.talkToSedridor, self.talkToIsidor, self.returnToMarigoldFarm, self.finishQuest }),
  }
end

function WizKid:getRecommendedItems() return { Requirement:new("Stardust or a wicked hood, to teleport to the Wizards' Tower") } end

function WizKid:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.MAGIC, 3500, true),
    Reward:item("Coins", 10000, id.Obj.COINS),
    Reward:item("Ben's spare hat", 1, id.Obj.QUEST_WIZARD_CHILD_HAT),
    Reward:new("Wendlewick Teleport can take you to Marigold Farm"),
  }
end

return WizKid
