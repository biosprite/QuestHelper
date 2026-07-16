return {
  id = "olafs_quest",
  title = "Olafs Quest",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "OLAF_VAR" },
  requirements = {
    quests = {
      { title = "The Fremennik Trials" },
    },
    skills = {
      { boostable = true, level = 40, skill = "Firemaking" },
      { boostable = true, level = 50, skill = "Woodcutting" },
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
    { id = 590, name = "Tinderbox" },
    { id = 952, name = "Spade" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 143, name = "Prayer potions", quantity = -1 },
    },
  },
  enemies = {
    { name = "Skeleton fremennik (level 40)" },
    { name = "Ulfric (level 100)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "12000 Defence XP", "4 x Rubies", "Access to Brine Rats and the ability to receive them as a slayer task." },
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
        { id = 590, name = "Tinderbox" },
        { id = 952, name = "Spade" },
      },
      steps = {
        "talkToOlaf",
        "chopTree",
        "giveLogToOlaf",
        "talkToIngrid",
        "talkToVolf",
        "returnToOlaf",
        "useDampPlanks",
        "talkToOlafAfterPlanks",
      },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 952, name = "Spade" },
        { name = "10 free inventory slots" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = {
        "digHole",
        "killSkeleton",
        "searchPainting",
        "doPuzzle",
        "pickUpItems",
        "useBarrel",
        "useBarrel2",
        "openGate",
        "searchChest",
        "killUlfric",
        "searchChestAgain",
      },
      name = "Finding treasure",
    },
  },
  stepDefs = {
    chooseCircle = { id = "chooseCircle", text = "Click the circle key hole." },
    chooseCross = { id = "chooseCross", text = "Click the cross key hole." },
    chooseSquare = { id = "chooseSquare", text = "Click the square key hole." },
    chooseStar = { id = "chooseStar", text = "Click the star key hole." },
    chooseTriangle = { id = "chooseTriangle", text = "Click the triangle key hole." },
    chopTree = {
      id = "chopTree",
      highlights = {
        { coords = { 2749, 3735, 0 }, kind = "object", name = "OLAF_WINDSWEPT_TREE" },
      },
      requires = {
        { name = "Any axe" },
      },
      text = "Chop a log from the Windswept Tree east of Olaf.",
    },
    digHole = {
      id = "digHole",
      highlights = {
        { coords = { 2748, 3732, 0 }, kind = "tile" },
      },
      text = "Dig next to the Windswept Tree.",
    },
    doPuzzle = { id = "doPuzzle", text = "Click the boxes to turn the squares to solve the puzzle." },
    giveLogToOlaf = {
      id = "giveLogToOlaf",
      highlights = {
        { coords = { 2722, 3727, 0 }, kind = "npc", name = "OLAF" },
      },
      requires = {
        { id = 11035, name = "Windswept logs" },
      },
      text = "Bring the logs to Olaf Hradson north east of Rellekka.",
    },
    killSkeleton = {
      id = "killSkeleton",
      highlights = {
        { coords = { 2727, 10141, 0 }, kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL40" },
        { kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL40_B" },
        { kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL40_C" },
        { kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL50" },
        { kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL50_B" },
        { kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL50_C" },
        { kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL60" },
        { kind = "npc", name = "OLAF2_UNDEAD_VIKING_LVL60_B" },
      },
      substeps = {
        { id = "pickUpKey" },
      },
      text = "Go deeper into the caverns and kill a Skeleton Fremennik for a key.",
    },
    killUlfric = {
      id = "killUlfric",
      highlights = {
        { coords = { 2740, 10164, 0 }, kind = "npc", name = "OLAF2_ULFRIC" },
      },
      text = "Kill Ulfric.",
    },
    openGate = {
      id = "openGate",
      highlights = {
        { coords = { 2725, 10168, 0 }, kind = "object", name = "OLAF2_RUSTY_GATE_PUZZLE" },
      },
      requires = {
        { name = "Key" },
      },
      substeps = {
        { id = "chooseCircle" },
        { id = "chooseCross" },
        { id = "chooseSquare" },
        { id = "chooseStar" },
        { id = "chooseTriangle" },
      },
      text = "Open the gate on the walkway, clicking the key hole which matches your key.",
    },
    pickUpItems = {
      id = "pickUpItems",
      requires = {
        { id = 11045, name = "Rotten barrel", quantity = 2 },
        { id = 954, name = "Rope", quantity = 6 },
      },
      substeps = {
        { id = "pickUpItems2" },
      },
      text = "Pick up 2 rotten barrels and 6 ropes from around the room.",
    },
    pickUpItems2 = {
      id = "pickUpItems2",
      requires = {
        { id = 11045, name = "Rotten barrel" },
        { id = 954, name = "Rope", quantity = 3 },
      },
      text = "Pick up 1 rotten barrels and 3 ropes from around the room.",
    },
    pickUpKey = {
      id = "pickUpKey",
      requires = {
        { name = "Key" },
      },
      text = "Pick up the dropped key.",
    },
    returnToOlaf = {
      id = "returnToOlaf",
      highlights = {
        { coords = { 2722, 3727, 0 }, kind = "npc", name = "OLAF" },
      },
      text = "Return to Olaf Hradson north east of Rellekka.",
    },
    searchChest = {
      id = "searchChest",
      highlights = {
        { coords = { 2740, 10164, 0 }, kind = "object", name = "OLAF2_CHEST_CLOSED" },
        { kind = "object", name = "OLAF2_CHEST_OPEN" },
      },
      text = "WALK off the remaining walkway, and search the chest in the wreck. Be prepared to fight Ulfric.",
    },
    searchChestAgain = {
      id = "searchChestAgain",
      highlights = {
        { coords = { 2740, 10164, 0 }, kind = "object", name = "OLAF2_CHEST_CLOSED" },
        { kind = "object", name = "OLAF2_CHEST_OPEN" },
      },
      text = "Search the chest again to finish the quest.",
    },
    searchPainting = {
      id = "searchPainting",
      highlights = {
        { coords = { 2707, 10147, 0 }, kind = "object", name = "OLAF2_SKULL_PUZZLE_WALL" },
      },
      text = "Search the picture wall in the north room.",
    },
    talkToIngrid = {
      id = "talkToIngrid",
      highlights = {
        { coords = { 2670, 3670, 0 }, kind = "npc", name = "OLAF_INGRID" },
      },
      requires = {
        { id = 11032, name = "Crude carving" },
      },
      text = "Talk to Ingrid Hradson near the well in southeast Rellekka.",
    },
    talkToOlaf = {
      id = "talkToOlaf",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2722, 3727, 0 }, kind = "npc", name = "OLAF" },
      },
      text = "Talk to Olaf Hradson north east of Rellekka.",
    },
    talkToOlafAfterPlanks = {
      id = "talkToOlafAfterPlanks",
      dialog = { "Alright, here, have some food. Now give me the map." },
      highlights = {
        { coords = { 2722, 3727, 0 }, kind = "npc", name = "OLAF" },
      },
      requires = {
        { name = "Food", quantity = -1 },
      },
      text = "Talk to Olaf again, and give him some food.",
    },
    talkToVolf = {
      id = "talkToVolf",
      highlights = {
        { coords = { 2662, 3700, 0 }, kind = "npc", name = "OLAF_VOLF" },
      },
      requires = {
        { id = 11033, name = "Cruder carving" },
      },
      text = "Talk to Volf Olafson north of the longhall in Rellekka.",
    },
    useBarrel = {
      id = "useBarrel",
      highlights = {
        { coords = { 2722, 10168, 0 }, kind = "object", name = "OLAF2_INVIS_HOTSPOT_BARREL1" },
      },
      requires = {
        { id = 11045, name = "Rotten barrel" },
        { id = 954, name = "Rope", quantity = 3 },
      },
      text = "WALK onto the walkway to the east, and use a barrel on it to repair it.",
    },
    useBarrel2 = {
      id = "useBarrel2",
      highlights = {
        { coords = { 2724, 10168, 0 }, kind = "object", name = "OLAF2_INVIS_HOTSPOT_BARREL2" },
      },
      requires = {
        { id = 11045, name = "Rotten barrel" },
        { id = 954, name = "Rope", quantity = 3 },
      },
      text = "WALK on the walkway and repair the next hole in it.",
    },
    useDampPlanks = {
      id = "useDampPlanks",
      highlights = {
        { coords = { 2724, 3728, 0 }, kind = "object", name = "OLAF_MULTI_FIRE" },
      },
      requires = {
        { id = 11031, name = "Damp planks" },
      },
      text = "Use the damp planks on Olaf's embers.",
    },
  },
  steps = {
    { id = "talkToOlaf", trackerValue = 0 },
    {
      rules = {
        {
          id = "giveLogToOlaf",
          when = {
            { has = 11035 },
          },
        },
        { id = "chopTree", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToVolf",
          when = {
            { gte = 1, varbit = "OLAF_INGRID_QUEST" },
          },
        },
        { id = "talkToIngrid", when = {} },
      },
      trackerValue = 20,
    },
    { id = "returnToOlaf", trackerValue = 30 },
    { id = "useDampPlanks", trackerValue = 40 },
    { id = "talkToOlafAfterPlanks", trackerValue = 50 },
    {
      rules = {
        {
          id = "searchChestAgain",
          when = {
            {
              all = {
                { box = { 2726, 10154, 2749, 10170, 0 } },
                { eq = 1, varbit = "OLAF2_KILLED_ULFRIC" },
              },
            },
          },
        },
        {
          id = "killUlfric",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2726, 10154, 2749, 10170, 0 } },
              },
            },
          },
        },
        {
          id = "searchChest",
          when = {
            { box = { 2726, 10154, 2749, 10170, 0 } },
          },
        },
        {
          id = "chooseStar",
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
          id = "chooseCircle",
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
          id = "chooseTriangle",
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
          id = "chooseSquare",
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
          id = "chooseCross",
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
          id = "openGate",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { eq = 1, varbit = "OLAF2_WALKWAY_2" },
              },
            },
          },
        },
        {
          id = "useBarrel2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "OLAF2_WALKWAY_1" },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { has = 11045 },
                { has = 954, quantity = 3 },
              },
            },
          },
        },
        {
          id = "pickUpItems2",
          when = {
            {
              all = {
                { eq = 1, varbit = "OLAF2_WALKWAY_1" },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useBarrel",
          when = {
            {
              all = {
                { has = 11045, quantity = 2 },
                { has = 954, quantity = 6 },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpItems",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "doPuzzle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchPainting",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2689, 10116, 2707, 10141, 0 } },
                    { box = { 2707, 10118, 2739, 10148, 0 } },
                  },
                },
                { UNSUPPORTED = true },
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
                    { box = { 2689, 10116, 2707, 10141, 0 } },
                    { box = { 2707, 10118, 2739, 10148, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSkeleton",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2689, 10116, 2707, 10141, 0 } },
                    { box = { 2707, 10118, 2739, 10148, 0 } },
                  },
                },
              },
            },
          },
        },
        { id = "digHole", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "searchChestAgain",
          when = {
            {
              all = {
                { box = { 2726, 10154, 2749, 10170, 0 } },
                { eq = 1, varbit = "OLAF2_KILLED_ULFRIC" },
              },
            },
          },
        },
        {
          id = "killUlfric",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2726, 10154, 2749, 10170, 0 } },
              },
            },
          },
        },
        {
          id = "searchChest",
          when = {
            { box = { 2726, 10154, 2749, 10170, 0 } },
          },
        },
        {
          id = "chooseStar",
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
          id = "chooseCircle",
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
          id = "chooseTriangle",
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
          id = "chooseSquare",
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
          id = "chooseCross",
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
          id = "openGate",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { eq = 1, varbit = "OLAF2_WALKWAY_2" },
              },
            },
          },
        },
        {
          id = "useBarrel2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "OLAF2_WALKWAY_1" },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { has = 11045 },
                { has = 954, quantity = 3 },
              },
            },
          },
        },
        {
          id = "pickUpItems2",
          when = {
            {
              all = {
                { eq = 1, varbit = "OLAF2_WALKWAY_1" },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useBarrel",
          when = {
            {
              all = {
                { has = 11045, quantity = 2 },
                { has = 954, quantity = 6 },
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpItems",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2691, 10143, 2706, 10170, 0 } },
                    { box = { 2707, 10149, 2735, 10170, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "doPuzzle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchPainting",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2689, 10116, 2707, 10141, 0 } },
                    { box = { 2707, 10118, 2739, 10148, 0 } },
                  },
                },
                { UNSUPPORTED = true },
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
                    { box = { 2689, 10116, 2707, 10141, 0 } },
                    { box = { 2707, 10118, 2739, 10148, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSkeleton",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2689, 10116, 2707, 10141, 0 } },
                    { box = { 2707, 10118, 2739, 10148, 0 } },
                  },
                },
              },
            },
          },
        },
        { id = "digHole", when = {} },
      },
      trackerValue = 70,
    },
  },
  spec = "1.0",
}
