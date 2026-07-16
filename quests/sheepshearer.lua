return {
  id = "sheep_shearer",
  title = "Sheep Shearer",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SHEEP" },
  itemsRequired = {
    { id = "BALL_OF_WOOL", name = "Balls of wool", quantity = 20 },
    { id = "SHEARS", name = "Shears" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "150 Crafting XP", "60 x Coins" },
  },
  sections = {
    {
      requirements = {
        { id = "BALL_OF_WOOL", name = "Balls of wool", quantity = 20 },
      },
      steps = {
        "startStep",
        "getSheers",
        "shearSheep",
        "climbStairsUp",
        "spinBalls",
        "climbStairsDown",
        "turnInBalls",
      },
      name = "Bring Fred Some Wool",
    },
  },
  stepDefs = {
    climbStairsDown = {
      id = "climbStairsDown",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 3204, 3207, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE" },
      },
      requires = {
        { id = "BALL_OF_WOOL", name = "Balls of wool", quantity = 20 },
      },
      text = "Climb down the staircase.",
    },
    climbStairsUp = {
      id = "climbStairsUp",
      highlights = {
        { coords = { 3204, 3207, 0 }, kind = "object", name = "LUMBRIDGE_STAIRCASE" },
      },
      requires = {
        { id = "WOOL", name = "Wool", quantity = 20 },
      },
      text = "Climb the Lumbridge Castle staircase to spin your wool into balls.",
    },
    getSheers = {
      id = "getSheers",
      highlights = {
        { coords = { 3190, 3273, 0 }, kind = "tile" },
      },
      requires = {
        { id = "SHEARS", name = "Shears" },
      },
      text = "Pick up the shears in Fred's house.",
    },
    shearSheep = {
      id = "shearSheep",
      highlights = {
        { coords = { 3194, 3291, 0 }, kind = "npc", name = "SHEEP" },
      },
      requires = {
        { id = "SHEARS", name = "Shears" },
        { id = "WOOL", name = "Wool", quantity = 20 },
      },
      text = "Shear sheep in the nearby field.",
    },
    spinBalls = {
      id = "spinBalls",
      highlights = {
        { coords = { 3209, 3212, 1 }, kind = "object", name = "SPINNINGWHEEL" },
      },
      requires = {
        { id = "WOOL", name = "Wool", quantity = 20 },
      },
      text = "Spin your wool into balls.",
    },
    startStep = {
      id = "startStep",
      dialog = { "I'm looking for a quest.", "Yes, okay. I can do that.", "Yes." },
      highlights = {
        { coords = { 3206, 3291, 0 }, kind = "npc", name = "FRED_THE_FARMER" },
      },
      text = "Talk to Fred the Farmer north of Lumbridge to start the quest.",
    },
    turnInBalls = {
      id = "turnInBalls",
      dialog = { "I need to talk to you about shearing these sheep!" },
      highlights = {
        { coords = { 3206, 3291, 0 }, kind = "npc", name = "FRED_THE_FARMER" },
      },
      requires = {
        { id = "BALL_OF_WOOL", name = "Balls of wool", quantity = 20 },
      },
      text = "Bring Fred your balls of wool (UNNOTED) to progress the quest.",
    },
  },
  steps = {
    { id = "startStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 17,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 18,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 19,
    },
    {
      rules = {
        {
          id = "climbStairsDown",
          when = {
            {
              all = {
                {
                  any = {
                    { has = "BALL_OF_WOOL", quantity = 20 },
                    {
                      all = {
                        {
                          ["not"] = { has = "WOOL" },
                        },
                        { has = "BALL_OF_WOOL" },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "turnInBalls",
          when = {
            {
              any = {
                { has = "BALL_OF_WOOL", quantity = 20 },
                {
                  all = {
                    {
                      ["not"] = { has = "WOOL" },
                    },
                    { has = "BALL_OF_WOOL" },
                  },
                },
              },
            },
          },
        },
        {
          id = "spinBalls",
          when = {
            {
              all = {
                {
                  any = {
                    { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                    {
                      all = {
                        { has = { "WOOL", "BALL_OF_WOOL" } },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { box = { 3200, 3205, 3220, 3232, 1 } },
              },
            },
          },
        },
        {
          id = "climbStairsUp",
          when = {
            {
              any = {
                { has = { "WOOL", "BALL_OF_WOOL" }, quantity = 20 },
                {
                  all = {
                    { has = { "WOOL", "BALL_OF_WOOL" } },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "shearSheep",
          when = {
            { has = "SHEARS" },
          },
        },
        { id = "getSheers", when = {} },
      },
      trackerValue = 20,
    },
  },
  spec = "1.0",
}
