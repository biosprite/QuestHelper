return {
  id = "haunted_mine",
  title = "Haunted Mine",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HAUNTEDMINE" },
  requirements = {
    quests = {
      { title = "Priest In Peril" },
    },
    skills = {
      { level = 35, skill = "Crafting" },
    },
  },
  enemies = {
    { name = "Treus Dayth (level 95)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "22000 Strength XP", "Ability to create the Salve Amulet", "Ability to access Tarn's Lair" },
  },
  sections = {
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = -1, name = "Empty Inventory Spot", quantity = 3 },
      },
      steps = { "topStep", "pickpocketZealot" },
      name = "Starting off",
    },
    {
      steps = {
        "enterMine",
        "goDownFromLevel1South",
        "goDownFromLevel2South",
        "goDownToFungusRoom",
        "pickFungus",
        "putFungusInCart",
        "solvePuzzle",
        "readPanel",
        "goUpFromFungusRoom",
      },
      name = "Getting a light source",
    },
    {
      steps = {
        "enterMineNorth",
        "goDownLevel1North",
        "goDownLevel2North",
        "goDownToCollectFungus",
        "collectFungus",
        "goUpFromCollectRoom",
        "goDownFromLevel3NorthEast",
        "pickUpChisel",
        "useKeyOnValve",
        "goDownLift",
        "goDownToDayth",
        "tryToPickUpKey",
        "pickUpKey",
        "goUpFromDayth",
        "goDownToCrystals",
        "cutCrystal",
      },
      name = "Getting the salve crystals",
    },
  },
  shared = {
    solveMineCarts = {
      rules = {
        {
          highlights = {
            { coords = { 2785, 4517, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER1" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 0, varbit = "HAUNTEDMINE_LEVER_B" },
          },
        },
        {
          highlights = {
            { coords = { 2784, 4517, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER2" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 0, varbit = "HAUNTEDMINE_LEVER_A" },
          },
        },
        {
          highlights = {
            { coords = { 2786, 4517, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER3" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_LEVER_C" },
          },
        },
        {
          highlights = {
            { coords = { 2786, 4515, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER4" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_LEVER_D" },
          },
        },
        {
          highlights = {
            { coords = { 2785, 4515, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER5" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 0, varbit = "HAUNTEDMINE_LEVER_E" },
          },
        },
        {
          highlights = {
            { coords = { 2768, 4533, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER6" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 0, varbit = "HAUNTEDMINE_LEVER_I" },
          },
        },
        {
          highlights = {
            { coords = { 2769, 4533, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER7" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_LEVER_J" },
          },
        },
        {
          highlights = {
            { coords = { 2770, 4533, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER8" },
          },
          text = "Pull the marked lever.",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_LEVER_K" },
          },
        },
        { id = "readPanel", when = {} },
      },
    },
  },
  stepDefs = {
    collectFungus = {
      id = "collectFungus",
      dialog = { "Take it." },
      highlights = {
        { coords = { 2774, 4537, 0 }, kind = "object", name = "HAUNTEDMINE_PUZZLE_CART" },
      },
      text = "Search the mine cart for the glowing fungus.",
    },
    cutCrystal = {
      id = "cutCrystal",
      highlights = {
        { coords = { 2787, 4428, 0 }, kind = "object", name = "CRYSTALCORNER" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Cut from a crystal outcrop with a chisel in the south room to finish the quest.",
    },
    enterMine = {
      id = "enterMine",
      highlights = {
        { coords = { 3429, 3225, 0 }, kind = "object", name = "HAUNTEDMINE_BACK_ENTRANCE2" },
      },
      text = "Enter the south cart tunnel around the back of the mine.",
    },
    enterMineNorth = {
      id = "enterMineNorth",
      highlights = {
        { coords = { 3430, 3233, 0 }, kind = "object", name = "HAUNTEDMINE_BACK_ENTRANCE1" },
      },
      text = "Make sure you're prepared to fight Treus Dayth (level 95), then enter the north area of the Haunted Mine.",
    },
    goDownFromLevel1South = {
      id = "goDownFromLevel1South",
      highlights = {
        { coords = { 3422, 9625, 0 }, kind = "object", name = "HAUNTEDMINE_LADDERTOP" },
      },
      text = "Climb down the ladder to the east.",
    },
    goDownFromLevel2South = {
      id = "goDownFromLevel2South",
      highlights = {
        { coords = { 2798, 4567, 0 }, kind = "object", name = "HAUNTEDMINE_LADDERTOP_1SW" },
      },
      text = "Climb down another ladder to the east.",
    },
    goDownFromLevel3NorthEast = {
      id = "goDownFromLevel3NorthEast",
      highlights = {
        { coords = { 2732, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDERTOP_1E" },
      },
      text = "Climb down the ladder in the room in the north east.",
    },
    goDownLevel1North = {
      id = "goDownLevel1North",
      highlights = {
        { coords = { 3413, 9633, 0 }, kind = "object", name = "HAUNTEDMINE_LADDERTOP" },
      },
      text = "Climb down the west ladder.",
    },
    goDownLevel2North = {
      id = "goDownLevel2North",
      highlights = {
        { coords = { 2797, 4599, 0 }, kind = "object", name = "HAUNTEDMINE_LADDERTOP_1SW" },
      },
      text = "Climb down the north east ladder.",
    },
    goDownLift = {
      id = "goDownLift",
      highlights = {
        { coords = { 2807, 4492, 0 }, kind = "object", name = "LIFT_SIDE_R" },
      },
      text = "Race to the lift before the ghost turns off the valve.",
    },
    goDownToCollectFungus = {
      id = "goDownToCollectFungus",
      highlights = {
        { coords = { 2710, 4540, 0 }, kind = "object", name = "HAUNTEDMINE_LADDERTOP_1E" },
      },
      text = "Go down the north west ladder to collect the glowing fungus.",
    },
    goDownToCrystals = {
      id = "goDownToCrystals",
      highlights = {
        { coords = { 2694, 4437, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_TOP" },
      },
      text = "Go down the west stairs.",
    },
    goDownToDayth = {
      id = "goDownToDayth",
      highlights = {
        { coords = { 2748, 4437, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_TOP" },
      },
      text = "Go down the east stairs.",
    },
    goDownToFungusRoom = {
      id = "goDownToFungusRoom",
      highlights = {
        { coords = { 2725, 4486, 0 }, kind = "object", name = "HAUNTEDMINE_LADDERTOP_1E" },
      },
      text = "Go down the ladder to the south, making sure to avoid the moving mine cart.",
    },
    goUpFromCollectRoom = {
      id = "goUpFromCollectRoom",
      highlights = {
        { coords = { 2774, 4540, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
      },
      text = "Take the fungus back upstairs.",
    },
    goUpFromDayth = {
      id = "goUpFromDayth",
      highlights = {
        { coords = { 2813, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
      },
      text = "Go back up to the flooded area.",
    },
    goUpFromFungusRoom = {
      id = "goUpFromFungusRoom",
      highlights = {
        { coords = { 2789, 4486, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
      },
      substeps = {
        { id = "goUpFromLevel3South" },
        { id = "goUpFromLevel2South" },
        { id = "leaveLevel1South" },
      },
      text = "Climb back up to the surface.",
    },
    goUpFromLevel2South = {
      id = "goUpFromLevel2South",
      highlights = {
        { coords = { 2782, 4569, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER" },
      },
      text = "Climb back up to the surface.",
    },
    goUpFromLevel3South = {
      id = "goUpFromLevel3South",
      highlights = {
        { coords = { 2734, 4503, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1NE" },
      },
      text = "Climb back up to the surface.",
    },
    killDayth = {
      id = "killDayth",
      highlights = {
        { coords = { 2788, 4450, 0 }, kind = "npc", name = "HAUNTEDMINE_BOSS_GHOST" },
      },
      text = "Kill Treus Dayth.",
    },
    leaveLevel1South = {
      id = "leaveLevel1South",
      highlights = {
        { coords = { 3408, 9623, 0 }, kind = "object", name = "LOTR_BACK_ENTRANCE1_INSIDE" },
      },
      text = "Leave through the cart tunnel.",
    },
    openValve = {
      id = "openValve",
      highlights = {
        { coords = { 2808, 4496, 0 }, kind = "object", name = "HAUNTEDMINE_LIFT_VALVE" },
      },
      text = "Turn the valve. Make sure you have some energy as you'll need to race to the lift afterwards.",
    },
    pickFungus = {
      id = "pickFungus",
      highlights = {
        { coords = { 2793, 4493, 0 }, kind = "object", name = "GLOWING_MUSHROOM2" },
      },
      text = "Pick a glowing fungus.",
    },
    pickUpChisel = {
      id = "pickUpChisel",
      highlights = {
        { coords = { 2800, 4500, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Pick up the chisel nearby.",
    },
    pickUpKey = {
      id = "pickUpKey",
      highlights = {
        { coords = { 2788, 4455, 0 }, kind = "npc", name = "HAUNTEDMINE_BOSS_KEY" },
      },
      text = "Pick up the innocent-looking key.",
    },
    pickpocketZealot = {
      id = "pickpocketZealot",
      highlights = {
        { coords = { 3444, 3258, 0 }, kind = "npc", name = "SARADOMINIST_ZEALOT" },
      },
      text = "Pickpocket the Zealot outside the Abandoned Mine in south west Morytania.",
    },
    putFungusInCart = {
      id = "putFungusInCart",
      highlights = {
        { coords = { 2778, 4506, 0 }, kind = "object", name = "HAUNTEDMINE_PUZZLE_CART" },
        { id = 4075, kind = "item" },
      },
      requires = {
        { id = 4075, name = "Glowing fungus" },
      },
      text = "Put the glowing fungus into the mine cart north west of the ladder.",
    },
    readPanel = {
      id = "readPanel",
      highlights = {
        { coords = { 2770, 4522, 0 }, kind = "object", name = "HAUNTEDMINE_POINTS_INFO" },
      },
      text = "Check the Points Settings panel in the centre of the room. Click the 'Start' button in the interface.",
    },
    solvePuzzle = {
      id = "solvePuzzle",
      substeps = {
        {
          highlights = {
            { coords = { 2785, 4517, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER1" },
          },
          text = "Pull the marked lever.",
        },
        {
          highlights = {
            { coords = { 2784, 4517, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER2" },
          },
          text = "Pull the marked lever.",
        },
        {
          highlights = {
            { coords = { 2786, 4517, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER3" },
          },
          text = "Pull the marked lever.",
        },
        {
          highlights = {
            { coords = { 2786, 4515, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER4" },
          },
          text = "Pull the marked lever.",
        },
        {
          highlights = {
            { coords = { 2785, 4515, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER5" },
          },
          text = "Pull the marked lever.",
        },
        {
          highlights = {
            { coords = { 2768, 4533, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER6" },
          },
          text = "Pull the marked lever.",
        },
        {
          highlights = {
            { coords = { 2769, 4533, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER7" },
          },
          text = "Pull the marked lever.",
        },
        {
          highlights = {
            { coords = { 2770, 4533, 0 }, kind = "object", name = "HAUNTEDMINE_POINT_LEVER8" },
          },
          text = "Pull the marked lever.",
        },
      },
      text = "Pull levers until the tracks are lined up to take the cart to the north east corner.",
    },
    topStep = {
      id = "topStep",
      dialog = {
        "And what sort of purpose would that be?",
        "Yes.",
        "Is there any other way into the mines?",
        "I come seeking challenges and quests.",
        "I follow the path of Saradomin.",
        "What quest is that then?",
      },
      highlights = {
        { coords = { 3444, 3258, 0 }, kind = "npc", name = "SARADOMINIST_ZEALOT" },
      },
      text = "Talk to the Zealot outside the Abandoned Mine in south west Morytania.",
    },
    tryToPickUpKey = {
      id = "tryToPickUpKey",
      highlights = {
        { coords = { 2788, 4455, 0 }, kind = "npc", name = "HAUNTEDMINE_BOSS_KEY" },
      },
      substeps = {
        { id = "killDayth" },
      },
      text = "Attempt to pick up the innocent-looking key. Treus Dayth (level 95) will spawn. Kill him.",
    },
    useKeyOnValve = {
      id = "useKeyOnValve",
      highlights = {
        { coords = { 2808, 4496, 0 }, kind = "object", name = "HAUNTEDMINE_LIFT_VALVE" },
        { id = 4078, kind = "item" },
      },
      requires = {
        { id = 4078, name = "Zealot's key" },
      },
      substeps = {
        { id = "openValve" },
      },
      text = "Use the Zealot's key on the water valve. Make sure you have some energy as you'll need to race to the lift afterwards.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "cutCrystal",
          when = {
            {
              any = {
                { box = { 2762, 4418, 2780, 4449, 0 } },
                { box = { 2762, 4421, 2810, 4439, 0 } },
                { box = { 2797, 4440, 2808, 4450, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2710, 4593, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2708, 4588, 2736, 5499, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2732, 4563, 0 }, kind = "object", name = "HAUNTEDMINE_DARK_STAIRS_BOTTOM" },
          },
          text = "You need a glowing fungus. Go back up to the flooded area.",
          when = {
            { box = { 2716, 4559, 2734, 4569, 0 } },
          },
        },
        {
          id = "cutCrystal",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2758, 4450, 2776, 4456, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "goDownToCrystals",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
                { has = 1755 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 4456, 0 }, kind = "object", name = "LIFT_FLOODED" },
          },
          text = "Go back up the lift to get a chisel.",
          when = {
            {
              all = {
                { box = { 2688, 4432, 2753, 4472, 0 } },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "goUpFromDayth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { has = 4077 },
              },
            },
          },
        },
        {
          id = "pickUpKey",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
                { gte = 9, varbit = "HAUNTEDMINE" },
              },
            },
          },
        },
        {
          id = "killDayth",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tryToPickUpKey",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2779, 4441, 2815, 4474, 0 } },
                    { box = { 2774, 4457, 2779, 4465, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToDayth",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2688, 4432, 2753, 4472, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2756, 4454, 0 }, kind = "object", name = "HAUNTEDMINE_LIGHT_STAIRS_BOTTOM" },
          },
          text = "Go back up to the flooded area.",
          when = {
            {
              all = {
                { box = { 2758, 4450, 2776, 4456, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLift",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDNOW" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "openValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "useKeyOnValve",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                { has = 4078 },
                { has = 1755 },
              },
            },
          },
        },
        {
          id = "pickUpChisel",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromCollectRoom",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownFromLevel3NorthEast",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { has = 4075 },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2772, 4535, 2776, 4542, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownToCollectFungus",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2709, 4518, 2744, 4543, 0 } },
                    { box = { 2693, 4496, 2724, 4517, 0 } },
                    { box = { 2694, 4493, 2698, 4495, 0 } },
                    { box = { 2721, 4492, 2724, 4496, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2796, 4529, 0 }, kind = "object", name = "HAUNTEDMINE_LADDER_1W" },
          },
          text = "Go back up the ladder.",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2798, 4489, 2812, 4532, 0 } },
                    { box = { 2794, 4524, 2797, 4532, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel2North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2765, 4577, 2814, 4605, 0 } },
                    { box = { 2770, 4575, 2775, 4576, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goDownLevel1North",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3404, 9628, 3439, 9662, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "leaveLevel1South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 3409, 9616, 3431, 9627, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel2South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2780, 4558, 2815, 4576, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromLevel3South",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { box = { 2725, 4485, 2741, 4517, 0 } },
                    { box = { 2718, 4484, 2729, 4490, 0 } },
                    { box = { 2710, 4491, 2718, 4495, 0 } },
                  },
                },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromFungusRoom",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMineNorth",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_ENDCART_FUNGUS" },
                {
                  any = {
                    { has = 4078 },
                    { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "solveMineCarts",
          when = {
            {
              all = {
                { eq = 1, varbit = "HAUNTEDMINE_BEGINCART_FUNGUS" },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "putFungusInCart",
          when = {
            {
              all = {
                { has = 4075 },
                { box = { 2757, 4483, 2795, 4545, 0 } },
              },
            },
          },
        },
        {
          id = "pickFungus",
          when = {
            { box = { 2757, 4483, 2795, 4545, 0 } },
          },
        },
        {
          id = "goDownToFungusRoom",
          when = {
            {
              any = {
                { box = { 2725, 4485, 2741, 4517, 0 } },
                { box = { 2718, 4484, 2729, 4490, 0 } },
                { box = { 2710, 4491, 2718, 4495, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromLevel2South",
          when = {
            { box = { 2780, 4558, 2815, 4576, 0 } },
          },
        },
        {
          id = "goDownFromLevel1South",
          when = {
            { box = { 3409, 9616, 3431, 9627, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            {
              any = {
                { has = 4078 },
                { eq = 1, varbit = "HAUNTEDMINE_LIFTPOWEREDONCE" },
              },
            },
          },
        },
        {
          id = "pickpocketZealot",
          when = {
            { eq = 1, varbit = "HAUNTEDMINE_HEARDABOUTKEY" },
          },
        },
        { id = "topStep", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
