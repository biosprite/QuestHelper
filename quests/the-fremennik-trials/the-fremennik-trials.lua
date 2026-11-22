-- To reset:
-- !setvar VIKING 0
-- !setvar VIKINGVARBIT 0
-- !setvar VIKINGNAME 0

local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local LockStep = require("quests/the-fremennik-trials/lock-step")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

-- NPCs
local BRUNDT = wp(2658, 3670, 0)
local MANNI = wp(2657, 3676, 0)
local THORA = wp(2662, 3673, 0)
local OLAF = wp(2672, 3682, 0)
local ASKELADDEN = wp(2659, 3661, 0)
local SIGLI = wp(2658, 3652, 0)
local SIGMUND = wp(2642, 3679, 0)
local SAILOR = wp(2629, 3693, 0)
local YRSA = wp(2624, 3674, 0)
local SKULGRIMEN = wp(2662, 3692, 0)
local THORVALD = wp(2666, 3693, 0)
local FISHERMAN = wp(2641, 3699, 0)
local SWENSEN = wp(2645, 3661, 0)
local PEER = wp(2633, 3667, 0)
local LALLI = wp(2771, 3621, 0)
local COUNCIL_WORKMAN = wp(2654, 3592, 0)
local POISON_SALESMAN = wp(2694, 3493, 0)
local FORESTERS_BARTENDER = wp(2690, 3494, 0)

-- Locations
local KEG_TABLE = wp(2660, 3676, 0)
local LONGHALL = wp(2659, 3674, 0)
local LONGHALL_PIPE = wp(2666, 3672, 0)
local STAGE = wp(2659, 3683, 0)
local BACKSTAGE_DOOR = wp(2667, 3683, 0)
local THORVALD_LADDER = wp(2667, 3694, 0)
local THORVALD_UPSTAIRS_LADDER = wp(2667, 3694, 1)
local KOSCHEI_PIT_LADDER = wp(2672, 10099, 2)
local SWENSEN_LADDER = wp(2644, 3657, 0)
local PEER_DOOR = wp(2631, 3666, 0)
local PEER_LADDER = wp(2631, 3663, 0)
local PEER_UPSTAIRS = wp(2633, 3661, 2)
local PEER_MURAL = wp(2634, 3663, 0)
local PEER_MURAL_LADDER = wp(2636, 3663, 0)
local PEER_TRAPDOOR = wp(2636, 3663, 2)
local PEER_TRAPDOOR_RANGE = 1 -- tiles from PEER_TRAPDOOR, to skip the western trapdoor
local PEER_JUG_CHEST = wp(2638, 3662, 2)
local VEGETABLE_FARM = wp(2683, 3652, 0)
local SPINNING_WHEEL = wp(2619, 3654, 0)
local LALLI_STEW = wp(2773, 3624, 0)
local SWAYING_TREE = wp(2742, 3627, 0)
local STRANGE_ALTAR = wp(2626, 3598, 0)

local SWENSEN_ID = id.NPC.VIKING_HALLIFRED
local MANNI_ID = id.NPC.VIKING_REVELLER_3
local KOSCHEI_IDS = { id.NPC.VIKING_ENEMY1, id.NPC.VIKING_ENEMY2, id.NPC.VIKING_ENEMY3, id.NPC.VIKING_ENEMY4 }
local DRAUGEN_ID = id.NPC.VIKING_DRAUGEN
local DRAUGEN_BUTTERFLY_ID = id.NPC.VIKING_DRAUGEN_SAFE

local RAW_FISH_IDS = { id.Obj.RAW_SHARK, id.Obj.RAW_MANTARAY, id.Obj.RAW_SEATURTLE }
local BUCKET_IDS = {
  id.Obj.VIKING_BUCKET_EMPTY,
  id.Obj.VIKING_BUCKET_1,
  id.Obj.VIKING_BUCKET_2,
  id.Obj.VIKING_BUCKET_3,
  id.Obj.VIKING_BUCKET_4,
  id.Obj.VIKING_BUCKET_5,
}
local JUG_IDS = { id.Obj.VIKING_JUG_EMPTY, id.Obj.VIKING_JUG_1, id.Obj.VIKING_JUG_2, id.Obj.VIKING_JUG_3 }
local PEER_TRAPDOORS = { id.Loc.VIKING_SEER_TRAPDOOR_OPEN, id.Loc.VIKING_SEER_TRAPDOOR_CLOSED }
local PEER_CHEST = { id.Loc.VIKING_SEER_CHEST_CLOSED, id.Loc.VIKING_SEER_CHEST_OPEN }
local PEER_CUPBOARD = { id.Loc.VIKING_CUPBOARDHIGH, id.Loc.VIKING_CUPBOARDOPEN_HIGH }
-- Each maze room has one numbered (correct) portal; the others are VT_MAZEPORTAL_WRONG
local MAZE_WAY_OUT = {
  id.Loc.VT_MAZEPORTAL_1,
  id.Loc.VT_MAZEPORTAL_2,
  id.Loc.VT_MAZEPORTAL_3,
  id.Loc.VT_MAZEPORTAL_4,
  id.Loc.VT_MAZEPORTAL_5,
  id.Loc.VT_MAZEPORTAL_6,
  id.Loc.VT_MAZEPORTAL_7,
  id.Loc.VT_MAZELADDEREXIT,
}
-- Neighbouring maze rooms are loaded too, so only look at the room the player stands in
local MAZE_ROOM_RANGE = 6
local MAZE_LOCS = { id.Loc.VT_MAZEPORTAL_WRONG, id.Loc.VT_MAZELADDERESCAPELADDER, table.unpack(MAZE_WAY_OUT) }

local MERCHANT_TRIAL_OPTION = "Ask about the Merchant's Trial"
local FINISHING_FREE_SLOTS = 10 -- one per XP lamp handed out by Brundt
local BLADE_FREE_SLOTS = 1 -- the Fremennik blade, dropped if Koschei's fourth form is defeated
local EMPTY_INVENTORY = 28
-- VIKING is 1 once the quest is started and goes up by one for each of the seven votes
local STARTED_STAGE = 1
local LAST_TRIALS_STAGE = 8
-- Started, plus the votes of Manni, Olaf, Sigli, Sigmund and Swensen
local HIDDEN_VOTES_STAGE = 6

-- Peer's riddle has one of these answers, each with its own var
local RIDDLE_ANSWERS = {
  { word = "FIRE", var = "VIKING_SEER_RIDDLE_FIRE" },
  { word = "LIFE", var = "VIKING_SEER_RIDDLE_LIFE" },
  { word = "MIND", var = "VIKING_SEER_RIDDLE_MIND" },
  { word = "TIME", var = "VIKING_SEER_RIDDLE_TIME" },
  { word = "TREE", var = "VIKING_SEER_RIDDLE_TREE" },
  { word = "WIND", var = "VIKING_SEER_RIDDLE_WIND" },
}

-- The Merchant's Trial in the order you ask around. Each trader asks for `wants`, which the next one
-- gives in return for what they want, so the items are handed back from the bottom up.
local TRADE_CHAIN = {
  {
    npc = id.NPC.VIKING_SIGMUND,
    who = "Sigmund in the marketplace",
    coord = SIGMUND,
    var = "VIKING_TRADER_GETFLOWER",
    says = "Any suggestions on where to start looking for this flower",
    question = "flower from across the sea",
    wants = "Exotic flower",
    item = id.Obj.VIKING_RARE_FLOWER,
  },
  {
    npc = id.NPC.VIKING_SAILOR,
    who = "the Sailor on the middle dock",
    coord = SAILOR,
    var = "VIKING_TRADER_GETBALLAD",
    says = "a romantic ballad might be just the thing",
    question = "a love ballad",
    wants = "Fremennik ballad",
    item = id.Obj.VIKING_SONG,
  },
  {
    npc = id.NPC.VIKING_OLAF,
    who = "Olaf, east of the longhall",
    coord = OLAF,
    var = "VIKING_TRADER_GETBOOTS",
    says = "sturdy boots to replace these old worn out ones",
    question = "some custom sturdy boots",
    wants = "Sturdy boots",
    item = id.Obj.VIKING_NEW_BOOTS,
  },
  {
    npc = id.NPC.VIKING_CLOTHING_SHOPKEEPER,
    who = "Yrsa in the clothing store, west of the marketplace",
    coord = YRSA,
    var = "VIKING_TRADER_GETTAX",
    says = "reduce the sales tax placed upon all Fremennik shopkeepers",
    question = "a guarantee of a reduction on sales taxes",
    wants = "Fiscal statement",
    item = id.Obj.VIKING_PROMISSARY_NOTE,
  },
  {
    npc = id.NPC.VIKING_BRUNDT,
    who = "Brundt in the longhall",
    coord = BRUNDT,
    var = "VIKING_TRADER_GETHUNTINGMAP",
    says = "the best hunting grounds where game is easiest to catch",
    question = "a map to unspoiled hunting grounds",
    wants = "Tracking map",
    item = id.Obj.VIKING_MAP_TO_HUNTING_GROUNDS,
  },
  {
    npc = id.NPC.VIKING_SIGLI,
    who = "Sigli, south of the longhall",
    coord = SIGLI,
    var = "VIKING_TRADER_GETBOW",
    says = "balanced for my bow precisely",
    question = "a finely balanced custom bowstring",
    wants = "Custom bowstring",
    item = id.Obj.VIKING_BOWSTRING,
  },
  {
    npc = id.NPC.VIKING_WEAPONS_SALESMAN,
    who = "Skulgrimen in the helmet store, north of the longhall",
    coord = SKULGRIMEN,
    var = "VIKING_TRADER_GETFISH",
    says = "Nobody's ever seen its like before",
    question = "an exotic and extremely odd fish",
    wants = "Unusual fish",
    item = id.Obj.VIKING_UNIQUE_FISH,
  },
  {
    npc = id.NPC.VIKING_FISHERMAN1,
    who = "the Fisherman on the dock west of the helmet store",
    coord = FISHERMAN,
    var = "VIKING_TRADER_GETFISHINGMAP",
    says = "the secret map of the best fishing spots",
    question = "a map of deep sea fishing spots",
    wants = "Sea fishing map",
    item = id.Obj.VIKING_ANOTHER_MAP,
  },
  {
    npc = SWENSEN_ID,
    who = "Swensen in his house, south of the marketplace",
    coord = SWENSEN,
    var = "VIKING_TRADER_GETFORECAST",
    says = "no less than a weather forecast from our Seer",
    question = "a weather forecast from the Fremennik Seer",
    wants = "Weather forecast",
    item = id.Obj.VIKING_WEATHER_FORECAST,
  },
  {
    npc = id.NPC.VIKING_PEER,
    who = "Peer the Seer, west of Swensen",
    coord = PEER,
    var = "VIKING_TRADER_GETBODYGUARD",
    says = "I require a bodyguard for protection",
    question = "a brave and powerful warrior to act as a bodyguard",
    wants = "Warriors' contract",
    item = id.Obj.VIKING_PROMISSARY_NOTE3,
  },
  {
    npc = id.NPC.VIKING_THORVALD,
    who = "Thorvald in the helmet store",
    coord = THORVALD,
    var = "VIKING_TRADER_GETCHAMPIONTOKEN",
    says = "give up their Champions' Token to you",
    question = "a token to allow a seat at the Champions table",
    wants = "Champions token",
    item = id.Obj.VIKING_CHAMPION_TOKEN,
  },
  {
    npc = MANNI_ID,
    who = "Manni in the longhall",
    coord = MANNI,
    var = "VIKING_TRADER_GETCOCKTAIL",
    says = "never let another drop of alcohol pass my lips",
    question = "the longhall barkeepers' legendary Cocktail",
    wants = "Legendary cocktail",
    item = id.Obj.VIKING_LEGENDARY_COCKTAIL,
  },
  {
    npc = id.NPC.VIKING_LONGHALL_BARKEEP,
    who = "Thora the Barkeep in the longhall",
    coord = THORA,
    var = "VIKING_TRADER_GETPROMISE",
    says = "darken my doorway here again",
    question = "a written promise from Askeladden to stay out of the Longhall",
    wants = "Promissory note",
    item = id.Obj.VIKING_PROMISSARY_NOTE2,
  },
}

---@class FremennikTrials: QuestHelper
local FremennikTrials = QuestHelper:new("The Fremennik Trials", "FREMENNIK_TRIALS")

function FremennikTrials:setupZones()
  -- The stage and backstage, west of the backstage door
  self.stage = Zone:new(wp(2655, 3682, 0), wp(2666, 3685, 0))
  self.koscheiPit = Zone:new(wp(2641, 10064, 2), wp(2672, 10099, 2))
  -- Being defeated by Koschei sends the player here
  self.helmetStoreUpstairs = Zone:new(wp(2666, 3690, 1), wp(2668, 3695, 1))
  self.peerGroundFloor = Zone:new(wp(2629, 3659, 0), wp(2633, 3666, 0))
  self.peerMuralRoom = Zone:new(wp(2634, 3659, 0), wp(2638, 3666, 0))
  self.peerHouseUpstairs = Zone:new(wp(2629, 3660, 2), wp(2638, 3665, 2))
end

---Sigli's, Sigmund's and Swensen's votes can't be read, but VIKING counts all votes. Leaving out
---Thorvald's and Peer's, five votes means all of the others are in, including those three. Until
---then, one of those three earned without the helper watching shows as not done, and the helper
---sends you back to that NPC, whose reply then counts it.
---@return Requirement
function FremennikTrials:allHiddenVotes()
  local function stageAtLeast(otherVotes) return VarRequirement:new("VIKING", HIDDEN_VOTES_STAGE + otherVotes, ">=") end
  local thorvald, peer = self.thorvaldDone, self.peerDone
  return Logic.OR(
    Logic.AND(Logic.NOT(thorvald), Logic.NOT(peer), stageAtLeast(0)),
    Logic.AND(Logic.OR(Logic.AND(thorvald, Logic.NOT(peer)), Logic.AND(peer, Logic.NOT(thorvald))), stageAtLeast(1)),
    Logic.AND(thorvald, peer, stageAtLeast(2))
  )
end

function FremennikTrials:setupRequirements()
  self.coins = ItemRequirement:new("Coins", id.Obj.COINS, 5250):includeMoneyPouch()
  self.manniCoins = ItemRequirement:new("Coins", id.Obj.COINS, 250):includeMoneyPouch()
  self.noteCoins = ItemRequirement:new("Coins", id.Obj.COINS, 5000):includeMoneyPouch()
  self.rawFish = ItemRequirement:new("Raw shark, raw manta ray or raw sea turtle", RAW_FISH_IDS):setHighlightInInventory(true)
  self.beer = ItemRequirement:new("Beer (2 coins from a bartender)", id.Obj.BEER):setHighlightInInventory(true):setObtainableDuringQuest()

  self.combatGear = Requirement:new("Combat gear and food for the Draugen (level 96)")
  self.recoil = ItemRequirement:new("Rings of recoil", id.Obj.RING_OF_RECOIL)
  self.koscheiFood = Requirement:new("Food for Koschei, who you fight without weapons or armour")
  self.teleports = Requirement:new("Fremennik Province and Seers' Village lodestones")
  self.itemRecs = { self.combatGear, self.recoil, self.koscheiFood, self.teleports }

  self.skillReqs = {
    SkillRequirement:new(SkillType.CRAFTING, 40, false),
    SkillRequirement:new(SkillType.FLETCHING, 25, false),
    SkillRequirement:new(SkillType.WOODCUTTING, 40, false),
  }

  self.manniDone = VarRequirement:new("VIKING_REVELLER_FINISHED", 1)
  self.olafDone = VarRequirement:new("VIKING_BARD_FINISHED", 1)
  self.thorvaldDone = VarRequirement:new("VIKING_WARRIOR_FINISHED", 1)
  self.peerDone = VarRequirement:new("VIKING_SEER_FINISHED", 1)
  -- The hidden votes are recognised by the hand-in or by asking for the vote afterwards
  local allHiddenVotes = self:allHiddenVotes()
  self.sigliDone = Logic.OR(
    VarRequirement:new("VIKING_HUNTER_FINISHED", 1),
    allHiddenVotes,
    self:remember(
      "sigliDone",
      DialogRequirement:new({ "Let me take that talisman from you", "Anyone brave enough to hunt and defeat the Draugen" })
    )
  )
  self.sigmundDone = Logic.OR(
    VarRequirement:new("VIKING_TRADER_FINISHED", 1),
    allHiddenVotes,
    self:remember(
      "sigmundDone",
      DialogRequirement:new({ "I have no choice but to recommend you", "Your merchanting skills will be a real boon" })
    )
  )
  -- The vote only lands once Swensen gives his word at the end of his closing dialogue
  self.mazeFinished = self:remember("swensenMazeFinished", DialogRequirement:new("You have finished my maze"))
  self.swensenDone = Logic.OR(
    VarRequirement:new("VIKING_NAVIGATOR_FINISHED", 1),
    allHiddenVotes,
    self:remember(
      "swensenDone",
      DialogRequirement:new({ "I am nothing if not a man of my word", "still impressed with the way you moved through my maze" })
    )
  )

  self:setupManniRequirements()
  self:setupOlafRequirements()
  self:setupPeerRequirements()
  self.itemReqs = {
    self.coins,
    self.rawFish,
    self.beer,
    self.potato,
    self.onion,
    self.cabbage,
  }

  -- Sigli hands out the uncharged talisman, killing the Draugen charges it. The hunter vars never
  -- reach the client, so the talisman is what tracks this trial.
  self.talisman = ItemRequirement:new("Hunters' talisman", id.Obj.VIKING_DRAUGEN_TALISMAN_UNCHARGED):setHighlightInInventory(true)
  self.chargedTalisman = ItemRequirement:new("Hunters' talisman", id.Obj.VIKING_DRAUGEN_TALISMAN)
  self.sigliStarted = Logic.OR(VarRequirement:new("VIKING_HUNTER_START", 1), self.talisman, self.chargedTalisman)
  self.draugenKilled = Logic.OR(VarRequirement:new("VIKING_HUNTER_KILLED", 1), self.chargedTalisman)
  self.draugenNearby = NPCRequirement:exact("The Draugen", DRAUGEN_ID)
  self.butterflyNearby = NPCRequirement:exact("The Draugen's butterfly", DRAUGEN_BUTTERFLY_ID)

  -- The trader vars never reach the client, so each ask is recognised by what the trader says the
  -- first time. Whoever in the chain you ask afterwards, your character asks for the item the chain is
  -- at, so that question and any later trader having been asked count too.
  self.asked = {}
  local laterAsked
  for i = #TRADE_CHAIN, 1, -1 do
    local trader = TRADE_CHAIN[i]
    local dialog = DialogRequirement:new({ trader.says, trader.question })
    local parts = { VarRequirement:new(trader.var, 1), self:remember(trader.var, dialog) }
    if laterAsked then parts[#parts + 1] = laterAsked end
    self.asked[i] = Logic.OR(table.unpack(parts))
    laterAsked = self.asked[i]
  end
  self.sigmundStarted = Logic.OR(VarRequirement:new("VIKING_TRADER_START", 1), self.asked[1])
  -- The flower leaves the inventory before Sigmund's vote dialogue, so having held it keeps the hand-in
  self.hadFlower = self:remember("hadFlower", ItemRequirement:new(TRADE_CHAIN[1].wants, TRADE_CHAIN[1].item))
  -- VIKING_NAVIGATOR_START never reaches the client, so the accept, repeat and escape-rope lines and
  -- being in the maze are remembered instead
  self.inMaze = LocRequirement:new("In Swensen's maze", MAZE_LOCS)
  self.wayOutNearby = LocRequirement:new("Correct portal nearby", MAZE_WAY_OUT):addRange(MAZE_ROOM_RANGE)
  self.swensenStarted = Logic.OR(
    VarRequirement:new("VIKING_NAVIGATOR_START", 1),
    self:remember(
      "swensenStarted",
      Logic.OR(DialogRequirement:new({ "of the most fiendish complexity", "your maze is pretty tough", "Too tricky for you" }), self.inMaze)
    )
  )

  self.thorvaldStarted = VarRequirement:new("VIKING_WARRIOR_START", 1)
  self.koscheiThirdKilled = VarRequirement:new("VIKING_WARRIOR_KILLED3", 1)
  self.fightingKoschei = ZoneRequirement:new(self.koscheiPit)
  self.upstairsAtThorvald = ZoneRequirement:new(self.helmetStoreUpstairs)
  -- Koschei also refuses weapons and armour in the inventory, but this only checks the worn slots.
  -- The framework has no requirement for "no wearable items carried", so the text covers it.
  self.noGear = WornRequirement:only("No weapons or armour equipped or in your inventory", { id.Obj.RING_OF_RECOIL })
  self.needsToBankGear =
    Logic.AND(self.thorvaldStarted, Logic.NOT(self.koscheiThirdKilled), Logic.NOT(self.fightingKoschei), Logic.NOT(self.noGear))

  -- A started trial and not yet done
  self.manniInProgress = Logic.AND(self.manniStarted, Logic.NOT(self.manniDone))
  self.olafInProgress = Logic.AND(self.olafStarted, Logic.NOT(self.olafDone))
  self.sigliInProgress = Logic.AND(self.sigliStarted, Logic.NOT(self.sigliDone))
  -- Still in the pit or upstairs after the vote lands counts too, so the climb out comes right after the fight
  self.thorvaldInProgress = Logic.OR(
    Logic.AND(self.thorvaldStarted, Logic.NOT(self.thorvaldDone)),
    self.fightingKoschei,
    Logic.AND(self.thorvaldDone, self.upstairsAtThorvald)
  )
  self.sigmundInProgress = Logic.AND(self.sigmundStarted, Logic.NOT(self.sigmundDone))
  self.swensenInProgress = Logic.AND(self.swensenStarted, Logic.NOT(self.swensenDone))
  self.peerInProgress = Logic.AND(self.peerStarted, Logic.NOT(self.peerDone))

  self.finishingSlots = FreeInventorySlotRequirement:new(FINISHING_FREE_SLOTS)
  -- Koschei's fourth form drops a Fremennik blade
  self.bladeSlot = FreeInventorySlotRequirement:new(BLADE_FREE_SLOTS)
end

function FremennikTrials:setupManniRequirements()
  self.keg = ItemRequirement:new("Keg of beer", id.Obj.VIKING_BEERKEG):setHighlightInInventory(true)
  self.lowAlcoholKeg = ItemRequirement:new("Low alcohol keg", id.Obj.VIKING_LOW_ALCAHOL_BEERKEG):setHighlightInInventory(true)
  self.strangeObject = ItemRequirement:new("Strange object", id.Obj.VIKING_FIRECRACKER):setHighlightInInventory(true)
  self.litStrangeObject = ItemRequirement:new("Lit strange object", id.Obj.VIKING_FIRECRACKER_LIT):setHighlightInInventory(true)

  self.manniStarted = VarRequirement:new("VIKING_REVELLER_START", 1)
  self.bombPlaced = VarRequirement:new("VIKING_REVELLER_PLACEDBOMB", 1)
  self.kegsSwapped = VarRequirement:new("VIKING_REVELLER_BEERSWAPPED", 1)
end

function FremennikTrials:setupOlafRequirements()
  self.branch = ItemRequirement:new("Swaying tree branch", id.Obj.VIKING_MUSICAL_TREE_BRANCH):setHighlightInInventory(true)
  self.unstrungLyre = ItemRequirement:new("Unstrung lyre", id.Obj.VIKING_UNSTRUNG_LYRE):setHighlightInInventory(true)
  self.strungLyre = ItemRequirement:new("Lyre", id.Obj.VIKING_STRUNG_LYRE)
  self.onStage = ZoneRequirement:new(self.stage)
  self.enchantedLyre = ItemRequirement:new("Enchanted lyre", id.Obj.VIKING_ENCHANTED_STRUNG_LYRE):setHighlightInInventory(true)
  self.anyLyre = Logic.OR(self.unstrungLyre, self.strungLyre, self.enchantedLyre)
  self.fleece = ItemRequirement:new("Golden fleece", id.Obj.VIKING_GOLDEN_FLEECE):setHighlightInInventory(true)
  self.wool = ItemRequirement:new("Golden wool", id.Obj.VIKING_GOLDEN_WOOL):setHighlightInInventory(true)
  self.petRock = ItemRequirement:new("Pet rock", id.Obj.VT_USELESS_ROCK):setHighlightInInventory(true)
  self.carriedPetRock = ItemRequirement:new("Pet rock", id.Obj.VT_USELESS_ROCK)
  self.potato = ItemRequirement:new("Raw potato", id.Obj.POTATO):setHighlightInInventory(true):setObtainableDuringQuest()
  self.onion = ItemRequirement:new("Onion", id.Obj.ONION):setHighlightInInventory(true):setObtainableDuringQuest()
  self.cabbage = ItemRequirement:new("Cabbage", id.Obj.CABBAGE):setHighlightInInventory(true):setObtainableDuringQuest()

  self.olafStarted = VarRequirement:new("VIKING_BARD_START", 1)
  self.heardTrick = VarRequirement:new("VIKING_BARD_HEARDTRICK", 1)
  self.gotRock = VarRequirement:new("VIKING_BARD_GOTROCK", 1)
  self.askedForIngredients = VarRequirement:new("VIKING_BARD_GETINGREDIENTS", 1)
  self.rockAdded = VarRequirement:new("VIKING_BARD_STONE", 1)
  self.potatoAdded = VarRequirement:new("VIKING_BARD_POTATO", 1)
  self.onionAdded = VarRequirement:new("VIKING_BARD_ONION", 1)
  self.cabbageAdded = VarRequirement:new("VIKING_BARD_CABBAGE", 1)
  self.soupDone = Logic.AND(self.rockAdded, self.potatoAdded, self.onionAdded, self.cabbageAdded)
  self.petRock:hideConditioned(Logic.OR(self.olafDone, self.rockAdded))
  self.potato:hideConditioned(Logic.OR(self.olafDone, self.potatoAdded))
  self.onion:hideConditioned(Logic.OR(self.olafDone, self.onionAdded))
  self.cabbage:hideConditioned(Logic.OR(self.olafDone, self.cabbageAdded))
  local gettingIngredients = Logic.AND(self.gotRock, Logic.NOT(self.olafDone))
  self.needsPotato = Logic.AND(gettingIngredients, Logic.NOT(self.potatoAdded), Logic.NOT(self.potato))
  self.needsOnion = Logic.AND(gettingIngredients, Logic.NOT(self.onionAdded), Logic.NOT(self.onion))
  self.needsCabbage = Logic.AND(gettingIngredients, Logic.NOT(self.cabbageAdded), Logic.NOT(self.cabbage))
end

function FremennikTrials:setupPeerRequirements()
  self.oldRedDisk = ItemRequirement:new("Old red disk", id.Obj.VIKING_RED_WOODEN_COIN_OLD):setHighlightInInventory(true)
  self.woodenDisk = ItemRequirement:new("Wooden disk", id.Obj.VIKING_UNCOLOURED_WOODEN_COIN):setHighlightInInventory(true)
  self.redDisk = ItemRequirement:new("Red disk", id.Obj.VIKING_RED_WOODEN_COIN):setHighlightInInventory(true)
  self.redHerring = ItemRequirement:new("Red herring", id.Obj.VIKING_RED_HERRING):setHighlightInInventory(true)
  self.redGoop = ItemRequirement:new("Sticky red goop", id.Obj.VIKING_RED_SPLAT):setHighlightInInventory(true)
  self.vaseLid = ItemRequirement:new("Vase lid", id.Obj.VIKING_VASE_LID):setHighlightInInventory(true)
  self.anyJug = ItemRequirement:new("Empty jug", JUG_IDS):setHighlightInInventory(true)
  self.emptyJug = ItemRequirement:new("Empty jug", id.Obj.VIKING_JUG_EMPTY):setHighlightInInventory(true)
  self.anyBucket = ItemRequirement:new("Empty bucket", BUCKET_IDS):setHighlightInInventory(true)
  self.fullBucket = ItemRequirement:new("Full bucket", id.Obj.VIKING_BUCKET_5):setHighlightInInventory(true)
  self.fourFifthsBucket = ItemRequirement:new("4/5ths full bucket", id.Obj.VIKING_BUCKET_4):setHighlightInInventory(true)
  self.vase = ItemRequirement:new("Vase", id.Obj.VIKING_AIRTIGHT_VASE):setHighlightInInventory(true)
  self.vaseOfWater = ItemRequirement:new("Vase of water", id.Obj.VIKING_AIRTIGHT_VASE_WATER):setHighlightInInventory(true)
  self.sealedVase = ItemRequirement:new("Sealed vase", id.Obj.VIKING_AIRTIGHT_VASE_WITH_LID_WATER):setHighlightInInventory(true)
  self.frozenKey = ItemRequirement:new("Frozen key", id.Obj.VIKING_KEY_IN_ICE):setHighlightInInventory(true)
  self.seersKey = ItemRequirement:new("Seer's key", id.Obj.VIKING_KEY)

  self.oldDiskPlaced = VarRequirement:new("VIKING_SEER_MURAL_ONE", 1)
  self.redDiskPlaced = VarRequirement:new("VIKING_SEER_MURAL_TWO", 1)
  self.hasOldDisk = Logic.OR(self.oldRedDisk, self.oldDiskPlaced)
  self.hasRedDisk = Logic.OR(self.redDisk, self.redDiskPlaced)
  self.upstairsAtPeer = ZoneRequirement:new(self.peerHouseUpstairs)
  self.belowTrapdoor = ZoneRequirement:new(self.peerMuralRoom)
  self.onPeerGroundFloor = ZoneRequirement:new(self.peerGroundFloor)
  self.inPeerHouse = Logic.OR(self.onPeerGroundFloor, self.upstairsAtPeer, self.belowTrapdoor)
  -- VIKING_SEER_START and VIKING_SEER_DONERIDDLE never reach the client. Standing inside the house
  -- means the riddle door was opened, so that is remembered.
  self.enteredHouse = self:remember("enteredHouse", self.inPeerHouse)
  local riddleVars = {}
  for i, riddle in ipairs(RIDDLE_ANSWERS) do
    riddleVars[i] = VarRequirement:new(riddle.var, 1)
  end
  local riddleShown = Logic.OR(table.unpack(riddleVars))
  -- Peer picks the riddle as you accept his trial, so its var shows the start. Started without the
  -- helper, Peer's reply when talked to again shows it.
  local riddleSeen = self:remember("riddleSeen", riddleShown)
  local accepted = Logic.OR(riddleSeen, self:remember("peerStarted", DialogRequirement:new("not as easy as it may at first sound")))
  -- The riddle var clears once the answer is entered, so it is never solved while one is set
  self.riddleSolved =
    Logic.AND(Logic.NOT(riddleShown), Logic.OR(VarRequirement:new("VIKING_SEER_DONERIDDLE", 1), self.enteredHouse, accepted))
  self.peerStarted = Logic.OR(VarRequirement:new("VIKING_SEER_START", 1), accepted, self.riddleSolved)
  -- Each disk is either carried or on the mural. A disk leaves the inventory before its mural var is
  -- set, so having held both counts at the mural too. One disk alone never sends you to the mural.
  local hadBothDisks = self:remember("hadBothDisks", Logic.AND(self.oldRedDisk, self.redDisk))
  self.readyForMural = Logic.OR(Logic.AND(self.hasOldDisk, self.hasRedDisk), Logic.AND(self.belowTrapdoor, hadBothDisks))
  self.hasLidOrSealedVase = Logic.OR(self.vaseLid, self.sealedVase)
  self.muralPending = Logic.AND(self.readyForMural, Logic.NOT(self.hasLidOrSealedVase))
  self.emptyHanded = Logic.AND(FreeInventorySlotRequirement:new(EMPTY_INVENTORY), WornRequirement:except("Nothing equipped"))
  -- Also covers going back in after leaving mid-puzzle
  self.needsToDeposit = Logic.AND(self.peerStarted, Logic.NOT(self.peerDone), Logic.NOT(self.inPeerHouse), Logic.NOT(self.emptyHanded))
end

---@return Requirement[]
function FremennikTrials:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function FremennikTrials:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function FremennikTrials:getSkillRequirements() return self.skillReqs end

---@return CombatEncounter[]
function FremennikTrials:getCombatRequirements()
  return { Combat:new("The Draugen", DRAUGEN_ID, 96), Combat:new("Koschei the Deathless, four forms, fought unarmed", KOSCHEI_IDS) }
end

function FremennikTrials:setupManniSteps()
  self.talkToManni =
    NpcStep
      :new(self, "Talk to Manni the Reveller in the longhall and accept his drinking challenge. You will lose this one.", MANNI_ID, MANNI)
      :addDialogStep("Yes")
  self.takeKeg = ObjStep:new(self, "Take a keg of beer from one of the tables in the longhall.", id.Obj.VIKING_BEERKEG, KEG_TABLE)
  self.buyLowAlcoholKeg = NpcStep:new(
    self,
    "Buy a low alcohol keg from the Poison Salesman in the Forester's Arms in Seers' Village.",
    id.NPC.POISON_SALESMAN,
    POISON_SALESMAN,
    self.manniCoins
  ):addDialogStep("Talk about the Fremennik Trials", "Yes")
  self.buyBeer = NpcStep:new(
    self,
    "Buy a beer from the bartender in the Forester's Arms for the council workman.",
    id.NPC.FORESTERS_BARTENDER,
    FORESTERS_BARTENDER
  ):addDialogStep("Beer please")
  self.giveBeer = NpcStep:new(
    self,
    "Use a beer on the council workman at the bridge south of Rellekka. Don't left-click the beer, that drinks it.",
    id.NPC.VT_COUNCIL_WORKMEN,
    COUNCIL_WORKMAN,
    self.beer
  )
    :addIcon(id.Obj.BEER)
    :addSubSteps(self.buyBeer)
  self.lightStrangeObject = DetailedStep:new(
    self,
    "Light the strange object. It explodes after about 90 seconds, so be quick with the next steps.",
    LONGHALL_PIPE,
    self.strangeObject
  )
  self.placeStrangeObject = LocStep:new(
    self,
    "Use the lit strange object on the pipe on the outside of the longhall's eastern wall.",
    id.Loc.VIKING_PIPE_END_LONGHALL,
    LONGHALL_PIPE,
    self.litStrangeObject
  ):addIcon(id.Obj.VIKING_FIRECRACKER_LIT)
  self.swapKegs = DetailedStep:new(
    self,
    "Go into the longhall and use the low alcohol keg on your keg of beer while everyone is distracted.",
    LONGHALL,
    self.lowAlcoholKeg,
    self.keg
  )
  self.beatManni = NpcStep:new(self, "Challenge Manni to a rematch in the longhall.", MANNI_ID, MANNI):addDialogStep("Yes")
end

function FremennikTrials:setupOlafSteps()
  self.talkToOlaf = NpcStep:new(self, "Talk to Olaf the Bard, east of the longhall.", id.NPC.VIKING_OLAF, OLAF):addDialogStep("Yes")
  self.chopBranch = LocStep:new(
    self,
    "Chop a branch from the swaying tree on the hill east of Rellekka, surrounded by rabbits and doogle leaves.",
    id.Loc.VIKING_MUSICAL_TREE,
    SWAYING_TREE
  )
  self.craftLyre = DetailedStep:new(self, "Craft the branch into an unstrung lyre.", nil, self.branch)
  self.talkToLalli =
    NpcStep:new(self, "Talk to Lalli, the troll south-east of the swaying tree, about his golden fleece.", id.NPC.VIKING_LALLI_TROLL, LALLI)
      :addDialogStep("Other human?")
  self.getPetRock = NpcStep:new(self, "Talk to Askeladden, south of the longhall, for a pet rock.", id.NPC.VIKING_ASKELAPEN, ASKELADDEN)
  self.offerPetRock = NpcStep:new(
    self,
    "Talk to Lalli again with the pet rock and offer to make stone soup.",
    id.NPC.VIKING_LALLI_TROLL,
    LALLI,
    self.carriedPetRock
  )
  -- Only shown while one of the vegetables is missing
  self.pickPotato = LocStep:new(self, "Pick a potato from the farm in south-east Rellekka.", id.Loc.POTATO, VEGETABLE_FARM)
  self.pickOnion = LocStep:new(
    self,
    "Pick an onion from the farm in south-east Rellekka. A spare one helps if you eat it by accident.",
    id.Loc.ONION,
    VEGETABLE_FARM
  )
  self.pickCabbage = LocStep:new(
    self,
    "Pick a cabbage from the farm in south-east Rellekka. A spare one helps if you eat it by accident.",
    id.Loc.CABBAGE,
    VEGETABLE_FARM
  )
  self.offerPetRock:addSubSteps(self.pickPotato, self.pickOnion, self.pickCabbage)
  self.makeStoneSoup = LocStep:new(
    self,
    "Use the pet rock, potato, onion and cabbage on Lalli's stew.",
    id.Loc.VIKING_TROLL_CAULDRON,
    LALLI_STEW,
    self.petRock,
    self.potato,
    self.onion,
    self.cabbage
  )
  self.getFleece = NpcStep:new(self, "Talk to Lalli for the golden fleece.", id.NPC.VIKING_LALLI_TROLL, LALLI)
  self.spinFleece = LocStep:new(
    self,
    "Use the golden fleece on the spinning wheel in south-west Rellekka.",
    id.Loc.VIKING_SPINNINGWHEEL,
    SPINNING_WHEEL,
    self.fleece
  ):addIcon(id.Obj.VIKING_GOLDEN_FLEECE)
  self.stringLyre = DetailedStep:new(self, "Use the golden wool on the unstrung lyre.", nil, self.wool, self.unstrungLyre)
  self.enchantLyre = LocStep
    :new(
      self,
      "Use your raw shark, manta ray or sea turtle on the strange altar on the small peninsula south-west of Rellekka, with the lyre in your backpack.",
      id.Loc.VIKING_LAKE_SHRINE_ALTAR,
      STRANGE_ALTAR,
      self.rawFish,
      self.strungLyre
    )
    :addIcon(id.Obj.RAW_SHARK)
  self.perform =
    DetailedStep
      :new(self, "Walk onto the marked spot on the stage in front of the crowd and play the enchanted lyre.", STAGE, self.enchantedLyre)
      :addTileMarkers(STAGE)
  self.goBackstage = LocStep:new(
    self,
    "Go through the north-east backstage door of the longhall to get onto the stage.",
    id.Loc.VIKING_BARD_BACKSTAGE_DOOR,
    BACKSTAGE_DOOR
  )
  self.perform:addSubSteps(self.goBackstage)
end

function FremennikTrials:setupSigliSteps()
  self.talkToSigli = NpcStep:new(self, "Talk to Sigli the Huntsman, south of the longhall.", id.NPC.VIKING_SIGLI, SIGLI)
    :addDialogStep("What's a Draugen?", "Yes")
  self.findDraugen = DetailedStep:new(
    self,
    "Use Locate on the hunters' talisman and follow the direction it gives in the chat until the Draugen's butterfly is marked.",
    nil,
    self.talisman
  )
  self.goToButterfly = NpcStep:exact(
    self,
    "Once in melee range of the butterfly, use Locate on the talisman again and the Draugen appears.",
    DRAUGEN_BUTTERFLY_ID,
    nil,
    self.talisman
  )
  self.killDraugen = NpcStep:exact(self, "Kill the Draugen (level 96).", DRAUGEN_ID, nil, self.talisman)
  self.findDraugen:addSubSteps(self.goToButterfly, self.killDraugen)
  self.returnToSigli = NpcStep:new(self, "Return to Sigli with the talisman.", id.NPC.VIKING_SIGLI, SIGLI, self.chargedTalisman)
end

---Builds the ask and give steps for each trader of the Merchant's Trial.
function FremennikTrials:setupSigmundSteps()
  self.askSteps, self.giveSteps, self.tradeItems = {}, {}, {}
  for i, trader in ipairs(TRADE_CHAIN) do
    self.tradeItems[i] = ItemRequirement:new(trader.wants, trader.item)
    self.askSteps[i] = NpcStep:new(self, formatStr("Ask {} about the Merchant's Trial.", trader.who), trader.npc, trader.coord)
      :addDialogStep(MERCHANT_TRIAL_OPTION)
    self.giveSteps[i] =
      NpcStep:new(self, formatStr("Give the {} to {}.", trader.wants:lower(), trader.who), trader.npc, trader.coord, self.tradeItems[i])
        :addDialogStep(MERCHANT_TRIAL_OPTION)
  end
  self.askSteps[1]:setText("Talk to Sigmund the Merchant in the marketplace about his trial."):addDialogStep("Yes")

  self.askAround = Step:new(self, "Follow the chain of traders, asking each about the Merchant's Trial.")
  self.askAround:addSubSteps(table.unpack(self.askSteps, 2))
  self.buyNote = NpcStep:new(
    self,
    "Buy a promissory note from Askeladden, south of the longhall, for 5,000 coins.",
    id.NPC.VIKING_ASKELAPEN,
    ASKELADDEN,
    self.noteCoins
  ):addDialogStep(MERCHANT_TRIAL_OPTION, "Yes")
  self.tradeBack = Step:new(self, "Trade the items back up the chain, ending with the exotic flower for Sigmund.")
  self.tradeBack:addSubSteps(table.unpack(self.giveSteps))
end

function FremennikTrials:setupSwensenSteps()
  self.talkToSwensen = NpcStep:new(self, "Talk to Swensen the Navigator in his house south-west of the longhall.", SWENSEN_ID, SWENSEN)
    :addDialogStep("Yes")
  self.enterMaze = LocStep:new(self, "Go down the ladder in Swensen's house.", id.Loc.VT_MAZELADDERTOPENTRANCE, SWENSEN_LADDER)
  self.returnToSwensen = NpcStep:new(self, "Talk to Swensen again for his vote.", SWENSEN_ID, SWENSEN)
  self.takePortal = LocStep
    :new(
      self,
      "Take the highlighted portal in each room (South, West, East, North, South, East, North, it spells SWENSEN). A wrong portal sends you to a random room. Climb the ladder at the end.",
      MAZE_WAY_OUT
    )
    :setMaxDistance(MAZE_ROOM_RANGE)
  -- A dead-end room has only wrong portals and an escape ladder back up to Swensen's house
  self.escapeMaze = LocStep:new(
    self,
    "This room is a dead end. Climb the escape ladder and go back down the ladder in Swensen's house to try again.",
    id.Loc.VT_MAZELADDERESCAPELADDER
  ):setMaxDistance(MAZE_ROOM_RANGE)
  self.takePortal:addSubSteps(self.escapeMaze)
  self.solveMaze =
    ConditionalStep:new(self, self.enterMaze):addStep(self.wayOutNearby, self.takePortal):addStep(self.inMaze, self.escapeMaze)
end

function FremennikTrials:setupThorvaldSteps()
  self.talkToThorvald =
    NpcStep:new(self, "Talk to Thorvald the Warrior in the helmet store north of the longhall.", id.NPC.VIKING_THORVALD, THORVALD)
      :addDialogStep("Yes")
  self.bankGear = NpcStep:new(
    self,
    "Koschei must be fought without weapons or armour. Ask Peer the Seer, south-west of the marketplace, to deposit your items, or bank them.",
    id.NPC.VIKING_PEER,
    PEER
  )
  self.goDownToKoschei = LocStep:new(
    self,
    "Climb down the ladder in the helmet store. Bring food and rings of recoil.",
    { id.Loc.VIKING_WARRIOR_LADDER_GL, id.Loc.VIKING_WARRIOR_LADDER_GL_2 },
    THORVALD_LADDER,
    self.noGear
  )
  self.fightKoschei = NpcStep:new(
    self,
    "Wait for Koschei the Deathless to appear, then defeat him three times. Don't climb the ladder until the fourth form, or the fight restarts.",
    KOSCHEI_IDS,
    nil,
    self.noGear
  )
  self.goDownToKoschei:addSubSteps(self.bankGear)
  self.finishKoschei = NpcStep:new(
    self,
    "Kill Koschei's fourth form for a Fremennik blade, or let him defeat you without losing items.",
    KOSCHEI_IDS,
    nil,
    self.bladeSlot
  )
  self.climbOutOfPit = LocStep:new(self, "Climb the ladder out of the pit.", id.Loc.VIKING_WARRIOR_LADDER_UP, KOSCHEI_PIT_LADDER)
  self.climbDownFromUpstairs = LocStep:new(
    self,
    "Climb down the ladder to the ground floor of the helmet store.",
    id.Loc.VIKING_WARRIOR_LADDER_GL_2,
    THORVALD_UPSTAIRS_LADDER
  )
  -- Where you end up depends on how the fight ends, so these stay under the fight's row
  self.finishKoschei:addSubSteps(self.climbOutOfPit, self.climbDownFromUpstairs)
end

function FremennikTrials:setupPeerSteps()
  self.talkToPeer = NpcStep:new(self, "Talk to Peer the Seer, south-west of the marketplace.", id.NPC.VIKING_PEER, PEER)
    :addDialogStep("Yes")
  self.depositItems = NpcStep:new(
    self,
    "No items are allowed in Peer's house. Ask Peer to deposit everything you're carrying and wearing.",
    id.NPC.VIKING_PEER,
    PEER
  ):addDialogStep("Yes")

  local function riddleDoor(text) return LocStep:new(self, text, id.Loc.VIKING_SEERS_DOOR1, PEER_DOOR):addDialogStep("Solve the riddle") end
  local hint = riddleDoor(
    "Each line of Peer's riddle hides one letter of a four-letter word. Open Peer's western door and enter the word in the lock."
  )
  -- The sidebar row shows this default's text; the riddle explanation is only for puzzle solving turned off
  local answers = ConditionalStep:new(self, riddleDoor("Enter the riddle's answer at Peer's western door."))
  local lockOpen = WidgetRequirement:new("static", id.Component.SEER_COMBOLOCK__SEERA, true, false)
  for _, answer in ipairs(RIDDLE_ANSWERS) do
    local door = riddleDoor(formatStr("Open Peer's western door and enter {} in the lock.", answer.word))
    answers:addStep(VarRequirement:new(answer.var, 1), ConditionalStep:new(self, door):addStep(lockOpen, LockStep:new(self, answer.word)))
  end
  -- The wrapper hands out the sub-steps of whichever branch is active, so both get the deposit
  hint:addSubSteps(self.depositItems)
  answers:addSubSteps(self.depositItems)
  self.solveRiddle = PuzzleWrapperStep:new(self, answers, hint)
  self.enterPeerHouse = riddleDoor("Enter Peer's house through the western door.")
  self.climbPeerLadder = LocStep:new(self, "Climb the ladder in Peer's house.", id.Loc.VIKING_SEER_UP_LADDER, PEER_LADDER)
  self.climbFromMural = LocStep:new(self, "Climb back up the ladder next to the mural.", id.Loc.VIKING_SEER_DOWN_LADDER, PEER_MURAL_LADDER)

  self.studyUnicorn =
    LocStep:new(self, "Study the unicorn's head upstairs for an old red disk.", id.Loc.VIKING_UNIMOUNTEDHEAD, PEER_UPSTAIRS)
  self.studyBull = LocStep:new(self, "Study the bull's head for a wooden disk.", id.Loc.VIKING_BULLMOUNTEDHEAD, PEER_UPSTAIRS)
  self.searchBookcase = LocStep:new(self, "Search the bookcase for a red herring.", id.Loc.VIKING_SEER_BOOKCASE, PEER_UPSTAIRS)
  self.cookHerring = LocStep:new(self, "Use the red herring on the range.", id.Loc.VIKING_SEER_RANGE, PEER_UPSTAIRS, self.redHerring)
    :addIcon(id.Obj.VIKING_RED_HERRING)
  self.paintDisk = DetailedStep:new(self, "Use the sticky red goop on the wooden disk.", nil, self.redGoop, self.woodenDisk)
  -- The mural changes with each disk placed, so match its parent id
  self.useMural = LocStep:parent(
    self,
    "Use both red disks on the abstract mural below the eastern trapdoor for a vase lid.",
    id.Loc.VIKING_SEERS_MURAL,
    PEER_MURAL,
    -- Each disk drops off the list once it's on the mural; the other stays required and highlighted
    self.oldRedDisk:hideConditioned(self.oldDiskPlaced),
    self.redDisk:hideConditioned(self.redDiskPlaced)
  )

  -- Filling the vase
  -- Another chest upstairs shares the ids, so only the eastern one's tile counts
  self.getJug = LocStep:new(self, "Open and search the eastern chest upstairs for an empty jug.", PEER_CHEST, PEER_JUG_CHEST)
    :addCoords(PEER_JUG_CHEST)
  self.getBucket = LocStep:new(self, "Open and search the south-west cupboard upstairs for an empty bucket.", PEER_CUPBOARD, PEER_UPSTAIRS)
  self.fillJug = LocStep:new(self, "Fill the jug at the tap.", id.Loc.VIKING_SEERS_TAP, PEER_UPSTAIRS, self.emptyJug)
    :addIcon(id.Obj.VIKING_JUG_EMPTY)
  self.pourJug = DetailedStep:new(self, "Use the jug on the bucket.", nil, self.anyJug, self.anyBucket)
  self.emptyBucket = LocStep:new(self, "Empty the full bucket into the drain.", id.Loc.VIKING_SEERS_DRAIN, PEER_UPSTAIRS, self.fullBucket)
    :addIcon(id.Obj.VIKING_BUCKET_5)
  self.measureWater = Step:new(self, "Measure out 4/5ths of a bucket of water with the jug, tap and drain.")
  self.measureWater:addSubSteps(self.fillJug, self.pourJug, self.emptyBucket)
  self.openScalesChest = LocStep:new(
    self,
    "Use the 4/5ths full bucket on the north-western chest for a vase.",
    id.Loc.VIKING_SEER_CHEST_CLOSED_SCALES,
    PEER_UPSTAIRS,
    self.fourFifthsBucket
  ):addIcon(id.Obj.VIKING_BUCKET_4)
  self.fillVase = LocStep:new(self, "Fill the vase at the tap.", id.Loc.VIKING_SEERS_TAP, PEER_UPSTAIRS, self.vase)
    :addIcon(id.Obj.VIKING_AIRTIGHT_VASE)
  self.sealVase = DetailedStep:new(self, "Use the vase lid on the vase of water.", nil, self.vaseLid, self.vaseOfWater)

  self.freezeVase = LocStep:new(
    self,
    "Use the sealed vase on the frozen table in the north-east corner.",
    id.Loc.VIKING_SMALL_TABLE_FROZEN,
    PEER_UPSTAIRS,
    self.sealedVase
  ):addIcon(id.Obj.VIKING_AIRTIGHT_VASE_WITH_LID_WATER)
  self.thawKey = LocStep:new(self, "Use the frozen key on the range.", id.Loc.VIKING_SEER_RANGE, PEER_UPSTAIRS, self.frozenKey)
    :addIcon(id.Obj.VIKING_KEY_IN_ICE)
  self.leavePeerHouse =
    LocStep:new(self, "Leave Peer's house through the exit below the eastern trapdoor.", id.Loc.VIKING_SEERS_DOOR2, nil, self.seersKey)

  -- The mural and the exit are below the eastern trapdoor, out of reach of a highlight from upstairs
  -- The western trapdoor shares the ids, so only look right at the eastern one
  self.trapdoorToMural = LocStep:new(self, "Go down the eastern trapdoor to the mural.", PEER_TRAPDOORS, PEER_TRAPDOOR)
    :setMaxRange(PEER_TRAPDOOR_RANGE)
  self.trapdoorToExit = LocStep:new(self, "Go down the eastern trapdoor to the exit.", PEER_TRAPDOORS, PEER_TRAPDOOR, self.seersKey)
    :setMaxRange(PEER_TRAPDOOR_RANGE)
end

---@return ConditionalStep
function FremennikTrials:buildManni()
  return ConditionalStep:new(self, self.giveBeer)
    :addStep(Logic.NOT(self.manniStarted), self.talkToManni)
    :addStep(self.kegsSwapped, self.beatManni)
    :addStep(Logic.NOT(self.keg), self.takeKeg)
    :addStep(Logic.NOT(self.lowAlcoholKeg), self.buyLowAlcoholKeg)
    :addStep(self.bombPlaced, self.swapKegs)
    :addStep(self.litStrangeObject, self.placeStrangeObject)
    :addStep(self.strangeObject, self.lightStrangeObject)
    :addStep(Logic.NOT(self.beer), self.buyBeer)
end

---@return ConditionalStep
function FremennikTrials:buildOlaf()
  local wool = ConditionalStep:new(self, self.talkToLalli)
    :addStep(self.soupDone, self.getFleece)
    :addStep(self.needsPotato, self.pickPotato)
    :addStep(self.needsOnion, self.pickOnion)
    :addStep(self.needsCabbage, self.pickCabbage)
    :addStep(self.askedForIngredients, self.makeStoneSoup)
    :addStep(self.gotRock, self.offerPetRock)
    :addStep(self.heardTrick, self.getPetRock)

  return ConditionalStep:new(self, wool)
    :addStep(Logic.NOT(self.olafStarted), self.talkToOlaf)
    :addStep(self.enchantedLyre, ConditionalStep:new(self, self.goBackstage):addStep(self.onStage, self.perform))
    :addStep(self.strungLyre, self.enchantLyre)
    :addStep(Logic.AND(self.unstrungLyre, self.wool), self.stringLyre)
    :addStep(self.fleece, self.spinFleece)
    :addStep(Logic.AND(Logic.NOT(self.anyLyre), self.branch), self.craftLyre)
    :addStep(Logic.NOT(self.anyLyre), self.chopBranch)
end

---@return ConditionalStep
function FremennikTrials:buildSigli()
  return ConditionalStep:new(self, self.findDraugen)
    :addStep(Logic.NOT(self.sigliStarted), self.talkToSigli)
    :addStep(self.draugenKilled, self.returnToSigli)
    :addStep(self.draugenNearby, self.killDraugen)
    :addStep(self.butterflyNearby, self.goToButterfly)
end

---Hand-ins come first: only one trade item is carried at a time, and it shows where you are in the chain.
---@return ConditionalStep
function FremennikTrials:buildSigmund()
  local trade = ConditionalStep:new(self, self.buyNote):addStep(Logic.NOT(self.sigmundStarted), self.askSteps[1])
  for i in ipairs(TRADE_CHAIN) do
    trade:addStep(self.tradeItems[i], self.giveSteps[i])
  end
  trade:addStep(self.hadFlower, self.giveSteps[1])
  for i in ipairs(TRADE_CHAIN) do
    trade:addStep(Logic.NOT(self.asked[i]), self.askSteps[i])
  end
  return trade
end

---@return ConditionalStep
function FremennikTrials:buildThorvald()
  -- The vote lands as the fourth form dies, while the player is still in the pit. A defeat before
  -- that restarts the fight.
  return ConditionalStep:new(self, self.goDownToKoschei)
    :addStep(Logic.AND(self.upstairsAtThorvald, self.thorvaldDone), self.climbDownFromUpstairs)
    :addStep(self.thorvaldDone, self.climbOutOfPit)
    :addStep(Logic.NOT(self.thorvaldStarted), self.talkToThorvald)
    :addStep(Logic.AND(self.koscheiThirdKilled, self.fightingKoschei), self.finishKoschei)
    :addStep(self.fightingKoschei, self.fightKoschei)
    :addStep(self.needsToBankGear, self.bankGear)
end

---@return ConditionalStep
function FremennikTrials:buildPeer()
  local lid = ConditionalStep:new(self, self.studyUnicorn)
    :addStep(Logic.AND(self.readyForMural, self.upstairsAtPeer), self.trapdoorToMural)
    :addStep(self.readyForMural, self.useMural)
    :addStep(Logic.AND(self.redGoop, self.woodenDisk), self.paintDisk)
    :addStep(self.redHerring, self.cookHerring)
    :addStep(Logic.NOT(self.hasOldDisk), self.studyUnicorn)
    :addStep(Logic.NOT(Logic.OR(self.woodenDisk, self.hasRedDisk)), self.studyBull)
    :addStep(Logic.NOT(Logic.OR(self.redGoop, self.hasRedDisk)), self.searchBookcase)

  local water = ConditionalStep:new(self, self.pourJug)
    :addStep(self.fourFifthsBucket, self.openScalesChest)
    :addStep(Logic.NOT(self.anyJug), self.getJug)
    :addStep(Logic.NOT(self.anyBucket), self.getBucket)
    :addStep(self.fullBucket, self.emptyBucket)
    :addStep(self.emptyJug, self.fillJug)

  return ConditionalStep:new(self, water)
    :addStep(Logic.NOT(self.peerStarted), self.talkToPeer)
    :addStep(self.needsToDeposit, self.depositItems)
    :addStep(Logic.NOT(self.riddleSolved), self.solveRiddle)
    :addStep(Logic.NOT(self.inPeerHouse), self.enterPeerHouse)
    :addStep(self.onPeerGroundFloor, self.climbPeerLadder)
    :addStep(Logic.AND(self.seersKey, self.upstairsAtPeer), self.trapdoorToExit)
    :addStep(Logic.AND(self.belowTrapdoor, Logic.NOT(self.seersKey), Logic.NOT(self.muralPending)), self.climbFromMural)
    :addStep(self.seersKey, self.leavePeerHouse)
    :addStep(self.frozenKey, self.thawKey)
    :addStep(self.sealedVase, self.freezeVase)
    :addStep(Logic.NOT(self.hasLidOrSealedVase), lid)
    :addStep(self.vaseOfWater, self.sealVase)
    :addStep(self.vase, self.fillVase)
end

function FremennikTrials:setupSteps()
  -- Starting out
  self.talkToBrundt = NpcStep:new(self, "Talk to Brundt the Chieftain in the Rellekka longhall.", id.NPC.VIKING_BRUNDT, BRUNDT)
    :addDialogStep("Talk about something else", "Do you have any quests?", "Accept Quest", "I want to become a Fremennik!")

  self:setupManniSteps()
  self:setupOlafSteps()
  self:setupSigliSteps()
  self:setupSigmundSteps()
  self:setupSwensenSteps()
  self:setupThorvaldSteps()
  self:setupPeerSteps()

  -- Finishing up
  self.finishQuest =
    NpcStep:new(self, "Talk to Brundt in the longhall to finish the quest.", id.NPC.VIKING_BRUNDT, BRUNDT, self.finishingSlots)

  local manni, olaf, sigli, sigmund = self:buildManni(), self:buildOlaf(), self:buildSigli(), self:buildSigmund()
  local swensen = ConditionalStep:new(self, self.solveMaze)
    :addStep(Logic.NOT(self.swensenStarted), self.talkToSwensen)
    :addStep(self.mazeFinished, self.returnToSwensen)
  local thorvald, peer = self:buildThorvald(), self:buildPeer()

  -- Trials already started come first, led by the Merchant's Trial: its chain runs through everyone
  -- else, and no other trial can be started while it runs. The other trials tracked by vars and items
  -- go before the ones only recognised by dialogue.
  self.trials = ConditionalStep
    :new(self, self.finishQuest)
    :addStep(self.sigmundInProgress, sigmund)
    :addStep(self.manniInProgress, manni)
    :addStep(self.olafInProgress, olaf)
    :addStep(self.thorvaldInProgress, thorvald)
    :addStep(self.sigliInProgress, sigli)
    :addStep(self.swensenInProgress, swensen)
    :addStep(self.peerInProgress, peer)
    -- Otherwise the trials can be done in any order, this follows the guide's
    :addStep(Logic.NOT(self.manniDone), manni)
    :addStep(Logic.NOT(self.olafDone), olaf)
    :addStep(Logic.NOT(self.sigliDone), sigli)
    :addStep(Logic.NOT(self.sigmundDone), sigmund)
    :addStep(Logic.NOT(self.swensenDone), swensen)
    :addStep(Logic.NOT(self.thorvaldDone), thorvald)
    :addStep(Logic.NOT(self.peerDone), peer)
end

---@return table<integer, Step>
function FremennikTrials:loadSteps()
  ---@type table<integer, Step>
  local steps = { [0] = self.talkToBrundt }
  for stage = STARTED_STAGE, LAST_TRIALS_STAGE do
    steps[stage] = self.trials
  end
  return steps
end

---@return Section[]
function FremennikTrials:getSections()
  return {
    Section:new("Starting out", { self.talkToBrundt }),
    Section:new("Manni the Reveller", {
      self.talkToManni,
      self.takeKeg,
      self.buyLowAlcoholKeg,
      self.giveBeer,
      self.lightStrangeObject,
      self.placeStrangeObject,
      self.swapKegs,
      self.beatManni,
    }, { self.manniCoins, self.beer }),
    Section:new("Olaf the Bard", {
      self.talkToOlaf,
      self.chopBranch,
      self.craftLyre,
      self.talkToLalli,
      self.getPetRock,
      self.offerPetRock,
      self.makeStoneSoup,
      self.getFleece,
      self.spinFleece,
      self.stringLyre,
      self.enchantLyre,
      self.perform,
    }, { self.rawFish, self.potato, self.onion, self.cabbage }),
    Section:new("Sigli the Huntsman", { self.talkToSigli, self.findDraugen, self.returnToSigli }, {}, { self.combatGear }),
    Section:new("Sigmund the Merchant", { self.askSteps[1], self.askAround, self.buyNote, self.tradeBack }, { self.noteCoins }),
    Section:new("Swensen the Navigator", { self.talkToSwensen, self.enterMaze, self.takePortal, self.returnToSwensen }),
    Section:new(
      "Thorvald the Warrior",
      { self.talkToThorvald, self.goDownToKoschei, self.fightKoschei, self.finishKoschei },
      { self.bladeSlot },
      { self.recoil, self.koscheiFood }
    ),
    Section:new("Peer the Seer", {
      self.talkToPeer,
      self.solveRiddle,
      self.enterPeerHouse,
      self.climbPeerLadder,
      self.studyUnicorn,
      self.studyBull,
      self.searchBookcase,
      self.cookHerring,
      self.paintDisk,
      self.trapdoorToMural,
      self.useMural,
      self.climbFromMural,
      self.getJug,
      self.getBucket,
      self.measureWater,
      self.openScalesChest,
      self.fillVase,
      self.sealVase,
      self.freezeVase,
      self.thawKey,
      self.trapdoorToExit,
      self.leavePeerHouse,
    }),
    Section:new("Finishing up", { self.finishQuest }),
  }
end

---@return Reward[]
function FremennikTrials:getRewards()
  return {
    Reward:questPoints(3),
    Reward:experience(SkillType.AGILITY, 2812.4, true),
    Reward:experience(SkillType.ATTACK, 2812.4, true),
    Reward:experience(SkillType.HITPOINTS, 2812.4, true),
    Reward:experience(SkillType.CRAFTING, 2812.4, true),
    Reward:experience(SkillType.DEFENCE, 2812.4, true),
    Reward:experience(SkillType.FISHING, 2812.4, true),
    Reward:experience(SkillType.FLETCHING, 2812.4, true),
    Reward:experience(SkillType.STRENGTH, 2812.4, true),
    Reward:experience(SkillType.THIEVING, 2812.4, true),
    Reward:experience(SkillType.WOODCUTTING, 2812.4, true),
    Reward:new("A Fremennik name"),
    Reward:new("Access to Miscellania and Etceteria, and to the facilities in Rellekka"),
    Reward:new("Free travel to Waterbirth Island"),
    Reward:new("Making enchanted lyres that teleport to the gates of Rellekka"),
    Reward:item("Fremennik blade, if Koschei's fourth form is defeated", 1, id.Obj.VIKING_SWORD),
    Reward:new("Wearing Berserker, Warrior, Farseer and Archer helms"),
    Reward:new("Wearing Spined, Skeletal and Rock-shell armour"),
    Reward:new("Seeing The Epic of Bukalla performance in the Rellekka longhall"),
    Reward:new("Claiming a new pet rock from Askeladden"),
    Reward:new("Bardur trades sharks for Fremennik blades, helms and shields"),
  }
end

return FremennikTrials
