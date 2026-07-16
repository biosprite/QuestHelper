return {
  id = "forgettable_tale",
  title = "Forgettable Tale",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "FORGET_MAIN_VAR" },
  requirements = {
    quests = {
      { title = "The Giant Dwarf" },
      { title = "Fishing Contest" },
    },
    skills = {
      { boostable = true, level = 22, skill = "Cooking" },
      { boostable = true, level = 17, skill = "Farming" },
    },
  },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 500 },
    { id = 6008, name = "Barley malt", quantity = 2 },
    { id = 1929, name = "Bucket of water", quantity = 2 },
    { id = 5343, name = "Seed dibber" },
    { id = 5341, name = "Rake" },
    { id = 1971, name = "Kebab" },
    { id = 1917, name = "Beer", quantity = 3 },
    { id = 1913, name = "Dwarven stout" },
    { id = 1919, name = "Beer glass" },
    { id = -1, name = "A random item per player", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 14753, name = "Grand exchange teleport to access the Mine Cart from there" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "5000 Cooking XP", "5000 Farming XP", "2 x Dwarven Stout (m)" },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 500 },
        { id = 6008, name = "Barley malt", quantity = 2 },
        { id = 1929, name = "Bucket of water", quantity = 2 },
        { id = 5343, name = "Seed dibber" },
        { id = 5341, name = "Rake" },
        { id = 1913, name = "Dwarven stout" },
        { id = 1919, name = "Beer glass" },
        { id = -1, name = "A random item per player", quantity = -1 },
      },
      steps = {
        "topStep",
        "goTalkDrunkDwarf",
        "goTalkDrunkDwarfAgain",
        "goTalkRowdyDwarf",
        "goTalkToKhorvak",
        "goGiveKhorvakBeer",
        "goTalkToGuass",
        "goTalkToRind",
        "goPlantKelda",
        "waitForKelda",
        "goHarvestKelda",
        "goBrew",
        "pickupPot",
        "buyYeast",
        "addWater",
        "addMalts",
        "addKelda",
        "addYeast",
        "waitBrewing",
        "goTurnValve",
        "goUseGlass",
        "goGiveDrunkenDwarfKelda",
      },
      name = "Brewing",
    },
    {
      steps = { "goTalkToConductor", "goTalkToDirector", "goTakeSecretCart" },
      name = "Unlocking the tunnels",
    },
    {
      steps = {
        "searchBox1",
        "startPuzzle1",
        "puzzle1P1",
        "puzzle1P2",
        "puzzle1Ok",
        "takePuzzle1Cart",
        "searchPuzzle1Box",
        "returnFromPuzzle1",
      },
      name = "Puzzle 1",
    },
    {
      steps = {
        "startPuzzle2",
        "puzzle2P1",
        "puzzle2P2",
        "puzzle2P3",
        "puzzle2Ok",
        "takePuzzle2Cart",
        "searchPuzzle2Box",
        "returnFromPuzzle2",
      },
      name = "Puzzle 2",
    },
    {
      steps = {
        "startPuzzle3",
        "puzzle3P1",
        "puzzle3P2",
        "puzzle3P3",
        "puzzle3P4",
        "puzzle3Ok",
        "takePuzzle3Cart",
      },
      name = "Puzzle 3",
    },
    { steps = { "leaveListeningRoom1" }, name = "Overhear plans" },
    {
      steps = {
        "searchBox2",
        "startPuzzle4",
        "puzzle4P1",
        "puzzle4P2",
        "puzzle4P3",
        "puzzle4Ok",
        "takePuzzle4Cart",
        "searchPuzzle4Box",
        "returnFromPuzzle4",
      },
      name = "Puzzle 4",
    },
    {
      steps = {
        "startPuzzle5",
        "puzzle5P1",
        "puzzle5P2",
        "puzzle5P3",
        "puzzle5P4",
        "puzzle5Ok",
        "takePuzzle5Cart",
        "searchPuzzle5Box",
        "returnFromPuzzle5",
      },
      name = "Puzzle 5",
    },
    {
      steps = {
        "startPuzzle6",
        "puzzle6P1",
        "puzzle6P2",
        "puzzle6P3",
        "puzzle6P4",
        "puzzle6P5",
        "puzzle6Ok",
        "takePuzzle6Cart",
      },
      name = "Puzzle 6",
    },
    { steps = { "searchBookcase", "searchCrate1", "leaveLibrary" }, name = "The Library" },
    {
      steps = {
        "searchBox3",
        "startPuzzle7",
        "puzzle7P1",
        "puzzle7P2",
        "puzzle7P3",
        "puzzle7P4",
        "puzzle7Ok",
        "takePuzzle7Cart",
        "searchPuzzle7Box",
        "returnFromPuzzle7",
      },
      name = "Puzzle 7",
    },
    {
      steps = {
        "startPuzzle8",
        "puzzle8P1",
        "puzzle8P2",
        "puzzle8P3",
        "puzzle8P4",
        "puzzle8P5",
        "puzzle8P6",
        "puzzle8Ok",
        "takePuzzle8Cart",
        "searchPuzzle8Box",
        "returnFromPuzzle8",
      },
      name = "Puzzle 8",
    },
    {
      steps = {
        "startPuzzle9",
        "puzzle9P1",
        "puzzle9P2",
        "puzzle9P3",
        "puzzle9P4",
        "puzzle9P5",
        "puzzle9P6",
        "puzzle9P7",
        "puzzle9P8",
        "puzzle9Ok",
        "takePuzzle9Cart",
        "watchCutscene",
      },
      name = "Puzzle 9",
    },
    {
      requirements = {
        { id = 1917, name = "Beer" },
        { id = 1971, name = "Kebab" },
      },
      steps = { "goReturnToVeldaban", "goEatKebab" },
      name = "A Drunken Tale",
    },
  },
  shared = {
    goBrew = {
      rules = {
        {
          id = "goUpstairsPub",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Go brew the hops.",
    },
    goDoPuzzle1 = {
      rules = {
        {
          id = "searchPuzzle1Box",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        {
          id = "puzzle1Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF3" },
              },
            },
          },
        },
        {
          id = "takePuzzle1Cart",
          when = {
            {
              all = {
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF3" },
              },
            },
          },
        },
        {
          id = "puzzle1P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle1P1",
          when = {
            {
              all = {
                { widget = { "ok" } },
              },
            },
          },
        },
        {
          id = "startPuzzle1",
          when = {
            {
              all = {
                { box = { 1859, 4931, 1918, 4989, 0 } },
                { eq = 1, varbit = "FORGET_START_EMPTIED" },
              },
            },
          },
        },
        {
          id = "searchBox1",
          when = {
            { box = { 1859, 4931, 1918, 4989, 0 } },
          },
        },
        { ["goto"] = "goTakeSecretCart", when = {} },
      },
    },
    goDoPuzzle2 = {
      rules = {
        {
          id = "searchPuzzle2Box",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        {
          id = "puzzle2Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF2" },
                { eq = 1, varbit = "FORGET_IF5" },
              },
            },
          },
        },
        {
          id = "takePuzzle2Cart",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF2" },
                { eq = 1, varbit = "FORGET_IF5" },
              },
            },
          },
        },
        {
          id = "puzzle2P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF2" },
              },
            },
          },
        },
        {
          id = "puzzle2P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle2P1",
          when = {
            { widget = { "ok" } },
          },
        },
        {
          id = "returnFromPuzzle1",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        { id = "startPuzzle2", when = {} },
      },
    },
    goDoPuzzle3 = {
      rules = {
        {
          id = "puzzle3Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 1, varbit = "FORGET_IF7" },
              },
            },
          },
        },
        {
          id = "takePuzzle3Cart",
          when = {
            {
              all = {
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 1, varbit = "FORGET_IF7" },
              },
            },
          },
        },
        {
          id = "puzzle3P4",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 1, varbit = "FORGET_IF6" },
              },
            },
          },
        },
        {
          id = "puzzle3P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
              },
            },
          },
        },
        {
          id = "puzzle3P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle3P1",
          when = {
            { widget = { "ok" } },
          },
        },
        {
          id = "returnFromPuzzle2",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        { id = "startPuzzle3", when = {} },
      },
    },
    goDoPuzzle4 = {
      rules = {
        {
          id = "searchPuzzle4Box",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        {
          id = "puzzle4Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF5" },
              },
            },
          },
        },
        {
          id = "takePuzzle4Cart",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF5" },
              },
            },
          },
        },
        {
          id = "puzzle4P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_START_EMPTIED" },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF2" },
              },
            },
          },
        },
        {
          id = "puzzle4P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_START_EMPTIED" },
                { eq = 1, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle4P1",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_START_EMPTIED" },
              },
            },
          },
        },
        {
          id = "startPuzzle4",
          when = {
            { eq = 1, varbit = "FORGET_START_EMPTIED" },
          },
        },
        { id = "searchBox2", when = {} },
      },
    },
    goDoPuzzle5 = {
      rules = {
        {
          id = "returnFromPuzzle4",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        {
          id = "searchPuzzle5Box",
          when = {
            { box = { 1904, 4984, 1908, 4988, 3 } },
          },
        },
        {
          id = "puzzle5Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 1, varbit = "FORGET_IF11" },
              },
            },
          },
        },
        {
          id = "takePuzzle5Cart",
          when = {
            {
              all = {
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 1, varbit = "FORGET_IF11" },
              },
            },
          },
        },
        {
          id = "puzzle5P4",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 1, varbit = "FORGET_IF6" },
              },
            },
          },
        },
        {
          id = "puzzle5P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
              },
            },
          },
        },
        {
          id = "puzzle5P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle5P1",
          when = {
            {
              all = {
                { widget = { "ok" } },
              },
            },
          },
        },
        { id = "startPuzzle5", when = {} },
      },
    },
    goDoPuzzle6 = {
      rules = {
        {
          id = "returnFromPuzzle5",
          when = {
            { box = { 1904, 4984, 1908, 4988, 3 } },
          },
        },
        {
          id = "puzzle6Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF10" },
                { eq = 2, varbit = "FORGET_IF12" },
              },
            },
          },
        },
        {
          id = "takePuzzle6Cart",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF10" },
                { eq = 2, varbit = "FORGET_IF12" },
              },
            },
          },
        },
        {
          id = "puzzle6P5",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF10" },
              },
            },
          },
        },
        {
          id = "puzzle6P4",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
              },
            },
          },
        },
        {
          id = "puzzle6P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
              },
            },
          },
        },
        {
          id = "puzzle6P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle6P1",
          when = {
            {
              all = {
                { widget = { "ok" } },
              },
            },
          },
        },
        { id = "startPuzzle6", when = {} },
      },
    },
    goDoPuzzle7 = {
      rules = {
        {
          id = "searchPuzzle7Box",
          when = {
            {
              all = {
                { box = { 1904, 4984, 1908, 4988, 3 } },
              },
            },
          },
        },
        {
          id = "puzzle7Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 2, varbit = "FORGET_IF6" },
              },
            },
          },
        },
        {
          id = "takePuzzle7Cart",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 2, varbit = "FORGET_IF6" },
              },
            },
          },
        },
        {
          id = "puzzle7P4",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
              },
            },
          },
        },
        {
          id = "puzzle7P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
              },
            },
          },
        },
        {
          id = "puzzle7P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle7P1",
          when = {
            {
              all = {
                { widget = { "ok" } },
              },
            },
          },
        },
        {
          id = "startPuzzle7",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_START_EMPTIED" },
              },
            },
          },
        },
        { id = "searchBox3", when = {} },
      },
    },
    goDoPuzzle8 = {
      rules = {
        {
          id = "returnFromPuzzle7",
          when = {
            {
              all = {
                { box = { 1904, 4984, 1908, 4988, 3 } },
              },
            },
          },
        },
        {
          id = "searchPuzzle8Box",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        {
          id = "puzzle8Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 2, varbit = "FORGET_IF5" },
                { eq = 1, varbit = "FORGET_IF7" },
                { eq = 1, varbit = "FORGET_IF9" },
                { eq = 1, varbit = "FORGET_IF12" },
              },
            },
          },
        },
        {
          id = "takePuzzle8Cart",
          when = {
            {
              all = {
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 2, varbit = "FORGET_IF5" },
                { eq = 1, varbit = "FORGET_IF7" },
                { eq = 1, varbit = "FORGET_IF9" },
                { eq = 1, varbit = "FORGET_IF12" },
              },
            },
          },
        },
        {
          id = "puzzle8P6",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 2, varbit = "FORGET_IF5" },
                { eq = 1, varbit = "FORGET_IF7" },
                { eq = 1, varbit = "FORGET_IF9" },
              },
            },
          },
        },
        {
          id = "puzzle8P5",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 2, varbit = "FORGET_IF5" },
                { eq = 1, varbit = "FORGET_IF7" },
              },
            },
          },
        },
        {
          id = "puzzle8P4",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
                { eq = 2, varbit = "FORGET_IF5" },
              },
            },
          },
        },
        {
          id = "puzzle8P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
                { eq = 2, varbit = "FORGET_IF3" },
              },
            },
          },
        },
        {
          id = "puzzle8P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 2, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle8P1",
          when = {
            {
              all = {
                { widget = { "ok" } },
              },
            },
          },
        },
        { id = "startPuzzle8", when = {} },
      },
    },
    goDoPuzzle9 = {
      rules = {
        {
          id = "returnFromPuzzle8",
          when = {
            {
              all = {
                { box = { 1896, 4984, 1899, 4987, 3 } },
              },
            },
          },
        },
        {
          id = "puzzle9Ok",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 2, varbit = "FORGET_IF8" },
                { eq = 1, varbit = "FORGET_IF11" },
                { eq = 2, varbit = "FORGET_IF14" },
                { eq = 2, varbit = "FORGET_IF17" },
              },
            },
          },
        },
        {
          id = "takePuzzle9Cart",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 2, varbit = "FORGET_IF8" },
                { eq = 1, varbit = "FORGET_IF11" },
                { eq = 2, varbit = "FORGET_IF14" },
                { eq = 2, varbit = "FORGET_IF17" },
              },
            },
          },
        },
        {
          id = "puzzle9P8",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 2, varbit = "FORGET_IF8" },
                { eq = 1, varbit = "FORGET_IF11" },
                { eq = 2, varbit = "FORGET_IF14" },
              },
            },
          },
        },
        {
          id = "puzzle9P7",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 2, varbit = "FORGET_IF8" },
                { eq = 1, varbit = "FORGET_IF11" },
              },
            },
          },
        },
        {
          id = "puzzle9P6",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF6" },
                { eq = 2, varbit = "FORGET_IF8" },
              },
            },
          },
        },
        {
          id = "puzzle9P5",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
                { eq = 1, varbit = "FORGET_IF6" },
              },
            },
          },
        },
        {
          id = "puzzle9P4",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
                { eq = 2, varbit = "FORGET_IF4" },
              },
            },
          },
        },
        {
          id = "puzzle9P3",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
                { eq = 1, varbit = "FORGET_IF2" },
              },
            },
          },
        },
        {
          id = "puzzle9P2",
          when = {
            {
              all = {
                { widget = { "ok" } },
                { eq = 1, varbit = "FORGET_IF1" },
              },
            },
          },
        },
        {
          id = "puzzle9P1",
          when = {
            {
              all = {
                { widget = { "ok" } },
              },
            },
          },
        },
        { id = "startPuzzle9", when = {} },
      },
    },
    goHarvestKelda = {
      rules = {
        {
          highlights = {
            { coords = { 2854, 10203, 0 }, kind = "object", name = "FARMING_HOPS_PATCH_KELDAGRIM" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Harvest the kelda hops.",
    },
    goPlantKelda = {
      rules = {
        {
          highlights = {
            { coords = { 2854, 10203, 0 }, kind = "object", name = "FARMING_HOPS_PATCH_KELDAGRIM" },
            { id = 6112, kind = "item" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2816, 10112, 2950, 10239, 0 } },
                { gte = 3, varbit = "FORGET_FARMING" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2854, 10203, 0 }, kind = "object", name = "FARMING_HOPS_PATCH_KELDAGRIM" },
            { id = 5341, kind = "item" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Grow the kelda seed near Rind.",
    },
    goTakeSecretCart = {
      rules = {
        {
          highlights = {
            { coords = { 2895, 10210, 1 }, kind = "object", name = "DWARF_KELDAGRIM_WIDE_STAIRS_UPPER" },
          },
          text = "Go downstairs.",
          when = {
            { box = { 2861, 10186, 2897, 10212, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2919, 10164, 0 }, kind = "object", name = "KELDAGRIM_TRAIN_CART" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Take the cart in the south of the cart station.",
    },
    goTalkDrunkDwarfAfterGivingBeer = {
      rules = {
        {
          id = "talkToDrunkDwarf",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the Drunken Dwarf.",
    },
    goTalkDrunkDwarfAgain = {
      rules = {
        {
          id = "talkToDrunkDwarf",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Give the Drunken Dwarf some beer.",
    },
    goTalkRowdyDwarf = {
      rules = {
        {
          highlights = {
            { coords = { 2914, 10198, 0 }, kind = "npc", name = "DWARF_CITY_ROWDY_DWARF" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the Rowdy Dwarf roaming the east Keldagrim pub, then give him the item he requests.",
    },
    goTalkToGuass = {
      rules = {
        {
          highlights = {
            { coords = { 2839, 10196, 0 }, kind = "npc", name = "DWARF_CITY_DWARF_MAN6" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2875, 9868, 0 }, kind = "object", name = "WHITEWOLFMOUNTAIN_TRAIN_CART" },
          },
          text = "Take the cart back to White Wolf Mountain.",
          when = {
            {
              all = {
                { box = { 2816, 9856, 2880, 9890, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          dialog = { "I'd like to buy a ticket.", "Buy." },
          highlights = {
            { coords = { 2875, 9871, 0 }, kind = "npc", name = "DWARF_CITY_TRAIN_CONDUCTOR6" },
          },
          text = "Get a ticket and travel back to Keldagrim.",
          when = {
            {
              all = {
                { box = { 2816, 9856, 2880, 9890, 0 } },
              },
            },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to Gauss in west Keldagrim.",
    },
    goTalkToKhorvak = {
      rules = {
        {
          dialog = { "What if I offer you a drink?" },
          highlights = {
            { coords = { 2864, 9878, 0 }, kind = "npc", name = "DWARFROCK_ENGINEER2" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2816, 9856, 2880, 9890, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2919, 10169, 0 }, kind = "object", name = "KELDAGRIM_TRAIN_CART" },
          },
          text = "Travel to White Wolf Mountain.",
          when = {
            {
              all = {
                { box = { 2816, 10112, 2950, 10239, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          dialog = { "I'd like to buy a ticket.", "To White Wolf Mountain.", "Buy." },
          highlights = {
            { coords = { 2906, 10172, 0 }, kind = "npc", name = "DWARF_CITY_TRAIN_CONDUCTOR4" },
          },
          text = "Get a ticket to White Wolf Mountain from a cart conductor.",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to Khorvak under White Wolf Mountain.",
    },
    goTalkToRind = {
      rules = {
        {
          highlights = {
            { coords = { 2854, 10196, 0 }, kind = "npc", name = "DWARF_CITY_GARDENER_DWARF" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to Rind in west Keldagrim.",
    },
    goTurnValve = {
      rules = {
        {
          highlights = {
            { coords = { 2918, 10193, 1 }, kind = "object", name = "VAT_VALVE_1" },
          },
          text = "",
          when = {
            { box = { 2907, 10187, 2919, 10197, 1 } },
          },
        },
        {
          id = "goUpstairsPub",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Turn the valve on the vat.",
    },
    goUseGlass = {
      rules = {
        {
          highlights = {
            { coords = { 2917, 10193, 1 }, kind = "object", name = "BREWING_BARREL_1" },
            { id = 1919, kind = "item" },
          },
          requires = {
            { id = 1919, name = "Beer glass" },
          },
          text = "",
          when = {
            { box = { 2907, 10187, 2919, 10197, 1 } },
          },
        },
        {
          id = "goUpstairsPub",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Use a beer glass on the vat's barrel.",
    },
    talkToDirector = {
      dialog = { "Can you help me with a boarded up tunnel?" },
      rules = {
        {
          highlights = {
            { coords = { 2869, 10208, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_YELLOW_FORTUNE" },
          },
          text = "Talk to the Yellow Fortune Director.",
          when = {
            { eq = 2, varbit = "GIANTDWARF_CURRENT_COMPANY" },
          },
        },
        {
          highlights = {
            { coords = { 2869, 10203, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_BLUE_OPAL" },
          },
          text = "Talk to the Blue Opal Director.",
          when = {
            { eq = 3, varbit = "GIANTDWARF_CURRENT_COMPANY" },
          },
        },
        {
          highlights = {
            { coords = { 2890, 10209, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_GREEN_GEMSTONE" },
          },
          text = "Talk to the Green Gemstone Director.",
          when = {
            { eq = 4, varbit = "GIANTDWARF_CURRENT_COMPANY" },
          },
        },
        {
          highlights = {
            { coords = { 2890, 10204, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_WHITE_CHISEL" },
          },
          text = "Talk to the White Chisel Director.",
          when = {
            { eq = 5, varbit = "GIANTDWARF_CURRENT_COMPANY" },
          },
        },
        {
          highlights = {
            { coords = { 2869, 10195, 1 }, kind = "npc", name = "DWARF_CITY_DIRECTOR_PURPLE_PEWTER" },
          },
          text = "Talk to the Purple Pewter Director.",
          when = {},
        },
      },
      text = "Talk to your company's Consortium director.",
    },
  },
  stepDefs = {
    addKelda = {
      id = "addKelda",
      highlights = {
        { coords = { 2918, 10195, 1 }, kind = "object", name = "BREWING_VAT_1" },
        { id = 6113, kind = "item" },
      },
      requires = {
        { id = 6113, name = "Kelda hops" },
      },
      text = "Add the kelda hops to the vat.",
    },
    addMalts = {
      id = "addMalts",
      highlights = {
        { coords = { 2918, 10195, 1 }, kind = "object", name = "BREWING_VAT_1" },
        { id = 6008, kind = "item" },
      },
      requires = {
        { id = 6008, name = "Barley malt", quantity = 2 },
      },
      text = "Add 2 barley malts to the vat.",
    },
    addWater = {
      id = "addWater",
      highlights = {
        { coords = { 2918, 10195, 1 }, kind = "object", name = "BREWING_VAT_1" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water", quantity = 2 },
      },
      text = "Add 2 buckets of water to the vat.",
    },
    addYeast = {
      id = "addYeast",
      highlights = {
        { coords = { 2918, 10195, 1 }, kind = "object", name = "BREWING_VAT_1" },
        { id = 5767, kind = "item" },
      },
      requires = {
        { id = 5767, name = "Ale yeast" },
      },
      text = "Add the yeast to the vat.",
    },
    buyYeast = {
      id = "buyYeast",
      dialog = { "Do you have any spare ale yeast?", "That's a good deal - please fill my pot with ale yeast for 25GP." },
      highlights = {
        { coords = { 2916, 10193, 1 }, kind = "npc", name = "BLANDEBIR" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 25 },
        { id = 1931, name = "Pot" },
      },
      text = "Buy yeast from Blandebir. You can get a pot from the table in the brewing room.",
    },
    goDownFromPub = {
      id = "goDownFromPub",
      highlights = {
        { coords = { 2915, 10196, 1 }, kind = "object", name = "DWARF_KELDAGRIM_STAIRS_UPPER" },
      },
      text = "Go downstairs.",
    },
    goEatKebab = {
      id = "goEatKebab",
      rules = {
        {
          highlights = {
            { coords = { 2915, 10193, 0 }, kind = "tile" },
            { id = 1971, kind = "item" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Eat a kebab in the pub in east Keldagrim.",
    },
    goGiveDrunkenDwarfKelda = {
      id = "goGiveDrunkenDwarfKelda",
      rules = {
        {
          id = "goDownFromPub",
          when = {
            { box = { 2907, 10187, 2919, 10197, 1 } },
          },
        },
        {
          id = "talkToDrunkDwarf",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Give the Drunken Dwarf the kelda stout.",
    },
    goGiveKhorvakBeer = {
      id = "goGiveKhorvakBeer",
      rules = {
        {
          dialog = { "What if I offer you a drink?" },
          highlights = {
            { coords = { 2864, 9878, 0 }, kind = "npc", name = "DWARFROCK_ENGINEER2" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2816, 9856, 2880, 9890, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2919, 10169, 0 }, kind = "object", name = "KELDAGRIM_TRAIN_CART" },
          },
          text = "Travel to White Wolf Mountain.",
          when = {
            {
              all = {
                { box = { 2816, 10112, 2950, 10239, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          dialog = { "I'd like to buy a ticket.", "To White Wolf Mountain.", "Buy." },
          highlights = {
            { coords = { 2906, 10172, 0 }, kind = "npc", name = "DWARF_CITY_TRAIN_CONDUCTOR4" },
          },
          text = "Get a ticket to White Wolf Mountain from a cart conductor.",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Give Khorvak under White Wolf Mountain a dwarven stout.",
    },
    goReturnToVeldaban = {
      id = "goReturnToVeldaban",
      rules = {
        {
          id = "talkToVeldaban",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Report back to Commander Veldaban.",
    },
    goTalkDrunkDwarf = {
      id = "goTalkDrunkDwarf",
      rules = {
        {
          id = "talkToDrunkDwarf",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the Drunken Dwarf in Keldagrim.",
    },
    goTalkToConductor = {
      id = "goTalkToConductor",
      rules = {
        {
          dialog = { "Ask about closed off tunnel." },
          highlights = {
            { coords = { 2922, 10166, 0 }, kind = "npc", name = "DWARF_CITY_TRAIN_CONDUCTOR8" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the south most cart conductor in south east Keldagrim.",
    },
    goTalkToDirector = {
      id = "goTalkToDirector",
      rules = {
        {
          ["goto"] = "talkToDirector",
          when = {
            { box = { 2861, 10186, 2897, 10212, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2895, 10210, 0 }, kind = "object", name = "DWARF_KELDAGRIM_WIDE_STAIRS_LOWER" },
          },
          text = "Go up to the Consortium.",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the Director of the company you joined in The Giant Dwarf.",
    },
    goUpstairsPub = {
      id = "goUpstairsPub",
      highlights = {
        { coords = { 2916, 10196, 0 }, kind = "object", name = "DWARF_KELDAGRIM_STAIRS_LOWER" },
      },
      text = "Go upstairs in Keldagrim's east pub.",
    },
    leaveLibrary = {
      id = "leaveLibrary",
      dialog = { "Yes." },
      highlights = {
        { coords = { 1914, 4965, 2 }, kind = "object", name = "FORGET_STORY_EXIT_NEXT" },
      },
      text = "Leave the library.",
    },
    leaveListeningRoom1 = {
      id = "leaveListeningRoom1",
      highlights = {
        { coords = { 1889, 4982, 2 }, kind = "object", name = "FORGET_STORY_EXIT_NEXT" },
      },
      text = "Leave the east exit once you finish listening to the conversation.",
    },
    pickupPot = {
      id = "pickupPot",
      requires = {
        { id = 1931, name = "Pot" },
      },
      text = "Pick up the pot in the brewing room.",
    },
    puzzle1Ok = { id = "puzzle1Ok", text = "Click the Ok button." },
    puzzle1P1 = { id = "puzzle1P1", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle1P2 = { id = "puzzle1P2", text = "Click the marked junction until it's got the green piece in." },
    puzzle2Ok = { id = "puzzle2Ok", text = "Click the Ok button." },
    puzzle2P1 = { id = "puzzle2P1", text = "Click the marked junction until it's got the green piece in." },
    puzzle2P2 = { id = "puzzle2P2", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle2P3 = { id = "puzzle2P3", text = "Click the marked junction until it's got the green piece in." },
    puzzle3Ok = { id = "puzzle3Ok", text = "Click the Ok button." },
    puzzle3P1 = { id = "puzzle3P1", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle3P2 = { id = "puzzle3P2", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle3P3 = { id = "puzzle3P3", text = "Click the marked junction until it's got the green piece in." },
    puzzle3P4 = { id = "puzzle3P4", text = "Click the marked junction until it's got the green piece in." },
    puzzle4Ok = { id = "puzzle4Ok", text = "Click the Ok button." },
    puzzle4P1 = { id = "puzzle4P1", text = "Click the marked junction until it's got the green piece in." },
    puzzle4P2 = { id = "puzzle4P2", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle4P3 = { id = "puzzle4P3", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle5Ok = { id = "puzzle5Ok", text = "Click the Ok button." },
    puzzle5P1 = { id = "puzzle5P1", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle5P2 = { id = "puzzle5P2", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle5P3 = { id = "puzzle5P3", text = "Click the marked junction until it's got the green piece in." },
    puzzle5P4 = { id = "puzzle5P4", text = "Click the marked junction until it's got the green piece in." },
    puzzle6Ok = { id = "puzzle6Ok", text = "Click the Ok button." },
    puzzle6P1 = { id = "puzzle6P1", text = "Click the marked junction until it's got the green piece in." },
    puzzle6P2 = { id = "puzzle6P2", text = "Click the marked junction until it's got the green piece in." },
    puzzle6P3 = { id = "puzzle6P3", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle6P4 = { id = "puzzle6P4", text = "Click the marked junction until it's got the green piece in." },
    puzzle6P5 = { id = "puzzle6P5", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle7Ok = { id = "puzzle7Ok", text = "Click the Ok button." },
    puzzle7P1 = { id = "puzzle7P1", text = "Click the marked junction until it's got the green piece in." },
    puzzle7P2 = { id = "puzzle7P2", text = "Click the marked junction until it's got the green piece in." },
    puzzle7P3 = { id = "puzzle7P3", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle7P4 = { id = "puzzle7P4", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle8Ok = { id = "puzzle8Ok", text = "Click the Ok button." },
    puzzle8P1 = { id = "puzzle8P1", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle8P2 = { id = "puzzle8P2", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle8P3 = { id = "puzzle8P3", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle8P4 = { id = "puzzle8P4", text = "Click the marked junction until it's got the green piece in." },
    puzzle8P5 = { id = "puzzle8P5", text = "Click the marked junction until it's got the green piece in." },
    puzzle8P6 = { id = "puzzle8P6", text = "Click the marked junction until it's got the green piece in." },
    puzzle9Ok = { id = "puzzle9Ok", text = "Click the Ok button." },
    puzzle9P1 = { id = "puzzle9P1", text = "Click the marked junction until it's got the green piece in." },
    puzzle9P2 = { id = "puzzle9P2", text = "Click the marked junction until it's got the green piece in." },
    puzzle9P3 = { id = "puzzle9P3", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle9P4 = { id = "puzzle9P4", text = "Click the marked junction until it's got the green piece in." },
    puzzle9P5 = { id = "puzzle9P5", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle9P6 = { id = "puzzle9P6", text = "Click the marked junction until it's got the green piece in." },
    puzzle9P7 = { id = "puzzle9P7", text = "Click the marked junction until it's got the yellow piece in." },
    puzzle9P8 = { id = "puzzle9P8", text = "Click the marked junction until it's got the yellow piece in." },
    returnFromPuzzle1 = {
      id = "returnFromPuzzle1",
      highlights = {
        { coords = { 1897, 4987, 3 }, kind = "object", name = "FORGET_TRAIN_RETURN_CART" },
      },
      text = "Take the cart back.",
    },
    returnFromPuzzle2 = {
      id = "returnFromPuzzle2",
      highlights = {
        { coords = { 1897, 4984, 3 }, kind = "object", name = "FORGET_TRAIN_RETURN_CART" },
      },
      text = "Take the cart back.",
    },
    returnFromPuzzle4 = {
      id = "returnFromPuzzle4",
      highlights = {
        { coords = { 1898, 4987, 3 }, kind = "object", name = "FORGET_TRAIN_RETURN_CART" },
      },
      text = "Take the cart back.",
    },
    returnFromPuzzle5 = {
      id = "returnFromPuzzle5",
      highlights = {
        { coords = { 1906, 4987, 3 }, kind = "object", name = "FORGET_TRAIN_RETURN_CART" },
      },
      text = "Take the cart back.",
    },
    returnFromPuzzle7 = {
      id = "returnFromPuzzle7",
      highlights = {
        { coords = { 1906, 4984, 3 }, kind = "object", name = "FORGET_TRAIN_RETURN_CART" },
      },
      text = "Take the cart back.",
    },
    returnFromPuzzle8 = {
      id = "returnFromPuzzle8",
      highlights = {
        { coords = { 1897, 4984, 3 }, kind = "object", name = "FORGET_TRAIN_RETURN_CART" },
      },
      text = "Take the cart back.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 1904, 4967, 2 }, kind = "object", name = "DWARF_KELDAGRIM_METAL_BOOKCASE" },
      },
      text = "Search the nearby bookcase.",
    },
    searchBox1 = {
      id = "searchBox1",
      highlights = {
        { coords = { 1862, 4954, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchBox2 = {
      id = "searchBox2",
      highlights = {
        { coords = { 1860, 4955, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchBox3 = {
      id = "searchBox3",
      highlights = {
        { coords = { 1862, 4954, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchCrate1 = {
      id = "searchCrate1",
      highlights = {
        { coords = { 1906, 4965, 2 }, kind = "object", name = "FORGET_METAL_CRATE_WITHPAPERS1" },
      },
      substeps = {
        { id = "searchCrate2" },
      },
      text = "Search the crates with paper on them.",
    },
    searchCrate2 = {
      id = "searchCrate2",
      highlights = {
        { coords = { 1910, 4966, 2 }, kind = "object", name = "FORGET_METAL_CRATE_WITHPAPERS2" },
      },
      text = "Search the crates with paper on them.",
    },
    searchPuzzle1Box = {
      id = "searchPuzzle1Box",
      highlights = {
        { coords = { 1898, 4985, 3 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchPuzzle2Box = {
      id = "searchPuzzle2Box",
      highlights = {
        { coords = { 1897, 4986, 3 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchPuzzle4Box = {
      id = "searchPuzzle4Box",
      highlights = {
        { coords = { 1898, 4985, 3 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchPuzzle5Box = {
      id = "searchPuzzle5Box",
      highlights = {
        { coords = { 1906, 4985, 3 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchPuzzle7Box = {
      id = "searchPuzzle7Box",
      highlights = {
        { coords = { 1906, 4987, 3 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    searchPuzzle8Box = {
      id = "searchPuzzle8Box",
      highlights = {
        { coords = { 1898, 4986, 3 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CARD_BOX" },
      },
      text = "Search the box.",
    },
    startPuzzle1 = {
      id = "startPuzzle1",
      highlights = {
        { coords = { 1860, 4955, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle2 = {
      id = "startPuzzle2",
      highlights = {
        { coords = { 1860, 4955, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle3 = {
      id = "startPuzzle3",
      highlights = {
        { coords = { 1860, 4955, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle4 = {
      id = "startPuzzle4",
      highlights = {
        { coords = { 1862, 4954, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle5 = {
      id = "startPuzzle5",
      highlights = {
        { coords = { 1862, 4954, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle6 = {
      id = "startPuzzle6",
      highlights = {
        { coords = { 1862, 4954, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle7 = {
      id = "startPuzzle7",
      highlights = {
        { coords = { 1860, 4955, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle8 = {
      id = "startPuzzle8",
      highlights = {
        { coords = { 1860, 4955, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    startPuzzle9 = {
      id = "startPuzzle9",
      highlights = {
        { coords = { 1860, 4955, 1 }, kind = "object", name = "KELDAGRIM_TRACK_JUNCTION_CONTROL_BOX" },
      },
      text = "Use the dwarven machinery.",
    },
    takePuzzle1Cart = {
      id = "takePuzzle1Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle2Cart = {
      id = "takePuzzle2Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle3Cart = {
      id = "takePuzzle3Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle4Cart = {
      id = "takePuzzle4Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle5Cart = {
      id = "takePuzzle5Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle6Cart = {
      id = "takePuzzle6Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle7Cart = {
      id = "takePuzzle7Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle8Cart = {
      id = "takePuzzle8Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    takePuzzle9Cart = {
      id = "takePuzzle9Cart",
      highlights = {
        { coords = { 1864, 4957, 1 }, kind = "object", name = "FORGET_TRAIN_CART" },
      },
      text = "Take the cart.",
    },
    talkToDrunkDwarf = {
      id = "talkToDrunkDwarf",
      dialog = { "I need to know about the Red Axe..." },
      highlights = {
        { coords = { 2913, 10221, 0 }, kind = "npc", name = "DWARF_CITY_DRUNKEN_DWARF" },
      },
      text = "",
    },
    talkToVeldaban = {
      id = "talkToVeldaban",
      dialog = { "Very interested!", "Yes.", "Sounds like just the job for me!" },
      highlights = {
        { coords = { 2827, 10214, 0 }, kind = "npc", name = "DWARF_CITY_BLACK_GUARD_LEADER" },
      },
      text = "",
    },
    topStep = {
      id = "topStep",
      rules = {
        {
          id = "talkToVeldaban",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to Veldaban in Keldagrim.",
    },
    travelToKeldagrim = {
      id = "travelToKeldagrim",
      dialog = { "Yes please." },
      highlights = {
        { coords = { 3140, 3504, 0 }, kind = "object", name = "GE_KELDAGRIM_TRAPDOOR" },
      },
      text = "Travel to Keldagrim.",
    },
    waitBrewing = { id = "waitBrewing", text = "Wait for the kelda to brew. This'll take 15-20 minutes." },
    waitForKelda = { id = "waitForKelda", text = "Wait for the kelda hops to grow. This'll take 15-20 minutes." },
    watchCutscene = { id = "watchCutscene", text = "Watch the cutscene." },
  },
  steps = {
    {
      id = "topStep",
      rules = {
        {
          id = "talkToVeldaban",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to Veldaban in Keldagrim.",
      trackerValue = 0,
    },
    {
      id = "goTalkDrunkDwarf",
      rules = {
        {
          id = "talkToDrunkDwarf",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the Drunken Dwarf in Keldagrim.",
      trackerValue = 10,
    },
    {
      rules = {
        {
          ["goto"] = "goTalkDrunkDwarfAfterGivingBeer",
          when = {
            { eq = 1, varbit = "FORGET_BEER_GIVEN" },
          },
        },
        { ["goto"] = "goTalkDrunkDwarfAgain", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          ["goto"] = "goTalkToRind",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_SEED2_GIVEN" },
                { eq = 1, varbit = "FORGET_SEED4_GIVEN" },
                { eq = 1, varbit = "FORGET_SEED3_GIVEN" },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToGuass",
          when = {
            {
              all = {
                { eq = 1, varbit = "FORGET_SEED2_GIVEN" },
                { eq = 1, varbit = "FORGET_SEED4_GIVEN" },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToKhorvak",
          when = {
            { eq = 1, varbit = "FORGET_SEED2_GIVEN" },
          },
        },
        { ["goto"] = "goTalkRowdyDwarf", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          ["goto"] = "goHarvestKelda",
          when = {
            { gte = 8, varbit = "FORGET_FARMING" },
          },
        },
        {
          id = "waitForKelda",
          when = {
            { gte = 4, varbit = "FORGET_FARMING" },
          },
        },
        { ["goto"] = "goPlantKelda", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          ["goto"] = "goUseGlass",
          when = {
            {
              all = {
                { gte = 3, varbit = "BREWING_BARREL_VARBIT_1" },
              },
            },
          },
        },
        {
          ["goto"] = "goTurnValve",
          when = {
            {
              all = {
                { gte = 71, varbit = "BREWING_VAT_VARBIT_1" },
              },
            },
          },
        },
        {
          id = "waitBrewing",
          when = {
            {
              all = {
                { gte = 69, varbit = "BREWING_VAT_VARBIT_1" },
              },
            },
          },
        },
        {
          id = "addYeast",
          when = {
            {
              all = {
                { box = { 2907, 10187, 2919, 10197, 1 } },
                { has = 5767 },
                { gte = 68, varbit = "BREWING_VAT_VARBIT_1" },
              },
            },
          },
        },
        {
          id = "addKelda",
          when = {
            {
              all = {
                { box = { 2907, 10187, 2919, 10197, 1 } },
                { has = 5767 },
                { gte = 2, varbit = "BREWING_VAT_VARBIT_1" },
              },
            },
          },
        },
        {
          id = "addMalts",
          when = {
            {
              all = {
                { box = { 2907, 10187, 2919, 10197, 1 } },
                { has = 5767 },
                { gte = 1, varbit = "BREWING_VAT_VARBIT_1" },
              },
            },
          },
        },
        {
          id = "addWater",
          when = {
            {
              all = {
                { box = { 2907, 10187, 2919, 10197, 1 } },
                { has = 5767 },
              },
            },
          },
        },
        {
          id = "buyYeast",
          when = {
            {
              all = {
                { box = { 2907, 10187, 2919, 10197, 1 } },
                { has = 1931 },
              },
            },
          },
        },
        {
          id = "pickupPot",
          when = {
            { box = { 2907, 10187, 2919, 10197, 1 } },
          },
        },
        { ["goto"] = "goBrew", when = {} },
      },
      trackerValue = 50,
    },
    {
      id = "goGiveDrunkenDwarfKelda",
      rules = {
        {
          id = "goDownFromPub",
          when = {
            { box = { 2907, 10187, 2919, 10197, 1 } },
          },
        },
        {
          id = "talkToDrunkDwarf",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Give the Drunken Dwarf the kelda stout.",
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "goDownFromPub",
          when = {
            { box = { 2907, 10187, 2919, 10197, 1 } },
          },
        },
        {
          id = "talkToDrunkDwarf",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the Drunken Dwarf.",
      trackerValue = 65,
    },
    {
      id = "goTalkToConductor",
      rules = {
        {
          dialog = { "Ask about closed off tunnel." },
          highlights = {
            { coords = { 2922, 10166, 0 }, kind = "npc", name = "DWARF_CITY_TRAIN_CONDUCTOR8" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the south most cart conductor in south east Keldagrim.",
      trackerValue = 70,
    },
    {
      id = "goTalkToDirector",
      rules = {
        {
          ["goto"] = "talkToDirector",
          when = {
            { box = { 2861, 10186, 2897, 10212, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2895, 10210, 0 }, kind = "object", name = "DWARF_KELDAGRIM_WIDE_STAIRS_LOWER" },
          },
          text = "Go up to the Consortium.",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Talk to the Director of the company you joined in The Giant Dwarf.",
      trackerValue = 80,
    },
    {
      rules = {
        {
          ["goto"] = "goDoPuzzle3",
          when = {
            { eq = 1, varbit = "FORGET_BOX2_EMPTIED" },
          },
        },
        {
          ["goto"] = "goDoPuzzle2",
          when = {
            { eq = 1, varbit = "FORGET_BOX1_EMPTIED" },
          },
        },
        { ["goto"] = "goDoPuzzle1", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "leaveListeningRoom1",
          when = {
            { box = { 1865, 4975, 1890, 4991, 2 } },
          },
        },
        { ["goto"] = "goTakeSecretCart", when = {} },
      },
      trackerValue = 105,
    },
    {
      rules = {
        {
          ["goto"] = "goDoPuzzle6",
          when = {
            {
              all = {
                { box = { 1859, 4931, 1918, 4989, 0 } },
                { eq = 1, varbit = "FORGET_BOX2_EMPTIED" },
              },
            },
          },
        },
        {
          ["goto"] = "goDoPuzzle5",
          when = {
            {
              all = {
                { box = { 1859, 4931, 1918, 4989, 0 } },
                { eq = 1, varbit = "FORGET_BOX1_EMPTIED" },
              },
            },
          },
        },
        {
          ["goto"] = "goDoPuzzle4",
          when = {
            { box = { 1859, 4931, 1918, 4989, 0 } },
          },
        },
        {
          id = "leaveListeningRoom1",
          when = {
            { box = { 1865, 4975, 1890, 4991, 2 } },
          },
        },
        { ["goto"] = "goTakeSecretCart", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "leaveLibrary",
          when = {
            {
              all = {
                { box = { 1897, 4958, 1913, 4970, 2 } },
                { eq = 1, varbit = "FORGET_ROOM2_BOOKCASE" },
                { eq = 1, varbit = "FORGET_ROOM2_PAPER1" },
                { eq = 1, varbit = "FORGET_ROOM2_PAPER2" },
              },
            },
          },
        },
        {
          id = "searchCrate2",
          when = {
            {
              all = {
                { box = { 1897, 4958, 1913, 4970, 2 } },
                { eq = 1, varbit = "FORGET_ROOM2_BOOKCASE" },
                { eq = 1, varbit = "FORGET_ROOM2_PAPER1" },
              },
            },
          },
        },
        {
          id = "searchCrate1",
          when = {
            {
              all = {
                { box = { 1897, 4958, 1913, 4970, 2 } },
                { eq = 1, varbit = "FORGET_ROOM2_BOOKCASE" },
              },
            },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { box = { 1897, 4958, 1913, 4970, 2 } },
          },
        },
        { ["goto"] = "goTakeSecretCart", when = {} },
      },
      trackerValue = 115,
    },
    {
      rules = {
        {
          ["goto"] = "goDoPuzzle9",
          when = {
            {
              all = {
                { box = { 1859, 4931, 1918, 4989, 0 } },
                { eq = 1, varbit = "FORGET_BOX2_EMPTIED" },
              },
            },
          },
        },
        {
          ["goto"] = "goDoPuzzle8",
          when = {
            {
              all = {
                { box = { 1859, 4931, 1918, 4989, 0 } },
                { eq = 1, varbit = "FORGET_BOX1_EMPTIED" },
              },
            },
          },
        },
        {
          ["goto"] = "goDoPuzzle7",
          when = {
            { box = { 1859, 4931, 1918, 4989, 0 } },
          },
        },
        { ["goto"] = "goTakeSecretCart", when = {} },
      },
      trackerValue = 118,
    },
    { id = "watchCutscene", trackerValue = 119 },
    {
      id = "goReturnToVeldaban",
      rules = {
        {
          id = "talkToVeldaban",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Report back to Commander Veldaban.",
      trackerValue = 120,
    },
    {
      id = "goEatKebab",
      rules = {
        {
          highlights = {
            { coords = { 2915, 10193, 0 }, kind = "tile" },
            { id = 1971, kind = "item" },
          },
          text = "",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      text = "Eat a kebab in the pub in east Keldagrim.",
      trackerValue = 130,
    },
  },
  spec = "1.0",
}
