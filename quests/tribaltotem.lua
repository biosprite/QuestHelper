return {
  id = "tribal_totem",
  title = "Tribal Totem",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TOTEMQUEST" },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1775 Thieving XP", "5 x Swordfish" },
  },
  sections = {
    {
      steps = {
        "topStep",
        "investigateCrate",
        "useLabel",
        "talkToEmployee",
        "talkToCromperty",
        "enterPassword",
        "solvePassword",
        "climbStairs",
        "searchChest",
        "talkToKangaiMauAgain",
      },
      name = "Retrieving the totem",
    },
  },
  stepDefs = {
    climbStairs = {
      id = "climbStairs",
      highlights = {
        { coords = { 2632, 3323, 0 }, kind = "object", name = "TOTEMTRAPSTAIRS" },
      },
      text = "FIRST Right-click 'Investigate' the stairs to disable a trap, then climb the stairs.",
    },
    enterPassword = {
      id = "enterPassword",
      highlights = {
        { coords = { 2634, 3323, 0 }, kind = "object", name = "COMBODOOR" },
      },
      text = "Try and open the door to the west. The password is 'KURT', (K=10 right, U=6 left, R=9 left, T=7 left)",
    },
    investigateCrate = {
      id = "investigateCrate",
      highlights = {
        { coords = { 2650, 3273, 0 }, kind = "object", name = "HORNCRATE" },
      },
      text = "Travel to the GPDT depot in Ardougne and investigate the most northeastern crate for a label.",
    },
    searchChest = {
      id = "searchChest",
      highlights = {
        { coords = { 2638, 3324, 1 }, kind = "object", name = "TOTEMSHUTCHEST" },
        { kind = "object", name = "TOTEMOPENCHEST" },
      },
      text = "Open the chest on the top floor and search it for the totem.",
    },
    solvePassword = { id = "solvePassword", text = "Click the arrows to move the slots to the solution 'KURT'." },
    talkToCromperty = {
      id = "talkToCromperty",
      dialog = { "Chat.", "So what have you invented?", "Can I be teleported please?", "Yes, that sounds good. Teleport me!" },
      highlights = {
        { coords = { 2683, 3326, 0 }, kind = "tile" },
      },
      text = "Talk to Wizard Cromperty in north east Ardougne.",
    },
    talkToEmployee = {
      id = "talkToEmployee",
      dialog = { "So, when are you going to deliver this crate?" },
      highlights = {
        { coords = { 2647, 3272, 0 }, kind = "npc", name = "RPDT_EMPLOYEE" },
      },
      text = "Talk to a nearby GPDT employee.",
    },
    talkToKangaiMauAgain = {
      id = "talkToKangaiMauAgain",
      highlights = {
        { coords = { 2794, 3182, 0 }, kind = "npc", name = "KANGAI_MAU" },
      },
      requires = {
        { name = "Totem" },
      },
      text = "Return to Kangai Mau in Brimhaven.",
    },
    topStep = {
      id = "topStep",
      dialog = { "I'm in search of adventure!", "Ok, I will get it back.", "Yes." },
      highlights = {
        { coords = { 2794, 3182, 0 }, kind = "npc", name = "KANGAI_MAU" },
      },
      text = "Talk to Kangai Mau in the Brimhaven food store.",
    },
    useLabel = {
      id = "useLabel",
      highlights = {
        { coords = { 2650, 3271, 0 }, kind = "object", name = "TELEPORTCRATE" },
        { id = 1858, kind = "item" },
      },
      requires = {
        { id = 1858, name = "Address label" },
      },
      text = "Use the label on the highlighted crate.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "useLabel",
          when = {
            { has = 1858 },
          },
        },
        { id = "investigateCrate", when = {} },
      },
      trackerValue = 1,
    },
    { id = "talkToEmployee", trackerValue = 2 },
    { id = "talkToCromperty", trackerValue = 3 },
    {
      rules = {
        {
          id = "talkToKangaiMauAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "solvePassword",
          when = {
            {
              all = {
                { widget = { "combination lock door" } },
                { box = { 2634, 3322, 2636, 3324, 0 } },
              },
            },
          },
        },
        {
          id = "climbStairs",
          when = {
            { box = { 2629, 3321, 2633, 3325, 0 } },
          },
        },
        {
          id = "searchChest",
          when = {
            { box = { 2630, 3318, 2639, 3323, 1 } },
          },
        },
        {
          id = "enterPassword",
          when = {
            { box = { 2637, 3320, 2639, 3325, 0 } },
          },
        },
        {
          id = "enterPassword",
          when = {
            { box = { 2634, 3322, 2636, 3324, 0 } },
          },
        },
        { id = "talkToCromperty", when = {} },
      },
      trackerValue = 4,
    },
  },
  spec = "1.0",
}
