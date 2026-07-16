return {
  id = "big_chompy_bird_hunting",
  title = "Big Chompy Bird Hunting",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "CHOMPYBIRD" },
  requirements = {
    skills = {
      { level = 30, skill = "Ranged" },
      { boostable = true, level = 30, skill = "Cooking" },
      { boostable = true, level = 5, skill = "Fletching" },
    },
  },
  itemsRequired = {
    {
      name = "Any axe",
      oneOf = {
        { id = 1351, name = "Bronze hatchet" },
        { id = 1349, name = "Iron hatchet" },
        { id = 1353, name = "Steel hatchet" },
        { id = 1361, name = "Black hatchet" },
        { id = 1355, name = "Mithril hatchet" },
        { id = 1357, name = "Adamant hatchet" },
        { id = 1359, name = "Rune hatchet" },
        { id = 6739, name = "Dragon hatchet" },
        { id = 32645, name = "Crystal hatchet" },
        { id = 14108, name = "Sacred clay hatchet" },
        { id = 14100, name = "Volatile clay hatchet" },
        { id = 13661, name = "Inferno adze" },
      },
    },
    { id = 314, name = "Feathers", quantity = 100 },
    { id = 946, name = "Knife" },
    { id = 2347, name = "Hammer" },
    { id = 1755, name = "Chisel" },
    { id = 2859, name = "Wolf bones", quantity = 4 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "262 Fletching XP",
      "1470 Cooking XP",
      "735 Ranged XP",
      "1 x An Ogre Bow",
      "The ability to fletch Ogre Arrows.",
      "The ability to hunt and cook Chompy Birds.",
    },
  },
  sections = {
    {
      requirements = {
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        { id = 946, name = "Knife" },
        { id = 314, name = "Feathers", quantity = 100 },
        { id = 1755, name = "Chisel" },
        { id = 2347, name = "Hammer" },
        { id = 2859, name = "Wolf bones", quantity = 4 },
      },
      steps = {
        "topStep",
        "getLogs",
        "makeShafts",
        "useFeathersOnShafts",
        "useChiselOnBones",
        "useTipsOnShafts",
        "useArrowsOnRantz",
      },
      name = "Getting Rantz Arrows",
    },
    {
      steps = {
        "askRantzQuestions",
        "enterCave",
        "getBellow",
        "leaveCave",
        "fillBellows",
        "inflateToad",
        "talkToRantzWithToad",
      },
      name = "Making Bloated Toads",
    },
    {
      steps = { "dropToad", "waitForChompy", "talkToRantzForBow", "placeAnotherToad", "killChompy", "talkToRantzWithChompy" },
      name = "Hunting Chompy",
    },
    {
      steps = {
        "enterCaveAgain",
        "talkToBugs",
        "talkToFycie",
        "leaveCaveAgain",
        "getIngredients",
        "cookChompy",
        "giveRantzSeasonedChompy",
      },
      name = "Cooking Chompy",
    },
  },
  stepDefs = {
    askRantzQuestions = {
      id = "askRantzQuestions",
      dialog = { "How do we make the chompys come?" },
      highlights = {
        { coords = { 2631, 2982, 0 }, kind = "npc", name = "RANTZ" },
      },
      text = "Ask Rantz all the available questions.",
    },
    cookChompy = {
      id = "cookChompy",
      highlights = {
        { coords = { 2631, 2990, 0 }, kind = "object", name = "MULTI_CHOMPYBIRD_SPITROAST_ENTITY" },
        { id = 2876, kind = "item" },
      },
      requires = {
        { id = 2876, name = "Raw chompy" },
      },
      text = "Cook the chompy on Rantz's spit-roast.",
    },
    dropToad = {
      id = "dropToad",
      highlights = {
        { coords = { 2635, 2967, 0 }, kind = "tile" },
      },
      text = "Drop the bloated toad in the clearing south of Rantz.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 2630, 2999, 0 }, kind = "object", name = "RANTZOGRECAVEENTRANCE" },
      },
      text = "Enter Rantz's cave.",
    },
    enterCaveAgain = {
      id = "enterCaveAgain",
      highlights = {
        { coords = { 2630, 2999, 0 }, kind = "object", name = "RANTZOGRECAVEENTRANCE" },
      },
      text = "Enter Rantz's cave.",
    },
    fillBellows = {
      id = "fillBellows",
      highlights = {
        { coords = { 2601, 2967, 0 }, kind = "object", name = "SWAMPBUBBLES" },
      },
      requires = {
        { id = 2871, name = "Ogre bellows (empty)" },
      },
      text = "Fill the bellows on swamp bubbles.",
    },
    getBellow = {
      id = "getBellow",
      highlights = {
        { coords = { 2638, 9398, 0 }, kind = "object", name = "CHOMPYBIRD_CHEST" },
        { kind = "object", name = "CHOMPYBIRD_CHEST_OPEN" },
      },
      text = "Open the chest in the cave for some ogre bellows.",
    },
    getIngredients = {
      id = "getIngredients",
      substeps = {
        {
          highlights = {
            { coords = { 2642, 2959, 0 }, kind = "object", name = "POTATO" },
          },
          text = "Pick a potato south east of Rantz.",
        },
        {
          highlights = {
            { coords = { 2583, 2965, 0 }, kind = "object", name = "ONION" },
          },
          text = "Pick an onion from west of Rantz.",
        },
        {
          highlights = {
            { coords = { 2584, 2966, 0 }, kind = "tile" },
          },
          requires = {
            { id = 1982, name = "Tomato" },
          },
          text = "Get a tomato from west of Rantz.",
        },
        {
          highlights = {
            { coords = { 2648, 2963, 0 }, kind = "tile" },
          },
          requires = {
            { id = 2128, name = "Equa leaves" },
          },
          text = "Get some equa leaves from south east of Rantz.",
        },
        {
          highlights = {
            { coords = { 2565, 2972, 0 }, kind = "tile" },
          },
          requires = {
            { id = 1573, name = "Doogle leaves" },
          },
          text = "Get some doogle leaves from west of Rantz.",
        },
        {
          highlights = {
            { coords = { 2572, 2967, 0 }, kind = "object", name = "CABBAGE" },
          },
          text = "Get some cabbage from west of Rantz.",
        },
      },
      text = "Collect the ingredients Rantz and his children want for the chompy.",
    },
    getLogs = {
      id = "getLogs",
      highlights = {
        { coords = { 2627, 2975, 0 }, kind = "object", name = "ACHEY_TREE" },
      },
      requires = {
        { name = "Any axe" },
      },
      text = "Get some achey tree logs near Rantz.",
    },
    giveRantzSeasonedChompy = {
      id = "giveRantzSeasonedChompy",
      highlights = {
        { coords = { 2631, 2982, 0 }, kind = "npc", name = "RANTZ" },
        { id = 2882, kind = "item" },
      },
      requires = {
        { id = 2882, name = "Seasoned chompy" },
      },
      text = "Bring Rantz the seasoned chompy to finish the quest.",
    },
    inflateToad = {
      id = "inflateToad",
      highlights = {
        { coords = { 2602, 2967, 0 }, kind = "npc", name = "TOAD" },
      },
      requires = {
        { id = 2871, name = "Ogre bellows" },
      },
      text = "Inflate 3 toads near the swamp.",
    },
    killChompy = {
      id = "killChompy",
      highlights = {
        { coords = { 2635, 2966, 0 }, kind = "npc", name = "CHOMPYBIRD" },
      },
      requires = {
        { id = 2883, name = "Ogre bow" },
        { id = 2866, name = "Ogre arrow" },
      },
      text = "Kill the chompy. You can only hurt it with an ogre bow + ogre arrows.",
    },
    leaveCave = {
      id = "leaveCave",
      highlights = {
        { coords = { 2647, 9377, 0 }, kind = "object", name = "RANTZOGRECAVEEXITL" },
      },
      text = "Leave the cave.",
    },
    leaveCaveAgain = {
      id = "leaveCaveAgain",
      highlights = {
        { coords = { 2647, 9377, 0 }, kind = "object", name = "RANTZOGRECAVEEXITL" },
      },
      text = "Leave the cave.",
    },
    makeShafts = {
      id = "makeShafts",
      requires = {
        { id = 946, name = "Knife" },
        { id = 2862, name = "Achey tree logs" },
      },
      text = "Use your knife on the achey logs to make arrow shafts.",
    },
    placeAnotherToad = {
      id = "placeAnotherToad",
      highlights = {
        { coords = { 2635, 2967, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2883, name = "Ogre bow" },
        { id = 2866, name = "Ogre arrow" },
      },
      text = "Drop another bloated toad in the clearing south of Rantz, and wait for a chompy to come.",
    },
    talkToBugs = {
      id = "talkToBugs",
      highlights = {
        { coords = { 2640, 9391, 0 }, kind = "npc", name = "BUGS" },
      },
      text = "Talk to Bugs.",
    },
    talkToFycie = {
      id = "talkToFycie",
      highlights = {
        { coords = { 2649, 9391, 0 }, kind = "npc", name = "FYCIE" },
      },
      text = "Talk to Fycie.",
    },
    talkToRantzForBow = {
      id = "talkToRantzForBow",
      dialog = { "Come on, let me have a go...", "I'm actually quite strong... please let me try." },
      highlights = {
        { coords = { 2631, 2982, 0 }, kind = "npc", name = "RANTZ" },
      },
      text = "Talk to Rantz again for an ogre bow.",
    },
    talkToRantzWithChompy = {
      id = "talkToRantzWithChompy",
      highlights = {
        { coords = { 2631, 2982, 0 }, kind = "npc", name = "RANTZ" },
      },
      requires = {
        { id = 2876, name = "Raw chompy" },
      },
      text = "Talk to Rantz in the east of Feldip Hills.",
    },
    talkToRantzWithToad = {
      id = "talkToRantzWithToad",
      highlights = {
        { coords = { 2631, 2982, 0 }, kind = "npc", name = "RANTZ" },
      },
      requires = {
        { id = 2875, name = "Bloated toad" },
      },
      text = "Bring the toads to Rantz.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes.", "Ok, I'll make you some 'stabbers'." },
      highlights = {
        { coords = { 2631, 2982, 0 }, kind = "npc", name = "RANTZ" },
      },
      text = "Talk to Rantz in the east of Feldip Hills.",
    },
    useArrowsOnRantz = {
      id = "useArrowsOnRantz",
      highlights = {
        { coords = { 2631, 2982, 0 }, kind = "npc", name = "RANTZ" },
        { id = 2866, kind = "item" },
      },
      requires = {
        { id = 2866, name = "Ogre arrow", quantity = 6 },
      },
      text = "Use at least 6 ogre arrows on Rantz.",
    },
    useChiselOnBones = {
      id = "useChiselOnBones",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 2859, name = "Wolf bones" },
        { id = 2347, name = "Hammer" },
      },
      text = "Use a chisel on some wolf bones.",
    },
    useFeathersOnShafts = {
      id = "useFeathersOnShafts",
      requires = {
        { id = 314, name = "Feathers" },
        { name = "Ogre arrow shafts (make more for later)", quantity = 6 },
      },
      text = "Use the feathers on the arrow shafts.",
    },
    useTipsOnShafts = {
      id = "useTipsOnShafts",
      requires = {
        { id = 2861, name = "Wolfbone arrowtips" },
        { id = 2865, name = "Flighted ogre arrow" },
      },
      text = "Add the bone arrow tips to the flighted ogre arrows.",
    },
    waitForChompy = {
      id = "waitForChompy",
      highlights = {
        { coords = { 2635, 2967, 0 }, kind = "tile" },
      },
      text = "Wait for a chompy to spawn. If the frog despawns, you'll need to place another one in the clearing south of Rantz.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "useArrowsOnRantz",
          when = {
            { has = 2866, quantity = 6 },
          },
        },
        {
          id = "useTipsOnShafts",
          when = {
            {
              all = {
                { has = 2865 },
                { has = 2861 },
              },
            },
          },
        },
        {
          id = "useChiselOnBones",
          when = {
            { has = 2865 },
          },
        },
        {
          id = "useFeathersOnShafts",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "makeShafts",
          when = {
            { has = 2862 },
          },
        },
        { id = "getLogs", when = {} },
      },
      trackerValue = 5,
    },
    { id = "askRantzQuestions", trackerValue = 10 },
    {
      rules = {
        {
          id = "getBellow",
          when = {
            { box = { 2627, 9377, 2663, 9406, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "leaveCave",
          when = {
            {
              all = {
                { box = { 2627, 9377, 2663, 9406, 0 } },
                { has = { 2871, 2871 } },
              },
            },
          },
        },
        {
          id = "getBellow",
          when = {
            { box = { 2627, 9377, 2663, 9406, 0 } },
          },
        },
        {
          id = "talkToRantzWithToad",
          when = {
            { has = 2875 },
          },
        },
        {
          id = "inflateToad",
          when = {
            { has = 2871 },
          },
        },
        { id = "fillBellows", when = {} },
      },
      trackerValue = 20,
    },
    { id = "dropToad", trackerValue = 25 },
    { id = "waitForChompy", trackerValue = 30 },
    { id = "waitForChompy", trackerValue = 35 },
    { id = "talkToRantzForBow", trackerValue = 40 },
    {
      rules = {
        {
          id = "killChompy",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "placeAnotherToad", when = {} },
      },
      trackerValue = 45,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2635, 2966, 0 }, kind = "npc", name = "CHOMPYBIRD_DEAD" },
          },
          text = "Pluck the chompy.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToRantzWithChompy", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "leaveCave",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { dialog = "Me's wants tomato wiv mine!" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "Me's wants doogle leaves wiv mine!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        { dialog = "has to have cabbage wiv mine" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "has to have equa leaves wiv mine" },
                      },
                      once = true,
                    },
                  },
                },
                { box = { 2627, 9377, 2663, 9406, 0 } },
              },
            },
          },
        },
        {
          id = "cookChompy",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "Me's wants doogle leaves wiv mine!" },
                          },
                          once = true,
                        },
                        { has = 1573 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "Me's wants tomato wiv mine!" },
                          },
                          once = true,
                        },
                        { has = 1982 },
                      },
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "has to have cabbage wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1965 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "has to have equa leaves wiv mine" },
                          },
                          once = true,
                        },
                        { has = 2128 },
                      },
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Onion wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1957 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Potato wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1942 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2584, 2966, 0 }, kind = "tile" },
          },
          requires = {
            { id = 1982, name = "Tomato" },
          },
          text = "Get a tomato from west of Rantz.",
          when = {
            {
              all = {
                {
                  all = {
                    { dialog = "Me's wants tomato wiv mine!" },
                  },
                  once = true,
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "has to have cabbage wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1965 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "has to have equa leaves wiv mine" },
                          },
                          once = true,
                        },
                        { has = 2128 },
                      },
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Onion wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1957 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Potato wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1942 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2565, 2972, 0 }, kind = "tile" },
          },
          requires = {
            { id = 1573, name = "Doogle leaves" },
          },
          text = "Get some doogle leaves from west of Rantz.",
          when = {
            {
              all = {
                {
                  all = {
                    { dialog = "Me's wants doogle leaves wiv mine!" },
                  },
                  once = true,
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "has to have cabbage wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1965 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "has to have equa leaves wiv mine" },
                          },
                          once = true,
                        },
                        { has = 2128 },
                      },
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Onion wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1957 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Potato wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1942 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2572, 2967, 0 }, kind = "object", name = "CABBAGE" },
          },
          text = "Get some cabbage from west of Rantz.",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { dialog = "Me's wants tomato wiv mine!" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "Me's wants doogle leaves wiv mine!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  all = {
                    { dialog = "has to have cabbage wiv mine" },
                  },
                  once = true,
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Onion wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1957 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Potato wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1942 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2648, 2963, 0 }, kind = "tile" },
          },
          requires = {
            { id = 2128, name = "Equa leaves" },
          },
          text = "Get some equa leaves from south east of Rantz.",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { dialog = "Me's wants tomato wiv mine!" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "Me's wants doogle leaves wiv mine!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  all = {
                    { dialog = "has to have equa leaves wiv mine" },
                  },
                  once = true,
                },
                {
                  any = {
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Onion wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1957 },
                      },
                    },
                    {
                      all = {
                        {
                          all = {
                            { dialog = "wants Potato wiv mine" },
                          },
                          once = true,
                        },
                        { has = 1942 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2583, 2965, 0 }, kind = "object", name = "ONION" },
          },
          text = "Pick an onion from west of Rantz.",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { dialog = "Me's wants tomato wiv mine!" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "Me's wants doogle leaves wiv mine!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        { dialog = "has to have cabbage wiv mine" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "has to have equa leaves wiv mine" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  all = {
                    { dialog = "wants Onion wiv mine" },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2642, 2959, 0 }, kind = "object", name = "POTATO" },
          },
          text = "Pick a potato south east of Rantz.",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { dialog = "Me's wants tomato wiv mine!" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "Me's wants doogle leaves wiv mine!" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    {
                      all = {
                        { dialog = "has to have cabbage wiv mine" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "has to have equa leaves wiv mine" },
                      },
                      once = true,
                    },
                  },
                },
                {
                  all = {
                    { dialog = "wants Potato wiv mine" },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToFycie",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { dialog = "has to have cabbage wiv mine" },
                      },
                      once = true,
                    },
                    {
                      all = {
                        { dialog = "has to have equa leaves wiv mine" },
                      },
                      once = true,
                    },
                  },
                },
                { box = { 2627, 9377, 2663, 9406, 0 } },
              },
            },
          },
        },
        {
          id = "talkToBugs",
          when = {
            {
              all = {
                { box = { 2627, 9377, 2663, 9406, 0 } },
              },
            },
          },
        },
        {
          id = "enterCaveAgain",
          when = {
            {
              any = {
                {
                  all = {
                    { dialog = "wants Onion wiv mine" },
                  },
                  once = true,
                },
                {
                  all = {
                    { dialog = "wants Potato wiv mine" },
                  },
                  once = true,
                },
              },
            },
          },
        },
        { id = "talkToRantzWithChompy", when = {} },
      },
      trackerValue = 55,
    },
    { id = "giveRantzSeasonedChompy", trackerValue = 60 },
  },
  spec = "1.0",
}
