return {
  id = "clock_tower",
  title = "Clock Tower",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "COGQUEST" },
  itemsRequired = {
    { id = 1929, name = "Bucket of Water or a pair of ice gloves or smiths gloves(i)" },
  },
  recommended = {
    items = {
      { id = 48227, name = "Stamina Potions" },
      { name = "Ardougne Cloak to teleport to monastery" },
    },
  },
  enemies = {
    { name = "Able to survive a hit or 2 from an Ogre (level 53)" },
  },
  rewards = { questPoints = 0, experience = {}, other = { "1 Quest Point", "500 x Coins" } },
  sections = {
    { steps = { "topStep", "syncStep" }, name = "Getting Started" },
    {
      steps = { "goToBasementForRed", "pickUpRedCog", "goToGroundFloorWithRedCog" },
      name = "Obtaining the red cog",
    },
    {
      requirements = {
        {
          id = -1,
          name = "There's a bucket and a well and just next to brother cedric for the black cog",
          quantity = -1,
        },
      },
      steps = { "getBucket", "goToBasementForBlue", "pushWall", "pickUpBlueCog", "goToFirstFloorWithBlueCog" },
      name = "Obtaining the blue cog",
    },
    {
      requirements = {
        { id = 1929, name = "Bucket of Water or a pair of ice gloves or smiths gloves(i)" },
      },
      steps = { "goToBasementForBlack", "pickupBlackCog", "goToBasementWithBlackCog" },
      name = "Obtaining the black cog",
    },
    {
      steps = {
        "goToBasementForWhite",
        "pickUpRatPoison",
        "pullFirstLever",
        "ratPoisonFood",
        "westernGate",
        "pickUpWhiteCog",
        "goToSecondFloorWithWhiteCog",
      },
      name = "Obtaining the white cog",
    },
    { steps = { "goFinishQuest" }, name = "Finishing off" },
  },
  shared = {
    getBlackCog = {
      rules = {
        {
          ["goto"] = "goToBasementWithBlackCog",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickupBlackCog",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        { ["goto"] = "goToBasementForBlack", when = {} },
      },
    },
    getBlueCog = {
      rules = {
        {
          ["goto"] = "goToFirstFloorWithBlueCog",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpBlueCog",
          when = {
            { box = { 2571, 9630, 2575, 9633, 0 } },
          },
        },
        {
          id = "pushWall",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
              },
            },
          },
        },
        {
          id = "fillBucket",
          when = {
            {
              all = {
                {
                  ["not"] = { has = 1929 },
                },
                { has = 1925 },
                {
                  ["not"] = {
                    any = {
                      { widget = { "i have successfully placed the black cog on its spindle" } },
                      { dialog = "" },
                    },
                    once = true,
                  },
                },
              },
            },
          },
        },
        {
          id = "getBucket",
          when = {
            {
              all = {
                {
                  ["not"] = { has = 1929 },
                },
                {
                  ["not"] = {
                    any = {
                      { widget = { "i have successfully placed the black cog on its spindle" } },
                      { dialog = "" },
                    },
                    once = true,
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "goToBasementForBlue", when = {} },
      },
    },
    getRedCog = {
      rules = {
        {
          ["goto"] = "goToGroundFloorWithRedCog",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "pickUpRedCog",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        { ["goto"] = "goToBasementForRed", when = {} },
      },
    },
    getWhiteCog = {
      rules = {
        {
          highlights = {
            { coords = { 2575, 9655, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
          },
          text = "Head up the ladder.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2000, 9573, 3000, 9700, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "goToSecondFloorWithWhiteCog",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpWhiteCog",
          when = {
            {
              all = {
                { box = { 2000, 9573, 3000, 9700, 0 } },
                { UNSUPPORTED = true },
                { dialog = "The rats swarm towards the poisoned food..." },
              },
            },
          },
        },
        {
          id = "ratPoisonFood",
          when = {
            {
              all = {
                { box = { 2000, 9573, 3000, 9700, 0 } },
                { has = 24 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pullFirstLever",
          when = {
            {
              all = {
                { box = { 2000, 9573, 3000, 9700, 0 } },
                { has = 24 },
              },
            },
          },
        },
        {
          id = "pickUpRatPoison",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        { ["goto"] = "goToBasementForWhite", when = {} },
      },
    },
    goFinishQuest = {
      rules = {
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        {
          id = "climbFromFirstFloorToGround",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        {
          id = "redCogOnRedSpindle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "finishQuest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "step_1", when = {} },
      },
      text = "Talk to Brother Kojo in the Clock Tower for your reward.",
    },
    goToBasementForBlack = {
      rules = {
        { ["goto"] = "goToBasementSteps", when = {} },
      },
      text = "Enter the Clock Tower basement for the black cog.",
    },
    goToBasementForBlue = {
      rules = {
        { ["goto"] = "goToCellSteps", when = {} },
      },
      text = "Climb down the ladder to the east of the Clock Tower, next to Brother Cedric.",
    },
    goToBasementForRed = {
      rules = {
        { ["goto"] = "goToBasementSteps", when = {} },
      },
      text = "Enter the Clock Tower basement for the red cog.",
    },
    goToBasementForWhite = {
      rules = {
        { ["goto"] = "goToBasementSteps", when = {} },
      },
      text = "Enter the Clock Tower basement for the white cog.",
    },
    goToBasementSteps = {
      rules = {
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        {
          id = "climbFromFirstFloorToGround",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2566, 3242, 0 }, kind = "object", name = "LADDER_CELLAR" },
          },
          text = "",
          when = {},
        },
      },
    },
    goToBasementWithBlackCog = {
      rules = {
        {
          highlights = {
            { coords = { 2570, 9642, 0 }, kind = "object", name = "BROKECLOCKPOLE_BLACK" },
          },
          requires = {
            { name = "Black Cog" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2000, 9573, 3000, 9700, 0 } },
                {
                  ["not"] = {
                    any = {
                      { box = { 2614, 9625, 2622, 9662, 0 } },
                      { box = { 2611, 9647, 2613, 9661, 0 } },
                      { box = { 2596, 9600, 2613, 9631, 0 } },
                      { box = { 2580, 9600, 9595, 9603, 0 } },
                      { box = { 2580, 9600, 2580, 9628, 0 } },
                      { box = { 2576, 9629, 2580, 9631, 0 } },
                      { box = { 2571, 9630, 2575, 9633, 0 } },
                    },
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "goToBasementSteps", when = {} },
      },
      text = "Place the black cog on the peg in the basement.",
    },
    goToCellSteps = {
      rules = {
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        {
          id = "climbFromFirstFloorToGround",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2621, 3261, 0 }, kind = "object", name = "LADDER_CELLAR" },
          },
          text = "",
          when = {},
        },
      },
    },
    goToFirstFloor = {
      rules = {
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        { id = "climbToFirstFloor", when = {} },
      },
    },
    goToFirstFloorWithBlueCog = {
      rules = {
        {
          highlights = {
            { coords = { 2569, 3240, 1 }, kind = "object", name = "BROKECLOCKPOLE_BLUE" },
          },
          requires = {
            { name = "Blue Cog" },
          },
          text = "Use the blue cog on the blue spindle.",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        { ["goto"] = "goToFirstFloor", when = {} },
      },
      text = "Place the blue cog on the peg on the first floor.",
    },
    goToGroundFloorWithRedCog = {
      rules = {
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        {
          id = "climbFromFirstFloorToGround",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        {
          id = "redCogOnRedSpindle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "finishQuest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "step_1", when = {} },
      },
      text = "Place the red cog on the peg on the ground floor.",
    },
    goToSecondFloor = {
      rules = {
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          dialog = { "Climb up the stairs." },
          highlights = {
            { coords = { 2573, 3241, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE" },
          },
          text = "",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        { id = "climbToFirstFloor", when = {} },
      },
    },
    goToSecondFloorWithWhiteCog = {
      rules = {
        {
          highlights = {
            { coords = { 2567, 3241, 2 }, kind = "object", name = "BROKECLOCKPOLE_WHITE" },
          },
          requires = {
            { name = "White Cog" },
          },
          text = "",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        { ["goto"] = "goToSecondFloor", when = {} },
      },
      text = "Place the white cog on the peg on the second floor.",
    },
  },
  stepDefs = {
    climbCellLadder = {
      id = "climbCellLadder",
      highlights = {
        { coords = { 2572, 9631, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "",
    },
    climbFromFirstFloorToGround = {
      id = "climbFromFirstFloorToGround",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 2573, 3241, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE" },
      },
      text = "",
    },
    climbFromSecondFloorToFirst = {
      id = "climbFromSecondFloorToFirst",
      highlights = {
        { coords = { 2572, 3241, 2 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "",
    },
    climbToFirstFloor = {
      id = "climbToFirstFloor",
      highlights = {
        { coords = { 2573, 3241, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "",
    },
    climbToGroundFloorFromBasement = {
      id = "climbToGroundFloorFromBasement",
      highlights = {
        { coords = { 2566, 9642, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "",
    },
    fillBucket = {
      id = "fillBucket",
      highlights = {
        { coords = { 2612, 3254, 0 }, kind = "object", name = "WELL" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Get the bucket next to Brother Cedric, north of the monastery, and fill it up on the well next to it for the Black cog step. If you have other plans for the black cog, you can ignore this step by going down the nearby ladder.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2570, 3245, 0 }, kind = "npc", name = "BROTHER_KOJO" },
      },
      text = "",
    },
    getBucket = {
      id = "getBucket",
      highlights = {
        { coords = { 2616, 3255, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      substeps = {
        { id = "fillBucket" },
      },
      text = "Get the bucket next to Brother Cedric, north of the monastery, and fill it up on the well next to it for the Black cog step. If you have other plans for the black cog, you can ignore this step by going down the nearby ladder.",
    },
    pickUpBlueCog = {
      id = "pickUpBlueCog",
      highlights = {
        { coords = { 2574, 9633, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Blue Cog" },
      },
      text = "Pick up the blue cog.",
    },
    pickUpRatPoison = {
      id = "pickUpRatPoison",
      highlights = {
        { coords = { 2564, 9662, 0 }, kind = "tile" },
      },
      requires = {
        { id = 24, name = "Rat Poison" },
      },
      text = "Pick up the rat poison in the north west of the dungeon.",
    },
    pickUpRedCog = {
      id = "pickUpRedCog",
      highlights = {
        { coords = { 2583, 9613, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Red Cog" },
      },
      text = "Go through the south east door and pick up the red cog.",
    },
    pickUpWhiteCog = {
      id = "pickUpWhiteCog",
      highlights = {
        { coords = { 2577, 9655, 0 }, kind = "tile" },
      },
      requires = {
        { name = "White Cog" },
      },
      text = "Pick up the white cog.",
    },
    pickupBlackCog = {
      id = "pickupBlackCog",
      highlights = {
        { coords = { 2613, 9639, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1929, name = "Bucket of Water or a pair of ice gloves or smiths gloves(i)" },
        { name = "Black Cog" },
      },
      text = "Enter the north east door, and pick up the black cog with a bucket of water, alternatively you can equip ice gloves or smith gloves(i).",
    },
    pullFirstLever = {
      id = "pullFirstLever",
      highlights = {
        { coords = { 2591, 9661, 0 }, kind = "object", name = "CTLEVERA" },
      },
      text = "Pull the marked lever up.",
    },
    pushWall = {
      id = "pushWall",
      highlights = {
        { coords = { 2575, 9631, 0 }, kind = "object", name = "SECRETDOOR2" },
      },
      text = "Follow the tunnel and push the wall at the end.",
    },
    ratPoisonFood = {
      id = "ratPoisonFood",
      highlights = {
        { coords = { 2587, 9654, 0 }, kind = "object", name = "CTFOODTROUGH" },
        { id = 24, kind = "item" },
      },
      requires = {
        { id = 24, name = "Rat Poison" },
      },
      text = "Use the rat poison on the food trough. Wait till the rats have died.",
    },
    redCogOnRedSpindle = {
      id = "redCogOnRedSpindle",
      highlights = {
        { coords = { 2568, 3243, 0 }, kind = "object", name = "BROKECLOCKPOLE_RED" },
      },
      requires = {
        { name = "Red Cog" },
      },
      text = "Use the red cog on the red spindle.",
    },
    step_1 = { id = "step_1", text = "" },
    syncStep = { id = "syncStep", text = "Open your Quest Journal to sync your current state." },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2570, 3245, 0 }, kind = "npc", name = "BROTHER_KOJO" },
      },
      text = "Talk to Brother Kojo in the Clock Tower to start the quest.",
    },
    westernGate = {
      id = "westernGate",
      highlights = {
        { coords = { 2579, 9656, 0 }, kind = "object", name = "CTRATGATEC" },
      },
      text = "Go through the gate.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          ["goto"] = "goFinishQuest",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the white cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getWhiteCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlackCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlueCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getRedCog",
          when = {
            {
              any = {
                { widget = { "clock tower" } },
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
              once = true,
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          ["goto"] = "goFinishQuest",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the white cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getWhiteCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlackCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlueCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getRedCog",
          when = {
            {
              any = {
                { widget = { "clock tower" } },
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
              once = true,
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "goFinishQuest",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the white cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getWhiteCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlackCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlueCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getRedCog",
          when = {
            {
              any = {
                { widget = { "clock tower" } },
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
              once = true,
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "goFinishQuest",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the white cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getWhiteCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the black cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlackCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "i have successfully placed the blue cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getBlueCog",
          when = {
            {
              all = {
                {
                  any = {
                    { widget = { "i have successfully placed the red cog on its spindle" } },
                    { dialog = "" },
                  },
                  once = true,
                },
                {
                  any = {
                    { widget = { "clock tower" } },
                    {
                      all = {
                        { UNSUPPORTED = true },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          ["goto"] = "getRedCog",
          when = {
            {
              any = {
                { widget = { "clock tower" } },
                {
                  all = {
                    { UNSUPPORTED = true },
                  },
                  once = true,
                },
              },
              once = true,
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 4,
    },
    {
      id = "goFinishQuest",
      rules = {
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        {
          id = "climbFromFirstFloorToGround",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        {
          id = "redCogOnRedSpindle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "finishQuest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "step_1", when = {} },
      },
      text = "Talk to Brother Kojo in the Clock Tower for your reward.",
      trackerValue = 5,
    },
    {
      id = "goFinishQuest",
      rules = {
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        {
          id = "climbFromFirstFloorToGround",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        {
          id = "redCogOnRedSpindle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "finishQuest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "step_1", when = {} },
      },
      text = "Talk to Brother Kojo in the Clock Tower for your reward.",
      trackerValue = 6,
    },
    {
      id = "goFinishQuest",
      rules = {
        {
          id = "climbCellLadder",
          when = {
            {
              any = {
                { box = { 2614, 9625, 2622, 9662, 0 } },
                { box = { 2611, 9647, 2613, 9661, 0 } },
                { box = { 2596, 9600, 2613, 9631, 0 } },
                { box = { 2580, 9600, 9595, 9603, 0 } },
                { box = { 2580, 9600, 2580, 9628, 0 } },
                { box = { 2576, 9629, 2580, 9631, 0 } },
                { box = { 2571, 9630, 2575, 9633, 0 } },
              },
            },
          },
        },
        {
          id = "climbToGroundFloorFromBasement",
          when = {
            { box = { 2000, 9573, 3000, 9700, 0 } },
          },
        },
        {
          id = "climbFromSecondFloorToFirst",
          when = {
            { box = { 2563, 3239, 2573, 3245, 2 } },
          },
        },
        {
          id = "climbFromFirstFloorToGround",
          when = {
            { box = { 2563, 3239, 2573, 3245, 1 } },
          },
        },
        {
          id = "redCogOnRedSpindle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "finishQuest",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "step_1", when = {} },
      },
      text = "Talk to Brother Kojo in the Clock Tower for your reward.",
      trackerValue = 7,
    },
  },
  spec = "1.0",
}
