local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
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

---@class FightArena: QuestHelper
local FightArena = QuestHelper:new("Fight Arena", "FIGHT_ARENA")

---@return nil
function FightArena:setupZones()
  self.arena = Zone:new(wp(2583, 3152, 0), wp(2606, 3170, 0))
  self.cell = Zone:new(wp(2597, 3142, 0), wp(2601, 3144, 0))
end

---@return nil
function FightArena:setupRequirements()
  self.khazardHelmet = ItemRequirement:new("Khazard helmet", id.Obj.KHAZARD_HELMET, 1):setHighlightInInventory(true):includeWorn()
  self.khazardPlatemail = ItemRequirement:new("Khazard armour", id.Obj.KHAZARD_PLATEMAIL, 1):setHighlightInInventory(true):includeWorn()
  self.khazardHelmetEquipped = self.khazardHelmet:copy():equipped()
  self.khazardPlatemailEquipped = self.khazardPlatemail:copy():equipped()
  self.khaliBrew = ItemRequirement:new("Khali brew", id.Obj.KHALI_BREW, 1):setHighlightInInventory(true)
  self.khazardCellkeys = ItemRequirement:new("Khazard cell keys", id.Obj.KHAZARD_CELLKEYS, 1):setHighlightInInventory(true)
  self.coins5 = ItemRequirement:new("Coins", id.Obj.COINS, 5):includeMoneyPouch():setHighlightInInventory(true)
  self.guardDrinking = VarRequirement:new("ARENA_LAZY_GUARD", 1)
  self.guardAsleep = VarRequirement:new("ARENA_LAZY_GUARD", 2)
  self.combatEquipmentAndFoodMagicRangedIfYouWantToSafeSpot =
    Requirement:new("Combat equipment and food (magic/ranged if you want to safe spot)")
  self.combatEquipmentAndFood = Requirement:new("Combat equipment and food")
  self.itemReqs = { self.coins5 }
  self.itemRecs = { self.combatEquipmentAndFood }
end

---@return nil
function FightArena:setupSteps()
  self.buyKhaliBrew = NpcStep:new(
    self,
    "Buy a Khali brew from Angor in the bar west of the prison for 5 coins.",
    id.NPC.KHAZARD_BARMAN,
    wp(2567, 3140, 0),
    self.coins5
  ):addDialogStep("I'd like a Khali brew, please.")
  self.endQuest =
    NpcStep:new(self, "Return to Lady Servil to finish the quest.", { id.NPC.LADY_SERVIL, id.NPC.LADY_SERVIL_HAPPY }, wp(2567, 3201, 0))
  self.getCellKeys = NpcStep:new(
    self,
    "Use Steal-keys on the sleeping Lazy Khazard Guard in the southeast of the prison.",
    { id.NPC.FIGHT_ARENA_LAZY_MULTI_NPC, id.NPC.FIGHT_ARENA_LAZY_GUARD_OUT_COLD_KEYS },
    wp(2616, 3143, 0),
    self.khazardHelmetEquipped,
    self.khazardPlatemailEquipped
  )
  self.giveKhaliBrew = NpcStep:new(
    self,
    "Talk to the Lazy Khazard Guard in the southeast of the prison to give him the Khali brew.",
    { id.NPC.FIGHT_ARENA_LAZY_MULTI_NPC, id.NPC.FIGHT_ARENA_LAZY_GUARD_BEER },
    wp(2616, 3143, 0),
    self.khazardHelmetEquipped,
    self.khazardPlatemailEquipped,
    self.khaliBrew
  )
  self.keepTalkingToGuard = NpcStep:new(
    self,
    "Keep talking to the Lazy Khazard Guard until he passes out.",
    { id.NPC.FIGHT_ARENA_LAZY_MULTI_NPC, id.NPC.FIGHT_ARENA_LAZY_GUARD_KHALI_BREW },
    wp(2616, 3143, 0),
    self.khazardHelmetEquipped,
    self.khazardPlatemailEquipped
  )
  self.killBouncer = NpcStep:new(
    self,
    "Finish Khazard's dialogue, then kill Bouncer. You can lure it behind a skeleton to safespot it.",
    { id.NPC.ARENA_BOUNCER_MULTINPC, id.NPC.ARENA_BOUNCER },
    wp(2604, 3160, 0),
    self.combatEquipmentAndFoodMagicRangedIfYouWantToSafeSpot
  )
  self.killOgre = NpcStep:new(
    self,
    "Kill the Khazard ogre. You can lure it behind a skeleton to safespot it.",
    { id.NPC.ARENA_OGRE_MULTINPC, id.NPC.ARENA_OGRE },
    wp(2606, 3165, 0),
    self.combatEquipmentAndFoodMagicRangedIfYouWantToSafeSpot
  )
  self.killScorpion = NpcStep:new(
    self,
    "Kill the Khazard scorpion when it enters the arena. You can lure it behind a skeleton to safespot it.",
    { id.NPC.ARENA_SCORPION_MULTINPC, id.NPC.ARENA_SCORPION },
    wp(2605, 3158, 0),
    self.combatEquipmentAndFoodMagicRangedIfYouWantToSafeSpot
  )
  self.leaveArena = LocStep:new(
    self,
    "Finish Khazard's dialogue to free the Servils, then leave through the southeast door. Fighting Khazard is optional.",
    id.Loc.FIGHTARENA_DOOR2,
    wp(2606, 3152, 0)
  )
  self.openCell = LocStep:new(
    self,
    "Prepare your combat equipment and food. Open Sammy's prison door with the keys to free him, then face the Khazard ogre (level 64).",
    id.Loc.ARENA_JEREMYDOOR,
    wp(2617, 3167, 0),
    self.combatEquipmentAndFoodMagicRangedIfYouWantToSafeSpot,
    self.khazardCellkeys
  )
  self.borrowArmour = LocStep:parent(
    self,
    "Borrow the suit of Khazard armour from the armour stand in the building northeast of the arena.",
    id.Loc.FIGHT_ARENA_SUIT_OF_ARMOUR_MULTILOC,
    wp(2619, 3196, 0)
  )
  self.talkToGuard = NpcStep:new(
    self,
    "Equip the Khazard helmet and armour, then talk to the Lazy Khazard Guard in the southeast of the prison.",
    { id.NPC.FIGHT_ARENA_LAZY_MULTI_NPC, id.NPC.FIGHT_ARENA_LAZY_GUARD_BEER },
    wp(2616, 3143, 0),
    self.khazardHelmetEquipped,
    self.khazardPlatemailEquipped
  )
  self.talkToHengrad = NpcStep:new(self, "Talk to Hengrad and finish the prison conversation.", id.NPC.HENGRAD, wp(2597, 3143, 0))
  self.talkToKhazard = NpcStep:new(
    self,
    "Finish Justin's dialogue, then talk to General Khazard.",
    { id.NPC.GENERAL_KHAZARD_MULTI_ARENA, id.NPC.GENERAL_KHAZARD_MULTI_UPSTAIRS, id.NPC.GENERAL_KHAZARD },
    wp(2605, 3154, 0)
  )
  self.enterArena = LocStep:new(
    self,
    "Follow Sammy into the arena through the southeast door, then defeat the Khazard ogre.",
    id.Loc.FIGHTARENA_DOOR2,
    wp(2606, 3152, 0)
  )
  self.startQuest =
    NpcStep
      :new(self, "Talk to Lady Servil, northwest of the Fight Arena.", { id.NPC.LADY_SERVIL, id.NPC.LADY_SERVIL_CRYING }, wp(2566, 3202, 0))
      :addDialogStep("Accept Quest")
  self.infiltratePrison = ConditionalStep:new(self, self.borrowArmour)
    :addStep(Logic.AND(self.khazardHelmet, self.khazardPlatemail), self.talkToGuard)
  self.drugGuard = ConditionalStep:new(self, self.borrowArmour)
    :addStep(self.khazardCellkeys, self.openCell)
    :addStep(self.guardAsleep, self.getCellKeys)
    :addStep(self.guardDrinking, self.keepTalkingToGuard)
    :addStep(Logic.AND(Logic.AND(self.khazardHelmet, self.khazardPlatemail), self.khaliBrew), self.giveKhaliBrew)
    :addStep(Logic.AND(self.khazardHelmet, self.khazardPlatemail), self.buyKhaliBrew)
  self.freeSammy = ConditionalStep:new(self, self.getCellKeys):addStep(self.khazardCellkeys, self.openCell)
  self.fightScorpion = ConditionalStep:new(self, self.killScorpion):addStep(ZoneRequirement:new(self.cell), self.talkToHengrad)
  self.returnToServil = ConditionalStep:new(self, self.endQuest):addStep(ZoneRequirement:new(self.arena), self.leaveArena)
end

---@return table<integer, Step>
function FightArena:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.borrowArmour,
    [2] = self.infiltratePrison,
    [3] = self.drugGuard,
    [4] = self.freeSammy,
    [5] = self.freeSammy,
    [6] = self.enterArena,
    [7] = self.killOgre,
    [8] = self.talkToKhazard,
    [9] = self.fightScorpion,
    [10] = self.killBouncer,
    [11] = self.returnToServil,
    [12] = self.returnToServil,
    [13] = self.returnToServil,
    [14] = self.returnToServil,
  }
end

---@return Requirement[]
function FightArena:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function FightArena:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function FightArena:getSkillRequirements() return {} end

---@return Section[]
function FightArena:getSections()
  return {
    Section:new(
      "Start quest",
      { self.startQuest, self.borrowArmour, self.talkToGuard, self.buyKhaliBrew, self.giveKhaliBrew, self.keepTalkingToGuard },
      { self.coins5 },
      {}
    ),
    Section:new("Fight!", {
      self.getCellKeys,
      self.openCell,
      self.enterArena,
      self.killOgre,
      self.talkToKhazard,
      self.talkToHengrad,
      self.killScorpion,
      self.killBouncer,
    }, { self.combatEquipmentAndFoodMagicRangedIfYouWantToSafeSpot }, {}),
    Section:new("Finish quest", { self.leaveArena, self.endQuest }, {}, {}),
  }
end

---@return Reward[]
function FightArena:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.ATTACK, 12175),
    Reward:experience(SkillType.THIEVING, 2175),
    Reward:item("Coins", 1000, id.Obj.COINS),
  }
end

return FightArena
