return {
  id = "contact",
  title = "Contact",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "CONTACT_MASTER" },
  requirements = {
    quests = {
      { title = "Prince Ali Rescue" },
      { title = "Icthlarins Little Helper" },
    },
  },
  enemies = {
    { name = "Giant Scarab (level 191)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "7000 Thieving XP", "2 x 7,000 Experience Lamps (Combat Skills)", "1 x Keris", "Access to Sophanem's Bank" },
  },
  sections = {
    {
      requirements = {
        { name = "A light source" },
        { id = 590, name = "Tinderbox" },
        { id = 179, name = "Antipoisons" },
      },
      steps = { "talkToHighPriest", "talkToJex" },
      name = "Starting off",
    },
    {
      requirements = {
        { name = "A light source" },
        { id = 590, name = "Tinderbox" },
        { id = 179, name = "Antipoisons" },
      },
      steps = {
        "goDownToBank",
        "goDownToDungeon",
        "goDownToChasm",
        "searchKaleef",
        "readParchment",
        "talkToMaisa",
        "talkToOsman",
      },
      name = "Explore the dungeon",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear, preferably magic/ranged", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = 143, name = "Prayer potions", quantity = -1 },
        { name = "A light source" },
        { id = 590, name = "Tinderbox" },
        { id = 179, name = "Antipoisons" },
      },
      steps = {
        "talkToOsmanOutsideSoph",
        "goDownToBankAgain",
        "goDownToDungeonAgain",
        "goDownToChasmAgain",
        "killGiantScarab",
        "talkToOsmanChasm",
        "pickUpKeris",
        "returnToHighPriest",
      },
      name = "Help Osman",
    },
  },
  stepDefs = {
    goDownToBank = {
      id = "goDownToBank",
      highlights = {
        { coords = { 3315, 2797, 0 }, kind = "object", name = "CONTACT_TEMPLE_TRAPDOOR_OPEN" },
      },
      requires = {
        { name = "A light source" },
      },
      text = "Go down the ladder east of Jex.",
    },
    goDownToBankAgain = {
      id = "goDownToBankAgain",
      highlights = {
        { coords = { 3315, 2797, 0 }, kind = "object", name = "CONTACT_TEMPLE_TRAPDOOR_OPEN" },
      },
      requires = {
        { name = "A light source" },
        { id = -1, name = "Combat gear, preferably magic/ranged", quantity = -1 },
      },
      text = "Prepare to fight a level 191 Giant Scarab. Go down the ladder east of Jex.",
    },
    goDownToChasm = {
      id = "goDownToChasm",
      highlights = {
        { coords = { 2116, 4365, 2 }, kind = "object", name = "CONTACT_UG_BOSS_LADDER" },
      },
      text = "Be careful of traps, and follow the path to the south west ladder. Disarm traps where the path breaks, and use protection prayers against the monsters.",
    },
    goDownToChasmAgain = {
      id = "goDownToChasmAgain",
      highlights = {
        { coords = { 2116, 4365, 2 }, kind = "object", name = "CONTACT_UG_BOSS_LADDER" },
      },
      text = "Be careful of traps, and follow the path to the south west ladder. Disarm traps where the path breaks, and use protection prayers against the monsters.",
    },
    goDownToDungeon = {
      id = "goDownToDungeon",
      highlights = {
        { coords = { 2766, 5130, 0 }, kind = "object", name = "CONTACT_LADDER_BARRICADED" },
      },
      requires = {
        { name = "A light source" },
      },
      text = "Go down the trapdoor.",
    },
    goDownToDungeonAgain = {
      id = "goDownToDungeonAgain",
      highlights = {
        { coords = { 2766, 5130, 0 }, kind = "object", name = "CONTACT_LADDER_BARRICADED" },
      },
      requires = {
        { name = "A light source" },
      },
      text = "Go down the trapdoor.",
    },
    killGiantScarab = {
      id = "killGiantScarab",
      highlights = {
        { coords = { 2272, 4323, 0 }, kind = "npc", name = "CONTACT_SCARAB_BOSS" },
      },
      text = "Kill the Giant Scarab near the chasm. It can extinguish your light source and poison you, so be careful. Pray melee if you are meleeing it, range if you are attacking it from a distance.",
    },
    pickUpKeris = {
      id = "pickUpKeris",
      requires = {
        { id = 10581, name = "Keris" },
      },
      text = "Pick up the Keris.",
    },
    readParchment = {
      id = "readParchment",
      requires = {
        { name = "Parchment" },
      },
      text = "Read the parchment",
    },
    returnToHighPriest = {
      id = "returnToHighPriest",
      highlights = {
        { coords = { 3281, 2772, 0 }, kind = "npc", name = "ICS_LITTLE_HIPRIEST_VIS" },
      },
      text = "Report back to the High Priest in Sophanem.",
    },
    searchKaleef = {
      id = "searchKaleef",
      highlights = {
        { coords = { 2284, 4315, 0 }, kind = "object", name = "CONTACT_DEAD_BODY_KALEEF" },
      },
      text = "Follow the path along, and search Kaleef's corpse there.",
    },
    talkToHighPriest = {
      id = "talkToHighPriest",
      dialog = { "Yes.", "Sounds like a quest for me; I can't turn that down!", "Is there any way into Menaphos from below?" },
      highlights = {
        { coords = { 3281, 2772, 0 }, kind = "npc", name = "ICS_LITTLE_HIPRIEST_VIS" },
      },
      text = "Talk to the High Priest in Sophanem.",
    },
    talkToJex = {
      id = "talkToJex",
      highlights = {
        { coords = { 3312, 2799, 0 }, kind = "npc", name = "CONTACT_JEX" },
      },
      text = "Talk to Jex in the building in north east Sophanem.",
    },
    talkToMaisa = {
      id = "talkToMaisa",
      dialog = { "Draynor Village.", "Leela." },
      highlights = {
        { coords = { 2258, 4317, 0 }, kind = "npc", name = "CONTACT_MAISA" },
      },
      text = "Talk to Maisa on the west side of the chasm.",
    },
    talkToOsman = {
      id = "talkToOsman",
      dialog = { "I want to talk to you about Sophanem.", "It could drive a wedge between the Menaphite cities." },
      highlights = {
        { coords = { 3287, 3179, 0 }, kind = "npc", name = "CONTACT_OSMAN_MULTI" },
      },
      text = "Talk to Osman in Al Kharid.",
    },
    talkToOsmanChasm = {
      id = "talkToOsmanChasm",
      highlights = {
        { coords = { 2272, 4323, 0 }, kind = "tile" },
      },
      text = "Talk to Osman in the chasm.",
    },
    talkToOsmanOutsideSoph = {
      id = "talkToOsmanOutsideSoph",
      dialog = { "I know of a secret entrance to the north." },
      highlights = {
        { coords = { 3285, 2812, 0 }, kind = "npc", name = "CONTACT_OSMAN_DESERT_MULTI" },
      },
      text = "Talk to Osman north of Sophanem.",
    },
  },
  steps = {
    { id = "talkToHighPriest", trackerValue = 0 },
    { id = "talkToHighPriest", trackerValue = 10 },
    { id = "talkToHighPriest", trackerValue = 20 },
    { id = "talkToJex", trackerValue = 30 },
    {
      rules = {
        {
          id = "talkToMaisa",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3216, 9217, 3265, 9277, 0 } },
                    { box = { 2240, 4288, 2303, 4351, 0 } },
                  },
                },
                { gte = 50, varbit = "CONTACT" },
              },
            },
          },
        },
        {
          id = "readParchment",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchKaleef",
          when = {
            {
              any = {
                { box = { 3216, 9217, 3265, 9277, 0 } },
                { box = { 2240, 4288, 2303, 4351, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToChasm",
          when = {
            { box = { 2112, 4352, 2175, 4415, 0 } },
          },
        },
        {
          id = "goDownToDungeon",
          when = {
            { box = { 2758, 5129, 2772, 5145, 0 } },
          },
        },
        { id = "goDownToBank", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "talkToMaisa",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3216, 9217, 3265, 9277, 0 } },
                    { box = { 2240, 4288, 2303, 4351, 0 } },
                  },
                },
                { gte = 50, varbit = "CONTACT" },
              },
            },
          },
        },
        {
          id = "readParchment",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchKaleef",
          when = {
            {
              any = {
                { box = { 3216, 9217, 3265, 9277, 0 } },
                { box = { 2240, 4288, 2303, 4351, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToChasm",
          when = {
            { box = { 2112, 4352, 2175, 4415, 0 } },
          },
        },
        {
          id = "goDownToDungeon",
          when = {
            { box = { 2758, 5129, 2772, 5145, 0 } },
          },
        },
        { id = "goDownToBank", when = {} },
      },
      trackerValue = 50,
    },
    { id = "talkToOsman", trackerValue = 60 },
    { id = "talkToOsmanOutsideSoph", trackerValue = 70 },
    {
      rules = {
        {
          id = "killGiantScarab",
          when = {
            {
              any = {
                { box = { 3216, 9217, 3265, 9277, 0 } },
                { box = { 2240, 4288, 2303, 4351, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToChasmAgain",
          when = {
            { box = { 2112, 4352, 2175, 4415, 0 } },
          },
        },
        {
          id = "goDownToDungeonAgain",
          when = {
            { box = { 2758, 5129, 2772, 5145, 0 } },
          },
        },
        { id = "goDownToBankAgain", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "killGiantScarab",
          when = {
            {
              any = {
                { box = { 3216, 9217, 3265, 9277, 0 } },
                { box = { 2240, 4288, 2303, 4351, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToChasmAgain",
          when = {
            { box = { 2112, 4352, 2175, 4415, 0 } },
          },
        },
        {
          id = "goDownToDungeonAgain",
          when = {
            { box = { 2758, 5129, 2772, 5145, 0 } },
          },
        },
        { id = "goDownToBankAgain", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "killGiantScarab",
          when = {
            {
              any = {
                { box = { 3216, 9217, 3265, 9277, 0 } },
                { box = { 2240, 4288, 2303, 4351, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToChasmAgain",
          when = {
            { box = { 2112, 4352, 2175, 4415, 0 } },
          },
        },
        {
          id = "goDownToDungeonAgain",
          when = {
            { box = { 2758, 5129, 2772, 5145, 0 } },
          },
        },
        { id = "goDownToBankAgain", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "pickUpKeris",
          when = {
            { npc = 10581 },
          },
        },
        {
          id = "talkToOsmanChasm",
          when = {
            {
              any = {
                { box = { 3216, 9217, 3265, 9277, 0 } },
                { box = { 2240, 4288, 2303, 4351, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToChasmAgain",
          when = {
            { box = { 2112, 4352, 2175, 4415, 0 } },
          },
        },
        {
          id = "goDownToDungeonAgain",
          when = {
            { box = { 2758, 5129, 2772, 5145, 0 } },
          },
        },
        { id = "goDownToBankAgain", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "pickUpKeris",
          when = {
            { npc = 10581 },
          },
        },
        { id = "returnToHighPriest", when = {} },
      },
      trackerValue = 120,
    },
  },
  spec = "1.0",
}
