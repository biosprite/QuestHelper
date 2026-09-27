local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class LostCity: QuestHelper
local LostCity = QuestHelper:new("Lost City", "LOST_CITY")

---@return nil
function LostCity:setupZones()
  self.entranaDungeon = Zone:new(wp(2817, 9722, 0), wp(2879, 9784, 0))
  self.entrana0 = Zone:new(wp(2798, 3327, 0), wp(2878, 3394, 0))
  self.entrana1 = Zone:new(wp(2798, 3327, 1), wp(2878, 3394, 1))
end

---@return nil
function LostCity:setupRequirements()
  self.hatchet = ItemRequirement:new("Hatchet", { id.Obj.BRONZE_AXE, id.Obj.IRON_AXE }, 1)
    :includeWorn()
    :includeToolBelt("TOOLBELT_HATCHET")
    :setTooltip("Your tool-belt hatchet works for chopping the quest trees; it does not need to be removed.")
  self.combatGear = Requirement:new("Combat supplies for Entrana")
    :setNote("Magic: bring runes for Fire Bolt or a stronger fire spell, plus materials and thread to craft a wand inside the dungeon.")
    :setTooltip(
      "You need a magic weapon to cast spells. Spider silk, batwing or mystic cloth can be used to craft a wand. Ranged gear can also be crafted from materials. Bring food. An upgraded tool-belt hatchet can be removed for melee, but the base bronze hatchet cannot."
    )
  self.dramenBranch = ItemRequirement:new("Dramen branch", id.Obj.DRAMEN_BRANCH, 1)
  self.dramenStaff = ItemRequirement:new("Dramen staff", id.Obj.DRAMEN_STAFF, 1):includeWorn()
  self.dramenStaffEquipped = ItemRequirement:new("Dramen staff", id.Obj.DRAMEN_STAFF, 1):equipped()
  self.branchOrStaff = ItemRequirement:new("Dramen branch or staff", { id.Obj.DRAMEN_BRANCH, id.Obj.DRAMEN_STAFF }, 1):includeWorn()
  self.knife = ItemRequirement:new("Knife", id.Obj.KNIFE, 1):includeToolBelt("TOOLBELT_KNIFE")
  self.inDungeon = ZoneRequirement:new(self.entranaDungeon)
  self.onEntrana = ZoneRequirement:new({ self.entrana0, self.entrana1 })
  self.itemReqs = { self.hatchet, self.knife }
  self.itemRecs = { self.combatGear, Requirement:new("Food and a teleport to Lumbridge (lodestone works)") }
end

---@return nil
function LostCity:setupSteps()
  self.talkToWarrior =
    NpcStep
      :new(self, "Talk to the Warrior at the camp northwest of Lumbridge Swamp.", id.NPC.LOST_CITY_WARRIOR_ADVENTURERPG, wp(3148, 3207, 0))
      :addDialogStep(
        "Why are you camped out here?",
        "Who's Zanaris?",
        "What makes you think it's out here?",
        "If it's hidden, how are you planning to find it?",
        "Looks like you don't know either."
      )
  self.talkToShamus =
    NpcStep:new(self, "Talk to Shamus about Zanaris and accept his teleport to Port Sarim.", id.NPC.ZANARISLEPRECHAUN, wp(3154, 3192, 0))
      :addDialogStep("How does it fit in a shed, then?", "Yes, please, a teleport would be useful.")
  self.chopTree = LocStep:new(
    self,
    "Chop the swamp tree south of the campsite. It has a 'Chop' option and a quest icon.",
    id.Loc.LEPRECHAUNTREE,
    wp(3154, 3193, 0),
    self.hatchet
  )
    :addCoords(wp(3154, 3193, 0))
    :addTileMarkers(wp(3154, 3193, 0))
  self.findShamus = ConditionalStep:new(self, self.chopTree)
    :addStep(NpcRequirement:new("Zanaris Leprechaun", id.NPC.ZANARISLEPRECHAUN), self.talkToShamus)
  self.killDramenSpirit = NpcStep
    :new(
      self,
      "Kill the level 63 Dramen tree spirit. Use fire spells with a wand, or ranged attacks, from behind the mushrooms south of the tree. Let the victory dialogue appear before chopping again.",
      id.NPC.TREE_SPIRIT,
      wp(2856, 9732, 0)
    )
    :addSafeTiles(wp(2856, 9730, 0))
  self.attemptToCutDramen = LocStep
    :new(self, {
      "Prepare your weapon, then chop the Dramen tree to summon the level 63 tree spirit. Your tool-belt hatchet can chop the tree.",
      "Craft a wand or ranged weapon from the materials you brought. Fire Bolt or a stronger fire spell is recommended; magic requires a wand. An upgraded hatchet removed from your tool belt is another combat option.",
    }, id.Loc.DRAMENTREE, wp(2860, 9734, 0), self.hatchet)
    :addCoords(wp(2860, 9734, 0))
  self.goDownHole = LocStep
    :new(self, {
      "Climb down the ladder on the north side of Entrana and accept the monk's warning. Craft your combat equipment after entering the dungeon.",
      "Entering drains your prayer. You can leave through the magical door east of the greater demons or teleport out.",
    }, id.Loc.ENTRANALADDERTOP, wp(2820, 3374, 0))
    :addCoords(wp(2820, 3374, 0))
    :addDialogStep("Well, that is a risk I will have to take.")
  self.goToEntrana = NpcStep
    :new(self, {
      "Bank prohibited weapons and armour, then travel to Entrana with the monks on Port Sarim's northern pier. Keep your hatchet on your tool belt.",
      "Bring food and materials to craft a wand or ranged weapon inside the dungeon. For magic, bring runes for Fire Bolt or a stronger fire spell; you cannot cast without a magic weapon.",
    }, { id.NPC.SHIPMONK1_B, id.NPC.SHIPMONK1_C }, wp(3049, 3236, 0))
    :addDialogStep("Yes, please, a teleport would be useful.")
  self.killingTheSpirit = ConditionalStep:new(self, self.goToEntrana)
    :addStep(Logic.AND(self.inDungeon, NpcRequirement:new("Tree spirit", id.NPC.TREE_SPIRIT)), self.killDramenSpirit)
    :addStep(self.inDungeon, self.attemptToCutDramen)
    :addStep(self.onEntrana, self.goDownHole)
  self.teleportAway = DetailedStep:new(
    self,
    "Teleport to Lumbridge with your dramen branch or staff. Alternatively, use the magical door east of the greater demons to leave near Draynor.",
    nil,
    self.branchOrStaff
  )
  self.enterZanaris = LocStep:new(
    self,
    "Equip your dramen staff and open the door of the shed in Lumbridge Swamp to enter Zanaris.",
    id.Loc.ZANARISDOOR_MULTI,
    wp(3201, 3169, 0),
    self.dramenStaffEquipped:copy():setHighlightInInventory(true)
  ):addCoords(wp(3201, 3169, 0))
  self.craftBranch = DetailedStep:new(
    self,
    "Craft the dramen branch into a dramen staff using the knife option. Your tool-belt knife works.",
    nil,
    self.knife,
    self.dramenBranch:copy():setHighlightInInventory(true)
  )
  self.cutDramenBranch = LocStep:new(
    self,
    "Cut the Dramen tree again to get a branch. You may want a spare branch for Recipe for Disaster: Freeing Sir Amik Varze.",
    id.Loc.DRAMENTREE,
    wp(2860, 9734, 0),
    self.hatchet
  ):addCoords(wp(2860, 9734, 0))
  self.returnToEntrana = NpcStep:new(
    self,
    "If you have lost your dramen branch and staff, return to Entrana and cut another branch. You do not need to defeat the tree spirit again.",
    { id.NPC.SHIPMONK1_B, id.NPC.SHIPMONK1_C },
    wp(3049, 3236, 0)
  )
  self.finishQuest = ConditionalStep:new(self, self.returnToEntrana)
    :addStep(Logic.AND(self.inDungeon, self.branchOrStaff), self.teleportAway)
    :addStep(self.dramenStaff, self.enterZanaris)
    :addStep(self.dramenBranch, self.craftBranch)
    :addStep(self.inDungeon, self.cutDramenBranch)
    :addStep(self.onEntrana, self.goDownHole)
  self.goToEntrana:addSubSteps(self.returnToEntrana)
end

---@return table<integer, Step>
function LostCity:loadSteps()
  return {
    [0] = self.talkToWarrior,
    [1] = self.findShamus,
    [2] = self.killingTheSpirit,
    [3] = self.finishQuest,
    [4] = self.finishQuest,
    [5] = self.finishQuest,
  }
end

---@return Requirement[]
function LostCity:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function LostCity:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function LostCity:getSkillRequirements()
  return { SkillRequirement:new(SkillType.CRAFTING, 31, true), SkillRequirement:new(SkillType.WOODCUTTING, 36, true) }
end

---@return Section[]
function LostCity:getSections()
  return {
    Section:new("Starting off", { self.talkToWarrior }, { self.hatchet }),
    Section:new("Finding Shamus", { self.chopTree, self.talkToShamus }),
    Section:new("Getting a Dramen branch", {
      self.goToEntrana,
      self.goDownHole,
      self.attemptToCutDramen,
      self.killDramenSpirit,
      self.cutDramenBranch,
      self.teleportAway,
    }, {}, self.itemRecs),
    Section:new("Entering Zanaris", { self.craftBranch, self.enterZanaris }, { self.knife }),
  }
end

---@return Reward[]
function LostCity:getRewards()
  return {
    Reward:questPoints(3),
    Reward:new("Access to Zanaris."),
    Reward:new("Ability to craft Cosmic Runes"),
    Reward:new("Ability to buy and wield Dragon Daggers & Longswords"),
  }
end

return LostCity
