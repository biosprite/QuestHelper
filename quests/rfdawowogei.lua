return {
  id = "r_f_d_awowogei",
  title = "R F D Awowogei",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HUNDRED_ILM_VAR_1" },
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Monkey Madness I" },
    },
    skills = {
      { level = 48, skill = "Agility" },
      { boostable = true, level = 70, skill = "Cooking" },
    },
  },
  itemsRequired = {
    { id = 4022, name = "M'speak amulet" },
    { id = 1963, name = "Banana" },
    { id = 4012, name = "Monkey nuts" },
    { id = 954, name = "Rope" },
    { id = 946, name = "Knife" },
    { id = 233, name = "Pestle and mortar" },
    { id = 4026, name = "Gorilla greegree" },
    { id = 4025, name = "Ninja greegree" },
    { id = 4030, name = "Zombie greegree" },
  },
  enemies = {
    { name = "Big Snake (level 84)" },
    { name = "If you need the greegrees still, a zombie, ninja, and guard monkey" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "10000 Cooking XP",
      "10000 Agility XP",
      "Ability to teleport to Ape Atoll",
      "Increased access to the Culinaromancer's Chest",
    },
  },
  sections = {
    { steps = { "inspectAwowogei" }, name = "Starting off" },
    {
      requirements = {
        { id = 4022, name = "M'speak amulet" },
        { id = 1963, name = "Banana" },
        { id = 4012, name = "Monkey nuts" },
        { id = 954, name = "Rope" },
        { id = 946, name = "Knife" },
        { id = 233, name = "Pestle and mortar" },
        { id = 4030, name = "Zombie greegree" },
        { id = 4025, name = "Ninja greegree" },
        { id = 4026, name = "Gorilla greegree" },
      },
      steps = {
        "talkToAwowogei",
        "talkToWiseMonkeys",
        "useBananaOnWiseMonkeys",
        "useNutsOnWiseMonkeys",
        "goToCrashIsland",
        "enterCrashHole",
        "killSnake",
        "leaveSnakeHole",
        "returnToApeAtoll",
        "useRopeOnTree",
        "enterNutHole",
        "takeNuts",
        "grindNuts",
        "sliceBanana",
        "stuffSnake",
        "enterZombieDungeon",
        "enterCookingHole",
        "cookSnake",
        "useSnakeOnAwowogei",
      },
      name = "Saving Awowogei",
    },
  },
  stepDefs = {
    cookSnake = {
      id = "cookSnake",
      highlights = {
        { coords = { 3056, 5485, 0 }, kind = "object", name = "_100_ILM_LONG_HOT_ROCK_MULTI" },
        { id = 7577, kind = "item" },
      },
      requires = {
        { id = 4030, name = "Zombie greegree" },
        { id = 7577, name = "Raw stuffed snake" },
      },
      text = "Go across the hot rocks with the zombie greegree equipped. Cook the stuffed snake on the rock at the end of the room.",
    },
    enterCookingHole = {
      id = "enterCookingHole",
      highlights = {
        { coords = { 2805, 9199, 0 }, kind = "object", name = "_100_ILM_ZOMBIE_CAVE_CRACK" },
      },
      requires = {
        { id = 4030, name = "Zombie greegree" },
        { id = 7577, name = "Raw stuffed snake" },
      },
      text = "Enter the hole just under where you entered.",
    },
    enterCrashHole = {
      id = "enterCrashHole",
      dialog = { "Yes, I'm as hard as nails." },
      highlights = {
        { coords = { 2922, 2722, 0 }, kind = "object", name = "_100_ILM_SNAKEPIT_ENTRANCE" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Enter the hole on Crash Island. Protect melee when entering as you'll be attacked straight away by snakes.",
    },
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect Awowogei in Lumbridge Castle.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3207, 3217, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOOR" },
      },
      requires = {
        { id = 7579, name = "Stuffed snake" },
      },
      text = "Go give the snake to Awowogei to finish the quest.",
    },
    enterNutHole = {
      id = "enterNutHole",
      highlights = {
        { coords = { 2758, 2729, 0 }, kind = "object", name = "_100_ILM_VINE_HOLE" },
      },
      requires = {
        { id = 4025, name = "Ninja greegree" },
      },
      text = "Go around the monkey agility course until you reach a hole, and go down it.",
    },
    enterZombieDungeon = {
      id = "enterZombieDungeon",
      highlights = {
        { coords = { 2807, 2785, 0 }, kind = "object", name = "MM_TEMPLE_TRAPDOOR_OPEN" },
        { kind = "object", name = "MM_TEMPLE_TRAPDOOR" },
      },
      requires = {
        { id = 4030, name = "Zombie greegree" },
        { id = 7577, name = "Raw stuffed snake" },
      },
      text = "Enter the trapdoor in the monkey temple.",
    },
    goToCrashIsland = {
      id = "goToCrashIsland",
      highlights = {
        { coords = { 2802, 2706, 0 }, kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Travel to Crash Island with Lumdo.",
    },
    grindNuts = {
      id = "grindNuts",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 7573, name = "Tchiki monkey nuts" },
      },
      text = "Use a pestle and mortar on the tchiki nuts.",
    },
    inspectAwowogei = {
      id = "inspectAwowogei",
      highlights = {
        { coords = { 1865, 5319, 0 }, kind = "object", name = "HUNDRED_MONKEY_BASE" },
      },
      substeps = {
        { id = "enterDiningRoom" },
      },
      text = "Inspect Awowogei.",
    },
    killSnake = {
      id = "killSnake",
      highlights = {
        { coords = { 3019, 5485, 0 }, kind = "npc", name = "HUNDRED_ILM_SNAKE" },
      },
      requires = {
        { id = 7576, name = "Snake corpse" },
      },
      text = "Kill a Big Snake for its corpse. Kill a few in case you burn it.",
    },
    leaveSnakeHole = {
      id = "leaveSnakeHole",
      highlights = {
        { coords = { 3024, 5489, 0 }, kind = "object", name = "_100_ILM_LIGHT_STREAMING_WITH_ROPE" },
      },
      text = "Leave the hole.",
    },
    returnToApeAtoll = {
      id = "returnToApeAtoll",
      highlights = {
        { coords = { 2892, 2723, 0 }, kind = "npc", name = "MM_LUMDO_2OPS" },
      },
      text = "Travel back to Ape Atoll with Lumdo.",
    },
    sliceBanana = {
      id = "sliceBanana",
      requires = {
        { id = 946, name = "Knife" },
        { id = 7572, name = "Red banana" },
      },
      text = "Use a knife/slash weapon on the red banana.",
    },
    stuffSnake = {
      id = "stuffSnake",
      requires = {
        { id = 7575, name = "Tchiki nut paste" },
        { id = 7574, name = "Sliced red banana" },
        { id = 7576, name = "Snake corpse" },
      },
      text = "Use the paste on the snake to stuff it.",
    },
    takeNuts = {
      id = "takeNuts",
      highlights = {
        { coords = { 3021, 5458, 0 }, kind = "object", name = "_100_ILM_MONKEY_NUT_BUSH_01" },
      },
      text = "Take a nut from the bush. Take a few in case you burn the final meal.",
    },
    talkToAwowogei = {
      id = "talkToAwowogei",
      highlights = {
        { coords = { 2803, 2765, 0 }, kind = "object", name = "MM_THRONE" },
      },
      requires = {
        { name = "Any greegree" },
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Talk to Awowogei on Ape Atoll.",
    },
    talkToWiseMonkeys = {
      id = "talkToWiseMonkeys",
      dialog = { "Do you know anything about the King's favourite dish?" },
      highlights = {
        { coords = { 2789, 2795, 0 }, kind = "npc", name = "HUNDRED_ILM_IWAZARU" },
      },
      requires = {
        { name = "Any greegree" },
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Talk to the three monkeys sat in the temple.",
    },
    useBananaOnWiseMonkeys = {
      id = "useBananaOnWiseMonkeys",
      highlights = {
        { coords = { 2789, 2795, 0 }, kind = "npc", name = "HUNDRED_ILM_IWAZARU" },
        { id = 1963, kind = "item" },
      },
      requires = {
        { id = 1963, name = "Banana" },
        { name = "Any greegree" },
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Use a banana on the one of the three monkeys.",
    },
    useNutsOnWiseMonkeys = {
      id = "useNutsOnWiseMonkeys",
      highlights = {
        { coords = { 2789, 2795, 0 }, kind = "npc", name = "HUNDRED_ILM_IWAZARU" },
        { id = 4012, kind = "item" },
      },
      requires = {
        { id = 4012, name = "Monkey nuts" },
        { name = "Any greegree" },
        { id = 4022, name = "M'speak amulet" },
      },
      text = "Use some monkey nuts on the one of the three monkeys.",
    },
    useRopeOnTree = {
      id = "useRopeOnTree",
      highlights = {
        { coords = { 2697, 2786, 0 }, kind = "object", name = "_100_ILM_BANANA_TREE_MULTILOC" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 4026, name = "Gorilla greegree" },
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the red banana tree on the north west of Ape Atoll as a gorilla.",
    },
    useSnakeOnAwowogei = {
      id = "useSnakeOnAwowogei",
      highlights = {
        { coords = { 1865, 5319, 0 }, kind = "object", name = "HUNDRED_MONKEY_BASE" },
        { id = 7579, kind = "item" },
      },
      requires = {
        { id = 7579, name = "Stuffed snake" },
      },
      substeps = {
        { id = "enterDiningRoomAgain" },
      },
      text = "Give the snake to Awowogei to finish the quest.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "inspectAwowogei",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoom", when = {} },
      },
      trackerValue = 0,
    },
    { id = "talkToAwowogei", trackerValue = 5 },
    { id = "talkToWiseMonkeys", trackerValue = 10 },
    {
      rules = {
        {
          id = "useSnakeOnAwowogei",
          when = {
            {
              all = {
                { box = { 1856, 5313, 1870, 5333, 0 } },
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            {
              all = {
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "cookSnake",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 3049, 5477, 3069, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCookingHole",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 2777, 9185, 2818, 9219, 0 } },
              },
            },
          },
        },
        {
          id = "enterZombieDungeon",
          when = {
            {
              all = {
                { has = 7577 },
              },
            },
          },
        },
        {
          id = "stuffSnake",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                { has = 7574 },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "sliceBanana",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "grindNuts",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                {
                  any = {
                    { has = 7573 },
                    { has = 7575 },
                  },
                },
              },
            },
          },
        },
        {
          id = "takeNuts",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { box = { 3014, 5451, 3030, 5462, 0 } },
              },
            },
          },
        },
        {
          id = "enterNutHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToApeAtoll",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveSnakeHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useRopeOnTree",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "killSnake",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCrashHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
              },
            },
          },
        },
        {
          id = "goToCrashIsland",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
              },
            },
          },
        },
        {
          id = "useNutsOnWiseMonkeys",
          when = {
            { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
          },
        },
        { id = "useBananaOnWiseMonkeys", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "useSnakeOnAwowogei",
          when = {
            {
              all = {
                { box = { 1856, 5313, 1870, 5333, 0 } },
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            {
              all = {
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "cookSnake",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 3049, 5477, 3069, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCookingHole",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 2777, 9185, 2818, 9219, 0 } },
              },
            },
          },
        },
        {
          id = "enterZombieDungeon",
          when = {
            {
              all = {
                { has = 7577 },
              },
            },
          },
        },
        {
          id = "stuffSnake",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                { has = 7574 },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "sliceBanana",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "grindNuts",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                {
                  any = {
                    { has = 7573 },
                    { has = 7575 },
                  },
                },
              },
            },
          },
        },
        {
          id = "takeNuts",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { box = { 3014, 5451, 3030, 5462, 0 } },
              },
            },
          },
        },
        {
          id = "enterNutHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToApeAtoll",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveSnakeHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useRopeOnTree",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "killSnake",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCrashHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
              },
            },
          },
        },
        {
          id = "goToCrashIsland",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
              },
            },
          },
        },
        {
          id = "useNutsOnWiseMonkeys",
          when = {
            { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
          },
        },
        { id = "useBananaOnWiseMonkeys", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "useSnakeOnAwowogei",
          when = {
            {
              all = {
                { box = { 1856, 5313, 1870, 5333, 0 } },
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            {
              all = {
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "cookSnake",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 3049, 5477, 3069, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCookingHole",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 2777, 9185, 2818, 9219, 0 } },
              },
            },
          },
        },
        {
          id = "enterZombieDungeon",
          when = {
            {
              all = {
                { has = 7577 },
              },
            },
          },
        },
        {
          id = "stuffSnake",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                { has = 7574 },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "sliceBanana",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "grindNuts",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                {
                  any = {
                    { has = 7573 },
                    { has = 7575 },
                  },
                },
              },
            },
          },
        },
        {
          id = "takeNuts",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { box = { 3014, 5451, 3030, 5462, 0 } },
              },
            },
          },
        },
        {
          id = "enterNutHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToApeAtoll",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveSnakeHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useRopeOnTree",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "killSnake",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCrashHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
              },
            },
          },
        },
        {
          id = "goToCrashIsland",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
              },
            },
          },
        },
        {
          id = "useNutsOnWiseMonkeys",
          when = {
            { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
          },
        },
        { id = "useBananaOnWiseMonkeys", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "useSnakeOnAwowogei",
          when = {
            {
              all = {
                { box = { 1856, 5313, 1870, 5333, 0 } },
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            {
              all = {
                { has = 7579 },
              },
            },
          },
        },
        {
          id = "cookSnake",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 3049, 5477, 3069, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCookingHole",
          when = {
            {
              all = {
                { has = 7577 },
                { box = { 2777, 9185, 2818, 9219, 0 } },
              },
            },
          },
        },
        {
          id = "enterZombieDungeon",
          when = {
            {
              all = {
                { has = 7577 },
              },
            },
          },
        },
        {
          id = "stuffSnake",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                { has = 7574 },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "sliceBanana",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { has = 7575 },
              },
            },
          },
        },
        {
          id = "grindNuts",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                {
                  any = {
                    { has = 7573 },
                    { has = 7575 },
                  },
                },
              },
            },
          },
        },
        {
          id = "takeNuts",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
                { box = { 3014, 5451, 3030, 5462, 0 } },
              },
            },
          },
        },
        {
          id = "enterNutHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
                {
                  any = {
                    { has = 7572 },
                    { has = 7574 },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToApeAtoll",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveSnakeHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "useRopeOnTree",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                {
                  any = {
                    { has = 7576 },
                    { has = 7577 },
                  },
                },
              },
            },
          },
        },
        {
          id = "killSnake",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 3019, 5484, 3028, 5492, 0 } },
              },
            },
          },
        },
        {
          id = "enterCrashHole",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
                { box = { 2883, 2693, 2941, 2747, 0 } },
              },
            },
          },
        },
        {
          id = "goToCrashIsland",
          when = {
            {
              all = {
                { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
                { gte = 10, varbit = "HUNDRED_ILM_NUTS" },
              },
            },
          },
        },
        {
          id = "useNutsOnWiseMonkeys",
          when = {
            { gte = 10, varbit = "HUNDRED_ILM_BANANA" },
          },
        },
        { id = "useBananaOnWiseMonkeys", when = {} },
      },
      trackerValue = 40,
    },
  },
  spec = "1.0",
}
