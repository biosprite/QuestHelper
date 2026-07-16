return {
  id = "the_hand_in_the_sand",
  title = "The Hand In The Sand",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HANDSAND" },
  requirements = {
    skills = {
      { level = 17, skill = "Thieving" },
      { level = 49, skill = "Crafting" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1000 Thieving XP",
      "9000 Crafting XP",
      "Daily sand from Bert in Yanille.",
      "Access to the Wizards Guild rune store.",
    },
  },
  sections = {
    { steps = { "talkToBert" }, name = "Starting off" },
    {
      requirements = {
        { id = 1917, name = "Beer or 2 gp" },
      },
      steps = { "giveCaptainABeer", "ringBell", "talkToBertAboutRota", "searchSandysDesk", "pickpocketSandy" },
      name = "Investigating",
    },
    {
      requirements = {
        { id = 229, name = "Vial", quantity = 2 },
        { id = 4542, name = "Lantern lens" },
        { id = 1951, name = "Redberries" },
        { id = 239, name = "White berries" },
      },
      steps = {
        "talkToBertAboutScroll",
        "ringBellAgain",
        "talkToRarveAgain",
        "talkToBetty",
        "addRedberries",
        "addWhiteberries",
        "useDyeOnLanternLens",
        "talkToBettyAgain",
        "useLensOnCounter",
        "talkToBettyOnceMore",
      },
      name = "Making a truth serum",
    },
    {
      requirements = {
        { id = 6952, name = "Truth serum" },
        { id = 6950, name = "Magical orb" },
      },
      steps = { "talkToSandyWithPotion", "useSerumOnCoffee", "activateMagicalOrb", "interrogateSandy" },
      name = "Uncover the truth",
    },
    {
      requirements = {
        { id = 557, name = "Earth runes", quantity = 5 },
        { id = 1783, name = "Bucket of sand" },
      },
      recommended = {
        { name = "Teleport to Port Sarim" },
      },
      steps = { "ringBellAfterInterrogation", "ringBellWithItems", "talkToMazion", "ringBellEnd" },
      name = "Finishing off",
    },
  },
  stepDefs = {
    activateMagicalOrb = {
      id = "activateMagicalOrb",
      highlights = {
        { coords = { 2789, 3175, 0 }, kind = "tile" },
      },
      requires = {
        { id = 6950, name = "Magical orb" },
      },
      text = "Activate the magical orb next to Sandy.",
    },
    addRedberries = {
      id = "addRedberries",
      requires = {
        { id = 6953, name = "Bottled water" },
        { id = 1951, name = "Redberries" },
      },
      text = "Use redberries on the bottled water.",
    },
    addWhiteberries = {
      id = "addWhiteberries",
      requires = {
        { id = 1763, name = "Red dye" },
        { id = 239, name = "White berries" },
      },
      text = "Use whiteberries on the red bottled water",
    },
    giveCaptainABeer = {
      id = "giveCaptainABeer",
      highlights = {
        { coords = { 2552, 3080, 0 }, kind = "npc", name = "HANDSAND_GUARD_CAPTAIN" },
      },
      requires = {
        { id = 1917, name = "Beer" },
      },
      text = "Give the Guard Captain in the pub south of Bert a beer. You can buy one for 2gp from the pub.",
    },
    interrogateSandy = {
      id = "interrogateSandy",
      dialog = {
        "Why is Bert's rota different from the original?",
        "Why doesn't Bert remember the change in his hours?",
        "What happened to the wizard?",
      },
      highlights = {
        { coords = { 2790, 3175, 0 }, kind = "npc", name = "HANDSAND_SANDY0" },
      },
      requires = {
        { id = 6950, name = "Magical orb" },
      },
      text = "Ask Sandy all questions available with the Magical orb (a) in your inventory.",
    },
    pickpocketSandy = {
      id = "pickpocketSandy",
      highlights = {
        { coords = { 2790, 3175, 0 }, kind = "npc", name = "HANDSAND_SANDY0" },
      },
      text = "Pickpocket Sandy for some sand.",
    },
    ringBell = {
      id = "ringBell",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you." },
      highlights = {
        { coords = { 2598, 3085, 0 }, kind = "object", name = "ZOGRE_OUTDOOR_BELL" },
      },
      requires = {
        { id = 6946, name = "Beer soaked hand" },
      },
      text = "Ring the bell outside the Wizards' Guild in Yanille. Talk to Zavistic Rarve when he appears.",
    },
    ringBellAfterInterrogation = {
      id = "ringBellAfterInterrogation",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you." },
      highlights = {
        { coords = { 2598, 3085, 0 }, kind = "object", name = "ZOGRE_OUTDOOR_BELL" },
      },
      requires = {
        { id = 6950, name = "Magical orb" },
        { id = 557, name = "Earth runes", quantity = 5 },
        { id = 1783, name = "Bucket of sand" },
      },
      text = "Return to the Wizards' Guild in Yanille and ring the bell outside. Talk to Zavistic Rarve when he appears.",
    },
    ringBellAgain = {
      id = "ringBellAgain",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you." },
      highlights = {
        { coords = { 2598, 3085, 0 }, kind = "object", name = "ZOGRE_OUTDOOR_BELL" },
      },
      requires = {
        { id = 1505, name = "A magic scroll" },
      },
      text = "Ring the bell outside the Wizards' Guild in Yanille. Talk to Zavistic Rarve when he appears.",
    },
    ringBellEnd = {
      id = "ringBellEnd",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you." },
      highlights = {
        { coords = { 2598, 3085, 0 }, kind = "object", name = "ZOGRE_OUTDOOR_BELL" },
      },
      requires = {
        { id = 6957, name = "Wizard's head" },
      },
      text = "Return to the Wizards' Guild in Yanille and ring the bell outside. Talk to Zavistic Rarve when he appears to finish the quest.",
    },
    ringBellWithItems = {
      id = "ringBellWithItems",
      dialog = { "I have a rather sandy problem that I'd like to palm off on you." },
      highlights = {
        { coords = { 2598, 3085, 0 }, kind = "object", name = "ZOGRE_OUTDOOR_BELL" },
      },
      requires = {
        { id = 557, name = "Earth runes", quantity = 5 },
        { id = 1783, name = "Bucket of sand" },
      },
      text = "Give Zavistic Rarve 5 earth runes and a bucket of sand.",
    },
    searchSandysDesk = {
      id = "searchSandysDesk",
      highlights = {
        { coords = { 2789, 3174, 0 }, kind = "object", name = "HANDSAND_DESK" },
      },
      text = "Travel to Brimhaven, then enter Sandy's building south of the restaurant. Search Sandy's desk for Sandy's rota.",
    },
    standInDoorway = {
      id = "standInDoorway",
      highlights = {
        { coords = { 3016, 3259, 0 }, kind = "tile" },
      },
      text = "Stand in Betty's doorway and use the rose-tinted lens on the counter.",
    },
    talkToBert = {
      id = "talkToBert",
      dialog = { "Eww a hand, in the sand! Why haven't you told the authorities?", "Sure, I'll give you a hand.", "Yes." },
      highlights = {
        { coords = { 2551, 3099, 0 }, kind = "npc", name = "HANDSAND_BERT_1OP" },
      },
      text = "Talk to Bert in west Yanille.",
    },
    talkToBertAboutRota = {
      id = "talkToBertAboutRota",
      highlights = {
        { coords = { 2551, 3099, 0 }, kind = "npc", name = "HANDSAND_BERT_1OP" },
      },
      text = "Return to Bert in west Yanille.",
    },
    talkToBertAboutScroll = {
      id = "talkToBertAboutScroll",
      highlights = {
        { coords = { 2551, 3099, 0 }, kind = "npc", name = "HANDSAND_BERT_1OP" },
      },
      requires = {
        { id = 6947, name = "Bert's rota" },
        { id = 6948, name = "Sandy's rota" },
      },
      text = "Return to Bert in west Yanille with the rota and sand.",
    },
    talkToBetty = {
      id = "talkToBetty",
      dialog = { "Talk to Betty about the Hand in the Sand." },
      highlights = {
        { coords = { 3014, 3258, 0 }, kind = "npc", name = "BETTY" },
      },
      requires = {
        { id = 229, name = "Vial" },
      },
      text = "Travel to Port Sarim, and talk to Betty in the magic shop.",
    },
    talkToBettyAgain = {
      id = "talkToBettyAgain",
      dialog = { "Talk to Betty about the Hand in the Sand." },
      highlights = {
        { coords = { 3014, 3258, 0 }, kind = "npc", name = "BETTY" },
      },
      text = "Talk to Betty with the pink lens.",
    },
    talkToBettyOnceMore = {
      id = "talkToBettyOnceMore",
      dialog = { "Talk to Betty about the Hand in the Sand." },
      highlights = {
        { coords = { 3014, 3258, 0 }, kind = "npc", name = "BETTY" },
      },
      requires = {
        { id = 6952, name = "Truth serum" },
        { id = 6958, name = "Sand" },
      },
      text = "Talk to Betty again.",
    },
    talkToMazion = {
      id = "talkToMazion",
      highlights = {
        { coords = { 2815, 3340, 0 }, kind = "npc", name = "HANDSAND_NAZIOM" },
      },
      text = "Travel to Entrana (bank all combat gear), and talk to Mazion at the sand pit.",
    },
    talkToRarveAgain = {
      id = "talkToRarveAgain",
      dialog = { "Can you help me more?", "Yes, that would be great!", "I have a rather sandy problem that I'd like to palm off on you." },
      highlights = {
        { coords = { 2598, 3085, 0 }, kind = "object", name = "ZOGRE_OUTDOOR_BELL" },
      },
      requires = {
        { id = 229, name = "Vial" },
      },
      text = "Talk to Zavistic Rarve again to get teleported to Port Sarim.",
    },
    talkToSandyWithPotion = {
      id = "talkToSandyWithPotion",
      highlights = {
        { coords = { 2790, 3175, 0 }, kind = "npc", name = "HANDSAND_SANDY0" },
      },
      requires = {
        { id = 6952, name = "Truth serum" },
      },
      text = "Talk to Sandy in Brimhaven again with the truth serum. Select distractions until one works.",
    },
    useDyeOnLanternLens = {
      id = "useDyeOnLanternLens",
      requires = {
        { id = 6955, name = "Pink dye" },
        { id = 4542, name = "Lantern lens" },
      },
      text = "Use the pink dye on a lantern lens.",
    },
    useLensOnCounter = {
      id = "useLensOnCounter",
      highlights = {
        { coords = { 3013, 3258, 0 }, kind = "object", name = "HANDSAND_COUNTER_MULTILOC" },
        { id = 6956, kind = "item" },
      },
      requires = {
        { id = 6956, name = "Rose-tinted lens" },
      },
      substeps = {
        { id = "standInDoorway" },
      },
      text = "Stand in Betty's doorway and use the rose-tinted lens on the counter.",
    },
    useSerumOnCoffee = {
      id = "useSerumOnCoffee",
      highlights = {
        { coords = { 2789, 3176, 0 }, kind = "object", name = "HANDSAND_COFFEE_MULTILOC" },
        { id = 6952, kind = "item" },
      },
      requires = {
        { id = 6952, name = "Truth serum" },
      },
      text = "Use the truth serum on Sandy's coffee mug.",
    },
  },
  steps = {
    { id = "talkToBert", trackerValue = 0 },
    { id = "giveCaptainABeer", trackerValue = 10 },
    { id = "ringBell", trackerValue = 20 },
    { id = "talkToBertAboutRota", trackerValue = 30 },
    { id = "searchSandysDesk", trackerValue = 40 },
    {
      rules = {
        {
          id = "talkToBertAboutScroll",
          when = {
            { has = 6958 },
          },
        },
        { id = "pickpocketSandy", when = {} },
      },
      trackerValue = 50,
    },
    { id = "ringBellAgain", trackerValue = 60 },
    {
      rules = {
        {
          id = "talkToBettyOnceMore",
          when = {
            { eq = 5, varbit = "HANDSAND_SERUM" },
          },
        },
        {
          id = "useLensOnCounter",
          when = {
            {
              all = {
                { has = 6956 },
                { eq = 1, varbit = "HANDSAND_COUNTER_MULTI" },
                { box = { 3016, 3259, 3016, 3259, 0 } },
              },
            },
          },
        },
        {
          id = "standInDoorway",
          when = {
            {
              all = {
                { has = 6956 },
                { eq = 1, varbit = "HANDSAND_COUNTER_MULTI" },
              },
            },
          },
        },
        {
          id = "talkToBettyAgain",
          when = {
            { has = 6956 },
          },
        },
        {
          id = "useDyeOnLanternLens",
          when = {
            { has = 6955 },
          },
        },
        {
          id = "addWhiteberries",
          when = {
            { has = 1763 },
          },
        },
        {
          id = "addRedberries",
          when = {
            { eq = 1, varbit = "HANDSAND_SERUM" },
          },
        },
        {
          id = "talkToRarveAgain",
          when = {
            {
              all = {
                { box = { 2528, 3063, 2628, 3122, 0 } },
                { eq = 0, varbit = "HANDSAND_TELE" },
              },
            },
          },
        },
        { id = "talkToBetty", when = {} },
      },
      trackerValue = 70,
    },
    { id = "talkToSandyWithPotion", trackerValue = 80 },
    { id = "useSerumOnCoffee", trackerValue = 90 },
    { id = "activateMagicalOrb", trackerValue = 100 },
    { id = "interrogateSandy", trackerValue = 110 },
    { id = "ringBellAfterInterrogation", trackerValue = 120 },
    { id = "ringBellWithItems", trackerValue = 130 },
    { id = "talkToMazion", trackerValue = 140 },
    { id = "ringBellEnd", trackerValue = 150 },
  },
  spec = "1.0",
}
