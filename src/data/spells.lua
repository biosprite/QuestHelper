-- Every spell and magic ability in the Magic book, built from the game's list of magic abilities
-- (enum 6740, COMBATV2_ABILITIES_MAGIC). A spell's id is its slot's dynamicID in the book.

---@class Spell
---@field id integer the ability id, and the spell's slot in the book
---@field name string
---@field book integer one of Spells.Book
---@field tab integer one of Spells.Tab
---@field level integer the Magic level it needs
---@field runes table<string, integer>? what a cast costs, by rune: AIR, WATER, COSMIC and so on
---@field makex boolean? the cast opens a production window
---@field tablet string? the id.Obj name of a tablet that casts it
---@field on { name: string, ids: integer[], makes: integer[], costs: table<string, integer>[]?, per: integer[]? }? what it is cast on, one per cast; ids[i] becomes makes[i], costing costs[i] when the spell has no fixed runes and using per[i] of it a cast

local Spells = {}

Spells.Book = { NORMAL = 0, ANCIENT = 1, LUNAR = 2, ANY = 3, DUNGEONEERING = 4 }
Spells.BookName = { [0] = "Normal", [1] = "Ancient", [2] = "Lunar", [4] = "Dungeoneering" }
Spells.Tab = { COMBAT = 0, TELEPORT = 1, SKILLING = 2, ABILITY = 5 }
local Book, Tab = Spells.Book, Spells.Tab

Spells.RUNIC_CHARGE = { id = 1, name = "Runic Charge", book = Book.ANY, tab = Tab.ABILITY, level = 26 }
Spells.SURGE = { id = 2, name = "Surge", book = Book.ANY, tab = Tab.ABILITY, level = 5 }
Spells.IMPACT = { id = 3, name = "Impact", book = Book.ANY, tab = Tab.ABILITY, level = 31 }
Spells.CHAIN = { id = 4, name = "Chain", book = Book.ANY, tab = Tab.ABILITY, level = 51 }
Spells.COMBUST = { id = 5, name = "Combust", book = Book.ANY, tab = Tab.ABILITY, level = 38 }
Spells.DRAGON_BREATH = { id = 6, name = "Dragon Breath", book = Book.ANY, tab = Tab.ABILITY, level = 19 }
Spells.ASPHYXIATE = { id = 7, name = "Asphyxiate", book = Book.ANY, tab = Tab.ABILITY, level = 59 }
Spells.WILD_MAGIC = { id = 9, name = "Wild Magic", book = Book.ANY, tab = Tab.ABILITY, level = 3 }
Spells.TSUNAMI = { id = 10, name = "Tsunami", book = Book.ANY, tab = Tab.ABILITY, level = 90 }
Spells.OMNIPOWER = { id = 11, name = "Omnipower", book = Book.ANY, tab = Tab.ABILITY, level = 12 }
Spells.AIR_STRIKE = { id = 14, name = "Air Strike", book = Book.NORMAL, tab = Tab.COMBAT, level = 1, runes = { AIR = 1 } }
Spells.CONFUSE = { id = 15, name = "Confuse", book = Book.NORMAL, tab = Tab.COMBAT, level = 1, runes = { MIND = 1 } }
Spells.WATER_STRIKE = { id = 16, name = "Water Strike", book = Book.NORMAL, tab = Tab.COMBAT, level = 5, runes = { AIR = 1, WATER = 1 } }
Spells.LVL_1_ENCHANT = {
  id = 17,
  name = "Lvl-1 Enchant",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 7,
  runes = { COSMIC = 1, WATER = 1 },
  on = {
    name = "Sapphire, opal or lapis lazuli jewellery",
    ids = { 1637, 1656, 1694, 11072, 39322, 39324, 39326, 39328, 39816 },
    makes = { 2550, 3853, 1727, 11074, 39352, 39355, 39358, 39361, 39818 },
  },
}
Spells.EARTH_STRIKE = { id = 18, name = "Earth Strike", book = Book.NORMAL, tab = Tab.COMBAT, level = 9, runes = { AIR = 1, EARTH = 1 } }
Spells.SOUTH_FELDIP_HILLS_TELEPORT = {
  id = 19,
  name = "South Feldip Hills Teleport",
  book = Book.NORMAL,
  tab = Tab.TELEPORT,
  level = 10,
  runes = { AIR = 1, LAW = 1, WATER = 1 },
}
Spells.WEAKEN = { id = 20, name = "Weaken", book = Book.NORMAL, tab = Tab.COMBAT, level = 11, runes = { BODY = 1 } }
Spells.FIRE_STRIKE = { id = 21, name = "Fire Strike", book = Book.NORMAL, tab = Tab.COMBAT, level = 13, runes = { AIR = 1, FIRE = 1 } }
Spells.BONES_TO_BANANAS =
  { id = 22, name = "Bones to Bananas", book = Book.NORMAL, tab = Tab.SKILLING, level = 15, runes = { EARTH = 2, NATURE = 1, WATER = 2 } }
Spells.AIR_BOLT = { id = 23, name = "Air Bolt", book = Book.NORMAL, tab = Tab.COMBAT, level = 17, runes = { AIR = 2 } }
Spells.CURSE = { id = 24, name = "Curse", book = Book.NORMAL, tab = Tab.COMBAT, level = 19, runes = { CHAOS = 1 } }
Spells.BIND = { id = 25, name = "Bind", book = Book.NORMAL, tab = Tab.COMBAT, level = 20, runes = { NATURE = 1 } }
Spells.LOW_LEVEL_ALCHEMY =
  { id = 26, name = "Low Level Alchemy", book = Book.NORMAL, tab = Tab.SKILLING, level = 21, runes = { FIRE = 3, NATURE = 1 } }
Spells.WATER_BOLT = { id = 27, name = "Water Bolt", book = Book.NORMAL, tab = Tab.COMBAT, level = 23, runes = { AIR = 2, WATER = 2 } }
Spells.VARROCK_TELEPORT =
  { id = 28, name = "Varrock Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 25, runes = { AIR = 3, FIRE = 1, LAW = 1 } }
Spells.LVL_2_ENCHANT = {
  id = 29,
  name = "Lvl-2 Enchant",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 27,
  runes = { AIR = 3, COSMIC = 1 },
  on = {
    name = "Emerald or jade jewellery",
    ids = { 1639, 1658, 1696, 6041, 11076, 13155, 39332, 39334, 39336, 39338 },
    makes = { 2552, 5521, 1729, 6040, 11079, 13156, 39364, 39367, 39370, 39373 },
  },
}
Spells.EARTH_BOLT = { id = 30, name = "Earth Bolt", book = Book.NORMAL, tab = Tab.COMBAT, level = 29, runes = { AIR = 2, EARTH = 2 } }
Spells.LUMBRIDGE_TELEPORT =
  { id = 31, name = "Lumbridge Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 31, runes = { AIR = 3, EARTH = 1, LAW = 1 } }
Spells.TELEKINETIC_GRAB =
  { id = 32, name = "Telekinetic Grab", book = Book.NORMAL, tab = Tab.SKILLING, level = 33, runes = { AIR = 1, LAW = 1 } }
Spells.FIRE_BOLT = { id = 33, name = "Fire Bolt", book = Book.NORMAL, tab = Tab.COMBAT, level = 35, runes = { AIR = 2, FIRE = 2 } }
Spells.FALADOR_TELEPORT =
  { id = 34, name = "Falador Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 37, runes = { AIR = 3, LAW = 1, WATER = 1 } }
Spells.HOUSE_TELEPORT_NORMAL_BOOK =
  { id = 36, name = "House Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 40, runes = { AIR = 1, EARTH = 1, LAW = 1 } }
Spells.AIR_BLAST = { id = 37, name = "Air Blast", book = Book.NORMAL, tab = Tab.COMBAT, level = 41, runes = { AIR = 3 } }
Spells.SUPERHEAT_ITEM =
  { id = 38, name = "Superheat Item", book = Book.NORMAL, tab = Tab.SKILLING, level = 43, runes = { FIRE = 4, NATURE = 1 } }
Spells.CAMELOT_TELEPORT =
  { id = 39, name = "Camelot Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 45, runes = { AIR = 5, LAW = 1 } }
Spells.WATER_BLAST = { id = 40, name = "Water Blast", book = Book.NORMAL, tab = Tab.COMBAT, level = 47, runes = { AIR = 3, WATER = 3 } }
Spells.LVL_3_ENCHANT = {
  id = 41,
  name = "Lvl-3 Enchant",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 49,
  runes = { COSMIC = 1, FIRE = 5 },
  on = {
    name = "Ruby or topaz jewellery",
    ids = { 1641, 1660, 1698, 11085, 39342, 39344, 39346, 39348 },
    makes = { 2568, 11194, 1725, 11088, 39376, 39379, 39382, 39385 },
  },
}
Spells.SNARE = { id = 43, name = "Snare", book = Book.NORMAL, tab = Tab.COMBAT, level = 50, runes = { NATURE = 2 } }
Spells.SLAYER_DART = { id = 44, name = "Slayer Dart", book = Book.NORMAL, tab = Tab.COMBAT, level = 50, runes = { AIR = 3, DEATH = 1 } }
Spells.ARDOUGNE_TELEPORT =
  { id = 45, name = "Ardougne Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 51, runes = { LAW = 2, WATER = 2 } }
Spells.EARTH_BLAST = { id = 46, name = "Earth Blast", book = Book.NORMAL, tab = Tab.COMBAT, level = 53, runes = { AIR = 3, EARTH = 3 } }
Spells.HIGH_LEVEL_ALCHEMY =
  { id = 47, name = "High Level Alchemy", book = Book.NORMAL, tab = Tab.SKILLING, level = 55, runes = { FIRE = 5, NATURE = 1 } }
Spells.CHARGE_WATER_ORB = {
  id = 48,
  name = "Charge Water Orb",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 56,
  runes = { COSMIC = 3, WATER = 30 },
  makex = true,
  on = { name = "Unpowered orb", ids = { 567 }, makes = { 571 } },
}
Spells.LVL_4_ENCHANT = {
  id = 49,
  name = "Lvl-4 Enchant",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 57,
  runes = { COSMIC = 1, EARTH = 10 },
  on = { name = "Diamond jewellery", ids = { 1643, 1662, 1700, 11092 }, makes = { 2570, 11090, 1731, 11095 } },
}
Spells.WATCHTOWER_TELEPORT =
  { id = 50, name = "Watchtower Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 58, runes = { EARTH = 2, LAW = 2 } }
Spells.FIRE_BLAST = { id = 51, name = "Fire Blast", book = Book.NORMAL, tab = Tab.COMBAT, level = 59, runes = { AIR = 3, FIRE = 3 } }
Spells.CHARGE_EARTH_ORB = {
  id = 52,
  name = "Charge Earth Orb",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 60,
  runes = { COSMIC = 3, EARTH = 30 },
  makex = true,
  on = { name = "Unpowered orb", ids = { 567 }, makes = { 575 } },
}
Spells.BONES_TO_PEACHES =
  { id = 53, name = "Bones to Peaches", book = Book.NORMAL, tab = Tab.SKILLING, level = 60, runes = { EARTH = 4, NATURE = 2, WATER = 4 } }
Spells.DIVINE_STORM = { id = 54, name = "Divine Storm", book = Book.NORMAL, tab = Tab.COMBAT, level = 60, runes = { AIR = 5 } }
Spells.TROLLHEIM_TELEPORT =
  { id = 57, name = "Trollheim Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 61, runes = { FIRE = 2, LAW = 2 } }
Spells.AIR_WAVE = { id = 58, name = "Air Wave", book = Book.NORMAL, tab = Tab.COMBAT, level = 62, runes = { AIR = 4 } }
Spells.CHARGE_FIRE_ORB = {
  id = 59,
  name = "Charge Fire Orb",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 63,
  runes = { COSMIC = 3, FIRE = 30 },
  makex = true,
  on = { name = "Unpowered orb", ids = { 567 }, makes = { 569 } },
}
Spells.APE_ATOLL_TELEPORT =
  { id = 60, name = "Ape Atoll Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 64, runes = { FIRE = 2, LAW = 2, WATER = 2 } }
Spells.WATER_WAVE = { id = 61, name = "Water Wave", book = Book.NORMAL, tab = Tab.COMBAT, level = 65, runes = { AIR = 4, WATER = 4 } }
Spells.CHARGE_AIR_ORB = {
  id = 62,
  name = "Charge Air Orb",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 66,
  runes = { AIR = 30, COSMIC = 3 },
  makex = true,
  on = { name = "Unpowered orb", ids = { 567 }, makes = { 573 } },
}
Spells.VULNERABILITY =
  { id = 63, name = "Vulnerability", book = Book.NORMAL, tab = Tab.COMBAT, level = 66, runes = { CHAOS = 1, SOUL = 1 } }
Spells.LVL_5_ENCHANT = {
  id = 64,
  name = "Lvl-5 Enchant",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 68,
  runes = { COSMIC = 1, EARTH = 15, WATER = 15 },
  on = {
    name = "Dragonstone, platinum or moonstone jewellery",
    ids = { 1645, 1664, 1702, 11115, 56404, 56406, 56408, 56410, 59214, 59219, 59224, 59231, 59236 },
    makes = { 2572, 11113, 1704, 11126, 56414, 56418, 56412, 56416, 59216, 59221, 59226, 59233, 59238 },
  },
}
Spells.EARTH_WAVE = { id = 65, name = "Earth Wave", book = Book.NORMAL, tab = Tab.COMBAT, level = 70, runes = { AIR = 4, EARTH = 4 } }
Spells.ENFEEBLE = { id = 66, name = "Enfeeble", book = Book.NORMAL, tab = Tab.COMBAT, level = 73, runes = { BODY = 1, SOUL = 1 } }
Spells.TELE_OTHER_LUMBRIDGE =
  { id = 67, name = "Tele-other Lumbridge", book = Book.NORMAL, tab = Tab.TELEPORT, level = 74, runes = { EARTH = 1, LAW = 1, SOUL = 1 } }
Spells.FIRE_WAVE = { id = 68, name = "Fire Wave", book = Book.NORMAL, tab = Tab.COMBAT, level = 75, runes = { AIR = 4, FIRE = 4 } }
Spells.STORM_OF_ARMADYL = { id = 69, name = "Storm of Armadyl", book = Book.NORMAL, tab = Tab.COMBAT, level = 77, runes = { ARMADYL = 1 } }
Spells.ENTANGLE = { id = 70, name = "Entangle", book = Book.NORMAL, tab = Tab.COMBAT, level = 79, runes = { NATURE = 3 } }
Spells.STAGGER = { id = 71, name = "Stagger", book = Book.NORMAL, tab = Tab.COMBAT, level = 80, runes = { MIND = 1, SOUL = 1 } }
Spells.AIR_SURGE = { id = 73, name = "Air Surge", book = Book.NORMAL, tab = Tab.COMBAT, level = 81, runes = { AIR = 5 } }
Spells.TELE_OTHER_FALADOR =
  { id = 74, name = "Tele-other Falador", book = Book.NORMAL, tab = Tab.TELEPORT, level = 82, runes = { LAW = 1, SOUL = 1, WATER = 1 } }
Spells.TELEPORT_BLOCK =
  { id = 75, name = "Teleport Block", book = Book.NORMAL, tab = Tab.COMBAT, level = 85, runes = { CHAOS = 1, DEATH = 1, LAW = 1 } }
Spells.EARTH_SURGE = { id = 76, name = "Earth Surge", book = Book.NORMAL, tab = Tab.COMBAT, level = 90, runes = { AIR = 5, EARTH = 5 } }
Spells.LVL_6_ENCHANT = {
  id = 77,
  name = "Lvl-6 Enchant",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 87,
  runes = { COSMIC = 1, EARTH = 20, FIRE = 20 },
  on = {
    name = "Onyx, hydrix, alchemical onyx or alchemical hydrix jewellery",
    ids = { 6575, 6577, 6581, 11130, 31857, 31859, 31863, 31865, 39810, 44546, 50460 },
    makes = { 39808, 11128, 6585, 11133, 31869, 31872, 31875, 31878, 39812, 44548, 50462 },
  },
}
Spells.WATER_SURGE = { id = 78, name = "Water Surge", book = Book.NORMAL, tab = Tab.COMBAT, level = 85, runes = { AIR = 5, WATER = 5 } }
Spells.TELE_OTHER_CAMELOT =
  { id = 79, name = "Tele-other Camelot", book = Book.NORMAL, tab = Tab.TELEPORT, level = 90, runes = { LAW = 1, SOUL = 2 } }
Spells.FIRE_SURGE = { id = 80, name = "Fire Surge", book = Book.NORMAL, tab = Tab.COMBAT, level = 95, runes = { AIR = 5, FIRE = 5 } }
Spells.SMOKE_RUSH = { id = 81, name = "Smoke Rush", book = Book.ANCIENT, tab = Tab.COMBAT, level = 50, runes = { AIR = 3, DEATH = 1 } }
Spells.SHADOW_RUSH = { id = 82, name = "Shadow Rush", book = Book.ANCIENT, tab = Tab.COMBAT, level = 52, runes = { DEATH = 1, EARTH = 3 } }
Spells.PADDEWWA_TELEPORT =
  { id = 83, name = "Paddewwa Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 54, runes = { AIR = 1, FIRE = 1, LAW = 2 } }
Spells.BLOOD_RUSH = { id = 84, name = "Blood Rush", book = Book.ANCIENT, tab = Tab.COMBAT, level = 56, runes = { DEATH = 1, FIRE = 3 } }
Spells.ICE_RUSH = { id = 85, name = "Ice Rush", book = Book.ANCIENT, tab = Tab.COMBAT, level = 58, runes = { DEATH = 1, WATER = 3 } }
Spells.SENNTISTEN_TELEPORT =
  { id = 86, name = "Senntisten Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 60, runes = { LAW = 2, SOUL = 1 } }
Spells.SMOKE_BURST = { id = 87, name = "Smoke Burst", book = Book.ANCIENT, tab = Tab.COMBAT, level = 62, runes = { AIR = 4, DEATH = 2 } }
Spells.SHADOW_BURST =
  { id = 88, name = "Shadow Burst", book = Book.ANCIENT, tab = Tab.COMBAT, level = 64, runes = { DEATH = 2, EARTH = 4 } }
Spells.KHARYRLL_TELEPORT =
  { id = 89, name = "Kharyrll Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 66, runes = { BLOOD = 1, LAW = 2 } }
Spells.BLOOD_BURST = { id = 90, name = "Blood Burst", book = Book.ANCIENT, tab = Tab.COMBAT, level = 68, runes = { DEATH = 2, FIRE = 4 } }
Spells.ICE_BURST = { id = 91, name = "Ice Burst", book = Book.ANCIENT, tab = Tab.COMBAT, level = 70, runes = { DEATH = 2, WATER = 4 } }
Spells.LASSAR_TELEPORT =
  { id = 92, name = "Lassar Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 72, runes = { LAW = 2, WATER = 4 } }
Spells.SMOKE_BLITZ = { id = 93, name = "Smoke Blitz", book = Book.ANCIENT, tab = Tab.COMBAT, level = 74, runes = { AIR = 5, BLOOD = 1 } }
Spells.SHADOW_BLITZ =
  { id = 94, name = "Shadow Blitz", book = Book.ANCIENT, tab = Tab.COMBAT, level = 76, runes = { BLOOD = 1, EARTH = 5 } }
Spells.DAREEYAK_TELEPORT =
  { id = 95, name = "Dareeyak Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 78, runes = { AIR = 2, FIRE = 3, LAW = 2 } }
Spells.BLOOD_BLITZ = { id = 96, name = "Blood Blitz", book = Book.ANCIENT, tab = Tab.COMBAT, level = 80, runes = { BLOOD = 1, FIRE = 5 } }
Spells.ICE_BLITZ = { id = 97, name = "Ice Blitz", book = Book.ANCIENT, tab = Tab.COMBAT, level = 82, runes = { BLOOD = 1, WATER = 5 } }
Spells.CARRALLANGAR_TELEPORT =
  { id = 98, name = "Carrallangar Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 84, runes = { LAW = 2, SOUL = 2 } }
Spells.SMOKE_BARRAGE =
  { id = 99, name = "Smoke Barrage", book = Book.ANCIENT, tab = Tab.COMBAT, level = 86, runes = { AIR = 5, BLOOD = 2 } }
Spells.SHADOW_BARRAGE =
  { id = 100, name = "Shadow Barrage", book = Book.ANCIENT, tab = Tab.COMBAT, level = 88, runes = { BLOOD = 2, EARTH = 5 } }
Spells.ANNAKARL_TELEPORT =
  { id = 101, name = "Annakarl Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 90, runes = { BLOOD = 2, LAW = 2 } }
Spells.BLOOD_BARRAGE =
  { id = 102, name = "Blood Barrage", book = Book.ANCIENT, tab = Tab.COMBAT, level = 92, runes = { BLOOD = 2, FIRE = 5 } }
Spells.ICE_BARRAGE = { id = 103, name = "Ice Barrage", book = Book.ANCIENT, tab = Tab.COMBAT, level = 94, runes = { BLOOD = 2, WATER = 5 } }
Spells.GHORROCK_TELEPORT =
  { id = 104, name = "Ghorrock Teleport", book = Book.ANCIENT, tab = Tab.TELEPORT, level = 96, runes = { LAW = 2, WATER = 8 } }
Spells.BAKE_PIE =
  { id = 105, name = "Bake Pie", book = Book.LUNAR, tab = Tab.SKILLING, level = 65, runes = { ASTRAL = 1, FIRE = 5, WATER = 4 } }
Spells.CURE_PLANT = { id = 106, name = "Cure Plant", book = Book.LUNAR, tab = Tab.SKILLING, level = 66, runes = { ASTRAL = 1, EARTH = 8 } }
Spells.MONSTER_EXAMINE =
  { id = 107, name = "Monster Examine", book = Book.LUNAR, tab = Tab.COMBAT, level = 66, runes = { ASTRAL = 1, COSMIC = 1, MIND = 1 } }
Spells.NPC_CONTACT =
  { id = 108, name = "NPC Contact", book = Book.LUNAR, tab = Tab.SKILLING, level = 67, runes = { AIR = 2, ASTRAL = 1, COSMIC = 1 } }
Spells.CURE_OTHER = { id = 109, name = "Cure Other", book = Book.LUNAR, tab = Tab.COMBAT, level = 68, runes = { ASTRAL = 1, EARTH = 10 } }
Spells.HUMIDIFY =
  { id = 110, name = "Humidify", book = Book.LUNAR, tab = Tab.SKILLING, level = 68, runes = { ASTRAL = 1, FIRE = 1, WATER = 3 } }
Spells.MOONCLAN_TELEPORT =
  { id = 111, name = "Moonclan Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 69, runes = { ASTRAL = 2, EARTH = 2, LAW = 1 } }
Spells.TELE_GROUP_MOONCLAN =
  { id = 112, name = "Tele-group Moonclan", book = Book.LUNAR, tab = Tab.TELEPORT, level = 70, runes = { ASTRAL = 2, EARTH = 4, LAW = 1 } }
Spells.OURANIA_TELEPORT =
  { id = 113, name = "Ourania Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 71, runes = { ASTRAL = 2, EARTH = 6, LAW = 1 } }
Spells.CURE_ME = { id = 114, name = "Cure Me", book = Book.LUNAR, tab = Tab.COMBAT, level = 71, runes = { ASTRAL = 2, COSMIC = 2 } }
Spells.HUNTER_KIT = { id = 115, name = "Hunter Kit", book = Book.LUNAR, tab = Tab.SKILLING, level = 71, runes = { ASTRAL = 2, EARTH = 2 } }
Spells.SOUTH_FALADOR_TELEPORT =
  { id = 116, name = "South Falador Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 72, runes = { AIR = 2, ASTRAL = 2, LAW = 1 } }
Spells.WATERBIRTH_TELEPORT =
  { id = 117, name = "Waterbirth Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 72, runes = { ASTRAL = 2, LAW = 1, WATER = 1 } }
Spells.TELE_GROUP_WATERBIRTH = {
  id = 118,
  name = "Tele-group Waterbirth",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 73,
  runes = { ASTRAL = 2, LAW = 1, WATER = 5 },
}
Spells.CURE_GROUP = { id = 119, name = "Cure Group", book = Book.LUNAR, tab = Tab.COMBAT, level = 74, runes = { ASTRAL = 2, COSMIC = 2 } }
Spells.REPAIR_RUNE_POUCH =
  { id = 120, name = "Repair Rune Pouch", book = Book.LUNAR, tab = Tab.SKILLING, level = 75, runes = { ASTRAL = 1, COSMIC = 1, LAW = 1 } }
Spells.BARBARIAN_TELEPORT =
  { id = 121, name = "Barbarian Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 75, runes = { ASTRAL = 2, FIRE = 3, LAW = 2 } }
Spells.STAT_SPY =
  { id = 122, name = "Stat Spy", book = Book.LUNAR, tab = Tab.COMBAT, level = 75, runes = { ASTRAL = 2, BODY = 5, COSMIC = 2 } }
Spells.NORTH_ARDOUGNE_TELEPORT = {
  id = 123,
  name = "North Ardougne Teleport",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 76,
  runes = { ASTRAL = 2, LAW = 1, WATER = 5 },
}
Spells.TELE_GROUP_BARBARIAN =
  { id = 124, name = "Tele-group Barbarian", book = Book.LUNAR, tab = Tab.TELEPORT, level = 76, runes = { ASTRAL = 2, FIRE = 6, LAW = 2 } }
Spells.SUPERGLASS_MAKE =
  { id = 125, name = "Superglass Make", book = Book.LUNAR, tab = Tab.SKILLING, level = 77, runes = { AIR = 10, ASTRAL = 2, FIRE = 6 } }
Spells.REMOTE_FARM =
  { id = 126, name = "Remote Farm", book = Book.LUNAR, tab = Tab.SKILLING, level = 78, runes = { ASTRAL = 2, EARTH = 2, NATURE = 3 } }
Spells.KHAZARD_TELEPORT =
  { id = 127, name = "Khazard Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 78, runes = { ASTRAL = 2, LAW = 2, WATER = 4 } }
Spells.TELE_GROUP_KHAZARD =
  { id = 128, name = "Tele-group Khazard", book = Book.LUNAR, tab = Tab.TELEPORT, level = 79, runes = { ASTRAL = 2, LAW = 2, WATER = 8 } }
Spells.DREAM = { id = 129, name = "Dream", book = Book.LUNAR, tab = Tab.COMBAT, level = 79, runes = { ASTRAL = 2, BODY = 5, COSMIC = 1 } }
Spells.SPIRITUAL_HEALING =
  { id = 130, name = "Spiritual Healing", book = Book.LUNAR, tab = Tab.COMBAT, level = 80, runes = { ASTRAL = 2, BODY = 5, COSMIC = 3 } }
Spells.STRING_JEWELLERY =
  { id = 131, name = "String Jewellery", book = Book.LUNAR, tab = Tab.SKILLING, level = 80, runes = { ASTRAL = 2, EARTH = 10, WATER = 5 } }
Spells.POTION_SHARE =
  { id = 132, name = "Potion Share", book = Book.LUNAR, tab = Tab.COMBAT, level = 81, runes = { ASTRAL = 2, EARTH = 10, WATER = 10 } }
Spells.MAGIC_IMBUE =
  { id = 133, name = "Magic Imbue", book = Book.LUNAR, tab = Tab.SKILLING, level = 82, runes = { ASTRAL = 2, FIRE = 7, WATER = 7 } }
Spells.MAKE_LEATHER = {
  id = 134,
  name = "Make Leather",
  book = Book.LUNAR,
  tab = Tab.SKILLING,
  level = 83,
  runes = { ASTRAL = 2, BODY = 2, FIRE = 2 },
  makex = true,
}
Spells.FERTILE_SOIL =
  { id = 135, name = "Fertile Soil", book = Book.LUNAR, tab = Tab.SKILLING, level = 83, runes = { ASTRAL = 3, EARTH = 15, NATURE = 2 } }
Spells.FISHING_GUILD_TELEPORT = {
  id = 137,
  name = "Fishing Guild Teleport",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 85,
  runes = { ASTRAL = 3, LAW = 3, WATER = 8 },
}
Spells.TELE_GROUP_FISHING_GUILD = {
  id = 138,
  name = "Tele-group Fishing Guild",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 86,
  runes = { ASTRAL = 3, LAW = 3, WATER = 10 },
}
Spells.PLANK_MAKE =
  { id = 139, name = "Plank Make", book = Book.LUNAR, tab = Tab.SKILLING, level = 86, runes = { ASTRAL = 2, EARTH = 15, NATURE = 1 } }
Spells.CATHERBY_TELEPORT =
  { id = 140, name = "Catherby Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 87, runes = { ASTRAL = 3, LAW = 3, WATER = 10 } }
Spells.TUNE_BANE =
  { id = 141, name = "Tune Bane", book = Book.LUNAR, tab = Tab.SKILLING, level = 87, runes = { ASTRAL = 2, EARTH = 4 }, makex = true }
Spells.TELE_GROUP_CATHERBY =
  { id = 142, name = "Tele-group Catherby", book = Book.LUNAR, tab = Tab.TELEPORT, level = 88, runes = { ASTRAL = 3, LAW = 3, WATER = 12 } }
Spells.ICE_PLATEAU_TELEPORT =
  { id = 143, name = "Ice Plateau Teleport", book = Book.LUNAR, tab = Tab.TELEPORT, level = 89, runes = { ASTRAL = 3, LAW = 3, WATER = 8 } }
Spells.TELE_GROUP_ICE_PLATEAU = {
  id = 144,
  name = "Tele-group Ice Plateau",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 90,
  runes = { ASTRAL = 3, LAW = 3, WATER = 16 },
}
Spells.DISRUPTION_SHIELD =
  { id = 145, name = "Disruption Shield", book = Book.LUNAR, tab = Tab.COMBAT, level = 90, runes = { ASTRAL = 3, BLOOD = 3, BODY = 10 } }
Spells.HEAL_OTHER =
  { id = 147, name = "Heal Other", book = Book.LUNAR, tab = Tab.COMBAT, level = 92, runes = { ASTRAL = 3, BLOOD = 1, LAW = 3 } }
Spells.TROLLHEIM_FARM_TELEPORT = {
  id = 148,
  name = "Trollheim Farm Teleport",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 92,
  runes = { ASTRAL = 3, LAW = 3, WATER = 10 },
}
Spells.TELE_GROUP_TROLLHEIM_FARM = {
  id = 149,
  name = "Tele-group Trollheim Farm",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 92,
  runes = { ASTRAL = 3, LAW = 3, WATER = 20 },
}
Spells.VENGEANCE_OTHER =
  { id = 150, name = "Vengeance Other", book = Book.LUNAR, tab = Tab.COMBAT, level = 93, runes = { ASTRAL = 3, DEATH = 3, EARTH = 10 } }
Spells.VENGEANCE =
  { id = 151, name = "Vengeance", book = Book.LUNAR, tab = Tab.COMBAT, level = 94, runes = { ASTRAL = 4, DEATH = 2, EARTH = 10 } }
Spells.VENGEANCE_GROUP =
  { id = 152, name = "Vengeance Group", book = Book.LUNAR, tab = Tab.COMBAT, level = 95, runes = { ASTRAL = 4, DEATH = 3, EARTH = 11 } }
Spells.HEAL_GROUP =
  { id = 153, name = "Heal Group", book = Book.LUNAR, tab = Tab.COMBAT, level = 95, runes = { ASTRAL = 4, BLOOD = 2, LAW = 3 } }
Spells.SPELLBOOK_SWAP_LUNAR_BOOK =
  { id = 154, name = "Spellbook Swap", book = Book.LUNAR, tab = Tab.SKILLING, level = 96, runes = { ASTRAL = 3, COSMIC = 2, LAW = 1 } }
Spells.HOME_TELEPORT = { id = 155, name = "Home Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.ENCHANT_CROSSBOW_BOLT = {
  id = 156,
  name = "Enchant Crossbow Bolt",
  book = Book.NORMAL,
  tab = Tab.SKILLING,
  level = 4,
  makex = true,
  on = {
    name = "Unenchanted bolts",
    ids = {
      879,
      9337,
      9335,
      880,
      9338,
      9336,
      9339,
      9340,
      9341,
      9342,
      31868,
      41634,
      41639,
      41644,
      41649,
      41654,
      41659,
      41664,
      41669,
      41674,
      41679,
      41684,
    },
    makes = {
      9236,
      9240,
      9237,
      9238,
      9241,
      9239,
      9242,
      9243,
      9244,
      9245,
      31881,
      41623,
      41624,
      41625,
      41626,
      41627,
      41628,
      41629,
      41630,
      41631,
      41632,
      41633,
    },
    costs = {
      { AIR = 2, COSMIC = 1 },
      { COSMIC = 1, MIND = 1, WATER = 1 },
      { COSMIC = 1, EARTH = 2 },
      { COSMIC = 1, WATER = 2 },
      { AIR = 3, COSMIC = 1, NATURE = 1 },
      { COSMIC = 1, FIRE = 2 },
      { BLOOD = 1, COSMIC = 1, FIRE = 5 },
      { COSMIC = 1, EARTH = 10, LAW = 2 },
      { COSMIC = 1, EARTH = 15, SOUL = 1 },
      { COSMIC = 1, DEATH = 1, FIRE = 20 },
      { COSMIC = 1, DEATH = 1, FIRE = 20 },
      { AIR = 2, BLOOD = 1, COSMIC = 1 },
      { BLOOD = 1, COSMIC = 1, MIND = 1, WATER = 1 },
      { BLOOD = 1, COSMIC = 1, EARTH = 2 },
      { BLOOD = 1, COSMIC = 1, WATER = 2 },
      { AIR = 3, BLOOD = 1, COSMIC = 1, NATURE = 1 },
      { BLOOD = 1, COSMIC = 1, FIRE = 2 },
      { BLOOD = 2, COSMIC = 1, FIRE = 5 },
      { BLOOD = 1, COSMIC = 1, EARTH = 10, LAW = 2 },
      { BLOOD = 1, COSMIC = 1, EARTH = 15, SOUL = 1 },
      { BLOOD = 1, COSMIC = 1, DEATH = 1, FIRE = 20 },
      { BLOOD = 1, COSMIC = 1, DEATH = 1, FIRE = 20 },
    },
    per = { 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10 },
  },
}
Spells.BORROWED_POWER = { id = 157, name = "Borrowed Power", book = Book.LUNAR, tab = Tab.SKILLING, level = 99, runes = { ASTRAL = 3 } }
Spells.DUNGEON_HOME_TELEPORT = { id = 158, name = "Dungeon Home Teleport", book = Book.DUNGEONEERING, tab = Tab.TELEPORT, level = 0 }
Spells.CREATE_GATESTONE =
  { id = 159, name = "Create Gatestone", book = Book.DUNGEONEERING, tab = Tab.TELEPORT, level = 32, runes = { COSMIC = 3 } }
Spells.GATESTONE_TELEPORT = { id = 160, name = "Gatestone Teleport", book = Book.DUNGEONEERING, tab = Tab.TELEPORT, level = 32 }
Spells.GROUP_GATESTONE_TELEPORT =
  { id = 161, name = "Group Gatestone Teleport", book = Book.DUNGEONEERING, tab = Tab.TELEPORT, level = 42, runes = { LAW = 3 } }
Spells.POLYPORE_STRIKE = { id = 162, name = "Polypore Strike", book = Book.ANY, tab = Tab.COMBAT, level = 80 }
Spells.SUNSHINE = { id = 164, name = "Sunshine", book = Book.ANY, tab = Tab.ABILITY, level = 76 }
Spells.SONIC_WAVE = { id = 165, name = "Sonic Wave", book = Book.ANY, tab = Tab.ABILITY, level = 6 }
Spells.CONCENTRATED_BLAST = { id = 166, name = "Concentrated Blast", book = Book.ANY, tab = Tab.ABILITY, level = 66 }
Spells.CREATE_GATESTONE_2 = { id = 167, name = "Create Gatestone 2", book = Book.DUNGEONEERING, tab = Tab.TELEPORT, level = 90 }
Spells.GATESTONE_2_TELEPORT = { id = 168, name = "Gatestone 2 Teleport", book = Book.DUNGEONEERING, tab = Tab.TELEPORT, level = 90 }
Spells.SMOKE_TENDRILS = { id = 169, name = "Smoke Tendrils", book = Book.ANY, tab = Tab.ABILITY, level = 75 }
Spells.GOD_WARS_DUNGEON_TELEPORT =
  { id = 170, name = "God Wars Dungeon Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 61, runes = { FIRE = 2, LAW = 2 } }
Spells.CORRUPTION_BLAST = { id = 172, name = "Corruption Blast", book = Book.ANY, tab = Tab.ABILITY, level = 70 }
Spells.OPAL_AURORA = { id = 173, name = "Opal Aurora", book = Book.ANCIENT, tab = Tab.COMBAT, level = 75, runes = { AIR = 3, SOUL = 1 } }
Spells.SAPPHIRE_AURORA =
  { id = 174, name = "Sapphire Aurora", book = Book.ANCIENT, tab = Tab.COMBAT, level = 77, runes = { SOUL = 1, WATER = 3 } }
Spells.EMERALD_AURORA =
  { id = 175, name = "Emerald Aurora", book = Book.ANCIENT, tab = Tab.COMBAT, level = 79, runes = { EARTH = 3, SOUL = 1 } }
Spells.RUBY_AURORA = { id = 176, name = "Ruby Aurora", book = Book.ANCIENT, tab = Tab.COMBAT, level = 81, runes = { FIRE = 3, SOUL = 1 } }
Spells.PRISM_OF_RESTORATION = {
  id = 177,
  name = "Prism of Restoration",
  book = Book.ANCIENT,
  tab = Tab.COMBAT,
  level = 76,
  runes = { ASTRAL = 6, BLOOD = 2, SOUL = 6 },
}
Spells.PRISM_OF_LOYALTY =
  { id = 179, name = "Prism of Loyalty", book = Book.ANCIENT, tab = Tab.COMBAT, level = 82, runes = { ASTRAL = 6, BLOOD = 2, SOUL = 6 } }
Spells.PRISM_OF_SALVATION =
  { id = 180, name = "Prism of Salvation", book = Book.ANCIENT, tab = Tab.COMBAT, level = 80, runes = { ASTRAL = 6, BLOOD = 2, SOUL = 6 } }
Spells.CRYSTALLISE = {
  id = 181,
  name = "Crystallise",
  book = Book.ANCIENT,
  tab = Tab.SKILLING,
  level = 88,
  runes = { CHAOS = 6, FIRE = 6, SOUL = 6, WATER = 6 },
}
Spells.CRYSTAL_MASK = {
  id = 182,
  name = "Crystal Mask",
  book = Book.ANCIENT,
  tab = Tab.SKILLING,
  level = 90,
  runes = { BODY = 5, EARTH = 7, FIRE = 6, SOUL = 4 },
}
Spells.PRISM_OF_DOWSING = {
  id = 183,
  name = "Prism of Dowsing",
  book = Book.ANCIENT,
  tab = Tab.SKILLING,
  level = 86,
  runes = { EARTH = 3, FIRE = 3, NATURE = 3, SOUL = 3 },
}
Spells.RAPID_GROWTH = {
  id = 184,
  name = "Rapid Growth",
  book = Book.ANCIENT,
  tab = Tab.SKILLING,
  level = 88,
  runes = { EARTH = 3, NATURE = 3, SOUL = 3, WATER = 3 },
}
Spells.SPELLBOOK_SWAP_ANCIENT_BOOK =
  { id = 185, name = "Spellbook Swap", book = Book.ANCIENT, tab = Tab.SKILLING, level = 96, runes = { ASTRAL = 3, COSMIC = 2, LAW = 1 } }
Spells.SHIELD_DOME =
  { id = 186, name = "Shield Dome", book = Book.ANCIENT, tab = Tab.COMBAT, level = 84, runes = { EARTH = 3, SOUL = 3, WATER = 3 } }
Spells.INTERCEPT =
  { id = 187, name = "Intercept", book = Book.ANCIENT, tab = Tab.COMBAT, level = 77, runes = { AIR = 3, EARTH = 3, SOUL = 2 } }
Spells.ANALYSE = { id = 188, name = "Analyse", book = Book.ANY, tab = Tab.SKILLING, level = 1 }
Spells.DISASSEMBLE = { id = 189, name = "Disassemble", book = Book.ANY, tab = Tab.SKILLING, level = 1 }
Spells.MAZCAB_TELEPORT =
  { id = 191, name = "Mazcab Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 70, runes = { COSMIC = 3, LAW = 1, SOUL = 1 } }
Spells.SPIN_FLAX =
  { id = 194, name = "Spin Flax", book = Book.LUNAR, tab = Tab.SKILLING, level = 81, runes = { AIR = 5, ASTRAL = 1, NATURE = 2 } }
Spells.SPELLBOOK_SWAP_STANDARD_ANCIENT_BOOK = {
  id = 195,
  name = "Spellbook Swap (Standard)",
  book = Book.ANCIENT,
  tab = Tab.SKILLING,
  level = 96,
  runes = { ASTRAL = 3, COSMIC = 2, LAW = 1 },
}
Spells.SPELLBOOK_SWAP_LUNAR = {
  id = 196,
  name = "Spellbook Swap (Lunar)",
  book = Book.ANCIENT,
  tab = Tab.SKILLING,
  level = 96,
  runes = { ASTRAL = 3, COSMIC = 2, LAW = 1 },
}
Spells.SPELLBOOK_SWAP_STANDARD_LUNAR_BOOK = {
  id = 197,
  name = "Spellbook Swap (Standard)",
  book = Book.LUNAR,
  tab = Tab.SKILLING,
  level = 96,
  runes = { ASTRAL = 3, COSMIC = 2, LAW = 1 },
}
Spells.SPELLBOOK_SWAP_ANCIENT = {
  id = 198,
  name = "Spellbook Swap (Ancient)",
  book = Book.LUNAR,
  tab = Tab.SKILLING,
  level = 96,
  runes = { ASTRAL = 3, COSMIC = 2, LAW = 1 },
}
Spells.MAX_GUILD_TELEPORT = { id = 199, name = "Max guild Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.SKELETAL_HORROR_TELEPORT = { id = 200, name = "Skeletal horror Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.KANDARIN_MONASTERY_TELEPORT = { id = 201, name = "Kandarin monastery Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.MANOR_FARM_TELEPORT = { id = 202, name = "Manor farm Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.ANACHRONIA_TELEPORT =
  { id = 203, name = "Anachronia Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 72, runes = { EARTH = 1, LAW = 1, NATURE = 3 } }
Spells.GOLDEN_TOUCH = { id = 204, name = "Golden Touch", book = Book.ANY, tab = Tab.ABILITY, level = 55 }
Spells.WARS_RETREAT_TELEPORT = { id = 205, name = "War's Retreat Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.FIXATE = { id = 206, name = "Fixate", book = Book.ANY, tab = Tab.SKILLING, level = 1 }
Spells.TAVERLEY_TELEPORT =
  { id = 207, name = "Taverley Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 19, runes = { AIR = 3, FIRE = 1, LAW = 1 } }
Spells.TRAP_TELEKINESIS =
  { id = 208, name = "Trap Telekinesis", book = Book.LUNAR, tab = Tab.SKILLING, level = 97, runes = { AIR = 5, ASTRAL = 2, LAW = 1 } }
Spells.FIRE_URN = {
  id = 209,
  name = "Fire Urn",
  book = Book.LUNAR,
  tab = Tab.SKILLING,
  level = 82,
  runes = { ASTRAL = 1, EARTH = 5, FIRE = 10, WATER = 5 },
  makex = true,
  on = {
    name = "Unfired urns",
    ids = {
      40836,
      40796,
      20373,
      44766,
      40876,
      20403,
      40916,
      20343,
      39008,
      20421,
      59139,
      59129,
      59120,
      59187,
      59158,
      59168,
      59177,
      59149,
      59196,
    },
    makes = {
      58979,
      58980,
      58981,
      58982,
      58983,
      58984,
      58985,
      58986,
      58987,
      50546,
      58988,
      58989,
      58990,
      58991,
      58992,
      58993,
      58994,
      58995,
      58996,
    },
  },
}
Spells.SIFT_SOIL = {
  id = 210,
  name = "Sift Soil",
  book = Book.LUNAR,
  tab = Tab.SKILLING,
  level = 91,
  runes = { ASTRAL = 1, EARTH = 5, WATER = 10 },
  makex = true,
}
Spells.TELEKINETIC_GRIND =
  { id = 211, name = "Telekinetic Grind", book = Book.LUNAR, tab = Tab.SKILLING, level = 85, runes = { ASTRAL = 2, LAW = 1 } }
Spells.SMOKE_CLOUD = {
  id = 212,
  name = "Smoke Cloud",
  book = Book.ANCIENT,
  tab = Tab.COMBAT,
  level = 74,
  runes = { AIR = 10, BLOOD = 5, CHAOS = 5, SOUL = 5 },
}
Spells.ANIMATE_DEAD = {
  id = 213,
  name = "Animate Dead",
  book = Book.ANCIENT,
  tab = Tab.COMBAT,
  level = 84,
  runes = { BLOOD = 15, DEATH = 15, EARTH = 30, SOUL = 6 },
}
Spells.INCITE_FEAR =
  { id = 214, name = "Incite Fear", book = Book.ANCIENT, tab = Tab.COMBAT, level = 98, runes = { BLOOD = 2, SOUL = 1, WATER = 10 } }
Spells.EXSANGUINATE =
  { id = 215, name = "Exsanguinate", book = Book.ANCIENT, tab = Tab.COMBAT, level = 96, runes = { BLOOD = 1, FIRE = 2 } }
Spells.MAGMA_TEMPEST_TARGETED = { id = 216, name = "Magma Tempest (Targeted)", book = Book.ANY, tab = Tab.ABILITY, level = 85 }
Spells.MAGMA_TEMPEST = { id = 217, name = "Magma Tempest", book = Book.ANY, tab = Tab.ABILITY, level = 85 }
Spells.AL_KHARID_LODESTONE = { id = 218, name = "Al Kharid Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.ANACHRONIA_LODESTONE = { id = 219, name = "Anachronia Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.ARDOUGNE_LODESTONE = { id = 220, name = "Ardougne Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.ASHDALE_LODESTONE = { id = 221, name = "Ashdale Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.BANDIT_CAMP_LODESTONE = { id = 222, name = "Bandit Camp Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.BURTHORPE_LODESTONE = { id = 223, name = "Burthorpe Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.CANIFIS_LODESTONE = { id = 224, name = "Canifis Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.CATHERBY_LODESTONE = { id = 225, name = "Catherby Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.CITY_OF_UM_LODESTONE = { id = 226, name = "City of Um Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.DRAYNOR_LODESTONE = { id = 227, name = "Draynor Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.EAGLES_PEAK_LODESTONE = { id = 228, name = "Eagles' Peak Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.EDGEVILLE_LODESTONE = { id = 229, name = "Edgeville Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.FALADOR_LODESTONE = { id = 230, name = "Falador Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.FORT_FORINTHRY_LODESTONE = { id = 231, name = "Fort Forinthry Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.FREMENNIK_LODESTONE = { id = 232, name = "Fremennik Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.KARAMJA_LODESTONE = { id = 233, name = "Karamja Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.LUMBRIDGE_LODESTONE = { id = 234, name = "Lumbridge Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.LUNAR_ISLE_LODESTONE = { id = 235, name = "Lunar Isle Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.MENAPHOS_LODESTONE = { id = 236, name = "Menaphos Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.OOGLOG_LODESTONE = { id = 237, name = "Oo'glog Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.PORT_SARIM_LODESTONE = { id = 238, name = "Port Sarim Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.PRIFDDINAS_LODESTONE = { id = 239, name = "Prifddinas Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.SEERS_VILLAGE_LODESTONE = { id = 240, name = "Seers' Village Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.TAVERLEY_LODESTONE = { id = 241, name = "Taverley Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.TIRANNWN_LODESTONE = { id = 242, name = "Tirannwn Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.VARROCK_LODESTONE = { id = 243, name = "Varrock Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.WILDERNESS_LODESTONE = { id = 244, name = "Wilderness Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.YANILLE_LODESTONE = { id = 245, name = "Yanille Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.CHRISTMAS_VILLAGE_TELEPORT = { id = 246, name = "Christmas Village Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.BLOOMING_BURROW_TELEPORT = { id = 247, name = "Blooming Burrow Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.HARVEST_HOLLOW_TELEPORT = { id = 248, name = "Harvest Hollow Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.TEMPORAL_ANOMALY = {
  id = 249,
  name = "Temporal Anomaly",
  book = Book.NORMAL,
  tab = Tab.COMBAT,
  level = 97,
  runes = { AIR = 40, COSMIC = 15, SOUL = 6, TIME = 6 },
}
Spells.CRUMBLE_UNDEAD =
  { id = 250, name = "Crumble Undead", book = Book.NORMAL, tab = Tab.COMBAT, level = 78, runes = { AIR = 4, EARTH = 4, TIME = 1 } }
Spells.WESTERN_KHARAZI_JUNGLE_TELEPORT = {
  id = 251,
  name = "Western Kharazi Jungle Teleport",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 81,
  runes = { ASTRAL = 3, LAW = 2, TIME = 1 },
}
Spells.MOUNTAIN_CAMP_TELEPORT = {
  id = 252,
  name = "Mountain Camp Teleport",
  book = Book.LUNAR,
  tab = Tab.TELEPORT,
  level = 83,
  runes = { ASTRAL = 3, LAW = 3, TIME = 1 },
}
Spells.NORTH_WESTERN_ANACHRONIA_TELEPORT = {
  id = 253,
  name = "North-western Anachronia Teleport",
  book = Book.NORMAL,
  tab = Tab.TELEPORT,
  level = 75,
  runes = { LAW = 1, NATURE = 2, TIME = 1 },
}
Spells.EASTERN_ANACHRONIA_TELEPORT = {
  id = 254,
  name = "Eastern Anachronia Teleport",
  book = Book.NORMAL,
  tab = Tab.TELEPORT,
  level = 78,
  runes = { LAW = 1, NATURE = 2, TIME = 1 },
}
Spells.NORTHERN_LOST_GROVE_TELEPORT = {
  id = 255,
  name = "Northern Lost Grove Teleport",
  book = Book.NORMAL,
  tab = Tab.TELEPORT,
  level = 85,
  runes = { LAW = 3, NATURE = 4, TIME = 1 },
}
Spells.PARADOX =
  { id = 256, name = "Paradox", book = Book.LUNAR, tab = Tab.SKILLING, level = 88, runes = { ASTRAL = 4, CHAOS = 8, SOUL = 2, TIME = 7 } }
Spells.ADVANCE_TIME =
  { id = 257, name = "Advance Time", book = Book.NORMAL, tab = Tab.SKILLING, level = 93, runes = { COSMIC = 15, TIME = 20 } }
Spells.BASIC_ATTACK = { id = 258, name = "Basic Attack", book = Book.ANY, tab = Tab.ABILITY, level = 0 }
Spells.WENDLEWICK_LODESTONE = { id = 259, name = "Wendlewick Lodestone", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.WENDLEWICK_TELEPORT =
  { id = 260, name = "Wendlewick Teleport", book = Book.NORMAL, tab = Tab.TELEPORT, level = 28, runes = { AIR = 3, LAW = 1, WATER = 1 } }
Spells.VAMPYRISM = {
  id = 261,
  name = "Vampyrism",
  book = Book.ANCIENT,
  tab = Tab.COMBAT,
  level = 69,
  runes = { BLOOD = 15, DEATH = 10, FIRE = 40, SOUL = 6 },
}
Spells.PENANCE =
  { id = 262, name = "Penance", book = Book.ANCIENT, tab = Tab.COMBAT, level = 67, runes = { BODY = 30, CHAOS = 20, LAW = 3, SOUL = 10 } }
Spells.SUNLIGHT_SANDS_TELEPORT = { id = 263, name = "Sunlight Sands Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 0 }
Spells.HOUSE_TELEPORT_ANY_BOOK = { id = 264, name = "House Teleport", book = Book.ANY, tab = Tab.TELEPORT, level = 1 }
Spells.SANGUINE_OFFERING = { id = 265, name = "Sanguine offering", book = Book.ANY, tab = Tab.ABILITY, level = 96 }

-- tablets made with the spell's runes
local TABLETS = {
  VARROCK_TELEPORT = "POH_TABLET_VARROCKTELEPORT",
  LUMBRIDGE_TELEPORT = "POH_TABLET_LUMBRIDGETELEPORT",
  FALADOR_TELEPORT = "POH_TABLET_FALADORTELEPORT",
  HOUSE_TELEPORT_NORMAL_BOOK = "POH_TABLET_TELEPORTTOHOUSE",
  CAMELOT_TELEPORT = "POH_TABLET_CAMELOTTELEPORT",
  ARDOUGNE_TELEPORT = "POH_TABLET_ARDOUGNETELEPORT",
  WATCHTOWER_TELEPORT = "POH_TABLET_WATCHTOWERTELEPORT",
  GOD_WARS_DUNGEON_TELEPORT = "POH_TABLET_GODWARSTELEPORT",
  MAZCAB_TELEPORT = "POH_TABLET_MAZCABTELEPORT_SPELL",
  WENDLEWICK_TELEPORT = "POH_TABLET_WENDLEWICK",
  EASTERN_ANACHRONIA_TELEPORT = "POH_TABLET_ANACHRONIA_EAST",
  NORTH_WESTERN_ANACHRONIA_TELEPORT = "POH_TABLET_ANACHRONIA_NORTH_WEST",
  NORTHERN_LOST_GROVE_TELEPORT = "POH_TABLET_LOST_GROVE_NORTH",
  BONES_TO_BANANAS = "POH_TABLET_BONESTOBANANAS",
  BONES_TO_PEACHES = "POH_TABLET_BONESTOPEACHES",
  LVL_1_ENCHANT = "POH_TABLET_ENCHANTSAPPHIRE",
  LVL_2_ENCHANT = "POH_TABLET_ENCHANTEMERALD",
  LVL_3_ENCHANT = "POH_TABLET_ENCHANTRUBY",
  LVL_4_ENCHANT = "POH_TABLET_ENCHANTDIAMOND",
  LVL_5_ENCHANT = "POH_TABLET_ENCHANTDRAGONSTONE",
  LVL_6_ENCHANT = "POH_TABLET_ENCHANTONYX",
  PADDEWWA_TELEPORT = "POH_TABLET_PADDEWWA",
  SENNTISTEN_TELEPORT = "POH_TABLET_SENNTISTEN",
  KHARYRLL_TELEPORT = "POH_TABLET_KHARYRLL",
  LASSAR_TELEPORT = "POH_TABLET_LASSAR",
  DAREEYAK_TELEPORT = "POH_TABLET_DAREEYAK",
  CARRALLANGAR_TELEPORT = "POH_TABLET_CARRALLANGER",
  ANNAKARL_TELEPORT = "POH_TABLET_ANNAKARL",
  GHORROCK_TELEPORT = "POH_TABLET_GHORROCK",
  MOONCLAN_TELEPORT = "POH_TABLET_MOONCLAN",
  OURANIA_TELEPORT = "POH_TABLET_ZMI",
  SOUTH_FALADOR_TELEPORT = "POH_TABLET_SOUTH_FALADOR",
  WATERBIRTH_TELEPORT = "POH_TABLET_WATERBIRTH",
  BARBARIAN_TELEPORT = "POH_TABLET_BARBARIAN",
  NORTH_ARDOUGNE_TELEPORT = "POH_TABLET_NORTH_ARDOUGNE",
  KHAZARD_TELEPORT = "POH_TABLET_KHAZARD",
  FISHING_GUILD_TELEPORT = "POH_TABLET_FISHING_GUILD",
  CATHERBY_TELEPORT = "POH_TABLET_CATHERBY",
  ICE_PLATEAU_TELEPORT = "POH_TABLET_ICE_PLATEAU_LUNAR",
  TROLLHEIM_FARM_TELEPORT = "POH_TABLET_TROLLHEIM_FARM",
  MOUNTAIN_CAMP_TELEPORT = "POH_TABLET_MOUNTAIN_CAMP",
  WESTERN_KHARAZI_JUNGLE_TELEPORT = "POH_TABLET_KHARAZI_JUNGLE_WEST",
}
for spell, tablet in pairs(TABLETS) do
  Spells[spell].tablet = tablet
end

return Spells
