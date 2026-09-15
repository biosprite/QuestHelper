local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class ASoulsBane: QuestHelper
local ASoulsBane = QuestHelper:new("A Soul's Bane", "SOULS_BANE")

---@return nil
function ASoulsBane:setupZones()
  self.rageRoom = Zone:new(wp(3010, 5217, 0), wp(3038, 5246, 0))
  self.fearRoom = Zone:new(wp(3044, 5218, 0), wp(3071, 5247, 0))
  self.confusionRoom = Zone:new(wp(3043, 5185, 0), wp(3071, 5213, 0))
  self.hopelessRoom = Zone:new(wp(3074, 5186, 0), wp(3102, 5214, 0))
  self.tolnaRoom = Zone:new(wp(2967, 5201, 1), wp(2993, 5225, 1))
  self.hopeRoom = Zone:new(wp(3010, 5185, 0), wp(3038, 5214, 0))
end

---@return nil
function ASoulsBane:setupRequirements()
  self.inCutscene = VarRequirement:new("CUTSCENE_VAR", 423, "==")
  self.angerSwordEquipped = ItemRequirement:new("Anger sword (equipped)", id.Obj.SOULBANE_ANGER_SWORDQ, 1):equipped()
  self.angerSpearEquipped = ItemRequirement:new("Anger spear (equipped)", id.Obj.SOULBANE_ANGER_SPEARQ, 1):equipped()
  self.angerMaceEquipped = ItemRequirement:new("Anger mace (equipped)", id.Obj.SOULBANE_ANGER_MACEQ, 1):equipped()
  self.angerBattleaxeEquipped = ItemRequirement:new("Anger battleaxe (equipped)", id.Obj.SOULBANE_ANGER_AXEQ, 1):equipped()
  self.angerWeapon = ItemRequirement:new(
    "Anger weapon",
    { id.Obj.SOULBANE_ANGER_SWORDQ, id.Obj.SOULBANE_ANGER_SPEARQ, id.Obj.SOULBANE_ANGER_MACEQ, id.Obj.SOULBANE_ANGER_AXEQ },
    1
  )
  self.angerWeaponEquipped = ItemRequirement:new(
    "Anger weapon (equipped)",
    { id.Obj.SOULBANE_ANGER_SWORDQ, id.Obj.SOULBANE_ANGER_SPEARQ, id.Obj.SOULBANE_ANGER_MACEQ, id.Obj.SOULBANE_ANGER_AXEQ },
    1
  )
    :equipped()
    :setHighlightInInventory(true)
  self.combatGearFood = Requirement:new("Combat gear + food")
  self.digsiteTeleport = ItemRequirement:new("Digsite Teleport", id.Obj.TELEPORTSCROLL_DIGSITE, 1)
  self.antipoisonOrEquivalent = ItemRequirement:new(
    "Antipoison (or equivalent)",
    { id.Obj._4DOSEANTIPOISON, id.Obj._3DOSEANTIPOISON, id.Obj._2DOSEANTIPOISON, id.Obj._1DOSEANTIPOISON },
    1
  )
  self.itemReqs = { self.combatGearFood }
  self.itemRecs = { self.digsiteTeleport, self.antipoisonOrEquivalent }
end

---@return nil
function ASoulsBane:setupSteps()
  self.watchCutscene = DetailedStep:new(self, "Watch the cutscene."):setVisibleWhen(self.inCutscene)
  self.talkToLauna = NpcStep:new(self, "Talk to Launa east of Varrock.", id.NPC.SOULBANE_LAUNA, wp(3307, 3454, 0))
    :addDialogStep("Yes.", "Would you like me to go down to look for your husband and son?")
  self.killUnicorn = NpcStep:new(
    self,
    "Kill angry unicorns with the anger sword until the Rage Metre fills.",
    id.NPC.SOULBANE_ANGER_UNICORN,
    wp(3027, 5232, 0),
    self.angerSwordEquipped
  )
  self.killBears = NpcStep:new(
    self,
    "Kill angry bears with the anger spear until the Rage Metre fills.",
    id.NPC.SOULBANE_ANGER_BEAR,
    wp(3027, 5232, 0),
    self.angerSpearEquipped
  )
  self.killRats = NpcStep:new(
    self,
    "Kill angry giant rats with the anger mace until the Rage Metre fills.",
    id.NPC.SOULBANE_ANGER_RAT,
    wp(3027, 5232, 0),
    self.angerMaceEquipped
  )
  self.killGoblins = NpcStep:new(
    self,
    "Kill angry goblins with the anger battleaxe until the Rage Metre fills.",
    id.NPC.SOULBANE_ANGER_GOBLIN,
    wp(3027, 5232, 0),
    self.angerBattleaxeEquipped
  )
  self.killAnimals = DetailedStep:new(
    self,
    "Equip the anger weapon from your backpack, then attack the matching angry creatures.",
    wp(3027, 5232, 0),
    self.angerWeaponEquipped
  ):hideArrow()
  self.takeWeapon = LocStep
    :new(
      self,
      "Take a weapon from the weapon rack. Kill the angry monsters with the appropriate weapon: Sword - Unicorn Spear - Bear Mace - Rat Battleaxe - Goblin",
      { id.Loc.SOULBANE_RACK_MULTI, id.Loc.SOULBANE_RACK_ALL },
      wp(3012, 5243, 0)
    )
    :addCoords({ wp(3012, 5243, 0) })
  self.enterRift = LocStep:new(
    self,
    "Enter the rift.",
    { id.Loc.SOULBANE_FALLOFF2_ROPE_MULTI, id.Loc.SOULBANE_FALLOFF2_ROPE },
    wp(3310, 3452, 0),
    self.combatGearFood
  ):addCoords({ wp(3310, 3452, 0) })
  self.firstRoomSteps = ConditionalStep:new(self, self.enterRift)
    :addStep(self.inCutscene, self.watchCutscene)
    :addStep(Logic.AND(ZoneRequirement:new(self.rageRoom), self.angerSwordEquipped), self.killUnicorn)
    :addStep(Logic.AND(ZoneRequirement:new(self.rageRoom), self.angerSpearEquipped), self.killBears)
    :addStep(Logic.AND(ZoneRequirement:new(self.rageRoom), self.angerMaceEquipped), self.killRats)
    :addStep(Logic.AND(ZoneRequirement:new(self.rageRoom), self.angerBattleaxeEquipped), self.killGoblins)
    :addStep(Logic.AND(ZoneRequirement:new(self.rageRoom), self.angerWeapon), self.killAnimals)
    :addStep(ZoneRequirement:new(self.rageRoom), self.takeWeapon)
  self.killReaper = NpcStep:new(self, "Kill the Fear Reaper.", id.NPC.SOULBANE_FEAR_REAPER, wp(3058, 5230, 0))
  self.lookInsideHoles = LocStep:new(
    self,
    "Look inside the Dark Holes to cause fear reapers to appear. Kill 5 of them. You cannot search the same hole over and over again.",
    {
      id.Loc.SOUL_BANE_FWALL_VOID6,
      id.Loc.SOUL_BANE_FWALL_VOID,
      id.Loc.SOUL_BANE_FWALL_VOID2,
      id.Loc.SOUL_BANE_FWALL_VOID3,
      id.Loc.SOUL_BANE_FWALL_VOID4,
      id.Loc.SOUL_BANE_FWALL_VOID5,
    },
    wp(3046, 5240, 0)
  )
  self.leaveAngerRoom = LocStep:new(self, "Go to the next room.", id.Loc.SOUL_BANE_AWALL_VOID_EXIT, wp(3038, 5228, 0))
    :addCoords({ wp(3038, 5228, 0) })
  self.secondRoomSteps = ConditionalStep:new(self, self.enterRift)
    :addStep(self.inCutscene, self.watchCutscene)
    :addStep(Logic.AND(ZoneRequirement:new(self.fearRoom), VarRequirement:new("SOULBANE_FEAR_MONSPRES", 1, "==")), self.killReaper)
    :addStep(Logic.AND(ZoneRequirement:new(self.fearRoom)), self.lookInsideHoles)
    :addStep(ZoneRequirement:new(self.rageRoom), self.leaveAngerRoom)
  self.killRealConfusionBeast = NpcStep:new(
    self,
    "Attack the confusion beasts until you find one which takes damage, and kill it. The others will take 8 hits to die.",
    {
      id.NPC.SOULBANE_CONFU_CREEPER,
      id.NPC.SOULBANE_CONFU_CREEPER_FAKE1,
      id.NPC.SOULBANE_CONFU_CREEPER_FAKE2,
      id.NPC.SOULBANE_CONFU_CREEPER_FAKE3,
      id.NPC.SOULBANE_CONFU_CREEPER_FAKE4,
    },
    wp(3055, 5199, 0)
  )
  self.leaveFearRoom = LocStep:new(
    self,
    "Continue to the next room.",
    { id.Loc.SOULBANE_FWALL_EXIT_MULTI, id.Loc.SOUL_BANE_FWALL_EXIT_CLOSED, id.Loc.SOUL_BANE_FWALL_EXIT },
    wp(3046, 5235, 0)
  ):addCoords({ wp(3046, 5235, 0) })
  self.thirdRoomSteps = ConditionalStep:new(self, self.enterRift)
    :addStep(self.inCutscene, self.watchCutscene)
    :addStep(ZoneRequirement:new(self.confusionRoom), self.killRealConfusionBeast)
    :addStep(ZoneRequirement:new(self.fearRoom), self.leaveFearRoom)
  self.killHopelessCreatures = NpcStep:new(
    self,
    "Kill each hopeless creature 3 times.",
    { id.NPC.SOULBANE_HOPE_MONST3, id.NPC.SOULBANE_HOPE_MONST2, id.NPC.SOULBANE_HOPE_MONST1, id.NPC.SOULBANE_LESS_BEAST3 },
    wp(3087, 5198, 0)
  )
  self.leaveConfusionRoom = LocStep:new(
    self,
    "Leave the room through the confusing door.",
    { id.Loc.SOULBANE_DOOR_MULTI6, id.Loc.SOUL_BANE_CON_DOOR6_CLOSED, id.Loc.SOUL_BANE_CON_DOOR6_OPEN1 },
    wp(3051, 5200, 0)
  ):addCoords({ wp(3051, 5200, 0) })
  self.fourthRoomSteps = ConditionalStep:new(self, self.enterRift)
    :addStep(self.inCutscene, self.watchCutscene)
    :addStep(ZoneRequirement:new(self.hopelessRoom), self.killHopelessCreatures)
    :addStep(ZoneRequirement:new(self.confusionRoom), self.leaveConfusionRoom)
  self.killHeads = NpcStep:new(
    self,
    "Kill all three of Tolna's heads.",
    { id.NPC.SOULBANE_FINAL_TOLNA1, id.NPC.SOULBANE_FINAL_TOLNA2, id.NPC.SOULBANE_FINAL_TOLNA3 },
    wp(2984, 5212, 1)
  )
  self.leaveHopelessRoom = LocStep:new(self, "Continue through the exit of the room.", id.Loc.SOUL_BANE_HWALL_VOID_EXIT, wp(3020, 5188, 0))
    :addCoords({ wp(3020, 5188, 0) })
  self.tolnaRoomSteps = ConditionalStep:new(self, self.enterRift)
    :addStep(self.inCutscene, self.watchCutscene)
    :addStep(ZoneRequirement:new(self.tolnaRoom), self.killHeads)
    :addStep(ZoneRequirement:new(self.hopeRoom), self.leaveHopelessRoom)
  self.talkToTolna = NpcStep:new(self, "Talk to Tolna.", id.NPC.SOULBANE_TOLNA, wp(2984, 5212, 1))
  self.tolnaSaveSteps = ConditionalStep:new(self, self.enterRift)
    :addStep(self.inCutscene, self.watchCutscene)
    :addStep(ZoneRequirement:new(self.tolnaRoom), self.talkToTolna)
  self.talkToTolnaAgain = NpcStep:new(self, "Talk to Tolna outside the rift.", id.NPC.SOULBANE_TOLNA_TOP, wp(3307, 3454, 0))
  self.killAnimals:addSubSteps(self.killBears, self.killGoblins, self.killRats, self.killUnicorn)
  self.lookInsideHoles:addSubSteps(self.killReaper)
  self.enterRift:addTileMarkers(wp(3310, 3452, 0))
end

---@return table<integer, Step>
function ASoulsBane:loadSteps()
  return {
    [0] = self.talkToLauna,
    [1] = self.firstRoomSteps,
    [2] = self.firstRoomSteps,
    [3] = self.secondRoomSteps,
    [4] = self.secondRoomSteps,
    [5] = self.thirdRoomSteps,
    [6] = self.thirdRoomSteps,
    [7] = self.fourthRoomSteps,
    [8] = self.fourthRoomSteps,
    [9] = self.tolnaRoomSteps,
    [10] = self.tolnaRoomSteps,
    [11] = self.tolnaSaveSteps,
    [12] = self.talkToTolnaAgain,
  }
end

---@return Requirement[]
function ASoulsBane:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function ASoulsBane:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function ASoulsBane:getSkillRequirements() return {} end

---@return Section[]
function ASoulsBane:getSections()
  return {
    Section:new("Starting off", { self.talkToLauna, self.enterRift, self.watchCutscene }, { self.combatGearFood }, {}),
    Section:new("Anger room", { self.takeWeapon, self.killAnimals, self.leaveAngerRoom }, { self.combatGearFood }, {}),
    Section:new("Fear room", { self.lookInsideHoles, self.leaveFearRoom }, { self.combatGearFood }, {}),
    Section:new("Confusion room", { self.killRealConfusionBeast, self.leaveConfusionRoom }, { self.combatGearFood }, {}),
    Section:new("Hopelessness room", { self.killHopelessCreatures, self.leaveHopelessRoom }, { self.combatGearFood }, {}),
    Section:new("Save Tolna", { self.killHeads, self.talkToTolna, self.talkToTolnaAgain }, { self.combatGearFood }, {}),
  }
end

---@return Reward[]
function ASoulsBane:getRewards()
  return {
    Reward.questPoints(1),
    Reward.experience(SkillType.DEFENCE, 500),
    Reward.experience(SkillType.CONSTITUTION, 500),
    Reward.item("Coins", 500, id.Obj.COINS),
    Reward.unlock("Access to the Dungeon of Tolna"),
  }
end

return ASoulsBane
