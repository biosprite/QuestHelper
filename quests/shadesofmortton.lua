return {
  id = "shades_of_mortton",
  title = "Shades Of Mortton",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MORTTONQUEST" },
  requirements = {
    quests = {
      { title = "Priest In Peril" },
    },
    skills = {
      { level = 20, skill = "Crafting" },
      { boostable = true, level = 15, skill = "Herblore" },
      { level = 5, skill = "Firemaking" },
    },
  },
  itemsRequired = {
    { id = 95, name = "Tarromin potion (unf)", quantity = 2 },
    { id = 590, name = "Tinderbox" },
    { id = 1511, name = "A log whose pyre version you can burn" },
    { id = 592, name = "Ashes", quantity = 2 },
    {
      id = 995,
      name = "Coins for building materials, or 18000 if you want to buy a Flamtaer hammer",
      quantity = 5000,
    },
    { oneOf = { { id = 2347, name = "Hammer" }, { id = 3678, name = "Flamtaer Hammer" } }, name = "Hammer or Flamtaer Hammer" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { name = "A Mort'ton teleport or Barrows teleport tablet" },
      { name = "Food", quantity = -1 },
      { id = 3678, name = "Flamtaer hammer" },
      { id = 39367, name = "Flamtaer bracelet" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "3 Quest Points", "2000 Crafting XP", "2000 Herblore XP", "Ability to play the Shades of Mort'ton Minigame" },
  },
  sections = {
    {
      requirements = {
        { id = 95, name = "Tarromin potion (unf)", quantity = 2 },
        { id = 592, name = "Ashes", quantity = 2 },
        { id = 590, name = "Tinderbox" },
        { id = 1511, name = "A log whose pyre version you can burn" },
        {
          id = 995,
          name = "Coins for building materials, or 18000 if you want to buy a Flamtaer hammer",
          quantity = 5000,
        },
        { id = 2347, name = "Hammer or Flamtaer Hammer" },
      },
      steps = { "searchShelf", "readDiary", "addAshes" },
      name = "Investigating the town",
    },
    {
      requirements = {
        { id = 3414, name = "Serum 207" },
        { id = 590, name = "Tinderbox" },
        { id = 1511, name = "A log whose pyre version you can burn" },
        {
          id = 995,
          name = "Coins for building materials, or 18000 if you want to buy a Flamtaer hammer",
          quantity = 5000,
        },
        { id = 2347, name = "Hammer or Flamtaer Hammer" },
      },
      steps = { "use207OnRazmire", "talkToRazmire", "kill5Shades", "use207OnRazmireAgain", "talkToRazmireAgain" },
      name = "Helping Razmire",
    },
    {
      requirements = {
        { id = 3414, name = "Serum 207" },
        { id = 590, name = "Tinderbox" },
        { id = 1511, name = "A log whose pyre version you can burn" },
        {
          id = 995,
          name = "Coins for building materials, or 18000 if you want to buy a Flamtaer hammer",
          quantity = 5000,
        },
        { id = 2347, name = "Hammer or Flamtaer Hammer" },
      },
      steps = {
        "use207OnUlsquire",
        "talkToUlsquire",
        "talkToUlsquireAgain",
        "repairTemple",
        "lightAltar",
        "repairTo20Sanctity",
        "useOilOnFlame",
        "use207OnFlame",
        "useOilOnLog",
        "burnCorpse",
        "use208OnRazmire",
        "use208OnUlsquire",
        "talkToUlsquireToFinish",
      },
      name = "Helping Ulsquire",
    },
  },
  stepDefs = {
    addAshes = {
      id = "addAshes",
      requires = {
        { id = 95, name = "Tarromin potion (unf)" },
        { id = 592, name = "Ashes" },
      },
      text = "Add ashes to a tarromin potion (unf).",
    },
    burnCorpse = {
      id = "burnCorpse",
      highlights = {
        { coords = { 3507, 3277, 0 }, kind = "object", name = "TEMPLE_PYRE" },
      },
      requires = {
        { name = "A pyre log you can burn" },
        { id = 3396, name = "Loar remains" },
      },
      text = "Use the pyre log in a funeral pyre, then a loar remain. Finally, burn it.",
    },
    kill1Shades = {
      id = "kill1Shades",
      highlights = {
        { coords = { 3488, 3287, 0 }, kind = "npc", name = "SHADESHADOW_LEVEL1" },
        { kind = "npc", name = "SHADE_LEVEL1" },
      },
      requires = {
        { id = 3396, name = "Loar remains", quantity = 5 },
      },
      text = "Kill 1 Loar Shades and pick up their remains.",
    },
    kill2Shades = {
      id = "kill2Shades",
      highlights = {
        { coords = { 3488, 3287, 0 }, kind = "npc", name = "SHADESHADOW_LEVEL1" },
        { kind = "npc", name = "SHADE_LEVEL1" },
      },
      requires = {
        { id = 3396, name = "Loar remains", quantity = 5 },
      },
      text = "Kill 2 Loar Shades and pick up their remains.",
    },
    kill3Shades = {
      id = "kill3Shades",
      highlights = {
        { coords = { 3488, 3287, 0 }, kind = "npc", name = "SHADESHADOW_LEVEL1" },
        { kind = "npc", name = "SHADE_LEVEL1" },
      },
      requires = {
        { id = 3396, name = "Loar remains", quantity = 5 },
      },
      text = "Kill 3 Loar Shades and pick up their remains.",
    },
    kill4Shades = {
      id = "kill4Shades",
      highlights = {
        { coords = { 3488, 3287, 0 }, kind = "npc", name = "SHADESHADOW_LEVEL1" },
        { kind = "npc", name = "SHADE_LEVEL1" },
      },
      requires = {
        { id = 3396, name = "Loar remains", quantity = 5 },
      },
      text = "Kill 4 Loar Shades and pick up their remains.",
    },
    kill5Shades = {
      id = "kill5Shades",
      highlights = {
        { coords = { 3488, 3287, 0 }, kind = "npc", name = "SHADESHADOW_LEVEL1" },
        { kind = "npc", name = "SHADE_LEVEL1" },
      },
      requires = {
        { id = 3396, name = "Loar remains", quantity = 5 },
      },
      substeps = {
        { id = "kill1Shades" },
        { id = "kill2Shades" },
        { id = "kill3Shades" },
        { id = "kill4Shades" },
      },
      text = "Kill 5 Loar Shades and pick up their remains.",
    },
    lightAltar = {
      id = "lightAltar",
      highlights = {
        { coords = { 3506, 3316, 0 }, kind = "object", name = "TEMPLEFIRE_ALTAR_NOFIRE" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light the fire altar",
    },
    readDiary = {
      id = "readDiary",
      requires = {
        { name = "Diary" },
      },
      text = "Read the diary.",
    },
    repairTemple = {
      id = "repairTemple",
      highlights = {
        { coords = { 3506, 3316, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3428, name = "Olive oil" },
        { id = 3414, name = "Serum 207" },
        { id = 2347, name = "Hammer or Flamtaer Hammer" },
        { id = 3420, name = "Limestone brick", quantity = 5 },
        { id = 8837, name = "Timber beam", quantity = 5 },
        { id = 1941, name = "Swamp paste", quantity = 25 },
      },
      text = "Repair the temple north east of Mort'ton. Do this on World 377 to make it faster and easier.",
    },
    repairTo20Sanctity = {
      id = "repairTo20Sanctity",
      highlights = {
        { coords = { 3506, 3316, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3428, name = "Olive oil" },
        { id = 3414, name = "Serum 207" },
        { id = 2347, name = "Hammer or Flamtaer Hammer" },
        { id = 3420, name = "Limestone brick", quantity = 5 },
        { id = 8837, name = "Timber beam", quantity = 5 },
        { id = 1941, name = "Swamp paste", quantity = 25 },
      },
      text = "Keep repairing the temple until 20 sanctity.",
    },
    searchShelf = {
      id = "searchShelf",
      highlights = {
        { coords = { 3481, 3279, 0 }, kind = "object", name = "SHADES_EXPERIMENTSHELF" },
      },
      text = "Search the shelf in the south building of Mort'ton.",
    },
    talkToRazmire = {
      id = "talkToRazmire",
      dialog = { "What are all these shadowy creatures?", "Yes, I'll dispatch those dark and evil creatures." },
      highlights = {
        { coords = { 3488, 3296, 0 }, kind = "npc", name = "RAZMIRE_KEELGAN_AFFLICTED" },
        { kind = "npc", name = "RAZMIRE_KEELGAN" },
      },
      requires = {
        { id = 3414, name = "Serum 207" },
      },
      text = "Talk to Razmire in the north of Mort'ton.",
    },
    talkToRazmireAgain = {
      id = "talkToRazmireAgain",
      highlights = {
        { coords = { 3488, 3296, 0 }, kind = "npc", name = "RAZMIRE_KEELGAN_AFFLICTED" },
        { kind = "npc", name = "RAZMIRE_KEELGAN" },
      },
      requires = {
        { id = 3414, name = "Serum 207" },
        { id = 3396, name = "Loar remains", quantity = 5 },
      },
      text = "Talk to Razmire in the north of Mort'ton.",
    },
    talkToUlsquire = {
      id = "talkToUlsquire",
      highlights = {
        { coords = { 3496, 3289, 0 }, kind = "npc", name = "ULSQUIRE_SHAUNCY_AFFLICTED" },
        { kind = "npc", name = "ULSQUIRE_SHAUNCY" },
        { kind = "npc", name = "ULSQUIRE_SHAUNCY" },
      },
      text = "Talk to Ulsquire in the east of Mort'ton.",
    },
    talkToUlsquireAgain = {
      id = "talkToUlsquireAgain",
      dialog = { "What can you tell me about that temple?" },
      highlights = {
        { coords = { 3496, 3289, 0 }, kind = "npc", name = "ULSQUIRE_SHAUNCY_AFFLICTED" },
        { kind = "npc", name = "ULSQUIRE_SHAUNCY" },
      },
      text = "Talk to Ulsquire again.",
    },
    talkToUlsquireToFinish = {
      id = "talkToUlsquireToFinish",
      highlights = {
        { coords = { 3496, 3289, 0 }, kind = "npc", name = "ULSQUIRE_SHAUNCY_AFFLICTED" },
        { kind = "npc", name = "ULSQUIRE_SHAUNCY" },
      },
      text = "Talk to Ulsquire to finish the quest.",
    },
    use207OnFlame = {
      id = "use207OnFlame",
      highlights = {
        { coords = { 3506, 3316, 0 }, kind = "object", name = "TEMPLEFIRE_ALTAR" },
      },
      requires = {
        { id = 3414, name = "Serum 207" },
      },
      text = "Use a serum 207 (with 2 or more doses) on the temple's fire.",
    },
    use207OnRazmire = {
      id = "use207OnRazmire",
      highlights = {
        { coords = { 3488, 3296, 0 }, kind = "npc", name = "RAZMIRE_KEELGAN_AFFLICTED" },
        { kind = "npc", name = "RAZMIRE_KEELGAN" },
        { kind = "npc", name = "RAZMIRE_KEELGAN" },
      },
      requires = {
        { id = 3414, name = "Serum 207" },
      },
      text = "Use the serum 207 on Razmire in the north of Mort'ton.",
    },
    use207OnRazmireAgain = {
      id = "use207OnRazmireAgain",
      highlights = {
        { coords = { 3488, 3296, 0 }, kind = "npc", name = "RAZMIRE_KEELGAN_AFFLICTED" },
        { kind = "npc", name = "RAZMIRE_KEELGAN" },
      },
      requires = {
        { id = 3414, name = "Serum 207" },
        { id = 3396, name = "Loar remains", quantity = 5 },
      },
      text = "Use the serum 207 on Razmire in the north of Mort'ton.",
    },
    use207OnUlsquire = {
      id = "use207OnUlsquire",
      dialog = { "Can you open a store for me?", "Can I see the general store please?" },
      highlights = {
        { coords = { 3496, 3289, 0 }, kind = "npc", name = "ULSQUIRE_SHAUNCY_AFFLICTED" },
        { kind = "npc", name = "ULSQUIRE_SHAUNCY" },
      },
      requires = {
        { id = 3414, name = "Serum 207" },
      },
      text = "Buy some olive oil from Razmire's general store, and 5 timber beams, 5 limestone bricks, and 25 swamp paste from their builders' store. Afterwards, use some serum 207 on Ulsquire.",
    },
    use208OnRazmire = {
      id = "use208OnRazmire",
      highlights = {
        { coords = { 3488, 3296, 0 }, kind = "npc", name = "RAZMIRE_KEELGAN_AFFLICTED" },
      },
      requires = {
        { id = 3419, name = "Serum 208" },
      },
      text = "Use the serum 208 on Razmire in the north of Mort'ton.",
    },
    use208OnUlsquire = {
      id = "use208OnUlsquire",
      highlights = {
        { coords = { 3496, 3289, 0 }, kind = "npc", name = "ULSQUIRE_SHAUNCY_AFFLICTED" },
      },
      requires = {
        { id = 3419, name = "Serum 208" },
      },
      text = "Use some serum 208 on Ulsquire in the east of Mort'ton.",
    },
    useOilOnFlame = {
      id = "useOilOnFlame",
      highlights = {
        { coords = { 3506, 3316, 0 }, kind = "object", name = "TEMPLEFIRE_ALTAR" },
        { id = 3428, kind = "item" },
      },
      requires = {
        { id = 3428, name = "Olive oil" },
      },
      text = "Use the olive oil on the temple's fire.",
    },
    useOilOnLog = {
      id = "useOilOnLog",
      requires = {
        { id = 1511, name = "A log whose pyre version you can burn" },
        { id = 3436, name = "Sacred oil" },
      },
      text = "Use the sacred oil on a log.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "readDiary",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "searchShelf", when = {} },
      },
      trackerValue = 0,
    },
    { id = "addAshes", trackerValue = 5 },
    {
      rules = {
        {
          id = "talkToRazmire",
          when = {
            { bit = 3, eq = 1, var = "MORTTONMULTI" },
          },
        },
        { id = "use207OnRazmire", when = {} },
      },
      trackerValue = 10,
    },
    { id = "kill5Shades", trackerValue = 15 },
    { id = "kill4Shades", trackerValue = 20 },
    { id = "kill3Shades", trackerValue = 25 },
    { id = "kill2Shades", trackerValue = 30 },
    { id = "kill1Shades", trackerValue = 35 },
    {
      rules = {
        {
          id = "talkToRazmireAgain",
          when = {
            { bit = 3, eq = 1, var = "MORTTONMULTI" },
          },
        },
        { id = "use207OnRazmireAgain", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "talkToUlsquire",
          when = {
            { bit = 1, eq = 1, var = "MORTTONMULTI" },
          },
        },
        { id = "use207OnUlsquire", when = {} },
      },
      trackerValue = 45,
    },
    {
      rules = {
        {
          id = "talkToUlsquireAgain",
          when = {
            { bit = 1, eq = 1, var = "MORTTONMULTI" },
          },
        },
        { id = "use207OnUlsquire", when = {} },
      },
      trackerValue = 47,
    },
    {
      rules = {
        {
          id = "use207OnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
                { has = 3436 },
              },
            },
          },
        },
        {
          id = "useOilOnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
              },
            },
          },
        },
        {
          id = "repairTo20Sanctity",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "lightAltar",
          when = {
            { eq = 100, varbit = "TEMPLE_REPAIRED_P" },
          },
        },
        { id = "repairTemple", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "use207OnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
                { has = 3436 },
              },
            },
          },
        },
        {
          id = "useOilOnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
              },
            },
          },
        },
        {
          id = "repairTo20Sanctity",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "lightAltar",
          when = {
            { eq = 100, varbit = "TEMPLE_REPAIRED_P" },
          },
        },
        { id = "repairTemple", when = {} },
      },
      trackerValue = 55,
    },
    {
      rules = {
        {
          id = "use207OnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
                { has = 3436 },
              },
            },
          },
        },
        {
          id = "useOilOnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
              },
            },
          },
        },
        {
          id = "repairTo20Sanctity",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "lightAltar",
          when = {
            { eq = 100, varbit = "TEMPLE_REPAIRED_P" },
          },
        },
        { id = "repairTemple", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "useOilOnLog",
          when = {
            {
              all = {
                { has = 3419 },
                { has = 3436 },
              },
            },
          },
        },
        {
          id = "use207OnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
                { has = 3436 },
              },
            },
          },
        },
        {
          id = "useOilOnFlame",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 20, varbit = "TEMPLE_SANCTITY_P" },
              },
            },
          },
        },
        {
          id = "repairTo20Sanctity",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "lightAltar",
          when = {
            { eq = 100, varbit = "TEMPLE_REPAIRED_P" },
          },
        },
        { id = "repairTemple", when = {} },
      },
      trackerValue = 65,
    },
    { id = "burnCorpse", trackerValue = 70 },
    { id = "burnCorpse", trackerValue = 75 },
    {
      rules = {
        {
          id = "talkToUlsquireToFinish",
          when = {
            {
              all = {
                { bit = 6, eq = 1, var = "MORTTONMULTI" },
                { bit = 5, eq = 1, var = "MORTTONMULTI" },
              },
            },
          },
        },
        {
          id = "use208OnUlsquire",
          when = {
            { bit = 6, eq = 1, var = "MORTTONMULTI" },
          },
        },
        { id = "use208OnRazmire", when = {} },
      },
      trackerValue = 80,
    },
  },
  spec = "1.0",
}
