return {
  id = "vampyre_slayer",
  title = "Vampyre Slayer",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "VAMPIRE_QUEST" },
  itemsRequired = {
    { id = 2347, name = "Hammer" },
    { id = 1917, name = "A beer, or 2 coins to buy one" },
    { id = -1, name = "Combat gear + food to defeat Count Draynor", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 14753, name = "Teleport to Varrock" },
      { name = "Draynor manor teleport" },
      { id = 1550, name = "Garlic" },
    },
  },
  enemies = {
    { name = "Count Draynor (level 34)" },
  },
  rewards = { questPoints = 0, experience = {}, other = { "3 Quest Points", "4825 Attack XP" } },
  sections = {
    { steps = { "talkToMorgan" }, name = "Starting off" },
    { steps = { "cGetGarlic" }, name = "Get garlic" },
    {
      requirements = {
        { name = "A beer, or 2 coins to buy one" },
      },
      steps = { "talkToHarlow", "buyBeer", "talkToHarlowAgain" },
      name = "Get a stake",
    },
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 1549, name = "Stake" },
        { id = -1, name = "Combat gear + food to defeat Count Draynor", quantity = -1 },
      },
      recommended = {
        { id = 1550, name = "Garlic" },
      },
      steps = { "enterDraynorManor", "goDownToBasement", "openCoffin", "tellMorgan" },
      name = "Kill Count Draynor",
    },
  },
  shared = {
    cGetGarlic = {
      rules = {
        {
          highlights = {
            { coords = { 3096, 3270, 1 }, kind = "object", name = "GARLICCUPBOARDOPEN" },
            { kind = "object", name = "GARLICCUPBOARDSHUT" },
          },
          text = "Search the cupboard.",
          when = {
            { box = { 3096, 3266, 3102, 3270, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 3100, 3267, 0 }, kind = "object", name = "STAIRS" },
          },
          text = "Climb the stairs.",
          when = {},
        },
      },
      text = "Get garlic from the cupboard upstairs in Morgan's house.\n\nYou can tick off this section in the sidebar to skip the garlic acquisition.",
    },
    getStake = {
      rules = {
        {
          id = "talkToHarlowAgain",
          when = {
            {
              any = {
                { dialog = "You give a beer to Dr Harlow." },
                {
                  dialog = {
                    "Cheersh matey...",
                    "So tell me how to kill vampyres then.",
                    "Yesh, yesh vampyres, I was very good at killing em once",
                    "Well, you're going to need a stake",
                  },
                },
              },
            },
          },
        },
        {
          id = "buyBeer",
          when = {
            {
              ["not"] = { has = 1917 },
            },
          },
        },
        { id = "talkToHarlowAgain", when = {} },
      },
    },
  },
  stepDefs = {
    buyBeer = {
      id = "buyBeer",
      dialog = { "A glass of your finest ale please." },
      highlights = {
        { coords = { 3226, 3399, 0 }, kind = "npc", name = "BLUEMOON_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 2 },
      },
      text = "Buy a beer from the bartender in the Blue Moon Inn in Varrock.",
    },
    enterDraynorManor = {
      id = "enterDraynorManor",
      highlights = {
        { coords = { 3108, 3353, 0 }, kind = "object", name = "FAI_DRAYNOR_EXTERIOR_WALL_DOOR_CLOSED" },
        { kind = "object", name = "FAI_DRAYNOR_EXTERIOR_WALL_DOOR_MIRROR_CLOSED" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 1549, name = "Stake" },
        { id = -1, name = "Combat gear + food to defeat Count Draynor", quantity = -1 },
        { id = 1550, name = "Garlic" },
      },
      text = "Prepare to fight Count Draynor (level 28), and enter Draynor Manor.",
    },
    goDownToBasement = {
      id = "goDownToBasement",
      highlights = {
        { coords = { 3115, 3356, 0 }, kind = "object", name = "FAI_DRAYNOR_SPOOKY_STAIRS_DOWN" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 1549, name = "Stake" },
        { id = -1, name = "Combat gear + food to defeat Count Draynor", quantity = -1 },
        { id = 1550, name = "Garlic" },
      },
      text = "Enter Draynor Manor's basement.",
    },
    killDraynor = {
      id = "killDraynor",
      highlights = {
        { coords = { 3081, 9778, 0 }, kind = "npc", name = "VAMPIRE_SLAYER_QIP_COUNT" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 1549, name = "Stake" },
        { id = -1, name = "Combat gear + food to defeat Count Draynor", quantity = -1 },
        { id = 1550, name = "Garlic" },
      },
      text = "Kill Count Draynor.",
    },
    openCoffin = {
      id = "openCoffin",
      highlights = {
        { coords = { 3080, 9785, 0 }, kind = "object", name = "VAMPIRE_SLAYER_QIP_COFFIN_CLOSED_STAKE" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 1549, name = "Stake" },
        { id = -1, name = "Combat gear + food to defeat Count Draynor", quantity = -1 },
        { id = 1550, name = "Garlic" },
      },
      substeps = {
        { id = "killDraynor" },
      },
      text = "Open the coffin and kill Count Draynor.",
    },
    talkToHarlow = {
      id = "talkToHarlow",
      dialog = { "Are you Dr Harlow, the famous vampyre slayer?" },
      highlights = {
        { coords = { 3222, 3399, 0 }, kind = "npc", name = "DR_HARLOW" },
      },
      text = "Talk to Dr. Harlow in the Blue Moon Inn in Varrock.",
    },
    talkToHarlowAgain = {
      id = "talkToHarlowAgain",
      dialog = { "Yes. Here you go." },
      highlights = {
        { coords = { 3222, 3399, 0 }, kind = "npc", name = "DR_HARLOW" },
      },
      requires = {
        { id = 1917, name = "Beer" },
      },
      text = "Talk to Dr. Harlow again with a beer.",
    },
    talkToMorgan = {
      id = "talkToMorgan",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3098, 3268, 0 }, kind = "npc", name = "MORGAN" },
      },
      text = "Talk to Morgan in the north of Draynor Village.",
    },
    tellMorgan = {
      id = "tellMorgan",
      highlights = {
        { coords = { 3098, 3268, 0 }, kind = "npc", name = "MORGAN" },
      },
      text = "Return to Morgan in the north of Draynor Village to finish the quest.",
    },
  },
  steps = {
    { id = "talkToMorgan", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToHarlow",
          when = {
            { has = 1550 },
          },
        },
        { ["goto"] = "cGetGarlic", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "tellMorgan",
          when = {
            { gte = 1, varbit = "VAMPIRE_KILLED" },
          },
        },
        {
          id = "killDraynor",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "openCoffin",
          when = {
            { box = { 3074, 9767, 3081, 9779, 0 } },
          },
        },
        {
          id = "goDownToBasement",
          when = {
            { box = { 3097, 3354, 3119, 3373, 0 } },
          },
        },
        {
          id = "enterDraynorManor",
          when = {
            { has = 1549 },
          },
        },
        { ["goto"] = "getStake", when = {} },
      },
      trackerValue = 2,
    },
  },
  spec = "1.0",
}
