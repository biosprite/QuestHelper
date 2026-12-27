--[[To reset:
!setvar ROVING_ELVES_QUEST 0
!setvar ROVING_ELVES_BITS 0
!setvar MOURNING_QUEST 0
!setvar MOURNING_QUEST_PART2 0
!setvar CATCON_1 0
!setvar WTL_VARP1 0
!setvar ME3_BASE 0
!setvar ME3_BASE2 0
!setvar ME3_BASE3 0
!setvar GLO3_VAR1 0
!setvar SEREN_PERM 0
!setvar SEREN_PERM_2 0
!setvar FOTG2_PERM 0

To meet the requirements:
!setvar ELENAQUEST 29
!setvar BIOHAZARD 16
!setvar UPASS 10
!setvar REGICIDE_QUEST 15
!setvar WATERFALL_QUEST 10

Quest also accounts for a rope rack being built, so if you wanna test it:
!setvar CONSTRUCTION_SHORTCUT_WATERFALL_ROPE_RACK 1
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  islwyn = { id = id.NPC.ROVING_BOWYER, loc = wp(2206, 3155, 0) },
  eluned = {
    id = { id.NPC.ROVING_FEMALE_WOODELF, id.NPC.ROVING_FEMALE_WOODELF_TEMP, id.NPC.ROVING_FEMALE_WOODELF_TEMP_1 },
    loc = wp(2208, 3160, 0),
  },
  aemad = { id = { id.NPC.AEMAD, id.NPC.KORTAN }, loc = wp(2614, 3295, 0) },
  mossGiant = { id = id.NPC.ROVING_MOSSGIANT, loc = wp(2540, 9846, 0) },
}

local loc = {
  oldCampForest1 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2238, 3148, 0) },
  oldCampForest2 = { id = id.Loc.REGICIDE_CROSS_OVER2, loc = wp(2235, 3148, 0) },
  oldCampForest3 = { id = id.Loc.REGICIDE_CROSS_OVER1, loc = wp(2232, 3148, 0) },
  tripwire1 = { id = id.Loc.REGICIDE_TRAP_TRIPWIRE, loc = wp(2220, 3153, 0) },
  tripwire2 = { loc = wp(2215, 3154, 0) },
  northForest1 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2216, 3161, 0) },
  northForest2 = { id = id.Loc.REGICIDE_CROSS_OVER2, loc = wp(2216, 3164, 0) },
  northForest3 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2216, 3167, 0) },
  clearingSticks = { id = id.Loc.REGICIDE_TRAP_WOODSPRING, loc = wp(2200, 3169, 0) },
  bank = { id = id.Loc.AREA_ARDOUGNE_BANK_BOOTH, loc = wp(2617, 3333, 0) },
  spade = { loc = wp(2566, 3330, 0) },
  tombstone = { id = id.Loc.GLARIALS_TOMBSTONE_WATERFALL_QUEST, loc = wp(2558, 3444, 0) },
  amuletChest = { id = { id.Loc.DI2_CHESTCLOSED_DARK, id.Loc.DI2_CHESTOPEN_DARK }, loc = wp(2530, 9844, 0) },
  raft = { id = id.Loc.LOGRAFT_WATERFALL_QUEST, loc = wp(2509, 3493, 0) },
  ropeRack = { id = id.Loc.SHORTCUT_ROPE_RACK_COMPLEAT, loc = wp(2514, 3493, 0) },
  rock = { id = id.Loc.CROSSING_ROCK_WATERFALL_QUEST, loc = wp(2512, 3468, 0) },
  deadTree = { id = id.Loc.OVERHANGING_TREE1_WATERFALL_QUEST, loc = wp(2512, 3465, 0) },
  waterfallDoor = { id = id.Loc.GL_WATERFALL_LEDGE_DOOR, loc = wp(2511, 3464, 0) },
  keyCrate = { id = id.Loc.BAXTORIAN_CRATE_WATERFALL_QUEST, loc = wp(2589, 9888, 0) },
  lockedDoor = { id = id.Loc.BAXTORIAN_DOOR_2_WATERFALL_QUEST, loc = wp(2568, 9893, 0) },
  passageKey = { loc = wp(2569, 9897, 0) },
  lastDoor = { id = id.Loc.BAXTORIAN_DOOR_2_WATERFALL_QUEST, loc = wp(2566, 9901, 0) },
}

local forestToSticks = {
  wp(2216, 3170, 0),
  wp(2210, 3177, 0),
  wp(2204, 3178, 0),
  wp(2201, 3178, 0),
  wp(2199, 3176, 0),
  wp(2199, 3169, 0),
  wp(2201, 3169, 0),
}

local antipoisons = {}
--all antipoison potions share a param, so no id list
---@class RovingElvesAntipoison: Requirement
local RovingElvesAntipoison = setmetatable({}, { __index = Requirement })
RovingElvesAntipoison.__index = RovingElvesAntipoison

function RovingElvesAntipoison:_check()
  local backpack = Inventory.Find(config.Inv.INV) --[[@as Inv?]]
  for _, slot in ipairs(backpack and backpack:GetSlots() or {}) do
    local objId = slot.obj and slot.obj.id or -1
    if objId >= 0 then
      if antipoisons[objId] == nil then
        local item = config.Obj.FromID(objId)
        local doses = item:HasParam(config.Param.POTION_STRUCT) and item:GetParamValue(config.Param.POTION_STRUCT)
        local info = doses and doses:HasParam(config.Param.POTION_INFO) and doses:GetParamValue(config.Param.POTION_INFO)
        antipoisons[objId] = info and info:GetParamValue(config.Param.POTION_INFO_ANTI_POISON) == 1 or false
      end
      if antipoisons[objId] then return true end
    end
  end
  return false
end

function RovingElvesAntipoison:indeterminate() return false end

--neither met nor unmet, so the step panel shows the row grey instead of red
---@class RovingElvesTombBan: Requirement
local RovingElvesTombBan = setmetatable({}, { __index = Requirement })
RovingElvesTombBan.__index = RovingElvesTombBan

function RovingElvesTombBan:_check() return nil end

---@class RovingElves: QuestHelper
local RovingElves = QuestHelper:new("Roving Elves", "ROVING_ELVES")

function RovingElves:setupZones()
  self.lodestoneArea = {
    Zone:new(wp(2239, 3121, 0), wp(2274, 3171, 0)),
    Zone:new(wp(2207, 3180, 0), wp(2233, 3197, 0)),
    Zone:new(wp(2229, 3153, 0), wp(2238, 3180, 0)),
    Zone:new(wp(2274, 3115, 0), wp(2283, 3128, 0)),
    Zone:new(wp(2249, 3114, 0), wp(2258, 3120, 0)),
    Zone:new(wp(2203, 3191, 0), wp(2212, 3202, 0)),
    Zone:new(wp(2225, 3175, 0), wp(2235, 3184, 0)),
    Zone:new(wp(2236, 3136, 0), wp(2238, 3145, 0)),
  }
  self.ambushArea = {
    Zone:new(wp(2212, 3119, 0), wp(2232, 3152, 0)),
    Zone:new(wp(2205, 3116, 0), wp(2217, 3130, 0)),
    Zone:new(wp(2233, 3125, 0), wp(2238, 3131, 0)),
    Zone:new(wp(2225, 3153, 0), wp(2228, 3159, 0)),
  }
  self.pastTripwire = {
    Zone:new(wp(2212, 3154, 0), wp(2221, 3160, 0)),
    Zone:new(wp(2217, 3153, 0), wp(2221, 3153, 0)),
  }
  self.catapultArea = {
    Zone:new(wp(2162, 3170, 0), wp(2202, 3197, 0)),
    Zone:new(wp(2145, 3136, 0), wp(2169, 3256, 0)),
    Zone:new(wp(2203, 3169, 0), wp(2224, 3179, 0)),
    Zone:new(wp(2170, 3142, 0), wp(2174, 3212, 0)),
    Zone:new(wp(2170, 3241, 0), wp(2172, 3256, 0)),
    Zone:new(wp(2203, 3180, 0), wp(2206, 3185, 0)),
    Zone:new(wp(2225, 3166, 0), wp(2227, 3170, 0)),
    Zone:new(wp(2175, 3156, 0), wp(2177, 3165, 0)),
    Zone:new(wp(2199, 3169, 0), wp(2201, 3169, 0)),
  }
  self.oldCampForest1Gap = Zone:new(wp(2236, 3148, 0), wp(2238, 3150, 0))
  self.oldCampForest2Gap = Zone:new(wp(2233, 3148, 0), wp(2235, 3150, 0))
  self.northForest1Gap = Zone:new(wp(2216, 3161, 0), wp(2218, 3163, 0))
  self.northForest2Gap = Zone:new(wp(2216, 3164, 0), wp(2218, 3168, 0))
  self.clearing = {
    Zone:new(wp(2201, 3154, 0), wp(2210, 3168, 0)),
    Zone:new(wp(2199, 3165, 0), wp(2200, 3165, 0)),
    Zone:new(wp(2202, 3169, 0), wp(2202, 3169, 0)),
  }
  self.elvesByTyrasCamp = Zone:new(wp(2199, 3154, 0), wp(2210, 3169, 0))
  self.elvesByLletya = Zone:new(wp(2280, 3140, 0), wp(2298, 3154, 0))
  self.glarialsTomb = Zone:new(wp(2524, 9801, 0), wp(2557, 9849, 0))
  self.raftIsland = Zone:new(wp(2510, 3476, 0), wp(2515, 3482, 0))
  self.treeIsland = Zone:new(wp(2510, 3465, 0), wp(2513, 3475, 0))
  self.ledge = Zone:new(wp(2510, 3462, 0), wp(2513, 3464, 0))
  self.waterfallDungeon = Zone:new(wp(2556, 9861, 0), wp(2595, 9920, 0))
  self.doorPassage = Zone:new(wp(2565, 9894, 0), wp(2570, 9901, 0))
  self.lastRoom = Zone:new(wp(2599, 9890, 0), wp(2608, 9916, 0))
end

function RovingElves:setupRequirements()
  self.inLodestoneArea = ZoneRequirement:new(self.lodestoneArea)
  self.inAmbushArea = ZoneRequirement:new(self.ambushArea)
  self.inPastTripwire = ZoneRequirement:new(self.pastTripwire)
  self.inCatapultArea = ZoneRequirement:new(self.catapultArea)
  self.inOldCampForest1 = ZoneRequirement:new(self.oldCampForest1Gap)
  self.inOldCampForest2 = ZoneRequirement:new(self.oldCampForest2Gap)
  self.inNorthForest1 = ZoneRequirement:new(self.northForest1Gap)
  self.inNorthForest2 = ZoneRequirement:new(self.northForest2Gap)
  self.inClearing = ZoneRequirement:new(self.clearing)
  self.inGlarialsTomb = ZoneRequirement:new(self.glarialsTomb)
  self.onRaftIsland = ZoneRequirement:new(self.raftIsland)
  self.onTreeIsland = ZoneRequirement:new(self.treeIsland)
  self.onLedge = ZoneRequirement:new(self.ledge)
  self.inWaterfallDungeon = ZoneRequirement:new(self.waterfallDungeon)
  self.inDoorPassage = ZoneRequirement:new(self.doorPassage)
  self.inLastRoom = ZoneRequirement:new(self.lastRoom)

  self.elvesCanBeReached = Logic.OR(
    Logic.AND(self.inClearing, NpcRequirement:new("Islwyn is in the clearing", npc.islwyn.id, self.elvesByTyrasCamp)),
    NpcRequirement:new("Islwyn is near Lletya", npc.islwyn.id, self.elvesByLletya)
  )
  self.rackBuilt = VarRequirement:new("CONSTRUCTION_SHORTCUT_WATERFALL_ROPE_RACK", 1)
  self.shopOpen = WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false)
  self.nothingWielded = WornRequirement:except("Nothing wielded", nil, { "MAINHAND", "OFFHAND" })
  self.seedOnGround = GroundItemRequirement:new(id.Obj.ROVING_OLD_CONSECRATION_SEED, self.glarialsTomb)

  self.agility56 = SkillRequirement:new(SkillType.AGILITY, 56, true, "56 Agility")
  self.tombBan = RovingElvesTombBan:new("No weapons, armour, runes or ammo")
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat"):setNote("For the Waterfall Dungeon")
  self.food = Requirement:new("Food")
  self.antipoison = RovingElvesAntipoison:new("Antipoison"):setDisplayItemId(id.Obj._4DOSEANTIPOISON):setNote("For the tripwire")
  self.toolBeltWeapon = Logic.OR(
    "Hatchet or pickaxe on your tool belt",
    VarRequirement:new("TOOLBELT_HATCHET", 1, "==", "VarPlayer", "Hatchet"),
    VarRequirement:new("TOOLBELT_PICKAXE", 1, "==", "VarPlayer", "Pickaxe")
  ):setNote("Weapon for the tomb")
  self.gamesNecklace = ItemRequirement:new("Games necklace", {
    id.Obj.NECKLACE_OF_MINIGAMES_8,
    id.Obj.NECKLACE_OF_MINIGAMES_7,
    id.Obj.NECKLACE_OF_MINIGAMES_6,
    id.Obj.NECKLACE_OF_MINIGAMES_5,
    id.Obj.NECKLACE_OF_MINIGAMES_4,
    id.Obj.NECKLACE_OF_MINIGAMES_3,
    id.Obj.NECKLACE_OF_MINIGAMES_2,
    id.Obj.NECKLACE_OF_MINIGAMES_1,
    id.Obj.NECKLACE_OF_MINIGAMES_CHARGED,
  }):setNote("Barbarian Outpost")

  self.pebble = ItemRequirement:new("Glarial's pebble", id.Obj.GLARIALS_PEBBLE_WATERFALL_QUEST)
  self.rope = ItemRequirement:new("Rope", id.Obj.ROPE):costs(18)
  self.ropeToBuy = self.rope:copy():hideConditioned(self.rackBuilt)
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE):includeToolBelt("TOOLBELT_SPADE")
  self.amulet = ItemRequirement:new("Glarial's amulet", id.Obj.GLARIALS_AMULET_WATERFALL_QUEST)
  self.key = ItemRequirement:new("A key", id.Obj.BAXTORIAN_KEY_WATERFALL_QUEST)
  self.seed = ItemRequirement:new("Consecration seed", id.Obj.ROVING_OLD_CONSECRATION_SEED)
  self.enchantedSeed = ItemRequirement:new("Consecration seed", id.Obj.ROVING_NEW_CONSECRATION_SEED):setHighlightInInventory()

  self.ropeCost = CostRequirement:new({ self.rope })
  self.oneFreeSlot = FreeInventorySlotRequirement:new(1)
  self.tombSlots = FreeSlotsRequirement:new({ self.ropeToBuy, self.spade, self.seed, self.amulet })
  self.fallsSlots = FreeSlotsRequirement:new({ self.rope, self.spade, self.amulet, self.key })

  self.needsBoughtRope = Logic.NOR(self.rope, self.rackBuilt)
  self.needsSupplies = Logic.OR(self.needsBoughtRope, Logic.NOT(self.spade))

  self.itemReqs = {
    self.pebble:copy():setObtainableDuringQuest(),
    self.ropeToBuy:copy():setObtainableDuringQuest(),
    self.spade:copy():setObtainableDuringQuest(),
    self.amulet:copy():setObtainableDuringQuest(),
    self.key:copy():setObtainableDuringQuest(),
  }
  self.itemRecs = { self.toolBeltWeapon, self.food, self.antipoison, self.gamesNecklace, self.combatGear }
end

function RovingElves:setupSteps()
  --the elves can leave mid-talk, so this step and waitForElves have the dialogs too
  self.teleportToTirannwn = DetailedStep:new(self, "Teleport to the Tirannwn lodestone."):addTele(Lodestones.Tirannwn):addDialogStep(
    "Accept quest",
    "Tell the truth?",
    "Maybe I could help.",
    "Shields are for wimps! Give me the bow!",
    "I don't like running and hiding behind mushrooms. Shield please!"
  )
  self.enterOldCampForest1 =
    LocStep:new(self, "Enter the dense forest west of the lodestone.", loc.oldCampForest1.id, loc.oldCampForest1.loc, self.agility56)
      :addCoords({ loc.oldCampForest1.loc })
  self.enterOldCampForest2 =
    LocStep:new(self, "Keep going west through the dense forest.", loc.oldCampForest2.id, loc.oldCampForest2.loc, self.agility56)
      :addCoords({ loc.oldCampForest2.loc })
  self.enterOldCampForest3 =
    LocStep:new(self, "Keep going west through the dense forest.", loc.oldCampForest3.id, loc.oldCampForest3.loc, self.agility56)
      :addCoords({ loc.oldCampForest3.loc })
  self.stepOverTripwire = LocStep:new(self, "Head north-west and step over the tripwire.", loc.tripwire1.id, loc.tripwire1.loc)
    :addCoords({ loc.tripwire1.loc, loc.tripwire2.loc })
    :addRecommended(self.antipoison)
  self.enterNorthForest1 = LocStep
    :new(self, "Enter the dense forest to the north.", loc.northForest1.id, loc.northForest1.loc, self.agility56)
    :addCoords({ loc.northForest1.loc })
  self.enterNorthForest2 =
    LocStep:new(self, "Keep going north through the dense forest.", loc.northForest2.id, loc.northForest2.loc, self.agility56)
      :addCoords({ loc.northForest2.loc })
  self.enterNorthForest3 =
    LocStep:new(self, "Keep going north through the dense forest.", loc.northForest3.id, loc.northForest3.loc, self.agility56)
      :addCoords({ loc.northForest3.loc })
  self.passClearingSticks = LocStep
    :new(self, "Pass the sticks to the west to enter the clearing.", loc.clearingSticks.id, loc.clearingSticks.loc)
    :addCoords({ loc.clearingSticks.loc })
    :addRoute(forestToSticks, true)
  self.waitForElves =
    DetailedStep:new(self, "Wait for Islwyn and Eluned to arrive, or hop worlds.", npc.islwyn.loc):hideArrow():addDialogStep(
      "Accept quest",
      "Tell the truth?",
      "Maybe I could help.",
      "Shields are for wimps! Give me the bow!",
      "I don't like running and hiding behind mushrooms. Shield please!"
    )

  local function toElves(step, text)
    return ConditionalStep:new(self, self.teleportToTirannwn, text)
      :addStep(self.elvesCanBeReached, step)
      :addStep(self.inClearing, self.waitForElves)
      :addStep(self.inLodestoneArea, self.enterOldCampForest1)
      :addStep(self.inOldCampForest1, self.enterOldCampForest2)
      :addStep(self.inOldCampForest2, self.enterOldCampForest3)
      :addStep(self.inAmbushArea, self.stepOverTripwire)
      :addStep(self.inPastTripwire, self.enterNorthForest1)
      :addStep(self.inNorthForest1, self.enterNorthForest2)
      :addStep(self.inNorthForest2, self.enterNorthForest3)
      :addStep(self.inCatapultArea, self.passClearingSticks)
  end

  self.talkToIslwyn = NpcStep:new(self, "Talk to Islwyn.", npc.islwyn.id, npc.islwyn.loc)
    :addDialogStep("Accept quest", "Tell the truth?", "Maybe I could help.")
  self.meetIslwyn = toElves(self.talkToIslwyn, "Talk to Islwyn in the clearing north-east of Tyras Camp.")
  self.talkToEluned = NpcStep:new(self, "Talk to Eluned.", npc.eluned.id, npc.eluned.loc)
  self.meetEluned = toElves(self.talkToEluned, "Talk to Eluned.")

  self.visitBank = LocStep
    :new(
      self,
      "Deposit all weapons, armour, runes, ammo, logs and summoning pouches.<br><br>Take Glarial's pebble. It should come up in a search from Diango.",
      loc.bank.id,
      loc.bank.loc,
      self.tombBan,
      self.tombSlots
    )
    :allowMultipleHighlights()
    :addTele()
  self.bankRow = DetailedStep:new(self, "Bank your combat gear and take Glarial's pebble."):addSubSteps(self.visitBank)
  self.tradeAemad = NpcStep:new(self, "Trade Aemad, south-west of the Ardougne lodestone.", npc.aemad.id, npc.aemad.loc, self.ropeCost)
    :setRightClick()
    :addTele()
  self.buyRope = ShopStep:new(self, "Buy a rope.", id.Obj.ROPE, npc.aemad.loc, self.ropeCost)
  self.takeSpade = ObjStep:new(
    self,
    "Take the spade in Edmond's garden in East Ardougne.<br><br>You can add it to your tool belt.",
    id.Obj.SPADE,
    loc.spade.loc
  ):addTele()
  self.getSupplies = ConditionalStep:new(self, self.takeSpade, "Get a rope and a spade in East Ardougne.")
    :addRequirements({ self.tombBan, self.tombSlots })
    :addStep(Logic.AND(self.needsBoughtRope, self.shopOpen), self.buyRope)
    :addStep(self.needsBoughtRope, self.tradeAemad)
  self.usePebbleOnTombstone = LocStep
    :new(
      self,
      "Use Glarial's pebble on her tombstone, north-west of the Fishing Guild.<br><br>You can't enter with weapons, armour, runes, ammo, logs, summoning pouches or a familiar. Food, potions and jewellery are fine.",
      loc.tombstone.id,
      loc.tombstone.loc,
      self.pebble,
      self.tombBan,
      self.tombSlots
    )
    :addIcon(id.Obj.GLARIALS_PEBBLE_WATERFALL_QUEST)
    :addRecommended(self.toolBeltWeapon, self.food)
    :addTele()
  self.tombstoneRow = DetailedStep:new(self, "Use Glarial's pebble on her tombstone."):addSubSteps(self.usePebbleOnTombstone)
  self.killMossGiant = NpcStep:new(
    self,
    "Kill a moss giant.<br><br>You can take a hatchet or pickaxe off your tool belt to wield.",
    npc.mossGiant.id,
    npc.mossGiant.loc,
    self.tombSlots
  ):addRecommended(self.food)
  self.takeSeed = ObjStep:new(self, "Take the consecration seed.", id.Obj.ROVING_OLD_CONSECRATION_SEED, npc.mossGiant.loc, self.tombSlots)
  self.mossGiantRow = DetailedStep:new(self, "Kill a moss giant and take the consecration seed.")
    :addSubSteps(self.killMossGiant, self.takeSeed)
  self.searchChest = LocStep:new(
    self,
    "Open and search the chest in the west room for Glarial's amulet.",
    loc.amuletChest.id,
    loc.amuletChest.loc,
    self.tombSlots
  )
  self.bringSeed = toElves(self.talkToEluned, "Take the seed to Eluned.")
  self.askForSeed = NpcStep:new(self, "Talk to Eluned to get the consecration seed back.", npc.eluned.id, npc.eluned.loc, self.oneFreeSlot)
  self.getSeedBack = toElves(self.askForSeed, "Talk to Eluned to get the consecration seed back.")
  self.seedRow = DetailedStep:new(self, "Take the seed to Eluned."):addSubSteps(self.bringSeed, self.getSeedBack)
  self.fetchSeed = ConditionalStep:new(self, self.usePebbleOnTombstone)
    :addStep(Logic.AND(self.inGlarialsTomb, self.seed, Logic.NOT(self.amulet)), self.searchChest)
    :addStep(self.seed, self.bringSeed)
    :addStep(Logic.AND(self.inGlarialsTomb, self.seedOnGround), self.takeSeed)
    :addStep(self.inGlarialsTomb, self.killMossGiant)
    :addStep(Logic.NAND(self.pebble, self.nothingWielded), self.visitBank)
    :addStep(self.needsSupplies, self.getSupplies)

  self.findAmulet = LocStep:new(self, "Search a bank for Glarial's amulet.", loc.bank.id, loc.bank.loc):allowMultipleHighlights():addTele()
  self.takeRope = LocStep:new(self, "Take a rope from the rope rack next to the log raft.", loc.ropeRack.id, loc.ropeRack.loc)
    :addCoords({ loc.ropeRack.loc })
    :addDialogStep("Barbarian Outpost")
    :addRecommended(self.gamesNecklace, self.combatGear, self.food)
    :addTele(Lodestones.Ardougne)
  self.boardRaft =
    LocStep:new(self, "Board the log raft behind the house above Baxtorian Falls, north-west of Ardougne.", loc.raft.id, loc.raft.loc)
      :addDialogStep("Barbarian Outpost")
      :addRecommended(self.gamesNecklace, self.combatGear, self.food)
      :addTele(Lodestones.Ardougne)
  self.prepareForFalls = ConditionalStep:new(self, self.boardRaft, "Board the log raft above Baxtorian Falls.")
    :addRequirements(self.fallsSlots)
    :addStep(Logic.NOT(self.amulet), self.findAmulet)
    :addStep(Logic.AND(self.needsBoughtRope, self.shopOpen), self.buyRope)
    :addStep(self.needsBoughtRope, self.tradeAemad)
    :addStep(Logic.NOT(self.spade), self.takeSpade)
    :addStep(Logic.NOT(self.rope), self.takeRope)
  self.useRopeOnRock = LocStep:new(self, "Use the rope on the rock to the south.", loc.rock.id, loc.rock.loc, self.rope)
    :addIcon(id.Obj.ROPE)
  self.useRopeOnTree = LocStep:new(self, "Use the rope on the dead tree.", loc.deadTree.id, loc.deadTree.loc, self.rope)
    :addIcon(id.Obj.ROPE)
  self.enterWaterfall = LocStep:new(self, "Enter the door in the waterfall.", loc.waterfallDoor.id, loc.waterfallDoor.loc, self.amulet)
    :addRecommended(self.food)
  self.waterfallRow = DetailedStep:new(self, "Use the rope to reach the door in the waterfall.")
    :addSubSteps(self.useRopeOnRock, self.useRopeOnTree, self.enterWaterfall)
  self.searchCrate =
    LocStep:new(self, "Take the east passage and search the crate for a key.", loc.keyCrate.id, loc.keyCrate.loc, self.oneFreeSlot)
  self.openLockedDoor = LocStep:new(
    self,
    "Take the west passage past the fire giants and open the locked door to the north.",
    loc.lockedDoor.id,
    loc.lockedDoor.loc,
    self.key
  ):addCoords({ loc.lockedDoor.loc })
  self.takePassageKey = ObjStep:new(self, "Take the key.", id.Obj.BAXTORIAN_KEY_WATERFALL_QUEST, loc.passageKey.loc, self.oneFreeSlot)
  self.openLastDoor = LocStep:new(self, "Open the door at the north end of the passage.", loc.lastDoor.id, loc.lastDoor.loc, self.key)
    :addCoords({ loc.lastDoor.loc })
  self.doorsRow = DetailedStep:new(self, "Go through the doors to the last room.")
    :addSubSteps(self.openLockedDoor, self.takePassageKey, self.openLastDoor)
  self.plantSeed = DetailedStep:new(self, "Plant the consecration seed.", nil, self.enchantedSeed, self.spade)
  self.consecrateTomb = ConditionalStep:new(self, self.prepareForFalls)
    :addStep(Logic.NOT(self.enchantedSeed), self.getSeedBack)
    :addStep(self.inLastRoom, self.plantSeed)
    :addStep(Logic.AND(self.inDoorPassage, self.key), self.openLastDoor)
    :addStep(self.inDoorPassage, self.takePassageKey)
    :addStep(Logic.AND(self.inWaterfallDungeon, self.key), self.openLockedDoor)
    :addStep(self.inWaterfallDungeon, self.searchCrate)
    :addStep(self.onLedge, self.enterWaterfall)
    :addStep(self.onTreeIsland, self.useRopeOnTree)
    :addStep(self.onRaftIsland, self.useRopeOnRock)

  self.claimReward = NpcStep:new(self, "Talk to Islwyn and choose a reward.", npc.islwyn.id, npc.islwyn.loc, self.oneFreeSlot)
    :addDialogStep("Shields are for wimps! Give me the bow!", "I don't like running and hiding behind mushrooms. Shield please!")
  self.returnToIslwyn = toElves(self.claimReward, "Return to Islwyn.")
end

function RovingElves:loadSteps()
  return {
    [0] = self.meetIslwyn,
    [1] = self.meetIslwyn,
    [2] = self.meetEluned,
    [3] = self.fetchSeed,
    [4] = self.consecrateTomb,
    [5] = self.returnToIslwyn,
  }
end

function RovingElves:getRequiredItems() return self.itemReqs end

function RovingElves:getRecommendedItems() return self.itemRecs end

function RovingElves:getSkillRequirements() return { SkillRequirement:new(SkillType.AGILITY, 56, true) } end

function RovingElves:getCombatRequirements() return { Combat:new("Moss giant", npc.mossGiant.id, 24) } end

function RovingElves:getSections()
  return {
    Section:new("The roving elves", { self.meetIslwyn, self.meetEluned }, {}, { self.antipoison }),
    Section:new(
      "Glarial's tomb",
      { self.bankRow, self.getSupplies, self.tombstoneRow, self.mossGiantRow, self.searchChest, self.seedRow },
      { self.pebble, self.ropeToBuy, self.spade, self.tombBan },
      { self.toolBeltWeapon, self.food, self.antipoison }
    ),
    Section:new(
      "Baxtorian Falls",
      { self.prepareForFalls, self.waterfallRow, self.searchCrate, self.doorsRow, self.plantSeed, self.returnToIslwyn },
      { self.enchantedSeed, self.ropeToBuy, self.spade, self.amulet },
      { self.gamesNecklace, self.combatGear, self.food, self.antipoison }
    ),
  }
end

function RovingElves:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.STRENGTH, 10000),
    Reward:new("A used crystal bow or crystal ward (20% charged)"),
  }
end

return RovingElves
