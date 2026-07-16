return {
  id = "lost_city",
  title = "Lost City",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { boostable = true, level = 31, skill = "Crafting" },
      { boostable = true, level = 36, skill = "Woodcutting" },
    },
  },
  itemsRequired = {
    { id = 1351, name = "Any axe" },
    { id = 946, name = "Knife" },
  },
  recommended = {
    items = {
      {
        id = -1,
        name = "Runes, or a way of dealing damage which you can smuggle onto Entrana. Runes for Crumble Undead (level 39 Magic) are best",
        quantity = -1,
      },
      { name = "Teleport, preferably to Lumbridge. Home teleport will work if off cooldown" },
    },
  },
  enemies = {
    { name = "Multiple zombies (level 25) (can be safespotted)" },
    { name = "Dramen Tree Spirit (level 101) (can be safespotted)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "3 Quest Points",
      "Access to Zanaris.",
      "Ability to craft Cosmic Runes",
      "Ability to buy and wield Dragon Daggers & Longswords",
    },
  },
  sections = {
    {
      requirements = {
        { id = 1351, name = "Any axe" },
      },
      steps = { "talkToWarrior" },
      name = "Starting off",
    },
    { steps = { "chopTree", "talkToShamus" }, name = "Finding Shamus" },
    {
      recommended = {
        {
          id = -1,
          name = "Runes, or a way of dealing damage which you can smuggle onto Entrana. Runes for Crumble Undead (level 39 Magic) are best",
          quantity = -1,
        },
        { name = "Teleport, preferably to Lumbridge. Home teleport will work if off cooldown" },
      },
      steps = {
        "goToEntrana",
        "goDownHole",
        "getAxe",
        "attemptToCutDramen",
        "killDramenSpirit",
        "cutDramenBranch",
        "teleportAway",
      },
      name = "Getting a Dramen branch",
    },
    {
      requirements = {
        { id = 946, name = "Knife" },
      },
      steps = { "craftBranch", "enterZanaris" },
      name = "Entering Zanaris",
    },
  },
  stepDefs = {
    attemptToCutDramen = {
      id = "attemptToCutDramen",
      highlights = {
        { coords = { 2861, 9735, 0 }, kind = "object", name = "DRAMENTREE" },
      },
      requires = {
        { id = 1351, name = "Bronze or Iron axe" },
      },
      text = "Attempt to cut a branch from the Dramen tree. Be prepared for a Tree Spirit (level 101) to appear, which you can safespot behind nearby fungus.",
    },
    chopTree = {
      id = "chopTree",
      dialog = { "I've been in that shed, I didn't see a city." },
      highlights = {
        { coords = { 3139, 3213, 0 }, kind = "object", name = "LEPRECHAUNTREE" },
      },
      requires = {
        { id = 1351, name = "Any axe" },
      },
      text = "Try cutting the tree just to the west.",
    },
    craftBranch = {
      id = "craftBranch",
      requires = {
        { id = 946, name = "Knife" },
        { id = 771, name = "Dramen branch" },
      },
      text = "Use a knife on the dramen branch to craft a dramen staff.",
    },
    cutDramenBranch = {
      id = "cutDramenBranch",
      highlights = {
        { coords = { 2861, 9735, 0 }, kind = "object", name = "DRAMENTREE" },
      },
      text = "Cut at least one branch from the Dramen tree. It's recommended you cut at least 4 branches so you don't have to return in future quests.",
    },
    enterZanaris = {
      id = "enterZanaris",
      highlights = {
        { coords = { 3202, 3169, 0 }, kind = "object", name = "ZANARISDOOR" },
      },
      requires = {
        { id = 772, name = "Dramen staff" },
      },
      text = "Enter the shed south of Lumbridge with your Dramen Staff equipped.",
    },
    getAnotherBranch = {
      id = "getAnotherBranch",
      requires = {
        { id = 771, name = "Dramen branch" },
      },
      text = "If you've lost your Dramen branch/staff, you will need to return to Entrana and cut another. You will not need to defeat the Tree Spirit again.",
    },
    getAxe = {
      id = "getAxe",
      highlights = {
        { coords = { 2843, 9760, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "pickupAxe" },
      },
      text = "Remove a hatchet from your tool belt to use against the Tree Spirit.",
    },
    goDownHole = {
      id = "goDownHole",
      dialog = { "Well that is a risk I will have to take." },
      highlights = {
        { coords = { 2820, 3374, 0 }, kind = "object", name = "ENTRANALADDERTOP" },
      },
      text = "Climb down the ladder on the north side of the island. Once you go down, you can only escape via teleport.",
    },
    goToEntrana = {
      id = "goToEntrana",
      highlights = {
        { coords = { 3047, 3236, 0 }, kind = "npc", name = "SHIPMONK1_C" },
      },
      requires = {
        {
          id = -1,
          name = "Runes, or a way of dealing damage which you can smuggle onto Entrana. Runes for Crumble Undead (level 39 Magic) are best",
          quantity = -1,
        },
      },
      substeps = {
        { id = "getAnotherBranch" },
      },
      text = "Bank all weapons and armour you have (including the axe), and go to Port Sarim to get a boat to Entrana.",
    },
    killDramenSpirit = {
      id = "killDramenSpirit",
      highlights = {
        { coords = { 2859, 9734, 0 }, kind = "npc", name = "TREE_SPIRIT" },
      },
      text = "Kill the Tree Spirit. They can be safespotted behind nearby fungi to the east.",
    },
    pickupAxe = {
      id = "pickupAxe",
      requires = {
        { id = 1351, name = "Bronze or Iron axe" },
      },
      text = "Pick up the axe",
    },
    talkToShamus = {
      id = "talkToShamus",
      dialog = { "I've been in that shed, I didn't see a city." },
      highlights = {
        { coords = { 3138, 3212, 0 }, kind = "npc", name = "ZANARISLEPRECHAUN" },
      },
      text = "Talk to Shamus.",
    },
    talkToWarrior = {
      id = "talkToWarrior",
      dialog = {
        "What are you camped out here for?",
        "What makes you think it's out here?",
        "If it's hidden how are you planning to find it?",
        "Looks like you don't know either.",
        "Yes.",
      },
      highlights = {
        { coords = { 3151, 3207, 0 }, kind = "tile" },
      },
      text = "Talk to the Warrior south east of Draynor Village.",
    },
    teleportAway = {
      id = "teleportAway",
      requires = {
        { id = 771, name = "Dramen branch" },
      },
      text = "Teleport away with the branches, preferably to Lumbridge.",
    },
  },
  steps = {
    { id = "talkToWarrior", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToShamus",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "chopTree", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "killDramenSpirit",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "attemptToCutDramen",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 1351 },
              },
            },
          },
        },
        {
          id = "pickupAxe",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                {
                  any = {
                    { npc = 1351 },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "getAxe",
          when = {
            { box = { 2817, 9722, 2879, 9784, 0 } },
          },
        },
        {
          id = "goDownHole",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "goToEntrana", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "teleportAway",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 772 },
              },
            },
          },
        },
        {
          id = "enterZanaris",
          when = {
            { has = 772 },
          },
        },
        {
          id = "teleportAway",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 771 },
              },
            },
          },
        },
        {
          id = "craftBranch",
          when = {
            { has = 771 },
          },
        },
        {
          id = "cutDramenBranch",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 1351 },
              },
            },
          },
        },
        {
          id = "pickupAxe",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                {
                  any = {
                    { npc = 1351 },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "getAxe",
          when = {
            { box = { 2817, 9722, 2879, 9784, 0 } },
          },
        },
        {
          id = "goDownHole",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "getAnotherBranch", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "teleportAway",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 772 },
              },
            },
          },
        },
        {
          id = "enterZanaris",
          when = {
            { has = 772 },
          },
        },
        {
          id = "teleportAway",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 771 },
              },
            },
          },
        },
        {
          id = "craftBranch",
          when = {
            { has = 771 },
          },
        },
        {
          id = "cutDramenBranch",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 1351 },
              },
            },
          },
        },
        {
          id = "pickupAxe",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                {
                  any = {
                    { npc = 1351 },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "getAxe",
          when = {
            { box = { 2817, 9722, 2879, 9784, 0 } },
          },
        },
        {
          id = "goDownHole",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "getAnotherBranch", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "teleportAway",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 772 },
              },
            },
          },
        },
        {
          id = "enterZanaris",
          when = {
            { has = 772 },
          },
        },
        {
          id = "teleportAway",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 771 },
              },
            },
          },
        },
        {
          id = "craftBranch",
          when = {
            { has = 771 },
          },
        },
        {
          id = "cutDramenBranch",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                { has = 1351 },
              },
            },
          },
        },
        {
          id = "pickupAxe",
          when = {
            {
              all = {
                { box = { 2817, 9722, 2879, 9784, 0 } },
                {
                  any = {
                    { npc = 1351 },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "getAxe",
          when = {
            { box = { 2817, 9722, 2879, 9784, 0 } },
          },
        },
        {
          id = "goDownHole",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "getAnotherBranch", when = {} },
      },
      trackerValue = 5,
    },
  },
  spec = "1.0",
}
