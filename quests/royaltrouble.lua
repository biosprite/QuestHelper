return {
  id = "royal_trouble",
  title = "Royal Trouble",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ROYAL_QUESTVARBITS" },
  requirements = {
    quests = {
      { title = "Throne Of Miscellania" },
    },
    skills = {
      { boostable = true, level = 40, skill = "Agility" },
      { boostable = true, level = 40, skill = "Slayer" },
    },
  },
  enemies = {
    { name = "Giant Sea Snake (level 149)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "5000 Agility XP",
      "5000 Slayer XP",
      "5000 Hitpoints XP",
      "20000 x Coins",
      "Increased rewards from Managing Miscellania",
    },
  },
  sections = {
    { steps = { "travelToMisc", "talkToGhrim" }, name = "Starting off" },
    {
      steps = { "talkToPartner", "talkToVargas", "talkToGunnhild", "talkToSigrid", "talkToMatilda" },
      name = "Investigating",
    },
    {
      requirements = {
        { name = "(TODO: coalOrPickaxe — unimplemented step)" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 179, name = "Any antipoison" },
      },
      steps = {
        "getCoalOrPickaxe",
        "talkToVargasAfterSigrid",
        "talkToGhrim2",
        "talkToSailor",
        "talkToVargasAfterSailor",
        "goDownLadderToDungeon",
      },
      name = "Digging deeper",
    },
    {
      requirements = {
        { id = 453, name = "Coal", quantity = 5 },
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 179, name = "Any antipoison" },
      },
      steps = {
        "getCoalOrPickaxe",
        "talkToVargasAfterSigrid",
        "talkToGhrim2",
        "talkToSailor",
        "talkToVargasAfterSailor",
        "goDownLadderToDungeon",
      },
      name = "Digging deeper",
    },
    {
      steps = {
        "talkToDonal",
        "usePropOnCrevice",
        "enterCrevice",
        "takePulley",
        "usePulleyOnScaffold",
        "takePulley2",
        "takeBeam",
        "useBeamOnPulley",
        "takeBeam2",
        "useBeamOnLongPulley",
        "useLongerPulleyOnScaffold",
        "takePulley3",
        "usePulleyOnScaffold2",
        "takeRope",
        "useRopeOnScaffold",
        "takeBeam3",
        "useBeamOnPlatform",
        "pickUpEngine",
        "useEngineOnPlatform",
        "putCoalIntoEngine",
        "takeRope2",
      },
      name = "Repair the lift",
    },
    {
      steps = {
        "useLift",
        "takePlank",
        "enterTunnelFromPlankRoom",
        "attachRope",
        "swingOverRope",
        "searchFire1",
        "plankRock1",
        "searchFire2",
        "searchFire3",
        "searchFire4",
        "searchFire5",
        "readDiary",
        "enterSnakesRoom",
      },
      name = "Investigate the caves",
    },
    {
      steps = {
        "talkToArmod",
        "enterBossRoom",
        "killBoss",
        "pickUpBox",
        "leaveBossRoom",
        "goUpRope",
        "talkToSigridToFinish",
        "talkToVargasToFinish",
      },
      name = "Investigate the caves",
    },
  },
  shared = {
    continueInvestigationForVargas = {
      rules = {
        {
          id = "goDownToDungeonNoScroll",
          when = {
            {
              all = {
                { gte = 60, varbit = "ROYAL_MISC" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 5, varbit = "ROYAL_COALINENGINE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownStairsToDungeon",
          when = {
            {
              all = {
                { eq = 50, varbit = "ROYAL_MISC" },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "goDownLadderToDungeon",
          when = {
            {
              all = {
                { eq = 50, varbit = "ROYAL_MISC" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getCoalOrPickaxe",
          when = {
            {
              all = {
                { eq = 50, varbit = "ROYAL_MISC" },
              },
            },
          },
        },
        {
          id = "talkToVargasAfterSailor",
          when = {
            {
              all = {
                { eq = 40, varbit = "ROYAL_MISC" },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToVargasAfterSailor",
          when = {
            {
              all = {
                { eq = 40, varbit = "ROYAL_MISC" },
              },
            },
          },
        },
        {
          id = "goDownToSailor",
          when = {
            {
              all = {
                { eq = 30, varbit = "ROYAL_MISC" },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "talkToSailor",
          when = {
            {
              all = {
                { eq = 30, varbit = "ROYAL_MISC" },
              },
            },
          },
        },
        {
          id = "talkToGhrim2",
          when = {
            {
              all = {
                { gte = 20, varbit = "ROYAL_MISC" },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToGhrim2",
          when = {
            {
              all = {
                { gte = 20, varbit = "ROYAL_MISC" },
              },
            },
          },
        },
        {
          id = "talkToVargasAfterSigrid",
          when = {
            {
              all = {
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "goBackUpToVargasFromSigrid",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goDownFromSigridToVargas",
          when = {
            {
              all = {
                { box = { 2607, 3864, 2618, 3886, 1 } },
              },
            },
          },
        },
        { id = "getCoalOrPickaxe", when = {} },
      },
    },
    dungeonExplore = {
      rules = {
        {
          id = "killBoss",
          when = {
            { box = { 2608, 10272, 2622, 10290, 0 } },
          },
        },
        {
          id = "enterBossRoom",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2561, 10260, 2607, 10300, 0 } },
                    { box = { 2608, 10244, 2622, 10272, 0 } },
                    { box = { 2591, 10240, 2622, 10276, 0 } },
                  },
                },
                { gte = 110, varbit = "ROYAL_MISC" },
              },
            },
          },
        },
        {
          id = "talkToArmod",
          when = {
            {
              any = {
                { box = { 2561, 10260, 2607, 10300, 0 } },
                { box = { 2608, 10244, 2622, 10272, 0 } },
                { box = { 2591, 10240, 2622, 10276, 0 } },
              },
            },
          },
        },
        {
          id = "enterSnakesRoom",
          when = {
            {
              all = {
                { gte = 5, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                { eq = 1, varbit = "ROYAL_MISC_DIARYCHAPTER1READ" },
                {
                  any = {
                    { box = { 2540, 10242, 2561, 10285, 0 } },
                    { box = { 2562, 10242, 2590, 10260, 0 } },
                    { box = { 2529, 10275, 2539, 10288, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "readDiary",
          when = {
            {
              all = {
                { gte = 5, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                {
                  any = {
                    { box = { 2540, 10242, 2561, 10285, 0 } },
                    { box = { 2562, 10242, 2590, 10260, 0 } },
                    { box = { 2529, 10275, 2539, 10288, 0 } },
                  },
                },
                { has = 7961 },
              },
            },
          },
        },
        {
          id = "searchFire5",
          when = {
            {
              all = {
                { gte = 4, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                {
                  any = {
                    { box = { 2540, 10242, 2561, 10285, 0 } },
                    { box = { 2562, 10242, 2590, 10260, 0 } },
                    { box = { 2529, 10275, 2539, 10288, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchFire4",
          when = {
            {
              all = {
                { eq = 3, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                {
                  any = {
                    { box = { 2540, 10242, 2561, 10285, 0 } },
                    { box = { 2562, 10242, 2590, 10260, 0 } },
                    { box = { 2529, 10275, 2539, 10288, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchFire3",
          when = {
            {
              all = {
                { eq = 2, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                {
                  any = {
                    { box = { 2540, 10242, 2561, 10285, 0 } },
                    { box = { 2562, 10242, 2590, 10260, 0 } },
                    { box = { 2529, 10275, 2539, 10288, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchFire2",
          when = {
            {
              all = {
                { gte = 1, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                {
                  any = {
                    { box = { 2540, 10242, 2561, 10285, 0 } },
                    { box = { 2562, 10242, 2590, 10260, 0 } },
                    { box = { 2529, 10275, 2539, 10288, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "plankRock4",
          when = {
            {
              all = {
                { gte = 1, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                { box = { 2540, 10286, 2542, 10288, 0 } },
              },
            },
          },
        },
        {
          id = "plankRock3",
          when = {
            {
              all = {
                { gte = 1, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                { box = { 2543, 10286, 2545, 10288, 0 } },
              },
            },
          },
        },
        {
          id = "plankRock2",
          when = {
            {
              all = {
                { gte = 1, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                { box = { 2546, 10286, 2548, 10288, 0 } },
              },
            },
          },
        },
        {
          id = "plankRock1",
          when = {
            {
              all = {
                { gte = 1, varbit = "ROYAL_MISC_NUMBEROFCHAPTERS" },
                {
                  any = {
                    { box = { 2540, 10292, 2557, 10301, 0 } },
                    { box = { 2549, 10286, 2557, 10291, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchFire1",
          when = {
            {
              any = {
                { box = { 2540, 10292, 2557, 10301, 0 } },
                { box = { 2549, 10286, 2557, 10291, 0 } },
                { box = { 2540, 10242, 2561, 10285, 0 } },
                { box = { 2562, 10242, 2590, 10260, 0 } },
                { box = { 2529, 10275, 2539, 10288, 0 } },
              },
            },
          },
        },
        {
          id = "swingOverRope",
          when = {
            {
              all = {
                { box = { 2509, 10290, 2540, 10301, 0 } },
                { eq = 1, varbit = "ROYAL_MISC_ROPELOC" },
                { has = 960 },
              },
            },
          },
        },
        {
          id = "attachRope",
          when = {
            {
              all = {
                { box = { 2509, 10290, 2540, 10301, 0 } },
                { has = 954 },
                { has = 960 },
              },
            },
          },
        },
        {
          id = "enterTunnelFromPlankRoom",
          when = {
            {
              all = {
                { box = { 2508, 10282, 2512, 10293, 1 } },
                {
                  any = {
                    { has = 954 },
                    { eq = 1, varbit = "ROYAL_MISC_ROPELOC" },
                  },
                },
                { has = 960 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2514, 10290, 0 }, kind = "object", name = "ROYAL_SMALL_CAVE_EXIT" },
          },
          requires = {
            { id = 960, name = "Plank" },
          },
          text = "Go back through the tunnel to get a plank.",
          when = {
            {
              all = {
                { box = { 2509, 10290, 2540, 10301, 0 } },
                {
                  any = {
                    { has = 954 },
                    { eq = 1, varbit = "ROYAL_MISC_ROPELOC" },
                  },
                },
              },
            },
          },
        },
        {
          id = "takePlank",
          when = {
            {
              all = {
                { box = { 2508, 10282, 2512, 10293, 1 } },
                {
                  any = {
                    { has = 954 },
                    { eq = 1, varbit = "ROYAL_MISC_ROPELOC" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "repairLift",
          when = {
            { box = { 2501, 10282, 2509, 10291, 0 } },
          },
        },
        {
          id = "enterCrevice",
          when = {
            { eq = 1, varbit = "ROYAL_MISC_USEDMININGPROP" },
          },
        },
        {
          id = "usePropOnCrevice",
          when = {
            { gte = 80, varbit = "ROYAL_MISC" },
          },
        },
        { id = "talkToDonal", when = {} },
      },
    },
    finishingOffVargas = {
      rules = {
        {
          id = "goDownFromSigridToFinish",
          when = {
            { box = { 2607, 3864, 2618, 3886, 1 } },
          },
        },
        {
          id = "talkToVargasToFinish",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goUpToVargasToFinish",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
    },
    investigateForSigrid = {
      rules = {
        {
          id = "goDownFromSigridToMatilda",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_MISC_VILLAGERS_ABOUTTHEFTS" },
                { eq = 10, varbit = "ROYAL_ETC" },
                { box = { 2607, 3864, 2618, 3886, 1 } },
              },
            },
          },
        },
        {
          id = "talkToMatilda",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_MISC_VILLAGERS_ABOUTTHEFTS" },
                { eq = 10, varbit = "ROYAL_ETC" },
              },
            },
          },
        },
        {
          id = "talkToSigrid",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_MISC_VILLAGERS_ABOUTTHEFTS" },
                { box = { 2607, 3864, 2618, 3886, 1 } },
              },
            },
          },
        },
        { id = "goUpToSigrid", when = {} },
      },
    },
    repairLift = {
      rules = {
        {
          id = "useLift",
          when = {
            {
              all = {
                { gte = 7, varbit = "ROYAL_LIFTSTAGE" },
                {
                  any = {
                    { has = 954 },
                    { eq = 1, varbit = "ROYAL_MISC_ROPELOC" },
                  },
                },
              },
            },
          },
        },
        {
          id = "takeRope2",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2501, 10282, 2509, 10291, 0 } },
                    { box = { 2508, 10282, 2512, 10293, 1 } },
                    { box = { 2509, 10290, 2540, 10301, 0 } },
                  },
                },
                { gte = 7, varbit = "ROYAL_LIFTSTAGE" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2508, 10287, 0 }, kind = "object", name = "ROYAL_ENGINE_PLATFORM_MULTILOC" },
          },
          requires = {
            { id = 453, name = "Coal" },
          },
          text = "Put 1 more coal into the engine.",
          when = {
            {
              all = {
                { eq = 6, varbit = "ROYAL_LIFTSTAGE" },
                { eq = 4, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2508, 10287, 0 }, kind = "object", name = "ROYAL_ENGINE_PLATFORM_MULTILOC" },
          },
          requires = {
            { id = 453, name = "Coal", quantity = 2 },
          },
          text = "Put 2 more coal into the engine.",
          when = {
            {
              all = {
                { eq = 6, varbit = "ROYAL_LIFTSTAGE" },
                { eq = 3, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2508, 10287, 0 }, kind = "object", name = "ROYAL_ENGINE_PLATFORM_MULTILOC" },
          },
          requires = {
            { id = 453, name = "Coal", quantity = 3 },
          },
          text = "Put 3 more coal into the engine.",
          when = {
            {
              all = {
                { eq = 6, varbit = "ROYAL_LIFTSTAGE" },
                { eq = 2, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2508, 10287, 0 }, kind = "object", name = "ROYAL_ENGINE_PLATFORM_MULTILOC" },
          },
          requires = {
            { id = 453, name = "Coal", quantity = 4 },
          },
          text = "Put 4 more coal into the engine.",
          when = {
            {
              all = {
                { eq = 6, varbit = "ROYAL_LIFTSTAGE" },
                { eq = 1, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2508, 10287, 0 }, kind = "object", name = "ROYAL_ENGINE_PLATFORM_MULTILOC" },
          },
          requires = {
            { id = 453, name = "Coal", quantity = 5 },
          },
          text = "Read the nearby lift manual, then put 5 coal into the engine.",
          when = {
            {
              all = {
                { eq = 6, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7967 },
              },
            },
          },
        },
        {
          id = "useEngineOnPlatform",
          when = {
            {
              all = {
                { eq = 5, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7967 },
                { eq = 5, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          id = "putCoalIntoEngine5",
          when = {
            {
              all = {
                { eq = 5, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7967 },
                { eq = 4, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          id = "putCoalIntoEngine4",
          when = {
            {
              all = {
                { eq = 5, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7967 },
                { eq = 3, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          id = "putCoalIntoEngine3",
          when = {
            {
              all = {
                { eq = 5, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7967 },
                { eq = 2, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          id = "putCoalIntoEngine2",
          when = {
            {
              all = {
                { eq = 5, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7967 },
                { eq = 1, varbit = "ROYAL_COALINENGINE" },
              },
            },
          },
        },
        {
          id = "putCoalIntoEngine",
          when = {
            {
              all = {
                { eq = 5, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7967 },
              },
            },
          },
        },
        {
          id = "pickUpEngine",
          when = {
            {
              all = {
                { eq = 5, varbit = "ROYAL_LIFTSTAGE" },
              },
            },
          },
        },
        {
          id = "useBeamOnPlatform",
          when = {
            {
              all = {
                { eq = 4, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7973 },
              },
            },
          },
        },
        {
          id = "takeBeam3",
          when = {
            {
              all = {
                { eq = 4, varbit = "ROYAL_LIFTSTAGE" },
              },
            },
          },
        },
        {
          id = "useRopeOnScaffold",
          when = {
            {
              all = {
                { eq = 3, varbit = "ROYAL_LIFTSTAGE" },
                { has = 954 },
              },
            },
          },
        },
        {
          id = "takeRope",
          when = {
            {
              all = {
                { eq = 3, varbit = "ROYAL_LIFTSTAGE" },
              },
            },
          },
        },
        {
          id = "usePulleyOnScaffold2",
          when = {
            {
              all = {
                { eq = 2, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7969 },
              },
            },
          },
        },
        {
          id = "takePulley3",
          when = {
            {
              all = {
                { eq = 2, varbit = "ROYAL_LIFTSTAGE" },
              },
            },
          },
        },
        {
          id = "useLongerPulleyOnScaffold",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7971 },
              },
            },
          },
        },
        {
          id = "useBeamOnLongPulley",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7970 },
                { has = 7973 },
              },
            },
          },
        },
        {
          id = "takeBeam2",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7970 },
              },
            },
          },
        },
        {
          id = "useBeamOnPulley",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7969 },
                { has = 7973 },
              },
            },
          },
        },
        {
          id = "takeBeam",
          when = {
            {
              all = {
                { eq = 1, varbit = "ROYAL_LIFTSTAGE" },
                { has = 7969 },
              },
            },
          },
        },
        {
          id = "takePulley2",
          when = {
            { eq = 1, varbit = "ROYAL_LIFTSTAGE" },
          },
        },
        {
          id = "usePulleyOnScaffold",
          when = {
            { has = 7969 },
          },
        },
        { id = "takePulley", when = {} },
      },
    },
    reportBackToSigrid = {
      rules = {
        {
          id = "talkToSigridToFinish",
          when = {
            { box = { 2607, 3864, 2618, 3886, 1 } },
          },
        },
        {
          id = "goUpToSigridToFinish",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        {
          id = "goUpRope",
          when = {
            {
              any = {
                { box = { 2561, 10260, 2607, 10300, 0 } },
                { box = { 2608, 10244, 2622, 10272, 0 } },
                { box = { 2591, 10240, 2622, 10276, 0 } },
              },
            },
          },
        },
        {
          id = "leaveBossRoom",
          when = {
            {
              all = {
                { box = { 2608, 10272, 2622, 10290, 0 } },
                { has = 7959 },
              },
            },
          },
        },
        {
          id = "pickUpBox",
          when = {
            { box = { 2608, 10272, 2622, 10290, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
    },
  },
  stepDefs = {
    attachRope = {
      id = "attachRope",
      highlights = {
        { coords = { 2540, 10299, 0 }, kind = "object", name = "ROYAL_ROPESWING_MULTILOC" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the rock over the water blocking the path.",
    },
    enterBossRoom = {
      id = "enterBossRoom",
      highlights = {
        { coords = { 2617, 10272, 0 }, kind = "object", name = "ROYAL_CAVEWALL_CRACK_SEASNAKE_IN" },
      },
      text = "Prepare to fight the Giant Sea Snake. It will only use ranged attacks if you stand at a distance. It can poison you.",
    },
    enterCrevice = {
      id = "enterCrevice",
      highlights = {
        { coords = { 2505, 10281, 0 }, kind = "object", name = "ROYAL_CAVEWALL_CRACK" },
      },
      text = "Enter the crevice in the north west corner of the dungeon.",
    },
    enterSnakesRoom = {
      id = "enterSnakesRoom",
      highlights = {
        { coords = { 2585, 10260, 0 }, kind = "object", name = "ROYAL_CAVEWALL_CRACK_FREMENNIKS_IN" },
      },
      text = "Enter the crevice at the end of the path.",
    },
    enterTunnelFromPlankRoom = {
      id = "enterTunnelFromPlankRoom",
      highlights = {
        { coords = { 2511, 10287, 1 }, kind = "object", name = "ROYAL_SMALL_CAVE" },
      },
      text = "Enter the tunnel.",
    },
    getCoalOrPickaxe = {
      id = "getCoalOrPickaxe",
      highlights = {
        { coords = { 2612, 3900, 0 }, kind = "object", name = "DWARF_KELDAGRIM_BANKBOOTH" },
      },
      requires = {
        { id = 453, name = "Coal", quantity = 5 },
        { name = "A pickaxe" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 179, name = "Any antipoison" },
      },
      text = "Now is a good point to get your combat gear, antipoisons, and either 5 coal or a pickaxe out.",
    },
    goBackUpToVargasFromSigrid = {
      id = "goBackUpToVargasFromSigrid",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Return to King Vargas in Miscellania castle.",
    },
    goDownFromSigridToFinish = {
      id = "goDownFromSigridToFinish",
      highlights = {
        { coords = { 2614, 3867, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      requires = {
        { name = "Letter" },
      },
      text = "Return to King Vargas to finish the quest.",
    },
    goDownFromSigridToMatilda = {
      id = "goDownFromSigridToMatilda",
      highlights = {
        { coords = { 2614, 3867, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Talk to Matilda in the south of Etceteria Castle.",
    },
    goDownFromSigridToVargas = {
      id = "goDownFromSigridToVargas",
      highlights = {
        { coords = { 2614, 3867, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Go downstairs from Queen Sigrid.",
    },
    goDownFromVargas = {
      id = "goDownFromVargas",
      highlights = {
        { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
      },
      text = "Talk to Gardener Gunnhild outside the castle.",
    },
    goDownLadderToDungeon = {
      id = "goDownLadderToDungeon",
      highlights = {
        { coords = { 2509, 3846, 0 }, kind = "object", name = "ROYAL_LADDER_DOWN" },
      },
      requires = {
        { name = "Scroll" },
      },
      substeps = {
        { id = "goDownStairsToDungeon" },
        { id = "goDownToDungeonNoScroll" },
      },
      text = "Go down the ladder south of Miscellania castle.",
    },
    goDownStairsToDungeon = {
      id = "goDownStairsToDungeon",
      highlights = {
        { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
      },
      requires = {
        { name = "Scroll" },
      },
      text = "Go down the ladder south of Miscellania castle.",
    },
    goDownToDungeonNoScroll = {
      id = "goDownToDungeonNoScroll",
      highlights = {
        { coords = { 2509, 3846, 0 }, kind = "object", name = "ROYAL_LADDER_DOWN" },
      },
      text = "Go down the ladder south of Miscellania castle.",
    },
    goDownToSailor = {
      id = "goDownToSailor",
      highlights = {
        { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
      },
      text = "Talk to the Sailor on the Miscellania docks.",
    },
    goUpRope = {
      id = "goUpRope",
      highlights = {
        { coords = { 2618, 10265, 0 }, kind = "object", name = "ROYAL_LIGHT_EXIT_MULTILOC" },
      },
      text = "Go up the rope that's appeared.",
    },
    goUpToGhrim = {
      id = "goUpToGhrim",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Talk to Advisor Ghrim in Miscellania castle.",
    },
    goUpToGhrim2 = {
      id = "goUpToGhrim2",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Talk to Advisor Ghrim in Miscellania castle.",
    },
    goUpToPartner = {
      id = "goUpToPartner",
      highlights = {
        { coords = { 2506, 3872, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Talk to your betrothed (Princess Astrid or Prince Brand) in Miscellania castle.",
    },
    goUpToSigrid = {
      id = "goUpToSigrid",
      highlights = {
        { coords = { 2614, 3868, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Talk to Queen Sigrid in Etceteria Castle.",
    },
    goUpToSigridToFinish = {
      id = "goUpToSigridToFinish",
      highlights = {
        { coords = { 2614, 3868, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      requires = {
        { id = 7959, name = "Heavy box" },
      },
      text = "Talk to Queen Sigrid in Etceteria Castle.",
    },
    goUpToVargas = {
      id = "goUpToVargas",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Talk to Vargas in Miscellania castle.",
    },
    goUpToVargasAfterSailor = {
      id = "goUpToVargasAfterSailor",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      text = "Return to King Vargas in Miscellania castle.",
    },
    goUpToVargasToFinish = {
      id = "goUpToVargasToFinish",
      highlights = {
        { coords = { 2506, 3849, 0 }, kind = "object", name = "SPIRALSTAIRS_WOODEN" },
      },
      requires = {
        { name = "Letter" },
      },
      text = "Return to King Vargas to finish the quest.",
    },
    killBoss = {
      id = "killBoss",
      highlights = {
        { coords = { 2615, 10280, 0 }, kind = "npc", name = "ROYAL_SEA_SNAKE_MOTHER_SMALLER" },
      },
      text = "Kill the Giant Sea Snake.",
    },
    leaveBossRoom = {
      id = "leaveBossRoom",
      highlights = {
        { coords = { 2617, 10273, 0 }, kind = "object", name = "ROYAL_CAVEWALL_CRACK_SEASNAKE_OUT" },
      },
      text = "Leave the room.",
    },
    pickUpBox = {
      id = "pickUpBox",
      requires = {
        { id = 7959, name = "Heavy box" },
      },
      text = "Pick up the heavy box",
    },
    pickUpEngine = {
      id = "pickUpEngine",
      requires = {
        { id = 7967, name = "Engine" },
      },
      text = "Pick up an Engine",
    },
    plankRock1 = {
      id = "plankRock1",
      highlights = {
        { coords = { 2548, 10288, 0 }, kind = "object", name = "ROYAL_INVISIBLE_PUDDLETRAP" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      substeps = {
        { id = "plankRock2" },
        { id = "plankRock3" },
        { id = "plankRock4" },
      },
      text = "Use a plank on the rocks to cross them.",
    },
    plankRock2 = {
      id = "plankRock2",
      highlights = {
        { coords = { 2545, 10287, 0 }, kind = "object", name = "ROYAL_INVISIBLE_PUDDLETRAP" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Use a plank on the rocks to cross them.",
    },
    plankRock3 = {
      id = "plankRock3",
      highlights = {
        { coords = { 2542, 10287, 0 }, kind = "object", name = "ROYAL_INVISIBLE_PUDDLETRAP" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Use a plank on the rocks to cross them.",
    },
    plankRock4 = {
      id = "plankRock4",
      highlights = {
        { coords = { 2539, 10286, 0 }, kind = "object", name = "ROYAL_INVISIBLE_PUDDLETRAP" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Use a plank on the rocks to cross them.",
    },
    putCoalIntoEngine = {
      id = "putCoalIntoEngine",
      requires = {
        { id = 7967, name = "Engine" },
        { id = 453, name = "Coal", quantity = 5 },
      },
      substeps = {
        { id = "putCoalIntoEngine2" },
        { id = "putCoalIntoEngine3" },
        { id = "putCoalIntoEngine4" },
        { id = "putCoalIntoEngine5" },
      },
      text = "Read the nearby lift manual, then put 5 coal into the engine.",
    },
    putCoalIntoEngine2 = {
      id = "putCoalIntoEngine2",
      requires = {
        { id = 7967, name = "Engine" },
        { id = 453, name = "Coal", quantity = 4 },
      },
      text = "Read the nearby lift manual, then put 4 coal into the engine.",
    },
    putCoalIntoEngine3 = {
      id = "putCoalIntoEngine3",
      requires = {
        { id = 7967, name = "Engine" },
        { id = 453, name = "Coal", quantity = 3 },
      },
      text = "Put 3 more coal into the engine.",
    },
    putCoalIntoEngine4 = {
      id = "putCoalIntoEngine4",
      requires = {
        { id = 7967, name = "Engine" },
        { id = 453, name = "Coal", quantity = 2 },
      },
      text = "Put 2 more coal into the engine.",
    },
    putCoalIntoEngine5 = {
      id = "putCoalIntoEngine5",
      requires = {
        { id = 7967, name = "Engine" },
        { id = 453, name = "Coal" },
      },
      text = "Put 1 more coal into the engine.",
    },
    readDiary = {
      id = "readDiary",
      requires = {
        { id = 7961, name = "Burnt diary" },
      },
      text = "Read the Diary",
    },
    searchFire1 = {
      id = "searchFire1",
      highlights = {
        { coords = { 2555, 10295, 0 }, kind = "object", name = "ROYAL_FIRE_REMAINS1" },
      },
      text = "Search the fire remains.",
    },
    searchFire2 = {
      id = "searchFire2",
      highlights = {
        { coords = { 2534, 10281, 0 }, kind = "object", name = "ROYAL_FIRE_REMAINS2" },
      },
      text = "Search the 2nd fire remains further along the path.",
    },
    searchFire3 = {
      id = "searchFire3",
      highlights = {
        { coords = { 2555, 10279, 0 }, kind = "object", name = "ROYAL_FIRE_REMAINS3" },
      },
      text = "Search the 3rd fire remains further along the path.",
    },
    searchFire4 = {
      id = "searchFire4",
      highlights = {
        { coords = { 2548, 10261, 0 }, kind = "object", name = "ROYAL_FIRE_REMAINS4" },
      },
      text = "Search the 4th fire remains further along the path.",
    },
    searchFire5 = {
      id = "searchFire5",
      highlights = {
        { coords = { 2573, 10246, 0 }, kind = "object", name = "ROYAL_FIRE_REMAINS5" },
      },
      text = "Search the 5th fire remains further along the path.",
    },
    swingOverRope = {
      id = "swingOverRope",
      highlights = {
        { coords = { 2540, 10299, 0 }, kind = "object", name = "ROYAL_ROPESWING_MULTILOC" },
      },
      text = "Swing over the water on the ropeswing.",
    },
    takeBeam = {
      id = "takeBeam",
      highlights = {
        { coords = { 2504, 10284, 0 }, kind = "object", name = "ROYAL_CRATE_PLANKS" },
      },
      text = "Take a Beam.",
    },
    takeBeam2 = {
      id = "takeBeam2",
      highlights = {
        { coords = { 2504, 10284, 0 }, kind = "object", name = "ROYAL_CRATE_PLANKS" },
      },
      text = "Take another Beam.",
    },
    takeBeam3 = {
      id = "takeBeam3",
      highlights = {
        { coords = { 2504, 10284, 0 }, kind = "object", name = "ROYAL_CRATE_PLANKS" },
      },
      text = "Take another Beam.",
    },
    takePlank = {
      id = "takePlank",
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Pick up the plank.",
    },
    takePulley = {
      id = "takePulley",
      highlights = {
        { coords = { 2504, 10285, 0 }, kind = "object", name = "ROYAL_CRATE_PLANKS_PULLEYS" },
      },
      text = "Take a Pulley Beam.",
    },
    takePulley2 = {
      id = "takePulley2",
      highlights = {
        { coords = { 2504, 10285, 0 }, kind = "object", name = "ROYAL_CRATE_PLANKS_PULLEYS" },
      },
      text = "Take a Pulley Beam.",
    },
    takePulley3 = {
      id = "takePulley3",
      highlights = {
        { coords = { 2504, 10285, 0 }, kind = "object", name = "ROYAL_CRATE_PLANKS_PULLEYS" },
      },
      text = "Take a Pulley Beam.",
    },
    takeRope = {
      id = "takeRope",
      highlights = {
        { coords = { 2506, 10289, 0 }, kind = "object", name = "ROYAL_CRATE_ROPE" },
      },
      text = "Take a rope from the crate.",
    },
    takeRope2 = {
      id = "takeRope2",
      highlights = {
        { coords = { 2506, 10289, 0 }, kind = "object", name = "ROYAL_CRATE_ROPE" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Take a rope from the crate in the lift room.",
    },
    talkToArmod = {
      id = "talkToArmod",
      highlights = {
        { coords = { 2572, 10277, 0 }, kind = "npc", name = "ROYAL_FREMENNIK_TEEN3" },
      },
      text = "Talk to Armod.",
    },
    talkToDonal = {
      id = "talkToDonal",
      dialog = { "Of course. Dealing with monsters is what I do best!" },
      highlights = {
        { coords = { 2528, 10257, 0 }, kind = "npc", name = "ROYAL_DWARF_DRUNK" },
      },
      text = "Talk to Donal in the pub in the dungeon.",
    },
    talkToGhrim = {
      id = "talkToGhrim",
      dialog = { "Has anything been happening in the kingdom recently?", "Very well, I'll sort it out.", "Yes." },
      highlights = {
        { coords = { 2499, 3857, 1 }, kind = "npc", name = "MISC_ADVISOR_GHRIM" },
      },
      substeps = {
        { id = "goUpToGhrim" },
      },
      text = "Talk to Advisor Ghrim in Miscellania castle.",
    },
    talkToGhrim2 = {
      id = "talkToGhrim2",
      dialog = { "King Vargas asked me to talk to you." },
      highlights = {
        { coords = { 2499, 3857, 1 }, kind = "npc", name = "MISC_ADVISOR_GHRIM" },
      },
      substeps = {
        { id = "goUpToGhrim2" },
      },
      text = "Talk to Advisor Ghrim in Miscellania castle.",
    },
    talkToGunnhild = {
      id = "talkToGunnhild",
      highlights = {
        { coords = { 2527, 3855, 0 }, kind = "npc", name = "MISC_GARDENER" },
      },
      substeps = {
        { id = "goDownFromVargas" },
      },
      text = "Talk to Gardener Gunnhild outside the castle.",
    },
    talkToMatilda = {
      id = "talkToMatilda",
      highlights = {
        { coords = { 2606, 3869, 0 }, kind = "npc", name = "MISC_ETC_WOMAN_2" },
      },
      substeps = {
        { id = "goDownFromSigridToMatilda" },
      },
      text = "Talk to Matilda in the south of Etceteria Castle.",
    },
    talkToPartner = {
      id = "talkToPartner",
      highlights = {
        { coords = { 2502, 3867, 1 }, kind = "npc", name = "MISC_PRINCESS_ASTRID" },
        { kind = "npc", name = "MISC_PRINCE_BRAND" },
      },
      substeps = {
        { id = "goUpToPartner" },
      },
      text = "Talk to your betrothed (Princess Astrid or Prince Brand) in Miscellania castle.",
    },
    talkToSailor = {
      id = "talkToSailor",
      dialog = { "I'm looking for a sailor..." },
      highlights = {
        { coords = { 2578, 3845, 0 }, kind = "npc", name = "MISC_SAILOR" },
      },
      substeps = {
        { id = "goDownToSailor" },
      },
      text = "Talk to the Sailor on the Miscellania docks.",
    },
    talkToSigrid = {
      id = "talkToSigrid",
      dialog = { "Of course, it's my duty." },
      highlights = {
        { coords = { 2612, 3875, 1 }, kind = "npc", name = "MISC_QUEEN_SIGRID" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 2506, 3849, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE_WOODEN" },
          },
          text = "Talk to Queen Sigrid in Etceteria Castle.",
        },
        { id = "goUpToSigrid" },
      },
      text = "Talk to Queen Sigrid in Etceteria Castle.",
    },
    talkToSigridToFinish = {
      id = "talkToSigridToFinish",
      highlights = {
        { coords = { 2612, 3875, 1 }, kind = "npc", name = "MISC_QUEEN_SIGRID" },
      },
      requires = {
        { id = 7959, name = "Heavy box" },
      },
      substeps = {
        { id = "goUpToSigridToFinish" },
      },
      text = "Talk to Queen Sigrid in Etceteria Castle.",
    },
    talkToVargas = {
      id = "talkToVargas",
      dialog = { "Right away, your Majesty." },
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      substeps = {
        { id = "goUpToVargas" },
      },
      text = "Talk to King Vargas.",
    },
    talkToVargasAfterSailor = {
      id = "talkToVargasAfterSailor",
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      substeps = {
        { id = "goUpToVargasAfterSailor" },
      },
      text = "Return to King Vargas in Miscellania castle to get a scroll.",
    },
    talkToVargasAfterSigrid = {
      id = "talkToVargasAfterSigrid",
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      substeps = {
        { id = "goBackUpToVargasFromSigrid" },
        { id = "goDownFromSigridToVargas" },
      },
      text = "Return to King Vargas in Miscellania castle.",
    },
    talkToVargasToFinish = {
      id = "talkToVargasToFinish",
      highlights = {
        { coords = { 2501, 3860, 1 }, kind = "npc", name = "MISC_KING_VARGAS" },
      },
      requires = {
        { name = "Letter" },
      },
      substeps = {
        { id = "goDownFromSigridToFinish" },
        { id = "goUpToVargasToFinish" },
      },
      text = "Return to King Vargas to finish the quest.",
    },
    travelToMisc = {
      id = "travelToMisc",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2629, 3693, 0 }, kind = "npc", name = "VIKING_SAILOR" },
      },
      text = "Travel to Miscellania. You can take a boat from Rellekka. You can also use Fairy Rings to teleport there with the code CIP If you've unlocked them.",
    },
    useBeamOnLongPulley = {
      id = "useBeamOnLongPulley",
      requires = {
        { id = 7973, name = "Beam" },
        { id = 7970, name = "Long pulley beam" },
      },
      text = "Use a beam on the long pulley beam.",
    },
    useBeamOnPlatform = {
      id = "useBeamOnPlatform",
      highlights = {
        { coords = { 2508, 10288, 0 }, kind = "object", name = "ROYAL_LIFT_PLATFORM_MULTILOC" },
        { id = 7973, kind = "item" },
      },
      requires = {
        { id = 7973, name = "Beam" },
      },
      text = "Use a beam on the platform.",
    },
    useBeamOnPulley = {
      id = "useBeamOnPulley",
      requires = {
        { id = 7973, name = "Beam" },
        { id = 7969, name = "Pulley beam" },
      },
      text = "Use a beam on a pulley beam.",
    },
    useEngineOnPlatform = {
      id = "useEngineOnPlatform",
      highlights = {
        { coords = { 2508, 10287, 0 }, kind = "object", name = "ROYAL_ENGINE_PLATFORM_MULTILOC" },
      },
      requires = {
        { id = 7967, name = "Engine" },
      },
      text = "Use the Engine on the engine platform",
    },
    useLift = {
      id = "useLift",
      highlights = {
        { coords = { 2508, 10288, 0 }, kind = "object", name = "ROYAL_LIFT_PLATFORM_MULTILOC" },
      },
      text = "Take the lift up.",
    },
    useLongerPulleyOnScaffold = {
      id = "useLongerPulleyOnScaffold",
      highlights = {
        { coords = { 2508, 10286, 0 }, kind = "object", name = "ROYAL_SIDE_SCAFFOLD_MULTILOC" },
        { id = 7971, kind = "item" },
      },
      requires = {
        { id = 7971, name = "Longer pulley beam" },
      },
      text = "Use the Longer pulley beam on the Scaffold",
    },
    usePropOnCrevice = {
      id = "usePropOnCrevice",
      highlights = {
        { coords = { 2505, 10281, 0 }, kind = "object", name = "ROYAL_CAVEWALL_CRACK" },
        { id = 7958, kind = "item" },
      },
      requires = {
        { id = 7958, name = "Mining prop" },
      },
      text = "Use the mining prop on the crevice in the north west corner of the dungeon.",
    },
    usePulleyOnScaffold = {
      id = "usePulleyOnScaffold",
      highlights = {
        { coords = { 2508, 10286, 0 }, kind = "object", name = "ROYAL_SIDE_SCAFFOLD_MULTILOC" },
        { id = 7969, kind = "item" },
      },
      requires = {
        { id = 7969, name = "Pulley beam" },
      },
      text = "Use the Pulley Beam on the Broken Scaffold",
    },
    usePulleyOnScaffold2 = {
      id = "usePulleyOnScaffold2",
      highlights = {
        { coords = { 2508, 10286, 0 }, kind = "object", name = "ROYAL_SIDE_SCAFFOLD_MULTILOC" },
        { id = 7969, kind = "item" },
      },
      requires = {
        { id = 7969, name = "Pulley beam" },
      },
      text = "Use the pulley beam on the Scaffold",
    },
    useRopeOnScaffold = {
      id = "useRopeOnScaffold",
      highlights = {
        { coords = { 2508, 10286, 0 }, kind = "object", name = "ROYAL_SIDE_SCAFFOLD_MULTILOC" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use the rope on the broken scaffold",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToGhrim",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goUpToGhrim",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToPartner",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goUpToPartner",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          ["goto"] = "finishingOffVargas",
          when = {
            { eq = 40, varbit = "ROYAL_ETC" },
          },
        },
        {
          ["goto"] = "reportBackToSigrid",
          when = {
            { gte = 120, varbit = "ROYAL_MISC" },
          },
        },
        {
          ["goto"] = "dungeonExplore",
          when = {
            {
              all = {
                { box = { 2494, 10240, 2625, 10304, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "continueInvestigationForVargas",
          when = {
            {
              all = {
                { box = { 2491, 3835, 2627, 3904, 0 } },
                { eq = 1, varbit = "ROYAL_MISC_VILLAGERS_ABOUTTHEFTS" },
                { gte = 1, varbit = "ROYAL_ETC_VILLAGERS_ABOUTTHEFTS" },
              },
            },
          },
        },
        {
          ["goto"] = "investigateForSigrid",
          when = {
            {
              all = {
                { box = { 2491, 3835, 2627, 3904, 0 } },
                { eq = 1, varbit = "ROYAL_MISC_VILLAGERS_ABOUTTHEFTS" },
              },
            },
          },
        },
        {
          id = "goDownFromVargas",
          when = {
            {
              all = {
                { eq = 10, varbit = "ROYAL_MISC" },
                { box = { 2497, 3845, 2511, 3875, 1 } },
              },
            },
          },
        },
        {
          id = "talkToGunnhild",
          when = {
            {
              all = {
                { eq = 10, varbit = "ROYAL_MISC" },
                { box = { 2491, 3835, 2627, 3904, 0 } },
              },
            },
          },
        },
        {
          id = "talkToVargas",
          when = {
            { box = { 2497, 3845, 2511, 3875, 1 } },
          },
        },
        {
          id = "goUpToVargas",
          when = {
            { box = { 2491, 3835, 2627, 3904, 0 } },
          },
        },
        { id = "travelToMisc", when = {} },
      },
      trackerValue = 20,
    },
  },
  spec = "1.0",
}
