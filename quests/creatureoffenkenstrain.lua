return {
  id = "creature_of_fenkenstrain",
  title = "Creature Of Fenkenstrain",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "FENK_QUEST" },
  requirements = {
    quests = {
      { title = "Priest In Peril" },
      { title = "The Restless Ghost" },
    },
    skills = {
      { boostable = true, level = 20, skill = "Crafting" },
      { boostable = true, level = 25, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { id = 2347, name = "Hammer" },
    { id = 552, name = "Ghostspeak amulet" },
    { id = 2355, name = "Silver bar" },
    { id = 1794, name = "Bronze wire", quantity = 3 },
    { id = 1733, name = "Needle" },
    { id = 1734, name = "Thread", quantity = 5 },
    { id = 952, name = "Spade" },
    { id = 995, name = "Coins at least", quantity = 100 },
    { id = 995, name = "33 Magic and runes to cast telegrab, or 50 coins" },
    {
      id = -1,
      name = "Armour and weapons defeat a level 51 monster and run past level 72 monsters",
      quantity = -1,
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "1000 Thieving XP", "1 x Ring of Charos", "Access to the Werewolf Agility Course" },
  },
  sections = {
    {
      requirements = {
        { name = "33 Magic and runes to cast telegrab, or 50 coins" },
      },
      steps = { "getPickledBrain", "talkToFrenkenstrain" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 952, name = "Spade" },
        {
          id = -1,
          name = "Armour and weapons defeat a level 51 monster and run past level 72 monsters",
          quantity = -1,
        },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread", quantity = 5 },
      },
      steps = {
        "goUpstairsForStar",
        "getBook1",
        "getBook2",
        "combineAmulet",
        "goDownstairsForStar",
        "talkToGardenerForHead",
        "goToHeadGrave",
        "combinedHead",
        "useStarOnGrave",
        "enterExperimentCave",
        "killExperiment",
        "leaveExperimentCave",
        "getTorso",
        "getArm",
        "getLeg",
        "deliverBodyParts",
      },
      name = "Graverobbing",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread", quantity = 5 },
      },
      steps = { "gatherNeedleAndThread" },
      name = "Getting tools",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 2355, name = "Silver bar" },
        { id = 2347, name = "Hammer" },
      },
      steps = {
        "talkToGardenerForKey",
        "searchForBrush",
        "grabCanes",
        "extendBrush",
        "goUpWestStairs",
        "searchFirePlace",
        "makeLightningRod",
        "goUpWestStairsWithRod",
        "goUpTowerLadder",
        "repairConductor",
        "goBackToFirstFloor",
        "talkToFenkenstrainAfterFixingRod",
      },
      name = "Attracting lightning",
    },
    {
      steps = { "goToMonsterFloor1", "openLockedDoor", "goToMonsterFloor2", "talkToMonster" },
      name = "Facing the monster",
    },
    { steps = { "pickPocketFenkenstrain" }, name = "Finishing off" },
  },
  stepDefs = {
    combineAmulet = {
      id = "combineAmulet",
      requires = {
        { name = "Marble Amulet" },
        { name = "Obsidian Amulet" },
      },
      text = "Combine the two amulet by using one on the other.",
    },
    combinedHead = {
      id = "combinedHead",
      requires = {
        { name = "Decapitated Head" },
        { name = "Pickled Brain" },
      },
      text = "Use the decapitated head on the pickled brain to create a decapitated head.",
    },
    deliverBodyParts = {
      id = "deliverBodyParts",
      dialog = { "I have some body parts for you." },
      highlights = {
        { coords = { 3551, 3548, 0 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      text = "Deliver the body parts to Dr. Fenkenstrain, use a teleport to Fenkenstrain's castle or run back through the caves.",
    },
    enterExperimentCave = {
      id = "enterExperimentCave",
      highlights = {
        { coords = { 3578, 3528, 0 }, kind = "object", name = "FENK_COFFIN" },
      },
      text = "Push the memorial south east of the castle.",
    },
    extendBrush = {
      id = "extendBrush",
      requires = {
        { name = "Garden Cane" },
        { id = 57022, name = "Brush" },
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 2355, name = "Silver bar" },
      },
      text = "Use 3 canes on the brush one at a time.",
    },
    gatherNeedleAndThread = {
      id = "gatherNeedleAndThread",
      highlights = {
        { coords = { 3551, 3548, 0 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      requires = {
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread", quantity = 5 },
      },
      text = "Get a needle and 5 threads and deliver them to Dr. Fenkenstrain.",
    },
    getArm = {
      id = "getArm",
      highlights = {
        { coords = { 3504, 3576, 0 }, kind = "tile" },
      },
      text = "Use your spade on this tile to get arms.",
    },
    getBook1 = {
      id = "getBook1",
      dialog = { "Handy Maggot Avoidance Techniques" },
      highlights = {
        { coords = { 3555, 3558, 1 }, kind = "object", name = "FENK_BOOKCASE" },
      },
      text = "Search the nearby bookcase for Handy Maggot Avoidance Techniques.",
    },
    getBook2 = {
      id = "getBook2",
      dialog = { "The Joy of Gravedigging" },
      highlights = {
        { coords = { 3542, 3558, 1 }, kind = "object", name = "FENK_BOOKCASE" },
      },
      text = "Search the west bookcase for The Joy of Grave Digging.",
    },
    getLeg = {
      id = "getLeg",
      highlights = {
        { coords = { 3505, 3576, 0 }, kind = "tile" },
      },
      text = "Use your spade on this tile to get legs.",
    },
    getPickledBrain = {
      id = "getPickledBrain",
      dialog = { "I'll buy one." },
      highlights = {
        { coords = { 3492, 3474, 0 }, kind = "tile" },
      },
      text = "Head to the Canifis bar and either buy the pickled brain for 50 coins, or telegrab it.",
    },
    getTorso = {
      id = "getTorso",
      highlights = {
        { coords = { 3503, 3576, 0 }, kind = "tile" },
      },
      text = "Use your spade on this tile to get the torso.",
    },
    goBackToFirstFloor = {
      id = "goBackToFirstFloor",
      text = "Go back to the first floor of the castle and talk to Dr. Fenkenstrain.",
    },
    goDownstairsForStar = {
      id = "goDownstairsForStar",
      highlights = {
        { coords = { 3537, 3553, 1 }, kind = "object", name = "FENK_STAIRS_LV1_TOP" },
      },
      text = "Go back to the ground floor.",
    },
    goToHeadGrave = {
      id = "goToHeadGrave",
      highlights = {
        { coords = { 3608, 3490, 0 }, kind = "tile" },
      },
      text = "Go to the grave of the gardener and dig for his head.",
    },
    goToMonsterFloor1 = {
      id = "goToMonsterFloor1",
      highlights = {
        { coords = { 3538, 3552, 0 }, kind = "object", name = "FENK_STAIRS_LV1" },
      },
      text = "Go up to the second floor to confront Fenkenstrain's monster.",
    },
    goToMonsterFloor2 = {
      id = "goToMonsterFloor2",
      highlights = {
        { coords = { 3548, 3554, 1 }, kind = "object", name = "LADDER" },
      },
      text = "Go up the ladder.",
    },
    goUpTowerLadder = {
      id = "goUpTowerLadder",
      highlights = {
        { coords = { 3548, 3539, 1 }, kind = "object", name = "LADDER" },
      },
      text = "Go up to the third floor using the ladder in the middle of the castle.",
    },
    goUpWestStairs = {
      id = "goUpWestStairs",
      highlights = {
        { coords = { 3538, 3552, 0 }, kind = "object", name = "FENK_STAIRS_LV1" },
      },
      text = "Go up to the second floor of the castle.",
    },
    goUpWestStairsWithRod = {
      id = "goUpWestStairsWithRod",
      highlights = {
        { coords = { 3537, 3553, 0 }, kind = "object", name = "FENK_STAIRS_LV1" },
      },
      text = "Return to the castle and go upstairs.",
    },
    goUpstairsForStar = {
      id = "goUpstairsForStar",
      highlights = {
        { coords = { 3560, 3552, 0 }, kind = "object", name = "FENK_STAIRS_LV1" },
      },
      text = "Go up the staircase to grab the items you will need.",
    },
    grabCanes = {
      id = "grabCanes",
      highlights = {
        { coords = { 3551, 3564, 0 }, kind = "object", name = "FENK_CANEPILE" },
      },
      requires = {
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 2355, name = "Silver bar" },
      },
      text = "Grab 3 canes from the pile.",
    },
    killExperiment = {
      id = "killExperiment",
      highlights = {
        { coords = { 3557, 9946, 0 }, kind = "npc", name = "FENK_EXPERIMENT_1" },
      },
      substeps = {
        { id = "pickupKey" },
      },
      text = "Kill the level 51 Experiment north-west of the ladder to get a key.",
    },
    leaveExperimentCave = {
      id = "leaveExperimentCave",
      highlights = {
        { coords = { 3504, 9970, 0 }, kind = "object", name = "LADDER_FROM_CELLAR_DIRECTIONAL" },
      },
      text = "Leave the caves by going north-west, be sure to pick up the key from the level 51 experiment.",
    },
    makeLightningRod = {
      id = "makeLightningRod",
      requires = {
        { id = 2355, name = "Silver bar" },
        { name = "Conductor Mold" },
      },
      text = "Go to any furnace make a lightning rod.",
    },
    openLockedDoor = {
      id = "openLockedDoor",
      highlights = {
        { coords = { 3548, 3551, 1 }, kind = "object", name = "FENK_TOWER_DOOR" },
      },
      text = "Use the Tower Key on the door.",
    },
    pickPocketFenkenstrain = {
      id = "pickPocketFenkenstrain",
      highlights = {
        { coords = { 3551, 3548, 0 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      text = "Go back to Dr. Fenkenstrain, instead of talking to him right click and pickpocket him.",
    },
    pickupKey = {
      id = "pickupKey",
      requires = {
        { name = "Cavern Key" },
      },
      text = "Pick up the key.",
    },
    repairConductor = {
      id = "repairConductor",
      highlights = {
        { coords = { 3549, 3537, 2 }, kind = "object", name = "FENK_CONDUCTOR_BROKEN" },
      },
      text = "Repair the lightning Conductor.",
    },
    searchFirePlace = {
      id = "searchFirePlace",
      highlights = {
        { coords = { 3544, 3555, 1 }, kind = "object", name = "FENK_FIREPLACE" },
      },
      requires = {
        { name = "Extended Brush" },
      },
      text = "Use the extended brush on the fireplace to get the conductor mould.",
    },
    searchForBrush = {
      id = "searchForBrush",
      highlights = {
        { coords = { 3546, 3564, 0 }, kind = "object", name = "FENK_BROOMCUPBOARD" },
        { kind = "object", name = "FENK_BROOMCUPBOARD_OPEN" },
      },
      requires = {
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 2355, name = "Silver bar" },
      },
      text = "Open the cupboard and search it for a brush.",
    },
    talkToFenkenstrainAfterFixingRod = {
      id = "talkToFenkenstrainAfterFixingRod",
      highlights = {
        { coords = { 3551, 3548, 0 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      text = "Go back to the first floor of the castle and talk to Dr. Fenkenstrain.",
    },
    talkToFrenkenstrain = {
      id = "talkToFrenkenstrain",
      dialog = { "Yes.", "Braindead", "Grave-digging" },
      highlights = {
        { coords = { 3551, 3548, 0 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      text = "Talk to Dr. Fenkenstrain to start the quest.",
    },
    talkToGardenerForHead = {
      id = "talkToGardenerForHead",
      dialog = { "What happened to your head?" },
      highlights = {
        { coords = { 3548, 3562, 0 }, kind = "npc", name = "FENK_GARDENER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to the Gardener Ghost while wearing your Ghostspeak amulet.",
    },
    talkToGardenerForKey = {
      id = "talkToGardenerForKey",
      dialog = { "Do you know where the key to the shed is?" },
      highlights = {
        { coords = { 3548, 3562, 0 }, kind = "npc", name = "FENK_GARDENER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 2355, name = "Silver bar" },
      },
      text = "Talk to the Gardener Ghost and ask for the shed key.",
    },
    talkToMonster = {
      id = "talkToMonster",
      highlights = {
        { coords = { 3548, 3555, 2 }, kind = "npc", name = "FENK_CREATURE_MODEL" },
      },
      text = "Talk to Fenkenstrain's monster.",
    },
    useStarOnGrave = {
      id = "useStarOnGrave",
      highlights = {
        { coords = { 3578, 3528, 0 }, kind = "object", name = "FENK_COFFIN" },
      },
      requires = {
        { name = "Star Amulet" },
      },
      text = "Use the Star Amulet on the memorial and push it to go in the caves.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToFrenkenstrain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getPickledBrain", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "deliverBodyParts",
          when = {
            {
              all = {
                { eq = 1, varbit = "FENK_HEAD" },
                { eq = 1, varbit = "FENK_ARMS" },
                { eq = 1, varbit = "FENK_LEGS" },
                { eq = 1, varbit = "FENK_TORSO" },
              },
            },
          },
        },
        {
          id = "getLeg",
          when = {
            {
              all = {
                { box = { 3484, 3561, 3517, 3585, 0 } },
                { eq = 1, varbit = "FENK_TORSO" },
                { eq = 1, varbit = "FENK_ARMS" },
                { eq = 1, varbit = "FENK_HEAD" },
              },
            },
          },
        },
        {
          id = "getArm",
          when = {
            {
              all = {
                { box = { 3484, 3561, 3517, 3585, 0 } },
                { eq = 1, varbit = "FENK_TORSO" },
                { eq = 1, varbit = "FENK_HEAD" },
              },
            },
          },
        },
        {
          id = "getTorso",
          when = {
            {
              all = {
                { box = { 3484, 3561, 3517, 3585, 0 } },
                { eq = 1, varbit = "FENK_HEAD" },
              },
            },
          },
        },
        {
          id = "leaveExperimentCave",
          when = {
            {
              all = {
                { box = { 3466, 9921, 3582, 9982, 0 } },
                { eq = 1, varbit = "FENK_HEAD" },
                { eq = 1, varbit = "FENK_UNLOCKED_CAVERN" },
              },
            },
          },
        },
        {
          id = "pickupKey",
          when = {
            {
              all = {
                { box = { 3466, 9921, 3582, 9982, 0 } },
                { eq = 1, varbit = "FENK_HEAD" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killExperiment",
          when = {
            {
              all = {
                { box = { 3466, 9921, 3582, 9982, 0 } },
                { eq = 1, varbit = "FENK_HEAD" },
              },
            },
          },
        },
        {
          id = "enterExperimentCave",
          when = {
            {
              all = {
                { eq = 1, varbit = "FENK_HEAD" },
                { eq = 1, varbit = "FENK_COFFIN" },
              },
            },
          },
        },
        {
          id = "useStarOnGrave",
          when = {
            {
              all = {
                { eq = 1, varbit = "FENK_HEAD" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "FENK_COFFIN" },
                  },
                },
              },
            },
          },
        },
        {
          id = "combinedHead",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getPickledBrain",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goToHeadGrave",
          when = {
            { eq = 1, varbit = "FENK_GARDENER_DIRECTIONS" },
          },
        },
        {
          id = "goDownstairsForStar",
          when = {
            {
              all = {
                { box = { 3526, 3531, 3566, 3574, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "FENK_COFFIN" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToGardenerForHead",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "FENK_COFFIN" },
                  },
                },
              },
            },
          },
        },
        {
          id = "combineAmulet",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "FENK_COFFIN" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "FENK_COFFIN" },
                  },
                },
              },
            },
          },
        },
        {
          id = "getBook2",
          when = {
            {
              all = {
                { box = { 3526, 3531, 3566, 3574, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "FENK_COFFIN" },
                  },
                },
              },
            },
          },
        },
        {
          id = "getBook1",
          when = {
            {
              all = {
                { box = { 3526, 3531, 3566, 3574, 1 } },
              },
            },
          },
        },
        { id = "goUpstairsForStar", when = {} },
      },
      trackerValue = 1,
    },
    { id = "gatherNeedleAndThread", trackerValue = 2 },
    {
      rules = {
        {
          id = "repairConductor",
          when = {
            {
              all = {
                { box = { 3544, 3536, 3552, 3543, 2 } },
                { has = 3956 },
              },
            },
          },
        },
        {
          id = "goUpTowerLadder",
          when = {
            {
              all = {
                { has = 3956 },
                { box = { 3526, 3531, 3566, 3574, 1 } },
              },
            },
          },
        },
        {
          id = "goUpWestStairs",
          when = {
            {
              all = {
                { has = 3956 },
              },
            },
          },
        },
        {
          id = "makeLightningRod",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFirePlace",
          when = {
            {
              all = {
                { box = { 3526, 3531, 3566, 3574, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goUpWestStairs",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "extendBrush",
          when = {
            {
              all = {
                { has = 57022 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "grabCanes",
          when = {
            {
              all = {
                { has = 57022 },
              },
            },
          },
        },
        {
          id = "searchForBrush",
          when = {
            {
              any = {
                { eq = 1, varbit = "FENK_UNLOCKED_SHED" },
                { has = 4186 },
              },
            },
          },
        },
        { id = "talkToGardenerForKey", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToFenkenstrainAfterFixingRod",
          when = {
            { box = { 3526, 3531, 3566, 3574, 0 } },
          },
        },
        { id = "goBackToFirstFloor", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToMonster",
          when = {
            { box = { 3544, 3551, 3553, 3558, 2 } },
          },
        },
        {
          id = "goToMonsterFloor2",
          when = {
            {
              all = {
                { eq = 1, varbit = "FENK_UNLOCKED_TOWER" },
                { box = { 3526, 3531, 3566, 3574, 1 } },
              },
            },
          },
        },
        {
          id = "openLockedDoor",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3526, 3531, 3566, 3574, 1 } },
              },
            },
          },
        },
        { id = "goToMonsterFloor1", when = {} },
      },
      trackerValue = 5,
    },
    { id = "pickPocketFenkenstrain", trackerValue = 6 },
  },
  spec = "1.0",
}
