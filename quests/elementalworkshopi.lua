return {
  id = "elemental_workshop_i",
  title = "Elemental Workshop I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ELEMENTAL_WORKSHOP_BITS" },
  requirements = {
    skills = {
      { level = 20, skill = "Mining" },
      { level = 20, skill = "Smithing" },
      { level = 20, skill = "Crafting" },
    },
  },
  itemsRequired = {
    { id = 946, name = "Knife" },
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
    { id = 1733, name = "Needle" },
    { id = 1734, name = "Thread" },
    { id = 1741, name = "Leather" },
    { id = 2347, name = "Hammer" },
    { id = 453, name = "Coal", quantity = 4 },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "5000 Crafting XP",
      "5000 Smithing XP",
      "1 x An Elemental Shield",
      "Access to the Elemental Workshop.",
      "Ability to craft and wield Elemental equipment.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 946, name = "Knife" },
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
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread" },
        { id = 1741, name = "Leather" },
        { id = 2347, name = "Hammer" },
        { id = 453, name = "Coal", quantity = 4 },
      },
      steps = {
        "searchBookcase",
        "readBook",
        "useKnifeOnBook",
        "openOddWall",
        "goDownStairs",
        "turnEastControl",
        "turnWestControl",
        "pullLever",
        "fixBellows",
        "pullBellowsLever",
        "getStoneBowl",
        "useBowlOnLava",
        "useLavaOnFurnace",
        "mineRock",
        "killRock",
        "pickUpOre",
        "forgeBar",
        "smithShield",
      },
      name = "Forging a Shield",
    },
  },
  shared = {
    enterElementalWorkshop = {
      rules = {
        {
          id = "goDownStairs",
          when = {
            { box = { 2709, 3496, 2711, 3498, 0 } },
          },
        },
        {
          id = "openOddWall",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useKnifeOnBook",
          when = {
            { has = 2886 },
          },
        },
        { id = "searchBookcase", when = {} },
      },
    },
    goMakeShield = {
      rules = {
        {
          id = "smithShield",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { has = 2893 },
              },
            },
          },
        },
        {
          id = "forgeBar",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { has = 2892 },
              },
            },
          },
        },
        {
          id = "pickUpOre",
          when = {
            {
              all = {
                { npc = 2892 },
              },
            },
          },
        },
        {
          id = "killRock",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "mineRock",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        {
          id = "goDownStairs",
          when = {
            { box = { 2709, 3496, 2711, 3498, 0 } },
          },
        },
        { id = "openOddWall", when = {} },
      },
    },
    goReadBook = {
      rules = {
        {
          id = "readBook",
          when = {
            { has = 2886 },
          },
        },
        { id = "searchBookcase", when = {} },
      },
    },
    goSolveAir = {
      rules = {
        {
          id = "pullBellowsLever",
          when = {
            {
              all = {
                { has = 1733 },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_WORKSHOP_LEATHER" },
                    { has = 1741 },
                  },
                },
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_BELLOWS" },
                { box = { 2682, 9862, 2747, 9927, 0 } },
              },
            },
          },
        },
        {
          id = "fixBellows",
          when = {
            {
              all = {
                { has = 1733 },
                {
                  any = {
                    { eq = 1, varbit = "ELEMENTAL_WORKSHOP_LEATHER" },
                    { has = 1741 },
                  },
                },
                { box = { 2682, 9862, 2747, 9927, 0 } },
              },
            },
          },
        },
        {
          id = "searchLeatherCrate",
          when = {
            {
              all = {
                { has = 1733 },
                { box = { 2682, 9862, 2747, 9927, 0 } },
              },
            },
          },
        },
        {
          id = "searchNeedleCrate",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        {
          id = "goDownStairs",
          when = {
            { box = { 2709, 3496, 2711, 3498, 0 } },
          },
        },
        { id = "openOddWall", when = {} },
      },
    },
    goSolveFire = {
      rules = {
        {
          id = "useLavaOnFurnace",
          when = {
            {
              all = {
                { has = 2888 },
                { box = { 2682, 9862, 2747, 9927, 0 } },
              },
            },
          },
        },
        {
          id = "useBowlOnLava",
          when = {
            {
              all = {
                { has = 2888 },
                { box = { 2682, 9862, 2747, 9927, 0 } },
              },
            },
          },
        },
        {
          id = "getStoneBowl",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        {
          id = "goDownStairs",
          when = {
            { box = { 2709, 3496, 2711, 3498, 0 } },
          },
        },
        { id = "openOddWall", when = {} },
      },
    },
    goSolveWater = {
      rules = {
        {
          id = "pullLever",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_GATE2" },
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_GATE1" },
              },
            },
          },
        },
        {
          id = "turnWestControl",
          when = {
            {
              all = {
                { box = { 2682, 9862, 2747, 9927, 0 } },
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_GATE2" },
              },
            },
          },
        },
        {
          id = "turnEastControl",
          when = {
            { box = { 2682, 9862, 2747, 9927, 0 } },
          },
        },
        {
          id = "goDownStairs",
          when = {
            { box = { 2709, 3496, 2711, 3498, 0 } },
          },
        },
        { id = "openOddWall", when = {} },
      },
    },
  },
  stepDefs = {
    fixBellows = {
      id = "fixBellows",
      highlights = {
        { coords = { 2735, 9884, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_BELLOWS_MULTILOC" },
      },
      requires = {
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread" },
        { id = 1741, name = "Leather" },
      },
      substeps = {
        { id = "searchLeatherCrate" },
        { id = "searchNeedleCrate" },
      },
      text = "Repair the bellows in the east room.",
    },
    forgeBar = {
      id = "forgeBar",
      highlights = {
        { coords = { 2726, 9875, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_FURNACE" },
        { id = 2892, kind = "item" },
      },
      requires = {
        { id = 2892, name = "Elemental ore" },
        { id = 453, name = "Coal", quantity = 4 },
      },
      text = "Use the elemental ore on the furnace in the south room.",
    },
    getStoneBowl = {
      id = "getStoneBowl",
      highlights = {
        { coords = { 2724, 9894, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_BOX_4" },
      },
      text = "Search the boxes in the north east of the central room.",
    },
    goDownStairs = {
      id = "goDownStairs",
      highlights = {
        { coords = { 2711, 3498, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_SPIRALSTAIRSTOP" },
      },
      text = "Climb down the staircase.",
    },
    killRock = {
      id = "killRock",
      highlights = {
        { coords = { 2703, 9897, 0 }, kind = "npc", name = "ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION" },
      },
      text = "Kill the rock elemental that appeared.",
    },
    mineRock = {
      id = "mineRock",
      highlights = {
        {
          coords = { 2703, 9894, 0 },
          kind = "npc",
          name = "ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION_ROCK",
        },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine one of the elemental rocks in the west room, ready to fight a level 35.",
    },
    openOddWall = {
      id = "openOddWall",
      highlights = {
        { coords = { 2709, 3495, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_ODDWALL_L" },
      },
      requires = {
        { id = 9715, name = "Slashed book" },
      },
      text = "Open the odd wall to the north of the bookcase.",
    },
    pickUpOre = {
      id = "pickUpOre",
      requires = {
        { id = 2892, name = "Elemental ore" },
      },
      text = "Pick up the elemental ore.",
    },
    pullBellowsLever = {
      id = "pullBellowsLever",
      highlights = {
        { coords = { 2734, 9887, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_AIR_LEVER" },
      },
      text = "Pull the lever next to the bellows.",
    },
    pullLever = {
      id = "pullLever",
      highlights = {
        { coords = { 2722, 9906, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_WATER_LEVER" },
      },
      text = "Pull the lever in the north room.",
    },
    readBook = {
      id = "readBook",
      dialog = { "Yes." },
      requires = {
        { id = 2886, name = "Battered book" },
      },
      text = "Read the battered book.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 2716, 3482, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_BOOKCASE" },
      },
      text = "Search the marked bookcase in Seers' Village.",
    },
    searchLeatherCrate = {
      id = "searchLeatherCrate",
      highlights = {
        { coords = { 2717, 9894, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_BOX_1" },
      },
      text = "Search the marked crate for some leather.",
    },
    searchNeedleCrate = {
      id = "searchNeedleCrate",
      highlights = {
        { coords = { 2700, 9887, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_BOX_2" },
      },
      text = "Search the stacked crates in the west room for a needle.",
    },
    smithShield = {
      id = "smithShield",
      highlights = {
        { coords = { 2717, 9888, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_WORKBENCH" },
        { id = 2893, kind = "item" },
      },
      requires = {
        { id = 2893, name = "Elemental bar" },
        { id = 2347, name = "Hammer" },
        { id = 9715, name = "Slashed book" },
      },
      text = "Use the bar on one of the workbenches in the central room to complete the quest.",
    },
    turnEastControl = {
      id = "turnEastControl",
      highlights = {
        { coords = { 2726, 9908, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_VALVE_1" },
      },
      text = "Turn the marked water control in the north room.",
    },
    turnWestControl = {
      id = "turnWestControl",
      highlights = {
        { coords = { 2713, 9908, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_VALVE_2" },
      },
      text = "Turn the other marked water control in the north room.",
    },
    useBowlOnLava = {
      id = "useBowlOnLava",
      highlights = {
        { coords = { 2717, 9871, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_TROUGH_2" },
        { id = 2888, kind = "item" },
      },
      requires = {
        { id = 2888, name = "A stone bowl" },
      },
      text = "Use the stone bowl on the lava trough in the south room.",
    },
    useKnifeOnBook = {
      id = "useKnifeOnBook",
      requires = {
        { id = 946, name = "Knife" },
        { id = 2886, name = "Battered book" },
      },
      text = "Use a knife on the battered book.",
    },
    useLavaOnFurnace = {
      id = "useLavaOnFurnace",
      highlights = {
        { coords = { 2726, 9875, 0 }, kind = "object", name = "ELEMENTAL_WORKSHOP_FURNACE" },
        { id = 2888, kind = "item" },
      },
      requires = {
        { id = 2888, name = "A stone bowl" },
      },
      text = "Use the lava-filled bowl on the furnace.",
    },
  },
  steps = {
    {
      rules = {
        {
          ["goto"] = "goMakeShield",
          when = {
            {
              all = {
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_SWITCH" },
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_BELLOWS_SWITCH" },
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_FIRE" },
              },
            },
          },
        },
        {
          ["goto"] = "goSolveFire",
          when = {
            {
              all = {
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_SWITCH" },
                { eq = 1, varbit = "ELEMENTAL_WORKSHOP_BELLOWS_SWITCH" },
              },
            },
          },
        },
        {
          ["goto"] = "goSolveAir",
          when = {
            { eq = 1, varbit = "ELEMENTAL_WORKSHOP_SWITCH" },
          },
        },
        {
          ["goto"] = "goSolveWater",
          when = {
            { bit = 15, eq = 1, var = "ELEMENTAL_WORKSHOP_BITS" },
          },
        },
        {
          ["goto"] = "enterElementalWorkshop",
          when = {
            { bit = 1, eq = 1, var = "ELEMENTAL_WORKSHOP_BITS" },
          },
        },
        { ["goto"] = "goReadBook", when = {} },
      },
      trackerValue = 0,
    },
  },
  spec = "1.0",
}
