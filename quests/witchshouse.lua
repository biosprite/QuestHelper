return {
  id = "witchs_house",
  title = "Witchs House",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "BALLQUEST" },
  itemsRequired = {
    { id = 1985, name = "Cheese (multiple if you mess up)" },
    { id = 1059, name = "Leather gloves" },
    { id = -1, name = "Combat gear and food for monsters up to level 53", quantity = -1 },
  },
  enemies = {
    { name = "Witch's experiment (level 19, 30, 42 and 53)" },
  },
  rewards = { questPoints = 0, experience = {}, other = { "4 Quest Points", "6325 Hitpoints XP" } },
  sections = {
    {
      requirements = {
        { id = 1985, name = "Cheese (multiple if you mess up)" },
        { id = 1059, name = "Leather gloves" },
        { id = -1, name = "Combat gear and food for monsters up to level 53", quantity = -1 },
      },
      steps = { "topStep" },
      name = "Start the quest",
    },
    {
      steps = {
        "getKey",
        "enterHouse",
        "goDownstairs",
        "enterGate",
        "openCupboardAndLoot",
        "goBackUpstairs",
        "useCheeseOnHole",
      },
      name = "Accessing the garden",
    },
    { steps = { "readDiary" }, name = "Checkpoint" },
    {
      steps = { "searchFountain", "enterShed", "killWitchsExperiment", "pickupBall", "returnToBoy" },
      name = "Defeat the witch's experiment",
    },
  },
  stepDefs = {
    enterGate = {
      id = "enterGate",
      highlights = {
        { coords = { 2902, 9873, 0 }, kind = "object", name = "SHOCKGATER" },
      },
      requires = {
        { name = "Leather gloves" },
      },
      text = "Go through the gate whilst wearing gloves. If you don't have gloves, search the nearby boxes until you get a pair.",
    },
    enterHouse = {
      id = "enterHouse",
      highlights = {
        { coords = { 2900, 3473, 0 }, kind = "object", name = "WITCHHOUSEDOOR" },
      },
      requires = {
        { id = 2409, name = "Door key" },
      },
      substeps = {
        { id = "goDownstairsFromTop" },
      },
      text = "Enter the witch's house.",
    },
    enterShed = {
      id = "enterShed",
      highlights = {
        { coords = { 2934, 3463, 0 }, kind = "object", name = "WITCHSHEDDOOR" },
      },
      requires = {
        { name = "Key" },
      },
      substeps = {
        { id = "enterShedWithoutKey" },
      },
      text = "Use the shed key on the shed door to enter.",
    },
    enterShedWithoutKey = {
      id = "enterShedWithoutKey",
      highlights = {
        { coords = { 2934, 3463, 0 }, kind = "object", name = "WITCHSHEDDOOR" },
      },
      text = "Enter the shed. If the door doesn't open, you need to get the shed key from the fountain again.",
    },
    getKey = {
      id = "getKey",
      highlights = {
        { coords = { 2900, 3474, 0 }, kind = "object", name = "WITCHPOT" },
      },
      text = "Look under the potted plant just outside the witch's house for the house key.",
    },
    goBackUpstairs = {
      id = "goBackUpstairs",
      highlights = {
        { coords = { 2907, 9876, 0 }, kind = "object", name = "GRIM_WITCH_LADDER_UP" },
      },
      text = "Climb back up the ladder.",
    },
    goDownstairs = {
      id = "goDownstairs",
      highlights = {
        { coords = { 2907, 3476, 0 }, kind = "object", name = "GRIM_WITCH_LADDER_DOWN" },
      },
      text = "Go down the ladder to the basement.",
    },
    goDownstairsFromTop = {
      id = "goDownstairsFromTop",
      highlights = {
        { coords = { 2907, 3471, 1 }, kind = "object", name = "GRIM_WITCH_HOUSE_SPOOKYSTAIRSTOP" },
      },
      text = "Go back downstairs.",
    },
    grabBall = {
      id = "grabBall",
      highlights = {
        { coords = { 2936, 3470, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2407, name = "Ball" },
      },
      text = "If an experiment hasn't spawned, attempt to pick up the ball once.",
    },
    killWitchsExperiment = {
      id = "killWitchsExperiment",
      highlights = {
        { coords = { 2935, 3463, 0 }, kind = "npc", name = "SHAPESHIFTERGLOB" },
        { kind = "npc", name = "SHAPESHIFTERSPIDER" },
        { kind = "npc", name = "SHAPESHIFTERBEAR" },
        { kind = "npc", name = "SHAPESHIFTERWOLF" },
      },
      substeps = {
        { id = "grabBall" },
      },
      text = "Kill all four forms of the Witch's experiment (levels 19, 30, 42, and 53). You can safe spot the last two forms from the crate in the south of the room.",
    },
    openCupboardAndLoot = {
      id = "openCupboardAndLoot",
      highlights = {
        { coords = { 2898, 9874, 0 }, kind = "object", name = "MAGNETCBSHUT" },
      },
      substeps = {
        { id = "openCupboardAndLoot2" },
      },
      text = "Open the cupboard and get a magnet from it",
    },
    openCupboardAndLoot2 = {
      id = "openCupboardAndLoot2",
      highlights = {
        { coords = { 2898, 9874, 0 }, kind = "object", name = "MAGNETCBOPEN" },
      },
      text = "Open the cupboard and get a magnet from it",
    },
    pickupBall = {
      id = "pickupBall",
      highlights = {
        { coords = { 2935, 3460, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2407, name = "Ball" },
      },
      text = "Pick up the ball.",
    },
    readDiary = {
      id = "readDiary",
      requires = {
        { name = "Witch's diary" },
      },
      text = 'Pick up the witch\'s diary from the table and read it to ensure the door stays unlocked. Check the "Checkpoint" section if you want to skip this step.',
    },
    returnToBoy = {
      id = "returnToBoy",
      highlights = {
        { coords = { 2928, 3456, 0 }, kind = "npc", name = "BALLBOY" },
      },
      text = "Return the ball to the boy. Make sure the witch doesn't spot you or you'll have to get the ball back again..",
    },
    searchFountain = {
      id = "searchFountain",
      highlights = {
        { coords = { 2910, 3471, 0 }, kind = "object", name = "WITCHFOUNTAIN" },
      },
      text = "Enter the garden and sneak around the perimeter to search the fountain. If the witch spots you, you'll be teleported outside.",
    },
    topStep = {
      id = "topStep",
      dialog = { "What's the matter?", "Ok, I'll see what I can do.", "Yes." },
      highlights = {
        { coords = { 2928, 3456, 0 }, kind = "npc", name = "BALLBOY" },
      },
      text = "Talk to the Boy in Taverley to start the quest.",
    },
    useCheeseOnHole = {
      id = "useCheeseOnHole",
      highlights = {
        { coords = { 2903, 3466, 0 }, kind = "object", name = "WITCHMOUSEHOLE" },
      },
      requires = {
        { id = 1985, name = "Cheese (multiple if you mess up)" },
        { name = "Magnet" },
      },
      text = "Use the cheese on the mouse hole in the south room, then use the magnet on the mouse which emerges.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "useCheeseOnHole",
          when = {
            {
              all = {
                { box = { 2901, 3466, 2907, 3476, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goBackUpstairs",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2903, 9870, 2909, 9878, 0 } },
                    { box = { 2897, 9870, 2902, 9878, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot2",
          when = {
            {
              all = {
                { box = { 2897, 9870, 2902, 9878, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot",
          when = {
            { box = { 2897, 9870, 2902, 9878, 0 } },
          },
        },
        {
          id = "enterGate",
          when = {
            { box = { 2903, 9870, 2909, 9878, 0 } },
          },
        },
        {
          id = "goDownstairs",
          when = {
            { box = { 2901, 3466, 2907, 3476, 0 } },
          },
        },
        {
          id = "goDownstairsFromTop",
          when = {
            { box = { 2900, 3466, 2907, 3476, 1 } },
          },
        },
        {
          id = "enterHouse",
          when = {
            { has = 2409 },
          },
        },
        { id = "getKey", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "useCheeseOnHole",
          when = {
            {
              all = {
                { box = { 2901, 3466, 2907, 3476, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goBackUpstairs",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2903, 9870, 2909, 9878, 0 } },
                    { box = { 2897, 9870, 2902, 9878, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot2",
          when = {
            {
              all = {
                { box = { 2897, 9870, 2902, 9878, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot",
          when = {
            { box = { 2897, 9870, 2902, 9878, 0 } },
          },
        },
        {
          id = "enterGate",
          when = {
            { box = { 2903, 9870, 2909, 9878, 0 } },
          },
        },
        {
          id = "goDownstairs",
          when = {
            { box = { 2901, 3466, 2907, 3476, 0 } },
          },
        },
        {
          id = "goDownstairsFromTop",
          when = {
            { box = { 2900, 3466, 2907, 3476, 1 } },
          },
        },
        {
          id = "enterHouse",
          when = {
            { has = 2409 },
          },
        },
        { id = "getKey", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "readDiary",
          when = {
            {
              ["not"] = { gte = 5, varbit = "BALLQUEST" },
            },
          },
        },
        {
          id = "killWitchsExperiment",
          when = {
            {
              all = {
                { box = { 2934, 3459, 2937, 3467, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "grabBall",
          when = {
            { box = { 2934, 3459, 2937, 3467, 0 } },
          },
        },
        {
          id = "enterShed",
          when = {
            {
              all = {
                { gte = 3, varbit = "BALLQUEST" },
                {
                  any = {
                    { box = { 2901, 3466, 2907, 3476, 0 } },
                    { box = { 2900, 3459, 2933, 3465, 0 } },
                    { box = { 2908, 3466, 2933, 3467, 0 } },
                    { box = { 2908, 3467, 2912, 3475, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFountain",
          when = {
            {
              all = {
                { gte = 3, varbit = "BALLQUEST" },
                {
                  any = {
                    { box = { 2901, 3466, 2907, 3476, 0 } },
                    { box = { 2900, 3459, 2933, 3465, 0 } },
                    { box = { 2908, 3466, 2933, 3467, 0 } },
                    { box = { 2908, 3467, 2912, 3475, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goBackUpstairs",
          when = {
            {
              all = {
                { gte = 3, varbit = "BALLQUEST" },
                {
                  any = {
                    { box = { 2903, 9870, 2909, 9878, 0 } },
                    { box = { 2897, 9870, 2902, 9878, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "useCheeseOnHole",
          when = {
            {
              all = {
                { box = { 2901, 3466, 2907, 3476, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goBackUpstairs",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2903, 9870, 2909, 9878, 0 } },
                    { box = { 2897, 9870, 2902, 9878, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot2",
          when = {
            {
              all = {
                { box = { 2897, 9870, 2902, 9878, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot",
          when = {
            { box = { 2897, 9870, 2902, 9878, 0 } },
          },
        },
        {
          id = "enterGate",
          when = {
            { box = { 2903, 9870, 2909, 9878, 0 } },
          },
        },
        {
          id = "goDownstairs",
          when = {
            { box = { 2901, 3466, 2907, 3476, 0 } },
          },
        },
        {
          id = "goDownstairsFromTop",
          when = {
            { box = { 2900, 3466, 2907, 3476, 1 } },
          },
        },
        {
          id = "enterHouse",
          when = {
            { has = 2409 },
          },
        },
        { id = "getKey", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "readDiary",
          when = {
            {
              ["not"] = { gte = 5, varbit = "BALLQUEST" },
            },
          },
        },
        {
          id = "killWitchsExperiment",
          when = {
            {
              all = {
                { box = { 2934, 3459, 2937, 3467, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "grabBall",
          when = {
            { box = { 2934, 3459, 2937, 3467, 0 } },
          },
        },
        {
          id = "enterShed",
          when = {
            {
              all = {
                { gte = 3, varbit = "BALLQUEST" },
                {
                  any = {
                    { box = { 2901, 3466, 2907, 3476, 0 } },
                    { box = { 2900, 3459, 2933, 3465, 0 } },
                    { box = { 2908, 3466, 2933, 3467, 0 } },
                    { box = { 2908, 3467, 2912, 3475, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFountain",
          when = {
            {
              all = {
                { gte = 3, varbit = "BALLQUEST" },
                {
                  any = {
                    { box = { 2901, 3466, 2907, 3476, 0 } },
                    { box = { 2900, 3459, 2933, 3465, 0 } },
                    { box = { 2908, 3466, 2933, 3467, 0 } },
                    { box = { 2908, 3467, 2912, 3475, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goBackUpstairs",
          when = {
            {
              all = {
                { gte = 3, varbit = "BALLQUEST" },
                {
                  any = {
                    { box = { 2903, 9870, 2909, 9878, 0 } },
                    { box = { 2897, 9870, 2902, 9878, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "useCheeseOnHole",
          when = {
            {
              all = {
                { box = { 2901, 3466, 2907, 3476, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goBackUpstairs",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2903, 9870, 2909, 9878, 0 } },
                    { box = { 2897, 9870, 2902, 9878, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot2",
          when = {
            {
              all = {
                { box = { 2897, 9870, 2902, 9878, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCupboardAndLoot",
          when = {
            { box = { 2897, 9870, 2902, 9878, 0 } },
          },
        },
        {
          id = "enterGate",
          when = {
            { box = { 2903, 9870, 2909, 9878, 0 } },
          },
        },
        {
          id = "goDownstairs",
          when = {
            { box = { 2901, 3466, 2907, 3476, 0 } },
          },
        },
        {
          id = "goDownstairsFromTop",
          when = {
            { box = { 2900, 3466, 2907, 3476, 1 } },
          },
        },
        {
          id = "enterHouse",
          when = {
            { has = 2409 },
          },
        },
        { id = "getKey", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "returnToBoy",
          when = {
            { has = 2407 },
          },
        },
        {
          id = "pickupBall",
          when = {
            { box = { 2934, 3459, 2937, 3467, 0 } },
          },
        },
        {
          id = "enterShedWithoutKey",
          when = {
            {
              any = {
                { box = { 2901, 3466, 2907, 3476, 0 } },
                { box = { 2900, 3459, 2933, 3465, 0 } },
                { box = { 2908, 3466, 2933, 3467, 0 } },
                { box = { 2908, 3467, 2912, 3475, 0 } },
              },
            },
          },
        },
        {
          id = "enterHouse",
          when = {
            { has = 2409 },
          },
        },
        {
          id = "goBackUpstairs",
          when = {
            {
              any = {
                { box = { 2903, 9870, 2909, 9878, 0 } },
                { box = { 2897, 9870, 2902, 9878, 0 } },
              },
            },
          },
        },
        {
          id = "goDownstairsFromTop",
          when = {
            { box = { 2900, 3466, 2907, 3476, 1 } },
          },
        },
        { id = "getKey", when = {} },
      },
      trackerValue = 6,
    },
  },
  spec = "1.0",
}
