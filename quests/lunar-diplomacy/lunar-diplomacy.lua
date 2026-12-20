--[[To reset:
!setvar LUNAR_QUEST 0
!setvar LUNAR_QUEST1 0
!setvar LUNAR_QUEST2 0
!setvar LUNAR_QUEST3 0
!setvar LUNAR_QUEST4 0
!setvar LUNAR_QUEST5 0
!setvar LUNAR_LASTTIME 0
]]

local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DiceStep = require("quests/lunar-diplomacy/dice-step")
local EmoteStep = require("src/steps/emote")
local FollowerRequirement = require("src/requirements/follower")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local HurdlesStep = require("quests/lunar-diplomacy/hurdles-step")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuffStep = require("quests/lunar-diplomacy/puff-step")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local RacingRequirement = require("quests/lunar-diplomacy/racing-requirement")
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
local LOKAR = wp(2620, 3688, 0)
local BRUNDT = wp(2658, 3670, 0)
local BENTLEY = wp(2222, 3796, 2)
local JACK = wp(2222, 3788, 1)
local SHULTZ = wp(2224, 3813, 2)
local BURNS = wp(2221, 3788, 0)
local LEE = wp(2224, 3788, 3)
local DAVEY = wp(2223, 3791, 2)
local CABIN_BOY = wp(2225, 3789, 3)
local ONEIROMANCER = wp(2151, 3867, 0)
local YAGA_HOUSE = wp(2085, 3931, 0)
local YAGA = wp(3103, 4448, 0)
local PAULINE = wp(2070, 3917, 0)
local METEORA = wp(2083, 3890, 0)
local SELENE = wp(2079, 3912, 0)
local RIMAE = wp(2104, 3909, 0)
local ETHEREAL = wp(1762, 5088, 2)
local ME = wp(1823, 5087, 2)
local SUQAH = Zone:new(wp(2121, 3933, 0), wp(2172, 3961, 0)):centre() -- the middle of their area north-east of the town

-- Locations
local PIER_LADDER = wp(2209, 3804, 0)
local SHIP_BOARD = wp(2219, 3798, 2) -- westernmost deck tile that counts as boarded
local LUNAR_GANGWAY = wp(2127, 3893, 2)
local LUNAR_PIER_LADDER = wp(2118, 3894, 1)
local LUNAR_TOWN = wp(2100, 3914, 0)
local YAGA_DOOR = wp(3103, 4446, 0)
local SINK = wp(2091, 3923, 0)
local MINE_LADDER = wp(2142, 3944, 0)
local RELLEKKA_FURNACE = wp(2617, 3667, 0)
local RELLEKKA_ANVIL = wp(2620, 3665, 0)
local RING_SPOT = wp(2078, 3863, 0)
local BRAZIER = wp(2073, 3912, 0)
local LECTERN = wp(1760, 5088, 2)

local LOKAR_IDS = { id.NPC.LUNAR_FREMENNIK_PIRATE_BY_RELLEKKA, id.NPC.LUNAR_FREMENNIK_PIRATE_BY_PIRATESHIP }
local BENTLEY_IDS = { id.NPC.LUNAR_PIRATE_CAPTAIN_1OP, id.NPC.LUNAR_PIRATE_CAPTAIN_2OPS, id.NPC.LUNAR_PIRATE_CAPTAIN }
local JACK_IDS = { id.NPC.LUNAR_PIRATE_NAVIGATOR, id.NPC.LUNAR_PIRATE_NAVIGATOR_MULTI }
local LEE_ID = id.NPC.LUNAR_PIRATE_GENERIC_PIRATE_9
local CABIN_BOY_IDS = { id.NPC.LUNAR_PIRATE_CABIN_BOY, id.NPC.LUNAR_PIRATE_CABIN_BOY_BASE_CONFIG }
local ONEIROMANCER_ID = id.NPC.LUNAR_ONEIROMANCER
local PAULINE_ID = id.NPC.LUNAR_MOONCLAN_MONK1
local METEORA_ID = id.NPC.LUNAR_MOONCLAN_MONK2
local SELENE_ID = id.NPC.LUNAR_MOONCLAN_MONK4
local RIMAE_ID = id.NPC.LUNAR_MOONCLAN_MONK5
local SUQAH_IDS = {
  id.NPC.LUNAR_SUQKA,
  id.NPC.LUNAR_SUQKA2,
  id.NPC.LUNAR_SUQKA3,
  id.NPC.LUNAR_SUQKA4,
  id.NPC.LUNAR_SUQKA5,
  id.NPC.LUNAR_SUQKA6,
  id.NPC.LUNAR_SUQKA7,
}
local ETHEREAL_IDS = { id.NPC.LUNAR_MOON_DREAM_MAN, id.NPC.LUNAR_MOON_DREAM_LADY }
local ME_IDS = { id.NPC.QUEST_LUNAR_MIRROR_OF_PLAYER, id.NPC.QUEST_LUNAR_MIRROR_OF_PLAYER_FEMALE }
local LANTERN_IDS = {
  id.Obj.BULLSEYE_LANTERN_EMPTY,
  id.Obj.BULLSEYE_LANTERN_NOLENS,
  id.Obj.BULLSEYE_LANTERN_UNLIT,
  id.Obj.BULLSEYE_LANTERN_LIT,
}
local STALAGMITES = { id.Loc.LUNAR_MINE_STALAGMITE_SMALL, id.Loc.LUNAR_MINE_STALAGMITE_TWIN }
local MINE_ORE_TEXT = "Mine a stalagmite west of the rune essence rock for a lunar ore."

local SEAL_FREE_SLOTS = 1 -- Brundt hands over the seal of passage
local GEAR_FREE_SLOTS = 11 -- the Oneiromancer hands the lunar gear back, with the kindling
local CREW_FREE_SLOTS = 2 -- the cabin boy hands over a lantern and a lens
local FINISH_FREE_SLOTS = 1 -- the astral runes reward
local ITEM_FREE_SLOTS = 1 -- Baba Yaga's vial, Pauline's cape, the tiara and the ring each take one
local LUNAR_ISLE_FREE_SLOTS = 7 -- 4 suqah hides, the tooth, the lunar ore and Baba Yaga's vial
local THREAD = 2

local STAGE = {
  start = 0,
  sealOfPassage = 10,
  backToLokar = 20,
  bentley = 30,
  jack = 40,
  bentleyAgain = 45,
  jackAgain = 50,
  shultz = 60,
  burns = 70,
  lee = 80,
  davey = 90,
  cabinBoy = 100,
  setSail = 120,
  arrived = 125,
  oneiromancer = 130,
  babaYaga = 135,
  potion = 140,
  staff = 145,
  gotStaff = 150,
  gear = 155,
  enterDream = 160,
  inDream = 165,
  challenges = 170,
  fight = 175,
  finish = 180,
}
-- Each rubbed symbol raises LUNAR_QUEST_MAIN by 2, from 110 to 118
local SYMBOL_STAGES = { 110, 112, 114, 116, 118 }
local SYMBOL_RUBBED = 2 -- LUNAR_QUEST_SYMBOLPRES* once the symbol is rubbed away

-- The decks of the ship, from the hold up. Each has the stairs up and down from it.
local DECKS = {
  { name = "hold", up = { loc = id.Loc.HUMAN_VEHICLE_SHIP_LUNAR_ISLES_LVL0B_LADDER, coord = wp(2222, 3805, 0) } },
  {
    name = "lower deck",
    up = { loc = id.Loc.HUMAN_VEHICLE_SHIP_LUNAR_ISLES_LVL1B_LADDER, coord = wp(2222, 3798, 1) },
    down = { loc = id.Loc.HUMAN_VEHICLE_SHIP_LUNAR_ISLES_LVL1A_LADDER, coord = wp(2222, 3804, 1) },
  },
  {
    name = "main deck",
    up = { loc = id.Loc.HUMAN_VEHICLE_SHIP_LUNAR_ISLES_LVL2C_LADDER, coord = wp(2218, 3791, 2) },
    down = { loc = id.Loc.HUMAN_VEHICLE_SHIP_LUNAR_ISLES_LVL2B_LADDER, coord = wp(2222, 3798, 2) },
  },
  { name = "top deck", down = { loc = id.Loc.HUMAN_VEHICLE_SHIP_LUNAR_ISLES_LVL2C_LADDER_TOP, coord = wp(2218, 3791, 3) } },
}
local HOLD, LOWER_DECK, MAIN_DECK, TOP_DECK = 1, 2, 3, 4

local SYMBOLS = {
  {
    text = "the southernmost stack of barrels in the hold",
    loc = id.Loc.QUEST_LUNAR_SACK_PILE_SYMBOL_MULTI,
    coord = wp(2218, 3794, 0),
    deck = HOLD,
    var = "LUNAR_QUEST_SYMBOLPRES3",
  },
  {
    text = "the big support in the middle of the hold",
    loc = id.Loc.QUEST_LUNAR_SUPPORT_SYMBOL_MULTI,
    coord = wp(2222, 3797, 0),
    deck = HOLD,
    var = "LUNAR_QUEST_SYMBOLPRES1",
  },
  {
    text = "the chest north-west of the ladder in the hold",
    loc = id.Loc.QUEST_LUNAR_CHEST_SYMBOL_MULTI,
    coord = wp(2220, 3808, 0),
    deck = HOLD,
    var = "LUNAR_QUEST_SYMBOLPRES5",
  },
  {
    text = "the long cannon at the south end of the lower deck, behind 'Bird's-Eye' Jack",
    loc = id.Loc.QUEST_LUNAR_CANNON_SYMBOL_MULTI,
    coord = wp(2220, 3784, 1),
    deck = LOWER_DECK,
    var = "LUNAR_QUEST_SYMBOLPRES2",
  },
  {
    text = "the wallchart in the southernmost room of the main deck",
    loc = id.Loc.QUEST_LUNAR_WALLCHART_SYMBOL_MULTI,
    coord = wp(2220, 3789, 2),
    deck = MAIN_DECK,
    var = "LUNAR_QUEST_SYMBOLPRES4",
  },
}

local ALTARS = {
  {
    element = "air",
    where = "west of Varrock",
    ruins = id.Loc.AIRTEMPLE_RUINED,
    ruinsCoord = wp(3127, 3405, 0),
    altar = id.Loc.AIR_ALTAR,
    altarCoord = wp(2844, 4834, 0),
    zone = Zone:new(wp(2816, 4800, 0), wp(2879, 4863, 0)),
    talismanName = "Air talisman",
    talisman = id.Obj.AIR_TALISMAN,
    staff = id.Obj.DRAMEN_STAFF,
  },
  {
    element = "fire",
    where = "north of Al Kharid",
    ruins = id.Loc.FIRETEMPLE_RUINED,
    ruinsCoord = wp(3313, 3255, 0),
    altar = id.Loc.FIRE_ALTAR,
    altarCoord = wp(2585, 4838, 0),
    zone = Zone:new(wp(2560, 4800, 0), wp(2623, 4863, 0)),
    talismanName = "Fire talisman",
    talisman = id.Obj.FIRE_TALISMAN,
    staff = id.Obj.DRAMEN_STAFF_AIR,
  },
  {
    element = "water",
    where = "in Lumbridge Swamp",
    ruins = id.Loc.WATERTEMPLE_RUINED,
    ruinsCoord = wp(3183, 3158, 0),
    altar = id.Loc.WATER_ALTAR,
    altarCoord = wp(3484, 4836, 0),
    zone = Zone:new(wp(3456, 4800, 0), wp(3519, 4863, 0)),
    talismanName = "Water talisman",
    talisman = id.Obj.WATER_TALISMAN,
    staff = id.Obj.DRAMEN_STAFF_FIRE,
  },
  {
    element = "earth",
    where = "south of Fort Forinthry",
    ruins = id.Loc.EARTHTEMPLE_RUINED,
    ruinsCoord = wp(3306, 3474, 0),
    altar = id.Loc.EARTH_ALTAR,
    altarCoord = wp(2658, 4841, 0),
    zone = Zone:new(wp(2624, 4800, 0), wp(2687, 4863, 0)),
    talismanName = "Earth talisman",
    talisman = id.Obj.EARTH_TALISMAN,
    staff = id.Obj.DRAMEN_STAFF_WATER,
  },
}

local GEAR = {
  { name = "Lunar helm", item = id.Obj.LUNAR_HELMET, given = "LUNAR_PT2_ONEIRO_GIVEN_HELM" },
  { name = "Lunar cape", item = id.Obj.LUNAR_CAPE, given = "LUNAR_PT2_ONEIRO_GIVEN_CAPE" },
  { name = "Lunar amulet", item = id.Obj.LUNAR_AMULET, given = "LUNAR_PT2_ONEIRO_GIVEN_AMULET" },
  { name = "Lunar torso", item = id.Obj.LUNAR_TORSO, given = "LUNAR_PT2_ONEIRO_GIVEN_TORSO" },
  { name = "Lunar legs", item = id.Obj.LUNAR_LEGS, given = "LUNAR_PT2_ONEIRO_GIVEN_TROUSERS" },
  { name = "Lunar gloves", item = id.Obj.LUNAR_GLOVES, given = "LUNAR_PT2_ONEIRO_GIVEN_GLOVES" },
  { name = "Lunar boots", item = id.Obj.LUNAR_BOOTS, given = "LUNAR_PT2_ONEIRO_GIVEN_BOOTS" },
  { name = "Lunar ring", item = id.Obj.LUNAR_RING, given = "LUNAR_PT2_ONEIRO_GIVEN_RING" },
}
local HELM, CAPE, AMULET, TORSO, LEGS, GLOVES, BOOTS = 1, 2, 3, 4, 5, 6, 7
local CLOTHES = { TORSO, LEGS, GLOVES, BOOTS }

local CHALLENGES = {
  {
    name = "Dicing",
    platform = id.Loc.QUEST_LUNAR_SPRING_DICE_MULTI,
    platformCoord = wp(1751, 5080, 2),
    zone = Zone:new(wp(1730, 5059, 2), wp(1741, 5070, 2)),
    npc = id.NPC.LUNAR_MOON_DREAM_DICE_GAME_MAN,
    text = "Talk to Ethereal Fluke and roll the dice until they add up to the number he calls. Rolling a die turns it upside down, so each one is either 1 or 6, 2 or 5, 3 or 4.",
    done = { var = "LUNAR_DICE_PROG", value = 5 },
    started = "LUNAR_DICE_CURNUM",
  },
  {
    name = "Number sequence",
    platform = id.Loc.QUEST_LUNAR_SPRING_NUMBERS_MULTI,
    platformCoord = wp(1768, 5080, 2),
    zone = Zone:new(wp(1780, 5060, 2), wp(1788, 5068, 2)),
    npc = id.NPC.LUNAR_MOON_DREAM_NUMBERS_GAME_MAN,
    text = "Talk to Ethereal Numerator and click the next two numbers of his sequences, five times.",
    done = { var = "LUNAR_NUM_PROG", value = 5 },
    started = "LUNAR_NUM_INTRO",
  },
  {
    name = "Logging race",
    platform = id.Loc.QUEST_LUNAR_SPRING_TREE_MULTI,
    platformCoord = wp(1764, 5098, 2),
    zone = Zone:new(wp(1749, 5108, 2), wp(1770, 5115, 2)),
    npc = id.NPC.LUNAR_MOON_DREAM_TREES_GAME_MAN,
    text = "Talk to Ethereal Perceptive, then chop 20 dream logs to the west and deposit them on your log pile before he does.",
    dialog = "Ok, let's go!",
    done = { var = "LUNAR_TREE_PROG", value = 1 },
    started = "LUNAR_TREE_PLAYING",
  },
  {
    name = "Memorisation",
    platform = id.Loc.QUEST_LUNAR_SPRING_JUMP_MULTI,
    platformCoord = wp(1751, 5095, 2),
    zone = Zone:new(wp(1730, 5078, 2), wp(1741, 5113, 2)),
    npc = id.NPC.LUNAR_MOON_DREAM_JUMPING_GAME_MAN,
    text = "Talk to Ethereal Guide, then cross the chasm by jumping on the right dream puffs. Remember the ones that hold you, the path stays the same.",
    done = { var = "LUNAR_FLOOR_PROG", value = 1 },
  },
  {
    name = "The hurdles",
    platform = id.Loc.QUEST_LUNAR_SPRING_POWER_MULTI,
    platformCoord = wp(1770, 5088, 2),
    zone = Zone:new(wp(1781, 5078, 2), wp(1788, 5109, 2)),
    npc = id.NPC.LUNAR_MOON_DREAM_POWER_GAME_MAN,
    text = "Talk to Ethereal Expert and race him over the hurdles.",
    dialog = { "Ok.", "Eat my dust!" }, -- the second starts a rematch after losing
    done = { var = "LUNAR_SKILL_PROG", value = 1 },
  },
  {
    name = "Copy cat",
    platform = id.Loc.QUEST_LUNAR_SPRING_MUSIC_MULTI,
    platformCoord = wp(1765, 5079, 2),
    zone = Zone:new(wp(1765, 5056, 2), wp(1774, 5071, 2)),
    npc = {
      id.NPC.LUNAR_MOON_DREAM_MUSIC_GAME_MAN,
      id.NPC.LUNAR_MOON_DREAM_MUSIC_GAME_MAN_MULTI1,
      id.NPC.LUNAR_MOON_DREAM_MUSIC_GAME_MAN_MULTI2,
    },
    text = "Talk to Ethereal Mimic, then click on them and copy the emote they perform, five times.",
    dialog = "Suppose I may as well have a go.",
    done = { var = "LUNAR_EMOTE_PROG", value = 5 },
    started = "LUNAR_EMOTE_LOC",
  },
}

local DICING, NUMBERS, LOGGING, MEMORISATION, HURDLES, COPY_CAT = 1, 2, 3, 4, 5, 6
-- Ethereal Mimic's emote in each round, by LUNAR_EMOTE_LOC, the same for every player seen so far.
-- Round 2 is a bow, which female characters do as a curtsy.
local EMOTES = { "Cry", "Bow", "Dance", "Wave", "Think" }
local FEMALE_EMOTES = { [2] = "Curtsy" }
local FEMALE = 1 -- LUNAR_GENDER
local LOGS_TO_WIN = 20
local MY_TREES = { wp(1749, 5110, 2), wp(1749, 5112, 2), wp(1751, 5108, 2), wp(1751, 5114, 2) }
local MY_LOG_PILE = wp(1759, 5110, 2)
local EXPERT_LANE = Zone:new(wp(1782, 5082, 2), wp(1782, 5107, 2))

local SEQUENCES = {
  [0] = { 7, 9, said = "1, 3, 5" },
  [1] = { 3, 7, said = "1, 9, 2, 8" },
  [2] = { 6, 7, said = "0, 1, 3, 4" },
  [3] = { 1, 5, said = "1, 1, 1, 2, 1, 3, 1, 4" },
  [4] = { 2, 0, said = "8, 6, 4" },
  [5] = { 4, 5, said = "1, 2, 3" },
  [6] = { 1, 6, said = "3, 4, 2, 5" },
  [7] = { 3, 4, said = "1, 6, 2, 5" },
  [8] = { 3, 4, said = "1, 1, 2, 2, 3" },
  [9] = { 3, 6, said = "1, 4, 2, 5" },
  [10] = { 3, 1, said = "9, 7, 5" },
  [11] = { 8, 9, said = "2, 3, 5, 6" },
  [12] = { 4, 8, said = "2, 6, 3, 7" },
  [13] = { 5, 1, said = "1, 1, 2, 3, 1, 1, 4" },
  [14] = { 5, 4, said = "9, 8, 7, 6" },
  [15] = { 5, 1, said = "7, 3, 6, 2" },
}
local NUMBER_LOCS = {
  [0] = id.Loc.LUNAR_DREAM_NUMBER_0,
  id.Loc.LUNAR_DREAM_NUMBER_1,
  id.Loc.LUNAR_DREAM_NUMBER_2,
  id.Loc.LUNAR_DREAM_NUMBER_3,
  id.Loc.LUNAR_DREAM_NUMBER_4,
  id.Loc.LUNAR_DREAM_NUMBER_5,
  id.Loc.LUNAR_DREAM_NUMBER_6,
  id.Loc.LUNAR_DREAM_NUMBER_7,
  id.Loc.LUNAR_DREAM_NUMBER_8,
  id.Loc.LUNAR_DREAM_NUMBER_9,
}

---@class LunarDiplomacy: QuestHelper
local LunarDiplomacy = QuestHelper:new("Lunar Diplomacy", "LUNAR_DIPLOMACY")

function LunarDiplomacy:setupZones()
  self.pierLadderBase = Zone:new(wp(2176, 3782, 0), wp(2214, 3836, 0))
  self.decks = {}
  for i = 1, #DECKS do
    self.decks[i] = Zone:new(wp(2217, 3781, i - 1), wp(2235, 3820, i - 1))
  end
  self.gangway = Zone:new(wp(2209, 3796, 2), wp(2216, 3803, 2))
  -- Boarding talks to Captain Bentley only progress east of the gangway and the west edge of the main deck
  self.notBoarded = Zone:new(wp(2209, 3796, 2), wp(2218, 3803, 2))
  self.shipAtLunar = Zone:new(wp(2128, 3884, 2), wp(2145, 3919, 2))
  self.lunarPier = Zone:new(wp(2116, 3889, 1), wp(2131, 3902, 1))
  self.lunarIsle = Zone:new(wp(2048, 3841, 0), wp(2174, 3968, 0))
  self.yagaHouse = Zone:new(wp(3101, 4447, 0), wp(3105, 4451, 0))
  self.lunarMine = Zone:new(wp(2300, 10313, 2), wp(2370, 10354, 2))
  self.dreamCentre = Zone:new(wp(1748, 5076, 2), wp(1771, 5099, 2))
  self.dreamArena = Zone:new(wp(1812, 5076, 2), wp(1840, 5099, 2))
end

function LunarDiplomacy:setupRequirements()
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 1000):includeMoneyPouch():setNote("For tanning the suqah hides.")
  self.dramenStaff = ItemRequirement:new("Dramen staff", id.Obj.DRAMEN_STAFF):setHighlightInInventory(true)
  self.spade = ItemRequirement:new("Spade", id.Obj.SPADE)
    :setHighlightInInventory(true)
    :setNote("It has to be in your backpack, the tool belt one doesn't work.")
  self.talismans = {}
  for i, altar in ipairs(ALTARS) do
    self.talismans[i] = ItemRequirement:new(altar.talismanName, altar.talisman)
      :setNote("Or another way into the altar, like the Abyss or a wicked hood.")
  end
  self.thread = ItemRequirement:new("Thread", id.Obj.THREAD, THREAD):setObtainableDuringQuest():setNote("Rimae sells some.")
  self.guam = ItemRequirement:new("Clean guam", id.Obj.GUAM_LEAF)
    :setHighlightInInventory(true)
    :setObtainableDuringQuest()
    :setNote("Suqah often drop grimy guam.")
  self.marrentill = ItemRequirement:new("Clean marrentill", id.Obj.MARENTILL)
    :setHighlightInInventory(true)
    :setObtainableDuringQuest()
    :setNote("Suqah often drop grimy marrentill. Cleaning it needs 9 Herblore.")
  self.combatRunes = Requirement:new("Runes for combat spells, ideally fire spells. Elemental staves can't be wielded in the dream.")
  self.itemReqs = {
    self.coins,
    self.dramenStaff,
    self.spade,
    self.thread,
    self.guam,
    self.marrentill,
    self.combatRunes,
    table.unpack(self.talismans),
  }

  self.combatGear = Requirement:new("Armour, weapons and food for the suqah (level 79) and Me")
  self.agilityBoost = Requirement:new("An Agility boost, like a summer pie, for the hurdles")
  self.itemRecs = { self.combatGear, self.agilityBoost }

  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 61, true),
    SkillRequirement:new(SkillType.DEFENCE, 40, true),
    SkillRequirement:new(SkillType.FIREMAKING, 49, true),
    SkillRequirement:new(SkillType.HERBLORE, 5, true),
    SkillRequirement:new(SkillType.MAGIC, 65, true),
    SkillRequirement:new(SkillType.MINING, 60, true),
    SkillRequirement:new(SkillType.WOODCUTTING, 55, true),
  }

  self.seal = ItemRequirement:new("Seal of passage", id.Obj.LUNAR_SEAL_OF_PASSAGE):includeWorn():setNote(
    "Talking to anyone on Lunar Isle without it sends you back to Rellekka. If it's in your bank, withdraw it. Otherwise Brundt has another one."
  )
  local sealOwned = self.seal:copy():alsoCheckBank()
  self.sealBanked = Logic.AND(Logic.NOT(self.seal), sealOwned)
  self.lostSeal = Logic.NOT(sealOwned)
  self.sealSlots = FreeInventorySlotRequirement:new(SEAL_FREE_SLOTS)
  self.crewSlots = FreeInventorySlotRequirement:new(CREW_FREE_SLOTS)
  self.lens = ItemRequirement:new("Emerald lens", id.Obj.BULLSEYE_LANTERN_LENS_LUNAR_QUEST):setHighlightInInventory(true)
  self.lantern = ItemRequirement:new("Bullseye lantern", LANTERN_IDS):setHighlightInInventory(true)
  self.emeraldLantern = ItemRequirement:new("Emerald lantern", id.Obj.BULLSEYE_LANTERN_UNLIT_LUNAR_QUEST):setHighlightInInventory(true)
  self.litLantern = ItemRequirement:new("Lit emerald lantern", id.Obj.BULLSEYE_LANTERN_LIT_LUNAR_QUEST):setHighlightInInventory(true)

  self.emptyVial = ItemRequirement:new("Empty vial", id.Obj.LUNAR_MOONCLAN_LIMINAL_VIAL_EMPTY):setHighlightInInventory(true)
  self.itemSlots = FreeInventorySlotRequirement:new(ITEM_FREE_SLOTS)
  self.lunarIsleSlots = FreeInventorySlotRequirement:new(LUNAR_ISLE_FREE_SLOTS)
  self.lostVial = Logic.NOT(ItemRequirement:new("Vial", {
    id.Obj.LUNAR_MOONCLAN_LIMINAL_VIAL_EMPTY,
    id.Obj.LUNAR_MOONCLAN_LIMINAL_VIAL_WATER,
    id.Obj.LUNAR_MOONCLAN_LIMINAL_MARR,
    id.Obj.LUNAR_MOONCLAN_LIMINAL_GUAM,
    id.Obj.LUNAR_MOONCLAN_LIMINAL_GUAMMARR,
    id.Obj.LUNAR_MOONCLAN_LIMINAL_VIAL_FULL,
  }))
  self.vialForGuam = ItemRequirement
    :new("Vial of water or marr vial", { id.Obj.LUNAR_MOONCLAN_LIMINAL_VIAL_WATER, id.Obj.LUNAR_MOONCLAN_LIMINAL_MARR })
    :setHighlightInInventory(true)
  self.guamVial = ItemRequirement:new("Guam vial", id.Obj.LUNAR_MOONCLAN_LIMINAL_GUAM):setHighlightInInventory(true)
  self.guamMarrVial = ItemRequirement:new("Guam-marr vial", id.Obj.LUNAR_MOONCLAN_LIMINAL_GUAMMARR):setHighlightInInventory(true)
  self.sleepVial = ItemRequirement:new("Waking sleep vial", id.Obj.LUNAR_MOONCLAN_LIMINAL_VIAL_FULL)
  self.sleepVialToUse = self.sleepVial:copy():setHighlightInInventory(true)
  self.noFollower = FollowerRequirement:none()
  self.tooth = ItemRequirement:new("Suqah tooth", id.Obj.SUQKA_TOOTH):setHighlightInInventory(true)
  self.groundTooth = ItemRequirement:new("Ground tooth", id.Obj.LUNAR_GROUNDTOOTH):setHighlightInInventory(true)
  self.toothOnGround = GroundItemRequirement:new(id.Obj.SUQKA_TOOTH)
  self.toothDrop = self.tooth:copy():setHighlightInInventory(false)
  self.guamDrop = ItemRequirement:new("Grimy or clean guam", { id.Obj.UNIDENTIFIED_GUAM, id.Obj.GUAM_LEAF })
  self.marrentillDrop = ItemRequirement:new("Grimy or clean marrentill", { id.Obj.UNIDENTIFIED_MARENTILL, id.Obj.MARENTILL })
  self.grimyGuam = ItemRequirement:new("Grimy guam", id.Obj.UNIDENTIFIED_GUAM):setHighlightInInventory(true)
  self.grimyMarrentill = ItemRequirement:new("Grimy marrentill", id.Obj.UNIDENTIFIED_MARENTILL):setHighlightInInventory(true)
  self.mustCleanGuam = Logic.AND(self.grimyGuam, Logic.NOT(self.guam))
  self.mustCleanMarrentill = Logic.AND(self.grimyMarrentill, Logic.NOT(self.marrentill))

  self.lunarStaff = ItemRequirement:new("Lunar staff", id.Obj.LUNAR_MOONCLAN_LIMINAL_STAFF):includeWorn()
  self.staffs = {}
  self.staffs[1] = self.dramenStaff
  for i = 2, #ALTARS do
    self.staffs[i] = ItemRequirement:new("Partly made lunar staff", ALTARS[i].staff):setHighlightInInventory(true)
  end

  self.lunarOre = ItemRequirement:new("Lunar ore", id.Obj.QUEST_LUNAR_MAGIC_ORE)
  self.lunarBar = ItemRequirement:new("Lunar bar", id.Obj.QUEST_LUNAR_MAGIC_BAR)
  self.tiara = ItemRequirement:new("A special tiara", id.Obj.LUNAR_TIARA)
  self.tiaraOnGround = GroundItemRequirement:new(id.Obj.LUNAR_TIARA)
  self.hides = ItemRequirement:new("Suqah hide", id.Obj.SUQKA_HIDE_UNTANNED, #CLOTHES):setObtainableDuringQuest()
  self.tannedHide = ItemRequirement:new("Tanned suqah hide", id.Obj.SUQKA_HIDE):setHighlightInInventory(true)
  self.kindling = ItemRequirement:new("Kindling", id.Obj.LUNAR_MOONCLAN_KINDLING):setHighlightInInventory(true)
  self.soakedKindling = ItemRequirement:new("Soaked kindling", id.Obj.LUNAR_MOONCLAN_KINDLING_SOAKED):setHighlightInInventory(true)
  self.gearSlots = FreeInventorySlotRequirement:new(GEAR_FREE_SLOTS)
  self.kitSlots = FreeSlotsRequirement:new({ self.kindling, self.sleepVial })
  self.finishSlots = FreeInventorySlotRequirement:new(FINISH_FREE_SLOTS)
  self.dreamLogs = ItemRequirement:new("Dream logs", id.Obj.LUNAR_DREAM_LOGS)
  self.logsCollected = VarCountRequirement:new("Dream logs collected", "LUNAR_LOGCOL", LOGS_TO_WIN)
  local dreamLogs = self.dreamLogs
  ---The logs on your pile and the ones still carried
  function self.logsCollected:count() return VarCountRequirement.count(self) + (dreamLogs:totalCount() or 0) end
  local depositNow = { Logic.NOT(FreeInventorySlotRequirement:new(1)) }
  for carried = 1, LOGS_TO_WIN do
    depositNow[#depositNow + 1] = Logic.AND(
      ItemRequirement:new("Dream logs", id.Obj.LUNAR_DREAM_LOGS, carried),
      VarRequirement:new("LUNAR_LOGCOL", LOGS_TO_WIN - carried)
    )
  end
  self.depositLogsNow = Logic.AND(self.dreamLogs, Logic.OR(table.unpack(depositNow)))

  self.gearItems = {}
  self.hadGear = {}
  self.wornGear = {}
  self.gaveGear = {}
  local owned = { self.lunarStaff:copy():alsoCheckBank() }
  for i, piece in ipairs(GEAR) do
    owned[#owned + 1] = ItemRequirement:new(piece.name, piece.item):includeWorn():alsoCheckBank()
    self.gaveGear[i] = VarRequirement:new(piece.given, 1)
    self.gearItems[i] = ItemRequirement:new(piece.name, piece.item):includeWorn():hideConditioned(self.gaveGear[i])
    self.hadGear[i] = Logic.OR(owned[#owned], self.gaveGear[i])
    self.wornGear[i] = WornRequirement:new(piece.name .. " (worn)", piece.item)
  end
  self.wornGear[#GEAR + 1] = WornRequirement:new("Lunar staff (worn)", id.Obj.LUNAR_MOONCLAN_LIMINAL_STAFF)
  self.wornAllGear = Logic.AND(self.wornGear):setName("Full lunar gear (worn)")
  self.missingGear = Logic.NOT(Logic.AND(owned))
  self.reclaimSlots = FreeSlotsRequirement:new(owned)
  self.gathered = Logic.AND(Logic.OR(self.tooth, self.groundTooth), self.hides, self.guamDrop, self.marrentillDrop)
  self.gatherSlots = FreeSlotsRequirement:new({ self.toothDrop, self.hides, self.guamDrop, self.marrentillDrop })
  self.hasHelmOre = Logic.OR(self.lunarOre, self.lunarBar, self.hadGear[HELM])
  self.hadPieces = {}
  for i, piece in ipairs(CLOTHES) do
    self.hadPieces[i] = self.hadGear[piece]
  end
  self.hadClothes = Logic.AND(self.hadPieces)
  self.gaveAllGear = Logic.AND(self.gaveGear)

  self.atPierLadder = ZoneRequirement:new(self.pierLadderBase)
  self.onDeck = {}
  for i, zone in ipairs(self.decks) do
    self.onDeck[i] = ZoneRequirement:new(i == MAIN_DECK and { zone, self.gangway } or zone)
  end
  self.onNotBoarded = ZoneRequirement:new(self.notBoarded)
  self.onShipAtLunar = ZoneRequirement:new(self.shipAtLunar)
  self.onLunarPier = ZoneRequirement:new(self.lunarPier)
  self.onLunarIsle = ZoneRequirement:new(self.lunarIsle)
  self.inYagaHouse = ZoneRequirement:new(self.yagaHouse)
  self.inLunarMine = ZoneRequirement:new(self.lunarMine)
  self.inDreamCentre = ZoneRequirement:new(self.dreamCentre)
  self.inDreamArena = ZoneRequirement:new(self.dreamArena)
  local dreamZones = { self.dreamCentre, self.dreamArena }
  self.inChallenge = {}
  for i, challenge in ipairs(CHALLENGES) do
    dreamZones[#dreamZones + 1] = challenge.zone
    self.inChallenge[i] = ZoneRequirement:new(challenge.zone)
  end
  self.inDream = ZoneRequirement:new(dreamZones)

  self.rubbed = {}
  for i, symbol in ipairs(SYMBOLS) do
    self.rubbed[i] = VarRequirement:new(symbol.var, SYMBOL_RUBBED, ">=")
  end
  self.inAltar = {}
  for i, altar in ipairs(ALTARS) do
    self.inAltar[i] = ZoneRequirement:new(altar.zone)
  end
  self.talkedToMeteora = VarRequirement:new("LUNAR_MONK_AMULET_INTRO", 1)
  self.talkedToRimae = VarRequirement:new("LUNAR_MONK_TANCLOTHES_INTRO", 1)
  self.talkedToSelene = VarRequirement:new("LUNAR_MONK_RING_INTRO", 1)
  self.brazierLit = VarRequirement:new("LUNAR_BRAZIER_LIT", 1)
  self.mustReport = VarRequirement:new("LUNAR_SPOKEN_CENTRE", 1)
  self.challengeDone = {}
  self.challengeStarted = {}
  for i, challenge in ipairs(CHALLENGES) do
    self.challengeDone[i] = VarRequirement:new(challenge.done.var, challenge.done.value, ">=")
    if challenge.started then self.challengeStarted[i] = VarRequirement:new(challenge.started, 1, ">=") end
  end
  self.challengeStarted[MEMORISATION] = PuffStep.started()
  -- Nothing changes while racing over the hurdles, so Ethereal Expert running his lane means racing
  self.challengeStarted[HURDLES] = RacingRequirement:new(id.NPC.LUNAR_MOON_DREAM_POWER_GAME_MAN, EXPERT_LANE)
  self.needsKit = Logic.AND(Logic.NOT(self.soakedKindling), Logic.OR(Logic.NOT(self.kindling), Logic.NOT(self.sleepVial)))
  self.shopOpen = WidgetRequirement:new("interface", id.Interface.SHOP_MAIN, true, false)
  self.needsThread = Logic.NOT(self.thread)
end

---@return Requirement[]
function LunarDiplomacy:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function LunarDiplomacy:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function LunarDiplomacy:getSkillRequirements() return self.skillReqs end

---Keeps the clothes checks fresh in every stage, for the hide count in tick
---@return Requirement[]
function LunarDiplomacy:getWatchedRequirements() return self.hadPieces end

---One hide for each piece of clothing still to make, so a lost piece only needs a new one
function LunarDiplomacy:tick()
  QuestHelper.tick(self)
  local missing = 0
  for _, had in ipairs(self.hadPieces) do
    if not had:check() then missing = missing + 1 end
  end
  if self.hides.qty ~= missing then self.hides:setQuantity(missing) end
end

---@return CombatEncounter[]
function LunarDiplomacy:getCombatRequirements() return { Combat:new("Suqah", SUQAH_IDS, 79), Combat:new("Me", ME_IDS, 84) } end

---Leads to a step that needs the seal of passage, withdrawing it if it's banked, or getting a new
---one from Brundt if it was lost.
---@param step Step
---@param owner Step? The step shown in the sidebar for the way there, the given step by default
---@return ConditionalStep
function LunarDiplomacy:withSeal(step, owner)
  owner = owner or step
  local withdraw = DetailedStep:new(self, "Withdraw your seal of passage from your nearest bank.", nil, self.seal)
  local reclaim = NpcStep:new(
    self,
    "Ask Brundt the Chieftain in the Rellekka longhall for a new seal of passage.",
    id.NPC.VIKING_BRUNDT,
    BRUNDT,
    self.sealSlots
  ):addDialogStep("Ask about a seal of passage.")
  owner:addSubSteps(withdraw, reclaim)
  -- Before the bank has been seen, a banked seal counts as lost and leads to Brundt
  return ConditionalStep:new(self, step):addStep(self.sealBanked, withdraw):addStep(self.lostSeal, reclaim)
end

---Leads Lokar's way to the ship in Pirates' Cove.
---@param owner Step The step shown in the sidebar for the way there
---@return ConditionalStep
function LunarDiplomacy:toShip(owner)
  local travel = NpcStep:new(self, "Travel with Lokar Searunner on Rellekka's westernmost dock.", LOKAR_IDS, LOKAR, self.seal):addTele()
  local ladder = LocStep:new(self, "Climb the ladder up to the pier.", id.Loc.QUEST_LUNAR_GALLEON_PIER_STAIRS_BASE, PIER_LADDER)
  owner:addSubSteps(travel, ladder)
  return ConditionalStep:new(self, self:withSeal(travel, owner)):addStep(self.atPierLadder, ladder)
end

---Leads to a step on one of the decks of the ship in Pirates' Cove.
---@param step Step
---@param deck integer One of the DECKS
---@param owner Step? The step shown in the sidebar for the way there, the given step by default
---@param boarding boolean? Whether the step is boarding the ship, which only works past the gangway and the deck's edge
---@return ConditionalStep
function LunarDiplomacy:viaDeck(step, deck, owner, boarding)
  owner = owner or step
  local route = ConditionalStep:new(self, self:toShip(owner))
  if boarding then
    local board = DetailedStep:new(
      self,
      "Walk onto the deck. Talking to Captain Bentley from the gangway or the edge of the deck doesn't progress the quest.",
      SHIP_BOARD
    )
    owner:addSubSteps(board)
    -- comes first, as it overlaps the main deck
    route:addStep(self.onNotBoarded, board)
  end
  for i in ipairs(DECKS) do
    if i == deck then
      route:addStep(self.onDeck[i], step)
    else
      local up = i < deck
      local way = up and DECKS[i].up or DECKS[i].down
      local next = DECKS[up and i + 1 or i - 1]
      local climb = LocStep:new(self, formatStr("Go {} to the {}.", up and "up" or "down", next.name), way.loc, way.coord)
        :addCoords({ way.coord })
      owner:addSubSteps(climb)
      route:addStep(self.onDeck[i], climb)
    end
  end
  return route
end

---Climbing out of the lunar mine, on the way to something else.
---@param owner Step The step shown in the sidebar for the way there
---@return LocStep
function LunarDiplomacy:leaveMine(owner)
  local leave = LocStep:new(self, "Climb the ladder back up out of the mine.", id.Loc.LUNAR_MINE_SLANTY_LADDER_UP)
  owner:addSubSteps(leave)
  return leave
end

---Leads to a step on Lunar Isle, sailing over with Captain Bentley if needed.
---@param step Step
---@param owner Step? The step shown in the sidebar for the way there, the given step by default
---@return ConditionalStep
function LunarDiplomacy:viaLunarIsle(step, owner)
  owner = owner or step
  local sail = NpcStep:new(self, "Ask Captain Bentley to sail to Lunar Isle.", BENTLEY_IDS, BENTLEY, self.seal)
    :addDialogStep("Can we sail to Lunar Isle now?")
  local gangway = LocStep:new(self, "Climb down to Lunar Isle.", id.Loc.QUEST_LUNAR_GALLEON_PIER_STAIRS_TOP, LUNAR_GANGWAY)
  local ladder = LocStep:new(self, "Climb down to Lunar Isle.", id.Loc.QUEST_LUNAR_GALLEON_PIER_STAIRS_TOP_LOWER, LUNAR_PIER_LADDER)
  owner:addSubSteps(sail, gangway, ladder)
  return ConditionalStep:new(self, self:viaDeck(self:withSeal(sail, owner), MAIN_DECK, owner))
    :addStep(Logic.OR(self.onLunarIsle, self.inYagaHouse), step)
    :addStep(self.inLunarMine, self:leaveMine(owner))
    :addStep(self.onLunarPier, ladder)
    :addStep(self.onShipAtLunar, gangway)
end

---The symbols can be rubbed away in any order, this leads to the first one left in the quick guide's.
---@return ConditionalStep
function LunarDiplomacy:buildSymbols()
  local rubbing = ConditionalStep:new(self, self:viaDeck(self.rubSymbols[#SYMBOLS], SYMBOLS[#SYMBOLS].deck, self.rubAll))
  for i = 1, #SYMBOLS - 1 do
    rubbing:addStep(Logic.NOT(self.rubbed[i]), self:viaDeck(self.rubSymbols[i], SYMBOLS[i].deck, self.rubAll))
  end
  return ConditionalStep:new(self, self:viaDeck(self.talkToCabinBoyAgain, TOP_DECK, self.fitLens))
    :addStep(self.litLantern, rubbing)
    :addStep(self.emeraldLantern, self.lightLantern)
    :addStep(Logic.AND(self.lens, self.lantern), self.fitLens)
end

---Cleaning the grimy herbs picked up from the suqah.
---@param owner Step The step shown in the sidebar while cleaning
---@return DetailedStep guam
---@return DetailedStep marrentill
function LunarDiplomacy:cleanHerbs(owner)
  local guam = DetailedStep:new(self, "Clean the grimy guam.", nil, self.grimyGuam)
  local marrentill = DetailedStep:new(self, "Clean the grimy marrentill. This needs 9 Herblore.", nil, self.grimyMarrentill)
  owner:addSubSteps(guam, marrentill)
  return guam, marrentill
end

---@return ConditionalStep
function LunarDiplomacy:buildPotion()
  local tooth = ConditionalStep:new(self, self.killSuqahForTooth):addStep(self.toothOnGround, self.pickUpTooth)
  local cleanGuam, cleanMarrentill = self:cleanHerbs(self.addGuam)
  local enterHouse =
    NpcStep:new(self, "Enter Baba Yaga's walking house in the north of the town.", id.NPC.LUNAR_BABA_YAGA_HOUSE, YAGA_HOUSE, self.seal)
  local newVial = NpcStep:new(self, "Ask Baba Yaga for a new vial.", id.NPC.LUNAR_MOONCLAN_BABA_YAGA, YAGA, self.seal, self.itemSlots)
    :addDialogStep("About the potion you wanted me to make...")
  self.fillVial:addSubSteps(enterHouse, newVial)
  local reclaimVial = ConditionalStep:new(self, self:viaLunarIsle(enterHouse, self.fillVial)):addStep(self.inYagaHouse, newVial)
  return ConditionalStep:new(self, self:viaLunarIsle(self.fillVial))
    :addStep(self.sleepVial, self:viaLunarIsle(self.giveVial))
    :addStep(Logic.AND(self.guamMarrVial, self.groundTooth), self.addTooth)
    :addStep(Logic.AND(self.guamMarrVial, self.tooth), self.grindTooth)
    :addStep(self.guamMarrVial, self:viaLunarIsle(tooth, self.grindTooth))
    :addStep(Logic.AND(self.guamVial, self.marrentill), self.addMarrentill)
    :addStep(Logic.AND(self.guamVial, self.grimyMarrentill), cleanMarrentill)
    :addStep(self.guamVial, self:viaLunarIsle(self.killSuqahForMarrentill, self.addGuam))
    :addStep(Logic.AND(self.vialForGuam, self.guam), self.addGuam)
    :addStep(Logic.AND(self.vialForGuam, self.grimyGuam), cleanGuam)
    :addStep(self.vialForGuam, self:viaLunarIsle(self.killSuqahForGuam, self.addGuam))
    :addStep(self.lostVial, reclaimVial)
    :addStep(self.inYagaHouse, self.leaveYagaHouse)
end

---@return ConditionalStep
function LunarDiplomacy:buildStaff()
  local staff = ConditionalStep:new(self, self.chargeStaff[1])
  for i = #ALTARS, 2, -1 do
    staff:addStep(self.staffs[i], self.chargeStaff[i])
  end
  return ConditionalStep:new(self, staff)
    :addStep(Logic.AND(self.lunarStaff, self.lunarBar), self.makeHelm)
    :addStep(Logic.AND(self.lunarStaff, self.lunarOre), self.smeltOre)
    :addStep(self.lunarStaff, self:viaLunarIsle(self.giveStaff))
end

---@return ConditionalStep
function LunarDiplomacy:buildGear()
  local enterMine = LocStep:new(
    self,
    "Climb down into the mine in the north-east of Lunar Isle for a new lunar ore.",
    id.Loc.LUNAR_MINE_SLANTY_LADDER_DOWN,
    MINE_LADDER
  )
  local mineOre = LocStep:new(self, MINE_ORE_TEXT, STALAGMITES)
  self.smeltOre:addSubSteps(enterMine, mineOre)
  local helm = ConditionalStep:new(self, self:viaLunarIsle(enterMine, self.smeltOre))
    :addStep(self.lunarBar, self.makeHelm)
    :addStep(self.lunarOre, self.smeltOre)
    :addStep(self.inLunarMine, mineOre)
  local amulet = ConditionalStep:new(self, self:viaLunarIsle(self.talkToMeteora))
    :addStep(self.tiara, self:viaLunarIsle(self.giveTiara))
    :addStep(self.tiaraOnGround, self.pickUpTiara)
    :addStep(self.talkedToMeteora, self:viaLunarIsle(self.killSuqahForTiara))
  local buyThread = ConditionalStep:new(self, self.tradeRimae):addStep(self.shopOpen, self.buyThread)
  local clothes = ConditionalStep:new(self, self:viaLunarIsle(self.talkToRimae))
    :addStep(Logic.AND(self.tannedHide, self.needsThread), self:viaLunarIsle(buyThread, self.craftClothes))
    :addStep(self.tannedHide, self.craftClothes)
    :addStep(Logic.AND(self.talkedToRimae, self.hides), self:viaLunarIsle(self.tanHides))
    :addStep(self.talkedToRimae, self:viaLunarIsle(self.killSuqahForHides, self.tanHides))
  local ring = ConditionalStep:new(self, self:viaLunarIsle(self.talkToSelene))
    :addStep(self.talkedToSelene, self:viaLunarIsle(self.digForRing))

  local had = self.hadGear
  return ConditionalStep:new(self, helm)
    :addStep(self.gaveAllGear, self:viaLunarIsle(self.takeGearBack))
    :addStep(Logic.AND(had), self:viaLunarIsle(self.giveGear))
    :addStep(Logic.AND(had[HELM], had[CAPE], had[AMULET], self.hadClothes), ring)
    :addStep(Logic.AND(had[HELM], had[CAPE], had[AMULET]), clothes)
    :addStep(Logic.AND(had[HELM], had[CAPE]), amulet)
    :addStep(had[HELM], self:viaLunarIsle(self.talkToPauline))
end

---The way into the dream, from wherever you are.
---@return ConditionalStep
function LunarDiplomacy:buildEnterDream()
  return self:viaLunarIsle(
    ConditionalStep:new(self, self.soakKindling)
      :addStep(self.missingGear, self.reclaimGear)
      :addStep(Logic.AND(self.soakedKindling, self.brazierLit), self.addKindling)
      :addStep(self.soakedKindling, self.lightBrazier)
      :addStep(self.needsKit, self.getKindling),
    self.soakKindling
  )
end

---@return ConditionalStep
function LunarDiplomacy:buildChallenges()
  local reportNext = ConditionalStep:new(self, self.reportBeforeFight)
  for i in ipairs(CHALLENGES) do
    reportNext:addStep(Logic.NOT(self.challengeDone[i]), self.reportBefore[i])
  end
  local challenges = ConditionalStep:new(self, self.enterDream):addStep(Logic.AND(self.inDreamCentre, self.mustReport), reportNext)
  for i in ipairs(CHALLENGES) do
    local step = ConditionalStep:new(self, self.challengeSteps[i]):addStep(self.challengeStarted[i], self.playing[i])
    challenges:addStep(Logic.AND(self.inChallenge[i], self.challengeDone[i]), reportNext)
    challenges:addStep(self.inChallenge[i], step)
  end
  for i in ipairs(CHALLENGES) do
    challenges:addStep(Logic.AND(self.inDreamCentre, Logic.NOT(self.challengeDone[i])), self.goToChallenge[i])
  end
  return challenges:addStep(self.inDreamCentre, self.startFight)
end

---Talking to the Ethereal Man or Lady after a challenge, a sub-step of what comes next.
---@return NpcStep
function LunarDiplomacy:reportStep()
  return NpcStep:new(self, "Talk to the Ethereal Man or Lady in the middle about the challenge you finished.", ETHEREAL_IDS, ETHEREAL)
end

function LunarDiplomacy:setupSteps()
  -- Starting out
  self.talkToLokar = NpcStep:new(self, "Talk to Lokar Searunner on Rellekka's westernmost dock to start the quest.", LOKAR_IDS, LOKAR)
    :addDialogStep("You've been away from these parts a while?", "Why did you leave?", "Accept Quest")
    :addTele()
  self.talkToBrundt = NpcStep:new(
    self,
    "Ask Brundt the Chieftain in the Rellekka longhall for a seal of passage. Keep it on you whenever you are on Lunar Isle.",
    id.NPC.VIKING_BRUNDT,
    BRUNDT,
    self.sealSlots
  ):addDialogStep("Ask about a seal of passage.")
  self.backToLokar = NpcStep:new(self, "Return to Lokar Searunner.", LOKAR_IDS, LOKAR, self.seal)
    :addDialogStep("Arrr! Yar! Let's be on our way, yar!")
  self.talkToBentley =
    NpcStep:new(self, "Board the pirate ship and talk to Captain Bentley about sailing to Lunar Isle.", BENTLEY_IDS, BENTLEY, self.seal)
      :addDialogStep("Can we sail to Lunar Isle now?")
  self.talkToJack = NpcStep:new(self, "Talk to 'Bird's-Eye' Jack, to the south-west, on the lower deck.", JACK_IDS, JACK)
  self.talkToBentleyAgain = NpcStep:new(self, "Talk to Captain Bentley again.", BENTLEY_IDS, BENTLEY)
    :addDialogStep("Perhaps it's the Navigator's fault?")
  self.talkToJackAgain = NpcStep:new(self, "Return to 'Bird's-Eye' Jack.", JACK_IDS, JACK)

  -- Talking to the crew
  self.talkToShultz =
    NpcStep:new(self, "Talk to 'Eagle-eye' Shultz at the very front of the main deck.", id.NPC.LUNAR_PIRATE_LOOKOUT, SHULTZ)
  self.talkToBurns = NpcStep:new(self, "Talk to 'Beefy' Burns in the hold, the lowest level of the ship.", id.NPC.LUNAR_PIRATE_COOK, BURNS)
  self.talkToLee = NpcStep:new(self, "Talk to 'Lecherous' Lee at the south end of the top deck.", LEE_ID, LEE)
  self.talkToDavey = NpcStep:new(
    self,
    "Talk to First mate 'Davey-boy' at the south end of the main deck, near the stairs.",
    id.NPC.LUNAR_PIRATE_FIRST_MATE,
    DAVEY
  )
  self.talkToCabinBoy =
    NpcStep:new(self, "Talk to the cabin boy next to 'Lecherous' Lee on the top deck.", CABIN_BOY_IDS, CABIN_BOY, self.crewSlots)

  -- Searching for clues
  self.talkToCabinBoyAgain = NpcStep:new(
    self,
    "Talk to the cabin boy on the top deck for another lantern and emerald lens.",
    CABIN_BOY_IDS,
    CABIN_BOY,
    self.crewSlots
  )
  self.fitLens = DetailedStep:new(self, "Use the emerald lens on the lantern.", nil, self.lens, self.lantern)
  -- only routed to when the lantern or the lens is lost
  self.fitLens:addSubSteps(self.talkToCabinBoyAgain)
  self.lightLantern = DetailedStep:new(self, "Light the emerald lantern.", nil, self.emeraldLantern)
  self.rubSymbols = {}
  for i, symbol in ipairs(SYMBOLS) do
    self.rubSymbols[i] = LocStep:parent(
      self,
      formatStr("Use the lit lantern on {} and rub away the symbol.", symbol.text),
      symbol.loc,
      symbol.coord,
      self.litLantern
    )
      :addIcon(id.Obj.BULLSEYE_LANTERN_LIT_LUNAR_QUEST)
      :addDialogStep("Rub away!")
  end
  self.rubAll = Step:new(
    self,
    "Use the lit lantern on the five hidden symbols and rub them away: the barrels, the support and the chest in the hold, the cannon on the lower deck and the wallchart on the main deck."
  )
  self.rubAll:addSubSteps(table.unpack(self.rubSymbols))
  self.setSail = NpcStep:new(self, "Talk to Captain Bentley to sail to Lunar Isle.", BENTLEY_IDS, BENTLEY, self.seal)

  -- Lunar Isle
  self.enterTown = DetailedStep:new(self, "Walk into the town.", LUNAR_TOWN, self.seal)
  self.talkToOneiromancer = NpcStep:new(
    self,
    "Talk to the Oneiromancer by the astral altar, in the south-east of Lunar Isle.",
    ONEIROMANCER_ID,
    ONEIROMANCER,
    self.seal
  )
  self.enterYagaHouse =
    NpcStep:new(self, "Enter Baba Yaga's walking house in the north of the town.", id.NPC.LUNAR_BABA_YAGA_HOUSE, YAGA_HOUSE, self.seal)
  self.talkToYaga = NpcStep:new(self, "Talk to Baba Yaga.", id.NPC.LUNAR_MOONCLAN_BABA_YAGA, YAGA, self.seal, self.itemSlots)
    :addDialogStep("The Oneiromancer told me you may be able to help...")
  self.talkToYaga:addSubSteps(self.enterYagaHouse)
  self.leaveYagaHouse = LocStep:new(self, "Leave Baba Yaga's house.", id.Loc.LUNAR_MOONCLAN_DOOR_BABA_YAGA, YAGA_DOOR)
  self.fillVial = LocStep:new(self, "Fill the vial at the sink in the town.", id.Loc.LUNAR_MOONCLAN_SINK_V2, SINK, self.emptyVial)
    :addIcon(id.Obj.LUNAR_MOONCLAN_LIMINAL_VIAL_EMPTY)
  self.fillVial:addSubSteps(self.leaveYagaHouse)
  self.addGuam = DetailedStep:new(self, "Add a clean guam to the vial.", nil, self.guam, self.vialForGuam)
  self.addMarrentill = DetailedStep:new(self, "Add a clean marrentill to the vial.", nil, self.marrentill, self.guamVial)
  -- only routed to when the herb was used up or lost since the first suqah trip
  self.killSuqahForGuam = NpcStep:new(self, "Kill suqah north-east of the town for a grimy guam.", SUQAH_IDS, SUQAH, self.guamDrop)
    :setAllowMultipleHighlights(true)
  self.killSuqahForMarrentill =
    NpcStep:new(self, "Kill suqah north-east of the town for a grimy marrentill.", SUQAH_IDS, SUQAH, self.marrentillDrop)
      :setAllowMultipleHighlights(true)
  self.addGuam:addSubSteps(self.addMarrentill, self.killSuqahForGuam, self.killSuqahForMarrentill)
  self.killSuqah = NpcStep
    :new(
      self,
      "Kill suqah outside the town, north-east of it, for a suqah tooth and 4 suqah hides. Pick up a grimy guam and marrentill too, if you don't have them yet.",
      SUQAH_IDS,
      SUQAH,
      self.toothDrop,
      self.hides,
      self.guamDrop,
      self.marrentillDrop,
      self.gatherSlots
    )
    :setAllowMultipleHighlights(true)
  self.killSuqahForTooth = NpcStep:new(self, "Kill suqah north-east of the town for a new suqah tooth.", SUQAH_IDS, SUQAH)
    :setAllowMultipleHighlights(true)
  self.pickUpTooth = ObjStep:new(self, "Pick up the suqah tooth.", id.Obj.SUQKA_TOOTH)
  self.grindTooth = DetailedStep:new(self, "Grind the suqah tooth.", nil, self.tooth)
  self.grindTooth:addSubSteps(self.killSuqahForTooth, self.pickUpTooth)
  self.addTooth = DetailedStep:new(self, "Add the ground tooth to the guam-marr vial.", nil, self.groundTooth, self.guamMarrVial)
  self.giveVial =
    NpcStep:new(self, "Take the waking sleep vial to the Oneiromancer.", ONEIROMANCER_ID, ONEIROMANCER, self.seal, self.sleepVial)

  self.enterMine = LocStep:new(
    self,
    "Climb down into the mine in the north-east of Lunar Isle, for a lunar ore for the helm later.",
    id.Loc.LUNAR_MINE_SLANTY_LADDER_DOWN,
    MINE_LADDER
  )
  self.mineOre = LocStep:new(self, MINE_ORE_TEXT, STALAGMITES)
  self.enterMine:addSubSteps(self.mineOre)

  -- Lunar staff
  self.enterAltars = {}
  self.chargeStaff = {}
  for i, altar in ipairs(ALTARS) do
    local use = LocStep:new(self, formatStr("Use the staff on the {} altar.", altar.element), altar.altar, altar.altarCoord, self.staffs[i])
      :addIcon(altar.staff)
    self.enterAltars[i] = LocStep:new(
      self,
      formatStr("Enter the {} altar, {}, and use the staff on it.", altar.element, altar.where),
      altar.ruins,
      altar.ruinsCoord,
      self.talismans[i]
    ):addTele()
    self.enterAltars[i]:addSubSteps(use)
    self.chargeStaff[i] = ConditionalStep:new(self, self.enterAltars[i]):addStep(self.inAltar[i], use)
  end
  self.giveStaff = NpcStep:new(self, "Give the lunar staff to the Oneiromancer.", ONEIROMANCER_ID, ONEIROMANCER, self.seal, self.lunarStaff)

  self.smeltOre = LocStep:new(
    self,
    "Click the furnace in Rellekka, south of Lokar Searunner, and smelt the lunar ore. The forge on Lunar Isle doesn't work.",
    id.Loc.SMITHING_VIKING_FURNACE,
    RELLEKKA_FURNACE,
    self.lunarOre
  )
    :addTele()
    :addDialogStep("Yes")
  self.makeHelm = LocStep:new(
    self,
    "Click the anvil next to the furnace in Rellekka and make a lunar helm.",
    id.Loc.SMITHING_VIKING_ANVIL,
    RELLEKKA_ANVIL,
    self.lunarBar
  )
    :addTele()
    :addDialogStep("Yes")

  -- Ceremonial clothes
  self.talkToPauline =
    NpcStep:new(self, "Talk to Pauline Polaris in the north-western building of the town.", PAULINE_ID, PAULINE, self.seal, self.itemSlots)
      :addDialogStep("Pauline?", "Jane Blud-Hagic-Maid")
  self.talkToMeteora = NpcStep:new(self, "Talk to Meteora in the south of the town.", METEORA_ID, METEORA, self.seal)
  self.killSuqahForTiara = NpcStep:new(self, "Kill suqah until one drops a special tiara.", SUQAH_IDS, SUQAH, self.itemSlots)
    :setAllowMultipleHighlights(true)
  self.pickUpTiara = ObjStep:new(self, "Pick up the special tiara.", id.Obj.LUNAR_TIARA, nil, self.itemSlots)
  self.killSuqahForTiara:addSubSteps(self.pickUpTiara)
  self.giveTiara = NpcStep:new(self, "Give the tiara to Meteora.", METEORA_ID, METEORA, self.seal, self.tiara)
  self.talkToRimae =
    NpcStep
      :new(self, "Talk to Rimae Sirsalis in the clothing shop south of the bank about the ceremonial clothes.", RIMAE_ID, RIMAE, self.seal)
      :addDialogStep("You know the ceremonial clothes?")
  self.killSuqahForHides = NpcStep
    :new(self, "Kill suqah for a suqah hide for each piece of clothing still to make.", SUQAH_IDS, SUQAH, self.hides)
    :setAllowMultipleHighlights(true)
  self.tanHides = NpcStep:new(self, "Have Rimae Sirsalis tan your suqah hides.", RIMAE_ID, RIMAE, self.seal, self.hides, self.coins)
    :addDialogStep("You know the ceremonial clothes?", "That seems like a fair deal.")
  self.tanHides:addSubSteps(self.killSuqahForHides)
  self.craftClothes = DetailedStep
    :new(self, "Craft a lunar torso, legs, gloves and boots from the tanned hides.", nil, self.tannedHide, self.thread)
    :addDialogStepWithExclusion("Lunar Torso", self.hadGear[TORSO])
    :addDialogStepWithExclusion("Lunar Trousers", self.hadGear[LEGS])
    :addDialogStepWithExclusion("Lunar Gloves", self.hadGear[GLOVES])
    :addDialogStepWithExclusion("Lunar Boots", self.hadGear[BOOTS])
  self.tradeRimae = NpcStep:new(
    self,
    formatStr("Trade Rimae Sirsalis in the clothing shop south of the bank, to buy thread until you have {}.", THREAD),
    RIMAE_ID,
    RIMAE,
    self.seal,
    self.thread
  )
  self.buyThread = ShopStep:new(self, formatStr("Buy thread until you have {} in your backpack.", THREAD), id.Obj.THREAD, nil, self.thread)
  self.craftClothes:addSubSteps(self.tradeRimae, self.buyThread)
  self.talkToSelene = NpcStep:new(
    self,
    "Talk to Selene in the biggest building of the town, west of the lodestone. She might be outside.",
    SELENE_ID,
    SELENE,
    self.seal
  ):addDialogStep("I'm looking for a ring.")
  self.digForRing = DetailedStep:new(
    self,
    "Dig with a spade by the blue flowers in the far south-west of the island, across the bridge.",
    RING_SPOT,
    self.spade,
    self.itemSlots
  )
    :addTiles({ RING_SPOT }, { item = id.Obj.SPADE })
    :addIcon(id.Obj.SPADE)
  self.giveGear = NpcStep:new(
    self,
    "Give all your lunar gear to the Oneiromancer.",
    ONEIROMANCER_ID,
    ONEIROMANCER,
    self.seal,
    table.unpack(self.gearItems)
  )
  self.takeGearBack = NpcStep:new(self, "Talk to the Oneiromancer again.", ONEIROMANCER_ID, ONEIROMANCER, self.seal, self.gearSlots)

  -- Dreamland
  self.getKindling = NpcStep:new(
    self,
    "Talk to the Oneiromancer for new kindling or a new waking sleep vial, whichever you are missing. If a lunar outfit is stored in your player-owned house's costume room, take it out first, or she won't hand them over.",
    ONEIROMANCER_ID,
    ONEIROMANCER,
    self.seal,
    self.kitSlots
  )
  self.reclaimGear = NpcStep:new(
    self,
    "Talk to the Oneiromancer for the lunar gear or staff you lost. If a lunar outfit is stored in your player-owned house's costume room, take it out instead.",
    ONEIROMANCER_ID,
    ONEIROMANCER,
    self.seal,
    self.reclaimSlots
  )
  self.soakKindling = DetailedStep:new(self, "Use the waking sleep vial on the kindling.", nil, self.sleepVialToUse, self.kindling)
  -- only routed to when the kit was lost or used up by leaving the dream, or the gear was lost
  self.soakKindling:addSubSteps(self.getKindling, self.reclaimGear)
  local wearAll = { self.seal, self.soakedKindling, self.noFollower, self.wornAllGear }
  self.lightBrazier = LocStep:parent(
    self,
    "Wear all your lunar gear and the lunar staff, and dismiss any follower. Then light the ceremonial brazier in the biggest building of the town, west of the lodestone.",
    id.Loc.LUNAR_MOONCLAN_BRAZIER_MULTI,
    BRAZIER,
    table.unpack(wearAll)
  )
  self.addKindling = LocStep
    :parent(
      self,
      "Add the soaked kindling to the brazier, still wearing all your lunar gear and the staff, to enter Dreamland. Without them the kindling is used up for nothing.",
      id.Loc.LUNAR_MOONCLAN_BRAZIER_MULTI,
      BRAZIER,
      table.unpack(wearAll)
    )
    :addIcon(id.Obj.LUNAR_MOONCLAN_KINDLING_SOAKED)
  self.talkToEthereal = NpcStep:new(self, "Talk to the Ethereal Man or Lady.", ETHEREAL_IDS, ETHEREAL)
  self.goToChallenge = {}
  self.reportBefore = {}
  self.challengeSteps = {}
  for i, challenge in ipairs(CHALLENGES) do
    self.goToChallenge[i] = LocStep:new(
      self,
      formatStr("{}: step on the platform to the challenge.", challenge.name),
      challenge.platform,
      challenge.platformCoord
    )
    self.challengeSteps[i] = NpcStep:new(self, formatStr("{}: {}", challenge.name, challenge.text), challenge.npc)
    if challenge.dialog then
      local options = type(challenge.dialog) == "table" and challenge.dialog or { challenge.dialog }
      self.challengeSteps[i]:addDialogStep(table.unpack(options))
    end
    self.reportBefore[i] = self:reportStep()
    self.challengeSteps[i]:addSubSteps(self.reportBefore[i], self.goToChallenge[i])
  end
  local clickNumbers = ConditionalStep:new(self, self.challengeSteps[NUMBERS])
  local numbersProgress = VarCountRequirement:new("Number sequence progress", CHALLENGES[NUMBERS].done.var, CHALLENGES[NUMBERS].done.value)
  for seq, sequence in pairs(SEQUENCES) do
    for clicked = 0, 1 do
      local number = sequence[clicked + 1]
      clickNumbers:addStep(
        Logic.AND(VarRequirement:new("LUNAR_NUM_CURSEQ", seq), VarRequirement:new("LUNAR_PT3_NUM_SEQ_N", clicked)),
        LocStep:new(self, formatStr("Number sequence: {}. Click the {}.", sequence.said, number), NUMBER_LOCS[number], nil, numbersProgress)
      )
    end
  end
  local chopTree = LocStep:new(
    self,
    formatStr("Logging race: chop the dream trees at the west end. Deposit {} logs on your pile before he does.", LOGS_TO_WIN),
    id.Loc.LUNAR_DREAM_DREAM_TREE,
    nil, -- no coord, so there is no arrow while all your trees are stumps
    self.logsCollected
  ):addCoords(MY_TREES)
  local depositLogs = LocStep:parent(
    self,
    "Logging race: deposit the dream logs on your log pile, the one west of his.",
    id.Loc.LUNAR_DREAM_LOGPLAY_MULTI,
    MY_LOG_PILE,
    self.dreamLogs,
    self.logsCollected
  )
  chopTree:addSubSteps(depositLogs)
  local copied = VarCountRequirement:new("Emotes copied", "LUNAR_EMOTE_LOC", #EMOTES)
  function copied:count() return math.max(VarCountRequirement.count(self) - 1, 0) end
  local watchMimic =
    NpcStep:new(self, "Copy cat: go to Ethereal Mimic and click them to see the emote to copy.", CHALLENGES[COPY_CAT].npc, nil, copied)
  local shown = VarRequirement:new("LUNAR_EMOTE_CANMIMIC", 1)
  local copyCat = ConditionalStep:new(self, watchMimic)
  local female = VarRequirement:new("LUNAR_GENDER", FEMALE)
  local function copyStep(emote)
    return EmoteStep:new(self, formatStr("Copy cat: perform the {} emote, as Ethereal Mimic just did.", emote), emote, nil, copied)
  end
  for round, emote in ipairs(EMOTES) do
    local inRound = Logic.AND(shown, VarRequirement:new("LUNAR_EMOTE_LOC", round))
    if FEMALE_EMOTES[round] then copyCat:addStep(Logic.AND(inRound, female), copyStep(FEMALE_EMOTES[round])) end
    copyCat:addStep(inRound, copyStep(emote))
  end
  local roundsWon = VarCountRequirement:new("Rounds won", CHALLENGES[DICING].done.var, CHALLENGES[DICING].done.value)
  self.playing = {
    [DICING] = PuzzleWrapperStep:new(self, DiceStep:new(self, roundsWon), self.challengeSteps[DICING]),
    [NUMBERS] = PuzzleWrapperStep:new(self, clickNumbers, self.challengeSteps[NUMBERS]),
    [LOGGING] = ConditionalStep:new(self, chopTree):addStep(self.depositLogsNow, depositLogs),
    [MEMORISATION] = PuzzleWrapperStep:new(self, PuffStep:new(self), self.challengeSteps[MEMORISATION]),
    [HURDLES] = HurdlesStep:new(self),
    [COPY_CAT] = PuzzleWrapperStep:new(self, copyCat, self.challengeSteps[COPY_CAT]),
  }
  for i, playing in ipairs(self.playing) do
    self.challengeSteps[i]:addSubSteps(playing)
  end
  self.startFight = NpcStep:new(self, "Talk to the Ethereal Man or Lady to start the final fight.", ETHEREAL_IDS, ETHEREAL)
    :addDialogStep("Of course. I'm ready.")
  self.reportBeforeFight = self:reportStep()
  self.startFight:addSubSteps(self.reportBeforeFight)
  self.fightMe = NpcStep:new(self, "Kill Me, who is weak to fire spells. You can safespot Me behind the dream tree.", ME_IDS, ME)

  -- Finishing up
  self.readLectern = LocStep:new(self, "Read the lectern to return to Lunar Isle.", id.Loc.LUNAR_DREAM_DREAM_PLINTH, LECTERN)
    :addDialogStep("Yes")
  self.finishQuest =
    NpcStep:new(self, "Talk to the Oneiromancer to finish the quest.", ONEIROMANCER_ID, ONEIROMANCER, self.seal, self.finishSlots)

  self.backToLokarStage = self:withSeal(self.backToLokar)
  self.bentleyStage = self:viaDeck(self:withSeal(self.talkToBentley), MAIN_DECK, self.talkToBentley, true)
  self.jackStage = self:viaDeck(self.talkToJack, LOWER_DECK)
  self.bentleyAgainStage = self:viaDeck(self.talkToBentleyAgain, MAIN_DECK)
  self.jackAgainStage = self:viaDeck(self.talkToJackAgain, LOWER_DECK)
  self.shultzStage = self:viaDeck(self.talkToShultz, MAIN_DECK)
  self.burnsStage = self:viaDeck(self.talkToBurns, HOLD)
  self.leeStage = self:viaDeck(self.talkToLee, TOP_DECK)
  self.daveyStage = self:viaDeck(self.talkToDavey, MAIN_DECK)
  self.cabinBoyStage = self:viaDeck(self.talkToCabinBoy, TOP_DECK)
  self.sailStage = self:viaDeck(self:withSeal(self.setSail), MAIN_DECK, self.setSail)
  self.arrivalStage = self:viaLunarIsle(self.enterTown)
  local cleanGuam, cleanMarrentill = self:cleanHerbs(self.killSuqah)
  self.oneiromancerStage = ConditionalStep:new(self, self:viaLunarIsle(self.talkToOneiromancer))
    :addStep(Logic.AND(self.inLunarMine, Logic.NOT(self.hasHelmOre)), self.mineOre)
    :addStep(Logic.NOT(self.gathered), self:viaLunarIsle(self.killSuqah))
    :addStep(self.mustCleanGuam, cleanGuam)
    :addStep(self.mustCleanMarrentill, cleanMarrentill)
    :addStep(Logic.NOT(self.hasHelmOre), self:viaLunarIsle(self.enterMine))
  self.yagaStage =
    self:viaLunarIsle(ConditionalStep:new(self, self.enterYagaHouse):addStep(self.inYagaHouse, self.talkToYaga), self.talkToYaga)
  self.enterDream = self:buildEnterDream()
  self.symbolStage = self:buildSymbols()
  self.potionStage = self:buildPotion()
  self.staffStage = self:buildStaff()
  self.gearStage = self:buildGear()
  self.challengeStage = self:buildChallenges()
  self.dreamStage = ConditionalStep:new(self, self.enterDream):addStep(self.inDreamCentre, self.talkToEthereal)
  self.fightStage =
    ConditionalStep:new(self, self.enterDream):addStep(self.inDreamArena, self.fightMe):addStep(self.inDreamCentre, self.startFight)
  self.finishStage = ConditionalStep:new(self, self:viaLunarIsle(self.finishQuest)):addStep(self.inDream, self.readLectern)
end

---@return table<integer, Step>
function LunarDiplomacy:loadSteps()
  local steps = {
    [STAGE.start] = self.talkToLokar,
    [STAGE.sealOfPassage] = self.talkToBrundt,
    [STAGE.backToLokar] = self.backToLokarStage,
    [STAGE.bentley] = self.bentleyStage,
    [STAGE.jack] = self.jackStage,
    [STAGE.bentleyAgain] = self.bentleyAgainStage,
    [STAGE.jackAgain] = self.jackAgainStage,
    [STAGE.shultz] = self.shultzStage,
    [STAGE.burns] = self.burnsStage,
    [STAGE.lee] = self.leeStage,
    [STAGE.davey] = self.daveyStage,
    [STAGE.cabinBoy] = self.cabinBoyStage,
    [STAGE.setSail] = self.sailStage,
    [STAGE.arrived] = self.arrivalStage,
    [STAGE.oneiromancer] = self.oneiromancerStage,
    [STAGE.babaYaga] = self.yagaStage,
    [STAGE.potion] = self.potionStage,
    [STAGE.staff] = self.staffStage,
    [STAGE.gotStaff] = self.gearStage,
    [STAGE.gear] = self.gearStage,
    [STAGE.enterDream] = self.enterDream,
    [STAGE.inDream] = self.dreamStage,
    [STAGE.challenges] = self.challengeStage,
    [STAGE.fight] = self.fightStage,
    [STAGE.finish] = self.finishStage,
  }
  for _, stage in ipairs(SYMBOL_STAGES) do
    steps[stage] = self.symbolStage
  end
  return steps
end

---@return Section[]
function LunarDiplomacy:getSections()
  local staffRows = { table.unpack(self.enterAltars) }
  staffRows[#staffRows + 1] = self.smeltOre
  staffRows[#staffRows + 1] = self.makeHelm
  staffRows[#staffRows + 1] = self.giveStaff
  local challengeRows = { self.talkToEthereal, table.unpack(self.challengeSteps) }
  challengeRows[#challengeRows + 1] = self.startFight
  challengeRows[#challengeRows + 1] = self.fightMe

  return {
    Section:new("Starting out", {
      self.talkToLokar,
      self.talkToBrundt,
      self.backToLokar,
      self.talkToBentley,
      self.talkToJack,
      self.talkToBentleyAgain,
      self.talkToJackAgain,
    }, { self.sealSlots }),
    Section:new(
      "Talking to the crew",
      { self.talkToShultz, self.talkToBurns, self.talkToLee, self.talkToDavey, self.talkToCabinBoy },
      { self.crewSlots }
    ),
    Section:new("Searching for clues", { self.fitLens, self.lightLantern, self.rubAll, self.setSail }),
    Section:new("Lunar Isle", {
      self.enterTown,
      self.killSuqah,
      self.enterMine,
      self.talkToOneiromancer,
      self.talkToYaga,
      self.fillVial,
      self.addGuam,
      self.grindTooth,
      self.addTooth,
      self.giveVial,
    }, { self.seal, self.guam, self.marrentill, self.lunarIsleSlots }, { self.combatGear }),
    Section:new("Lunar staff", staffRows, { self.dramenStaff, table.unpack(self.talismans) }),
    Section:new("Ceremonial clothes", {
      self.talkToPauline,
      self.talkToMeteora,
      self.killSuqahForTiara,
      self.giveTiara,
      self.talkToRimae,
      self.tanHides,
      self.craftClothes,
      self.talkToSelene,
      self.digForRing,
      self.giveGear,
      self.takeGearBack,
    }, { self.seal, self.coins, self.thread, self.spade, self.itemSlots }),
    Section:new("Dreamland", {
      self.soakKindling,
      self.lightBrazier,
      self.addKindling,
    }, { self.seal, self.combatRunes }),
    Section:new("The challenges", challengeRows, { self.combatRunes }),
    Section:new("Finishing up", { self.readLectern, self.finishQuest }, { self.seal, self.finishSlots }),
  }
end

---@return Reward[]
function LunarDiplomacy:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.MAGIC, 5000),
    Reward:experience(SkillType.RUNECRAFTING, 5000),
    Reward:item("Astral runes", 50, id.Obj.ASTRALRUNE),
    Reward:new("A set of lunar equipment"),
    Reward:new("Full access to Lunar Isle, the astral altar and Livid Farm"),
    Reward:new("The Lunar spellbook"),
    Reward:new("Home Teleport to the Lunar Isle lodestone"),
    Reward:new("Suqah as a Slayer assignment"),
  }
end

return LunarDiplomacy
