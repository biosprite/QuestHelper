return {
  id = "curse_of_the_empty_lord",
  title = "Curse Of The Empty Lord",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DAGGANOTH_AREA_PROJECT" },
  requirements = {
    other = {
      { text = "(QuestRequirement — unsupported)" },
      { text = "(QuestRequirement — unsupported)" },
    },
  },
  itemsRequired = {
    { id = 4657, name = "Ring of visibility" },
    {
      oneOf = { { id = 552, name = "Ghostspeak amulet" }, { id = 24135, name = "Morytania legs 2" } },
      name = "Ghostspeak amulet or Morytania legs 2 or better",
    },
    { name = "" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 x 10,000 Experience Lamp (Any skill over level 50).", "A Set of Ghostly Robes" },
  },
  sections = {
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet or Morytania legs 2 or better" },
        { id = 4657, name = "Ring of visibility" },
        { name = "" },
      },
      steps = { "talkToValdez", "talkToRennard", "talkToKharrim", "talkToLennissa", "talkToDhalak", "talkToViggora" },
      name = "Learn about the Empty Lord",
    },
  },
  shared = {
    dhalakSteps = {
      rules = {
        {
          id = "talkToDhalak",
          when = {
            {
              all = {
                { eq = 3, varbit = "SECRET_GHOST_RANDOMISER" },
                { box = { 3035, 3370, 3057, 3387, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            {
              coords = { 3054, 3384, 0 },
              kind = "object",
              name = "FAI_FALADOR_PARTY_ROOM_SPIRALSTAIRS_MIRROR",
            },
          },
          text = "Talk to the Mysterious Ghost upstairs in the Falador Party Room.",
          when = {
            { eq = 3, varbit = "SECRET_GHOST_RANDOMISER" },
          },
        },
        {
          id = "talkToDhalak",
          when = {
            {
              all = {
                { eq = 2, varbit = "SECRET_GHOST_RANDOMISER" },
                { box = { 3043, 3481, 3060, 3499, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3057, 3483, 0 }, kind = "object", name = "MONASTERYLADDER" },
          },
          text = "Talk to the Mysterious Ghost upstairs in the Edgeville Monastery.",
          when = {
            { eq = 2, varbit = "SECRET_GHOST_RANDOMISER" },
          },
        },
        { id = "talkToDhalak", when = {} },
      },
    },
    viggoraSteps = {
      rules = {
        {
          id = "talkToViggora",
          when = {
            {
              all = {
                { eq = 3, varbit = "SECRET_GHOST_RANDOMISER" },
                { box = { 3086, 9821, 3829, 10001, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3097, 3468, 0 }, kind = "object", name = "TRAPDOOR" },
            { kind = "object", name = "TRAPDOOR_OPEN" },
          },
          text = "Talk to the Mysterious Ghost in the Edgeville Wilderness Dungeon, near the Earth Warriors.",
          when = {
            { eq = 3, varbit = "SECRET_GHOST_RANDOMISER" },
          },
        },
        {
          id = "talkToViggora",
          when = {
            {
              all = {
                { eq = 2, varbit = "SECRET_GHOST_RANDOMISER" },
                { box = { 3403, 3529, 3453, 3581, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3436, 3538, 0 }, kind = "object", name = "SLAYER_STAIRS_LV1" },
          },
          text = "Talk to the Mysterious Ghost upstairs in the Slayer Tower, near the Infernal Mages.",
          when = {
            { eq = 2, varbit = "SECRET_GHOST_RANDOMISER" },
          },
        },
        {
          id = "talkToViggora",
          when = {
            {
              all = {
                { eq = 1, varbit = "SECRET_GHOST_RANDOMISER" },
                { box = { 3274, 3924, 3297, 3942, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3281, 3937, 0 }, kind = "object", name = "WILD6_SPIRALSTAIRS" },
          },
          text = "Talk to the Mysterious Ghost Viggora upstairs in the Rogues' Castle in 54 Wilderness.",
          when = {
            { eq = 1, varbit = "SECRET_GHOST_RANDOMISER" },
          },
        },
        { id = "talkToViggora", when = {} },
      },
    },
  },
  stepDefs = {
    talkToDhalak = {
      id = "talkToDhalak",
      dialog = { "Tell me your story" },
      highlights = {
        { coords = { 2556, 3445, 0 }, kind = "npc", name = "SECRET_GHOST_MAGE" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet or Morytania legs 2 or better" },
        { id = 4657, name = "Ring of visibility" },
      },
      text = "Talk to the Mysterious Ghost Dhalak.",
    },
    talkToKharrim = {
      id = "talkToKharrim",
      dialog = { "Tell me your story" },
      highlights = {
        { coords = { 2556, 3445, 0 }, kind = "npc", name = "SECRET_GHOST_MESSENGER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet or Morytania legs 2 or better" },
        { id = 4657, name = "Ring of visibility" },
      },
      text = "Talk to the Mysterious Ghost Kharrim.",
    },
    talkToLennissa = {
      id = "talkToLennissa",
      dialog = { "Tell me your story" },
      highlights = {
        { coords = { 2556, 3445, 0 }, kind = "npc", name = "SECRET_GHOST_SPY" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet or Morytania legs 2 or better" },
        { id = 4657, name = "Ring of visibility" },
      },
      text = "Talk to the Mysterious Ghost Lennissa.",
    },
    talkToRennard = {
      id = "talkToRennard",
      dialog = { "Tell me your story" },
      highlights = {
        { coords = { 2556, 3445, 0 }, kind = "npc", name = "SECRET_GHOST_THIEF" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet or Morytania legs 2 or better" },
        { id = 4657, name = "Ring of visibility" },
      },
      text = "Talk to the Mysterious Ghost Rennard.",
    },
    talkToValdez = {
      id = "talkToValdez",
      dialog = { "Tell me your story" },
      highlights = {
        { coords = { 2556, 3445, 0 }, kind = "npc", name = "SECRET_GHOST_EXPLORER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet or Morytania legs 2 or better" },
        { id = 4657, name = "Ring of visibility" },
      },
      text = "Talk to the Mysterious Ghost outside Glarial's Tomb.",
    },
    talkToViggora = {
      id = "talkToViggora",
      dialog = { "Tell me your story" },
      highlights = {
        { coords = { 2556, 3445, 0 }, kind = "npc", name = "SECRET_GHOST_SWORDSMAN" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet or Morytania legs 2 or better" },
        { id = 4657, name = "Ring of visibility" },
      },
      text = "Talk to the Mysterious Ghost Viggora.",
    },
  },
  steps = {
    {
      rules = {
        {
          ["goto"] = "viggoraSteps",
          when = {
            { eq = 1, varbit = "SECRET_GHOST5_BACKSTORY" },
          },
        },
        {
          ["goto"] = "dhalakSteps",
          when = {
            { eq = 1, varbit = "SECRET_GHOST4_BACKSTORY" },
          },
        },
        {
          id = "talkToLennissa",
          when = {
            { eq = 1, varbit = "SECRET_GHOST3_BACKSTORY" },
          },
        },
        {
          id = "talkToKharrim",
          when = {
            { eq = 1, varbit = "SECRET_GHOST2_BACKSTORY" },
          },
        },
        {
          id = "talkToRennard",
          when = {
            { eq = 1, varbit = "SECRET_GHOST1_BACKSTORY" },
          },
        },
        { id = "talkToValdez", when = {} },
      },
      trackerValue = 0,
    },
  },
  spec = "1.0",
}
