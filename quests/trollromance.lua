return {
  id = "troll_romance",
  title = "Troll Romance",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TROLL_LOVE" },
  requirements = {
    quests = {
      { title = "Troll Stronghold" },
    },
    skills = {
      { level = 28, skill = "Agility" },
    },
  },
  itemsRequired = {
    { id = 2351, name = "Iron bar" },
    { id = 1517, name = "Maple/yew logs" },
    { id = 954, name = "Rope" },
    { id = 1887, name = "Cake tin" },
    { id = 1939, name = "Swamp tar" },
    { id = 30, name = "Bucket of wax" },
    { id = -1, name = "Combat gear, food, and potions", quantity = -1 },
    { id = 18788, name = "Climbing boots" },
  },
  recommended = {
    items = {
      { id = 3867, name = "Games necklace" },
    },
  },
  enemies = {
    {
      name = "Arrg (level 113) can be safe spotted. Please check the wiki for instructions to setup a safe spot.",
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "8000 Agility XP",
      "4000 Strength XP",
      "1 x Diamond",
      "2 x Rubies",
      "4 x Emeralds",
      "1 x A Sled",
      "Sledding route from Trollweiss Mountain.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 18788, name = "Climbing boots" },
      },
      steps = { "talkToUg", "talkToAga" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 1517, name = "Maple/yew logs" },
        { id = 2351, name = "Iron bar" },
        { id = 954, name = "Rope" },
        { id = 1939, name = "Swamp tar" },
        { id = 30, name = "Bucket of wax" },
        { id = 1887, name = "Cake tin" },
      },
      steps = { "talkToTenzing", "talkToDunstan", "talkToDunstanAgain", "useTarOnWax", "useWaxOnSled" },
      name = "Make a sled",
    },
    {
      requirements = {
        { id = 4083, name = "Sled" },
      },
      steps = { "enterTrollCave", "leaveTrollCave", "equipSled", "sledSouth", "pickFlowers" },
      name = "Get flowers",
    },
    {
      requirements = {
        { id = 4086, name = "Trollweiss" },
        { id = -1, name = "Combat gear, food, and potions", quantity = -1 },
      },
      steps = { "talkToUgWithFlowers", "challengeArrg", "killArrg", "returnToUg" },
      name = "Fighting for Aga",
    },
  },
  stepDefs = {
    challengeArrg = {
      id = "challengeArrg",
      dialog = { "I am here to kill you!" },
      highlights = {
        { coords = { 2829, 10095, 1 }, kind = "npc", name = "TROLLROMANCE_ARRG" },
      },
      requires = {
        { id = -1, name = "Combat gear, food, and potions", quantity = -1 },
      },
      substeps = {
        { id = "enterStrongholdForFight" },
        { id = "goUpToUgForFight" },
        { id = "goDownToUgForFight" },
      },
      text = "Challenge Arrg to a fight. Please check the wiki for instructions to setup a safe spot.",
    },
    enterStronghold = {
      id = "enterStronghold",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      text = "Enter the Troll Stronghold.",
    },
    enterStrongholdAgain = {
      id = "enterStrongholdAgain",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      requires = {
        { id = 4086, name = "Trollweiss" },
        { id = -1, name = "Combat gear, food, and potions", quantity = -1 },
      },
      text = "Return to Ug with the trollweiss flowers.",
    },
    enterStrongholdForEnd = {
      id = "enterStrongholdForEnd",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      text = "Return to Ug to finish.",
    },
    enterStrongholdForFight = {
      id = "enterStrongholdForFight",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      requires = {
        { id = -1, name = "Combat gear, food, and potions", quantity = -1 },
      },
      text = "Challenge Arrg to a fight. Please check the wiki for instructions to setup a safe spot.",
    },
    enterTrollCave = {
      id = "enterTrollCave",
      highlights = {
        { coords = { 2821, 3744, 0 }, kind = "object", name = "TROLLROMANCE_CAVEENTRANCE" },
      },
      requires = {
        { id = 4083, name = "Sled" },
      },
      text = "Enter the cave north of Trollheim. There are high leveled ice trolls in here, so Protect from Melee and be careful!",
    },
    equipSled = {
      id = "equipSled",
      requires = {
        { id = 4083, name = "Sled" },
      },
      text = "Equip the sled.",
    },
    goDownToUg = {
      id = "goDownToUg",
      highlights = {
        { coords = { 2844, 10109, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Climb down the north staircase.",
    },
    goDownToUgAgain = {
      id = "goDownToUgAgain",
      highlights = {
        { coords = { 2844, 10109, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Return to Ug with the trollweiss flowers.",
    },
    goDownToUgForEnd = {
      id = "goDownToUgForEnd",
      highlights = {
        { coords = { 2844, 10109, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Return to Ug to finish.",
    },
    goDownToUgForFight = {
      id = "goDownToUgForFight",
      highlights = {
        { coords = { 2844, 10109, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      requires = {
        { id = -1, name = "Combat gear, food, and potions", quantity = -1 },
      },
      text = "Challenge Arrg to a fight. Please check the wiki for instructions to setup a safe spot.",
    },
    goUpToUg = {
      id = "goUpToUg",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Go up the stairs from the prison.",
    },
    goUpToUgAgain = {
      id = "goUpToUgAgain",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Return to Ug with the trollweiss flowers.",
    },
    goUpToUgForEnd = {
      id = "goUpToUgForEnd",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Return to Ug to finish.",
    },
    goUpToUgForFight = {
      id = "goUpToUgForFight",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      requires = {
        { id = -1, name = "Combat gear, food, and potions", quantity = -1 },
      },
      text = "Challenge Arrg to a fight. Please check the wiki for instructions to setup a safe spot.",
    },
    killArrg = {
      id = "killArrg",
      highlights = {
        { kind = "npc", name = "TROLLROMANCE_ARRG_ATTACKABLE" },
      },
      text = "Kill Arrg.",
    },
    leaveTrollCave = {
      id = "leaveTrollCave",
      highlights = {
        { coords = { 2772, 10233, 0 }, kind = "object", name = "TROLLROMANCE_SNOW_CAVEWALL_CREVIS" },
      },
      text = "Leave the cave via the north crevice.",
    },
    pickFlowers = {
      id = "pickFlowers",
      highlights = {
        { coords = { 2781, 3783, 0 }, kind = "object", name = "TROLLROMANCE_RAREFLOWERS" },
      },
      text = "Pick a rare flower.",
    },
    returnToUg = {
      id = "returnToUg",
      highlights = {
        { coords = { 2827, 10064, 1 }, kind = "npc", name = "TROLLROMANCE_UG" },
      },
      substeps = {
        { id = "goDownToUgForEnd" },
        { id = "goUpToUgForEnd" },
        { id = "enterStrongholdForEnd" },
      },
      text = "Talk to Ug in the south west room to finish the quest.",
    },
    sledSouth = {
      id = "sledSouth",
      highlights = {
        { coords = { 2773, 3835, 0 }, kind = "object", name = "TROLLROMANCE_PISTE_WALK_BARRIER_DOWN" },
      },
      requires = {
        { id = 4083, name = "Sled" },
      },
      text = "Sled to the south.",
    },
    talkToAga = {
      id = "talkToAga",
      dialog = { "So... how's your... um... love life?" },
      highlights = {
        { coords = { 2828, 10104, 1 }, kind = "npc", name = "TROLLROMANCE_AGA" },
      },
      text = "Talk to Aga north of Ug.",
    },
    talkToDunstan = {
      id = "talkToDunstan",
      dialog = { "Talk about a quest.", "I need a sled!!", "No." },
      highlights = {
        { coords = { 2919, 3574, 0 }, kind = "npc", name = "DEATH_SMITHY" },
      },
      requires = {
        { id = 2351, name = "Iron bar" },
        { id = 1517, name = "Maple/yew logs" },
        { id = 954, name = "Rope" },
      },
      text = "Talk to Dunstan in north east Burthorpe.",
    },
    talkToDunstanAgain = {
      id = "talkToDunstanAgain",
      dialog = { "Talk about a quest." },
      highlights = {
        { coords = { 2919, 3574, 0 }, kind = "npc", name = "DEATH_SMITHY" },
      },
      requires = {
        { id = 2351, name = "Iron bar" },
        { id = 1517, name = "Maple/yew logs" },
        { id = 954, name = "Rope" },
      },
      text = "Talk to Dunstan again.",
    },
    talkToTenzing = {
      id = "talkToTenzing",
      dialog = { "Do you know where I can find Trollweiss?", "What would I need to make such a sled?" },
      highlights = {
        { coords = { 2820, 3555, 0 }, kind = "npc", name = "DEATH_SHERPA" },
      },
      text = "Talk to Tenzing west of Burthorpe.",
    },
    talkToUg = {
      id = "talkToUg",
      dialog = { "Awww, you poor troll. What seems to be the problem?", "Don't worry now, I'll see what I can do." },
      highlights = {
        { coords = { 2827, 10064, 1 }, kind = "npc", name = "TROLLROMANCE_UG" },
      },
      substeps = {
        { id = "enterStronghold" },
        { id = "goDownToUg" },
        { id = "goUpToUg" },
      },
      text = "Talk to Ug in the south west room of the Troll Stronghold's first floor.",
    },
    talkToUgWithFlowers = {
      id = "talkToUgWithFlowers",
      highlights = {
        { coords = { 2827, 10064, 1 }, kind = "npc", name = "TROLLROMANCE_UG" },
      },
      requires = {
        { id = 4086, name = "Trollweiss" },
      },
      substeps = {
        { id = "enterStrongholdAgain" },
        { id = "goDownToUgAgain" },
        { id = "goUpToUgAgain" },
      },
      text = "Return to Ug with the trollweiss flowers.",
    },
    useTarOnWax = {
      id = "useTarOnWax",
      requires = {
        { id = 1939, name = "Swamp tar" },
        { id = 30, name = "Bucket of wax" },
        { id = 1887, name = "Cake tin" },
      },
      text = "Use some swamp tar on a bucket of wax.",
    },
    useWaxOnSled = {
      id = "useWaxOnSled",
      requires = {
        { id = 4085, name = "Wax" },
        { id = 4083, name = "Sled" },
      },
      text = "Use the wax on the sled.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToUg",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToUg",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToUg",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 0,
    },
    { id = "talkToAga", trackerValue = 5 },
    { id = "talkToTenzing", trackerValue = 10 },
    { id = "talkToDunstan", trackerValue = 15 },
    { id = "talkToDunstanAgain", trackerValue = 20 },
    {
      rules = {
        {
          id = "useWaxOnSled",
          when = {
            { has = 4085 },
          },
        },
        { id = "useTarOnWax", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "pickFlowers",
          when = {
            { box = { 2771, 3771, 2817, 3800, 0 } },
          },
        },
        {
          id = "sledSouth",
          when = {
            {
              all = {
                { box = { 2753, 3801, 2816, 3877, 0 } },
                { has = 4083 },
              },
            },
          },
        },
        {
          id = "equipSled",
          when = {
            { box = { 2753, 3801, 2816, 3877, 0 } },
          },
        },
        {
          id = "leaveTrollCave",
          when = {
            { box = { 2764, 10184, 2808, 10237, 0 } },
          },
        },
        { id = "enterTrollCave", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "talkToUgWithFlowers",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToUgAgain",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToUgAgain",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStrongholdAgain", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "killArrg",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "challengeArrg",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToUgForFight",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToUgForFight",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStrongholdForFight", when = {} },
      },
      trackerValue = 35,
    },
    {
      rules = {
        {
          id = "returnToUg",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToUgForEnd",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToUgForEnd",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStrongholdForEnd", when = {} },
      },
      trackerValue = 40,
    },
  },
  spec = "1.0",
}
