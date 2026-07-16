return {
  id = "temple_of_ikov",
  title = "Temple Of Ikov",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "IKOV" },
  requirements = {
    skills = {
      { boostable = true, level = 42, skill = "Thieving" },
      { level = 40, skill = "Ranged" },
    },
  },
  enemies = {
    { name = "Able to survive multiple aggressive spiders (level 61) and demons (level 82)" },
    { name = "Fire Warrior of Lesarkus (level 84) with ranged" },
    { name = "If siding with Lucien, Guardian of Armadyl (level 43)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "10500 Ranged XP", "8000 Fletching XP", "1 x Boots of Lightness" },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
    {
      requirements = {
        { id = 86, name = "Pendant of lucien" },
        { name = "Yew, magic, dark bow, or thrown ranged weapons (darts, knives, thrownaxes)" },
        { id = 946, name = "Knife to get the boots of lightness" },
        { name = "A light source to get the boots of lightness" },
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      steps = {
        "prepare",
        "enterDungeon",
        "goDownToBoots",
        "getBoots",
        "goUpFromBoots",
        "pickUpLever",
        "useLeverOnHole",
        "pullLever",
        "enterArrowRoom",
        "collectArrows",
        "returnToMainRoom",
        "goSearchThievingLever",
        "tryToEnterWitchRoom",
        "fightLes",
      },
      name = "Defeat Lesarkus",
    },
    {
      steps = { "enterLesDoor", "giveWineldaLimps", "pickUpKey", "pushWall", "makeChoice", "returnToLucien" },
      name = "Explore deeper",
    },
  },
  stepDefs = {
    collectArrows = {
      id = "collectArrows",
      highlights = {
        { kind = "object", name = "DI2_IKOV_CHESTCLOSED" },
        { kind = "object", name = "DI2_IKOV_CHESTOPEN" },
      },
      text = "Search the chests in the ice area of this room until you have at least 20 Ice Arrows or more to be safe. If using a throwable weapon (darts, knives) a single Ice Arrow is sufficient. A random chest has the arrows each time.",
    },
    enterArrowRoom = {
      id = "enterArrowRoom",
      highlights = {
        { coords = { 2662, 9803, 0 }, kind = "object", name = "IKOV_MENDEDLEVERDOORL" },
      },
      text = "Enter the south gate.",
    },
    enterDungeon = {
      id = "enterDungeon",
      highlights = {
        { coords = { 2677, 3405, 0 }, kind = "object", name = "LADDER_CELLAR" },
      },
      requires = {
        { id = 86, name = "Pendant of lucien" },
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      substeps = {
        { id = "enterDungeonForBoots" },
      },
      text = "Enter the Temple of Ikov north of East Ardougne.",
    },
    enterDungeonForBoots = {
      id = "enterDungeonForBoots",
      highlights = {
        { coords = { 2677, 3405, 0 }, kind = "object", name = "LADDER_CELLAR" },
      },
      requires = {
        { id = 86, name = "Pendant of lucien" },
        { id = 946, name = "Knife to get the boots of lightness" },
        { name = "A light source to get the boots of lightness" },
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      text = "Enter the Temple of Ikov. You can get Boots of Lightness inside to get -4.5kg.",
    },
    enterDungeonGivenLimps = {
      id = "enterDungeonGivenLimps",
      highlights = {
        { coords = { 2677, 3405, 0 }, kind = "object", name = "LADDER_CELLAR" },
      },
      requires = {
        { id = 86, name = "Pendant of lucien" },
      },
      text = "Enter the Temple of Ikov north of East Ardougne. If you got the shiny key, get it and enter via Mcgrubber's wood west of Seers' Village.",
    },
    enterDungeonKilledLes = {
      id = "enterDungeonKilledLes",
      highlights = {
        { coords = { 2677, 3405, 0 }, kind = "object", name = "LADDER_CELLAR" },
      },
      requires = {
        { id = 86, name = "Pendant of lucien" },
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      text = "Enter the Temple of Ikov north of East Ardougne.",
    },
    enterFromMcgrubbors = {
      id = "enterFromMcgrubbors",
      highlights = {
        { coords = { 2659, 3492, 0 }, kind = "object", name = "LADDER_CELLAR" },
      },
      requires = {
        { id = 85, name = "Shiny key" },
      },
      text = "Enter the house at Mcgrubbor's wood and go down the ladder.",
    },
    enterLesDoor = {
      id = "enterLesDoor",
      highlights = {
        { coords = { 2646, 9870, 0 }, kind = "object", name = "IKOV_FIREWARRIORDOOR" },
      },
      requires = {
        { id = 86, name = "Pendant of lucien" },
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      substeps = {
        { id = "enterDungeonKilledLes" },
      },
      text = "Go all the way north and talk to Winelda there.",
    },
    fightLes = {
      id = "fightLes",
      highlights = {
        { coords = { 2646, 9866, 0 }, kind = "npc", name = "IKOV_FIREWARRIOR" },
      },
      requires = {
        { id = 78, name = "Ice arrows" },
      },
      text = "Kill the Fire Warrior of Lesarkus. He can only be hurt by the ice arrows.",
    },
    getBoots = {
      id = "getBoots",
      requires = {
        { id = 88, name = "Boots of lightness" },
      },
      text = "Get the boots of lightness in the north east corner.",
    },
    giveWineldaLimps = {
      id = "giveWineldaLimps",
      highlights = {
        { coords = { 2655, 9876, 0 }, kind = "npc", name = "IKOV_WINELDA" },
      },
      requires = {
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      text = "Give Winelda 20 unnoted limpwurts.",
    },
    goDownToBoots = {
      id = "goDownToBoots",
      highlights = {
        { coords = { 2651, 9805, 0 }, kind = "object", name = "DI2_IKOV_DARKSTAIRSDOWN" },
      },
      requires = {
        { name = "A light source to get the boots of lightness" },
        { id = 946, name = "Knife to get the boots of lightness" },
      },
      text = "Go down the west stairs to get boots of lightness.",
    },
    goPullThievingLever = {
      id = "goPullThievingLever",
      highlights = {
        { coords = { 2665, 9855, 0 }, kind = "object", name = "IKOV_TRAPLEVER" },
      },
      text = "Go into the north room, then on the north side pull the lever.",
    },
    goSearchThievingLever = {
      id = "goSearchThievingLever",
      highlights = {
        { coords = { 2665, 9855, 0 }, kind = "object", name = "IKOV_TRAPLEVER" },
      },
      substeps = {
        { id = "goPullThievingLever" },
      },
      text = "Go into the north room, then on the north side right-click search the lever there for traps, then pull it.",
    },
    goUpFromBoots = {
      id = "goUpFromBoots",
      highlights = {
        { coords = { 2639, 9764, 0 }, kind = "object", name = "IKOV_DARKSTAIRS" },
      },
      text = "Go back upstairs.",
    },
    makeChoice = {
      id = "makeChoice",
      dialog = {
        "I seek the Staff of Armadyl.",
        "Lucien will give me a grand reward for it!",
        "You're right, it's time for my yearly bath.",
        "Ok! I'll help!",
      },
      text = "You can now choose to either help Lucien or help the Guardians of Armadyl. To help Lucien, simply pick up the Staff of Armadyl. To help the guardians, remove the pendant of lucien and talk to one of them.",
    },
    pickUpKey = {
      id = "pickUpKey",
      highlights = {
        { coords = { 2628, 9859, 0 }, kind = "tile" },
      },
      requires = {
        { id = 85, name = "Shiny key" },
      },
      text = "Follow the path around past the skeletons and lesser demons until you find a shiny key. Pick it up.",
    },
    pickUpLever = {
      id = "pickUpLever",
      highlights = {
        { coords = { 2637, 9819, 0 }, kind = "tile" },
      },
      requires = {
        { id = 86, name = "Pendant of lucien" },
        { id = 1814, name = "Lever" },
      },
      text = "Cross the bridge in the north room and pick up the lever whilst weighing less than 0kg.",
    },
    prepare = {
      id = "prepare",
      requires = {
        { id = 86, name = "Pendant of lucien" },
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      substeps = {
        { id = "prepareBelow0" },
      },
      text = "Get your weight below 0kg. You can get boots of lightness from the Temple of Ikov north of East Ardougne for -4.5kg.",
    },
    prepareBelow0 = {
      id = "prepareBelow0",
      requires = {
        { id = 86, name = "Pendant of lucien" },
        { name = "Limpwurt (unnoted)", quantity = 20 },
      },
      text = "Get your weight below 0kg.",
    },
    pullLever = {
      id = "pullLever",
      highlights = {
        { coords = { 2671, 9804, 0 }, kind = "object", name = "IKOV_MENDEDLEVER" },
      },
      text = "Pull the lever.",
    },
    pushWall = {
      id = "pushWall",
      highlights = {
        { coords = { 2643, 9892, 0 }, kind = "object", name = "SECRETDOOR2" },
      },
      substeps = {
        { id = "enterDungeonGivenLimps" },
        { id = "enterFromMcgrubbors" },
      },
      text = "Push the wall on the north side of this area.",
    },
    returnToLucien = {
      id = "returnToLucien",
      substeps = {
        {
          highlights = {
            { coords = { 3122, 3484, 0 }, kind = "npc", name = "IKOV_LUCIEN2" },
          },
          requires = {
            { id = 87, name = "Armadyl pendant" },
          },
          text = "Equip the Armadyl Pendant and defeat Lucien in the house west of the Grand Exchange.",
        },
        {
          dialog = { "Yes! Here it is." },
          highlights = {
            { coords = { 3122, 3484, 0 }, kind = "npc", name = "IKOV_LUCIEN2" },
            { kind = "npc", name = "IKOV_LUCIEN2" },
          },
          requires = {
            { id = 84, name = "Staff of Armadyl" },
          },
          text = "Bring the Staff of Armadyl to Lucien in the house west of the Grand Exchange.",
        },
      },
      text = "Either return to Lucien west of the Grand Exchange with the Staff of Armadyl, or kill him whilst wearing the Pendant of Armadyl.",
    },
    returnToMainRoom = {
      id = "returnToMainRoom",
      highlights = {
        { coords = { 2662, 9803, 0 }, kind = "object", name = "IKOV_MENDEDLEVERDOORL" },
      },
      text = "Return back to the entry room when you have enough arrows.",
    },
    topStep = {
      id = "topStep",
      dialog = { "I'm a mighty hero!", "That sounds like a laugh!" },
      highlights = {
        { coords = { 2573, 3321, 0 }, kind = "npc", name = "IKOV_LUCIEN1" },
        { kind = "npc", name = "IKOV_LUCIEN1" },
        { kind = "npc", name = "IKOV_LUCIEN2" },
        { kind = "npc", name = "IKOV_LUCIEN2" },
      },
      text = "Talk to Lucien in the pub north of East Ardougne castle.",
    },
    tryToEnterWitchRoom = {
      id = "tryToEnterWitchRoom",
      highlights = {
        { coords = { 2646, 9870, 0 }, kind = "object", name = "IKOV_FIREWARRIORDOOR" },
      },
      requires = {
        { id = 78, name = "Ice arrows" },
      },
      text = "Try to enter the far north door. Be prepared to fight Lesarkus, who can only be hurt by ice arrows.",
    },
    useLeverOnHole = {
      id = "useLeverOnHole",
      highlights = {
        { coords = { 2671, 9804, 0 }, kind = "object", name = "IKOV_LEVERBRACKET" },
      },
      requires = {
        { id = 1814, name = "Lever" },
      },
      text = "Use the lever on the lever bracket in the entrance room.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "goSearchThievingLever",
          when = {
            {
              all = {
                { has = 78 },
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToMainRoom",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 78, quantity = 20 },
                    {
                      all = {
                        { has = 78 },
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2657, 9785, 2692, 9800, 0 } },
                    { box = { 2657, 9799, 2666, 9802, 0 } },
                    { box = { 2682, 9799, 2749, 9852, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectArrows",
          when = {
            {
              any = {
                { box = { 2657, 9785, 2692, 9800, 0 } },
                { box = { 2657, 9799, 2666, 9802, 0 } },
                { box = { 2682, 9799, 2749, 9852, 0 } },
              },
            },
          },
        },
        {
          id = "enterArrowRoom",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                {
                  any = {
                    { widget = { "you hear the clunking of some hidden machinery." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "pullLever",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useLeverOnHole",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { has = 1814 },
              },
            },
          },
        },
        {
          id = "goUpFromBoots",
          when = {
            {
              all = {
                { box = { 2637, 9759, 2654, 9767, 0 } },
                { has = 1814 },
              },
            },
          },
        },
        {
          id = "enterDungeon",
          when = {
            { has = 1814 },
          },
        },
        {
          id = "pickUpLever",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goUpFromBoots",
          when = {
            {
              all = {
                { box = { 2637, 9759, 2654, 9767, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 88 },
                  },
                },
              },
            },
          },
        },
        {
          id = "getBoots",
          when = {
            { box = { 2637, 9759, 2654, 9767, 0 } },
          },
        },
        {
          id = "goDownToBoots",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { UNSUPPORTED = true },
                {
                  ["not"] = { has = 88 },
                },
              },
            },
          },
        },
        {
          id = "enterDungeon",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "prepareBelow0",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 88 },
              },
            },
          },
        },
        {
          id = "enterDungeonForBoots",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "prepare", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "goPullThievingLever",
          when = {
            {
              all = {
                { has = 78 },
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToMainRoom",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 78, quantity = 20 },
                    {
                      all = {
                        { has = 78 },
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2657, 9785, 2692, 9800, 0 } },
                    { box = { 2657, 9799, 2666, 9802, 0 } },
                    { box = { 2682, 9799, 2749, 9852, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectArrows",
          when = {
            {
              any = {
                { box = { 2657, 9785, 2692, 9800, 0 } },
                { box = { 2657, 9799, 2666, 9802, 0 } },
                { box = { 2682, 9799, 2749, 9852, 0 } },
              },
            },
          },
        },
        {
          id = "pullLever",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useLeverOnHole",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { has = 1814 },
              },
            },
          },
        },
        {
          id = "goUpFromBoots",
          when = {
            {
              all = {
                { box = { 2637, 9759, 2654, 9767, 0 } },
                { has = 1814 },
              },
            },
          },
        },
        {
          id = "enterDungeon",
          when = {
            { has = 1814 },
          },
        },
        {
          id = "pickUpLever",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goUpFromBoots",
          when = {
            {
              all = {
                { box = { 2637, 9759, 2654, 9767, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 88 },
                  },
                },
              },
            },
          },
        },
        {
          id = "getBoots",
          when = {
            { box = { 2637, 9759, 2654, 9767, 0 } },
          },
        },
        {
          id = "goDownToBoots",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { UNSUPPORTED = true },
                {
                  ["not"] = { has = 88 },
                },
              },
            },
          },
        },
        {
          id = "enterDungeon",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "prepareBelow0",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 88 },
              },
            },
          },
        },
        {
          id = "enterDungeonForBoots",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "prepare", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "fightLes",
          when = {
            {
              all = {
                { box = { 2639, 9858, 2651, 9870, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToEnterWitchRoom",
          when = {
            {
              all = {
                { has = 78 },
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToMainRoom",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 78, quantity = 20 },
                    {
                      all = {
                        { has = 78 },
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2657, 9785, 2692, 9800, 0 } },
                    { box = { 2657, 9799, 2666, 9802, 0 } },
                    { box = { 2682, 9799, 2749, 9852, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectArrows",
          when = {
            {
              any = {
                { box = { 2657, 9785, 2692, 9800, 0 } },
                { box = { 2657, 9799, 2666, 9802, 0 } },
                { box = { 2682, 9799, 2749, 9852, 0 } },
              },
            },
          },
        },
        {
          id = "pullLever",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useLeverOnHole",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { has = 1814 },
              },
            },
          },
        },
        {
          id = "goUpFromBoots",
          when = {
            {
              all = {
                { box = { 2637, 9759, 2654, 9767, 0 } },
                { has = 1814 },
              },
            },
          },
        },
        {
          id = "enterDungeon",
          when = {
            { has = 1814 },
          },
        },
        {
          id = "pickUpLever",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goUpFromBoots",
          when = {
            {
              all = {
                { box = { 2637, 9759, 2654, 9767, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 88 },
                  },
                },
              },
            },
          },
        },
        {
          id = "getBoots",
          when = {
            { box = { 2637, 9759, 2654, 9767, 0 } },
          },
        },
        {
          id = "goDownToBoots",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2647, 9803, 2680, 9814, 0 } },
                    { box = { 2670, 9801, 2680, 9804, 0 } },
                    { box = { 2634, 9815, 2674, 9857, 0 } },
                    { box = { 2634, 9804, 2647, 9815, 0 } },
                    { box = { 2639, 9858, 2651, 9870, 0 } },
                  },
                },
                { UNSUPPORTED = true },
                {
                  ["not"] = { has = 88 },
                },
              },
            },
          },
        },
        {
          id = "enterDungeon",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "prepareBelow0",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 88 },
              },
            },
          },
        },
        {
          id = "enterDungeonForBoots",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "prepare", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "giveWineldaLimps",
          when = {
            { box = { 2642, 9871, 2659, 9879, 0 } },
          },
        },
        {
          id = "enterLesDoor",
          when = {
            {
              any = {
                { box = { 2647, 9803, 2680, 9814, 0 } },
                { box = { 2670, 9801, 2680, 9804, 0 } },
                { box = { 2634, 9815, 2674, 9857, 0 } },
                { box = { 2634, 9804, 2647, 9815, 0 } },
                { box = { 2639, 9858, 2651, 9870, 0 } },
              },
            },
          },
        },
        { id = "enterDungeonKilledLes", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "giveWineldaLimps",
          when = {
            { box = { 2642, 9871, 2659, 9879, 0 } },
          },
        },
        {
          id = "enterLesDoor",
          when = {
            {
              any = {
                { box = { 2647, 9803, 2680, 9814, 0 } },
                { box = { 2670, 9801, 2680, 9804, 0 } },
                { box = { 2634, 9815, 2674, 9857, 0 } },
                { box = { 2634, 9804, 2647, 9815, 0 } },
                { box = { 2639, 9858, 2651, 9870, 0 } },
              },
            },
          },
        },
        { id = "enterDungeonKilledLes", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          dialog = { "Yes! Here it is." },
          highlights = {
            { coords = { 3122, 3484, 0 }, kind = "npc", name = "IKOV_LUCIEN2" },
            { kind = "npc", name = "IKOV_LUCIEN2" },
          },
          requires = {
            { id = 84, name = "Staff of Armadyl" },
          },
          text = "Bring the Staff of Armadyl to Lucien in the house west of the Grand Exchange.",
          when = {
            { has = 84 },
          },
        },
        {
          id = "makeChoice",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2633, 9894, 2651, 9914, 0 } },
                    { box = { 2642, 9893, 2645, 9893, 0 } },
                  },
                },
                { has = 85 },
              },
            },
          },
        },
        {
          id = "pushWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2625, 9856, 2638, 9893, 0 } },
                    { box = { 2639, 9880, 2664, 9892, 0 } },
                    { box = { 2654, 9893, 2661, 9896, 0 } },
                    { box = { 2659, 9871, 2665, 9879, 0 } },
                  },
                },
                { has = 85 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              any = {
                { box = { 2633, 9894, 2651, 9914, 0 } },
                { box = { 2642, 9893, 2645, 9893, 0 } },
                { box = { 2625, 9856, 2638, 9893, 0 } },
                { box = { 2639, 9880, 2664, 9892, 0 } },
                { box = { 2654, 9893, 2661, 9896, 0 } },
                { box = { 2659, 9871, 2665, 9879, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2655, 9876, 0 }, kind = "npc", name = "IKOV_WINELDA" },
          },
          text = "Talk to Winelda in the far north of the dungeon.",
          when = {
            {
              any = {
                { box = { 2647, 9803, 2680, 9814, 0 } },
                { box = { 2670, 9801, 2680, 9804, 0 } },
                { box = { 2634, 9815, 2674, 9857, 0 } },
                { box = { 2634, 9804, 2647, 9815, 0 } },
                { box = { 2639, 9858, 2651, 9870, 0 } },
                { box = { 2642, 9871, 2659, 9879, 0 } },
              },
            },
          },
        },
        {
          id = "enterFromMcgrubbors",
          when = {
            { has = 85 },
          },
        },
        { id = "enterDungeonGivenLimps", when = {} },
      },
      trackerValue = 60,
    },
    {
      highlights = {
        { coords = { 3122, 3484, 0 }, kind = "npc", name = "IKOV_LUCIEN2" },
      },
      requires = {
        { id = 87, name = "Armadyl pendant" },
      },
      text = "Equip the Armadyl Pendant and defeat Lucien in the house west of the Grand Exchange.",
      trackerValue = 70,
    },
  },
  spec = "1.0",
}
