return {
  id = "wanted",
  title = "Wanted",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "QUEST_WANTED2" },
  enemies = {
    { name = "Black Knight (level 33)" },
    { name = "Solus Dellagar (similar strength)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "5000 Slayer XP", "Access to the White Knight's Armory" },
  },
  sections = {
    {
      requirements = {
        { name = "A law rune, an enchanted gem and some molten glass OR 10k gp" },
      },
      steps = {
        "topStep",
        "goTalkToSirAmik1",
        "talkToSirTiffy2",
        "goTalkToSirAmik2",
        "talkToSirTiffy3",
        "getCommorbFromSirTiffy",
        "talkToSavantAfterGettingCommorb",
      },
      name = "Getting started",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Commorb" },
      },
      steps = { "talkToLordDaquarius", "killBlackKnight", "talkToIntimidatedLordDaquarius" },
      name = "Daquarius",
    },
    {
      requirements = {
        { name = "20 Rune or Pure Essence (UNNOTED)" },
        { name = "Commorb" },
      },
      steps = { "talkToMageOfZamorak", "giveEssenceToMageOfZamorak" },
      name = "Mage of Zamorak",
    },
    {
      requirements = {
        { name = "A light source" },
        { name = "A spiny helmet or slayer helm" },
        { name = "Commorb" },
      },
      steps = { "enterCanifis", "huntDownSolus" },
      name = "The Hunt for Solus",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Commorb" },
      },
      steps = { "goToEssenceMine", "killSolus", "goTalkToSirAmikAfterFinalBattle" },
      name = "Final battle",
    },
  },
  shared = {
    goKillSolusInEssenceMine = {
      rules = {
        {
          id = "killSolus",
          when = {
            { box = { 2880, 4806, 2938, 4861, 0 } },
          },
        },
        { id = "goToEssenceMine", when = {} },
      },
    },
    goScanAtAliMorrisane = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 3300, 3209, 3306, 3216, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3304, 3211, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Ali Morrisane in Al Kharid.",
          when = {},
        },
      },
    },
    goScanAtCastleWars = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2435, 3081, 2447, 3099, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2441, 3090, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Castle Wars.",
          when = {},
        },
      },
    },
    goScanAtScorpiusShrine = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2461, 3225, 2470, 3231, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2465, 3227, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Shrine of Scorpius north of the Observatory.",
          when = {},
        },
      },
    },
    goScanInArdougneMarket = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2655, 3301, 2668, 3313, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2662, 3305, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Ardougne market.",
          when = {},
        },
      },
    },
    goScanInBrimhavenPub = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2791, 3154, 2800, 3170, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2795, 3162, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the pub in Brimhaven.",
          when = {},
        },
      },
    },
    goScanInCanifis = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            {
              all = {
                { box = { 3477, 3471, 3489, 3485, 0 } },
                { eq = 1, varbit = "WANTED_MISSION1" },
              },
            },
          },
        },
        {
          id = "enterCanifis",
          when = {
            {
              all = {
                { box = { 3457, 3464, 3520, 3521, 0 } },
                { eq = 1, varbit = "WANTED_MISSION1" },
              },
            },
          },
        },
        {
          id = "moveOutOfCanifisAgain",
          when = {
            { box = { 3457, 3464, 3520, 3521, 0 } },
          },
        },
        { id = "chaseToCanifis", when = {} },
      },
    },
    goScanInChampionsGuild = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 3188, 3352, 3194, 3362, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3190, 3359, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Champions' Guild.",
          when = {},
        },
      },
    },
    goScanInDorgeshKaan = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 3310, 9600, 3327, 9656, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3317, 9612, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the mines near the entrance of Dorgesh Kaan.",
          when = {
            { box = { 3207, 9601, 3327, 9651, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3209, 3216, 0 }, kind = "object", name = "QIP_COOK_TRAPDOOR_OPEN" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go down to the Lumbridge Cellars.",
          when = {},
        },
      },
    },
    goScanInDraynorMarket = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 3077, 3246, 3085, 3254, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3082, 3249, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Draynor Market.",
          when = {},
        },
      },
    },
    goScanInGoblinVillage = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2947, 3499, 2967, 3516, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2956, 3506, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to goblin village north of Falador.",
          when = {},
        },
      },
    },
    goScanInGrandTree = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2463, 3493, 2469, 3499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2465, 3496, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Grand Tree.",
          when = {},
        },
      },
    },
    goScanInLumbridgeSwampCaves = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 3216, 9540, 3239, 9555, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3219, 9534, 2 }, kind = "object", name = "TOG_CAVE_UP" },
          },
          text = "Enter the Lumbridge Swamp caves.",
          when = {
            { box = { 3208, 9486, 3261, 9533, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 3221, 9550, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
            { name = "A light source" },
            { name = "A spiny helmet or slayer helm" },
          },
          text = "Go to the point indicated in the Lumbridge Swamp Caves.",
          when = {
            { box = { 3144, 9538, 3260, 9602, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3169, 3172, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
          },
          requires = {
            { name = "Commorb" },
            { name = "A light source" },
            { name = "A spiny helmet or slayer helm" },
          },
          text = "Enter the Lumbridge Swamp Caves. Use a Games Necklace teleport to Tears of Guthix for a faster route.",
          when = {
            { eq = 1, varbit = "SWAMP_CAVES_ROPED_ENTRANCE" },
          },
        },
        {
          highlights = {
            { coords = { 3169, 3172, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
            { id = 954, kind = "item" },
          },
          requires = {
            { name = "Commorb" },
            { name = "A light source" },
            { id = 954, name = "A rope" },
            { name = "A spiny helmet or slayer helm" },
          },
          text = "Enter the Lumbridge Swamp Caves. Use a Games Necklace teleport to Tears of Guthix for a faster route.",
          when = {},
        },
      },
    },
    goScanInMcGruborsWood = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            {
              any = {
                { box = { 2624, 3470, 2654, 3502, 0 } },
                { box = { 2662, 3484, 2677, 3504, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2662, 3500, 0 }, kind = "object", name = "MCGRUBORLOOSERAILING" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to McGrubor's Wood. Fairy ring ALS.",
          when = {},
        },
      },
    },
    goScanInMusaPoint = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2913, 1366, 2919, 3158, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2916, 3160, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Musa Point on Karamja.",
          when = {},
        },
      },
    },
    goScanInRellekka = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2654, 3650, 2664, 3665, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2660, 3657, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Rellekka.",
          when = {},
        },
      },
    },
    goScanInSlayerTower = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 3405, 3534, 3453, 3580, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3428, 3537, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Slayer Tower in Morytania.",
          when = {},
        },
      },
    },
    goScanInWizardsTower = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 3104, 3155, 3114, 3166, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3109, 3164, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Wizards' Tower.",
          when = {},
        },
      },
    },
    goScanInYanillePub = {
      rules = {
        {
          id = "scanWithCommorb",
          when = {
            { box = { 2548, 3077, 2557, 3082, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2551, 3081, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the pub in Yanille.",
          when = {},
        },
      },
    },
    goTalkToSirAmik1 = {
      rules = {
        {
          dialog = { "No, not right now..." },
          highlights = {
            { kind = "npc", name = "SIR_AMIK_VARZE" },
          },
          text = "Talk to Sir Amik Varze.",
          when = {
            { box = { 2954, 3327, 2998, 3353, 2 } },
          },
        },
        { ["goto"] = "goToSirAmik", when = {} },
      },
      text = "Go tell Sir Amik Varze in the White Knights' Castle you wish to join the White Knights, BUT refuse to be a Squire.",
    },
    goToSirAmik = {
      rules = {
        {
          id = "climbToWhiteKnightsCastleF2",
          when = {
            { box = { 2954, 3327, 2998, 3353, 1 } },
          },
        },
        { id = "climbToWhiteKnightsCastleF1", when = {} },
      },
    },
  },
  stepDefs = {
    chaseToCanifis = {
      id = "chaseToCanifis",
      highlights = {
        { coords = { 3485, 3481, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Commorb" },
      },
      text = "Go to Canifis. Finish the conversation when Savant calls you. If you accidentally exit this conversation, move away and enter Canifis again.",
    },
    climbToWhiteKnightsCastleF1 = {
      id = "climbToWhiteKnightsCastleF1",
      highlights = {
        { coords = { 2955, 3339, 0 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
      },
      text = "Climb to the second floor of the White Knights' castle.",
    },
    climbToWhiteKnightsCastleF2 = {
      id = "climbToWhiteKnightsCastleF2",
      highlights = {
        { coords = { 2961, 3339, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
      },
      text = "Climb to the second floor of the White Knights' castle.",
    },
    doNotGetCommorbWithGp = {
      id = "doNotGetCommorbWithGp",
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Get a Commorb from Sir Tiffy Cashien in Falador Park.",
    },
    enterCanifis = {
      id = "enterCanifis",
      highlights = {
        { coords = { 3485, 3481, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Commorb" },
      },
      substeps = {
        { id = "chaseToCanifis" },
        { id = "moveOutOfCanifisAgain" },
      },
      text = "Go to Canifis, and scan with your Commorb there until you find Solus.",
    },
    enterTaverleyDungeon = {
      id = "enterTaverleyDungeon",
      highlights = {
        { coords = { 2884, 3397, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Commorb" },
      },
      text = "Enter Taverley Dungeon.",
    },
    getCommorbFromSirTiffy = {
      id = "getCommorbFromSirTiffy",
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      substeps = {
        { id = "getCommorbWithGp" },
        { id = "getCommorbWithComponents" },
        { id = "doNotGetCommorbWithGp" },
      },
      text = "Get a Commorb from Sir Tiffy Cashien in Falador Park.",
    },
    getCommorbWithComponents = {
      id = "getCommorbWithComponents",
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Get a Commorb from Sir Tiffy Cashien in Falador Park.",
    },
    getCommorbWithGp = {
      id = "getCommorbWithGp",
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Get a Commorb from Sir Tiffy Cashien in Falador Park.",
    },
    giveEssenceToMageOfZamorak = {
      id = "giveEssenceToMageOfZamorak",
      dialog = { "Solus Dellagar" },
      highlights = {
        { coords = { 3258, 3388, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Commorb" },
      },
      text = "Bring the 20 rune or pure essence to the Mage of Zamorak in Varrock.",
    },
    goTalkToSirAmik2 = {
      id = "goTalkToSirAmik2",
      rules = {
        {
          dialog = { "Sure, I'll help you!" },
          highlights = {
            { kind = "npc", name = "SIR_AMIK_VARZE" },
          },
          text = "Talk to Sir Amik Varze again.",
          when = {
            { box = { 2954, 3327, 2998, 3353, 2 } },
          },
        },
        { ["goto"] = "goToSirAmik", when = {} },
      },
      text = "Go back to Sir Amik Varze in the White Knights' Castle.",
    },
    goTalkToSirAmikAfterFinalBattle = {
      id = "goTalkToSirAmikAfterFinalBattle",
      rules = {
        {
          highlights = {
            { kind = "npc", name = "SIR_AMIK_VARZE" },
          },
          text = "Talk to Sir Amik Varze at the White Knights' Castle in Falador.",
          when = {
            {
              all = {
                { has = 6636 },
              },
            },
          },
        },
        {
          id = "climbToWhiteKnightsCastleF2",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "climbToWhiteKnightsCastleF1",
          when = {
            { has = 6636 },
          },
        },
        {
          dialog = { "Current Assignment" },
          requires = {
            { name = "Commorb" },
          },
          text = "Right click the Commorb and select the 'contact' option to get Solus' Hat from Savant.",
          when = {},
        },
      },
      text = "Show Solus' Hat to Sir Amik Varze in Falador.",
    },
    goToEssenceMine = {
      id = "goToEssenceMine",
      highlights = {
        { coords = { 3253, 3402, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Commorb" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Go to the Rune Essence mine by talking to any of the NPCs that can teleport you there.",
    },
    huntDownSolus = {
      id = "huntDownSolus",
      substeps = {
        {
          highlights = {
            { coords = { 3190, 3359, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Champions' Guild.",
        },
        {
          highlights = {
            { coords = { 3209, 3216, 0 }, kind = "object", name = "QIP_COOK_TRAPDOOR_OPEN" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go down to the Lumbridge Cellars.",
        },
        {
          highlights = {
            { coords = { 3317, 9612, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the mines near the entrance of Dorgesh Kaan.",
        },
        {
          highlights = {
            { coords = { 2916, 3160, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Musa Point on Karamja.",
        },
        {
          highlights = {
            { coords = { 3082, 3249, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Draynor Market.",
        },
        {
          highlights = {
            { coords = { 2956, 3506, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to goblin village north of Falador.",
        },
        {
          highlights = {
            { coords = { 2662, 3305, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Ardougne market.",
        },
        {
          highlights = {
            { coords = { 2465, 3496, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Grand Tree.",
        },
        {
          highlights = {
            { coords = { 2465, 3227, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Shrine of Scorpius north of the Observatory.",
        },
        {
          highlights = {
            { coords = { 3304, 3211, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Ali Morrisane in Al Kharid.",
        },
        {
          highlights = {
            { coords = { 3109, 3164, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Wizards' Tower.",
        },
        {
          highlights = {
            { coords = { 2795, 3162, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the pub in Brimhaven.",
        },
        {
          highlights = {
            { coords = { 2441, 3090, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Castle Wars.",
        },
        {
          highlights = {
            { coords = { 2660, 3657, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to Rellekka.",
        },
        {
          highlights = {
            { coords = { 2662, 3500, 0 }, kind = "object", name = "MCGRUBORLOOSERAILING" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to McGrubor's Wood. Fairy ring ALS.",
        },
        {
          highlights = {
            { coords = { 3428, 3537, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the Slayer Tower in Morytania.",
        },
        {
          highlights = {
            { coords = { 2551, 3081, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Go to the pub in Yanille.",
        },
        {
          highlights = {
            { coords = { 3169, 3172, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
            { id = 954, kind = "item" },
          },
          requires = {
            { name = "Commorb" },
            { name = "A light source" },
            { id = 954, name = "A rope" },
            { name = "A spiny helmet or slayer helm" },
          },
          text = "Enter the Lumbridge Swamp Caves. Use a Games Necklace teleport to Tears of Guthix for a faster route.",
        },
        {
          highlights = {
            { coords = { 3169, 3172, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
          },
          requires = {
            { name = "Commorb" },
            { name = "A light source" },
            { name = "A spiny helmet or slayer helm" },
          },
          text = "Enter the Lumbridge Swamp Caves. Use a Games Necklace teleport to Tears of Guthix for a faster route.",
        },
        {
          highlights = {
            { coords = { 3221, 9550, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
            { name = "A light source" },
            { name = "A spiny helmet or slayer helm" },
          },
          text = "Go to the point indicated in the Lumbridge Swamp Caves.",
        },
        {
          highlights = {
            { coords = { 3219, 9534, 2 }, kind = "object", name = "TOG_CAVE_UP" },
          },
          text = "Enter the Lumbridge Swamp caves.",
        },
        { id = "scanWithCommorb" },
      },
      text = "Hunt down Solus Dellagar across Gielinor.",
    },
    killBlackKnight = {
      id = "killBlackKnight",
      highlights = {
        { coords = { 2891, 9681, 0 }, kind = "npc", name = "BLACK_KNIGHT" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Kill a Black Knight near Daquarius.",
    },
    killSolus = {
      id = "killSolus",
      highlights = {
        { kind = "npc", name = "WANTED_SOLUS_ATTACKABLE" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Kill Solus Dellagar.",
    },
    moveOutOfCanifisAgain = {
      id = "moveOutOfCanifisAgain",
      highlights = {
        { coords = { 3450, 3488, 0 }, kind = "tile" },
      },
      text = "Finish the conversation with Savant. Move out of Canifis again first to trigger it again if needed.",
    },
    scanWithCommorb = {
      id = "scanWithCommorb",
      requires = {
        { name = "Commorb" },
      },
      text = "Use the 'scan' option on the Commorb.",
    },
    talkToIntimidatedLordDaquarius = {
      id = "talkToIntimidatedLordDaquarius",
      highlights = {
        { coords = { 2891, 9681, 0 }, kind = "npc", name = "LORD_DAQUARIUS" },
      },
      text = "Talk to Lord Daquarius in Taverley Dungeon again.",
    },
    talkToLordDaquarius = {
      id = "talkToLordDaquarius",
      highlights = {
        { coords = { 2891, 9681, 0 }, kind = "npc", name = "LORD_DAQUARIUS" },
      },
      requires = {
        { name = "Commorb" },
      },
      substeps = {
        { id = "enterTaverleyDungeon" },
      },
      text = "Talk to Lord Daquarius in Taverley Dungeon.",
    },
    talkToMageOfZamorak = {
      id = "talkToMageOfZamorak",
      dialog = { "Solus Dellagar" },
      highlights = {
        { coords = { 3258, 3388, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Commorb" },
      },
      text = "Talk to the Mage of Zamorak in south east Varrock.",
    },
    talkToSavantAfterGettingCommorb = {
      id = "talkToSavantAfterGettingCommorb",
      dialog = { "Current Assignment" },
      requires = {
        { name = "Commorb" },
      },
      text = "Right-click the Commorb and select 'contact' to contact Savant.",
    },
    talkToSirTiffy2 = {
      id = "talkToSirTiffy2",
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Return to Sir Tiffy Cashien in Falador Park.",
    },
    talkToSirTiffy3 = {
      id = "talkToSirTiffy3",
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Report back to Sir Tiffy Cashien in Falador Park.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Do you have any jobs for me yet?", "Yes, I'm interested." },
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Talk to Sir Tiffy Cashien in Falador Park.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "topStep", trackerValue = 1 },
    { id = "topStep", trackerValue = 2 },
    {
      rules = {
        {
          text = "Talk to Sir Tiffy Cashien about your new job as a Squire in Falador Park.",
          when = {
            { eq = 1, varbit = "WANTED_JOKE_OPTION" },
          },
        },
        { ["goto"] = "goTalkToSirAmik1", when = {} },
      },
      trackerValue = 3,
    },
    { id = "talkToSirTiffy2", trackerValue = 4 },
    {
      id = "goTalkToSirAmik2",
      rules = {
        {
          dialog = { "Sure, I'll help you!" },
          highlights = {
            { kind = "npc", name = "SIR_AMIK_VARZE" },
          },
          text = "Talk to Sir Amik Varze again.",
          when = {
            { box = { 2954, 3327, 2998, 3353, 2 } },
          },
        },
        { ["goto"] = "goToSirAmik", when = {} },
      },
      text = "Go back to Sir Amik Varze in the White Knights' Castle.",
      trackerValue = 5,
    },
    { id = "talkToSirTiffy3", trackerValue = 6 },
    {
      rules = {
        {
          id = "doNotGetCommorbWithGp",
          when = {
            {
              all = {
                { has = 995, quantity = 10000 },
                { has = 563 },
                { has = 4155 },
                { has = 1775 },
                { dialog = "You have that kind of money with you?" },
              },
            },
          },
        },
        {
          id = "getCommorbWithComponents",
          when = {
            {
              all = {
                { has = 563 },
                { has = 4155 },
                { has = 1775 },
                { dialog = "You wish me to make you one now then, what?" },
              },
            },
          },
        },
        {
          id = "getCommorbWithGp",
          when = {
            {
              all = {
                { has = 995, quantity = 10000 },
                { dialog = "You have that kind of money with you?" },
              },
            },
          },
        },
        { id = "getCommorbFromSirTiffy", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "giveEssenceToMageOfZamorak",
          when = {
            { eq = 1, varbit = "WANTED_ZAMMY_MAGE_HINT" },
          },
        },
        {
          id = "talkToMageOfZamorak",
          when = {
            {
              all = {
                { gte = 1, varbit = "ABYSSAL_MINIQUEST" },
                { eq = 1, varbit = "WANTED_LORD_D_EXPOSITION" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3106, 3558, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Commorb" },
          },
          text = "Talk to the Mage of Zamorak in the wilderness just north of Edgeville.",
          when = {
            { eq = 1, varbit = "WANTED_LORD_D_EXPOSITION" },
          },
        },
        {
          id = "talkToIntimidatedLordDaquarius",
          when = {
            {
              all = {
                { eq = 2, varbit = "WANTED_DAQUARIUS_HINT" },
                {
                  any = {
                    { box = { 2814, 9670, 2944, 9854, 0 } },
                    { box = { 2944, 9769, 2971, 9803, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterTaverleyDungeon",
          when = {
            { eq = 2, varbit = "WANTED_DAQUARIUS_HINT" },
          },
        },
        {
          id = "killBlackKnight",
          when = {
            {
              all = {
                { eq = 1, varbit = "WANTED_DAQUARIUS_HINT" },
                { box = { 2889, 9671, 2934, 9713, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2896, 9681, 0 }, kind = "tile" },
          },
          text = "Go to the Black Knights' Base in Taverley Dungeon.",
          when = {
            { eq = 1, varbit = "WANTED_DAQUARIUS_HINT" },
          },
        },
        {
          id = "talkToLordDaquarius",
          when = {
            {
              all = {
                { eq = 1, varbit = "WANTED_COMMORB_INTEL" },
                {
                  any = {
                    { box = { 2814, 9670, 2944, 9854, 0 } },
                    { box = { 2944, 9769, 2971, 9803, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterTaverleyDungeon",
          when = {
            { eq = 1, varbit = "WANTED_COMMORB_INTEL" },
          },
        },
        { id = "talkToSavantAfterGettingCommorb", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          highlights = {
            { kind = "npc", name = "WANTED_SUMMONED_BLACK_KNIGHT" },
          },
          text = "Kill the Black Knight, or run away.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "goKillSolusInEssenceMine",
          when = {
            { eq = 1, varbit = "WANTED_MISSION4" },
          },
        },
        {
          ["goto"] = "goScanInChampionsGuild",
          when = {
            { eq = 1, varbit = "WANTED_MISSION2" },
          },
        },
        {
          ["goto"] = "goScanInDorgeshKaan",
          when = {
            { eq = 1, varbit = "WANTED_MISSION3" },
          },
        },
        {
          ["goto"] = "goScanInMusaPoint",
          when = {
            { eq = 1, varbit = "WANTED_MISSION5" },
          },
        },
        {
          ["goto"] = "goScanInDraynorMarket",
          when = {
            { eq = 1, varbit = "WANTED_MISSION6" },
          },
        },
        {
          ["goto"] = "goScanInGoblinVillage",
          when = {
            { eq = 1, varbit = "WANTED_MISSION7" },
          },
        },
        {
          ["goto"] = "goScanInArdougneMarket",
          when = {
            { eq = 1, varbit = "WANTED_MISSION8" },
          },
        },
        {
          ["goto"] = "goScanInGrandTree",
          when = {
            { eq = 1, varbit = "WANTED_MISSION9" },
          },
        },
        {
          ["goto"] = "goScanAtScorpiusShrine",
          when = {
            { eq = 1, varbit = "WANTED_MISSION10" },
          },
        },
        {
          ["goto"] = "goScanAtAliMorrisane",
          when = {
            { eq = 1, varbit = "WANTED_MISSION11" },
          },
        },
        {
          ["goto"] = "goScanInWizardsTower",
          when = {
            { eq = 1, varbit = "WANTED_MISSION12" },
          },
        },
        {
          ["goto"] = "goScanInBrimhavenPub",
          when = {
            { eq = 1, varbit = "WANTED_MISSION13" },
          },
        },
        {
          ["goto"] = "goScanAtCastleWars",
          when = {
            { eq = 1, varbit = "WANTED_MISSION14" },
          },
        },
        {
          ["goto"] = "goScanInRellekka",
          when = {
            { eq = 1, varbit = "WANTED_MISSION15" },
          },
        },
        {
          ["goto"] = "goScanInMcGruborsWood",
          when = {
            { eq = 1, varbit = "WANTED_MISSION16" },
          },
        },
        {
          ["goto"] = "goScanInSlayerTower",
          when = {
            { eq = 1, varbit = "WANTED_MISSION17" },
          },
        },
        {
          ["goto"] = "goScanInYanillePub",
          when = {
            { eq = 1, varbit = "WANTED_MISSION18" },
          },
        },
        {
          ["goto"] = "goScanInLumbridgeSwampCaves",
          when = {
            { eq = 1, varbit = "WANTED_MISSION19" },
          },
        },
        { ["goto"] = "goScanInCanifis", when = {} },
      },
      trackerValue = 9,
    },
    {
      id = "goTalkToSirAmikAfterFinalBattle",
      rules = {
        {
          highlights = {
            { kind = "npc", name = "SIR_AMIK_VARZE" },
          },
          text = "Talk to Sir Amik Varze at the White Knights' Castle in Falador.",
          when = {
            {
              all = {
                { has = 6636 },
              },
            },
          },
        },
        {
          id = "climbToWhiteKnightsCastleF2",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "climbToWhiteKnightsCastleF1",
          when = {
            { has = 6636 },
          },
        },
        {
          dialog = { "Current Assignment" },
          requires = {
            { name = "Commorb" },
          },
          text = "Right click the Commorb and select the 'contact' option to get Solus' Hat from Savant.",
          when = {},
        },
      },
      text = "Show Solus' Hat to Sir Amik Varze in Falador.",
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
