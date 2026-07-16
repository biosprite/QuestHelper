return {
  id = "scorpion_catcher",
  title = "Scorpion Catcher",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SCORPCATCHER" },
  requirements = {
    quests = {
      { title = "Alfred Grimhands Barcrawl" },
    },
    skills = {
      { level = 31, skill = "Prayer" },
    },
  },
  itemsRequired = {
    { name = "(KeyringRequirement — unsupported)" },
  },
  recommended = {
    items = {
      { id = 1540, name = "Anti-dragon shield or DFS" },
      { id = 179, name = "Antipoison" },
      { name = "Food", quantity = -1 },
      { id = 14759, name = "Teleport to Falador", quantity = -1 },
      { id = 14763, name = "Teleport to Camelot", quantity = -1 },
      { id = 3867, name = "Games Necklace" },
      { id = 11126, name = "A charged glory or a combat bracelet" },
    },
  },
  enemies = {
    { name = "The ability to run past level 172 black demons and level 64 poison spiders" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "6625 Strength XP", "Ability to have Thormac turn a Battlestaff into a Mystic Staff for 40,000 Coins." },
  },
  sections = {
    { steps = { "topStep" }, name = "Talk to Thormac" },
    {
      requirements = {
        { name = "(KeyringRequirement — unsupported)" },
      },
      steps = { "speakToSeer1", "enterTaverleyDungeon", "searchOldWall", "catchTaverleyScorpion" },
      name = "The first scorpion",
    },
    { steps = { "enterMonastery", "catchMonasteryScorpion" }, name = "The second scorpion" },
    { steps = { "enterOutpost", "catchOutpostScorpion" }, name = "The third scorpion" },
    { steps = { "finishQuest" }, name = "Finishing up" },
  },
  shared = {
    finishQuest = {
      rules = {
        {
          highlights = {
            { kind = "npc", name = "THORMAC" },
          },
          requires = {
            { name = "Scorpion Cage" },
          },
          text = "",
          when = {
            { box = { 2699, 3402, 2705, 3408, 3 } },
          },
        },
        { ["goto"] = "goToTopOfTower", when = {} },
      },
      text = "Return to Thormac to finish the quest.",
    },
    goGetTaverleyScorpion = {
      rules = {
        {
          id = "catchTaverleyScorpion",
          when = {
            {
              all = {
                { box = { 2874, 9793, 2880, 9798, 0 } },
              },
            },
          },
        },
        {
          id = "searchOldWall",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2816, 9760, 2880, 9856, 0 } },
                    { box = { 2880, 9760, 2907, 9793, 0 } },
                    { box = { 2889, 9793, 2923, 9815, 0 } },
                    { box = { 2907, 9772, 2928, 9793, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "goOverStrangeFloor",
          when = {
            {
              all = {
                { box = { 2816, 9668, 2973, 9855, 0 } },
                { level = 80, skill = "Agility" },
              },
            },
          },
        },
        {
          id = "goThroughPipe",
          when = {
            {
              all = {
                { box = { 2816, 9668, 2973, 9855, 0 } },
                { level = 70, skill = "Agility" },
              },
            },
          },
        },
        {
          id = "enterDeeperTaverley",
          when = {
            {
              all = {
                { box = { 2816, 9668, 2973, 9855, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getDustyFromAdventurer",
          when = {
            {
              all = {
                { box = { 2816, 9668, 2973, 9855, 0 } },
                {
                  any = {
                    { box = { 2928, 9683, 2934, 9689, 0 } },
                    { has = 1591 },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickUpJailKey",
          when = {
            {
              all = {
                { box = { 2816, 9668, 2973, 9855, 0 } },
                { npc = 1591 },
              },
            },
          },
        },
        {
          id = "killJailerForKey",
          when = {
            {
              all = {
                { box = { 2816, 9668, 2973, 9855, 0 } },
              },
            },
          },
        },
        { id = "enterTaverleyDungeon", when = {} },
      },
    },
    goToTopOfTower = {
      rules = {
        {
          highlights = {
            { coords = { 2704, 3403, 1 }, kind = "object", name = "LADDER" },
          },
          text = "Climb to the top of the Sorcerer's Tower south of Seers' Village.",
          when = {
            { box = { 2699, 3402, 2705, 3408, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2699, 3405, 2 }, kind = "object", name = "LADDER" },
          },
          text = "Climb to the top of the Sorcerer's Tower south of Seers' Village.",
          when = {
            { box = { 2699, 3402, 2705, 3408, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2701, 3408, 0 }, kind = "object", name = "LADDER" },
          },
          text = "Climb to the top of the Sorcerer's Tower south of Seers' Village.",
          when = {},
        },
      },
    },
  },
  stepDefs = {
    catchMonasteryScorpion = {
      id = "catchMonasteryScorpion",
      highlights = {
        { kind = "npc", name = "QUESTSCORPIONC" },
      },
      requires = {
        { name = "Scorpion Cage" },
      },
      text = "Use the scorpion cage on the scorpion.",
    },
    catchOutpostScorpion = {
      id = "catchOutpostScorpion",
      highlights = {
        { coords = { 2553, 3570, 0 }, kind = "npc", name = "QUESTSCORPIONB" },
      },
      requires = {
        { name = "Scorpion Cage" },
      },
      text = "Use the scorpion cage on the scorpion.",
    },
    catchTaverleyScorpion = {
      id = "catchTaverleyScorpion",
      highlights = {
        { kind = "npc", name = "QUESTSCORPIONA" },
      },
      requires = {
        { name = "Scorpion Cage" },
      },
      text = "Use the scorpion cage on the scorpion.",
    },
    enterDeeperTaverley = {
      id = "enterDeeperTaverley",
      highlights = {
        { coords = { 2924, 9803, 0 }, kind = "object", name = "DEEPDUNGEONDOOR" },
      },
      text = "Enter the gate to the deeper Taverley dungeon.",
    },
    enterMonastery = {
      id = "enterMonastery",
      dialog = { "Well can I join your order?" },
      highlights = {
        { coords = { 3057, 3483, 0 }, kind = "object", name = "MONASTERYLADDER" },
      },
      text = "Enter the Edgeville Monastery.",
    },
    enterOutpost = {
      id = "enterOutpost",
      highlights = {
        { coords = { 2545, 3570, 0 }, kind = "object", name = "BARBARIANGATEL" },
      },
      text = "Enter the Barbarian Outpost.",
    },
    enterTaverleyDungeon = {
      id = "enterTaverleyDungeon",
      highlights = {
        { coords = { 2884, 3397, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      requires = {
        { name = "Scorpion Cage" },
      },
      substeps = {
        { id = "goThroughPipe" },
        { id = "goOverStrangeFloor" },
        { id = "killJailerForKey" },
        { id = "pickUpJailKey" },
        { id = "getDustyFromAdventurer" },
        { id = "enterDeeperTaverley" },
      },
      text = "Go to Taverley Dungeon.",
    },
    getDustyFromAdventurer = {
      id = "getDustyFromAdventurer",
      dialog = { "So... do you know anywhere good to explore?", "Yes please!" },
      highlights = {
        { coords = { 2930, 9685, 0 }, kind = "npc", name = "VELRAK_THE_EXPLORER" },
      },
      requires = {
        { id = 1591, name = "Jail Key" },
      },
      text = "Use the jail key on the south door and talk to Velrak for a dusty key.",
    },
    goOverStrangeFloor = {
      id = "goOverStrangeFloor",
      highlights = {
        { coords = { 2879, 9813, 0 }, kind = "object", name = "TAVERLY_DUNGEON_FLOOR_SPIKES_SC" },
      },
      text = "Go over the strange floor.",
    },
    goThroughPipe = {
      id = "goThroughPipe",
      highlights = {
        { coords = { 2888, 9799, 0 }, kind = "object", name = "TAVERLY_DUNGEON_PIPE_SC" },
      },
      text = "Squeeze through the obstacle pipe.",
    },
    killJailerForKey = {
      id = "killJailerForKey",
      highlights = {
        { coords = { 2930, 9692, 0 }, kind = "npc", name = "JAILER" },
      },
      text = "Travel through Taverley Dungeon until you reach the Black Knights' Base. Kill the Jailer in the east side of the base for a jail key.",
    },
    pickUpJailKey = {
      id = "pickUpJailKey",
      requires = {
        { id = 1591, name = "Jail Key" },
      },
      text = "Pick up the jail key.",
    },
    searchOldWall = {
      id = "searchOldWall",
      highlights = {
        { coords = { 2875, 9799, 0 }, kind = "object", name = "SCORPIONWALL" },
      },
      text = "Search the Old wall.",
    },
    speakToSeer1 = {
      id = "speakToSeer1",
      dialog = { "I need to locate some scorpions.", "Your friend Thormac sent me to speak to you." },
      highlights = {
        { coords = { 2710, 3484, 0 }, kind = "npc", name = "SEER" },
      },
      text = "Speak to a seer in Seer's Village.",
    },
    topStep = {
      id = "topStep",
      rules = {
        {
          dialog = { "What do you need assistance with?", "Yes." },
          highlights = {
            { coords = { 2702, 3405, 3 }, kind = "npc", name = "THORMAC" },
          },
          text = "",
          when = {
            { box = { 2699, 3402, 2705, 3408, 3 } },
          },
        },
        { ["goto"] = "goToTopOfTower", when = {} },
      },
      text = "Speak to Thormac on the top floor of the Sorcerer's Tower south of Seer's Village.",
    },
  },
  steps = {
    {
      id = "topStep",
      rules = {
        {
          dialog = { "What do you need assistance with?", "Yes." },
          highlights = {
            { coords = { 2702, 3405, 3 }, kind = "npc", name = "THORMAC" },
          },
          text = "",
          when = {
            { box = { 2699, 3402, 2705, 3408, 3 } },
          },
        },
        { ["goto"] = "goToTopOfTower", when = {} },
      },
      text = "Speak to Thormac on the top floor of the Sorcerer's Tower south of Seer's Village.",
      trackerValue = 0,
    },
    { id = "speakToSeer1", trackerValue = 1 },
    {
      rules = {
        {
          ["goto"] = "goGetTaverleyScorpion",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "catchMonasteryScorpion",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3043, 3481, 3060, 3499, 1 } },
              },
            },
          },
        },
        {
          id = "enterMonastery",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "catchOutpostScorpion",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2546, 3560, 2555, 3573, 0 } },
              },
            },
          },
        },
        {
          id = "enterOutpost",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "finishQuest", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "goGetTaverleyScorpion",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "catchMonasteryScorpion",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3043, 3481, 3060, 3499, 1 } },
              },
            },
          },
        },
        {
          id = "enterMonastery",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "catchOutpostScorpion",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2546, 3560, 2555, 3573, 0 } },
              },
            },
          },
        },
        {
          id = "enterOutpost",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "finishQuest", when = {} },
      },
      trackerValue = 3,
    },
  },
  spec = "1.0",
}
