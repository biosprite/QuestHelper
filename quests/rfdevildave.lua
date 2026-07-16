return {
  id = "r_f_d_evil_dave",
  title = "R F D Evil Dave",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HUNDRED_DAVE" },
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Gertrudes Cat" },
      { title = "Shadow Of The Storm" },
    },
  },
  itemsRequired = {
    { name = "(FollowerItemRequirement — unsupported)" },
    { id = 2003, name = "Many stews", quantity = -1 },
  },
  recommended = {
    items = {
      { name = "Teleport to Edgeville" },
      { name = "Teleport to Lumbridge" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "7000 Cooking XP",
      "Ability to catch Hell Rats",
      "Ability to make spicy stews",
      "Ability to own a hell-cat",
      "Increased access to the Culinaromancer's Chest",
    },
  },
  sections = {
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
        { id = 2003, name = "Many stews", quantity = -1 },
      },
      steps = {},
      name = "Saving Evil Dave",
    },
  },
  stepDefs = {
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect Evil Dave in the Lumbridge Banquet room.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      requires = {
        { id = 7479, name = "Spicy stew" },
      },
      text = "Go use the stew on Evil Dave in the Lumbridge Banquet room.",
    },
  },
  steps = {
    {
      rules = {
        {
          highlights = {
            { coords = { 1865, 5323, 0 }, kind = "object", name = "HUNDRED_DAVE_BASE" },
          },
          substeps = {
            { id = "enterDiningRoom" },
          },
          text = "Inspect Evil Dave.",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoom", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          dialog = { "What did you eat at the secret council meeting?", "You've got to tell me because the magic requires it!" },
          highlights = {
            { coords = { 3080, 9889, 0 }, kind = "npc", name = "HUNDRED_EVIL_DAVE" },
          },
          text = "Talk to Evil Dave.",
          when = {
            { box = { 3068, 9874, 3086, 9904, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3077, 3493, 0 }, kind = "object", name = "_100_DAVE_CELLER_TRAPDOOR_CLOSED" },
            { kind = "object", name = "_100_DAVE_CELLER_TRAPDOOR_OPEN" },
          },
          text = "Enter Doris's basement in Edgeville.",
          when = {},
        },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 3076, 9893, 0 }, kind = "object", name = "_100_DAVE_CELLER_STAIRS" },
          },
          text = "Go up to Doris.",
          when = {
            { box = { 3068, 9874, 3086, 9904, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3079, 3494, 0 }, kind = "npc", name = "HUNDRED_DAVE_MUM" },
          },
          text = "Talk to Doris.",
          when = {},
        },
      },
      trackerValue = 2,
    },
    {
      text = "Have your cat catch Hell-Rats for spices, and add them to your stew. You need a random 1-3 of each spice (red/orange/yellow/brown). Add 1 of a spice, use the stew on Evil Dave to test; if wrong try 2 then 3. Repeat until you know each quantity, then use the perfect stew on Evil Dave.",
      trackerValue = 3,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 1865, 5323, 0 }, kind = "object", name = "HUNDRED_DAVE_BASE" },
            { id = 7479, kind = "item" },
          },
          requires = {
            { id = 7479, name = "Spicy stew" },
          },
          substeps = {
            { id = "enterDiningRoomAgain" },
          },
          text = "Use the stew on Evil Dave.",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoomAgain", when = {} },
      },
      trackerValue = 4,
    },
  },
  spec = "1.0",
}
