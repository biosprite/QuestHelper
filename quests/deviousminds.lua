return {
  id = "devious_minds",
  title = "Devious Minds",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DEVIOUS_BASE" },
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Wanted" },
      { title = "Troll Stronghold" },
      { title = "Dorics Quest" },
      { title = "Enter The Abyss" },
    },
    skills = {
      { boostable = true, level = 65, skill = "Smithing" },
      { level = 50, skill = "Runecrafting" },
      { boostable = true, level = 50, skill = "Fletching" },
    },
  },
  itemsRequired = {
    { id = 45484, name = "Mithril 2h Sword" },
    { id = 1777, name = "Bow String" },
    { name = "Large/Colossal Pouch (non-degraded)" },
  },
  recommended = {
    items = {
      { id = 14759, name = "Falador Teleports", quantity = 2 },
      { id = 19480, name = "Lumberyard Teleports", quantity = 3 },
      { id = 1704, name = "Amulet of Glory (Teleports to Port Sarim and Edgeville)" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "5000 Fletching XP", "5000 Runecraft XP", "6500 Smithing XP" },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
    {
      requirements = {
        { id = 45484, name = "Mithril 2h Sword" },
        { id = 1777, name = "Bow String" },
      },
      steps = { "makeBlade", "makeBowSword" },
      name = "Making the Bow-sword",
    },
    {
      requirements = {
        { name = "Large/Colossal Pouch (non-degraded)" },
      },
      steps = { "talkToMonk2", "makeIllumPouch", "teleToAbyss", "enterLawRift", "leaveLawAltar", "usePouchOnAltar" },
      name = "A Gift for Entrana",
    },
    { steps = { "gotoDeadMonk", "talkToHighPriest", "talkToSirTiffy" }, name = "Surprise!" },
  },
  stepDefs = {
    enterLawRift = {
      id = "enterLawRift",
      highlights = {
        { coords = { 3049, 4839, 0 }, kind = "object", name = "ABYSS_EXIT_TO_LAW" },
      },
      requires = {
        { name = "Illuminated Pouch" },
        { id = -1, name = "Banked all equipment and weapons", quantity = -1 },
      },
      text = "Enter the central area through a gap/passage/eyes. Enter the Law Rift.",
    },
    gotoDeadMonk = {
      id = "gotoDeadMonk",
      highlights = {
        { coords = { 3406, 3494, 0 }, kind = "npc", name = "DEVIOUS_MONK_DEAD_VISABLE" },
      },
      text = "Go back to the monk near Paterdomus temple and search the dead monk's body.",
    },
    leaveLawAltar = {
      id = "leaveLawAltar",
      highlights = {
        { coords = { 2464, 4817, 0 }, kind = "object", name = "LAWTEMPLE_EXIT_PORTAL" },
      },
      requires = {
        { name = "Illuminated Pouch" },
        { id = -1, name = "Banked all equipment and weapons", quantity = -1 },
      },
      text = "Enter the portal to leave the Law Altar.",
    },
    makeBlade = {
      id = "makeBlade",
      highlights = {
        { coords = { 2953, 3452, 0 }, kind = "object", name = "DEVIOUS_WHETSTONE" },
        { id = 45484, kind = "item" },
      },
      requires = {
        { id = 45484, name = "Mithril 2h Sword" },
      },
      text = "Use the Mithril 2H sword on Doric's Whetstone. (Doric is located north of Falador).",
    },
    makeBowSword = {
      id = "makeBowSword",
      requires = {
        { id = 1777, name = "Bow String" },
        { name = "Slender Blade" },
      },
      text = "Use the bow-string on the Slender blade to make the Bow-sword.",
    },
    makeIllumPouch = {
      id = "makeIllumPouch",
      requires = {
        { id = 6902, name = "Orb" },
        { name = "Large/Colossal Pouch (non-degraded)" },
      },
      text = "Use the Orb on the Large/Colossal Pouch. You will also be going to Entrana via the Abyss, so you must bank all combat gear.",
    },
    talkToEntranaMonk = {
      id = "talkToEntranaMonk",
      highlights = {
        { coords = { 3045, 3236, 0 }, kind = "npc", name = "SHIPMONK" },
      },
      requires = {
        { id = -1, name = "Banked all equipment and weapons", quantity = -1 },
      },
      text = "Talk to the Monk of Entrana to go to Entrana.",
    },
    talkToHighPriest = {
      id = "talkToHighPriest",
      highlights = {
        { coords = { 2851, 3349, 0 }, kind = "npc", name = "HIGH_PRIEST_OF_ENTRANA" },
      },
      substeps = {
        { id = "useGangPlank" },
        { id = "talkToEntranaMonk" },
      },
      text = "Talk to the High Priest in the Entrana Church (Rat Pits Port Sarim Minigame teleport is the closest teleport).",
    },
    talkToMonk2 = {
      id = "talkToMonk2",
      dialog = { "Yep, got it right here for you." },
      highlights = {
        { coords = { 3406, 3494, 0 }, kind = "npc", name = "DEVIOUS_MONK_HOODED_VISABLE" },
      },
      requires = {
        { name = "Bow Sword" },
      },
      text = "Return to the monk near the Paterdomus temple with the bow-sword.",
    },
    talkToSirTiffy = {
      id = "talkToSirTiffy",
      dialog = { "Devious Minds." },
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      text = "Talk to Sir Tiffy Cashien in Falador park to complete the quest.",
    },
    teleToAbyss = {
      id = "teleToAbyss",
      highlights = {
        { coords = { 3106, 3556, 0 }, kind = "npc", name = "RCU_ZAMMY_MAGE1_EDGE" },
      },
      requires = {
        { name = "Illuminated Pouch" },
        { id = -1, name = "Banked all equipment and weapons", quantity = -1 },
      },
      text = "Teleport with the Mage of Zamorak IN THE WILDERNESS (other players can attack you here) to the Abyss. You will be attacked by monsters upon entering, and your prayer drained to 0!",
    },
    topStep = {
      id = "topStep",
      dialog = { "Sure thing, what do you need?" },
      highlights = {
        { coords = { 3406, 3494, 0 }, kind = "npc", name = "DEVIOUS_MONK_HOODED_VISABLE" },
      },
      text = "Start by talking to the Monk outside the Paterdomus temple, east of Varrock.",
    },
    useGangPlank = {
      id = "useGangPlank",
      highlights = {
        { coords = { 2834, 3333, 1 }, kind = "object", name = "SHIP_FROM_ENTRANA_OFF" },
      },
      text = "Use the gangplank to disembark the boat.",
    },
    usePouchOnAltar = {
      id = "usePouchOnAltar",
      highlights = {
        { coords = { 2853, 3349, 0 }, kind = "object", name = "DEVIOUS_ALTAR" },
      },
      requires = {
        { name = "Illuminated Pouch" },
      },
      text = "Use the illuminated pouch on the Altar in the Entrana Church.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToMonk2",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "makeBowSword",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "makeBlade", when = {} },
      },
      trackerValue = 10,
    },
    { id = "talkToMonk2", trackerValue = 20 },
    {
      rules = {
        {
          id = "usePouchOnAltar",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2799, 3330, 2880, 3393, 0 } },
              },
            },
          },
        },
        {
          id = "leaveLawAltar",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2429, 4801, 2480, 4850, 0 } },
              },
            },
          },
        },
        {
          id = "enterLawRift",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3005, 4800, 3070, 4860, 0 } },
              },
            },
          },
        },
        {
          id = "teleToAbyss",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "makeIllumPouch", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "usePouchOnAltar",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2799, 3330, 2880, 3393, 0 } },
              },
            },
          },
        },
        {
          id = "leaveLawAltar",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2429, 4801, 2480, 4850, 0 } },
              },
            },
          },
        },
        {
          id = "enterLawRift",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3005, 4800, 3070, 4860, 0 } },
              },
            },
          },
        },
        {
          id = "teleToAbyss",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "makeIllumPouch", when = {} },
      },
      trackerValue = 40,
    },
    { id = "gotoDeadMonk", trackerValue = 50 },
    {
      rules = {
        {
          id = "talkToHighPriest",
          when = {
            { box = { 2799, 3330, 2880, 3393, 0 } },
          },
        },
        {
          id = "useGangPlank",
          when = {
            { box = { 2824, 3328, 2841, 3333, 1 } },
          },
        },
        { id = "talkToEntranaMonk", when = {} },
      },
      trackerValue = 60,
    },
    { id = "talkToSirTiffy", trackerValue = 70 },
  },
  spec = "1.0",
}
