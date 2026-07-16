return {
  id = "druidic_ritual",
  title = "Druidic Ritual",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DRUIDQUEST" },
  itemsRequired = {
    { id = "RAW_RAT_MEAT", name = "Raw rat meat" },
    { id = "RAW_BEAR_MEAT", name = "Raw bear meat" },
    { id = "RAW_BEEF", name = "Raw beef" },
    { id = "RAW_CHICKEN", name = "Raw chicken" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "4 Quest Points", "250 Herblore XP", "Access to the Herblore Skill" },
  },
  sections = {
    {
      requirements = {
        { id = "RAW_RAT_MEAT", name = "Raw rat meat" },
        { id = "RAW_BEAR_MEAT", name = "Raw bear meat" },
        { id = "RAW_BEEF", name = "Raw beef" },
        { id = "RAW_CHICKEN", name = "Raw chicken" },
      },
      steps = {
        "talkToKaqemeex",
        "talkToSanfew",
        "enterDungeon",
        "enterCauldronRoom",
        "enchantMeats",
        "talkToSanfewWithMeat",
        "talkToKaqemeexToFinish",
      },
      name = "Helping the druids",
    },
  },
  stepDefs = {
    climbDownToEnterDungeon = {
      id = "climbDownToEnterDungeon",
      highlights = {
        { coords = { 2898, 3428, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      requires = {
        { id = "RAW_RAT_MEAT", name = "Raw rat meat" },
        { id = "RAW_BEAR_MEAT", name = "Raw bear meat" },
        { id = "RAW_BEEF", name = "Raw beef" },
        { id = "RAW_CHICKEN", name = "Raw chicken" },
      },
      text = "Enter Taverley Dungeon south of Taverley.",
    },
    enchantMeats = {
      id = "enchantMeats",
      highlights = {
        { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_RAT_MEAT", kind = "item" },
          },
          requires = {
            { id = "RAW_RAT_MEAT", name = "Raw rat meat" },
          },
          text = "Use the rat meat on the cauldron in Taverley dungeon.",
        },
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_CHICKEN", kind = "item" },
          },
          requires = {
            { id = "RAW_CHICKEN", name = "Raw chicken" },
          },
          text = "Use the chicken meat on the cauldron in Taverley dungeon.",
        },
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_BEEF", kind = "item" },
          },
          requires = {
            { id = "RAW_BEEF", name = "Raw beef" },
          },
          text = "Use the beef meat on the cauldron in Taverley dungeon.",
        },
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_BEAR_MEAT", kind = "item" },
          },
          requires = {
            { id = "RAW_BEAR_MEAT", name = "Raw bear meat" },
          },
          text = "Use the bear meat on the cauldron in Taverley dungeon.",
        },
      },
      text = "Use the four meats on the cauldron in Taverley dungeon.",
    },
    enterCauldronRoom = {
      id = "enterCauldronRoom",
      highlights = {
        { coords = { 2889, 9830, 0 }, kind = "object", name = "CAULDRONDOOR_L" },
        { kind = "object", name = "CAULDRONDOOR" },
      },
      requires = {
        { id = "RAW_RAT_MEAT", name = "Raw rat meat" },
        { id = "RAW_BEAR_MEAT", name = "Raw bear meat" },
        { id = "RAW_BEEF", name = "Raw beef" },
        { id = "RAW_CHICKEN", name = "Raw chicken" },
      },
      text = "Spam-click the Prison door to enter the room with the cauldron in Taverley dungeon. Spam-clicking lets you skip the fight with the suits of armour standing nearby.",
    },
    enterDungeon = {
      id = "enterDungeon",
      dialog = { "Ok, I'll do that then." },
      highlights = {
        { coords = { 2884, 3397, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      requires = {
        { id = "RAW_RAT_MEAT", name = "Raw rat meat" },
        { id = "RAW_BEAR_MEAT", name = "Raw bear meat" },
        { id = "RAW_BEEF", name = "Raw beef" },
        { id = "RAW_CHICKEN", name = "Raw chicken" },
      },
      substeps = {
        { id = "climbDownToEnterDungeon" },
      },
      text = "Enter Taverley Dungeon south of Taverley.",
    },
    goUpToSanfew = {
      id = "goUpToSanfew",
      highlights = {
        { coords = { 2915, 3438, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Talk to Sanfew upstairs in the Taverley herblore store.",
    },
    goUpToSanfewWithMeat = {
      id = "goUpToSanfewWithMeat",
      highlights = {
        { coords = { 2915, 3438, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      requires = {
        { id = "ENCHANTED_RAT_MEAT", name = "Enchanted rat" },
        { id = "ENCHANTED_BEAR_MEAT", name = "Enchanted bear" },
        { id = "ENCHANTED_BEEF", name = "Enchanted beef" },
        { id = "ENCHANTED_CHICKEN", name = "Enchanted chicken" },
      },
      text = "Bring the living water, wyrmwood, and stone scales to Sanfew to finish the quest.",
    },
    talkToKaqemeex = {
      id = "talkToKaqemeex",
      dialog = { "I'm in search of a quest.", "Yes." },
      highlights = {
        { coords = { 2925, 3486, 0 }, kind = "npc", name = "KAQEMEEX" },
      },
      text = "Talk to Kaqemeex in the Druids' Circle in Taverley.",
    },
    talkToKaqemeexToFinish = {
      id = "talkToKaqemeexToFinish",
      highlights = {
        { coords = { 2925, 3486, 0 }, kind = "npc", name = "KAQEMEEX" },
      },
      text = "Return to Kaqemeex in the Druids' Circle to finish the quest.",
    },
    talkToSanfew = {
      id = "talkToSanfew",
      dialog = { "I've been sent to help purify the Varrock stone circle." },
      highlights = {
        { coords = { 2915, 3438, 1 }, kind = "npc", name = "SANFEW" },
      },
      substeps = {
        { id = "goUpToSanfew" },
      },
      text = "Talk to Sanfew upstairs in the Taverley herblore store.",
    },
    talkToSanfewWithMeat = {
      id = "talkToSanfewWithMeat",
      highlights = {
        { coords = { 2915, 3438, 1 }, kind = "npc", name = "SANFEW" },
      },
      requires = {
        { id = "ENCHANTED_RAT_MEAT", name = "Enchanted rat" },
        { id = "ENCHANTED_BEAR_MEAT", name = "Enchanted bear" },
        { id = "ENCHANTED_BEEF", name = "Enchanted beef" },
        { id = "ENCHANTED_CHICKEN", name = "Enchanted chicken" },
      },
      substeps = {
        { id = "goUpToSanfewWithMeat" },
      },
      text = "Bring the living water, wyrmwood, and stone scales to Sanfew to finish the quest.",
    },
  },
  steps = {
    { id = "talkToKaqemeex", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToSanfew",
          when = {
            { box = { 2893, 3423, 2903, 3433, 1 } },
          },
        },
        { id = "goUpToSanfew", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "talkToSanfewWithMeat",
          when = {
            {
              all = {
                { box = { 2893, 3423, 2903, 3433, 1 } },
                { has = "ENCHANTED_RAT_MEAT" },
                { has = "ENCHANTED_BEAR_MEAT" },
                { has = "ENCHANTED_BEEF" },
                { has = "ENCHANTED_CHICKEN" },
              },
            },
          },
        },
        {
          id = "goUpToSanfewWithMeat",
          when = {
            {
              all = {
                { has = "ENCHANTED_RAT_MEAT" },
                { has = "ENCHANTED_BEAR_MEAT" },
                { has = "ENCHANTED_BEEF" },
                { has = "ENCHANTED_CHICKEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_CHICKEN", kind = "item" },
          },
          requires = {
            { id = "RAW_CHICKEN", name = "Raw chicken" },
          },
          text = "Use the chicken meat on the cauldron in Taverley dungeon.",
          when = {
            {
              all = {
                { box = { 2889, 9825, 2898, 9839, 0 } },
                { has = "ENCHANTED_RAT_MEAT" },
                { has = "ENCHANTED_BEAR_MEAT" },
                { has = "ENCHANTED_BEEF" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_BEEF", kind = "item" },
          },
          requires = {
            { id = "RAW_BEEF", name = "Raw beef" },
          },
          text = "Use the beef meat on the cauldron in Taverley dungeon.",
          when = {
            {
              all = {
                { box = { 2889, 9825, 2898, 9839, 0 } },
                { has = "ENCHANTED_RAT_MEAT" },
                { has = "ENCHANTED_BEAR_MEAT" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_BEAR_MEAT", kind = "item" },
          },
          requires = {
            { id = "RAW_BEAR_MEAT", name = "Raw bear meat" },
          },
          text = "Use the bear meat on the cauldron in Taverley dungeon.",
          when = {
            {
              all = {
                { box = { 2889, 9825, 2898, 9839, 0 } },
                { has = "ENCHANTED_RAT_MEAT" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2893, 9831, 0 }, kind = "object", name = "CAULDRON_OF_THUNDER" },
            { id = "RAW_RAT_MEAT", kind = "item" },
          },
          requires = {
            { id = "RAW_RAT_MEAT", name = "Raw rat meat" },
          },
          text = "Use the rat meat on the cauldron in Taverley dungeon.",
          when = {
            { box = { 2889, 9825, 2898, 9839, 0 } },
          },
        },
        {
          id = "enterCauldronRoom",
          when = {
            { box = { 2816, 9668, 2973, 9855, 0 } },
          },
        },
        {
          id = "climbDownToEnterDungeon",
          when = {
            { box = { 2893, 3423, 2903, 3433, 1 } },
          },
        },
        { id = "enterDungeon", when = {} },
      },
      trackerValue = 2,
    },
    { id = "talkToKaqemeexToFinish", trackerValue = 3 },
  },
  spec = "1.0",
}
