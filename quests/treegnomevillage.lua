return {
  id = "tree_gnome_village",
  title = "Tree Gnome Village",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TREEQUEST" },
  itemsRequired = {
    { id = 1511, name = "Logs", quantity = 6 },
    { id = -1, name = "Combat gear (magic is best)", quantity = -1 },
  },
  recommended = {
    items = {
      { name = "Food", quantity = -1 },
    },
  },
  enemies = {
    { name = "Khazard Warlord (level 112)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "11450 Attack XP", "1 x Gnome amulet", "Use of the Spirit Tree transportation method." },
  },
  sections = {
    { steps = { "topStep" }, name = "Getting started" },
    {
      requirements = {
        { id = 1511, name = "Logs", quantity = 6 },
      },
      steps = {
        "talkToCommanderMontai",
        "bringWoodToCommanderMontai",
        "talkToCommanderMontaiAgain",
        "firstTracker",
        "secondTracker",
        "thirdTracker",
        "fireBalistaConditional",
      },
      name = "The three trackers",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear (magic is best)", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      steps = { "cRetrieveOrb", "returnFirstOrb", "talkToTheWarlord", "fightTheWarlord", "cReturnOrbs" },
      name = "Retrieving the orbs",
    },
  },
  shared = {
    fireBalistaConditional = {
      rules = {
        {
          dialog = { "0001" },
          highlights = {
            { coords = { 2509, 3211, 0 }, kind = "object", name = "CATABOW" },
          },
          text = "",
          when = {
            { eq = 0, varbit = "BALLISTA" },
          },
        },
        {
          dialog = { "0002" },
          highlights = {
            { coords = { 2509, 3211, 0 }, kind = "object", name = "CATABOW" },
          },
          text = "",
          when = {
            { eq = 1, varbit = "BALLISTA" },
          },
        },
        {
          dialog = { "0003" },
          highlights = {
            { coords = { 2509, 3211, 0 }, kind = "object", name = "CATABOW" },
          },
          text = "",
          when = {
            { eq = 2, varbit = "BALLISTA" },
          },
        },
        {
          dialog = { "0004" },
          highlights = {
            { coords = { 2509, 3211, 0 }, kind = "object", name = "CATABOW" },
          },
          text = "",
          when = {
            { eq = 3, varbit = "BALLISTA" },
          },
        },
        {
          highlights = {
            { coords = { 2509, 3211, 0 }, kind = "object", name = "CATABOW" },
          },
          text = "",
          when = {},
        },
      },
      text = "Fire the ballista at the tower.",
    },
  },
  stepDefs = {
    bringWoodToCommanderMontai = {
      id = "bringWoodToCommanderMontai",
      highlights = {
        { coords = { 2523, 3208, 0 }, kind = "npc", name = "COMMANDER_MONTAI" },
      },
      requires = {
        { id = 1511, name = "Logs", quantity = 6 },
      },
      text = "Speak with Commander Montai again to give him the wood.",
    },
    cRetrieveOrb = {
      id = "cRetrieveOrb",
      rules = {
        {
          highlights = {
            { coords = { 2506, 3259, 1 }, kind = "object", name = "CHESTCLOSED_KHAZARD" },
            { kind = "object", name = "CHESTOPEN_KHAZARD" },
          },
          text = "Retrieve the first orb from chest.",
          when = {
            { box = { 2500, 3251, 2506, 3259, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2503, 3252, 0 }, kind = "object", name = "LADDER" },
          },
          text = "Climb the ladder",
          when = {},
        },
      },
      text = "Enter the tower by the Crumbled wall and climb the ladder to retrieve the first orb from chest.",
    },
    cReturnOrbs = {
      id = "cReturnOrbs",
      rules = {
        {
          requires = {
            { id = 588, name = "Orbs of protection" },
          },
          text = "Pick up the nearby Orbs of Protection.",
          when = {
            { npc = 588 },
          },
        },
        {
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2514, 3158, 2542, 3175, 0 } },
                { gte = 1, varbit = "BOLREN_GOT_ORBS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          requires = {
            { id = 588, name = "Orbs of protection" },
          },
          text = "",
          when = {
            { box = { 2514, 3158, 2542, 3175, 0 } },
          },
        },
        {
          dialog = { "Yes please." },
          highlights = {
            { coords = { 2505, 3191, 0 }, kind = "npc", name = "ELKOY" },
          },
          requires = {
            { id = 588, name = "Orbs of protection" },
          },
          text = "Talk to Elkoy outside the maze to travel to the centre.",
          when = {},
        },
      },
      text = "Return the Orbs of protection to King Bolren in the centre of the Tree Gnome Maze.",
    },
    fightTheWarlord = {
      id = "fightTheWarlord",
      highlights = {
        { coords = { 2456, 3301, 0 }, kind = "npc", name = "KHAZARD_WARLORD" },
      },
      text = "Defeat the Khazard warlord and retrieve orbs.",
    },
    firstTracker = {
      id = "firstTracker",
      highlights = {
        { coords = { 2501, 3261, 0 }, kind = "npc", name = "TRACKER1" },
      },
      text = "Talk to the first tracker gnome to the north-west of the battlefield for the height coordinate.",
    },
    returnFirstOrb = {
      id = "returnFirstOrb",
      rules = {
        {
          dialog = { "I will find the warlord and bring back the orbs." },
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          requires = {
            { id = 587, name = "Orb of protection" },
          },
          text = "",
          when = {
            { box = { 2514, 3158, 2542, 3175, 0 } },
          },
        },
        {
          dialog = { "Yes please." },
          highlights = {
            { coords = { 2505, 3191, 0 }, kind = "npc", name = "ELKOY" },
          },
          requires = {
            { id = 587, name = "Orb of protection" },
          },
          text = "Talk to Elkoy outside the maze to travel to the centre.",
          when = {},
        },
      },
      text = "Return the Orb of protection to King Bolren in the centre of the Tree Gnome Maze.",
    },
    secondTracker = {
      id = "secondTracker",
      highlights = {
        { coords = { 2524, 3257, 0 }, kind = "npc", name = "TRACKER2" },
      },
      text = "Talk to the second tracker gnome inside the jail for the y coordinate.",
    },
    talkToCommanderMontai = {
      id = "talkToCommanderMontai",
      dialog = { "Ok, I'll gather some wood." },
      highlights = {
        { coords = { 2523, 3208, 0 }, kind = "npc", name = "COMMANDER_MONTAI" },
      },
      text = "Speak with Commander Montai, north-east of the maze entrance.",
    },
    talkToCommanderMontaiAgain = {
      id = "talkToCommanderMontaiAgain",
      dialog = { "I'll try my best." },
      highlights = {
        { coords = { 2523, 3208, 0 }, kind = "npc", name = "COMMANDER_MONTAI" },
      },
      text = "Speak with Commander Montai.",
    },
    talkToTheWarlord = {
      id = "talkToTheWarlord",
      highlights = {
        { coords = { 2456, 3301, 0 }, kind = "npc", name = "KHAZARD_WARLORD" },
      },
      text = "Talk to the Khazard warlord, south west of West Ardougne, ready to fight him.",
    },
    thirdTracker = {
      id = "thirdTracker",
      highlights = {
        { coords = { 2497, 3234, 0 }, kind = "npc", name = "TRACKER3" },
      },
      text = "Talk to the third tracker gnome to the south-west of the jail.",
    },
    topStep = {
      id = "topStep",
      rules = {
        {
          dialog = { "Can I help at all?", "I would be glad to help.", "Yes." },
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          text = "",
          when = {
            { box = { 2514, 3158, 2542, 3175, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "tile" },
          },
          text = "Follow the marked path to walk through the maze.",
          when = {},
        },
      },
      text = "Speak to King Bolren in the centre of the Tree Gnome Maze.",
    },
  },
  steps = {
    {
      id = "topStep",
      rules = {
        {
          dialog = { "Can I help at all?", "I would be glad to help.", "Yes." },
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          text = "",
          when = {
            { box = { 2514, 3158, 2542, 3175, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "tile" },
          },
          text = "Follow the marked path to walk through the maze.",
          when = {},
        },
      },
      text = "Speak to King Bolren in the centre of the Tree Gnome Maze.",
      trackerValue = 0,
    },
    { id = "talkToCommanderMontai", trackerValue = 1 },
    { id = "bringWoodToCommanderMontai", trackerValue = 2 },
    { id = "talkToCommanderMontaiAgain", trackerValue = 3 },
    {
      rules = {
        {
          id = "firstTracker",
          when = {
            { eq = 0, varbit = "GNOMETRACKER_H" },
          },
        },
        {
          id = "secondTracker",
          when = {
            { eq = 0, varbit = "GNOMETRACKER_Y" },
          },
        },
        {
          id = "thirdTracker",
          when = {
            { eq = 0, varbit = "GNOMETRACKER_X" },
          },
        },
        { ["goto"] = "fireBalistaConditional", when = {} },
      },
      trackerValue = 4,
    },
    {
      id = "cRetrieveOrb",
      rules = {
        {
          highlights = {
            { coords = { 2506, 3259, 1 }, kind = "object", name = "CHESTCLOSED_KHAZARD" },
            { kind = "object", name = "CHESTOPEN_KHAZARD" },
          },
          text = "Retrieve the first orb from chest.",
          when = {
            { box = { 2500, 3251, 2506, 3259, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2503, 3252, 0 }, kind = "object", name = "LADDER" },
          },
          text = "Climb the ladder",
          when = {},
        },
      },
      text = "Enter the tower by the Crumbled wall and climb the ladder to retrieve the first orb from chest.",
      trackerValue = 5,
    },
    {
      id = "returnFirstOrb",
      rules = {
        {
          dialog = { "I will find the warlord and bring back the orbs." },
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          requires = {
            { id = 587, name = "Orb of protection" },
          },
          text = "",
          when = {
            { box = { 2514, 3158, 2542, 3175, 0 } },
          },
        },
        {
          dialog = { "Yes please." },
          highlights = {
            { coords = { 2505, 3191, 0 }, kind = "npc", name = "ELKOY" },
          },
          requires = {
            { id = 587, name = "Orb of protection" },
          },
          text = "Talk to Elkoy outside the maze to travel to the centre.",
          when = {},
        },
      },
      text = "Return the Orb of protection to King Bolren in the centre of the Tree Gnome Maze.",
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "fightTheWarlord",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToTheWarlord", when = {} },
      },
      trackerValue = 7,
    },
    {
      id = "cReturnOrbs",
      rules = {
        {
          requires = {
            { id = 588, name = "Orbs of protection" },
          },
          text = "Pick up the nearby Orbs of Protection.",
          when = {
            { npc = 588 },
          },
        },
        {
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2514, 3158, 2542, 3175, 0 } },
                { gte = 1, varbit = "BOLREN_GOT_ORBS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2541, 3170, 0 }, kind = "npc", name = "KING_BOLREN" },
          },
          requires = {
            { id = 588, name = "Orbs of protection" },
          },
          text = "",
          when = {
            { box = { 2514, 3158, 2542, 3175, 0 } },
          },
        },
        {
          dialog = { "Yes please." },
          highlights = {
            { coords = { 2505, 3191, 0 }, kind = "npc", name = "ELKOY" },
          },
          requires = {
            { id = 588, name = "Orbs of protection" },
          },
          text = "Talk to Elkoy outside the maze to travel to the centre.",
          when = {},
        },
      },
      text = "Return the Orbs of protection to King Bolren in the centre of the Tree Gnome Maze.",
      trackerValue = 8,
    },
  },
  spec = "1.0",
}
