local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class TrollStronghold: QuestHelper
local TrollStronghold = QuestHelper:new("Troll Stronghold", "TROLL_STRONGHOLD")

---@return nil
function TrollStronghold:setupZones()
  self.prison = Zone:new(wp(2822, 10049, 0), wp(2859, 10110, 0))
  self.prisonStairsRoom = Zone:new(wp(2848, 10104, 1), wp(2857, 10110, 1))
  self.strongholdFloor1 = Zone:new(wp(2820, 10048, 1), wp(2862, 10110, 1))
  self.strongholdFloor2 = Zone:new(wp(2820, 10048, 2), wp(2862, 10110, 2))
  self.trollheimArea = Zone:new(wp(2818, 3651, 0), wp(2934, 3773, 0))
  self.arenaCave = Zone:new(wp(2904, 10017, 0), wp(2927, 10037, 0))
  self.northArena = Zone:new(wp(2904, 3619, 0), wp(2934, 3650, 0))
  self.arena = Zone:new(wp(2913, 3598, 0), wp(2934, 3618, 0))
  self.arenaEntrance = Zone:new(wp(2901, 3598, 0), wp(2912, 3618, 0))
  self.trollPath = Zone:new(wp(2835, 3607, 0), wp(2912, 3623, 0))
  self.westernPath = Zone:new(wp(2835, 3624, 0), wp(2858, 3628, 0))
  self.westernPass = Zone:new(wp(2818, 3627, 0), wp(2834, 3640, 0))
  self.fremennikApproach = Zone:new(wp(2587, 3584, 0), wp(2817, 3860, 0))
  self.plateauExit = Zone:new(wp(2822, 3607, 0), wp(2859, 3620, 0))
  self.plateauExit2 = Zone:new(wp(2818, 3578, 0), wp(2825, 3606, 0))
  self.plateauExit3 = Zone:new(wp(2826, 3599, 0), wp(2828, 3606, 0))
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
end

---@return nil
function TrollStronghold:setupRequirements()
  self.cellKey1 = ItemRequirement:new("Cell key 1", id.Obj.TROLL_KEY_GODRIC, 1)
  self.cellKey2 = ItemRequirement:new("Cell key 2", id.Obj.TROLL_KEY_EADGAR, 1)
  self.prisonKey = ItemRequirement:new("Prison key", id.Obj.TROLL_KEY_PRISON, 1)
  self.climbingBoots = ItemRequirement:new("Climbing boots", { id.Obj.DEATH_CLIMBINGBOOTS_QUEST, id.Obj.DEATH_CLIMBINGBOOTS }):includeWorn()
    :setTooltip("Climbing boots or rock climbing boots both work. Freda sells standard climbing boots for 12 coins.")
  self.climbingBootsEquipped = self.climbingBoots:copy():equipped()
  self.coins12 = ItemRequirement:new("Coins", id.Obj.COINS, 12):includeMoneyPouch()
  self.climbingBootsOr12Coins = Logic.OR(
    "Climbing boots or 12 coins",
    self.climbingBoots,
    self.coins12
  )
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
    :setTooltip("Magic or Ranged gear is useful for safespotting Dad and the Troll Generals.")
  self.foodPrayerPotions = Requirement:new("Food + prayer potions")
  self.fremennikLodestone = VarRequirement:new("THAS_ACTIVE_FREMENNIK", 1, "==")
  self.inSabbotCave = ZoneRequirement:new(self.sabbotCave)
  self.onWrongLedge = ZoneRequirement:new(self.f1WrongAreaReturnBack)
  self.itemReqs = { self.climbingBootsOr12Coins, self.combatGear }
  self.itemRecs = { self.foodPrayerPotions }
end

---@return nil
function TrollStronghold:setupSteps()
  self.talkToDenulth =
    NpcStep:new(self, "Talk to Commander Denulth at the Burthorpe training ground.", id.NPC.DEATH_IG_COMMANDER, wp(2918, 3561, 0))
      :addDialogStep("How goes your fight with the trolls?", "Is there anything I can do to help?", "I'll get Godric back!")
  self.goToDunstan =
    NpcStep:new(self, "Return to Dunstan in Burthorpe to finish the quest.", id.NPC.DEATH_SMITHY, wp(2926, 3551, 0))
  self.freeGodric = LocStep:new(self, "Unlock Godric's cell.", id.Loc.TROLL_CELLDOOR_GODRIC, wp(2832, 10078, 0), self.cellKey1)
    :addCoords({ wp(2832, 10078, 0) })
  self.pickupKey1 = ObjStep:new(self, "Pickup the key.", id.Obj.TROLL_KEY_GODRIC, wp(2833, 10079, 0), self.cellKey1)
  self.getTwigKey = NpcStep:new(
    self,
    "Pickpocket Twig for his cell key. If he catches you, defeat him and pick up the key.",
    { id.NPC.TROLL_PRISON_GUARD1, id.NPC.TROLL_PRISON_GUARD1_AWAKE },
    wp(2832, 10079, 0)
  )
  self.freeEadgar = LocStep:new(self, "Unlock Eadgar's cell.", id.Loc.TROLL_CELLDOOR_EADGAR, wp(2832, 10082, 0), self.cellKey2)
    :addCoords({ wp(2832, 10082, 0) })
  self.pickupKey2 = ObjStep:new(self, "Pickup the key.", id.Obj.TROLL_KEY_EADGAR, wp(2833, 10083, 0), self.cellKey2)
  self.getBerryKey = NpcStep:new(
    self,
    "Pickpocket Berry for his cell key. If he catches you, defeat him and pick up the key.",
    { id.NPC.TROLL_PRISON_GUARD2, id.NPC.TROLL_PRISON_GUARD2_AWAKE },
    wp(2832, 10083, 0)
  )
  self.goDownToPrison = LocStep:new(self, "Climb down the stairs to the prison.", id.Loc.TROLL_STRONGHOLD_STAIRSTOP, wp(2852, 10106, 1))
    :addCoords({ wp(2852, 10106, 1) })
  self.goThroughPrisonDoor = LocStep:new(self, "Enter the prison door.", id.Loc.TROLL_STRONGHOLD_PRISON_DOOR_CLOSED, wp(2848, 10107, 1))
    :addCoords({ wp(2848, 10107, 1) })
  self.goDownInStronghold = LocStep:new(self, "Climb down the north staircase.", id.Loc.TROLL_STRONGHOLD_STAIRSTOP, wp(2842, 10108, 2))
    :addCoords({ wp(2842, 10108, 2) })
  self.enterTheStrongholdPart11 = ObjStep:new(self, "Pick up the prison key.", id.Obj.TROLL_KEY_PRISON, wp(2830, 10086, 2), self.prisonKey)
  self.killGeneral =
    NpcStep:new(self, "Enter the west rooms and kill any of the Troll Generals for a prison key.", id.NPC.TROLL_GENERAL, wp(2830, 10086, 2))
      :addRequirements(self.combatGear)
  self.enterTheStrongholdPart13 = LocStep:new(self, "Go back up the stairs.", id.Loc.TROLL_STRONGHOLD_STAIRS, wp(2843, 10109, 1))
    :addCoords({ wp(2843, 10109, 1) })
  self.enterStronghold = LocStep
    :new(
      self,
      "Follow the path around Trollheim until you reach the Stronghold's entrance. Be wary of thrower trolls on the path, you'll want to use Protect from Ranged.",
      id.Loc.TROLLHEIM_MOUNTAIN_CAVE_ENTRANCE_4X4_1A,
      wp(2847, 3688, 0)
    )
    :addCoords({ wp(2847, 3688, 0) })
  self.leaveArenaCavern = LocStep:new(self, "Leave through the cave's north exit.", id.Loc.TROLL_PASS_EXIT, wp(2906, 10036, 0))
    :addCoords({ wp(2906, 10036, 0) })
  self.enterArenaCavern = LocStep:new(
    self,
    "Enter the cave north of the arena.",
    id.Loc.TROLLHEIM_MOUNTAIN_CAVE_ENTRANCE_4X4_1A,
    wp(2910, 3637, 0)
  ):addCoords({ wp(2910, 3637, 0) })
  self.leaveArena = LocStep:new(
    self,
    "Leave through the northern gate and continue to the cave.",
    { id.Loc.TROLLHEIM_TROLLGATE_LEFT, id.Loc.TROLLHEIM_TROLLGATE_RIGHT },
    wp(2927, 3619, 0)
  ):addCoords({ wp(2927, 3619, 0), wp(2928, 3619, 0) }):addDialogStep("I'll be going now.")
  self.fightDad = NpcStep:new(
    self,
    "Fight Dad until he gives up. You can safe spot him from the gate you entered through.",
    id.NPC.TROLL_CHAMPION,
    wp(2916, 3608, 0),
    self.combatGear
  ):addDialogStep("I accept your challenge!")
  self.enterArena = LocStep:new(
    self,
    "Open the western gate to enter Dad's arena.",
    { id.Loc.TROLLHEIM_TROLLGATE_LEFT, id.Loc.TROLLHEIM_TROLLGATE_RIGHT },
    wp(2912, 3609, 0)
  ):addCoords({ wp(2912, 3609, 0), wp(2912, 3610, 0) })
  self.climbOverRocks = LocStep:new(
    self,
    "Follow the path east and climb the rocks beside Dad's arena.",
    id.Loc.TROLL_CLIMBINGROCKS_LOW,
    wp(2900, 3608, 0),
    self.climbingBootsEquipped
  ):addCoords({ wp(2900, 3608, 0) })
  self.climbFremennikRocks = LocStep:new(
    self,
    "Head southeast from the Fremennik Province lodestone and climb the rocks into Troll Country.",
    id.Loc.TROLL_CLIMBINGROCKS,
    wp(2817, 3630, 0),
    self.climbingBootsEquipped
  ):addCoords({ wp(2817, 3630, 0) })
  self.climbWesternPass = LocStep:new(
    self,
    "Climb the rocks to the southeast, then follow the path east towards Dad's arena.",
    id.Loc.TROLL_CLIMBINGROCKS_LOW,
    wp(2834, 3626, 0),
    self.climbingBootsEquipped
  ):addCoords({ wp(2834, 3626, 0) })
  self.climbFromPlateau = LocStep:new(
    self,
    "Climb the rocks west of the tunnel exit, then follow the path east towards Dad's arena.",
    id.Loc.TROLL_CLIMBINGROCKS,
    wp(2846, 3620, 0),
    self.climbingBootsEquipped
  ):addCoords({ wp(2846, 3620, 0) })
  self.teleportToFremennik = DetailedStep:new(
    self,
    "Teleport to the Fremennik Province lodestone, then head southeast to enter Troll Country.",
    wp(2711, 3677, 0),
    self.climbingBoots
  )
  self.buyClimbingBoots = NpcStep:new(
    self,
    "Buy standard climbing boots from Freda in her house west of Sabbot's cave for 12 coins.",
    id.NPC.DEATH_FREDA,
    wp(2820, 3557, 0),
    self.coins12
  ):addDialogStep("Can I buy some Climbing boots?", "Buy standard boots for 12gp.")
  self.getCoinsOrBoots = DetailedStep:new(
    self,
    "Get some climbing boots or 12 coins, and prepare for fighting Dad and the Troll General. Both can be safe spotted by ranged/mage.",
    wp(2820, 3557, 0),
    self.climbingBootsOr12Coins
  )
  self.enterSabbotCave = LocStep:new(
    self,
    "Enter Sabbot's cave northwest of Burthorpe and follow the route you found during Death Plateau.",
    id.Loc.TROLLHEIM_MOUNTAIN_CAVE_ENTRANCE_4X4_1A,
    wp(2857, 3578, 0)
  ):addCoords({ wp(2857, 3578, 0) })
  self.leaveSabbotForBoots = LocStep:new(
    self,
    "Leave Sabbot's cave and buy climbing boots from Freda to the west before continuing.",
    id.Loc.DEATH_DWARF_SURFACE_EXIT,
    wp(2268, 4750, 0)
  ):addCoords({ wp(2268, 4750, 0) })
  self.enterTunnel = LocStep:new(
    self,
    "Enter the opening in the west wall of Sabbot's cave.",
    { id.Loc.DEATH_ROCK_WALL_MULTI, id.Loc.DEATH_ROCK_WALL_GAP },
    wp(2265, 4758, 0)
  ):addCoords({ wp(2265, 4758, 0) })
  self.jumpDown = LocStep:new(
    self,
    "Jump down from the entrance ledge.",
    id.Loc.DEATH_LOW_AGILITY_MOUNTAIN_CLIMBING_WALL_ICON,
    wp(3406, 4281, 2)
  ):addCoords({ wp(3406, 4281, 2) })
  self.squeezeFirstGap = LocStep:new(
    self,
    "Squeeze through the gap to the east.",
    id.Loc.DEATH_AGILITY_CAVE_WALL_GAP_LEFT_ICON,
    wp(3421, 4280, 1)
  ):addCoords({ wp(3421, 4280, 1) })
  self.jumpFirstStones = LocStep:new(
    self,
    "Jump south across the stepping stones.",
    id.Loc.DEATH_AGILITY_CAVE_PILLAR_STEPING_STONES_RIGHT_ICON,
    wp(3434, 4276, 1)
  ):addCoords({ wp(3434, 4276, 1) })
  self.returnFromWrongClimb = LocStep:new(
    self,
    "Jump back down to the tunnel, then continue south to the rope swing.",
    id.Loc.DEATH_LOW_AGILITY_MOUNTAIN_CLIMBING_WALL_ICON,
    wp(3439, 4270, 2)
  ):addCoords({ wp(3439, 4270, 2) }):setVisibleWhen(self.onWrongLedge)
  self.swingAcross = LocStep:new(
    self,
    "Continue south and swing across the gap using the rope.",
    id.Loc.QUEST_DEATH_ROPE_SWING,
    wp(3432, 4261, 1)
  ):addCoords({ wp(3432, 4261, 1) })
  self.jumpSecondStones = LocStep:new(
    self,
    "Jump west across the stepping stones.",
    id.Loc.DEATH_AGILITY_CAVE_PILLAR_STEPING_STONES_LEFT_ICON,
    wp(3421, 4260, 1)
  ):addCoords({ wp(3421, 4260, 1) })
  self.squeezeSecondGap = LocStep:new(
    self,
    "Squeeze through the gap to the south.",
    id.Loc.DEATH_AGILITY_CAVE_WALL_GAP_LEFT_ICON,
    wp(3417, 4253, 1)
  ):addCoords({ wp(3417, 4253, 1) })
  self.climbFinalWall = LocStep:new(
    self,
    "Cross the chamber and climb the marked wall to the east.",
    id.Loc.DEATH_AGILITY_CLIMBING_WALL,
    wp(3422, 4237, 1)
  ):addCoords({ wp(3422, 4237, 1) })
  self.exitTunnel = LocStep:new(self, "Leave through the cave exit to the east.", id.Loc.DEATH_CAVE_EXIT, wp(3436, 4239, 2))
    :addCoords({ wp(3436, 4239, 2) })
  self.travelToTrollCountry = ConditionalStep:new(self, self.enterSabbotCave):addStep(self.fremennikLodestone, self.teleportToFremennik)
  self.enterTheStronghold = ConditionalStep:new(self, self.getCoinsOrBoots)
    :addStep(Logic.AND(VarRequirement:new("TROLL_FREED_EADGAR", 1, "=="), VarRequirement:new("TROLL_QUEST", 40, "==")), self.goToDunstan)
    :addStep(Logic.AND(ZoneRequirement:new(self.prison), VarRequirement:new("TROLL_FREED_EADGAR", 1, "=="), self.cellKey1), self.freeGodric)
    :addStep(
      Logic.AND(
        ZoneRequirement:new(self.prison),
        VarRequirement:new("TROLL_FREED_EADGAR", 1, "=="),
        GroundItemRequirement:new({ id.Obj.TROLL_KEY_GODRIC })
      ),
      self.pickupKey1
    )
    :addStep(Logic.AND(ZoneRequirement:new(self.prison), VarRequirement:new("TROLL_FREED_EADGAR", 1, "==")), self.getTwigKey)
    :addStep(Logic.AND(ZoneRequirement:new(self.prison), self.cellKey2), self.freeEadgar)
    :addStep(Logic.AND(ZoneRequirement:new(self.prison), GroundItemRequirement:new({ id.Obj.TROLL_KEY_EADGAR })), self.pickupKey2)
    :addStep(ZoneRequirement:new(self.prison), self.getBerryKey)
    :addStep(ZoneRequirement:new(self.prisonStairsRoom), self.goDownToPrison)
    :addStep(
      Logic.AND(VarRequirement:new("TROLL_QUEST", 30, ">="), ZoneRequirement:new(self.strongholdFloor1)),
      self.goDownToPrison
    )
    :addStep(
      Logic.AND(Logic.OR(VarRequirement:new("TROLL_QUEST", 30, ">="), self.prisonKey), ZoneRequirement:new(self.strongholdFloor1)),
      self.goThroughPrisonDoor
    )
    :addStep(
      Logic.AND(Logic.OR(VarRequirement:new("TROLL_QUEST", 30, ">="), self.prisonKey), ZoneRequirement:new(self.strongholdFloor2)),
      self.goDownInStronghold
    )
    :addStep(GroundItemRequirement:new({ id.Obj.TROLL_KEY_PRISON }), self.enterTheStrongholdPart11)
    :addStep(ZoneRequirement:new(self.strongholdFloor2), self.killGeneral)
    :addStep(ZoneRequirement:new(self.strongholdFloor1), self.enterTheStrongholdPart13)
    :addStep(ZoneRequirement:new(self.trollheimArea), self.enterStronghold)
    :addStep(ZoneRequirement:new(self.arenaCave), self.leaveArenaCavern)
    :addStep(Logic.AND(ZoneRequirement:new(self.northArena), VarRequirement:new("TROLL_QUEST", 20, ">=")), self.enterArenaCavern)
    :addStep(Logic.AND(ZoneRequirement:new(self.arena), VarRequirement:new("TROLL_QUEST", 20, ">=")), self.leaveArena)
    :addStep(ZoneRequirement:new(self.arena), self.fightDad)
    :addStep(ZoneRequirement:new(self.arenaEntrance), self.enterArena)
    :addStep(ZoneRequirement:new({ self.plateauExit, self.plateauExit2, self.plateauExit3 }), self.climbFromPlateau)
    :addStep(ZoneRequirement:new({ self.trollPath, self.westernPath }), self.climbOverRocks)
    :addStep(ZoneRequirement:new(self.westernPass), self.climbWesternPass)
    :addStep(ZoneRequirement:new(self.fremennikApproach), self.climbFremennikRocks)
    :addStep(Logic.AND(self.inSabbotCave, Logic.NOR(self.climbingBoots)), self.leaveSabbotForBoots)
    :addStep(self.inSabbotCave, self.enterTunnel)
    :addStep(ZoneRequirement:new(self.caveEntranceLanding), self.jumpDown)
    :addStep(ZoneRequirement:new(self.f0caveArea1), self.squeezeFirstGap)
    :addStep(ZoneRequirement:new(self.f0Area2), self.jumpFirstStones)
    :addStep(ZoneRequirement:new(self.f0Area3), self.swingAcross)
    :addStep(self.onWrongLedge, self.returnFromWrongClimb)
    :addStep(ZoneRequirement:new(self.f0Area4), self.jumpSecondStones)
    :addStep(ZoneRequirement:new(self.f0Area5), self.squeezeSecondGap)
    :addStep(ZoneRequirement:new(self.f0Area6), self.climbFinalWall)
    :addStep(ZoneRequirement:new(self.f1FinalArea), self.exitTunnel)
    :addStep(self.climbingBoots, self.travelToTrollCountry)
    :addStep(self.coins12, self.buyClimbingBoots)
  self.getTwigKey:addSubSteps(self.pickupKey1)
  self.getBerryKey:addSubSteps(self.pickupKey2)
  self.enterSabbotCave:addSubSteps(self.leaveSabbotForBoots)
end

---@return table<integer, Step>
function TrollStronghold:loadSteps()
  return {
    [0] = self.talkToDenulth,
    [10] = self.enterTheStronghold,
    [20] = self.enterTheStronghold,
    [30] = self.enterTheStronghold,
    [40] = self.enterTheStronghold,
  }
end

---@return Requirement[]
function TrollStronghold:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function TrollStronghold:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function TrollStronghold:getSkillRequirements()
  return { SkillRequirement:new(SkillType.AGILITY, 15, true, "15 Agility"), SkillRequirement:new(SkillType.THIEVING, 30, false, "30 Thieving") }
end

---@return Section[]
function TrollStronghold:getSections()
  return {
    Section:new("Starting off", { self.talkToDenulth }, {}, {}),
    Section:new("Prepare for the journey", { self.getCoinsOrBoots, self.buyClimbingBoots }, { self.climbingBootsOr12Coins, self.combatGear }, self.itemRecs),
    Section:new("Death Plateau cave route", {
      self.enterSabbotCave,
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
      self.climbFromPlateau,
    }, { self.climbingBoots }),
    Section:new("Fremennik lodestone route", { self.teleportToFremennik, self.climbFremennikRocks, self.climbWesternPass }, { self.climbingBoots }),
    Section:new("Reach the Stronghold", {
      self.climbOverRocks,
      self.enterArena,
      self.fightDad,
      self.leaveArena,
      self.enterArenaCavern,
      self.leaveArenaCavern,
      self.enterStronghold,
      self.pickupKey1,
      self.pickupKey2,
      self.enterTheStrongholdPart11,
      self.enterTheStrongholdPart13,
    }, { self.climbingBootsOr12Coins, self.combatGear, self.foodPrayerPotions }, {}),
    Section:new("Free the prisoners", {
      self.killGeneral,
      self.goDownInStronghold,
      self.goThroughPrisonDoor,
      self.goDownToPrison,
      self.getBerryKey,
      self.freeEadgar,
      self.getTwigKey,
      self.freeGodric,
    }, { self.combatGear }, {}),
    Section:new("Finish off", { self.goToDunstan }, {}, {}),
  }
end

---@return Reward[]
function TrollStronghold:getRewards()
  return {
    Reward.questPoints(1),
    Reward.item("Law Talisman", 1, id.Obj.LAW_TALISMAN),
    Reward.unlock("Ability to make Law Runes"),
    Reward.unlock("Access to Trollheim and the Troll Stronghold"),
    Reward.unlock("Access to the God Wars Dungeon"),
  }
end

return TrollStronghold
