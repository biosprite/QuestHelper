return {
  id = "horror_from_the_deep",
  title = "Horror From The Deep",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DEEPHORROR" },
  requirements = {
    quests = {
      { title = "Alfred Grimhands Barcrawl" },
    },
    skills = {
      { boostable = true, level = 35, skill = "Agility" },
    },
  },
  itemsRequired = {
    { id = 554, name = "Fire rune" },
    { id = 556, name = "Air rune" },
    { id = 555, name = "Water rune" },
    { id = 557, name = "Earth rune" },
    { name = "Any sword you're willing to lose" },
    { name = "Any arrow" },
    { id = 1775, name = "Molten glass" },
    { id = 590, name = "Tinderbox" },
    { id = 2347, name = "Hammer" },
    { id = 1539, name = "Steel nails", quantity = 60 },
    { id = 960, name = "Plank", quantity = 2 },
    { id = 1939, name = "Swamp tar" },
    { id = -1, name = "20+ casts of each element spell", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 3867, name = "Games necklace" },
      { id = -1, name = "Magic combat gear", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 143, name = "Prayer potions", quantity = -1 },
    },
  },
  enemies = {
    { name = "Dagannoth (level 100)" },
    { name = "Dagannoth Mother (level 100)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "4662 Magic XP",
      "4662 Strength XP",
      "4662 Ranged XP",
      "A damaged God Book of your choice.",
      "Access to The Lighthouse",
      "Ability to receive Dagannoth as a Slayer task.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 2 },
        { id = 1775, name = "Molten glass" },
        { id = 590, name = "Tinderbox" },
        { id = 1939, name = "Swamp tar" },
        { id = 554, name = "Fire rune" },
        { id = 556, name = "Air rune" },
        { id = 555, name = "Water rune" },
        { id = 557, name = "Earth rune" },
        { name = "Any sword you're willing to lose" },
        { name = "Any arrow" },
        { id = -1, name = "20+ casts of each element spell", quantity = -1 },
      },
      steps = {
        "topStep",
        "usePlankOnBridge",
        "useSecondPlank",
        "talkToGunnjorn",
        "openLighthouse",
        "enterLighthouse",
        "goToF1",
        "useTar",
        "useTinderbox",
        "useGlass",
        "goDownToBasement",
        "useAirRune",
        "useWaterRune",
        "useEarthRune",
        "useFireRune",
        "useArrow",
        "useSword",
      },
      name = "Saving Jossik",
    },
    {
      requirements = {
        { id = -1, name = "20+ casts of each element spell", quantity = -1 },
      },
      steps = { "goThroughDoor", "talkToJossik", "killDagannoth", "killMother" },
      name = "Defeating the dagannoths",
    },
  },
  stepDefs = {
    enterLighthouse = {
      id = "enterLighthouse",
      highlights = {
        { coords = { 2509, 3636, 0 }, kind = "object", name = "HORROR_LIGHTHOUSE_DOORWAY" },
      },
      text = "Enter the Lighthouse.",
    },
    goDownToBasement = {
      id = "goDownToBasement",
      highlights = {
        { coords = { 2445, 4604, 0 }, kind = "object", name = "HORROR_LADDER_TOP" },
      },
      substeps = {
        { id = "goDownToF1" },
      },
      text = "Go to the basement of the lighthouse.",
    },
    goDownToF1 = {
      id = "goDownToF1",
      highlights = {
        { coords = { 2443, 4601, 1 }, kind = "object", name = "HORROR_LIGHTHOUSE_SPIRALSTAIRS_TOP" },
      },
      text = "Go to the basement of the lighthouse.",
    },
    goThroughDoor = {
      id = "goThroughDoor",
      highlights = {
        { coords = { 2516, 4627, 0 }, kind = "object", name = "HORROR_FAR_RIGHT_DOOR" },
      },
      text = "Go through the strange wall, ready for fighting.",
    },
    goToF1 = {
      id = "goToF1",
      highlights = {
        { coords = { 2443, 4601, 0 }, kind = "object", name = "HORROR_LIGHTHOUSE_SPIRALSTAIRS_BASE" },
      },
      text = "Go to the top of the lighthouse.",
    },
    killDagannoth = {
      id = "killDagannoth",
      highlights = {
        { coords = { 2518, 4640, 0 }, kind = "npc", name = "HORROR_DAGANNOTH_JR4" },
      },
      text = "Defeat the dagannoth.",
    },
    killMother = {
      id = "killMother",
      highlights = {
        { coords = { 2518, 4640, 0 }, kind = "npc", name = "HORROR_DAGGANOTH_AIRA" },
        { kind = "npc", name = "HORROR_DAGGANOTH_AIRB" },
        { kind = "npc", name = "HORROR_DAGGANOTH_AIRC" },
        { kind = "npc", name = "HORROR_DAGGANOTH_AIR" },
        { kind = "npc", name = "HORROR_DAGGANOTH_WATER" },
        { kind = "npc", name = "HORROR_DAGGANOTH_FIRE" },
        { kind = "npc", name = "HORROR_DAGGANOTH_EARTH" },
        { kind = "npc", name = "HORROR_DAGGANOTH_RANGED" },
        { kind = "npc", name = "HORROR_DAGGANOTH_MELEE" },
      },
      requires = {
        { id = -1, name = "Magic combat gear", quantity = -1 },
        { id = -1, name = "20+ casts of each element spell", quantity = -1 },
      },
      text = "Defeat the Dagannoth mother. She can only be hurt by air spells when white, water spells when blue, earth spells when brown, fire spells when red, melee when orange and ranged when green.",
    },
    openLighthouse = {
      id = "openLighthouse",
      highlights = {
        { coords = { 2509, 3636, 0 }, kind = "object", name = "HORROR_LIGHTHOUSE_DOORWAY" },
      },
      requires = {
        { id = 3848, name = "Lighthouse key" },
      },
      text = "Unlock the Lighthouse.",
    },
    talkToGunnjorn = {
      id = "talkToGunnjorn",
      highlights = {
        { coords = { 2547, 3553, 0 }, kind = "npc", name = "GUNNJORN" },
      },
      text = "Talk to Gunnjorn in the Barbarian Agility Course south of the lighthouse.",
    },
    talkToJossik = {
      id = "talkToJossik",
      highlights = {
        { coords = { 2518, 4634, 0 }, kind = "npc", name = "HORROR_LIGHTHOUSEKEEEPER_INJURED" },
      },
      text = "Talk to Jossik.",
    },
    topStep = {
      id = "topStep",
      dialog = { "With what?", "But how can I help?", "Okay, I'll help!" },
      highlights = {
        { coords = { 2507, 3634, 0 }, kind = "npc", name = "HORROR_GIRLFRIEND_PREQUEST" },
      },
      text = "Talk to Larrissa outside the Lighthouse north of the Barbarian Outpost. You can get here by Fairy Ring (alp), by jumping over the bassalt rocks from the Barbarian Outpost, or from the Fremennik Province.",
    },
    useAirRune = {
      id = "useAirRune",
      highlights = {
        { coords = { 2515, 4627, 0 }, kind = "object", name = "HORROR_MID_RIGHT_DOOR" },
        { id = 556, kind = "item" },
      },
      requires = {
        { id = 556, name = "Air rune" },
      },
      text = "Use an air rune on the strange wall.",
    },
    useArrow = {
      id = "useArrow",
      highlights = {
        { coords = { 2515, 4627, 0 }, kind = "object", name = "HORROR_MID_RIGHT_DOOR" },
      },
      requires = {
        { name = "Any arrow" },
      },
      text = "Use an arrow on the strange wall.",
    },
    useEarthRune = {
      id = "useEarthRune",
      highlights = {
        { coords = { 2515, 4627, 0 }, kind = "object", name = "HORROR_MID_RIGHT_DOOR" },
        { id = 557, kind = "item" },
      },
      requires = {
        { id = 557, name = "Earth rune" },
      },
      text = "Use an earth rune on the strange wall.",
    },
    useFireRune = {
      id = "useFireRune",
      highlights = {
        { coords = { 2515, 4627, 0 }, kind = "object", name = "HORROR_MID_RIGHT_DOOR" },
        { id = 554, kind = "item" },
      },
      requires = {
        { id = 554, name = "Fire rune" },
      },
      text = "Use a fire rune on the strange wall.",
    },
    useGlass = {
      id = "useGlass",
      highlights = {
        { coords = { 2445, 4601, 2 }, kind = "object", name = "HORROR_LIGHTHOUSE_COG_BROKEN" },
        { id = 1775, kind = "item" },
      },
      requires = {
        { id = 1775, name = "Molten glass" },
      },
      text = "Use molten glass on the lighting mechanism.",
    },
    usePlankOnBridge = {
      id = "usePlankOnBridge",
      highlights = {
        { coords = { 2596, 3608, 0 }, kind = "object", name = "HORROR_BROKEN_BRIDGE_LEFT" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
        { name = "Steel nails", quantity = 30 },
        { id = 2347, name = "Hammer" },
      },
      text = "Use a plank on the bridge east of the Lighthouse.",
    },
    useSecondPlank = {
      id = "useSecondPlank",
      highlights = {
        { coords = { 2598, 3608, 0 }, kind = "object", name = "HORROR_BROKEN_BRIDGE_RIGHT" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
        { name = "Steel nails", quantity = 30 },
        { id = 2347, name = "Hammer" },
      },
      text = "Use a plank on the other side of the bridge east of the Lighthouse.",
    },
    useSword = {
      id = "useSword",
      highlights = {
        { coords = { 2515, 4627, 0 }, kind = "object", name = "HORROR_MID_RIGHT_DOOR" },
      },
      requires = {
        { name = "Any sword you're willing to lose" },
      },
      text = "Use a sword on the strange wall. You will lose it.",
    },
    useTar = {
      id = "useTar",
      highlights = {
        { coords = { 2445, 4601, 2 }, kind = "object", name = "HORROR_LIGHTHOUSE_COG_BROKEN" },
        { id = 1939, kind = "item" },
      },
      requires = {
        { id = 1939, name = "Swamp tar" },
      },
      text = "Use swamp tar on the lighting mechanism.",
    },
    useTinderbox = {
      id = "useTinderbox",
      highlights = {
        { coords = { 2445, 4601, 2 }, kind = "object", name = "HORROR_LIGHTHOUSE_COG_BROKEN" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Use a tinderbox on the lighting mechanism.",
    },
    useWaterRune = {
      id = "useWaterRune",
      highlights = {
        { coords = { 2515, 4627, 0 }, kind = "object", name = "HORROR_MID_RIGHT_DOOR" },
        { id = 555, kind = "item" },
      },
      requires = {
        { id = 555, name = "Water rune" },
      },
      text = "Use a water rune on the strange wall.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "openLighthouse",
          when = {
            {
              all = {
                { eq = 1, varbit = "HORRORBRIDGELEFT" },
                { eq = 1, varbit = "HORRORBRIDGERIGHT" },
                { eq = 1, varbit = "HORRORAGILITYKEY" },
              },
            },
          },
        },
        {
          id = "talkToGunnjorn",
          when = {
            {
              all = {
                { eq = 1, varbit = "HORRORBRIDGELEFT" },
                { eq = 1, varbit = "HORRORBRIDGERIGHT" },
              },
            },
          },
        },
        {
          id = "useSecondPlank",
          when = {
            { eq = 1, varbit = "HORRORBRIDGELEFT" },
          },
        },
        { id = "usePlankOnBridge", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "useGlass",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2440, 4596, 2449, 4605, 2 } },
                    { box = { 2504, 3636, 2513, 3645, 2 } },
                  },
                },
                { eq = 1, varbit = "HORRORTAR" },
                { eq = 1, varbit = "HORRORLIGHT" },
              },
            },
          },
        },
        {
          id = "useTinderbox",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2440, 4596, 2449, 4605, 2 } },
                    { box = { 2504, 3636, 2513, 3645, 2 } },
                  },
                },
                { eq = 1, varbit = "HORRORTAR" },
              },
            },
          },
        },
        {
          id = "useTar",
          when = {
            {
              any = {
                { box = { 2440, 4596, 2449, 4605, 2 } },
                { box = { 2504, 3636, 2513, 3645, 2 } },
              },
            },
          },
        },
        {
          dialog = { "Climb up" },
          highlights = {
            { coords = { 2443, 4601, 1 }, kind = "object", name = "HORROR_LIGHTHOUSE_SPIRALSTAIRS_MIDDLE" },
          },
          substeps = {
            { id = "goToF1" },
          },
          text = "Go to the top of the lighthouse.",
          when = {
            { box = { 2440, 4596, 2449, 4605, 1 } },
          },
        },
        {
          id = "goToF1",
          when = {
            { box = { 2440, 4596, 2449, 4605, 0 } },
          },
        },
        { id = "enterLighthouse", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "useGlass",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2440, 4596, 2449, 4605, 2 } },
                    { box = { 2504, 3636, 2513, 3645, 2 } },
                  },
                },
                { eq = 1, varbit = "HORRORTAR" },
                { eq = 1, varbit = "HORRORLIGHT" },
              },
            },
          },
        },
        {
          id = "useTinderbox",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2440, 4596, 2449, 4605, 2 } },
                    { box = { 2504, 3636, 2513, 3645, 2 } },
                  },
                },
                { eq = 1, varbit = "HORRORTAR" },
              },
            },
          },
        },
        {
          id = "useTar",
          when = {
            {
              any = {
                { box = { 2440, 4596, 2449, 4605, 2 } },
                { box = { 2504, 3636, 2513, 3645, 2 } },
              },
            },
          },
        },
        {
          dialog = { "Climb up" },
          highlights = {
            { coords = { 2443, 4601, 1 }, kind = "object", name = "HORROR_LIGHTHOUSE_SPIRALSTAIRS_MIDDLE" },
          },
          substeps = {
            { id = "goToF1" },
          },
          text = "Go to the top of the lighthouse.",
          when = {
            { box = { 2440, 4596, 2449, 4605, 1 } },
          },
        },
        {
          id = "goToF1",
          when = {
            { box = { 2440, 4596, 2449, 4605, 0 } },
          },
        },
        { id = "enterLighthouse", when = {} },
      },
      trackerValue = 3,
    },
    {
      dialog = { "Yes" },
      rules = {
        {
          id = "killDagannoth",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToJossik",
          when = {
            {
              all = {
                { box = { 2506, 4627, 2539, 4670, 0 } },
              },
            },
          },
        },
        {
          id = "goThroughDoor",
          when = {
            {
              all = {
                { box = { 2506, 4610, 2522, 4626, 0 } },
                { eq = 1, varbit = "HORRORDOOR" },
              },
            },
          },
        },
        {
          id = "useAirRune",
          when = {
            {
              all = {
                { box = { 2506, 4610, 2522, 4626, 0 } },
                { eq = 1, varbit = "HORRORAIR" },
              },
            },
          },
        },
        {
          id = "useWaterRune",
          when = {
            {
              all = {
                { box = { 2506, 4610, 2522, 4626, 0 } },
                { eq = 1, varbit = "HORRORWATER" },
              },
            },
          },
        },
        {
          id = "useEarthRune",
          when = {
            {
              all = {
                { box = { 2506, 4610, 2522, 4626, 0 } },
                { eq = 1, varbit = "HORROREARTH" },
              },
            },
          },
        },
        {
          id = "useFireRune",
          when = {
            {
              all = {
                { box = { 2506, 4610, 2522, 4626, 0 } },
                { eq = 1, varbit = "HORRORFIRE" },
              },
            },
          },
        },
        {
          id = "useArrow",
          when = {
            {
              all = {
                { box = { 2506, 4610, 2522, 4626, 0 } },
                { eq = 1, varbit = "HORRORARROW" },
              },
            },
          },
        },
        {
          id = "useSword",
          when = {
            {
              all = {
                { box = { 2506, 4610, 2522, 4626, 0 } },
                { eq = 1, varbit = "HORRORSWORD" },
              },
            },
          },
        },
        {
          id = "goDownToBasement",
          when = {
            { box = { 2440, 4596, 2449, 4605, 0 } },
          },
        },
        {
          dialog = { "Climb down" },
          highlights = {
            { coords = { 2443, 4601, 1 }, kind = "object", name = "HORROR_LIGHTHOUSE_SPIRALSTAIRS_MIDDLE" },
          },
          text = "Go to the basement of the lighthouse.",
          when = {
            { box = { 2440, 4596, 2449, 4605, 1 } },
          },
        },
        {
          id = "goDownToF1",
          when = {
            {
              any = {
                { box = { 2440, 4596, 2449, 4605, 2 } },
                { box = { 2504, 3636, 2513, 3645, 2 } },
              },
            },
          },
        },
        { id = "enterLighthouse", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "killMother",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToJossik",
          when = {
            { box = { 2506, 4627, 2539, 4670, 0 } },
          },
        },
        {
          id = "goThroughDoor",
          when = {
            { box = { 2506, 4610, 2522, 4626, 0 } },
          },
        },
        {
          id = "goDownToBasement",
          when = {
            { box = { 2440, 4596, 2449, 4605, 0 } },
          },
        },
        { id = "enterLighthouse", when = {} },
      },
      trackerValue = 5,
    },
  },
  spec = "1.0",
}
