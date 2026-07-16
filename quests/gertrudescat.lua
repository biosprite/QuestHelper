return {
  id = "gertrudes_cat",
  title = "Gertrudes Cat",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "FLUFFS" },
  itemsRequired = {
    { id = 1927, name = "Bucket of milk" },
    { id = 995, name = "Coins", quantity = 100 },
    { id = 327, name = "Raw Sardine" },
  },
  recommended = {
    items = {
      { id = 14753, name = "Varrock teleports", quantity = 2 },
      { id = 19480, name = "Lumberyard teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1525 Cooking XP", "1 x A pet Kitten", "1 x Chocolate Cake", "1 x Stew", "Ability to raise kittens." },
  },
  sections = {
    {
      requirements = {
        { id = 327, name = "Raw Sardine" },
        { id = 995, name = "Coins", quantity = 100 },
      },
      steps = { "topStep", "pickupDoogle", "makeSeasonedSardine", "talkToChildren" },
      name = "Starting out",
    },
    {
      requirements = {
        { id = 1552, name = "Seasoned Sardine" },
        { id = 1927, name = "Bucket of milk" },
      },
      steps = { "cGiveMilkToCat", "cGiveSardineToCat", "searchNearbyCrates", "giveKittenToFluffy" },
      name = "The secret playground (Lumber Yard)",
    },
    { steps = { "finishQuest" }, name = "Finish the quest" },
  },
  stepDefs = {
    cGiveMilkToCat = {
      id = "cGiveMilkToCat",
      rules = {
        {
          highlights = {
            { coords = { 3308, 3511, 1 }, kind = "npc", name = "GERTRUDESCAT" },
            { id = 1927, kind = "item" },
          },
          requires = {
            { id = 1927, name = "Bucket of milk" },
          },
          text = "",
          when = {
            { box = { 3306, 3507, 3312, 3513, 12 } },
          },
        },
        {
          highlights = {
            { coords = { 3310, 3509, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
          },
          requires = {
            { id = 1927, name = "Bucket of milk" },
          },
          text = "Climb up the ladder in the Lumberyard.",
          when = {},
        },
      },
      text = "Use a bucket of milk on Gertrude's cat upstairs in the abandoned house near the west wall of Varrock.",
    },
    cGiveSardineToCat = {
      id = "cGiveSardineToCat",
      rules = {
        {
          highlights = {
            { coords = { 3308, 3511, 1 }, kind = "npc", name = "GERTRUDESCAT" },
            { id = 1552, kind = "item" },
          },
          requires = {
            { id = 1552, name = "Seasoned Sardine" },
          },
          text = "",
          when = {
            { box = { 3306, 3507, 3312, 3513, 12 } },
          },
        },
        {
          highlights = {
            { coords = { 3310, 3509, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
          },
          requires = {
            { id = 1552, name = "Seasoned Sardine" },
          },
          text = "Climb up the ladder in the Lumberyard.",
          when = {},
        },
      },
      text = "Use a seasoned sardine on Gertrude's cat upstairs in the abandoned house near the west wall of Varrock.",
    },
    climbDownLadderStep = {
      id = "climbDownLadderStep",
      highlights = {
        { coords = { 3310, 3509, 1 }, kind = "object", name = "FAI_VARROCK_LADDERTOP" },
      },
      text = "Climb down ladder in the Lumberyard.",
    },
    climbUpLadderStep = {
      id = "climbUpLadderStep",
      highlights = {
        { coords = { 3310, 3509, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
      },
      requires = {
        { name = "Fluffs' Kitten" },
      },
      text = "Climb up the ladder in the Lumberyard.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 3148, 3413, 0 }, kind = "tile" },
      },
      text = "Return to Gertrude west of Varrock to complete the quest.",
    },
    giveKittenToFluffy = {
      id = "giveKittenToFluffy",
      highlights = {
        { coords = { 3308, 3511, 1 }, kind = "npc", name = "GERTRUDESCAT" },
      },
      requires = {
        { name = "Fluffs' Kitten" },
      },
      substeps = {
        { id = "climbUpLadderStep" },
      },
      text = "Return the kitten to Gertrude's cat.",
    },
    makeSeasonedSardine = {
      id = "makeSeasonedSardine",
      requires = {
        { id = 1573, name = "Doogle Leaves" },
        { id = 327, name = "Raw Sardine" },
      },
      text = "Use your Doogle Leaves on the Sardine.",
    },
    pickupDoogle = {
      id = "pickupDoogle",
      requires = {
        { id = 1573, name = "Doogle Leaves" },
        { id = 327, name = "Raw Sardine" },
      },
      text = "Pickup some Doogle Leaves south of Gertrude's house.",
    },
    searchNearbyCrates = {
      id = "searchNearbyCrates",
      highlights = {
        { coords = { 3306, 3505, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1927, name = "Bucket of milk" },
      },
      substeps = {
        { id = "climbDownLadderStep" },
      },
      text = "Search different crates downstairs until you find the kitten.",
    },
    talkToChildren = {
      id = "talkToChildren",
      dialog = { "What will make you tell me?", "Okay then, I'll pay." },
      highlights = {
        { coords = { 3222, 3435, 0 }, kind = "npc", name = "SHILOP" },
        { kind = "npc", name = "WILOUGH" },
      },
      requires = {
        { id = 1552, name = "Seasoned Sardine" },
        { id = 995, name = "Coins", quantity = 100 },
      },
      text = "Talk to Shilop or Wilough in the Varrock Square.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3148, 3413, 0 }, kind = "tile" },
      },
      text = "Talk to Gertrude west of Varrock to start the quest.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "makeSeasonedSardine",
          when = {
            {
              all = {
                { has = 327 },
                { has = 1573 },
              },
            },
          },
        },
        {
          id = "talkToChildren",
          when = {
            { has = 1552 },
          },
        },
        { id = "pickupDoogle", when = {} },
      },
      trackerValue = 1,
    },
    {
      id = "cGiveMilkToCat",
      rules = {
        {
          highlights = {
            { coords = { 3308, 3511, 1 }, kind = "npc", name = "GERTRUDESCAT" },
            { id = 1927, kind = "item" },
          },
          requires = {
            { id = 1927, name = "Bucket of milk" },
          },
          text = "",
          when = {
            { box = { 3306, 3507, 3312, 3513, 12 } },
          },
        },
        {
          highlights = {
            { coords = { 3310, 3509, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
          },
          requires = {
            { id = 1927, name = "Bucket of milk" },
          },
          text = "Climb up the ladder in the Lumberyard.",
          when = {},
        },
      },
      text = "Use a bucket of milk on Gertrude's cat upstairs in the abandoned house near the west wall of Varrock.",
      trackerValue = 2,
    },
    {
      id = "cGiveSardineToCat",
      rules = {
        {
          highlights = {
            { coords = { 3308, 3511, 1 }, kind = "npc", name = "GERTRUDESCAT" },
            { id = 1552, kind = "item" },
          },
          requires = {
            { id = 1552, name = "Seasoned Sardine" },
          },
          text = "",
          when = {
            { box = { 3306, 3507, 3312, 3513, 12 } },
          },
        },
        {
          highlights = {
            { coords = { 3310, 3509, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
          },
          requires = {
            { id = 1552, name = "Seasoned Sardine" },
          },
          text = "Climb up the ladder in the Lumberyard.",
          when = {},
        },
      },
      text = "Use a seasoned sardine on Gertrude's cat upstairs in the abandoned house near the west wall of Varrock.",
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "giveKittenToFluffy",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3306, 3507, 3312, 3513, 12 } },
              },
            },
          },
        },
        {
          id = "climbUpLadderStep",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "climbDownLadderStep",
          when = {
            { box = { 3306, 3507, 3312, 3513, 12 } },
          },
        },
        { id = "searchNearbyCrates", when = {} },
      },
      trackerValue = 4,
    },
    { id = "finishQuest", trackerValue = 5 },
  },
  spec = "1.0",
}
