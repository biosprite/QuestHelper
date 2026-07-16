return {
  id = "jungle_potion",
  title = "Jungle Potion",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "JUNGLEPOTION" },
  requirements = {
    quests = {
      { title = "Druidic Ritual" },
    },
    skills = {
      { level = 3, skill = "Herblore" },
    },
  },
  recommended = {
    items = {
      { name = "Food", quantity = -1 },
      { id = 179, name = "Antipoison" },
      { name = "Teleport to Karamja (Glory/house teleport)" },
    },
  },
  enemies = {
    { name = "Survive against level 53 Jogres and level 46 Harpie Bug Swarms." },
  },
  rewards = { questPoints = 0, experience = {}, other = { "1 Quest Point", "775 Herblore XP" } },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
    { steps = { "getSnakeWeed", "cleanAndReturnSnakeWeed" }, name = "Snake Weed" },
    { steps = { "getArdrigal", "cleanAndReturnArdrigal" }, name = "Ardrigal" },
    { steps = { "getSitoFoil", "cleanAndReturnSitoFoil" }, name = "Sito Foil" },
    { steps = { "getVolenciaMoss", "cleanAndReturnVolenciaMoss" }, name = "Volencia Moss" },
    {
      steps = { "enterCave", "getRoguePurseHerb", "cleanAndReturnRoguesPurse", "finishQuest" },
      name = "Rogues Purse",
    },
  },
  stepDefs = {
    cleanAndReturnArdrigal = {
      id = "cleanAndReturnArdrigal",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { name = "Ardrigal" },
          },
          text = "",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { id = 1527, name = "Grimy Ardrigal" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Ardrigal to Trufitus.",
    },
    cleanAndReturnRoguesPurse = {
      id = "cleanAndReturnRoguesPurse",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { name = "Rogues Purse" },
          },
          text = "",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          highlights = {
            { coords = { 2830, 9522, 0 }, kind = "object", name = "JP_CAVEROCKSOUT" },
          },
          text = "Climb out of the cave.",
          when = {
            { box = { 2824, 9462, 2883, 9533, 0 } },
          },
        },
        {
          requires = {
            { name = "Grimy Rogues Purse" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Rogues Purse to Trufitus.",
    },
    cleanAndReturnSitoFoil = {
      id = "cleanAndReturnSitoFoil",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { id = 1530, name = "Sito Foil" },
          },
          text = "",
          when = {
            { has = 1530 },
          },
        },
        {
          requires = {
            { id = 1529, name = "Grimy Sito Foil" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Sito Foil to Trufitus.",
    },
    cleanAndReturnSnakeWeed = {
      id = "cleanAndReturnSnakeWeed",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { id = 1526, name = "Snake Weed" },
          },
          text = "",
          when = {
            { has = 1526 },
          },
        },
        {
          requires = {
            { id = 1525, name = "Grimy Snake Weed" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Snake Weed to Trufitus.",
    },
    cleanAndReturnVolenciaMoss = {
      id = "cleanAndReturnVolenciaMoss",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { id = 1532, name = "Volencia Moss" },
          },
          text = "",
          when = {
            { has = 1532 },
          },
        },
        {
          requires = {
            { id = 1531, name = "Grimy Volencia Moss" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Volencia Moss to Trufitus.",
    },
    enterCave = {
      id = "enterCave",
      dialog = { "Yes, I'll enter the cave." },
      highlights = {
        { coords = { 2825, 3119, 0 }, kind = "object", name = "POTHOLE_CAVE_ENTRANCE" },
      },
      text = "Enter the cave to the north by clicking on the rocks.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
      },
      text = "Talk to Trufitus to finish the quest.",
    },
    getArdrigal = {
      id = "getArdrigal",
      highlights = {
        { coords = { 2871, 3116, 0 }, kind = "object", name = "ARDRIGAL_PALM_FULL" },
      },
      info = { "If you want to do Legends' Quest grab one extra as you will need it later." },
      text = "Search the palm trees north east of Tai Bwo Wannai for an Ardrigal herb.",
    },
    getRoguePurseHerb = {
      id = "getRoguePurseHerb",
      highlights = {
        { kind = "object", name = "DI2_ROGUES_CAVE_WALL_PURSE_FULL" },
      },
      info = { "If you are planning on doing Zogre Flesh Eaters then take an extra." },
      text = "Get the Rogues Purse from the fungus covered wall in the underground dungeon.",
    },
    getSitoFoil = {
      id = "getSitoFoil",
      highlights = {
        { coords = { 2791, 3047, 0 }, kind = "object", name = "SITO_SOIL_FULL" },
      },
      text = "Search the scorched earth in the south of Tai Bwo Wannai for a Sito Foil herb.",
    },
    getSnakeWeed = {
      id = "getSnakeWeed",
      highlights = {
        { coords = { 2763, 3044, 0 }, kind = "object", name = "SNAKE_VINE_FULL" },
      },
      info = { "If you want to do Zogre Flesh Eaters or Legends' Quest grab one for each as you will need them later." },
      text = "Search a marshy jungle vine south of Tai Bwo Wannai for some snake weed.",
    },
    getVolenciaMoss = {
      id = "getVolenciaMoss",
      highlights = {
        { coords = { 2851, 3036, 0 }, kind = "object", name = "VOLENCIA_MOSS_ROCK_FULL" },
      },
      info = { "If you plan on doing Fairy Tale I then take an extra." },
      text = "Search the rock for a Volencia Moss herb at the mine south east of Tai Bwo Wannai.",
    },
    topStep = {
      id = "topStep",
      dialog = { "It's a nice village, where is everyone?", "Me? How can I help?", "It sounds like just the challenge for me.", "Yes." },
      highlights = {
        { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
      },
      text = "Talk to Trufitus in Tai Bwo Wannai on Karamja.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "getSnakeWeed", trackerValue = 1 },
    {
      id = "cleanAndReturnSnakeWeed",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { id = 1526, name = "Snake Weed" },
          },
          text = "",
          when = {
            { has = 1526 },
          },
        },
        {
          requires = {
            { id = 1525, name = "Grimy Snake Weed" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Snake Weed to Trufitus.",
      trackerValue = 2,
    },
    { id = "getArdrigal", trackerValue = 3 },
    {
      id = "cleanAndReturnArdrigal",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { name = "Ardrigal" },
          },
          text = "",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { id = 1527, name = "Grimy Ardrigal" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Ardrigal to Trufitus.",
      trackerValue = 4,
    },
    { id = "getSitoFoil", trackerValue = 5 },
    {
      id = "cleanAndReturnSitoFoil",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { id = 1530, name = "Sito Foil" },
          },
          text = "",
          when = {
            { has = 1530 },
          },
        },
        {
          requires = {
            { id = 1529, name = "Grimy Sito Foil" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Sito Foil to Trufitus.",
      trackerValue = 6,
    },
    { id = "getVolenciaMoss", trackerValue = 7 },
    {
      id = "cleanAndReturnVolenciaMoss",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { id = 1532, name = "Volencia Moss" },
          },
          text = "",
          when = {
            { has = 1532 },
          },
        },
        {
          requires = {
            { id = 1531, name = "Grimy Volencia Moss" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Volencia Moss to Trufitus.",
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "getRoguePurseHerb",
          when = {
            { box = { 2824, 9462, 2883, 9533, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 9,
    },
    {
      id = "cleanAndReturnRoguesPurse",
      rules = {
        {
          dialog = { "Of course!" },
          highlights = {
            { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
          },
          requires = {
            { name = "Rogues Purse" },
          },
          text = "",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          highlights = {
            { coords = { 2830, 9522, 0 }, kind = "object", name = "JP_CAVEROCKSOUT" },
          },
          text = "Climb out of the cave.",
          when = {
            { box = { 2824, 9462, 2883, 9533, 0 } },
          },
        },
        {
          requires = {
            { name = "Grimy Rogues Purse" },
          },
          text = "",
          when = {},
        },
      },
      text = "Clean and return the Rogues Purse to Trufitus.",
      trackerValue = 10,
    },
    { id = "finishQuest", trackerValue = 11 },
  },
  spec = "1.0",
}
