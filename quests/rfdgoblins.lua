return {
  id = "r_f_d_goblins",
  title = "R F D Goblins",
  members = true,
  questPoints = 0,
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Goblin Diplomacy" },
    },
  },
  itemsRequired = {
    { id = 2309, name = "Bread" },
    { id = 2108, name = "Orange" },
    { id = 946, name = "Knife" },
    { id = 1767, name = "A blue, green, or purple dye" },
    { oneOf = { { id = 2007, name = "Spice" }, { id = 2169, name = "gnome spice" } }, name = "Spice or gnome spice" },
    { id = 313, name = "Fishing bait" },
    { id = 1929, name = "Bucket of water" },
    { id = 973, name = "Charcoal" },
  },
  recommended = {
    items = {
      { id = 14759, name = "Teleport to Falador" },
      { name = "Teleport to Lumbridge" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1000 Cooking XP", "1000 Farming XP", "1000 Crafting XP", "Increased access to the Culinaromancer's Chest" },
  },
  sections = {
    {
      requirements = {
        { id = 2309, name = "Bread" },
        { id = 2108, name = "Orange" },
        { id = 946, name = "Knife" },
        { id = 1767, name = "A blue, green, or purple dye" },
        { id = 2007, name = "Spice or gnome spice" },
        { id = 313, name = "Fishing bait" },
        { id = 1929, name = "Bucket of water" },
        { id = 973, name = "Charcoal" },
      },
      steps = {
        "inspectGoblin",
        "goTalkCook1",
        "goTalkCook2",
        "goTalkCook3",
        "useWaterOnBread",
        "sliceOrange",
        "dyeOrange",
        "spiceBait",
        "goTalkCook4",
        "useSlopOnGoblin",
      },
      name = "Saving the Generals",
    },
  },
  shared = {
    goTalkCook4 = {
      dialog = { "I've got the ingredients we need..." },
      rules = {
        {
          id = "talkToCookAfterChar",
          when = {
            {
              any = {
                { box = { 2974, 9906, 2990, 9917, 0 } },
                { box = { 2974, 9866, 2990, 9877, 0 } },
              },
            },
          },
        },
        { id = "goDownToKitchen", when = {} },
      },
      text = "Talk to the Goblin Cook again with the ingredients.",
    },
  },
  stepDefs = {
    dyeOrange = {
      id = "dyeOrange",
      requires = {
        { id = 1767, name = "A blue, green, or purple dye" },
        { id = 2112, name = "Orange slices" },
      },
      text = "Use a dye on the sliced orange.",
    },
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect Wartface or Bentnoze.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      requires = {
        { id = 7511, name = "Slop of compromise" },
      },
      text = "Go use the slop on Wartface or Bentnoze in the Lumbridge Banquet room.",
    },
    goDownToKitchen = {
      id = "goDownToKitchen",
      highlights = {
        { coords = { 2960, 3507, 0 }, kind = "object", name = "_100_GOBLIN_LADDER_DOWN" },
      },
      text = "",
    },
    goTalkCook1 = {
      id = "goTalkCook1",
      dialog = { "I need your help...", "What do you need? Maybe I can get it for you." },
      rules = {
        {
          id = "talkToCook",
          when = {
            {
              any = {
                { box = { 2974, 9906, 2990, 9917, 0 } },
                { box = { 2974, 9866, 2990, 9877, 0 } },
              },
            },
          },
        },
        { id = "goDownToKitchen", when = {} },
      },
      text = "Go talk to the Goblin Cook down the ladder in the Goblin Village.",
    },
    goTalkCook2 = {
      id = "goTalkCook2",
      dialog = { "I've got the charcoal you were after." },
      rules = {
        {
          id = "talkToCook",
          when = {
            {
              any = {
                { box = { 2974, 9906, 2990, 9917, 0 } },
                { box = { 2974, 9866, 2990, 9877, 0 } },
              },
            },
          },
        },
        { id = "goDownToKitchen", when = {} },
      },
      text = "Give the Goblin Cook some charcoal.",
    },
    goTalkCook3 = {
      id = "goTalkCook3",
      dialog = { "I need your help..." },
      rules = {
        {
          id = "talkToCookAfterChar",
          when = {
            {
              any = {
                { box = { 2974, 9906, 2990, 9917, 0 } },
                { box = { 2974, 9866, 2990, 9877, 0 } },
              },
            },
          },
        },
        { id = "goDownToKitchen", when = {} },
      },
      text = "Talk to the Goblin Cook again.",
    },
    inspectGoblin = {
      id = "inspectGoblin",
      highlights = {
        { coords = { 1862, 5325, 0 }, kind = "object", name = "HUNDRED_GOBLIN1_BASE" },
      },
      substeps = {
        { id = "enterDiningRoom" },
      },
      text = "Inspect Wartface or Bentnoze.",
    },
    sliceOrange = {
      id = "sliceOrange",
      requires = {
        { id = 946, name = "Knife" },
        { id = 2108, name = "Orange" },
      },
      text = "Use a knife on an orange and SLICE it.",
    },
    spiceBait = {
      id = "spiceBait",
      requires = {
        { id = 2007, name = "Spice or gnome spice" },
        { id = 313, name = "Fishing bait" },
      },
      text = "Use spices on the fishing bait.",
    },
    talkToCook = {
      id = "talkToCook",
      highlights = {
        { coords = { 2981, 9909, 0 }, kind = "npc", name = "GOBLIN_COOK" },
        { kind = "npc", name = "GOBLIN_COOK_ON_WALL" },
      },
      text = "",
    },
    talkToCookAfterChar = {
      id = "talkToCookAfterChar",
      highlights = {
        { coords = { 2981, 9868, 0 }, kind = "npc", name = "GOBLIN_COOK_CHARRED" },
      },
      text = "",
    },
    useSlopOnGoblin = {
      id = "useSlopOnGoblin",
      highlights = {
        { coords = { 1862, 5325, 0 }, kind = "object", name = "HUNDRED_GOBLIN1_BASE" },
        { id = 7511, kind = "item" },
      },
      requires = {
        { id = 7511, name = "Slop of compromise" },
      },
      substeps = {
        { id = "enterDiningRoomAgain" },
      },
      text = "Use the slop on Wartface or Bentnoze.",
    },
    useWaterOnBread = {
      id = "useWaterOnBread",
      requires = {
        { id = 1929, name = "Bucket of water" },
        { id = 2309, name = "Bread" },
      },
      text = "Use a bucket of water on some bread.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "inspectGoblin",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoom", when = {} },
      },
      trackerValue = 0,
    },
    {
      id = "goTalkCook1",
      dialog = { "I need your help...", "What do you need? Maybe I can get it for you." },
      rules = {
        {
          id = "talkToCook",
          when = {
            {
              any = {
                { box = { 2974, 9906, 2990, 9917, 0 } },
                { box = { 2974, 9866, 2990, 9877, 0 } },
              },
            },
          },
        },
        { id = "goDownToKitchen", when = {} },
      },
      text = "Go talk to the Goblin Cook down the ladder in the Goblin Village.",
      trackerValue = 5,
    },
    {
      id = "goTalkCook2",
      dialog = { "I've got the charcoal you were after." },
      rules = {
        {
          id = "talkToCook",
          when = {
            {
              any = {
                { box = { 2974, 9906, 2990, 9917, 0 } },
                { box = { 2974, 9866, 2990, 9877, 0 } },
              },
            },
          },
        },
        { id = "goDownToKitchen", when = {} },
      },
      text = "Give the Goblin Cook some charcoal.",
      trackerValue = 10,
    },
    {
      id = "goTalkCook3",
      dialog = { "I need your help..." },
      rules = {
        {
          id = "talkToCookAfterChar",
          when = {
            {
              any = {
                { box = { 2974, 9906, 2990, 9917, 0 } },
                { box = { 2974, 9866, 2990, 9877, 0 } },
              },
            },
          },
        },
        { id = "goDownToKitchen", when = {} },
      },
      text = "Talk to the Goblin Cook again.",
      trackerValue = 15,
    },
    {
      rules = {
        {
          ["goto"] = "goTalkCook4",
          when = {
            {
              all = {
                { has = 7512 },
                { has = 7514 },
                { has = 7513 },
              },
            },
          },
        },
        {
          id = "spiceBait",
          when = {
            {
              all = {
                { has = 7512 },
                { has = 7514 },
              },
            },
          },
        },
        {
          id = "dyeOrange",
          when = {
            {
              all = {
                { has = 7512 },
                { has = 2112 },
              },
            },
          },
        },
        {
          id = "sliceOrange",
          when = {
            { has = 7512 },
          },
        },
        { id = "useWaterOnBread", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "useSlopOnGoblin",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoomAgain", when = {} },
      },
      trackerValue = 35,
    },
  },
  spec = "1.0",
}
