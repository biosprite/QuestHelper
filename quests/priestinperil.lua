return {
  id = "priest_in_peril",
  title = "Priest In Peril",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "PRIESTPERIL" },
  itemsRequired = {
    { id = 7936, name = "Rune or Pure Essence", quantity = 50 },
    { id = 1925, name = "Bucket" },
  },
  recommended = {
    items = {
      { id = -1, name = "Ranged or melee weapon + armour", quantity = -1 },
      { id = 14753, name = "Varrock teleports", quantity = 3 },
      { name = "Essence pouches for carrying essence" },
    },
  },
  enemies = {
    {
      name = "Temple Guardian (level 30). You cannot use Magic. Rings of recoil will not award the kill.",
    },
    { name = "Monk of Zamorak (level 30)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "1406 Prayer XP", "1 x Wolfbane Dagger", "Access to Canifis and Morytania" },
  },
  sections = {
    { steps = { "talkToRoald" }, name = "Start the quest" },
    {
      requirements = {
        { id = -1, name = "Ranged or melee weapon + armour", quantity = -1 },
      },
      steps = { "goToTemple", "killTheDog", "returnToKingRoald" },
      name = "Go to the temple",
    },
    {
      requirements = {
        { id = -1, name = "Ranged or melee weapon + armour", quantity = -1 },
        { id = 1925, name = "Bucket" },
        {
          name = "As much essence as you can carry, you'll need to bring 50 UNNOTED in total",
          quantity = -1,
        },
      },
      steps = { "returnToTemple", "killMonk", "talkToDrezel" },
      name = "Return to the temple",
    },
    {
      requirements = {
        { id = -1, name = "Ranged or melee weapon + armour", quantity = -1 },
        { id = 1925, name = "Bucket" },
        {
          name = "As much essence as you can carry, you'll need to bring 50 UNNOTED in total",
          quantity = -1,
        },
      },
      steps = {
        "enterUnderground",
        "useKeyForKey",
        "fillBucket",
        "goUpWithWaterToSecondFloor",
        "openDoor",
        "blessWater",
        "useBlessedWater",
        "talkToDrezelAfterFreeing",
      },
      name = "Freeing Drezel",
    },
    {
      requirements = {
        { name = "Rune or Pure Essence", quantity = 50 },
      },
      steps = { "talkToDrezelUnderground", "bringDrezelEssence" },
      name = "Curing the Salve",
    },
  },
  stepDefs = {
    blessWater = {
      id = "blessWater",
      highlights = {
        { coords = { 3413, 3486, 2 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      requires = {
        { id = 122537, name = "Murky water" },
      },
      text = "Talk to Drezel to bless the water.",
    },
    bringDrezelEssence = {
      id = "bringDrezelEssence",
      highlights = {
        { coords = { 3439, 9896, 0 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      requires = {
        { name = "Rune or Pure Essence", quantity = 50 },
      },
      text = "Bring Drezel 50 UNNOTED rune/pure essence in the underground of the Salve Temple to finish the quest!",
    },
    climbUpAfterKillingDog = {
      id = "climbUpAfterKillingDog",
      highlights = {
        { coords = { 3405, 9907, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "Climb back up the ladder and return to King Roald.",
    },
    enterUnderground = {
      id = "enterUnderground",
      highlights = {
        { coords = { 3405, 3507, 0 }, kind = "object", name = "TRAPDOOR" },
        { kind = "object", name = "TRAPDOOR_OPEN" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      substeps = {
        { id = "goDownToFloorOneTemple" },
        { id = "goDownToGroundFloorTemple" },
      },
      text = "Go down to the underground of the temple.",
    },
    enterUndergroundAfterFreeing = {
      id = "enterUndergroundAfterFreeing",
      highlights = {
        { coords = { 3405, 3507, 0 }, kind = "object", name = "TRAPDOOR" },
        { kind = "object", name = "TRAPDOOR_OPEN" },
      },
      requires = {
        {
          name = "As much essence as you can carry, you'll need to bring 50 UNNOTED in total",
          quantity = -1,
        },
      },
      text = "Go down to the underground of the temple.",
    },
    fillBucket = {
      id = "fillBucket",
      highlights = {
        { coords = { 3423, 9890, 0 }, kind = "object", name = "PRIESTPERIL_WELL" },
        { id = 1925, kind = "item" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Use the bucket on the well in the central room.",
    },
    goDownToDog = {
      id = "goDownToDog",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3405, 3507, 0 }, kind = "object", name = "TRAPDOOR" },
        { kind = "object", name = "TRAPDOOR_OPEN" },
      },
      text = "Go down the ladder north of the temple.",
    },
    goDownToFloorOneAfterFreeing = {
      id = "goDownToFloorOneAfterFreeing",
      highlights = {
        { coords = { 3410, 3485, 2 }, kind = "object", name = "LADDERTOP" },
      },
      requires = {
        {
          name = "As much essence as you can carry, you'll need to bring 50 UNNOTED in total",
          quantity = -1,
        },
      },
      text = "Go down to the underground of the temple.",
    },
    goDownToFloorOneTemple = {
      id = "goDownToFloorOneTemple",
      highlights = {
        { coords = { 3410, 3485, 2 }, kind = "object", name = "LADDERTOP" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Go down to the underground of the temple.",
    },
    goDownToGroundFloorAfterFreeing = {
      id = "goDownToGroundFloorAfterFreeing",
      highlights = {
        { coords = { 3417, 3485, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      requires = {
        {
          name = "As much essence as you can carry, you'll need to bring 50 UNNOTED in total",
          quantity = -1,
        },
      },
      text = "Go down to the underground of the temple.",
    },
    goDownToGroundFloorTemple = {
      id = "goDownToGroundFloorTemple",
      highlights = {
        { coords = { 3417, 3485, 1 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Go down to the underground of the temple.",
    },
    goToTemple = {
      id = "goToTemple",
      dialog = { "I'll get going.", "Roald sent me to check on Drezel.", "Sure. I'm a helpful person!" },
      highlights = {
        { coords = { 3408, 3488, 0 }, kind = "object", name = "PRIESTPERILTEMPLEDOORR" },
      },
      requires = {
        { id = -1, name = "Ranged or melee weapon + armour", quantity = -1 },
      },
      text = "Go to the temple east of Varrock by the river and click on the large door.",
    },
    goUpToFloorOneTemple = {
      id = "goUpToFloorOneTemple",
      highlights = {
        { coords = { 3418, 3493, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Go upstairs.",
    },
    goUpToFloorTwoTemple = {
      id = "goUpToFloorTwoTemple",
      highlights = {
        { coords = { 3410, 3485, 1 }, kind = "object", name = "LADDER" },
      },
      text = "Climb up the ladder.",
    },
    goUpWithWaterToFirstFloor = {
      id = "goUpWithWaterToFirstFloor",
      highlights = {
        { coords = { 3418, 3493, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Go back up to the top floor of the temple.",
    },
    goUpWithWaterToSecondFloor = {
      id = "goUpWithWaterToSecondFloor",
      highlights = {
        { coords = { 3410, 3485, 1 }, kind = "object", name = "LADDER" },
      },
      substeps = {
        { id = "goUpWithWaterToSurface" },
        { id = "goUpWithWaterToFirstFloor" },
      },
      text = "Go back up to the top floor of the temple.",
    },
    goUpWithWaterToSurface = {
      id = "goUpWithWaterToSurface",
      highlights = {
        { coords = { 3405, 9907, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "Go back up to the top floor of the temple.",
    },
    killMonk = {
      id = "killMonk",
      highlights = {
        { coords = { 3412, 3488, 0 }, kind = "npc", name = "PRIESTPERILEVILMONK3" },
      },
      requires = {
        { id = 2944, name = "Golden key" },
      },
      text = "Kill a Monk of Zamorak (level 30) for a golden key. You can safespot using the pews.",
    },
    killTheDog = {
      id = "killTheDog",
      highlights = {
        { coords = { 3405, 9901, 0 }, kind = "npc", name = "PRIESTPERIL_GUARDIAN_MODEL" },
      },
      substeps = {
        { id = "goDownToDog" },
      },
      text = "Kill the Temple Guardian (level 30). It is immune to magic so you will need to use either ranged or melee.",
    },
    openDoor = {
      id = "openDoor",
      highlights = {
        { coords = { 3415, 3489, 2 }, kind = "object", name = "PIP_PRISONDOOR" },
      },
      requires = {
        { id = 2945, name = "Iron key" },
      },
      text = "Open the cell door.",
    },
    returnToKingRoald = {
      id = "returnToKingRoald",
      dialog = { "About that job I'm doing..." },
      highlights = {
        { coords = { 3222, 3473, 0 }, kind = "npc", name = "KING_ROALD" },
      },
      substeps = {
        { id = "climbUpAfterKillingDog" },
      },
      text = "Return to King Roald.",
    },
    returnToTemple = {
      id = "returnToTemple",
      highlights = {
        { coords = { 3408, 3488, 0 }, kind = "object", name = "PRIESTPERILTEMPLEDOORR" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
        {
          name = "As much essence as you can carry, you'll need to bring 50 UNNOTED in total",
          quantity = -1,
        },
        { id = -1, name = "Combat gear, ranged or mage to safespot", quantity = -1 },
      },
      text = "Return to the temple.",
    },
    talkToDrezel = {
      id = "talkToDrezel",
      dialog = { "So, what now?", "Yes, of course." },
      highlights = {
        { coords = { 3413, 3486, 2 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      substeps = {
        { id = "goUpToFloorOneTemple" },
        { id = "goUpToFloorTwoTemple" },
      },
      text = "Talk to Drezel on the top floor of the temple.",
    },
    talkToDrezelAfterFreeing = {
      id = "talkToDrezelAfterFreeing",
      highlights = {
        { coords = { 3413, 3486, 2 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      text = "Talk to Drezel again.",
    },
    talkToDrezelUnderground = {
      id = "talkToDrezelUnderground",
      highlights = {
        { coords = { 3439, 9896, 0 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      requires = {
        {
          name = "As much essence as you can carry, you'll need to bring 50 UNNOTED in total",
          quantity = -1,
        },
      },
      substeps = {
        { id = "goDownToFloorOneAfterFreeing" },
        { id = "goDownToGroundFloorAfterFreeing" },
        { id = "enterUndergroundAfterFreeing" },
      },
      text = "Talk to Drezel in the east of the underground temple area.",
    },
    talkToRoald = {
      id = "talkToRoald",
      dialog = { "I'm looking for a quest!", "Yes." },
      highlights = {
        { coords = { 3222, 3473, 0 }, kind = "npc", name = "KING_ROALD" },
      },
      text = "Speak to King Roald in Varrock Castle.",
    },
    useBlessedWater = {
      id = "useBlessedWater",
      highlights = {
        { coords = { 3413, 3487, 2 }, kind = "object", name = "PRIESTPERIL_COFFIN_NOANIM" },
        { id = 732, kind = "item" },
      },
      requires = {
        { id = 732, name = "Blessed water" },
      },
      text = "Use the blessed water on the coffin.",
    },
    useKeyForKey = {
      id = "useKeyForKey",
      highlights = {
        { coords = { 3421, 9888, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2944, name = "Golden key" },
      },
      text = "Go to the central room, and study the monuments to find which has a key on it. Use the Golden Key on it.",
    },
  },
  steps = {
    { id = "talkToRoald", trackerValue = 0 },
    { id = "goToTemple", trackerValue = 1 },
    {
      rules = {
        {
          id = "killTheDog",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "goDownToDog", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "climbUpAfterKillingDog",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "returnToKingRoald", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToDrezel",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2944 },
                    { has = 2945 },
                  },
                },
                { box = { 3408, 3483, 3419, 3494, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToFloorTwoTemple",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2944 },
                    { has = 2945 },
                  },
                },
                { box = { 3408, 3483, 3419, 3494, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToFloorOneTemple",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2944 },
                    { has = 2945 },
                  },
                },
                {
                  any = {
                    { box = { 3409, 3483, 3411, 3494, 0 } },
                    { box = { 3408, 3485, 3408, 3486, 0 } },
                    { box = { 3408, 3491, 3408, 3492, 0 } },
                    { box = { 3412, 3484, 3415, 3493, 0 } },
                    { box = { 3416, 3483, 3417, 3494, 0 } },
                    { box = { 3418, 3484, 3418, 3493, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "killMonk",
          when = {
            {
              any = {
                { box = { 3409, 3483, 3411, 3494, 0 } },
                { box = { 3408, 3485, 3408, 3486, 0 } },
                { box = { 3408, 3491, 3408, 3492, 0 } },
                { box = { 3412, 3484, 3415, 3493, 0 } },
                { box = { 3416, 3483, 3417, 3494, 0 } },
                { box = { 3418, 3484, 3418, 3493, 0 } },
                { box = { 3408, 3483, 3419, 3494, 1 } },
                { box = { 3408, 3483, 3419, 3494, 2 } },
              },
            },
          },
        },
        { id = "returnToTemple", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "openDoor",
          when = {
            {
              all = {
                { has = 2945 },
                { has = { 122537, 732 } },
                { box = { 3408, 3483, 3419, 3494, 2 } },
              },
            },
          },
        },
        {
          id = "goUpWithWaterToSecondFloor",
          when = {
            {
              all = {
                { has = 2945 },
                { has = { 122537, 732 } },
                { box = { 3408, 3483, 3419, 3494, 1 } },
              },
            },
          },
        },
        {
          id = "goUpWithWaterToSurface",
          when = {
            {
              all = {
                { has = 2945 },
                { has = { 122537, 732 } },
                { box = { 3402, 9880, 3443, 9907, 0 } },
              },
            },
          },
        },
        {
          id = "goUpWithWaterToFirstFloor",
          when = {
            {
              all = {
                { has = 2945 },
                { has = { 122537, 732 } },
              },
            },
          },
        },
        {
          id = "fillBucket",
          when = {
            {
              all = {
                { has = 2945 },
                { box = { 3402, 9880, 3443, 9907, 0 } },
              },
            },
          },
        },
        {
          id = "useKeyForKey",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2944 },
                    { has = 2945 },
                  },
                },
                { box = { 3402, 9880, 3443, 9907, 0 } },
              },
            },
          },
        },
        {
          id = "goDownToFloorOneTemple",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2944 },
                    { has = 2945 },
                  },
                },
                { box = { 3408, 3483, 3419, 3494, 2 } },
              },
            },
          },
        },
        {
          id = "goDownToGroundFloorTemple",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2944 },
                    { has = 2945 },
                  },
                },
                { box = { 3408, 3483, 3419, 3494, 1 } },
              },
            },
          },
        },
        {
          id = "enterUnderground",
          when = {
            {
              any = {
                { has = 2944 },
                { has = 2945 },
              },
            },
          },
        },
        {
          id = "killMonk",
          when = {
            {
              any = {
                { box = { 3409, 3483, 3411, 3494, 0 } },
                { box = { 3408, 3485, 3408, 3486, 0 } },
                { box = { 3408, 3491, 3408, 3492, 0 } },
                { box = { 3412, 3484, 3415, 3493, 0 } },
                { box = { 3416, 3483, 3417, 3494, 0 } },
                { box = { 3418, 3484, 3418, 3493, 0 } },
                { box = { 3408, 3483, 3419, 3494, 1 } },
                { box = { 3408, 3483, 3419, 3494, 2 } },
              },
            },
          },
        },
        { id = "returnToTemple", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "useBlessedWater",
          when = {
            {
              all = {
                { has = 732 },
                { box = { 3408, 3483, 3419, 3494, 2 } },
              },
            },
          },
        },
        {
          id = "blessWater",
          when = {
            {
              all = {
                { has = { 122537, 732 } },
                { box = { 3408, 3483, 3419, 3494, 2 } },
              },
            },
          },
        },
        {
          id = "goUpWithWaterToSecondFloor",
          when = {
            {
              all = {
                { has = { 122537, 732 } },
                { box = { 3408, 3483, 3419, 3494, 1 } },
              },
            },
          },
        },
        {
          id = "goUpWithWaterToSurface",
          when = {
            {
              all = {
                { has = { 122537, 732 } },
                { box = { 3402, 9880, 3443, 9907, 0 } },
              },
            },
          },
        },
        {
          id = "goUpWithWaterToFirstFloor",
          when = {
            { has = { 122537, 732 } },
          },
        },
        {
          id = "fillBucket",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        {
          id = "goDownToFloorOneTemple",
          when = {
            { box = { 3408, 3483, 3419, 3494, 2 } },
          },
        },
        {
          id = "goDownToGroundFloorTemple",
          when = {
            { box = { 3408, 3483, 3419, 3494, 1 } },
          },
        },
        { id = "enterUnderground", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToDrezelAfterFreeing",
          when = {
            { box = { 3408, 3483, 3419, 3494, 2 } },
          },
        },
        {
          id = "goUpWithWaterToSecondFloor",
          when = {
            { box = { 3408, 3483, 3419, 3494, 1 } },
          },
        },
        { id = "goUpWithWaterToFirstFloor", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "talkToDrezelUnderground",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        {
          id = "goDownToGroundFloorAfterFreeing",
          when = {
            { box = { 3408, 3483, 3419, 3494, 1 } },
          },
        },
        {
          id = "goDownToFloorOneAfterFreeing",
          when = {
            { box = { 3408, 3483, 3419, 3494, 2 } },
          },
        },
        { id = "enterUndergroundAfterFreeing", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "talkToDrezelUnderground",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        {
          id = "goDownToGroundFloorAfterFreeing",
          when = {
            { box = { 3408, 3483, 3419, 3494, 1 } },
          },
        },
        {
          id = "goDownToFloorOneAfterFreeing",
          when = {
            { box = { 3408, 3483, 3419, 3494, 2 } },
          },
        },
        { id = "enterUndergroundAfterFreeing", when = {} },
      },
      trackerValue = 9,
    },
    { id = "bringDrezelEssence", trackerValue = 10 },
    { id = "bringDrezelEssence", trackerValue = 11 },
    { id = "bringDrezelEssence", trackerValue = 12 },
    { id = "bringDrezelEssence", trackerValue = 13 },
    { id = "bringDrezelEssence", trackerValue = 14 },
    { id = "bringDrezelEssence", trackerValue = 15 },
    { id = "bringDrezelEssence", trackerValue = 16 },
    { id = "bringDrezelEssence", trackerValue = 17 },
    { id = "bringDrezelEssence", trackerValue = 18 },
    { id = "bringDrezelEssence", trackerValue = 19 },
    { id = "bringDrezelEssence", trackerValue = 20 },
    { id = "bringDrezelEssence", trackerValue = 21 },
    { id = "bringDrezelEssence", trackerValue = 22 },
    { id = "bringDrezelEssence", trackerValue = 23 },
    { id = "bringDrezelEssence", trackerValue = 24 },
    { id = "bringDrezelEssence", trackerValue = 25 },
    { id = "bringDrezelEssence", trackerValue = 26 },
    { id = "bringDrezelEssence", trackerValue = 27 },
    { id = "bringDrezelEssence", trackerValue = 28 },
    { id = "bringDrezelEssence", trackerValue = 29 },
    { id = "bringDrezelEssence", trackerValue = 30 },
    { id = "bringDrezelEssence", trackerValue = 31 },
    { id = "bringDrezelEssence", trackerValue = 32 },
    { id = "bringDrezelEssence", trackerValue = 33 },
    { id = "bringDrezelEssence", trackerValue = 34 },
    { id = "bringDrezelEssence", trackerValue = 35 },
    { id = "bringDrezelEssence", trackerValue = 36 },
    { id = "bringDrezelEssence", trackerValue = 37 },
    { id = "bringDrezelEssence", trackerValue = 38 },
    { id = "bringDrezelEssence", trackerValue = 39 },
    { id = "bringDrezelEssence", trackerValue = 40 },
    { id = "bringDrezelEssence", trackerValue = 41 },
    { id = "bringDrezelEssence", trackerValue = 42 },
    { id = "bringDrezelEssence", trackerValue = 43 },
    { id = "bringDrezelEssence", trackerValue = 44 },
    { id = "bringDrezelEssence", trackerValue = 45 },
    { id = "bringDrezelEssence", trackerValue = 46 },
    { id = "bringDrezelEssence", trackerValue = 47 },
    { id = "bringDrezelEssence", trackerValue = 48 },
    { id = "bringDrezelEssence", trackerValue = 49 },
    { id = "bringDrezelEssence", trackerValue = 50 },
    { id = "bringDrezelEssence", trackerValue = 51 },
    { id = "bringDrezelEssence", trackerValue = 52 },
    { id = "bringDrezelEssence", trackerValue = 53 },
    { id = "bringDrezelEssence", trackerValue = 54 },
    { id = "bringDrezelEssence", trackerValue = 55 },
    { id = "bringDrezelEssence", trackerValue = 56 },
    { id = "bringDrezelEssence", trackerValue = 57 },
    { id = "bringDrezelEssence", trackerValue = 58 },
    { id = "bringDrezelEssence", trackerValue = 59 },
  },
  spec = "1.0",
}
