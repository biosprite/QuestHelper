local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local SkillRequirement = require("src/requirements/skill")

---@class DealingWithScabaras: QuestHelper
local DealingWithScabaras = QuestHelper:new("Dealing with Scabaras", "DEALING_WITH_SCABARAS")

function DealingWithScabaras:setupRequirements()
  self.healingReq = ItemRequirement:new("Equipment and high-healing food")
  self.dungReq = ItemRequirement:new("Ugthanki dung", id.Obj.FEUD_CAMEL_POOH_BUCKET)
  self.goldenArtefactsReq = ItemRequirement:new(
    "Gold artefacts from Pyramid Plunder (unnoted)",
    { id.Obj.NTK_SEAL_GOLD, id.Obj.NTK_SCARAB_GOLD, id.Obj.NTK_STATUETTE_GOLD },
    10
  )
  self.pyramidTopReq = ItemRequirement:new("Pyramid top from the agility pyramid", id.Obj.AGILITY_PYRAMID_GOLD_PYRAMID)
  self.bronzeGearReq = ItemRequirement:new("Up to 36 bronze gear or bronze bars (randomized per player, see later)")

  self.itemReqs = { self.healingReq, self.dungReq, self.goldenArtefactsReq, self.pyramidTopReq, self.bronzeGearReq }
end

function DealingWithScabaras:loadSteps()
  local steps = {}
  local cookCoord = Coords.worldPoint(3209, 3215)
  local cookId = id.NPC.COOK

  local start = NpcStep:new(self, "Speak with the cook in the Lumbridge kitchen.", cookId, cookCoord):addDialogStep("What's wrong?")
  steps[0] = start

  local finish = NpcStep:new(self, "Hand in the ingredients to the cook.", id.NPC.COW)
    :addItemRequirements(self.itemReqs)
    :addSafeTiles(CoordGrid.new(0, 50, 50, 27, 42))
  steps[1] = finish

  return steps
end

function DealingWithScabaras:getRequiredItems() return self.itemReqs end

function DealingWithScabaras:getSkillRequirements()
  return {
    SkillRequirement:new(SkillType.AGILITY, 50),
    SkillRequirement:new(SkillType.FIREMAKING, 21),
    SkillRequirement:new(SkillType.STRENGTH, 60),
    SkillRequirement:new(SkillType.THIEVING, 60),
  }
end

function DealingWithScabaras:getRecommendedItems()
  return {
    ItemRequirement:new("Rope (agility shortcut)", id.Obj.ROPE),
    ItemRequirement:new("Desert Amulet 2 (teleports to Nardah)", id.Obj.ATDES_AMULET_MED),
    ItemRequirement:new("Salve amulet (e)", id.Obj.LOTR_CRYSTALSHARD_NECKLACE_UPGRADE),
    ItemRequirement:category("Logs lightable at your firemaking level minus 20", id.Category.LOGS, 6),
    ItemRequirement:new("Antipoison or super antipoison"),
    ItemRequirement:new("Summer pie or agility poition, for low agility levels"),
    ItemRequirement:category("Prayer potions", id.Category.SETS_POTION_PRAYER),
    ItemRequirement:new("Keris (when melee)", id.Obj.CONTACT_KERIS),
  }
end

function DealingWithScabaras:getCombatRequirements()
  return {
    Combat:new("High Priest of Scabaras", id.NPC.SCAB_HP, 179),
    Combat:new("Giant scarab, possibly many times", id.NPC.SCAB_SCARAB_BOSS, 92),
    Combat:new("Locust lancers", id.NPC.SCAB_LOCUST_LANCE, 77),
    Combat:new("Locust rangers", id.NPC.SCAB_LOCUST_BOW, 77),
    Combat:new("Scabaras lancers", id.NPC.SCAB_INSECTOID_LANCER, 77),
    Combat:new("Scabaras rangers", id.NPC.SCAB_INSECTOID_ARCHER, 77),
    Combat:new("Mummies", { id.NPC.SCAB_MUMMY_2, id.NPC.SCAB_MUMMY_5, id.NPC.SCAB_MUMMY_3, id.NPC.SCAB_MUMMY_4 }, 74),
    Combat:new(
      "Skeletons",
      { id.NPC.SCAB_SKELETON_1, id.NPC.SCAB_SKELETON_2, id.NPC.SCAB_SKELETON_3, id.NPC.SCAB_SKELETON_4, id.NPC.SCAB_SKELETON_5 },
      70
    ),
    Combat:new("Dried zombies", { id.NPC.SCAB_ZOMBIE, id.NPC.SCAB_ZOMBIE_2, id.NPC.SCAB_ZOMBIE_3 }, 67),
  }
end

return DealingWithScabaras
