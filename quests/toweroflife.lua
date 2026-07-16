return {
  id = "tower_of_life",
  title = "Tower Of Life",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TOL_MAIN" },
  itemsRequired = {
    { id = 1917, name = "Beer" },
    { id = 2347, name = "Hammer" },
    { id = 8794, name = "Saw" },
  },
  recommended = {
    items = {
      { id = 371, name = "Raw swordfish (for diary task)" },
      { id = 2138, name = "Raw chicken (for diary task)" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "1000 Construction XP", "500 Crafting XP", "500 Thieving XP", "Access to Creature Creation." },
  },
  sections = {
    {
      requirements = {
        { id = 8794, name = "Saw" },
        { id = 2347, name = "Hammer" },
        { id = 1917, name = "Beer" },
      },
      steps = { "topStep", "talkToBonafido" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 1917, name = "Beer" },
      },
      steps = {
        "talkToBlackeye",
        "talkToNoFingers",
        "pickpocketNoFingers",
        "getBeerForGuns",
        "talkToGuns",
        "getTrousers",
        "talkToBonafidoWithOutfit",
      },
      name = "Get the Builders' outfit",
    },
    {
      requirements = {
        { id = 8794, name = "Saw" },
        { id = 2347, name = "Hammer" },
      },
      steps = {
        "enterTower",
        "buildPressureMachine",
        "solvePressureMachinePuzzle",
        "buildPipeMachine",
        "solvePipeMachinePuzzle",
        "buildCage",
        "solveCagePuzzle",
      },
      name = "Fix the tower",
    },
    {
      steps = {
        "talkToEffigyAgain",
        "followTheAlchemists",
        "confrontEffigy",
        "confrontTheHomunculus",
        "scareTheAlchemists",
        "talkToHomunculusInDungeon",
      },
      name = "The Alchemists' Secret",
    },
  },
  shared = {
    fixCage = {
      rules = {
        {
          id = "solveCagePuzzle",
          when = {
            { eq = 1, varbit = "TOL_CAGE_PROG" },
          },
        },
        {
          id = "buildCage",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 10870, quantity = 4 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 3 } },
                    { box = { 2645, 3213, 2653, 3223, 3 } },
                    { box = { 2644, 3214, 2654, 3222, 3 } },
                    { box = { 2643, 3215, 2655, 3221, 3 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbUpToFloor3",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 10870, quantity = 4 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 2 } },
                    { box = { 2645, 3213, 2653, 3223, 2 } },
                    { box = { 2644, 3214, 2654, 3222, 2 } },
                    { box = { 2643, 3215, 2655, 3221, 2 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbUpToFloor2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 10870, quantity = 4 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 1 } },
                    { box = { 2645, 3213, 2653, 3223, 1 } },
                    { box = { 2644, 3214, 2654, 3222, 1 } },
                    { box = { 2643, 3215, 2655, 3221, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbUpToFloor1",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 10870, quantity = 4 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 0 } },
                    { box = { 2645, 3213, 2653, 3223, 0 } },
                    { box = { 2644, 3214, 2654, 3222, 0 } },
                    { box = { 2643, 3215, 2655, 3221, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownToGround",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbDownToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          id = "climbDownToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        {
          id = "fixCageGetFluid",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fixCageGetBars", when = {} },
      },
    },
    fixPipeMachine = {
      rules = {
        {
          id = "solvePipeMachinePuzzle",
          when = {
            { eq = 1, varbit = "TOL_PIPE_PROG" },
          },
        },
        {
          id = "buildPipeMachine",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 10866, quantity = 6 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 2 } },
                    { box = { 2645, 3213, 2653, 3223, 2 } },
                    { box = { 2644, 3214, 2654, 3222, 2 } },
                    { box = { 2643, 3215, 2655, 3221, 2 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownToFloor2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 10866, quantity = 6 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 3 } },
                    { box = { 2645, 3213, 2653, 3223, 3 } },
                    { box = { 2644, 3214, 2654, 3222, 3 } },
                    { box = { 2643, 3215, 2655, 3221, 3 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbUpToFloor2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 10866, quantity = 6 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 1 } },
                    { box = { 2645, 3213, 2653, 3223, 1 } },
                    { box = { 2644, 3214, 2654, 3222, 1 } },
                    { box = { 2643, 3215, 2655, 3221, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbUpToFloor1",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 10866, quantity = 6 },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 0 } },
                    { box = { 2645, 3213, 2653, 3223, 0 } },
                    { box = { 2644, 3214, 2654, 3222, 0 } },
                    { box = { 2643, 3215, 2655, 3221, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownToGround",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbDownToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          id = "climbDownToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        {
          id = "fixPipeMachineGetRivets",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "fixPipeMachineGetRings",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fixPipeMachineGetPipes", when = {} },
      },
    },
    fixPressureMachine = {
      rules = {
        {
          id = "solvePressureMachinePuzzle",
          when = {
            { eq = 1, varbit = "TOL_PRES_PROG" },
          },
        },
        {
          id = "buildPressureMachine",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 1 } },
                    { box = { 2645, 3213, 2653, 3223, 1 } },
                    { box = { 2644, 3214, 2654, 3222, 1 } },
                    { box = { 2643, 3215, 2655, 3221, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownToFloor1",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 2 } },
                    { box = { 2645, 3213, 2653, 3223, 2 } },
                    { box = { 2644, 3214, 2654, 3222, 2 } },
                    { box = { 2643, 3215, 2655, 3221, 2 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownToFloor2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 3 } },
                    { box = { 2645, 3213, 2653, 3223, 3 } },
                    { box = { 2644, 3214, 2654, 3222, 3 } },
                    { box = { 2643, 3215, 2655, 3221, 3 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbUpToFloor1",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 0 } },
                    { box = { 2645, 3213, 2653, 3223, 0 } },
                    { box = { 2644, 3214, 2654, 3222, 0 } },
                    { box = { 2643, 3215, 2655, 3221, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownToGround",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbDownToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          id = "climbDownToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        {
          id = "fixPressureMachineGetWheels",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "fixPressureMachineGetBalls",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fixPressureMachineGetSheets", when = {} },
      },
    },
    getBoots = {
      rules = {
        {
          id = "pickpocketNoFingers",
          when = {
            { eq = 1, varbit = "TOL_NOFINGERS_ASKED" },
          },
        },
        { id = "talkToNoFingers", when = {} },
      },
    },
    getShirt = {
      rules = {
        {
          id = "talkToGuns",
          when = {
            { has = 1917 },
          },
        },
        { id = "getBeerForGuns", when = {} },
      },
    },
  },
  stepDefs = {
    buildCage = {
      id = "buildCage",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2649, 3218, 3 }, kind = "object", name = "TOL_CAGE_MULTI" },
      },
      substeps = {
        { id = "fixCageGetBars" },
        { id = "fixCageGetFluid" },
        { id = "climbUpToFloor1" },
        { id = "climbUpToFloor2" },
        { id = "climbUpToFloor3" },
        { id = "climbDownToGround" },
        { id = "climbDownToFloor1" },
        { id = "climbDownToFloor2" },
      },
      text = "Build the cage.",
    },
    buildPipeMachine = {
      id = "buildPipeMachine",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2650, 3214, 2 }, kind = "object", name = "TOL_PIPE_MACHINE_MULTI" },
      },
      substeps = {
        { id = "fixPipeMachineGetPipes" },
        { id = "fixPipeMachineGetRings" },
        { id = "fixPipeMachineGetRivets" },
        { id = "climbUpToFloor1" },
        { id = "climbUpToFloor2" },
        { id = "climbUpToFloor3" },
        { id = "climbDownToGround" },
        { id = "climbDownToFloor1" },
        { id = "climbDownToFloor2" },
      },
      text = "Build the Pipe Machine.",
    },
    buildPressureMachine = {
      id = "buildPressureMachine",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2649, 3223, 1 }, kind = "object", name = "TOL_PRESSURE_MACHINE01" },
      },
      requires = {
        { id = 8794, name = "Saw" },
        { id = 2347, name = "Hammer" },
      },
      substeps = {
        { id = "fixPressureMachineGetSheets" },
        { id = "fixPressureMachineGetBalls" },
        { id = "fixPressureMachineGetWheels" },
        { id = "climbUpToFloor1" },
        { id = "climbUpToFloor2" },
        { id = "climbUpToFloor3" },
        { id = "climbDownToGround" },
        { id = "climbDownToFloor1" },
        { id = "climbDownToFloor2" },
      },
      text = "Build the Pressure Machine.",
    },
    climbBackDownToFloor1 = {
      id = "climbBackDownToFloor1",
      highlights = {
        { coords = { 2653, 3220, 2 }, kind = "object", name = "TOL_GAPFILL01" },
      },
      text = "Go back downstairs.",
    },
    climbBackDownToFloor2 = {
      id = "climbBackDownToFloor2",
      highlights = {
        { coords = { 2647, 3221, 3 }, kind = "object", name = "AREA_SANGUINE_GHETTO_LADDER_DOWN" },
      },
      text = "Go back downstairs.",
    },
    climbBackDownToGround = {
      id = "climbBackDownToGround",
      highlights = {
        { coords = { 2645, 3220, 1 }, kind = "object", name = "TOL_GAPFILL01" },
      },
      text = "Go back downstairs.",
    },
    climbBackUpToFloor1 = {
      id = "climbBackUpToFloor1",
      highlights = {
        { coords = { 2645, 3220, 0 }, kind = "object", name = "TOL_STAIRS01" },
      },
      text = "Go back upstairs.",
    },
    climbBackUpToFloor2 = {
      id = "climbBackUpToFloor2",
      highlights = {
        { coords = { 2653, 3220, 1 }, kind = "object", name = "TOL_STAIRS01" },
      },
      text = "Go back upstairs.",
    },
    climbBackUpToFloor3 = {
      id = "climbBackUpToFloor3",
      highlights = {
        { coords = { 2647, 3221, 2 }, kind = "object", name = "AREA_SANGUINE_GHETTO_LADDER_UP" },
      },
      text = "Go back upstairs.",
    },
    climbDownToFloor1 = {
      id = "climbDownToFloor1",
      highlights = {
        { coords = { 2653, 3220, 2 }, kind = "object", name = "TOL_GAPFILL01" },
      },
      text = "Go downstairs.",
    },
    climbDownToFloor2 = {
      id = "climbDownToFloor2",
      highlights = {
        { coords = { 2647, 3221, 3 }, kind = "object", name = "AREA_SANGUINE_GHETTO_LADDER_DOWN" },
      },
      text = "Go downstairs.",
    },
    climbDownToGround = {
      id = "climbDownToGround",
      highlights = {
        { coords = { 2645, 3220, 1 }, kind = "object", name = "TOL_GAPFILL01" },
      },
      text = "Go downstairs.",
    },
    climbUpToFloor1 = {
      id = "climbUpToFloor1",
      highlights = {
        { coords = { 2645, 3220, 0 }, kind = "object", name = "TOL_STAIRS01" },
      },
      text = "Go upstairs.",
    },
    climbUpToFloor2 = {
      id = "climbUpToFloor2",
      highlights = {
        { coords = { 2653, 3220, 1 }, kind = "object", name = "TOL_STAIRS01" },
      },
      text = "Go upstairs.",
    },
    climbUpToFloor3 = {
      id = "climbUpToFloor3",
      highlights = {
        { coords = { 2647, 3221, 2 }, kind = "object", name = "AREA_SANGUINE_GHETTO_LADDER_UP" },
      },
      text = "Go upstairs.",
    },
    confrontEffigy = {
      id = "confrontEffigy",
      rules = {
        {
          id = "climbBackDownToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToGround",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        { id = "talkToEffigyAgain", when = {} },
      },
      text = "Confront the alchemists.",
    },
    confrontTheHomunculus = {
      id = "confrontTheHomunculus",
      rules = {
        {
          id = "climbBackUpToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor3",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          dialog = {
            "With the aid of 5 fire runes.",
            "With the help of the magical dragonstones!",
            "Runecraft, enchant jewellery, perform alchemy.",
            "Turn them into bananas or peaches!",
            "Depends where you are headed, but teleport spells are a safe bet.",
            "Yes, you can make magic potions to boost your skills.",
            "By harnessing the power of the gods!",
            "Yep, you can use the Telekinetic Grab spell.",
            "Through the power of alchemy.",
            "You have special powers - no surprise seeing how you were created.",
            "How about Magic and Runecrafting?",
            "Can't see why not, anything is possible.",
            "Your very existense speaks of mystical forces.",
            "Magic.",
          },
          highlights = {
            { coords = { 2649, 3218, 3 }, kind = "npc", name = "TOL_HOMONCULUS_CAGE_BROKEN" },
          },
          text = "Talk to the homunculus.",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        { id = "enterTowerAgain", when = {} },
      },
      text = "Confront the homunculus.",
    },
    enterTower = {
      id = "enterTower",
      highlights = {
        { coords = { 2649, 3225, 0 }, kind = "object", name = "TOL_TOWER_WALL_DOOR" },
      },
      requires = {
        { id = 10862, name = "Hard Hat" },
        { name = "Builder's Shirt" },
        { name = "Builder's Trousers" },
        { name = "Builder's Boots" },
      },
      text = "Enter the tower.",
    },
    enterTowerAgain = {
      id = "enterTowerAgain",
      highlights = {
        { coords = { 2649, 3225, 0 }, kind = "object", name = "TOL_TOWER_WALL_DOOR" },
      },
      text = "Go back into the tower.",
    },
    fixCageGetBars = {
      id = "fixCageGetBars",
      highlights = {
        { coords = { 2650, 3212, 0 }, kind = "object", name = "TOL_CRATE10" },
      },
      text = "Get 5 Metal bars.",
    },
    fixCageGetFluid = {
      id = "fixCageGetFluid",
      highlights = {
        { coords = { 2651, 3213, 0 }, kind = "object", name = "TOL_CRATE08" },
      },
      text = "Get 4 Binding fluid.",
    },
    fixPipeMachineGetPipes = {
      id = "fixPipeMachineGetPipes",
      highlights = {
        { coords = { 2648, 3222, 0 }, kind = "object", name = "TOL_CRATE02" },
      },
      text = "Get 4 Pipes.",
    },
    fixPipeMachineGetRings = {
      id = "fixPipeMachineGetRings",
      highlights = {
        { coords = { 2652, 3222, 0 }, kind = "object", name = "TOL_CRATE03" },
      },
      text = "Get 5 Pipe rings.",
    },
    fixPipeMachineGetRivets = {
      id = "fixPipeMachineGetRivets",
      highlights = {
        { coords = { 2654, 3220, 0 }, kind = "object", name = "TOL_CRATE04" },
      },
      text = "Get 6 Rivets.",
    },
    fixPressureMachineGetBalls = {
      id = "fixPressureMachineGetBalls",
      highlights = {
        { coords = { 2644, 3216, 0 }, kind = "object", name = "TOL_CRATE07" },
      },
      text = "Get 4 Coloured balls.",
    },
    fixPressureMachineGetSheets = {
      id = "fixPressureMachineGetSheets",
      highlights = {
        { coords = { 2643, 3219, 0 }, kind = "object", name = "TOL_CRATE06" },
      },
      text = "Get 3 Metal sheets.",
    },
    fixPressureMachineGetWheels = {
      id = "fixPressureMachineGetWheels",
      highlights = {
        { coords = { 2655, 3217, 0 }, kind = "object", name = "TOL_CRATE05" },
      },
      text = "Get 4 Valve wheels.",
    },
    followTheAlchemists = {
      id = "followTheAlchemists",
      rules = {
        {
          id = "climbBackUpToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor3",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        { id = "enterTowerAgain", when = {} },
      },
      text = "Follow the alchemists.",
    },
    getBeerForGuns = {
      id = "getBeerForGuns",
      requires = {
        { id = 1917, name = "Beer" },
      },
      text = "Get a Beer for 'The Guns'.",
    },
    getTrousers = {
      id = "getTrousers",
      highlights = {
        { kind = "object", name = "TOL_PLANT4" },
      },
      info = { "(Hint: try the south-east bushes first)." },
      text = "Search the bushes to the south for some Builder's Trousers.",
    },
    pickpocketNoFingers = {
      id = "pickpocketNoFingers",
      highlights = {
        { coords = { 2645, 3224, 0 }, kind = "npc", name = "TOL_NPC_BUILDER02" },
      },
      text = "Pickpocket 'No fingers'.",
    },
    scareTheAlchemists = {
      id = "scareTheAlchemists",
      rules = {
        {
          id = "climbBackDownToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToGround",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        { id = "talkToEffigyAgain", when = {} },
      },
      text = "Scare the alchemists.",
    },
    solveCagePuzzle = { id = "solveCagePuzzle", text = "Assemble the cage." },
    solvePipeMachinePuzzle = {
      id = "solvePipeMachinePuzzle",
      text = "Calibrate the pipe machine. Select pipe pieces on the right side of the UI to see where to put them.",
    },
    solvePressureMachinePuzzle = { id = "solvePressureMachinePuzzle", text = "Click the wheels to calibrate the machine" },
    talkToBlackeye = {
      id = "talkToBlackeye",
      dialog = { 3, "Three", 1, "Torn curtains", 2, "10 clay pieces" },
      highlights = {
        { kind = "npc", name = "TOL_NPC_BUILDER01" },
      },
      text = "Get the Hard Hat from 'Black-eye'.",
    },
    talkToBonafido = {
      id = "talkToBonafido",
      highlights = {
        { coords = { 2651, 3228, 0 }, kind = "npc", name = "TOL_NPC_BARRY01" },
      },
      text = "Talk to Bonafido.",
    },
    talkToBonafidoWithOutfit = {
      id = "talkToBonafidoWithOutfit",
      dialog = {
        2,
        "Tea",
        3,
        "Whistle for attention",
        1,
        "Your legs are getting a bit cold",
        2,
        "Carry on, it'll fix itself",
      },
      highlights = {
        { kind = "npc", name = "TOL_NPC_BARRY01" },
      },
      requires = {
        { id = 10862, name = "Hard Hat" },
        { name = "Builder's Shirt" },
        { name = "Builder's Trousers" },
        { name = "Builder's Boots" },
      },
      text = "Speak to Bonafido wearing the Builder's outfit.",
    },
    talkToEffigyAgain = {
      id = "talkToEffigyAgain",
      highlights = {
        { coords = { 2637, 3218, 0 }, kind = "npc", name = "TOL_NPC_EFERGY01" },
      },
      substeps = {
        { id = "climbBackDownToGround" },
        { id = "climbBackDownToFloor1" },
        { id = "climbBackDownToFloor2" },
      },
      text = "Go back and talk to Effigy.",
    },
    talkToGuns = {
      id = "talkToGuns",
      highlights = {
        { coords = { 2643, 3226, 0 }, kind = "npc", name = "TOL_NPC_BUILDER04" },
      },
      text = "Talk to 'The Guns'.",
    },
    talkToHomunculusInDungeon = {
      id = "talkToHomunculusInDungeon",
      rules = {
        {
          highlights = {
            { coords = { 3040, 4400, 0 }, kind = "npc", name = "TOL_HOMONCULUS_NOCAGE" },
          },
          text = "Talk to the homunculus.",
          when = {
            { box = { 3010, 4354, 3068, 4412, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2648, 3212, 0 }, kind = "object", name = "TOL_TRAPDOOR_MULTI" },
          },
          text = "Go downstairs.",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        { id = "enterTower", when = {} },
      },
      text = "Talk to the homunculus in the basement.",
    },
    talkToNoFingers = {
      id = "talkToNoFingers",
      highlights = {
        { coords = { 2645, 3224, 0 }, kind = "npc", name = "TOL_NPC_BUILDER02" },
      },
      text = "Talk to 'No fingers'.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Sure, why not." },
      highlights = {
        { coords = { 2637, 3218, 0 }, kind = "npc", name = "TOL_NPC_EFERGY01" },
      },
      text = "Talk to Effigy outside the Tower of Life.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToBonafido", trackerValue = 2 },
    {
      rules = {
        {
          id = "talkToBonafidoWithOutfit",
          when = {
            {
              all = {
                { has = 10862 },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getTrousers",
          when = {
            {
              all = {
                { has = 10862 },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getShirt",
          when = {
            {
              all = {
                { has = 10862 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "getBoots",
          when = {
            { has = 10862 },
          },
        },
        { id = "talkToBlackeye", when = {} },
      },
      trackerValue = 4,
    },
    { id = "enterTower", trackerValue = 6 },
    {
      rules = {
        {
          id = "climbBackDownToGround",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOL_CAGE_STATE" },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 1 } },
                    { box = { 2645, 3213, 2653, 3223, 1 } },
                    { box = { 2644, 3214, 2654, 3222, 1 } },
                    { box = { 2643, 3215, 2655, 3221, 1 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbBackDownToFloor1",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOL_CAGE_STATE" },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 2 } },
                    { box = { 2645, 3213, 2653, 3223, 2 } },
                    { box = { 2644, 3214, 2654, 3222, 2 } },
                    { box = { 2643, 3215, 2655, 3221, 2 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbBackDownToFloor2",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOL_CAGE_STATE" },
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 3 } },
                    { box = { 2645, 3213, 2653, 3223, 3 } },
                    { box = { 2644, 3214, 2654, 3222, 3 } },
                    { box = { 2643, 3215, 2655, 3221, 3 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToEffigyAgain",
          when = {
            { eq = 1, varbit = "TOL_CAGE_STATE" },
          },
        },
        {
          ["goto"] = "fixCage",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 0 } },
                    { box = { 2645, 3213, 2653, 3223, 0 } },
                    { box = { 2644, 3214, 2654, 3222, 0 } },
                    { box = { 2643, 3215, 2655, 3221, 0 } },
                  },
                },
                { eq = 2, varbit = "TOL_PRES_PROG" },
                { eq = 2, varbit = "TOL_PIPE_PROG" },
              },
            },
          },
        },
        {
          ["goto"] = "fixPipeMachine",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2646, 3212, 2652, 3224, 0 } },
                    { box = { 2645, 3213, 2653, 3223, 0 } },
                    { box = { 2644, 3214, 2654, 3222, 0 } },
                    { box = { 2643, 3215, 2655, 3221, 0 } },
                  },
                },
                { eq = 2, varbit = "TOL_PRES_PROG" },
              },
            },
          },
        },
        {
          ["goto"] = "fixPressureMachine",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        { id = "enterTower", when = {} },
      },
      trackerValue = 8,
    },
    {
      id = "followTheAlchemists",
      rules = {
        {
          id = "climbBackUpToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor3",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        { id = "enterTowerAgain", when = {} },
      },
      text = "Follow the alchemists.",
      trackerValue = 10,
    },
    {
      id = "confrontEffigy",
      rules = {
        {
          id = "climbBackDownToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToGround",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        { id = "talkToEffigyAgain", when = {} },
      },
      text = "Confront the alchemists.",
      trackerValue = 11,
    },
    {
      id = "confrontTheHomunculus",
      rules = {
        {
          id = "climbBackUpToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor3",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          dialog = {
            "With the aid of 5 fire runes.",
            "With the help of the magical dragonstones!",
            "Runecraft, enchant jewellery, perform alchemy.",
            "Turn them into bananas or peaches!",
            "Depends where you are headed, but teleport spells are a safe bet.",
            "Yes, you can make magic potions to boost your skills.",
            "By harnessing the power of the gods!",
            "Yep, you can use the Telekinetic Grab spell.",
            "Through the power of alchemy.",
            "You have special powers - no surprise seeing how you were created.",
            "How about Magic and Runecrafting?",
            "Can't see why not, anything is possible.",
            "Your very existense speaks of mystical forces.",
            "Magic.",
          },
          highlights = {
            { coords = { 2649, 3218, 3 }, kind = "npc", name = "TOL_HOMONCULUS_CAGE_BROKEN" },
          },
          text = "Talk to the homunculus.",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        { id = "enterTowerAgain", when = {} },
      },
      text = "Confront the homunculus.",
      trackerValue = 12,
    },
    {
      id = "confrontTheHomunculus",
      rules = {
        {
          id = "climbBackUpToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        {
          id = "climbBackUpToFloor3",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          dialog = {
            "With the aid of 5 fire runes.",
            "With the help of the magical dragonstones!",
            "Runecraft, enchant jewellery, perform alchemy.",
            "Turn them into bananas or peaches!",
            "Depends where you are headed, but teleport spells are a safe bet.",
            "Yes, you can make magic potions to boost your skills.",
            "By harnessing the power of the gods!",
            "Yep, you can use the Telekinetic Grab spell.",
            "Through the power of alchemy.",
            "You have special powers - no surprise seeing how you were created.",
            "How about Magic and Runecrafting?",
            "Can't see why not, anything is possible.",
            "Your very existense speaks of mystical forces.",
            "Magic.",
          },
          highlights = {
            { coords = { 2649, 3218, 3 }, kind = "npc", name = "TOL_HOMONCULUS_CAGE_BROKEN" },
          },
          text = "Talk to the homunculus.",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        { id = "enterTowerAgain", when = {} },
      },
      text = "Confront the homunculus.",
      trackerValue = 14,
    },
    {
      id = "scareTheAlchemists",
      rules = {
        {
          id = "climbBackDownToFloor2",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 3 } },
                { box = { 2645, 3213, 2653, 3223, 3 } },
                { box = { 2644, 3214, 2654, 3222, 3 } },
                { box = { 2643, 3215, 2655, 3221, 3 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToFloor1",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 2 } },
                { box = { 2645, 3213, 2653, 3223, 2 } },
                { box = { 2644, 3214, 2654, 3222, 2 } },
                { box = { 2643, 3215, 2655, 3221, 2 } },
              },
            },
          },
        },
        {
          id = "climbBackDownToGround",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 1 } },
                { box = { 2645, 3213, 2653, 3223, 1 } },
                { box = { 2644, 3214, 2654, 3222, 1 } },
                { box = { 2643, 3215, 2655, 3221, 1 } },
              },
            },
          },
        },
        { id = "talkToEffigyAgain", when = {} },
      },
      text = "Scare the alchemists.",
      trackerValue = 16,
    },
    {
      id = "talkToHomunculusInDungeon",
      rules = {
        {
          highlights = {
            { coords = { 3040, 4400, 0 }, kind = "npc", name = "TOL_HOMONCULUS_NOCAGE" },
          },
          text = "Talk to the homunculus.",
          when = {
            { box = { 3010, 4354, 3068, 4412, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2648, 3212, 0 }, kind = "object", name = "TOL_TRAPDOOR_MULTI" },
          },
          text = "Go downstairs.",
          when = {
            {
              any = {
                { box = { 2646, 3212, 2652, 3224, 0 } },
                { box = { 2645, 3213, 2653, 3223, 0 } },
                { box = { 2644, 3214, 2654, 3222, 0 } },
                { box = { 2643, 3215, 2655, 3221, 0 } },
              },
            },
          },
        },
        { id = "enterTower", when = {} },
      },
      text = "Talk to the homunculus in the basement.",
      trackerValue = 17,
    },
  },
  spec = "1.0",
}
