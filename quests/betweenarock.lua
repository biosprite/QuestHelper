return {
  id = "between_a_rock",
  title = "Between A Rock",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DWARFROCK_MAIN" },
  requirements = {
    quests = {
      { title = "Dwarf Cannon" },
      { title = "Fishing Contest" },
    },
    skills = {
      { level = 30, skill = "Defence" },
      { boostable = true, level = 40, skill = "Mining" },
      { boostable = true, level = 50, skill = "Smithing" },
    },
  },
  enemies = {
    { name = "Scorpion (level 14)" },
    { name = "Arzinian Being of Bordanzan (level 75 - 125)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "5000 Defence XP",
      "5000 Mining XP",
      "5000 Smithing XP",
      "1 x A Rune Pickaxe.",
      "Ability to Teleport to Dondakan's Rock using a Ring of Wealth.",
      "Access to Arzinian Mine.",
    },
  },
  sections = {
    { steps = { "talkToDondakan" }, name = "Starting off" },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 5 },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
      },
      recommended = {
        { id = 14759, name = "Teleport to Ice Mountain" },
      },
      steps = {
        "talkToEngineer",
        "talkToRolad",
        "enterDwarvenMine",
        "searchCart",
        "killScorpion",
        "mineRock",
        "returnToRolad",
        "readEntireBook",
      },
      name = "Research",
    },
    {
      requirements = {
        { id = 4, name = "Ammo mould" },
        { id = 2357, name = "Gold bar" },
      },
      steps = { "talkToDondakanWithBook", "useGoldBarOnDondakan", "makeGoldCannonball", "useGoldCannonballOnDondakan" },
      name = "Experiment",
    },
    {
      requirements = {
        { id = 2357, name = "Gold bars", quantity = 3 },
        { id = 2347, name = "Hammer" },
      },
      steps = { "readBookAgain", "talkToEngineerAgain", "useGoldBarOnAnvil", "talkToKhorvak", "assembleSchematic" },
      name = "Solving the schematic",
    },
    {
      requirements = {
        { id = 4567, name = "Gold helmet" },
        { name = "Schematic" },
        { id = 995, name = "Coins", quantity = 5 },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      steps = { "talkToDondakanWithHelmet", "mine6GoldOre", "talkToSecondFlame", "killAvatar", "finishQuest" },
      name = "Into the hard place",
    },
  },
  stepDefs = {
    assembleSchematic = {
      id = "assembleSchematic",
      requires = {
        { name = "Schematic" },
      },
      text = "Assemble the schematics.",
    },
    enterDwarfCave = {
      id = "enterDwarfCave",
      highlights = {
        { coords = { 2732, 3713, 0 }, kind = "object", name = "TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
      },
      text = "Travel to the Keldagrim south mines and talk to Dondakan there.",
    },
    enterDwarfCave2 = {
      id = "enterDwarfCave2",
      highlights = {
        { coords = { 2781, 10161, 0 }, kind = "object", name = "DWARF_CAVEWALL_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
      },
      text = "Travel to the Keldagrim south mines and talk to Dondakan there.",
    },
    enterDwarfCave2WithBook = {
      id = "enterDwarfCave2WithBook",
      highlights = {
        { coords = { 2781, 10161, 0 }, kind = "object", name = "DWARF_CAVEWALL_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 2357, name = "Gold bar" },
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Return to Dondakan with the book and a gold bar.",
    },
    enterDwarfCave2WithCannonball = {
      id = "enterDwarfCave2WithCannonball",
      highlights = {
        { coords = { 2781, 10161, 0 }, kind = "object", name = "DWARF_CAVEWALL_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 2, name = "Cannon ball" },
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Return to Dondakan with the book and the gold cannonball.",
    },
    enterDwarfCave2WithHelmet = {
      id = "enterDwarfCave2WithHelmet",
      highlights = {
        { coords = { 2781, 10161, 0 }, kind = "object", name = "DWARF_CAVEWALL_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 4567, name = "Gold helmet" },
        { name = "Schematic" },
        { name = "Any pickaxe" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      text = "Prepare for a fight, then return to Dondakan.",
    },
    enterDwarfCaveWithBook = {
      id = "enterDwarfCaveWithBook",
      highlights = {
        { coords = { 2732, 3713, 0 }, kind = "object", name = "TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 2357, name = "Gold bar" },
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Return to Dondakan with the book and a gold bar.",
    },
    enterDwarfCaveWithCannonball = {
      id = "enterDwarfCaveWithCannonball",
      highlights = {
        { coords = { 2732, 3713, 0 }, kind = "object", name = "TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 2, name = "Cannon ball" },
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Return to Dondakan with the book and the gold cannonball.",
    },
    enterDwarfCaveWithHelmet = {
      id = "enterDwarfCaveWithHelmet",
      highlights = {
        { coords = { 2732, 3713, 0 }, kind = "object", name = "TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 4567, name = "Gold helmet" },
        { name = "Schematic" },
        { name = "Any pickaxe" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      text = "Prepare for a fight, then return to Dondakan.",
    },
    enterDwarvenMine = {
      id = "enterDwarvenMine",
      highlights = {
        { coords = { 3019, 3450, 0 }, kind = "object", name = "FAI_DWARF_TRAPDOOR_DOWN" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Enter the Dwarven Mine.",
    },
    enterKhorvakRoom = {
      id = "enterKhorvakRoom",
      highlights = {
        { coords = { 2821, 3485, 0 }, kind = "object", name = "TUNNELSTAIRSTOP" },
      },
      text = "Talk to Khorvak under White Wolf Mountain.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
      },
      text = "Talk to Dondakan to finish the quest.",
    },
    goBackUpToRolad = {
      id = "goBackUpToRolad",
      highlights = {
        { coords = { 3019, 9850, 0 }, kind = "object", name = "LADDER_FROM_CELLAR_DIRECTIONAL" },
      },
      requires = {
        { id = 4573, name = "Pages" },
      },
      text = "Go back up to Rolad.",
    },
    killAvatar = {
      id = "killAvatar",
      highlights = {
        { coords = { 2375, 4953, 0 }, kind = "npc", name = "DWARF_ROCK_AVATAR_MAGE" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_MAGE_GREEN" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_MAGE_YELLOW" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_ARCHER" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_ARCHER_GREEN" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_ARCHER_YELLOW" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_WARRIOR" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_WARRIOR_GREEN" },
        { kind = "npc", name = "DWARF_ROCK_AVATAR_WARRIOR_YELLOW" },
      },
      requires = {
        { id = 4567, name = "Gold helmet" },
      },
      text = "Kill the avatar. Make sure to keep the gold ores in your inventory.",
    },
    killScorpion = {
      id = "killScorpion",
      highlights = {
        { coords = { 3043, 9796, 0 }, kind = "npc", name = "SCORPION" },
      },
      text = "Kill scorpions for a page.",
    },
    makeGoldCannonball = {
      id = "makeGoldCannonball",
      requires = {
        { id = 2357, name = "Gold bar" },
        { id = 4, name = "Ammo mould" },
      },
      text = "Use a gold bar on a furnace to make a gold cannonball.",
    },
    mine6GoldOre = {
      id = "mine6GoldOre",
      requires = {
        { name = "Any pickaxe" },
        { id = 4567, name = "Gold helmet" },
      },
      text = "Mine 6 gold ores. If you want the Avatar to be level 75 vs 125, get 15. Keep these in your inventory for the boss fight. Do not remove your gold helmet.",
    },
    mineRock = {
      id = "mineRock",
      highlights = {
        { kind = "object", name = "TINROCK2" },
        { kind = "object", name = "TINROCK1" },
        { kind = "object", name = "CLAYROCK1" },
        { kind = "object", name = "CLAYROCK2" },
        { kind = "object", name = "IRONROCK1" },
        { kind = "object", name = "IRONROCK2" },
        { kind = "object", name = "COPPERROCK2" },
        { kind = "object", name = "COPPERROCK1" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine low level rocks for a page.",
    },
    readBookAgain = {
      id = "readBookAgain",
      dialog = { "Yes." },
      requires = {
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Read the last page of the dwarven lore book again for a base schematic.",
    },
    readEntireBook = {
      id = "readEntireBook",
      requires = {
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Read the entire dwarven lore book.",
    },
    returnToRolad = {
      id = "returnToRolad",
      highlights = {
        { coords = { 3022, 3453, 0 }, kind = "npc", name = "DWARFROCK_ROLAD" },
      },
      requires = {
        { id = 4573, name = "Pages" },
      },
      substeps = {
        { id = "goBackUpToRolad" },
      },
      text = "Talk to Rolad again.",
    },
    searchCart = {
      id = "searchCart",
      highlights = {
        { kind = "object", name = "DWARFROCK_BOOK_CART" },
      },
      text = "Search the mine carts for a page.",
    },
    talkToBoatman = {
      id = "talkToBoatman",
      highlights = {
        { coords = { 2842, 10129, 0 }, kind = "tile" },
      },
      text = "Talk to the Dwarven Engineer in west Keldagrim.",
    },
    talkToBoatmanAgain = {
      id = "talkToBoatmanAgain",
      highlights = {
        { coords = { 2842, 10129, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Schematic" },
        { id = 4574, name = "Base schematics" },
      },
      text = "Talk to the Dwarven Engineer in west Keldagrim.",
    },
    talkToDondakan = {
      id = "talkToDondakan",
      dialog = {
        "Why are you firing a cannon at a wall?",
        "So why were you trying to get through the rock again?",
        "Sounds interesting!",
        "Yes.",
      },
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
      },
      substeps = {
        { id = "enterDwarfCave" },
        { id = "enterDwarfCave2" },
        { id = "talkToFerryman" },
      },
      text = "Talk to Dondakan in the north of the mine.",
    },
    talkToDondakanAfterShot = {
      id = "talkToDondakanAfterShot",
      dialog = { "So you want to... fire me into the rock?", "I can't argue with that, shoot me in!" },
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
      },
      text = "Talk to Dondakan.",
    },
    talkToDondakanForEnd = {
      id = "talkToDondakanForEnd",
      dialog = { "Ready as I'll ever be." },
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 4567, name = "Gold helmet" },
        { name = "Any pickaxe" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      text = "Prepare for a fight, then return to Dondakan.",
    },
    talkToDondakanWithBook = {
      id = "talkToDondakanWithBook",
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
        { id = 4568, name = "Dwarven lore" },
      },
      substeps = {
        { id = "enterDwarfCaveWithBook" },
        { id = "enterDwarfCave2WithBook" },
        { id = "talkToFerrymanWithBook" },
      },
      text = "Return to Dondakan with the book and a gold bar.",
    },
    talkToDondakanWithHelmet = {
      id = "talkToDondakanWithHelmet",
      dialog = { "You may fire when ready!" },
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 4567, name = "Gold helmet" },
        { name = "Schematic" },
        { name = "Any pickaxe" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      substeps = {
        { id = "enterDwarfCaveWithHelmet" },
        { id = "enterDwarfCave2WithHelmet" },
        { id = "talkToFerrymanWithHelmet" },
        { id = "talkToDondakanForEnd" },
      },
      text = "Prepare for a fight, then return to Dondakan.",
    },
    talkToEngineer = {
      id = "talkToEngineer",
      highlights = {
        { coords = { 2870, 10199, 0 }, kind = "npc", name = "DWARFROCK_ENGINEER1" },
      },
      substeps = {
        { id = "travelBackWithFerryman" },
        { id = "talkToBoatman" },
        { id = "travelToKeldagrim" },
      },
      text = "Talk to the Dwarven Engineer in west Keldagrim.",
    },
    talkToEngineerAgain = {
      id = "talkToEngineerAgain",
      highlights = {
        { coords = { 2870, 10199, 0 }, kind = "npc", name = "DWARFROCK_ENGINEER1" },
      },
      requires = {
        { name = "Schematic" },
        { id = 4574, name = "Base schematics" },
      },
      substeps = {
        { id = "travelBackWithFerrymanAgain" },
        { id = "talkToBoatmanAgain" },
        { id = "travelToKeldagrimAgain" },
      },
      text = "Talk to the Dwarven Engineer in west Keldagrim.",
    },
    talkToFerryman = {
      id = "talkToFerryman",
      dialog = { "Yes please." },
      highlights = {
        { coords = { 2829, 10129, 0 }, kind = "npc", name = "DWARFROCK_FERRYMAN1" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
      },
      text = "Pay the Dwarven Ferryman 5 coins to travel across the water.",
    },
    talkToFerrymanWithBook = {
      id = "talkToFerrymanWithBook",
      dialog = { "Yes please." },
      highlights = {
        { coords = { 2829, 10129, 0 }, kind = "npc", name = "DWARFROCK_FERRYMAN1" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 2357, name = "Gold bar" },
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Return to Dondakan with the book and a gold bar.",
    },
    talkToFerrymanWithCannonball = {
      id = "talkToFerrymanWithCannonball",
      dialog = { "Yes please." },
      highlights = {
        { coords = { 2829, 10129, 0 }, kind = "npc", name = "DWARFROCK_FERRYMAN1" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 2, name = "Cannon ball" },
        { id = 4568, name = "Dwarven lore" },
      },
      text = "Return to Dondakan with the book and the gold cannonball.",
    },
    talkToFerrymanWithHelmet = {
      id = "talkToFerrymanWithHelmet",
      dialog = { "Yes please." },
      highlights = {
        { coords = { 2829, 10129, 0 }, kind = "npc", name = "DWARFROCK_FERRYMAN1" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 4567, name = "Gold helmet" },
        { name = "Schematic" },
        { name = "Any pickaxe" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      text = "Prepare for a fight, then return to Dondakan.",
    },
    talkToKhorvak = {
      id = "talkToKhorvak",
      dialog = { "No, I've had enough of buying drinks for people!" },
      highlights = {
        { coords = { 2867, 9876, 0 }, kind = "npc", name = "DWARFROCK_ENGINEER2" },
      },
      substeps = {
        { id = "enterKhorvakRoom" },
      },
      text = "Talk to Khorvak under White Wolf Mountain.",
    },
    talkToRolad = {
      id = "talkToRolad",
      dialog = { "I'll be back later." },
      highlights = {
        { coords = { 3022, 3453, 0 }, kind = "npc", name = "DWARFROCK_ROLAD" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Talk to Rolad at the Ice Mountain entrance to the Dwarven Mine. If you don't have an ammo mould, buy one from Nulodion whilst you're here.",
    },
    talkToSecondFlame = {
      id = "talkToSecondFlame",
      highlights = {
        { coords = { 2373, 4956, 0 }, kind = "object", name = "DWARF_FIREWALL_CENTRE_STRAIGHT" },
      },
      requires = {
        { id = 4567, name = "Gold helmet" },
      },
      text = "TALK to the central wall of flame.",
    },
    travelBackWithFerryman = {
      id = "travelBackWithFerryman",
      highlights = {
        { coords = { 2854, 10142, 0 }, kind = "npc", name = "DWARFROCK_FERRYMAN2" },
      },
      text = "Talk to the Dwarven Engineer in west Keldagrim.",
    },
    travelBackWithFerrymanAgain = {
      id = "travelBackWithFerrymanAgain",
      highlights = {
        { coords = { 2854, 10142, 0 }, kind = "npc", name = "DWARFROCK_FERRYMAN2" },
      },
      requires = {
        { name = "Schematic" },
        { id = 4574, name = "Base schematics" },
      },
      text = "Talk to the Dwarven Engineer in west Keldagrim.",
    },
    travelToKeldagrim = { id = "travelToKeldagrim", text = "Talk to the Dwarven Engineer in west Keldagrim." },
    travelToKeldagrimAgain = {
      id = "travelToKeldagrimAgain",
      requires = {
        { name = "Schematic" },
        { id = 4574, name = "Base schematics" },
      },
      text = "Talk to the Dwarven Engineer in west Keldagrim.",
    },
    useGoldBarOnAnvil = {
      id = "useGoldBarOnAnvil",
      dialog = { "Golden helmet.", "Yes." },
      highlights = {
        { coords = { 2869, 10202, 0 }, kind = "object", name = "DWARF_KELDAGRIM_ANVIL" },
      },
      requires = {
        { id = 2357, name = "Gold bars", quantity = 3 },
        { id = 2347, name = "Hammer" },
      },
      text = "Use 3 gold bars on an anvil to make a gold helmet.",
    },
    useGoldBarOnDondakan = {
      id = "useGoldBarOnDondakan",
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
        { id = 2357, kind = "item" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
      },
      text = "Use a gold bar on Dondakan.",
    },
    useGoldCannonballOnDondakan = {
      id = "useGoldCannonballOnDondakan",
      dialog = { "Yes, I'm sure this will crack open the rock." },
      highlights = {
        { coords = { 2822, 10167, 0 }, kind = "npc", name = "DWARFROCK_DONDAKAN" },
        { id = 2, kind = "item" },
      },
      requires = {
        { id = 2, name = "Cannon ball" },
      },
      substeps = {
        { id = "enterDwarfCaveWithCannonball" },
        { id = "enterDwarfCave2WithCannonball" },
        { id = "talkToFerrymanWithCannonball" },
      },
      text = "Use a gold cannon ball on Dondakan.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToDondakan",
          when = {
            { box = { 2816, 10139, 2878, 10176, 0 } },
          },
        },
        {
          id = "talkToFerryman",
          when = {
            { box = { 2814, 10121, 2884, 10139, 0 } },
          },
        },
        {
          id = "enterDwarfCave2",
          when = {
            { box = { 2762, 10123, 2804, 10164, 0 } },
          },
        },
        { id = "enterDwarfCave", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToEngineer",
          when = {
            {
              any = {
                { box = { 2816, 10177, 2943, 10239, 0 } },
                { box = { 2901, 10150, 2943, 10177, 0 } },
              },
            },
          },
        },
        {
          id = "talkToBoatman",
          when = {
            { box = { 2814, 10121, 2884, 10139, 0 } },
          },
        },
        {
          id = "travelBackWithFerryman",
          when = {
            { box = { 2816, 10139, 2878, 10176, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      trackerValue = 10,
    },
    { id = "talkToRolad", trackerValue = 20 },
    {
      rules = {
        {
          id = "goBackUpToRolad",
          when = {
            {
              all = {
                { box = { 2960, 9696, 3062, 9854, 0 } },
                { has = 4573 },
              },
            },
          },
        },
        {
          id = "returnToRolad",
          when = {
            {
              all = {
                { has = 4573 },
              },
            },
          },
        },
        {
          id = "mineRock",
          when = {
            {
              all = {
                { box = { 2960, 9696, 3062, 9854, 0 } },
                { has = 4570 },
                { has = 4569 },
              },
            },
          },
        },
        {
          id = "killScorpion",
          when = {
            {
              all = {
                { box = { 2960, 9696, 3062, 9854, 0 } },
                { has = 4570 },
              },
            },
          },
        },
        {
          id = "searchCart",
          when = {
            { box = { 2960, 9696, 3062, 9854, 0 } },
          },
        },
        { id = "enterDwarvenMine", when = {} },
      },
      trackerValue = 30,
    },
    { id = "readEntireBook", trackerValue = 40 },
    {
      rules = {
        {
          id = "talkToDondakanWithBook",
          when = {
            { box = { 2816, 10139, 2878, 10176, 0 } },
          },
        },
        {
          id = "talkToFerrymanWithBook",
          when = {
            { box = { 2814, 10121, 2884, 10139, 0 } },
          },
        },
        {
          id = "enterDwarfCave2WithBook",
          when = {
            { box = { 2762, 10123, 2804, 10164, 0 } },
          },
        },
        { id = "enterDwarfCaveWithBook", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "talkToDondakanAfterShot",
          when = {
            { eq = 1, varbit = "DWARFROCK_FIRED_GOLD_CANNONBALL" },
          },
        },
        {
          id = "useGoldCannonballOnDondakan",
          when = {
            {
              all = {
                { box = { 2816, 10139, 2878, 10176, 0 } },
                {
                  any = {
                    { has = 2 },
                    { eq = 1, varbit = "DWARFROCK_FIRED_GOLD_CANNONBALL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToFerrymanWithCannonball",
          when = {
            {
              all = {
                { box = { 2814, 10121, 2884, 10139, 0 } },
                {
                  any = {
                    { has = 2 },
                    { eq = 1, varbit = "DWARFROCK_FIRED_GOLD_CANNONBALL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterDwarfCave2WithCannonball",
          when = {
            {
              all = {
                { box = { 2762, 10123, 2804, 10164, 0 } },
                {
                  any = {
                    { has = 2 },
                    { eq = 1, varbit = "DWARFROCK_FIRED_GOLD_CANNONBALL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterDwarfCaveWithCannonball",
          when = {
            {
              any = {
                { has = 2 },
                { eq = 1, varbit = "DWARFROCK_FIRED_GOLD_CANNONBALL" },
              },
            },
          },
        },
        {
          id = "makeGoldCannonball",
          when = {
            { eq = 1, varbit = "DWARFROCK_GOLD_CANNONBALL" },
          },
        },
        {
          id = "useGoldBarOnDondakan",
          when = {
            { box = { 2816, 10139, 2878, 10176, 0 } },
          },
        },
        {
          id = "talkToFerrymanWithBook",
          when = {
            { box = { 2814, 10121, 2884, 10139, 0 } },
          },
        },
        {
          id = "enterDwarfCave2WithBook",
          when = {
            { box = { 2762, 10123, 2804, 10164, 0 } },
          },
        },
        { id = "enterDwarfCaveWithBook", when = {} },
      },
      trackerValue = 60,
    },
    { id = "talkToDondakanAfterShot", trackerValue = 70 },
    {
      rules = {
        {
          id = "talkToDondakanWithHelmet",
          when = {
            {
              all = {
                { eq = 1, varbit = "DWARFROCK_SCHEMATICS_SOLVED" },
                { has = 4567 },
                { box = { 2816, 10139, 2878, 10176, 0 } },
              },
            },
          },
        },
        {
          id = "talkToFerrymanWithHelmet",
          when = {
            {
              all = {
                { eq = 1, varbit = "DWARFROCK_SCHEMATICS_SOLVED" },
                { has = 4567 },
                { box = { 2814, 10121, 2884, 10139, 0 } },
              },
            },
          },
        },
        {
          id = "enterDwarfCave2WithHelmet",
          when = {
            {
              all = {
                { eq = 1, varbit = "DWARFROCK_SCHEMATICS_SOLVED" },
                { has = 4567 },
                { box = { 2762, 10123, 2804, 10164, 0 } },
              },
            },
          },
        },
        {
          id = "enterDwarfCaveWithHelmet",
          when = {
            {
              all = {
                { eq = 1, varbit = "DWARFROCK_SCHEMATICS_SOLVED" },
                { has = 4567 },
              },
            },
          },
        },
        {
          id = "useGoldBarOnAnvil",
          when = {
            {
              all = {
                { eq = 1, varbit = "DWARFROCK_SCHEMATICS_SOLVED" },
              },
            },
          },
        },
        {
          id = "assembleSchematic",
          when = {
            {
              all = {
                { has = 4574 },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "assembleSchematic",
          when = {
            {
              all = {
                { has = 4574 },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToKhorvak",
          when = {
            {
              all = {
                { has = 4574 },
                { UNSUPPORTED = true },
                { box = { 2815, 9856, 2880, 9888, 0 } },
              },
            },
          },
        },
        {
          id = "enterKhorvakRoom",
          when = {
            {
              all = {
                { has = 4574 },
                { UNSUPPORTED = true },
                { has = 4567 },
              },
            },
          },
        },
        {
          id = "useGoldBarOnAnvil",
          when = {
            {
              all = {
                { has = 4574 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToEngineerAgain",
          when = {
            {
              all = {
                { has = 4574 },
                {
                  any = {
                    { box = { 2816, 10177, 2943, 10239, 0 } },
                    { box = { 2901, 10150, 2943, 10177, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToBoatmanAgain",
          when = {
            {
              all = {
                { has = 4574 },
                { box = { 2814, 10121, 2884, 10139, 0 } },
              },
            },
          },
        },
        {
          id = "travelBackWithFerrymanAgain",
          when = {
            {
              all = {
                { has = 4574 },
                { box = { 2816, 10139, 2878, 10176, 0 } },
              },
            },
          },
        },
        {
          id = "travelToKeldagrimAgain",
          when = {
            { has = 4574 },
          },
        },
        { id = "readBookAgain", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "killAvatar",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSecondFlame",
          when = {
            {
              all = {
                { box = { 2306, 4928, 2440, 4990, 0 } },
                { has = 444, quantity = 6 },
              },
            },
          },
        },
        {
          id = "mine6GoldOre",
          when = {
            { box = { 2306, 4928, 2440, 4990, 0 } },
          },
        },
        { id = "talkToDondakanForEnd", when = {} },
      },
      trackerValue = 90,
    },
    { id = "finishQuest", trackerValue = 100 },
  },
  spec = "1.0",
}
