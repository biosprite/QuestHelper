return {
  id = "monkey_madness_i",
  title = "Monkey Madness I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MM_MAIN" },
  requirements = {
    quests = {
      { title = "The Grand Tree" },
      { title = "Tree Gnome Village" },
    },
  },
  itemsRequired = {
    { id = 2357, name = "Gold bar" },
    { id = 1759, name = "Ball of wool" },
    { id = 1963, name = "Banana", quantity = 5 },
    { id = 3183, name = "Monkey bones or corpse" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      { id = 179, name = "Antipoison" },
      { name = "Food" },
      { id = 143, name = "Prayer potions" },
      {
        id = 9469,
        name = "Tree Gnome Stronghold teleport via Spirit Tree (2), Gnome Glider (Ta Quir Priw), or Grand Seed Pod",
        quantity = 4,
      },
      { id = 14753, name = "Any teleport to leave Ape Atoll", quantity = 3 },
      { id = 14768, name = "Ardougne teleport" },
    },
  },
  enemies = {
    { name = "Jungle Demon (level 195)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "3 Quest Points",
      "1 x 55,000 Experience Combat Lamp (Over multiple Skills)",
      "10000 x Coins",
      "3 x Diamonds",
      "Ability to purchase and wield the Dragon Scimitar.",
      "Full access to Ape Atoll.",
    },
  },
  sections = {
    {
      requirements = {
        {
          name = "Tree Gnome Stronghold teleport via Spirit Tree (2), Gnome Glider (Ta Quir Priw), or Grand Seed Pod",
        },
      },
      steps = { "topStep" },
      name = "Starting off",
    },
    {
      steps = { "flyGandius", "talkToCaranock", "talkToNarnodeAfterShipyard" },
      name = "Investigate the shipyard",
    },
    {
      requirements = {
        { id = 143, name = "Prayer potions" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 48227, name = "Stamina potions" },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      steps = {
        "talkToDaero",
        "talkToDaeroInHangar",
        "clickPuzzle",
        "talkToDaeroAfterPuzzle",
        "talkToWaydarAfterPuzzle",
        "talkToLumdo",
        "talkToWaydarOnCrash",
      },
      name = "Traveling to Ape Atoll",
    },
    { steps = { "enterValley", "leavePrison", "talkToGarkor" }, name = "Finding Garkor" },
    {
      steps = { "enterDentureBuilding", "searchForDentures", "goDownFromDentures", "searchForMould", "leaveToPrepareForBar" },
      name = "Getting amulet parts",
    },
    {
      requirements = {
        { id = 2357, name = "Gold bar" },
        { id = 4006, name = "Monkey dentures" },
        { id = 4020, name = "M'amulet mould" },
      },
      recommended = {
        { id = 179, name = "Antipoison" },
        { name = "Food" },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
        {
          name = "Tree Gnome Stronghold teleport via Spirit Tree (2), Gnome Glider (Ta Quir Priw), or Grand Seed Pod",
        },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      steps = { "goUpToDaeroForAmuletRun", "enterDungeonForAmuletRun", "talkToZooknock", "useDentures", "useMould", "useBar" },
      name = "Making an Enchanted Bar",
    },
    {
      requirements = {
        { id = 4007, name = "Enchanted bar" },
        { id = 4020, name = "M'amulet mould" },
        { id = 1759, name = "Ball of wool" },
      },
      recommended = {
        { id = 1963, name = "Banana", quantity = 5 },
        { id = 179, name = "Antipoison" },
        { name = "Food" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
        {
          name = "Tree Gnome Stronghold teleport via Spirit Tree (2), Gnome Glider (Ta Quir Priw), or Grand Seed Pod",
        },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      steps = { "leaveToPrepareForAmulet", "goUpToDaeroForAmuletMake", "enterValleyForAmuletMake", "enterTemple", "useBarOnFlame" },
      name = "Making an amulet",
    },
    {
      requirements = {
        { id = 4022, name = "M'speak amulet" },
        { id = 1963, name = "Banana", quantity = 5 },
      },
      steps = {
        "leaveTempleDungeon",
        "talkToMonkeyChild",
        "talkToMonkeyChild2",
        "talkToMonkeyChild3",
        "giveChildBananas",
        "talkToChildForTalisman",
      },
      name = "Getting the talisman",
    },
    {
      requirements = {
        { id = 4022, name = "M'speak amulet" },
      },
      recommended = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      steps = { "talkToChildFor4Talismans", "killNinja", "killGorilla", "goDownToZombie", "killZombie" },
      name = "Bones for RFD (optional)",
    },
    {
      requirements = {
        { id = 4023, name = "Monkey talisman" },
        { name = "Monkey bones or corpse" },
      },
      recommended = {
        { id = 143, name = "Prayer potions" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 48227, name = "Stamina potions" },
        { name = "Ardougne teleport" },
        { id = 3183, name = "Ninja monkey bones" },
        { id = 3181, name = "Gorilla bones" },
        { name = "Zombie monkey bones" },
        { id = 4023, name = "Monkey talisman", quantity = 4 },
      },
      steps = {
        "leaveToPrepareForTalismanRun",
        "goUpToDaeroForTalismanRun",
        "enterDungeonForTalismanRun",
        "useTalisman",
        "useBones",
        "leaveDungeonWithGreeGree",
      },
      name = "Making a greegree",
    },
    {
      requirements = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
      },
      recommended = {
        { id = 48227, name = "Stamina potions" },
      },
      steps = {
        "talkToMinder",
        "talkToMonkeyAtZoo",
        "talkToMinderAgain",
        "goUpToDaeroForTalkingToAwow",
        "talkToGarkorWithMonkey",
        "talkToGuard",
        "talkToKruk",
        "talkToAwow",
        "talkToGarkorForSigil",
      },
      name = "Save a monkey",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      recommended = {
        { name = "Food" },
        { id = 143, name = "Prayer potions" },
        {
          name = "Tree Gnome Stronghold teleport via Spirit Tree (2), Gnome Glider (Ta Quir Priw), or Grand Seed Pod",
        },
      },
      steps = { "prepareForBattle", "killDemon", "talkToNarnodeToFinish" },
      name = "Defeat the demon",
    },
  },
  shared = {
    bringMonkey = {
      rules = {
        {
          id = "talkToAwow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2796, 2763, 2798, 2765, 0 } },
                    { box = { 2798, 2762, 2799, 2763, 0 } },
                    { box = { 2800, 2759, 2804, 2766, 0 } },
                    { box = { 2805, 2764, 2805, 2766, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToAwow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2682, 2766, 2816, 2817, 0 } },
                    { box = { 2687, 2738, 2712, 2765, 0 } },
                    { box = { 2713, 2744, 2716, 2765, 0 } },
                    { box = { 2735, 2730, 2815, 2765, 0 } },
                    { box = { 2712, 2765, 2730, 2767, 2 } },
                    { box = { 2726, 2751, 2733, 2769, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToKruk",
          when = {
            {
              all = {
                { box = { 2726, 2751, 2733, 2769, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goDownFromBridge",
          when = {
            {
              all = {
                { box = { 2712, 2765, 2730, 2767, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goUpToBridge",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2682, 2766, 2816, 2817, 0 } },
                    { box = { 2687, 2738, 2712, 2765, 0 } },
                    { box = { 2713, 2744, 2716, 2765, 0 } },
                    { box = { 2735, 2730, 2815, 2765, 0 } },
                    { box = { 2712, 2765, 2730, 2767, 2 } },
                    { box = { 2726, 2751, 2733, 2769, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToGuard",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2682, 2766, 2816, 2817, 0 } },
                    { box = { 2687, 2738, 2712, 2765, 0 } },
                    { box = { 2713, 2744, 2716, 2765, 0 } },
                    { box = { 2735, 2730, 2815, 2765, 0 } },
                    { box = { 2712, 2765, 2730, 2767, 2 } },
                    { box = { 2726, 2751, 2733, 2769, 0 } },
                  },
                },
                { gte = 3, varbit = "MM_GARKOR" },
              },
            },
          },
        },
        {
          id = "talkToGarkorWithMonkey",
          when = {
            {
              any = {
                { box = { 2682, 2766, 2816, 2817, 0 } },
                { box = { 2687, 2738, 2712, 2765, 0 } },
                { box = { 2713, 2744, 2716, 2765, 0 } },
                { box = { 2735, 2730, 2815, 2765, 0 } },
                { box = { 2712, 2765, 2730, 2767, 2 } },
                { box = { 2726, 2751, 2733, 2769, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2722, 2766, 0 }, kind = "object", name = "MM_BAMBOO_LARGEDOOR_LEFT" },
          },
          requires = {
            { name = "Karamjan monkey greegree" },
            { id = 4022, name = "M'speak amulet" },
            { id = 132, name = "Monkey" },
          },
          text = "EQUIP THE GREEGREE and enter the gate to Marim. The monkeys will not attack you if you're holding it.",
          when = {
            {
              any = {
                { box = { 2687, 2687, 2820, 2737, 0 } },
                { box = { 2713, 2738, 2737, 2743, 0 } },
                { box = { 2718, 2744, 2726, 2765, 0 } },
              },
            },
          },
        },
        {
          id = "talkToLumdoForTalkingToAwow",
          when = {
            { box = { 2883, 2693, 2941, 2747, 0 } },
          },
        },
        {
          id = "talkToWaydarForTalkingToAwow",
          when = {
            {
              any = {
                { box = { 2380, 9869, 2406, 9913, 0 } },
                { box = { 2635, 4492, 2662, 4533, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDaeroForTalkingToAwow",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          id = "talkToMinderAgain",
          when = {
            {
              any = {
                { box = { 2598, 3274, 2600, 3278, 0 } },
                { box = { 2605, 3277, 2606, 3281, 0 } },
                { box = { 2600, 3276, 2604, 3282, 0 } },
              },
            },
          },
        },
        { id = "goUpToDaeroForTalkingToAwow", when = {} },
      },
    },
    getAmuletParts = {
      rules = {
        { ["goto"] = "gettingToGarkor", when = {} },
      },
    },
    getBones = {
      rules = {
        {
          id = "killZombie",
          when = {
            {
              all = {
                { has = 4023, quantity = 4 },
                { has = 3183 },
                { has = 3181 },
                { box = { 2777, 9185, 2818, 9219, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToZombie",
          when = {
            {
              all = {
                { has = 4023, quantity = 4 },
                { has = 3183 },
                { has = 3181 },
              },
            },
          },
        },
        {
          id = "killGorilla",
          when = {
            {
              all = {
                { has = 4023, quantity = 4 },
                { has = 3183 },
              },
            },
          },
        },
        {
          id = "killNinja",
          when = {
            { has = 4023, quantity = 4 },
          },
        },
        { id = "talkToChildFor4Talismans", when = {} },
      },
    },
    getTalisman = {
      rules = {
        {
          id = "leaveTempleDungeon",
          when = {
            { box = { 2777, 9185, 2818, 9219, 0 } },
          },
        },
        { id = "talkToMonkeyChild", when = {} },
      },
    },
    gettingToGarkor = {
      rules = {
        {
          id = "searchForMould",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                { box = { 2752, 9156, 2806, 9183, 0 } },
                { has = 4006 },
              },
            },
          },
        },
        {
          id = "goDownFromDentures",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                { box = { 2759, 2764, 2770, 2772, 0 } },
                { has = 4006 },
              },
            },
          },
        },
        {
          id = "searchForDentures",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                { box = { 2759, 2764, 2770, 2772, 0 } },
              },
            },
          },
        },
        {
          id = "leavePrison",
          when = {
            { box = { 2764, 2793, 2776, 2802, 0 } },
          },
        },
        {
          id = "enterDentureBuilding",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2682, 2766, 2816, 2817, 0 } },
                    { box = { 2687, 2738, 2712, 2765, 0 } },
                    { box = { 2713, 2744, 2716, 2765, 0 } },
                    { box = { 2735, 2730, 2815, 2765, 0 } },
                    { box = { 2712, 2765, 2730, 2767, 2 } },
                    { box = { 2726, 2751, 2733, 2769, 0 } },
                  },
                },
                { gte = 2, varbit = "MM_GARKOR" },
              },
            },
          },
        },
        {
          id = "talkToGarkor",
          when = {
            {
              any = {
                { box = { 2682, 2766, 2816, 2817, 0 } },
                { box = { 2687, 2738, 2712, 2765, 0 } },
                { box = { 2713, 2744, 2716, 2765, 0 } },
                { box = { 2735, 2730, 2815, 2765, 0 } },
                { box = { 2712, 2765, 2730, 2767, 2 } },
                { box = { 2726, 2751, 2733, 2769, 0 } },
              },
            },
          },
        },
        {
          id = "enterValley",
          when = {
            {
              any = {
                { box = { 2687, 2687, 2820, 2737, 0 } },
                { box = { 2713, 2738, 2737, 2743, 0 } },
                { box = { 2718, 2744, 2726, 2765, 0 } },
              },
            },
          },
        },
        {
          id = "talkToLumdoToReturn",
          when = {
            { box = { 2883, 2693, 2941, 2747, 0 } },
          },
        },
        {
          id = "talkToWaydarAfterPuzzle",
          when = {
            {
              any = {
                { box = { 2380, 9869, 2406, 9913, 0 } },
                { box = { 2635, 4492, 2662, 4533, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDaeroTravel",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        { id = "goUpToDaero", when = {} },
      },
    },
    makeAmulet = {
      rules = {
        {
          requires = {
            { id = 1759, name = "Ball of wool" },
            { id = 4022, name = "M'speak amulet" },
          },
          text = "Use the ball of wool on the unstrung amulet.",
          when = {
            { has = 4022 },
          },
        },
        {
          id = "useBarOnFlame",
          when = {
            { box = { 2777, 9185, 2818, 9219, 0 } },
          },
        },
        {
          id = "enterTemple",
          when = {
            {
              any = {
                { box = { 2682, 2766, 2816, 2817, 0 } },
                { box = { 2687, 2738, 2712, 2765, 0 } },
                { box = { 2713, 2744, 2716, 2765, 0 } },
                { box = { 2735, 2730, 2815, 2765, 0 } },
                { box = { 2712, 2765, 2730, 2767, 2 } },
                { box = { 2726, 2751, 2733, 2769, 0 } },
              },
            },
          },
        },
        {
          id = "enterValleyForAmuletMake",
          when = {
            {
              any = {
                { box = { 2687, 2687, 2820, 2737, 0 } },
                { box = { 2713, 2738, 2737, 2743, 0 } },
                { box = { 2718, 2744, 2726, 2765, 0 } },
              },
            },
          },
        },
        {
          id = "talkToLumdoForAmuletMake",
          when = {
            { box = { 2883, 2693, 2941, 2747, 0 } },
          },
        },
        {
          id = "talkToWaydarForAmuletMake",
          when = {
            {
              any = {
                { box = { 2380, 9869, 2406, 9913, 0 } },
                { box = { 2635, 4492, 2662, 4533, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDaeroForAmuletMake",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          id = "leaveToPrepareForAmulet",
          when = {
            { box = { 2690, 9088, 2813, 9149, 0 } },
          },
        },
        { id = "goUpToDaeroForAmuletMake", when = {} },
      },
    },
    makeBar = {
      rules = {
        {
          id = "talkToZooknock",
          when = {
            {
              all = {
                { box = { 2690, 9088, 2813, 9149, 0 } },
                {
                  any = {
                    { widget = { "you hand zooknock the magical monkey dentures." } },
                    { widget = { "- something to do with monkey speech." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "you hand zooknock the monkey amulet mould." } },
                    { widget = { "- a monkey amulet mould." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "you hand zooknock the gold bar." } },
                    { widget = { "- a gold bar." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useBar",
          when = {
            {
              all = {
                { box = { 2690, 9088, 2813, 9149, 0 } },
                {
                  any = {
                    { widget = { "you hand zooknock the magical monkey dentures." } },
                    { widget = { "- something to do with monkey speech." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "you hand zooknock the monkey amulet mould." } },
                    { widget = { "- a monkey amulet mould." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useMould",
          when = {
            {
              all = {
                { box = { 2690, 9088, 2813, 9149, 0 } },
                {
                  any = {
                    { widget = { "you hand zooknock the magical monkey dentures." } },
                    { widget = { "- something to do with monkey speech." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useDentures",
          when = {
            {
              all = {
                { box = { 2690, 9088, 2813, 9149, 0 } },
                { gte = 5, varbit = "MM_ZOOKNOCK" },
              },
            },
          },
        },
        {
          id = "talkToZooknock",
          when = {
            { box = { 2690, 9088, 2813, 9149, 0 } },
          },
        },
        {
          id = "enterDungeonForAmuletRun",
          when = {
            {
              any = {
                { box = { 2687, 2687, 2820, 2737, 0 } },
                { box = { 2713, 2738, 2737, 2743, 0 } },
                { box = { 2718, 2744, 2726, 2765, 0 } },
              },
            },
          },
        },
        {
          id = "talkToLumdoForAmuletRun",
          when = {
            { box = { 2883, 2693, 2941, 2747, 0 } },
          },
        },
        {
          id = "talkToWaydarForAmuletRun",
          when = {
            {
              any = {
                { box = { 2380, 9869, 2406, 9913, 0 } },
                { box = { 2635, 4492, 2662, 4533, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDaeroForAmuletRun",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          id = "leaveToPrepareForBar",
          when = {
            { box = { 2752, 9156, 2806, 9183, 0 } },
          },
        },
        {
          id = "leaveToPrepareForBar",
          when = {
            {
              any = {
                { box = { 2682, 2766, 2816, 2817, 0 } },
                { box = { 2687, 2738, 2712, 2765, 0 } },
                { box = { 2713, 2744, 2716, 2765, 0 } },
                { box = { 2735, 2730, 2815, 2765, 0 } },
                { box = { 2712, 2765, 2730, 2767, 2 } },
                { box = { 2726, 2751, 2733, 2769, 0 } },
              },
            },
          },
        },
        { id = "goUpToDaeroForAmuletRun", when = {} },
      },
    },
    makeKaramjanGreeGree = {
      rules = {
        {
          id = "talkToZooknockForTalisman",
          when = {
            {
              all = {
                { box = { 2690, 9088, 2813, 9149, 0 } },
                {
                  any = {
                    { widget = { "you hand zooknock the monkey talisman." } },
                    { widget = { "- an authentic magical monkey talisman." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "you hand zooknock the monkey remains." } },
                    { widget = { "- some kind of monkey remains." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useBones",
          when = {
            {
              all = {
                { box = { 2690, 9088, 2813, 9149, 0 } },
                {
                  any = {
                    { widget = { "you hand zooknock the monkey talisman." } },
                    { widget = { "- an authentic magical monkey talisman." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "useTalisman",
          when = {
            {
              all = {
                { box = { 2690, 9088, 2813, 9149, 0 } },
              },
            },
          },
        },
        {
          id = "enterDungeonForTalismanRun",
          when = {
            {
              any = {
                { box = { 2687, 2687, 2820, 2737, 0 } },
                { box = { 2713, 2738, 2737, 2743, 0 } },
                { box = { 2718, 2744, 2726, 2765, 0 } },
              },
            },
          },
        },
        {
          id = "talkToLumdoForTalismanRun",
          when = {
            { box = { 2883, 2693, 2941, 2747, 0 } },
          },
        },
        {
          id = "talkToWaydarForTalismanRun",
          when = {
            {
              any = {
                { box = { 2380, 9869, 2406, 9913, 0 } },
                { box = { 2635, 4492, 2662, 4533, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDaeroForTalismanRun",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          id = "leaveToPrepareForTalismanRun",
          when = {
            { box = { 2777, 9185, 2818, 9219, 0 } },
          },
        },
        {
          id = "leaveToPrepareForTalismanRun",
          when = {
            { box = { 2752, 9156, 2806, 9183, 0 } },
          },
        },
        {
          id = "leaveToPrepareForTalismanRun",
          when = {
            {
              any = {
                { box = { 2682, 2766, 2816, 2817, 0 } },
                { box = { 2687, 2738, 2712, 2765, 0 } },
                { box = { 2713, 2744, 2716, 2765, 0 } },
                { box = { 2735, 2730, 2815, 2765, 0 } },
                { box = { 2712, 2765, 2730, 2767, 2 } },
                { box = { 2726, 2751, 2733, 2769, 0 } },
              },
            },
          },
        },
        { id = "goUpToDaeroForTalismanRun", when = {} },
      },
    },
  },
  stepDefs = {
    clickPuzzle = {
      id = "clickPuzzle",
      highlights = {
        { coords = { 2394, 9883, 0 }, kind = "object", name = "BUNKER_CONTROLPANAL" },
      },
      text = "Operate the reinitialisation panel and solve the puzzle.",
    },
    enterDentureBuilding = {
      id = "enterDentureBuilding",
      highlights = {
        { coords = { 2764, 2764, 0 }, kind = "object", name = "MM_BAMBOO_DOOR_SECURE" },
      },
      text = "Head west and enter the large open building via the south door. DO NOT STAND ON THE LIGHT FLOOR IN THE BUILDING.",
    },
    enterDungeonForAmuletRun = {
      id = "enterDungeonForAmuletRun",
      highlights = {
        { coords = { 2763, 2703, 0 }, kind = "object", name = "MM_BAMBOO_LADDER_DUNGEON_ENTRANCE" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
        { id = 4006, name = "Monkey dentures" },
        { id = 4020, name = "M'amulet mould" },
      },
      text = "Enter the dungeon in south Ape Atoll.",
    },
    enterDungeonForTalismanRun = {
      id = "enterDungeonForTalismanRun",
      highlights = {
        { coords = { 2763, 2703, 0 }, kind = "object", name = "MM_BAMBOO_LADDER_DUNGEON_ENTRANCE" },
      },
      requires = {
        { id = 4023, name = "Monkey talisman" },
        { name = "Monkey bones or corpse" },
      },
      text = "Enter the dungeon in south Ape Atoll.",
    },
    enterTemple = {
      id = "enterTemple",
      highlights = {
        { coords = { 2807, 2785, 0 }, kind = "object", name = "MM_TEMPLE_TRAPDOOR" },
        { kind = "object", name = "MM_TEMPLE_TRAPDOOR_OPEN" },
      },
      requires = {
        { id = 4007, name = "Enchanted bar" },
        { id = 4020, name = "M'amulet mould" },
        { id = 1759, name = "Ball of wool" },
      },
      text = "Wait for the gorilla guard to start going away from the prison cell, then sneak out and go to the north side of the prison. Afterwards, head into the temple's basement.",
    },
    enterValley = {
      id = "enterValley",
      highlights = {
        { coords = { 2721, 2750, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "talkToLumdoToReturn" },
        { id = "talkToDaeroTravel" },
      },
      text = "Head west and enter the valley going north WITH PROTECT FROM RANGED ON. Be wary of poison and taking damage.",
    },
    enterValleyForAmuletMake = {
      id = "enterValleyForAmuletMake",
      highlights = {
        { coords = { 2721, 2750, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4007, name = "Enchanted bar" },
        { id = 4020, name = "M'amulet mould" },
        { id = 1759, name = "Ball of wool" },
      },
      substeps = {
        { id = "talkToLumdoToReturn" },
        { id = "talkToDaeroTravel" },
      },
      text = "Head west and enter the valley going north WITH PROTECT FROM RANGED ON. Be wary of poison and taking damage.",
    },
    flyGandius = {
      id = "flyGandius",
      highlights = {
        { coords = { 2464, 3501, 3 }, kind = "npc", name = "PILOT_GRAND_TREE" },
      },
      substeps = {
        { id = "goUpF0ToF1" },
        { id = "goUpF1ToF2" },
        { id = "goUpF2ToF3" },
      },
      text = "Fly with Captain Errdo to Gandius.",
    },
    giveChildBananas = {
      id = "giveChildBananas",
      highlights = {
        { coords = { 2743, 2794, 0 }, kind = "npc", name = "MM_MONKEY_CHILD" },
      },
      requires = {
        { id = 4022, name = "M'speak amulet" },
        { id = 1963, name = "Banana", quantity = 5 },
      },
      text = "Give the monkey child 5 bananas.",
    },
    goDownFromBridge = {
      id = "goDownFromBridge",
      highlights = {
        { coords = { 2729, 2766, 2 }, kind = "object", name = "MM_BAMBOO_LADDER_TOP_WATCHTOWER_EAST" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      text = "Talk to Kruk in the north west of the island.",
    },
    goDownFromDentures = {
      id = "goDownFromDentures",
      dialog = { "Yes, I'm sure." },
      highlights = {
        { coords = { 2769, 2765, 0 }, kind = "object", name = "MM_CRATE_OVER_HOLE" },
      },
      text = "Search the crate in the south east corner and go down into the cavern.",
    },
    goDownToZombie = {
      id = "goDownToZombie",
      highlights = {
        { coords = { 2807, 2785, 0 }, kind = "object", name = "MM_TEMPLE_TRAPDOOR" },
        { kind = "object", name = "MM_TEMPLE_TRAPDOOR_OPEN" },
      },
      requires = {
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
      },
      text = "Enter into the temple's basement to kill a zombie monkey for their bones.",
    },
    goUpF0ToF1 = {
      id = "goUpF0ToF1",
      dialog = { "I've lost my copy of the Royal Seal..." },
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      requires = {
        { id = 4004, name = "Gnome royal seal" },
      },
      text = "Travel to the Shipyard on Karamja.",
    },
    goUpF1ToF2 = {
      id = "goUpF1ToF2",
      dialog = { "Climb Up." },
      highlights = {
        { coords = { 2466, 3495, 1 }, kind = "object", name = "GRAND_TREE_F1_LADDER" },
      },
      requires = {
        { id = 4004, name = "Gnome royal seal" },
      },
      text = "Travel to the Shipyard on Karamja.",
    },
    goUpF2ToF3 = {
      id = "goUpF2ToF3",
      dialog = { "Climb Up." },
      highlights = {
        { coords = { 2466, 3495, 2 }, kind = "object", name = "GRAND_TREE_F2_LADDER" },
      },
      requires = {
        { id = 4004, name = "Gnome royal seal" },
      },
      text = "Travel to the Shipyard on Karamja.",
    },
    goUpToBridge = {
      id = "goUpToBridge",
      highlights = {
        { coords = { 2713, 2766, 0 }, kind = "object", name = "MM_BAMBOO_LADDER_WATCHTOWER_WEST" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      text = "Talk to Kruk in the north west of the island.",
    },
    goUpToDaero = {
      id = "goUpToDaero",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      requires = {
        { id = 4005, name = "Narnode's orders" },
        { name = "Food" },
        { id = 143, name = "Prayer potions" },
        { id = 179, name = "Antipoison" },
        { id = 48227, name = "Stamina potions" },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      text = "Talk to Daero on the 1st floor of the Tree Gnome Stronghold.",
    },
    goUpToDaeroForAmuletMake = {
      id = "goUpToDaeroForAmuletMake",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      requires = {
        { id = 4007, name = "Enchanted bar" },
        { id = 4020, name = "M'amulet mould" },
        { id = 1759, name = "Ball of wool" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      substeps = {
        { id = "talkToDaeroForAmuletMake" },
        { id = "talkToWaydarForAmuletMake" },
        { id = "talkToLumdoForAmuletMake" },
      },
      text = "Get food, antipoison, prayer potions, and return to Ape Atoll.",
    },
    goUpToDaeroForAmuletRun = {
      id = "goUpToDaeroForAmuletRun",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
        { id = 4006, name = "Monkey dentures" },
        { id = 4020, name = "M'amulet mould" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      substeps = {
        { id = "talkToDaeroForAmuletRun" },
        { id = "talkToWaydarForAmuletRun" },
        { id = "talkToLumdoForAmuletRun" },
      },
      text = "Get food, antipoison, energy / stamina / prayer potions, and return to Ape Atoll.",
    },
    goUpToDaeroForTalismanRun = {
      id = "goUpToDaeroForTalismanRun",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      requires = {
        { id = 4023, name = "Monkey talisman" },
        { name = "Monkey bones or corpse" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
      },
      substeps = {
        { id = "talkToDaeroForTalismanRun" },
        { id = "talkToWaydarForTalismanRun" },
        { id = "talkToLumdoForTalismanRun" },
      },
      text = "Get food, antipoison, prayer potions, and return to Ape Atoll.",
    },
    goUpToDaeroForTalkingToAwow = {
      id = "goUpToDaeroForTalkingToAwow",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
        { id = 48227, name = "Stamina potions" },
      },
      substeps = {
        { id = "talkToDaeroForTalkingToAwow" },
        { id = "talkToWaydarForTalkingToAwow" },
        { id = "talkToLumdoForTalkingToAwow" },
      },
      text = "WALK/RUN to Daero to return to Ape Atoll. If you teleport, you'll have to start again.",
    },
    killDemon = {
      id = "killDemon",
      text = "Kill the Jungle Demon. Use Protect from Magic and keep your distance to kill it safely.",
    },
    killGorilla = {
      id = "killGorilla",
      highlights = {
        { coords = { 2801, 2785, 0 }, kind = "npc", name = "MM_RELIGIOUS_GUARD" },
        { kind = "npc", name = "MM_RELIGIOUS_TRAPDOOR_GUARD" },
      },
      requires = {
        { id = 3181, name = "Gorilla bones" },
      },
      text = "Kill a gorilla in the temple for their bones. If they can attack you they will heal on hit, so it's recommended to safespot or flinch one.",
    },
    killNinja = {
      id = "killNinja",
      highlights = {
        { coords = { 2756, 2789, 0 }, kind = "npc", name = "MM_POSTED_ARCHER" },
      },
      requires = {
        { id = 3183, name = "Ninja monkey bones" },
      },
      text = "Kill a monkey archer for their bones.",
    },
    killZombie = {
      id = "killZombie",
      highlights = {
        { coords = { 2808, 9201, 0 }, kind = "npc", name = "MM_TRANSMOGRIFICATION_SMALL_ZOMBIE_MONKEY" },
      },
      requires = {
        { name = "Zombie monkey bones" },
      },
      text = "Kill a zombie monkey for their bones.",
    },
    leaveDungeonWithGreeGree = {
      id = "leaveDungeonWithGreeGree",
      dialog = { "Can you make another monkey talisman?", "Yes" },
      text = "If you want to make a zombie, ninja and gorilla greegree for RFD talk to and give Zooknock the bones/talismans. Once you're done, teleport away for the next step.",
    },
    leavePrison = {
      id = "leavePrison",
      highlights = {
        { coords = { 2779, 2802, 0 }, kind = "tile" },
      },
      text = "Wait for the gorilla guard to start going away from the prison cell, then sneak out and go to the north side of the prison.",
    },
    leaveTempleDungeon = {
      id = "leaveTempleDungeon",
      highlights = {
        { coords = { 2808, 9201, 0 }, kind = "object", name = "MM_CLIMBING_ROPE_BOTTOM_TEMPLE" },
      },
      text = "Climb the rope out. If you plan on doing Recipe for Disaster, also kill a Zombie Monkey for its bones whilst here, and a gorilla upstairs.",
    },
    leaveToPrepareForAmulet = {
      id = "leaveToPrepareForAmulet",
      text = "Teleport out to prepare to make the amulet. You'll want some food, prayer potions, antipoisons, the mould and the enchanted bar.",
    },
    leaveToPrepareForBar = {
      id = "leaveToPrepareForBar",
      text = "Teleport out to prepare for a dangerous portion. You'll want energy/stamina potions, food and prayer potions.",
    },
    leaveToPrepareForTalismanRun = {
      id = "leaveToPrepareForTalismanRun",
      info = {
        "If you want to make talismans for Recipe for Disaster, talk to the monkey child a few more times for 4 talismans, and make sure you have bones of a zombie / ninja / gorilla.",
      },
      requires = {
        { id = 4023, name = "Monkey talisman" },
        { id = 3181, name = "Gorilla bones" },
        { name = "Zombie monkey bones" },
        { id = 3183, name = "Ninja monkey bones" },
        { id = 4023, name = "Monkey talisman", quantity = 4 },
      },
      text = "Teleport out to prepare to make the talisman. You'll want some food, prayer potions, and antipoisons.",
    },
    prepareForBattle = {
      id = "prepareForBattle",
      requires = {
        { id = 4035, name = "10th squad sigil" },
        { id = -1, name = "Combat gear, food and potions", quantity = -1 },
        { name = "Food" },
        { id = 143, name = "Prayer potions" },
      },
      text = "Prepare to fight the Jungle Demon. Once you're ready, equip the 10th squad sigil.",
    },
    searchForDentures = {
      id = "searchForDentures",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2767, 2769, 0 }, kind = "object", name = "MM_DENTURE_CRATE" },
        { coords = { 2767, 2768, 0 }, kind = "tile" },
        { coords = { 2766, 2768, 0 }, kind = "tile" },
        { coords = { 2767, 2767, 0 }, kind = "tile" },
        { coords = { 2766, 2767, 0 }, kind = "tile" },
        { coords = { 2766, 2769, 0 }, kind = "tile" },
        { coords = { 2768, 2769, 0 }, kind = "tile" },
      },
      text = "DO NOT WALK ON THE LIGHT FLOOR. Search the stacked crates for monkey dentures.",
    },
    searchForMould = {
      id = "searchForMould",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2782, 9172, 0 }, kind = "object", name = "MM_MONKEY_AMULET_MOULD_CRATE" },
      },
      text = "Search the crate in the north west of the room for a M'amulet mould.",
    },
    talkToAwow = {
      id = "talkToAwow",
      highlights = {
        { coords = { 2803, 2765, 0 }, kind = "object", name = "MM_THRONE" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      text = "Talk to Awowogei twice.",
    },
    talkToCaranock = {
      id = "talkToCaranock",
      highlights = {
        { coords = { 2955, 3025, 0 }, kind = "npc", name = "MM_CARANOCK" },
      },
      text = "Talk to G.L.O. Caranock in the shipyard.",
    },
    talkToChildFor4Talismans = {
      id = "talkToChildFor4Talismans",
      dialog = { "I've lost that toy you gave me...", "Wow - can I borrow it?", "Ok, I promise!" },
      highlights = {
        { coords = { 2743, 2794, 0 }, kind = "npc", name = "MM_MONKEY_CHILD" },
      },
      info = {
        "Talk to the monkey child until you have 4 talismans. Tell him you lost it, and he will cry until the aunt comes back around (make sure to hide!). Talk to him again for another.",
      },
      requires = {
        { id = 4022, name = "M'speak amulet" },
        { id = 4023, name = "Monkey talisman", quantity = 4 },
      },
      text = "This section will help you get ready for Recipe for Disaster. If you aren't interested in this, tick the box for this section in the sidebar to skip it.",
    },
    talkToChildForTalisman = {
      id = "talkToChildForTalisman",
      highlights = {
        { coords = { 2743, 2794, 0 }, kind = "npc", name = "MM_MONKEY_CHILD" },
      },
      requires = {
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Wait for the aunt to make another round, then talk to the monkey child for the talisman.",
    },
    talkToDaero = {
      id = "talkToDaero",
      dialog = { "Leave...", "Who is it?", "Yes", "Talk about the 10th squad..." },
      highlights = {
        { coords = { 2482, 3486, 1 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      requires = {
        { id = 4005, name = "Narnode's orders" },
        { name = "Food" },
        { id = 143, name = "Prayer potions" },
        { id = 179, name = "Antipoison" },
        { id = 48227, name = "Stamina potions" },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      substeps = {
        { id = "goUpToDaero" },
      },
      text = "Talk to Daero on the 1st floor of the Tree Gnome Stronghold. Make sure to go through all of the Chat Options until you're given a 'Leave...' option.",
    },
    talkToDaeroAfterPuzzle = {
      id = "talkToDaeroAfterPuzzle",
      highlights = {
        { coords = { 2648, 4513, 0 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      text = "Talk to Daero in the hangar again.",
    },
    talkToDaeroForAmuletMake = {
      id = "talkToDaeroForAmuletMake",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2482, 3486, 1 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      requires = {
        { id = 4007, name = "Enchanted bar" },
        { id = 4020, name = "M'amulet mould" },
        { id = 1759, name = "Ball of wool" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      text = "Travel with Daero on the 1st floor of the Tree Gnome Stronghold.",
    },
    talkToDaeroForAmuletRun = {
      id = "talkToDaeroForAmuletRun",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2482, 3486, 1 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
        { id = 4006, name = "Monkey dentures" },
        { id = 4020, name = "M'amulet mould" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
        { id = 14753, name = "Any teleport to leave Ape Atoll" },
      },
      text = "Travel with Daero on the 1st floor of the Tree Gnome Stronghold.",
    },
    talkToDaeroForTalismanRun = {
      id = "talkToDaeroForTalismanRun",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2482, 3486, 1 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      requires = {
        { id = 4023, name = "Monkey talisman" },
        { name = "Monkey bones or corpse" },
        { name = "Food" },
        { id = 179, name = "Antipoison" },
        { id = 143, name = "Prayer potions" },
        { id = 48227, name = "Stamina potions" },
        { id = 3181, name = "Gorilla bones" },
        { name = "Zombie monkey bones" },
        { id = 3183, name = "Ninja monkey bones" },
        { id = 4023, name = "Monkey talisman", quantity = 4 },
      },
      text = "Travel with Daero on the 1st floor of the Tree Gnome Stronghold.",
    },
    talkToDaeroForTalkingToAwow = {
      id = "talkToDaeroForTalkingToAwow",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2482, 3486, 1 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      text = "Travel with Daero on the 1st floor of the Tree Gnome Stronghold.",
    },
    talkToDaeroInHangar = {
      id = "talkToDaeroInHangar",
      highlights = {
        { coords = { 2392, 9889, 0 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      text = "Talk to Daero in the hangar.",
    },
    talkToDaeroTravel = {
      id = "talkToDaeroTravel",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2482, 3486, 1 }, kind = "npc", name = "MM_DAERO_1OP" },
        { kind = "npc", name = "MM_DAERO_2OPS" },
      },
      text = "Talk to Daero on the 1st floor of the Tree Gnome Stronghold.",
    },
    talkToGarkor = {
      id = "talkToGarkor",
      highlights = {
        { coords = { 2807, 2762, 0 }, kind = "npc", name = "MM_GARKOR_AA" },
      },
      text = "Stick to the east edge of the town, and make your way to Garkor to the south east.",
    },
    talkToGarkorForSigil = {
      id = "talkToGarkorForSigil",
      highlights = {
        { coords = { 2807, 2762, 0 }, kind = "npc", name = "MM_GARKOR_AA" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Talk to Garkor.",
    },
    talkToGarkorWithMonkey = {
      id = "talkToGarkorWithMonkey",
      highlights = {
        { coords = { 2807, 2762, 0 }, kind = "npc", name = "MM_GARKOR_AA" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      text = "Talk to Garkor.",
    },
    talkToGuard = {
      id = "talkToGuard",
      highlights = {
        { coords = { 2802, 2758, 0 }, kind = "npc", name = "MM_ELDER_GUARD_2" },
      },
      text = "Talk to a guard outside the building in the south east of Marim. If you already have, open the quest guide to resync.",
    },
    talkToKruk = {
      id = "talkToKruk",
      highlights = {
        { coords = { 2729, 2764, 0 }, kind = "npc", name = "MM_KRUK" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      substeps = {
        { id = "goUpToBridge" },
        { id = "goDownFromBridge" },
      },
      text = "Talk to Kruk in the north west of the island.",
    },
    talkToLumdo = {
      id = "talkToLumdo",
      highlights = {
        { coords = { 2891, 2724, 0 }, kind = "npc", name = "MM_LUMDO_1OP" },
        { kind = "npc", name = "MM_LUMDO_FINAL_BATTLE" },
        { kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      text = "Talk to Lumdo.",
    },
    talkToLumdoForAmuletMake = {
      id = "talkToLumdoForAmuletMake",
      highlights = {
        { coords = { 2891, 2724, 0 }, kind = "npc", name = "MM_LUMDO_1OP" },
        { kind = "npc", name = "MM_LUMDO_FINAL_BATTLE" },
        { kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      text = "Travel with Lumdo.",
    },
    talkToLumdoForAmuletRun = {
      id = "talkToLumdoForAmuletRun",
      highlights = {
        { coords = { 2891, 2724, 0 }, kind = "npc", name = "MM_LUMDO_1OP" },
        { kind = "npc", name = "MM_LUMDO_FINAL_BATTLE" },
        { kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      text = "Travel with Lumdo.",
    },
    talkToLumdoForTalismanRun = {
      id = "talkToLumdoForTalismanRun",
      highlights = {
        { coords = { 2891, 2724, 0 }, kind = "npc", name = "MM_LUMDO_1OP" },
        { kind = "npc", name = "MM_LUMDO_FINAL_BATTLE" },
        { kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      text = "Travel with Lumdo.",
    },
    talkToLumdoForTalkingToAwow = {
      id = "talkToLumdoForTalkingToAwow",
      highlights = {
        { coords = { 2891, 2724, 0 }, kind = "npc", name = "MM_LUMDO_1OP" },
        { kind = "npc", name = "MM_LUMDO_FINAL_BATTLE" },
        { kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      text = "Travel with Lumdo.",
    },
    talkToLumdoToReturn = {
      id = "talkToLumdoToReturn",
      highlights = {
        { coords = { 2891, 2724, 0 }, kind = "npc", name = "MM_LUMDO_1OP" },
        { kind = "npc", name = "MM_LUMDO_FINAL_BATTLE" },
        { kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      text = "Talk to Lumdo again.",
    },
    talkToMinder = {
      id = "talkToMinder",
      highlights = {
        { coords = { 2608, 3278, 0 }, kind = "npc", name = "MM_MONKEY_MINDER" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 48227, name = "Stamina potions" },
      },
      text = "Talk to the Monkey Minder in the Ardougne Zoo whilst wielding the Karamjan monkey greegree.",
    },
    talkToMinderAgain = {
      id = "talkToMinderAgain",
      highlights = {
        { coords = { 2608, 3278, 0 }, kind = "npc", name = "MM_MONKEY_MINDER" },
      },
      text = "UNEQUIP the greegree, then talk to the Monkey Minder again to leave.",
    },
    talkToMonkeyAtZoo = {
      id = "talkToMonkeyAtZoo",
      highlights = {
        { coords = { 2603, 3278, 0 }, kind = "npc", name = "MM_ZOO_MONKEY" },
      },
      text = "Talk to a monkey in the pen.",
    },
    talkToMonkeyChild = {
      id = "talkToMonkeyChild",
      dialog = {
        "Well I'll be a monkey's uncle!",
        "How many bananas did Aunty want?",
        "Ok, I promise!",
        "I've lost that toy you gave me...",
        "Wow - can I borrow it?",
      },
      highlights = {
        { coords = { 2743, 2794, 0 }, kind = "npc", name = "MM_MONKEY_CHILD" },
      },
      info = { "Make sure to avoid the monkey's aunt near him otherwise she'll call the guards on you." },
      requires = {
        { id = 4022, name = "M'speak amulet" },
        { id = 1963, name = "Banana", quantity = 5 },
      },
      substeps = {
        { id = "talkToMonkeyChild2" },
        { id = "talkToMonkeyChild3" },
        { id = "giveChildBananas" },
        { id = "talkToChildForTalisman" },
      },
      text = "Go to the north west of the island and talk to the monkey child there a few times. Eventually you'll give him 5 bananas, and he'll give you a monkey talisman.",
    },
    talkToMonkeyChild2 = {
      id = "talkToMonkeyChild2",
      highlights = {
        { coords = { 2743, 2794, 0 }, kind = "npc", name = "MM_MONKEY_CHILD" },
      },
      requires = {
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Talk to the monkey child again.",
    },
    talkToMonkeyChild3 = {
      id = "talkToMonkeyChild3",
      highlights = {
        { coords = { 2743, 2794, 0 }, kind = "npc", name = "MM_MONKEY_CHILD" },
      },
      requires = {
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Talk to the monkey child again.",
    },
    talkToNarnodeAfterShipyard = {
      id = "talkToNarnodeAfterShipyard",
      highlights = {
        { coords = { 2465, 3496, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      text = "Return to King Narnode Shareen in the Tree Gnome Stronghold.",
    },
    talkToNarnodeToFinish = {
      id = "talkToNarnodeToFinish",
      highlights = {
        { coords = { 2465, 3496, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      text = "Return to King Narnode Shareen in the Tree Gnome Stronghold.",
    },
    talkToWaydarAfterPuzzle = {
      id = "talkToWaydarAfterPuzzle",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2648, 4518, 0 }, kind = "tile" },
      },
      text = "Talk to Waydar.",
    },
    talkToWaydarForAmuletMake = {
      id = "talkToWaydarForAmuletMake",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2648, 4518, 0 }, kind = "tile" },
      },
      text = "Travel with Waydar.",
    },
    talkToWaydarForAmuletRun = {
      id = "talkToWaydarForAmuletRun",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2648, 4518, 0 }, kind = "tile" },
      },
      text = "Travel with Waydar.",
    },
    talkToWaydarForTalismanRun = {
      id = "talkToWaydarForTalismanRun",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2648, 4518, 0 }, kind = "tile" },
      },
      text = "Travel with Waydar.",
    },
    talkToWaydarForTalkingToAwow = {
      id = "talkToWaydarForTalkingToAwow",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2648, 4518, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Karamjan monkey greegree" },
        { id = 4022, name = "M'speak amulet" },
        { id = 132, name = "Monkey" },
      },
      text = "Travel with Waydar.",
    },
    talkToWaydarOnCrash = {
      id = "talkToWaydarOnCrash",
      dialog = { "I cannot convince Lumdo to take us to the island..." },
      highlights = {
        { coords = { 2898, 2726, 0 }, kind = "tile" },
      },
      text = "Talk to Waydar on Crash Island.",
    },
    talkToZooknock = {
      id = "talkToZooknock",
      dialog = { "What do we need for the monkey amulet?", "I'll be back later." },
      highlights = {
        { coords = { 2805, 9143, 0 }, kind = "npc", name = "MM_ZOOKNOCK_AA" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
        { id = 4006, name = "Monkey dentures" },
        { id = 4020, name = "M'amulet mould" },
      },
      text = "Talk to Zooknock in the north east of the dungeon.",
    },
    talkToZooknockForTalisman = {
      id = "talkToZooknockForTalisman",
      dialog = { "What do we need for the monkey talisman?" },
      highlights = {
        { coords = { 2805, 9143, 0 }, kind = "npc", name = "MM_ZOOKNOCK_AA" },
      },
      text = "Talk to Zooknock in the north east of the dungeon for the talisman.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2465, 3496, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      requires = {
        { id = 48227, name = "Stamina potions" },
      },
      text = "Talk to King Narnode Shareen in the Tree Gnome Stronghold.",
    },
    useBar = {
      id = "useBar",
      highlights = {
        { coords = { 2805, 9143, 0 }, kind = "npc", name = "MM_ZOOKNOCK_AA" },
        { id = 2357, kind = "item" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
      },
      text = "Use the gold bar on Zooknock in the north east of the dungeon. If you've already done so, open the quest journal to re-sync your current state.",
    },
    useBarOnFlame = {
      id = "useBarOnFlame",
      highlights = {
        { coords = { 2810, 9209, 0 }, kind = "object", name = "MM_IBAN_FIREWALL_DIAGONAL" },
        { id = 4007, kind = "item" },
      },
      requires = {
        { id = 4007, name = "Enchanted bar" },
      },
      text = "Use the enchanted bar on the wall of flame.",
    },
    useBones = {
      id = "useBones",
      highlights = {
        { coords = { 2805, 9143, 0 }, kind = "npc", name = "MM_ZOOKNOCK_AA" },
      },
      requires = {
        { name = "Monkey bones or corpse" },
      },
      substeps = {
        { id = "talkToZooknockForTalisman" },
      },
      text = "Use the monkey bones on Zooknock in the north east of the dungeon. If you've already done so, open the quest journal to re-sync your current state.",
    },
    useDentures = {
      id = "useDentures",
      highlights = {
        { coords = { 2805, 9143, 0 }, kind = "npc", name = "MM_ZOOKNOCK_AA" },
        { id = 4006, kind = "item" },
      },
      requires = {
        { id = 4006, name = "Monkey dentures" },
      },
      text = "Use the monkey dentures on Zooknock in the north east of the dungeon. If you've already done so, open the quest journal to re-sync your current state.",
    },
    useMould = {
      id = "useMould",
      highlights = {
        { coords = { 2805, 9143, 0 }, kind = "npc", name = "MM_ZOOKNOCK_AA" },
        { id = 4020, kind = "item" },
      },
      requires = {
        { id = 4020, name = "M'amulet mould" },
      },
      text = "Use the m'amulet mould on Zooknock in the north east of the dungeon. If you've already done so, open the quest journal to re-sync your current state.",
    },
    useTalisman = {
      id = "useTalisman",
      highlights = {
        { coords = { 2805, 9143, 0 }, kind = "npc", name = "MM_ZOOKNOCK_AA" },
        { id = 4023, kind = "item" },
      },
      requires = {
        { id = 4023, name = "Monkey talisman" },
      },
      text = "Use the monkey talisman on Zooknock in the north east of the dungeon. If you've already done so, open the quest journal to re-sync your current state.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToWaydarOnCrash",
          when = {
            {
              all = {
                { box = { 2883, 2693, 2941, 2747, 0 } },
                { gte = 2, varbit = "MM_LUMDO" },
              },
            },
          },
        },
        {
          id = "talkToLumdo",
          when = {
            {
              all = {
                { box = { 2883, 2693, 2941, 2747, 0 } },
              },
            },
          },
        },
        {
          id = "talkToWaydarAfterPuzzle",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2380, 9869, 2406, 9913, 0 } },
                    { box = { 2635, 4492, 2662, 4533, 0 } },
                  },
                },
                { gte = 7, varbit = "MM_DAERO" },
              },
            },
          },
        },
        {
          id = "talkToDaeroAfterPuzzle",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2380, 9869, 2406, 9913, 0 } },
                    { box = { 2635, 4492, 2662, 4533, 0 } },
                  },
                },
                { gte = 6, varbit = "MM_DAERO" },
              },
            },
          },
        },
        {
          id = "clickPuzzle",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2380, 9869, 2406, 9913, 0 } },
                    { box = { 2635, 4492, 2662, 4533, 0 } },
                  },
                },
                { gte = 5, varbit = "MM_DAERO" },
              },
            },
          },
        },
        {
          id = "talkToDaeroTravel",
          when = {
            {
              all = {
                { gte = 5, varbit = "MM_DAERO" },
                { box = { 2437, 3474, 2493, 3511, 1 } },
              },
            },
          },
        },
        {
          id = "talkToDaeroInHangar",
          when = {
            {
              any = {
                { box = { 2380, 9869, 2406, 9913, 0 } },
                { box = { 2635, 4492, 2662, 4533, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDaero",
          when = {
            {
              all = {
                { eq = 7, varbit = "MM_NARNODE" },
                { box = { 2437, 3474, 2493, 3511, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToDaero",
          when = {
            { eq = 7, varbit = "MM_NARNODE" },
          },
        },
        {
          id = "talkToNarnodeAfterShipyard",
          when = {
            { eq = 3, varbit = "MM_CARANOCK" },
          },
        },
        {
          id = "flyGandius",
          when = {
            { box = { 2437, 3474, 2493, 3511, 3 } },
          },
        },
        {
          id = "goUpF2ToF3",
          when = {
            { box = { 2437, 3474, 2493, 3511, 2 } },
          },
        },
        {
          id = "goUpF1ToF2",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          id = "goUpF0ToF1",
          when = {
            { box = { 2346, 3336, 2511, 3528, 0 } },
          },
        },
        { id = "talkToCaranock", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "talkToWaydarOnCrash",
          when = {
            {
              all = {
                { box = { 2883, 2693, 2941, 2747, 0 } },
                { gte = 2, varbit = "MM_LUMDO" },
              },
            },
          },
        },
        {
          id = "talkToLumdo",
          when = {
            {
              all = {
                { box = { 2883, 2693, 2941, 2747, 0 } },
              },
            },
          },
        },
        {
          id = "talkToWaydarAfterPuzzle",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2380, 9869, 2406, 9913, 0 } },
                    { box = { 2635, 4492, 2662, 4533, 0 } },
                  },
                },
                { gte = 7, varbit = "MM_DAERO" },
              },
            },
          },
        },
        {
          id = "talkToDaeroAfterPuzzle",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2380, 9869, 2406, 9913, 0 } },
                    { box = { 2635, 4492, 2662, 4533, 0 } },
                  },
                },
                { gte = 6, varbit = "MM_DAERO" },
              },
            },
          },
        },
        {
          id = "clickPuzzle",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2380, 9869, 2406, 9913, 0 } },
                    { box = { 2635, 4492, 2662, 4533, 0 } },
                  },
                },
                { gte = 5, varbit = "MM_DAERO" },
              },
            },
          },
        },
        {
          id = "talkToDaeroTravel",
          when = {
            {
              all = {
                { gte = 5, varbit = "MM_DAERO" },
                { box = { 2437, 3474, 2493, 3511, 1 } },
              },
            },
          },
        },
        {
          id = "talkToDaeroInHangar",
          when = {
            {
              any = {
                { box = { 2380, 9869, 2406, 9913, 0 } },
                { box = { 2635, 4492, 2662, 4533, 0 } },
              },
            },
          },
        },
        {
          id = "talkToDaero",
          when = {
            {
              all = {
                { eq = 7, varbit = "MM_NARNODE" },
                { box = { 2437, 3474, 2493, 3511, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToDaero",
          when = {
            { eq = 7, varbit = "MM_NARNODE" },
          },
        },
        {
          id = "talkToNarnodeAfterShipyard",
          when = {
            { eq = 3, varbit = "MM_CARANOCK" },
          },
        },
        {
          id = "flyGandius",
          when = {
            { box = { 2437, 3474, 2493, 3511, 3 } },
          },
        },
        {
          id = "goUpF2ToF3",
          when = {
            { box = { 2437, 3474, 2493, 3511, 2 } },
          },
        },
        {
          id = "goUpF1ToF2",
          when = {
            { box = { 2437, 3474, 2493, 3511, 1 } },
          },
        },
        {
          id = "goUpF0ToF1",
          when = {
            { box = { 2346, 3336, 2511, 3528, 0 } },
          },
        },
        { id = "talkToCaranock", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "makeKaramjanGreeGree",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                { has = 4023, quantity = 4 },
                { UNSUPPORTED = true },
                { has = 3181 },
                { has = 3183 },
              },
            },
          },
        },
        {
          ["goto"] = "getBones",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                { has = 4022 },
                { has = 4023 },
              },
            },
          },
        },
        {
          ["goto"] = "getTalisman",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                { has = 4022 },
              },
            },
          },
        },
        {
          ["goto"] = "makeAmulet",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                {
                  any = {
                    { has = 4023 },
                    { has = 4022 },
                    { has = 4022 },
                    { has = 4007 },
                    { UNSUPPORTED = true },
                    { has = 4023 },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "makeBar",
          when = {
            {
              all = {
                { gte = 2, varbit = "MM_GARKOR" },
                {
                  any = {
                    { has = 4023 },
                    { has = 4022 },
                    { has = 4022 },
                    { has = 4007 },
                    { UNSUPPORTED = true },
                    { has = 4023 },
                    {
                      all = {
                        { has = 4006 },
                        { has = 4020 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "getAmuletParts", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToGarkorForSigil",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "bringMonkey",
          when = {
            {
              all = {
                { has = 132 },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToMonkeyAtZoo",
          when = {
            {
              any = {
                { box = { 2598, 3274, 2600, 3278, 0 } },
                { box = { 2605, 3277, 2606, 3281, 0 } },
                { box = { 2600, 3276, 2604, 3282, 0 } },
              },
            },
          },
        },
        {
          id = "leaveDungeonWithGreeGree",
          when = {
            { box = { 2690, 9088, 2813, 9149, 0 } },
          },
        },
        { id = "talkToMinder", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "killDemon",
          when = {
            { box = { 2671, 9151, 2749, 9214, 0 } },
          },
        },
        {
          id = "prepareForBattle",
          when = {
            { gte = 6, varbit = "MM_GARKOR" },
          },
        },
        { id = "talkToGarkorForSigil", when = {} },
      },
      trackerValue = 5,
    },
    { id = "talkToNarnodeToFinish", trackerValue = 6 },
    { id = "talkToNarnodeToFinish", trackerValue = 7 },
  },
  spec = "1.0",
}
