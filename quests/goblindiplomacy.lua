return {
  id = "goblin_diplomacy",
  title = "Goblin Diplomacy",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "GOBLINQUEST" },
  itemsRequired = {
    { id = "BLUEDYE", name = "Blue dye" },
    { id = "ORANGEDYE", name = "Orange dye" },
    { id = "GOBLIN_ARMOUR", name = "Goblin mail", quantity = 3 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "5 Quest Points", "200 Crafting XP", "1 x A Gold Bar" },
  },
  sections = {
    {
      requirements = {
        { id = "BLUEDYE", name = "Blue dye" },
        { id = "ORANGEDYE", name = "Orange dye" },
        { id = "GOBLIN_ARMOUR", name = "Goblin mail", quantity = 3 },
      },
      steps = { "goUpLadder", "getCrate2", "getCrate3", "dyeBlue", "dyeOrange" },
      name = "Prepare goblin mail",
    },
    {
      steps = { "talkToGeneral1", "talkToGeneral2", "talkToGeneral3" },
      name = "Present the armours",
    },
  },
  shared = {
    lootArmour = {
      rules = {
        {
          highlights = {
            { coords = { 2957, 3511, 2 }, kind = "object", name = "GOBLIN_LADDER_TOP" },
          },
          text = "Go back down the ladder.",
          when = {
            {
              all = {
                { box = { 2952, 3495, 2959, 3498, 2 } },
                { eq = 1, varbit = "GOBDIP_CRATE3_SEARCHED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2959, 3514, 0 }, kind = "object", name = "GOBLIN_OUTPOST_LARGE_CRATE_ARMOUR1" },
          },
          text = "Search the crate north of the General's hut in Goblin Village.",
          when = {
            {
              all = {
                { eq = 1, varbit = "GOBDIP_CRATE3_SEARCHED" },
                { eq = 1, varbit = "GOBDIP_CRATE2_SEARCHED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2951, 3508, 0 }, kind = "object", name = "GOBLIN_OUTPOST_LARGE_CRATE_ARMOUR2" },
          },
          text = "Search the crate in the west of Goblin Village for Goblin Mail.",
          when = {
            { eq = 1, varbit = "GOBDIP_CRATE3_SEARCHED" },
          },
        },
        {
          id = "searchUpLadder",
          when = {
            { box = { 2952, 3495, 2959, 3498, 2 } },
          },
        },
        { id = "goUpLadder", when = {} },
      },
    },
    prepareBlueArmour = {
      rules = {
        {
          id = "dyeBlue",
          when = {
            {
              any = {
                { has = "GOBLIN_ARMOUR", quantity = 2 },
                {
                  all = {
                    { eq = 1, varbit = "GOBDIP_CRATE3_SEARCHED" },
                    { eq = 1, varbit = "GOBDIP_CRATE2_SEARCHED" },
                    { eq = 1, varbit = "GOBDIP_CRATE1_SEARCHED" },
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "lootArmour", when = {} },
      },
    },
    prepareForQuest = {
      rules = {
        {
          id = "dyeOrange",
          when = {
            {
              all = {
                { has = "GOBLIN_ARMOUR" },
                { has = "GOBLIN_ARMOUR_DARKBLUE" },
              },
            },
          },
        },
        {
          id = "dyeBlue",
          when = {
            {
              any = {
                { has = "GOBLIN_ARMOUR", quantity = 3 },
                {
                  all = {
                    { eq = 1, varbit = "GOBDIP_CRATE3_SEARCHED" },
                    { eq = 1, varbit = "GOBDIP_CRATE2_SEARCHED" },
                    { eq = 1, varbit = "GOBDIP_CRATE1_SEARCHED" },
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "lootArmour", when = {} },
      },
    },
  },
  stepDefs = {
    dyeBlue = {
      id = "dyeBlue",
      requires = {
        { id = "BLUEDYE", name = "Blue dye" },
        { id = "GOBLIN_ARMOUR", name = "Goblin mail" },
      },
      text = "Use the blue dye on one of the goblin mail.",
    },
    dyeOrange = {
      id = "dyeOrange",
      requires = {
        { id = "ORANGEDYE", name = "Orange dye" },
        { id = "GOBLIN_ARMOUR", name = "Goblin mail" },
      },
      text = "Use the orange dye on one of the goblin mail.",
    },
    getCrate2 = {
      id = "getCrate2",
      substeps = {
        {
          highlights = {
            { coords = { 2957, 3511, 2 }, kind = "object", name = "GOBLIN_LADDER_TOP" },
          },
          text = "Go back down the ladder.",
        },
        {
          highlights = {
            { coords = { 2951, 3508, 0 }, kind = "object", name = "GOBLIN_OUTPOST_LARGE_CRATE_ARMOUR2" },
          },
          text = "Search the crate in the west of Goblin Village for Goblin Mail.",
        },
      },
      text = "The second goblin mail can be found in the west hut in a crate.",
    },
    getCrate3 = {
      id = "getCrate3",
      substeps = {
        {
          highlights = {
            { coords = { 2959, 3514, 0 }, kind = "object", name = "GOBLIN_OUTPOST_LARGE_CRATE_ARMOUR1" },
          },
          text = "Search the crate north of the General's hut in Goblin Village.",
        },
      },
      text = "The last goblin mail is north of the generals' hut in a crate.",
    },
    goUpLadder = {
      id = "goUpLadder",
      highlights = {
        { coords = { 2957, 3511, 0 }, kind = "object", name = "GOBLIN_LADDER_BOTTOM" },
      },
      substeps = {
        { id = "searchUpLadder" },
      },
      text = "You need three goblin mails, which you can find around the Goblin Village. The first is up the ladder in a crate in the south of the village.",
    },
    searchUpLadder = {
      id = "searchUpLadder",
      highlights = {
        { coords = { 2957, 3511, 2 }, kind = "object", name = "GOBLIN_OUTPOST_LARGE_CRATE_ARMOUR3" },
      },
      text = "Search the crate up the ladder.",
    },
    talkToGeneral1 = {
      id = "talkToGeneral1",
      dialog = {
        "Do you want me to pick an armour colour for you?",
        "What about a different colour?",
        "Yes.",
        "So how is life for the goblins?",
        "Yes, Wartface looks fat",
        "I have some orange armour here.",
      },
      highlights = {
        { coords = { 2958, 3512, 0 }, kind = "npc", name = "GENERAL_BENTNOZE_RED" },
      },
      requires = {
        { id = "GOBLIN_ARMOUR_ORANGE", name = "Orange goblin mail" },
      },
      text = "Talk to one of the Goblin Generals in Goblin Village.",
    },
    talkToGeneral2 = {
      id = "talkToGeneral2",
      dialog = { "So how is life for the goblins?", "I have some blue armour here." },
      highlights = {
        { coords = { 2958, 3512, 0 }, kind = "npc", name = "GENERAL_BENTNOZE_RED" },
      },
      requires = {
        { id = "GOBLIN_ARMOUR_DARKBLUE", name = "Blue goblin mail" },
      },
      text = "Talk to one of the Goblin Generals in Goblin Village again.",
    },
    talkToGeneral3 = {
      id = "talkToGeneral3",
      dialog = { "So how is life for the goblins?", "Yes, Wartface looks fat", "I have some brown armour here." },
      highlights = {
        { coords = { 2958, 3512, 0 }, kind = "npc", name = "GENERAL_BENTNOZE_RED" },
      },
      requires = {
        { id = "GOBLIN_ARMOUR", name = "Goblin mail" },
      },
      text = "Talk to one of the Goblin Generals in Goblin Village once more.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToGeneral1",
          when = {
            {
              all = {
                { has = "GOBLIN_ARMOUR" },
                { has = "GOBLIN_ARMOUR_DARKBLUE" },
                { has = "GOBLIN_ARMOUR_ORANGE" },
              },
            },
          },
        },
        { ["goto"] = "prepareForQuest", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToGeneral1",
          when = {
            {
              all = {
                { has = "GOBLIN_ARMOUR" },
                { has = "GOBLIN_ARMOUR_DARKBLUE" },
                { has = "GOBLIN_ARMOUR_ORANGE" },
              },
            },
          },
        },
        { ["goto"] = "prepareForQuest", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToGeneral2",
          when = {
            { has = "GOBLIN_ARMOUR_DARKBLUE" },
          },
        },
        { ["goto"] = "prepareBlueArmour", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToGeneral3",
          when = {
            {
              any = {
                { has = "GOBLIN_ARMOUR" },
                {
                  all = {
                    { eq = 1, varbit = "GOBDIP_CRATE3_SEARCHED" },
                    { eq = 1, varbit = "GOBDIP_CRATE2_SEARCHED" },
                    { eq = 1, varbit = "GOBDIP_CRATE1_SEARCHED" },
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "lootArmour", when = {} },
      },
      trackerValue = 5,
    },
  },
  spec = "1.0",
}
