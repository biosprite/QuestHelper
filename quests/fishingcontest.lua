return {
  id = "fishing_contest",
  title = "Fishing Contest",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "FISHINGCOMPO" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 5 },
    { id = 25, name = "Red Vine Worm" },
    { id = 1550, name = "Garlic" },
    { id = 952, name = "Spade" },
    { id = 307, name = "Fishing Rod" },
  },
  recommended = {
    items = {
      { id = 11126, name = "Combat Bracelet" },
      { id = 14763, name = "Camelot Teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "2437 Fishing XP",
      "Access to the underground White Wolf Mountain passage",
      "Ability to catch minnows in The Fishing Guild.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 307, name = "Fishing Rod" },
        { id = 1550, name = "Garlic" },
        { id = 995, name = "Coins", quantity = 5 },
        { name = "Red Vine Worm" },
        { id = 952, name = "Spade" },
      },
      steps = {},
      name = "Fishing Contest",
    },
  },
  shared = {
    getWorms = {
      rules = {
        {
          dialog = { "Be careful of the Guard Dogs (level 44). They are aggressive!" },
          highlights = {
            { coords = { 2662, 3500, 0 }, kind = "object", name = "MCGRUBORLOOSERAILING" },
          },
          requires = {
            { id = 952, name = "Spade" },
          },
          text = "Enter McGrubor's Woods via the northern entrance.",
          when = {
            {
              all = {
                {
                  ["not"] = { UNSUPPORTED = true },
                },
                {
                  ["not"] = { box = { 2626, 3491, 2634, 3500, 0 } },
                },
                {
                  ["not"] = {
                    all = {
                      { box = { 2662, 3500, 2662, 3500, 0 } },
                    },
                    once = true,
                  },
                },
              },
            },
          },
        },
        {
          id = "goToRedVine",
          when = {
            {
              all = {
                { box = { 2662, 3500, 2662, 3500, 0 } },
              },
              once = true,
            },
          },
        },
        { id = "goToRedVine", when = {} },
      },
      text = "Gather 1 Red Vine Worm in McGrubor's Woods.",
    },
    goToHemensterStep = {
      dialog = { "Ranging Guild" },
      rules = {
        {
          highlights = {
            { coords = { 2714, 3478, 0 }, kind = "object", name = "KR_SEERS_TABLE2" },
          },
          info = { "If it is not there it spawns about every 30 seconds." },
          text = "Pick the garlic up on the table in Seers' Village.",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "FISHINGCOMPO_STRANGER" },
                },
                {
                  ["not"] = { has = 1550 },
                },
              },
            },
          },
        },
        {
          ["goto"] = "getWorms",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          id = "goToHemenster",
          when = {
            { has = 307 },
          },
        },
        {
          dialog = { "Can I buy one of your fishing rods?", "Very fair, I'll buy that rod!" },
          highlights = {
            { coords = { 2649, 3451, 0 }, kind = "npc", name = "GRANDPA_JACK" },
          },
          requires = {
            { id = 995, name = "Coins", quantity = 5 },
          },
          text = "Speak to Grandpa Jack to get a fishing rod.\nYou can leave McGrubor's Woods via the northern entrance.",
          when = {
            {
              all = {
                {
                  ["not"] = { UNSUPPORTED = true },
                },
                { UNSUPPORTED = true },
                {
                  ["not"] = { has = 307 },
                },
              },
            },
          },
        },
        {
          dialog = { "Ranging Guild", "Can I buy one of your fishing rods?", "Very fair, I'll buy that rod!" },
          highlights = {
            { kind = "npc", name = "GRANDPA_JACK" },
          },
          info = { "\nTeleport to Hemenster via the combat bracelet.\n\nSpeak to Grandpa Jack to buy a fishing rod." },
          requires = {
            { id = 995, name = "Coins", quantity = 5 },
          },
          text = "",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                {
                  ["not"] = { has = 307 },
                },
              },
            },
          },
        },
        {
          dialog = { "Can I buy one of your fishing rods?", "Very fair, I'll buy that rod!" },
          highlights = {
            { coords = { 2649, 3451, 0 }, kind = "npc", name = "GRANDPA_JACK" },
          },
          text = "Talk to Grandpa Jack to get a fishing rod.",
          when = {
            {
              all = {
                {
                  ["not"] = { has = 307 },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "goToHemenster", when = {} },
      },
      text = "Enter Hemenster with your fishing pass.",
    },
  },
  stepDefs = {
    goToHemenster = {
      id = "goToHemenster",
      highlights = {
        { coords = { 2642, 3441, 0 }, kind = "object", name = "FISHINGGATECLOSEDR" },
        { kind = "object", name = "FISHINGGATECLOSEDL" },
      },
      text = "Enter Hemenster with your fishing pass.",
    },
    goToRedVine = {
      id = "goToRedVine",
      highlights = {
        { coords = { 2631, 3496, 0 }, kind = "object", name = "RED_WORM_JUNCTION" },
        { kind = "object", name = "RED_WORM_CORNER" },
        { kind = "object", name = "RED_WORM_DIAG1" },
        { kind = "object", name = "RED_WORM_DIAG3" },
        { kind = "object", name = "RED_WORM_END_DIAG" },
        { kind = "object", name = "RED_WORM_VINE" },
        { kind = "object", name = "RED_WORM_DIAGFILLER" },
        { kind = "object", name = "RED_WORM_END" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Use your spade on the red vines to gather 1 Red Vine Worm.",
    },
  },
  steps = {
    {
      dialog = {
        "I was wondering what was down those stairs?",
        "Why not?",
        "If you were my friend I wouldn't mind it.",
        "Well, let's be friends!",
        "And how am I meant to do that?",
        "Yes.",
      },
      highlights = {
        { coords = { 2821, 3486, 0 }, kind = "npc", name = "TUNNEL_DWARF1" },
      },
      text = "Talk to Vestri just north of Catherby.",
      trackerValue = 0,
    },
    {
      rules = {
        {
          dialog = { "I'll enter the competition please." },
          highlights = {
            { coords = { 2641, 3437, 0 }, kind = "npc", name = "BONZO" },
          },
          requires = {
            { id = 995, name = "Coins", quantity = 5 },
          },
          text = "Speak to Bonzo to start the competition.",
          when = {
            {
              all = {
                {
                  ["not"] = {
                    all = {
                      {
                        ["not"] = { eq = 1, varbit = "FISHINGCOMPO_STRANGER" },
                      },
                      {
                        ["not"] = { has = 1550 },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
                { has = 307 },
                {
                  any = {
                    { box = { 2631, 3434, 2642, 3445, 0 } },
                    { box = { 2638, 3446, 2641, 3446, 0 } },
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "goToHemensterStep", when = {} },
      },
      trackerValue = 1,
    },
    {
      highlights = {
        { coords = { 2638, 3446, 0 }, kind = "object", name = "GARLICPIPE" },
        { id = 1550, kind = "item" },
      },
      requires = {
        { id = 1550, name = "Garlic" },
      },
      text = "Put garlic in the pipes.",
      trackerValue = 2,
    },
    {
      rules = {
        {
          dialog = { "I have this big fish. Is it enough to win?" },
          highlights = {
            { coords = { 2641, 3437, 0 }, kind = "npc", name = "BONZO" },
          },
          requires = {
            { name = "Raw Giant Carp" },
          },
          text = "Speak to Bonzo again after you have caught the winning fish.",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          highlights = {
            { coords = { 2637, 3444, 0 }, kind = "npc", name = "_0_41_53_SINISTERFISHSPOT" },
          },
          requires = {
            { id = 307, name = "Fishing Rod" },
            { name = "Red Vine Worm" },
          },
          text = "Catch the winning fish at the fishing spot near the pipes.",
          when = {},
        },
      },
      trackerValue = 3,
    },
    {
      highlights = {
        { coords = { 2821, 3486, 0 }, kind = "npc", name = "TUNNEL_DWARF1" },
      },
      requires = {
        { name = "Fishing Trophy" },
      },
      text = "Bring Vestri just north of Catherby the trophy.",
      trackerValue = 4,
    },
  },
  spec = "1.0",
}
