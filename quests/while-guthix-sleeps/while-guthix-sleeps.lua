--[[
Reset:

!setvar TSD 0
!setvar TSD2 0
!setvar TSD3 0
!setvar MAH5_MAIN 0
!setvar LUCIEN2_MAIN_VAR 0
!setvar LUCIEN2_SECOND_VAR 0
!setvar LUCIEN2_THIRD_VAR 0
!setvar LUCIEN2_FOURTH_VAR 0
!setvar LUCIEN2_FIFTH_VAR 0
!setvar LUCIEN2_SIXTH_VAR 0
!setvar MAH5_AKRISAE_VIS 0

items:
!give airrune 37
!give earthrune 5
!give firerune 5
!give waterrune 5
!give mindrune 5
!give cosmicrune 5
!give astralrune
!give lawrune
!give deathrune
!give bullseye_lantern_lens
!give owen1_skull
!give stafforb
!give tog_sapphire_lantern_lit
!give druid_pouch 2

skills:
!skillsetlevel magic 75
!skillsetlevel herblore 65
!skillsetlevel farming 65
!skillsetlevel defence 40
!skillsetlevel thieving 60
!skillsetlevel hunter 55
!skillsetlevel agility 25
!skillsetlevel summoning 23
!skillsetlevel attack 65
!skillsetlevel strength 65

quests:
!setvar phoenixgang 7
!setvar squire 7
!setvar crestquest 11
!setvar surokquest 150
!setvar zemo_main 250
!setvar zanaris 6
!setvar viking 10
!setvar lunar_quest_main 190
!setvar dream_prog 28
!setvar junglepotion 13
!setvar zombiequeen 17
!setvar ikov 80
!setvar dragonquest 10
!setvar heroquest 15
!setvar legendsquest 75
!setvar grandtree 160
!setvar eyeglo_quest 60
!setvar treequest 9
!setvar waterfall_quest 10
!setvar pog_main 200
!setvar tog_juna_bowl 2
!setvar rd_main 2
!setvar abyssal_miniquest 4
!setvar wanted_main 11
!setvar surok_quest 150
!setvar dsd_quest 10
!setvar morytania_entry_allowed 1
]]

local CombatEncounter = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local SpellRequirement = require("src/requirements/spell")
local Spells = require("src/data/spells")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local loc_Orbtile = { id = id.Loc.LUC2_BLACK_KNIGHTS_TUNNEL_HIDDEN, loc = wp(1870, 4237) }
local loc_RuneDoor = {
  id = {
    id.Loc.LUC2_MOV_DOOR_RUNE_AIR,
    id.Loc.LUC2_MOV_DOOR_RUNE_WATER,
    id.Loc.LUC2_MOV_DOOR_RUNE_EARTH,
    id.Loc.LUC2_MOV_DOOR_RUNE_MIND,
    id.Loc.LUC2_MOV_DOOR_RUNE_FIRE,
  },
  loc = wp(2098, 4398),
}
local npc_Ariksae = { id = id.NPC.MAH5_AKRISAE_MULTI, loc = wp(2990, 3340) }
local npc_TormentedDemon = {
  id = {
    id.NPC.LUC2_UNDEAD_DEMON_01_MELEE_PRAY_MELEE,
    id.NPC.LUC2_UNDEAD_DEMON_01_MELEE_PRAY_MAGIC,
    id.NPC.LUC2_UNDEAD_DEMON_01_MELEE_PRAY_RANGE,
    id.NPC.LUC2_UNDEAD_DEMON_01_MAGE_PRAY_MELEE,
    id.NPC.LUC2_UNDEAD_DEMON_01_MAGE_PRAY_MAGIC,
    id.NPC.LUC2_UNDEAD_DEMON_01_MAGE_PRAY_RANGE,
    id.NPC.LUC2_UNDEAD_DEMON_01_RANGE_PRAY_MELEE,
    id.NPC.LUC2_UNDEAD_DEMON_01_RANGE_PRAY_MAGIC,
    id.NPC.LUC2_UNDEAD_DEMON_01_RANGE_PRAY_RANGE,
    id.NPC.LUC2_UNDEAD_DEMON_02_MELEE_PRAY_MELEE,
    id.NPC.LUC2_UNDEAD_DEMON_02_MELEE_PRAY_MAGIC,
    id.NPC.LUC2_UNDEAD_DEMON_02_MELEE_PRAY_RANGE,
    id.NPC.LUC2_UNDEAD_DEMON_02_MAGE_PRAY_MELEE,
    id.NPC.LUC2_UNDEAD_DEMON_02_MAGE_PRAY_MAGIC,
    id.NPC.LUC2_UNDEAD_DEMON_02_MAGE_PRAY_RANGE,
    id.NPC.LUC2_UNDEAD_DEMON_02_RANGE_PRAY_MELEE,
    id.NPC.LUC2_UNDEAD_DEMON_02_RANGE_PRAY_MAGIC,
    id.NPC.LUC2_UNDEAD_DEMON_02_RANGE_PRAY_RANGE,
  },
}
local var_AirKeyPlaced = "LUC2_ELEMENTAL_KEY_PLACED_AIR"
local var_Assassin1Status = "LUC2_ASSASSIN_1_DEAD"
local var_Assassin2Status = "LUC2_ASSASSIN_2_DEAD"
local var_BettyCounter = "HANDSAND_COUNTER_MULTI"
local var_EarthKeyPlaced = "LUC2_ELEMENTAL_KEY_PLACED_EARTH"
local var_EliteTrapdoorStatus = "LUC2_DARKSQUALL_BASE_ENTRY"
local var_FamiliarOptions = "LORE_OPTION_OPS_TOGGLE"
local var_FireKeyPlaced = "LUC2_ELEMENTAL_KEY_PLACED_FIRE"
local var_Follower = "FOLLOWER_OBJ"
local var_LaundryStatus = "LUC2_WASHERMAN_GAVE_CLOTHES"
local var_MovarioDarveStatus = "LUC2_MOVARIO_DARVE_VIS"
local var_MovarioTableStatus = "LUC2_MOVARIO_BASE_TABLE"
local var_PitTrapStatus = "LUC2_PIT_TRAP_BROAV"
local var_QuestVar = "LUC2_MAIN_QUEST"
local var_RuneDoorPuzzle = "LUC2_RUNE_DOOR_PUZZLE"
local var_RuneDoorStatus = "LUC2_MOV_BASE_RUNE_DOOR_SOLVED"
local var_SilifStatus = "LUC2_SILIF_VIS"
local var_Spellbook = "ZAROS_SPELLBOOK"
local var_SpyStatus = "LUC2_SPYVIS"
local var_SquallArmourTaken = "LUC2_DARKSQUALL_ELITE_ARMOUR_TAKEN"
local var_WaterKeyPlaced = "LUC2_ELEMENTAL_KEY_PLACED_WATER"
---@type Zone
local zone_AriksaeRoomOne = Zone:new(wp(2979, 3331), wp(2985, 3346))
---@type Zone
local zone_MapBoard = Zone:new(wp(3031, 10088, 1), wp(3033, 10089, 1))

local DolmenPuzzle = require("quests/while-guthix-sleeps/dolmen-puzzle")
local WeightPuzzle = require("quests/while-guthix-sleeps/weight-puzzle")

---@class WhileGuthixSleeps: QuestHelper
---@field reqs table<string, any>
local WhileGuthixSleeps = QuestHelper:new("While Guthix Sleeps", "WHILE_GUTHIX_SLEEPS")

---@return nil
function WhileGuthixSleeps:setupRequirements()
  self.reqs = {
    combatreq_Assassin = CombatEncounter:new("2 assassins", { id.NPC.LUC2_TAVERLEY_ASSASSIN_1, id.NPC.LUC2_TAVERLEY_ASSASSIN_2 }, 42),
    combatreq_BalanceElemental = CombatEncounter:new("Balance elemental", id.NPC.LUC2_EOB_MELEE, 117),
    combatreq_CombatGear = Requirement:new("Combat gear"):setGearPreference("combat"),
    combatreq_EliteBlackKnight = CombatEncounter:new("Minimum 3 elite black knights", id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_NONE, 100),
    combatreq_Food = Requirement:new("Food"):setGearPreference("food"),
    combatreq_Magic = Requirement:new("Magic gear"):setGearPreference("magic"),
    combatreq_Melee = Requirement:new("Melee gear"):setGearPreference("melee"),
    combatreq_Necromancy = Requirement:new("Necromancy gear"):setGearPreference("necromancy"),
    combatreq_Ranged = Requirement:new("Ranged gear"):setGearPreference("ranged"),
    combatreq_TormentedDemons = CombatEncounter:new("2 tormented demons", npc_TormentedDemon.id, 119),
    dialogreq_LucienPrize = DialogRequirement:new("You've discovered my prize at last!", true, false),
    dialogreq_MovarioDiscovery = DialogRequirement:new("My greatest discovery to date!", true, false),
    dialogreq_NPCContactChatActive = DialogRequirement:active(true, false),
    dialogreq_OrbSymbolNoticed = DialogRequirement:message("you notice an orb symbol"),
    dialogreq_TruthSerumOffered = DialogRequirement:message("You offer up the truth serum to the spy.", true, false),
    groundreq_EliteBlackHelm = GroundItemRequirement:new(id.Obj.ELITE_BLACK_FULL_HELM),
    groundreq_EliteBlackPlatebody = GroundItemRequirement:new(id.Obj.ELITE_BLACK_PLATEBODY),
    groundreq_EliteBlackPlatelegs = GroundItemRequirement:new(id.Obj.ELITE_BLACK_PLATELEGS),
    ifacereq_DialogueOpen = WidgetRequirement:new("interface", {
      id.Interface.CHOICE_V2,
      id.Interface.CHAT_V3_CHOICE,
      id.Interface.MODAL_CHOICE,
      id.Interface.CHAT_V2_RIGHT,
      id.Interface.CHAT_V2_LEFT,
    }, true, false),
    ifacereq_FamiliarScreen = WidgetRequirement:new("static", id.Component.TOPLEVEL_V2__LORE_WINDOW, true, false),
    ifacereq_LunarContact = WidgetRequirement:new("interface", id.Interface.QUEST_LUNAR_CONTACT_NPC_SPELL_V2, true, false),
    ifacereq_NPCContactPickerSeen = WidgetRequirement:new("interface", id.Interface.QUEST_LUNAR_CONTACT_NPC_SPELL_V2),
    ifacereq_SlayerMasterDialogue = WidgetTextRequirement:new("static", {
      id.Component.CHAT_V2_LEFT__TITLE_TEXT,
      id.Component.CHAT_V2_RIGHT__TITLE_TEXT,
      id.Component.CHAT_V3__CHAT_RIGHT_NAME_TEXT,
      id.Component.CHAT_V3__CHAT_LEFT_NAME_TEXT,
      id.Component.CHAT_V3_CHOICE__CHAT_RIGHT_NAME_TEXT,
      id.Component.CHAT_V3_OVERLAY__CHAT_RIGHT_NAME_TEXT,
      id.Component.CHAT_V3_OVERLAY__CHAT_LEFT_NAME_TEXT,
    }, { "Mazchna", "Duradel", "Turael" }, true, false),
    ifacereq_SlayerMasterRecruitChoice = WidgetTextRequirement:new(
      "interface",
      { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE, id.Interface.MODAL_CHOICE },
      { "Lucien", "Recruit" },
      true,
      false
    ),
    instancereq_InsideInstance = RegionRequirement:new(),
    invreq_1Slot = FreeInventorySlotRequirement:new(1),
    invreq_2Slots = FreeInventorySlotRequirement:new(2),
    invreq_3Slots = FreeInventorySlotRequirement:new(3),
    invreq_6Slots = FreeInventorySlotRequirement:new(6),
    invreq_8Slots = FreeInventorySlotRequirement:new(8),
    invreq_11Slots = FreeInventorySlotRequirement:new(11),
    objreq_MovariosNotesVolume2 = ItemRequirement:new("Movario's notes (volume 2)", id.Obj.LUC2_RESEARCHNOTES_2),
    objreq_StrangeKeyLoop = ItemRequirement:new("Strange key loop", id.Obj.LUC2_DRAGONKIN_KEY_PART_A),
    objreq_StrangeKeyTeeth = ItemRequirement:new("Strange key teeth", id.Obj.LUC2_DRAGONKIN_KEY_PART_B),
    objreq_Charcoal = ItemRequirement:new("Charcoal", id.Obj.CHARCOAL):setObtainableDuringQuest(),
    objreq_Papyrus = ItemRequirement:new("Papyrus", id.Obj.PAPYRUS):setObtainableDuringQuest(),
    objreq_EliteBlackHelm = ItemRequirement:new("Elite black full helm", id.Obj.ELITE_BLACK_FULL_HELM),
    objreq_EliteBlackPlatebody = ItemRequirement:new("Elite black platebody", id.Obj.ELITE_BLACK_PLATEBODY),
    objreq_EliteBlackPlatelegs = ItemRequirement:new("Elite black platelegs", id.Obj.ELITE_BLACK_PLATELEGS),
    locreq_BedChestOpen = LocRequirement:new("", { id.Loc.LUC2_MOVARIO_BED_CHEST_OPEN, id.Loc.LUC2_MOVARIO_BED_CHEST_OPEN_LOOTED })
      :addCoords({ wp(2067, 4378, 2) }),
    locreq_BedPresent = LocRequirement:new("", id.Loc.LUC2_MOVARIO_BED_CHEST_BED):addCoords({ wp(2067, 4378, 2) }),
    locreq_BettysDoorClosed = LocRequirement:new("", id.Loc.FAI_PORTSARIM_DOOR_CLOSED):addCoords({ wp(3017, 3259) }),
    locreq_BrimhavenCartPresent = LocRequirement:new("", id.Loc.BRIMHAVENCART):addCoords({ wp(2777, 3211) }),
    locreq_CastleDoorThreeClosed = LocRequirement:new("", id.Loc.FAI_FALADOR_POOR_CASTLE_DOOR):addCoords({ wp(2985, 3341) }),
    locreq_EarthBrazierBuried = LocRequirement:new("", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_BURIED_EARTH):addCoords({ wp(2520, 5882) }),
    locreq_ElectricGateClosed = LocRequirement:new("", id.Loc.LUC2_MOV_ELECTRIC_RAIL_GATE_SAFE):addCoords({ wp(2069, 4377) }),
    locreq_FaladorCastleDoorsClosed = LocRequirement:new("", id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORR):addCoords({ wp(2965, 3339) }),
    locreq_FaladorCastleOuterDoorClosed = LocRequirement:new("", id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORR):addCoords({ wp(2981, 3340) }),
    locreq_FaladorDoorClosed = LocRequirement:new("", id.Loc.FAI_FALADOR_POOR_CASTLE_DOOR):addCoords({ wp(2985, 3341) }),
    locreq_FireBrazierBuried = LocRequirement:new("", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_BURIED_FIRE):addCoords({ wp(2536, 5884) }),
    locreq_InjuredFollowerPresent = LocRequirement:new("", id.Loc.LUC2_INJURED_FOLLOWER_OF_ARMADYLL_01):addCoords({ wp(2659, 3501) }),
    locreq_LaundryDoorClosed = LocRequirement:new("", id.Loc.FIGHTARENA_POORDOOR):addCoords({ wp(2570, 3167) }),
    locreq_LibraryDoorClosed = LocRequirement:new("", id.Loc.FAI_VARROCK_CASTLE_DOOR):addCoords({ wp(3210, 3490) }),
    locreq_MechanicalStairsComplete = LocRequirement:new("", id.Loc.LUC2_MOVARIO_MECHANICAL_STAIRS_COMPLETE)
      :addCoords({ wp(2061, 4380, 1) }),
    locreq_MovarioFirstDoorClosed = LocRequirement:new("", id.Loc.LUC2_MOV_DOOR_CLOSED):addCoords({ wp(2034, 4379) }),
    locreq_PaintingBlocked = LocRequirement:new("", id.Loc.LUC2_MOVARIO_BASE_PAINTING):addCoords({ wp(2076, 4382) }),
    locreq_WastePaperBasketPresent = LocRequirement:new("", id.Loc.LUC2_MOV_WASTEPAPERBASKET):addCoords({ wp(2065, 4379, 1) }),
    npcreq_AriksaeFirstRoom = NpcRequirement:new("", npc_Ariksae.id, zone_AriksaeRoomOne),
    npcreq_BalanceElementalPresent = NpcRequirement:new(
      "",
      { id.NPC.LUC2_EOB_MAGIC, id.NPC.LUC2_EOB_MELEE, id.NPC.LUC2_EOB_RANGE, id.NPC.LUC2_EOB_CHAT }
    ),
    npcreq_IdriaJasRoom = NpcRequirement:new("", id.NPC.LUC2_IDRIA_JAS_ROOM),
    npcreq_Lucien = NpcRequirement:new("", id.NPC.LUC2_LUCIEN),
    npcreq_MercenariesPresent = NpcRequirement:new("", { id.NPC.LUC2_LUCIEN_HENCHMAN_MAGE, id.NPC.LUC2_LUCIEN_HENCHMAN_AXE }),
    objreq_AirKey = ItemRequirement:new("Air key", id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_AIR),
    objreq_AirRune = ItemRequirement:new("Air rune", id.Obj.AIRRUNE, 5),
    objreq_BlackCaptainCuirassEquipped = ItemRequirement:new("Black Knight captain's cuirass", id.Obj.OWEN1_CAPTAIN_BLACK_PLATEBODY)
      :equipped(),
    objreq_BlackCaptainGownEquipped = ItemRequirement:new("Black Knight captain's gown", id.Obj.OWEN1_CAPTAIN_BLACK_PLATELEGS):equipped(),
    objreq_BlackCaptainHelmEquipped = ItemRequirement:new("Black Knight captain's helm", id.Obj.OWEN1_CAPTAIN_BLACK_FULL_HELM):equipped(),
    objreq_BlackFullHelmEquipped = ItemRequirement:new("Black full helm", id.Obj.BLACK_FULL_HELM):equipped(),
    objreq_BlackPlatebodyEquipped = ItemRequirement:new("Black platebody", id.Obj.BLACK_PLATEBODY):equipped(),
    objreq_BlackPlatelegsEquipped = ItemRequirement:new("Black platelegs", id.Obj.BLACK_PLATELEGS):equipped(),
    objreq_BroavFollowing = VarRequirement:new(var_Follower, 14533, "==", "VarPlayer", "Broav (following)"),
    objreq_BroavInventory = ItemRequirement:new("Broav", id.Obj.LORE_BROAV):setRightClick(),
    objreq_BronzeMedHelmEquipped = ItemRequirement:new("Bronze med helm", id.Obj.BRONZE_MED_HELM):equipped(),
    objreq_BullseyeLanternLit = ItemRequirement:new("Bullseye lantern", id.Obj.BULLSEYE_LANTERN_LIT),
    objreq_BullseyeLanternUnlit = ItemRequirement:new("Bullseye lantern (unlit)", id.Obj.BULLSEYE_LANTERN_UNLIT),
    objreq_CellKey = ItemRequirement:new("Cell key", id.Obj.LUC2_CELLKEY),
    objreq_Chisel = ItemRequirement:new("Chisel", id.Obj.CHISEL):includeToolBelt("TOOLBELT_CHISEL"),
    objreq_Coinsx20 = ItemRequirement:new("20 coins", id.Obj.COINS, 20):includeMoneyPouch(),
    objreq_Coinsx100 = ItemRequirement:new("100 coins", id.Obj.COINS, 100):includeMoneyPouch(),
    objreq_Coinsx5000 = ItemRequirement:new("5,000 coins", id.Obj.COINS, 5000):includeMoneyPouch(),
    objreq_Coinsx5000InvOnly = ItemRequirement:new("Coins (in inventory)", id.Obj.COINS, 5000):setRightClick():setHighlightInInventory(),
    objreq_DagonHaiHat = ItemRequirement:new("Dagon'hai hat", id.Obj.LUC2_DAGONHAI_HAT),
    objreq_DagonHaiRobeBottom = ItemRequirement:new("Dagon'hai robe bottom", id.Obj.LUC2_DAGONHAI_ROBE_BOTTOM),
    objreq_DagonHaiRobeTop = ItemRequirement:new("Dagon'hai robe top", id.Obj.LUC2_DAGONHAI_ROBE_TOP),
    objreq_DarkSquallPortrait = ItemRequirement:new("Suspect sketch", id.Obj.LUC2_DARKSQUALL_PORTRAIT),
    objreq_DeathRune = ItemRequirement:new("Death rune", id.Obj.DEATHRUNE),
    objreq_DirtyLaundry = ItemRequirement:new("Dirty laundry", id.Obj.LUC2_DIRTYCLOTHES),
    objreq_DruidPouchCharges = ItemRequirement:new("2 druid pouch charges", id.Obj.DRUID_POUCH, 2),
    objreq_EarthKey = ItemRequirement:new("Earth key", id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_EARTH),
    objreq_EarthRune = ItemRequirement:new("Earth rune", id.Obj.EARTHRUNE, 5),
    objreq_EnrichedSnapdragon = ItemRequirement:new("Enriched snapdragon", id.Obj.LUC2_RICH_SNAPDRAGON_HERB),
    objreq_EnrichedSnapdragonSeed = ItemRequirement:new("Enriched snapdragon seed", id.Obj.LUC2_RICH_SNAPDRAGON_SEED),
    objreq_FireKey = ItemRequirement:new("Fire key", id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_FIRE),
    objreq_FireRune = ItemRequirement:new("Fire rune", id.Obj.FIRERUNE, 5),
    objreq_GamesNecklace = ItemRequirement:new("Charged games necklace", {
      id.Obj.NECKLACE_OF_MINIGAMES_CHARGED,
      id.Obj.NECKLACE_OF_MINIGAMES_1,
      id.Obj.NECKLACE_OF_MINIGAMES_2,
      id.Obj.NECKLACE_OF_MINIGAMES_3,
      id.Obj.NECKLACE_OF_MINIGAMES_4,
      id.Obj.NECKLACE_OF_MINIGAMES_5,
      id.Obj.NECKLACE_OF_MINIGAMES_6,
      id.Obj.NECKLACE_OF_MINIGAMES_7,
      id.Obj.NECKLACE_OF_MINIGAMES_8,
    }),
    objreq_Hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER"),
    objreq_Hatchet = ItemRequirement:new("Any hatchet", {
      id.Obj.BRONZE_AXE,
      id.Obj.IRON_AXE,
      id.Obj.STEEL_AXE,
      id.Obj.MITHRIL_AXE,
      id.Obj.ADAMANT_AXE,
      id.Obj.RUNE_AXE,
      id.Obj.BLACK_AXE,
      id.Obj.DRAGON_AXE,
      id.Obj.ANMA_AXE,
      id.Obj.SC_REWARD_VOLATILE_AXE,
      id.Obj.SC_REWARD_AXE,
      id.Obj.BXP_SC_REWARD_VOLATILE_AXE,
      id.Obj.BXP_SC_REWARD_AXE,
      id.Obj.CRYSTAL_AXE,
      id.Obj.DRAGON_AXE_AUGMENTED,
      id.Obj.DRAGON_AXE_AUGMENTED_UNCHARGED,
      id.Obj.CRYSTAL_AXE_AUGMENTED,
      id.Obj.CRYSTAL_AXE_AUGMENTED_UNCHARGED,
      id.Obj.DRAGON_AXE_AUGMENTED_NONCOMBAT,
      id.Obj.DRAGON_AXE_AUGMENTED_UNCHARGED_NONCOMBAT,
      id.Obj.CRYSTAL_AXE_AUGMENTED_NONCOMBAT,
      id.Obj.CRYSTAL_AXE_AUGMENTED_UNCHARGED_NONCOMBAT,
      id.Obj.IMCANDO_AXE,
      id.Obj.IMCANDO_AXE_AUGMENTED,
      id.Obj.IMCANDO_AXE_AUGMENTED_NONCOMBAT,
      id.Obj.IMCANDO_AXE_AUGMENTED_UNCHARGED,
      id.Obj.IMCANDO_AXE_AUGMENTED_UNCHARGED_NONCOMBAT,
      id.Obj.ORIKALKUM_AXE,
      id.Obj.NECRONIUM_AXE,
      id.Obj.BANE_AXE,
      id.Obj.ELDER_RUNE_AXE,
      id.Obj.PRIMAL_AXE,
      id.Obj.EARTH_SONG_AXE,
      id.Obj.EARTH_SONG_AXE_AUGMENTED,
      id.Obj.EARTH_SONG_AXE_AUGMENTED_UNCHARGED,
      id.Obj.LIFE_DEATH_AXE,
      id.Obj.LIFE_DEATH_AXE_AUGMENTED,
      id.Obj.LIFE_DEATH_AXE_AUGMENTED_UNCHARGED,
    }):includeToolBelt("TOOLBELT_HATCHET"),
    objreq_IronChainbodyEquipped = ItemRequirement:new("Iron chainbody", id.Obj.IRON_CHAINBODY):equipped(),
    objreq_Knife = ItemRequirement:new("Knife", id.Obj.KNIFE):includeToolBelt("TOOLBELT_KNIFE"),
    objreq_LanternLens = ItemRequirement:new("Lantern lens", id.Obj.BULLSEYE_LANTERN_LENS),
    objreq_LawRune = ItemRequirement:new("Law rune", id.Obj.LAWRUNE),
    objreq_Lobster = ItemRequirement:new("Lobster", id.Obj.LOBSTER),
    objreq_Logs = ItemRequirement:new("Logs", {
      id.Obj.LOGS,
      id.Obj.MAGIC_LOGS,
      id.Obj.YEW_LOGS,
      id.Obj.MAPLE_LOGS,
      id.Obj.WILLOW_LOGS,
      id.Obj.OAK_LOGS,
      id.Obj.ACHEY_TREE_LOGS,
      id.Obj.MAHOGANY_LOGS,
      id.Obj.TEAK_LOGS,
      id.Obj.EUCALYPTUS_LOGS,
      id.Obj.ELDER_LOGS,
    }):setObtainableDuringQuest(),
    objreq_MindRune = ItemRequirement:new("Mind rune", id.Obj.MINDRUNE, 5),
    objreq_MortMyreFungus = ItemRequirement:new("Mort myre fungus", id.Obj.MORTMYREMUSHROOM),
    objreq_MovariosNotesVolume1 = ItemRequirement:new("Movario's notes (volume 1)", id.Obj.LUC2_RESEARCHNOTES_1),
    objreq_Ouroboros = ItemRequirement:new("Ouroboros pouch (can be on toolbelt)", id.Obj.TT2_DRUID_POUCH)
      :includeToolBelt("TOOLBELT_OUROBOROS_POUCH"),
    objreq_PinkDye = ItemRequirement:new("Pink dye", id.Obj.HANDSAND_PINK_DYE),
    objreq_PinkLens = ItemRequirement:new("Rose-tinted lens", id.Obj.HANDSAND_ROSE_LENS),
    objreq_RestorePotion = ItemRequirement:new("Restore potion (3 or 4 dose)", { id.Obj._4DOSESTATRESTORE, id.Obj._3DOSESTATRESTORE }),
    objreq_RingOfCharos = ItemRequirement:new("Ring of Charos", { id.Obj.RING_OF_CHAROS_UNLOCKED, id.Obj.MOB_RING_OF_CHAROS_UNLOCKED }),
    objreq_RubyKey = ItemRequirement:new("Ruby key", id.Obj.LUC2_KEY_RUBY),
    objreq_Sapphire = ItemRequirement:new("Sapphire", id.Obj.SAPPHIRE),
    objreq_SapphireLantern = ItemRequirement:new("Sapphire lantern", id.Obj.TOG_SAPPHIRE_LANTERN_LIT),
    objreq_SapphireLanternUnlit = ItemRequirement:new("Sapphire lantern (unlit)", id.Obj.TOG_SAPPHIRE_LANTERN_UNLIT)
      :setHighlightInInventory(),
    objreq_SeedDibber = ItemRequirement:new("Seed dibber", id.Obj.DIBBER):includeToolBelt("TOOLBELT_DIBBER"),
    objreq_SkullOfRemembrance = ItemRequirement:new("Skull of Remembrance", id.Obj.OWEN1_SKULL):setRightClick(),
    objreq_SnapdragonSeed = ItemRequirement:new("Snapdragon seed", id.Obj.SNAPDRAGON_SEED),
    objreq_Spade = ItemRequirement:new("Spade", id.Obj.SPADE):includeToolBelt("TOOLBELT_SPADE"),
    objreq_StrangeTeleorb = ItemRequirement:new("Strange teleorb", id.Obj.LUC2_LUCIEN_TELEORB),
    objreq_SuperRestore = ItemRequirement:new("Super restore", {
      id.Obj._4DOSE2RESTORE,
      id.Obj._3DOSE2RESTORE,
      id.Obj._2DOSE2RESTORE,
      id.Obj._1DOSE2RESTORE,
      id.Obj.BIGPOT_6DOSE2RESTORE,
      id.Obj.BIGPOT_5DOSE2RESTORE,
      id.Obj.BIGPOT_4DOSE2RESTORE,
      id.Obj.BIGPOT_3DOSE2RESTORE,
      id.Obj.BIGPOT_2DOSE2RESTORE,
      id.Obj.BIGPOT_1DOSE2RESTORE,
    }),
    objreq_SuperTruthSerum = ItemRequirement:new("Super truth serum", id.Obj.LUC2_SUPER_TRUTH_SERUM),
    objreq_Teleorb = ItemRequirement:new("Teleorb", id.Obj.LUC2_COM_TELE_ORB),
    objreq_TruthSerum = ItemRequirement:new("Truth serum", id.Obj.HANDSAND_TRUTHSERUM):setHighlightInInventory(),
    objreq_UnconsciousBroav = ItemRequirement:new("Unconscious broav", id.Obj.LUC2_BROAV_UNCONCIOUS),
    objreq_UncutSapphire = ItemRequirement:new("Uncut sapphire", id.Obj.UNCUT_SAPPHIRE),
    objreq_WastePaperBasket = ItemRequirement:new("Waste-paper basket", id.Obj.LUC2_WASTEPAPERBASKET_INV)
      :setRightClick()
      :setHighlightInInventory(),
    objreq_WaterKey = ItemRequirement:new("Water key", id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_WATER),
    objreq_WaterRune = ItemRequirement:new("Water rune", id.Obj.WATERRUNE, 5),
    skillreq_Agility = SkillRequirement:new(SkillType.AGILITY, 25, false, "25 Agility"),
    skillreq_Defence = SkillRequirement:new(SkillType.DEFENCE, 40, false, "40 Defence"),
    skillreq_Farming = SkillRequirement:new(SkillType.FARMING, 65, false, "65 Farming"),
    skillreq_Herblore = SkillRequirement:new(SkillType.HERBLORE, 65, false, "65 Herblore"),
    skillreq_Hunter = SkillRequirement:new(SkillType.HUNTER, 55, false, "55 Hunter"),
    skillreq_Magic = SkillRequirement:new(SkillType.MAGIC, 75, false, "75 Magic"),
    skillreq_Summoning = SkillRequirement:new(SkillType.SUMMONING, 23, false, "23 Summoning"),
    skillreq_Thieving = SkillRequirement:new(SkillType.THIEVING, 60, false, "60 Thieving"),
    skillreq_WarriorsGuild = Requirement:new("Able to access Warriors' Guild (99 Attack or Strength, or combined level in both of 130)"),
    spellreq_ChargeAirOrb = SpellRequirement:new(Spells.CHARGE_AIR_ORB):hideConditioned(VarRequirement:new(var_EliteTrapdoorStatus, 2)),
    spellreq_ChargeEarthOrb = SpellRequirement:new(Spells.CHARGE_EARTH_ORB):hideConditioned(VarRequirement:new(var_EliteTrapdoorStatus, 2)),
    spellreq_ChargeFireOrb = SpellRequirement:new(Spells.CHARGE_FIRE_ORB):hideConditioned(VarRequirement:new(var_EliteTrapdoorStatus, 2)),
    spellreq_ChargeWaterOrb = SpellRequirement:new(Spells.CHARGE_WATER_ORB):hideConditioned(VarRequirement:new(var_EliteTrapdoorStatus, 2)),
    spellreq_NPCContact = SpellRequirement:new(Spells.NPC_CONTACT),
    spellreq_NPCContactx2 = SpellRequirement:new(Spells.NPC_CONTACT, 2),
    spellreq_NPCContactx3 = SpellRequirement:new(Spells.NPC_CONTACT, 3),
    textreq_Dog = DialogRequirement:new("like the dog you"),
    textreq_Juice = DialogRequirement:new("glass of juice"),
    textreq_LucienDo = DialogRequirement:new("Do you really hope to follow in the footsteps of Zamorak?"),
    textreq_LucienJas = DialogRequirement:new("You can't let Lucien get the Stone of Jas!"),
    textreq_LucienWhat = DialogRequirement:new("What are you going to do with the Stone of Jas?"),
    textreq_LucienWhy = DialogRequirement:new("Why is the Stone of Jas so important to you?"),
    textreq_PurposeJas = DialogRequirement:new("What are you going to do with the Stone of Jas?"),
    textreq_StandJas = DialogRequirement:new("What if someone should stand in your way?"),
    textreq_Torture = DialogRequirement:new("torture tools"),
    textreq_WhatJas = DialogRequirement:new("What is the Stone of Jas?"),
    varreq_AirOrbNotFound = VarRequirement:new("LUC2_ELEMENTAL_ORBS_FOUND_AIR"),
    varreq_AllDruidsReleased = VarRequirement:new("LUC2_SPIRIT_DRUID_DROPPED", 8),
    varreq_BedChestTrapActive = VarRequirement:new("LUC2_BEDCHEST_TRAP_DISABLED"),
    varreq_CellKeyNotTaken = VarRequirement:new("LUC2_DARKSQUALL_KEY_RACK_VIS"),
    varreq_CyrisusNotRecruited = VarRequirement:new("LUC2_CYRISUS_RECRUIT"),
    varreq_DagonRobesNotTaken = VarRequirement:new("LUC2_DAGONHAI_ROBES"),
    varreq_DarkSquallPosterNotVisible = VarRequirement:new("LUC2_DARKSQUALL_POSTER_VIS"),
    varreq_DruidRemainsNotSearched = VarRequirement:new("LUC2_DRUID_REMAINS_SEARCHED"),
    varreq_DuradelNotRecruited = VarRequirement:new("LUC2_DURADEL_RECRUIT"),
    varreq_EarthOrbNotFound = VarRequirement:new("LUC2_ELEMENTAL_ORBS_FOUND_EARTH"),
    varreq_EliteArmourAlreadyObtained = VarRequirement:new("LUC2_ELITE_ARMOUR_GAINED", 3),
    varreq_FireOrbNotFound = VarRequirement:new("LUC2_ELEMENTAL_ORBS_FOUND_FIRE"),
    varreq_GhommalNotRecruited = VarRequirement:new("LUC2_GHOMMAL_RECRUIT"),
    varreq_HarrallakNotRecruited = VarRequirement:new("LUC2_HARRALLAK_RECRUIT"),
    varreq_MazchnaNotRecruited = VarRequirement:new("LUC2_MAZCHNA_RECRUIT"),
    varreq_OnLunarSpellbook = VarRequirement:new(var_Spellbook, 2),
    varreq_RubyBookcaseNotSearched = VarRequirement:new("LUC2_RUBY_BOOKCASE_SEARCHED"),
    varreq_SearchBookcase1 = VarRequirement:new("LUC2_WIRE_FLOOR_SECTION_1", 1),
    varreq_SearchBookcase2 = VarRequirement:new("LUC2_WIRE_FLOOR_SECTION_2", 1),
    varreq_SearchBookcase3 = VarRequirement:new("LUC2_WIRE_FLOOR_SECTION_3", 1),
    varreq_SearchBookcase4 = VarRequirement:new("LUC2_WIRE_FLOOR_SECTION_4", 1),
    varreq_SearchBookcase5 = VarRequirement:new("LUC2_WIRE_FLOOR_SECTION_5", 1),
    varreq_SearchBookcase6 = VarRequirement:new("LUC2_WIRE_FLOOR_SECTION_6", 1),
    varreq_SkullDoorPuzzleActive = VarRequirement:new("LUC2_LUCIEN_SKULL_DOOR", 0, "~="),
    varreq_SloaneNotRecruited = VarRequirement:new("LUC2_SLOANE_RECRUIT"),
    varreq_SnapdragonPatchEmpty = VarRequirement:new("LUC2_SNAPDRAGON_PATCH"),
    varreq_SnapdragonSeedNotGiven = VarRequirement:new("LUC2_SNAPDRAGON_SEED_GIVEN"),
    varreq_SpyCutscene = VarRequirement:new(var_SpyStatus, 2),
    varreq_SpyVisible = VarRequirement:new(var_SpyStatus, 1),
    varreq_SquallSuppliesNotTaken = VarRequirement:new("LUC2_DARKSQUALL_SUPPLIES_VIS"),
    varreq_StairTrapActive = VarRequirement:new("LUC2_STAIR_TRAP_DEAD"),
    varreq_StrangeOrbNotTaken = VarRequirement:new("LUC2_LUCIEN_ORB_OWNED"),
    varreq_TuraelNotRecruited = VarRequirement:new("LUC2_TURAEL_RECRUIT"),
    varreq_WatchedHazelmereDeath = VarRequirement:new("LUC2_MAIN_QUEST", 670, ">="),
    varreq_WaterKeyPlaced = VarRequirement:new(var_WaterKeyPlaced, 1),
    varreq_WaterOrbNotFound = VarRequirement:new("LUC2_ELEMENTAL_ORBS_FOUND_WATER"),
    varreq_WirePuzzleNotSolved = VarRequirement:new("LUC2_WIRE_PUZZLE_PROCESS_MAIN", 6, "<"),
    wornreq_HandsFull = WornRequirement:new("", nil, { "MAINHAND", "OFFHAND" }),
    zonereq_AtMapBoard = ZoneRequirement:new(zone_MapBoard),
    zonereq_BeforeChapelLedge = ZoneRequirement:new(Zone:new(wp(2942, 3817, 1), wp(2944, 3825, 1))),
    zonereq_BeforeHeavyDoor = ZoneRequirement:new({
      Zone:new(wp(2837, 3529, 1), wp(2852, 3552, 1)),
      Zone:new(wp(2853, 3529), wp(2860, 3536)),
    }),
    zonereq_FortressBasement = ZoneRequirement:new(Zone:new(wp(1864, 4232), wp(1870, 4245))),
    zonereq_FortressFirstFloor = ZoneRequirement:new(Zone:new(wp(3002, 3539, 1), wp(3034, 3578, 1))),
    zonereq_FortressGroundFloor = ZoneRequirement:new({
      Zone:new(wp(3003, 3548), wp(3031, 3577)),
      Zone:new(wp(3015, 3539), wp(3031, 3547)),
    }),
    zonereq_FortressSecondFloor = ZoneRequirement:new(Zone:new(wp(3002, 3539, 2), wp(3034, 3578, 2))),
    zonereq_FortressThirdFloor = ZoneRequirement:new(Zone:new(wp(3002, 3539, 3), wp(3036, 3582, 3))),
    zonereq_InAirTunnel = ZoneRequirement:new(Zone:new(wp(2571, 5862), wp(2586, 5882))),
    zonereq_InAreaBeforeBarricade = ZoneRequirement:new({
      Zone:new(wp(3038, 9974, 2), wp(3054, 9999, 2)),
      Zone:new(wp(3047, 9992, 2), wp(3065, 10003, 2)),
      Zone:new(wp(3046, 10000, 2)),
      Zone:new(wp(3050, 10004, 2), wp(3066, 10008, 2)),
      Zone:new(wp(3049, 10004, 2)),
    }),
    zonereq_InBettysDoorway = ZoneRequirement:new(Zone:new(wp(3016, 3259))),
    zonereq_InBettysShop = ZoneRequirement:new(Zone:new(wp(3011, 3256), wp(3016, 3261))),
    zonereq_InEarthTunnel = ZoneRequirement:new(Zone:new(wp(2602, 5857), wp(2617, 5872))),
    zonereq_InElectricStairsRoom = ZoneRequirement:new(Zone:new(wp(2068, 4373), wp(2071, 4376))),
    zonereq_InElementalTunnelArea = ZoneRequirement:new(Zone:new(wp(2571, 5825), wp(2615, 5882))),
    zonereq_InEliteBlackKnightCaves = ZoneRequirement:new({
      Zone:new(wp(3010, 9922, 1), wp(3067, 9999, 1)),
      Zone:new(wp(3009, 9970, 2), wp(3066, 10046, 2)),
    }),
    zonereq_InEliteKnightLowerCaves = ZoneRequirement:new(Zone:new(wp(3010, 9922, 1), wp(3067, 9999, 1))),
    zonereq_InFaladorCastle = ZoneRequirement:new({
      Zone:new(wp(2955, 3329), wp(2960, 3353)),
      Zone:new(wp(2961, 3350), wp(2962, 3353)),
      Zone:new(wp(2963, 3353)),
      Zone:new(wp(2967, 3349), wp(2985, 3353)),
      Zone:new(wp(2977, 3347), wp(2985, 3348)),
      Zone:new(wp(2981, 3344), wp(2987, 3346)),
      Zone:new(wp(2982, 3337), wp(2998, 3343)),
      Zone:new(wp(2995, 3344)),
      Zone:new(wp(2967, 3328), wp(2990, 3336)),
      Zone:new(wp(2981, 3337)),
      Zone:new(wp(2961, 3328), wp(2966, 3329)),
      Zone:new(wp(2961, 3334), wp(2963, 3343)),
      Zone:new(wp(2964, 3337), wp(2964, 3340)),
      Zone:new(wp(2961, 3330)),
    }),
    zonereq_InFaladorCastleFloor1 = ZoneRequirement:new(Zone:new(wp(2956, 3328, 1), wp(2997, 3353, 1))),
    zonereq_InFaladorCastleFloor2 = ZoneRequirement:new(Zone:new(wp(2954, 3328, 2), wp(2995, 3353, 2))),
    zonereq_InFaladorCastleTopFloor = ZoneRequirement:new(Zone:new(wp(2954, 3335, 3), wp(2985, 3353, 3))),
    zonereq_InFaladorHerbPatchArea = ZoneRequirement:new({
      Zone:new(wp(2955, 3327), wp(2991, 3359)),
      Zone:new(wp(2992, 3337), wp(2999, 3345)),
    }),
    zonereq_InFaladorJail = ZoneRequirement:new(Zone:new(wp(2988, 3344), wp(2990, 3346))),
    zonereq_InFaladorRoomBeforeAriksae = ZoneRequirement:new({
      Zone:new(wp(2979, 3331), wp(2983, 3336)),
      Zone:new(wp(2981, 3344), wp(2984, 3346)),
      Zone:new(wp(2981, 3332), wp(2985, 3337)),
      Zone:new(wp(2982, 3332), wp(2985, 3344)),
    }),
    zonereq_InGuthixCavern0Floor = ZoneRequirement:new(Zone:new(wp(2514, 5825), wp(2615, 5910))),
    zonereq_InGuthixCavern2Floor = ZoneRequirement:new(Zone:new(wp(2521, 5829, 2), wp(2533, 5833, 2))),
    zonereq_InGuthixTemple = ZoneRequirement:new(Zone:new(wp(2496, 5701), wp(2621, 5819))),
    zonereq_InGuthixTempleArea = ZoneRequirement:new({
      Zone:new(wp(2498, 5702), wp(2620, 5886)),
      Zone:new(wp(2521, 5830, 1), wp(2532, 5834, 1)),
      Zone:new(wp(2521, 5830, 2), wp(2532, 5834, 2)),
    }),
    zonereq_InIceUpper = ZoneRequirement:new(Zone:new(wp(2942, 3817, 1), wp(2957, 3825, 1))),
    zonereq_InIvysHouseUpstairs = ZoneRequirement:new(Zone:new(wp(2914, 3446, 1), wp(2920, 3451, 1))),
    zonereq_InKhazardBuildingBottomFloor = ZoneRequirement:new({
      Zone:new(wp(2500, 3251), wp(2504, 3259)),
      Zone:new(wp(2505, 3253)),
      Zone:new(wp(2505, 3254), wp(2512, 3259)),
    }),
    zonereq_InKhazardBuildingTopFloor = ZoneRequirement:new(Zone:new(wp(2500, 3251, 1), wp(2506, 3258, 1))),
    zonereq_InLaundryRoom = ZoneRequirement:new({ Zone:new(wp(2569, 3168), wp(2571, 3171)), Zone:new(wp(2563, 3170), wp(2568, 3173)) }),
    zonereq_InLegendsGuildArea = ZoneRequirement:new({
      Zone:new(wp(2726, 3350), wp(2731, 3361)),
      Zone:new(wp(2721, 3362), wp(2736, 3362)),
      Zone:new(wp(2719, 3363), wp(2738, 3382)),
    }),
    zonereq_InLegendsGuildBuilding = ZoneRequirement:new({
      Zone:new(wp(2723, 3373), wp(2725, 3374)),
      Zone:new(wp(2726, 3374), wp(2733, 3374)),
      Zone:new(wp(2723, 3375), wp(2735, 3382)),
    }),
    zonereq_InLowerIce = ZoneRequirement:new(Zone:new(wp(2904, 3780), wp(2942, 3835))),
    zonereq_InLumbridgeCellar = ZoneRequirement:new(Zone:new(wp(3208, 9615), wp(3220, 9625))),
    zonereq_InLumbridgeTunnels = ZoneRequirement:new(Zone:new(wp(3218, 9602), wp(3325, 9658))),
    zonereq_InMcGruborsInstance = ZoneRequirement:new(Zone:new(wp(2640, 3488), wp(2678, 3519))),
    zonereq_InMovariosBaseBottom = ZoneRequirement:new(Zone:new(wp(2057, 4372), wp(2080, 4389))),
    zonereq_InMovariosBaseFirstLevel = ZoneRequirement:new(Zone:new(wp(2003, 4357), wp(2036, 4408))),
    zonereq_InMovariosBaseOffice = ZoneRequirement:new(Zone:new(wp(2060, 4373, 1), wp(2074, 4381, 1))),
    zonereq_InMovariosBaseRuneDoor = ZoneRequirement:new(Zone:new(wp(2097, 4398), wp(2099, 4407))),
    zonereq_InMovariosBedroom = ZoneRequirement:new(Zone:new(wp(2060, 4377, 2), wp(2068, 4382, 2))),
    zonereq_InShiloVillage = ZoneRequirement:new({
      Zone:new(wp(2817, 2965), wp(2879, 3001)),
      Zone:new(wp(2817, 2946), wp(2877, 2964)),
      Zone:new(wp(2817, 2945), wp(2865, 2945)),
    }),
    zonereq_InSilifsCell = ZoneRequirement:new(Zone:new(wp(3044, 10038, 2), wp(3048, 10041, 2))),
    zonereq_InSquallBaseMainRoom = ZoneRequirement:new(Zone:new(wp(3023, 10088, 1), wp(3058, 10106, 1))),
    zonereq_InStoneCircle = ZoneRequirement:new(Zone:new(wp(3052, 10097, 2), wp(3053, 10098, 2))),
    zonereq_InStoneCircleRoom = ZoneRequirement:new(Zone:new(wp(3046, 10090, 2), wp(3059, 10105, 2))),
    zonereq_InSwampCaves = ZoneRequirement:new({ Zone:new(wp(3138, 9554), wp(3259, 9601)), Zone:new(wp(3146, 9541), wp(3211, 9553)) }),
    zonereq_InTearsOfGuthixCavern = ZoneRequirement:new(Zone:new(wp(3209, 9487, 2), wp(3255, 9533, 2))),
    zonereq_InVarrockLibrary = ZoneRequirement:new({ Zone:new(wp(3207, 3490), wp(3214, 3497)), Zone:new(wp(3215, 3495), wp(3217, 3496)) }),
    zonereq_InWarriorGuildBottomFloor = ZoneRequirement:new({
      Zone:new(wp(2838, 3532), wp(2876, 3552)),
      Zone:new(wp(2849, 3530), wp(2859, 3531)),
    }),
    zonereq_InWarriorGuildUpperFloors = ZoneRequirement:new({
      Zone:new(wp(2837, 3529, 1), wp(2877, 3553, 1)),
      Zone:new(wp(2837, 3529, 2), wp(2877, 3553, 2)),
    }),
    zonereq_InWaterTunnel = ZoneRequirement:new(Zone:new(wp(2569, 5824), wp(2604, 5851))),
    zonereq_InWeightsRoom = ZoneRequirement:new(Zone:new(wp(2078, 4380), wp(2080, 4384))),
    zonereq_MovarioBaseLargeRoomEntrance = ZoneRequirement:new(Zone:new(wp(2500, 3251), wp(2505, 3256))),
    zonereq_NearJunaTunnel = ZoneRequirement:new(Zone:new(wp(3218, 9541), wp(3238, 9553))),
    zonereq_NearMovarioFirstDoor = ZoneRequirement:new(Zone:new(wp(2034, 4378), wp(2036, 4380))),
    zonereq_OutsideShiloVillage = ZoneRequirement:new({
      Zone:new(wp(2879, 2942), wp(2912, 2972)),
      Zone:new(wp(2814, 2939), wp(2879, 2943)),
      Zone:new(wp(2878, 2962), wp(2878, 2963)),
      Zone:new(wp(2864, 2944), wp(2868, 2945)),
      Zone:new(wp(2876, 2944), wp(2878, 2946)),
    }),
    zonereq_SouthOfRopeBridge = ZoneRequirement:new(Zone:new(wp(3010, 9922, 1), wp(3067, 9947, 1))),
    zonereq_UpstairsSeersPub = ZoneRequirement:new(Zone:new(wp(2689, 3488, 1), wp(2700, 3498, 1))),
    zonereq_UpstairsWithDuradel = ZoneRequirement:new(Zone:new(wp(2868, 2968, 1), wp(2872, 2983, 1))),
    zonereq_UpstairsWithHazelmere = ZoneRequirement:new(Zone:new(wp(2675, 3086, 1), wp(2678, 3088, 1))),
  }
  self.reqs.invreq_BedChestLoot =
    FreeSlotsRequirement:new({ self.reqs.objreq_MovariosNotesVolume2, self.reqs.objreq_StrangeKeyLoop, self.reqs.objreq_StrangeKeyTeeth })
  self.reqs.invreq_CharcoalAndPapyrus = FreeSlotsRequirement:new({ self.reqs.objreq_Charcoal, self.reqs.objreq_Papyrus })
  self.reqs.invreq_EliteBlackArmour = FreeSlotsRequirement:new({
    self.reqs.objreq_EliteBlackHelm,
    self.reqs.objreq_EliteBlackPlatebody,
    self.reqs.objreq_EliteBlackPlatelegs,
  })
  self.reqs.objreq_AirOrb = ItemRequirement:new("Air orb", id.Obj.AIR_ORB)
    :hideConditioned(Logic.OR(VarRequirement:new(var_AirKeyPlaced, 1), self.reqs.objreq_AirKey))
  self.reqs.objreq_DagonHaiHatEquipped = self.reqs.objreq_DagonHaiHat:copy():equipped()
  self.reqs.objreq_DagonHaiRobeBottomEquipped = self.reqs.objreq_DagonHaiRobeBottom:copy():equipped()
  self.reqs.objreq_DagonHaiRobeTopEquipped = self.reqs.objreq_DagonHaiRobeTop:copy():equipped()
  self.reqs.objreq_EarthOrb = ItemRequirement:new("Earth orb", id.Obj.EARTH_ORB)
    :hideConditioned(Logic.OR(VarRequirement:new(var_EarthKeyPlaced, 1), self.reqs.objreq_EarthKey))
  self.reqs.objreq_EliteBlackHelmEquipped = self.reqs.objreq_EliteBlackHelm:copy():equipped()
  self.reqs.objreq_EliteBlackHelmInvOnly = self.reqs.objreq_EliteBlackHelm:copy():includeWorn(false)
  self.reqs.objreq_EliteBlackPlatebodyEquipped = self.reqs.objreq_EliteBlackPlatebody:copy():equipped()
  self.reqs.objreq_EliteBlackPlatebodyInvOnly = self.reqs.objreq_EliteBlackPlatebody:copy():includeWorn(false)
  self.reqs.objreq_EliteBlackPlatelegsEquipped = self.reqs.objreq_EliteBlackPlatelegs:copy():equipped()
  self.reqs.objreq_EliteBlackPlatelegsInvOnly = self.reqs.objreq_EliteBlackPlatelegs:copy():includeWorn(false)
  self.reqs.objreq_FireOrb = ItemRequirement:new("Fire orb", id.Obj.FIRE_ORB)
    :hideConditioned(Logic.OR(VarRequirement:new(var_FireKeyPlaced, 1), self.reqs.objreq_FireKey))
  self.reqs.objreq_RingOfCharosEquipped = self.reqs.objreq_RingOfCharos:copy():equipped()
  self.reqs.objreq_WaterOrb = ItemRequirement:new("Water orb", id.Obj.WATER_ORB)
    :hideConditioned(Logic.OR(VarRequirement:new(var_WaterKeyPlaced, 1), self.reqs.objreq_WaterKey))
  self.reqs.puzzlereq_DolmenIngredientsNeeded = DolmenPuzzle.needsIngredients(self)
  self.reqs.puzzlereq_DolmensCompleted = DolmenPuzzle.completed()
  self.reqs.varreq_Prayer500 = VarRequirement:new("PRAYER_POINTS", 5000, ">=", "VarPlayer", "At least 500 Prayer points")
    :hideConditioned(self.reqs.objreq_Ouroboros)
  self.reqs.weightreq_NeedsMoreWeights = WeightPuzzle.needsMoreWeights()
  self.reqs.weightreq_StatueBalanced = WeightPuzzle.statueBalanced()
  self.reqs.combatreq_TwoStylesOrNecro = Logic.OR(
    "Necromancy gear or two combat styles",
    self.reqs.combatreq_Necromancy,
    Logic.AND(self.reqs.combatreq_Melee, self.reqs.combatreq_Ranged),
    Logic.AND(self.reqs.combatreq_Melee, self.reqs.combatreq_Magic),
    Logic.AND(self.reqs.combatreq_Ranged, self.reqs.combatreq_Magic)
  ):setDisplayItemId(id.Obj.NECRO_UNDERWORLD_ARMGUARD_T90)
  self.reqs.objreq_BlackArmourEquipped =
    Logic.AND(self.reqs.objreq_BlackFullHelmEquipped, self.reqs.objreq_BlackPlatebodyEquipped, self.reqs.objreq_BlackPlatelegsEquipped)
  self.reqs.objreq_BlackCaptainArmourEquipped = Logic.AND(
    self.reqs.objreq_BlackCaptainHelmEquipped,
    self.reqs.objreq_BlackCaptainCuirassEquipped,
    self.reqs.objreq_BlackCaptainGownEquipped
  )
  self.reqs.objreq_DagonHaiEquipped = Logic.AND(
    "Dagon'hai robe outfit",
    self.reqs.objreq_DagonHaiHatEquipped,
    self.reqs.objreq_DagonHaiRobeTopEquipped,
    self.reqs.objreq_DagonHaiRobeBottomEquipped
  )
  self.reqs.objreq_EliteBlackArmourEquipped = Logic.AND(
    "Elite black armour set",
    self.reqs.objreq_EliteBlackHelmEquipped,
    self.reqs.objreq_EliteBlackPlatebodyEquipped,
    self.reqs.objreq_EliteBlackPlatelegsEquipped
  )
  self.reqs.objreq_FortressDisguiseEquipped = Logic.AND(self.reqs.objreq_BronzeMedHelmEquipped, self.reqs.objreq_IronChainbodyEquipped)
  self.reqs.logicreq_CanEnterFortress = Logic.OR(
    "Ability to enter Black Knights' Fortress",
    self.reqs.objreq_SkullOfRemembrance,
    self.reqs.objreq_FortressDisguiseEquipped,
    self.reqs.objreq_BlackArmourEquipped,
    self.reqs.objreq_DagonHaiEquipped,
    self.reqs.objreq_EliteBlackArmourEquipped,
    self.reqs.objreq_BlackCaptainArmourEquipped
  ):setNote("Any one group of items from the below list, armour must be equipped")
  self.reqs.zonereq_InAriksaeRoom = Logic.AND(self.reqs.zonereq_InFaladorCastle, Logic.NOT(self.reqs.zonereq_InFaladorRoomBeforeAriksae))
  self.reqs.zonereq_InFaladorCastleUpperFloors =
    Logic.OR(self.reqs.zonereq_InFaladorCastleFloor1, self.reqs.zonereq_InFaladorCastleFloor2, self.reqs.zonereq_InFaladorCastleTopFloor)
  self.reqs.logicreq_CanReachAkrisae = Logic.NOT(
    Logic.OR(
      self.reqs.zonereq_InFaladorCastleUpperFloors,
      self.reqs.zonereq_InFaladorJail,
      Logic.AND(Logic.NOT(self.reqs.zonereq_InFaladorCastle), self.reqs.locreq_FaladorCastleOuterDoorClosed),
      Logic.AND(
        self.reqs.zonereq_InFaladorRoomBeforeAriksae,
        self.reqs.locreq_FaladorDoorClosed,
        Logic.NOT(self.reqs.npcreq_AriksaeFirstRoom)
      ),
      Logic.AND(self.reqs.zonereq_InAriksaeRoom, self.reqs.locreq_FaladorDoorClosed, self.reqs.npcreq_AriksaeFirstRoom)
    )
  )
  self.reqs.logicreq_ChargeOrb = Logic.OR(
    "Unpowered orb and runes for any charge orb spell",
    self.reqs.spellreq_ChargeAirOrb,
    self.reqs.spellreq_ChargeWaterOrb,
    self.reqs.spellreq_ChargeEarthOrb,
    self.reqs.spellreq_ChargeFireOrb
  ):setDisplayItemId(id.Obj.STAFFORB)
  self.reqs.logicreq_LogsOrHatchet = Logic.OR("Logs or hatchet", self.reqs.objreq_Hatchet, self.reqs.objreq_Logs)
  self.reqs.logicreq_NeedSquallBase = Logic.AND(
    Logic.OR(Logic.NOT(self.reqs.objreq_StrangeTeleorb), self.reqs.varreq_SpyVisible, self.reqs.varreq_SpyCutscene),
    Logic.NOT(self.reqs.varreq_WatchedHazelmereDeath)
  )
  self.reqs.logicreq_NeedToReobtainSnapdragonSeed =
    Logic.AND(Logic.NOT(self.reqs.objreq_EnrichedSnapdragon), self.reqs.varreq_SnapdragonPatchEmpty)
  self.reqs.logicreq_NeedUpperCavernKeys = Logic.OR(
    Logic.AND(Logic.NOT(self.reqs.objreq_WaterKey), Logic.NOT(self.reqs.varreq_WaterKeyPlaced)),
    Logic.AND(
      self.reqs.objreq_FireKey,
      Logic.NOT(self.reqs.objreq_AirKey),
      Logic.NOT(self.reqs.objreq_EarthKey),
      Logic.NOT(self.reqs.objreq_WaterKey)
    )
  )
  self.reqs.objreq_Broav = Logic.OR(self.reqs.objreq_BroavFollowing, self.reqs.objreq_BroavInventory)
  self.reqs.objreq_BullseyeLanternAny = Logic.OR(self.reqs.objreq_BullseyeLanternUnlit, self.reqs.objreq_BullseyeLanternLit)
  self.reqs.objreq_DoorRunes = Logic.AND(
    "Runes for puzzle door",
    self.reqs.objreq_AirRune,
    self.reqs.objreq_WaterRune,
    self.reqs.objreq_EarthRune,
    self.reqs.objreq_FireRune,
    self.reqs.objreq_MindRune
  ):setNote("Number of runes needed varies depending on ability to get through a puzzle")
  self.reqs.objreq_DoorRunesHintStep = Logic.AND(
    "Runes for puzzle door",
    self.reqs.objreq_AirRune,
    self.reqs.objreq_WaterRune,
    self.reqs.objreq_EarthRune,
    self.reqs.objreq_FireRune,
    self.reqs.objreq_MindRune
  )
  self.reqs.objreq_DruidRequirements = Logic.OR(
    "Items to release druid spirits",
    Logic.AND(self.reqs.varreq_Prayer500, self.reqs.objreq_DruidPouchCharges),
    self.reqs.objreq_Ouroboros
  ):hideConditioned(self.reqs.varreq_AllDruidsReleased)
  self.reqs.objreq_EliteBlackArmour = Logic.AND(
    "Elite black armour set",
    self.reqs.objreq_EliteBlackHelm,
    self.reqs.objreq_EliteBlackPlatebody,
    self.reqs.objreq_EliteBlackPlatelegs
  )
  self.reqs.objreq_EliteBlackArmourInvOnly = Logic.AND(
    "Elite black armour set (in inventory)",
    self.reqs.objreq_EliteBlackHelmInvOnly,
    self.reqs.objreq_EliteBlackPlatebodyInvOnly,
    self.reqs.objreq_EliteBlackPlatelegsInvOnly
  )
  self.reqs.objreq_LanternLensAny = Logic.OR(self.reqs.objreq_LanternLens, self.reqs.objreq_PinkLens)
  self.reqs.objreq_LaundryBribe = Logic.OR(self.reqs.objreq_RingOfCharosEquipped, self.reqs.objreq_Coinsx5000)
    :setDisplayItemId(id.Obj.RING_OF_CHAROS_UNLOCKED)
  self.reqs.objreq_MovariosNotes = Logic.AND(self.reqs.objreq_MovariosNotesVolume1, self.reqs.objreq_MovariosNotesVolume2)
  self.reqs.objreq_ObtainPinkDye = Logic.OR(self.reqs.objreq_PinkDye, self.reqs.objreq_Coinsx100)
  self.reqs.objreq_ObtainSnapdragon = Logic.OR(self.reqs.objreq_SnapdragonSeed, self.reqs.objreq_Coinsx5000)
  self.reqs.objreq_SapphireAny = Logic.OR(self.reqs.objreq_Sapphire, self.reqs.objreq_UncutSapphire)
  self.reqs.zonereq_HasAccessAriksaeRoom = Logic.NOT(
    Logic.OR(
      self.reqs.zonereq_InFaladorCastleUpperFloors,
      self.reqs.zonereq_InFaladorJail,
      Logic.AND(Logic.NOT(self.reqs.zonereq_InFaladorCastle), self.reqs.locreq_FaladorCastleOuterDoorClosed),
      Logic.AND(self.reqs.zonereq_InFaladorRoomBeforeAriksae, self.reqs.locreq_FaladorDoorClosed)
    )
  )
  self.reqs.zonereq_InSquallBase = Logic.OR(
    self.reqs.zonereq_InSquallBaseMainRoom,
    self.reqs.zonereq_InStoneCircleRoom,
    self.reqs.zonereq_InLowerIce,
    self.reqs.zonereq_InIceUpper
  )
  self.reqs.zonereq_InEliteBlackKnightArea = Logic.OR(self.reqs.zonereq_InEliteBlackKnightCaves, self.reqs.zonereq_InSquallBase)
  self.reqs.zonereq_InKhazardBuilding =
    Logic.OR(self.reqs.zonereq_InKhazardBuildingBottomFloor, self.reqs.zonereq_InKhazardBuildingTopFloor)
  self.reqs.zonereq_InMovariosEntrance = Logic.OR(self.reqs.zonereq_InMovariosBaseFirstLevel, self.reqs.zonereq_InMovariosBaseRuneDoor)
  self.reqs.zonereq_InMovariosInterior =
    Logic.OR(self.reqs.zonereq_InMovariosBaseBottom, self.reqs.zonereq_InMovariosBaseOffice, self.reqs.zonereq_InMovariosBedroom)
end

---@return Requirement[]
function WhileGuthixSleeps:getRequiredItems()
  return {
    self.reqs.combatreq_CombatGear,
    self.reqs.logicreq_LogsOrHatchet,
    self.reqs.objreq_Knife,
    self.reqs.objreq_LaundryBribe,
    self.reqs.objreq_DoorRunes,
    self.reqs.objreq_LanternLens,
    self.reqs.objreq_ObtainPinkDye,
    self.reqs.objreq_ObtainSnapdragon,
    self.reqs.objreq_SeedDibber,
    self.reqs.spellreq_NPCContact,
    self.reqs.logicreq_CanEnterFortress,
    self.reqs.combatreq_TwoStylesOrNecro,
    self.reqs.logicreq_ChargeOrb,
    self.reqs.objreq_Chisel,
    self.reqs.objreq_DeathRune,
    self.reqs.objreq_DruidRequirements,
    self.reqs.objreq_LawRune,
    self.reqs.objreq_SapphireLantern,
    self.reqs.objreq_Spade,
    self.reqs.objreq_Hammer,
  }
end

---@return Requirement[]
function WhileGuthixSleeps:getRecommendedItems()
  return {
    self.reqs.objreq_GamesNecklace,
    self.reqs.objreq_SuperRestore,
    self.reqs.spellreq_NPCContactx3,
  }
end

---@return SkillRequirement[]
function WhileGuthixSleeps:getSkillRequirements()
  return {
    self.reqs.skillreq_Agility,
    self.reqs.skillreq_Defence,
    self.reqs.skillreq_Farming,
    self.reqs.skillreq_Herblore,
    self.reqs.skillreq_Hunter,
    self.reqs.skillreq_Magic,
    self.reqs.skillreq_Summoning,
  }
end

---@return Requirement[]
function WhileGuthixSleeps:getGeneralRequirements()
  return {
    self.reqs.skillreq_WarriorsGuild,
  }
end

---@return CombatEncounter[]
function WhileGuthixSleeps:getCombatRequirements()
  return {
    self.reqs.combatreq_Assassin,
    self.reqs.combatreq_BalanceElemental,
    self.reqs.combatreq_EliteBlackKnight,
    self.reqs.combatreq_TormentedDemons,
  }
end

---@return nil
function WhileGuthixSleeps:setupSteps()
  local reqs = self.reqs

  local function fn_fnSearchBookcasePuzzle(locId, position)
    return LocStep:new(self, "Search the bookcase with the faintly glowing wire coming out of it.", locId, position)
  end

  -- Helper Steps --
  self.step_ClimbIvyStairs =
    LocStep:new(self, "Climb the stairs in Ivy's house.", id.Loc.OMGE_TAVERLEY_STAIRS_LOWER, wp(2916, 3446)):setMaxRange(1):addTele()

  self.step_TalkToThaeriskTaverley =
    NpcStep:new(self, "Talk to Thaerisk Cemphier.", id.NPC.LUC2_THAERISK_CEMPHIER_MULTINPC1, wp(2915, 3448, 1))

  self.step_TalkToHuntingExpert = NpcStep:new(self, "Talk to the Hunting expert.", id.NPC.HUNTING_JUNGLE_INFORMATION, wp(2526, 2918))
    :addTele()
    :addDialogStep("A creature to help track down a person.")

  self.step_OpenLaundryDoor =
    LocStep:new(self, "Open the door to the laundry room next to the Fight Arena.", id.Loc.FIGHTARENA_POORDOOR, wp(2570, 3167))
      :setMaxRange(0)

  self.step_GoDownstairsKhazardBuilding = LocStep:new(self, "Go down the ladder.", id.Loc.LUC2_BF_LADDER_DOWN, wp(2503, 3252, 1))
  self.step_TrapdoorTable = LocStep:new(
    self,
    "Search the broken table.",
    { id.Loc.LUC2_BF_TABLE_BROKEN2_OP, id.Loc.LUC2_BF_TABLE_BROKEN2_CLOSED, id.Loc.LUC2_BF_TABLE_BROKEN2_OPEN },
    wp(2502, 3254)
  )

  self.step_OpenElectricGate = LocStep:new(self, "Open the gate to the staircase.", id.Loc.LUC2_MOV_ELECTRIC_RAIL_GATE_SAFE, wp(2069, 4377))
  self.step_SearchBookcase =
    LocStep:new(self, "Search the bookcase on the western wall.", id.Loc.LUC2_MOV_BOOKCASE_RUBY_STAIRS_LOCK, wp(2060, 4378, 1))

  self.step_LeaveMovariosBedroom = LocStep:new(self, "Climb-down the stairs.", id.Loc.LUC2_MOV_SPIRAL_STAIRS_TOP_SMALL, wp(2061, 4380, 2))
  self.step_CrossPaintingWall =
    LocStep:new(self, "Cross-over the broken wall.", id.Loc.LUC2_MOVARIO_BASE_PAINTING_WALL_CLICK, wp(2077, 4382))

  self.step_LeaveMcGruborsInstance = DetailedStep:new(self, "Leave the instance.", wp(2669, 3515))
  self.step_TalkToAkrisaeFalador = NpcStep:new(self, "Talk to Akrisae.", id.NPC.MAH5_AKRISAE_MULTI, wp(2990, 3340))
  self.step_OpenFaladorDoor = LocStep:new(self, "Open the door.", id.Loc.FAI_FALADOR_POOR_CASTLE_DOOR, wp(2985, 3341)):setMaxRange(1)

  self.step_OpenPrisonDoor = LocStep:new(self, "Open the prison cell door.", id.Loc.LUC2_PRISON_DOOR_LOCKED, wp(2988, 3343))
  self.step_ClimbDownFaladorStaircase =
    LocStep:new(self, "Climb-down the staircase.", id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP, wp(2958, 3338, 3))

  self.step_OpenFaladorCastleOuterDoors = LocStep:new(
    self,
    "Open the door to Falador Castle.",
    { id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORR, id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORL },
    wp(2981, 3340)
  )
    :setMaxRange(1)
    :allowMultipleHighlights()

  self.step_EnterAkrisaeRoomFalador = ConditionalStep:new(self, self.step_OpenFaladorDoor)
    :addStep(reqs.zonereq_InFaladorJail, self.step_OpenPrisonDoor)
    :addStep(reqs.zonereq_InFaladorCastleUpperFloors, self.step_ClimbDownFaladorStaircase)
    :addStep(
      Logic.AND(Logic.NOT(reqs.zonereq_InFaladorCastle), reqs.locreq_FaladorCastleOuterDoorClosed),
      self.step_OpenFaladorCastleOuterDoors
    )

  self.step_PlantSeedInPatch = LocStep:new(
    self,
    "Plant the enriched snapdragon seed in the patch at the top of Falador Castle.",
    id.Loc.LUC2_RICH_SNAPDRAGON_PATCH_WEEDED,
    wp(2961, 3338, 3)
  )
    :addRequirements(reqs.objreq_SeedDibber)
    :addIcon(id.Obj.LUC2_RICH_SNAPDRAGON_SEED)

  self.step_ClimbFaladorSpiralStairs = LocStep:new(
    self,
    "Climb the staircase.",
    { id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRS, id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRS_RESIZE207 },
    wp(2954, 3338)
  )

  self.step_GoToFalador = DetailedStep:new(self, "Go to the top floor on the west side of Falador Castle.", wp(2960, 3339)):addTele()

  self.step_OpenFaladorCastleOuterDoorsWest = LocStep:new(
    self,
    "Open the door to Falador Castle.",
    { id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORR, id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORL },
    wp(2965, 3339)
  )
    :setMaxRange(1)
    :allowMultipleHighlights()

  self.step_GoToFaladorHerbPatch = ConditionalStep:new(self, self.step_ClimbFaladorSpiralStairs)
    :addStep(Logic.NOR(reqs.zonereq_InFaladorHerbPatchArea, reqs.zonereq_InFaladorCastleUpperFloors), self.step_GoToFalador)
    :addStep(
      Logic.AND(
        Logic.NOT(reqs.zonereq_InFaladorCastle),
        reqs.locreq_FaladorCastleDoorsClosed,
        Logic.NOT(reqs.zonereq_InFaladorCastleUpperFloors)
      ),
      self.step_OpenFaladorCastleOuterDoorsWest
    )

  self.step_PlantSeed = ConditionalStep:new(self, self.step_PlantSeedInPatch)
    :addStep(Logic.NOT(reqs.zonereq_InFaladorCastleTopFloor), self.step_GoToFaladorHerbPatch)
    :addRequirements(reqs.objreq_EnrichedSnapdragonSeed)

  self.step_PickUpSeed = LocStep
    :new(self, "Take the seed from the counter in Betty's shop.", id.Loc.LUC2_ENRICHED_SEED_COUNTER, wp(3013, 3258))
    :addTele()
    :addRequirements(reqs.invreq_1Slot)

  self.step_UseLensOnSeed = LocStep:new(self, "Use the rose-tinted lens on the counter.", id.Loc.LUC2_SEED_COUNTER, wp(3013, 3258))
    :addRequirements(reqs.objreq_PinkLens)
    :addIcon(id.Obj.HANDSAND_ROSE_LENS)

  self.step_TalkToThaeriskFalador =
    NpcStep:new(self, "Talk to Thaerisk in Falador Castle.", id.NPC.LUC2_THAERISK_CEMPHIER_MULTINPC2, wp(2989, 3342))

  self.step_TalkToThaeriskFaladorBuySeed = self.step_TalkToThaeriskFalador
    :copy()
    :setText("Buy a snapdragon seed from Thaerisk in Falador Castle.")
    :addDialogStep("Could you help me get a snapdragon seed?", "Yes.")
    :addRequirements({ reqs.objreq_Coinsx100, reqs.invreq_1Slot })

  self.step_TalkToThaeriskFaladorTeleport = self.step_TalkToThaeriskFalador
    :copy()
    :setText("Talk to Thaerisk in Falador Castle to be teleported to Port Sarim.")
    :addDialogStep("Can you teleport me to Port Sarim, please?")

  self.step_ObtainSeedAndLens = Step
    :new(self, "Obtain a lantern lens and a snapdragon seed.<br><br>Thaerisk will not provide another seed.")
    :addRequirements({ reqs.objreq_SnapdragonSeed, reqs.objreq_LanternLensAny })

  self.step_OpenBettyDoor =
    LocStep:new(self, "Open the door to Betty's Magic shop in Port Sarim.", id.Loc.FAI_PORTSARIM_DOOR_CLOSED, wp(3017, 3259))
      :setMaxRange(0)
      :addTele()

  self.step_TalkToBetty =
    NpcStep:new(self, "Talk to Betty in Port Sarim.", id.NPC.BETTY, wp(3012, 3259))
      :addTele()
      :addDialogStep("Talk to Betty about While Guthix Sleeps.", "Yes, please can I have a standard truth serum?", "Yes, please!")

  self.step_TalkToBettyGiveSeed = self.step_TalkToBetty:copy():addRequirements(reqs.objreq_SnapdragonSeed)

  self.step_TalkToBettyGetSerum = self.step_TalkToBetty:copy():addRequirements(reqs.invreq_1Slot)

  self.step_TalkToBettyPinkDye = self.step_TalkToBetty:copy():addRequirements({ reqs.objreq_Coinsx20, reqs.invreq_1Slot })

  self.step_MakePinkLens =
    Step:new(self, "Use the pink dye on the lantern lens.")
      :addRequirements({ reqs.objreq_PinkDye:copy():setHighlightInInventory(), reqs.objreq_LanternLens:copy():setHighlightInInventory() })

  self.step_StandDoorway = DetailedStep:new(self, "Stand in the doorway of the shop.", wp(3016, 3259)):addTileMarkers(wp(3016, 3259, 0))

  self.step_EnrichSeed = ConditionalStep:new(self, self.step_UseLensOnSeed)
    :addStep(
      Logic.AND(Logic.NOT(reqs.objreq_SnapdragonSeed), reqs.varreq_SnapdragonSeedNotGiven, VarRequirement:new(var_BettyCounter, 2, "~=")),
      self.step_TalkToThaeriskFaladorBuySeed
    )
    :addStep(reqs.zonereq_InFaladorCastle, self.step_TalkToThaeriskFaladorTeleport)
    :addStep(
      Logic.OR(
        Logic.AND(Logic.NOT(reqs.objreq_SnapdragonSeed), VarRequirement:new(var_BettyCounter, 2, "~=")),
        Logic.NOT(reqs.objreq_LanternLensAny)
      ),
      self.step_ObtainSeedAndLens
    )
    :addStep(Logic.AND(reqs.locreq_BettysDoorClosed, Logic.NOT(reqs.zonereq_InBettysShop)), self.step_OpenBettyDoor)
    :addStep(VarRequirement:new(var_BettyCounter, 2, "~="), self.step_TalkToBettyGiveSeed)
    :addStep(Logic.NOT(reqs.objreq_TruthSerum), self.step_TalkToBettyGetSerum)
    :addStep(Logic.NOR(reqs.objreq_PinkDye, reqs.objreq_PinkLens), self.step_TalkToBettyPinkDye)
    :addStep(Logic.NOT(reqs.objreq_PinkLens), self.step_MakePinkLens)
    :addStep(reqs.locreq_BettysDoorClosed, self.step_OpenBettyDoor)
    :addStep(Logic.NOT(reqs.zonereq_InBettysDoorway), self.step_StandDoorway)

  self.step_ObtainEnrichedSeed = ConditionalStep:new(self, self.step_PickUpSeed)
    :addStep(VarRequirement:new(var_BettyCounter, 3, "~="), self.step_EnrichSeed)
    :addStep(Logic.AND(Logic.NOT(reqs.zonereq_InBettysShop), reqs.locreq_BettysDoorClosed), self.step_OpenBettyDoor)

  self.step_PlantSnapdragon =
    ConditionalStep:new(self, self.step_PlantSeed, "Obtain an enriched snapdragon seed and plant it on the top of Falador Castle.")
      :addStep(Logic.NOT(reqs.objreq_EnrichedSnapdragonSeed), self.step_ObtainEnrichedSeed)

  self.step_CastNPCContactRecruitment = Step:new(self, "Cast the NPC Contact spell."):addRequirements(reqs.spellreq_NPCContact)

  self.step_TalkToIdriaFalador = NpcStep:new(self, "Talk to Idria.", id.NPC.LUC2_IDRIA_MULTINPC2, wp(2990, 3341))
  self.step_SwitchToLunar = LocStep
    :new(
      self,
      "Switch to Lunar spells at the astral altar by right-clicking it and selecting pray.<br><br>Alternatively, you can do this in War's Retreat if you have the option unlocked.",
      id.Loc.ASTRAL_ALTAR,
      wp(2157, 3863)
    )
    :setRightClick()
    :addTele()

  self.step_DescendEliteTrapdoor = LocStep:new(self, "Climb-down the trapdoor.", id.Loc.LUC2_BLACK_KNIGHTS_TUNNEL_REVEALED, wp(1870, 4237))
  self.step_WaitForSurokTeleport = Step:new(self, "Go through the conversation to be teleported back to the fortress.")
  self.step_EnterBlackKnightsFortressPorticullis = LocStep
    :new(
      self,
      "Open the portcullis at the entrance of the Black Knights' Fortress near Edgeville.<br><br>Ensure you bring all required items for this section.",
      id.Loc.OWEN1_BKF_2013_LVL0_PORTCULLIS,
      wp(3022, 3538)
    )
    :addTele()
    :addRequirements(reqs.logicreq_CanEnterFortress)

  self.step_SkullTeleport = Step
    :new(
      self,
      "Right-click the Skull of Remembrance and teleport to the Black Knights' Fortress.<br><br>Ensure you bring all required items for this section."
    )
    :addRequirements(reqs.objreq_SkullOfRemembrance:copy():setHighlightInInventory())
    :addDialogStep("Yes.")

  self.step_EnterBlackKnightsFortress = ConditionalStep:new(self, self.step_EnterBlackKnightsFortressPorticullis)
    :addStep(reqs.objreq_SkullOfRemembrance, self.step_SkullTeleport)

  self.step_FortressFloorThreeToTwo =
    LocStep:new(self, "Climb down the staircase.", id.Loc.OWEN1_BKF_2013_LVL3_LADDER_DOWN, wp(3031, 3577, 3))

  self.step_FortressFloorTwoToOne =
    LocStep:new(self, "Climb down the south-eastern staircase.", id.Loc.OWEN1_BKF_2013_LVL2_TOWER_DOWN, wp(3030, 3535, 2))

  self.step_FortressFloorOneToZero =
    LocStep:new(self, "Climb down the north-western staircase.", id.Loc.OWEN1_BKF_2013_LVL1_TOWER_DOWN, wp(2998, 3576, 1))

  self.step_FortressLadder =
    LocStep:new(self, "Climb down the ladder in the south-west corner.", id.Loc.KR_BKF_BASEMENT_LADDERTOP, wp(3010, 3535))

  self.step_NavigateFortress = ConditionalStep:new(self, self.step_EnterBlackKnightsFortress)
    :addStep(reqs.zonereq_FortressThirdFloor, self.step_FortressFloorThreeToTwo)
    :addStep(reqs.zonereq_FortressSecondFloor, self.step_FortressFloorTwoToOne)
    :addStep(reqs.zonereq_FortressFirstFloor, self.step_FortressFloorOneToZero)
    :addStep(reqs.zonereq_FortressGroundFloor, self.step_FortressLadder)

  self.step_SearchTile = LocStep:new(
    self,
    "Right-click and search the tile in the basement that has a different pattern.",
    id.Loc.LUC2_BLACK_KNIGHTS_TUNNEL_HIDDEN,
    wp(1870, 4237)
  ):setRightClick()

  self.step_ChargeTileAny = LocStep:new(
    self,
    "Bring an unpowered orb and the runes for any Charge Orb spell. Use the standard spellbook and cast the spell on the tile.",
    loc_Orbtile.id,
    loc_Orbtile.loc
  ):addRequirements(reqs.logicreq_ChargeOrb)

  self.step_ChargeTileAir = LocStep:new(self, "Cast the charge air orb spell on the tile.", loc_Orbtile.id, loc_Orbtile.loc)
    :addRequirements(reqs.spellreq_ChargeAirOrb)
    :addIcon(id.Obj.MAGICTRAINING_ENCHAN_SHAPEORB)

  self.step_ChargeTileWater = LocStep:new(self, "Cast the charge water orb spell on the tile.", loc_Orbtile.id, loc_Orbtile.loc)
    :addRequirements(reqs.spellreq_ChargeWaterOrb)
    :addIcon({ sprite = id.Sprite.BLUE_OVER })

  self.step_ChargeTileEarth = LocStep:new(self, "Cast the charge earth orb spell on the tile.", loc_Orbtile.id, loc_Orbtile.loc)
    :addRequirements(reqs.spellreq_ChargeEarthOrb)
    :addIcon({ sprite = id.Sprite.GREEN_OVER })

  self.step_ChargeTileFire = LocStep:new(self, "Cast the charge fire orb spell on the tile.", loc_Orbtile.id, loc_Orbtile.loc)
    :addRequirements(reqs.spellreq_ChargeFireOrb)
    :addIcon({ sprite = id.Sprite.RED_OVER })

  self.step_CastChargeOrb = ConditionalStep:new(self, self.step_ChargeTileAny)
    :addStep(reqs.spellreq_ChargeAirOrb, self.step_ChargeTileAir)
    :addStep(reqs.spellreq_ChargeWaterOrb, self.step_ChargeTileWater)
    :addStep(reqs.spellreq_ChargeEarthOrb, self.step_ChargeTileEarth)
    :addStep(reqs.spellreq_ChargeFireOrb, self.step_ChargeTileFire)

  self.step_EnterEliteRoom =
    ConditionalStep
      :new(self, self.step_DescendEliteTrapdoor, "Enter the Black Knights' Fortress and descend into the elite black knights area.")
      :addStep(VarRequirement:new(var_QuestVar, 620), self.step_WaitForSurokTeleport)
      :addStep(Logic.NOT(reqs.zonereq_FortressBasement), self.step_NavigateFortress)
      :addStep(Logic.AND(Logic.NOT(reqs.dialogreq_OrbSymbolNoticed), VarRequirement:new(var_EliteTrapdoorStatus)), self.step_SearchTile)
      :addStep(VarRequirement:new(var_EliteTrapdoorStatus), self.step_CastChargeOrb)

  self.step_KillEliteBlackKnights = NpcStep
    :new(
      self,
      "Kill one elite black knight at a time and pick up each drop until you have an elite black full helm, platebody, and platelegs.<br><br>Do not kill 2 knights at the same time since you will only get 1 piece of armour and lose the 100% chance of getting all 3 armour pieces on your first 3 kills.",
      {
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_NONE,
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_MELEE,
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_RANGE,
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_MAGIC,
      }
    )
    :setAllowMultipleHighlights(false)
    :addRequirements({ reqs.invreq_EliteBlackArmour, reqs.objreq_EliteBlackArmour, reqs.combatreq_TwoStylesOrNecro })

  self.step_TalkToSilif =
    NpcStep
      :new(self, "Talk to Silif to give him the other elite black armour set.", id.NPC.LUC2_SILIF_DARKSQUALL_CELL_MULTI, wp(3045, 10039, 2))
      :addDialogStep("Do you have a plan?")
      :addRequirements(reqs.objreq_EliteBlackArmourInvOnly)

  self.step_EnterBlackDoor = LocStep:new(
    self,
    "Open the solid black door at the northern end of the cave.",
    id.Loc.LUC2_DARKSQUALL_BASE_MAIN_DOOR_ACTIVE,
    wp(3016, 10047, 2)
  )

  self.step_LeaveBlackDoor =
    LocStep:new(self, "Open the solid black door to leave the room.", id.Loc.LUC2_DARKSQUALL_BASE_MAIN_DOOR_EXIT_ACTIVE, wp(3025, 10089, 1))

  self.step_OpenSilifCellDoor = LocStep:new(self, "Open Silif's cell door.", id.Loc.LUC2_DARKSQUALL_CELL_DOOR_CLOSED, wp(3044, 10039, 2))
  self.step_EquipDagonRobes =
    Step:new(self, "Equip the Dagon'hai robes.<br><br>If you lost them you will need to reobtain another set from elsewhere.")
      :addRequirements({
        reqs.objreq_DagonHaiHat:copy():setHighlightInInventory(),
        reqs.objreq_DagonHaiRobeTop:copy():setHighlightInInventory(),
        reqs.objreq_DagonHaiRobeBottom:copy():setHighlightInInventory(),
      })

  local guard_ReachAkrisae = ConditionalStep:gated(self, Logic.NOT(reqs.logicreq_CanReachAkrisae), self.step_EnterAkrisaeRoomFalador)
  self.step_TalkToAkrisaeAfterDeaths = guard_ReachAkrisae(
    self.step_TalkToAkrisaeFalador:copy():setText("Talk to Akrisae in Falador Castle."):addTele(),
    "Talk to Akrisae in Falador Castle."
  )

  self.step_WalkEastOnChurch = DetailedStep:new(self, "Walk east on the roof to activate a cutscene.", wp(2957, 3822, 1))
    :addTileMarkers(wp(2957, 3822, 1))

  self.step_TalkToAkrisaeAboutLuciensBase = guard_ReachAkrisae(
    self.step_TalkToAkrisaeFalador:copy():setText("Talk to Akrisae in Faldor Castle about reaching Lucien's base."):addTele(),
    "Talk to Akrisae in Faldor Castle about reaching Lucien's base."
  )

  self.step_OpenPrisonDoorDagonHai = self.step_OpenPrisonDoor
    :copy()
    :setText("Open the prison cell door in Falador Castle.")
    :addRequirements({ reqs.objreq_StrangeTeleorb, reqs.objreq_DeathRune, reqs.objreq_LawRune, reqs.objreq_DagonHaiEquipped })

  self.step_ClimbUpWall = LocStep:new(self, "Climb-up the wall to east.", id.Loc.LUC2_DWT_WALL_CLIMB, wp(3045, 9973, 1))
  self.step_JumpRopeBridge =
    LocStep:new(self, "Jump over the rope bridge to the north side of the cave.", id.Loc.LUC2_DK_CATA_BRIDGE_JUMP, wp(3025, 9950, 1))
      :setMaxRange(1)

  self.step_CrossEliteKnightCaves = ConditionalStep:new(self, self.step_ClimbUpWall)
    :addStep(reqs.zonereq_SouthOfRopeBridge, self.step_JumpRopeBridge)

  self.step_ClimbSquallLadder =
    LocStep:new(self, "Climb the ladder in the north-east of the room.", id.Loc.LUC2_DARKSQUALL_LADDER, wp(3054, 10103, 1))
      :addRequirements({ reqs.objreq_DeathRune, reqs.objreq_LawRune, reqs.objreq_StrangeTeleorb })

  self.step_StandStoneCircle = DetailedStep:new(self, "Stand in the middle of the stone circle on the floor.", wp(3052, 10098, 2))
    :addHighlightZones(Zone:new(wp(3052, 10097, 2), wp(3053, 10098, 2)))
    :addRequirements({ reqs.objreq_DeathRune, reqs.objreq_LawRune, reqs.objreq_StrangeTeleorb })

  self.step_ActivateTeleorb = Step:new(self, "Right-click the strange teleorb and activate it."):addRequirements({
    reqs.objreq_DeathRune,
    reqs.objreq_LawRune,
    reqs.objreq_StrangeTeleorb:copy():setHighlightInInventory():setRightClick(),
  })

  self.step_ClimbIceWall = LocStep:new(self, "Climb-up the ice wall to the north-east.", id.Loc.LUC2_OUTPOST_WALL_CLIMABLE, wp(2942, 3822))
  self.step_JumpToChapelLedge = LocStep:new(self, "Jump-to the ledge of the church.", id.Loc.LUC2_CHURCH_ROOF, wp(2947, 3822, 1))
  self.step_GoToWatchHazelmereDie = ConditionalStep:new(self, self.step_WalkEastOnChurch)
    :addStep(Logic.AND(Logic.NOT(reqs.logicreq_NeedSquallBase), reqs.zonereq_InSquallBaseMainRoom), self.step_LeaveBlackDoor)
    :addStep(
      Logic.AND(
        Logic.NOT(reqs.logicreq_NeedSquallBase),
        Logic.OR(VarRequirement:new(var_QuestVar, 620, "<"), reqs.zonereq_InEliteBlackKnightArea)
      ),
      self.step_TalkToAkrisaeAboutLuciensBase
    )
    :addStep(Logic.AND(Logic.NOT(reqs.logicreq_NeedSquallBase), Logic.NOT(reqs.objreq_DagonHaiEquipped)), self.step_EquipDagonRobes)
    :addStep(Logic.NOR(reqs.logicreq_NeedSquallBase, reqs.zonereq_InFaladorJail), self.step_OpenPrisonDoorDagonHai)
    :addStep(Logic.NOR(reqs.zonereq_InEliteBlackKnightArea, reqs.zonereq_InLowerIce, reqs.zonereq_InIceUpper), self.step_EnterEliteRoom)
    :addStep(reqs.zonereq_InEliteKnightLowerCaves, self.step_CrossEliteKnightCaves)
    :addStep(Logic.NOR(reqs.zonereq_InSquallBase, reqs.zonereq_InLowerIce, reqs.zonereq_InIceUpper), self.step_EnterBlackDoor)
    :addStep(reqs.zonereq_InSquallBaseMainRoom, self.step_ClimbSquallLadder)
    :addStep(Logic.AND(Logic.NOT(reqs.zonereq_InStoneCircle), reqs.zonereq_InStoneCircleRoom), self.step_StandStoneCircle)
    :addStep(reqs.zonereq_InStoneCircle, self.step_ActivateTeleorb)
    :addStep(reqs.zonereq_InLowerIce, self.step_ClimbIceWall)
    :addStep(reqs.zonereq_BeforeChapelLedge, self.step_JumpToChapelLedge)

  self.step_JumpToSnowRock =
    LocStep:new(self, "Jump to the snow rock west of the chapel to escape the knights.", id.Loc.LUC2_SNOW_ROCK_TOP_JUMP, wp(2943, 3822, 1))

  self.step_WildernessCutscene = ConditionalStep:new(
    self,
    self.step_TalkToAkrisaeAfterDeaths,
    "Trap Surok in the jail and then enter the Wilderness and watch Lucien raise his army."
  )
    :addStep(Logic.NOT(reqs.varreq_WatchedHazelmereDeath), self.step_GoToWatchHazelmereDie)
    :addStep(Logic.AND(reqs.zonereq_InIceUpper, Logic.NOT(reqs.zonereq_BeforeChapelLedge)), self.step_JumpToSnowRock)

  self.step_ClimbUpBottomWall = LocStep:new(self, "Climb-up the wall.", id.Loc.LUC2_GT_TEMPLE_WALL_CLIMB1, wp(2529, 5834))
  self.step_ClimbUpMiddleWall = LocStep:new(self, "Climb-up the wall.", id.Loc.LUC2_GT_TEMPLE_WALL_CLIMB2, wp(2530, 5832, 1))
  self.step_SearchStone = LocStep
    :new(
      self,
      "Prepare for the Balance Elemental (level 117) and two tormented demons.<br><br>When ready, enter the tunnel and search the mysterious stone on the raised platform.",
      { id.Loc.LUC2_STONE_OF_JAS_ENERGY_NONAME, id.Loc.LUC2_STONE_OF_JAS_NONAME },
      wp(2602, 5726)
    )
    :addDialogStep("Yes, I need to investigate this, even if it kills me!")
    :addRequirements(reqs.combatreq_TwoStylesOrNecro)
    :addRecommended(reqs.combatreq_Food, reqs.objreq_SuperRestore)

  -- Remaining steps --
  -- Stage 0 Steps
  self.step_TalkToRadimus = NpcStep
    :new(self, "Talk to Radimus Erkle.", { id.NPC.RADIMUS_ERKLE, id.NPC.RADIMUS_ERKLE_MULTI_2 }, wp(2725, 3376))
    :addDialogStep("Yes, I'm interested, where do I report?", "Accept Quest")

  self.step_OpenLegendsGuildGate = LocStep:new(
    self,
    "Open the gate to the Legends' Guild.<br><br>Fairy ring BLR is outside.",
    { id.Loc.LEGENDSGUILDGATER, id.Loc.LEGENDSGUILDGATEL },
    wp(2729, 3349)
  )
    :allowMultipleHighlights()
    :addTele()

  self.step_OpenLegendsGuildDoor =
    LocStep:new(self, "Open the Legends' Guild door.", { id.Loc.LEGENDSGUILDDOORR, id.Loc.LEGENDSGUILDDOORL }, wp(2729, 3373))
      :allowMultipleHighlights()

  self.step_Stage0_StartQuest =
    ConditionalStep:new(self, self.step_TalkToRadimus, "Go to the Legends' Guild north-east of Ardougne and speak to Radimus Erkle.")
      :addStep(Logic.NOT(reqs.zonereq_InLegendsGuildArea), self.step_OpenLegendsGuildGate)
      :addStep(Logic.AND(reqs.zonereq_InLegendsGuildArea, Logic.NOT(reqs.zonereq_InLegendsGuildBuilding)), self.step_OpenLegendsGuildDoor)

  -- Stage 10, 15, 20, 30 Steps
  self.step_TalkToReldo = NpcStep:new(self, "Talk to Reldo in Varrock Palace library.", id.NPC.RELDO, wp(3209, 3496))
    :addTele()
    :addDialogStep("Talk to Reldo.", "Talk about Lucien and Movario.", "Where does Movario live?")
    :addDialogStepWithExclusion(
      "Okay, thanks.",
      WidgetTextRequirement:new(
        "interface",
        { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
        { "Where does Movario live?" },
        true,
        false
      )
    )

  self.step_TalkToIvy = NpcStep:new(self, "Talk to Ivy Sophista in Taverley.", id.NPC.LUC2_IVY_SOPHISTA, wp(2917, 3448))
    :addTele()
    :addDialogStep("Ask about 'While Guthix Sleeps'.", "Our friend in common places great faith in totems.")

  self.step_TalkToThaeriskTaverleyPreAssassins = self.step_TalkToThaeriskTaverley
    :copy()
    :setText("Talk to Thaerisk Cemphier.<br><br>2 assassins will spawn in the middle of the conversation.")
    :addRequirements(reqs.combatreq_CombatGear)

  self.step_KillAssassins = NpcStep:new(self, "Kill the 2 assassins.", { id.NPC.LUC2_TAVERLEY_ASSASSIN_1, id.NPC.LUC2_TAVERLEY_ASSASSIN_2 })
    :addRequirements(reqs.combatreq_CombatGear)

  self.step_TalkToThaeriskTaverleyPostAssassins = self.step_TalkToThaeriskTaverley
    :copy()
    :addDialogStep("Previous Questions", "I know about the 'Fist of Guthix'.", "What do you need me to do?")
    :addDialogStepWithExclusion(
      "What efforts are you making against Lucien?",
      WidgetTextRequirement:new(
        "interface",
        { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
        { "What are our options?" },
        true,
        false
      )
    )
    :addDialogStepWithExclusion(
      "What are our options?",
      WidgetTextRequirement:new(
        "interface",
        { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE },
        { "What do you need me to do?" },
        true,
        false
      )
    )

  self.step_OpenLibraryDoor =
    LocStep:new(self, "Open the door to the Varrock Palace library.", id.Loc.FAI_VARROCK_CASTLE_DOOR, wp(3210, 3490)):setMaxRange(1)

  self.step_IvyAndThaeriskAndReldo = ConditionalStep
    :new(self, self.step_TalkToReldo, "Learn about Lucien and his plans from Thaerisk and Reldo.")
    :addStep(VarRequirement:new(var_QuestVar, 10), self.step_TalkToIvy)
    :addStep(
      Logic.AND(
        Logic.NOT(reqs.zonereq_InIvysHouseUpstairs),
        Logic.OR(VarRequirement:new(var_Assassin1Status), VarRequirement:new(var_Assassin2Status), VarRequirement:new(var_QuestVar, 20))
      ),
      self.step_ClimbIvyStairs
    )
    :addStep(
      Logic.AND(
        reqs.zonereq_InIvysHouseUpstairs,
        Logic.OR(VarRequirement:new(var_Assassin1Status), VarRequirement:new(var_Assassin2Status)),
        Logic.NOT(reqs.instancereq_InsideInstance)
      ),
      self.step_TalkToThaeriskTaverleyPreAssassins
    )
    :addStep(Logic.AND(reqs.zonereq_InIvysHouseUpstairs, reqs.instancereq_InsideInstance), self.step_KillAssassins)
    :addStep(VarRequirement:new(var_QuestVar, 20), self.step_TalkToThaeriskTaverleyPostAssassins)
    :addStep(Logic.AND(reqs.locreq_LibraryDoorClosed, Logic.NOT(reqs.zonereq_InVarrockLibrary)), self.step_OpenLibraryDoor)

  -- Stage 40, 50, 60, 70, 80 Steps
  self.step_UseLaundryOnBroav =
    NpcStep:new(self, "Use the dirty laundry on the broav whilst you are both standing in the larger room.", id.NPC.LORE_BROAV)
      :addHighlightZones(Zone:new(wp(2500, 3252, 0), wp(2504, 3256, 0)))
      :addRequirements({ reqs.objreq_DirtyLaundry:copy():setHighlightInInventory(), reqs.objreq_BroavFollowing })
      :addIcon(id.Obj.LUC2_DIRTYCLOTHES)

  self.step_ClimbCrumbledWall = LocStep:new(
    self,
    "Climb-over the crumbled wall in the north-western building on the Khazard Battefield.",
    id.Loc.KHAZZACKLOWWALL,
    wp(2509, 3253)
  ):addRequirements({ reqs.objreq_Broav, reqs.objreq_DirtyLaundry })

  self.step_EnterKhazardBuilding = ConditionalStep:new(self, self.step_ClimbCrumbledWall)
    :addStep(reqs.zonereq_InKhazardBuildingTopFloor, self.step_GoDownstairsKhazardBuilding)

  self.step_StandInLargeRoom = DetailedStep:new(self, "Stand in the larger room.", wp(2502, 3255))
  self.step_DropBroav = Step:new(self, "Drop the broav so it is following you.")
    :addRequirements(reqs.objreq_BroavInventory:copy():setHighlightInInventory())

  self.step_FindMovariosBase = ConditionalStep:new(self, self.step_UseLaundryOnBroav, "Find the hidden entrance to Movario's base.")
    :addStep(Logic.AND(reqs.zonereq_InLaundryRoom, reqs.locreq_LaundryDoorClosed), self.step_OpenLaundryDoor)
    :addStep(Logic.NOT(reqs.zonereq_InKhazardBuilding), self.step_EnterKhazardBuilding)
    :addStep(Logic.NOT(reqs.zonereq_MovarioBaseLargeRoomEntrance), self.step_StandInLargeRoom)
    :addStep(Logic.NOT(VarRequirement:new(var_Follower, 14533)), self.step_DropBroav)

  self.step_TalkToHuntingExpertWithBroav = self.step_TalkToHuntingExpert:copy():addRequirements(reqs.objreq_UnconsciousBroav)

  self.step_DismantleTrap =
    LocStep:new(self, "Dismantle the collapsed trap to receive a broav.", id.Loc.LUC2_PIT_TRAP_BROAV_CAUGHT, wp(2499, 2910))
      :addRequirements(reqs.invreq_1Slot)

  self.step_TalkToHuntingExpertPreBroav = self.step_TalkToHuntingExpert
    :copy()
    :setText("Talk to the Hunting expert in the Feldip Hills near Oo'glog.")
    :addDialogStep("How can I catch a wild broav?")
    :addRequirements(reqs.invreq_1Slot)

  self.step_ObtainFungus = Step:new(self, "Obtain another mort myre fungus from the Mort Myre swamp in Morytania.")
  self.step_ChopTree = LocStep:new(
    self,
    "Chop down a jungle tree for some logs.",
    { id.Loc.MM_BUSH_KHARAZI_JUNGLE_TREE1, id.Loc.MM_BUSH_KHARAZI_JUNGLE_TREE2 },
    wp(2502, 2903)
  )
    :setMaxDistance(10)
    :addTele()
    :addRequirements({ reqs.invreq_1Slot, reqs.objreq_Hatchet })

  self.step_TrapPit = LocStep:new(self, "Set-up the pit trap west of the Hunting expert.", id.Loc.LUC2_PIT_TRAP_INVISIBLE, wp(2499, 2910))
    :addTele()
    :addRequirements({ reqs.objreq_Logs, reqs.objreq_Knife })

  self.step_AddFungusToTrap = LocStep:new(self, "Use your mort myre fungus on the pit trap.", id.Loc.LUC2_PIT_TRAP_SET, wp(2499, 2910))
    :addRequirements(reqs.objreq_MortMyreFungus)
    :addIcon(id.Obj.MORTMYREMUSHROOM)

  self.step_WaitBroav = Step:new(self, "Wait for the broav to be caught in the trap.")
  self.step_TrapBroav = ConditionalStep:new(self, self.step_DismantleTrap)
    :addStep(VarRequirement:new(var_QuestVar, 40), self.step_TalkToHuntingExpertPreBroav)
    :addStep(Logic.AND(Logic.NOT(reqs.objreq_MortMyreFungus), VarRequirement:new(var_PitTrapStatus, 1, "<=")), self.step_ObtainFungus)
    :addStep(Logic.AND(Logic.NOT(reqs.objreq_Logs), VarRequirement:new(var_PitTrapStatus)), self.step_ChopTree)
    :addStep(VarRequirement:new(var_PitTrapStatus), self.step_TrapPit)
    :addStep(VarRequirement:new(var_PitTrapStatus, 1), self.step_AddFungusToTrap)
    :addStep(VarRequirement:new(var_PitTrapStatus, 3, "<="), self.step_WaitBroav)

  self.step_CatchBroav = ConditionalStep:new(self, self.step_TalkToHuntingExpertWithBroav, "Catch a wild broav in the Feldip Hills.")
    :addStep(Logic.NOT(reqs.objreq_UnconsciousBroav), self.step_TrapBroav)

  self.step_UseCoinsLaunderer = NpcStep:new(
    self,
    "Use 5,000 coins on the Khazard launderer in the laundry room next to the Fight Arena south of Ardougne.",
    id.NPC.LUC2_KHAZARDIAN_CIVILIAN_WASHING,
    wp(2564, 3172)
  )
    :addTele()
    :addDialogStep("No, I need information. Do you know someone called Movario?", "Offer five thousand coins for information on Movario.")
    :addRequirements(reqs.objreq_Coinsx5000InvOnly)
    :addIcon(id.Obj.COINS_1000)

  self.step_TalkToLaundererAgain = NpcStep:new(
    self,
    "Talk to the Khazard launderer in the laundry room next to the Fight Arena south of Ardougne.",
    id.NPC.LUC2_KHAZARDIAN_CIVILIAN_WASHING,
    wp(2564, 3172)
  )
    :addTele()
    :addDialogStep("Do you have more dirty clothes belonging to Movario I could have?")

  self.step_EquipRingOfCharos = Step:new(self, "Equip your ring of Charos.")
    :addRequirements(reqs.objreq_RingOfCharos:copy():setHighlightInInventory())

  self.step_TalkToLaunderer = NpcStep:new(
    self,
    "Talk to the Khazard launderer in the laundry room next to the Fight Arena south of Ardougne.",
    id.NPC.LUC2_KHAZARDIAN_CIVILIAN_WASHING,
    wp(2564, 3172)
  )
    :addTele()
    :addDialogStep("Do you know someone called Movario?", "(Charm) Tell me all you know about Movario.")
    :addRequirements(reqs.objreq_RingOfCharosEquipped)

  self.step_WithdrawCoins = Step:new(self, "Withdraw 5,000 coins from your money pouch.<br><br>Alternatively equip a ring of Charos.")
    :addRequirements({ reqs.invreq_1Slot, reqs.objreq_Coinsx5000 })

  self.step_ObtainLaundry = ConditionalStep:new(self, self.step_UseCoinsLaunderer, "Obtain some clothing worn by Movario.")
    :addStep(Logic.AND(reqs.locreq_LaundryDoorClosed, Logic.NOT(reqs.zonereq_InLaundryRoom)), self.step_OpenLaundryDoor)
    :addStep(VarRequirement:new(var_LaundryStatus, 1), self.step_TalkToLaundererAgain)
    :addStep(
      Logic.AND(Logic.NOT(reqs.objreq_RingOfCharosEquipped), reqs.objreq_RingOfCharos, VarRequirement:new(var_LaundryStatus)),
      self.step_EquipRingOfCharos
    )
    :addStep(reqs.objreq_RingOfCharosEquipped, self.step_TalkToLaunderer)
    :addStep(Logic.NOT(reqs.objreq_Coinsx5000InvOnly), self.step_WithdrawCoins)

  self.step_BroavSteps = ConditionalStep:new(self, self.step_FindMovariosBase)
    :addStep(Logic.NOT(reqs.objreq_Broav), self.step_CatchBroav)
    :addStep(Logic.NOT(reqs.objreq_DirtyLaundry), self.step_ObtainLaundry)

  -- Stage 90, 100, 110, 120, 130, 135, 140, 150, 160, 170, 175, 180, 185, 190, 200 Steps
  self.step_TalkToThaeriskTaverleyWithMovarioItems = self.step_TalkToThaeriskTaverley:copy():addDialogStep("What should I do now?")

  self.step_ClimbIvyStairsWithMovarioItems = self.step_ClimbIvyStairs:copy():setText("Go to Taverley and climb the stairs in Ivy's house.")

  self.step_ReturnToThaeriskInTaverley =
    ConditionalStep:new(self, self.step_TalkToThaeriskTaverleyWithMovarioItems, "Return to Thaerisk Cemphier in Taverley.")
      :addStep(Logic.NOT(reqs.zonereq_InIvysHouseUpstairs), self.step_ClimbIvyStairsWithMovarioItems)
      :addRequirements({ reqs.objreq_MovariosNotesVolume1, reqs.objreq_MovariosNotesVolume2 })

  self.step_OpenRuneDoor = LocStep:new(self, "Open the old battered door.", loc_RuneDoor.id, loc_RuneDoor.loc)
  self.step_OpenMovariosBaseFirstDoor = LocStep:new(self, "Open the door.", id.Loc.LUC2_MOV_DOOR_CLOSED, wp(2034, 4379)):setMaxRange(1)

  self.step_ClimbDownStairsToRuneDoor =
    LocStep:new(self, "Climb-down the stairs at the end of the northern corridor.", id.Loc.LUC2_MOV_STEPS_DOWN, wp(2005, 4399))

  self.step_PuzzleRuneDoorHint =
    Step:new(self, "Figure out a way to get through the old battered door.<br><br>If you fail, guards will spawn and start attacking you. ")
      :addRequirements(reqs.objreq_DoorRunesHintStep)

  self.step_DisarmDoorTrap = LocStep:new(
    self,
    "Right-click and search the door to disarm the trap.<br><br>If you fail, guards will spawn and start attacking you.",
    loc_RuneDoor.id,
    loc_RuneDoor.loc
  )
    :setRightClick()
    :addDialogStep("Yes, I'm an awesome thief, I'll disable it easily!")

  self.step_UseFireRuneOnDoor = LocStep:new(
    self,
    "Use a fire rune on the door.<br><br>If you make a mistake, guards will spawn and start attacking you.",
    id.Loc.LUC2_MOV_DOOR_RUNE,
    wp(2098, 4398)
  )
    :addRequirements(reqs.objreq_FireRune:copy():setQuantity(1):setHighlightInInventory())
    :addIcon(id.Obj.FIRERUNE)

  self.step_UseAirRuneOnDoor = LocStep:new(
    self,
    "Use an air rune on the door.<br><br>If you make a mistake, guards will spawn and start attacking you.",
    id.Loc.LUC2_MOV_DOOR_RUNE,
    wp(2098, 4398)
  )
    :addRequirements(reqs.objreq_AirRune:copy():setQuantity(1):setHighlightInInventory())
    :addIcon(id.Obj.AIRRUNE)

  self.step_UseEarthRuneOnDoor = LocStep:new(
    self,
    "Use an earth rune on the door.<br><br>If you make a mistake, guards will spawn and start attacking you.",
    id.Loc.LUC2_MOV_DOOR_RUNE,
    wp(2098, 4398)
  )
    :addRequirements(reqs.objreq_EarthRune:copy():setQuantity(1):setHighlightInInventory())
    :addIcon(id.Obj.EARTHRUNE)

  self.step_UseWaterRuneOnDoor = LocStep:new(
    self,
    "Use a water rune on the door.<br><br>If you make a mistake, guards will spawn and start attacking you.",
    id.Loc.LUC2_MOV_DOOR_RUNE,
    wp(2098, 4398)
  )
    :addRequirements(reqs.objreq_WaterRune:copy():setQuantity(1):setHighlightInInventory())
    :addIcon(id.Obj.WATERRUNE)

  self.step_UseMindRuneOnDoor = LocStep:new(
    self,
    "Use a mind rune on the door.<br><br>If you make a mistake, guards will spawn and start attacking you.",
    id.Loc.LUC2_MOV_DOOR_RUNE,
    wp(2098, 4398)
  )
    :addRequirements(reqs.objreq_MindRune:copy():setQuantity(1):setHighlightInInventory())
    :addIcon(id.Obj.MINDRUNE)

  self.step_PlaceRune = ConditionalStep:new(self, self.step_UseFireRuneOnDoor)
    :addStep(VarRequirement:new(var_RuneDoorPuzzle, 1), self.step_UseAirRuneOnDoor)
    :addStep(VarRequirement:new(var_RuneDoorPuzzle, 2), self.step_UseEarthRuneOnDoor)
    :addStep(VarRequirement:new(var_RuneDoorPuzzle, 3), self.step_UseWaterRuneOnDoor)
    :addStep(VarRequirement:new(var_RuneDoorPuzzle, 4), self.step_UseMindRuneOnDoor)

  self.step_PuzzleRuneDoorSolution = ConditionalStep:new(self, self.step_DisarmDoorTrap)
    :addStep(VarRequirement:new(var_RuneDoorStatus), self.step_PlaceRune)

  self.step_PuzzleRuneDoorContainer = PuzzleWrapperStep:new(self, self.step_PuzzleRuneDoorSolution, self.step_PuzzleRuneDoorHint)
  self.step_PickUpBroav = NpcStep:new(self, "Pick up the broav.", id.NPC.LORE_BROAV)
  self.step_OpenFamiliarOptions = WidgetStep:new(self, "Open your familiar / pet interface.", {
    {
      interfaceId = id.Component.TOPLEVEL_V2_RIBBON__WINDOW_CLICK >> 16,
      staticId = id.Component.TOPLEVEL_V2_RIBBON__WINDOW_CLICK & 0xFFFF,
      categoryId = 0,
      dynamicId = 30,
    },
    {
      interfaceId = id.Component.TOPLEVEL_V2_RIBBON_EXTRA__WINDOW_CLICK >> 16,
      staticId = id.Component.TOPLEVEL_V2_RIBBON_EXTRA__WINDOW_CLICK & 0xFFFF,
      categoryId = 0,
      dynamicId = 30,
    },
  }, "dynamic")

  self.step_ClickDismiss = WidgetStep:new(
    self,
    "Dismiss the broav.<br><br>You can pick it up or release it, you don't need it again.",
    id.Component.LORE_STATS_SIDE__DISMISS_BUTTON
  ):addDialogStep("pet")

  self.step_DismissFamiliar = ConditionalStep:new(self, self.step_PickUpBroav)
    :addStep(Logic.AND(VarRequirement:new(var_FamiliarOptions, 1), Logic.NOT(reqs.ifacereq_FamiliarScreen)), self.step_OpenFamiliarOptions)
    :addStep(Logic.AND(VarRequirement:new(var_FamiliarOptions, 1), reqs.ifacereq_FamiliarScreen), self.step_ClickDismiss)

  self.step_EnterMovariosBaseBottomFloor = ConditionalStep:new(self, self.step_OpenRuneDoor)
    :addStep(Logic.AND(reqs.locreq_MovarioFirstDoorClosed, reqs.zonereq_NearMovarioFirstDoor), self.step_OpenMovariosBaseFirstDoor)
    :addStep(reqs.zonereq_InMovariosBaseFirstLevel, self.step_ClimbDownStairsToRuneDoor)
    :addStep(VarRequirement:new(var_RuneDoorStatus, 1, "<="), self.step_PuzzleRuneDoorContainer)
    :addStep(VarRequirement:new(var_Follower, 14533), self.step_DismissFamiliar)

  self.step_ClimbCrumbledWalltrapdoorOpen = LocStep:new(
    self,
    "Climb-over the crumbled wall in the north-western building on the Khazard Battefield.",
    id.Loc.KHAZZACKLOWWALL,
    wp(2509, 3253)
  )

  self.step_EnterKhazardBuildingTrapdoorOpen = ConditionalStep:new(self, self.step_ClimbCrumbledWalltrapdoorOpen)
    :addStep(reqs.zonereq_InKhazardBuildingTopFloor, self.step_GoDownstairsKhazardBuilding)

  self.step_TrapdoorTableClimb = self.step_TrapdoorTable:copy():setText("Climb-into the trapdoor.")

  self.step_TrapdoorTableOpen = self.step_TrapdoorTable:copy():setText("Open the trapdoor table.")

  self.step_EnterTrapdoor = ConditionalStep:new(self, self.step_TrapdoorTableClimb)
    :addStep(VarRequirement:new(var_MovarioTableStatus, 1), self.step_TrapdoorTable)
    :addStep(VarRequirement:new(var_MovarioTableStatus, 2), self.step_TrapdoorTableOpen)

  self.step_EnterMovariosBase = ConditionalStep
    :new(self, self.step_EnterMovariosBaseBottomFloor, "Go through the tunnels and enter Movario's base.")
    :addStep(Logic.NOR(reqs.zonereq_InKhazardBuilding, reqs.zonereq_InMovariosEntrance), self.step_EnterKhazardBuildingTrapdoorOpen)
    :addStep(Logic.NOT(reqs.zonereq_InMovariosEntrance), self.step_EnterTrapdoor)
    :addRequirements(reqs.combatreq_CombatGear)
    :addRecommended(reqs.combatreq_Food)

  self.step_ClimbSpiralStairsMovario = LocStep:new(self, "Climb-up the spiral staircase.", id.Loc.LUC2_MOV_SPIRAL_STAIRS, wp(2069, 4374))
  self.step_SearchBookcase7Puzzle = fn_fnSearchBookcasePuzzle(id.Loc.LUC2_MOV_BOOKCASE_WIRE_PUZZLE_7, wp(2075, 4385))
  self.step_SearchBookcase1Puzzle = fn_fnSearchBookcasePuzzle(id.Loc.LUC2_MOV_BOOKCASE_WIRE_PUZZLE_1, wp(2069, 4382))
  self.step_SearchBookcase2Puzzle = fn_fnSearchBookcasePuzzle(id.Loc.LUC2_MOV_BOOKCASE_WIRE_PUZZLE_2, wp(2062, 4380))
  self.step_SearchBookcase3Puzzle = fn_fnSearchBookcasePuzzle(id.Loc.LUC2_MOV_BOOKCASE_WIRE_PUZZLE_3, wp(2059, 4374))
  self.step_SearchBookcase4Puzzle = fn_fnSearchBookcasePuzzle(id.Loc.LUC2_MOV_BOOKCASE_WIRE_PUZZLE_4, wp(2057, 4376))
  self.step_SearchBookcase5Puzzle = fn_fnSearchBookcasePuzzle(id.Loc.LUC2_MOV_BOOKCASE_WIRE_PUZZLE_5, wp(2057, 4384))
  self.step_SearchBookcase6Puzzle = fn_fnSearchBookcasePuzzle(id.Loc.LUC2_MOV_BOOKCASE_WIRE_PUZZLE_6, wp(2062, 4388))
  self.step_PuzzleElectricGateSolution = ConditionalStep:new(self, self.step_SearchBookcase7Puzzle)
    :addStep(reqs.varreq_SearchBookcase1, self.step_SearchBookcase1Puzzle)
    :addStep(reqs.varreq_SearchBookcase2, self.step_SearchBookcase2Puzzle)
    :addStep(reqs.varreq_SearchBookcase3, self.step_SearchBookcase3Puzzle)
    :addStep(reqs.varreq_SearchBookcase4, self.step_SearchBookcase4Puzzle)
    :addStep(reqs.varreq_SearchBookcase5, self.step_SearchBookcase5Puzzle)
    :addStep(reqs.varreq_SearchBookcase6, self.step_SearchBookcase6Puzzle)

  self.step_PuzzleElectricGateContainer = PuzzleWrapperStep:new(
    self,
    self.step_PuzzleElectricGateSolution,
    "Figure out a way to turn off the electricity to the gated area containing the spiral staircase."
  )
  self.step_PuzzleElectricGateContainer = ConditionalStep:new(
    self,
    self.step_PuzzleElectricGateContainer,
    "Switch off the electricity to the gated area containing the spiral staircase."
  )

  self.step_DisableStairTrap =
    LocStep:new(self, "Right-click the spiral staircase and search it for traps.", id.Loc.LUC2_MOV_SPIRAL_STAIRS, wp(2069, 4374))
      :setRightClick()

  self.step_ElectricityRoom =
    ConditionalStep
      :new(self, self.step_ClimbSpiralStairsMovario, "Disable the source of the power that is electrifying the gate to the upper level.")
      :addStep(reqs.varreq_WirePuzzleNotSolved, self.step_PuzzleElectricGateContainer)
      :addStep(Logic.AND(Logic.NOT(reqs.zonereq_InElectricStairsRoom), reqs.locreq_ElectricGateClosed), self.step_OpenElectricGate)
      :addStep(reqs.varreq_StairTrapActive, self.step_DisableStairTrap)

  self.step_LootBedChest = LocStep:new(
    self,
    "Search the bed chest.",
    { id.Loc.LUC2_MOVARIO_BED_CHEST_OPEN, id.Loc.LUC2_MOVARIO_BED_CHEST_OPEN_LOOTED },
    wp(2067, 4378, 2)
  )
    :addDialogStep("Yes, I'll attempt it.")
    :addRequirements(reqs.invreq_BedChestLoot)

  self.step_SearchDesk = LocStep:new(self, "Search the desk for Movario's notes (volume 1).", id.Loc.LUC2_MOV_DESK_EMPTY, wp(2066, 4379, 1))
    :addRequirements(reqs.invreq_1Slot)

  self.step_WaitWastePaperBasket = Step:new(self, "Wait for the waste paper basket to respawn.")
  self.step_TakeWastePaperBasket = LocStep:new(self, "Pick-up the waste paper basket.", id.Loc.LUC2_MOV_WASTEPAPERBASKET, wp(2065, 4379, 1))
    :addRequirements(reqs.invreq_1Slot)

  self.step_SearchWastePaperBasket = Step:new(self, "Search the waste-paper basket in your inventory.")
    :addRequirements(reqs.objreq_WastePaperBasket)

  self.step_WastePaperBasket = ConditionalStep:new(self, self.step_WaitWastePaperBasket)
    :addStep(
      Logic.AND(Logic.NOT(reqs.objreq_RubyKey), Logic.NOT(reqs.objreq_WastePaperBasket), reqs.locreq_WastePaperBasketPresent),
      self.step_TakeWastePaperBasket
    )
    :addStep(Logic.AND(Logic.NOT(reqs.objreq_RubyKey), reqs.objreq_WastePaperBasket), self.step_SearchWastePaperBasket)

  self.step_UseRubyKey = self.step_SearchBookcase
    :copy()
    :setText("Use the ruby key on the bookcase on the western wall.")
    :addRequirements(reqs.objreq_RubyKey)
    :addIcon(id.Obj.LUC2_KEY_RUBY)

  self.step_ClimbRubyKeyStairs =
    LocStep:new(self, "Climb-up the stairs.", id.Loc.LUC2_MOVARIO_MECHANICAL_STAIRS_COMPLETE, wp(2061, 4380, 1)):setHeightOffset(100)

  self.step_SearchBed = LocStep:new(self, "Search the bed.", id.Loc.LUC2_MOVARIO_BED_CHEST_BED, wp(2067, 4378, 2))
  self.step_SearchBedChest = LocStep:new(
    self,
    "Right-click the bed chest, search it, and disarm the trap.<br><br>This may take multiple attempts.",
    id.Loc.LUC2_MOVARIO_BED_CHEST_CLOSED,
    wp(2067, 4378, 2)
  )
    :setRightClick()
    :addDialogStep("Yes, I'll attempt it.")

  self.step_UnlockBedChest = LocStep
    :new(self, "Use the ruby key on the bed chest.", id.Loc.LUC2_MOVARIO_BED_CHEST_CLOSED, wp(2067, 4378, 2))
    :addRequirements(reqs.objreq_RubyKey)
    :addIcon(id.Obj.LUC2_KEY_RUBY)

  self.step_OpenBedChest = LocStep:new(self, "Open the bed chest.", id.Loc.LUC2_MOVARIO_BED_CHEST_CLOSED, wp(2067, 4378, 2))
  self.step_ExploreMovariosBase = ConditionalStep:new(self, self.step_LootBedChest, "Explore Movario's base and find his notes.")
    :addStep(
      Logic.AND(
        reqs.zonereq_InMovariosBedroom,
        Logic.NOT(reqs.objreq_RubyKey),
        Logic.NOT(reqs.objreq_WastePaperBasket),
        Logic.NOT(reqs.objreq_MovariosNotesVolume2),
        Logic.NOT(reqs.locreq_BedChestOpen)
      ),
      self.step_LeaveMovariosBedroom
    )
    :addStep(Logic.NOR(reqs.objreq_MovariosNotesVolume1, reqs.zonereq_InMovariosBedroom), self.step_SearchDesk)
    :addStep(
      Logic.NOR(
        reqs.objreq_RubyKey,
        reqs.objreq_MovariosNotesVolume2,
        reqs.zonereq_InMovariosBedroom,
        VarRequirement:new(var_QuestVar, 175, ">")
      ),
      self.step_WastePaperBasket
    )
    :addStep(reqs.varreq_RubyBookcaseNotSearched, self.step_SearchBookcase)
    :addStep(Logic.NOT(reqs.locreq_MechanicalStairsComplete), self.step_UseRubyKey)
    :addStep(Logic.NOT(reqs.zonereq_InMovariosBedroom), self.step_ClimbRubyKeyStairs)
    :addStep(reqs.locreq_BedPresent, self.step_SearchBed)
    :addStep(reqs.varreq_BedChestTrapActive, self.step_SearchBedChest)
    :addStep(VarRequirement:new(var_QuestVar, 175), self.step_UnlockBedChest)
    :addStep(Logic.NOT(reqs.locreq_BedChestOpen), self.step_OpenBedChest)

  self.step_LeaveBase =
    LocStep:new(self, "Open the door on the east side of the room.", id.Loc.LUC2_MOVARIO_MAIN_BASE_DOOR_CLOSED, wp(2075, 4377, 1))

  self.step_TakeWeights = WeightPuzzle.takeWeightsStep(self)
  self.step_DescendSpiralStairsMovariosOffice =
    LocStep:new(self, "Climb-down the spiral staircase.", id.Loc.LUC2_MOV_SPIRAL_STAIRS_TOP, wp(2069, 4374, 1))

  self.step_OpenElectricGateLeave = self.step_OpenElectricGate:copy():setText("Open the gate to the main room.")

  self.step_SearchPainting =
    LocStep
      :new(self, "Right-click and search the painting on the east side of the room.", id.Loc.LUC2_MOVARIO_BASE_PAINTING, wp(2076, 4382))
      :setRightClick()
      :addDialogStep("Yes, I'll flip the catch and see what happens.")

  self.step_CollectWeights = ConditionalStep:new(self, self.step_TakeWeights)
    :addStep(reqs.zonereq_InMovariosBaseOffice, self.step_DescendSpiralStairsMovariosOffice)
    :addStep(Logic.AND(reqs.zonereq_InElectricStairsRoom, reqs.locreq_ElectricGateClosed), self.step_OpenElectricGateLeave)
    :addStep(reqs.locreq_PaintingBlocked, self.step_SearchPainting)
    :addStep(Logic.NOT(reqs.zonereq_InWeightsRoom), self.step_CrossPaintingWall)

  self.step_ClimbSpiralStairsWithWeight = self.step_ClimbSpiralStairsMovario
  self.step_AddWeightsToStatue = WeightPuzzle.addWeightsToStatueStep(self)
  self.step_PuzzleWeightSolution = ConditionalStep:new(self, self.step_LeaveBase)
    :addStep(reqs.weightreq_NeedsMoreWeights, self.step_CollectWeights)
    :addStep(reqs.zonereq_InWeightsRoom, self.step_CrossPaintingWall)
    :addStep(Logic.AND(reqs.zonereq_InMovariosBaseBottom, reqs.locreq_ElectricGateClosed), self.step_OpenElectricGate)
    :addStep(Logic.NOT(reqs.zonereq_InMovariosBaseOffice), self.step_ClimbSpiralStairsWithWeight)
    :addStep(Logic.NOT(reqs.weightreq_StatueBalanced), self.step_AddWeightsToStatue)

  self.step_PuzzleWeightContainer = PuzzleWrapperStep:new(
    self,
    self.step_PuzzleWeightSolution,
    "Figure out how much weight you need from the pile of weights on the bottom floor and what you need to do with the weights to be able to exit the base."
  )

  self.step_LeaveMovariosBase = ConditionalStep
    :new(self, self.step_PuzzleWeightContainer, "Gather the appropriate weight to allow you to leave the base.")
    :addStep(reqs.zonereq_InMovariosBedroom, self.step_LeaveMovariosBedroom)

  self.step_MovariosBase = ConditionalStep:new(self, self.step_ReturnToThaeriskInTaverley)
    :addStep(Logic.NOR(reqs.zonereq_InMovariosInterior, reqs.objreq_MovariosNotes), self.step_EnterMovariosBase)
    :addStep(
      Logic.NOR(reqs.objreq_MovariosNotes, reqs.zonereq_InMovariosBaseOffice, reqs.zonereq_InMovariosBedroom),
      self.step_ElectricityRoom
    )
    :addStep(Logic.NOT(reqs.objreq_MovariosNotes), self.step_ExploreMovariosBase)
    :addStep(reqs.zonereq_InMovariosInterior, self.step_LeaveMovariosBase)

  -- Stage 210, 220 Steps
  self.step_TalkToGuardian = LocStep:new(self, "Talk to the wounded guardian.", id.Loc.LUC2_INJURED_FOLLOWER_OF_ARMADYLL_01, wp(2659, 3501))
    :allowMultipleHighlights()

  self.step_GoMcGrubors = DetailedStep
    :new(
      self,
      "Go to the entrance of the building in McGrubor's Wood in Seers' Village.<br><br>You don't need Movario's notes, the strange key parts, the broav, the ruby key, or the dirty laundry for the rest of the quest.",
      wp(2658, 3503)
    )
    :addTele()
    :addRequirements(reqs.combatreq_CombatGear)
    :addRecommended(reqs.combatreq_Food)

  self.step_KillMercenaries = NpcStep:new(
    self,
    "Kill the two mercenary axemen and the mercenary mage.",
    { id.NPC.LUC2_LUCIEN_HENCHMAN_AXE, id.NPC.LUC2_LUCIEN_HENCHMAN_MAGE },
    wp(2656, 3496)
  )
    :addRequirements(reqs.combatreq_CombatGear)
    :addRecommended(reqs.combatreq_Food)

  self.step_McGrubors = ConditionalStep:new(self, self.step_TalkToGuardian, "Go to McGrubor's Wood and assist the Guardians of Armadyl.")
    :addStep(Logic.NAND(reqs.zonereq_InMcGruborsInstance, reqs.instancereq_InsideInstance), self.step_GoMcGrubors)
    :addStep(reqs.npcreq_MercenariesPresent, self.step_KillMercenaries)
    :addStep(Logic.NOT(reqs.locreq_InjuredFollowerPresent), self.step_LeaveMcGruborsInstance)

  -- Stage 230 Steps
  self.step_TalkToIdriaSeersVillage = NpcStep:new(self, "Talk to Idria.", id.NPC.LUC2_IDRIA_MULTINPC, wp(2690, 3491, 1))
    :addDialogStep("How can I get to Lucien?")

  self.step_ClimbSeersPubStairs =
    LocStep:new(self, "Climb-up the staircase in the Seers' Village pub.", id.Loc.KR_SPIRALSTAIRS, wp(2698, 3496)):addTele()

  self.step_IdriaSeersVillage =
    ConditionalStep
      :new(self, self.step_TalkToIdriaSeersVillage, "Find out information about Lucien's whereabouts from Idria in Seers' Village.")
      :addStep(Logic.AND(reqs.instancereq_InsideInstance, reqs.zonereq_InMcGruborsInstance), self.step_LeaveMcGruborsInstance)
      :addStep(Logic.NOT(reqs.zonereq_UpstairsSeersPub), self.step_ClimbSeersPubStairs)

  -- Stage 240, 250, 255, 260, 270, 280, 290 Steps
  self.step_UseTeleorbSpy = NpcStep:new(
    self,
    "Use the teleorb on the shady stranger in Draynor Village.<br><br>This may take multiple attempts.",
    id.NPC.LUC2_LUCIEN_SPY,
    wp(3101, 3261)
  )
    :setAllowMultipleHighlights(false)
    :addTele()
    :addRequirements(reqs.objreq_Teleorb)
    :addIcon(id.Obj.LUC2_COM_TELE_ORB)

  self.step_TalkToTiffy = NpcStep:new(self, "Talk to Sir Tiffy Cashien in Falador park.", id.NPC.RD_TELEPORTER_GUY, wp(2997, 3373))
    :addTele()
    :addDialogStep("While Guthix Sleeps.")

  self.step_TalkToAkrisaeFaladorGetOrb = NpcStep:new(self, "Talk to Akrisae in Falador Castle.", npc_Ariksae.id, npc_Ariksae.loc)
    :addTele()
    :addDialogStepWithExclusions(
      "How can I get to Draynor?",
      Logic.NOT(reqs.objreq_Teleorb),
      WidgetTextRequirement:new("interface", { id.Interface.CHOICE_V2, id.Interface.CHAT_V3_CHOICE }, { "Yes, please!" }, true, false)
    )
    :addDialogStepWithExclusion("Yes, please!", Logic.NOT(reqs.objreq_Teleorb))
    :addDialogStepWithExclusion("What should I do now?", reqs.objreq_Teleorb)

  self.step_CatchASpy =
    ConditionalStep:new(self, self.step_UseTeleorbSpy, "Acquire a teleorb and use it to capture the shady stranger in Draynor Village.")
      :addStep(VarRequirement:new(var_QuestVar, 240), self.step_TalkToTiffy)
      :addStep(Logic.NOR(reqs.logicreq_CanReachAkrisae, reqs.objreq_Teleorb), self.step_EnterAkrisaeRoomFalador)
      :addStep(Logic.OR(reqs.zonereq_InAriksaeRoom, Logic.NOT(reqs.objreq_Teleorb)), self.step_TalkToAkrisaeFaladorGetOrb)

  -- Stage 350, 360 Steps
  self.step_TalkToHazelmereYanille =
    NpcStep:new(self, "Talk to Hazelmere to recruit him.", id.NPC.GRANDTREE_HAZELMERE_MULTI, wp(2678, 3086, 1))

  self.step_ClimbHazelmereLadder = LocStep:new(
    self,
    "Go to Hazelmere's house east of Yanille.<br><br>Fairy ring CLS is nearby.",
    id.Loc.GNOME_AREA_IMP_LADDER_BOTTOM,
    wp(2677, 3087)
  ):addTele(Lodestones.Yanille)

  self.step_RecruitHazelmere = ConditionalStep:new(self, self.step_TalkToHazelmereYanille)
    :addStep(Logic.NOT(reqs.zonereq_UpstairsWithHazelmere), self.step_ClimbHazelmereLadder)

  local guard_ReturnToAriksaeFalador =
    ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_HasAccessAriksaeRoom), self.step_EnterAkrisaeRoomFalador)

  self.step_TalkToThaeriskFaladorRecruitTask = guard_ReturnToAriksaeFalador(
    self.step_TalkToThaeriskFalador:copy():addDialogStep("I've planted the enriched snapdragon seed."),
    "Talk to Thaerisk in Falador Castle."
  )

  self.step_FinishSlayerMasterRecruitment = Step:new(self, "Finish recruiting the Slayer master."):addDialogStep("Lucien", "Recruit")

  self.step_SelectMazchna = WidgetStep:new(self, "Select Mazchna to recruit him.", {
    interfaceId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER >> 16,
    staticId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER & 0xFFFF,
    categoryId = 0,
    dynamicId = 6,
  }, "dynamic")

  self.step_RecruitMazchna = NpcStep:new(self, "Talk to Mazchna in Canifis to recruit him.", id.NPC.SLAYER_MASTER_2_MULTI, wp(3512, 3506))
    :addTele()
    :addDialogStep("Lucien.")

  self.step_SelectDuradel = WidgetStep:new(self, "Select Duradel to recruit him.", {
    interfaceId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER >> 16,
    staticId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER & 0xFFFF,
    categoryId = 0,
    dynamicId = 7,
  }, "dynamic")

  self.step_TalkToDuradel = NpcStep
    :new(self, "Talk to Duradel in Shilo Village to recruit him.", id.NPC.SLAYER_MASTER_5_MULTI, wp(2869, 2982, 1))
    :addTele()
    :addDialogStep("Lucien")

  self.step_BoardCart = LocStep:new(self, "Board the cart in Brimhaven to Shilo Village.", id.Loc.BRIMHAVENCART, wp(2777, 3211))
    :addDialogStep("Yes")

  self.step_MosolRei = NpcStep:new(self, "Right-click Mosol Rei and enter the village.", id.NPC.MOSOL_REI, wp(2880, 2951)):setRightClick()

  self.step_ClimbDuradelLadder = LocStep:new(self, "Climb the ladder to Duradel's hut.", id.Loc.LADDER, wp(2871, 2971)):setMaxRange(0)

  self.step_RecruitDuradel = ConditionalStep:new(self, self.step_TalkToDuradel)
    :addStep(reqs.locreq_BrimhavenCartPresent, self.step_BoardCart)
    :addStep(reqs.zonereq_OutsideShiloVillage, self.step_MosolRei)
    :addStep(Logic.AND(Logic.NOT(reqs.zonereq_UpstairsWithDuradel), reqs.zonereq_InShiloVillage), self.step_ClimbDuradelLadder)

  self.step_SelectTurael = WidgetStep:new(self, "Select Turael to recruit him.", {
    interfaceId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER >> 16,
    staticId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER & 0xFFFF,
    categoryId = 0,
    dynamicId = 3,
  }, "dynamic")

  self.step_RecruitTurael = NpcStep:new(self, "Talk to Turael in Burthorpe to recruit him.", id.NPC.SLAYER_MASTER_1_MULTI, wp(2890, 3548))
    :addTele()
    :addDialogStep("Lucien", "Recruit")

  self.step_Recruitment = ConditionalStep
    :new(self, self.step_RecruitHazelmere, "Recruit Mazchna, Duradel and Turael, then visit Hazelmere.")
    :addStep(VarRequirement:new(var_QuestVar, 360, "<"), self.step_TalkToThaeriskFaladorRecruitTask)
    :addStep(
      Logic.AND(
        reqs.varreq_OnLunarSpellbook,
        Logic.OR(reqs.varreq_MazchnaNotRecruited, reqs.varreq_DuradelNotRecruited, reqs.varreq_TuraelNotRecruited),
        Logic.OR(
          reqs.ifacereq_SlayerMasterDialogue,
          reqs.ifacereq_SlayerMasterRecruitChoice,
          Logic.AND(
            Logic.OR(reqs.ifacereq_DialogueOpen, reqs.dialogreq_NPCContactChatActive),
            Logic.OR(reqs.spellreq_NPCContactx2, reqs.ifacereq_NPCContactPickerSeen)
          )
        )
      ),
      self.step_FinishSlayerMasterRecruitment
    )
    :addStep(
      Logic.AND(
        reqs.varreq_MazchnaNotRecruited,
        reqs.varreq_OnLunarSpellbook,
        reqs.ifacereq_LunarContact,
        reqs.ifacereq_NPCContactPickerSeen
      ),
      self.step_SelectMazchna
    )
    :addStep(Logic.AND(reqs.varreq_MazchnaNotRecruited, reqs.spellreq_NPCContactx2), self.step_CastNPCContactRecruitment)
    :addStep(reqs.varreq_MazchnaNotRecruited, self.step_RecruitMazchna)
    :addStep(
      Logic.AND(
        reqs.varreq_DuradelNotRecruited,
        reqs.varreq_OnLunarSpellbook,
        reqs.ifacereq_LunarContact,
        reqs.ifacereq_NPCContactPickerSeen
      ),
      self.step_SelectDuradel
    )
    :addStep(Logic.AND(reqs.varreq_DuradelNotRecruited, reqs.spellreq_NPCContactx2), self.step_CastNPCContactRecruitment)
    :addStep(reqs.varreq_DuradelNotRecruited, self.step_RecruitDuradel)
    :addStep(
      Logic.AND(
        reqs.varreq_TuraelNotRecruited,
        reqs.varreq_OnLunarSpellbook,
        reqs.ifacereq_LunarContact,
        reqs.ifacereq_NPCContactPickerSeen
      ),
      self.step_SelectTurael
    )
    :addStep(Logic.AND(reqs.varreq_TuraelNotRecruited, reqs.spellreq_NPCContactx2), self.step_CastNPCContactRecruitment)
    :addStep(reqs.varreq_TuraelNotRecruited, self.step_RecruitTurael)

  -- Stage 370, 380, 390, 400, 410, 420, 430 Steps
  self.step_MixSuperTruthSerum = Step:new(self, "Use your enriched snapdragon on the truth serum to make a super truth serum.")
    :addRequirements({ reqs.objreq_EnrichedSnapdragon:copy():setHighlightInInventory(), reqs.objreq_TruthSerum })

  local guard_ReobtainSnapdragon = ConditionalStep:gated(self, reqs.logicreq_NeedToReobtainSnapdragonSeed, self.step_PlantSnapdragon)
  local guard_ReturnToFaladorHerbPatch =
    ConditionalStep:gated(self, Logic.NOT(reqs.zonereq_InFaladorCastleTopFloor), self.step_GoToFaladorHerbPatch)

  self.step_HarvestSnapdragon = guard_ReobtainSnapdragon(
    guard_ReturnToFaladorHerbPatch(
      LocStep:new(
        self,
        "Harvest the snapdragon from the patch on the top of Falador Castle.",
        id.Loc.LUC2_RICH_SNAPDRAGON_HERB_FULLYGROWN,
        wp(2961, 3338, 3)
      )
    ),
    "Harvest the snapdragon from the patch on the top of Falador Castle."
  )

  self.step_MakeSuperTruthSerum = ConditionalStep:new(self, self.step_MixSuperTruthSerum)
    :addStep(Logic.NOT(reqs.objreq_EnrichedSnapdragon), self.step_HarvestSnapdragon)
    :addStep(
      Logic.AND(reqs.locreq_BettysDoorClosed, Logic.NOT(reqs.zonereq_InBettysShop), Logic.NOT(reqs.objreq_TruthSerum)),
      self.step_OpenBettyDoor
    )
    :addStep(Logic.NOT(reqs.objreq_TruthSerum), self.step_TalkToBetty)

  self.step_InterrogateSpy = NpcStep:new(
    self,
    "Use the super truth serum on the shady stranger.",
    { id.NPC.LUC2_LUCIEN_SPY_CELL, id.NPC.LUC2_SPY_MULTINPC },
    wp(2990, 3344)
  )
    :addDialogStepWithExclusion("Are you comfy?", reqs.textreq_Juice)
    :addDialogStepWithExclusion("Drink this serum", reqs.textreq_Dog)
    :addDialogStepWithExclusion("Either drink this potion", reqs.textreq_Torture)
    :addRequirements(reqs.objreq_SuperTruthSerum)
    :addIcon(id.Obj.LUC2_SUPER_TRUTH_SERUM)

  self.step_SearchCupboardCharcoal = guard_ReturnToAriksaeFalador(
    LocStep:new(
      self,
      "Search the drawers in Falador Castle for charcoal and papyrus.",
      { id.Loc.LUC2_FALADOR_CUPBOARD, id.Loc.LUC2_FALADOR_CUPBOARD_OPEN },
      wp(2986, 3337)
    )
      :addTele()
      :addRequirements(reqs.invreq_CharcoalAndPapyrus),
    "Search the drawers in Falador Castle for charcoal and papyrus."
  )

  self.step_InterrogateSpyDrawPicture = NpcStep:new(
    self,
    "Talk to the shady stranger to get a drawing of Dark Squall.",
    { id.NPC.LUC2_LUCIEN_SPY_CELL, id.NPC.LUC2_SPY_MULTINPC },
    wp(2990, 3344)
  )
    :addDialogStepWithExclusion("Are you comfy?", reqs.textreq_Juice)
    :addDialogStepWithExclusion("Drink this serum", reqs.textreq_Dog)
    :addDialogStepWithExclusion("Either drink this potion", reqs.textreq_Torture)
    :addRequirements({ reqs.objreq_Charcoal, reqs.objreq_Papyrus })

  self.step_OpenPrisonDoorCharcoalPapyrus = guard_ReturnToAriksaeFalador(
    self.step_OpenPrisonDoor:copy():addRequirements({ reqs.objreq_Charcoal, reqs.objreq_Papyrus }),
    "Open the prison cell door."
  )

  self.step_GivenSerumNoPicture = ConditionalStep:new(self, self.step_InterrogateSpyDrawPicture)
    :addStep(Logic.NOT(reqs.zonereq_InFaladorJail), self.step_OpenPrisonDoorCharcoalPapyrus)

  self.step_OpenPrisonDoorWithSerum =
    self.step_OpenPrisonDoor:copy():addRequirements({ reqs.objreq_SuperTruthSerum, reqs.objreq_Charcoal, reqs.objreq_Papyrus })

  self.step_InterrogateSpyRequirementReset = NpcStep:new(
    self,
    "Use the super truth serum on the shady stranger.",
    { id.NPC.LUC2_LUCIEN_SPY_CELL, id.NPC.LUC2_SPY_MULTINPC },
    wp(2990, 3344)
  )
    :addRequirements(reqs.objreq_SuperTruthSerum)
    :addRecommended(reqs.objreq_SuperTruthSerum)
    :addIcon(id.Obj.LUC2_SUPER_TRUTH_SERUM)

  self.step_GetPortrait = ConditionalStep:new(self, self.step_InterrogateSpy)
    :addStep(
      Logic.AND(Logic.NAND(reqs.objreq_Charcoal, reqs.objreq_Papyrus), Logic.NOT(reqs.objreq_DarkSquallPortrait)),
      self.step_SearchCupboardCharcoal
    )
    :addStep(Logic.NOT(reqs.objreq_SuperTruthSerum), self.step_GivenSerumNoPicture)
    :addStep(Logic.NAND(reqs.zonereq_InFaladorJail, reqs.objreq_Papyrus, reqs.objreq_Charcoal), self.step_OpenPrisonDoorWithSerum)
    :addStep(reqs.dialogreq_TruthSerumOffered, self.step_InterrogateSpyRequirementReset)

  self.step_TalkToIdriaFaladorGivePoster = self.step_TalkToIdriaFalador:copy():addRequirements(reqs.objreq_DarkSquallPortrait)

  self.step_SuperTruthSerum =
    ConditionalStep
      :new(self, self.step_TalkToIdriaFalador, "Use your enriched snapdragon to make a super truth serum and interrogate the spy.")
      :addStep(Logic.AND(Logic.NOT(reqs.objreq_SuperTruthSerum), VarRequirement:new(var_QuestVar, 400, "<")), self.step_MakeSuperTruthSerum)
      :addStep(Logic.AND(Logic.NOT(reqs.objreq_DarkSquallPortrait), reqs.varreq_DarkSquallPosterNotVisible), self.step_GetPortrait)
      :addStep(reqs.zonereq_InFaladorJail, self.step_OpenPrisonDoor)
      :addStep(reqs.objreq_DarkSquallPortrait, self.step_TalkToIdriaFaladorGivePoster)

  -- Stage 440, 450 Steps
  self.step_TalkToAkrisaeFaladorAllRecruited = guard_ReachAkrisae(
    self.step_TalkToAkrisaeFalador:copy():setText("Talk to Akrisae in Falador."):addTele(),
    "Talk to Akrisae in Falador."
  )

  self.step_TalkToCyrisus = NpcStep:new(self, "Talk to Cyrisus to recruit him", id.NPC.LUC2_CYRISUS_MELEE):addDialogStep("Lucien")

  self.step_RecruitCyrisus = Step:new(self, "Cast the NPC Contact spell."):addRequirements(reqs.spellreq_NPCContact)

  self.step_SelectCyrisus = WidgetStep:new(self, "Select Cyrisus.", {
    interfaceId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER >> 16,
    staticId = id.Component.QUEST_LUNAR_CONTACT_NPC_SPELL_V2__MODEL_LAYER & 0xFFFF,
    categoryId = 0,
    dynamicId = 11,
  }, "dynamic")

  self.step_RecruitCyrisusLunar = ConditionalStep:new(self, self.step_TalkToCyrisus)
    :addStep(VarRequirement:new(var_Spellbook, 2, "~="), self.step_SwitchToLunar)
    :addStep(Logic.NOR(reqs.ifacereq_LunarContact, reqs.ifacereq_DialogueOpen), self.step_RecruitCyrisus)
    :addStep(reqs.ifacereq_LunarContact, self.step_SelectCyrisus)

  self.step_RecruitGhommal =
    NpcStep:new(self, "Go to Burthorpe and talk to Ghommal to recruit him.", id.NPC.WARGUILD_GHOMMAL_MULTI, wp(2879, 3544)):addTele()

  self.step_RecruitSloane = NpcStep:new(self, "Talk to Sloane to recruit him.", id.NPC.WARGUILD_SLOANE_MULTI, wp(2856, 3547, 1))
    :addDialogStep("Recruit Sloane")

  self.step_EnterWarriorGuild = LocStep:new(self, "Enter the Warriors' Guild in Burthorpe.", id.Loc.WARGUILD_DOOR_FRONT, wp(2877, 3542))
    :addTele()

  self.step_RecruitHarrallak =
    NpcStep:new(self, "Talk to Harrallak Menarous to recruit him.", id.NPC.WARGUILD_HARRALLAK_MULTI, wp(2867, 3541)):addDialogStep("Lucien")

  self.step_ClimbWarriorStairs = LocStep:new(self, "Climb-up the staircase.", id.Loc.OMGE_WARGUILD_STAIRS_BOTTOM, wp(2839, 3533))
  self.step_OpenHeavyDoor =
    LocStep
      :new(self, "Open the heavy door on the middle floor.", { id.Loc.WAR_STRENGTH_DOOR, id.Loc.WAR_STRENGTH_DOOR_M }, wp(2852, 3548, 1))
      :allowMultipleHighlights()

  self.step_RecruitWarriorGuild = ConditionalStep:new(self, self.step_RecruitSloane)
    :addStep(Logic.NOR(reqs.zonereq_InWarriorGuildBottomFloor, reqs.zonereq_InWarriorGuildUpperFloors), self.step_EnterWarriorGuild)
    :addStep(reqs.varreq_HarrallakNotRecruited, self.step_RecruitHarrallak)
    :addStep(reqs.zonereq_InWarriorGuildBottomFloor, self.step_ClimbWarriorStairs)
    :addStep(reqs.zonereq_BeforeHeavyDoor, self.step_OpenHeavyDoor)

  self.step_SwitchToStandard = self.step_SwitchToLunar:copy():setText(
    "Switch to the standard spellbook at the astral altar by right-clicking it and selecting pray.<br><br>Alternatively, you can do this in War's Retreat if you have the option unlocked."
  )

  self.step_RecruitRemainingPeople = ConditionalStep:new(
    self,
    self.step_TalkToAkrisaeFaladorAllRecruited,
    "Use NPC Contact to recruit Cyrisus, then recruit the warriors at the Warriors’ Guild."
  )
    :addStep(reqs.varreq_CyrisusNotRecruited, self.step_RecruitCyrisusLunar)
    :addStep(reqs.varreq_GhommalNotRecruited, self.step_RecruitGhommal)
    :addStep(Logic.OR(reqs.varreq_HarrallakNotRecruited, reqs.varreq_SloaneNotRecruited), self.step_RecruitWarriorGuild)
    :addStep(VarRequirement:new(var_Spellbook, 0, "~="), self.step_SwitchToStandard)

  -- Stage 460, 470, 480, 490, 500, 510, 520, 530, 540, 550, 570, 580, 590, 600, 610, 620, 630, 640, 650, 660 Steps
  self.step_PickUpEliteBlackPlatelegs =
    ObjStep:new(self, "Pick up the elite black platelegs before attacking another knight.", id.Obj.ELITE_BLACK_PLATELEGS)

  self.step_PickUpEliteBlackPlatebody =
    ObjStep:new(self, "Pick up the elite black platebody before attacking another knight.", id.Obj.ELITE_BLACK_PLATEBODY)

  self.step_PickUpEliteBlackHelm =
    ObjStep:new(self, "Pick up the elite black full helm before attacking another knight.", id.Obj.ELITE_BLACK_FULL_HELM)

  self.step_KillEliteBlackKnightsArmourGainedAlready = NpcStep
    :new(
      self,
      "Kill elite black knights until you have an elite black full helm, platebody, and platelegs.<br><br>You can buy from other players if you aren't ironman.",
      {
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_NONE,
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_MELEE,
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_RANGE,
        id.NPC.LUC2_ELITE_BLACK_KNIGHT_PRAY_MAGIC,
      }
    )
    :setAllowMultipleHighlights(false)
    :addRequirements({ reqs.combatreq_TwoStylesOrNecro, reqs.objreq_EliteBlackArmourInvOnly })

  self.step_KillEliteBlackKnightsOverview =
    ConditionalStep
      :new(self, self.step_KillEliteBlackKnights, "Kill elite black knights until you have all 3 pieces of the elite black armour set.")
      :addStep(reqs.zonereq_InSilifsCell, self.step_OpenSilifCellDoor)
      :addStep(
        Logic.AND(reqs.groundreq_EliteBlackPlatelegs, Logic.NOT(reqs.objreq_EliteBlackPlatelegsInvOnly)),
        self.step_PickUpEliteBlackPlatelegs
      )
      :addStep(
        Logic.AND(reqs.groundreq_EliteBlackPlatebody, Logic.NOT(reqs.objreq_EliteBlackPlatebodyInvOnly)),
        self.step_PickUpEliteBlackPlatebody
      )
      :addStep(Logic.AND(reqs.groundreq_EliteBlackHelm, Logic.NOT(reqs.objreq_EliteBlackHelmInvOnly)), self.step_PickUpEliteBlackHelm)
      :addStep(reqs.varreq_EliteArmourAlreadyObtained, self.step_KillEliteBlackKnightsArmourGainedAlready)

  self.step_UseTeleorbDarkSquall = NpcStep:new(self, "Use the teleorb on Dark Squall.", id.NPC.LUC2_DARKSQUALL_BASE, wp(3051, 10102, 1))
    :addRequirements(reqs.objreq_Teleorb)
    :addIcon(id.Obj.LUC2_COM_TELE_ORB)

  self.step_EquipEliteArmour = Step:new(self, "Equip your elite black knight armour set."):addRequirements({
    reqs.objreq_EliteBlackHelm:copy():setHighlightInInventory(),
    reqs.objreq_EliteBlackPlatebody:copy():setHighlightInInventory(),
    reqs.objreq_EliteBlackPlatelegs:copy():setHighlightInInventory(),
  })

  self.step_SearchKeyRack = LocStep:new(
    self,
    "Right-click and search the key rack next to the wardrobe for a cell door key.",
    id.Loc.LUC2_DARKSQUALL_KEY_RACK_KEY,
    wp(3035, 10104, 1)
  )
    :setRightClick()
    :addRequirements(reqs.invreq_1Slot)

  self.step_SearchDeskOrb = LocStep:new(
    self,
    "Right-click and search the study desk near the door for a strange teleorb.",
    { id.Loc.LUC2_DARKSQUALL_STUDYDESK, id.Loc.LUC2_DARKSQUALL_STUDYDESK_SEARCHED, id.Loc.LUC2_DARKSQUALL_STUDYDESK_MULTI },
    wp(3031, 10092, 1)
  )
    :setRightClick()
    :addRequirements(reqs.invreq_1Slot)

  self.step_SearchDagonWardrobe = LocStep:new(self, "Open and search the wardrobe on the south wall for a set of Dagon'hai robes.", {
    id.Loc.LUC2_DARKSQUALL_WARDROBE_DAGONHAI_CLOSED,
    id.Loc.LUC2_DARKSQUALL_WARDROBE_DAGONHAI_OPEN_FULL,
    id.Loc.LUC2_DARKSQUALL_WARDROBE_DAGONHAI_OPEN_EMPTY,
  }, wp(3035, 10089, 1)):addRequirements(reqs.invreq_3Slots)

  self.step_SearchDeskPotion = LocStep
    :new(
      self,
      "Right-click and search the desk near the wardrobe for a restore potion and a lobster.<br><br>DO NOT drink the potion or eat the lobster.",
      id.Loc.LUC2_DARKSQUALL_DESK_SUPPLIES,
      wp(3036, 10099, 1)
    )
    :setMaxRange(1)
    :setRightClick()
    :addRequirements(reqs.invreq_2Slots)

  self.step_SearchWardobe = LocStep:new(
    self,
    "Open and search the wardrobe on the north wall for another set of elite black armour.",
    { id.Loc.LUC2_DARKSQUALL_WARDROBE_OPEN, id.Loc.LUC2_DARKSQUALL_WARDROBE_CLOSED },
    wp(3031, 10105, 1)
  )
    :setMaxRange(1)
    :addRequirements(reqs.invreq_3Slots)

  self.step_SearchSquallBase = ConditionalStep:new(self, self.step_SearchKeyRack)
    :addStep(reqs.varreq_StrangeOrbNotTaken, self.step_SearchDeskOrb)
    :addStep(reqs.varreq_DagonRobesNotTaken, self.step_SearchDagonWardrobe)
    :addStep(reqs.varreq_SquallSuppliesNotTaken, self.step_SearchDeskPotion)
    :addStep(VarRequirement:new(var_SquallArmourTaken), self.step_SearchWardobe)

  self.step_JumpOverBarricade = LocStep:new(self, "Jump-over the barricade.", id.Loc.LUC2_BARRICADE_DAMAGED, wp(3043, 10000, 2))
  self.step_NeedToSearchSquallBase = ConditionalStep:new(self, self.step_SearchSquallBase)
    :addStep(reqs.zonereq_InAreaBeforeBarricade, self.step_JumpOverBarricade)
    :addStep(Logic.NOT(reqs.zonereq_InSquallBase), self.step_EnterBlackDoor)

  self.step_OpenSilifCellDoorWithKey = self.step_OpenSilifCellDoor:copy():addRequirements(reqs.objreq_CellKey)

  self.step_GiveSilifFood =
    NpcStep:new(self, "Right-click any piece of food and use it on Silif.", id.NPC.LUC2_SILIF_DARKSQUALL_CELL_MULTI, wp(3045, 10039, 2))
      :addDialogStep("Do you have a plan?")
      :addRecommended(reqs.objreq_Lobster:copy():setHighlightInInventory():setRightClick())
      :addIcon(id.Obj.LOBSTER)

  self.step_GiveSilifPotion = NpcStep:new(
    self,
    "Right-click a restore potion (3 or 4 doses) and use it on Silif.",
    id.NPC.LUC2_SILIF_DARKSQUALL_CELL_MULTI,
    wp(3045, 10039, 2)
  )
    :addDialogStep("Do you have a plan?")
    :addRequirements(reqs.objreq_RestorePotion:copy():setHighlightInInventory():setRightClick())
    :addIcon(id.Obj._4DOSESTATRESTORE)

  self.step_TalkToSilifFollowAgain =
    NpcStep:new(self, "Talk to Silif to get him to follow you.", id.NPC.LUC2_SILIF_DARKSQUALL_CELL_MULTI, wp(3045, 10039, 2))
      :addDialogStep("Let's track down Dark Squall's inner base!")

  self.step_WalkToMapboard = DetailedStep:new(self, "Stand in front of the map board on the southern wall.", wp(3032, 10088, 1))
    :addHighlightZones(zone_MapBoard)

  self.step_TalkToSilifFollower = NpcStep:new(self, "Talk to Silif in front of the map wall.", id.NPC.LUC2_SILIF_FOLLOWER_ELITE_ARMOUR)
  self.step_SquallBase = ConditionalStep
    :new(self, self.step_UseTeleorbDarkSquall, "Rescue Silif from the cell and plant a teleorb on Dark Squall.")
    :addStep(
      Logic.AND(Logic.NOT(reqs.objreq_EliteBlackArmourEquipped), VarRequirement:new(var_SpyStatus, 2, "~=")),
      self.step_EquipEliteArmour
    )
    :addStep(reqs.zonereq_InEliteKnightLowerCaves, self.step_CrossEliteKnightCaves)
    :addStep(
      Logic.OR(
        VarRequirement:new(var_SquallArmourTaken),
        reqs.varreq_DagonRobesNotTaken,
        reqs.varreq_CellKeyNotTaken,
        reqs.varreq_SquallSuppliesNotTaken,
        reqs.varreq_StrangeOrbNotTaken
      ),
      self.step_NeedToSearchSquallBase
    )
    :addStep(
      Logic.AND(
        reqs.zonereq_InSquallBaseMainRoom,
        Logic.OR(
          reqs.objreq_CellKey,
          Logic.AND(Logic.NOT(VarRequirement:new(var_Follower, 14504)), VarRequirement:new(var_QuestVar, 580, "<"))
        )
      ),
      self.step_LeaveBlackDoor
    )
    :addStep(Logic.AND(reqs.objreq_CellKey, Logic.NOT(reqs.zonereq_InSilifsCell)), self.step_OpenSilifCellDoorWithKey)
    :addStep(
      Logic.OR(
        Logic.AND(
          Logic.NOT(reqs.zonereq_InSilifsCell),
          Logic.NOT(VarRequirement:new(var_Follower, 14504)),
          VarRequirement:new(var_QuestVar, 580, "<")
        ),
        Logic.AND(reqs.zonereq_InSilifsCell, Logic.OR(VarRequirement:new(var_Follower, 14504), VarRequirement:new(var_QuestVar, 580, ">=")))
      ),
      self.step_OpenSilifCellDoor
    )
    :addStep(VarRequirement:new(var_QuestVar, 530, "<"), self.step_GiveSilifFood)
    :addStep(VarRequirement:new(var_QuestVar, 540, "<"), self.step_GiveSilifPotion)
    :addStep(Logic.AND(VarRequirement:new(var_SilifStatus, 2, "~="), VarRequirement:new(var_QuestVar, 540)), self.step_TalkToSilif)
    :addStep(VarRequirement:new(var_SilifStatus, 2, "<"), self.step_TalkToSilifFollowAgain)
    :addStep(Logic.NOT(reqs.zonereq_InSquallBase), self.step_EnterBlackDoor)
    :addStep(
      Logic.AND(Logic.NOT(reqs.zonereq_AtMapBoard), Logic.NOT(reqs.objreq_Teleorb), VarRequirement:new(var_Follower, 14504)),
      self.step_WalkToMapboard
    )
    :addStep(Logic.AND(Logic.NOT(reqs.objreq_Teleorb), VarRequirement:new(var_SilifStatus, 2)), self.step_TalkToSilifFollower)

  self.step_BlackKnightsFortress = ConditionalStep:new(self, self.step_WildernessCutscene)
    :addStep(
      Logic.AND(Logic.NOT(reqs.zonereq_InEliteBlackKnightArea), reqs.logicreq_NeedSquallBase, VarRequirement:new(var_SpyStatus, 2, "~=")),
      self.step_EnterEliteRoom
    )
    :addStep(
      Logic.OR(
        Logic.AND(Logic.NOT(reqs.objreq_EliteBlackArmour), VarRequirement:new(var_SpyStatus, 2, "~=")),
        Logic.AND(
          VarRequirement:new(var_SilifStatus, 1),
          VarRequirement:new(var_QuestVar, 540),
          Logic.NOT(reqs.objreq_EliteBlackArmourInvOnly),
          VarRequirement:new(var_SquallArmourTaken, 1)
        )
      ),
      self.step_KillEliteBlackKnightsOverview
    )
    :addStep(Logic.AND(reqs.logicreq_NeedSquallBase, VarRequirement:new(var_SpyStatus, 2, "~=")), self.step_SquallBase)

  -- Stage 690, 700, 710, 720, 730, 740, 750, 760, 770, 780, 790, 800, 810, 820, 830, 840, 850, 860, 870, 880, 885 Steps
  self.step_KillDemons = NpcStep:new(self, "Kill the 2 tormented demons.", npc_TormentedDemon.id)
    :addRequirements(reqs.combatreq_TwoStylesOrNecro)
    :addRecommended(reqs.combatreq_Food)

  self.step_KillBalanceElemental = NpcStep:new(
    self,
    "Kill the Balance Elemental.",
    { id.NPC.LUC2_EOB_MELEE, id.NPC.LUC2_EOB_MAGIC, id.NPC.LUC2_EOB_RANGE, id.NPC.LUC2_EOB_CHAT },
    wp(2592, 5722)
  )
    :addRequirements(reqs.combatreq_CombatGear)
    :addRecommended(reqs.combatreq_Food, reqs.objreq_SuperRestore)

  self.step_SearchStoneAfterwards = LocStep:new(
    self,
    "Search the mysterious stone again.",
    { id.Loc.LUC2_STONE_OF_JAS_ENERGY_NONAME, id.Loc.LUC2_STONE_OF_JAS_NONAME },
    wp(2602, 5726)
  ):addDialogStep("Yes, I need to investigate this, even if it kills me!")

  self.step_TalkToMovarioResetOptions = NpcStep:new(self, "Talk to Movario.", id.NPC.LUC2_MOVARIO_JAS_CHAMBER, wp(2600, 5726))
  self.step_TalkToMovarioStone = NpcStep:new(self, "Talk to Movario.", id.NPC.LUC2_MOVARIO_JAS_CHAMBER, wp(2600, 5726))
    :addDialogStepWithExclusion("What are you going to do with the Stone of Jas?", reqs.textreq_PurposeJas)
    :addDialogStepWithExclusion("What is the Stone of Jas?", reqs.textreq_WhatJas)
    :addDialogStepWithExclusion("You can't let Lucien get the Stone of Jas!", reqs.textreq_LucienJas)
    :addDialogStepWithExclusion("What if someone should stand in your way?", reqs.textreq_StandJas)

  self.step_TalkToLucienResetOptions = NpcStep:new(self, "Talk to Lucien.", id.NPC.LUC2_LUCIEN, wp(2596, 5726))
  self.step_TalkToLucien = NpcStep:new(self, "Talk to Lucien.", id.NPC.LUC2_LUCIEN, wp(2596, 5726))
    :addDialogStepWithExclusion("What are you going to do with the Stone of Jas?", reqs.textreq_LucienWhat)
    :addDialogStepWithExclusion("Why is the Stone of Jas so important to you?", reqs.textreq_LucienWhy)
    :addDialogStepWithExclusion("Do you really hope to follow in the footsteps of Zamorak?", reqs.textreq_LucienDo)

  self.step_FinishTemplePart = ConditionalStep:new(
    self,
    self.step_KillDemons,
    "Touch the Stone of Jas, kill the Balance Elemental and tormented demons, then speak to Idria in Falador."
  )
    :addStep(VarRequirement:new(var_QuestVar, 800, "<"), self.step_SearchStone)
    :addStep(reqs.npcreq_BalanceElementalPresent, self.step_KillBalanceElemental)
    :addStep(VarRequirement:new(var_MovarioDarveStatus, 1), self.step_SearchStoneAfterwards)
    :addStep(reqs.dialogreq_MovarioDiscovery, self.step_TalkToMovarioResetOptions)
    :addStep(
      Logic.AND(VarRequirement:new(var_MovarioDarveStatus), Logic.NOT(reqs.npcreq_Lucien), Logic.NOT(reqs.npcreq_IdriaJasRoom)),
      self.step_TalkToMovarioStone
    )
    :addStep(reqs.dialogreq_LucienPrize, self.step_TalkToLucienResetOptions)
    :addStep(reqs.npcreq_Lucien, self.step_TalkToLucien)

  self.step_ObtainDolmenIngredients = DolmenPuzzle.missingIngredientsStep(self):setVisibleWhen(reqs.puzzlereq_DolmenIngredientsNeeded)

  self.step_GoDownLightCreature =
    NpcStep:new(self, "Right-click a light creature and choose to travel into the cavern.", id.NPC.TOG_LIGHT_CREATURE, wp(3221, 9522, 2))
      :setRightClick()
      :setAllowMultipleHighlights(false)

  self.step_CreateSapphireLantern = Step:new(self, "Obtain a sapphire lantern."):addRequirements(reqs.objreq_SapphireLantern)

  self.step_LightSapphireLantern = Step:new(self, "Light the sapphire lantern."):addRequirements(reqs.objreq_SapphireLanternUnlit)

  self.step_ExtinguishLantern = Step:new(self, "Extinguish the bullseye lantern.")
    :addRequirements(reqs.objreq_BullseyeLanternLit:copy():setHighlightInInventory())

  self.step_CutSapphire = Step:new(self, "Cut the uncut sapphire.")
    :addRequirements(reqs.objreq_UncutSapphire:copy():setHighlightInInventory())

  self.step_AddSapphireToLantern = Step:new(self, "Use the sapphire on the unlit bullseye lantern."):addRequirements({
    reqs.objreq_Sapphire:copy():setHighlightInInventory(),
    reqs.objreq_BullseyeLanternUnlit:copy():setHighlightInInventory(),
  })

  self.step_LensSteps = ConditionalStep:new(self, self.step_LightSapphireLantern)
    :addStep(reqs.objreq_BullseyeLanternLit, self.step_ExtinguishLantern)
    :addStep(Logic.AND(reqs.objreq_UncutSapphire, Logic.NOT(reqs.objreq_Sapphire)), self.step_CutSapphire)
    :addStep(Logic.AND(reqs.objreq_Sapphire, reqs.objreq_BullseyeLanternUnlit), self.step_AddSapphireToLantern)

  self.step_MakeSapphireLantern = ConditionalStep:new(self, self.step_CreateSapphireLantern):addStep(
    Logic.OR(Logic.AND(reqs.objreq_BullseyeLanternAny, reqs.objreq_SapphireAny), reqs.objreq_SapphireLanternUnlit),
    self.step_LensSteps
  )

  self.step_KitchenTrapdoor = LocStep:new(
    self,
    "Make your way to the Tears of Guthix cavern using a games necklace or via the trapdoor in Lumbridge Castle kitchen. ",
    id.Loc.QIP_COOK_TRAPDOOR_OPEN,
    wp(3209, 3216)
  ):addTele()

  self.step_SqueezeCellarWall =
    LocStep:new(self, "Squeeze-through the hole in the eastern wall.", id.Loc.LOST_TRIBE_CAVEWALL_HOLE_WALLDECOR, wp(3219, 9618))

  self.step_SqueezeSwampWall = LocStep:new(
    self,
    "Squeeze-through the hole to the Lumbridge Swamp caves.",
    { id.Loc.TOG2012_IMP_SWAMP_LOST_TRIBE_ENTRANCE_RUBBLE, id.Loc.GOBLIN_MINE2012_CAVE_LOST_TRIBE_ENTRANCE },
    wp(3224, 9602)
  )

  self.step_JumpSteppingStone =
    LocStep:new(self, "Jump over the stepping stone in the south-east.", id.Loc.TOG2012_IMP_SWAMP_CAVE_STEPPINGSTONE_B, wp(3221, 9554))

  self.step_EnterTunnelToJuna =
    LocStep:new(self, "Enter the tunnel on the south wall.", id.Loc.TOG2012_IMP_CAVE_WALL_DOWN_ENTRANCE, wp(3225, 9541))

  self.step_GoToCavern = ConditionalStep:new(self, self.step_KitchenTrapdoor)
    :addStep(reqs.zonereq_InLumbridgeCellar, self.step_SqueezeCellarWall)
    :addStep(reqs.zonereq_InLumbridgeTunnels, self.step_SqueezeSwampWall)
    :addStep(reqs.zonereq_InSwampCaves, self.step_JumpSteppingStone)
    :addStep(reqs.zonereq_NearJunaTunnel, self.step_EnterTunnelToJuna)

  self.step_TalkToMovario = NpcStep
    :new(self, "Talk to Movario whilst wearing your Dagon'hai robes.", id.NPC.LUC2_MOVARIO_MULTI, wp(3228, 9528, 2))
    :addDialogStep(
      "I am Surok, Lucien has sent me to check on your progress.",
      "I could go down to the bottom first, to make sure it's safe!"
    )
    :addRequirements(reqs.objreq_DagonHaiEquipped)

  self.step_EnterLightChasm =
    ConditionalStep
      :new(self, self.step_GoDownLightCreature, "Go to the Tears of Guthix cavern and go into the cavern using a light creature.")
      :addStep(Logic.NOT(reqs.objreq_SapphireLantern), self.step_MakeSapphireLantern)
      :addStep(Logic.AND(Logic.NOT(reqs.objreq_DagonHaiEquipped), VarRequirement:new(var_QuestVar, 710, "<")), self.step_EquipDagonRobes)
      :addStep(Logic.NOT(reqs.zonereq_InTearsOfGuthixCavern), self.step_GoToCavern)
      :addStep(VarRequirement:new(var_QuestVar, 710, "<"), self.step_TalkToMovario)
      :addRequirements({ reqs.objreq_SapphireLantern, reqs.objreq_DruidRequirements })

  self.step_EnterGuthixTempleThroughSkull =
    LocStep:new(self, "Climb-through the cave opening.", id.Loc.LUC2_GT_MAIN_SKULL_BOTTOM_OPEN, wp(2526, 5828, 2))

  self.step_SearchSkeleton = LocStep
    :new(self, "Search the skeleton in the north of the cave.", id.Loc.LUC2_SKELETAL_DRUID_CORPSE, wp(2534, 5886))
    :addRequirements(reqs.invreq_2Slots)
    :setOverlayText(
      "Even if you have an ouroborous pouch on the toolbelt, you need to keep hold of the druid pouch. If you don't have an ouroborous pouch, you should have 8 druid pouch charges after searching the skeleton."
    )

  self.step_SearchFireBrazier =
    LocStep:new(self, "Search the brazier and use your chisel on it.", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_UNCOVERED_FIRE, wp(2536, 5884))
      :addRequirements({ reqs.invreq_1Slot, reqs.objreq_Chisel, reqs.objreq_Hammer })
      :addDialogStep("Chisel")
      :addDialogInterfaces(id.Interface.OBJECT_CHOICE)

  self.step_SearchGoblinSpade = LocStep:new(self, "Search the goblin remains for a spade.", id.Loc.LUC2_GOBLIN_REMAINS_2, wp(2531, 5882))
    :addRequirements(reqs.invreq_1Slot)

  self.step_SearchRocksFireBrazier =
    LocStep:new(self, "Search the rocks in the north-east of the cave.", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_BURIED_FIRE, wp(2536, 5884))
      :addDialogStep("Yes")
      :addRequirements(reqs.objreq_Spade)

  self.step_ObtainFireOrb = ConditionalStep:new(self, self.step_SearchFireBrazier)
    :addStep(Logic.NOT(reqs.objreq_Spade), self.step_SearchGoblinSpade)
    :addStep(reqs.locreq_FireBrazierBuried, self.step_SearchRocksFireBrazier)

  self.step_SearchEarthBrazier =
    LocStep:new(self, "Search the brazier and use your chisel on it.", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_UNCOVERED_EARTH, wp(2520, 5882))
      :addRequirements({ reqs.invreq_1Slot, reqs.objreq_Chisel, reqs.objreq_Hammer })
      :addDialogStep("Chisel")
      :addDialogInterfaces(id.Interface.OBJECT_CHOICE)

  self.step_SearchRocksEarthBrazier =
    LocStep:new(self, "Search the rocks in the north-west of the cave.", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_BURIED_EARTH, wp(2520, 5882))
      :addDialogStep("Yes")
      :addRequirements(reqs.objreq_Spade)

  self.step_ObtainEarthOrb = ConditionalStep:new(self, self.step_SearchEarthBrazier)
    :addStep(reqs.locreq_EarthBrazierBuried, self.step_SearchRocksEarthBrazier)

  self.step_SearchAirBrazier =
    LocStep:new(self, "Search the brazier in the west of the cave.", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_AIR, wp(2517, 5869))
      :addRequirements({ reqs.invreq_1Slot, reqs.objreq_Chisel, reqs.objreq_Hammer })
      :addDialogInterfaces(id.Interface.OBJECT_CHOICE)
      :addDialogStep("Chisel")

  self.step_SearchWaterBrazier =
    LocStep:new(self, "Search the brazier in the east of the cave.", id.Loc.LUC2_GUTHIX_TEMPLE_BRAZIER_WATER, wp(2537, 5868))
      :addRequirements({ reqs.invreq_1Slot, reqs.objreq_Chisel, reqs.objreq_Hammer })
      :addDialogInterfaces(id.Interface.OBJECT_CHOICE)
      :addDialogStep("Chisel")

  self.step_ReobtainOrbs = Step:new(self, "You have lost at least one of the elemental orbs and therefore need to go and obtain some more.")
    :addRequirements({ reqs.objreq_AirOrb, reqs.objreq_WaterOrb, reqs.objreq_EarthOrb, reqs.objreq_FireOrb })

  self.step_SearchCube = LocStep:new(self, "Search the stone cube.", id.Loc.LUC2_GT_MAIN_DOOR_BUTTON_COMPLETE, wp(2527, 5832, 2))
  self.step_AirBlock = LocStep:new(
    self,
    "Right-click the air orb and use it on the eastern recessed block.",
    id.Loc.LUC2_GT_GIANT_SKULL_BOTTOM_AIR_KEY,
    wp(2532, 5837)
  )
    :addLocIcon(id.Loc.LUC2_GT_GIANT_SKULL_BOTTOM_AIR_KEY, id.Obj.AIR_ORB)
    :addRequirements(reqs.objreq_AirOrb:copy():setHighlightInInventory():setRightClick())

  self.step_FireBlock = LocStep:new(
    self,
    "Right-click the fire orb and use it on the middle recessed block.",
    id.Loc.LUC2_GT_GIANT_SKULL_BOTTOM_FIRE_KEY,
    wp(2526, 5834)
  )
    :addLocIcon(id.Loc.LUC2_GT_GIANT_SKULL_BOTTOM_FIRE_KEY, id.Obj.FIRE_ORB)
    :addRequirements(reqs.objreq_FireOrb:copy():setHighlightInInventory():setRightClick())

  self.step_EarthBlock = LocStep:new(
    self,
    "Right-click the earth orb and use it on the western recessed block.",
    id.Loc.LUC2_GT_GIANT_SKULL_BOTTOM_EARTH_KEY,
    wp(2520, 5837)
  )
    :addLocIcon(id.Loc.LUC2_GT_GIANT_SKULL_BOTTOM_EARTH_KEY, id.Obj.EARTH_ORB)
    :addRequirements(reqs.objreq_EarthOrb:copy():setHighlightInInventory():setRightClick())

  self.step_WaterBlock = LocStep:new(
    self,
    "Right-click the water orb and use it on the recessed block on the skull.",
    id.Loc.LUC2_GT_MAIN_SKULL_BOTTOM_WATER_KEY,
    wp(2526, 5828, 2)
  )
    :addLocIcon(id.Loc.LUC2_GT_MAIN_SKULL_BOTTOM_WATER_KEY, id.Obj.WATER_ORB)
    :addRequirements(reqs.objreq_WaterOrb:copy():setHighlightInInventory():setRightClick())

  self.step_JumpDownWallTop = LocStep:new(self, "Jump-down the wall.", id.Loc.LUC2_GT_CLIMB_TRIGGER):allowMultipleHighlights(false)

  self.step_RemoveWeapons = Step:new(self, "Remove any items from your main hand and offhand equipment slots.")
  self.step_EnterSkullNoseEarth = LocStep:new(self, "Enter the eastern skull nose.", id.Loc.LUC2_GT_SKULL_NOSE1, wp(2533, 5839))
  self.step_PlaceEarthKey =
    LocStep
      :new(self, "Use the earth key on the door lock at the end of the tunnel.", id.Loc.LUC2_GT_TUNNEL_LOCK_EMPTY_EARTH, wp(2604, 5862))
      :addRequirements(reqs.objreq_EarthKey)
      :addIcon(id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_EARTH)

  self.step_ExitEarthTunnel =
    LocStep:new(self, "Leave via the cavern hole where you entered.", id.Loc.LUC2_GUTHIX_TEMPLE_FLOOR_LIGHT, wp(2607, 5871)):setMaxRange(5)

  self.step_EnterSkullNoseWater = LocStep:new(self, "Enter the middle skull nose.", id.Loc.LUC2_GT_SKULL_NOSE2, wp(2527, 5836))
  self.step_PlaceWaterKey =
    LocStep
      :new(self, "Use the water key on the door lock at the end of the tunnel.", id.Loc.LUC2_GT_TUNNEL_LOCK_EMPTY_WATER, wp(2574, 5839))
      :addRequirements(reqs.objreq_WaterKey)
      :addIcon(id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_WATER)

  self.step_ExitWaterTunnel =
    LocStep:new(self, "Leave via the cavern hole where you entered.", id.Loc.LUC2_GUTHIX_TEMPLE_FLOOR_LIGHT, wp(2590, 5849)):setMaxRange(5)

  self.step_EnterSkullNoseAir = LocStep:new(self, "Enter the western skull nose.", id.Loc.LUC2_GT_SKULL_NOSE3, wp(2521, 5839))
  self.step_PlaceAirKey =
    LocStep:new(self, "Use the air key on the door lock at the end of the tunnel.", id.Loc.LUC2_GT_TUNNEL_LOCK_EMPTY_AIR, wp(2584, 5863))
      :addRequirements(reqs.objreq_AirKey)
      :addIcon(id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_AIR)

  self.step_ExitAirTunnel =
    LocStep:new(self, "Leave via the cavern hole where you entered.", id.Loc.LUC2_GUTHIX_TEMPLE_FLOOR_LIGHT, wp(2573, 5881)):setMaxRange(5)

  self.step_PlaceFireKey =
    LocStep:new(self, "Use the fire key on the recessed block on the skull.", id.Loc.LUC2_GT_MAIN_SKULL_BOTTOM_WATER_KEY, wp(2526, 5828, 2))
      :addRequirements(reqs.objreq_FireKey)
      :addIcon(id.Obj.LUC2_GUTHIX_TEMPLE_ELEMENTAL_KEY_FIRE)

  self.step_PuzzleOpenTempleSolution = ConditionalStep:new(self, self.step_SearchCube)
    :addStep(Logic.NOR(reqs.objreq_AirKey, VarRequirement:new(var_AirKeyPlaced, 1)), self.step_AirBlock)
    :addStep(Logic.NOR(reqs.objreq_FireKey, VarRequirement:new(var_FireKeyPlaced, 1)), self.step_FireBlock)
    :addStep(Logic.NOR(reqs.objreq_EarthKey, VarRequirement:new(var_EarthKeyPlaced, 1)), self.step_EarthBlock)
    :addStep(
      Logic.AND(reqs.zonereq_InGuthixCavern0Floor, reqs.logicreq_NeedUpperCavernKeys, Logic.NOT(reqs.zonereq_InElementalTunnelArea)),
      self.step_ClimbUpBottomWall
    )
    :addStep(
      Logic.AND(
        Logic.NOT(reqs.zonereq_InGuthixCavern2Floor),
        reqs.logicreq_NeedUpperCavernKeys,
        Logic.NOT(reqs.zonereq_InElementalTunnelArea)
      ),
      self.step_ClimbUpMiddleWall
    )
    :addStep(Logic.NOR(reqs.objreq_WaterKey, VarRequirement:new(var_WaterKeyPlaced, 1)), self.step_WaterBlock)
    :addStep(
      Logic.AND(
        reqs.objreq_AirKey,
        reqs.objreq_WaterKey,
        reqs.objreq_EarthKey,
        reqs.objreq_FireKey,
        Logic.NOT(reqs.zonereq_InGuthixCavern0Floor)
      ),
      self.step_JumpDownWallTop
    )
    :addStep(reqs.wornreq_HandsFull, self.step_RemoveWeapons)
    :addStep(Logic.NOR(VarRequirement:new(var_EarthKeyPlaced, 1), reqs.zonereq_InEarthTunnel), self.step_EnterSkullNoseEarth)
    :addStep(Logic.AND(Logic.NOT(VarRequirement:new(var_EarthKeyPlaced, 1)), reqs.zonereq_InEarthTunnel), self.step_PlaceEarthKey)
    :addStep(reqs.zonereq_InEarthTunnel, self.step_ExitEarthTunnel)
    :addStep(Logic.NOR(VarRequirement:new(var_WaterKeyPlaced, 1), reqs.zonereq_InWaterTunnel), self.step_EnterSkullNoseWater)
    :addStep(Logic.AND(Logic.NOT(VarRequirement:new(var_WaterKeyPlaced, 1)), reqs.zonereq_InWaterTunnel), self.step_PlaceWaterKey)
    :addStep(reqs.zonereq_InWaterTunnel, self.step_ExitWaterTunnel)
    :addStep(Logic.NOR(VarRequirement:new(var_AirKeyPlaced, 1), reqs.zonereq_InAirTunnel), self.step_EnterSkullNoseAir)
    :addStep(Logic.AND(Logic.NOT(VarRequirement:new(var_AirKeyPlaced, 1)), reqs.zonereq_InAirTunnel), self.step_PlaceAirKey)
    :addStep(reqs.zonereq_InAirTunnel, self.step_ExitAirTunnel)
    :addStep(Logic.NOT(VarRequirement:new(var_FireKeyPlaced, 1)), self.step_PlaceFireKey)

  self.step_PuzzleOpenTempleContainer =
    PuzzleWrapperStep:new(self, self.step_PuzzleOpenTempleSolution, "Figure out how to use the orbs to open the Guthix Temple.")

  self.step_OpenTheGuthixTemple =
    ConditionalStep
      :new(self, self.step_EnterGuthixTempleThroughSkull, "Go through the cave system and tunnels to unlock the Guthix Temple.")
      :addStep(reqs.varreq_DruidRemainsNotSearched, self.step_SearchSkeleton)
      :addStep(reqs.varreq_FireOrbNotFound, self.step_ObtainFireOrb)
      :addStep(reqs.varreq_EarthOrbNotFound, self.step_ObtainEarthOrb)
      :addStep(reqs.varreq_AirOrbNotFound, self.step_SearchAirBrazier)
      :addStep(reqs.varreq_WaterOrbNotFound, self.step_SearchWaterBrazier)
      :addStep(
        Logic.OR(
          Logic.AND(Logic.NOT(reqs.objreq_AirOrb), VarRequirement:new(var_AirKeyPlaced), Logic.NOT(reqs.objreq_AirKey)),
          Logic.AND(Logic.NOT(reqs.objreq_WaterOrb), VarRequirement:new(var_WaterKeyPlaced), Logic.NOT(reqs.objreq_WaterKey)),
          Logic.AND(Logic.NOT(reqs.objreq_EarthOrb), VarRequirement:new(var_EarthKeyPlaced), Logic.NOT(reqs.objreq_EarthKey)),
          Logic.AND(Logic.NOT(reqs.objreq_FireOrb), VarRequirement:new(var_FireKeyPlaced), Logic.NOT(reqs.objreq_FireKey))
        ),
        self.step_ReobtainOrbs
      )
      :addStep(reqs.varreq_SkullDoorPuzzleActive, self.step_PuzzleOpenTempleContainer)
      :addStep(reqs.zonereq_InGuthixCavern0Floor, self.step_ClimbUpBottomWall)
      :addStep(Logic.NOT(reqs.zonereq_InGuthixCavern2Floor), self.step_ClimbUpMiddleWall)

  self.step_PuzzleDolmenSolution = DolmenPuzzle.solveStep(self)
  self.step_DoDolmens = PuzzleWrapperStep:new(
    self,
    self.step_PuzzleDolmenSolution,
    "Leave as much inventory space as possible for ingredients and dolmens.<br><br>Making use of your druid pouches, figure out what ingredients to add to the statues at the end of each corridor and then what to do with the items you receive."
  )
  self.step_DoDolmens = ConditionalStep:new(
    self,
    self.step_DoDolmens,
    "Complete the stone table to unlock the Guthix door. Leave as many inventory slots free as possible for ingredients and dolmens."
  )

  self.step_GuthixTemple = ConditionalStep:new(self, self.step_FinishTemplePart)
    :addStep(reqs.puzzlereq_DolmenIngredientsNeeded, self.step_ObtainDolmenIngredients)
    :addStep(Logic.NOT(reqs.zonereq_InGuthixTempleArea), self.step_EnterLightChasm)
    :addStep(Logic.NOT(reqs.zonereq_InGuthixTemple), self.step_OpenTheGuthixTemple)
    :addStep(Logic.NOT(reqs.puzzlereq_DolmensCompleted), self.step_DoDolmens)

  -- Stage 890, 900, 910 Steps
  self.step_TalkToIdriaFaladorFinish = guard_ReturnToAriksaeFalador(
    self.step_TalkToIdriaFalador
      :copy()
      :setText("Talk to Idria in Falador Castle.<br><br>Remember to talk to her afterwards for your XP reward.")
      :addRequirements(reqs.invreq_1Slot),
    "Talk to Idria in Falador Castle.<br><br>Remember to talk to her afterwards for your XP reward."
  )

  self.step_TalkToIdriaJas = NpcStep:new(self, "Talk to Idria at the Stone of Jas.", id.NPC.LUC2_IDRIA_JAS_ROOM, wp(2601, 5727))
    :addDialogStep("Yes, a teleport out of here would be good.")

  self.step_FinishQuest = ConditionalStep:new(self, self.step_TalkToIdriaFaladorFinish, "Talk to Idria to finish the quest.")
    :addStep(reqs.zonereq_InGuthixTemple, self.step_TalkToIdriaJas)

  do
    local step = self.step_CastNPCContactRecruitment
    local startUp = step.startUp
    function step:startUp()
      reqs.ifacereq_NPCContactPickerSeen:reset()
      startUp(self)
    end
  end

  do
    local step = self.step_RecruitMazchna
    local startUp = step.startUp
    function step:startUp()
      reqs.ifacereq_NPCContactPickerSeen:reset()
      startUp(self)
    end
  end

  do
    local step = self.step_RecruitDuradel
    local startUp = step.startUp
    function step:startUp()
      reqs.ifacereq_NPCContactPickerSeen:reset()
      startUp(self)
    end
  end

  do
    local step = self.step_RecruitTurael
    local startUp = step.startUp
    function step:startUp()
      reqs.ifacereq_NPCContactPickerSeen:reset()
      startUp(self)
    end
  end

  do
    local step = self.step_InterrogateSpyRequirementReset
    local startUp = step.startUp
    function step:startUp()
      reqs.textreq_Dog:reset()
      reqs.textreq_Juice:reset()
      reqs.textreq_Torture:reset()
      startUp(self)
    end
  end

  do
    local step = self.step_TalkToMovarioResetOptions
    local startUp = step.startUp
    function step:startUp()
      reqs.textreq_LucienJas:reset()
      reqs.textreq_PurposeJas:reset()
      reqs.textreq_StandJas:reset()
      reqs.textreq_WhatJas:reset()
      startUp(self)
    end
  end

  do
    local step = self.step_TalkToLucienResetOptions
    local startUp = step.startUp
    function step:startUp()
      reqs.textreq_LucienJas:reset()
      reqs.textreq_LucienDo:reset()
      reqs.textreq_LucienWhat:reset()
      reqs.textreq_LucienWhy:reset()
      startUp(self)
    end
  end
end

---@return table<integer, Step>
function WhileGuthixSleeps:loadSteps()
  return {
    [0] = self.step_Stage0_StartQuest,
    [10] = self.step_IvyAndThaeriskAndReldo,
    [15] = self.step_IvyAndThaeriskAndReldo,
    [20] = self.step_IvyAndThaeriskAndReldo,
    [30] = self.step_IvyAndThaeriskAndReldo,
    [40] = self.step_BroavSteps,
    [50] = self.step_BroavSteps,
    [60] = self.step_BroavSteps,
    [70] = self.step_BroavSteps,
    [80] = self.step_BroavSteps,
    [90] = self.step_MovariosBase,
    [100] = self.step_MovariosBase,
    [110] = self.step_MovariosBase,
    [120] = self.step_MovariosBase,
    [130] = self.step_MovariosBase,
    [135] = self.step_MovariosBase,
    [140] = self.step_MovariosBase,
    [150] = self.step_MovariosBase,
    [160] = self.step_MovariosBase,
    [170] = self.step_MovariosBase,
    [175] = self.step_MovariosBase,
    [180] = self.step_MovariosBase,
    [185] = self.step_MovariosBase,
    [190] = self.step_MovariosBase,
    [200] = self.step_MovariosBase,
    [210] = self.step_McGrubors,
    [220] = self.step_McGrubors,
    [230] = self.step_IdriaSeersVillage,
    [240] = self.step_CatchASpy,
    [250] = self.step_CatchASpy,
    [255] = self.step_CatchASpy,
    [260] = self.step_CatchASpy,
    [270] = self.step_CatchASpy,
    [280] = self.step_CatchASpy,
    [290] = self.step_CatchASpy,
    [300] = self.step_PlantSnapdragon,
    [310] = self.step_PlantSnapdragon,
    [320] = self.step_PlantSnapdragon,
    [330] = self.step_PlantSnapdragon,
    [340] = self.step_PlantSnapdragon,
    [350] = self.step_Recruitment,
    [360] = self.step_Recruitment,
    [370] = self.step_SuperTruthSerum,
    [380] = self.step_SuperTruthSerum,
    [390] = self.step_SuperTruthSerum,
    [400] = self.step_SuperTruthSerum,
    [410] = self.step_SuperTruthSerum,
    [420] = self.step_SuperTruthSerum,
    [430] = self.step_SuperTruthSerum,
    [440] = self.step_RecruitRemainingPeople,
    [450] = self.step_RecruitRemainingPeople,
    [460] = self.step_BlackKnightsFortress,
    [470] = self.step_BlackKnightsFortress,
    [480] = self.step_BlackKnightsFortress,
    [490] = self.step_BlackKnightsFortress,
    [500] = self.step_BlackKnightsFortress,
    [510] = self.step_BlackKnightsFortress,
    [520] = self.step_BlackKnightsFortress,
    [530] = self.step_BlackKnightsFortress,
    [540] = self.step_BlackKnightsFortress,
    [550] = self.step_BlackKnightsFortress,
    [570] = self.step_BlackKnightsFortress,
    [580] = self.step_BlackKnightsFortress,
    [590] = self.step_BlackKnightsFortress,
    [600] = self.step_BlackKnightsFortress,
    [610] = self.step_BlackKnightsFortress,
    [620] = self.step_BlackKnightsFortress,
    [630] = self.step_BlackKnightsFortress,
    [640] = self.step_BlackKnightsFortress,
    [650] = self.step_BlackKnightsFortress,
    [660] = self.step_BlackKnightsFortress,
    [670] = self.step_WildernessCutscene,
    [680] = self.step_WildernessCutscene,
    [690] = self.step_GuthixTemple,
    [700] = self.step_GuthixTemple,
    [710] = self.step_GuthixTemple,
    [720] = self.step_GuthixTemple,
    [730] = self.step_GuthixTemple,
    [740] = self.step_GuthixTemple,
    [750] = self.step_GuthixTemple,
    [760] = self.step_GuthixTemple,
    [770] = self.step_GuthixTemple,
    [780] = self.step_GuthixTemple,
    [790] = self.step_GuthixTemple,
    [800] = self.step_GuthixTemple,
    [810] = self.step_GuthixTemple,
    [820] = self.step_GuthixTemple,
    [830] = self.step_GuthixTemple,
    [840] = self.step_GuthixTemple,
    [850] = self.step_GuthixTemple,
    [860] = self.step_GuthixTemple,
    [870] = self.step_GuthixTemple,
    [880] = self.step_GuthixTemple,
    [885] = self.step_GuthixTemple,
    [890] = self.step_FinishQuest,
    [900] = self.step_FinishQuest,
    [910] = self.step_FinishQuest,
  }
end

---@return Section[]
function WhileGuthixSleeps:getSections()
  return {
    Section:new("The Cover Story", {
      self.step_Stage0_StartQuest,
      self.step_TalkToIvy,
      self.step_IvyAndThaeriskAndReldo,
    }, {
      self.reqs.combatreq_CombatGear,
    }),
    Section:new("Movario's Base", {
      self.step_CatchBroav,
      self.step_ObtainLaundry,
      self.step_FindMovariosBase,
      self.step_EnterMovariosBase,
      self.step_ElectricityRoom,
      self.step_ExploreMovariosBase,
      self.step_LeaveMovariosBase,
    }, {
      self.reqs.logicreq_LogsOrHatchet,
      self.reqs.objreq_Knife,
      self.reqs.objreq_LaundryBribe,
      self.reqs.objreq_DoorRunes,
      self.reqs.combatreq_CombatGear,
    }, {
      self.reqs.combatreq_Food,
      self.reqs.invreq_8Slots,
    }),
    Section:new("Spy Interrogation", {
      self.step_ReturnToThaeriskInTaverley,
      self.step_McGrubors,
      self.step_IdriaSeersVillage,
      self.step_CatchASpy,
      self.step_PlantSnapdragon,
      self.step_Recruitment,
      self.step_SuperTruthSerum,
    }, {
      self.reqs.combatreq_CombatGear,
      self.reqs.objreq_ObtainSnapdragon,
      self.reqs.objreq_LanternLens,
      self.reqs.objreq_ObtainPinkDye,
      self.reqs.objreq_SeedDibber,
      self.reqs.objreq_Charcoal,
      self.reqs.objreq_Papyrus,
    }, {
      self.reqs.spellreq_NPCContactx3,
      self.reqs.combatreq_Food,
    }),
    Section:new("Into the Fortress", {
      self.step_RecruitRemainingPeople,
      self.step_EnterEliteRoom,
      self.step_KillEliteBlackKnightsOverview,
      self.step_SquallBase,
      self.step_TalkToAkrisaeAboutLuciensBase,
      self.step_WildernessCutscene,
    }, {
      self.reqs.spellreq_NPCContact,
      self.reqs.logicreq_CanEnterFortress,
      self.reqs.combatreq_TwoStylesOrNecro,
      self.reqs.objreq_DeathRune,
      self.reqs.objreq_LawRune,
      self.reqs.logicreq_ChargeOrb,
      self.reqs.invreq_11Slots,
    }, {
      self.reqs.combatreq_Food,
    }),
    Section:new("The Temple of Guthix", {
      self.step_EnterLightChasm,
      self.step_OpenTheGuthixTemple,
      self.step_DoDolmens,
      self.step_ObtainDolmenIngredients,
    }, {
      self.reqs.objreq_SapphireLantern,
      self.reqs.objreq_DagonHaiEquipped,
      self.reqs.objreq_DruidRequirements,
      self.reqs.invreq_6Slots,
      self.reqs.objreq_Chisel,
      self.reqs.objreq_Spade,
      self.reqs.objreq_Hammer,
    }, {
      self.reqs.objreq_GamesNecklace,
    }),
    Section:new("The Stone of Jas", {
      self.step_FinishTemplePart,
      self.step_FinishQuest,
    }, {
      self.reqs.combatreq_TwoStylesOrNecro,
    }, {
      self.reqs.combatreq_Food,
      self.reqs.objreq_SuperRestore,
    }),
  }
end

---@return Reward[]
function WhileGuthixSleeps:getRewards()
  return {
    Reward:questPoints(5),
    Reward:item("coins", 5000, id.Obj.COINS),
    Reward:item("Lump of dragon metal", 1, id.Obj.LUC2_DRAGONPLATE_PIECE3),
    Reward:new("Talk to Idria to receive 4 x 100,000 XP in any skill over level 65"),
    Reward:new("Opportunity to loot Movario's base"),
    Reward:new("Opportunity to fight tormented demons and gain dragon metal drops"),
  }
end

return WhileGuthixSleeps
