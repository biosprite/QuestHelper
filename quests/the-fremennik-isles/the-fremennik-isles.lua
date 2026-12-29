--[[
To reset:
!setvar FRIS_QUEST 0
!setvar FRIS_TASK 0
!setvar FRIS_M_B3 0
!setvar FRIS_M_B4 0
!setvar FRISD_OREMERCHANT_TAXCOLLECTED 0
!setvar FRISD_WEAPONMERCHANT_TAXCOLLECTED 0
!setvar FRISD_PUB_TAXCOLLECTED 0
!setvar FRISD_COOK_TAXCOLLECTED 0
!setvar FRISD_ARMOURMERCHANT_TAXCOLLECTED 0
!setvar FRISD_FISHMONGER_TAXCOLLECTED 0
]]

local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FollowerRequirement = require("src/requirements/follower")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local ShopStep = require("src/steps/shop")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarCountRequirement = require("src/requirements/varcount")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPCs
local MORD_RELLEKKA = wp(2644, 3709, 0)
local MARIA_RELLEKKA = wp(2644, 3710, 0)
local MORD_JATIZSO = wp(2420, 3781, 0)
local MARIA_NEITIZNOT = wp(2311, 3781, 0)
local GJUKI = wp(2407, 3804, 0)
local SLUG = wp(2335, 3811, 0)
local MAWNIS = wp(2335, 3800, 0)
local HRING = wp(2397, 3797, 0)
local RAUM = wp(2395, 3797, 0)
local SKULI = wp(2395, 3804, 0)
local VANLIGGA = wp(2405, 3813, 0)
local KEEPA = wp(2417, 3816, 0)
local FLOSI = wp(2418, 3813, 0)
local THAKKRAD = wp(2334, 3798, 0)
local JOFRIDR = wp(2335, 3806, 0)
local YAKS = wp(2323, 3793, 0)
local TROLLS = wp(2390, 10280, 1)
local TROLL_KING = wp(2386, 10249, 1)

-- Locations
local JESTER_CHEST = wp(2407, 3800, 0)
local TUNA_SPOT = wp(2414, 3783, 0)
local MINE_ENTRANCE = wp(2396, 3812, 0)
local MINE_STAIRS = wp(2406, 10188, 0)
local MINE_ROCKS = wp(2420, 10191, 0)
local ARCTIC_PINES = wp(2351, 3830, 0)
local WOODCUTTING_STUMP = wp(2351, 3830, 0)
local SPINNING_WHEEL = wp(2352, 3794, 0)
local WEST_BRIDGE = wp(2314, 3840, 0)
local EAST_BRIDGE = wp(2355, 3840, 0)
local TROLL_CAVE_ENTRANCE = wp(2402, 3890, 0)
local KING_BRIDGE = wp(2385, 10263, 1)
local KING_BRIDGE_BACK = wp(2385, 10260, 1)
local TROLL_CAVE_EXIT = wp(2394, 10301, 1)

local GJUKI_ID = id.NPC.FRIS_R_KING
local SLUG_ID = id.NPC.FRIS_SPYMASTER
local MORD_ID = id.NPC.FRIS_R_FERRYMAN_RELLEKKA
local MORD_JATIZSO_ID = id.NPC.FRIS_R_FERRYMAN_IZSO
local MARIA_ID = id.NPC.FRIS_R_FERRY_RELLIKKA
local MARIA_NEITIZNOT_ID = id.NPC.FRIS_R_FERRY_IZNOT
local MAWNIS_IDS = { id.NPC.FRIS_R_BURGHER, id.NPC.FRIS_R_BURGHER_NOCROWN }
local ICE_TROLL_IDS = {
  id.NPC.FRIS_BABY_TROLL,
  id.NPC.FRIS_TROLLM,
  id.NPC.FRIS_TROLLF,
  id.NPC.FRIS_BABY_TROLL_LOWXP,
  id.NPC.FRIS_TROLLM_LOWXP,
  id.NPC.FRIS_TROLLF_LOWXP,
  id.NPC.FRIS_TROLL_BODYGUARD_LOWXP,
}
local TROLL_KING_ID = id.NPC.FRIS_TROLL_KING_TRUE
local THAKKRAD_ID = id.NPC.FRIS_R_ENGINEER
local JOFRIDR_ID = id.NPC.FRISB_N_STO
local TROLL_CAVE_EXIT_IDS =
  { id.Loc.FRIS_MINE_WALL_NURSE_ENTRANCE_ONE, id.Loc.FRIS_MINE_WALL_NURSE_ENTRANCE_TWO, id.Loc.FRIS_MINE_WALL_NURSE_ENTRANCE_THREE }
local TUNA_SPOT_ID = id.NPC.JATIZSO_RAREFISH_HARPOON
local COAL_ROCK_IDS =
  { id.Loc.MINING_ROCK_COAL_LARGE_DARKGREY, id.Loc.MINING_ROCK_COAL_SMALL_DARKGREY_01, id.Loc.MINING_ROCK_COAL_SMALL_DARKGREY_02 }
local MITHRIL_ROCK_IDS = {
  id.Loc.MINING_ROCK_MITHRIL_LARGE_DARKGREY,
  id.Loc.MINING_ROCK_MITHRIL_SMALL_DARKGREY_01,
  id.Loc.MINING_ROCK_MITHRIL_SMALL_DARKGREY_02,
}

-- The two islands: the ferry there from the northern Rellekka pier, the ferry back to Rellekka, and
-- the other island, which is only reached through Rellekka.
local JATIZSO = {
  to = {
    text = "Travel to Jatizso with Mord Gunnars on the northern Rellekka pier.",
    npc = MORD_ID,
    coord = MORD_RELLEKKA,
    option = "Can you ferry me to Jatizso?",
  },
  back = {
    text = "Travel back to Rellekka with Mord Gunnars.",
    npc = MORD_JATIZSO_ID,
    coord = MORD_JATIZSO,
    option = "Can you ferry me to Rellekka?",
  },
}
local NEITIZNOT = {
  to = { text = "Travel to Neitiznot with Maria Gunnars on the northern Rellekka pier.", npc = MARIA_ID, coord = MARIA_RELLEKKA },
  back = { text = "Travel back to Rellekka with Maria Gunnars.", npc = MARIA_NEITIZNOT_ID, coord = MARIA_NEITIZNOT },
}
JATIZSO.other, NEITIZNOT.other = NEITIZNOT, JATIZSO

-- The silly jester outfit, with the chest's option for each piece
local JESTER_OUTFIT = {
  { name = "Silly jester hat", id = id.Obj.FRISD_JESTER_HAT, option = "Take the jester's hat." },
  { name = "Silly jester top", id = id.Obj.FRISD_JESTER_TOP, option = "Take the jester's top." },
  { name = "Silly jester tights", id = id.Obj.FRISD_JESTER_LEGS, option = "Take the jester's tights." },
  { name = "Silly jester boots", id = id.Obj.FRISD_JESTER_BOOTS, option = "Take the jester's boots." },
}

-- The ore Gjuki asks for depends on your Mining level
local COAL_MINING_LEVEL = 11
local MITHRIL_MINING_LEVEL = 55
-- Only the pines around the stump north of the town, not the ones south of it
local PINE_GROVE_RANGE = 3
-- Each bridge takes 4 split logs and 4 ropes, the two of them 8 of each
local PER_BRIDGE = 4
local BRIDGE_MATERIALS = 2 * PER_BRIDGE
local SHIELD_LOGS_NEEDED = 2
local SHIELD_ROPES_NEEDED = 1
local TOP_HIDES = 2
local LEGS_HIDES = 1
-- The top and the legs, each using up a thread
local ARMOUR_PIECES = 2
local TROLLS_NEEDED = 10
local TUNA_FISHING_LEVEL = 35
-- FRIS_QUEST once Mawnis has seen the yak-hide armour and asks for the shield
local SHIELD_STAGE = 290
local PAY_UP_OPTION = "But rules are rules. Pay up!"
local PAY_UP_OPTION_COMMA = "But, rules are rules. Pay up!"

-- The first tax round, in the guide's order. Taxpayers without an option use PAY_UP_OPTION.
local SHOP_TAX = {
  {
    npc = id.NPC.FRISD_OREMERCHANT,
    coord = HRING,
    var = "FRISD_OREMERCHANT_TAXCOLLECTED",
    text = "Collect 8,000 coins of tax from Hring Hring in the south-westernmost house.",
  },
  {
    npc = id.NPC.FRISD_WEAPONMERCHANT,
    coord = SKULI,
    var = "FRISD_WEAPONMERCHANT_TAXCOLLECTED",
    text = "Collect 6,000 coins of tax from Skuli Myrka, north of Hring.",
    option = PAY_UP_OPTION_COMMA,
  },
  {
    npc = id.NPC.FRISD_IZSO_LANDLADY,
    coord = VANLIGGA,
    var = "FRISD_PUB_TAXCOLLECTED",
    text = "Pay Vanligga Gastfrihet's 5,000 coin tax for her, north of the king's palace. You get it back after the quest.",
    option = "I suppose I could pay the tax for you.",
  },
  {
    npc = id.NPC.FRISD_COOK,
    coord = KEEPA,
    var = "FRISD_COOK_TAXCOLLECTED",
    text = "Collect 5,000 coins of tax from Keepa Kettilon, east of Vanligga.",
  },
}

-- The second round takes 1,000 coins from everyone with a beard. It reuses the tax vars, which reset in between.
local BEARD_TAX = {
  {
    npc = id.NPC.FRISD_OREMERCHANT,
    coord = HRING,
    var = "FRISD_OREMERCHANT_TAXCOLLECTED",
    text = "Collect 1,000 coins of beard tax from Hring Hring in the south-westernmost house.",
  },
  {
    npc = id.NPC.FRISD_ARMOURMERCHANT,
    coord = RAUM,
    var = "FRISD_ARMOURMERCHANT_TAXCOLLECTED",
    text = "Collect 1,000 coins of beard tax from Raum Urda-Stein, in the house with Hring.",
  },
  {
    npc = id.NPC.FRISD_WEAPONMERCHANT,
    coord = SKULI,
    var = "FRISD_WEAPONMERCHANT_TAXCOLLECTED",
    text = "Collect 1,000 coins of beard tax from Skuli Myrka, north of Raum and Hring.",
  },
  {
    npc = id.NPC.FRISD_COOK,
    coord = KEEPA,
    var = "FRISD_COOK_TAXCOLLECTED",
    text = "Collect 1,000 coins of beard tax from Keepa Kettilon in the north-easternmost house.",
  },
  {
    npc = id.NPC.FRISD_FISHMERCHANT,
    coord = FLOSI,
    var = "FRISD_FISHMONGER_TAXCOLLECTED",
    text = "Collect 1,000 coins of beard tax from Flosi Dalksson, in the house with Keepa.",
  },
}

---@class FremennikIsles: QuestHelper
local FremennikIsles = QuestHelper:new("The Fremennik Isles", "FREMENNIK_ISLES")

function FremennikIsles:setupZones()
  self.neitiznot = {
    Zone:new(wp(2304, 3775, 0), wp(2368, 3842, 0)),
    Zone:new(wp(2304, 3775, 1), wp(2368, 3842, 1)),
    Zone:new(wp(2304, 3775, 2), wp(2368, 3842, 2)),
    Zone:new(wp(2368, 3823, 0), wp(2383, 3842, 0)),
    Zone:new(wp(2306, 3843, 0), wp(2431, 3907, 0)),
  }
  self.jatizso = {
    Zone:new(wp(2369, 3777, 0), wp(2432, 3825, 0)),
    Zone:new(wp(2402, 3825, 0), wp(2434, 3842, 0)),
    Zone:new(wp(2369, 3777, 2), wp(2432, 3825, 2)),
    Zone:new(wp(2402, 3825, 2), wp(2434, 3842, 2)),
  }
  self.jatizsoMine = Zone:new(wp(2372, 10177, 0), wp(2427, 10235, 0))
  self.trollCave = Zone:new(wp(2373, 10263, 1), wp(2412, 10300, 1))
  self.kingCave = Zone:new(wp(2374, 10242, 1), wp(2396, 10261, 1))
  -- Where the player stands while repairing a bridge
  self.bridgeRepairSpots = {
    Zone:new(wp(2314, 3841, 0), wp(2314, 3846, 0)),
    Zone:new(wp(2355, 3841, 0), wp(2355, 3846, 0)),
  }
end

function FremennikIsles:setupRequirements()
  self.canFishTuna = SkillRequirement:new(SkillType.FISHING, TUNA_FISHING_LEVEL)
  self.tuna = ItemRequirement:new("Raw tuna", id.Obj.RAW_TUNA):setHighlightInInventory(true)
  self.coalLevel = SkillRequirement:new(SkillType.MINING, COAL_MINING_LEVEL)
  self.mithrilLevel = SkillRequirement:new(SkillType.MINING, MITHRIL_MINING_LEVEL)
  local coalOnly = Logic.AND(self.coalLevel, Logic.NOT(self.mithrilLevel))
  -- The Jatizso mine only has coal and mithril, so tin has to be brought. The coal and mithril
  -- levels are the levels Gjuki asks them at, so they can always be mined there.
  self.tinOre = ItemRequirement:new("Tin ore (1-10 Mining), can be noted", { id.Obj.TIN_ORE, id.Obj.CERT_TIN_ORE }, 8)
    :hideConditioned(self.coalLevel)
  self.coal = ItemRequirement:new("Coal (11-54 Mining), can be noted", { id.Obj.COAL, id.Obj.CERT_COAL }, 7)
    :hideConditioned(Logic.NOT(coalOnly))
    :setObtainableDuringQuest()
  self.mithrilOre = ItemRequirement:new("Mithril ore (55+ Mining), can be noted", { id.Obj.MITHRIL_ORE, id.Obj.CERT_MITHRIL_ORE }, 6)
    :hideConditioned(Logic.NOT(self.mithrilLevel))
    :setObtainableDuringQuest()
  -- Gjuki only takes the ore that matches your Mining level
  self.oreForLevel = Logic.OR(
    Logic.AND(Logic.NOT(self.coalLevel), self.tinOre),
    Logic.AND(coalOnly, self.coal),
    Logic.AND(self.mithrilLevel, self.mithrilOre)
  )
  self.westBridgeRepaired = VarRequirement:new("FRIS_M_B3", 1)
  self.eastBridgeRepaired = VarRequirement:new("FRIS_M_B4", 1)
  self.bridgesRepaired = Logic.AND(self.westBridgeRepaired, self.eastBridgeRepaired)
  self.armourShown = VarRequirement:new("FRIS_QUEST", SHIELD_STAGE, ">=")
  -- The materials still needed for the bridges not yet repaired. The amounts here and below are updated in tick.
  self.splitLogs = ItemRequirement:new("Split log", id.Obj.ARCTIC_PINE_SPLIT, BRIDGE_MATERIALS)
    :hideConditioned(self.bridgesRepaired)
    :setObtainableDuringQuest()
  self.ropes = ItemRequirement:new("Rope", id.Obj.ROPE, BRIDGE_MATERIALS):hideConditioned(self.bridgesRepaired):setObtainableDuringQuest()
  self.bridgeLogs = ItemRequirement:new("Split log", id.Obj.ARCTIC_PINE_SPLIT, PER_BRIDGE)
  self.bridgeRopes = ItemRequirement:new("Rope", id.Obj.ROPE, PER_BRIDGE)
  self.yakTop = ItemRequirement:new("Yak-hide armour (top)", id.Obj.YAK_HIDE_ARMOUR_BODY):includeWorn():setObtainableDuringQuest()
  self.yakLegs = ItemRequirement:new("Yak-hide armour (legs)", id.Obj.YAK_HIDE_ARMOUR_GREAVES):includeWorn():setObtainableDuringQuest()
  self.shield = ItemRequirement:new("Neitiznot shield", id.Obj.FREMMENIK_ROUND_SHIELD):includeWorn():setObtainableDuringQuest()
  self.armourCrafted = Logic.AND(self.yakTop, self.yakLegs)
  -- A thread for each armour piece not yet crafted, updated in tick
  self.thread = ItemRequirement:new("Thread", id.Obj.THREAD, ARMOUR_PIECES)
    :hideConditioned(Logic.OR(self.armourShown, self.armourCrafted))
    :setObtainableDuringQuest()
  self.bronzeNail = ItemRequirement:new("Bronze nails", id.Obj.NAILS_BRONZE):setObtainableDuringQuest()
  self.itemReqs = {
    self.tuna,
    self.tinOre,
    self.coal,
    self.mithrilOre,
    self.splitLogs,
    self.ropes,
    self.yakTop,
    self.yakLegs,
    self.shield,
  }

  self.combatGear = Requirement:new("Melee gear, food and prayer potions for the ice trolls and their king")
  self.protectPrayers = Requirement:new("43 Prayer for the protection prayers")
  self.teleport = Requirement:new("An emergency teleport")
  self.itemRecs = { self.combatGear, self.protectPrayers, self.teleport }
  self.shieldWorn = ItemRequirement:new("Neitiznot shield", id.Obj.FREMMENIK_ROUND_SHIELD):equipped()
  self.yakTopWorn = ItemRequirement:new("Yak-hide armour (top)", id.Obj.YAK_HIDE_ARMOUR_BODY):equipped()
  self.yakLegsWorn = ItemRequirement:new("Yak-hide armour (legs)", id.Obj.YAK_HIDE_ARMOUR_GREAVES):equipped()
  self.battleRecs = { self.shieldWorn, self.yakTopWorn, self.yakLegsWorn, self.protectPrayers }
  -- What each piece is good for is only said in the section's list, it is too much for a step
  local meleeNote = "Greatly reduces the Melee damage of ice troll males, runts and grunts"
  self.battleGearNoted = {
    self.shieldWorn:copy():setNote("Greatly reduces the Ranged damage of ice troll females"),
    self.yakTopWorn:copy():setNote(meleeNote),
    self.yakLegsWorn:copy():setNote(meleeNote),
  }

  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 40, true),
    SkillRequirement:new(SkillType.CONSTRUCTION, 20, true),
    SkillRequirement:new(SkillType.CRAFTING, 46, true),
    SkillRequirement:new(SkillType.WOODCUTTING, 56, true),
  }

  local outfit, worn = {}, {}
  for _, piece in ipairs(JESTER_OUTFIT) do
    outfit[#outfit + 1] = ItemRequirement:new(piece.name, piece.id):includeWorn()
    worn[#worn + 1] = ItemRequirement:new(piece.name, piece.id):equipped()
  end
  self.hasJesterOutfit = Logic.AND(table.unpack(outfit))
  self.jesterWorn = Logic.AND(table.unpack(worn)):setName("Silly jester outfit (equipped)")
  -- The outfit only counts while all of it is worn, so one piece off is enough
  self.jesterNotWorn = Logic.NOT(self.jesterWorn):setName("Silly jester outfit not fully worn")
  self.emptyHands = WornRequirement:except("Nothing in your hands", nil, { "MAINHAND", "OFFHAND" })
  -- Neither Mawnis's show nor the troll cave allows a follower or pet
  self.noFollower = FollowerRequirement:none()
  -- At the peak of the bridge materials, the jester outfit is carried with everything the yaks and pines give
  local hairCount = BRIDGE_MATERIALS + SHIELD_ROPES_NEEDED
  local hideCount = TOP_HIDES + LEGS_HIDES
  local slots = #JESTER_OUTFIT + BRIDGE_MATERIALS + hairCount + hideCount
  self.bridgeInventory = Requirement:new(
    formatStr(
      "{} inventory slots for the jester outfit, {} split logs, {} yak hair or ropes and {} yak-hides",
      slots,
      BRIDGE_MATERIALS,
      hairCount,
      hideCount
    )
  )
  self.decree = ItemRequirement:new("Royal decree", id.Obj.FRISD_RECIEPT)
  self.arcticLogs = ItemRequirement:new("Arctic pine logs", id.Obj.ARCTIC_PINE_LOG)
  self.shieldLogs = ItemRequirement:new("Arctic pine logs", id.Obj.ARCTIC_PINE_LOG, SHIELD_LOGS_NEEDED)
  self.yakHair = ItemRequirement:new("Yak hair", id.Obj.YAK_HAIR)
  self.yakHides = ItemRequirement:new("Yak-hide", id.Obj.YAK_HIDE)
  self.curedHides = ItemRequirement:new("Cured yak-hide", id.Obj.YAK_HIDE_CURED):setHighlightInInventory(true)
  self.head = ItemRequirement:new("Decapitated head", id.Obj.FRISR_TROLLKINGHEAD)

  self.onNeitiznot = ZoneRequirement:new(self.neitiznot)
  self.onJatizso = ZoneRequirement:new(self.jatizso)
  self.inJatizsoMine = ZoneRequirement:new(self.jatizsoMine)
  self.inTrollCave = ZoneRequirement:new(self.trollCave)
  self.inKingCave = ZoneRequirement:new(self.kingCave)

  self.lostDecree = Logic.NOT(self.decree)
  self.needsTuna = Logic.AND(self.canFishTuna, Logic.NOT(self.tuna))
  self.needsOre = Logic.AND(self.coalLevel, Logic.NOT(self.oreForLevel))

  self.needsSplitLogs = Logic.NOT(self.splitLogs)
  self.bridgeMaterialsMissing = Logic.NOT(Logic.AND(self.splitLogs, self.ropes))
  -- The repair takes the materials a moment before the bridge counts as repaired
  self.atBridge = ZoneRequirement:new(self.bridgeRepairSpots)
  -- Logs count whether they are split yet or not
  self.allLogsChopped =
    ItemRequirement:new("Arctic pine or split logs", { id.Obj.ARCTIC_PINE_LOG, id.Obj.ARCTIC_PINE_SPLIT }, BRIDGE_MATERIALS)

  -- The nails for the shield are only bought on the trip for the armour's thread
  self.noArmourCrafted = Logic.AND(Logic.NOT(self.yakTop), Logic.NOT(self.yakLegs))
  self.needsYakTop = Logic.NOT(self.yakTop)
  self.needsThread = Logic.NOT(self.thread)
  self.needsNails = Logic.NOT(self.bronzeNail)
  self.needsArmourSupplies = Logic.OR(self.needsThread, Logic.AND(self.noArmourCrafted, self.needsNails))
  -- Everything the yaks still have to give for the rest of the quest: hair for the ropes of the bridges
  -- not yet repaired and for the shield's rope, and hides for the armour pieces not yet crafted. Ropes
  -- count as hair and cured hides as hides.
  self.yakHairLeft = ItemRequirement:new("Yak hair or rope", { id.Obj.YAK_HAIR, id.Obj.ROPE }, hairCount)
    :hideConditioned(Logic.AND(self.bridgesRepaired, self.shield))
  self.yakHidesLeft = ItemRequirement:new("Yak-hide or cured yak-hide", { id.Obj.YAK_HIDE, id.Obj.YAK_HIDE_CURED }, hideCount)
    :hideConditioned(Logic.OR(self.armourShown, self.armourCrafted))
  self.needsYakDrops = Logic.NOT(Logic.AND(self.yakHairLeft, self.yakHidesLeft))
  self.ropesLeft = ItemRequirement:new("Rope", id.Obj.ROPE, hairCount)
  self.needsMoreRopes = Logic.NOT(self.ropesLeft)
  self.supplyShopOpen = WidgetRequirement:new("interface", id.Interface.SHOP_MAIN, true, false)
  -- The show runs in an instance of Mawnis's hall, the only instance at the show stages
  self.inJesterShow = RegionRequirement:new()

  -- FRIS_TASK counts the trolls still to kill down from 10, so the kills are what it has gone down by
  self.trollKills = VarCountRequirement:new("Ice trolls killed", "FRIS_TASK", TROLLS_NEEDED)
  function self.trollKills:count() return TROLLS_NEEDED - math.min(self.var and self.var.value or TROLLS_NEEDED, TROLLS_NEEDED) end
  self.trollsKilled = Logic.AND(self.inTrollCave, self.trollKills)
end

---@return Requirement[]
function FremennikIsles:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function FremennikIsles:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function FremennikIsles:getSkillRequirements() return self.skillReqs end

---What `tick` reads and the Mining levels the shown ore depends on, kept up to date in every stage
---@return Requirement[]
function FremennikIsles:getWatchedRequirements()
  return {
    self.westBridgeRepaired,
    self.eastBridgeRepaired,
    self.armourShown,
    self.canFishTuna,
    self.coalLevel,
    self.mithrilLevel,
  }
end

---@return CombatEncounter[]
function FremennikIsles:getCombatRequirements()
  return {
    Combat:new(formatStr("{} ice trolls (level 53-68)", TROLLS_NEEDED), ICE_TROLL_IDS),
    Combat:new("Ice Troll King", TROLL_KING_ID, 91),
  }
end

---Brings the amounts still needed up to date with the bridges repaired and the shield and armour made
function FremennikIsles:tick()
  local bridgeMaterials = (self.westBridgeRepaired:check() and 0 or PER_BRIDGE) + (self.eastBridgeRepaired:check() and 0 or PER_BRIDGE)
  local hair = bridgeMaterials + (self.shield:check() and 0 or SHIELD_ROPES_NEEDED)
  local hides, threads = 0, 0
  if not self.armourShown:check() then
    local topLeft, legsLeft = not self.yakTop:check(), not self.yakLegs:check()
    hides = (topLeft and TOP_HIDES or 0) + (legsLeft and LEGS_HIDES or 0)
    -- each piece uses up a thread
    threads = (topLeft and 1 or 0) + (legsLeft and 1 or 0)
  end
  self.splitLogs:setQuantity(bridgeMaterials)
  self.ropes:setQuantity(bridgeMaterials)
  self.allLogsChopped:setQuantity(bridgeMaterials)
  self.yakHairLeft:setQuantity(hair)
  self.ropesLeft:setQuantity(hair)
  self.yakHidesLeft:setQuantity(hides)
  self.curedHides:setQuantity(hides)
  self.yakHides:setQuantity(math.max(hides - (self.curedHides:inventoryCount() or 0), 0))
  self.thread:setQuantity(threads)
  self.tuna:setObtainableDuringQuest(self.canFishTuna:check())
  QuestHelper.tick(self)
end

---Routes the player to a step on an island: by ferry from Rellekka, back to Rellekka first from the
---other island, or up out of the Jatizso mine. Neitiznot includes the troll lands north of it.
---@param island table JATIZSO or NEITIZNOT
---@param step Step
---@param owner Step? The step shown in the sidebar for the route, defaulting to the given step
---@return ConditionalStep
function FremennikIsles:viaIsland(island, step, owner)
  local function ferry(f) return NpcStep:new(self, f.text, f.npc, f.coord):addDialogStep(f.option) end
  local travel = ferry(island.to)
  local leave = ferry(island.other.back)
  local leaveMine = LocStep:new(self, "Climb the stairs up out of the mine.", id.Loc.FRISD_IZSO_SPIRAL_STAIRS, MINE_STAIRS)
  local row = owner or step
  row:addSubSteps(travel, leave, leaveMine)
  local on = { [JATIZSO] = self.onJatizso, [NEITIZNOT] = self.onNeitiznot }
  return ConditionalStep:new(self, travel):addStep(on[island], step):addStep(on[island.other], leave):addStep(self.inJatizsoMine, leaveMine)
end

---A round of tax collecting: one row, with a step per taxpayer as sub-steps. The first taxpayer in
---the guide's order who hasn't paid is next, then the report to Gjuki.
---@param text string
---@param taxpayers table[]
---@param report Step
---@return Step row
---@return ConditionalStep route
function FremennikIsles:taxRound(text, taxpayers, report)
  local row = Step:new(self, text)
  local collect = ConditionalStep:new(self, report)
  local unpaid = {}
  for _, taxpayer in ipairs(taxpayers) do
    local step = NpcStep:new(self, taxpayer.text, taxpayer.npc, taxpayer.coord):addDialogStep(taxpayer.option or PAY_UP_OPTION)
    row:addSubSteps(step)
    local notPaid = Logic.NOT(VarRequirement:new(taxpayer.var, 1))
    unpaid[#unpaid + 1] = notPaid
    collect:addStep(notPaid, step)
  end
  -- Once everyone paid, the way back to Gjuki belongs to the report's row
  local route = ConditionalStep:new(self, self:viaIsland(JATIZSO, report))
    :addStep(Logic.OR(table.unpack(unpaid)), self:viaIsland(JATIZSO, collect, row))
  return row, route
end

---Searching the chest behind Gjuki's throne for the silly jester outfit.
---@param text string
---@return LocStep
function FremennikIsles:jesterChestStep(text)
  local step = LocStep:new(self, text, { id.Loc.FRIS_CHEST_CLOSED, id.Loc.FRIS_CHEST_OPEN }, JESTER_CHEST)
  for _, piece in ipairs(JESTER_OUTFIT) do
    step:addDialogStep(piece.option)
  end
  return step
end

---The outfit can be lost or banked at any point, the chest behind Gjuki's throne hands out another.
---@param step Step A step on Neitiznot for which the outfit is needed
---@param getOutfit Step? The row taking the outfit for the first time. Otherwise a replacement is a sub-step of the given step.
---@return ConditionalStep
function FremennikIsles:withJesterOutfit(step, getOutfit)
  local owner
  if not getOutfit then
    getOutfit = self:jesterChestStep("Search the chest behind Gjuki's throne on Jatizso for another silly jester outfit.")
    step:addSubSteps(getOutfit)
    owner = step
  end
  return ConditionalStep:new(self, self:viaIsland(JATIZSO, getOutfit, owner)):addStep(self.hasJesterOutfit, self:viaIsland(NEITIZNOT, step))
end

---The show for Mawnis. Which control he wants is only said above his head and no var tracks the
---rounds, so the player follows him by reading it.
---@param step Step The row for the show
---@return ConditionalStep
function FremennikIsles:jesterShow(step)
  local perform = Step:new(
    self,
    "Watch what Mawnis Burowgar says above his head and click that jester control each time. The quest helper can't read his instructions, so it can't mark the right control for you."
  )
  step:addSubSteps(perform)
  return ConditionalStep:new(self, self:withJesterOutfit(step)):addStep(self.inJesterShow, perform)
end

---Trading Jofridr: talk to her, then the items still missing are marked in her shop, one at a time.
---@param text string
---@param items { needed: Requirement, item: ItemRequirement, text: string }[]
---@param owner Step The row the purchase leads into
---@return ConditionalStep
function FremennikIsles:buyFromJofridr(text, items, owner)
  local trade = NpcStep:new(self, text, JOFRIDR_ID, JOFRIDR)
  owner:addSubSteps(trade)
  local route = ConditionalStep:new(self, trade)
  for _, entry in ipairs(items) do
    local buy = ShopStep:new(self, entry.text, entry.item.ids, JOFRIDR, entry.item)
    owner:addSubSteps(buy)
    route:addStep(Logic.AND(self.supplyShopOpen, entry.needed), buy)
  end
  return route
end

---Killing yaks, counting all the hair and hides still needed for the rest of the quest.
---@param text string
---@return NpcStep
function FremennikIsles:yakStep(text)
  return NpcStep:new(
    self,
    text,
    id.NPC.YAK,
    YAKS,
    self.yakHairLeft,
    self.yakHidesLeft,
    FreeSlotsRequirement:new({ self.yakHairLeft, self.yakHidesLeft })
  )
end

---Gathering the split logs and ropes for the bridges not yet repaired. The logs are split right
---after chopping, since the stump stands among the pines.
---@param owner Step The row the gathering leads into, shown once everything is gathered
---@return ConditionalStep
function FremennikIsles:gatherBridgeMaterials(owner)
  local chopPines = LocStep:new(
    self,
    "Cross the bridge north of the town and chop arctic pine logs next to the woodcutting stump.",
    id.Loc.FFH_ARCTIC_PINE_TREE_TRUNK,
    ARCTIC_PINES,
    self.allLogsChopped,
    FreeSlotsRequirement:new({ self.allLogsChopped })
  ):setMaxRange(PINE_GROVE_RANGE)
  local splitPines = LocStep:new(
    self,
    "Click the woodcutting stump north of the town to split the arctic pine logs.",
    id.Loc.IZNOT_SHIELD_STUMP,
    WOODCUTTING_STUMP,
    self.splitLogs,
    self.arcticLogs
  )
    :makes(id.Obj.ARCTIC_PINE_SPLIT)
    :makeAmount(BRIDGE_MATERIALS)
  local killYaks = self:yakStep(
    "Kill yaks on the west of Neitiznot for yak hair and yak-hides: hair for the bridge ropes, the rest for a shield and armour later."
  )
  local spinRopes = LocStep
    :new(
      self,
      "Click the spinning wheel in the south-easternmost house of Neitiznot to spin all the yak hair into ropes.",
      id.Loc.IZNOT_SPINNING_WHEEL,
      SPINNING_WHEEL,
      self.ropesLeft,
      self.yakHair
    )
    :makes(id.Obj.ROPE)
    -- The bridges' ropes and the shield's, capped by the production window at the hair carried
    :makeAmount(
      BRIDGE_MATERIALS + SHIELD_ROPES_NEEDED
    )
  owner:addSubSteps(chopPines, splitPines, killYaks, spinRopes)
  return ConditionalStep:new(self, owner)
    :addStep(Logic.AND(self.needsSplitLogs, Logic.NOT(self.allLogsChopped)), chopPines)
    :addStep(self.needsSplitLogs, splitPines)
    :addStep(self.needsYakDrops, killYaks)
    :addStep(self.needsMoreRopes, spinRopes)
end

---Repairing a bridge, gathering the materials again first if they were lost or banked after
---showing them to Mawnis. Not at the bridge, where the repair takes them a moment before the
---bridge counts as repaired.
---@param bridge Step
---@return ConditionalStep
function FremennikIsles:repairBridge(bridge)
  return self:viaIsland(
    NEITIZNOT,
    ConditionalStep:new(self, bridge)
      :addStep(Logic.AND(self.bridgeMaterialsMissing, Logic.NOT(self.atBridge)), self:gatherBridgeMaterials(bridge)),
    bridge
  )
end

function FremennikIsles:setupSteps()
  local function gjukiStep(text, ...) return NpcStep:new(self, text, GJUKI_ID, GJUKI, ...) end
  local function mawnisStep(text, ...) return NpcStep:new(self, text, MAWNIS_IDS, MAWNIS, ...) end
  local function slugStep(text, ...) return NpcStep:new(self, text, SLUG_ID, SLUG, ...) end

  -- Starting out
  self.talkToMord = NpcStep:new(self, "Talk to Mord Gunnars on the northern Rellekka pier about Jatizso's history.", MORD_ID, MORD_RELLEKKA)
    :addDialogStep("Tell me more about Jatizso's history.", "Accept Quest")
  self.talkToGjuki =
    gjukiStep("Talk to King Gjuki Sorvott IV in the tiled building on Jatizso. Give him a raw tuna, or use it on his cat.", self.tuna)
  self.continueGjuki = gjukiStep("Keep talking to King Gjuki Sorvott IV.")
  self.fishTuna = NpcStep:new(self, "Harpoon a raw tuna at the fishing spots on Jatizso's south shore.", TUNA_SPOT_ID, TUNA_SPOT)
    :setAllowMultipleHighlights(false)
  self.talkToGjuki:addSubSteps(self.continueGjuki, self.fishTuna)
  self.giveOre = gjukiStep("Give King Gjuki your ores.", self.tinOre, self.coal, self.mithrilOre)
  self.continueAfterOre = gjukiStep("Keep talking to King Gjuki Sorvott IV.")
  self.mineOre = LocStep:new(
    self,
    "Go down the stairs by the north wall of the town to the Jatizso mine.",
    { id.Loc.FRISD_IZSO_MINE_ENTRANCE, id.Loc.FRISD_IZSO_SPIRAL_STAIRS },
    MINE_ENTRANCE
  ):addDialogStep("Yes")
  self.mineCoal = LocStep:new(self, "Mine coal in the Jatizso mine.", COAL_ROCK_IDS, MINE_ROCKS, self.coal)
  self.mineMithril = LocStep:new(self, "Mine mithril ore in the Jatizso mine.", MITHRIL_ROCK_IDS, MINE_ROCKS, self.mithrilOre)
  self.giveOre:addSubSteps(self.continueAfterOre, self.mineOre, self.mineCoal, self.mineMithril)
  self.getJesterOutfit = self:jesterChestStep("Search the chest behind Gjuki's throne and take the silly jester outfit.")

  -- Clowning around
  self.talkToSlug = slugStep(
    "Equip the silly jester outfit with nothing in your hands and talk to Slug Hemligssen, north of the Neitiznot bank.",
    self.emptyHands,
    self.jesterWorn
  ):addDialogStep("Free stuff please.", "I am ready.")
  self.spyOnMawnis = mawnisStep(
    "Talk to Mawnis Burowgar south of the bank in your jester outfit, then use the jester controls to follow his instructions.",
    self.emptyHands,
    self.noFollower,
    self.jesterWorn
  )
  self.reportToSlug = slugStep("Report back to Slug Hemligssen."):addDialogStep(
    "Yes I have.",
    "They will be ready in two days.",
    "Seventeen militia have been trained.",
    "There are two bridges to repair."
  )

  -- Bridge repairs
  self.talkToMawnis = mawnisStep("Remove the silly jester outfit, keeping it for later, and talk to Mawnis Burowgar.", self.jesterNotWorn)
  self.bringMaterials = mawnisStep("Bring Mawnis the split logs and ropes.", self.splitLogs, self.ropes, self.jesterNotWorn)
  self.continueMawnis = mawnisStep("Keep talking to Mawnis Burowgar.")
  self.bringMaterials:addSubSteps(self.continueMawnis)
  self.repairWestBridge = LocStep:new(
    self,
    "Right-click repair the western bridge north of Neitiznot.",
    { id.Loc.FRISB_BRIDGE_3_S, id.Loc.FRISB_BRIDGE_3_N },
    WEST_BRIDGE,
    self.bridgeLogs,
    self.bridgeRopes
  )
  self.repairEastBridge = LocStep:new(
    self,
    "Right-click repair the eastern bridge north of Neitiznot.",
    { id.Loc.FRISB_BRIDGE_4_S, id.Loc.FRISB_BRIDGE_4_N },
    EAST_BRIDGE,
    self.bridgeLogs,
    self.bridgeRopes
  )
  self.reportRepairs = mawnisStep("Report back to Mawnis Burowgar.")

  -- Taxes
  self.reportToGjuki = gjukiStep("Report back to King Gjuki Sorvott IV on Jatizso.")
  self.reportShopTax = gjukiStep("Return to King Gjuki Sorvott IV with the tax.")
  self.reportBeardTax = gjukiStep("Return to King Gjuki Sorvott IV with the beard tax.")
  self.collectShopTax, self.shopTax = self:taxRound(
    "Tax the shopkeepers of Jatizso: Hring Hring, Skuli Myrka, Vanligga Gastfrihet and Keepa Kettilon.",
    SHOP_TAX,
    self.reportShopTax
  )
  self.collectBeardTax, self.beardTax = self:taxRound(
    "Collect 1,000 coins of beard tax from Hring Hring, Raum Urda-Stein, Skuli Myrka, Keepa Kettilon and Flosi Dalksson.",
    BEARD_TAX,
    self.reportBeardTax
  )

  -- Spying again
  self.talkToSlugAgain = slugStep(
    "Equip the silly jester outfit with nothing in your hands and talk to Slug Hemligssen on Neitiznot.",
    self.emptyHands,
    self.jesterWorn
  )
  self.spyAgain = mawnisStep(
    "Empty your hands and entertain Mawnis Burowgar again, following his instructions with the jester controls.",
    self.emptyHands,
    self.noFollower,
    self.jesterWorn
  )
  self.reportToSlugAgain = slugStep("Report back to Slug Hemligssen."):addDialogStep(
    "Yes, I am.",
    "They are in a secluded bay, near Etceteria.",
    "They will be given some potions.",
    "I have been helping Neitiznot."
  )
  self.getDecree = gjukiStep("Talk to King Gjuki Sorvott IV on Jatizso until he gives you a royal decree.")
  self.replaceDecree = gjukiStep("You lost the royal decree. Talk to King Gjuki Sorvott IV on Jatizso for another.")
  self.giveDecree =
    mawnisStep("Remove the silly jester outfit and talk to Mawnis Burowgar with the royal decree.", self.jesterNotWorn, self.decree)
  self.continueAfterDecree = mawnisStep("Keep talking to Mawnis Burowgar.")
  self.giveDecree:addSubSteps(self.continueAfterDecree)

  -- Preparing for battle
  self.showYakArmour = mawnisStep(
    "Talk to Mawnis Burowgar with the yak-hide armour top and legs. Talk to him again if he doesn't mention a Fremennik round shield.",
    self.yakTop,
    self.yakLegs,
    self.jesterNotWorn
  )
  self.killYaksForHides = self:yakStep("Kill yaks on the west of Neitiznot for the yak-hides and yak hair you still need.")
  self.cureHides = NpcStep:new(
    self,
    "Give the yak-hides to Thakkrad Sigmundson, in the south-west of Mawnis's building, to cure them.",
    THAKKRAD_ID,
    THAKKRAD,
    self.yakHides,
    self.jesterNotWorn
  ):addDialogStep("Cure my yak-hide, please.", "Cure all my hides.")
  self.craftYakTop =
    DetailedStep
      :new(self, "Craft the yak-hide armour top from the cured hides, with thread in your inventory.", nil, self.curedHides, self.thread)
      :addIcon(id.Obj.YAK_HIDE_CURED)
      :makes(id.Obj.YAK_HIDE_ARMOUR_BODY)
  self.craftYakLegs =
    DetailedStep
      :new(self, "Craft the yak-hide armour legs from the cured hides, with thread in your inventory.", nil, self.curedHides, self.thread)
      :addIcon(id.Obj.YAK_HIDE_CURED)
      :makes(id.Obj.YAK_HIDE_ARMOUR_GREAVES)
  self.showYakArmour:addSubSteps(self.killYaksForHides, self.cureHides, self.craftYakTop, self.craftYakLegs)
  local buyThread = { needed = self.needsThread, item = self.thread, text = "Buy the thread in Jofridr's shop." }
  local buyNails = { needed = self.needsNails, item = self.bronzeNail, text = "Buy bronze nails in Jofridr's shop." }
  -- The nails for the shield are bought in the same trip
  self.buyThread = self:buyFromJofridr(
    "Trade Jofridr Mordstatter in the crafting shop north of Mawnis's building for thread, and bronze nails for the shield later.",
    { buyThread, buyNails },
    self.showYakArmour
  )

  self.showShield = mawnisStep("Talk to Mawnis Burowgar with a Neitiznot shield.", self.shield)
  self.chopShieldLogs = LocStep:new(
    self,
    "Cross the bridge north of the town and chop 2 arctic pine logs next to the woodcutting stump, keeping them whole.",
    id.Loc.FFH_ARCTIC_PINE_TREE_TRUNK,
    ARCTIC_PINES,
    self.shieldLogs,
    FreeSlotsRequirement:new({ self.shieldLogs })
  )
    :setMaxRange(PINE_GROVE_RANGE)
    :allowMultipleHighlights(false)
  self.killYakForRope = self:yakStep("Kill a yak on the west of Neitiznot for yak hair for the shield's rope.")
  self.spinShieldRope = LocStep:new(
    self,
    "Click the spinning wheel in the south-easternmost house of Neitiznot to spin the yak hair into a rope.",
    id.Loc.IZNOT_SPINNING_WHEEL,
    SPINNING_WHEEL,
    self.yakHair
  )
    :makes(id.Obj.ROPE)
    :makeAmount(SHIELD_ROPES_NEEDED)
  self.makeShield = LocStep
    :new(
      self,
      "Click the woodcutting stump north of the town, with the arctic pine logs, a rope and bronze nails in your inventory, to make the shield.",
      id.Loc.IZNOT_SHIELD_STUMP,
      WOODCUTTING_STUMP,
      self.shieldLogs,
      self.ropesLeft,
      self.bronzeNail
    )
    :makes(id.Obj.FREMMENIK_ROUND_SHIELD)
  self.showShield:addSubSteps(self.killYakForRope, self.spinShieldRope, self.chopShieldLogs, self.makeShield)
  self.buyNails = self:buyFromJofridr(
    "Trade Jofridr Mordstatter in the crafting shop north of Mawnis's building and buy bronze nails.",
    { buyNails },
    self.showShield
  )

  -- The final battle
  self.enterCave = LocStep:new(
    self,
    "Prepare for battle, then enter the Ice Troll Cave in the far east of the troll lands north of Neitiznot.",
    id.Loc.FRIS_TROLL_TRAPDOOR_R2,
    TROLL_CAVE_ENTRANCE,
    self.noFollower
  ):addRecommended(table.unpack(self.battleRecs))
  self.killTrolls =
    NpcStep:new(
      self,
      formatStr(
        "Kill {} ice trolls with Protect from Ranged on. Bork Sigmundson hands out food and potions if you need them.",
        TROLLS_NEEDED
      ),
      ICE_TROLL_IDS,
      TROLLS,
      self.trollKills
    ):addRecommended(table.unpack(self.battleRecs))
  self.crossToKing = LocStep:new(
    self,
    "Cross the rope bridge to the Ice Troll King. Protect from Magic helps against him.",
    id.Loc.FRISB_BRIDGE_6_N,
    KING_BRIDGE
  )
  self.killKing = NpcStep:new(self, "Kill the Ice Troll King.", TROLL_KING_ID, TROLL_KING)
  self.decapitateKing = LocStep:new(self, "Decapitate the Ice Troll King's body.", id.Loc.FRIS_TROLL_KING_DEAD_HEAD, TROLL_KING)
  self.crossBack = LocStep:new(self, "Cross the rope bridge back north, or teleport out.", id.Loc.FRISB_BRIDGE_6_S, KING_BRIDGE_BACK)
  self.leaveCave = LocStep:new(self, "Leave the troll cave through the passage at its north end.", TROLL_CAVE_EXIT_IDS, TROLL_CAVE_EXIT)
  self.finishQuest = mawnisStep("Take the Ice Troll King's head to Mawnis Burowgar on Neitiznot to finish the quest.", self.head)
  self.finishGivenHead = mawnisStep("Talk to Mawnis Burowgar to finish the quest.")
  self.finishQuest:addSubSteps(self.finishGivenHead)

  -- Stage routes. Follow-up conversations route under the row they belong to.
  self.gjukiRoute = ConditionalStep:new(self, self:viaIsland(JATIZSO, self.talkToGjuki))
    :addStep(self.needsTuna, self:viaIsland(JATIZSO, self.fishTuna, self.talkToGjuki))
  self.continueGjukiRoute = self:viaIsland(JATIZSO, self.continueGjuki, self.talkToGjuki)
  self.giveOreRoute = ConditionalStep:new(self, self:viaIsland(JATIZSO, self.giveOre))
    :addStep(Logic.AND(self.needsOre, self.inJatizsoMine, self.mithrilLevel), self.mineMithril)
    :addStep(Logic.AND(self.needsOre, self.inJatizsoMine), self.mineCoal)
    :addStep(self.needsOre, self:viaIsland(JATIZSO, self.mineOre, self.giveOre))
  self.continueAfterOreRoute = self:viaIsland(JATIZSO, self.continueAfterOre, self.giveOre)
  self.slugRoute = self:withJesterOutfit(self.talkToSlug, self.getJesterOutfit)
  self.spyRoute = self:jesterShow(self.spyOnMawnis)
  self.reportToSlugRoute = self:viaIsland(NEITIZNOT, self.reportToSlug)
  self.mawnisRoute = self:viaIsland(NEITIZNOT, self.talkToMawnis)
  -- Mawnis only checks the logs and ropes, they stay in the inventory for the bridges
  self.materialsRoute = self:viaIsland(NEITIZNOT, self:gatherBridgeMaterials(self.bringMaterials), self.bringMaterials)
  self.continueMawnisRoute = self:viaIsland(NEITIZNOT, self.continueMawnis, self.bringMaterials)
  self.reportRepairsRoute = self:viaIsland(NEITIZNOT, self.reportRepairs)
  -- Gathering again for the bridges left leads into the bridge that is next
  self.repairRoute = ConditionalStep:new(self, self:repairBridge(self.repairWestBridge))
    :addStep(self.bridgesRepaired, self.reportRepairsRoute)
    :addStep(self.westBridgeRepaired, self:repairBridge(self.repairEastBridge))
  self.reportToGjukiRoute = self:viaIsland(JATIZSO, self.reportToGjuki)
  self.slugAgainRoute = self:withJesterOutfit(self.talkToSlugAgain)
  self.spyAgainRoute = self:jesterShow(self.spyAgain)
  self.reportToSlugAgainRoute = self:viaIsland(NEITIZNOT, self.reportToSlugAgain)
  self.decreeRoute = self:viaIsland(JATIZSO, self.getDecree)
  self.giveDecreeRoute = ConditionalStep:new(self, self:viaIsland(NEITIZNOT, self.giveDecree))
    :addStep(self.lostDecree, self:viaIsland(JATIZSO, self.replaceDecree, self.giveDecree))
  self.continueAfterDecreeRoute = self:viaIsland(NEITIZNOT, self.continueAfterDecree, self.giveDecree)
  -- Everything is gathered first: hides and the shield's yak hair, then thread, then curing and crafting
  self.yakArmourRoute = self:viaIsland(
    NEITIZNOT,
    ConditionalStep:new(self, self.craftYakLegs)
      :addStep(self.armourCrafted, self.showYakArmour)
      :addStep(self.needsYakDrops, self.killYaksForHides)
      :addStep(self.needsArmourSupplies, self.buyThread)
      :addStep(Logic.NOT(self.curedHides), self.cureHides)
      :addStep(self.needsYakTop, self.craftYakTop),
    self.showYakArmour
  )
  -- Rope and nails first, then the logs, since the shield is made at the stump among the pines
  self.shieldRoute = self:viaIsland(
    NEITIZNOT,
    ConditionalStep:new(self, self.makeShield)
      :addStep(self.shield, self.showShield)
      :addStep(self.needsYakDrops, self.killYakForRope)
      :addStep(self.needsMoreRopes, self.spinShieldRope)
      :addStep(self.needsNails, self.buyNails)
      :addStep(Logic.NOT(self.shieldLogs), self.chopShieldLogs),
    self.showShield
  )
  -- The caves are below the troll lands, so they are checked before the route to Neitiznot
  self.battleRoute = ConditionalStep:new(self, self:viaIsland(NEITIZNOT, self.enterCave))
    :addStep(self.inKingCave, self.killKing)
    :addStep(self.trollsKilled, self.crossToKing)
    :addStep(self.inTrollCave, self.killTrolls)
  self.decapitateRoute = ConditionalStep:new(self, self.battleRoute):addStep(self.inKingCave, self.decapitateKing)
  -- With the head, the way back out leads over the bridge and through the troll cave
  self.finishRoute = ConditionalStep:new(self, self:viaIsland(NEITIZNOT, self.finishQuest))
    :addStep(self.inKingCave, self.crossBack)
    :addStep(self.inTrollCave, self.leaveCave)
  self.finishGivenHeadRoute = self:viaIsland(NEITIZNOT, self.finishGivenHead, self.finishQuest)
end

---@return table<integer, Step>
function FremennikIsles:loadSteps()
  return {
    [0] = self.talkToMord,
    [5] = self.gjukiRoute,
    [10] = self.gjukiRoute,
    [20] = self.continueGjukiRoute,
    [30] = self.giveOreRoute,
    [40] = self.continueAfterOreRoute,
    [50] = self.slugRoute,
    [55] = self.spyRoute,
    [60] = self.reportToSlugRoute,
    [70] = self.reportToSlugRoute,
    [80] = self.reportToSlugRoute,
    [90] = self.mawnisRoute,
    [100] = self.materialsRoute,
    [110] = self.materialsRoute,
    [120] = self.materialsRoute,
    [130] = self.continueMawnisRoute,
    [140] = self.repairRoute,
    [150] = self.reportRepairsRoute,
    [160] = self.reportToGjukiRoute,
    [170] = self.reportToGjukiRoute,
    [180] = self.reportToGjukiRoute,
    [190] = self.reportToGjukiRoute,
    [200] = self.shopTax,
    [210] = self.beardTax,
    [230] = self.slugAgainRoute,
    [235] = self.spyAgainRoute,
    [240] = self.reportToSlugAgainRoute,
    [250] = self.reportToSlugAgainRoute,
    [260] = self.decreeRoute,
    [270] = self.giveDecreeRoute,
    [275] = self.continueAfterDecreeRoute,
    [280] = self.yakArmourRoute,
    [SHIELD_STAGE] = self.shieldRoute,
    [300] = self.battleRoute,
    [310] = self.battleRoute,
    [320] = self.decapitateRoute,
    [325] = self.finishRoute,
    [330] = self.finishGivenHeadRoute,
    [331] = self.finishGivenHeadRoute,
    [332] = self.finishGivenHeadRoute,
  }
end

---@return Section[]
function FremennikIsles:getSections()
  return {
    Section:new(
      "Starting out",
      { self.talkToMord, self.talkToGjuki, self.giveOre, self.getJesterOutfit },
      { self.tuna, self.tinOre, self.coal, self.mithrilOre }
    ),
    Section:new("Clowning around", { self.talkToSlug, self.spyOnMawnis, self.reportToSlug }),
    Section:new(
      "Bridge repairs",
      { self.talkToMawnis, self.bringMaterials, self.repairWestBridge, self.repairEastBridge, self.reportRepairs },
      { self.splitLogs, self.ropes },
      { self.bridgeInventory }
    ),
    Section:new("Taxes", { self.reportToGjuki, self.collectShopTax, self.reportShopTax, self.collectBeardTax, self.reportBeardTax }),
    Section:new("Spying again", { self.talkToSlugAgain, self.spyAgain, self.reportToSlugAgain, self.getDecree, self.giveDecree }),
    Section:new(
      "Preparing for battle",
      { self.showYakArmour, self.showShield },
      { self.yakTop, self.yakLegs, self.thread, self.shield, self.bronzeNail }
    ),
    Section:new("The final battle", {
      self.enterCave,
      self.killTrolls,
      self.crossToKing,
      self.killKing,
      self.decapitateKing,
      self.crossBack,
      self.leaveCave,
      self.finishQuest,
    }, {}, { self.combatGear, self.protectPrayers, self.teleport, table.unpack(self.battleGearNoted) }),
  }
end

---@return Reward[]
function FremennikIsles:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.CONSTRUCTION, 5000),
    Reward:experience(SkillType.CRAFTING, 5000),
    Reward:experience(SkillType.WOODCUTTING, 10000),
    -- Given straight away, twice, each time in a skill of your choice, so it can't be listed per skill
    Reward:new("2 x 10,000 XP, each in Attack, Strength, Defence or Constitution (your choice)", "EXPERIENCE"),
    Reward:item("Helm of Neitiznot", 1, id.Obj.FRIS_KINGLY_HELM),
    Reward:item("Coins, in assorted rewards during the quest", 14000, id.Obj.COINS),
    Reward:new("Arctic pine trees, and the mines of Jatizso and Neitiznot"),
    Reward:new("Making yak-hide armour and Neitiznot shields"),
    Reward:new("The Contraband Yak Produce store on Jatizso, after refunding Vanligga's tax"),
    Reward:new("Ned in Draynor Village gives an extra rope for each one bought"),
  }
end

return FremennikIsles
