--[[To reset:
Greegrees are a little finnicky to reset. Swap to the regular monkey greegree first, then set the var to one of the following, depending on what you want to test:
!setvar MM_GREEGREES 128 (only regular monkey)
!setvar MM_GREEGREES 136 (ninja and zombie missing)
!setvar MM_GREEGREES 168 (ninja missing)
!setvar MM_GREEGREES 202 (all three plus regular monkey)
!setvar MM_GREEGREES 510 (every greegree in the game)
Greegrees only load in at the start of the quest, so when testing, set it before the quest reset.

!setvar HUNDRED_ILM_QUEST 0
!setvar HUNDRED_ILM_BANANA 0
!setvar HUNDRED_ILM_NUTS 0
!setvar HUNDRED_ILM_SNAKE 0
!setvar HUNDRED_ILM_RED_BANANA_TREE 0
!setvar 100_ILM_COOKING_SNAKE_STATE 0
!setvar 100MONKEYVISIBLE 1
!setvar HUNDRED_ILM_ALREADY_COMPLETED 0
!setvar HUNDRED_TIMEBUBBLE_EXPOSITION 0
!setvar HUNDRED_SUBQUEST_TALLY 7
!setvar HUNDRED_MAIN_QUEST_VAR 3
!setvar APMEKEN_MASTERVAR 0
!setvar APMEKEN_SECONDVAR 0
!setvar APMEKEN_THIRDVAR 0
!setvar APMEKEN_TEMP 0
!setvar APMEKEN_ALREADY_COMPLETED 0

The APMEKEN lines reset Do No Evil, which takes the wise monkeys away.
If you're midway through the quest when you wanna test the greegree swap logic, you have to reset the quest main var to 0, set the greegree and then reset the main var to where you were.
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local awowogeiStatue = id.Loc.HUNDRED_MONKEY_BASE
local awowogeiStatueLoc = wp(1865, 5319, 0)

local daero = id.NPC.MM_DAERO_MULTI
local daeroLoc = wp(2482, 3487, 1)
local waydar = id.NPC.MM_WAYDAR_MULTI
local waydarLoc = wp(2647, 4520, 0)
local lumdo = id.NPC.MM_LUMDO_MULTI
local lumdoCrashLoc = wp(2890, 2722, 0)
local lumdoAtollLoc = wp(2804, 2707, 0)
local gate = { id.Loc.MM_BAMBOO_LARGEDOOR, id.Loc.MM_BAMBOO_LARGEDOOR_LEFT }
local gateLoc = wp(2721, 2766, 0)

local elderGuard = id.NPC.MM_ELDER_GUARD_2
local elderGuardLoc = wp(2801, 2757, 0)
local throne = id.Loc.MM_THRONE
local throneLoc = wp(2802, 2765, 0)
local solihib = id.NPC.MM_SOLIHIB
local solihibLoc = wp(2770, 2789, 0)
local wiseMonkeys = { id.NPC.HUNDRED_ILM_MIZARU_MULTI, id.NPC.HUNDRED_ILM_KIKAZARU_MULTI, id.NPC.HUNDRED_ILM_IWAZARU_MULTI }
local wiseMonkeysLoc = wp(2788, 2795, 0)

local monkeyGuard = id.NPC.MM_RELIGIOUS_GUARD
local monkeyGuardLoc = wp(2792, 2786, 0)
local guardBonesLoc = wp(2791, 2784, 0)
local tutab = id.NPC.MM_TUTAB
local tutabLoc = wp(2758, 2769, 0)
local monkeyArcher = id.NPC.MM_POSTED_ARCHER
local monkeyArcherLoc = wp(2755, 2774, 0)
local archerBonesLoc = wp(2755, 2774, 0)
local ifaba = id.NPC.MM_IFABA
local ifabaLoc = wp(2755, 2775, 0)
local dungeonLadder = id.Loc.MM_BAMBOO_LADDER_DUNGEON_ENTRANCE
local dungeonLadderLoc = wp(2763, 2703, 0)
local monkeyZombies = { id.NPC.MM_ZOMBIE_MONKEY_LARGE, id.NPC.MM_ZOMBIE_MONKEY_SMALL }
local monkeyZombiesLoc = wp(2789, 9108, 0)
local zombieBonesLoc = wp(2787, 9103, 0)
local zooknock = id.NPC.MM_ZOOKNOCK
local zooknockLoc = wp(2805, 9143, 0)

local snakePit = id.Loc._100_ILM_SNAKEPIT_ENTRANCE
local snakePitLoc = wp(2921, 2721, 0)
local bigSnake = id.NPC.HUNDRED_ILM_SNAKE
local bigSnakeLoc = wp(3022, 5490, 0)
local corpseLoc = wp(3021, 5488, 0)
local pitRope = id.Loc._100_ILM_LIGHT_STREAMING_WITH_ROPE
local pitRopeLoc = wp(3023, 5488, 0)

local bananaTree = id.Loc._100_ILM_BANANA_TREE_MULTILOC
local bananaTreeLoc = wp(2696, 2785, 0)

local steppingStone = id.Loc._100_ILM_STEPPING_STONE
local steppingStoneLoc = wp(2754, 2742, 0)
local courseTree = id.Loc._100_ILM_CLIMBABLE_TREE
local courseTreeLoc = wp(2752, 2741, 0)
local monkeybars = id.Loc._100_ILM_MONKEYBARS_START
local monkeybarsLoc = wp(2752, 2741, 2)
local skullSlope = id.Loc._100_ILM_CLIFF_CLIMB_OP
local skullSlopeLoc = wp(2744, 2741, 0)
local ropeSwing = id.Loc._100_ILM_ROPE_SWING
local ropeSwingLoc = wp(2752, 2731, 0)
local vineHole = id.Loc._100_ILM_VINE_HOLE
local vineHoleLoc = wp(2758, 2729, 0)
local nutBush = id.Loc._100_ILM_MONKEY_NUT_BUSH_01
local nutBushLoc = wp(3020, 5457, 0)
local caveRope = id.Loc._100_ILM_LIGHT_EXIT_WITH_ROPE
local caveRopeLoc = wp(3025, 5457, 0)
local courseExitTree = id.Loc._100_ILM_AGILITY_TREE_BASE
local courseExitTreeLoc = wp(2757, 2734, 0)

local trapdoor = { id.Loc.MM_TEMPLE_TRAPDOOR, id.Loc.MM_TEMPLE_TRAPDOOR_OPEN }
local trapdoorLoc = wp(2807, 2785, 0)
local caveCrack = id.Loc._100_ILM_ZOMBIE_CAVE_CRACK
local caveCrackLoc = wp(2805, 9199, 0)
local hotRock = id.Loc._100_ILM_LONG_HOT_ROCK_MULTI
local hotRockLoc = wp(3056, 5484, 0)

local ninjaGreegrees = {
  id.Obj.MM_MONKEY_GREEGREE_FOR_SMALL_NINJA_MONKEY,
  id.Obj.MM_MONKEY_GREEGREE_FOR_MEDIUM_NINJA_MONKEY,
}
local gorillaGreegrees = {
  id.Obj.MM_MONKEY_GREEGREE_FOR_NORMAL_GORILLA,
  id.Obj.MM_MONKEY_GREEGREE_FOR_BEARDED_GORILLA,
  id.Obj.MM_MONKEY_GREEGREE_FOR_ANCIENT_MONKEY_SKULL,
}
local zombieGreegrees = {
  id.Obj.MM_MONKEY_GREEGREE_FOR_SMALL_ZOMBIE_MONKEY,
  id.Obj.MM_MONKEY_GREEGREE_FOR_LARGE_ZOMBIE_MONKEY,
}
local allGreegrees = {
  id.Obj.MM_MONKEY_GREEGREE_FOR_SMALL_NINJA_MONKEY,
  id.Obj.MM_MONKEY_GREEGREE_FOR_MEDIUM_NINJA_MONKEY,
  id.Obj.MM_MONKEY_GREEGREE_FOR_NORMAL_GORILLA,
  id.Obj.MM_MONKEY_GREEGREE_FOR_BEARDED_GORILLA,
  id.Obj.MM_MONKEY_GREEGREE_FOR_ANCIENT_MONKEY_SKULL,
  id.Obj.MM_MONKEY_GREEGREE_FOR_SMALL_ZOMBIE_MONKEY,
  id.Obj.MM_MONKEY_GREEGREE_FOR_LARGE_ZOMBIE_MONKEY,
  id.Obj.MM_MONKEY_GREEGREE_FOR_NORMAL_MONKEY,
}
local zombieBones = { id.Obj.MM_LARGE_ZOMBIE_MONKEY_BONES, id.Obj.MM_SMALL_ZOMBIE_MONKEY_BONES }
local allBones = {
  id.Obj.MM_SMALL_NINJA_MONKEY_BONES,
  id.Obj.MM_NORMAL_GORILLA_MONKEY_BONES,
  id.Obj.MM_LARGE_ZOMBIE_MONKEY_BONES,
  id.Obj.MM_SMALL_ZOMBIE_MONKEY_BONES,
}
local swapOptions = {
  id.Component.MODAL_CHOICE__OPTION_TEXT_1,
  id.Component.MODAL_CHOICE__OPTION_TEXT_2,
  id.Component.MODAL_CHOICE__OPTION_TEXT_3,
  id.Component.MODAL_CHOICE__OPTION_TEXT_4,
  id.Component.MODAL_CHOICE__OPTION_TEXT_5,
  id.Component.MODAL_CHOICE__OPTION_TEXT_6,
  id.Component.MODAL_CHOICE__OPTION_TEXT_7,
  id.Component.MODAL_CHOICE__OPTION_TEXT_8,
}

--Swap clicked on a greegree (with only one type stored, the game opens no menu)
---@class SwapClicked: Requirement
---@field private _clicked boolean?
local SwapClicked = setmetatable({}, { __index = Requirement })
SwapClicked.__index = SwapClicked

function SwapClicked:register()
  Event.MiniMenuEntrySelected.Subscribe("rfd:swap-" .. tostring(self), function(e)
    if e.entry and e.entry.verbText == "Swap" then self._clicked = true end
  end)
end

function SwapClicked:unregister() Event.MiniMenuEntrySelected.Unsubscribe("rfd:swap-" .. tostring(self)) end

function SwapClicked:_check() return self._clicked == true end

---@class FreeingKingAwowogei: QuestHelper
local FreeingKingAwowogei = QuestHelper:new("Recipe for Disaster: Freeing King Awowogei", "RECIPE_FOR_DISASTER_MONKEY")

function FreeingKingAwowogei:setupZones()
  self.apeAtoll = Zone:new(wp(2688, 2688, 0), wp(2815, 2815, 0))
  self.southStrip = Zone:new(wp(2696, 2695, 0), wp(2814, 2718, 0))
  self.gateTunnel = Zone:new(wp(2717, 2701, 0), wp(2725, 2765, 0))
  self.throneRoom = Zone:new(wp(2800, 2759, 0), wp(2804, 2766, 0))
  self.crashIsland = Zone:new(wp(2880, 2688, 0), wp(2943, 2751, 0))
  self.hangar = Zone:new(wp(2638, 4492, 0), wp(2663, 4534, 0))
  self.snakePitArea = Zone:new(wp(3016, 5480, 0), wp(3031, 5495, 0))
  self.apeAtollDungeon = Zone:new(wp(2688, 9088, 0), wp(2815, 9151, 0))
  self.afterStone = Zone:new(wp(2752, 2742, 0), wp(2753, 2742, 0))
  self.treeTop = Zone:new(wp(2752, 2741, 2), wp(2754, 2742, 2))
  self.afterBars = Zone:new(wp(2747, 2741, 0))
  self.afterSlope = Zone:new(wp(2738, 2727, 0), wp(2752, 2741, 0))
  self.afterSwing = Zone:new(wp(2756, 2723, 0), wp(2765, 2734, 0))
  self.nutCave = Zone:new(wp(3008, 5448, 0), wp(3039, 5471, 0))
  self.templeDungeon = Zone:new(wp(2790, 9183, 0), wp(2815, 9215, 0))
  self.cookingRoom = Zone:new(wp(3049, 5476, 0), wp(3070, 5493, 0))
end

function FreeingKingAwowogei:setupRequirements()
  self.amulet = ItemRequirement:new("Monkeyspeak amulet", id.Obj.MM_AMULET_OF_MONKEY_SPEAK)
  self.amuletWorn = self.amulet:copy():equipped():setHighlightInInventory()
  self.anyGreegree = ItemRequirement:new("Greegree", allGreegrees)
  self.greegreeToSwap = self.anyGreegree:copy():setHighlightInInventory()
  self.twoGreegrees = ItemRequirement:new("Greegree", allGreegrees, 2):setHighlightInInventory()
  self.greegreeWorn = ItemRequirement:new("Greegree", allGreegrees):equipped():setHighlightInInventory()
  self.ninjaWorn = ItemRequirement:new("Ninja monkey greegree", ninjaGreegrees):equipped():setHighlightInInventory()
  self.gorillaWorn = ItemRequirement:new("Gorilla greegree", gorillaGreegrees):equipped():setHighlightInInventory()
  self.zombieWorn = ItemRequirement:new("Zombie monkey greegree", zombieGreegrees):equipped():setHighlightInInventory()
  self.disguised = Logic.AND(self.greegreeWorn, self.amuletWorn)

  --the stored types (MM_GREEGREES) never reach the client: a type counts once it's held or listed in the Swap menu
  self.swapMenuSeen = WidgetTextRequirement:new("static", { id.Component.MODAL_CHOICE__TITLE }, { "Swap to which greegree" }, true)
  self.swapChecked = self:remember("swapChecked", SwapClicked:new("Swap clicked"))
  self.swapMenuShowing = WidgetTextRequirement:new(
    "static",
    { id.Component.MODAL_CHOICE__TITLE },
    { "Swap to which greegree" },
    true,
    false
  )
  self.swapMenuClosed = self:remember("swapMenuClosed", Logic.AND(self.swapMenuSeen, Logic.NOT(self.swapMenuShowing)))
  self.hasNinja = self
    :remember(
      "hasNinja",
      Logic.OR(
        "Ninja monkey greegree (obtainable during quest)",
        ItemRequirement:new("Ninja monkey greegree", ninjaGreegrees),
        Logic.AND(self.swapMenuSeen, WidgetTextRequirement:new("static", swapOptions, { "Ninja monkey greegree" }, true))
      )
    )
    :setDisplayItemId(id.Obj.MM_MONKEY_GREEGREE_FOR_MEDIUM_NINJA_MONKEY)
  function self.hasNinja:indeterminate() return false end
  self.hasGorilla = self
    :remember(
      "hasGorilla",
      Logic.OR(
        "Gorilla greegree (obtainable during quest)",
        ItemRequirement:new("Gorilla greegree", gorillaGreegrees),
        Logic.AND(self.swapMenuSeen, WidgetTextRequirement:new("static", swapOptions, { "Gorilla greegree" }, true))
      )
    )
    :setDisplayItemId(id.Obj.MM_MONKEY_GREEGREE_FOR_NORMAL_GORILLA)
  function self.hasGorilla:indeterminate() return false end
  self.hasZombie = self
    :remember(
      "hasZombie",
      Logic.OR(
        "Zombie monkey greegree (obtainable during quest)",
        ItemRequirement:new("Zombie monkey greegree", zombieGreegrees),
        Logic.AND(self.swapMenuSeen, WidgetTextRequirement:new("static", swapOptions, { "Zombie monkey greegree" }, true))
      )
    )
    :setDisplayItemId(id.Obj.MM_MONKEY_GREEGREE_FOR_LARGE_ZOMBIE_MONKEY)
  function self.hasZombie:indeterminate() return false end

  self.archerBones = ItemRequirement:new("Small ninja monkey bones", id.Obj.MM_SMALL_NINJA_MONKEY_BONES)
  self.guardBones = ItemRequirement:new("Gorilla bones", id.Obj.MM_NORMAL_GORILLA_MONKEY_BONES)
  self.zombieBones = ItemRequirement:new("Zombie monkey bones", zombieBones)
  self.anyBones = ItemRequirement:new("Monkey bones", allBones):setHighlightInInventory()
  self.talisman = ItemRequirement:new("Monkey talisman", id.Obj.MM_MONKEY_TALISMAN):costs(1000)
  self.twoTalismans = ItemRequirement:new("Monkey talisman", id.Obj.MM_MONKEY_TALISMAN, 2):costs(1000)
  self.threeTalismans = ItemRequirement:new("Monkey talisman", id.Obj.MM_MONKEY_TALISMAN, 3):costs(1000)

  self.banana = ItemRequirement:new("Banana", id.Obj.BANANA):costs(2)
  self.monkeyNuts = ItemRequirement:new("Monkey nuts", id.Obj.MM_MONKEY_NUTS):costs(3)
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):costs(18)
  self.corpse = ItemRequirement:new("Snake corpse", id.Obj.HUNDRED_ILM_SNAKE_CORPSE)
  self.redBanana = ItemRequirement:new("Red banana", id.Obj.HUNDRED_ILM_RED_BANANA):setHighlightInInventory()
  self.slicedBanana = ItemRequirement:new("Sliced red banana", id.Obj.HUNDRED_ILM_SLICED_RED_BANANA):setHighlightInInventory()
  self.tchikiNuts = ItemRequirement:new("Tchiki monkey nuts", id.Obj.HUNDRED_ILM_TCHIKI_MONKEY_NUTS):setHighlightInInventory()
  self.paste = ItemRequirement:new("Tchiki nut paste", id.Obj.HUNDRED_ILM_TCHIKI_MONKEY_NUT_PASTE):setHighlightInInventory()
  self.hasBanana = ItemRequirement:new("Red banana", { id.Obj.HUNDRED_ILM_RED_BANANA, id.Obj.HUNDRED_ILM_SLICED_RED_BANANA })
  self.hasNuts =
    ItemRequirement:new("Tchiki monkey nuts", { id.Obj.HUNDRED_ILM_TCHIKI_MONKEY_NUTS, id.Obj.HUNDRED_ILM_TCHIKI_MONKEY_NUT_PASTE })
  self.rawSnake = ItemRequirement:new("Raw stuffed snake", id.Obj.HUNDRED_ILM_CORRECTLY_STUFFED_SNAKE)
  self.stuffedSnake = ItemRequirement:new("Stuffed snake", id.Obj.HUNDRED_ILM_COOKED_STUFFED_SNAKE)

  self.spareCorpses = ItemRequirement:new("Snake corpse", id.Obj.HUNDRED_ILM_SNAKE_CORPSE, 3)
    :hideConditioned(Logic.NOT(self.corpse))
    :setNote("Spares in case the snake burns")
  self.spareSlices = ItemRequirement:new("Sliced red banana", id.Obj.HUNDRED_ILM_SLICED_RED_BANANA, 3)
    :hideConditioned(Logic.NOT(self.slicedBanana))
    :setNote("Spares in case the snake burns")
  self.sparePaste = ItemRequirement:new("Tchiki nut paste", id.Obj.HUNDRED_ILM_TCHIKI_MONKEY_NUT_PASTE, 3)
    :hideConditioned(Logic.NOT(self.paste))
    :setNote("Spares in case the snake burns")

  self.cookingLevel = SkillRequirement:new(SkillType.COOKING, 70, true, "70 Cooking")
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")
  self.food = Requirement:new("Food"):setGearPreference("food")

  self.bananaAsked = VarRequirement:new("HUNDRED_ILM_BANANA", 10, ">=")
  self.nutsAsked = VarRequirement:new("HUNDRED_ILM_NUTS", 10, ">=")
  self.zooknockWaiting = VarRequirement:new("MM_ZOOKNOCK_PLAYER_IS_COLLECTING_FOR_TALISMAN", 1)
  self.bonesGiven = VarRequirement:new("MM_ZOOKNOCK_HAS_MONKEY_RELIC", 1)
  self.talismanGiven = VarRequirement:new("MM_ZOOKNOCK_HAS_MAGICAL_TALISMAN", 1)

  self.onApeAtoll = ZoneRequirement:new(self.apeAtoll)
  self.inbound = ZoneRequirement:new({ self.southStrip, self.gateTunnel })
  self.inThroneRoom = ZoneRequirement:new(self.throneRoom)
  self.onCrashIsland = ZoneRequirement:new(self.crashIsland)
  self.inHangar = ZoneRequirement:new(self.hangar)
  self.inSnakePit = ZoneRequirement:new(self.snakePitArea)
  self.inApeAtollDungeon = ZoneRequirement:new(self.apeAtollDungeon)
  self.inAfterStone = ZoneRequirement:new(self.afterStone)
  self.inTreeTop = ZoneRequirement:new(self.treeTop)
  self.inAfterBars = ZoneRequirement:new(self.afterBars)
  self.inAfterSlope = ZoneRequirement:new(self.afterSlope)
  self.inAfterSwing = ZoneRequirement:new(self.afterSwing)
  self.inNutCave = ZoneRequirement:new(self.nutCave)
  self.inTempleDungeon = ZoneRequirement:new(self.templeDungeon)
  self.inCookingRoom = ZoneRequirement:new(self.cookingRoom)
  self.solihibShopOpen = RfdShared.shopOpenAt("At Solihib's Food Stall", solihibLoc)
  --Tutab and Ifaba are only 6 tiles apart, so also check which of them the player is standing at
  self.tutabShopOpen = Logic.AND(
    RfdShared.shopOpenAt("At Tutab's Magical Market", tutabLoc),
    DistanceRequirement:nearer("Nearer Tutab than Ifaba", tutabLoc, ifabaLoc)
  )
  self.ifabaShopOpen = Logic.AND(
    RfdShared.shopOpenAt("At Ifaba's General Store", ifabaLoc),
    DistanceRequirement:nearer("Nearer Ifaba than Tutab", ifabaLoc, tutabLoc)
  )
  self.guardBonesOnGround = GroundItemRequirement:new(id.Obj.MM_NORMAL_GORILLA_MONKEY_BONES)
  self.archerBonesOnGround = GroundItemRequirement:new(id.Obj.MM_SMALL_NINJA_MONKEY_BONES)
  self.zombieBonesOnGround = GroundItemRequirement:new(zombieBones)
  self.corpseOnGround = GroundItemRequirement:new(id.Obj.HUNDRED_ILM_SNAKE_CORPSE)
  self.greegreeDropped = Logic.AND(GroundItemRequirement:new(allGreegrees), Logic.NOT(self.anyGreegree))

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.itemReqs = {
    self.amulet,
    self.anyGreegree,
    self.hasNinja,
    self.hasGorilla,
    self.hasZombie,
    self.banana:copy():setObtainableDuringQuest(),
    self.monkeyNuts:copy():setObtainableDuringQuest(),
    self.rope:copy():setObtainableDuringQuest(),
    CostRequirement:new({
      self.banana,
      self.monkeyNuts,
      self.rope,
      self.talisman:copy():hideConditioned(self.hasNinja),
      self.talisman:copy():hideConditioned(self.hasGorilla),
      self.talisman:copy():hideConditioned(self.hasZombie),
    }),
  }
  self.itemRecs = {
    self.combatGear,
    self.food,
  }
  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 48),
    SkillRequirement:new(SkillType.COOKING, 70, true),
  }
end

function FreeingKingAwowogei:setupSteps()
  local pastGate = Logic.AND(self.onApeAtoll, Logic.NOT(self.inbound))
  local needSnacks = Logic.OR(Logic.NOT(self.banana), Logic.NOT(self.monkeyNuts))
  local needGreegrees = Logic.OR(Logic.NOT(self.hasNinja), Logic.NOT(self.hasGorilla), Logic.NOT(self.hasZombie))
  local ninjaCovered = Logic.OR(self.hasNinja, self.archerBones)
  local gorillaCovered = Logic.OR(self.hasGorilla, self.guardBones)
  local zombieCovered = Logic.OR(self.hasZombie, self.zombieBones)

  --one talisman per greegree type still missing
  local allMissing = Logic.AND(Logic.NOT(self.hasNinja), Logic.NOT(self.hasGorilla), Logic.NOT(self.hasZombie))
  local twoMissing = Logic.OR(
    Logic.AND(Logic.NOT(self.hasNinja), Logic.NOT(self.hasGorilla)),
    Logic.AND(Logic.NOT(self.hasNinja), Logic.NOT(self.hasZombie)),
    Logic.AND(Logic.NOT(self.hasGorilla), Logic.NOT(self.hasZombie))
  )
  local needThreeTalismans = Logic.AND(allMissing, Logic.NOT(self.threeTalismans))
  local needTwoTalismans = Logic.AND(twoMissing, Logic.NOT(self.twoTalismans))
  local needOneTalisman = Logic.AND(needGreegrees, Logic.NOT(self.talisman))
  local needTalismans = Logic.OR(needThreeTalismans, needTwoTalismans, needOneTalisman)

  --I don't like the sidebar jumping, so this takes the player to Marim without moving the sidebar
  local function toMarim(text)
    local travelWithDaero = NpcStep:new(self, "Right-click Travel on Daero, at Blurberry's bar.", daero, daeroLoc):addDialogStep("Yes.")
    local travelWithWaydar = NpcStep:new(self, "Right-click Travel on Waydar.", waydar, waydarLoc):addDialogStep("Yes.")
    local rowToApeAtoll = NpcStep:new(self, "Talk to Lumdo to get to Ape Atoll.", lumdo, lumdoCrashLoc):addDialogStep("Yes.")
    local enterMarim = LocStep:new(self, "Go through the gates.", gate, gateLoc)
    local wearDisguise = DetailedStep:new(self, "Wear a greegree and your monkeyspeak amulet.", nil, self.greegreeWorn, self.amuletWorn)
    return ConditionalStep:new(self, RfdShared.toGrandTreeFirstFloor(self, travelWithDaero), text)
      :addStep(Logic.AND(self.onApeAtoll, Logic.NOT(self.disguised)), wearDisguise)
      :addStep(self.inbound, enterMarim)
      :addStep(self.onCrashIsland, rowToApeAtoll)
      :addStep(self.inHangar, travelWithWaydar)
  end

  self.inspect = LocStep:new(self, "Inspect Awowogei.", awowogeiStatue, awowogeiStatueLoc)
  self.talkToAwowogei = LocStep:new(self, "Talk to Awowogei.", throne, throneLoc, self.greegreeWorn, self.amuletWorn)
    :addDialogStep("Do you have a favourite dish?")
  self.climbDownLadder = LocStep:new(self, "Leave through the west gate and enter the dungeon ladder.", dungeonLadder, dungeonLadderLoc)
  self.enterPit = LocStep:new(self, "Enter the pit east of Lumdo.", snakePit, snakePitLoc)
    :addDialogStep("Yes, I'm as hard as nails.")
    :addRecommended(self.combatGear)
  self.climbOutOfPit = LocStep:new(self, "Climb the rope out of the pit.", pitRope, pitRopeLoc)
  self.useRopeOnTree = LocStep:parent(
    self,
    "Use a rope on the red banana tree on the west coast, inside the walls.",
    bananaTree,
    bananaTreeLoc,
    self.gorillaWorn,
    self.freeSlot
  ):addIcon(id.Obj.ROPE)
  self.stepOnStone = LocStep:new(self, "Start the agility course to the south.", steppingStone, steppingStoneLoc, self.ninjaWorn)
  self.climbCourseTree = LocStep:new(self, "Climb the tropical tree.", courseTree, courseTreeLoc, self.ninjaWorn)
  self.crossMonkeybars = LocStep:new(self, "Cross the monkeybars.", monkeybars, monkeybarsLoc, self.ninjaWorn)
  self.climbSkullSlope = LocStep:new(self, "Climb the skull slope.", skullSlope, skullSlopeLoc, self.ninjaWorn)
  self.swingOnRope = LocStep:new(self, "Swing across on the rope.", ropeSwing, ropeSwingLoc, self.ninjaWorn)
  self.enterHole = LocStep:new(self, "Enter the hole.", vineHole, vineHoleLoc, self.ninjaWorn, self.freeSlot)
  self.pickNuts = LocStep:new(self, "Pick tchiki monkey nuts from the bush.", nutBush, nutBushLoc, self.freeSlot)
  self.leaveNutCave = LocStep:new(self, "Climb the rope out of the cave.", caveRope, caveRopeLoc)
  self.leaveCourse = LocStep:new(self, "Finish the course via rope.", courseExitTree, courseExitTreeLoc)
  self.climbDownTrapdoor = LocStep:new(self, "Climb down the trapdoor in the temple.", trapdoor, trapdoorLoc)
  self.enterCrack = LocStep:new(self, "Squeeze through the crack down below, on the east wall.", caveCrack, caveCrackLoc, self.zombieWorn)
  self.cookSnake =
    LocStep
      :parent(self, "Use the raw stuffed snake on the long rock.", hotRock, hotRockLoc, self.rawSnake, self.zombieWorn, self.cookingLevel)
      :addIcon(id.Obj.HUNDRED_ILM_CORRECTLY_STUFFED_SNAKE)
  self.useStuffedSnake =
    LocStep:new(self, "Use the stuffed snake on Awowogei.", awowogeiStatue, awowogeiStatueLoc, self.stuffedSnake, self.amuletWorn)
      :addIcon(id.Obj.HUNDRED_ILM_COOKED_STUFFED_SNAKE)

  self.enterThroneRoom =
    NpcStep:new(self, "Talk to the Elder Guard at the south-east building.", elderGuard, elderGuardLoc, self.greegreeWorn, self.amuletWorn)
  self.leaveThroneRoom = NpcStep:new(self, "Talk to the Elder Guard to leave.", elderGuard, elderGuardLoc)
  self.tradeSolihib = NpcStep:new(self, "Trade Solihib at the food stall.", solihib, solihibLoc)
  self.askAboutDish = NpcStep:new(
    self,
    "Talk to the three wise monkeys in the north-west corner of the temple.",
    wiseMonkeys,
    wiseMonkeysLoc,
    self.greegreeWorn,
    self.amuletWorn
  ):addDialogStep("Do you know anything about the king's favourite dish?")
  self.talkToMonkeysAgain = NpcStep:new(
    self,
    "Talk to the three wise monkeys again.",
    wiseMonkeys,
    wiseMonkeysLoc,
    self.banana,
    self.monkeyNuts,
    self.greegreeWorn,
    self.amuletWorn
  ):addDialogStep("Do you know anything about the king's favourite dish?")
  self.killMonkeyGuard = NpcStep
    :new(self, "Kill a Monkey Guard in the temple.", monkeyGuard, monkeyGuardLoc, self.guardBones, self.gatherSlots)
    :addRecommended(self.combatGear)
  self.tradeTutab = NpcStep:new(self, "Trade Tutab at the magic stall.", tutab, tutabLoc)
  self.killMonkeyArcher =
    NpcStep:new(self, "Kill a Monkey Archer in the market.", monkeyArcher, monkeyArcherLoc, self.archerBones, self.gatherSlots)
      :addRecommended(self.combatGear)
  self.killMonkeyZombie = NpcStep:new(self, "Kill a Monkey Zombie.", monkeyZombies, monkeyZombiesLoc, self.zombieBones, self.gatherSlots)
    :addRecommended(self.combatGear)
  self.talkToZooknock =
    NpcStep:new(self, "Talk to Zooknock.", zooknock, zooknockLoc, self.anyBones, self.talisman:copy():setHighlightInInventory())
      :addDialogStep("Can you make another monkey talisman?", "Yes")
  self.useBonesOnZooknock = NpcStep:new(self, "Use the bones on Zooknock.", zooknock, zooknockLoc, self.anyBones)
    :addIcon(id.Obj.MM_NORMAL_GORILLA_MONKEY_BONES)
  self.useTalismanOnZooknock =
    NpcStep:new(self, "Use a monkey talisman on Zooknock.", zooknock, zooknockLoc, self.talisman:copy():setHighlightInInventory())
      :addIcon(id.Obj.MM_MONKEY_TALISMAN)
  self.claimGreegree = NpcStep:new(self, "Talk to Zooknock to get your greegree.", zooknock, zooknockLoc)
    :addDialogStep("What do we need for the monkey talisman?")
  self.tradeIfaba = NpcStep:new(self, "Trade Ifaba at the general store.", ifaba, ifabaLoc, self.freeSlot)
  self.leaveApeAtoll = NpcStep:new(self, "Leave through the west gate and talk to Lumdo.", lumdo, lumdoAtollLoc, self.freeSlot)
    :addDialogStep("Yes.")
  self.killSnake = NpcStep:new(self, "Kill a Big Snake.", bigSnake, bigSnakeLoc):addRecommended(self.combatGear)

  self.pickUpGuardBones =
    ObjStep:new(self, "Pick up the gorilla bones.", id.Obj.MM_NORMAL_GORILLA_MONKEY_BONES, guardBonesLoc, self.guardBones, self.gatherSlots)
  self.pickUpArcherBones = ObjStep:new(
    self,
    "Pick up the small ninja monkey bones.",
    id.Obj.MM_SMALL_NINJA_MONKEY_BONES,
    archerBonesLoc,
    self.archerBones,
    self.gatherSlots
  )
  self.pickUpZombieBones =
    ObjStep:new(self, "Pick up the zombie monkey bones.", zombieBones, zombieBonesLoc, self.zombieBones, self.gatherSlots)
  self.pickUpCorpse = ObjStep:new(self, "Pick up the snake corpse.", id.Obj.HUNDRED_ILM_SNAKE_CORPSE, corpseLoc):setAllowMultiple()
  self.pickUpGreegree = ObjStep:new(self, "Pick up your greegree.", allGreegrees, nil, self.freeSlot) --if you teleport away with a full inv, you drop the greegree. Since it's such a devastating thing to miss, I highlight

  self.buyBanana = ShopStep:new(self, "Buy a banana.", id.Obj.BANANA, solihibLoc)
  self.buyMonkeyNuts = ShopStep:new(self, "Buy monkey nuts.", id.Obj.MM_MONKEY_NUTS, solihibLoc)
  self.buyThreeTalismans = ShopStep:new(
    self,
    "Buy monkey talismans until you have 3.",
    id.Obj.MM_MONKEY_TALISMAN,
    tutabLoc,
    self.threeTalismans,
    self.gatherSlots,
    self.coins
  )
  self.buyTwoTalismans = ShopStep:new(
    self,
    "Buy monkey talismans until you have 2.",
    id.Obj.MM_MONKEY_TALISMAN,
    tutabLoc,
    self.twoTalismans,
    self.gatherSlots,
    self.coins
  )
  self.buyTalisman =
    ShopStep:new(self, "Buy a monkey talisman.", id.Obj.MM_MONKEY_TALISMAN, tutabLoc, self.talisman, self.gatherSlots, self.coins)
  self.buyRope = ShopStep:new(self, "Buy a rope.", id.Obj.ROPE, ifabaLoc, self.freeSlot)

  self.checkGreegrees = DetailedStep:new(self, "Right-click your greegree and choose Swap.", nil, self.greegreeToSwap)
  self.closeSwapMenu = WidgetStep:new(self, "Close the menu.", id.Component.MODAL_CHOICE__MODAL_DIALOG_WINDOW_CLOSE_BUTTON)
  self.combineGreegrees = DetailedStep:new(self, "Combine your greegrees.", nil, self.twoGreegrees)
  self.teleportOut = DetailedStep:new(self, "Teleport out of the dungeon.", nil, self.freeSlot)
  self.sliceBanana = DetailedStep:new(self, "Slice the red banana.", nil, self.redBanana):makes(id.Obj.HUNDRED_ILM_SLICED_RED_BANANA)
  self.grindNuts = DetailedStep:new(self, "Grind the tchiki monkey nuts.", nil, self.tchikiNuts)
    :makes(id.Obj.HUNDRED_ILM_TCHIKI_MONKEY_NUT_PASTE)
  self.stuffSnake = DetailedStep:new(
    self,
    "Use any ingredient on any other ingredient.",
    nil,
    self.corpse:copy():setHighlightInInventory(),
    self.slicedBanana,
    self.paste
  ):makes(id.Obj.HUNDRED_ILM_CORRECTLY_STUFFED_SNAKE)
  self.wearZombie = DetailedStep:new(self, "Wear a zombie monkey greegree.", nil, self.zombieWorn)
  self.teleportToLumbridge = DetailedStep:new(self, "Teleport to Lumbridge.", nil, self.freeSlot):addTele(Lodestones.Lumbridge)

  self.inspectAwowogei = RfdShared.goToFrozenRoom(self, "Inspect Awowogei in the Lumbridge Castle dining room.", self.inspect)

  self.visitAwowogei = ConditionalStep:new(self, toMarim("Travel to Ape Atoll."), "Talk to Awowogei on Ape Atoll.")
    :addStep(self.greegreeDropped, self.pickUpGreegree)
    :addStep(self.inThroneRoom, self.talkToAwowogei)
    :addStep(pastGate, self.enterThroneRoom)

  self.askMonkeys = ConditionalStep
    :new(self, toMarim("Travel to Ape Atoll."), "Ask the three wise monkeys about the king's favourite dish.")
    :addRequirements({ self.banana, self.monkeyNuts, self.gatherSlots, self.coins })
    :addStep(self.greegreeDropped, self.pickUpGreegree)
    :addStep(self.inThroneRoom, self.leaveThroneRoom)
    :addStep(Logic.AND(self.solihibShopOpen, Logic.NOT(self.banana)), self.buyBanana)
    :addStep(Logic.AND(self.solihibShopOpen, Logic.NOT(self.monkeyNuts)), self.buyMonkeyNuts)
    :addStep(Logic.AND(pastGate, needSnacks), self.tradeSolihib)
    :addStep(pastGate, self.askAboutDish)

  self.askAgain = ConditionalStep:new(self, toMarim("Travel to Ape Atoll."), "Talk to the wise monkeys twice more.")
    :addRequirements({ self.banana, self.monkeyNuts, self.gatherSlots, self.coins })
    :addStep(Logic.AND(self.solihibShopOpen, Logic.NOT(self.banana)), self.buyBanana)
    :addStep(Logic.AND(self.solihibShopOpen, Logic.NOT(self.monkeyNuts)), self.buyMonkeyNuts)
    :addStep(Logic.AND(pastGate, needSnacks), self.tradeSolihib)
    :addStep(pastGate, self.talkToMonkeysAgain)

  self.makeGreegrees = ConditionalStep:new(self, toMarim("Travel to Ape Atoll."), "Make the greegrees you're missing.")
    :addStep(Logic.AND(pastGate, self.guardBonesOnGround, Logic.NOT(gorillaCovered)), self.pickUpGuardBones)
    :addStep(Logic.AND(pastGate, Logic.NOT(gorillaCovered)), self.killMonkeyGuard)
    :addStep(Logic.AND(self.tutabShopOpen, needThreeTalismans), self.buyThreeTalismans)
    :addStep(Logic.AND(self.tutabShopOpen, needTwoTalismans), self.buyTwoTalismans)
    :addStep(Logic.AND(self.tutabShopOpen, needOneTalisman), self.buyTalisman)
    :addStep(Logic.AND(pastGate, needTalismans), self.tradeTutab)
    :addStep(Logic.AND(pastGate, self.archerBonesOnGround, Logic.NOT(ninjaCovered)), self.pickUpArcherBones)
    :addStep(Logic.AND(pastGate, Logic.NOT(ninjaCovered)), self.killMonkeyArcher)
    :addStep(Logic.AND(self.onApeAtoll, gorillaCovered, ninjaCovered, Logic.NOT(needTalismans)), self.climbDownLadder)

  self.atZooknock = ConditionalStep:new(self, self.teleportOut)
    :addStep(Logic.AND(self.zooknockWaiting, Logic.NOT(self.bonesGiven)), self.useBonesOnZooknock)
    :addStep(Logic.AND(self.zooknockWaiting, Logic.NOT(self.talismanGiven)), self.useTalismanOnZooknock)
    :addStep(self.zooknockWaiting, self.claimGreegree)
    :addStep(Logic.AND(self.zombieBonesOnGround, Logic.NOT(zombieCovered)), self.pickUpZombieBones)
    :addStep(Logic.NOT(zombieCovered), self.killMonkeyZombie)
    :addStep(Logic.AND(self.anyBones, self.talisman), self.talkToZooknock)

  self.getCorpse = ConditionalStep:new(self, toMarim("Travel to Crash Island."), "Kill a Big Snake on Crash Island for its corpse.")
    :addRequirements({ self.corpse, self.gatherSlots })
    :addStep(Logic.AND(self.inSnakePit, self.corpseOnGround, Logic.NOT(self.spareCorpses)), self.pickUpCorpse)
    :addStep(Logic.AND(self.inSnakePit, Logic.NOT(self.corpse)), self.killSnake)
    :addStep(self.inSnakePit, self.climbOutOfPit)
    :addStep(self.onCrashIsland, self.enterPit)
    :addStep(self.onApeAtoll, self.leaveApeAtoll)

  self.getRedBanana = ConditionalStep:new(self, toMarim("Travel to Ape Atoll."), "Get a red banana from the tree on the west coast.")
    :addRequirements({ self.hasBanana, self.rope, self.coins })
    :addStep(Logic.AND(self.ifabaShopOpen, Logic.NOT(self.rope)), self.buyRope)
    :addStep(Logic.AND(pastGate, Logic.NOT(self.rope)), self.tradeIfaba)
    :addStep(pastGate, self.useRopeOnTree)

  self.getNuts = ConditionalStep:new(self, toMarim("Travel to Ape Atoll."), "Get tchiki monkey nuts from the top of the agility course.")
    :addRequirements({ self.hasNuts })
    :addStep(Logic.AND(self.inNutCave, Logic.NOT(self.hasNuts)), self.pickNuts)
    :addStep(self.inNutCave, self.leaveNutCave)
    :addStep(Logic.AND(self.inAfterSwing, self.hasNuts), self.leaveCourse)
    :addStep(self.inTreeTop, self.crossMonkeybars)
    :addStep(self.inAfterStone, self.climbCourseTree)
    :addStep(self.inAfterBars, self.climbSkullSlope)
    :addStep(self.inAfterSwing, self.enterHole)
    :addStep(self.inAfterSlope, self.swingOnRope)
    :addStep(pastGate, self.stepOnStone)

  self.cook = ConditionalStep:new(self, toMarim("Travel to Ape Atoll."), "Cook the stuffed snake.")
    :addStep(Logic.AND(self.inCookingRoom, Logic.NOT(self.zombieWorn)), self.wearZombie)
    :addStep(self.inCookingRoom, self.cookSnake)
    :addStep(self.inTempleDungeon, self.enterCrack)
    :addStep(self.inNutCave, self.leaveNutCave)
    :addStep(self.inAfterSwing, self.leaveCourse)
    :addStep(pastGate, self.climbDownTrapdoor)

  self.feedAwowogei = ConditionalStep:new(
    self,
    RfdShared.goToFrozenRoom(self, "Use the stuffed snake on Awowogei in the Lumbridge Castle dining room.", self.useStuffedSnake),
    "Use the stuffed snake on Awowogei in the Lumbridge Castle dining room."
  ):addStep(Logic.OR(self.onApeAtoll, self.inTempleDungeon, self.inCookingRoom), self.teleportToLumbridge)

  self.freeAwowogei = ConditionalStep
    :new(self, self.getCorpse)
    :addRecommended(self.spareCorpses, self.spareSlices, self.sparePaste)
    :addStep(self.greegreeDropped, self.pickUpGreegree:copy())
    :addStep(self.stuffedSnake, self.feedAwowogei)
    :addStep(self.rawSnake, self.cook)
    :addStep(Logic.AND(self.corpse, self.slicedBanana, self.paste), self.stuffSnake)
    :addStep(self.redBanana, self.sliceBanana)
    :addStep(self.tchikiNuts, self.grindNuts)
    :addStep(Logic.AND(self.twoGreegrees, Logic.NOT(self.anyBones), Logic.NOT(self.zooknockWaiting)), self.combineGreegrees)
    :addStep(self.inSnakePit, self.getCorpse)
    :addStep(Logic.OR(self.inNutCave, Logic.AND(self.inAfterSwing, self.hasNuts)), self.getNuts)
    :addStep(self.inApeAtollDungeon, self.atZooknock)
    :addStep(Logic.OR(Logic.NOT(self.bananaAsked), Logic.NOT(self.nutsAsked)), self.askAgain)
    :addStep(Logic.AND(self.swapMenuShowing, Logic.NOT(self.swapMenuClosed)), self.closeSwapMenu)
    :addStep(Logic.AND(needGreegrees, Logic.NOT(self.swapChecked)), self.checkGreegrees)
    :addStep(Logic.NOT(gorillaCovered), self.makeGreegrees)
    :addStep(Logic.AND(pastGate, Logic.NOT(self.rope), Logic.NOT(self.hasBanana)), self.getRedBanana) --buy the rope on the way out
    :addStep(needGreegrees, self.makeGreegrees)
    :addStep(Logic.NOT(self.corpse), self.getCorpse)
    :addStep(Logic.NOT(self.hasBanana), self.getRedBanana)
    :addStep(Logic.NOT(self.hasNuts), self.getNuts)

  self.makeGreegrees:addSubSteps(self.checkGreegrees, self.closeSwapMenu, self.pickUpGuardBones, self.pickUpArcherBones)
  self.talkToZooknock:addSubSteps(self.useBonesOnZooknock, self.useTalismanOnZooknock, self.claimGreegree)
  self.killMonkeyZombie:addSubSteps(self.pickUpZombieBones)
  self.getRedBanana:addSubSteps(self.sliceBanana)
  self.getNuts:addSubSteps(self.grindNuts)
end

function FreeingKingAwowogei:loadSteps()
  return {
    [0] = self.inspectAwowogei,
    [5] = self.visitAwowogei,
    [10] = self.askMonkeys,
    [20] = self.freeAwowogei,
    [30] = self.freeAwowogei,
    [40] = self.freeAwowogei,
  }
end

function FreeingKingAwowogei:getRequiredItems() return self.itemReqs end

function FreeingKingAwowogei:getRecommendedItems() return self.itemRecs end

function FreeingKingAwowogei:getSkillRequirements() return self.skillReqs end

function FreeingKingAwowogei:getCombatRequirements()
  return {
    Combat:new("Monkey Guard, only for a gorilla greegree", monkeyGuard, 89),
    Combat:new("Monkey Archer, only for a ninja monkey greegree", monkeyArcher, 79),
    Combat:new("Monkey Zombie, only for a zombie monkey greegree", monkeyZombies, 77),
    Combat:new("Big Snake", bigSnake, 64),
  }
end

function FreeingKingAwowogei:getSections()
  return {
    Section:new("Starting out", {
      self.inspectAwowogei,
      self.visitAwowogei,
    }),
    Section:new("The wise monkeys", {
      self.askMonkeys,
      self.askAgain,
    }),
    Section:new("Greegrees", {
      self.makeGreegrees,
      self.killMonkeyZombie,
      self.talkToZooknock,
      self.combineGreegrees,
      self.teleportOut,
    }),
    Section:new("The ingredients", {
      self.getCorpse,
      self.getRedBanana,
      self.getNuts,
      self.stuffSnake,
    }),
    Section:new("Freeing King Awowogei", {
      self.cook,
      self.feedAwowogei,
    }),
  }
end

function FreeingKingAwowogei:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.COOKING, 10000),
    Reward:experience(SkillType.AGILITY, 10000),
    Reward:new("The Ape Atoll Teleport spell"),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingKingAwowogei:getReplayAction() return "Next subquest: Defeating the Culinaromancer" end

function FreeingKingAwowogei:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Defeating the Culinaromancer") end

return FreeingKingAwowogei
