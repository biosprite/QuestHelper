return {
  id = "dwarf_cannon",
  title = "Dwarf Cannon",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MCANNON" },
  itemsRequired = {
    { id = 2347, name = "Hammer" },
  },
  recommended = {
    items = {
      { id = 48227, name = "Stamina Potions" },
      { id = 14759, name = "Teleport to Falador, Amulet of Glory, or Combat Bracelet" },
      { id = 3867, name = "Teleport to Ardougne, Skills Necklace, or Games Necklace" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "750 Crafting XP", "Ability to purchase and use the Dwarf Multicannon.", "Ability to make cannonballs." },
  },
  sections = {
    { steps = { "talkToCaptainLawgof" }, name = "Starting off" },
    {
      requirements = {
        { id = 2347, name = "Hammer" },
      },
      steps = { "getRailings", "cInspectRailings", "talkToCaptainLawgof2", "gotoTower", "talkToCaptainLawgof3" },
      name = "Repair and Retrieval",
    },
    {
      steps = { "gotoCave", "searchCrates", "talkToCaptainLawgof4", "pwFixMulticannon", "talkToCaptainLawgof5" },
      name = "Finding the lad",
    },
    { steps = { "talkToNulodion", "talkToCaptainLawgof6" }, name = "Get Ammo Mould" },
  },
  shared = {
    cInspectRailings = {
      rules = {
        {
          highlights = {
            { coords = { 2555, 3479, 0 }, kind = "object", name = "MCANNON_RAILING1_MULTILOC" },
          },
          requires = {
            { id = 2347, name = "Hammer" },
            { name = "Railing" },
          },
          text = "",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_RAILING1_FIXED" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2557, 3468, 0 }, kind = "object", name = "MCANNON_RAILING2_MULTILOC" },
          },
          requires = {
            { id = 2347, name = "Hammer" },
            { name = "Railing" },
          },
          text = "",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_RAILING2_FIXED" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2559, 3458, 0 }, kind = "object", name = "MCANNON_RAILING3_MULTILOC" },
          },
          requires = {
            { id = 2347, name = "Hammer" },
            { name = "Railing" },
          },
          text = "",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_RAILING3_FIXED" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2563, 3457, 0 }, kind = "object", name = "MCANNON_RAILING4_MULTILOC" },
          },
          requires = {
            { id = 2347, name = "Hammer" },
            { name = "Railing" },
          },
          text = "",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_RAILING4_FIXED" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2573, 3457, 0 }, kind = "object", name = "MCANNON_RAILING5_MULTILOC" },
          },
          requires = {
            { id = 2347, name = "Hammer" },
            { name = "Railing" },
          },
          text = "",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_RAILING5_FIXED" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2577, 3457, 0 }, kind = "object", name = "MCANNON_RAILING6_MULTILOC" },
          },
          requires = {
            { id = 2347, name = "Hammer" },
            { name = "Railing" },
          },
          text = "",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_RAILING6_FIXED" },
                },
              },
            },
          },
        },
        { id = "getRailings", when = {} },
      },
      text = "Inspect the six damaged railings around the camp to fix them.",
    },
  },
  stepDefs = {
    downTower = {
      id = "downTower",
      highlights = {
        { coords = { 2570, 3443, 2 }, kind = "object", name = "LADDERTOP" },
      },
      text = "Go down the first ladder.",
    },
    downTower2 = {
      id = "downTower2",
      highlights = {
        { coords = { 2570, 3441, 1 }, kind = "object", name = "LADDERTOP" },
      },
      text = "Go down the second ladder.",
    },
    exitCave = {
      id = "exitCave",
      highlights = {
        { coords = { 2621, 9796, 0 }, kind = "object", name = "MCANMUDPILE" },
      },
      text = "Exit the goblin cave and return to Captain Lawgof.",
    },
    getRailings = {
      id = "getRailings",
      highlights = {
        { coords = { 2567, 3460, 0 }, kind = "npc", name = "LAWGOF2" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { name = "Railing" },
      },
      text = "Talk to Captain Lawgof to get more railings.",
    },
    getRemainsStep = {
      id = "getRemainsStep",
      highlights = {
        { coords = { 2567, 3444, 2 }, kind = "object", name = "MCANNONREMAINS_MULTILOC" },
      },
      text = "Get the dwarf remains at the top of the tower.",
    },
    goToTower2 = {
      id = "goToTower2",
      highlights = {
        { coords = { 2570, 3443, 1 }, kind = "object", name = "MCANNONLADDER" },
      },
      text = "Go up the second ladder.",
    },
    gotoCave = {
      id = "gotoCave",
      highlights = {
        { coords = { 2622, 3392, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      text = "Enter the goblin cave, east of the Fishing Guild entrance.",
    },
    gotoTower = {
      id = "gotoTower",
      highlights = {
        { coords = { 2570, 3441, 0 }, kind = "object", name = "LADDER" },
      },
      substeps = {
        { id = "goToTower2" },
        { id = "getRemainsStep" },
      },
      text = "Go to the top floor of the tower, south of Captain Lawgof, and get the remains there.",
    },
    pwFixMulticannon = {
      id = "pwFixMulticannon",
      rules = {
        {
          text = "Click the toothed tool and use it on the gear at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                { eq = 1, varbit = "MCANNON_SPRING_SET" },
                { eq = 1, varbit = "MCANNONMULTI_TOOL1" },
              },
            },
          },
        },
        {
          text = "Click the toothed tool and use it on the gear at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                { eq = 1, varbit = "MCANNON_SPRING_SET" },
              },
            },
          },
        },
        {
          text = "Click the pliers and use it on the safety switch at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                },
                { eq = 1, varbit = "MCANNONMULTI_TOOL2" },
              },
            },
          },
        },
        {
          text = "Click the hook and use it on the spring.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SPRING_SET" },
                },
                { eq = 1, varbit = "MCANNONMULTI_TOOL3" },
              },
            },
          },
        },
        {
          text = "Click the pliers and use it on the safety switch at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                },
              },
            },
          },
        },
        {
          text = "Click the hook and use it on the spring.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SPRING_SET" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2563, 3462, 0 }, kind = "object", name = "MCANNON_CANNON_MULTILOC" },
            { id = 1, kind = "item" },
          },
          requires = {
            { id = 1, name = "Toolkit" },
          },
          text = "",
          when = {},
        },
      },
      text = "Use the toolkit on the broken multicannon, then use the highlighted tool on the highlighted part to fix it.",
    },
    searchCrates = {
      id = "searchCrates",
      highlights = {
        { coords = { 2571, 9850, 0 }, kind = "object", name = "MCANNONCRATEBOY" },
      },
      text = "Search the crates in the north west corner to find Lollk.",
    },
    talkToCaptainLawgof = {
      id = "talkToCaptainLawgof",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2567, 3460, 0 }, kind = "npc", name = "LAWGOF2" },
      },
      text = "Talk to Captain Lawgof near the Coal Truck Mining Site (north of Fishing Guild, West of McGrubor's Wood).",
    },
    talkToCaptainLawgof2 = {
      id = "talkToCaptainLawgof2",
      highlights = {
        { coords = { 2567, 3460, 0 }, kind = "npc", name = "LAWGOF2" },
      },
      text = "Talk to Captain Lawgof after repairing the damaged railings.",
    },
    talkToCaptainLawgof3 = {
      id = "talkToCaptainLawgof3",
      highlights = {
        { coords = { 2567, 3460, 0 }, kind = "npc", name = "LAWGOF2" },
      },
      substeps = {
        { id = "downTower" },
        { id = "downTower2" },
      },
      text = "Return the remains to Captain Lawgof.",
    },
    talkToCaptainLawgof4 = {
      id = "talkToCaptainLawgof4",
      dialog = { "Okay, I'll see what I can do." },
      highlights = {
        { coords = { 2567, 3460, 0 }, kind = "npc", name = "LAWGOF2" },
      },
      substeps = {
        { id = "exitCave" },
      },
      text = "Return to Captain Lawgof.",
    },
    talkToCaptainLawgof5 = {
      id = "talkToCaptainLawgof5",
      dialog = { "Okay then, just for you!" },
      highlights = {
        { coords = { 2567, 3460, 0 }, kind = "npc", name = "LAWGOF2" },
      },
      text = "Talk to Captain Lawgof after repairing the multicannon.",
    },
    talkToCaptainLawgof6 = {
      id = "talkToCaptainLawgof6",
      highlights = {
        { coords = { 2567, 3460, 0 }, kind = "npc", name = "LAWGOF2" },
      },
      requires = {
        { id = 3, name = "Nulodion's notes" },
        { id = 4, name = "Ammo mould" },
      },
      text = "Return to Captain Lawgof with the ammo mould and Nulodion's Notes.",
    },
    talkToNulodion = {
      id = "talkToNulodion",
      highlights = {
        { coords = { 3012, 3453, 0 }, kind = "npc", name = "NULODION" },
      },
      text = "Talk to Nulodion at the Dwarven Black Guard camp, south of Ice Mountain.",
    },
  },
  steps = {
    { id = "talkToCaptainLawgof", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToCaptainLawgof2",
          when = {
            {
              all = {
                { eq = 1, varbit = "MCANNON_RAILING1_FIXED" },
                { eq = 1, varbit = "MCANNON_RAILING2_FIXED" },
                { eq = 1, varbit = "MCANNON_RAILING3_FIXED" },
                { eq = 1, varbit = "MCANNON_RAILING4_FIXED" },
                { eq = 1, varbit = "MCANNON_RAILING5_FIXED" },
                { eq = 1, varbit = "MCANNON_RAILING6_FIXED" },
              },
            },
          },
        },
        {
          id = "getRailings",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "cInspectRailings", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "downTower2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2568, 3439, 2572, 3445, 1 } },
              },
            },
          },
        },
        {
          id = "downTower",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2566, 3441, 2572, 3445, 2 } },
              },
            },
          },
        },
        {
          id = "talkToCaptainLawgof3",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "getRemainsStep",
          when = {
            { box = { 2566, 3441, 2572, 3445, 2 } },
          },
        },
        {
          id = "goToTower2",
          when = {
            { box = { 2568, 3439, 2572, 3445, 1 } },
          },
        },
        { id = "gotoTower", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "downTower2",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2568, 3439, 2572, 3445, 1 } },
              },
            },
          },
        },
        {
          id = "downTower",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2566, 3441, 2572, 3445, 2 } },
              },
            },
          },
        },
        {
          id = "talkToCaptainLawgof3",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "getRemainsStep",
          when = {
            { box = { 2566, 3441, 2572, 3445, 2 } },
          },
        },
        {
          id = "goToTower2",
          when = {
            { box = { 2568, 3439, 2572, 3445, 1 } },
          },
        },
        { id = "gotoTower", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "searchCrates",
          when = {
            { box = { 2557, 9790, 2624, 9859, 0 } },
          },
        },
        { id = "gotoCave", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "searchCrates",
          when = {
            { box = { 2557, 9790, 2624, 9859, 0 } },
          },
        },
        { id = "gotoCave", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "exitCave",
          when = {
            { box = { 2557, 9790, 2624, 9859, 0 } },
          },
        },
        { id = "talkToCaptainLawgof4", when = {} },
      },
      trackerValue = 6,
    },
    {
      id = "pwFixMulticannon",
      rules = {
        {
          text = "Click the toothed tool and use it on the gear at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                { eq = 1, varbit = "MCANNON_SPRING_SET" },
                { eq = 1, varbit = "MCANNONMULTI_TOOL1" },
              },
            },
          },
        },
        {
          text = "Click the toothed tool and use it on the gear at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                { eq = 1, varbit = "MCANNON_SPRING_SET" },
              },
            },
          },
        },
        {
          text = "Click the pliers and use it on the safety switch at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                },
                { eq = 1, varbit = "MCANNONMULTI_TOOL2" },
              },
            },
          },
        },
        {
          text = "Click the hook and use it on the spring.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SPRING_SET" },
                },
                { eq = 1, varbit = "MCANNONMULTI_TOOL3" },
              },
            },
          },
        },
        {
          text = "Click the pliers and use it on the safety switch at the bottom.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SAFETY_ON" },
                },
              },
            },
          },
        },
        {
          text = "Click the hook and use it on the spring.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  ["not"] = { eq = 1, varbit = "MCANNON_SPRING_SET" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2563, 3462, 0 }, kind = "object", name = "MCANNON_CANNON_MULTILOC" },
            { id = 1, kind = "item" },
          },
          requires = {
            { id = 1, name = "Toolkit" },
          },
          text = "",
          when = {},
        },
      },
      text = "Use the toolkit on the broken multicannon, then use the highlighted tool on the highlighted part to fix it.",
      trackerValue = 7,
    },
    { id = "talkToCaptainLawgof5", trackerValue = 8 },
    {
      rules = {
        {
          id = "talkToCaptainLawgof6",
          when = {
            {
              all = {
                { has = 3 },
                { has = 4 },
              },
            },
          },
        },
        { id = "talkToNulodion", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "talkToCaptainLawgof6",
          when = {
            {
              all = {
                { has = 3 },
                { has = 4 },
              },
            },
          },
        },
        { id = "talkToNulodion", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
