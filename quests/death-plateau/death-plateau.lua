local CombatEncounter = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class DeathPlateau: QuestHelper
local DeathPlateau = QuestHelper:new("Death Plateau", "DEATH_PLATEAU")

---@return nil
function DeathPlateau:setupZones()
  self.sabbotCave = Zone:new(wp(2240, 4736, 0), wp(2303, 4799, 0))
  self.caveEntranceLanding = Zone:new(wp(3402, 4281, 2), wp(3409, 4285, 2))
  self.f0caveArea1 = Zone:new(wp(3397, 4271, 1), wp(3421, 4285, 1))
  self.f0Area2 = Zone:new(wp(3422, 4276, 1), wp(3437, 4287, 1))
  self.f0Area3 = Zone:new(wp(3432, 4253, 1), wp(3439, 4275, 1))
  self.f1WrongAreaReturnBack = Zone:new(wp(3438, 4267, 2), wp(3445, 4276, 2))
  self.f0Area4 = Zone:new(wp(3422, 4255, 1), wp(3431, 4264, 1))
  self.f0Area5 = Zone:new(wp(3409, 4253, 1), wp(3421, 4266, 1))
  self.f0Area6 = Zone:new(wp(3405, 4227, 1), wp(3432, 4253, 1))
  self.f1FinalArea = Zone:new(wp(3422, 4233, 2), wp(3438, 4251, 2))
  self.plateauInstance = {
    Zone:new(wp(2816, 3520, 0), wp(2943, 3647, 0)),
    Zone:new(wp(2816, 3520, 1), wp(2943, 3647, 1)),
    Zone:new(wp(2816, 3520, 2), wp(2943, 3647, 2)),
    Zone:new(wp(2816, 3520, 3), wp(2943, 3647, 3)),
  }
end

---@return nil
function DeathPlateau:setupRequirements()
  self.pickaxe = ItemRequirement:new("Pickaxe", {
    id.Obj.BRONZE_PICKAXE,
    id.Obj.IRON_PICKAXE,
    id.Obj.STEEL_PICKAXE,
    id.Obj.MITHRIL_PICKAXE,
    id.Obj.ADAMANT_PICKAXE,
    id.Obj.RUNE_PICKAXE,
    id.Obj.DRAGON_PICKAXE,
  })
    :includeWorn()
    :includeToolBelt("TOOLBELT_PICKAXE")
  self.climbingBoots = ItemRequirement:new("Freda's climbing boots", id.Obj.DEATH_CLIMBINGBOOTS_QUEST)
    :setTooltip("If lost, ask Freda at her house west of Sabbot's cave for another pair.")
  self.spikedBoots = ItemRequirement:new("Repaired boots", id.Obj.DEATH_SPIKEDBOOTS)
    :setTooltip("If lost, return to Freda at her house west of Sabbot's cave for replacement boots.")
  self.survey = ItemRequirement:new("Freda's survey", id.Obj.DEATH_SURVEY)
    :setTooltip("If lost, ask Freda at her house west of Sabbot's cave for another copy.")
  self.combatGear = Requirement:new("Combat equipment and food")
  self.inSabbotCave = ZoneRequirement:new(self.sabbotCave)
  self.onWrongLedge = ZoneRequirement:new(self.f1WrongAreaReturnBack)
  self.inPlateauInstance = Logic.AND(RegionRequirement:new(), ZoneRequirement:new(self.plateauInstance))
  self.wallOpen = VarRequirement:new("DEATH_WALL_STATE", 3, ">=")
end

---@return nil
function DeathPlateau:setupSteps()
  self.talkToDenulth =
    NpcStep:new(self, "Talk to Commander Denulth at the Burthorpe training ground.", id.NPC.DEATH_IG_COMMANDER, wp(2918, 3561, 0))
      :addDialogStep("Do you have any quests for me?")
  self.findSabbot = LocStep:new(
    self,
    "Go northwest from camp, west past the tower and ruined wall, then north into Sabbot's cave.",
    id.Loc.TROLLHEIM_MOUNTAIN_CAVE_ENTRANCE_4X4_1A,
    wp(2857, 3578, 0)
  ):addCoords({ wp(2857, 3578, 0) })
  self.talkToSabbot =
    NpcStep
      :new(self, "Ask Sabbot about a route to Death Plateau.", { id.NPC.DEATH_SABBOT_CAVE_MULTI, id.NPC.DEATH_SABBOT }, wp(2269, 4760, 0))
      :addDialogStep("I've been sent to look for a route to Death Plateau. Can you help?")
  self.leaveSabbotCave =
    LocStep
      :new(self, "Leave Sabbot's cave, then follow the western path to Freda's house.", id.Loc.DEATH_DWARF_SURFACE_EXIT, wp(2268, 4750, 0))
      :addCoords({ wp(2268, 4747, 0) })
  self.visitFreda = NpcStep:new(self, "Talk to Freda in her house west of Sabbot's cave.", id.NPC.DEATH_FREDA, wp(2820, 3556, 0))
  self.deliverBoots =
    NpcStep:new(self, "Take Freda's boots to Dunstan in Burthorpe for repairs.", id.NPC.DEATH_SMITHY, wp(2926, 3551, 0), self.climbingBoots)
      :addDialogStep("Can you put some fresh spikes on these climbing boots for me?")
  self.returnBoots = NpcStep:new(
    self,
    "Return the repaired boots to Freda and collect her geological survey.",
    id.NPC.DEATH_FREDA,
    wp(2819, 3554, 0),
    self.spikedBoots
  )
  self.returnWithSurvey = LocStep:new(
    self,
    "Take Freda's survey back to Sabbot's cave at the foot of Death Plateau.",
    id.Loc.TROLLHEIM_MOUNTAIN_CAVE_ENTRANCE_4X4_1A,
    wp(2857, 3578, 0),
    self.survey
  ):addCoords({ wp(2857, 3578, 0) })
  self.returnToCave =
    LocStep
      :new(self, "Return to Sabbot's cave at the foot of Death Plateau.", id.Loc.TROLLHEIM_MOUNTAIN_CAVE_ENTRANCE_4X4_1A, wp(2857, 3578, 0))
      :addCoords({ wp(2857, 3578, 0) })
  self.giveSurvey = NpcStep:new(
    self,
    "Show Freda's survey to Sabbot.",
    { id.NPC.DEATH_SABBOT_CAVE_MULTI, id.NPC.DEATH_SABBOT },
    wp(2267, 4759, 0),
    self.survey
  )
  self.minePassage = LocStep:new(
    self,
    "Mine the rock wall on the west side of Sabbot's cave.",
    { id.Loc.DEATH_ROCK_WALL_MULTI, id.Loc.DEATH_ROCK_WALL },
    wp(2265, 4758, 0),
    self.pickaxe
  ):addCoords({ wp(2264, 4758, 0) })
  self.waitForWall = DetailedStep:new(self, "Wait for the rock wall to collapse.", wp(2265, 4758, 0))
  self.enterTunnel =
    LocStep
      :new(self, "Enter the opening in the rock wall.", { id.Loc.DEATH_ROCK_WALL_MULTI, id.Loc.DEATH_ROCK_WALL_GAP }, wp(2265, 4758, 0))
      :addCoords({ wp(2264, 4758, 0) })
  self.jumpDown = LocStep
    :new(self, "Jump down from the entrance ledge.", id.Loc.DEATH_LOW_AGILITY_MOUNTAIN_CLIMBING_WALL_ICON, wp(3406, 4281, 2))
    :addCoords({ wp(3406, 4281, 2) })
  self.squeezeFirstGap = LocStep
    :new(self, "Squeeze through the gap to the east.", id.Loc.DEATH_AGILITY_CAVE_WALL_GAP_LEFT_ICON, wp(3421, 4280, 1))
    :addCoords({ wp(3421, 4280, 1) })
  self.jumpFirstStones =
    LocStep
      :new(self, "Jump south across the stepping stones.", id.Loc.DEATH_AGILITY_CAVE_PILLAR_STEPING_STONES_RIGHT_ICON, wp(3434, 4276, 1))
      :addCoords({ wp(3434, 4276, 1) })
  self.returnFromWrongClimb = LocStep:new(
    self,
    "Jump back down to the tunnel, then continue south to the rope swing.",
    id.Loc.DEATH_LOW_AGILITY_MOUNTAIN_CLIMBING_WALL_ICON,
    wp(3439, 4270, 2)
  )
    :addCoords({ wp(3439, 4270, 2) })
    :setVisibleWhen(self.onWrongLedge)
  self.swingAcross = LocStep
    :new(self, "Continue south and swing across the gap using the rope.", id.Loc.QUEST_DEATH_ROPE_SWING, wp(3432, 4261, 1))
    :addCoords({ wp(3432, 4261, 1) })
  self.jumpSecondStones =
    LocStep:new(self, "Jump west across the stepping stones.", id.Loc.DEATH_AGILITY_CAVE_PILLAR_STEPING_STONES_LEFT_ICON, wp(3421, 4260, 1))
      :addCoords({ wp(3421, 4260, 1) })
  self.squeezeSecondGap =
    LocStep:new(self, "Squeeze through the gap to the south.", id.Loc.DEATH_AGILITY_CAVE_WALL_GAP_LEFT_ICON, wp(3417, 4253, 1))
      :addCoords({ wp(3417, 4253, 1) })
  self.climbFinalWall =
    LocStep:new(self, "Cross the chamber and climb the marked wall to the east.", id.Loc.DEATH_AGILITY_CLIMBING_WALL, wp(3422, 4237, 1))
      :addCoords({ wp(3422, 4237, 1) })
  self.exitTunnel =
    LocStep:new(self, "Leave through the cave exit to the east, then watch the cutscene.", id.Loc.DEATH_CAVE_EXIT, wp(3436, 4239, 2))
      :addCoords({ wp(3436, 4239, 2) })
  self.watchPlateauCutscene = DetailedStep:new(self, "Watch the cutscene and continue the dialogue.", wp(2857, 3614, 0))
  self.confrontTroll =
    NpcStep
      :new(self, "Talk to The Map near the tunnel exit and challenge him.", id.NPC.DEATH_THE_MAP_CHAT, wp(2855, 3615, 0), self.combatGear)
      :addDialogStep("Prepare to die, troll!")
  self.fightTroll =
    NpcStep:new(self, "Defeat The Map before he alerts the other trolls.", id.NPC.DEATH_THE_MAP_FIGHT, wp(2855, 3615, 0), self.combatGear)
  self.reportToDenulth = NpcStep:new(
    self,
    "Return to Commander Denulth in Burthorpe and report the route you found.",
    id.NPC.DEATH_IG_COMMANDER,
    wp(2918, 3561, 0)
  )
  self.watchFinalCutscene = DetailedStep:new(self, "Watch the ambush cutscene, then finish the conversation with Denulth.")

  self.stage5 = ConditionalStep:new(self, self.findSabbot):addStep(self.inSabbotCave, self.talkToSabbot)
  self.stage10 = ConditionalStep:new(self, self.visitFreda):addStep(self.inSabbotCave, self.leaveSabbotCave)
  self.stage35 = ConditionalStep:new(self, self.returnWithSurvey):addStep(self.inSabbotCave, self.giveSurvey)
  self.stage40 = ConditionalStep:new(self, self.returnToCave):addStep(self.inSabbotCave, self.minePassage)
  self.caveOpening = ConditionalStep:new(self, self.waitForWall):addStep(self.wallOpen, self.enterTunnel)
  self.exploreTunnel = ConditionalStep:new(self, self.returnToCave)
    :addStep(self.inPlateauInstance, self.watchPlateauCutscene)
    :addStep(self.inSabbotCave, self.caveOpening)
    :addStep(ZoneRequirement:new(self.caveEntranceLanding), self.jumpDown)
    :addStep(ZoneRequirement:new(self.f0caveArea1), self.squeezeFirstGap)
    :addStep(ZoneRequirement:new(self.f0Area2), self.jumpFirstStones)
    :addStep(ZoneRequirement:new(self.f0Area3), self.swingAcross)
    :addStep(self.onWrongLedge, self.returnFromWrongClimb)
    :addStep(ZoneRequirement:new(self.f0Area4), self.jumpSecondStones)
    :addStep(ZoneRequirement:new(self.f0Area5), self.squeezeSecondGap)
    :addStep(ZoneRequirement:new(self.f0Area6), self.climbFinalWall)
    :addStep(ZoneRequirement:new(self.f1FinalArea), self.exitTunnel)
  self.stage50 = ConditionalStep:new(self, self.exploreTunnel):addStep(self.inPlateauInstance, self.confrontTroll)
  self.stage55 = ConditionalStep:new(self, self.exploreTunnel):addStep(self.inPlateauInstance, self.fightTroll)
  self.stage60 = ConditionalStep:new(self, self.reportToDenulth):addStep(RegionRequirement:new(), self.watchFinalCutscene)
end

---@return table<integer, Step>
function DeathPlateau:loadSteps()
  return {
    [0] = self.talkToDenulth,
    [5] = self.stage5,
    [10] = self.stage10,
    [15] = self.deliverBoots,
    [30] = self.returnBoots,
    [35] = self.stage35,
    [40] = self.stage40,
    [45] = self.exploreTunnel,
    [50] = self.stage50,
    [55] = self.stage55,
    [60] = self.stage60,
  }
end

---@return Requirement[]
function DeathPlateau:getRequiredItems() return { self.pickaxe } end

---@return Requirement[]
function DeathPlateau:getRecommendedItems() return { self.combatGear } end

---@return CombatEncounter[]
function DeathPlateau:getCombatRequirements() return { CombatEncounter:new("The Map", id.NPC.DEATH_THE_MAP_FIGHT, 9) } end

---@return Section[]
function DeathPlateau:getSections()
  return {
    Section:new("Find another route", { self.talkToDenulth, self.findSabbot, self.talkToSabbot, self.leaveSabbotCave, self.visitFreda }),
    Section:new("Freda's survey", { self.deliverBoots, self.returnBoots, self.returnWithSurvey, self.giveSurvey }),
    Section:new("Explore the passage", {
      self.returnToCave,
      self.minePassage,
      self.waitForWall,
      self.enterTunnel,
      self.jumpDown,
      self.squeezeFirstGap,
      self.jumpFirstStones,
      self.returnFromWrongClimb,
      self.swingAcross,
      self.jumpSecondStones,
      self.squeezeSecondGap,
      self.climbFinalWall,
      self.exitTunnel,
      self.watchPlateauCutscene,
      self.confrontTroll,
      self.fightTroll,
    }, { self.pickaxe }, { self.combatGear }),
    Section:new("Report back", { self.reportToDenulth, self.watchFinalCutscene }),
  }
end

---@return Reward[]
function DeathPlateau:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("Reward lamp (100 XP)", 3, id.Obj.DEATH_REWARD_LAMP_MAIN),
    Reward:new("Repeatable supply deliveries for Denulth"),
  }
end

return DeathPlateau
