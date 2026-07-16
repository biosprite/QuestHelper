return {
  id = "waterfall_quest",
  title = "Waterfall Quest",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "WATERFALL_QUEST" },
  itemsRequired = {
    { id = 954, name = "Rope" },
    { id = 556, name = "Air runes", quantity = 6 },
    { id = 557, name = "Earth runes", quantity = 6 },
    { id = 555, name = "Water runes", quantity = 6 },
  },
  recommended = {
    items = {
      { id = 3867, name = "Games necklace" },
      { name = "Food", quantity = -1 },
    },
  },
  enemies = {
    { name = "Able to survive enemies up to level 86 attacking you" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "13750 Strength XP", "13750 Attack XP", "2 x Diamonds", "2 x Gold Bars", "40 x Mithril Seeds" },
  },
  sections = {
    {
      requirements = {
        { id = 954, name = "Rope" },
      },
      steps = { "topStep" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 954, name = "Rope" },
      },
      steps = {
        "boardRaft",
        "talkToHudon",
        "useRopeOnRock",
        "useRopeOnTree",
        "getInBarrel",
        "goUpstairsHadley",
        "searchBookcase",
        "readBook",
      },
      name = "Investigate",
    },
    {
      steps = { "enterGnomeDungeon", "searchGnomeCrate", "enterGnomeDoor", "talkToGolrie" },
      name = "Get Glarial's Pebble",
    },
    {
      steps = { "usePebble", "searchGlarialChest", "searchGlarialCoffin" },
      name = "Loot Glarial's tomb",
    },
    {
      requirements = {
        { id = 954, name = "Rope" },
        { id = 556, name = "Air runes", quantity = 6 },
        { id = 557, name = "Earth runes", quantity = 6 },
        { id = 555, name = "Water runes", quantity = 6 },
        { name = "Glarial's urn" },
        { id = 295, name = "Glarial's amulet" },
      },
      steps = {
        "getFinalItems",
        "boardRaftFinal",
        "useRopeOnRockFinal",
        "useRopeOnTreeFinal",
        "equipAmulet",
        "enterFalls",
        "searchFallsCrate",
        "useKeyOnFallsDoor",
        "useRunes",
        "useUrnOnChalice",
      },
      name = "Put Glarial to rest",
    },
  },
  shared = {
    getGlarialStuff = {
      rules = {
        {
          id = "searchGlarialCoffin",
          when = {
            {
              all = {
                { has = 295 },
                { box = { 2524, 9801, 2557, 9849, 0 } },
              },
            },
          },
        },
        {
          id = "searchGlarialChest",
          when = {
            { box = { 2524, 9801, 2557, 9849, 0 } },
          },
        },
        { id = "usePebble", when = {} },
      },
    },
    goGetPebble = {
      rules = {
        {
          id = "talkToGolrie",
          when = {
            { box = { 2502, 9576, 2523, 9593, 0 } },
          },
        },
        {
          id = "enterGnomeDoor",
          when = {
            {
              all = {
                { box = { 2497, 9552, 2559, 9593, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchGnomeCrate",
          when = {
            { box = { 2497, 9552, 2559, 9593, 0 } },
          },
        },
        {
          id = "leaveHouse",
          when = {
            { box = { 2516, 3424, 2520, 3431, 1 } },
          },
        },
        { id = "enterGnomeDungeon", when = {} },
      },
    },
    puttingToRest = {
      rules = {
        {
          id = "useUrnOnChalice",
          when = {
            { box = { 2599, 9890, 2608, 9916, 0 } },
          },
        },
        {
          id = "useRunes",
          when = {
            { box = { 2561, 9902, 2570, 9917, 0 } },
          },
        },
        {
          id = "useKeyOnFallsDoor",
          when = {
            {
              all = {
                { box = { 2556, 9861, 2595, 9920, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFallsCrate",
          when = {
            { box = { 2556, 9861, 2595, 9920, 0 } },
          },
        },
        {
          id = "enterFalls",
          when = {
            {
              all = {
                { box = { 2510, 3462, 2513, 3464, 0 } },
                { has = 295 },
              },
            },
          },
        },
        {
          id = "equipAmulet",
          when = {
            { box = { 2510, 3462, 2513, 3464, 0 } },
          },
        },
        {
          id = "useRopeOnTreeFinal",
          when = {
            { box = { 2512, 3465, 2513, 3475, 0 } },
          },
        },
        {
          id = "useRopeOnRockFinal",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        {
          id = "boardRaftFinal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 295 },
                { has = 556, quantity = 6 },
                { has = 557, quantity = 6 },
                { has = 555, quantity = 6 },
                { has = 954 },
              },
            },
          },
        },
        { id = "getFinalItems", when = {} },
      },
    },
  },
  stepDefs = {
    boardRaft = {
      id = "boardRaft",
      highlights = {
        { coords = { 2509, 3494, 0 }, kind = "object", name = "LOGRAFT_WATERFALL_QUEST" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Board the log raft west of Almera.",
    },
    boardRaftFinal = {
      id = "boardRaftFinal",
      highlights = {
        { coords = { 2509, 3494, 0 }, kind = "object", name = "LOGRAFT_WATERFALL_QUEST" },
      },
      text = "Board the log raft west of Almera.",
    },
    enterFalls = {
      id = "enterFalls",
      highlights = {
        { coords = { 2511, 3464, 0 }, kind = "object", name = "GL_WATERFALL_LEDGE_DOOR" },
      },
      requires = {
        { id = 295, name = "Glarial's amulet" },
      },
      text = "Enter the falls with Glarial's amulet equipped.",
    },
    enterGnomeDoor = {
      id = "enterGnomeDoor",
      highlights = {
        { coords = { 2515, 9575, 0 }, kind = "object", name = "GOLRIE_GATE_WATERFALL_QUEST" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Go through the gate in the west room.",
    },
    enterGnomeDungeon = {
      id = "enterGnomeDungeon",
      highlights = {
        { coords = { 2533, 3155, 0 }, kind = "object", name = "ROVING_GOLRIE_LADDER_TO_CELLAR" },
      },
      substeps = {
        { id = "leaveHouse" },
      },
      text = "Go to the centre of the Tree Gnome Village and go down the ladder at the entrance.",
    },
    equipAmulet = {
      id = "equipAmulet",
      requires = {
        { id = 295, name = "Glarial's amulet" },
      },
      text = "Equip Glarial's amulet.",
    },
    getFinalItems = {
      id = "getFinalItems",
      requires = {
        { id = 556, name = "Air runes", quantity = 6 },
        { id = 557, name = "Earth runes", quantity = 6 },
        { id = 555, name = "Water runes", quantity = 6 },
        { id = 295, name = "Glarial's amulet" },
        { name = "Glarial's urn" },
        { id = 954, name = "Rope" },
      },
      text = "Leave Glarial's Tomb and get 6 air, water, and earth runes, a rope, glarial's amulet, glarial's urn, and some food.",
    },
    getInBarrel = {
      id = "getInBarrel",
      highlights = {
        { coords = { 2512, 3463, 0 }, kind = "object", name = "BARREL_WATERFALL_QUEST" },
      },
      text = "Get in the barrel.",
    },
    goUpstairsHadley = {
      id = "goUpstairsHadley",
      highlights = {
        { coords = { 2518, 3430, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Go up the stairs in the house south of Almera's house.",
    },
    leaveHouse = {
      id = "leaveHouse",
      highlights = {
        { coords = { 2518, 3430, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Go to the centre of the Tree Gnome Village and go down the ladder at the entrance.",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 292, name = "Book on baxtorian" },
      },
      text = "Read the book.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 2520, 3427, 1 }, kind = "object", name = "BOOKCASE_WATERFALL_QUEST" },
      },
      text = "Search the south east bookcase.",
    },
    searchFallsCrate = {
      id = "searchFallsCrate",
      highlights = {
        { coords = { 2589, 9888, 0 }, kind = "object", name = "BAXTORIAN_CRATE_WATERFALL_QUEST" },
      },
      text = "Search the crate in the east room for a key.",
    },
    searchGlarialChest = {
      id = "searchGlarialChest",
      highlights = {
        { coords = { 2530, 9844, 0 }, kind = "object", name = "GLARIALS_CHEST_CLOSED_WATERFALL_QUEST" },
        { kind = "object", name = "GLARIALS_CHEST_OPEN_WATERFALL_QUEST" },
      },
      text = "Search the chest in the western room for Glarial's amulet.",
    },
    searchGlarialCoffin = {
      id = "searchGlarialCoffin",
      highlights = {
        { coords = { 2542, 9812, 0 }, kind = "object", name = "GLARIALS_TOMB_WATERFALL_QUEST" },
      },
      text = "Search Glarial's Tomb in the south room for Glarial's urn.",
    },
    searchGnomeCrate = {
      id = "searchGnomeCrate",
      highlights = {
        { coords = { 2548, 9565, 0 }, kind = "object", name = "GOLRIE_CRATE_WATERFALL_QUEST" },
      },
      text = "Search the off-coloured crate in the east room.",
    },
    talkToGolrie = {
      id = "talkToGolrie",
      highlights = {
        { coords = { 2514, 9580, 0 }, kind = "npc", name = "GOLRIE_WATERFALL_QUEST" },
      },
      text = "Talk to Golrie.",
    },
    talkToHudon = {
      id = "talkToHudon",
      highlights = {
        { coords = { 2511, 3484, 0 }, kind = "npc", name = "HUDON_WATERFALL_QUEST" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Talk to Hudon.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2521, 3495, 0 }, kind = "npc", name = "ALMERA_WATERFALL_QUEST" },
      },
      text = "Talk to Almera on top of Baxtorian Falls, south of Barbarian Outpost.",
    },
    useKeyOnFallsDoor = {
      id = "useKeyOnFallsDoor",
      highlights = {
        { coords = { 2566, 9901, 0 }, kind = "object", name = "BAXTORIAN_DOOR_2_WATERFALL_QUEST" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Enter the west room with the key.",
    },
    usePebble = {
      id = "usePebble",
      highlights = {
        { coords = { 2559, 3445, 0 }, kind = "object", name = "GLARIALS_TOMBSTONE_WATERFALL_QUEST" },
        { id = 294, kind = "item" },
      },
      requires = {
        { id = 294, name = "Glarial's pebble" },
      },
      text = "Bank everything besides the pebble and some food. Then use Glarial's pebble on Glarial's Tombstone east of Baxtorian Falls.",
    },
    useRopeOnRock = {
      id = "useRopeOnRock",
      highlights = {
        { coords = { 2512, 3468, 0 }, kind = "object", name = "CROSSING_ROCK_WATERFALL_QUEST" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the rock to the south.",
    },
    useRopeOnRockFinal = {
      id = "useRopeOnRockFinal",
      highlights = {
        { coords = { 2512, 3468, 0 }, kind = "object", name = "CROSSING_ROCK_WATERFALL_QUEST" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the rock to the south.",
    },
    useRopeOnTree = {
      id = "useRopeOnTree",
      highlights = {
        { coords = { 2512, 3465, 0 }, kind = "object", name = "OVERHANGING_TREE1_WATERFALL_QUEST" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the dead tree.",
    },
    useRopeOnTreeFinal = {
      id = "useRopeOnTreeFinal",
      highlights = {
        { coords = { 2512, 3465, 0 }, kind = "object", name = "OVERHANGING_TREE1_WATERFALL_QUEST" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the dead tree.",
    },
    useRunes = {
      id = "useRunes",
      requires = {
        { id = 556, name = "Air rune" },
        { id = 555, name = "Water rune" },
        { id = 557, name = "Earth rune" },
      },
      text = "Use 1 earth, water and air rune on each of the 6 pillars in the room. Afterwards, use Glarial's amulet on the statue of Glarial.",
    },
    useUrnOnChalice = {
      id = "useUrnOnChalice",
      highlights = {
        { coords = { 2604, 9911, 0 }, kind = "object", name = "BAXTORIAN_CHALICE_WATERFALL_QUEST" },
      },
      requires = {
        { name = "Glarial's urn" },
      },
      text = "DO NOT LEFT-CLICK THE CHALICE! Use Glarial's urn on the Chalice to finish the quest.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToHudon",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        { id = "boardRaft", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "readBook",
          when = {
            { has = 292 },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { box = { 2516, 3424, 2520, 3431, 1 } },
          },
        },
        {
          id = "getInBarrel",
          when = {
            { box = { 2510, 3462, 2513, 3464, 0 } },
          },
        },
        {
          id = "useRopeOnTree",
          when = {
            { box = { 2512, 3465, 2513, 3475, 0 } },
          },
        },
        {
          id = "useRopeOnRock",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        { id = "goUpstairsHadley", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "puttingToRest",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 295 },
              },
            },
          },
        },
        {
          ["goto"] = "getGlarialStuff",
          when = {
            {
              any = {
                { eq = 1, varbit = "WATERFALL_GOLRIE_CHAT" },
                { has = 294 },
              },
            },
          },
        },
        { ["goto"] = "goGetPebble", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "puttingToRest",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 295 },
              },
            },
          },
        },
        {
          ["goto"] = "getGlarialStuff",
          when = {
            {
              any = {
                { eq = 1, varbit = "WATERFALL_GOLRIE_CHAT" },
                { has = 294 },
              },
            },
          },
        },
        { ["goto"] = "goGetPebble", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "useUrnOnChalice",
          when = {
            { box = { 2599, 9890, 2608, 9916, 0 } },
          },
        },
        {
          id = "useRunes",
          when = {
            { box = { 2561, 9902, 2570, 9917, 0 } },
          },
        },
        {
          id = "useKeyOnFallsDoor",
          when = {
            {
              all = {
                { box = { 2556, 9861, 2595, 9920, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFallsCrate",
          when = {
            { box = { 2556, 9861, 2595, 9920, 0 } },
          },
        },
        {
          id = "enterFalls",
          when = {
            {
              all = {
                { box = { 2510, 3462, 2513, 3464, 0 } },
                { has = 295 },
              },
            },
          },
        },
        {
          id = "equipAmulet",
          when = {
            { box = { 2510, 3462, 2513, 3464, 0 } },
          },
        },
        {
          id = "useRopeOnTreeFinal",
          when = {
            { box = { 2512, 3465, 2513, 3475, 0 } },
          },
        },
        {
          id = "useRopeOnRockFinal",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        {
          id = "boardRaftFinal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 295 },
                { has = 556, quantity = 6 },
                { has = 557, quantity = 6 },
                { has = 555, quantity = 6 },
                { has = 954 },
              },
            },
          },
        },
        { id = "getFinalItems", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "useUrnOnChalice",
          when = {
            { box = { 2599, 9890, 2608, 9916, 0 } },
          },
        },
        {
          id = "useRunes",
          when = {
            { box = { 2561, 9902, 2570, 9917, 0 } },
          },
        },
        {
          id = "useKeyOnFallsDoor",
          when = {
            {
              all = {
                { box = { 2556, 9861, 2595, 9920, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFallsCrate",
          when = {
            { box = { 2556, 9861, 2595, 9920, 0 } },
          },
        },
        {
          id = "enterFalls",
          when = {
            {
              all = {
                { box = { 2510, 3462, 2513, 3464, 0 } },
                { has = 295 },
              },
            },
          },
        },
        {
          id = "equipAmulet",
          when = {
            { box = { 2510, 3462, 2513, 3464, 0 } },
          },
        },
        {
          id = "useRopeOnTreeFinal",
          when = {
            { box = { 2512, 3465, 2513, 3475, 0 } },
          },
        },
        {
          id = "useRopeOnRockFinal",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        {
          id = "boardRaftFinal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 295 },
                { has = 556, quantity = 6 },
                { has = 557, quantity = 6 },
                { has = 555, quantity = 6 },
                { has = 954 },
              },
            },
          },
        },
        { id = "getFinalItems", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "useUrnOnChalice",
          when = {
            { box = { 2599, 9890, 2608, 9916, 0 } },
          },
        },
        {
          id = "useRunes",
          when = {
            { box = { 2561, 9902, 2570, 9917, 0 } },
          },
        },
        {
          id = "useKeyOnFallsDoor",
          when = {
            {
              all = {
                { box = { 2556, 9861, 2595, 9920, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFallsCrate",
          when = {
            { box = { 2556, 9861, 2595, 9920, 0 } },
          },
        },
        {
          id = "enterFalls",
          when = {
            {
              all = {
                { box = { 2510, 3462, 2513, 3464, 0 } },
                { has = 295 },
              },
            },
          },
        },
        {
          id = "equipAmulet",
          when = {
            { box = { 2510, 3462, 2513, 3464, 0 } },
          },
        },
        {
          id = "useRopeOnTreeFinal",
          when = {
            { box = { 2512, 3465, 2513, 3475, 0 } },
          },
        },
        {
          id = "useRopeOnRockFinal",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        {
          id = "boardRaftFinal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 295 },
                { has = 556, quantity = 6 },
                { has = 557, quantity = 6 },
                { has = 555, quantity = 6 },
                { has = 954 },
              },
            },
          },
        },
        { id = "getFinalItems", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "useUrnOnChalice",
          when = {
            { box = { 2599, 9890, 2608, 9916, 0 } },
          },
        },
        {
          id = "useRunes",
          when = {
            { box = { 2561, 9902, 2570, 9917, 0 } },
          },
        },
        {
          id = "useKeyOnFallsDoor",
          when = {
            {
              all = {
                { box = { 2556, 9861, 2595, 9920, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFallsCrate",
          when = {
            { box = { 2556, 9861, 2595, 9920, 0 } },
          },
        },
        {
          id = "enterFalls",
          when = {
            {
              all = {
                { box = { 2510, 3462, 2513, 3464, 0 } },
                { has = 295 },
              },
            },
          },
        },
        {
          id = "equipAmulet",
          when = {
            { box = { 2510, 3462, 2513, 3464, 0 } },
          },
        },
        {
          id = "useRopeOnTreeFinal",
          when = {
            { box = { 2512, 3465, 2513, 3475, 0 } },
          },
        },
        {
          id = "useRopeOnRockFinal",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        {
          id = "boardRaftFinal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 295 },
                { has = 556, quantity = 6 },
                { has = 557, quantity = 6 },
                { has = 555, quantity = 6 },
                { has = 954 },
              },
            },
          },
        },
        { id = "getFinalItems", when = {} },
      },
      trackerValue = 8,
    },
  },
  spec = "1.0",
}
