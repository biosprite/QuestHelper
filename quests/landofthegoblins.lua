return {
  id = "land_of_the_goblins",
  title = "Land Of The Goblins",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "LOTG_BASE" },
  requirements = {
    quests = {
      { title = "Another Slice Of Ham" },
      { title = "Fishing Contest" },
    },
    skills = {
      { level = 38, skill = "Agility" },
      { level = 40, skill = "Fishing" },
      { level = 45, skill = "Thieving" },
      { level = 48, skill = "Herblore" },
    },
  },
  itemsRequired = {
    { name = "Light source" },
    { id = 3002, name = "Toadflax potion (unf)" },
    { id = 288, name = "Goblin mail" },
    { id = 1765, name = "Yellow dye" },
    { id = 1767, name = "Blue dye" },
    { id = 1769, name = "Orange dye" },
    { id = 1773, name = "Purple dye" },
    { id = 233, name = "Pestle and mortar" },
    { id = 229, name = "Vial" },
    { id = 307, name = "Fishing rod" },
    { id = 3379, name = "Raw slimy eel" },
    { id = 995, name = "Coins", quantity = 5 },
    { id = -1, name = "Combat gear", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 590, name = "Tinderbox" },
      { id = 10972, name = "Dorgesh-Kaan sphere", quantity = 2 },
      { id = 772, name = "Dramen staff" },
      { id = 11113, name = "Skills necklace", quantity = 3 },
      { id = 11126, name = "Combat bracelet" },
      { id = -1, name = "Lumbridge teleport", quantity = 2 },
      { name = "Draynor Village teleport", quantity = 2 },
      { id = 13562, name = "Explorer's ring 3 or 4" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "8000 Agility XP",
      "8000 Fishing XP",
      "8000 Thieving XP",
      "8000 Herblore XP",
      "Access to the Goblin Temple",
      "Access to Yu'Biusk (with fairy ring code BLQ)",
      "Ability to purchase plain of mud spheres",
      "Ability to make goblin potions",
    },
  },
  sections = {
    {
      requirements = {
        { name = "Light source" },
        { name = "(NoFollowerRequirement — unsupported)" },
      },
      steps = { "topStep", "enterDorgeshKaan", "talkToZanik" },
      name = "Grubfoot's Dream",
    },
    {
      requirements = {
        { id = 3002, name = "Toadflax potion (unf)" },
      },
      recommended = {
        { name = "Skills necklace", quantity = 3 },
        { id = -1, name = "Inventory space to unequip all your items", quantity = -1 },
      },
      steps = { "enterGoblinCave", "talkToZanikGoblinCave", "talkToGuard", "talkToMakeoverMage", "pickPharmakosBerry", "mixGoblinPotion" },
      name = "Impostor Among Goblins",
    },
    {
      requirements = {
        { name = "(NoFollowerRequirement — unsupported)" },
        { name = "Goblin potion" },
        { id = 229, name = "Vial" },
        { id = 233, name = "Pestle and mortar" },
        { id = 288, name = "Goblin mail" },
      },
      recommended = {
        { name = "Skills necklace" },
        { id = -1, name = "Inventory space to unequip all your items", quantity = -1 },
        { id = 10972, name = "Dorgesh-Kaan sphere", quantity = 2 },
      },
      steps = {
        "goBackToGoblinCave",
        "goToGuards",
        "pickBlackMushrooms",
        "makeBlackDye",
        "drinkGoblinPotion",
        "talkToGuardAsGoblin",
        "dyeGoblinMail",
        "enterNorthEastRoom",
        "searchCrateForSphere",
        "talkToZanikInCell",
        "leaveNorthEastRoom",
        "talkToPriestInTemple",
        "enterNorthEastRoomForKey",
        "pickpocketPriest",
      },
      name = "The Temple of Tribes",
    },
    {
      requirements = {
        { id = 307, name = "Fishing rod" },
        { id = 3379, name = "Raw slimy eel" },
        { id = 995, name = "Coins", quantity = 5 },
        { id = 1765, name = "Yellow dye" },
        { id = 1767, name = "Blue dye" },
        { id = 1769, name = "Orange dye" },
        { id = 1773, name = "Purple dye" },
        { id = 9055, name = "Black goblin mail" },
        { name = "Goblin potion" },
        { id = 50138, name = "Huzamogaarb key" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      recommended = {
        { name = "Draynor Village teleport", quantity = 2 },
        { name = "Combat bracelet" },
        { name = "Skills necklace" },
      },
      steps = {
        "talkToAggie",
        "goToHemenster",
        "catchWhitefish",
        "talkToAggieWithFish",
        "returnToTempleWithDyes",
        "pickpocketWhitePriest",
        "dyeGoblinMailYellow",
        "pickpocketYellowPriest",
        "dyeGoblinMailBlue",
        "pickpocketBluePriest",
        "dyeGoblinMailOrange",
        "pickpocketOrangePriest",
        "dyeGoblinMailPurple",
        "pickpocketPurplePriest",
        "unlockCrypt",
      },
      name = "Keys to the Crypt",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = {
        "enterCrypt",
        "sayNameSnothead",
        "defeatSnothead",
        "sayNameSnailfeet",
        "defeatSnailfeet",
        "sayNameMosschin",
        "defeatMosschin",
        "sayNameRedeyes",
        "defeatRedeyes",
        "sayNameStrongbones",
        "defeatStrongbones",
        "learnYubiusk",
      },
      name = "High Priests of Ages Past",
    },
    {
      requirements = {
        { name = "Light source" },
      },
      recommended = {
        { id = 10972, name = "Dorgesh-Kaan sphere", quantity = 2 },
        { id = 772, name = "Dramen staff" },
      },
      steps = { "goReturnToDorg", "talkToOldak", "talkToOldakAtMachine", "inspectMachine", "watchYubiuskCutscene", "openBox" },
      name = "Path to Yu'biusk",
    },
  },
  shared = {
    dyeing = {
      rules = {
        {
          id = "unlockCrypt",
          when = {
            {
              all = {
                { has = 50138 },
                { has = 50142 },
                { has = 50144 },
                { has = 50135 },
                { has = 50140 },
                { has = 50137 },
              },
            },
          },
        },
        {
          id = "passWhiteGuard",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { box = { 3723, 4312, 3731, 4323, 0 } },
                      { has = 50142 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickpocketWhitePriest",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = { has = 50142 },
                },
              },
            },
          },
        },
        {
          id = "dyeGoblinMailYellow",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { has = 9056 },
                      { has = 50144 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "passYellowGuard",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { box = { 3721, 4328, 3735, 4333, 0 } },
                      { has = 50144 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickpocketYellowPriest",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = { has = 50144 },
                },
              },
            },
          },
        },
        {
          id = "dyeGoblinMailBlue",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { has = 287 },
                      { has = 50135 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "passBlueGuard",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { box = { 3757, 4313, 3764, 4327, 0 } },
                      { has = 50135 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickpocketBluePriest",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = { has = 50135 },
                },
              },
            },
          },
        },
        {
          id = "dyeGoblinMailOrange",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { has = 286 },
                      { has = 50140 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "passOrangeGuard",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { box = { 3753, 4306, 3766, 4310, 0 } },
                      { has = 50140 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickpocketOrangePriest",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = { has = 50140 },
                },
              },
            },
          },
        },
        {
          id = "dyeGoblinMailPurple",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { has = 9058 },
                      { has = 50137 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "passPurpleGuard",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = {
                    any = {
                      { box = { 3728, 4298, 3735, 4311, 0 } },
                      { has = 50137 },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickpocketPurplePriest",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                {
                  ["not"] = { has = 50137 },
                },
              },
            },
          },
        },
        {
          ["goto"] = "returnToTempleWithDyes",
          when = {
            { has = 11791 },
          },
        },
        {
          id = "talkToAggieWithFish",
          when = {
            { has = 11808 },
          },
        },
        {
          id = "catchWhitefish",
          when = {
            { box = { 2631, 3435, 2642, 3445, 0 } },
          },
        },
        { id = "goToHemenster", when = {} },
      },
    },
    enterCity = {
      rules = {
        {
          id = "enterDorgeshKaan",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        { ["goto"] = "getToMine", when = {} },
      },
    },
    enterTemple = {
      rules = {
        {
          id = "talkToGuardAsGoblin",
          when = {
            {
              all = {
                { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { box = { 3712, 4288, 3775, 4351, 0 } },
                },
              },
            },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToGuards",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                },
              },
            },
          },
        },
        {
          id = "pickBlackMushrooms",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "goBackToGoblinCave", when = {} },
      },
    },
    flow_table00000150CB399410 = {
      rules = {
        {
          id = "talkToGuardAsGoblin",
          when = {
            {
              all = {
                { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { box = { 3712, 4288, 3775, 4351, 0 } },
                },
              },
            },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToGuards",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                },
              },
            },
          },
        },
        {
          id = "pickBlackMushrooms",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "goBackToGoblinCave", when = {} },
      },
    },
    getToMine = {
      rules = {
        {
          dialog = { "Can you show me the way to the mines?" },
          highlights = {
            { coords = { 3230, 9610, 0 }, kind = "tile" },
          },
          text = "Travel with Kazgar to shortcut to Mistag.",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3219, 9618, 0 }, kind = "object", name = "LOST_TRIBE_CELLAR_WALL" },
          },
          text = "",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3209, 3216, 0 }, kind = "object", name = "QIP_COOK_TRAPDOOR_OPEN" },
          },
          text = "Enter the Lumbridge Castle basement.",
          when = {},
        },
      },
    },
    goEnterCrypt = {
      rules = {
        {
          id = "enterCrypt",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        {
          id = "enterTempleDoorForThieving",
          when = {
            { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            { box = { 2574, 9840, 2590, 9856, 0 } },
          },
        },
        {
          id = "goToGuards",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                },
                { box = { 2560, 9792, 2623, 9855, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
          },
          requires = {
            { name = "Goblin potion" },
            { id = -1, name = "Combat gear", quantity = -1 },
          },
          text = "Go back to the Goblin Cave outside the Fishing Guild, ready for fighting.",
          when = {},
        },
      },
      text = "Return to the goblin temple with some combat gear.",
    },
    goReturnToDorg = {
      rules = {
        { ["goto"] = "enterCity", when = {} },
      },
      text = "Return to Dorgesh-Kaan and speak to Oldak.",
    },
    returnToDorgeshKaanOrFairyRing = {
      rules = {
        { ["goto"] = "enterCity", when = {} },
      },
      text = "If you have access to fairy rings, travel to AJQ. Otherwise, return to Dorgesh-Kaan.",
    },
    returnToTempleWithDyes = {
      rules = {
        {
          id = "enterTempleDoorForThieving",
          when = {
            { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goToGuards",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
          },
          requires = {
            { id = 11791, name = "White goblin mail" },
            { name = "Goblin potion" },
            { id = 50138, name = "Huzamogaarb key" },
            { id = 1765, name = "Yellow dye" },
            { id = 1767, name = "Blue dye" },
            { id = 1769, name = "Orange dye" },
            { id = 1773, name = "Purple dye" },
            { id = -1, name = "Combat gear", quantity = -1 },
          },
          text = "",
          when = {},
        },
      },
      text = "Return to the goblin temple with all the dyes and some combat gear.",
    },
    topStep = {
      rules = {
        {
          dialog = { "Yes.", "Follow me." },
          highlights = {
            { coords = { 3318, 9611, 0 }, kind = "npc", name = "LOTG_GRUBFOOT" },
          },
          text = "",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        { ["goto"] = "getToMine", when = {} },
      },
      text = "Talk to Grubfoot in the Dorgeshuun Mines.",
    },
  },
  stepDefs = {
    catchWhitefish = {
      id = "catchWhitefish",
      highlights = {
        { coords = { 2637, 3444, 0 }, kind = "npc", name = "_0_41_53_SINISTERFISHSPOT" },
      },
      requires = {
        { id = 307, name = "Fishing rod" },
        { id = 3379, name = "Raw slimy eel" },
      },
      text = "Catch a Hemenster whitefish.",
    },
    climbDorgeshKaanStairsF0 = {
      id = "climbDorgeshKaanStairsF0",
      highlights = {
        { coords = { 2714, 5283, 0 }, kind = "object", name = "DORGESH_1STAIRS" },
      },
      text = "If you have access to fairy rings, travel to AJQ. Otherwise, climb the stairs in south Dorgesh-Kaan.",
    },
    climbDorgeshKaanStairsF1 = {
      id = "climbDorgeshKaanStairsF1",
      highlights = {
        { coords = { 2723, 5253, 1 }, kind = "object", name = "DORGESH_2STAIRS_POSH" },
      },
      text = "Climb up the stairs to the south to enter the Dorgesh-Kaan cave.",
    },
    climbLadderTop = {
      id = "climbLadderTop",
      highlights = {
        { coords = { 2719, 5241, 3 }, kind = "object", name = "DORGESH_CAVES_LADDER_DOWN" },
      },
      text = "Climb down the ladder to the west.",
    },
    confirmFixMachine = { id = "confirmFixMachine", text = "Fix the machine." },
    confirmGoblin = { id = "confirmGoblin", text = "Confirm to become a goblin. Your selection doesn't matter." },
    decreaseFirst = { id = "decreaseFirst", text = "Set the first value to 9." },
    decreaseSecond = { id = "decreaseSecond", text = "Set the first value to 4." },
    decreaseThird = { id = "decreaseThird", text = "Set the first value to 1." },
    defeatMosschin = {
      id = "defeatMosschin",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST3" },
      },
      substeps = {
        { id = "learnRedeyes" },
      },
      text = "Defeat Mosschin. He attacks using melee and magic.",
    },
    defeatRedeyes = {
      id = "defeatRedeyes",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST4" },
      },
      substeps = {
        { id = "learnStrongbones" },
      },
      text = "Defeat Redeyes. He attacks using melee and magic, and lowers your attack, strength, and defence.",
    },
    defeatSnailfeet = {
      id = "defeatSnailfeet",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST2" },
      },
      substeps = {
        { id = "learnMosschin" },
      },
      text = "Defeat Snailfeet. He attacks using melee and range.",
    },
    defeatSnothead = {
      id = "defeatSnothead",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1" },
      },
      substeps = {
        { id = "learnSnailfeet" },
      },
      text = "Defeat Snothead. He attacks using melee.",
    },
    defeatStrongbones = {
      id = "defeatStrongbones",
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST5" },
      },
      text = "Defeat Strongbones. He attacks using all 3 combat styles, lowers your attack, strength and defence. Ignore the level 29 Skoblins he spawns.",
    },
    drinkGoblinPotion = {
      id = "drinkGoblinPotion",
      requires = {
        { name = "Goblin potion" },
      },
      substeps = {
        { id = "confirmGoblin" },
      },
      text = "Drink the goblin potion.",
    },
    dyeGoblinMail = {
      id = "dyeGoblinMail",
      requires = {
        { id = 4622, name = "Black dye" },
        { id = 288, name = "Goblin mail" },
      },
      substeps = {
        { id = "getGoblinMail" },
      },
      text = "Use the black dye on the goblin mail.",
    },
    dyeGoblinMailBlue = {
      id = "dyeGoblinMailBlue",
      requires = {
        { id = 1767, name = "Blue dye" },
        { id = 288, name = "Goblin mail" },
      },
      text = "Use the blue dye on your goblin mail. It is safe to unequip the goblin mail inside the enclave, you will be thrown out to the center area.",
    },
    dyeGoblinMailOrange = {
      id = "dyeGoblinMailOrange",
      requires = {
        { id = 1769, name = "Orange dye" },
        { id = 288, name = "Goblin mail" },
      },
      text = "Use the orange dye on your goblin mail. It is safe to unequip the goblin mail inside the enclave, you will be thrown out to the center area.",
    },
    dyeGoblinMailPurple = {
      id = "dyeGoblinMailPurple",
      requires = {
        { id = 1773, name = "Purple dye" },
        { id = 288, name = "Goblin mail" },
      },
      text = "Use the purple dye on your goblin mail. It is safe to unequip the goblin mail inside the enclave, you will be thrown out to the center area.",
    },
    dyeGoblinMailYellow = {
      id = "dyeGoblinMailYellow",
      requires = {
        { id = 1765, name = "Yellow dye" },
        { id = 288, name = "Goblin mail" },
      },
      text = "Use the yellow dye on your goblin mail. It is safe to unequip the goblin mail inside the enclave, you will be thrown out to the center area.",
    },
    enterCrypt = {
      id = "enterCrypt",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3744, 4332, 0 }, kind = "object", name = "LOTG_TEMPLE_HUGE_DOOR" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      substeps = {
        { text = "Return to the goblin temple with some combat gear." },
      },
      text = "Enter the crypt.",
    },
    enterDorgeshKaan = {
      id = "enterDorgeshKaan",
      highlights = {
        { coords = { 3317, 9601, 0 }, kind = "object", name = "CAVE_GOBLIN_CITY_DOORR" },
      },
      text = "Enter the city of Dorgesh-Kaan.",
    },
    enterGoblinCave = {
      id = "enterGoblinCave",
      highlights = {
        { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      text = "Enter the Goblin Cave next to the Fishing Guild.",
    },
    enterNorthEastRoom = {
      id = "enterNorthEastRoom",
      highlights = {
        { coords = { 3753, 4329, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_BLACK" },
      },
      requires = {
        { id = 9055, name = "Black goblin mail" },
      },
      text = "Pass by the guard to the northeastern room. WARNING: If you teleport away with a full inventory and while wearing the goblin mail, it will be DESTROYED.",
    },
    enterNorthEastRoomForKey = {
      id = "enterNorthEastRoomForKey",
      highlights = {
        { coords = { 3753, 4329, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_BLACK" },
      },
      requires = {
        { id = 9055, name = "Black goblin mail" },
      },
      text = "Pass by the guard to the northeastern room again.",
    },
    enterTempleDoorForThieving = {
      id = "enterTempleDoorForThieving",
      highlights = {
        { coords = { 2581, 9853, 0 }, kind = "object", name = "LOTG_GOBLIN_STAIRCASE" },
      },
      text = "Enter the temple.",
    },
    getGoblinMail = {
      id = "getGoblinMail",
      highlights = {
        { coords = { 3747, 4309, 0 }, kind = "object", name = "LOTG_ARMOUR_CRATE" },
      },
      requires = {
        { id = 4622, name = "Black dye" },
      },
      text = "Search the crate by the entrance for some goblin mail.",
    },
    goBackToGoblinCave = {
      id = "goBackToGoblinCave",
      highlights = {
        { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      requires = {
        { name = "Goblin potion" },
        { id = 229, name = "Vial" },
        { id = 233, name = "Pestle and mortar" },
      },
      text = "Go back to the Goblin Cave outside the Fishing Guild.",
    },
    goToGuards = {
      id = "goToGuards",
      highlights = {
        { coords = { 2580, 9850, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Goblin potion" },
      },
      text = "Go to the area outside the temple near the guards.",
    },
    goToHemenster = {
      id = "goToHemenster",
      dialog = { "Ranging Guild", "I need to catch a Hemenster Whitefish." },
      highlights = {
        { coords = { 2642, 3441, 0 }, kind = "object", name = "FISHINGGATECLOSEDR" },
      },
      requires = {
        { id = 307, name = "Fishing rod" },
        { id = 3379, name = "Raw slimy eel" },
      },
      text = "Go to Hemenster to catch a whitefish.",
    },
    increaseFirst = { id = "increaseFirst", text = "Set the first value to 9." },
    increaseSecond = { id = "increaseSecond", text = "Set the second value to 4." },
    increaseThird = { id = "increaseThird", text = "Set the first value to 1." },
    inspectMachine = {
      id = "inspectMachine",
      highlights = {
        { coords = { 2740, 5219, 0 }, kind = "object", name = "LOTG_FAIRY_RING_MACHINE_SETUP_THERE" },
      },
      substeps = {
        { id = "decreaseFirst" },
        { id = "increaseFirst" },
        { id = "decreaseSecond" },
        { id = "increaseSecond" },
        { id = "decreaseThird" },
        { id = "increaseThird" },
        { id = "confirmFixMachine" },
      },
      text = "Fix the machine.",
    },
    learnMosschin = {
      id = "learnMosschin",
      dialog = { "What was your predecessor's name?" },
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST2_DEFEATED" },
      },
      text = "Talk to Snailfeet to learn the name of the next priest.",
    },
    learnRedeyes = {
      id = "learnRedeyes",
      dialog = { "What was your predecessor's name?" },
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST3_DEFEATED" },
      },
      text = "Talk to Mosschin to learn the name of the next priest.",
    },
    learnSnailfeet = {
      id = "learnSnailfeet",
      dialog = { "What was your predecessor's name?" },
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1_DEFEATED" },
      },
      text = "Talk to Snothead to learn the name of the next priest.",
    },
    learnStrongbones = {
      id = "learnStrongbones",
      dialog = { "What was your predecessor's name?" },
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST4_DEFEATED" },
      },
      text = "Talk to Redeyes to learn the name of the next priest.",
    },
    learnYubiusk = {
      id = "learnYubiusk",
      dialog = { "Where is Yu'biusk?" },
      highlights = {
        { kind = "npc", name = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST5_DEFEATED" },
      },
      text = "Talk to Strongbones to learn where Yu'biusk is.",
    },
    leaveNorthEastRoom = {
      id = "leaveNorthEastRoom",
      highlights = {
        { coords = { 3753, 4329, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_BLACK" },
      },
      text = "Pass by the guard to leave the northeastern room.",
    },
    makeBlackDye = {
      id = "makeBlackDye",
      requires = {
        { id = 4620, name = "Black mushroom" },
        { id = 229, name = "Vial" },
        { id = 233, name = "Pestle and mortar" },
      },
      text = "Make black dye by using the blackmushrooms on a vial.",
    },
    mixGoblinPotion = {
      id = "mixGoblinPotion",
      requires = {
        { id = 11807, name = "Pharmakos berries" },
        { id = 3002, name = "Toadflax potion (unf)" },
      },
      text = "Use the pharmakos berries on the unfinished toadflax potion.",
    },
    openBox = {
      id = "openBox",
      highlights = {
        { coords = { 3537, 4389, 0 }, kind = "object", name = "LOTG_BANDOS_SARCOPHAGUS" },
      },
      substeps = {
        {
          text = "If you have access to fairy rings, travel to AJQ. Otherwise, return to Dorgesh-Kaan.",
        },
      },
      text = "Walk up to the strange box and watch the cutscene. Quest complete!",
    },
    passBlueGuard = {
      id = "passBlueGuard",
      highlights = {
        { coords = { 3756, 4320, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_BLUE" },
      },
      requires = {
        { id = 287, name = "Blue goblin mail" },
      },
      text = "Pass by the guard to enter the eastern area.",
    },
    passOrangeGuard = {
      id = "passOrangeGuard",
      highlights = {
        { coords = { 3753, 4311, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_ORANGE" },
      },
      requires = {
        { id = 286, name = "Orange goblin mail" },
      },
      text = "Pass by the guard to enter the south-eastern area.",
    },
    passPurpleGuard = {
      id = "passPurpleGuard",
      highlights = {
        { coords = { 3735, 4311, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_PURPLE" },
      },
      requires = {
        { id = 9058, name = "Purple goblin mail" },
      },
      text = "Pass by the guard to enter the south-western area.",
    },
    passWhiteGuard = {
      id = "passWhiteGuard",
      highlights = {
        { coords = { 3732, 4320, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_WHITE" },
      },
      requires = {
        { id = 11791, name = "White goblin mail" },
      },
      text = "Pass by the guard to enter the western area.",
    },
    passYellowGuard = {
      id = "passYellowGuard",
      highlights = {
        { coords = { 3735, 4329, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD_YELLOW" },
      },
      requires = {
        { id = 9056, name = "Yellow goblin mail" },
      },
      text = "Pass by the guard to enter the north-western area.",
    },
    pickBlackMushrooms = {
      id = "pickBlackMushrooms",
      highlights = {
        { coords = { 2577, 9845, 0 }, kind = "object", name = "GOLEM_BLACK_MUSHROOMS" },
      },
      requires = {
        { name = "Goblin potion" },
        { id = 229, name = "Vial" },
        { id = 233, name = "Pestle and mortar" },
      },
      text = "Pick some black mushrooms and use it on a vial to make black dye.",
    },
    pickPharmakosBerry = {
      id = "pickPharmakosBerry",
      highlights = {
        { kind = "object", name = "LOTG_PHARMAKOS_BUSH" },
      },
      requires = {
        { id = 3002, name = "Toadflax potion (unf)" },
      },
      text = "Pick some Pharmakos berries from the bushes outside.",
    },
    pickpocketBluePriest = {
      id = "pickpocketBluePriest",
      highlights = {
        { coords = { 3760, 4320, 0 }, kind = "npc", name = "LOTG_GOBLIN_PRIEST_BLUE" },
      },
      substeps = {
        { id = "passBlueGuard" },
      },
      text = "Pickpocket the priest in the eastern room for the Ekeleshuun key.",
    },
    pickpocketOrangePriest = {
      id = "pickpocketOrangePriest",
      highlights = {
        { coords = { 3762, 4318, 0 }, kind = "npc", name = "LOTG_GOBLIN_PRIEST_ORANGE" },
      },
      substeps = {
        { id = "passOrangeGuard" },
      },
      text = "Pickpocket the priest in the south-eastern room for the Narogoshuun key.",
    },
    pickpocketPriest = {
      id = "pickpocketPriest",
      highlights = {
        { coords = { 3754, 4340, 0 }, kind = "npc", name = "LOTG_GOBLIN_PRIEST_BLACK" },
      },
      text = "Pickpocket a key from the priest.",
    },
    pickpocketPurplePriest = {
      id = "pickpocketPurplePriest",
      highlights = {
        { coords = { 3730, 4302, 0 }, kind = "npc", name = "LOTG_GOBLIN_PRIEST_PURPLE" },
      },
      substeps = {
        { id = "passPurpleGuard" },
      },
      text = "Pickpocket the priest in the south-western room for the Horogothgar key.",
    },
    pickpocketWhitePriest = {
      id = "pickpocketWhitePriest",
      highlights = {
        { coords = { 3727, 4316, 0 }, kind = "npc", name = "LOTG_GOBLIN_PRIEST_WHITE" },
      },
      substeps = {
        { id = "passWhiteGuard" },
      },
      text = "Pickpocket the priest in the western room for the Saragorak key.",
    },
    pickpocketYellowPriest = {
      id = "pickpocketYellowPriest",
      highlights = {
        { coords = { 3727, 4330, 0 }, kind = "npc", name = "LOTG_GOBLIN_PRIEST_YELLOW" },
      },
      substeps = {
        { id = "passYellowGuard" },
      },
      text = "Pickpocket the priest in the north-western room for the Yurkolgokh key.",
    },
    sayNameMosschin = {
      id = "sayNameMosschin",
      dialog = { "Mosschin." },
      highlights = {
        { coords = { 3738, 4389, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE3" },
      },
      text = "Say Mosschin's name at the north-west grave.",
    },
    sayNameRedeyes = {
      id = "sayNameRedeyes",
      dialog = { "Redeyes." },
      highlights = {
        { coords = { 3746, 4389, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE4" },
      },
      text = "Say Redeyes's name at the north-east grave.",
    },
    sayNameSnailfeet = {
      id = "sayNameSnailfeet",
      dialog = { "Snailfeet." },
      highlights = {
        { coords = { 3746, 4385, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE2" },
      },
      text = "Say Snailfeet's name at the south-east grave.",
    },
    sayNameSnothead = {
      id = "sayNameSnothead",
      highlights = {
        { coords = { 3738, 4385, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE1" },
      },
      text = "Say Snothead's name at the south-west grave.",
    },
    sayNameStrongbones = {
      id = "sayNameStrongbones",
      dialog = { "Strongbones." },
      highlights = {
        { coords = { 3742, 4393, 0 }, kind = "object", name = "LOTG_CRYPT_PRIEST_GRAVE5" },
      },
      text = "Say Strongbones's name at the north grave.",
    },
    searchCrateForSphere = {
      id = "searchCrateForSphere",
      highlights = {
        { coords = { 3757, 4342, 0 }, kind = "object", name = "LOTG_SPHERE_CRATE" },
      },
      text = "Search the crate for a Dorgesh-Kaan sphere.",
    },
    talkToAggie = {
      id = "talkToAggie",
      dialog = { "Draynor Village", "Can you make dyes for me, please?", "Can you make black or white dye?", "Thanks." },
      highlights = {
        { coords = { 3086, 3258, 0 }, kind = "npc", name = "AGGIE" },
        { kind = "npc", name = "AGGIE" },
      },
      text = "Talk to Aggie in Draynor Village.",
    },
    talkToAggieWithFish = {
      id = "talkToAggieWithFish",
      dialog = { "Draynor Village", "Can you make dyes for me, please?", "Could you remove the dye from this goblin mail?" },
      highlights = {
        { coords = { 3086, 3258, 0 }, kind = "npc", name = "AGGIE" },
        { kind = "npc", name = "AGGIE" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
        { id = 11808, name = "Whitefish" },
        { id = 9055, name = "Black goblin mail" },
      },
      text = "Bring the whitefish and black goblin mail to Aggie.",
    },
    talkToGuard = {
      id = "talkToGuard",
      highlights = {
        { coords = { 2580, 9852, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD1" },
      },
      text = "Talk to the goblin guard in the northwest of the cave.",
    },
    talkToGuardAsGoblin = {
      id = "talkToGuardAsGoblin",
      dialog = { "Me want get into temple.", "Yes.", "Me want get into temple.", "Yes." },
      highlights = {
        { coords = { 2580, 9852, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD1" },
      },
      requires = {
        { id = 4622, name = "Black dye" },
      },
      substeps = {
        { id = "talkToGuardAsGoblinNoDye" },
        { id = "enterTempleDoorForThieving" },
      },
      text = "Talk to the goblin guard to enter the temple. If you want, you can tell them to guess your name until you get one you like.",
    },
    talkToGuardAsGoblinNoDye = {
      id = "talkToGuardAsGoblinNoDye",
      highlights = {
        { coords = { 2580, 9852, 0 }, kind = "npc", name = "LOTG_GOBLIN_GUARD1" },
      },
      text = "Talk to the goblin guard to enter the temple. If you want, you can tell them to guess your name until you get one you like.",
    },
    talkToMakeoverMage = {
      id = "talkToMakeoverMage",
      dialog = { "Can you turn me into a goblin?", "I need to slip past some goblin guards.", "Can you turn me into a goblin or not?" },
      highlights = {
        { coords = { 2917, 3322, 0 }, kind = "npc", name = "MAKEOVER_MAGE" },
        { kind = "npc", name = "MAKEOVER_MAGE_FEMALE" },
      },
      requires = {
        { id = 3002, name = "Toadflax potion (unf)" },
      },
      text = "Talk to the Makeover Mage southwest of Falador.",
    },
    talkToOldak = {
      id = "talkToOldak",
      highlights = {
        { coords = { 2703, 5366, 0 }, kind = "npc", name = "DORGESH_OLDAK_THERE" },
      },
      text = "Talk to Oldak in his workshop.",
    },
    talkToOldakAtMachine = {
      id = "talkToOldakAtMachine",
      highlights = {
        { coords = { 2741, 5220, 0 }, kind = "npc", name = "DORGESH_OLDAK_THERE" },
      },
      substeps = {
        { id = "climbDorgeshKaanStairsF0" },
        { id = "climbDorgeshKaanStairsF1" },
        { id = "climbLadderTop" },
      },
      text = "Talk to Oldak near the machine at the fairy ring in the the caves south of Dorgesh-Kaan.",
    },
    talkToPriestInTemple = {
      id = "talkToPriestInTemple",
      dialog = {
        "Yes.",
        "I understand Big High War God.",
        "Big High War God commands it.",
        "Goblins not mighty warriors before he chose us.",
        "That one of the commandments.",
        "Lead goblins to victory over whole world.",
        "Me want to know about Yu'biusk.",
        "Where is Yu'biusk?",
        "Can I talk to old high priests?",
      },
      highlights = {
        { coords = { 3744, 4328, 0 }, kind = "npc", name = "LOTG_GOBLIN_HIGH_PRIEST" },
      },
      text = "Talk to High Priest Bighead. When prompted, answer in this order: True, False, False.",
    },
    talkToZanik = {
      id = "talkToZanik",
      dialog = {
        "So why have you come to talk to Zanik?",
        "It's just a dream. It doesn't mean anything.",
        "I think it must mean something.",
        "I don't know.",
        "I'm ready.",
      },
      highlights = {
        { coords = { 2704, 5365, 0 }, kind = "npc", name = "LOTG_ZANIK" },
      },
      text = "Talk to Zanik in Oldak's lab.",
    },
    talkToZanikGoblinCave = {
      id = "talkToZanikGoblinCave",
      dialog = { "Follow me." },
      highlights = {
        { coords = { 2617, 9797, 0 }, kind = "npc", name = "LOTG_ZANIK" },
      },
      text = "Talk to Zanik and get her to follow you.",
    },
    talkToZanikInCell = {
      id = "talkToZanikInCell",
      highlights = {
        { coords = { 3751, 4343, 0 }, kind = "npc", name = "LOTG_ZANIK" },
      },
      requires = {
        { id = 10972, name = "Dorgesh-Kaan sphere" },
      },
      text = "Talk to Zanik in the cell.",
    },
    unlockCrypt = {
      id = "unlockCrypt",
      highlights = {
        { coords = { 3744, 4332, 0 }, kind = "object", name = "LOTG_TEMPLE_HUGE_DOOR" },
      },
      requires = {
        { id = 50138, name = "Huzamogaarb key" },
        { id = 50142, name = "Saragorgak key" },
        { id = 50144, name = "Yurkolgokh key" },
        { id = 50135, name = "Ekeleshuun key" },
        { id = 50140, name = "Narogoshuun key" },
        { id = 50137, name = "Horogothgar key" },
      },
      text = "Unlock the door using the 6 keys. You may leave to gear up after unlocking it.",
    },
    watchYubiuskCutscene = { id = "watchYubiuskCutscene", text = "Watch the cutscene." },
  },
  steps = {
    {
      id = "topStep",
      rules = {
        {
          dialog = { "Yes.", "Follow me." },
          highlights = {
            { coords = { 3318, 9611, 0 }, kind = "npc", name = "LOTG_GRUBFOOT" },
          },
          text = "",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        { ["goto"] = "getToMine", when = {} },
      },
      text = "Talk to Grubfoot in the Dorgeshuun Mines.",
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToZanik",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 0 } },
                { gte = 8, varbit = "LOTG" },
              },
            },
          },
        },
        {
          ["goto"] = "enterCity",
          when = {
            { gte = 8, varbit = "LOTG" },
          },
        },
        { ["goto"] = "topStep", when = {} },
      },
      trackerValue = 2,
    },
    { text = "Watch the cutscene.", trackerValue = 4 },
    {
      rules = {
        {
          id = "talkToZanik",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 0 } },
                { gte = 8, varbit = "LOTG" },
              },
            },
          },
        },
        {
          ["goto"] = "enterCity",
          when = {
            { gte = 8, varbit = "LOTG" },
          },
        },
        { ["goto"] = "topStep", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToZanik",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 0 } },
                { gte = 8, varbit = "LOTG" },
              },
            },
          },
        },
        {
          ["goto"] = "enterCity",
          when = {
            { gte = 8, varbit = "LOTG" },
          },
        },
        { ["goto"] = "topStep", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "talkToGuard",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToZanikGoblinCave",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        { id = "enterGoblinCave", when = {} },
      },
      trackerValue = 10,
    },
    { id = "talkToMakeoverMage", trackerValue = 12 },
    { id = "talkToMakeoverMage", trackerValue = 14 },
    {
      rules = {
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
              },
            },
          },
        },
        {
          id = "makeBlackDye",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
                { has = 4620 },
              },
            },
          },
        },
        {
          id = "pickBlackMushrooms",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goToGuards",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goBackToGoblinCave",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "mixGoblinPotion",
          when = {
            { has = 11807 },
          },
        },
        { id = "pickPharmakosBerry", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "talkToGuardAsGoblin",
          when = {
            {
              all = {
                { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { box = { 3712, 4288, 3775, 4351, 0 } },
                },
              },
            },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToGuards",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                },
              },
            },
          },
        },
        {
          id = "pickBlackMushrooms",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "goBackToGoblinCave", when = {} },
      },
      trackerValue = 18,
    },
    {
      rules = {
        {
          id = "talkToGuardAsGoblin",
          when = {
            {
              all = {
                { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { box = { 3712, 4288, 3775, 4351, 0 } },
                },
              },
            },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "drinkGoblinPotion",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
              },
            },
          },
        },
        {
          id = "goToGuards",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 4622 },
                    { has = 9055 },
                  },
                },
                {
                  ["not"] = { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
                },
              },
            },
          },
        },
        {
          id = "pickBlackMushrooms",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "goBackToGoblinCave", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToZanikInCell",
          when = {
            {
              all = {
                { has = 10972 },
                {
                  any = {
                    { box = { 3754, 4329, 3757, 4337, 0 } },
                    { box = { 3742, 4337, 3757, 4352, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchCrateForSphere",
          when = {
            {
              any = {
                { box = { 3754, 4329, 3757, 4337, 0 } },
                { box = { 3742, 4337, 3757, 4352, 0 } },
              },
            },
          },
        },
        {
          id = "enterNorthEastRoom",
          when = {
            { has = 9055 },
          },
        },
        {
          id = "dyeGoblinMail",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                { has = 288 },
              },
            },
          },
        },
        {
          id = "getGoblinMail",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        { ["goto"] = "enterTemple", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "talkToZanikInCell",
          when = {
            {
              all = {
                { has = 10972 },
                {
                  any = {
                    { box = { 3754, 4329, 3757, 4337, 0 } },
                    { box = { 3742, 4337, 3757, 4352, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchCrateForSphere",
          when = {
            {
              any = {
                { box = { 3754, 4329, 3757, 4337, 0 } },
                { box = { 3742, 4337, 3757, 4352, 0 } },
              },
            },
          },
        },
        {
          id = "enterNorthEastRoom",
          when = {
            { has = 9055 },
          },
        },
        {
          id = "dyeGoblinMail",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                { has = 288 },
              },
            },
          },
        },
        {
          id = "getGoblinMail",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        { ["goto"] = "enterTemple", when = {} },
      },
      trackerValue = 24,
    },
    {
      rules = {
        {
          id = "talkToZanikInCell",
          when = {
            {
              all = {
                { has = 10972 },
                {
                  any = {
                    { box = { 3754, 4329, 3757, 4337, 0 } },
                    { box = { 3742, 4337, 3757, 4352, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchCrateForSphere",
          when = {
            {
              any = {
                { box = { 3754, 4329, 3757, 4337, 0 } },
                { box = { 3742, 4337, 3757, 4352, 0 } },
              },
            },
          },
        },
        {
          id = "enterNorthEastRoom",
          when = {
            { has = 9055 },
          },
        },
        {
          id = "dyeGoblinMail",
          when = {
            {
              all = {
                { box = { 3712, 4288, 3775, 4351, 0 } },
                { has = 288 },
              },
            },
          },
        },
        {
          id = "getGoblinMail",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        { ["goto"] = "enterTemple", when = {} },
      },
      trackerValue = 26,
    },
    {
      rules = {
        {
          id = "leaveNorthEastRoom",
          when = {
            {
              any = {
                { box = { 3754, 4329, 3757, 4337, 0 } },
                { box = { 3742, 4337, 3757, 4352, 0 } },
              },
            },
          },
        },
        {
          id = "talkToPriestInTemple",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        {
          id = "talkToGuardAsGoblinNoDye",
          when = {
            { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { name = "Goblin potion" },
          },
          substeps = {
            { id = "confirmGoblin" },
          },
          text = "Drink the goblin potion.",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2580, 9850, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Goblin potion" },
          },
          text = "Go to the area outside the temple near the guards.",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
          },
          requires = {
            { name = "Goblin potion" },
          },
          text = "Go back to the Goblin Cave outside the Fishing Guild.",
          when = {},
        },
      },
      trackerValue = 28,
    },
    {
      rules = {
        {
          id = "leaveNorthEastRoom",
          when = {
            {
              any = {
                { box = { 3754, 4329, 3757, 4337, 0 } },
                { box = { 3742, 4337, 3757, 4352, 0 } },
              },
            },
          },
        },
        {
          id = "talkToPriestInTemple",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        {
          id = "talkToGuardAsGoblinNoDye",
          when = {
            { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { name = "Goblin potion" },
          },
          substeps = {
            { id = "confirmGoblin" },
          },
          text = "Drink the goblin potion.",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2580, 9850, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Goblin potion" },
          },
          text = "Go to the area outside the temple near the guards.",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
          },
          requires = {
            { name = "Goblin potion" },
          },
          text = "Go back to the Goblin Cave outside the Fishing Guild.",
          when = {},
        },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "leaveNorthEastRoom",
          when = {
            {
              any = {
                { box = { 3754, 4329, 3757, 4337, 0 } },
                { box = { 3742, 4337, 3757, 4352, 0 } },
              },
            },
          },
        },
        {
          id = "talkToPriestInTemple",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        {
          id = "talkToGuardAsGoblinNoDye",
          when = {
            { eq = 1, varbit = "LOTG_PLAYER_IS_A_GOBLIN" },
          },
        },
        {
          id = "confirmGoblin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { name = "Goblin potion" },
          },
          substeps = {
            { id = "confirmGoblin" },
          },
          text = "Drink the goblin potion.",
          when = {
            {
              all = {
                { box = { 2574, 9840, 2590, 9856, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2580, 9850, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Goblin potion" },
          },
          text = "Go to the area outside the temple near the guards.",
          when = {
            {
              all = {
                { box = { 2560, 9792, 2623, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
          },
          requires = {
            { name = "Goblin potion" },
          },
          text = "Go back to the Goblin Cave outside the Fishing Guild.",
          when = {},
        },
      },
      trackerValue = 32,
    },
    {
      rules = {
        {
          ["goto"] = "dyeing",
          when = {
            { eq = 1, varbit = "LOTG_KNOW_ABOUT_FISH" },
          },
        },
        {
          id = "talkToAggie",
          when = {
            { has = 50138 },
          },
        },
        {
          id = "pickpocketPriest",
          when = {
            {
              any = {
                { box = { 3754, 4329, 3757, 4337, 0 } },
                { box = { 3742, 4337, 3757, 4352, 0 } },
              },
            },
          },
        },
        {
          id = "enterNorthEastRoomForKey",
          when = {
            { box = { 3712, 4288, 3775, 4351, 0 } },
          },
        },
        { ["goto"] = "flow_table00000150CB399410", when = {} },
      },
      trackerValue = 34,
    },
    {
      rules = {
        {
          id = "learnSnailfeet",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1_DEFEATED" },
          },
        },
        {
          id = "defeatSnothead",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1" },
          },
        },
        {
          id = "sayNameSnothead",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        { ["goto"] = "goEnterCrypt", when = {} },
      },
      trackerValue = 36,
    },
    {
      rules = {
        {
          id = "learnSnailfeet",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1_DEFEATED" },
          },
        },
        {
          id = "defeatSnothead",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST1" },
          },
        },
        {
          id = "sayNameSnothead",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        { ["goto"] = "goEnterCrypt", when = {} },
      },
      trackerValue = 38,
    },
    {
      rules = {
        {
          id = "learnMosschin",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST2_DEFEATED" },
          },
        },
        {
          id = "defeatSnailfeet",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST2" },
          },
        },
        {
          id = "sayNameSnailfeet",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        { ["goto"] = "goEnterCrypt", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "learnRedeyes",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST3_DEFEATED" },
          },
        },
        {
          id = "defeatMosschin",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST3" },
          },
        },
        {
          id = "sayNameMosschin",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        { ["goto"] = "goEnterCrypt", when = {} },
      },
      trackerValue = 42,
    },
    {
      rules = {
        {
          id = "learnStrongbones",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST4_DEFEATED" },
          },
        },
        {
          id = "defeatRedeyes",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST4" },
          },
        },
        {
          id = "sayNameRedeyes",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        { ["goto"] = "goEnterCrypt", when = {} },
      },
      trackerValue = 44,
    },
    {
      rules = {
        {
          id = "learnYubiusk",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST5_DEFEATED" },
          },
        },
        {
          id = "defeatStrongbones",
          when = {
            { npc = "LOTG_GOBLIN_SKELETON_HIGH_PRIEST5" },
          },
        },
        {
          id = "sayNameStrongbones",
          when = {
            { box = { 3712, 4352, 3775, 4415, 0 } },
          },
        },
        { ["goto"] = "goEnterCrypt", when = {} },
      },
      trackerValue = 46,
    },
    {
      rules = {
        {
          id = "talkToOldak",
          when = {
            { box = { 0, 0, 2751, 5375, 0 } },
          },
        },
        { ["goto"] = "goReturnToDorg", when = {} },
      },
      trackerValue = 48,
    },
    {
      rules = {
        {
          id = "watchYubiuskCutscene",
          when = {
            { gt = 0, varbit = "LOTG_FAIRY_RING_ANIMATING" },
          },
        },
        {
          id = "decreaseFirst",
          when = {
            {
              all = {
                { widget = { "fairy ring power relay" } },
                { gt = 9, varbit = "LOTG_CONNECTORS_1" },
              },
            },
          },
        },
        {
          id = "increaseFirst",
          when = {
            {
              all = {
                { widget = { "fairy ring power relay" } },
                { lt = 9, varbit = "LOTG_CONNECTORS_1" },
              },
            },
          },
        },
        {
          id = "decreaseSecond",
          when = {
            {
              all = {
                { widget = { "fairy ring power relay" } },
                { gt = 4, varbit = "LOTG_CONNECTORS_2" },
              },
            },
          },
        },
        {
          id = "increaseSecond",
          when = {
            {
              all = {
                { widget = { "fairy ring power relay" } },
                { lt = 4, varbit = "LOTG_CONNECTORS_2" },
              },
            },
          },
        },
        {
          id = "decreaseThird",
          when = {
            {
              all = {
                { widget = { "fairy ring power relay" } },
                { gt = 1, varbit = "LOTG_CONNECTORS_3" },
              },
            },
          },
        },
        {
          id = "increaseThird",
          when = {
            {
              all = {
                { widget = { "fairy ring power relay" } },
                { lt = 1, varbit = "LOTG_CONNECTORS_3" },
              },
            },
          },
        },
        {
          id = "confirmFixMachine",
          when = {
            { widget = { "fairy ring power relay" } },
          },
        },
        {
          id = "climbDorgeshKaanStairsF0",
          when = {
            { box = { 2688, 5248, 2750, 5375, 0 } },
          },
        },
        {
          id = "climbDorgeshKaanStairsF1",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        {
          id = "climbLadderTop",
          when = {
            { box = { 2680, 5200, 2751, 5252, 3 } },
          },
        },
        {
          id = "talkToOldakAtMachine",
          when = {
            {
              all = {
                { box = { 0, 0, 2751, 5247, 0 } },
                {
                  ["not"] = { eq = 1, varbit = "LOTG_MACHINE_EXPLAINED" },
                },
              },
            },
          },
        },
        {
          id = "inspectMachine",
          when = {
            { box = { 0, 0, 2751, 5247, 0 } },
          },
        },
        { ["goto"] = "returnToDorgeshKaanOrFairyRing", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "climbDorgeshKaanStairsF0",
          when = {
            { box = { 2688, 5248, 2750, 5375, 0 } },
          },
        },
        {
          id = "climbDorgeshKaanStairsF1",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        {
          id = "climbLadderTop",
          when = {
            { box = { 2680, 5200, 2751, 5252, 3 } },
          },
        },
        {
          highlights = {
            { coords = { 2741, 5220, 0 }, kind = "npc", name = "DORGESH_OLDAK_THERE" },
          },
          text = "Talk to Oldak to return to Yu'Biusk.",
          when = {
            { box = { 0, 0, 2751, 5247, 0 } },
          },
        },
        {
          id = "openBox",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "returnToDorgeshKaanOrFairyRing", when = {} },
      },
      trackerValue = 52,
    },
  },
  spec = "1.0",
}
