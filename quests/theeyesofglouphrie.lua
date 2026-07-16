return {
  id = "the_eyes_of_glouphrie",
  title = "The Eyes Of Glouphrie",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "EYEGLO_VAR1" },
  requirements = {
    quests = {
      { title = "The Grand Tree" },
    },
    skills = {
      { level = 5, skill = "Construction" },
      { level = 46, skill = "Magic" },
    },
  },
  itemsRequired = {
    { id = 4687, name = "Bucket of sap" },
    { id = 4698, name = "Mud rune" },
    { id = 1517, name = "Maple logs" },
    { id = 1521, name = "Oak logs" },
    { id = 2347, name = "Hammer" },
    { id = 8794, name = "Saw" },
    { id = 233, name = "Pestle and mortar" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "12000 Magic XP", "2500 Woodcutting XP", "6000 Runecraft XP", "250 Construction XP", "A Crystal Saw Seed" },
  },
  sections = {
    {
      requirements = {
        { id = 4687, name = "Bucket of sap" },
        { id = 4698, name = "Mud rune" },
        { id = 1517, name = "Maple logs" },
        { id = 1521, name = "Oak logs" },
        { id = 2347, name = "Hammer" },
        { id = 8794, name = "Saw" },
        { id = 233, name = "Pestle and mortar" },
      },
      steps = {
        "enterCave",
        "inspectBowl",
        "inspectMachine",
        "talkToBrimstailAgain",
        "talkToHazelmere",
        "talkToBrimstailAfterHazelmere",
        "grindMudRunes",
        "useMudOnSap",
        "repairMachine",
        "talkToBrimstailAfterRepairing",
        "talkToBrimstailForMoreDisks",
        "unlockMachineTrueStep",
      },
      name = "Learning",
    },
    {
      steps = {
        "talkToBrimstailAfterIllusion",
        "killCreature1",
        "killCreature5",
        "killCreature6",
        "killCreature4",
        "killCreature3",
        "killCreature2",
        "talkToNarnode",
      },
      name = "Kill the spies",
    },
  },
  stepDefs = {
    climbUpToF1Tree = {
      id = "climbUpToF1Tree",
      highlights = {
        { coords = { 2466, 3495, 0 }, kind = "object", name = "GRAND_TREE_F0_LADDER" },
      },
      text = "Kill the evil creature at the top of the Grand Tree.",
    },
    climbUpToF2Tree = {
      id = "climbUpToF2Tree",
      highlights = {
        { coords = { 2466, 3495, 1 }, kind = "object", name = "GRAND_TREE_F1_LADDER" },
      },
      text = "Kill the evil creature at the top of the Grand Tree.",
    },
    climbUpToF3Tree = {
      id = "climbUpToF3Tree",
      highlights = {
        { coords = { 2466, 3495, 2 }, kind = "object", name = "GRAND_TREE_F2_LADDER" },
      },
      text = "Kill the evil creature at the top of the Grand Tree.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 2404, 3419, 0 }, kind = "object", name = "EYEGLO_BRIMSTAILS_CAVE_ENTRANCE" },
      },
      substeps = {
        { id = "talkToBrimstail" },
      },
      text = "Go talk to Brimstail in his cave in west Tree Gnome Stronghold.",
    },
    enterCaveAgain = {
      id = "enterCaveAgain",
      highlights = {
        { coords = { 2404, 3419, 0 }, kind = "object", name = "EYEGLO_BRIMSTAILS_CAVE_ENTRANCE" },
      },
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 4698, name = "Mud rune" },
        { id = 4687, name = "Bucket of sap" },
        { id = 1521, name = "Oak logs" },
        { id = 1517, name = "Maple logs" },
        { id = 8794, name = "Saw" },
        { id = 2347, name = "Hammer" },
      },
      text = "Go back to Brimstail's cave in west Tree Gnome Stronghold.",
    },
    goUpToHazelmere = {
      id = "goUpToHazelmere",
      highlights = {
        { coords = { 2677, 3087, 0 }, kind = "object", name = "LADDER" },
      },
      text = "Go talk to Hazelmere in his hut east of Yanille (Fairy Ring CLS).",
    },
    grindMudRunes = {
      id = "grindMudRunes",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 4698, name = "Mud rune" },
      },
      text = "Use the pestle and mortar on some mud runes.",
    },
    inspectBowl = {
      id = "inspectBowl",
      highlights = {
        { coords = { 2388, 9813, 0 }, kind = "object", name = "EYEGLO_SINGING_BOWL" },
      },
      text = "Inspect the singing bowl in the west room.",
    },
    inspectMachine = {
      id = "inspectMachine",
      highlights = {
        { coords = { 2390, 9826, 0 }, kind = "object", name = "EYEGLO_GNOME_MACHINE_02_MULTILOC" },
      },
      text = "Attempt to unlock oaknock's machine in the north of the cave.",
    },
    killCreature1 = {
      id = "killCreature1",
      highlights = {
        { coords = { 2408, 9819, 0 }, kind = "npc", name = "EYEGLO_FLUFFIE_EVIL_1" },
      },
      text = "Kill the evil creature next to Brimstail.",
    },
    killCreature2 = {
      id = "killCreature2",
      highlights = {
        { coords = { 2465, 3494, 0 }, kind = "npc", name = "EYEGLO_FLUFFIE_EVIL_2" },
      },
      text = "Kill the evil creature next to Narnode.",
    },
    killCreature3 = {
      id = "killCreature3",
      highlights = {
        { coords = { 2466, 3496, 3 }, kind = "npc", name = "EYEGLO_FLUFFIE_EVIL_3" },
      },
      substeps = {
        { id = "climbUpToF1Tree" },
        { id = "climbUpToF2Tree" },
        { id = "climbUpToF3Tree" },
      },
      text = "Kill the evil creature at the top of the Grand Tree.",
    },
    killCreature4 = {
      id = "killCreature4",
      highlights = {
        { coords = { 2422, 3526, 0 }, kind = "npc", name = "EYEGLO_FLUFFIE_EVIL_4" },
      },
      text = "Kill the evil creature in the north west of the Stronghold.",
    },
    killCreature5 = {
      id = "killCreature5",
      highlights = {
        { coords = { 2461, 3388, 0 }, kind = "npc", name = "EYEGLO_FLUFFIE_EVIL_5" },
      },
      text = "Kill the evil creature next to the Stronghold's entrance.",
    },
    killCreature6 = {
      id = "killCreature6",
      highlights = {
        { coords = { 2462, 3443, 0 }, kind = "npc", name = "EYEGLO_FLUFFIE_EVIL_6" },
      },
      text = "Kill the evil creature next to the Stronghold's Spirit Tree.",
    },
    operateMachine = {
      id = "operateMachine",
      highlights = {
        { coords = { 2390, 9826, 0 }, kind = "object", name = "EYEGLO_GNOME_MACHINE_02_MULTILOC" },
      },
      text = "Operate the machine.",
    },
    repairMachine = {
      id = "repairMachine",
      highlights = {
        { coords = { 2390, 9826, 0 }, kind = "object", name = "EYEGLO_GNOME_MACHINE_02_MULTILOC" },
        { id = 9592, kind = "item" },
      },
      requires = {
        { id = 9592, name = "Magic glue" },
        { id = 1521, name = "Oak logs" },
        { id = 1517, name = "Maple logs" },
        { id = 8794, name = "Saw" },
        { id = 2347, name = "Hammer" },
      },
      text = "Use the magic glue on oaknock's machine in the north of the cave.",
    },
    talkToBrimstail = {
      id = "talkToBrimstail",
      dialog = {
        "What's that cute creature wandering around?",
        "Yes, that sounds fascinating...",
        "Oh, yes I love a bit of History.",
        "Yes.",
      },
      highlights = {
        { coords = { 2410, 9818, 0 }, kind = "tile" },
      },
      text = "Talk to Brimstail.",
    },
    talkToBrimstailAfterHazelmere = {
      id = "talkToBrimstailAfterHazelmere",
      dialog = { "I've visited Hazelmere, he told me all sorts of interesting things." },
      highlights = {
        { coords = { 2410, 9818, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "enterCaveAgain" },
      },
      text = "Talk to Brimstail.",
    },
    talkToBrimstailAfterIllusion = {
      id = "talkToBrimstailAfterIllusion",
      dialog = { "Phew! I've got that machine working now. What do I need to do now?" },
      highlights = {
        { coords = { 2410, 9818, 0 }, kind = "tile" },
      },
      text = "Talk to Brimstail again.",
    },
    talkToBrimstailAfterRepairing = {
      id = "talkToBrimstailAfterRepairing",
      dialog = { "I think I've fixed the machine now!" },
      highlights = {
        { coords = { 2410, 9818, 0 }, kind = "tile" },
      },
      text = "Talk to Brimstail.",
    },
    talkToBrimstailAgain = {
      id = "talkToBrimstailAgain",
      dialog = { "I've had a look in the other room now.", "Of course, I'd love to!" },
      highlights = {
        { coords = { 2410, 9818, 0 }, kind = "tile" },
      },
      text = "Talk to Brimstail again.",
    },
    talkToBrimstailForMoreDisks = {
      id = "talkToBrimstailForMoreDisks",
      dialog = { "I can't work out what to do with these discs!" },
      highlights = {
        { coords = { 2410, 9818, 0 }, kind = "tile" },
      },
      text = "Talk to Brimstail for more disks.",
    },
    talkToHazelmere = {
      id = "talkToHazelmere",
      highlights = {
        { coords = { 2677, 3087, 1 }, kind = "npc", name = "GRANDTREE_HAZELMERE" },
      },
      substeps = {
        { id = "goUpToHazelmere" },
      },
      text = "Go talk to Hazelmere in his hut east of Yanille (Fairy Ring CLS).",
    },
    talkToNarnode = {
      id = "talkToNarnode",
      highlights = {
        { coords = { 2465, 3496, 0 }, kind = "npc", name = "GRANDTREE_NARNODE" },
      },
      text = "Talk to King Narnode to finish the quest.",
    },
    unlockMachineTrueStep = {
      id = "unlockMachineTrueStep",
      substeps = {
        { id = "operateMachine" },
      },
      text = "Insert and swap discs to make the sum indicated on the machine.",
    },
    useMudOnSap = {
      id = "useMudOnSap",
      requires = {
        { id = 9594, name = "Ground mud runes" },
        { id = 4687, name = "Bucket of sap" },
      },
      text = "Use the ground mud runes on the bucket of sap.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToBrimstail",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "inspectMachine",
          when = {
            {
              all = {
                { box = { 2379, 9806, 2415, 9832, 0 } },
                { eq = 1, varbit = "EYEGLO_BOWL_SEEN" },
              },
            },
          },
        },
        {
          id = "inspectBowl",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "talkToBrimstailAgain",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToHazelmere",
          when = {
            { box = { 2673, 3085, 2681, 3089, 1 } },
          },
        },
        { id = "goUpToHazelmere", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToHazelmere",
          when = {
            { box = { 2673, 3085, 2681, 3089, 1 } },
          },
        },
        { id = "goUpToHazelmere", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "talkToHazelmere",
          when = {
            { box = { 2673, 3085, 2681, 3089, 1 } },
          },
        },
        { id = "goUpToHazelmere", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToHazelmere",
          when = {
            { box = { 2673, 3085, 2681, 3089, 1 } },
          },
        },
        { id = "goUpToHazelmere", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "talkToHazelmere",
          when = {
            { box = { 2673, 3085, 2681, 3089, 1 } },
          },
        },
        { id = "goUpToHazelmere", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "talkToBrimstailAfterHazelmere",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCaveAgain", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "repairMachine",
          when = {
            {
              all = {
                { has = 9592 },
                { box = { 2379, 9806, 2415, 9832, 0 } },
              },
            },
          },
        },
        {
          id = "enterCaveAgain",
          when = {
            { has = 9592 },
          },
        },
        {
          id = "useMudOnSap",
          when = {
            { has = 9594 },
          },
        },
        { id = "grindMudRunes", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "repairMachine",
          when = {
            {
              all = {
                { has = 9592 },
                { box = { 2379, 9806, 2415, 9832, 0 } },
              },
            },
          },
        },
        {
          id = "enterCaveAgain",
          when = {
            { has = 9592 },
          },
        },
        {
          id = "useMudOnSap",
          when = {
            { has = 9594 },
          },
        },
        { id = "grindMudRunes", when = {} },
      },
      trackerValue = 21,
    },
    {
      rules = {
        {
          id = "repairMachine",
          when = {
            {
              all = {
                { has = 9592 },
                { box = { 2379, 9806, 2415, 9832, 0 } },
              },
            },
          },
        },
        {
          id = "enterCaveAgain",
          when = {
            { has = 9592 },
          },
        },
        {
          id = "useMudOnSap",
          when = {
            { has = 9594 },
          },
        },
        { id = "grindMudRunes", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "repairMachine",
          when = {
            {
              all = {
                { has = 9592 },
                { box = { 2379, 9806, 2415, 9832, 0 } },
              },
            },
          },
        },
        {
          id = "enterCaveAgain",
          when = {
            { has = 9592 },
          },
        },
        {
          id = "useMudOnSap",
          when = {
            { has = 9594 },
          },
        },
        { id = "grindMudRunes", when = {} },
      },
      trackerValue = 23,
    },
    {
      rules = {
        {
          id = "talkToBrimstailAfterRepairing",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 25,
    },
    { id = "unlockMachineTrueStep", trackerValue = 27 },
    {
      rules = {
        {
          id = "unlockMachineTrueStep",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "operateMachine",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 35,
    },
    {
      rules = {
        {
          id = "talkToBrimstailAfterIllusion",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 36,
    },
    {
      rules = {
        {
          id = "killCreature2",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_3" },
              },
            },
          },
        },
        {
          id = "killCreature3",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { box = { 2437, 3474, 2493, 3511, 3 } },
              },
            },
          },
        },
        {
          id = "climbUpToF3Tree",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { box = { 2437, 3474, 2493, 3511, 2 } },
              },
            },
          },
        },
        {
          id = "climbUpToF2Tree",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { box = { 2437, 3474, 2493, 3511, 1 } },
              },
            },
          },
        },
        {
          id = "climbUpToF1Tree",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
              },
            },
          },
        },
        {
          id = "killCreature4",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
              },
            },
          },
        },
        {
          id = "killCreature6",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
              },
            },
          },
        },
        {
          id = "killCreature5",
          when = {
            { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
          },
        },
        {
          id = "killCreature1",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "killCreature2",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_3" },
              },
            },
          },
        },
        {
          id = "killCreature3",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { box = { 2437, 3474, 2493, 3511, 3 } },
              },
            },
          },
        },
        {
          id = "climbUpToF3Tree",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { box = { 2437, 3474, 2493, 3511, 2 } },
              },
            },
          },
        },
        {
          id = "climbUpToF2Tree",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
                { box = { 2437, 3474, 2493, 3511, 1 } },
              },
            },
          },
        },
        {
          id = "climbUpToF1Tree",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_4" },
              },
            },
          },
        },
        {
          id = "killCreature4",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_6" },
              },
            },
          },
        },
        {
          id = "killCreature6",
          when = {
            {
              all = {
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
                { eq = 2, varbit = "EYEGLO_KILLED_EYE_5" },
              },
            },
          },
        },
        {
          id = "killCreature5",
          when = {
            { eq = 2, varbit = "EYEGLO_KILLED_EYE_1" },
          },
        },
        {
          id = "killCreature1",
          when = {
            { box = { 2379, 9806, 2415, 9832, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 45,
    },
    { id = "talkToNarnode", trackerValue = 50 },
  },
  spec = "1.0",
}
