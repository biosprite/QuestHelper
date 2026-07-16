return {
  id = "swan_song",
  title = "Swan Song",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SWANSONG_QUEST" },
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
    },
    quests = {
      { title = "One Small Favour" },
      { title = "Garden Of Tranquillity" },
    },
    skills = {
      { boostable = true, level = 66, skill = "Magic" },
      { boostable = true, level = 62, skill = "Cooking" },
      { boostable = true, level = 62, skill = "Fishing" },
      { boostable = true, level = 45, skill = "Smithing" },
      { boostable = true, level = 40, skill = "Crafting" },
      { level = 42, skill = "Firemaking" },
    },
  },
  itemsRequired = {
    { id = 4695, name = "Mist rune", quantity = 10 },
    { id = 4699, name = "Lava rune", quantity = 10 },
    { id = 565, name = "Blood rune", quantity = 5 },
    { id = 526, name = "Bones", quantity = 7 },
    { id = 1931, name = "Pot" },
    { id = 4440, name = "Pot lid" },
    { id = 2351, name = "Iron bar", quantity = 5 },
    { id = 1511, name = "Any log" },
    { id = 590, name = "Tinderbox" },
    { id = 2347, name = "Hammer (obtainable in quest)" },
  },
  recommended = {
    items = {
      { name = "Teleport to Draynor Village" },
      { name = "Piscatoris teleport", quantity = 2 },
      { name = "Yanille teleport or Nightmare Zone minigame teleport" },
      { name = "Crafting Guild teleport" },
      { name = "Cooking gauntlets for lower burn chance on monkfish" },
    },
  },
  enemies = {
    { name = "11 Sea trolls (levels 65/79/87/101)" },
    { name = "Sea troll queen (level 170)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "15000 Magic XP",
      "10000 Prayer XP",
      "50000 Fishing XP",
      "25000 x Coins",
      "Access to the Piscatoris Fishing Colony",
      "The ability to fish Monkfish",
    },
  },
  sections = {
    {
      requirements = {
        { id = 565, name = "Blood rune", quantity = 5 },
        { id = 4695, name = "Mist rune", quantity = 10 },
        { id = 4699, name = "Lava rune", quantity = 10 },
      },
      recommended = {
        { name = "Piscatoris teleport" },
        { name = "Teleport to Draynor Village" },
      },
      steps = { "talkToHerman", "talkToWom" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 1511, name = "Any log" },
        { id = 590, name = "Tinderbox" },
        { id = 2351, name = "Iron bar", quantity = 5 },
        { id = 2347, name = "Hammer (obtainable in quest)" },
      },
      recommended = {
        { name = "Piscatoris teleport" },
      },
      steps = { "talkToWomAtColony", "kill79Trolls", "talkToHermanInBuilding" },
      name = "Entering the colony",
    },
    {
      requirements = {
        { id = 526, name = "Bones", quantity = 7 },
        { id = 1931, name = "Pot" },
        { id = 4440, name = "Pot lid" },
        { id = -1, name = "Ranged or melee combat gear", quantity = -1 },
      },
      recommended = {
        { name = "Yanille teleport or Nightmare Zone minigame teleport" },
        { name = "Crafting Guild teleport" },
      },
      steps = { "talkToFruscone", "talkToMalignius", "talkToCrafter", "makeAirtightPot", "talkToMaligniusWithPot" },
      name = "Making an army",
    },
    {
      requirements = {
        { id = -1, name = "Ranged or melee combat gear", quantity = -1 },
      },
      steps = { "talkToHermanForFinalFight", "killQueen", "talkToHermanToFinish" },
      name = "Defeating the trolls",
    },
  },
  shared = {
    fishAndCookMonkfish = {
      rules = {
        {
          highlights = {
            { coords = { 2329, 3688, 0 }, kind = "npc", name = "SWAN_ARNOLD" },
          },
          requires = {
            { id = 7943, name = "Fresh monkfish", quantity = 5 },
          },
          text = "Bring the monkfish to Arnold at the bank.",
          when = {
            { has = 7943, quantity = 5 },
          },
        },
        {
          highlights = {
            { coords = { 2316, 3669, 0 }, kind = "object", name = "SWAN_STOVE" },
          },
          requires = {
            { id = 7943, name = "Fresh monkfish", quantity = 5 },
          },
          text = "Cook 5 monkfish. If you burn any, catch some more.",
          when = {
            { has = 7943, quantity = 5 },
          },
        },
        {
          highlights = {
            { coords = { 2311, 3696, 0 }, kind = "object", name = "SWAN_FISH" },
          },
          requires = {
            { id = 303, name = "Small fishing net" },
            { id = -1, name = "Combat gear", quantity = -1 },
          },
          text = "Fish at least 5 fresh monkfish. Sea Trolls will appear, and you'll need to kill them.",
          when = {},
        },
      },
    },
    repairWall = {
      rules = {
        {
          highlights = {
            { coords = { 2311, 3688, 0 }, kind = "object", name = "SWAN_WALL_1" },
            { id = 7941, kind = "item" },
          },
          requires = {
            { id = 7941, name = "Iron sheet", quantity = 5 },
            { id = 2347, name = "Hammer" },
          },
          text = "Repair the west wall.",
          when = {
            {
              all = {
                { has = 7941, quantity = 5 },
                {
                  ["not"] = { eq = 1, varbit = "SWANSONG_WALL_1" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2311, 3687, 0 }, kind = "object", name = "SWAN_WALL_2" },
            { id = 7941, kind = "item" },
          },
          requires = {
            { id = 7941, name = "Iron sheet", quantity = 5 },
            { id = 2347, name = "Hammer" },
          },
          text = "Repair the west wall.",
          when = {
            {
              all = {
                { has = 7941, quantity = 5 },
                {
                  ["not"] = { eq = 1, varbit = "SWANSONG_WALL_2" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2311, 3686, 0 }, kind = "object", name = "SWAN_WALL_3" },
            { id = 7941, kind = "item" },
          },
          requires = {
            { id = 7941, name = "Iron sheet", quantity = 5 },
            { id = 2347, name = "Hammer" },
          },
          text = "Repair the west wall.",
          when = {
            {
              all = {
                { has = 7941, quantity = 5 },
                {
                  ["not"] = { eq = 1, varbit = "SWANSONG_WALL_3" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2311, 3685, 0 }, kind = "object", name = "SWAN_WALL_4" },
            { id = 7941, kind = "item" },
          },
          requires = {
            { id = 7941, name = "Iron sheet", quantity = 5 },
            { id = 2347, name = "Hammer" },
          },
          text = "Repair the west wall.",
          when = {
            {
              all = {
                { has = 7941, quantity = 5 },
                {
                  ["not"] = { eq = 1, varbit = "SWANSONG_WALL_4" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2311, 3684, 0 }, kind = "object", name = "SWAN_WALL_5" },
            { id = 7941, kind = "item" },
          },
          requires = {
            { id = 7941, name = "Iron sheet", quantity = 5 },
            { id = 2347, name = "Hammer" },
          },
          text = "Repair the west wall.",
          when = {
            {
              all = {
                { has = 7941, quantity = 5 },
                {
                  ["not"] = { eq = 1, varbit = "SWANSONG_WALL_5" },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2342, 3676, 0 }, kind = "object", name = "SWAN_PRESS" },
            { id = 2351, kind = "item" },
          },
          requires = {
            { id = 2351, name = "Iron bar", quantity = 5 },
          },
          text = "Flatten 5 iron bars using the metal press.",
          when = {},
        },
      },
    },
  },
  stepDefs = {
    enterColony = {
      id = "enterColony",
      highlights = {
        { coords = { 2344, 3651, 0 }, kind = "object", name = "SWAN_HOLE" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 1511, name = "Any log" },
        { id = 590, name = "Tinderbox" },
        { id = 2351, name = "Iron bar", quantity = 5 },
        { id = 2347, name = "Hammer" },
      },
      text = "Enter the Fishing Colony, prepared to fight trolls.",
    },
    enterWizardsBasement = {
      id = "enterWizardsBasement",
      highlights = {
        { coords = { 2594, 3085, 0 }, kind = "object", name = "LADDER_CELLAR" },
      },
      text = "Talk to Wizard Frumscone in the Wizards' Guild basement.",
    },
    kill79Trolls = {
      id = "kill79Trolls",
      highlights = {
        { coords = { 2343, 3657, 0 }, kind = "npc", name = "SWAN_TROLL_AMBUSH" },
      },
      text = "Kill the sea trolls.",
    },
    killQueen = {
      id = "killQueen",
      dialog = { "No, I'm ready to move on with the quest." },
      highlights = {
        { coords = { 2347, 3704, 0 }, kind = "npc", name = "SWAN_SEATROLL_QUEEN" },
      },
      requires = {
        { id = -1, name = "Ranged or melee combat gear", quantity = -1 },
      },
      text = "Kill the Sea Troll Queen.",
    },
    makeAirtightPot = {
      id = "makeAirtightPot",
      requires = {
        { id = 1931, name = "Pot" },
        { id = 4440, name = "Pot lid" },
      },
      text = "Add a pot lid to a pot.",
    },
    talkToCrafter = {
      id = "talkToCrafter",
      dialog = { "Swan Song." },
      highlights = {
        { coords = { 2937, 3290, 0 }, kind = "npc", name = "MASTER_CRAFTER_3" },
      },
      requires = {
        { id = 1757, name = "Brown apron" },
      },
      text = "Talk to a Master Crafter with dreadlocks in the Crafting Guild.",
    },
    talkToFruscone = {
      id = "talkToFruscone",
      dialog = { "I'll see what the necromancer needs me to do." },
      highlights = {
        { coords = { 2587, 9488, 0 }, kind = "npc", name = "WIZARD_FRUMSCONE" },
      },
      substeps = {
        { id = "enterWizardsBasement" },
      },
      text = "Talk to Wizard Frumscone in the Wizards' Guild basement.",
    },
    talkToHerman = {
      id = "talkToHerman",
      dialog = { "What's the rush?", "Do you need any help?", "I'm a brave adventurer! Can I try?", "Yes." },
      highlights = {
        { coords = { 2345, 3651, 0 }, kind = "npc", name = "SWAN_HERMAN" },
      },
      text = "Talk to Herman Carnos outside the Fishing Colony.",
    },
    talkToHermanForFinalFight = {
      id = "talkToHermanForFinalFight",
      dialog = { "I'm ready. Let's fight!" },
      highlights = {
        { coords = { 2354, 3683, 0 }, kind = "npc", name = "SWAN_HERMAN" },
      },
      requires = {
        { id = -1, name = "Ranged or melee combat gear", quantity = -1 },
      },
      substeps = {
        { id = "talkToHermanWithPot" },
      },
      text = "Be prepared to fight, and talk to Herman in the colony.",
    },
    talkToHermanInBuilding = {
      id = "talkToHermanInBuilding",
      highlights = {
        { coords = { 2354, 3683, 0 }, kind = "npc", name = "SWAN_HERMAN" },
      },
      text = "Talk to Herman in the east of the Fishing Colony.",
    },
    talkToHermanToFinish = {
      id = "talkToHermanToFinish",
      highlights = {
        { coords = { 2354, 3683, 0 }, kind = "npc", name = "SWAN_HERMAN" },
      },
      text = "Talk to Herman to finish the quest.",
    },
    talkToHermanWithPot = {
      id = "talkToHermanWithPot",
      dialog = { "I've lost the army!" },
      highlights = {
        { coords = { 2354, 3683, 0 }, kind = "npc", name = "SWAN_HERMAN" },
      },
      requires = {
        { id = -1, name = "Ranged or melee combat gear", quantity = -1 },
        { id = 7950, name = "Bone seed" },
      },
      text = "Be prepared to fight, and talk to Herman in the colony.",
    },
    talkToMalignius = {
      id = "talkToMalignius",
      dialog = { "I need help with saving a fishing colony." },
      highlights = {
        { coords = { 2993, 3269, 0 }, kind = "npc", name = "ELEMENTAL_WIZARD_BOSS" },
      },
      requires = {
        { id = 526, name = "Bones", quantity = 7 },
      },
      text = "Talk to Malignius Mortifer near Port Sarim.",
    },
    talkToMaligniusWithPot = {
      id = "talkToMaligniusWithPot",
      dialog = { "I've spoken to the master crafter..." },
      highlights = {
        { coords = { 2993, 3269, 0 }, kind = "npc", name = "ELEMENTAL_WIZARD_BOSS" },
      },
      requires = {
        { id = 4436, name = "Airtight pot" },
      },
      text = "Bring the airtight pot and 7 bones to Malignius Mortifer near Port Sarim. Make sure you're equipped for the fight before speaking to Malignus.",
    },
    talkToWom = {
      id = "talkToWom",
      dialog = { "Draynor Village", "You used to be a famous adventurer, didn't you?" },
      highlights = {
        { coords = { 3089, 3253, 0 }, kind = "npc", name = "WISE_OLD_MAN" },
      },
      requires = {
        { id = 565, name = "Blood rune", quantity = 5 },
        { id = 4699, name = "Lava rune", quantity = 10 },
        { id = 4695, name = "Mist rune", quantity = 10 },
      },
      text = "Talk to the Wise Old Man in Draynor Village.",
    },
    talkToWomAtColony = {
      id = "talkToWomAtColony",
      dialog = { "I'm ready to fight." },
      highlights = {
        { coords = { 2345, 3651, 0 }, kind = "npc", name = "WOM_CUTSCENE_2" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      substeps = {
        { id = "enterColony" },
      },
      text = "Talk to the Wise Old Man outside the Fishing Colony. Be prepared to fight sea trolls.",
    },
  },
  steps = {
    { id = "talkToHerman", trackerValue = 0 },
    { id = "talkToHerman", trackerValue = 5 },
    { id = "talkToWom", trackerValue = 10 },
    { id = "talkToWom", trackerValue = 15 },
    { id = "talkToWom", trackerValue = 20 },
    { id = "talkToWomAtColony", trackerValue = 30 },
    { id = "talkToWomAtColony", trackerValue = 40 },
    {
      rules = {
        {
          id = "kill79Trolls",
          when = {
            { box = { 2338, 3653, 2349, 3662, 0 } },
          },
        },
        { id = "enterColony", when = {} },
      },
      trackerValue = 50,
    },
    { id = "talkToHermanInBuilding", trackerValue = 55 },
    { id = "talkToHermanInBuilding", trackerValue = 60 },
    { id = "talkToHermanInBuilding", trackerValue = 65 },
    {
      rules = {
        {
          ["goto"] = "fishAndCookMonkfish",
          when = {
            {
              all = {
                { gte = 1, varbit = "SWANSONG_ARNOLD" },
                { eq = 4, varbit = "SWANSONG_FRANKLIN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2329, 3688, 0 }, kind = "npc", name = "SWAN_ARNOLD" },
          },
          text = "Talk to Arnold at the bank in the Fishing Colony.",
          when = {
            { eq = 4, varbit = "SWANSONG_FRANKLIN" },
          },
        },
        {
          highlights = {
            { coords = { 2341, 3667, 0 }, kind = "npc", name = "SWAN_FRANKLIN" },
          },
          text = "Talk to Franklin again.",
          when = {
            {
              all = {
                { eq = 1, varbit = "SWANSONG_WALL_1" },
                { eq = 1, varbit = "SWANSONG_WALL_2" },
                { eq = 1, varbit = "SWANSONG_WALL_3" },
                { eq = 1, varbit = "SWANSONG_WALL_4" },
                { eq = 1, varbit = "SWANSONG_WALL_5" },
              },
            },
          },
        },
        {
          ["goto"] = "repairWall",
          when = {
            { eq = 3, varbit = "SWANSONG_FRANKLIN" },
          },
        },
        {
          highlights = {
            { coords = { 2344, 3676, 0 }, kind = "object", name = "SWAN_FIREBOX" },
            { id = 590, kind = "item" },
          },
          requires = {
            { id = 590, name = "Tinderbox" },
          },
          text = "Light the logs in the firebox in the building with a furnace.",
          when = {
            { eq = 2, varbit = "SWANSONG_FRANKLIN" },
          },
        },
        {
          highlights = {
            { coords = { 2344, 3676, 0 }, kind = "object", name = "SWAN_FIREBOX" },
            { id = 1511, kind = "item" },
          },
          requires = {
            { id = 1511, name = "Any log" },
          },
          text = "Add some logs to the firebox in the building with a furnace.",
          when = {
            { eq = 1, varbit = "SWANSONG_FRANKLIN" },
          },
        },
        {
          highlights = {
            { coords = { 2341, 3667, 0 }, kind = "npc", name = "SWAN_FRANKLIN" },
          },
          text = "Talk to Franklin in the middle of the Fishing Colony.",
          when = {},
        },
      },
      trackerValue = 70,
    },
    {
      highlights = {
        { coords = { 2354, 3683, 0 }, kind = "npc", name = "SWAN_HERMAN" },
      },
      text = "Talk to Herman in the east of the colony again.",
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "talkToFruscone",
          when = {
            { box = { 2582, 9484, 2594, 9489, 0 } },
          },
        },
        { id = "enterWizardsBasement", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "talkToFruscone",
          when = {
            { box = { 2582, 9484, 2594, 9489, 0 } },
          },
        },
        { id = "enterWizardsBasement", when = {} },
      },
      trackerValue = 95,
    },
    { id = "talkToMalignius", trackerValue = 100 },
    { id = "talkToMalignius", trackerValue = 110 },
    { id = "talkToCrafter", trackerValue = 120 },
    {
      rules = {
        {
          id = "talkToMaligniusWithPot",
          when = {
            { has = 4436 },
          },
        },
        { id = "makeAirtightPot", when = {} },
      },
      trackerValue = 130,
    },
    { id = "talkToHermanWithPot", trackerValue = 140 },
    { id = "talkToHermanForFinalFight", trackerValue = 150 },
    { id = "talkToHermanForFinalFight", trackerValue = 160 },
    { id = "killQueen", trackerValue = 170 },
    { id = "talkToHermanToFinish", trackerValue = 180 },
    { id = "talkToHermanToFinish", trackerValue = 190 },
  },
  spec = "1.0",
}
