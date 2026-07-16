return {
  id = "fight_arena",
  title = "Fight Arena",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ARENAQUEST" },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 5 },
  },
  recommended = {
    items = {
      {
        id = -1,
        name = "Combat equipment and food (magic/ranged if you want to safe spot)",
        quantity = -1,
      },
    },
  },
  enemies = {
    { name = "Khazard Scorpion (level 44) (safespottable)" },
    { name = "Khazard Ogre (level 63) (safespottable)" },
    { name = "Bouncer (level 137) (safespottable)" },
    { name = "General Khazard (level 142) (safespottable) (optional)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "12175 Attack XP", "2175 Thieving XP", "1000 x Coins", "1 x Khazard Armor" },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 5 },
      },
      steps = { "topStep", "searchChest", "talkToGuard", "buyKhaliBrew", "giveKhaliBrew" },
      name = "Start quest",
    },
    {
      requirements = {
        {
          id = -1,
          name = "Combat equipment and food (magic/ranged if you want to safe spot)",
          quantity = -1,
        },
      },
      steps = { "getCellKeys", "openCell", "killOgre", "talkToHengrad", "killScorpion", "killBouncer" },
      name = "Fight!",
    },
    { steps = { "leaveArena", "endQuest" }, name = "Finish quest" },
  },
  stepDefs = {
    buyKhaliBrew = {
      id = "buyKhaliBrew",
      dialog = { "I'd like a Khali Brew please." },
      highlights = {
        { coords = { 2567, 3140, 0 }, kind = "npc", name = "KHAZARD_BARMAN" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 5 },
      },
      text = "Buy Khali brew from the nearby bar to the west for 5 coins.",
    },
    endQuest = {
      id = "endQuest",
      highlights = {
        { coords = { 2565, 3199, 0 }, kind = "npc", name = "LADY_SERVIL" },
      },
      text = "Go back to Lady Servil to end the quest.",
    },
    getCellKeys = {
      id = "getCellKeys",
      highlights = {
        { coords = { 2615, 3143, 0 }, kind = "npc", name = "ARENA_GUARD2" },
      },
      requires = {
        { id = 74, name = "Khazard helmet" },
        { id = 75, name = "Khazard armour" },
      },
      text = "Get another set of keys from the Khazard Guard",
    },
    giveKhaliBrew = {
      id = "giveKhaliBrew",
      highlights = {
        { coords = { 2615, 3143, 0 }, kind = "npc", name = "ARENA_GUARD2" },
      },
      requires = {
        { id = 74, name = "Khazard helmet" },
        { id = 75, name = "Khazard armour" },
        { id = 77, name = "Khali brew" },
      },
      text = "Take the brew back to the Khazard Guard.",
    },
    killBouncer = {
      id = "killBouncer",
      highlights = {
        { coords = { 2601, 3163, 0 }, kind = "npc", name = "ARENA_BOUNCER" },
      },
      requires = {
        {
          id = -1,
          name = "Combat equipment and food (magic/ranged if you want to safe spot)",
          quantity = -1,
        },
      },
      substeps = {
        { id = "talkToSammyForBouncer" },
      },
      text = "Kill Bouncer. You can lure it behind a skeleton to safespot it. Warning: After Bouncer is killed, you will be unable to re-enter the arena.",
    },
    killOgre = {
      id = "killOgre",
      highlights = {
        { coords = { 2601, 3163, 0 }, kind = "npc", name = "ARENA_OGRE" },
      },
      requires = {
        {
          id = -1,
          name = "Combat equipment and food (magic/ranged if you want to safe spot)",
          quantity = -1,
        },
      },
      substeps = {
        { id = "talkToSammy" },
      },
      text = "Kill the Ogre. You can lure it behind a skeleton to safespot it.",
    },
    killScorpion = {
      id = "killScorpion",
      highlights = {
        { coords = { 2601, 3163, 0 }, kind = "npc", name = "ARENA_SCORPION" },
      },
      requires = {
        {
          id = -1,
          name = "Combat equipment and food (magic/ranged if you want to safe spot)",
          quantity = -1,
        },
      },
      substeps = {
        { id = "talkToSammyForScorpion" },
      },
      text = "Kill the Scorpion. You can lure it behind a skeleton to safespot it.",
    },
    leaveArena = {
      id = "leaveArena",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2606, 3152, 0 }, kind = "object", name = "FIGHTARENA_DOOR2" },
      },
      text = "Exit the arena (can ignore General Khazard). Warning: You will be unable to re-enter the arena.",
    },
    openCell = {
      id = "openCell",
      highlights = {
        { coords = { 2617, 3167, 0 }, kind = "object", name = "ARENA_JEREMYDOOR" },
        { id = 76, kind = "item" },
      },
      requires = {
        {
          id = -1,
          name = "Combat equipment and food (magic/ranged if you want to safe spot)",
          quantity = -1,
        },
        { id = 76, name = "Khazard cell keys" },
      },
      text = "Get ready to fight the monsters (all safespottable), starting with Khazard Ogre (level 63). Use the keys on Sammy's cell door to free him.",
    },
    searchChest = {
      id = "searchChest",
      highlights = {
        { coords = { 2613, 3189, 0 }, kind = "object", name = "CHESTCLOSED_KHAZARD" },
        { kind = "object", name = "CHESTOPEN_KHAZARD" },
      },
      text = "Search the chest to the east for some Khazard armour.",
    },
    talkToGuard = {
      id = "talkToGuard",
      highlights = {
        { coords = { 2615, 3143, 0 }, kind = "npc", name = "ARENA_GUARD2" },
      },
      requires = {
        { id = 74, name = "Khazard helmet" },
        { id = 75, name = "Khazard armour" },
      },
      text = "Equip Khazard armour, talk to the Khazard Guard in the southeast of the prison.",
    },
    talkToHengrad = {
      id = "talkToHengrad",
      highlights = {
        { coords = { 2599, 3143, 0 }, kind = "npc", name = "HENGRAD" },
      },
      substeps = {
        { id = "talkToKhazard" },
      },
      text = "Talk to Hengrad.",
    },
    talkToKhazard = {
      id = "talkToKhazard",
      highlights = {
        { coords = { 2605, 3153, 0 }, kind = "npc", name = "SHADOW_MAJ_KHAZARD" },
      },
      text = "Talk to General Khazard.",
    },
    talkToSammy = {
      id = "talkToSammy",
      highlights = {
        { coords = { 2602, 3153, 0 }, kind = "tile" },
      },
      text = "Talk to Sammy, then fight the ogre.",
    },
    talkToSammyForBouncer = {
      id = "talkToSammyForBouncer",
      highlights = {
        { coords = { 2602, 3153, 0 }, kind = "tile" },
      },
      text = "Talk to Sammy, then fight Bouncer.",
    },
    talkToSammyForScorpion = {
      id = "talkToSammyForScorpion",
      highlights = {
        { coords = { 2602, 3153, 0 }, kind = "tile" },
      },
      text = "Talk to Sammy, then fight the scorpion.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2565, 3199, 0 }, kind = "npc", name = "LADY_SERVIL" },
      },
      text = "Talk to Lady Servil, west-southwest of the Monastery south of Ardougne.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "searchChest", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToGuard",
          when = {
            {
              all = {
                { has = 74 },
                { has = 75 },
              },
            },
          },
        },
        { id = "searchChest", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "giveKhaliBrew",
          when = {
            {
              all = {
                { has = 74 },
                { has = 75 },
                { has = 77 },
              },
            },
          },
        },
        {
          id = "buyKhaliBrew",
          when = {
            {
              all = {
                { has = 74 },
                { has = 75 },
              },
            },
          },
        },
        { id = "searchChest", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "openCell",
          when = {
            {
              all = {
                { has = 74 },
                { has = 75 },
                { has = 76 },
              },
            },
          },
        },
        {
          id = "getCellKeys",
          when = {
            {
              all = {
                { has = 74 },
                { has = 75 },
              },
            },
          },
        },
        { id = "searchChest", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "openCell",
          when = {
            {
              all = {
                { has = 74 },
                { has = 75 },
                { has = 76 },
              },
            },
          },
        },
        {
          id = "getCellKeys",
          when = {
            {
              all = {
                { has = 74 },
                { has = 75 },
              },
            },
          },
        },
        { id = "searchChest", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "killOgre",
          when = {
            {
              all = {
                { box = { 2583, 3152, 2606, 3170, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToSammy", when = {} },
      },
      trackerValue = 6,
    },
    { id = "talkToKhazard", trackerValue = 7 },
    { id = "talkToKhazard", trackerValue = 8 },
    {
      rules = {
        {
          id = "talkToHengrad",
          when = {
            { box = { 2597, 3142, 2601, 3144, 0 } },
          },
        },
        {
          id = "killScorpion",
          when = {
            {
              all = {
                { box = { 2583, 3152, 2606, 3170, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToSammyForScorpion", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "killBouncer",
          when = {
            {
              all = {
                { box = { 2583, 3152, 2606, 3170, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToSammyForBouncer", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "leaveArena",
          when = {
            { box = { 2583, 3152, 2606, 3170, 0 } },
          },
        },
        { id = "endQuest", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "leaveArena",
          when = {
            { box = { 2583, 3152, 2606, 3170, 0 } },
          },
        },
        { id = "endQuest", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "leaveArena",
          when = {
            { box = { 2583, 3152, 2606, 3170, 0 } },
          },
        },
        { id = "endQuest", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "leaveArena",
          when = {
            { box = { 2583, 3152, 2606, 3170, 0 } },
          },
        },
        { id = "endQuest", when = {} },
      },
      trackerValue = 14,
    },
  },
  spec = "1.0",
}
