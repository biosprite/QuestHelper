return {
  id = "the_generals_shadow",
  title = "The Generals Shadow",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SHADOW_MAJ" },
  requirements = {
    quests = {
      { title = "Curse Of The Empty Lord" },
      { title = "Fight Arena" },
    },
  },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 40 },
    { id = 6109, name = "Ghostly hood" },
    { id = 6107, name = "Ghostly robe (top)" },
    { id = 6108, name = "Ghostly robe (bottom)" },
    { id = 6110, name = "Ghostly gloves" },
    { id = 6106, name = "Ghostly boots" },
    { id = 6111, name = "Ghostly cloak" },
    { id = 4657, name = "Ring of visibility" },
    { id = 552, name = "Ghostspeak amulet" },
    { id = -1, name = "Combat gear", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 18812, name = "Teleports to Rellekka", quantity = 3 },
      { id = -1, name = "Necklace of Passage, or a teleport to Tree Gnome Stronghold" },
      { name = "Teleport to Al Kharid" },
      { name = "Teleport to Tai Bwo Wannai" },
      { name = "Teleport to Draynor Manor" },
      { id = 14763, name = "Teleport to Seer's Village" },
      { name = "Teleport to Fishing Guild" },
    },
  },
  rewards = { questPoints = 0, experience = {}, other = { "2000 Slayer XP", "1 x The Shadow Sword" } },
  sections = {
    {
      requirements = {
        { name = "Ghostly robes" },
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
        { id = 995, name = "Coins", quantity = 40 },
      },
      steps = { "topStep", "talkToSeer", "talkToKhazardAfterSeer" },
      name = "Proving your Sin",
    },
    {
      requirements = {
        { name = "Ghostly robes" },
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      steps = { "talkToGnomeScout", "talkToFaladorScout", "talkToShantayScout", "talkToKaramjaScout", "talkToKhazardAfterScouts" },
      name = "Finding the Scouts",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 10857, name = "Severed leg" },
      },
      steps = { "enterCave", "enterCrack", "killBouncer" },
      name = "Defeat Bouncer",
    },
  },
  stepDefs = {
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 2624, 3393, 0 }, kind = "object", name = "MCANNONCAVE" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 10857, name = "Severed leg" },
      },
      text = "Enter the cave south east of the Fishing Guild. Be prepared to fight Bouncer (level 160).",
    },
    enterCrack = {
      id = "enterCrack",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2617, 9827, 0 }, kind = "object", name = "SHADOW_MAJ_CRACK" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 10857, name = "Severed leg" },
      },
      text = "Enter the crack in the north east of the caves.",
    },
    goUpToSeer = {
      id = "goUpToSeer",
      highlights = {
        { coords = { 2699, 3476, 0 }, kind = "object", name = "KR_LADDER_DIRECTIONAL" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 40 },
      },
      text = "Talk to the Sin Seer in Seers' Village.",
    },
    killBouncer = {
      id = "killBouncer",
      highlights = {
        { coords = { 8969, 2184, 0 }, kind = "npc", name = "SHADOW_MAJ_BOUNCER" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 10857, name = "Severed leg" },
      },
      text = "Kill Bouncer. You cannot use prayers.",
    },
    talkToFaladorScout = {
      id = "talkToFaladorScout",
      highlights = {
        { coords = { 3073, 3336, 0 }, kind = "npc", name = "SHADOW_MAJ_SCOUT3" },
      },
      requires = {
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to the scout west of Draynor Manor.",
    },
    talkToGnomeScout = {
      id = "talkToGnomeScout",
      highlights = {
        { coords = { 2458, 3358, 0 }, kind = "npc", name = "SHADOW_MAJ_SCOUT2" },
      },
      requires = {
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to the scout near The Outpost, south of the Tree Gnome Stronghold.",
    },
    talkToKaramjaScout = {
      id = "talkToKaramjaScout",
      highlights = {
        { coords = { 2825, 3053, 0 }, kind = "npc", name = "SHADOW_MAJ_SCOUT1" },
      },
      requires = {
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to the scout south east of Tai Bwo Wannai.",
    },
    talkToKhazardAfterNote = {
      id = "talkToKhazardAfterNote",
      highlights = {
        { coords = { 2718, 3628, 0 }, kind = "npc", name = "SHADOW_MAJ_KHAZARD" },
      },
      requires = {
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Return to General Khazard south east of Rellekka.",
    },
    talkToKhazardAfterScouts = {
      id = "talkToKhazardAfterScouts",
      highlights = {
        { coords = { 2718, 3628, 0 }, kind = "npc", name = "SHADOW_MAJ_KHAZARD" },
      },
      requires = {
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Return to General Khazard south east of Rellekka.",
    },
    talkToKhazardAfterSeer = {
      id = "talkToKhazardAfterSeer",
      highlights = {
        { coords = { 2718, 3628, 0 }, kind = "npc", name = "SHADOW_MAJ_KHAZARD" },
      },
      requires = {
        { id = 10856, name = "Sin seer's note" },
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Return to General Khazard south east of Rellekka.",
    },
    talkToSeer = {
      id = "talkToSeer",
      dialog = { "Bribe", "Here's the money." },
      highlights = {
        { coords = { 2702, 3473, 1 }, kind = "npc", name = "SHADOW_MAJ_SEER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 40 },
      },
      substeps = {
        { id = "goUpToSeer" },
      },
      text = "Talk to the Sin Seer in Seers' Village.",
    },
    talkToShantayScout = {
      id = "talkToShantayScout",
      highlights = {
        { coords = { 3304, 3084, 0 }, kind = "npc", name = "SHADOW_MAJ_SCOUT4" },
      },
      requires = {
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to the scout south of the Shantay Pass.",
    },
    topStep = {
      id = "topStep",
      dialog = { "I just have one of those faces.", "I'm a very trustworthy person." },
      highlights = {
        { coords = { 2718, 3628, 0 }, kind = "npc", name = "SHADOW_MAJ_KHAZARD" },
      },
      requires = {
        { id = 6109, name = "Ghostly hood" },
        { id = 6107, name = "Ghostly robe (top)" },
        { id = 6108, name = "Ghostly robe (bottom)" },
        { id = 6111, name = "Ghostly cloak" },
        { id = 6106, name = "Ghostly boots" },
        { id = 6110, name = "Ghostly gloves" },
        { id = 4657, name = "Ring of visibility" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to General Khazard south east of Rellekka.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToKhazardAfterNote",
          when = {
            { eq = 2, varbit = "SHADOW_MAJ_SEER" },
          },
        },
        {
          id = "talkToKhazardAfterSeer",
          when = {
            { has = 10856 },
          },
        },
        {
          id = "talkToSeer",
          when = {
            { box = { 2680, 3460, 2740, 3490, 1 } },
          },
        },
        { id = "goUpToSeer", when = {} },
      },
      trackerValue = 5,
    },
    { id = "talkToKhazardAfterNote", trackerValue = 10 },
    {
      rules = {
        {
          id = "talkToKaramjaScout",
          when = {
            {
              all = {
                { eq = 1, varbit = "SHADOW_MAJ_SCOUT2" },
                { eq = 1, varbit = "SHADOW_MAJ_SCOUT3" },
                { eq = 1, varbit = "SHADOW_MAJ_SCOUT4" },
              },
            },
          },
        },
        {
          id = "talkToShantayScout",
          when = {
            {
              all = {
                { eq = 1, varbit = "SHADOW_MAJ_SCOUT2" },
                { eq = 1, varbit = "SHADOW_MAJ_SCOUT3" },
              },
            },
          },
        },
        {
          id = "talkToFaladorScout",
          when = {
            { eq = 1, varbit = "SHADOW_MAJ_SCOUT2" },
          },
        },
        { id = "talkToGnomeScout", when = {} },
      },
      trackerValue = 15,
    },
    { id = "talkToKhazardAfterScouts", trackerValue = 20 },
    {
      rules = {
        {
          id = "killBouncer",
          when = {
            { box = { 1756, 4697, 1767, 4713, 0 } },
          },
        },
        {
          id = "enterCrack",
          when = {
            { box = { 2560, 9792, 2623, 9855, 0 } },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 25,
    },
  },
  spec = "1.0",
}
