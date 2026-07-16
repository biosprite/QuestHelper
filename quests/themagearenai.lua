return {
  id = "the_mage_arena_i",
  title = "The Mage Arena I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MAGEARENA" },
  requirements = {
    skills = {
      { level = 60, skill = "Magic" },
    },
  },
  itemsRequired = {
    { id = 946, name = "Knife or sharp weapon to cut through a web" },
    { id = -1, name = "Runes for fighting Kolodion", quantity = -1 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 x A God Staff", "1 x A God Cape", "Ability to unlock 3 new God Spells." },
  },
  sections = {
    {
      requirements = {
        { id = 946, name = "Knife or sharp weapon to cut through a web" },
      },
      steps = { "enterCavern" },
      name = "Getting to the Mage Arena",
    },
    {
      requirements = {
        { id = -1, name = "Runes for fighting Kolodion", quantity = -1 },
      },
      steps = { "talkToKolodion", "fightKolodion" },
      name = "Defeating Kolodion",
    },
    { steps = { "enterPool", "prayStatue", "talkToGuardian" }, name = "Getting your rewards" },
  },
  stepDefs = {
    enterCavern = {
      id = "enterCavern",
      highlights = {
        { coords = { 3090, 3956, 0 }, kind = "object", name = "MAGEARENA_LEVER_TO_CELLAR" },
      },
      requires = {
        { id = 946, name = "Knife or sharp weapon to cut through a web" },
      },
      text = "Pull the lever in the building north of the Mage Arena. This is IN THE WILDERNESS, so don't bring anything you don't want to lose.",
    },
    enterCavernForPool = {
      id = "enterCavernForPool",
      highlights = {
        { coords = { 3090, 3956, 0 }, kind = "object", name = "MAGEARENA_LEVER_TO_CELLAR" },
      },
      requires = {
        { id = 946, name = "Knife or sharp weapon to cut through a web" },
      },
      text = "Pull the lever in the building north of the Mage Arena. This is IN THE WILDERNESS, so don't bring anything you don't want to lose.",
    },
    enterPool = {
      id = "enterPool",
      highlights = {
        { coords = { 2542, 4720, 0 }, kind = "object", name = "MAGEARENA_WATERPORTAL1" },
      },
      substeps = {
        { id = "enterCavernForPool" },
      },
      text = "Enter the sparkling pool.",
    },
    fightKolodion = {
      id = "fightKolodion",
      highlights = {
        { coords = { 3105, 3934, 0 }, kind = "npc", name = "ARENAMAGE2" },
        { kind = "npc", name = "KOLHUMAN" },
        { kind = "npc", name = "KOLOGRE" },
      },
      text = "Defeat Kolodion's various forms.",
    },
    prayStatue = {
      id = "prayStatue",
      highlights = {
        { coords = { 2507, 4720, 0 }, kind = "tile" },
      },
      text = "Pray at the statue of the god whose cape you want. Pick up the cape which appears.",
    },
    talkToGuardian = {
      id = "talkToGuardian",
      highlights = {
        { coords = { 2508, 4695, 0 }, kind = "npc", name = "MAGEARENA_GUARDIAN" },
      },
      requires = {
        { name = "God cape" },
      },
      text = "Talk to the Chamber Guardian for your staff.",
    },
    talkToKolodion = {
      id = "talkToKolodion",
      dialog = { "Can I fight here?", "Yes indeedy.", "Okay, let's fight." },
      highlights = {
        { coords = { 2539, 4716, 0 }, kind = "npc", name = "ARENAMAGE1" },
      },
      requires = {
        { id = -1, name = "Runes for fighting Kolodion", quantity = -1 },
      },
      text = "Talk to Kolodion, ready for fighting him in the Mage Arena.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToKolodion",
          when = {
            { box = { 2529, 4709, 2550, 4725, 0 } },
          },
        },
        { id = "enterCavern", when = {} },
      },
      trackerValue = 0,
    },
    { id = "fightKolodion", trackerValue = 1 },
    { id = "fightKolodion", trackerValue = 2 },
    { id = "fightKolodion", trackerValue = 3 },
    { id = "fightKolodion", trackerValue = 4 },
    { id = "fightKolodion", trackerValue = 5 },
    {
      rules = {
        {
          id = "talkToGuardian",
          when = {
            {
              all = {
                { box = { 2486, 4683, 2526, 4736, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "prayStatue",
          when = {
            {
              all = {
                { box = { 2486, 4683, 2526, 4736, 0 } },
              },
            },
          },
        },
        {
          id = "enterPool",
          when = {
            { box = { 2529, 4709, 2550, 4725, 0 } },
          },
        },
        { id = "enterCavernForPool", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToGuardian",
          when = {
            {
              all = {
                { box = { 2486, 4683, 2526, 4736, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "prayStatue",
          when = {
            {
              all = {
                { box = { 2486, 4683, 2526, 4736, 0 } },
              },
            },
          },
        },
        {
          id = "enterPool",
          when = {
            { box = { 2529, 4709, 2550, 4725, 0 } },
          },
        },
        { id = "enterCavernForPool", when = {} },
      },
      trackerValue = 7,
    },
  },
  spec = "1.0",
}
