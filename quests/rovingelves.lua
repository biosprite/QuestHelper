return {
  id = "roving_elves",
  title = "Roving Elves",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ROVING_ELVES_QUEST" },
  requirements = {
    quests = {
      { title = "Regicide" },
      { title = "Waterfall Quest" },
    },
    skills = {
      { boostable = true, level = 56, skill = "Agility" },
    },
  },
  itemsRequired = {
    { id = 952, name = "Spade" },
    { id = 954, name = "Rope" },
    { id = 294, name = "Glarial's pebble (obtainable in quest)" },
    { id = 423, name = "Key (obtainable in quest)" },
  },
  recommended = {
    items = {
      { id = 179, name = "Antipoison potion" },
      { name = "A few prayer potions" },
      { name = "Food", quantity = -1 },
      { name = "Super combat potion" },
      {
        id = 3867,
        name = "Teleport to Baxtorian Falls. Skills necklace (Fishing Guild [1]), Games necklace (Barbarian Outpost [2])",
        quantity = 2,
      },
      {
        name = "Teleport near to Elven Forest. Iorwerth camp teleport, Charter Ship to Port Tyras",
        quantity = 3,
      },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "10000 Strength XP", "1 x A used Crystal Shield", "1 x or Crystal Bow" },
  },
  sections = {
    {
      requirements = {
        { id = 179, name = "Antipoison potion" },
        { name = "Teleport near to Elven Forest. Iorwerth camp teleport, Charter Ship to Port Tyras" },
        {
          id = 3867,
          name = "Teleport to Baxtorian Falls. Skills necklace (Fishing Guild [1]), Games necklace (Barbarian Outpost [2])",
        },
      },
      steps = { "topStep", "talkToEluned" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 294, name = "Glarial's pebble" },
      },
      recommended = {
        { name = "Food", quantity = -1 },
        { name = "A few prayer potions" },
        {
          id = 3867,
          name = "Teleport to Baxtorian Falls. Skills necklace (Fishing Guild [1]), Games necklace (Barbarian Outpost [2])",
        },
        { name = "Teleport near to Elven Forest. Iorwerth camp teleport, Charter Ship to Port Tyras" },
        { id = 179, name = "Antipoison potion" },
      },
      steps = { "enterGlarialsTombstone", "killGuardian", "pickUpSeed", "returnSeedToEluned" },
      name = "Get the seed",
    },
    {
      requirements = {
        { id = 952, name = "Spade" },
        { id = 954, name = "Rope" },
        { id = 4205, name = "Consecration seed" },
      },
      recommended = {
        {
          id = 3867,
          name = "Teleport to Baxtorian Falls. Skills necklace (Fishing Guild [1]), Games necklace (Barbarian Outpost [2])",
        },
        { name = "Teleport near to Elven Forest. Iorwerth camp teleport, Charter Ship to Port Tyras" },
        { id = 179, name = "Antipoison potion" },
      },
      steps = {
        "boardRaft",
        "useRopeOnRock",
        "useRopeOnTree",
        "enterFalls",
        "searchFallsCrate",
        "useKeyOnFallsDoor",
        "plantSeed",
        "returnToIslwyn",
      },
      name = "Plant the seed",
    },
  },
  stepDefs = {
    boardRaft = {
      id = "boardRaft",
      highlights = {
        { coords = { 2509, 3494, 0 }, kind = "object", name = "LOGRAFT_WATERFALL_QUEST" },
      },
      requires = {
        { id = 4205, name = "Consecration seed" },
        { id = 954, name = "Rope" },
        { id = 952, name = "Spade" },
      },
      text = "Board the log raft on the top of Baxtorian Falls.",
    },
    enterFalls = {
      id = "enterFalls",
      highlights = {
        { coords = { 2511, 3464, 0 }, kind = "object", name = "GL_WATERFALL_LEDGE_DOOR" },
      },
      text = "Enter the falls.",
    },
    enterGlarialsTombstone = {
      id = "enterGlarialsTombstone",
      highlights = {
        { coords = { 2559, 3445, 0 }, kind = "object", name = "GLARIALS_TOMBSTONE_WATERFALL_QUEST" },
        { id = 294, kind = "item" },
      },
      requires = {
        { id = 294, name = "Glarial's pebble" },
        { name = "Food", quantity = -1 },
        { name = "A few prayer potions" },
        { name = "Super combat potion" },
        { name = "Teleport near to Elven Forest. Iorwerth camp teleport, Charter Ship to Port Tyras" },
      },
      text = "Bank everything besides the pebble, some potions, and some food. After, go use Glarial's pebble to Glarial's Tombstone east of Baxtorian Falls. Be prepared to fight a level 84 Moss Guardian bare-handed.",
    },
    killGuardian = {
      id = "killGuardian",
      highlights = {
        { coords = { 2529, 9843, 0 }, kind = "npc", name = "ROVING_MOSSGIANT" },
      },
      text = "Kill the Moss Guardian for a Consecration seed.",
    },
    pickUpSeed = {
      id = "pickUpSeed",
      requires = {
        { id = 4205, name = "Consecration seed" },
      },
      text = "Pick up the consecration seed.",
    },
    plantSeed = {
      id = "plantSeed",
      requires = {
        { id = 4205, name = "Consecration seed" },
        { id = 952, name = "Spade" },
      },
      text = "Plant the consecrated seed anywhere in the room.",
    },
    returnSeedToEluned = {
      id = "returnSeedToEluned",
      highlights = {
        { coords = { 2207, 3159, 0 }, kind = "npc", name = "ROVING_FEMALE_WOODELF" },
      },
      requires = {
        { id = 4205, name = "Consecration seed" },
        { id = 179, name = "Antipoison potion" },
      },
      text = "Return the seed to Eluned.",
    },
    returnToIslwyn = {
      id = "returnToIslwyn",
      highlights = {
        { coords = { 2207, 3159, 0 }, kind = "tile" },
      },
      text = "Return to Islwyn in Isafdar to finish the quest.",
    },
    searchFallsCrate = {
      id = "searchFallsCrate",
      highlights = {
        { coords = { 2589, 9888, 0 }, kind = "object", name = "BAXTORIAN_CRATE_WATERFALL_QUEST" },
      },
      text = "Search the crate in the east room for a key.",
    },
    talkToEluned = {
      id = "talkToEluned",
      highlights = {
        { coords = { 2207, 3159, 0 }, kind = "npc", name = "ROVING_FEMALE_WOODELF" },
      },
      text = "Talk to Eluned.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2207, 3159, 0 }, kind = "tile" },
      },
      requires = {
        { id = 179, name = "Antipoison potion" },
      },
      text = "Talk to Islwyn in Isafdar. If he's not at the marked location, try hopping worlds to find him here.",
    },
    useKeyOnFallsDoor = {
      id = "useKeyOnFallsDoor",
      highlights = {
        { coords = { 2566, 9901, 0 }, kind = "object", name = "BAXTORIAN_DOOR_2_WATERFALL_QUEST" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Go through the doors from the west room.",
    },
    useRopeOnRock = {
      id = "useRopeOnRock",
      highlights = {
        { coords = { 2512, 3468, 0 }, kind = "object", name = "CROSSING_ROCK_WATERFALL_QUEST" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the rock to the south.",
    },
    useRopeOnTree = {
      id = "useRopeOnTree",
      highlights = {
        { coords = { 2512, 3465, 0 }, kind = "object", name = "OVERHANGING_TREE1_WATERFALL_QUEST" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the dead tree.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "topStep", trackerValue = 1 },
    { id = "talkToEluned", trackerValue = 2 },
    {
      rules = {
        {
          id = "returnSeedToEluned",
          when = {
            { has = { 4205, 4205 } },
          },
        },
        {
          id = "pickUpSeed",
          when = {
            { npc = 4205 },
          },
        },
        {
          id = "killGuardian",
          when = {
            { box = { 2524, 9801, 2557, 9849, 0 } },
          },
        },
        { id = "enterGlarialsTombstone", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "plantSeed",
          when = {
            { box = { 2599, 9901, 2608, 9916, 0 } },
          },
        },
        {
          id = "useKeyOnFallsDoor",
          when = {
            {
              all = {
                { box = { 2556, 9861, 2595, 9920, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchFallsCrate",
          when = {
            { box = { 2556, 9861, 2595, 9920, 0 } },
          },
        },
        {
          id = "enterFalls",
          when = {
            { box = { 2510, 3462, 2513, 3464, 0 } },
          },
        },
        {
          id = "useRopeOnTree",
          when = {
            { box = { 2512, 3465, 2513, 3475, 0 } },
          },
        },
        {
          id = "useRopeOnRock",
          when = {
            { box = { 2510, 3476, 2515, 3482, 0 } },
          },
        },
        { id = "boardRaft", when = {} },
      },
      trackerValue = 4,
    },
    { id = "returnToIslwyn", trackerValue = 5 },
  },
  spec = "1.0",
}
