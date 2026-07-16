return {
  id = "what_lies_below",
  title = "What Lies Below",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SUROK_MAIN" },
  requirements = {
    quests = {
      { title = "Rune Mysteries" },
    },
    skills = {
      { level = 42, skill = "Mining" },
      { level = 35, skill = "Runecrafting" },
    },
  },
  enemies = {
    { name = "5 outlaws (level 32)" },
    { name = "King Roald (level 47)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "8000 Runecraft XP", "2000 Defence XP", "1 x The Beacon Ring", "Access to a shortcut to the Chaos Altar" },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
    { steps = { "killOutlaws", "bringFolderToRat" }, name = "Help Rat" },
    {
      requirements = {
        { id = 562, name = "Chaos runes", quantity = 15 },
        { name = "Access to the Chaos Altar" },
        { id = 1923, name = "Bowl" },
        { name = "Wand" },
      },
      steps = { "talkToSurok", "enterChaosAltar", "useWandOnAltar", "bringWandToSurok" },
      name = "Help Surok",
    },
    {
      steps = { "talkToRatAfterSurok", "talkToZaff", "talkToSurokToFight", "fightRoald", "talkToRatToFinish" },
      name = "Defeat Surok",
    },
  },
  stepDefs = {
    bringFolderToRat = {
      id = "bringFolderToRat",
      highlights = {
        { coords = { 3266, 3333, 0 }, kind = "npc", name = "SUROK_RAT" },
      },
      requires = {
        { id = 11007, name = "Full folder" },
      },
      substeps = {
        { id = "talkToRatAfterFolder" },
      },
      text = "Return to Rat Burgiss south of Varrock.",
    },
    bringWandToSurok = {
      id = "bringWandToSurok",
      dialog = { "I have the things you wanted!" },
      highlights = {
        { coords = { 3211, 3493, 0 }, kind = "npc", name = "SUROK_SUROK" },
      },
      requires = {
        { id = 11013, name = "Infused wand" },
        { id = 1923, name = "Bowl" },
      },
      text = "Return to Surok Magis in the Varrock Library with the wand and a bowl.",
    },
    enterChaosAltar = {
      id = "enterChaosAltar",
      requires = {
        { name = "Wand" },
        { id = 562, name = "Chaos runes", quantity = 15 },
        { name = "Access to the Chaos Altar" },
      },
      text = "Travel to the chaos altar with the wand and 15 chaos runes. You can either enter with a chaos talisman, or use the abyss.",
    },
    fightRoald = {
      id = "fightRoald",
      highlights = {
        { coords = { 3211, 3493, 0 }, kind = "npc", name = "SUROK_KING" },
      },
      requires = {
        { id = 11014, name = "Beacon ring" },
      },
      text = "Fight King Roald. When he's at 1hp, right-click operate the beacon ring.",
    },
    killOutlaws = {
      id = "killOutlaws",
      highlights = {
        { coords = { 3118, 3472, 0 }, kind = "npc", name = "SUROK_OUTLAW1" },
        { kind = "npc", name = "SUROK_OUTLAW2" },
        { kind = "npc", name = "SUROK_OUTLAW3" },
        { kind = "npc", name = "SUROK_OUTLAW4" },
        { kind = "npc", name = "SUROK_OUTLAW5" },
        { kind = "npc", name = "SUROK_OUTLAW6" },
        { kind = "npc", name = "SUROK_OUTLAW7" },
        { kind = "npc", name = "SUROK_OUTLAW8" },
        { kind = "npc", name = "SUROK_OUTLAW9" },
        { kind = "npc", name = "SUROK_OUTLAW10" },
      },
      requires = {
        { id = 11003, name = "Folder" },
        { id = 11008, name = "Rat's paper", quantity = 5 },
      },
      text = "Go to the Bandits west of the Grand Exchange and kill 5 for intel. Put the intel into the folder Rat gave you.",
    },
    talkToRatAfterFolder = {
      id = "talkToRatAfterFolder",
      highlights = {
        { coords = { 3266, 3333, 0 }, kind = "npc", name = "SUROK_RAT" },
      },
      text = "Return to Rat Burgiss south of Varrock.",
    },
    talkToRatAfterSurok = {
      id = "talkToRatAfterSurok",
      dialog = { "Yes! I have a letter for you." },
      highlights = {
        { coords = { 3266, 3333, 0 }, kind = "npc", name = "SUROK_RAT" },
      },
      requires = {
        { id = 11010, name = "Surok's letter" },
      },
      text = "Return to Rat Burgiss south of Varrock.",
    },
    talkToRatAfterSurokNoLetter = {
      id = "talkToRatAfterSurokNoLetter",
      highlights = {
        { coords = { 3266, 3333, 0 }, kind = "npc", name = "SUROK_RAT" },
      },
      text = "Return to Rat Burgiss south of Varrock.",
    },
    talkToRatToFinish = {
      id = "talkToRatToFinish",
      highlights = {
        { coords = { 3266, 3333, 0 }, kind = "npc", name = "SUROK_RAT" },
      },
      text = "Return to Rat Burgiss south of Varrock to finish the quest.",
    },
    talkToSurok = {
      id = "talkToSurok",
      highlights = {
        { coords = { 3211, 3493, 0 }, kind = "npc", name = "SUROK_SUROK" },
      },
      requires = {
        { id = 11009, name = "Letter to Surok" },
      },
      substeps = {
        { id = "talkToSurokNoLetter" },
      },
      text = "Talk to Surok Magis in the Varrock Library.",
    },
    talkToSurokNoLetter = {
      id = "talkToSurokNoLetter",
      dialog = { "Go on, then!", "Go on then!" },
      highlights = {
        { coords = { 3211, 3493, 0 }, kind = "npc", name = "SUROK_SUROK_TYPE1" },
      },
      text = "Talk to Surok Magis in the Varrock Library.",
    },
    talkToSurokToFight = {
      id = "talkToSurokToFight",
      dialog = { "Bring it on!" },
      highlights = {
        { coords = { 3211, 3493, 0 }, kind = "npc", name = "SUROK_SUROK_TYPE2" },
      },
      requires = {
        { id = 11014, name = "Beacon ring" },
      },
      text = "Prepare to fight King Roald (level 47), then go talk to Surok Magis in the Varrock Library.",
    },
    talkToZaff = {
      id = "talkToZaff",
      dialog = { "Rat Burgiss sent me!" },
      highlights = {
        { coords = { 3202, 3434, 0 }, kind = "npc", name = "ZAFF" },
      },
      text = "Talk to Zaff in the Varrock staff shop.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes.", "Shall I get them back for you?", "Of course! Tell me what you need me to do." },
      highlights = {
        { coords = { 3266, 3333, 0 }, kind = "npc", name = "SUROK_RAT" },
      },
      text = "Talk to Rat Burgiss south of Varrock.",
    },
    useWandOnAltar = {
      id = "useWandOnAltar",
      highlights = {
        { coords = { 2271, 4842, 0 }, kind = "object", name = "CHAOS_ALTAR" },
      },
      requires = {
        { name = "Wand" },
        { id = 562, name = "Chaos runes", quantity = 15 },
      },
      text = "Use the wand on the chaos altar.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "topStep", trackerValue = 5 },
    {
      rules = {
        {
          id = "bringFolderToRat",
          when = {
            { has = 11007 },
          },
        },
        { id = "killOutlaws", when = {} },
      },
      trackerValue = 10,
    },
    { id = "talkToRatAfterFolder", trackerValue = 20 },
    { id = "talkToSurok", trackerValue = 25 },
    { id = "talkToSurokNoLetter", trackerValue = 30 },
    { id = "talkToSurokNoLetter", trackerValue = 40 },
    { id = "talkToSurokNoLetter", trackerValue = 45 },
    { id = "talkToSurokNoLetter", trackerValue = 46 },
    {
      rules = {
        {
          id = "useWandOnAltar",
          when = {
            { box = { 2245, 4823, 2299, 4860, 0 } },
          },
        },
        { id = "enterChaosAltar", when = {} },
      },
      trackerValue = 50,
    },
    { id = "bringWandToSurok", trackerValue = 55 },
    { id = "talkToRatAfterSurok", trackerValue = 60 },
    { id = "talkToRatAfterSurok", trackerValue = 61 },
    { id = "talkToRatAfterSurokNoLetter", trackerValue = 70 },
    { id = "talkToRatAfterSurokNoLetter", trackerValue = 71 },
    { id = "talkToRatAfterSurokNoLetter", trackerValue = 72 },
    { id = "talkToZaff", trackerValue = 80 },
    { id = "talkToZaff", trackerValue = 81 },
    {
      rules = {
        {
          id = "fightRoald",
          when = {
            { eq = 2, varbit = "MINIMAP_STATE" },
          },
        },
        { id = "talkToSurokToFight", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "fightRoald",
          when = {
            { eq = 2, varbit = "MINIMAP_STATE" },
          },
        },
        { id = "talkToSurokToFight", when = {} },
      },
      trackerValue = 115,
    },
    {
      rules = {
        {
          id = "fightRoald",
          when = {
            { eq = 2, varbit = "MINIMAP_STATE" },
          },
        },
        { id = "talkToSurokToFight", when = {} },
      },
      trackerValue = 120,
    },
    { id = "talkToRatToFinish", trackerValue = 140 },
  },
  spec = "1.0",
}
