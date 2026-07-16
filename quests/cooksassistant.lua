return {
  id = "cook_s_assistant",
  title = "Cook's Assistant (OLD)",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "COOKQUEST" },
  itemsRequired = {
    { id = "EGG", name = "Egg" },
    { id = "POT_FLOUR", name = "Pot of flour" },
    { id = "BUCKET_MILK", name = "Bucket of milk" },
  },
  recommended = {
    items = {
      { id = "COINS", name = "Coins", quantity = 3 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "300 Cooking XP", "Permission to use the Cook's range." },
  },
  sections = {
    {
      requirements = {
        { id = "COINS", name = "Coins", quantity = 3 },
      },
      steps = { "getBucket", "getPot" },
      name = "Starting off",
    },
    { steps = { "getEgg" }, name = "Getting the Egg" },
    {
      requirements = {
        { id = "POT_EMPTY", name = "Pot" },
      },
      steps = {
        "getWheat",
        "climbLadderOne",
        "fillHopper",
        "operateControls",
        "climbLadderThree",
        "collectFlour",
      },
      name = "Getting the Flour",
    },
    {
      requirements = {
        { id = "BUCKET_EMPTY", name = "Bucket" },
      },
      steps = { "milkCow" },
      name = "Getting the Milk",
    },
    {
      requirements = {
        { id = "EGG", name = "Egg" },
        { id = "POT_FLOUR", name = "Pot of flour" },
        { id = "BUCKET_MILK", name = "Bucket of milk" },
      },
      steps = { "finishQuest" },
      name = "Finishing up",
    },
  },
  shared = {
    flow_table000002459AB017D0 = {
      rules = {
        {
          id = "climbLadderThree",
          when = {
            {
              all = {
                { has = "POT_EMPTY" },
                { eq = 1, varbit = "MILL_FLOUR" },
                { box = { 3162, 3302, 3171, 3311, 2 } },
              },
            },
          },
        },
        {
          id = "climbLadderTwoDown",
          when = {
            {
              all = {
                { has = "POT_EMPTY" },
                { eq = 1, varbit = "MILL_FLOUR" },
                { box = { 3162, 3302, 3171, 3311, 1 } },
              },
            },
          },
        },
        {
          id = "collectFlour",
          when = {
            {
              all = {
                { has = "POT_EMPTY" },
                { eq = 1, varbit = "MILL_FLOUR" },
              },
            },
          },
        },
        {
          id = "fillHopper",
          when = {
            {
              all = {
                { has = "POT_EMPTY" },
                { has = "GRAIN" },
                { box = { 3162, 3302, 3171, 3311, 2 } },
              },
            },
          },
        },
        {
          id = "operateControls",
          when = {
            {
              all = {
                { has = "POT_EMPTY" },
                { box = { 3162, 3302, 3171, 3311, 2 } },
              },
            },
          },
        },
        {
          id = "climbLadderTwoUp",
          when = {
            {
              all = {
                { has = "POT_EMPTY" },
                { has = "GRAIN" },
                { box = { 3162, 3302, 3171, 3311, 1 } },
              },
            },
          },
        },
        {
          id = "climbLadderOne",
          when = {
            {
              all = {
                { has = "POT_EMPTY" },
                { has = "GRAIN" },
              },
            },
          },
        },
        {
          id = "getWheat",
          when = {
            { has = "POT_EMPTY" },
          },
        },
        { id = "getPot", when = {} },
      },
    },
  },
  stepDefs = {
    climbLadderOne = {
      id = "climbLadderOne",
      highlights = {
        { coords = { 3164, 3307, 0 }, kind = "object", name = "QIP_COOK_LADDER" },
      },
      requires = {
        { id = "POT_EMPTY", name = "Pot" },
        { id = "GRAIN", name = "Grain" },
      },
      substeps = {
        { id = "climbLadderTwoUp" },
      },
      text = "Climb up the ladder in the Mill to the top floor.",
    },
    climbLadderThree = {
      id = "climbLadderThree",
      highlights = {
        { coords = { 3164, 3307, 2 }, kind = "object", name = "QIP_COOK_LADDER_TOP" },
      },
      requires = {
        { id = "POT_EMPTY", name = "Pot" },
      },
      substeps = {
        { id = "climbLadderTwoDown" },
      },
      text = "Climb down the ladder to the ground floor.",
    },
    climbLadderTwoDown = {
      id = "climbLadderTwoDown",
      dialog = { "Climb Down." },
      highlights = {
        { coords = { 3164, 3307, 1 }, kind = "object", name = "QIP_COOK_LADDER_MIDDLE" },
      },
      requires = {
        { id = "POT_EMPTY", name = "Pot" },
      },
      text = "Climb down the ladder to the ground floor.",
    },
    climbLadderTwoUp = {
      id = "climbLadderTwoUp",
      dialog = { "Climb Up." },
      highlights = {
        { coords = { 3164, 3307, 1 }, kind = "object", name = "QIP_COOK_LADDER_MIDDLE" },
      },
      requires = {
        { id = "POT_EMPTY", name = "Pot" },
        { id = "GRAIN", name = "Grain" },
      },
      text = "Climb up the ladder to the top floor.",
    },
    collectFlour = {
      id = "collectFlour",
      highlights = {
        { coords = { 3166, 3306, 0 }, kind = "object", name = "MILLBASE_FLOUR" },
        { id = "POT_EMPTY", kind = "item" },
      },
      requires = {
        { id = "POT_EMPTY", name = "Pot" },
      },
      text = "Collect the flour in the bin.",
    },
    fillHopper = {
      id = "fillHopper",
      highlights = {
        { coords = { 3166, 3307, 2 }, kind = "object", name = "HOPPER1" },
        { id = "GRAIN", kind = "item" },
      },
      requires = {
        { id = "POT_EMPTY", name = "Pot" },
        { id = "GRAIN", name = "Grain" },
      },
      text = "Fill the hopper with your grain.",
    },
    finishQuest = {
      id = "finishQuest",
      dialog = { "What's wrong?", "Can I help?", "Yes." },
      highlights = {
        { coords = { 3206, 3214, 0 }, kind = "npc", name = "COOK" },
      },
      requires = {
        { id = "EGG", name = "Egg" },
        { id = "BUCKET_MILK", name = "Bucket of milk" },
        { id = "POT_FLOUR", name = "Pot of flour" },
      },
      text = "Give the Cook in Lumbridge Castle's kitchen the required items to finish the quest.",
    },
    getBucket = {
      id = "getBucket",
      highlights = {
        { coords = { 3212, 3246, 0 }, kind = "npc", name = "GENERALSHOPKEEPER1" },
        { kind = "npc", name = "GENERALASSISTANT1" },
      },
      requires = {
        { id = "COINS", name = "Coins", quantity = 2 },
      },
      text = "Purchase a bucket from the Lumbridge General Store.",
    },
    getEgg = {
      id = "getEgg",
      highlights = {
        { coords = { 3177, 3296, 0 }, kind = "tile" },
      },
      requires = {
        { id = "EGG", name = "Egg" },
      },
      text = "Grab an egg from the farm north of Lumbridge.",
    },
    getPot = {
      id = "getPot",
      highlights = {
        { coords = { 3212, 3246, 0 }, kind = "npc", name = "GENERALSHOPKEEPER1" },
        { kind = "npc", name = "GENERALASSISTANT1" },
      },
      requires = {
        { id = "COINS", name = "Coins" },
      },
      text = "Purchase a pot from the Lumbridge General Store.",
    },
    getWheat = {
      id = "getWheat",
      highlights = {
        { coords = { 3161, 3292, 0 }, kind = "object", name = "FAI_VARROCK_WHEAT_CORNER" },
      },
      text = "Pick some wheat north of Lumbridge.",
    },
    milkCow = {
      id = "milkCow",
      highlights = {
        { coords = { 3172, 3317, 0 }, kind = "object", name = "FAT_COW" },
      },
      requires = {
        { id = "BUCKET_EMPTY", name = "Bucket" },
      },
      text = "Milk the dairy cow north of Lumbridge.",
    },
    operateControls = {
      id = "operateControls",
      highlights = {
        { coords = { 3166, 3305, 2 }, kind = "object", name = "HOPPERLEVERS1" },
      },
      requires = {
        { id = "POT_EMPTY", name = "Pot" },
      },
      text = "Operate the hopper controls.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            { dialog = "You've brought me everything I need! I am saved!" },
          },
        },
        {
          id = "getBucket",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "BUCKET_MILK" },
                  { has = "BUCKET_EMPTY" },
                  { dialog = "Here's a bucket of milk." },
                },
              },
            },
          },
        },
        {
          id = "getPot",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "POT_FLOUR" },
                  { has = "POT_EMPTY" },
                  { dialog = "Here's a pot of flour." },
                },
              },
            },
          },
        },
        {
          id = "getEgg",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "EGG" },
                  { dialog = "Here's a fresh egg." },
                },
              },
            },
          },
        },
        {
          ["goto"] = "flow_table000002459AB017D0",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "POT_FLOUR" },
                  { dialog = "Here's a pot of flour." },
                },
              },
            },
          },
        },
        {
          id = "milkCow",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "BUCKET_MILK" },
                  { dialog = "Here's a bucket of milk." },
                },
              },
            },
          },
        },
        { id = "finishQuest", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            { dialog = "You've brought me everything I need! I am saved!" },
          },
        },
        {
          id = "getBucket",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "BUCKET_MILK" },
                  { has = "BUCKET_EMPTY" },
                  { dialog = "Here's a bucket of milk." },
                },
              },
            },
          },
        },
        {
          id = "getPot",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "POT_FLOUR" },
                  { has = "POT_EMPTY" },
                  { dialog = "Here's a pot of flour." },
                },
              },
            },
          },
        },
        {
          id = "getEgg",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "EGG" },
                  { dialog = "Here's a fresh egg." },
                },
              },
            },
          },
        },
        {
          ["goto"] = "flow_table000002459AB017D0",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "POT_FLOUR" },
                  { dialog = "Here's a pot of flour." },
                },
              },
            },
          },
        },
        {
          id = "milkCow",
          when = {
            {
              ["not"] = {
                any = {
                  { has = "BUCKET_MILK" },
                  { dialog = "Here's a bucket of milk." },
                },
              },
            },
          },
        },
        { id = "finishQuest", when = {} },
      },
      trackerValue = 1,
    },
  },
  spec = "1.0",
}
