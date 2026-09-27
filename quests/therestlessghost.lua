return {
  id = "the_restless_ghost",
  title = "The Restless Ghost",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "RESTLESS_GHOST_CONTROL" },
  recommended = {
    items = {
      { id = "POH_TABLET_LUMBRIDGETELEPORT", name = "Lumbridge teleports", quantity = 2 },
      { name = "Lumbridge lodestone (alternative to teleport tablets)" },
    },
  },
  enemies = {
    { name = "A skeleton (level 13) you can run away from" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1125 Prayer XP", "1 x Ghostspeak amulet" },
  },
  sections = {
    { steps = { "talkToAereck" }, name = "Talk to Father Aereck" },
    { steps = { "talkToUrhney" }, name = "Get a ghostspeak amulet" },
    { steps = { "openCoffin", "searchCoffin", "speakToGhost" }, name = "Talk to the ghost" },
    {
      steps = { "enterWizardsTowerBasement", "searchAltarAndRun", "exitWizardsTowerBasement", "openCoffinToPutSkullIn", "putSkullInCoffin" },
      name = "Return the ghost's skull",
    },
  },
  stepDefs = {
    enterWizardsTowerBasement = {
      id = "enterWizardsTowerBasement",
      highlights = {
        { coords = { 3104, 3162, 0 }, kind = "object", name = "WIZARDS_TOWER_LADDERTOP" },
      },
      text = "Enter the Wizards' Tower basement, south of Draynor village.",
    },
    exitWizardsTowerBasement = {
      id = "exitWizardsTowerBasement",
      highlights = {
        { coords = { 3103, 9576, 0 }, kind = "object", name = "WIZARDS_TOWER_LADDERTOP" },
      },
      requires = {
        { id = 553, name = "Ghost's skull" },
      },
      text = "Leave the basement.",
    },
    openCoffin = {
      id = "openCoffin",
      highlights = {
        { coords = { 3250, 3193, 0 }, kind = "object", name = "RESTLESS_GHOST_COFFIN_CLOSED" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Open the coffin in the Lumbridge Graveyard to spawn the ghost.",
    },
    openCoffinToPutSkullIn = {
      id = "openCoffinToPutSkullIn",
      highlights = {
        { coords = { 3250, 3193, 0 }, kind = "object", name = "RESTLESS_GHOST_COFFIN_CLOSED" },
      },
      requires = {
        { id = 553, name = "Ghost's skull" },
      },
      text = "Open the ghost's coffin in the Lumbridge graveyard.",
    },
    putSkullInCoffin = {
      id = "putSkullInCoffin",
      highlights = {
        { coords = { 3250, 3193, 0 }, kind = "object", name = "RESTLESS_GHOST_COFFIN_OPEN" },
      },
      requires = {
        { id = 553, name = "Ghost's skull" },
      },
      text = "Search the coffin to put the skull back and finish the quest.",
    },
    searchAltarAndRun = {
      id = "searchAltarAndRun",
      highlights = {
        { coords = { 3120, 9567, 0 }, kind = "object", name = "RESTLESS_GHOST_ALTAR" },
      },
      text = "Search the Altar. A skeleton (level 13) will appear and attack you, but you can just run away.",
    },
    searchCoffin = {
      id = "searchCoffin",
      highlights = {
        { coords = { 3250, 3193, 0 }, kind = "object", name = "RESTLESS_GHOST_COFFIN_OPEN" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Search the coffin in the Lumbridge Graveyard to spawn the ghost.",
    },
    speakToGhost = {
      id = "speakToGhost",
      dialog = {
        "Yep, now tell me what the problem is.",
        "Yep, clever aren't I?.",
        "Yes, ok. Do you know WHY you're a ghost?",
        "Yes, ok. Do you know why you're a ghost?",
      },
      highlights = {
        { coords = { 3250, 3195, 0 }, kind = "npc", name = "GHOSTX" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Speak to the Ghost that appears whilst wearing your Ghostspeak Amulet.",
    },
    talkToAereck = {
      id = "talkToAereck",
      dialog = { "I'm looking for a quest!", "Yes." },
      highlights = {
        { coords = { 3243, 3206, 0 }, kind = "npc", name = "FATHER_AERECK" },
      },
      text = "Talk to Father Aereck in the Lumbridge Church.",
    },
    talkToUrhney = {
      id = "talkToUrhney",
      dialog = { "Father Aereck sent me to talk to you.", "He's got a ghost haunting his graveyard." },
      highlights = {
        { coords = { 3147, 3175, 0 }, kind = "npc", name = "FATHER_URHNEY" },
      },
      text = "Talk to Father Urhney, west of the Lumbridge Swamp.",
    },
  },
  steps = {
    { id = "talkToAereck", trackerValue = 0 },
    { id = "talkToUrhney", trackerValue = 1 },
    {
      rules = {
        {
          id = "speakToGhost",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchCoffin",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "openCoffin", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "searchAltarAndRun",
          when = {
            { box = { 3094, 9553, 3125, 9582, 0 } },
          },
        },
        { id = "enterWizardsTowerBasement", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "exitWizardsTowerBasement",
          when = {
            {
              all = {
                { box = { 3094, 9553, 3125, 9582, 0 } },
                { eq = 1, varbit = "RESTLESS_GHOST_ALTAR_VAR" },
              },
            },
          },
        },
        {
          id = "putSkullInCoffin",
          when = {
            {
              all = {
                { eq = 1, varbit = "RESTLESS_GHOST_ALTAR_VAR" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openCoffinToPutSkullIn",
          when = {
            { eq = 1, varbit = "RESTLESS_GHOST_ALTAR_VAR" },
          },
        },
        {
          id = "searchAltarAndRun",
          when = {
            { box = { 3094, 9553, 3125, 9582, 0 } },
          },
        },
        { id = "enterWizardsTowerBasement", when = {} },
      },
      trackerValue = 4,
    },
  },
  spec = "1.0",
}
