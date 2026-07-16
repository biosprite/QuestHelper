return {
  id = "garden_of_tranquillity",
  title = "Garden Of Tranquillity",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "GARDEN_VARP_1" },
  requirements = {
    quests = {
      { title = "Creature Of Fenkenstrain" },
    },
    skills = {
      { level = 25, skill = "Farming" },
    },
  },
  itemsRequired = {
    { id = 4202, name = "Ring of Charos" },
    { id = 5341, name = "Rake" },
    { id = 5343, name = "Seed dibber" },
    { id = 952, name = "Spade" },
    { id = 5329, name = "Secateurs" },
    { id = 5331, name = "Watering can" },
    { id = 5325, name = "Gardening trowel" },
    { id = 6036, name = "Plant cure", quantity = 2 },
    { id = 5096, name = "Marigold seed" },
    { id = 43878, name = "Cabbage seeds (6 to be safe)", quantity = 3 },
    { id = 7550, name = "Onion seeds (6 to be safe)", quantity = 3 },
    { id = 307, name = "Fishing rod" },
    { id = 2347, name = "Hammer" },
    { name = "Rune/Pure essence" },
    { id = 233, name = "Pestle and mortar" },
    { id = 5354, name = "Filled plant pot" },
    { id = 6034, name = "Normal/Super/Ultra compost", quantity = 2 },
  },
  recommended = {
    items = {
      { id = 6034, name = "Normal/Super/Ultra compost", quantity = 5 },
      { id = 14753, name = "Varrock teleport" },
      { name = "Draynor teleport" },
      { name = "Port Phasmatys teleport" },
      { id = 14768, name = "Ardougne teleport" },
      { id = 14763, name = "Camelot teleport" },
      { id = 3867, name = "Burthorpe teleport" },
      { name = "Edgeville teleport" },
      { id = 14756, name = "Lumbridge teleport" },
      { id = 14759, name = "Falador teleport" },
      { id = 11762, name = "Taverley teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "5000 Farming XP", "1 x Compost Potion (4)" },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
    {
      requirements = {
        { id = 4202, name = "Ring of Charos" },
      },
      steps = { "talkToWom" },
      name = "Learning Persuasion",
    },
    {
      requirements = {
        { id = 6465, name = "Ring of charos (a)" },
        { id = 5096, name = "Marigold seed" },
        { id = 952, name = "Spade" },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      steps = { "talkToElstan", "plantMarigolds" },
      name = "Delpheniums",
    },
    {
      requirements = {
        { id = 6465, name = "Ring of charos (a)" },
        { name = "Onion seeds (6 to be safe)", quantity = 3 },
        { id = 952, name = "Spade" },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      steps = { "talkToLyra", "plantOnions" },
      name = "Orchids",
    },
    {
      requirements = {
        { id = 6465, name = "Ring of charos (a)" },
        { name = "Cabbage seeds (6 to be safe)", quantity = 3 },
        { id = 952, name = "Spade" },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      steps = { "talkToKragen", "plantCabbage" },
      name = "Snowdrops",
    },
    {
      requirements = {
        { id = 6465, name = "Ring of charos (a)" },
        { id = 5329, name = "Secateurs" },
        { id = 5325, name = "Gardening trowel" },
        { id = 5354, name = "Filled plant pot" },
        { id = 5331, name = "Watering can" },
      },
      steps = { "talkToDantaera", "useSecateursOnWhiteTree", "useShootOnPot", "useCanOnPot" },
      name = "White Tree",
    },
    {
      requirements = {
        { id = 6465, name = "Ring of charos (a)" },
        { id = 307, name = "Fishing rod" },
      },
      steps = { "talkToAlthric", "useCharosOnWell", "pickWhiteRoses", "pickPinkRoses", "pickRedRoses" },
      name = "Roses",
    },
    {
      requirements = {
        { id = 307, name = "Fishing rod" },
      },
      steps = { "fishForRing" },
      name = "Getting your ring back",
    },
    {
      requirements = {
        { id = 6465, name = "Ring of charos (a)" },
        { id = 6036, name = "Plant cure", quantity = 2 },
        { name = "Rune/Pure essence" },
        { id = 2347, name = "Hammer" },
        { id = 233, name = "Pestle and mortar" },
      },
      steps = {
        "talkToBernald",
        "useCureOnVine",
        "talkToAlain",
        "useHammerOnEssence",
        "usePestleOnShards",
        "useEssenceOnCure",
        "useMagicalCureOnVine",
        "talkToBernaldForSeeds",
      },
      name = "Vines",
    },
    {
      requirements = {
        { id = 952, name = "Spade" },
      },
      steps = { "collectMarigold", "giveElstanMarigold", "talkToLyraAgain", "talkToKragenAgain" },
      name = "Collecting the last seeds",
    },
    {
      requirements = {
        { id = 6034, name = "Normal/Super/Ultra compost", quantity = 2 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
        { id = 952, name = "Spade" },
        { id = 34438, name = "Delphinium seeds", quantity = 4 },
        { name = "Orchid seeds (pink)", quantity = 3 },
        { name = "Orchid seeds (yellow)", quantity = 3 },
        { name = "Snowdrop seeds", quantity = 4 },
        { id = 6464, name = "White tree sapling" },
        { id = 6455, name = "Pink rose seed", quantity = 4 },
        { id = 6453, name = "White rose seed", quantity = 4 },
        { id = 6454, name = "Red rose seed", quantity = 4 },
        { id = 6456, name = "Vine seeds", quantity = 4 },
      },
      steps = {
        "fillPotWithCompost",
        "fillPotWithCompost2",
        "plantPinkOrchid",
        "plantYellowOrchid",
        "plantVine",
        "plantSnowdrop",
        "plantWhiteTree",
        "plantDelphinium",
        "plantRedRose",
      },
      name = "Planting the Garden",
    },
    {
      steps = {
        "talkToEllamariaForTrolley",
        "useTrolleyOnLumbridgeStatue",
        "pushLumbridgeStatue",
        "useTrolleyOnFaladorStatue",
        "pushFaladorStatue",
      },
      name = "Getting statues",
    },
    {
      requirements = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      steps = { "talkToEllmariaAfterGrown", "talkToRoald" },
      name = "Showing off the Garden",
    },
  },
  shared = {
    getStatues = {
      rules = {
        {
          id = "pushFaladorStatue",
          when = {
            { eq = 1, varbit = "GARDEN_TROLLEY_VARBIT" },
          },
        },
        {
          id = "useTrolleyOnFaladorStatue",
          when = {
            {
              all = {
                { eq = 2, varbit = "GARDEN_KING_STATUE_VARBIT" },
                {
                  any = {
                    { has = 6478 },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "pushLumbridgeStatue",
          when = {
            { eq = 2, varbit = "GARDEN_TROLLEY_VARBIT" },
          },
        },
        {
          id = "useTrolleyOnLumbridgeStatue",
          when = {
            {
              any = {
                { has = 6478 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToEllamariaForTrolley", when = {} },
      },
    },
    gettingLastSeeds = {
      rules = {
        {
          id = "talkToKragenAgain",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_KRAGEN_VARBIT" },
                { eq = 3, varbit = "GARDEN_LYRA_VARBIT" },
                { eq = 4, varbit = "GARDEN_ELSTAN_VARBIT" },
              },
            },
          },
        },
        {
          id = "waitForKragenToGrow",
          when = {
            {
              all = {
                { eq = 3, varbit = "GARDEN_LYRA_VARBIT" },
                { eq = 4, varbit = "GARDEN_ELSTAN_VARBIT" },
              },
            },
          },
        },
        {
          id = "talkToLyraAgain",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_LYRA_VARBIT" },
                { eq = 4, varbit = "GARDEN_ELSTAN_VARBIT" },
              },
            },
          },
        },
        {
          id = "waitForLyraToGrow",
          when = {
            { eq = 4, varbit = "GARDEN_ELSTAN_VARBIT" },
          },
        },
        {
          id = "giveElstanMarigold",
          when = {
            { eq = 3, varbit = "GARDEN_ELSTAN_VARBIT" },
          },
        },
        { id = "collectMarigold", when = {} },
      },
    },
    gettingRing = {
      rules = {
        { id = "fishForRing", when = {} },
      },
    },
    helpingAlthric = {
      rules = {
        {
          id = "pickRedRoses",
          when = {
            {
              all = {
                { gte = 1, varbit = "GARDEN_ALTHRIC_VARBIT" },
                { gte = 2, varbit = "GARDEN_ALTHRIC_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
              },
            },
          },
        },
        {
          id = "pickPinkRoses",
          when = {
            {
              all = {
                { gte = 1, varbit = "GARDEN_ALTHRIC_VARBIT" },
                { gte = 2, varbit = "GARDEN_ALTHRIC_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
              },
            },
          },
        },
        {
          id = "pickWhiteRoses",
          when = {
            {
              all = {
                { gte = 1, varbit = "GARDEN_ALTHRIC_VARBIT" },
                { gte = 2, varbit = "GARDEN_ALTHRIC_VARBIT" },
              },
            },
          },
        },
        {
          id = "useCharosOnWell",
          when = {
            { gte = 1, varbit = "GARDEN_ALTHRIC_VARBIT" },
          },
        },
        { id = "talkToAlthric", when = {} },
      },
    },
    helpingBernald = {
      rules = {
        {
          id = "talkToBernaldForSeeds",
          when = {
            { eq = 4, varbit = "GARDEN_BERNALD_VARBIT" },
          },
        },
        {
          id = "useMagicalCureOnVine",
          when = {
            {
              all = {
                { eq = 3, varbit = "GARDEN_BERNALD_VARBIT" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useEssenceOnCure",
          when = {
            {
              all = {
                { eq = 3, varbit = "GARDEN_BERNALD_VARBIT" },
                { has = 6467 },
              },
            },
          },
        },
        {
          id = "usePestleOnShards",
          when = {
            {
              all = {
                { eq = 3, varbit = "GARDEN_BERNALD_VARBIT" },
                { has = 6466 },
              },
            },
          },
        },
        {
          id = "useHammerOnEssence",
          when = {
            { eq = 3, varbit = "GARDEN_BERNALD_VARBIT" },
          },
        },
        {
          id = "talkToAlain",
          when = {
            { eq = 2, varbit = "GARDEN_BERNALD_VARBIT" },
          },
        },
        {
          id = "useCureOnVine",
          when = {
            { eq = 1, varbit = "GARDEN_BERNALD_VARBIT" },
          },
        },
        { id = "talkToBernald", when = {} },
      },
    },
    helpingDantaera = {
      rules = {
        {
          id = "useCanOnPot",
          when = {
            {
              all = {
                { has = 6462 },
              },
            },
          },
        },
        {
          id = "useShootOnPot",
          when = {
            { eq = 2, varbit = "GARDEN_DANTAERA_VARBIT" },
          },
        },
        {
          id = "useSecateursOnWhiteTree",
          when = {
            { eq = 1, varbit = "GARDEN_DANTAERA_VARBIT" },
          },
        },
        { id = "talkToDantaera", when = {} },
      },
    },
    helpingElstan = {
      rules = {
        {
          id = "plantMarigolds",
          when = {
            { eq = 1, varbit = "GARDEN_ELSTAN_VARBIT" },
          },
        },
        { id = "talkToElstan", when = {} },
      },
    },
    helpingKragen = {
      rules = {
        {
          id = "plantCabbage",
          when = {
            { eq = 1, varbit = "GARDEN_KRAGEN_VARBIT" },
          },
        },
        { id = "talkToKragen", when = {} },
      },
    },
    helpingLyra = {
      rules = {
        {
          id = "plantOnions",
          when = {
            { eq = 1, varbit = "GARDEN_LYRA_VARBIT" },
          },
        },
        { id = "talkToLyra", when = {} },
      },
    },
    plantGarden = {
      rules = {
        {
          id = "fillPotWithCompost",
          when = {
            { eq = 0, varbit = "GARDEN_ORCHIDS_PINK_VARBIT" },
          },
        },
        {
          id = "fillPotWithCompost2",
          when = {
            { eq = 0, varbit = "GARDEN_ORCHIDS_YELLOW_VARBIT" },
          },
        },
        {
          id = "plantPinkOrchid",
          when = {
            { lte = 1, varbit = "GARDEN_ORCHIDS_PINK_VARBIT" },
          },
        },
        {
          id = "plantYellowOrchid",
          when = {
            { lte = 1, varbit = "GARDEN_ORCHIDS_YELLOW_VARBIT" },
          },
        },
        {
          id = "plantVine",
          when = {
            { lte = 3, varbit = "GARDEN_VINES_VARBIT" },
          },
        },
        {
          id = "plantSnowdrop",
          when = {
            { lte = 3, varbit = "GARDEN_SNOWDROPS_VARBIT" },
          },
        },
        {
          id = "plantWhiteTree",
          when = {
            { lte = 3, varbit = "GARDEN_WHITE_TREE_VARBIT" },
          },
        },
        {
          id = "plantDelphinium",
          when = {
            { lte = 3, varbit = "GARDEN_DELPHINIUMS_VARBIT" },
          },
        },
        {
          id = "plantPinkRose",
          when = {
            { lte = 3, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
          },
        },
        {
          id = "plantRedRose",
          when = {
            { lte = 3, varbit = "GARDEN_ROSEBUSH_RED_VARBIT" },
          },
        },
        {
          id = "plantWhiteRose",
          when = {
            { lte = 3, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
          },
        },
        { id = "plantWhiteRose", when = {} },
      },
    },
  },
  stepDefs = {
    collectMarigold = {
      id = "collectMarigold",
      highlights = {
        { coords = { 3055, 3308, 0 }, kind = "object", name = "FARMING_FLOWER_PATCH_1" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Harvest marigolds from the Falador Allotment patches. If yours died, you'll need to grow some more there.",
    },
    fillPotWithCompost = {
      id = "fillPotWithCompost",
      highlights = {
        { coords = { 3229, 3486, 0 }, kind = "object", name = "GARDEN_ORCHID_PINK_PATCH" },
      },
      requires = {
        { id = 6034, name = "Normal/Super/Ultra compost" },
      },
      text = "Fill the plantpots in Ellamaria's garden with compost.",
    },
    fillPotWithCompost2 = {
      id = "fillPotWithCompost2",
      highlights = {
        { coords = { 3231, 3486, 0 }, kind = "object", name = "GARDEN_ORCHID_YELLOW_PATCH" },
      },
      requires = {
        { id = 6034, name = "Normal/Super/Ultra compost" },
      },
      text = "Fill the plantpots in Ellamaria's garden with compost.",
    },
    fishForRing = {
      id = "fishForRing",
      highlights = {
        { coords = { 3085, 3503, 0 }, kind = "object", name = "WELL" },
        { id = 307, kind = "item" },
      },
      requires = {
        { id = 307, name = "Fishing rod" },
      },
      text = "Use a fishing rod on the well in Edgeville to retrieve the ring of charos. This can take a few attempts.",
    },
    giveElstanMarigold = {
      id = "giveElstanMarigold",
      dialog = { "I have those marigolds for you." },
      highlights = {
        { coords = { 3056, 3311, 0 }, kind = "npc", name = "ELSTAN" },
      },
      requires = {
        { id = 6010, name = "Marigold" },
      },
      text = "Give Elstan a marigold for his seeds.",
    },
    pickPinkRoses = {
      id = "pickPinkRoses",
      highlights = {
        { coords = { 3051, 3506, 0 }, kind = "object", name = "GARDEN_ROSES_PINK" },
      },
      text = "Take some seeds from the pink roses.",
    },
    pickRedRoses = {
      id = "pickRedRoses",
      highlights = {
        { coords = { 3048, 3505, 0 }, kind = "object", name = "GARDEN_ROSES_RED" },
      },
      text = "Take some seeds from the red roses.",
    },
    pickWhiteRoses = {
      id = "pickWhiteRoses",
      highlights = {
        { coords = { 3055, 3505, 0 }, kind = "object", name = "GARDEN_ROSES_WHITE" },
      },
      text = "Take some seeds from the white roses.",
    },
    plantCabbage = {
      id = "plantCabbage",
      highlights = {
        { coords = { 2669, 3378, 0 }, kind = "object", name = "FARMING_VEG_PATCH_5" },
      },
      requires = {
        { name = "Cabbage seeds (6 to be safe)", quantity = 3 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant cabbage seeds in the patches near Kragen. Plant in both to be safe.",
    },
    plantDelphinium = {
      id = "plantDelphinium",
      highlights = {
        { coords = { 3226, 3477, 0 }, kind = "object", name = "GARDEN_DELPHINIUM_PATCH" },
        { id = 34438, kind = "item" },
      },
      requires = {
        { id = 34438, name = "Delphinium seeds", quantity = 4 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant the delphinum seeds.",
    },
    plantMarigolds = {
      id = "plantMarigolds",
      highlights = {
        { coords = { 3055, 3308, 0 }, kind = "object", name = "FARMING_FLOWER_PATCH_1" },
        { id = 5096, kind = "item" },
      },
      requires = {
        { id = 5096, name = "Marigold seed" },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
        { id = 952, name = "Spade" },
      },
      text = "Plant a marigold near to Elstan.",
    },
    plantOnions = {
      id = "plantOnions",
      highlights = {
        { coords = { 3601, 3529, 0 }, kind = "object", name = "FARMING_VEG_PATCH_7" },
      },
      requires = {
        { name = "Onion seeds (6 to be safe)", quantity = 3 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
        { id = 952, name = "Spade" },
      },
      text = "Plant onions in a patch near Lyra. Plant in both for the best chance of one not dying.",
    },
    plantPinkOrchid = {
      id = "plantPinkOrchid",
      highlights = {
        { coords = { 3229, 3486, 0 }, kind = "object", name = "GARDEN_ORCHID_PINK_PATCH" },
      },
      requires = {
        { name = "Orchid seeds (pink)", quantity = 3 },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant the pink orchids in the marked plantpot.",
    },
    plantPinkRose = {
      id = "plantPinkRose",
      highlights = {
        { coords = { 3227, 3472, 0 }, kind = "object", name = "GARDEN_ROSEBUSH_PATCH_PINK" },
        { id = 6455, kind = "item" },
      },
      requires = {
        { id = 6455, name = "Pink rose seed", quantity = 4 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant the rose seeds.",
    },
    plantRedRose = {
      id = "plantRedRose",
      highlights = {
        { coords = { 3229, 3472, 0 }, kind = "object", name = "GARDEN_ROSEBUSH_PATCH_RED" },
        { id = 6454, kind = "item" },
      },
      requires = {
        { id = 6454, name = "Red rose seed", quantity = 4 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      substeps = {
        { id = "plantPinkRose" },
        { id = "plantWhiteRose" },
      },
      text = "Plant the rose seeds.",
    },
    plantSnowdrop = {
      id = "plantSnowdrop",
      highlights = {
        { coords = { 3232, 3483, 0 }, kind = "object", name = "GARDEN_SNOWDROP_PATCH" },
      },
      requires = {
        { name = "Snowdrop seeds", quantity = 4 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant snowdrops in the east patch.",
    },
    plantVine = {
      id = "plantVine",
      highlights = {
        { coords = { 3227, 3483, 0 }, kind = "object", name = "GARDEN_VINE_PATCH" },
        { id = 6456, kind = "item" },
      },
      requires = {
        { id = 6456, name = "Vine seeds", quantity = 4 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant the vine seeds.",
    },
    plantWhiteRose = {
      id = "plantWhiteRose",
      highlights = {
        { coords = { 3232, 3472, 0 }, kind = "object", name = "GARDEN_ROSEBUSH_PATCH_WHITE" },
        { id = 6453, kind = "item" },
      },
      requires = {
        { id = 6453, name = "White rose seed", quantity = 4 },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant the rose seeds.",
    },
    plantWhiteTree = {
      id = "plantWhiteTree",
      highlights = {
        { coords = { 3230, 3475, 0 }, kind = "object", name = "GARDEN_WHITE_TREE_PATCH" },
        { id = 6464, kind = "item" },
      },
      requires = {
        { id = 6464, name = "White tree sapling" },
        { id = 5341, name = "Rake" },
        { id = 952, name = "Spade" },
      },
      text = "Plant the white tree.",
    },
    plantYellowOrchid = {
      id = "plantYellowOrchid",
      highlights = {
        { coords = { 3231, 3486, 0 }, kind = "object", name = "GARDEN_ORCHID_YELLOW_PATCH" },
      },
      requires = {
        { name = "Orchid seeds (yellow)", quantity = 3 },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant the yellow orchids in the marked plantpot.",
    },
    pushFaladorStatue = {
      id = "pushFaladorStatue",
      highlights = {
        { coords = { 3230, 3479, 0 }, kind = "object", name = "GARDEN_SARADOMIN_STATUE_MULTI" },
      },
      text = "Push the trolley out of Falador, then to the marked plinth in the garden. Right-click 'place' the statue when it's next to the plinth.",
    },
    pushLumbridgeStatue = {
      id = "pushLumbridgeStatue",
      highlights = {
        { coords = { 3233, 3487, 0 }, kind = "object", name = "GARDEN_KING_STATUE_MULTI" },
      },
      text = "Push the trolley across the River Lum, then to the marked plinth in the garden. Right-click 'place' the statue when it's next to the plinth.",
    },
    talkToAlain = {
      id = "talkToAlain",
      dialog = { "I need to ask you about strong plant cures." },
      highlights = {
        { coords = { 2933, 3441, 0 }, kind = "npc", name = "FARMING_GARDENER_TREE_1" },
      },
      text = "Talk to Alain in Taverley with your ring of charos UNEQUIPPED.",
    },
    talkToAlthric = {
      id = "talkToAlthric",
      dialog = { "[Charm] These are the most beautiful rosebushes I've ever seen." },
      highlights = {
        { coords = { 3052, 3502, 0 }, kind = "npc", name = "BROTHER_ALTHRIC" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to Brother Altheric in the Edgeville Monastery.",
    },
    talkToBernald = {
      id = "talkToBernald",
      dialog = { "[Charm] But it is the only way that these vines will be cured.", "I accept the deal." },
      highlights = {
        { coords = { 2915, 3534, 0 }, kind = "npc", name = "BERNALD" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to Bernald in Burthorpe.",
    },
    talkToBernaldForSeeds = {
      id = "talkToBernaldForSeeds",
      highlights = {
        { coords = { 2915, 3534, 0 }, kind = "npc", name = "BERNALD" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to Bernald for his seeds.",
    },
    talkToDantaera = {
      id = "talkToDantaera",
      dialog = {
        "Do you know how I could grow a White Tree?",
        "[Charm] I think that there is something that you are not telling me.",
        "[Charm] A secret is a dreadful burden to have to keep to yourself.",
        "[Charm] Unless you allow me to do this she will die anyway.",
      },
      highlights = {
        { coords = { 2812, 3464, 0 }, kind = "npc", name = "DANTAERA" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to Dantaera north of Catherby.",
    },
    talkToEllamariaForTrolley = {
      id = "talkToEllamariaForTrolley",
      dialog = { "How am I supposed to move statues all the way here?" },
      highlights = {
        { coords = { 3230, 3478, 0 }, kind = "npc", name = "QUEEN_ELLAMARIA" },
      },
      text = "Talk to Ellamaria for a trolley.",
    },
    talkToEllmariaAfterGrown = {
      id = "talkToEllmariaAfterGrown",
      highlights = {
        { coords = { 3230, 3478, 0 }, kind = "npc", name = "QUEEN_ELLAMARIA" },
      },
      text = "Talk to Ellamaria once everything's finished growing.",
    },
    talkToElstan = {
      id = "talkToElstan",
      dialog = {
        "Do you have any delphinium seeds to spare?",
        "[Charm] That is why I have come to an expert for advice.",
        "[Charm] Not just AN expert, Elstan - they say you are THE expert.",
        "[Charm] Oh no, I love listening to gardening stories...",
        "[Charm] Millions? Ah, just what I wanted to hear...",
        "Okay, I'll grow you some marigolds.",
      },
      highlights = {
        { coords = { 3056, 3311, 0 }, kind = "npc", name = "ELSTAN" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to Elstan north west of Draynor Village.",
    },
    talkToKragen = {
      id = "talkToKragen",
      dialog = {
        "Do you have any snowdrop seeds to spare?",
        "[Charm] You seem to be a little irritable, my friend.",
        "[Charm] I don't like to see a fellow human being so upset.",
        "[Charm] So what ails you, my friend?",
        "[Charm] Well, is there anything I can do for you?",
        "[Charm] So what can I do for you?",
        "That's a deal - I'll let you know when your cabbages are ready.",
      },
      highlights = {
        { coords = { 2668, 3376, 0 }, kind = "npc", name = "KRAGEN" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to Kragen northeast of Ardougne.",
    },
    talkToKragenAgain = {
      id = "talkToKragenAgain",
      dialog = { "Okay, I've grown those cabbages like you asked." },
      highlights = {
        { coords = { 2668, 3376, 0 }, kind = "npc", name = "KRAGEN" },
      },
      substeps = {
        { id = "waitForKragenToGrow" },
      },
      text = "Talk to Kragen northeast of Ardougne for his seeds.",
    },
    talkToLyra = {
      id = "talkToLyra",
      dialog = {
        "Do you have any orchid seeds to spare?",
        "[Charm] If you tell me your problems, I may be able to help you.",
        "[Charm] Yes, I was wondering about that.",
        "[Charm] Times must be very hard for you.",
        "[Charm] Whatever you've done, I'm sure you had just cause.",
        "[Charm] And what is the nature of this fee that you pay?",
        "[Charm] If not yours, then whose blood are you offering?",
        "[Charm] How can you deal with so much guilt?",
        "That's a deal - I'll grow a patch of onions for you.",
      },
      highlights = {
        { coords = { 3608, 3528, 0 }, kind = "npc", name = "LYRA" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to Lyra west of Port Phasmatys.",
    },
    talkToLyraAgain = {
      id = "talkToLyraAgain",
      dialog = { "Okay, I've grown those onions like you asked." },
      highlights = {
        { coords = { 3608, 3528, 0 }, kind = "npc", name = "LYRA" },
      },
      substeps = {
        { id = "waitForLyraToGrow" },
      },
      text = "Talk to Lyra west of Port Phasmatys again for her seeds.",
    },
    talkToRoald = {
      id = "talkToRoald",
      dialog = {
        "Ask King Roald to follow me.",
        "[Charm] Of course, your majesty - please forgive me.",
        "[Charm] The Queen asked me to bring you.",
        "Would you like to follow me for a minute?",
      },
      highlights = {
        { coords = { 3221, 3473, 0 }, kind = "npc", name = "KING_ROALD" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Talk to King Roald in Varrock Castle, watch the cutscene, then finish the dialog with Ellamaria to finish the quest!",
    },
    talkToWom = {
      id = "talkToWom",
      dialog = {
        "Queen Ellamaria has sent me to seek your guidance.",
        "I have returned to you with the Ring of Charos.",
        "Can I retake the diplomacy test?",
      },
      highlights = {
        { coords = { 3089, 3254, 0 }, kind = "npc", name = "WISE_OLD_MAN" },
      },
      requires = {
        { id = 4202, name = "Ring of Charos" },
      },
      text = "Talk to the Wise Old Man in Draynor Village.",
    },
    topStep = {
      id = "topStep",
      dialog = { "I would be happy to help someone who is so in touch with the people." },
      highlights = {
        { coords = { 3230, 3478, 0 }, kind = "npc", name = "QUEEN_ELLAMARIA" },
      },
      text = "Talk to Ellamaria east of Varrock Castle.",
    },
    useCanOnPot = {
      id = "useCanOnPot",
      requires = {
        { id = 6462, name = "White tree shoot (pot)" },
        { name = "Watering can" },
      },
      text = "Water the white tree shoot.",
    },
    useCharosOnWell = {
      id = "useCharosOnWell",
      highlights = {
        { coords = { 3085, 3503, 0 }, kind = "object", name = "WELL" },
        { id = 6465, kind = "item" },
      },
      requires = {
        { id = 6465, name = "Ring of charos (a)" },
      },
      text = "Use the Ring of charos(a) on the well in Edgeville.",
    },
    useCureOnVine = {
      id = "useCureOnVine",
      highlights = {
        { coords = { 2915, 3534, 0 }, kind = "object", name = "GARDEN_BURTHORPE_VINES" },
        { id = 6036, kind = "item" },
      },
      requires = {
        { id = 6036, name = "Plant cure" },
      },
      text = "Use plant cure on Bernald's grapevines.",
    },
    useEssenceOnCure = {
      id = "useEssenceOnCure",
      requires = {
        { id = 6467, name = "Rune dust" },
        { id = 6036, name = "Plant cure" },
      },
      text = "Use the rune dust on some plant cure.",
    },
    useHammerOnEssence = {
      id = "useHammerOnEssence",
      requires = {
        { id = 2347, name = "Hammer" },
        { name = "Rune/Pure essence" },
      },
      text = "Use some essence on an anvil.",
    },
    useMagicalCureOnVine = {
      id = "useMagicalCureOnVine",
      highlights = {
        { coords = { 2915, 3534, 0 }, kind = "object", name = "GARDEN_BURTHORPE_VINES" },
      },
      requires = {
        { name = "Plant cure (improved)" },
      },
      text = "Use the enhanced plant cure on Bernald's grapevines.",
    },
    usePestleOnShards = {
      id = "usePestleOnShards",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 6466, name = "Rune shards" },
      },
      text = "Use a pestle and mortar on the essence shards.",
    },
    useSecateursOnWhiteTree = {
      id = "useSecateursOnWhiteTree",
      highlights = {
        { coords = { 3008, 3498, 0 }, kind = "object", name = "GARDEN_WHITE_TREE_DEAD" },
        { id = 5329, kind = "item" },
      },
      requires = {
        { id = 5329, name = "Secateurs" },
        { id = 5354, name = "Filled plant pot" },
        { id = 5325, name = "Gardening trowel" },
        { name = "Watering can" },
      },
      text = "Use secateurs on the white tree on top of Ice Mountain.",
    },
    useShootOnPot = {
      id = "useShootOnPot",
      requires = {
        { id = 6461, name = "White tree shoot" },
        { id = 5354, name = "Filled plant pot" },
      },
      text = "Use the shoot on a plant pot.",
    },
    useTrolleyOnFaladorStatue = {
      id = "useTrolleyOnFaladorStatue",
      highlights = {
        { coords = { 2965, 3381, 0 }, kind = "object", name = "FALADOR_STATUE_SARADOMIN" },
      },
      requires = {
        { id = 6478, name = "Trolley" },
      },
      text = "Use the trolley on the statue of Saradomin in Falador.",
    },
    useTrolleyOnLumbridgeStatue = {
      id = "useTrolleyOnLumbridgeStatue",
      highlights = {
        { coords = { 3231, 3217, 0 }, kind = "object", name = "GARDEN_LUMBRIDGE_STATUE" },
        { id = 6478, kind = "item" },
      },
      requires = {
        { id = 6478, name = "Trolley" },
      },
      text = "Use a trolley on the king statue outside Lumbridge Castle.",
    },
    waitForKragenToGrow = {
      id = "waitForKragenToGrow",
      highlights = {
        { coords = { 2669, 3378, 0 }, kind = "object", name = "FARMING_VEG_PATCH_5" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Wait for your cabbages to finish growing. If they died you'll need to plant more in Kragen's patches.",
    },
    waitForLyraToGrow = {
      id = "waitForLyraToGrow",
      highlights = {
        { coords = { 3601, 3529, 0 }, kind = "object", name = "FARMING_VEG_PATCH_7" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Wait for your onions to finish growing. If they died you'll need to plant more in Lyra's patches.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToWom", trackerValue = 10 },
    { id = "talkToWom", trackerValue = 20 },
    { id = "talkToWom", trackerValue = 30 },
    {
      rules = {
        {
          id = "talkToEllmariaAfterGrown",
          when = {
            {
              all = {
                {
                  ["not"] = {
                    any = {
                      { lte = 3, varbit = "GARDEN_DELPHINIUMS_VARBIT" },
                      { lte = 1, varbit = "GARDEN_ORCHIDS_YELLOW_VARBIT" },
                      { lte = 3, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
                      { lte = 3, varbit = "GARDEN_SNOWDROPS_VARBIT" },
                      { lte = 3, varbit = "GARDEN_WHITE_TREE_VARBIT" },
                      { lte = 3, varbit = "GARDEN_ROSEBUSH_RED_VARBIT" },
                      { lte = 1, varbit = "GARDEN_ORCHIDS_PINK_VARBIT" },
                      { lte = 3, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
                      { lte = 3, varbit = "GARDEN_VINES_VARBIT" },
                    },
                  },
                },
                { eq = 2, varbit = "GARDEN_KING_STATUE_VARBIT" },
                { eq = 2, varbit = "GARDEN_SARADOMIN_STATUE_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "getStatues",
          when = {
            {
              ["not"] = {
                any = {
                  { lte = 3, varbit = "GARDEN_DELPHINIUMS_VARBIT" },
                  { lte = 1, varbit = "GARDEN_ORCHIDS_YELLOW_VARBIT" },
                  { lte = 3, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
                  { lte = 3, varbit = "GARDEN_SNOWDROPS_VARBIT" },
                  { lte = 3, varbit = "GARDEN_WHITE_TREE_VARBIT" },
                  { lte = 3, varbit = "GARDEN_ROSEBUSH_RED_VARBIT" },
                  { lte = 1, varbit = "GARDEN_ORCHIDS_PINK_VARBIT" },
                  { lte = 3, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
                  { lte = 3, varbit = "GARDEN_VINES_VARBIT" },
                },
              },
            },
          },
        },
        {
          ["goto"] = "plantGarden",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_7_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_5_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_RED_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
                { eq = 5, varbit = "GARDEN_BERNALD_VARBIT" },
                { eq = 3, varbit = "GARDEN_KRAGEN_VARBIT" },
                { eq = 3, varbit = "GARDEN_LYRA_VARBIT" },
                { eq = 4, varbit = "GARDEN_ELSTAN_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "gettingLastSeeds",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_7_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_5_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_RED_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
                { eq = 5, varbit = "GARDEN_BERNALD_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "helpingBernald",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_7_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_5_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_RED_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
                { eq = 0, varbit = "GARDEN_RING_IN_WELL_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "gettingRing",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_7_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_5_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_RED_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_WHITE_VARBIT" },
                { gte = 4, varbit = "GARDEN_ROSEBUSH_PINK_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "helpingAlthric",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_7_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_5_VARBIT" },
                { gte = 4, varbit = "GARDEN_WHITE_TREE_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "helpingDantaera",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_7_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_5_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "helpingKragen",
          when = {
            {
              all = {
                { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
                { eq = 1, varbit = "GARDEN_PATCH_7_VARBIT" },
              },
            },
          },
        },
        {
          ["goto"] = "helpingLyra",
          when = {
            { gte = 2, varbit = "GARDEN_ELSTAN_VARBIT" },
          },
        },
        { ["goto"] = "helpingElstan", when = {} },
      },
      trackerValue = 40,
    },
    { id = "talkToRoald", trackerValue = 50 },
  },
  spec = "1.0",
}
