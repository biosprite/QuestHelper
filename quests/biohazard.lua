return {
  id = "biohazard",
  title = "Biohazard",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "BIOHAZARD" },
  requirements = {
    quests = {
      { title = "Plague City" },
    },
  },
  itemsRequired = {
    { id = 1506, name = "Gas mask" },
  },
  recommended = {
    items = {
      { id = 14768, name = "Teleport to Ardougne", quantity = 3 },
      { name = "Teleport to Rimmington" },
      { id = 14753, name = "Teleport to Varrock" },
      { id = 995, name = "Coins", quantity = 30 },
    },
  },
  enemies = {
    { name = "Mourner (level 13)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "3 Quest Points", "1250 Thieving XP", "Full West Ardougne Access", "Combat Training Camp Access" },
  },
  sections = {
    {
      requirements = {
        { id = 1506, name = "Gas mask" },
      },
      steps = { "talkToElena" },
      name = "Start the quest",
    },
    {
      steps = {
        "talkToJerico",
        "getBirdFeed",
        "getPigeonCage",
        "investigateWatchtower",
        "clickPigeonCage",
        "talkToOmartToEnterWestArdougne",
      },
      name = "Getting back into West Ardougne",
    },
    {
      steps = {
        "enterBackyardOfHeadquarters",
        "pickupRottenApple",
        "useRottenAppleOnCauldron",
        "searchSarahsCupboard",
        "enterMournerHeadquarters",
        "goUpstairsInMournerBuilding",
        "searchCrateForDistillator",
        "talkToElenaWithDistillator",
      },
      name = "Getting the Distillator",
    },
    {
      requirements = {
        { id = 418, name = "Plague sample" },
        { id = 416, name = "Liquid honey" },
        { id = 415, name = "Ethenea" },
        { id = 417, name = "Sulphuric broline" },
        { id = 419, name = "Touch paper" },
      },
      steps = {
        "talkToTheChemist",
        "giveHopsBroline",
        "giveChancyHoney",
        "giveVinciEthenea",
        "goToVarrock",
        "talkToAsyff",
        "talkToGuidor",
      },
      name = "Testing the plague sample",
    },
    { steps = { "returnToElenaAfterSampling", "informTheKing" }, name = "Revealing the truth" },
  },
  shared = {
    giveChemicals = {
      rules = {
        {
          id = "giveHopsBroline",
          when = {
            { has = 417 },
          },
        },
        {
          id = "giveChancyHoney",
          when = {
            { has = 416 },
          },
        },
        {
          id = "giveVinciEthenea",
          when = {
            { has = 415 },
          },
        },
        { id = "giveHopsBroline", when = {} },
      },
    },
  },
  stepDefs = {
    chancyVarrock = {
      id = "chancyVarrock",
      highlights = {
        { coords = { 3270, 3390, 0 }, kind = "npc", name = "GAMBLER2" },
      },
      text = "Talk to Chancy for the Liquid honey.",
    },
    clickPigeonCage = {
      id = "clickPigeonCage",
      highlights = {
        { coords = { 2562, 3300, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Pigeon cage" },
      },
      text = "Open the Pigeon cage next to the watchtower.",
    },
    enterBackyardOfHeadquarters = {
      id = "enterBackyardOfHeadquarters",
      highlights = {
        { coords = { 2541, 3331, 0 }, kind = "object", name = "MOURNERSTEWFENCE" },
      },
      text = "Squeeze through the fence to enter the Mourner's Headquarters yard in the north east of West Ardougne.",
    },
    enterMournerHeadquarters = {
      id = "enterMournerHeadquarters",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { name = "Medical gown" },
      },
      text = "Enter the Mourners' Headquarters whilst wearing the medical gown.",
    },
    exitBackyardOfHeadquarters = {
      id = "exitBackyardOfHeadquarters",
      highlights = {
        { coords = { 2541, 3331, 0 }, kind = "object", name = "MOURNERSTEWFENCE" },
      },
      text = "Search the cupboard in Sarah's house south-west of the West Ardougne church for a disguise.",
    },
    getBirdFeed = {
      id = "getBirdFeed",
      highlights = {
        { coords = { 2612, 3326, 0 }, kind = "object", name = "JERICOSCUPBOARDSHUT" },
        { kind = "object", name = "JERICOSCUPBOARDOPEN" },
      },
      text = "Get bird feed from the cupboard in Jerico's house.",
    },
    getPigeonCage = {
      id = "getPigeonCage",
      highlights = {
        { coords = { 2618, 3325, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Pigeon cage" },
      },
      text = "Get a pigeon cage from behind Jerico's house.",
    },
    giveChancyHoney = {
      id = "giveChancyHoney",
      dialog = { "You give him the vial of liquid honey..." },
      highlights = {
        { coords = { 2930, 3220, 0 }, kind = "npc", name = "GAMBLER1" },
      },
      requires = {
        { id = 416, name = "Liquid honey" },
      },
      text = "Give Chancy the Liquid honey.",
    },
    giveHopsBroline = {
      id = "giveHopsBroline",
      dialog = { "You give him the vial of sulphuric broline..." },
      highlights = {
        { coords = { 2930, 3220, 0 }, kind = "npc", name = "DRUNK1" },
      },
      requires = {
        { id = 417, name = "Sulphuric broline" },
      },
      text = "Give Hops the Sulphuric Broline.",
    },
    giveVinciEthenea = {
      id = "giveVinciEthenea",
      dialog = { "You give him the vial of ethenea..." },
      highlights = {
        { coords = { 2930, 3220, 0 }, kind = "npc", name = "ARTIST1" },
      },
      requires = {
        { id = 415, name = "Ethenea" },
      },
      text = "Give Da Vinci the Ethenea.",
    },
    goBackDownstairsInMournersHeadquarters = {
      id = "goBackDownstairsInMournersHeadquarters",
      highlights = {
        { coords = { 2543, 3325, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      requires = {
        { id = 420, name = "Distillator" },
      },
      text = "Return to Elena. Go back downstairs or teleport out.",
    },
    goToVarrock = {
      id = "goToVarrock",
      highlights = {
        { coords = { 3270, 3390, 0 }, kind = "tile" },
      },
      requires = {
        { id = 418, name = "Plague sample" },
        { id = 419, name = "Touch paper" },
      },
      substeps = {
        { id = "vinciVarrock" },
        { id = "hopsVarrock" },
        { id = "chancyVarrock" },
      },
      text = "Go speak to Hops, Da Vinci and Chancy in the pub in the south east of Varrock. If you lost any of the chemicals, return to Elena to get more.",
    },
    goUpstairsInMournerBuilding = {
      id = "goUpstairsInMournerBuilding",
      highlights = {
        { coords = { 2543, 3325, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      substeps = {
        { id = "killMourner" },
      },
      text = "Go upstairs and kill the mourner.",
    },
    hopsVarrock = {
      id = "hopsVarrock",
      highlights = {
        { coords = { 3270, 3390, 0 }, kind = "npc", name = "DRUNK2" },
      },
      text = "Talk to Hops for the Sulphuric Broline.",
    },
    informTheKing = {
      id = "informTheKing",
      highlights = {
        { coords = { 2578, 3293, 1 }, kind = "npc", name = "KINGLATHAS" },
      },
      substeps = {
        { id = "informTheKingGoUpstairs" },
      },
      text = "Tell King Lathas that the Plague is a hoax.",
    },
    informTheKingGoUpstairs = {
      id = "informTheKingGoUpstairs",
      highlights = {
        { coords = { 2572, 3296, 0 }, kind = "object", name = "STAIRS" },
      },
      text = "Tell King Lathas that the Plague is a hoax.",
    },
    investigateWatchtower = {
      id = "investigateWatchtower",
      highlights = {
        { coords = { 2562, 3301, 0 }, kind = "object", name = "BIOWATCHTOWER_OP" },
      },
      requires = {
        { id = 422, name = "Bird feed" },
        { name = "Pigeon cage" },
      },
      text = "Investigate the watchtower near the entrance to West Ardougne.",
    },
    killMourner = {
      id = "killMourner",
      highlights = {
        { coords = { 2549, 3325, 1 }, kind = "npc", name = "MOURNERSTEW2" },
      },
      text = "Kill the mourner here for a key to the caged area.",
    },
    pickupRottenApple = {
      id = "pickupRottenApple",
      highlights = {
        { coords = { 2544, 3331, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1984, name = "Rotten apple" },
      },
      text = "Pick up the rotten apple in the yard.",
    },
    returnToElenaAfterSampling = {
      id = "returnToElenaAfterSampling",
      highlights = {
        { coords = { 2592, 3336, 0 }, kind = "npc", name = "ELENA2_VIS" },
      },
      text = "Return to Elena and inform her that the plague is a hoax.",
    },
    searchCrateForDistillator = {
      id = "searchCrateForDistillator",
      highlights = {
        { coords = { 2554, 3327, 1 }, kind = "object", name = "MOURNERCRATEUP" },
      },
      text = "Search the crate in the caged area for Elena's Distillator.",
    },
    searchSarahsCupboard = {
      id = "searchSarahsCupboard",
      highlights = {
        { coords = { 2518, 3276, 0 }, kind = "object", name = "BIONURSESCUPBOARDSHUT" },
        { kind = "object", name = "BIONURSESCUPBOARDOPEN" },
      },
      substeps = {
        { id = "exitBackyardOfHeadquarters" },
      },
      text = "Search the cupboard in Sarah's house south-west of the West Ardougne church for a disguise.",
    },
    talkToAsyff = {
      id = "talkToAsyff",
      dialog = { "Do you have a spare Priest Gown?" },
      highlights = {
        { coords = { 3277, 3397, 0 }, kind = "npc", name = "TAILORP" },
      },
      substeps = {
        { id = "talkToAsyffBuy" },
      },
      text = "Talk to Asyff to get a free priest gown. You can only get the free set once.",
    },
    talkToAsyffBuy = {
      id = "talkToAsyffBuy",
      dialog = { "Okay, let's see what you've got then." },
      highlights = {
        { coords = { 3277, 3397, 0 }, kind = "npc", name = "TAILORP" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 12 },
      },
      text = "Talk to Asyff and buy a priest gown set.",
    },
    talkToElena = {
      id = "talkToElena",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2592, 3336, 0 }, kind = "npc", name = "ELENA2_VIS" },
      },
      text = "Talk to Elena in her house west of the northern Ardougne bank.",
    },
    talkToElenaWithDistillator = {
      id = "talkToElenaWithDistillator",
      highlights = {
        { coords = { 2592, 3336, 0 }, kind = "npc", name = "ELENA2_VIS" },
      },
      requires = {
        { id = 420, name = "Distillator" },
      },
      substeps = {
        { id = "goBackDownstairsInMournersHeadquarters" },
        { id = "talkToKilron" },
      },
      text = "Return to Elena.",
    },
    talkToGuidor = {
      id = "talkToGuidor",
      dialog = { "I've come to ask your assistance in stopping a plague." },
      highlights = {
        { coords = { 3284, 3382, 0 }, kind = "npc", name = "GUIDOR" },
      },
      requires = {
        { id = 428, name = "Priest gown (bottom)" },
        { id = 426, name = "Priest gown (top)" },
        { id = 418, name = "Plague sample" },
        { id = 417, name = "Sulphuric broline" },
        { id = 416, name = "Liquid honey" },
        { id = 415, name = "Ethenea" },
        { id = 419, name = "Touch paper" },
      },
      text = "Talk to Guidor in his house to the south.",
    },
    talkToJerico = {
      id = "talkToJerico",
      highlights = {
        { coords = { 2612, 3324, 0 }, kind = "npc", name = "JERICO" },
      },
      text = "Talk to Jerico in his house south of the northern Ardougne bank",
    },
    talkToKilron = {
      id = "talkToKilron",
      dialog = { "Yes I do." },
      highlights = {
        { coords = { 2556, 3266, 0 }, kind = "npc", name = "KILRON" },
      },
      requires = {
        { id = 420, name = "Distillator" },
      },
      text = "Return to Elena. Talk to Kilron south-east of the West Ardougne church to return back to East Ardougne.",
    },
    talkToOmartToEnterWestArdougne = {
      id = "talkToOmartToEnterWestArdougne",
      dialog = { "Okay, lets do it.", "Okay, let's do it." },
      highlights = {
        { coords = { 2559, 3266, 0 }, kind = "npc", name = "OMART" },
      },
      requires = {
        { id = 1506, name = "Gas mask" },
      },
      text = "Talk to Omart, south of the watchtower, to enter West Ardougne.",
    },
    talkToTheChemist = {
      id = "talkToTheChemist",
      dialog = { "Your quest." },
      highlights = {
        { coords = { 2933, 3210, 0 }, kind = "npc", name = "CHEMIST" },
      },
      requires = {
        { id = 418, name = "Plague sample" },
        { id = 416, name = "Liquid honey" },
        { id = 417, name = "Sulphuric broline" },
        { id = 415, name = "Ethenea" },
      },
      text = "Take the Plague Sample to the Chemist in Rimmington. You can take a boat from Ardougne Dock to Rimmington for 30gp.",
    },
    useRottenAppleOnCauldron = {
      id = "useRottenAppleOnCauldron",
      highlights = {
        { coords = { 2543, 3332, 0 }, kind = "object", name = "MOURNERCAULDRON" },
        { id = 1984, kind = "item" },
      },
      requires = {
        { id = 1984, name = "Rotten apple" },
      },
      text = "Use the rotten apple on the cauldron.",
    },
    vinciVarrock = {
      id = "vinciVarrock",
      highlights = {
        { coords = { 3270, 3390, 0 }, kind = "npc", name = "ARTIST2" },
      },
      text = "Talk to Da Vinci for the Ethenea.",
    },
  },
  steps = {
    { id = "talkToElena", trackerValue = 0 },
    { id = "talkToJerico", trackerValue = 1 },
    {
      rules = {
        {
          id = "getBirdFeed",
          when = {
            {
              ["not"] = { has = 422 },
            },
          },
        },
        {
          id = "getPigeonCage",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { id = "investigateWatchtower", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "clickPigeonCage",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getPigeonCage", when = {} },
      },
      trackerValue = 3,
    },
    { id = "talkToOmartToEnterWestArdougne", trackerValue = 4 },
    {
      rules = {
        {
          id = "useRottenAppleOnCauldron",
          when = {
            {
              all = {
                { box = { 2542, 3328, 2555, 3333, 0 } },
                { has = 1984 },
              },
            },
          },
        },
        {
          id = "pickupRottenApple",
          when = {
            { box = { 2542, 3328, 2555, 3333, 0 } },
          },
        },
        {
          id = "enterBackyardOfHeadquarters",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        { id = "talkToOmartToEnterWestArdougne", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "exitBackyardOfHeadquarters",
          when = {
            { box = { 2542, 3328, 2555, 3333, 0 } },
          },
        },
        {
          id = "searchCrateForDistillator",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2542, 3321, 2555, 3327, 1 } },
              },
            },
          },
        },
        {
          id = "killMourner",
          when = {
            { box = { 2542, 3321, 2555, 3327, 1 } },
          },
        },
        {
          id = "goUpstairsInMournerBuilding",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        {
          id = "enterMournerHeadquarters",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchSarahsCupboard",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        { id = "talkToOmartToEnterWestArdougne", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "goBackDownstairsInMournersHeadquarters",
          when = {
            {
              all = {
                { box = { 2542, 3321, 2555, 3327, 1 } },
                { has = 420 },
              },
            },
          },
        },
        {
          id = "talkToKilron",
          when = {
            {
              all = {
                { has = 420 },
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToElenaWithDistillator",
          when = {
            { has = 420 },
          },
        },
        {
          id = "searchCrateForDistillator",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2542, 3321, 2555, 3327, 1 } },
              },
            },
          },
        },
        {
          id = "killMourner",
          when = {
            { box = { 2542, 3321, 2555, 3327, 1 } },
          },
        },
        {
          id = "goUpstairsInMournerBuilding",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        {
          id = "enterMournerHeadquarters",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchSarahsCupboard",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        { id = "talkToOmartToEnterWestArdougne", when = {} },
      },
      trackerValue = 7,
    },
    { id = "talkToTheChemist", trackerValue = 10 },
    {
      rules = {
        {
          id = "talkToGuidor",
          when = {
            {
              all = {
                { box = { 3265, 3376, 3287, 3407, 0 } },
                { has = 416 },
                { has = 415 },
                { has = 417 },
                { has = 428 },
                { has = 426 },
              },
            },
          },
        },
        {
          id = "talkToAsyff",
          when = {
            {
              all = {
                { box = { 3265, 3376, 3287, 3407, 0 } },
                { has = 416 },
                { has = 415 },
                { has = 417 },
                { eq = 0, varbit = "BIOHAZARD_FREE_CLOTHES" },
              },
            },
          },
        },
        {
          id = "talkToAsyffBuy",
          when = {
            {
              all = {
                { box = { 3265, 3376, 3287, 3407, 0 } },
                { has = 416 },
                { has = 415 },
                { has = 417 },
              },
            },
          },
        },
        {
          id = "hopsVarrock",
          when = {
            {
              all = {
                { box = { 3265, 3376, 3287, 3407, 0 } },
                { has = 416 },
                { has = 415 },
              },
            },
          },
        },
        {
          id = "vinciVarrock",
          when = {
            {
              all = {
                { box = { 3265, 3376, 3287, 3407, 0 } },
                { has = 416 },
              },
            },
          },
        },
        {
          id = "chancyVarrock",
          when = {
            { box = { 3265, 3376, 3287, 3407, 0 } },
          },
        },
        {
          ["goto"] = "giveChemicals",
          when = {
            {
              any = {
                { has = 415 },
                { has = 416 },
                { has = 417 },
              },
            },
          },
        },
        { id = "goToVarrock", when = {} },
      },
      trackerValue = 12,
    },
    { id = "returnToElenaAfterSampling", trackerValue = 14 },
    {
      rules = {
        {
          id = "informTheKing",
          when = {
            { box = { 2570, 3283, 2590, 3310, 1 } },
          },
        },
        { id = "informTheKingGoUpstairs", when = {} },
      },
      trackerValue = 15,
    },
  },
  spec = "1.0",
}
