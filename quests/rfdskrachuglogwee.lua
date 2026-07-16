return {
  id = "r_f_d_skrach_uglogwee",
  title = "R F D Skrach Uglogwee",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "_100_OGRE" },
  requirements = {
    quests = {
      { title = "Big Chompy Bird Hunting" },
    },
    skills = {
      { boostable = true, level = 41, skill = "Cooking" },
      { boostable = true, level = 20, skill = "Firemaking" },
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
    { id = 2876, name = "Raw chompy" },
    { id = 7225, name = "Iron spit" },
    { id = 1511, name = "Any log to burn" },
    { id = 590, name = "Tinderbox" },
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
    { id = 2871, name = "Ogre bellows" },
    { id = 1759, name = "Balls of wool" },
    { name = "Ogre bow + ogre arrows" },
  },
  recommended = {
    items = {
      { id = 14756, name = "Lumbridge teleport", quantity = 2 },
      { name = "Feldip teleport. Fairy Ring (AKS), Gnome Glider" },
      { name = "Karamja teleport. Brimhaven Teleport tablet, Fairy Ring (CKR)" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1500 Woodcutting XP",
      "1500 Cooking XP",
      "1500 Crafting XP",
      "1500 Ranged XP",
      "New method of travel between Karamja and Feldip Hills.",
      "Increased access to the Culinaromancer's Chest.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 14756, name = "Lumbridge teleport" },
      },
      steps = { "inspectSkrach" },
      name = "Starting off",
    },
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
        { id = 1511, name = "Any log to burn" },
        { id = 590, name = "Tinderbox" },
        { id = 2876, name = "Raw chompy" },
        { id = 7225, name = "Iron spit" },
        { name = "Ogre bow + ogre arrows" },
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
        { id = 2871, name = "Ogre bellows" },
        { id = 1759, name = "Balls of wool" },
      },
      recommended = {
        { name = "Feldip teleport. Fairy Ring (AKS), Gnome Glider" },
        { name = "Karamja teleport. Brimhaven Teleport tablet, Fairy Ring (CKR)" },
        { name = "Lumbridge teleport" },
      },
      steps = {
        "talkToRantz",
        "talkToRantzOnCoast",
        "useAxeOnTree",
        "useAxeOnTreeAgain",
        "talkToRantzOnCoastAgain",
        "useSpitOnChompy",
        "lightFire",
        "talkToRantzAfterReturn",
      },
      name = "Help Rantz",
    },
    {
      requirements = {
        { name = "Ogre bow + ogre arrows" },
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
        { id = 2871, name = "Ogre bellows" },
        { id = 1759, name = "Balls of wool" },
      },
      recommended = {
        { name = "Lumbridge teleport" },
      },
      steps = {
        "getToad",
        "getRock",
        "useBellowOnToadInInv",
        "dropBalloonToad",
        "killJubbly",
        "lootJubbly",
        "pickUpRawJubbly",
        "cookJubbly",
        "useJubblyOnSkrach",
      },
      name = "Save Skrach",
    },
  },
  stepDefs = {
    cookChompy = {
      id = "cookChompy",
      highlights = {
        { kind = "object", name = "FIRE" },
        { id = 7230, kind = "item" },
      },
      requires = {
        { id = 7230, name = "Skewered chompy" },
      },
      text = "Cook the skewered chompy on the fire.",
    },
    cookJubbly = {
      id = "cookJubbly",
      highlights = {
        { coords = { 2631, 2990, 0 }, kind = "object", name = "MULTI_CHOMPYBIRD_SPITROAST_ENTITY" },
        { id = 7566, kind = "item" },
      },
      requires = {
        { id = 7566, name = "Raw jubbly" },
      },
      text = "Cook the raw jubbly on Rantz's spit.",
    },
    dropBalloonToad = {
      id = "dropBalloonToad",
      highlights = {
        { coords = { 2635, 2965, 0 }, kind = "tile" },
      },
      requires = {
        { id = 7564, name = "Balloon toad" },
      },
      text = "Drop the balloon toad in the dark area south of Rantz's cave and wait for a Jubbly to arrive.",
    },
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect Skrach Uglogwee in Lumbridge Castle.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3207, 3217, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOOR" },
      },
      requires = {
        { id = 7568, name = "Cooked jubbly" },
      },
      text = "Go give the jubbly to Skrach Uglogwee to finish the quest.",
    },
    fillUpBellows = {
      id = "fillUpBellows",
      highlights = {
        { coords = { 2601, 2967, 0 }, kind = "object", name = "SWAMPBUBBLES" },
      },
      requires = {
        { id = 2871, name = "Ogre bellows" },
      },
      text = "Fill some ogre bellows on some swamp bubbles.",
    },
    getRock = {
      id = "getRock",
      highlights = {
        { coords = { 2567, 2960, 0 }, kind = "object", name = "SWAMP_ROCK1" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine a pile of rocks near the Feldip Hills Fairy Ring for a rock.",
    },
    getToad = {
      id = "getToad",
      highlights = {
        { coords = { 2601, 2967, 0 }, kind = "npc", name = "TOAD" },
      },
      requires = {
        { id = 2871, name = "Ogre bellows" },
      },
      substeps = {
        { id = "fillUpBellows" },
      },
      text = "Blow up a toad with the bellows.",
    },
    inspectSkrach = {
      id = "inspectSkrach",
      dialog = { "Yes, I'm sure I can get some Jubbly Chompy.", "Oh Ok then, I guess I'll talk to Rantz." },
      highlights = {
        { coords = { 1864, 5329, 0 }, kind = "object", name = "HUNDRED_OGRE_BASE" },
      },
      substeps = {
        { id = "enterDiningRoom" },
      },
      text = "Inspect Skrach Uglogwee.",
    },
    killJubbly = {
      id = "killJubbly",
      highlights = {
        { kind = "npc", name = "_100_JUBBLY_BIRD" },
      },
      text = "Kill then pluck jubbly.",
    },
    lightFire = {
      id = "lightFire",
      highlights = {
        { coords = { 2760, 3080, 0 }, kind = "tile" },
        { id = 1511, kind = "item" },
      },
      requires = {
        { id = 1511, name = "Any log to burn" },
        { id = 590, name = "Tinderbox" },
        { id = 7230, name = "Skewered chompy" },
      },
      substeps = {
        { id = "cookChompy" },
      },
      text = "Light a fire on karamja's west coast. Afterwards, use your skewered chompy on it.",
    },
    lootJubbly = {
      id = "lootJubbly",
      highlights = {
        { kind = "npc", name = "_100_JUBBLY_BIRD_DEAD" },
      },
      text = "Pluck the jubbly's carcass.",
    },
    pickUpRawJubbly = {
      id = "pickUpRawJubbly",
      requires = {
        { id = 7566, name = "Raw jubbly" },
      },
      text = "Pick up the raw jubbly.",
    },
    talkToRantz = {
      id = "talkToRantz",
      dialog = { "I'm trying to free Skrach, can you help?", "Ok, I'll do it." },
      highlights = {
        { coords = { 2630, 2984, 0 }, kind = "npc", name = "RANTZ" },
      },
      text = "Talk to Rantz in Feldip Hills.",
    },
    talkToRantzAfterReturn = {
      id = "talkToRantzAfterReturn",
      dialog = { "Yes please, I'll get a lift back with you.", "Ok, now tell me how to get Jubbly!" },
      highlights = {
        { coords = { 2649, 2964, 0 }, kind = "npc", name = "_100_RANTZ" },
      },
      text = "Travel back with Rantz's kids and talk to Rantz again.",
    },
    talkToRantzOnCoast = {
      id = "talkToRantzOnCoast",
      dialog = { "Ok, here I am...I guess this is the watery place? What now?" },
      highlights = {
        { coords = { 2649, 2964, 0 }, kind = "npc", name = "_100_RANTZ" },
      },
      text = "Talk to Rantz on the east coast of Feldip Hills.",
    },
    talkToRantzOnCoastAgain = {
      id = "talkToRantzOnCoastAgain",
      dialog = { "Ok, the boat's ready, now tell me how to get a Jubbly?" },
      highlights = {
        { coords = { 2649, 2964, 0 }, kind = "npc", name = "_100_RANTZ" },
      },
      text = "Talk to Rantz again on the east coast of Feldip Hills.",
    },
    useAxeOnTree = {
      id = "useAxeOnTree",
      highlights = {
        { coords = { 2655, 2963, 0 }, kind = "object", name = "_100_JUBBLY_MULTI_PUSH_TREE" },
      },
      requires = {
        { name = "Any axe" },
      },
      text = "Use an axe on the old tree near Rantz.",
    },
    useAxeOnTreeAgain = {
      id = "useAxeOnTreeAgain",
      highlights = {
        { coords = { 2655, 2963, 0 }, kind = "object", name = "_100_JUBBLY_MULTI_PUSH_TREE" },
      },
      requires = {
        { name = "Any axe" },
      },
      text = "Use an axe on the old tree near Rantz again.",
    },
    useBellowOnToadInInv = {
      id = "useBellowOnToadInInv",
      requires = {
        { id = 2871, name = "Ogre bellows" },
        { id = 2875, name = "Bloated toad" },
        { id = 1759, name = "Balls of wool" },
      },
      text = "Use the bellows on your toad with a ball of wool in your inventory.",
    },
    useJubblyOnSkrach = {
      id = "useJubblyOnSkrach",
      highlights = {
        { coords = { 1864, 5329, 0 }, kind = "object", name = "HUNDRED_OGRE_BASE" },
        { id = 7568, kind = "item" },
      },
      requires = {
        { id = 7568, name = "Cooked jubbly" },
      },
      substeps = {
        { id = "enterDiningRoomAgain" },
      },
      text = "Give the jubbly to Skrach Uglogwee to finish the quest.",
    },
    useSpitOnChompy = {
      id = "useSpitOnChompy",
      requires = {
        { id = 7225, name = "Iron spit" },
        { id = 2876, name = "Raw chompy" },
      },
      text = "Use an iron spit on a chompy.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "inspectSkrach",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoom", when = {} },
      },
      trackerValue = 0,
    },
    { id = "talkToRantz", trackerValue = 10 },
    { id = "talkToRantz", trackerValue = 20 },
    { id = "talkToRantzOnCoast", trackerValue = 30 },
    { id = "talkToRantzOnCoast", trackerValue = 40 },
    { id = "useAxeOnTree", trackerValue = 50 },
    { id = "useAxeOnTreeAgain", trackerValue = 60 },
    { id = "talkToRantzOnCoastAgain", trackerValue = 70 },
    {
      rules = {
        {
          id = "cookChompy",
          when = {
            {
              all = {
                { has = 7230 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "lightFire",
          when = {
            { has = 7230 },
          },
        },
        { id = "useSpitOnChompy", when = {} },
      },
      trackerValue = 80,
    },
    { id = "talkToRantzAfterReturn", trackerValue = 90 },
    { id = "talkToRantzAfterReturn", trackerValue = 100 },
    {
      rules = {
        {
          id = "cookJubbly",
          when = {
            { has = 7566 },
          },
        },
        {
          id = "pickUpRawJubbly",
          when = {
            { npc = 7566 },
          },
        },
        {
          id = "lootJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropBalloonToad",
          when = {
            {
              all = {
                { has = 7564 },
              },
              once = true,
            },
          },
        },
        {
          id = "useBellowOnToadInInv",
          when = {
            {
              all = {
                { has = 2875 },
                { UNSUPPORTED = true },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getRock",
          when = {
            {
              all = {
                { has = 2875 },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getToad",
          when = {
            { has = 2871 },
          },
        },
        { id = "fillUpBellows", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "cookJubbly",
          when = {
            { has = 7566 },
          },
        },
        {
          id = "pickUpRawJubbly",
          when = {
            { npc = 7566 },
          },
        },
        {
          id = "lootJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropBalloonToad",
          when = {
            {
              all = {
                { has = 7564 },
              },
              once = true,
            },
          },
        },
        {
          id = "useBellowOnToadInInv",
          when = {
            {
              all = {
                { has = 2875 },
                { UNSUPPORTED = true },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getRock",
          when = {
            {
              all = {
                { has = 2875 },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getToad",
          when = {
            { has = 2871 },
          },
        },
        { id = "fillUpBellows", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "cookJubbly",
          when = {
            { has = 7566 },
          },
        },
        {
          id = "pickUpRawJubbly",
          when = {
            { npc = 7566 },
          },
        },
        {
          id = "lootJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropBalloonToad",
          when = {
            {
              all = {
                { has = 7564 },
              },
              once = true,
            },
          },
        },
        {
          id = "useBellowOnToadInInv",
          when = {
            {
              all = {
                { has = 2875 },
                { UNSUPPORTED = true },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getRock",
          when = {
            {
              all = {
                { has = 2875 },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getToad",
          when = {
            { has = 2871 },
          },
        },
        { id = "fillUpBellows", when = {} },
      },
      trackerValue = 130,
    },
    {
      rules = {
        {
          id = "cookJubbly",
          when = {
            { has = 7566 },
          },
        },
        {
          id = "pickUpRawJubbly",
          when = {
            { npc = 7566 },
          },
        },
        {
          id = "lootJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropBalloonToad",
          when = {
            {
              all = {
                { has = 7564 },
              },
              once = true,
            },
          },
        },
        {
          id = "useBellowOnToadInInv",
          when = {
            {
              all = {
                { has = 2875 },
                { UNSUPPORTED = true },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getRock",
          when = {
            {
              all = {
                { has = 2875 },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getToad",
          when = {
            { has = 2871 },
          },
        },
        { id = "fillUpBellows", when = {} },
      },
      trackerValue = 140,
    },
    {
      rules = {
        {
          id = "cookJubbly",
          when = {
            { has = 7566 },
          },
        },
        {
          id = "pickUpRawJubbly",
          when = {
            { npc = 7566 },
          },
        },
        {
          id = "lootJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killJubbly",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropBalloonToad",
          when = {
            {
              all = {
                { has = 7564 },
              },
              once = true,
            },
          },
        },
        {
          id = "useBellowOnToadInInv",
          when = {
            {
              all = {
                { has = 2875 },
                { UNSUPPORTED = true },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getRock",
          when = {
            {
              all = {
                { has = 2875 },
                { has = 2871 },
              },
            },
          },
        },
        {
          id = "getToad",
          when = {
            { has = 2871 },
          },
        },
        { id = "fillUpBellows", when = {} },
      },
      trackerValue = 150,
    },
    {
      rules = {
        {
          id = "useJubblyOnSkrach",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoomAgain", when = {} },
      },
      trackerValue = 160,
    },
  },
  spec = "1.0",
}
