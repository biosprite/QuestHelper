local Coords = require("src/coords")
local wp = Coords.worldPoint
local Data = {}

------ ITEMS --------------------------------------------------------------------------------------------------------------
Data.obj_BlackenedCrystal = id.Obj.MOURNING_CRYSTAL_SAMPLE
Data.obj_BlueCrystal = id.Obj.MOURNING_CRYSTAL_BLUE
Data.obj_CyanCrystal = id.Obj.MOURNING_CRYSTAL_CYAN
Data.obj_DeathTalisman = id.Obj.DEATH_TALISMAN
Data.obj_FracturedCrystalH = id.Obj.MOURNING_FRACTURED_CRYSTAL_1
Data.obj_FracturedCrystalV = id.Obj.MOURNING_FRACTURED_CRYSTAL_2
Data.obj_GasMask = id.Obj.GASMASK
Data.obj_HandMirror = id.Obj.MOURNING_MIRROR
Data.obj_MournerBoots = id.Obj.MOURNING_MOURNER_BOOTS
Data.obj_MournerCloak = id.Obj.MOURNING_MOURNER_CLOAK
Data.obj_MournerGloves = id.Obj.MOURNING_MOURNER_GLOVES
Data.obj_MournerLegs = id.Obj.MOURNING_MOURNER_LEGS
Data.obj_MournerNewKey = id.Obj.MOURNING_EXCAVATION_KEY
Data.obj_MournerTop = id.Obj.MOURNING_MOURNER_TOP
Data.obj_NewlyMadeCrystal = id.Obj.MOURNING_CRYSTAL_NEW_SAMPLE
Data.obj_PoweredCrystal = id.Obj.MOURNING_CRYSTAL_NEW_POWERED
Data.obj_Rope = id.Obj.ROPE
Data.obj_YellowCrystal = id.Obj.MOURNING_CRYSTAL_YELLOW

-- Dwarf items
Data.obj_BabyDragonBones = id.Obj.BABYDRAGON_BONES
Data.obj_BallOfWool = id.Obj.BALL_OF_WOOL
Data.obj_BronzeBar = id.Obj.BRONZE_BAR
Data.obj_BronzeMedHelm = id.Obj.BRONZE_MED_HELM
Data.obj_BucketOfMilk = id.Obj.BUCKET_MILK
Data.obj_CakeTin = id.Obj.CAKE_TIN
Data.obj_Cheese = id.Obj.CHEESE
Data.obj_Chisel = id.Obj.CHISEL
Data.obj_CookedMeat = id.Obj.COOKED_MEAT
Data.obj_Egg = id.Obj.EGG
Data.obj_FaceMask = id.Obj.SLAYER_FACEMASK
Data.obj_FishingRod = id.Obj.FISHING_ROD
Data.obj_Flax = id.Obj.FLAX
Data.obj_GoldRing = id.Obj.GOLD_RING
Data.obj_Hammer = id.Obj.HAMMER
Data.obj_IronHatchet = id.Obj.IRON_AXE
Data.obj_IronNails = id.Obj.NAILS_IRON
Data.obj_IronPickaxe = id.Obj.IRON_PICKAXE
Data.obj_JugOfWine = id.Obj.JUG_WINE
Data.obj_Kebab = id.Obj.KEBAB
Data.obj_Knife = id.Obj.KNIFE
Data.obj_LeatherBoots = id.Obj.LEATHER_BOOTS
Data.obj_LeatherGloves = id.Obj.LEATHER_GLOVES
Data.obj_LobsterPot = id.Obj.LOBSTER_POT
Data.obj_Lockpick = id.Obj.LOCKPICK
Data.obj_NecklaceMould = id.Obj.NECKLACE_MOULD
Data.obj_Needle = id.Obj.NEEDLE
Data.obj_OakLogs = id.Obj.OAK_LOGS
Data.obj_PieDish = id.Obj.PIEDISH
Data.obj_Plank = id.Obj.WOODPLANK
Data.obj_PotOfFlour = id.Obj.POT_FLOUR
Data.obj_PotatoCactus = id.Obj.CACTUS_POTATO
Data.obj_Potatoes10 = id.Obj.SACK_POTATO_10
Data.obj_PureEssence = id.Obj.BLANKRUNE_HIGH
Data.obj_Redberries = id.Obj.REDBERRIES
Data.obj_RottenTomato = id.Obj.ROTTEN_TOMATO
Data.obj_Shears = id.Obj.SHEARS
Data.obj_Skull = id.Obj.SKULL
Data.obj_Spade = id.Obj.SPADE
Data.obj_SwampPaste = id.Obj.SWAMPPASTE
Data.obj_Thread = id.Obj.THREAD
Data.obj_Tinderbox = id.Obj.TINDERBOX
Data.obj_UnicornHornDust = id.Obj.UNICORN_HORN_DUST
Data.obj_VialOfWater = id.Obj.VIAL_WATER
Data.obj_WhiteApron = id.Obj.WHITE_APRON
Data.obj_WhiteBerries = id.Obj.WHITE_BERRIES

Data.dwarfItems = {
  { key = "BabyDragonBones", name = "Baby dragon bones", id = Data.obj_BabyDragonBones },
  { key = "BallOfWool", name = "Ball Of Wool", id = Data.obj_BallOfWool },
  { key = "BronzeBar", name = "Bronze Bar", id = Data.obj_BronzeBar },
  { key = "BronzeMedHelm", name = "Bronze med helm", id = Data.obj_BronzeMedHelm },
  { key = "BucketOfMilk", name = "Bucket Of Milk", id = Data.obj_BucketOfMilk },
  { key = "CakeTin", name = "Cake Tin", id = Data.obj_CakeTin },
  { key = "Cheese", name = "Cheese", id = Data.obj_Cheese },
  { key = "Chisel", name = "Chisel", id = Data.obj_Chisel },
  { key = "CookedMeat", name = "Cooked Meat", id = Data.obj_CookedMeat },
  { key = "Egg", name = "Egg", id = Data.obj_Egg },
  { key = "FaceMask", name = "Face mask", id = Data.obj_FaceMask },
  { key = "FishingRod", name = "Fishing Rod", id = Data.obj_FishingRod },
  { key = "Flax", name = "Flax", id = Data.obj_Flax },
  { key = "GoldRing", name = "Gold Ring", id = Data.obj_GoldRing },
  { key = "Hammer", name = "Hammer", id = Data.obj_Hammer },
  { key = "IronHatchet", name = "Iron hatchet", id = Data.obj_IronHatchet },
  { key = "IronNails", name = "Iron nails", id = Data.obj_IronNails },
  { key = "IronPickaxe", name = "Iron Pickaxe", id = Data.obj_IronPickaxe },
  { key = "JugOfWine", name = "Jug of wine", id = Data.obj_JugOfWine },
  { key = "Kebab", name = "Kebab", id = Data.obj_Kebab },
  { key = "Knife", name = "Knife", id = Data.obj_Knife },
  { key = "LeatherBoots", name = "Leather Boots", id = Data.obj_LeatherBoots },
  { key = "LeatherGloves", name = "Leather Gloves", id = Data.obj_LeatherGloves },
  { key = "LobsterPot", name = "Lobster Pot", id = Data.obj_LobsterPot },
  { key = "Lockpick", name = "Lockpick", id = Data.obj_Lockpick },
  { key = "NecklaceMould", name = "Necklace Mould", id = Data.obj_NecklaceMould },
  { key = "Needle", name = "Needle", id = Data.obj_Needle },
  { key = "OakLogs", name = "Oak Logs", id = Data.obj_OakLogs },
  { key = "PieDish", name = "Pie Dish", id = Data.obj_PieDish },
  { key = "Plank", name = "Plank", id = Data.obj_Plank },
  { key = "PotOfFlour", name = "Pot Of Flour", id = Data.obj_PotOfFlour },
  { key = "PotatoCactus", name = "Potato cactus", id = Data.obj_PotatoCactus },
  { key = "Potatoes10", name = "Potatoes (10)", id = Data.obj_Potatoes10 },
  { key = "PureEssence", name = "Pure essence", id = Data.obj_PureEssence },
  { key = "Redberries", name = "Redberries", id = Data.obj_Redberries },
  { key = "Rope", name = "Rope", id = Data.obj_Rope },
  { key = "RottenTomato", name = "Rotten Tomato", id = Data.obj_RottenTomato },
  { key = "Shears", name = "Shears", id = Data.obj_Shears },
  { key = "Skull", name = "Skull", id = Data.obj_Skull },
  { key = "Spade", name = "Spade", id = Data.obj_Spade },
  { key = "SwampPaste", name = "Swamp Paste", id = Data.obj_SwampPaste },
  { key = "Thread", name = "Thread", id = Data.obj_Thread },
  { key = "Tinderbox", name = "Tinderbox", id = Data.obj_Tinderbox },
  { key = "UnicornHornDust", name = "Unicorn horn dust", id = Data.obj_UnicornHornDust },
  { key = "VialOfWater", name = "Vial of water", id = Data.obj_VialOfWater },
  { key = "WhiteApron", name = "White Apron", id = Data.obj_WhiteApron },
  { key = "WhiteBerries", name = "White berries", id = Data.obj_WhiteBerries },
}
Data.dwarfRandomCategories = { "Key", "Book", "Ticket" }

------ NPCS ----------------------------------------------------------------------------------------------------------------
Data.npc_Arianwyn = { id = { id.NPC.REGICIDE_GOOD_ELF3, id.NPC.WTL_ARIANWYN_0 }, loc = wp(2352, 3171, 1) }
Data.npc_Eluned = { id = id.NPC.ROVING_FEMALE_WOODELF_TEMP, loc = wp(2352, 3172, 0) }
Data.npc_HeadMourner = { id = id.NPC.MOURNER_HIDEOUT_HEAD_MOURNER, loc = wp(2042, 4630, 0) }
Data.npc_Thorgel = { id = id.NPC.MOURNING_DEATHALTER_DWARF_VIS, loc = wp(1860, 4641, 0) }

------ OBJECTS -------------------------------------------------------------------------------------------------------------
Data.loc_BankBooth = { id = id.Loc.AREA_ARDOUGNE_BANK_BOOTH }
Data.loc_BlackCrystal = { id = id.Loc.MOURNING_TEMPLE_OBSIDIAN_CRYSTAL_DEAD, loc = wp(1909, 4639, 2) }
Data.loc_Chest1 = {
  id = { id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_2_CLOSED, id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_2_OPEN },
  loc = wp(1917, 4613, 1),
}
Data.loc_Chest2 = {
  id = { id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_3_CLOSED, id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_3_OPEN },
  loc = wp(1917, 4665, 1),
}
Data.loc_Chest3 = {
  id = { id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_5_CLOSED, id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_5_OPEN },
  loc = wp(1880, 4659, 0),
}
Data.loc_Chest4 = {
  id = { id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_4_CLOSED, id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_4_OPEN },
  loc = wp(1858, 4613, 0),
}
Data.loc_Chest5 = {
  id = { id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_6_CLOSED, id.Loc.MOURNING_TEMPLE_LIGHT_PARTS_6_OPEN },
  loc = wp(1910, 4622, 0),
}
Data.loc_Collector = { id = id.Loc.MOURNING_TEMPLE_LIGHT_WALL_COLLECTOR, loc = wp(1913, 4639, 1) }
Data.loc_DeathAltar = { id = id.Loc.DEATH_ALTAR, loc = wp(2204, 4835, 0) }
Data.loc_DeathAltarExit = { id = id.Loc.DEATHTEMPLE_EXIT_PORTAL, loc = wp(2208, 4829, 0) }
Data.loc_DeathRuins = { id = id.Loc.DEATHTEMPLE_RUINED, loc = wp(1860, 4638, 0) }
Data.loc_FinalStairsBottom = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_BASE, loc = wp(1883, 4636, 0) }
Data.loc_Lever = { id = id.Loc.MOURNING_TEMPLE_LIGHT_WALL_LEVER, loc = wp(1913, 4639, 1) }
Data.loc_LightDoorFinal = { id = id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, loc = { wp(1865, 4638, 0), wp(1865, 4639, 0), wp(1865, 4640, 0) } }
Data.loc_LightDoorFloor0BottomStairs = { id = id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, loc = wp(1885, 4637, 0) }
Data.loc_LightDoorFloor0NWEast =
  { id = { id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, id.Loc.MOURNING_DOOR_OF_LIGHT_YELLOW }, loc = wp(1863, 4665, 0) }
Data.loc_LightDoorFloor0NWSouth =
  { id = { id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, id.Loc.MOURNING_DOOR_OF_LIGHT_YELLOW }, loc = wp(1860, 4662, 0) }
Data.loc_LightDoorFloor0SWNorth =
  { id = { id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, id.Loc.MOURNING_DOOR_OF_LIGHT_CYAN }, loc = wp(1860, 4616, 0) }
Data.loc_LightDoorFloor0SENorth =
  { id = { id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, id.Loc.MOURNING_DOOR_OF_LIGHT_YELLOW }, loc = wp(1915, 4616, 0) }
Data.loc_LightDoorFloor0SEWest = {
  id = { id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, id.Loc.MOURNING_CRYSTAL_MAGENTA },
  loc = wp(1912, 4613, 0),
}
Data.loc_LightDoorFloor1NEWest = { id = id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, loc = wp(1912, 4665, 1) }
Data.loc_LightDoorFloor1SEWest = { id = id.Loc.MOURNING_DOOR_OF_LIGHT_WHITE, loc = wp(1912, 4613, 1) }
Data.loc_LowWall = { id = id.Loc.MOURNING_TEMPLE_WALL_JUMP, loc = wp(1883, 4620, 1) }
Data.loc_MainStairsBottom = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_BASE, loc = wp(1902, 4638, 0) }
Data.loc_MainStairsMiddle = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_TOP, loc = wp(1902, 4638, 1) }
Data.loc_MournerHQBackDoor = { id = { id.Loc.MOURNERSTEWDOOR_NORMAL, id.Loc.MOURNERSTEWDOOROPEN }, loc = wp(2551, 3328, 0) }
Data.loc_MournerHQFrontDoor = {
  id = { id.Loc.MOURNERSTEWDOOR_NORMAL, id.Loc.MOURNERSTEWDOOROPEN },
  loc = wp(2551, 3320, 0),
}
Data.loc_MournerHQHeadMournerDoorClosed = { id = id.Loc.MOURNER_HIDEOUT_DOOR2, loc = wp(2042, 4633, 0) }
Data.loc_MournerHQHeadMournerDoorOpen = { id = id.Loc.MOURNER_HIDEOUT_DOOR2_OPEN, loc = wp(2042, 4633, 0) }
Data.loc_MournerHQInnerDoorClosed = { id = id.Loc.AREA_ARDOUGNE_DOOR2_CLOSED, loc = wp(2546, 3325, 0) }
Data.loc_MournerHQInnerDoorOpen = { id = id.Loc.AREA_ARDOUGNE_DOOR2_OPEN, loc = wp(2546, 3325, 0) }
Data.loc_MournerHQKeyDoor = { id = id.Loc.MOURNER_HIDEOUT_DOOR4, loc = wp(2034, 4636, 0) }
Data.loc_MournerHQStairsTop = { id = id.Loc.AREA_ARDOUGNE_POSH_SPIRALSTAIRS_TOP, loc = wp(2544, 3326, 1) }
Data.loc_MournerHQTrapdoor = { id = id.Loc.MOURNING_HIDEOUT_TRAP_DOOR_NORMAL, loc = wp(2547, 3325, 0) }
Data.loc_NewKeyDesk = { id = id.Loc.MOURNING_OFFICE_TABLE, loc = wp(2042, 4630, 0) }
Data.loc_NorthLadderMiddle = { id = id.Loc.MOURNING_TEMPLE_LADDER_WALL, loc = wp(1898, 4667, 1) }
Data.loc_NorthLadderTop = { id = id.Loc.MOURNING_TEMPLE_LADDER_WALL_TOP, loc = wp(1898, 4667, 2) }
Data.loc_NorthStairsMiddle = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_BASE, loc = wp(1890, 4641, 1) }
Data.loc_NorthStairsTop = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_TOP, loc = wp(1891, 4642, 2) }
Data.loc_Rope = { id = { id.Loc.MOURNING_TEMPLE_WAY_ROPEMULTI, id.Loc.MOURNING_TEMPLE_WAY_ROPE }, loc = wp(1877, 4620, 0) }
Data.loc_RopeRock = { id = id.Loc.MOURNING_TEMPLE_WAY_DOWN, loc = wp(1876, 4620, 1) }
Data.loc_SouthLadderMiddle = { id = id.Loc.MOURNING_TEMPLE_LADDER_WALL, loc = wp(1898, 4610, 1) }
Data.loc_SouthLadderTop = { id = id.Loc.MOURNING_TEMPLE_LADDER_WALL_TOP, loc = wp(1898, 4611, 2) }
Data.loc_SouthStairsMiddle = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_BASE, loc = wp(1890, 4635, 1) }
Data.loc_SouthStairsTop = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_TOP, loc = wp(1891, 4636, 2) }
Data.loc_WallSupport1 = { id = id.Loc.MOURNING_TEMPLE_AGILITY_HANGING, loc = wp(1902, 4612, 1) }
Data.loc_WallSupport2 = { id = id.Loc.MOURNING_TEMPLE_AGILITY_HANGING, loc = wp(1910, 4612, 1) }
Data.loc_WestStairsMiddle = { id = id.Loc.MOURNING_TEMPLE_CIRCLE_STAIRS_TOP, loc = wp(1890, 4641, 1) }

---------------- TEMPLE OF LIGHT PILLARS -----------------------------------------------------------------------------------
Data.loc_PillarFinal = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_RED, loc = wp(1881, 4639, 0) }
Data.loc_Pillar1_1 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_BLUE_2, loc = wp(1860, 4665, 0) }
Data.loc_Pillar1_3 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_3 },
  loc = wp(1898, 4665, 0),
}
Data.loc_Pillar1_6 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT, loc = wp(1898, 4650, 0) }
Data.loc_Pillar1_7 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_1, loc = wp(1909, 4650, 0) }
Data.loc_Pillar1_10 = {
  id = {
    id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_GREEN_2,
    id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_2,
    id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_2,
  },
  loc = wp(1887, 4628, 0),
}
Data.loc_Pillar1_11 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT, loc = wp(1898, 4628, 0) }
Data.loc_Pillar1_12 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_1, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_1 },
  loc = wp(1909, 4628, 0),
}
Data.loc_Pillar1_14 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, loc = wp(1887, 4613, 0) }
Data.loc_Pillar1_16 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_BLUE_2, loc = wp(1915, 4613, 0) }
Data.loc_Pillar2_2 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_CYAN_3 },
  loc = wp(1887, 4665, 1),
}
Data.loc_Pillar2_3 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_3 },
  loc = wp(1898, 4665, 1),
}
Data.loc_Pillar2_5 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_2, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_CYAN_2 },
  loc = wp(1887, 4650, 1),
}
Data.loc_Pillar2_6 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE },
  loc = wp(1898, 4650, 1),
}
Data.loc_Pillar2_7 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_2, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_2 },
  loc = wp(1909, 4650, 1),
}
Data.loc_Pillar2_9 = {
  id = {
    id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_4,
    id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_4,
    id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_YELLOW_4,
  },
  loc = wp(1909, 4639, 1),
}
Data.loc_Pillar2_11 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE },
  loc = wp(1898, 4628, 1),
}
Data.loc_Pillar2_15 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_YELLOW_3 },
  loc = wp(1898, 4613, 1),
}
Data.loc_Pillar2_16 = {
  id = { id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_2, id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_BLUE_2 },
  loc = wp(1915, 4613, 1),
}
Data.loc_Pillar3_1 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_2, loc = wp(1860, 4665, 2) }
Data.loc_Pillar3_3 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, loc = wp(1898, 4665, 2) }
Data.loc_Pillar3_5 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, loc = wp(1887, 4650, 2) }
Data.loc_Pillar3_6 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT, loc = wp(1898, 4650, 2) }
Data.loc_Pillar3_8 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, loc = wp(1860, 4639, 2) }
Data.loc_Pillar3_10 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, loc = wp(1887, 4628, 2) }
Data.loc_Pillar3_11 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT, loc = wp(1898, 4628, 2) }
Data.loc_Pillar3_12 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_UP_WHITE_1, loc = wp(1909, 4628, 2) }
Data.loc_Pillar3_13 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_2, loc = wp(1860, 4613, 2) }
Data.loc_Pillar3_15 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_3, loc = wp(1898, 4613, 2) }
Data.loc_Pillar3_16 = { id = id.Loc.MOURNING_TEMPLE_PILLAR_LIGHT_2, loc = wp(1915, 4613, 2) }

return Data
