return {
  id = "the_path_of_glouphrie",
  title = "The Path Of Glouphrie",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "The Eyes Of Glouphrie" },
      { title = "Waterfall Quest" },
      { title = "Tree Gnome Village" },
    },
    skills = {
      { level = 60, skill = "Strength" },
      { level = 56, skill = "Slayer" },
      { level = 56, skill = "Thieving" },
      { level = 47, skill = "Ranged" },
      { level = 45, skill = "Agility" },
    },
  },
  itemsRequired = {
    { name = "Any crossbow" },
    { id = 9419, name = "Mith grapple" },
    { name = "Tree Gnome Village dungeon key" },
    { id = -1, name = "Combat equipment", quantity = -1 },
    { id = 143, name = "Prayer potions", quantity = -1 },
    { name = "Food", quantity = -1 },
  },
  recommended = {
    items = {
      { oneOf = { { id = 4166, name = "Earmuffs" }, { id = 13263, name = "Slayer helmet" } }, name = "Earmuffs or a Slayer helmet" },
      { id = 2566, name = "Teleport to Castle Wars (Fairy Ring BKP or Ring of Dueling [2])" },
      { name = "Several run restore items", quantity = -1 },
    },
  },
  enemies = {
    { name = "3 Warped Terrorbirds (level 138)" },
    { name = "Evil Creature (level 1)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "30000 Strength XP",
      "20000 Slayer XP",
      "5000 Thieving XP",
      "5000 Magic XP",
      "Access to the Poison Waste Dungeon",
      "Ability to unlock warped creatures as a Slayer task",
      "Access to a new spirit tree destination in the Poison Waste",
    },
  },
  sections = {
    {
      requirements = {
        { name = "11 free inventory slots" },
        { name = "Tree Gnome Village dungeon key" },
      },
      steps = { "talkToKingBolren", "talkToKingBolrenAgain", "golrie" },
      name = "Starting off",
    },
    {
      requirements = {
        { name = "11 free inventory slots" },
      },
      steps = { "enterStoreroom", "solveMonolithPuzzle", "learnLore", "solveYewnocksMachinePuzzle", "watchCutscene" },
      name = "Unveil the Evil creature",
    },
    {
      steps = { "killEvilCreature", "informKingBolren", "talkToGianneJnr" },
      name = "Inform King Bolren",
    },
    {
      requirements = {
        { name = "Any crossbow" },
        { id = 9419, name = "Mith grapple" },
        { id = -1, name = "Combat equipment", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = 11749, name = "Crystal chime" },
      },
      recommended = {
        { name = "Earmuffs or a Slayer helmet" },
        { name = "Several run restore items", quantity = -1 },
      },
      steps = { "talkToLongramble", "talkToSpiritTree", "useCrystalChime", "talkToSpiritTreeAgain" },
      name = "Find Longramble",
    },
    {
      requirements = {
        { name = "Any crossbow" },
        { id = 9419, name = "Mith grapple" },
        { id = -1, name = "Combat equipment", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = 11749, name = "Crystal chime" },
      },
      recommended = {
        { name = "Earmuffs or a Slayer helmet" },
        { name = "Several run restore items", quantity = -1 },
      },
      steps = {
        "enterSewer",
        "sewer1Ladder",
        "sewer2Ladder",
        "sewer3Ladder",
        "sewer4Ladder",
        "sewer5Ladder",
        "bossDoor",
        "bossStep",
        "peekHeavyDoor",
        "watchFinalCutscene",
        "talkToHazelmere",
      },
      name = "The Warped Depths",
    },
  },
  shared = {
    enterStoreroom = {
      rules = {
        {
          highlights = {
            { coords = { 2544, 9571, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_ROVING" },
            { kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_WATERFALL" },
          },
          text = "",
          when = {
            { box = { 2503, 9546, 2557, 9588, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2608, 4451, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_ROVING" },
          },
          substeps = {
            { id = "step_1" },
            { id = "step_2" },
          },
          text = "",
          when = {
            { box = { 2560, 4426, 2627, 4477, 0 } },
          },
        },
        {
          id = "step_1",
          when = {
            {
              any = {
                { box = { 2514, 3161, 2542, 3175, 0 } },
                { box = { 2543, 3167, 2547, 3172, 0 } },
                { box = { 2522, 3158, 2542, 3160, 0 } },
              },
            },
          },
        },
        { id = "step_2", when = {} },
      },
      text = "Enter the storeroom to the east in the Tree Gnome Village dungeon.",
    },
    enterStoreroomPuzzle = {
      rules = {
        {
          highlights = {
            { coords = { 2544, 9571, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_ROVING" },
            { kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_WATERFALL" },
          },
          text = "Enter the storeroom to the east in the Tree Gnome Village dungeon.",
          when = {
            { box = { 2503, 9546, 2557, 9588, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2608, 4451, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_ROVING" },
            { kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_WATERFALL" },
          },
          text = "Enter the storeroom to the east in the Tree Gnome Village dungeon.",
          when = {
            { box = { 2560, 4426, 2627, 4477, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2515, 3161, 0 }, kind = "object", name = "TREEGNOMELOOSERAILING" },
          },
          text = "Squeeze through the loose railing.",
          when = {
            {
              any = {
                { box = { 2514, 3161, 2542, 3175, 0 } },
                { box = { 2543, 3167, 2547, 3172, 0 } },
                { box = { 2522, 3158, 2542, 3160, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2533, 3155, 0 }, kind = "object", name = "ROVING_GOLRIE_LADDER_TO_CELLAR" },
          },
          text = "Climb down the ladder to the Tree Gnome Village dungeon.",
          when = {},
        },
      },
      text = "Get to Yewnock's storeroom.",
    },
    learnLore = {
      rules = {
        {
          text = "Click Chapter 3 to learn about the old foe.",
          when = {
            {
              all = {
                { widget = { "chapter 1. bad advice" } },
                { eq = 1, varbit = "POG_BOLRIE_DIARY_1" },
                { eq = 1, varbit = "POG_BOLRIE_DIARY_2" },
              },
            },
          },
        },
        {
          text = "Click Chapter 2 to learn about the great king's death.",
          when = {
            {
              all = {
                { widget = { "chapter 1. bad advice" } },
                { eq = 1, varbit = "POG_BOLRIE_DIARY_1" },
              },
            },
          },
        },
        {
          text = "Click Chapter 1 to learn about the mysterious stranger.",
          when = {
            { widget = { "chapter 1. bad advice" } },
          },
        },
        {
          highlights = {
            { coords = { 2776, 4252, 0 }, kind = "object", name = "POG_LECTURN" },
          },
          text = "Click the lectern.",
          when = {},
        },
      },
      text = "Learn about the lore. All items left on the ground are lost.",
    },
  },
  stepDefs = {
    bossDoor = {
      id = "bossDoor",
      recommended = {
        { name = "(PrayerRequirement — unsupported)" },
        { name = "Earmuffs or a Slayer helmet" },
      },
      highlights = {
        { coords = { 1506, 4319, 1 }, kind = "object", name = "POG_SEWER_GRATE_DOOR_INSTANCE_CLOSED" },
      },
      text = "Go to the boss room to the north. Re-activate your run if you step in any puddles.",
    },
    bossStep = {
      id = "bossStep",
      recommended = {
        { name = "Earmuffs or a Slayer helmet" },
      },
      text = "Kill the Terrorbirds. You can use the pillars around the room to only fight one at a time. They fight with both Melee and Ranged.",
    },
    climbDownIntoTreeGnomeVillageDungeon = {
      id = "climbDownIntoTreeGnomeVillageDungeon",
      highlights = {
        { coords = { 2533, 3155, 0 }, kind = "object", name = "ROVING_GOLRIE_LADDER_TO_CELLAR" },
      },
      text = "",
    },
    enterSewer = {
      id = "enterSewer",
      recommended = {
        { name = "Earmuffs or a Slayer helmet" },
      },
      highlights = {
        { coords = { 2322, 3101, 0 }, kind = "object", name = "POG_CANYON_SEWER_ENTRANCE_LOWER_02" },
      },
      requires = {
        { id = -1, name = "Combat equipment", quantity = -1 },
        { id = 143, name = "Prayer potions", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = 11749, name = "Crystal chime" },
      },
      text = "Enter the sewer to the west of the Spirit tree.",
    },
    enterTreeGnomeVillageMazeFromMiddle = {
      id = "enterTreeGnomeVillageMazeFromMiddle",
      highlights = {
        { coords = { 2515, 3161, 0 }, kind = "object", name = "TREEGNOMELOOSERAILING" },
      },
      text = "",
    },
    golrie = {
      id = "golrie",
      rules = {
        {
          dialog = { "I need your help with a device." },
          highlights = {
            { coords = { 2514, 9580, 0 }, kind = "npc", name = "ROVING_GOLRIE" },
            { kind = "npc", name = "GOLRIE_WATERFALL_QUEST" },
          },
          text = "You'll need to talk to Golrie again after giving him the key.",
          when = {
            {
              all = {
                { box = { 2505, 9576, 2526, 9587, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2515, 9575, 0 }, kind = "object", name = "GOLRIE_GATE_WATERFALL_QUEST" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2503, 9546, 2557, 9588, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2548, 9565, 0 }, kind = "object", name = "GOLRIE_CRATE_WATERFALL_QUEST" },
          },
          text = "Get the Tree Gnome Village dungeon key from the crate to the north-east.",
          when = {
            { box = { 2503, 9546, 2557, 9588, 0 } },
          },
        },
        {
          dialog = { "I need your help with a device." },
          highlights = {
            { coords = { 2580, 4450, 0 }, kind = "npc", name = "ROVING_GOLRIE" },
            { kind = "npc", name = "GOLRIE_WATERFALL_QUEST" },
          },
          substeps = {
            { id = "enterTreeGnomeVillageMazeFromMiddle" },
            { id = "climbDownIntoTreeGnomeVillageDungeon" },
          },
          text = "",
          when = {
            { box = { 2560, 4426, 2627, 4477, 0 } },
          },
        },
        {
          id = "enterTreeGnomeVillageMazeFromMiddle",
          when = {
            {
              any = {
                { box = { 2514, 3161, 2542, 3175, 0 } },
                { box = { 2543, 3167, 2547, 3172, 0 } },
                { box = { 2522, 3158, 2542, 3160, 0 } },
              },
            },
          },
        },
        { id = "climbDownIntoTreeGnomeVillageDungeon", when = {} },
      },
      text = "Talk to Golrie in the Tree Gnome Village dungeon.",
    },
    informKingBolren = {
      id = "informKingBolren",
      highlights = {
        { coords = { 2542, 3169, 0 }, kind = "npc", name = "KING_BOLREN" },
      },
      text = "Talk to King Bolren about your next step.",
    },
    killEvilCreature = {
      id = "killEvilCreature",
      rules = {
        {
          highlights = {
            { coords = { 2597, 4435, 0 }, kind = "object", name = "ROVING_GOLRIE_LADDER_FROM_CELLAR" },
          },
          text = "Exit the dungeon.",
          when = {
            { box = { 2560, 4426, 2627, 4477, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2533, 9555, 0 }, kind = "object", name = "LADDER_FROM_CELLAR_DIRECTIONAL" },
          },
          text = "Exit the dungeon.",
          when = {
            { box = { 2503, 9546, 2557, 9588, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2789, 4241, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE" },
          },
          text = "Exit the storeroom.",
          when = {
            { box = { 2752, 4224, 2815, 4287, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2515, 3161, 0 }, kind = "object", name = "TREEGNOMELOOSERAILING" },
          },
          text = "",
          when = {
            {
              ["not"] = {
                any = {
                  { box = { 2514, 3161, 2542, 3175, 0 } },
                  { box = { 2543, 3167, 2547, 3172, 0 } },
                  { box = { 2522, 3158, 2542, 3160, 0 } },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2542, 3169, 0 }, kind = "npc", name = "POG_FLUFFIE_EVIL_1" },
          },
          text = "",
          when = {},
        },
      },
      text = "Kill the Evil Creature next to King Bolren.",
    },
    peekHeavyDoor = {
      id = "peekHeavyDoor",
      highlights = {
        { coords = { 1521, 4319, 1 }, kind = "object", name = "POG_HATCH_DOOR_MULTI" },
      },
      text = "Peek through the heavy door.",
    },
    sewer1Ladder = {
      id = "sewer1Ladder",
      recommended = {
        { name = "Earmuffs or a Slayer helmet" },
      },
      highlights = {
        { kind = "object", name = "POG_SEWER_PIPE_SIDE_LADDER" },
      },
      text = "Climb up the ladder.",
    },
    sewer2Ladder = {
      id = "sewer2Ladder",
      recommended = {
        { name = "(PrayerRequirement — unsupported)" },
        { name = "Earmuffs or a Slayer helmet" },
      },
      highlights = {
        { coords = { 1529, 4236, 1 }, kind = "object", name = "POG_SEWER_LADDER_TOP" },
      },
      text = "Climb down the ladder to the east.",
    },
    sewer3Ladder = {
      id = "sewer3Ladder",
      recommended = {
        { name = "(PrayerRequirement — unsupported)" },
        { name = "Earmuffs or a Slayer helmet" },
      },
      highlights = {
        { coords = { 1529, 4253, 0 }, kind = "object", name = "POG_SEWER_PIPE_SIDE_LADDER" },
      },
      text = "Climb up the ladder.",
    },
    sewer4Ladder = {
      id = "sewer4Ladder",
      recommended = {
        { name = "(PrayerRequirement — unsupported)" },
        { name = "Earmuffs or a Slayer helmet" },
      },
      highlights = {
        { coords = { 1486, 4282, 1 }, kind = "object", name = "POG_SEWER_LADDER_TOP" },
      },
      text = "Climb down the ladder to the north-west. Re-activate your run if you step in any puddles.",
    },
    sewer5Ladder = {
      id = "sewer5Ladder",
      recommended = {
        { name = "(PrayerRequirement — unsupported)" },
        { name = "Earmuffs or a Slayer helmet" },
      },
      highlights = {
        { coords = { 1499, 4282, 0 }, kind = "object", name = "POG_SEWER_PIPE_SIDE_LADDER" },
      },
      text = "Climb up the ladder.",
    },
    solveMonolithPuzzle = {
      id = "solveMonolithPuzzle",
      info = {
        "Push the southern monolith north once, then open the chest for some shapes.",
        "Push the south-west monolith north once and the north-west monolith east once, then open the chest for more shapes and picklock the small chest for a key.",
        "Push the small monolith south once and the north-west monolith west once, then search the big chest for the strongroom key and crystal chime seed.",
        "Open the chest to the east for more shapes, then inspect the Singing bowl and click it again to create the Crystal chime.",
        "Push the south-east monolith west once, then unlock the gate to Yewnock's machine room.",
      },
      text = "Unlock Yewnock's machine room in the Tree Gnome Village dungeon.",
    },
    solveYewnocksMachinePuzzle = {
      id = "solveYewnocksMachinePuzzle",
      info = {
        "Operate Yewnock's machine to see the target values, then insert discs matching those values.",
        "Get more discs from the chests outside, and use Yewnock's exchanger next to the machine to swap discs you don't need. You can drop leftover discs.",
      },
      substeps = {
        { text = "Get to Yewnock's storeroom." },
      },
      text = "Solve the disc puzzle.",
    },
    step_1 = {
      id = "step_1",
      highlights = {
        { coords = { 2515, 3161, 0 }, kind = "object", name = "TREEGNOMELOOSERAILING" },
      },
      text = "",
    },
    step_2 = {
      id = "step_2",
      highlights = {
        { coords = { 2533, 3155, 0 }, kind = "object", name = "ROVING_GOLRIE_LADDER_TO_CELLAR" },
      },
      text = "",
    },
    step_3 = {
      id = "step_3",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      text = "Talk to Gianne jnr. in Tree Gnome Stronghold to ask for Longramble's whereabouts.",
    },
    step_4 = {
      id = "step_4",
      highlights = {
        { coords = { 2466, 3495, 3 }, kind = "object", name = "GRAND_TREE_F3_LADDER" },
      },
      text = "",
    },
    step_5 = {
      id = "step_5",
      dialog = { "Climb Down." },
      highlights = {
        { coords = { 2466, 3495, 2 }, kind = "object", name = "GRAND_TREE_F2_LADDER" },
      },
      text = "",
    },
    talkToGianneJnr = {
      id = "talkToGianneJnr",
      dialog = { "I need your help finding a certain gnome." },
      highlights = {
        { coords = { 2439, 3502, 1 }, kind = "npc", name = "ALUFT_GNOME_DELIVERY_CONTROLLER" },
      },
      substeps = {
        { id = "step_3" },
        { id = "step_4" },
        { id = "step_5" },
      },
      text = "Talk to Gianne jnr. in Tree Gnome Stronghold to ask for Longramble's whereabouts.",
    },
    talkToHazelmere = {
      id = "talkToHazelmere",
      highlights = {
        { coords = { 2678, 3086, 1 }, kind = "npc", name = "GRANDTREE_HAZELMERE" },
      },
      text = "Talk to Hazelmere. If you didn't have room for all 4 lamps, you can speak to Hazelmere after the quest to recover any lost lamps.",
    },
    talkToKingBolren = {
      id = "talkToKingBolren",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2542, 3169, 0 }, kind = "npc", name = "KING_BOLREN" },
      },
      text = "Talk to King Bolren in the Tree Gnome Village to start the quest.",
    },
    talkToKingBolrenAgain = {
      id = "talkToKingBolrenAgain",
      highlights = {
        { coords = { 2542, 3169, 0 }, kind = "npc", name = "KING_BOLREN" },
      },
      text = "Talk to King Bolren again.",
    },
    talkToLongramble = {
      id = "talkToLongramble",
      rules = {
        {
          recommended = {
            { name = "Earmuffs or a Slayer helmet" },
          },
          highlights = {
            { coords = { 2340, 3094, 0 }, kind = "npc", name = "POG_GNOME_LONGRAMBLE" },
          },
          text = "",
          when = {
            { box = { 2328, 3082, 2346, 3103, 0 } },
          },
        },
        {
          recommended = {
            { name = "Earmuffs or a Slayer helmet" },
          },
          dialog = { "Castle Wars Arena." },
          highlights = {
            { coords = { 2333, 3081, 0 }, kind = "object", name = "POG_GRAPPLE_TREE_BASE_OP" },
          },
          text = "",
          when = {},
        },
      },
      text = "Go to Longramble, make sure to head to a bank & gear up first. You can drop all leftover discs.",
    },
    talkToSpiritTree = {
      id = "talkToSpiritTree",
      rules = {
        {
          highlights = {
            { coords = { 2339, 3111, 0 }, kind = "object", name = "POG_SPIRIT_TREE_MULTI" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Spirit Tree.",
    },
    talkToSpiritTreeAgain = {
      id = "talkToSpiritTreeAgain",
      rules = {
        {
          highlights = {
            { coords = { 2339, 3111, 0 }, kind = "object", name = "POG_SPIRIT_TREE_MULTI" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Spirit Tree again.",
    },
    useCrystalChime = {
      id = "useCrystalChime",
      highlights = {
        { coords = { 2339, 3111, 0 }, kind = "object", name = "POG_SPIRIT_TREE_MULTI" },
        { id = 11749, kind = "item" },
      },
      requires = {
        { id = 11749, name = "Crystal chime" },
      },
      text = "Use the Crystal Chime on the Spirit Tree.",
    },
    watchCutscene = { id = "watchCutscene", text = "Watch the cutscene." },
    watchFinalCutscene = { id = "watchFinalCutscene", text = "Watch the final cutscene." },
  },
  steps = {
    { id = "talkToKingBolren", trackerValue = 0 },
    { id = "talkToKingBolrenAgain", trackerValue = 2 },
    {
      id = "golrie",
      rules = {
        {
          dialog = { "I need your help with a device." },
          highlights = {
            { coords = { 2514, 9580, 0 }, kind = "npc", name = "ROVING_GOLRIE" },
            { kind = "npc", name = "GOLRIE_WATERFALL_QUEST" },
          },
          text = "You'll need to talk to Golrie again after giving him the key.",
          when = {
            {
              all = {
                { box = { 2505, 9576, 2526, 9587, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2515, 9575, 0 }, kind = "object", name = "GOLRIE_GATE_WATERFALL_QUEST" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2503, 9546, 2557, 9588, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2548, 9565, 0 }, kind = "object", name = "GOLRIE_CRATE_WATERFALL_QUEST" },
          },
          text = "Get the Tree Gnome Village dungeon key from the crate to the north-east.",
          when = {
            { box = { 2503, 9546, 2557, 9588, 0 } },
          },
        },
        {
          dialog = { "I need your help with a device." },
          highlights = {
            { coords = { 2580, 4450, 0 }, kind = "npc", name = "ROVING_GOLRIE" },
            { kind = "npc", name = "GOLRIE_WATERFALL_QUEST" },
          },
          substeps = {
            { id = "enterTreeGnomeVillageMazeFromMiddle" },
            { id = "climbDownIntoTreeGnomeVillageDungeon" },
          },
          text = "",
          when = {
            { box = { 2560, 4426, 2627, 4477, 0 } },
          },
        },
        {
          id = "enterTreeGnomeVillageMazeFromMiddle",
          when = {
            {
              any = {
                { box = { 2514, 3161, 2542, 3175, 0 } },
                { box = { 2543, 3167, 2547, 3172, 0 } },
                { box = { 2522, 3158, 2542, 3160, 0 } },
              },
            },
          },
        },
        { id = "climbDownIntoTreeGnomeVillageDungeon", when = {} },
      },
      text = "Talk to Golrie in the Tree Gnome Village dungeon.",
      trackerValue = 4,
    },
    {
      id = "enterStoreroom",
      rules = {
        {
          highlights = {
            { coords = { 2544, 9571, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_ROVING" },
            { kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_WATERFALL" },
          },
          text = "",
          when = {
            { box = { 2503, 9546, 2557, 9588, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2608, 4451, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE_GOLRIE_ROVING" },
          },
          substeps = {
            { id = "step_1" },
            { id = "step_2" },
          },
          text = "",
          when = {
            { box = { 2560, 4426, 2627, 4477, 0 } },
          },
        },
        {
          id = "step_1",
          when = {
            {
              any = {
                { box = { 2514, 3161, 2542, 3175, 0 } },
                { box = { 2543, 3167, 2547, 3172, 0 } },
                { box = { 2522, 3158, 2542, 3160, 0 } },
              },
            },
          },
        },
        { id = "step_2", when = {} },
      },
      text = "Enter the storeroom to the east in the Tree Gnome Village dungeon.",
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "solveMonolithPuzzle",
          when = {
            { box = { 2752, 4224, 2815, 4287, 0 } },
          },
        },
        { ["goto"] = "enterStoreroom", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "solveMonolithPuzzle",
          when = {
            { box = { 2752, 4224, 2815, 4287, 0 } },
          },
        },
        { ["goto"] = "enterStoreroom", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "solveMonolithPuzzle",
          when = {
            { box = { 2752, 4224, 2815, 4287, 0 } },
          },
        },
        { ["goto"] = "enterStoreroom", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          text = "Watch the cutscene.",
          when = {
            {
              any = {
                { eq = 3, varbit = "FOV_CLAMP" },
                { eq = 1, varbit = "GRAVESTONE_TLI_HIDE" },
              },
            },
          },
        },
        {
          ["goto"] = "learnLore",
          when = {
            { box = { 2752, 4224, 2815, 4287, 0 } },
          },
        },
        { ["goto"] = "enterStoreroom", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "solveYewnocksMachinePuzzle",
          when = {
            { box = { 2752, 4224, 2815, 4287, 0 } },
          },
        },
        { ["goto"] = "enterStoreroomPuzzle", when = {} },
      },
      trackerValue = 16,
    },
    { id = "watchCutscene", trackerValue = 18 },
    {
      id = "killEvilCreature",
      rules = {
        {
          highlights = {
            { coords = { 2597, 4435, 0 }, kind = "object", name = "ROVING_GOLRIE_LADDER_FROM_CELLAR" },
          },
          text = "Exit the dungeon.",
          when = {
            { box = { 2560, 4426, 2627, 4477, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2533, 9555, 0 }, kind = "object", name = "LADDER_FROM_CELLAR_DIRECTIONAL" },
          },
          text = "Exit the dungeon.",
          when = {
            { box = { 2503, 9546, 2557, 9588, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2789, 4241, 0 }, kind = "object", name = "POG_CAVE_WALL_ENTRANCE" },
          },
          text = "Exit the storeroom.",
          when = {
            { box = { 2752, 4224, 2815, 4287, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2515, 3161, 0 }, kind = "object", name = "TREEGNOMELOOSERAILING" },
          },
          text = "",
          when = {
            {
              ["not"] = {
                any = {
                  { box = { 2514, 3161, 2542, 3175, 0 } },
                  { box = { 2543, 3167, 2547, 3172, 0 } },
                  { box = { 2522, 3158, 2542, 3160, 0 } },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2542, 3169, 0 }, kind = "npc", name = "POG_FLUFFIE_EVIL_1" },
          },
          text = "",
          when = {},
        },
      },
      text = "Kill the Evil Creature next to King Bolren.",
      trackerValue = 20,
    },
    { id = "informKingBolren", trackerValue = 22 },
    {
      rules = {
        {
          id = "talkToGianneJnr",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          id = "step_5",
          when = {
            { box = { 2437, 3474, 2493, 3511, 2 } },
          },
        },
        {
          id = "step_4",
          when = {
            { box = { 2437, 3474, 2493, 3511, 3 } },
          },
        },
        { id = "step_3", when = {} },
      },
      trackerValue = 24,
    },
    {
      id = "talkToLongramble",
      rules = {
        {
          recommended = {
            { name = "Earmuffs or a Slayer helmet" },
          },
          highlights = {
            { coords = { 2340, 3094, 0 }, kind = "npc", name = "POG_GNOME_LONGRAMBLE" },
          },
          text = "",
          when = {
            { box = { 2328, 3082, 2346, 3103, 0 } },
          },
        },
        {
          recommended = {
            { name = "Earmuffs or a Slayer helmet" },
          },
          dialog = { "Castle Wars Arena." },
          highlights = {
            { coords = { 2333, 3081, 0 }, kind = "object", name = "POG_GRAPPLE_TREE_BASE_OP" },
          },
          text = "",
          when = {},
        },
      },
      text = "Go to Longramble, make sure to head to a bank & gear up first. You can drop all leftover discs.",
      trackerValue = 26,
    },
    {
      id = "talkToLongramble",
      rules = {
        {
          recommended = {
            { name = "Earmuffs or a Slayer helmet" },
          },
          highlights = {
            { coords = { 2340, 3094, 0 }, kind = "npc", name = "POG_GNOME_LONGRAMBLE" },
          },
          text = "",
          when = {
            { box = { 2328, 3082, 2346, 3103, 0 } },
          },
        },
        {
          recommended = {
            { name = "Earmuffs or a Slayer helmet" },
          },
          dialog = { "Castle Wars Arena." },
          highlights = {
            { coords = { 2333, 3081, 0 }, kind = "object", name = "POG_GRAPPLE_TREE_BASE_OP" },
          },
          text = "",
          when = {},
        },
      },
      text = "Go to Longramble, make sure to head to a bank & gear up first. You can drop all leftover discs.",
      trackerValue = 28,
    },
    {
      id = "talkToSpiritTree",
      rules = {
        {
          highlights = {
            { coords = { 2339, 3111, 0 }, kind = "object", name = "POG_SPIRIT_TREE_MULTI" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Spirit Tree.",
      trackerValue = 30,
    },
    {
      id = "talkToSpiritTree",
      rules = {
        {
          highlights = {
            { coords = { 2339, 3111, 0 }, kind = "object", name = "POG_SPIRIT_TREE_MULTI" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Spirit Tree.",
      trackerValue = 32,
    },
    {
      id = "talkToSpiritTree",
      rules = {
        {
          highlights = {
            { coords = { 2339, 3111, 0 }, kind = "object", name = "POG_SPIRIT_TREE_MULTI" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Spirit Tree.",
      trackerValue = 34,
    },
    { id = "useCrystalChime", trackerValue = 36 },
    {
      id = "talkToSpiritTreeAgain",
      rules = {
        {
          highlights = {
            { coords = { 2339, 3111, 0 }, kind = "object", name = "POG_SPIRIT_TREE_MULTI" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Spirit Tree again.",
      trackerValue = 38,
    },
    {
      rules = {
        {
          id = "bossStep",
          when = {
            { box = { 1507, 4312, 1520, 4332, 1 } },
          },
        },
        {
          id = "bossDoor",
          when = {
            {
              any = {
                { box = { 1496, 4276, 1513, 4288, 1 } },
                { box = { 1472, 4288, 1535, 4351, 1 } },
              },
            },
          },
        },
        {
          id = "sewer5Ladder",
          when = {
            { box = { 1484, 4279, 1501, 4282, 0 } },
          },
        },
        {
          id = "sewer4Ladder",
          when = {
            {
              any = {
                { box = { 1472, 4245, 1534, 4273, 1 } },
                { box = { 1479, 4273, 1489, 4285, 1 } },
              },
            },
          },
        },
        {
          id = "sewer3Ladder",
          when = {
            { box = { 1526, 4235, 1529, 4254, 0 } },
          },
        },
        {
          id = "sewer2Ladder",
          when = {
            { box = { 1472, 4226, 1534, 4247, 1 } },
          },
        },
        {
          id = "sewer1Ladder",
          when = {
            { box = { 1472, 4236, 1480, 4239, 0 } },
          },
        },
        { id = "enterSewer", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "bossStep",
          when = {
            { box = { 1507, 4312, 1520, 4332, 1 } },
          },
        },
        {
          id = "bossDoor",
          when = {
            {
              any = {
                { box = { 1496, 4276, 1513, 4288, 1 } },
                { box = { 1472, 4288, 1535, 4351, 1 } },
              },
            },
          },
        },
        {
          id = "sewer5Ladder",
          when = {
            { box = { 1484, 4279, 1501, 4282, 0 } },
          },
        },
        {
          id = "sewer4Ladder",
          when = {
            {
              any = {
                { box = { 1472, 4245, 1534, 4273, 1 } },
                { box = { 1479, 4273, 1489, 4285, 1 } },
              },
            },
          },
        },
        {
          id = "sewer3Ladder",
          when = {
            { box = { 1526, 4235, 1529, 4254, 0 } },
          },
        },
        {
          id = "sewer2Ladder",
          when = {
            { box = { 1472, 4226, 1534, 4247, 1 } },
          },
        },
        {
          id = "sewer1Ladder",
          when = {
            { box = { 1472, 4236, 1480, 4239, 0 } },
          },
        },
        { id = "enterSewer", when = {} },
      },
      trackerValue = 42,
    },
    {
      rules = {
        {
          id = "bossStep",
          when = {
            { box = { 1507, 4312, 1520, 4332, 1 } },
          },
        },
        {
          id = "bossDoor",
          when = {
            {
              any = {
                { box = { 1496, 4276, 1513, 4288, 1 } },
                { box = { 1472, 4288, 1535, 4351, 1 } },
              },
            },
          },
        },
        {
          id = "sewer5Ladder",
          when = {
            { box = { 1484, 4279, 1501, 4282, 0 } },
          },
        },
        {
          id = "sewer4Ladder",
          when = {
            {
              any = {
                { box = { 1472, 4245, 1534, 4273, 1 } },
                { box = { 1479, 4273, 1489, 4285, 1 } },
              },
            },
          },
        },
        {
          id = "sewer3Ladder",
          when = {
            { box = { 1526, 4235, 1529, 4254, 0 } },
          },
        },
        {
          id = "sewer2Ladder",
          when = {
            { box = { 1472, 4226, 1534, 4247, 1 } },
          },
        },
        {
          id = "sewer1Ladder",
          when = {
            { box = { 1472, 4236, 1480, 4239, 0 } },
          },
        },
        { id = "enterSewer", when = {} },
      },
      trackerValue = 44,
    },
    {
      rules = {
        {
          id = "watchFinalCutscene",
          when = {
            {
              any = {
                { eq = 3, varbit = "FOV_CLAMP" },
                { eq = 1, varbit = "GRAVESTONE_TLI_HIDE" },
              },
            },
          },
        },
        { id = "peekHeavyDoor", when = {} },
      },
      trackerValue = 46,
    },
    { id = "talkToHazelmere", trackerValue = 48 },
  },
  spec = "1.0",
}
