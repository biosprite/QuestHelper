return {
  id = "elemental_workshop_i_i",
  title = "Elemental Workshop I I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ELEMENTAL_QUEST_2_BITS" },
  requirements = {
    quests = {
      { title = "Elemental Workshop I" },
    },
    skills = {
      { boostable = true, level = 20, skill = "Magic" },
      { boostable = true, level = 30, skill = "Smithing" },
    },
  },
  itemsRequired = {
    {
      name = "Any pickaxe",
      oneOf = {
        { id = 1265, name = "Bronze pickaxe" },
        { id = 1267, name = "Iron pickaxe" },
        { id = 45467, name = "Steel pickaxe" },
        { id = 45494, name = "Mithril pickaxe" },
        { id = 45521, name = "Adamant pickaxe" },
        { id = 45548, name = "Rune pickaxe" },
        { id = 15259, name = "Dragon pickaxe" },
        { id = 32646, name = "Crystal pickaxe" },
        { id = 29522, name = "Imcando pickaxe" },
        { id = 14107, name = "Sacred clay pickaxe" },
        { id = 14099, name = "Volatile clay pickaxe" },
      },
    },
    { id = 2347, name = "Hammer" },
    { id = 453, name = "Coal", quantity = 8 },
    { name = "(KeyringRequirement — unsupported)" },
  },
  recommended = {
    items = {
      { id = 14806, name = "Digsite teleport" },
      { id = 14763, name = "Camelot teleport" },
      { id = 9715, name = "Slashed book if you want to smith a mind shield after this quest" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "7500 Crafting XP",
      "7500 Smithing XP",
      "1 x A Mind Helmet",
      "Ability to craft and equip Mind Elemental Equipment",
    },
  },
  sections = {
    { steps = { "topStep", "readBook", "readScroll" }, name = "Starting off" },
    {
      requirements = {
        { name = "(KeyringRequirement — unsupported)" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { id = 453, name = "Coal", quantity = 8 },
        { id = 2347, name = "Hammer" },
        { id = 9717, name = "Beaten book" },
      },
      recommended = {
        { id = 9715, name = "Slashed book if you want to smith a mind shield after this quest" },
      },
      steps = { "getKey", "unlockHatch" },
      name = "Unlocking the Hatch",
    },
    { steps = { "takeSchematics", "goMakeClaw", "goRepairCrane" }, name = "Repairing the crane" },
    {
      steps = { "goSortTubes", "getCogsAndPipe", "goRepairPipe", "goPlaceCogs" },
      name = "Repairing the workshop",
    },
    {
      requirements = {
        {
          id = 2893,
          name = "Elemental metal. Bring an additional elemental metal if you want to smith a mind shield after this quest",
        },
      },
      steps = {
        "placeBar",
        "lowerCraneOntoBar",
        "raiseCraneWithBar",
        "rotateCraneToLava",
        "lowerBarIntoLava",
        "raiseBarOutOfLava",
        "rotateCraneFromLava",
        "lowerCraneWithBar",
        "raiseCraneFromBar",
        "pullLeverToMoveToPress",
        "lowerPress",
        "pullLeverToMoveToTank",
        "pullLeverToOpenTankDoor",
        "turnCorkscrew",
        "turnCorkscrewAgain",
        "pullLeverToCloseTankDoor",
        "turnWestValve",
        "turnEastValve",
        "turnEastValveAgain",
        "turnWestValveAgain",
        "pullLeverToOpenTankDoorAgain",
        "turnCorkscrewToRetrieve",
        "turnCorkscrewToRetrieveAgain",
        "pullLeverToCloseTankDoorAgain",
        "pullLeverToMoveToFan",
        "pullFanLever",
        "pullFanLeverAgain",
        "pullLeverToMoveToLava",
        "pickUpBar",
      },
      name = "Priming a bar",
    },
    {
      requirements = {
        {
          name = "Primed bar. Bring an additional primed bar if you want to smith a mind shield after this quest",
        },
        { id = 2347, name = "Hammer" },
        { id = 9717, name = "Beaten book" },
      },
      recommended = {
        { id = 9715, name = "Slashed book if you want to smith a mind shield after this quest" },
      },
      steps = { "goDownToBasement", "useBarOnGun", "operateHat", "takeMindBar", "goMakeMindHelmet" },
      name = "Making a Mind Helm",
    },
  },
  shared = {
    goGetCogsAndPipes = {
      rules = {
        {
          id = "getCogsAndPipe",
          when = {
            { box = { 1936, 5140, 1971, 5172, 3 } },
          },
        },
        {
          id = "getCogsAndPipe",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopCatwalk", when = {} },
      },
    },
    goMakeClaw = {
      rules = {
        {
          dialog = { "An elemental claw." },
          highlights = {
            { coords = { 2717, 9888, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_WORKBENCH" },
            { id = 2893, kind = "item" },
          },
          requires = {
            {
              id = 2893,
              name = "Elemental metal. Bring an additional elemental metal if you want to smith a mind shield after this quest",
            },
            { id = 2347, name = "Hammer" },
            { id = 9718, name = "Crane schematic" },
          },
          text = "Use the bar on one of the workbenches in the central room to make a claw.",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { has = 2893, quantity = 2 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2726, 9875, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_FURNACE" },
            { id = 2892, kind = "item" },
          },
          requires = {
            { id = 2892, name = "Elemental ore", quantity = 2 },
            { id = 453, name = "Coal", quantity = 8 },
          },
          text = "Use the elemental ores on the furnace in the south room.",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { has = { 2892, 2893 }, quantity = 2 },
              },
            },
          },
        },
        {
          requires = {
            { id = 2892, name = "Elemental ore" },
          },
          text = "Pick up the elemental ore.",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { npc = 2892 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2703, 9897, 0 }, kind = "npc", name = "ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION" },
          },
          text = "Kill the rock elemental that appeared.",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            {
              coords = { 2703, 9894, 0 },
              kind = "npc",
              name = "ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION_ROCK",
            },
          },
          info = { "If you want to smith a mind shield after this quest, get a third elemental ore and also smelt it into a bar." },
          requires = {
            { name = "Any pickaxe" },
          },
          text = "You need 2 elemental bars. Mine one of the elemental rocks in the west room, ready to fight a level 35.",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { ["goto"] = "goToWorkshopTopFloor", when = {} },
      },
      text = "Make a claw from an elemental bar.",
    },
    goMakeMindBar = {
      rules = {
        {
          id = "takeMindBar",
          when = {
            {
              all = {
                { box = { 1946, 5129, 1972, 5164, 0 } },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          id = "operateHat",
          when = {
            {
              all = {
                { box = { 1946, 5129, 1972, 5164, 0 } },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          id = "useBarOnGun",
          when = {
            { box = { 1946, 5129, 1972, 5164, 0 } },
          },
        },
        { ["goto"] = "goToWorkshopBottomFloor", when = {} },
      },
    },
    goMakeMindHelmet = {
      rules = {
        {
          highlights = {
            { coords = { 2717, 9888, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_WORKBENCH" },
            { id = 9728, kind = "item" },
          },
          info = {
            "If you want to smith a mind shield after this quest, use the remaining mind bar on one of the workbenches with the slashed book in your inventory.",
          },
          requires = {
            { id = 9728, name = "Primed mind bar" },
            { id = 2347, name = "Hammer" },
            { id = 9717, name = "Beaten book" },
          },
          text = "Use the mind bar on one of the workbenches in the central room with the beaten book in your inventory.",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { ["goto"] = "goToWorkshopTopFloor", when = {} },
      },
      text = "Make the mind helm.",
    },
    goPlaceCogs = {
      rules = {
        {
          highlights = {
            { coords = { 1959, 5157, 2 }, kind = "object", name = "ELEM2_WIND_PIN_LEFT" },
          },
          requires = {
            { id = 9724, name = "Large cog" },
          },
          text = "Place the large cog on the right peg.",
          when = {
            {
              all = {
                { box = { 1946, 5147, 1961, 5162, 2 } },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG2" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1959, 5157, 2 }, kind = "object", name = "ELEM2_WIND_PIN_LOW" },
          },
          requires = {
            { id = 9725, name = "Medium cog" },
          },
          text = "Place the medium cog on the bottom left peg.",
          when = {
            {
              all = {
                { box = { 1946, 5147, 1961, 5162, 2 } },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1959, 5157, 2 }, kind = "object", name = "ELEM2_WIND_PIN_HIGH" },
          },
          requires = {
            { id = 9726, name = "Small cog" },
          },
          text = "Place the small cog on the top left peg.",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      text = "Place cogs on the pegs outside the wind tunnel.",
    },
    goRepairCrane = {
      rules = {
        {
          dialog = { "An elemental claw." },
          highlights = {
            { coords = { 1954, 5145, 2 }, kind = "object", name = "ELEM2_CRANE_TRACK_UP_EMPTY" },
            { kind = "object", name = "ELEM2_CRANE_TRACK_DOWN_EMPTY" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_UP_EMPTY" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_DOWN_EMPTY" },
            { kind = "object", name = "ELEM2_CRANE_TRACK_UP_COOL_BAR" },
            { kind = "object", name = "ELEM2_CRANE_TRACK_DOWN_COOL_BAR" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_UP_COOL_BAR" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_DOWN_COOL_BAR" },
            { kind = "object", name = "ELEM2_CRANE_TRACK_UP_HOT_BAR" },
            { kind = "object", name = "ELEM2_CRANE_TRACK_DOWN_HOT_BAR" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_UP_HOT_BAR" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_DOWN_HOT_BAR" },
            { kind = "object", name = "ELEM2_CRANE_TRACK_UP_BROKEN" },
            { kind = "object", name = "ELEM2_CRANE_TRACK_DOWN_BROKEN" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_UP_BROKEN" },
            { kind = "object", name = "ELEM2_CRANE_LAVA_DOWN_BROKEN" },
            { id = 9720, kind = "item" },
          },
          requires = {
            { id = 9720, name = "Crane claw" },
          },
          text = "Use the claw on the crane to the south.",
          when = {
            {
              all = {
                { box = { 1946, 5147, 1961, 5162, 2 } },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1953, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_2" },
          },
          text = "Pull the south west lever to lower the claw.",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      text = "Go back down to the deeper workshop and use the claw on the crane.",
    },
    goRepairPipe = {
      rules = {
        {
          highlights = {
            { coords = { 1953, 5168, 3 }, kind = "object", name = "ELEMENTAL_PIPING_BLUE_BROKEN_MULTI" },
          },
          requires = {
            { name = "Pipe" },
          },
          text = "",
          when = {
            { box = { 1936, 5140, 1971, 5172, 3 } },
          },
        },
        { ["goto"] = "goToWorkshopCatwalk", when = {} },
      },
      text = "Use the pipe on the broken pipe to the north of the catwalk.",
    },
    goSortTubes = {
      rules = {
        {
          text = "Connect the pipes as marked..",
          when = {
            {
              all = {
                { box = { 1936, 5140, 1971, 5172, 3 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 1943, 5154, 3 }, kind = "object", name = "ELEM2_PRESS_JUNCTION_BOX" },
          },
          text = "Open the junction box.",
          when = {
            { box = { 1936, 5140, 1971, 5172, 3 } },
          },
        },
        { ["goto"] = "goToWorkshopCatwalk", when = {} },
      },
      text = "Sort the pipes in the junction box on the catwalk.",
    },
    goToWorkshopBottomFloor = {
      rules = {
        {
          id = "climbDownStairs",
          when = {
            { box = { 1936, 5140, 1971, 5172, 3 } },
          },
        },
        {
          id = "goDownToBasement",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        {
          id = "enterHatch",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { id = "enterWorkshop", when = {} },
      },
    },
    goToWorkshopCatwalk = {
      rules = {
        {
          id = "goUpFromBasement",
          when = {
            { box = { 1946, 5129, 1972, 5164, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 1949, 5149, 2 }, kind = "object", name = "ELEM_GANTRY_STAIRS" },
          },
          text = "Climb up to the catwalk.",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        {
          id = "enterHatch",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { id = "enterWorkshop", when = {} },
      },
    },
    goToWorkshopMiddleFloor = {
      rules = {
        {
          id = "goUpFromBasement",
          when = {
            { box = { 1946, 5129, 1972, 5164, 0 } },
          },
        },
        {
          id = "climbDownStairs",
          when = {
            { box = { 1936, 5140, 1971, 5172, 3 } },
          },
        },
        {
          id = "enterHatch",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { id = "enterWorkshop", when = {} },
      },
    },
    goToWorkshopTopFloor = {
      rules = {
        {
          id = "goUpFromBasement",
          when = {
            { box = { 1946, 5129, 1972, 5164, 0 } },
          },
        },
        {
          id = "climbDownStairs",
          when = {
            { box = { 1936, 5140, 1971, 5172, 3 } },
          },
        },
        {
          highlights = {
            { coords = { 1954, 5155, 2 }, kind = "object", name = "ELEM2_STAIRS1" },
          },
          text = "Go up the stairs.",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { id = "enterWorkshop", when = {} },
      },
    },
    primingABar = {
      rules = {
        {
          ["goto"] = "primingInWorkshop",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
    },
    primingInWorkshop = {
      rules = {
        {
          id = "pickUpBar",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
              },
            },
          },
        },
        {
          id = "pullLeverToMoveToLava",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_AIR_FAN_STATE" },
              },
            },
          },
        },
        {
          id = "pullFanLeverAgain",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_FAN_STATE" },
              },
            },
          },
        },
        {
          id = "pullFanLever",
          when = {
            {
              all = {
                { eq = 4, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_AIR_FAN_STATE" },
              },
            },
          },
        },
        {
          id = "pullLeverToMoveToFan",
          when = {
            {
              all = {
                { eq = 4, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "turnCorkscrewToRetrieveAgain",
          when = {
            {
              all = {
                { eq = 4, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "pullLeverToCloseTankDoorAgain",
          when = {
            {
              all = {
                { eq = 4, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "turnCorkscrewToRetrieveAgain",
          when = {
            {
              all = {
                { eq = 8, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "turnCorkscrewToRetrieve",
          when = {
            {
              all = {
                { eq = 7, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "pullLeverToOpenTankDoorAgain",
          when = {
            {
              all = {
                { eq = 6, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_1" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_2" },
              },
            },
          },
        },
        {
          id = "turnWestValveAgain",
          when = {
            {
              all = {
                { eq = 6, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_1" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_2" },
              },
            },
          },
        },
        {
          id = "turnEastValveAgain",
          when = {
            {
              all = {
                { eq = 6, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_2" },
              },
            },
          },
        },
        {
          id = "turnEastValve",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_1" },
              },
            },
          },
        },
        {
          id = "turnWestValve",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "pullLeverToCloseTankDoor",
          when = {
            {
              all = {
                { eq = 4, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "turnCorkscrewAgain",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "turnCorkscrewAgain",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "turnCorkscrew",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "turnEastValve",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_LEVEL" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_2" },
              },
            },
          },
        },
        {
          id = "turnWestValve",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_VALVE_1" },
              },
            },
          },
        },
        {
          id = "pullLeverToOpenTankDoor",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
              },
            },
          },
        },
        {
          id = "pullLeverToMoveToTank",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
              },
            },
          },
        },
        {
          id = "lowerPress",
          when = {
            {
              all = {
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
              },
            },
          },
        },
        {
          id = "pullLeverToMoveToPress",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                    { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                    { eq = 4, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                  },
                },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
              },
            },
          },
        },
        {
          id = "pullFanLeverAgain",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_FAN_STATE" },
              },
            },
          },
        },
        {
          id = "pullLeverToMoveToLava",
          when = {
            { eq = 3, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
          },
        },
        {
          id = "turnCorkscrew",
          when = {
            {
              all = {
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "pullLeverToCloseTankDoor",
          when = {
            {
              all = {
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_DOOR" },
              },
            },
          },
        },
        {
          id = "pullLeverToMoveToFan",
          when = {
            { eq = 2, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
          },
        },
        {
          id = "pullLeverToMoveToTank",
          when = {
            { eq = 1, varbit = "ELEMENTAL_QUEST_2_JIG_POS" },
          },
        },
        {
          id = "raiseBarOutOfLava",
          when = {
            {
              all = {
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "rotateCraneFromLava",
          when = {
            {
              all = {
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "raiseCraneWithBar",
          when = {
            {
              all = {
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "raiseCraneFromBar",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "lowerCraneWithBar",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "rotateCraneFromLava",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "raiseBarOutOfLava",
          when = {
            {
              all = {
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "lowerBarIntoLava",
          when = {
            {
              all = {
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "rotateCraneToLava",
          when = {
            {
              all = {
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 0, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "raiseCraneWithBar",
          when = {
            {
              all = {
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_POS" },
              },
            },
          },
        },
        {
          id = "lowerCraneOntoBar",
          when = {
            { eq = 1, varbit = "ELEMENTAL_QUEST_2_JIG_STATE" },
          },
        },
        { id = "placeBar", when = {} },
      },
    },
  },
  stepDefs = {
    climbDownStairs = {
      id = "climbDownStairs",
      highlights = {
        { coords = { 1949, 5149, 2 }, kind = "object", name = "ELEM_GANTRY_STAIRS_TOP" },
      },
      text = "Climb down from the catwalk.",
    },
    enterHatch = {
      id = "enterHatch",
      highlights = {
        { coords = { 2720, 9891, 0 }, kind = "object", name = "ELEM2_STAIRS_DOOR" },
      },
      text = "Enter the hatch the middle of the workshop.",
    },
    enterWorkshop = {
      id = "enterWorkshop",
      highlights = {
        { coords = { 2711, 3498, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_SPIRALSTAIRSTOP" },
      },
      requires = {
        { id = 9717, name = "Beaten book" },
        { id = 9715, name = "Slashed book if you want to smith a mind shield after this quest" },
      },
      text = "Enter the elemental workshop.",
    },
    getCogsAndPipe = {
      id = "getCogsAndPipe",
      highlights = {
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_1" },
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_2" },
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_3" },
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_4" },
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_5" },
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_6" },
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_7" },
        { kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOX_8" },
      },
      requires = {
        { id = 9726, name = "Small cog" },
        { id = 9725, name = "Medium cog" },
        { id = 9724, name = "Large cog" },
        { name = "Pipe" },
      },
      text = "Search the marked crates on the catwalk AND DOWN THE STAIRS for 3 cogs and a pipe.",
    },
    getKey = {
      id = "getKey",
      rules = {
        {
          highlights = {
            { coords = { 2715, 9903, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOILER_MULTI" },
          },
          text = "",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { ["goto"] = "goToWorkshopTopFloor", when = {} },
      },
      text = "Search the machinery in the north of the elemental workshop.",
    },
    goDownToBasement = {
      id = "goDownToBasement",
      highlights = {
        { coords = { 1949, 5159, 2 }, kind = "object", name = "ELEM2_STAIRS_DOOR_OPEN_NO_HATCH" },
      },
      text = "Go down from the priming room.",
    },
    goUpFromBasement = {
      id = "goUpFromBasement",
      highlights = {
        { coords = { 1949, 5160, 0 }, kind = "object", name = "ELEM2_STAIRS2" },
      },
      text = "Go up the stairs.",
    },
    lowerBarIntoLava = {
      id = "lowerBarIntoLava",
      highlights = {
        { coords = { 1953, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_2" },
      },
      text = "Pull the south west lever to lower the claw into the lava.",
    },
    lowerCraneOntoBar = {
      id = "lowerCraneOntoBar",
      highlights = {
        { coords = { 1953, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_2" },
      },
      text = "Pull the south west lever to lower the claw.",
    },
    lowerCraneWithBar = {
      id = "lowerCraneWithBar",
      highlights = {
        { coords = { 1953, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_2" },
      },
      text = "Pull the south west lever to lower the bar back onto the jig.",
    },
    lowerPress = {
      id = "lowerPress",
      highlights = {
        { coords = { 1950, 5153, 2 }, kind = "object", name = "ELEM2_EARTH_LEVER_1" },
      },
      text = "Pull the west lever to move the jig to the press.",
    },
    operateHat = {
      id = "operateHat",
      highlights = {
        { coords = { 1962, 5150, 0 }, kind = "object", name = "ELEM_EXTRACTOR_HAT" },
      },
      text = "Sit in the extractor chair.",
    },
    pickUpBar = {
      id = "pickUpBar",
      highlights = {
        { coords = { 1954, 5147, 2 }, kind = "npc", name = "ELEM2_CART_NPC_FLAT_BAR_DRY" },
      },
      info = { "If you want to smith a mind shield after this quest, repeat this process one more time." },
      text = "Pick up the primed bar.",
    },
    placeBar = {
      id = "placeBar",
      highlights = {
        { coords = { 1954, 5147, 2 }, kind = "npc", name = "ELEM2_CART_NPC_EMPTY" },
        { id = 2893, kind = "item" },
      },
      requires = {
        {
          id = 2893,
          name = "Elemental metal. Bring an additional elemental metal if you want to smith a mind shield after this quest",
        },
      },
      text = "Place the elemental bar on the jig cart.",
    },
    pullFanLever = {
      id = "pullFanLever",
      highlights = {
        { coords = { 1959, 5154, 2 }, kind = "object", name = "ELEM2_AIR_LEVER" },
      },
      text = "Pull the east lever to start the wind tunnel.",
    },
    pullFanLeverAgain = {
      id = "pullFanLeverAgain",
      highlights = {
        { coords = { 1959, 5154, 2 }, kind = "object", name = "ELEM2_AIR_LEVER" },
      },
      text = "Pull the east lever to stop the wind tunnel.",
    },
    pullLeverToCloseTankDoor = {
      id = "pullLeverToCloseTankDoor",
      highlights = {
        { coords = { 1953, 5161, 2 }, kind = "object", name = "ELEM2_WATER_LEVER" },
      },
      text = "Pull the north lever to close the water tank.",
    },
    pullLeverToCloseTankDoorAgain = {
      id = "pullLeverToCloseTankDoorAgain",
      highlights = {
        { coords = { 1953, 5161, 2 }, kind = "object", name = "ELEM2_WATER_LEVER" },
      },
      text = "Pull the north lever to close the water tank.",
    },
    pullLeverToMoveToFan = {
      id = "pullLeverToMoveToFan",
      highlights = {
        { coords = { 1953, 5151, 2 }, kind = "object", name = "ELEM2_LEVER_3WAY" },
      },
      text = "Pull the central lever to move the jig to the wind tunnel.",
    },
    pullLeverToMoveToLava = {
      id = "pullLeverToMoveToLava",
      highlights = {
        { coords = { 1953, 5151, 2 }, kind = "object", name = "ELEM2_LEVER_3WAY" },
      },
      text = "Pull the central lever to move the jig back to the start.",
    },
    pullLeverToMoveToPress = {
      id = "pullLeverToMoveToPress",
      highlights = {
        { coords = { 1953, 5151, 2 }, kind = "object", name = "ELEM2_LEVER_3WAY" },
      },
      text = "Pull the central lever to activate the press.",
    },
    pullLeverToMoveToTank = {
      id = "pullLeverToMoveToTank",
      highlights = {
        { coords = { 1953, 5151, 2 }, kind = "object", name = "ELEM2_LEVER_3WAY" },
      },
      text = "Pull the central lever to move the jig to the water tank.",
    },
    pullLeverToOpenTankDoor = {
      id = "pullLeverToOpenTankDoor",
      highlights = {
        { coords = { 1953, 5161, 2 }, kind = "object", name = "ELEM2_WATER_LEVER" },
      },
      text = "Pull the north lever to open the water tank.",
    },
    pullLeverToOpenTankDoorAgain = {
      id = "pullLeverToOpenTankDoorAgain",
      highlights = {
        { coords = { 1953, 5161, 2 }, kind = "object", name = "ELEM2_WATER_LEVER" },
      },
      text = "Pull the north lever to open the water tank again.",
    },
    raiseBarOutOfLava = {
      id = "raiseBarOutOfLava",
      highlights = {
        { coords = { 1953, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_2" },
      },
      text = "Pull the south west lever to raise the claw out of the lava.",
    },
    raiseCraneFromBar = {
      id = "raiseCraneFromBar",
      highlights = {
        { coords = { 1953, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_2" },
      },
      text = "Pull the south west lever to raise the claw once more.",
    },
    raiseCraneWithBar = {
      id = "raiseCraneWithBar",
      highlights = {
        { coords = { 1953, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_2" },
      },
      text = "Pull the south west lever to raise the claw.",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 9717, name = "Beaten book" },
      },
      text = "Read the beaten book.",
    },
    readScroll = {
      id = "readScroll",
      requires = {
        { name = "Scroll" },
      },
      text = "Read the scroll.",
    },
    rotateCraneFromLava = {
      id = "rotateCraneFromLava",
      highlights = {
        { coords = { 1955, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_1" },
      },
      text = "Pull the south east lever to rotate the claw back.",
    },
    rotateCraneToLava = {
      id = "rotateCraneToLava",
      highlights = {
        { coords = { 1955, 5148, 2 }, kind = "object", name = "ELEM2_FIRE_LEVER_1" },
      },
      text = "Pull the south east lever to rotate the claw.",
    },
    takeMindBar = {
      id = "takeMindBar",
      highlights = {
        { coords = { 1962, 5148, 0 }, kind = "object", name = "ELEM_EXTRACTOR_GUN" },
      },
      info = { "If you want to smith a mind shield after this quest, repeat this process one more time." },
      text = "Take the mind bar.",
    },
    takeSchematics = {
      id = "takeSchematics",
      dialog = { "Crane schematic" },
      highlights = {
        { coords = { 1952, 5148, 2 }, kind = "object", name = "ELEM2_MAINTENANCE_BOOK_CRATE" },
      },
      text = "Take crane schematics from the crate to the south.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3367, 3335, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOOKCASE" },
      },
      text = "Search the marked bookcase in the Exam Centre in the Dig Site.",
    },
    turnCorkscrew = {
      id = "turnCorkscrew",
      highlights = {
        { coords = { 1955, 5161, 2 }, kind = "object", name = "ELEM2_CORKSCREW" },
      },
      text = "Turn the corkscrew.",
    },
    turnCorkscrewAgain = {
      id = "turnCorkscrewAgain",
      highlights = {
        { coords = { 1955, 5161, 2 }, kind = "object", name = "ELEM2_CORKSCREW" },
      },
      text = "Turn the corkscrew again.",
    },
    turnCorkscrewToRetrieve = {
      id = "turnCorkscrewToRetrieve",
      highlights = {
        { coords = { 1955, 5161, 2 }, kind = "object", name = "ELEM2_CORKSCREW" },
      },
      text = "Turn the corkscrew.",
    },
    turnCorkscrewToRetrieveAgain = {
      id = "turnCorkscrewToRetrieveAgain",
      highlights = {
        { coords = { 1955, 5161, 2 }, kind = "object", name = "ELEM2_CORKSCREW" },
      },
      text = "Turn the corkscrew once more.",
    },
    turnEastValve = {
      id = "turnEastValve",
      highlights = {
        { coords = { 1957, 5161, 2 }, kind = "object", name = "ELEM2_VALVE_2" },
      },
      text = "Turn the north east water valve.",
    },
    turnEastValveAgain = {
      id = "turnEastValveAgain",
      highlights = {
        { coords = { 1957, 5161, 2 }, kind = "object", name = "ELEM2_VALVE_2" },
      },
      text = "Turn the north east water valve again.",
    },
    turnWestValve = {
      id = "turnWestValve",
      highlights = {
        { coords = { 1949, 5161, 2 }, kind = "object", name = "ELEM2_VALVE_1" },
      },
      text = "Turn the north west water valve.",
    },
    turnWestValveAgain = {
      id = "turnWestValveAgain",
      highlights = {
        { coords = { 1949, 5161, 2 }, kind = "object", name = "ELEM2_VALVE_1" },
      },
      text = "Turn the north west water valve again.",
    },
    unlockHatch = {
      id = "unlockHatch",
      rules = {
        {
          highlights = {
            { coords = { 2720, 9891, 0 }, kind = "object", name = "ELEM2_STAIRS_DOOR" },
          },
          text = "",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { ["goto"] = "goToWorkshopTopFloor", when = {} },
      },
      text = "Unlock the hatch the middle of the workshop.",
    },
    useBarOnGun = {
      id = "useBarOnGun",
      highlights = {
        { coords = { 1962, 5148, 0 }, kind = "object", name = "ELEM_EXTRACTOR_GUN" },
      },
      requires = {
        {
          name = "Primed bar. Bring an additional primed bar if you want to smith a mind shield after this quest",
        },
      },
      text = "Use the primed bar on the extractor gun in the east room.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "readBook", trackerValue = 1 },
    { id = "readScroll", trackerValue = 2 },
    {
      id = "getKey",
      rules = {
        {
          highlights = {
            { coords = { 2715, 9903, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_2_BOILER_MULTI" },
          },
          text = "",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { ["goto"] = "goToWorkshopTopFloor", when = {} },
      },
      text = "Search the machinery in the north of the elemental workshop.",
      trackerValue = 3,
    },
    {
      id = "unlockHatch",
      rules = {
        {
          highlights = {
            { coords = { 2720, 9891, 0 }, kind = "object", name = "ELEM2_STAIRS_DOOR" },
          },
          text = "",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        { ["goto"] = "goToWorkshopTopFloor", when = {} },
      },
      text = "Unlock the hatch the middle of the workshop.",
      trackerValue = 4,
    },
    {
      rules = {
        {
          ["goto"] = "goMakeMindHelmet",
          when = {
            { has = 9728 },
          },
        },
        {
          ["goto"] = "goMakeMindBar",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          ["goto"] = "primingABar",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG2" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG3" },
              },
            },
          },
        },
        {
          ["goto"] = "goPlaceCogs",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goRepairPipe",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "goGetCogsAndPipes",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goSortTubes",
          when = {
            { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
          },
        },
        {
          ["goto"] = "goRepairCrane",
          when = {
            { has = 9720 },
          },
        },
        {
          ["goto"] = "goMakeClaw",
          when = {
            { has = 9718 },
          },
        },
        {
          id = "takeSchematics",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          ["goto"] = "goMakeMindHelmet",
          when = {
            { has = 9728 },
          },
        },
        {
          ["goto"] = "goMakeMindBar",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          ["goto"] = "primingABar",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG2" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG3" },
              },
            },
          },
        },
        {
          ["goto"] = "goPlaceCogs",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goRepairPipe",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "goGetCogsAndPipes",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goSortTubes",
          when = {
            { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
          },
        },
        {
          ["goto"] = "goRepairCrane",
          when = {
            { has = 9720 },
          },
        },
        {
          ["goto"] = "goMakeClaw",
          when = {
            { has = 9718 },
          },
        },
        {
          id = "takeSchematics",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          ["goto"] = "goMakeMindHelmet",
          when = {
            { has = 9728 },
          },
        },
        {
          ["goto"] = "goMakeMindBar",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          ["goto"] = "primingABar",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG2" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG3" },
              },
            },
          },
        },
        {
          ["goto"] = "goPlaceCogs",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goRepairPipe",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "goGetCogsAndPipes",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goSortTubes",
          when = {
            { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
          },
        },
        {
          ["goto"] = "goRepairCrane",
          when = {
            { has = 9720 },
          },
        },
        {
          ["goto"] = "goMakeClaw",
          when = {
            { has = 9718 },
          },
        },
        {
          id = "takeSchematics",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          ["goto"] = "goMakeMindHelmet",
          when = {
            { has = 9728 },
          },
        },
        {
          ["goto"] = "goMakeMindBar",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          ["goto"] = "primingABar",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG2" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG3" },
              },
            },
          },
        },
        {
          ["goto"] = "goPlaceCogs",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goRepairPipe",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "goGetCogsAndPipes",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goSortTubes",
          when = {
            { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
          },
        },
        {
          ["goto"] = "goRepairCrane",
          when = {
            { has = 9720 },
          },
        },
        {
          ["goto"] = "goMakeClaw",
          when = {
            { has = 9718 },
          },
        },
        {
          id = "takeSchematics",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          ["goto"] = "goMakeMindHelmet",
          when = {
            { has = 9728 },
          },
        },
        {
          ["goto"] = "goMakeMindBar",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          ["goto"] = "primingABar",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG2" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG3" },
              },
            },
          },
        },
        {
          ["goto"] = "goPlaceCogs",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goRepairPipe",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "goGetCogsAndPipes",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goSortTubes",
          when = {
            { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
          },
        },
        {
          ["goto"] = "goRepairCrane",
          when = {
            { has = 9720 },
          },
        },
        {
          ["goto"] = "goMakeClaw",
          when = {
            { has = 9718 },
          },
        },
        {
          id = "takeSchematics",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          ["goto"] = "goMakeMindHelmet",
          when = {
            { has = 9728 },
          },
        },
        {
          ["goto"] = "goMakeMindBar",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_MIND_JIG" },
              },
            },
          },
        },
        {
          ["goto"] = "primingABar",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG2" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG3" },
              },
            },
          },
        },
        {
          ["goto"] = "goPlaceCogs",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goRepairPipe",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
                { eq = 1, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 2, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                { eq = 3, varbit = "ELEMENTAL_QUEST_2_AIR_COG1" },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_QUEST_2_WATER_STATE" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "goGetCogsAndPipes",
          when = {
            {
              all = {
                { eq = 5, varbit = "ELEMENTAL_QUEST_2_EARTH_PIPE_1_STATE" },
                { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
              },
            },
          },
        },
        {
          ["goto"] = "goSortTubes",
          when = {
            { gte = 1, varbit = "ELEMENTAL_QUEST_2_FIRE_STATE" },
          },
        },
        {
          ["goto"] = "goRepairCrane",
          when = {
            { has = 9720 },
          },
        },
        {
          ["goto"] = "goMakeClaw",
          when = {
            { has = 9718 },
          },
        },
        {
          id = "takeSchematics",
          when = {
            { box = { 1946, 5147, 1961, 5162, 2 } },
          },
        },
        { ["goto"] = "goToWorkshopMiddleFloor", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
