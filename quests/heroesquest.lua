return {
  id = "heroes_quest",
  title = "Heroes Quest",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HEROQUEST" },
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
      { text = "(QuestRequirement — unsupported)" },
    },
    quests = {
      { title = "Lost City" },
      { title = "Merlins Crystal" },
      { title = "Dragon Slayer I" },
    },
    skills = {
      { boostable = true, level = 53, skill = "Cooking" },
      { boostable = true, level = 53, skill = "Fishing" },
      { boostable = true, level = 25, skill = "Herblore" },
      { boostable = true, level = 50, skill = "Mining" },
    },
  },
  enemies = {
    { name = "Ice Queen (level 111) for ice gloves" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "3075 Attack XP",
      "3075 Defence XP",
      "3075 Strength XP",
      "2075 Ranged XP",
      "3075 Hitpoints XP",
      "2725 Fishing XP",
      "2825 Cooking XP",
      "1575 Woodcutting XP",
      "1575 Firemaking XP",
      "2275 Smithing XP",
      "2275 Mining XP",
      "1325 Herblore XP",
      "Access to the Hero's Guild.",
      "Ability to use the Fountain of Rune.",
      "Ability to use Charge Dragonstone Jewellery scrolls.",
      "Ability to purchase and equip Dragon Battleaxes and Maces.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 3867, name = "Burthorpe teleport" },
      },
      steps = { "topStep" },
      name = "Start the quest",
    },
    {
      requirements = {
        { id = 97, name = "Harralander potion (unf)" },
        { id = 307, name = "Fishing rod" },
        { id = 313, name = "Fishing bait" },
        { name = "(KeyringRequirement — unsupported)" },
      },
      recommended = {
        { name = "Port Sarim teleport (Explorer's ring 2/3/4, Amulet of Glory to Draynor)" },
        { id = 11762, name = "Taverley teleport" },
      },
      steps = { "talkToGerrant", "makeBlamishOil", "useOilOnRod", "enterTaverleyDungeon", "fishLavaEel", "cookLavaEel" },
      name = "Get the Lava Eel",
    },
    {
      requirements = {
        { id = 1165, name = "Black full helm" },
        { id = 1125, name = "Black platebody" },
        { id = 1077, name = "Black platelegs" },
      },
      recommended = {
        { id = 14753, name = "Varrock teleport", quantity = 2 },
        { name = "Brimhaven teleport, or travel by boat from Ardougne/Port Sarim for 30gp" },
      },
      steps = {
        "talkToKatrine",
        "tryToEnterTrobertHouse",
        "talkToTrobert",
        "enterMansion",
        "talkToGrip",
        "getKeyFromGrip",
        "pickupKey",
        "enterTreasureRoom",
        "searchChest",
        "returnToKatrine",
      },
      name = "Get thieves' armband",
    },
    {
      requirements = {
        { id = -1, name = "A ranged or magic attack method", quantity = -1 },
      },
      recommended = {
        { id = 14753, name = "Varrock teleport", quantity = 2 },
        { name = "Brimhaven teleport, or travel by boat from Ardougne/Port Sarim for 30gp" },
      },
      steps = {
        "enterPhoenixBase",
        "talkToStraven",
        "talkToAlfonse",
        "getKeyFromPartner",
        "talkToCharlie",
        "pushWall",
        "useKeyOnDoor",
        "killGrip",
        "bringCandlestickToStraven",
      },
      name = "Get thieves' armband",
    },
    {
      requirements = {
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
        { id = 11762, name = "Taverley teleport" },
      },
      steps = {
        "mineEntranceRocks",
        "takeLadder1Down",
        "takeLadder2Up",
        "takeLadder3Down",
        "takeLadder4Up",
        "takeLadder5Down",
        "killIceQueen",
      },
      name = "Get ice gloves",
    },
    {
      requirements = {
        { name = "Ice gloves/Smiths gloves (i)" },
      },
      recommended = {
        { name = "Port Sarim teleport (Explorer's ring 2/3/4, Amulet of Glory to Draynor)" },
      },
      steps = { "goToEntrana", "killFireBird" },
      name = "Get fire feather",
    },
    {
      requirements = {
        { id = 1583, name = "Fire feather" },
        { id = 1579, name = "Thieves' armband" },
        { id = 2149, name = "Lava eel" },
      },
      recommended = {
        { id = 3867, name = "Burthorpe teleport" },
      },
      steps = { "finishQuest" },
      name = "Finish off",
    },
  },
  shared = {
    getFireFeather = {
      rules = {
        {
          requires = {
            { id = 1583, name = "Fire feather" },
          },
          text = "Pick up the fire feather.",
          when = {
            { npc = 1583 },
          },
        },
        {
          id = "killFireBird",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "goToEntrana", when = {} },
      },
    },
    getIceGloves = {
      rules = {
        {
          id = "pickupIceGloves",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killIceQueen",
          when = {
            {
              any = {
                { box = { 2857, 9919, 2873, 9965, 0 } },
                { box = { 2874, 9937, 2879, 9965, 0 } },
                { box = { 2860, 9917, 2866, 9918, 0 } },
              },
            },
          },
        },
        {
          id = "takeLadder5Down",
          when = {
            { box = { 2852, 3515, 2862, 3522, 0 } },
          },
        },
        {
          id = "takeLadder4Up",
          when = {
            {
              any = {
                { box = { 2825, 9909, 2829, 9970, 0 } },
                { box = { 2854, 9908, 2878, 9918, 0 } },
                { box = { 2878, 9920, 2899, 9977, 0 } },
                { box = { 2826, 9965, 2888, 9977, 0 } },
              },
            },
          },
        },
        {
          id = "takeLadder3Down",
          when = {
            {
              any = {
                { box = { 2799, 3500, 2811, 3515, 0 } },
                { box = { 2811, 3503, 2828, 3514, 0 } },
                { box = { 2811, 3514, 2823, 3518, 0 } },
                { box = { 2823, 3514, 2825, 3516, 0 } },
              },
            },
          },
        },
        {
          id = "takeLadder2Up",
          when = {
            {
              any = {
                { box = { 2811, 9897, 2841, 9908, 0 } },
                { box = { 2832, 9907, 2853, 9965, 0 } },
                { box = { 2811, 9907, 2824, 9942, 0 } },
              },
            },
          },
        },
        {
          id = "takeLadder1Down",
          when = {
            { box = { 2840, 3512, 2851, 3522, 0 } },
          },
        },
        { id = "mineEntranceRocks", when = {} },
      },
    },
    getLavaEel = {
      rules = {
        {
          id = "cookLavaEel",
          when = {
            { has = 2148 },
          },
        },
        {
          id = "fishLavaEel",
          when = {
            {
              all = {
                { has = 1585 },
                {
                  any = {
                    { box = { 2816, 9760, 2880, 9856, 0 } },
                    { box = { 2880, 9760, 2907, 9793, 0 } },
                    { box = { 2889, 9793, 2923, 9815, 0 } },
                    { box = { 2907, 9772, 2928, 9793, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goThroughPipe",
          when = {
            {
              all = {
                { has = 1585 },
                { box = { 2816, 9668, 2973, 9855, 0 } },
                { level = 70, skill = "Agility" },
              },
            },
          },
        },
        {
          id = "enterDeeperTaverley",
          when = {
            {
              all = {
                { has = 1585 },
                { box = { 2816, 9668, 2973, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getDustyFromAdventurer",
          when = {
            {
              all = {
                { has = 1585 },
                { box = { 2816, 9668, 2973, 9855, 0 } },
                {
                  any = {
                    { box = { 2928, 9683, 2934, 9689, 0 } },
                    { has = 1591 },
                  },
                },
              },
            },
          },
        },
        {
          id = "killJailerForKey",
          when = {
            {
              all = {
                { has = 1585 },
                { box = { 2816, 9668, 2973, 9855, 0 } },
              },
            },
          },
        },
        {
          id = "enterTaverleyDungeon",
          when = {
            {
              all = {
                { has = 1585 },
              },
            },
          },
        },
        {
          id = "useOilOnRod",
          when = {
            { has = 1582 },
          },
        },
        {
          id = "makeBlamishOil",
          when = {
            { has = 1581 },
          },
        },
        { id = "talkToGerrant", when = {} },
      },
    },
    getThievesArmband = {
      rules = {
        {
          id = "returnToKatrine",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { has = 1577 },
              },
            },
          },
        },
        {
          id = "searchChest",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { box = { 2764, 3196, 2769, 3199, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchChest",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { box = { 2764, 3196, 2769, 3199, 0 } },
              },
            },
          },
        },
        {
          id = "enterTreasureRoom",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { has = 1588 },
              },
            },
          },
        },
        {
          id = "pickupKey",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { npc = 1588 },
              },
            },
          },
        },
        {
          id = "getKeyFromGrip",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { gte = 11, varbit = "HEROQUEST" },
              },
            },
          },
        },
        {
          id = "talkToGrip",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { gte = 10, varbit = "HEROQUEST" },
              },
            },
          },
        },
        {
          id = "enterMansion",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { gte = 9, varbit = "HEROQUEST" },
              },
            },
          },
        },
        {
          id = "talkToTrobert",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { gte = 8, varbit = "HEROQUEST" },
              },
            },
          },
        },
        {
          id = "tryToEnterTrobertHouse",
          when = {
            {
              all = {
                { gte = 4, varbit = "BLACKARMGANG" },
                { gte = 7, varbit = "HEROQUEST" },
              },
            },
          },
        },
        {
          id = "talkToKatrine",
          when = {
            { gte = 4, varbit = "BLACKARMGANG" },
          },
        },
        {
          id = "bringCandlestickToStraven",
          when = {
            {
              all = {
                { has = 1577 },
                {
                  any = {
                    { box = { 3232, 9761, 3254, 9785, 0 } },
                    { box = { 3239, 9780, 3249, 9786, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterPhoenixBaseAgain",
          when = {
            { has = 1577 },
          },
        },
        {
          id = "getCandlestick",
          when = {
            { gte = 5, varbit = "HEROQUEST" },
          },
        },
        {
          id = "killGrip",
          when = {
            { box = { 2780, 3197, 2782, 3198, 0 } },
          },
        },
        {
          id = "useKeyOnDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2783, 3194, 2797, 3199, 0 } },
                    { box = { 2780, 3188, 2786, 3196, 0 } },
                  },
                },
                { has = 1586 },
              },
            },
          },
        },
        {
          id = "pushWall",
          when = {
            {
              all = {
                { gte = 4, varbit = "HEROQUEST" },
                { has = 1586 },
              },
            },
          },
        },
        {
          id = "talkToCharlie",
          when = {
            {
              all = {
                { gte = 3, varbit = "HEROQUEST" },
                { has = 1586 },
              },
            },
          },
        },
        {
          id = "getKeyFromPartner",
          when = {
            { gte = 3, varbit = "HEROQUEST" },
          },
        },
        {
          id = "talkToAlfonse",
          when = {
            { gte = 2, varbit = "HEROQUEST" },
          },
        },
        {
          id = "talkToStraven",
          when = {
            {
              any = {
                { box = { 3232, 9761, 3254, 9785, 0 } },
                { box = { 3239, 9780, 3249, 9786, 0 } },
              },
            },
          },
        },
        { id = "enterPhoenixBase", when = {} },
      },
    },
  },
  stepDefs = {
    bringCandlestickToStraven = {
      id = "bringCandlestickToStraven",
      highlights = {
        { coords = { 3247, 9781, 0 }, kind = "npc", name = "STRAVEN" },
      },
      substeps = {
        { id = "enterPhoenixBaseAgain" },
      },
      text = "Bring the candlestick back to Straven.",
    },
    cookLavaEel = {
      id = "cookLavaEel",
      requires = {
        { id = 2148, name = "Raw lava eel" },
      },
      text = "Cook the Lava Eel at a range. You cannot fail this.",
    },
    enterDeeperTaverley = {
      id = "enterDeeperTaverley",
      highlights = {
        { coords = { 2924, 9803, 0 }, kind = "object", name = "DEEPDUNGEONDOOR" },
      },
      text = "Enter the gate to the deeper Taverley dungeon.",
    },
    enterMansion = {
      id = "enterMansion",
      highlights = {
        { coords = { 2774, 3187, 0 }, kind = "object", name = "GARVDOOR" },
      },
      requires = {
        { id = 1584, name = "Id papers" },
        { id = 1165, name = "Black full helm" },
        { id = 1125, name = "Black platebody" },
        { id = 1077, name = "Black platelegs" },
      },
      text = "Equip your black armour and enter the mansion in the north west of Brimhaven.",
    },
    enterPhoenixBase = {
      id = "enterPhoenixBase",
      highlights = {
        { coords = { 3244, 3383, 0 }, kind = "object", name = "FAI_VARROCK_LADDER_DEEP" },
      },
      text = "Head into the Phoenix Gang's base in south Varrock.",
    },
    enterPhoenixBaseAgain = {
      id = "enterPhoenixBaseAgain",
      highlights = {
        { coords = { 3244, 3383, 0 }, kind = "object", name = "FAI_VARROCK_LADDER_DEEP" },
      },
      text = "Bring the candlestick back to Straven.",
    },
    enterTaverleyDungeon = {
      id = "enterTaverleyDungeon",
      highlights = {
        { coords = { 2884, 3397, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      requires = {
        { id = 1585, name = "Oily fishing rod" },
        { id = 313, name = "Fishing bait" },
      },
      substeps = {
        { id = "goThroughPipe" },
        { id = "killJailerForKey" },
        { id = "getDustyFromAdventurer" },
        { id = "enterDeeperTaverley" },
      },
      text = "Go to Taverley Dungeon. Bring a dusty key if you have one, otherwise you can get one in the dungeon.",
    },
    enterTreasureRoom = {
      id = "enterTreasureRoom",
      highlights = {
        { coords = { 2764, 3197, 0 }, kind = "object", name = "PETE_TREASUREDOOR" },
        { id = 1588, kind = "item" },
      },
      requires = {
        { id = 1588, name = "Grip's keyring" },
      },
      text = "Use Grip's keyring on the treasure room door.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2918, 3513, 0 }, kind = "npc", name = "ACHIETTIES" },
      },
      requires = {
        { id = 1583, name = "Fire feather" },
        { id = 1579, name = "Thieves' armband" },
        { id = 2149, name = "Lava eel" },
      },
      text = "Bring Achietties all the items to finish.",
    },
    fishLavaEel = {
      id = "fishLavaEel",
      highlights = {
        { coords = { 2898, 9764, 0 }, kind = "npc", name = "_0_45_152_LAVAFISH" },
      },
      requires = {
        { id = 1585, name = "Oily fishing rod" },
        { id = 313, name = "Fishing bait" },
      },
      text = "Fish a lava eel from the lava south of the blue dragons.",
    },
    getCandlestick = {
      id = "getCandlestick",
      requires = {
        { id = 1577, name = "Pete's candlestick" },
      },
      text = "Get your candlestick from your partner.",
    },
    getDustyFromAdventurer = {
      id = "getDustyFromAdventurer",
      dialog = { "So... do you know anywhere good to explore?" },
      highlights = {
        { coords = { 2930, 9685, 0 }, kind = "npc", name = "VELRAK_THE_EXPLORER" },
      },
      requires = {
        { id = 1591, name = "Jail key" },
      },
      text = "Use the jail key on the south door and talk to Velrak for a dusty key.",
    },
    getKeyFromGrip = {
      id = "getKeyFromGrip",
      dialog = { "So what do my duties involve?", "Anything I can do now?", "He won't notice me having a quick look." },
      highlights = {
        { coords = { 2776, 3196, 0 }, kind = "object", name = "GRIPCBSHUT" },
      },
      text = "Get a miscellaneous key from Grip then give it to your partner. Once you've done that, wait for your partner to enter the north east room of the mansion.After that, search the cupboard in the north room to lure Grip there. Your partner should kill them.",
    },
    getKeyFromPartner = {
      id = "getKeyFromPartner",
      requires = {
        { id = 1586, name = "Miscellaneous key" },
      },
      text = "You'll need your partner to give you a miscellaneous key.",
    },
    goThroughPipe = {
      id = "goThroughPipe",
      highlights = {
        { coords = { 2888, 9799, 0 }, kind = "object", name = "TAVERLY_DUNGEON_PIPE_SC" },
      },
      text = "Squeeze through the obstacle pipe.",
    },
    goToEntrana = {
      id = "goToEntrana",
      highlights = {
        { coords = { 3047, 3236, 0 }, kind = "npc", name = "SHIPMONK1_C" },
      },
      requires = {
        { name = "Ice gloves/Smiths gloves (i)" },
      },
      text = "Travel to Entrana with the monks in Port Sarim.",
    },
    killFireBird = {
      id = "killFireBird",
      highlights = {
        { coords = { 2840, 3374, 0 }, kind = "npc", name = "FIRE_BIRD" },
      },
      requires = {
        { name = "Ice gloves/Smiths gloves (i)" },
      },
      text = "Kill the entrana firebird on the north of Entrana.",
    },
    killGrip = {
      id = "killGrip",
      highlights = {
        { coords = { 2775, 3192, 0 }, kind = "npc", name = "GRIP" },
      },
      substeps = {
        { id = "getCandlestick" },
      },
      text = "Wait for your partner to lure Grip into the room next to yours, and kill him with magic/ranged. Afterwards, trade your partner for a candlestick.",
    },
    killIceQueen = {
      id = "killIceQueen",
      highlights = {
        { coords = { 2865, 9948, 0 }, kind = "npc", name = "ICE_QUEEN" },
      },
      substeps = {
        { id = "pickupIceGloves" },
      },
      text = "Kill the Ice Queen for ice gloves.",
    },
    killJailerForKey = {
      id = "killJailerForKey",
      highlights = {
        { coords = { 2930, 9692, 0 }, kind = "npc", name = "JAILER" },
      },
      text = "Travel through Taverley Dungeon until you reach the Black Knights' Base. Kill the Jailer in the east side of the base for a jail key.",
    },
    makeBlamishOil = {
      id = "makeBlamishOil",
      requires = {
        { id = 97, name = "Harralander potion (unf)" },
        { id = 1581, name = "Blamish snail slime" },
      },
      text = "Combine the harralander potion (unf) with the blamish snail slime.",
    },
    mineEntranceRocks = {
      id = "mineEntranceRocks",
      highlights = {
        { coords = { 2839, 3518, 0 }, kind = "object", name = "HEROROCKSLIDE" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Head to White Wolf Mountain, and mine a rockslide in the northern part.",
    },
    pickupIceGloves = {
      id = "pickupIceGloves",
      requires = {
        { name = "Ice gloves/Smiths gloves (i)" },
      },
      text = "Pick up the ice gloves.",
    },
    pickupKey = {
      id = "pickupKey",
      requires = {
        { id = 1588, name = "Grip's keyring" },
      },
      text = "Pick up Grip's keyring",
    },
    pushWall = {
      id = "pushWall",
      highlights = {
        { coords = { 2787, 3190, 0 }, kind = "object", name = "HEROKITCHENPANEL" },
      },
      text = "Push the wall to enter Pete's garden.",
    },
    returnToKatrine = {
      id = "returnToKatrine",
      dialog = { "I have a candlestick now." },
      highlights = {
        { coords = { 3185, 3385, 0 }, kind = "npc", name = "KATRINE" },
      },
      requires = {
        { id = 1577, name = "Pete's candlestick" },
      },
      text = "Give one of Pete's candlesticks to your partner. Afterwards, return to Katrine with Pete's candlestick",
    },
    searchChest = {
      id = "searchChest",
      highlights = {
        { coords = { 2766, 3199, 0 }, kind = "object", name = "SHUTCANDLECHEST" },
        { kind = "object", name = "OPENCANDLECHEST" },
      },
      text = "Search the chest in the treasure room for two candlesticks.",
    },
    takeLadder1Down = {
      id = "takeLadder1Down",
      highlights = {
        { coords = { 2848, 3513, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      text = "Take the south east ladder down.",
    },
    takeLadder2Up = {
      id = "takeLadder2Up",
      highlights = {
        { coords = { 2824, 9907, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "Follow the tunnel south, then go up the ladder there.",
    },
    takeLadder3Down = {
      id = "takeLadder3Down",
      highlights = {
        { coords = { 2827, 3510, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      text = "Take the east ladder down.",
    },
    takeLadder4Up = {
      id = "takeLadder4Up",
      highlights = {
        { coords = { 2857, 9917, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "Follow the path around until you reach a ladder, then climb it.",
    },
    takeLadder5Down = {
      id = "takeLadder5Down",
      highlights = {
        { coords = { 2859, 3519, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      text = "Take the south ladder down.",
    },
    talkToAlfonse = {
      id = "talkToAlfonse",
      dialog = { "Do you sell Gherkins?" },
      highlights = {
        { coords = { 2792, 3186, 0 }, kind = "npc", name = "ALFONSE_THE_WAITER" },
      },
      requires = {
        { id = -1, name = "A ranged or magic attack method", quantity = -1 },
      },
      text = "Talk to Alfonse the Waiter in the restaurant in Brimhaven.",
    },
    talkToCharlie = {
      id = "talkToCharlie",
      dialog = { "I'm looking for a gherkin...", "I want to steal Scarface Pete's candlesticks." },
      highlights = {
        { coords = { 2790, 3191, 0 }, kind = "npc", name = "CHARLIE_THE_COOK" },
      },
      text = "Talk to Charlie the Cook in the back of the restaurant.",
    },
    talkToGerrant = {
      id = "talkToGerrant",
      dialog = { "I want to find out how to catch a lava eel." },
      highlights = {
        { coords = { 3013, 3224, 0 }, kind = "npc", name = "GERRANT" },
      },
      text = "You need to get an oily rod. Talk to Gerrant in Port Sarim to get some slime.",
    },
    talkToGrip = {
      id = "talkToGrip",
      highlights = {
        { coords = { 2775, 3192, 0 }, kind = "npc", name = "GRIP" },
      },
      requires = {
        { id = 1584, name = "Id papers" },
      },
      text = "Talk to Grip.",
    },
    talkToKatrine = {
      id = "talkToKatrine",
      dialog = { "Is there any way I can get the rank of master thief?" },
      highlights = {
        { coords = { 3185, 3385, 0 }, kind = "npc", name = "KATRINE" },
      },
      text = "Talk to Katrine at the Black Arm Gang base in South west Varrock.",
    },
    talkToStraven = {
      id = "talkToStraven",
      highlights = {
        { coords = { 3247, 9781, 0 }, kind = "npc", name = "STRAVEN" },
      },
      text = "Talk to Straven.",
    },
    talkToTrobert = {
      id = "talkToTrobert",
      dialog = { "So can you help me get Scarface Pete's candlesticks?", "I volunteer to undertake that mission!" },
      highlights = {
        { coords = { 2807, 3174, 0 }, kind = "npc", name = "TROBERT" },
      },
      text = "Talk to Trobert inside.",
    },
    topStep = {
      id = "topStep",
      dialog = { "I'm a hero, may I apply to join?", "I'll start looking for all those things then." },
      highlights = {
        { coords = { 2918, 3513, 0 }, kind = "npc", name = "ACHIETTIES" },
      },
      text = "Talk to Achietties outside the Heroes' Guild, south of Burthorpe.",
    },
    tryToEnterTrobertHouse = {
      id = "tryToEnterTrobertHouse",
      dialog = { "Four leaved clover." },
      highlights = {
        { coords = { 2811, 3170, 0 }, kind = "object", name = "GRUBORDOOR" },
      },
      text = "Try to enter the house in east Brimhaven.",
    },
    useKeyOnDoor = {
      id = "useKeyOnDoor",
      highlights = {
        { coords = { 2781, 3197, 0 }, kind = "object", name = "PETE_SIDEDOOR" },
        { id = 1586, kind = "item" },
      },
      requires = {
        { id = 1586, name = "Miscellaneous key" },
      },
      text = "Use the misc key on the door to the north west.",
    },
    useOilOnRod = {
      id = "useOilOnRod",
      requires = {
        { id = 1582, name = "Blamish oil" },
        { id = 307, name = "Fishing rod" },
      },
      text = "Use the Blamish oil on your fishing rod.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
                { has = 1583 },
              },
            },
          },
        },
        {
          ["goto"] = "getFireFeather",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getIceGloves",
          when = {
            {
              all = {
                { has = 2149 },
                { has = 1579 },
              },
            },
          },
        },
        {
          ["goto"] = "getThievesArmband",
          when = {
            { has = 2149 },
          },
        },
        { ["goto"] = "getLavaEel", when = {} },
      },
      trackerValue = 13,
    },
  },
  spec = "1.0",
}
