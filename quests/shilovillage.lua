return {
  id = "shilo_village",
  title = "Shilo Village",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Jungle Potion" },
    },
    skills = {
      { level = 20, skill = "Crafting" },
      { level = 32, skill = "Agility" },
    },
  },
  itemsRequired = {
    { id = 952, name = "Spade" },
    { oneOf = { { id = 594, name = "Lit torch" }, { id = 55663, name = "candle" } }, name = "Lit torch or candle" },
    { id = 954, name = "Rope" },
    { id = 1794, name = "Bronze wire" },
    { id = 1755, name = "Chisel" },
    { id = 526, name = "Bones", quantity = 3 },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 48227, name = "Stamina potions", quantity = -1 },
      { id = 179, name = "Antipoisons", quantity = -1 },
      { id = 143, name = "Prayer potions", quantity = -1 },
      { id = -1, name = "A quick teleport for escaping", quantity = -1 },
      { id = 970, name = "Papyrus" },
      { id = 973, name = "Charcoal" },
      { id = -1, name = "Crumble undead spell for final boss", quantity = -1 },
    },
  },
  enemies = {
    { name = "Nazastarool 3 times (levels 68, 91, 93) (safespottable)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "3875 Crafting XP", "Access to Shilo Village", "Ability to mine gem rocks in Shilo Village" },
  },
  sections = {
    {
      requirements = {
        { id = 952, name = "Spade" },
        { id = 594, name = "Lit torch or candle" },
        { id = 954, name = "Rope" },
        { id = 1755, name = "Chisel" },
      },
      recommended = {
        { name = "1 free inventory slots" },
      },
      steps = {
        "talkToMosol",
        "showBeltToTrufitus",
        "useSpadeOnGround",
        "useTorchOnFissure",
        "useRopeOnFissure",
        "searchFissure",
        "useChiselOnStone",
        "enterDeeperCave",
        "searchForTatteredScroll",
        "searchForCrumpledScroll",
        "searchForCorpse",
        "buryCorpse",
        "readTattered",
        "readCrumpled",
      },
      name = "Exploring",
    },
    {
      requirements = {
        { id = 1755, name = "Chisel" },
        { id = 1794, name = "Bronze wire" },
        { id = 526, name = "Bones", quantity = 3 },
      },
      recommended = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = -1, name = "Crumble undead spell for final boss", quantity = -1 },
        { id = 143, name = "Prayer potions", quantity = -1 },
        { name = "2 free inventory slots" },
      },
      steps = {
        "searchRocksOnCairn",
        "searchDolmen",
        "useChiselOnPommel",
        "useWireOnBeads",
        "searchPalms",
        "searchDoors",
        "makeKey",
        "useKeyOnDoor",
        "enterDoor",
        "useBonesOnDoor",
        "searchDolmenForFight",
        "killNazastarool",
        "pickupCorpse",
        "enterCairnAgain",
        "useCorpseOnDolmen",
      },
      name = "Free Rashiliyia",
    },
  },
  stepDefs = {
    buryCorpse = {
      id = "buryCorpse",
      highlights = {
        { coords = { 2795, 3089, 0 }, kind = "tile" },
        { id = 610, kind = "item" },
      },
      requires = {
        { id = 610, name = "Zadimus corpse" },
      },
      text = "Bury Zadimus's corpse in the middle of Tai Bwo Wannai.",
    },
    enterCairnAgain = {
      id = "enterCairnAgain",
      dialog = { "Yes please, I can think of nothing nicer!" },
      highlights = {
        { coords = { 2762, 2990, 0 }, kind = "object", name = "ZQROCKS" },
      },
      requires = {
        { id = 609, name = "Rashiliyia corpse" },
      },
      text = "Right-click search the rocks on Cairn Isle to enter the caverns again.",
    },
    enterDeeperCave = {
      id = "enterDeeperCave",
      dialog = { "Yes, I'll wriggle through." },
      highlights = {
        { coords = { 2888, 9373, 0 }, kind = "object", name = "SECRETRUBBLE" },
      },
      text = "Search the nearby cave-in to go deeper in the caverns.",
    },
    enterDoor = {
      id = "enterDoor",
      highlights = {
        { coords = { 2916, 3091, 0 }, kind = "object", name = "HILLSIDEDOORR_MULTI" },
      },
      requires = {
        { id = 616, name = "Beads of the dead" },
        { id = 526, name = "Bones", quantity = 3 },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Enter the doors behind the palm trees.",
    },
    killNazastarool = {
      id = "killNazastarool",
      highlights = {
        { coords = { 2892, 9488, 0 }, kind = "npc", name = "ZQ_MAINZOMBIE1" },
        { kind = "npc", name = "ZQ_MAINZOMBIE2" },
        { kind = "npc", name = "ZQ_MAINZOMBIE3" },
      },
      text = "Defeat Nazastarool's 3 forms. You can safe spot them over the tomb dolmen. The Crumble Undead spell is very strong against them.",
    },
    lookAtMound = {
      id = "lookAtMound",
      highlights = {
        { coords = { 2922, 3000, 0 }, kind = "object", name = "AHZARHOON_ENTRANCE" },
      },
      text = "Look at the mound of earth in south east Karamja.",
    },
    makeKey = {
      id = "makeKey",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 604, name = "Bone shard" },
      },
      text = "Use a chisel on the bone shard.",
    },
    pickupCorpse = {
      id = "pickupCorpse",
      requires = {
        { id = 609, name = "Rashiliyia corpse" },
      },
      text = "Pickup Rashiliyia's corpse.",
    },
    readCrumpled = {
      id = "readCrumpled",
      dialog = { "Yes please." },
      requires = {
        { id = 608, name = "Crumpled scroll" },
      },
      text = "Read the crumpled scroll.",
    },
    readTattered = {
      id = "readTattered",
      dialog = { "Yes please." },
      requires = {
        { id = 607, name = "Tattered scroll" },
      },
      text = "Read the tattered scroll.",
    },
    searchDolmen = {
      id = "searchDolmen",
      highlights = {
        { coords = { 2767, 9365, 0 }, kind = "object", name = "ZQDOLMEN" },
      },
      text = "Right-click search the tomb dolmen to the south.",
    },
    searchDolmenForFight = {
      id = "searchDolmenForFight",
      highlights = {
        { coords = { 2893, 9488, 0 }, kind = "object", name = "ZQRASHDOLMEN" },
      },
      text = "Search the tomb dolmen, ready to fight.",
    },
    searchDoors = {
      id = "searchDoors",
      highlights = {
        { coords = { 2916, 3091, 0 }, kind = "object", name = "HILLSIDEDOORR_MULTI" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Right-click search the carved doors behind the palm trees.",
    },
    searchFissure = {
      id = "searchFissure",
      dialog = { "Yes, I'll give it a go!" },
      highlights = {
        { coords = { 2922, 3000, 0 }, kind = "object", name = "AHZARHOON_ENTRANCE_FISSURE_WITHROPE" },
      },
      text = "Right-click search the fissure.",
    },
    searchForCorpse = {
      id = "searchForCorpse",
      dialog = { "Yes, I may find something else on the corpse." },
      highlights = {
        { coords = { 2935, 9326, 0 }, kind = "object", name = "ZQGALLOWS" },
      },
      text = "Right-click search the gallows in the north east corner for a corpse.",
    },
    searchForCrumpledScroll = {
      id = "searchForCrumpledScroll",
      highlights = {
        { coords = { 2939, 9285, 0 }, kind = "object", name = "ZQSACKS" },
      },
      text = "Search the old sacks to the east for a crumpled scroll.",
    },
    searchForTatteredScroll = {
      id = "searchForTatteredScroll",
      dialog = { "Yes, I'll carefully move the rocks to see what's behind them." },
      highlights = {
        { coords = { 2885, 9318, 0 }, kind = "object", name = "SECRETRUBBLEBOOK" },
      },
      text = "Search the loose rocks to the north for a tattered scroll.",
    },
    searchPalms = {
      id = "searchPalms",
      highlights = {
        { coords = { 2916, 3093, 0 }, kind = "object", name = "ZQQUEST_HIDYTREE" },
      },
      requires = {
        { id = 616, name = "Beads of the dead" },
        { id = 604, name = "Bone shard" },
        { id = 1755, name = "Chisel" },
        { id = 526, name = "Bones", quantity = 3 },
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = -1, name = "Crumble undead spell for final boss", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      text = "Search the palm trees in the north east of Karamja. Come equipped for a boss fight.",
    },
    searchRocksOnCairn = {
      id = "searchRocksOnCairn",
      dialog = { "Yes please, I can think of nothing nicer!" },
      highlights = {
        { coords = { 2762, 2990, 0 }, kind = "object", name = "ZQROCKS" },
      },
      text = "Right-click search the rocks on Cairn Isle.",
    },
    showBeltToTrufitus = {
      id = "showBeltToTrufitus",
      dialog = {
        "Mosol gave me something to show you.",
        "Mosol Rei said something about a legend?",
        "Why was it called Ah Za Rhoon?",
        "I am going to search for Ah Za Rhoon!",
        "Yes.",
      },
      highlights = {
        { coords = { 2809, 3085, 0 }, kind = "npc", name = "TRUFITUS" },
      },
      requires = {
        { id = 625, name = "Wampum belt" },
      },
      text = "Show the wampum belt to Trufitus in Tai Bwo Wannai village.",
    },
    talkToMosol = {
      id = "talkToMosol",
      dialog = {
        "Why do I need to run?",
        "Rashiliyia? Who is she?",
        "I'll go to see the Shaman.",
        "Yes, I'm sure and I'll take the Wampum belt to Trufitus.",
        1,
        "What can we do?",
      },
      highlights = {
        { coords = { 2884, 2951, 0 }, kind = "npc", name = "MOSOL_REI" },
      },
      text = "Talk to Mosol Rei east of Shilo Village in south Karamja to receive a wampum belt.",
    },
    useBonesOnDoor = {
      id = "useBonesOnDoor",
      highlights = {
        { coords = { 2892, 9480, 0 }, kind = "object", name = "THZQ_TOMBROOML1" },
        { id = 526, kind = "item" },
      },
      requires = {
        { id = 616, name = "Beads of the dead" },
        { id = 526, name = "Bones", quantity = 3 },
      },
      text = "Equip the beads of the dead, then make your way through the gate, down the rocks, then to the south west corner. Use bones on the door there.",
    },
    useChiselOnPommel = {
      id = "useChiselOnPommel",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 623, name = "Sword pommel" },
      },
      text = "Use a chisel on the pommel.",
    },
    useChiselOnStone = {
      id = "useChiselOnStone",
      highlights = {
        { coords = { 2901, 9379, 0 }, kind = "object", name = "ZQSECRETSTONE" },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Use a chisel on the strange looking stone to the south.",
    },
    useCorpseOnDolmen = {
      id = "useCorpseOnDolmen",
      highlights = {
        { coords = { 2767, 9365, 0 }, kind = "object", name = "ZQDOLMEN" },
        { id = 609, kind = "item" },
      },
      requires = {
        { id = 609, name = "Rashiliyia corpse" },
      },
      text = "Use Rashiliyia's corpse on the dolmen to the south.",
    },
    useKeyOnDoor = {
      id = "useKeyOnDoor",
      highlights = {
        { coords = { 2916, 3091, 0 }, kind = "object", name = "HILLSIDEDOORR_MULTI" },
      },
      requires = {
        { name = "Bone key" },
      },
      text = "Use the bone key on the doors behind the palm trees.",
    },
    useRopeOnFissure = {
      id = "useRopeOnFissure",
      highlights = {
        { coords = { 2922, 3000, 0 }, kind = "object", name = "AHZARHOON_ENTRANCE_FISSURE" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the fissure.",
    },
    useSpadeOnGround = {
      id = "useSpadeOnGround",
      highlights = {
        { coords = { 2922, 3000, 0 }, kind = "object", name = "AHZARHOON_ENTRANCE" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Use a spade on the ground in south east Karamja.",
    },
    useTorchOnFissure = {
      id = "useTorchOnFissure",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2922, 3000, 0 }, kind = "object", name = "AHZARHOON_ENTRANCE_FISSURE" },
      },
      requires = {
        { id = 594, name = "Lit torch or candle" },
      },
      substeps = {
        { id = "lookAtMound" },
      },
      text = "Use a lit torch or candle on the fissure.",
    },
    useWireOnBeads = {
      id = "useWireOnBeads",
      requires = {
        { id = 1794, name = "Bronze wire" },
        { id = 618, name = "Bone beads" },
      },
      text = "Use bronze wire on the beads.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "showBeltToTrufitus",
          when = {
            { has = 625 },
          },
        },
        { id = "talkToMosol", when = {} },
      },
      trackerValue = 0,
    },
    { id = "useSpadeOnGround", trackerValue = 1 },
    { id = "useSpadeOnGround", trackerValue = 2 },
    { id = "useSpadeOnGround", trackerValue = 3 },
    {
      rules = {
        {
          id = "lookAtMound",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "useTorchOnFissure", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "lookAtMound",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "useRopeOnFissure", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "useKeyOnDoor",
          when = {
            {
              all = {
                { has = 616 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "makeKey",
          when = {
            {
              all = {
                { has = 616 },
                {
                  any = {
                    { widget = { "examining the door," } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "searchDoors",
          when = {
            {
              all = {
                { has = 616 },
                { gte = 1, varbit = "ZQDOOR_MULTI" },
              },
            },
          },
        },
        {
          id = "searchPalms",
          when = {
            {
              all = {
                { has = 616 },
              },
            },
          },
        },
        {
          id = "useWireOnBeads",
          when = {
            { has = 618 },
          },
        },
        {
          id = "useChiselOnPommel",
          when = {
            { has = 623 },
          },
        },
        {
          id = "searchDolmen",
          when = {
            { box = { 2751, 9353, 2770, 9397, 0 } },
          },
        },
        {
          id = "searchRocksOnCairn",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                {
                  any = {
                    { widget = { "rashiliyia's rage went unchecked." } },
                    { has = 616 },
                  },
                  once = true,
                },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readCrumpled",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readTattered",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "buryCorpse",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = { 610, 604 } },
              },
            },
          },
        },
        {
          id = "searchForCorpse",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
                { has = 608 },
              },
            },
          },
        },
        {
          id = "searchForCrumpledScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
              },
            },
          },
        },
        {
          id = "searchForTatteredScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "enterDeeperCave",
          when = {
            {
              all = {
                { box = { 2870, 9330, 2950, 9407, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "useChiselOnStone",
          when = {
            { box = { 2870, 9330, 2950, 9407, 0 } },
          },
        },
        {
          id = "lookAtMound",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "searchFissure", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "useKeyOnDoor",
          when = {
            {
              all = {
                { has = 616 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "makeKey",
          when = {
            {
              all = {
                { has = 616 },
                {
                  any = {
                    { widget = { "examining the door," } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "searchDoors",
          when = {
            {
              all = {
                { has = 616 },
                { gte = 1, varbit = "ZQDOOR_MULTI" },
              },
            },
          },
        },
        {
          id = "searchPalms",
          when = {
            {
              all = {
                { has = 616 },
              },
            },
          },
        },
        {
          id = "useWireOnBeads",
          when = {
            { has = 618 },
          },
        },
        {
          id = "useChiselOnPommel",
          when = {
            { has = 623 },
          },
        },
        {
          id = "searchDolmen",
          when = {
            { box = { 2751, 9353, 2770, 9397, 0 } },
          },
        },
        {
          id = "searchRocksOnCairn",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                {
                  any = {
                    { widget = { "rashiliyia's rage went unchecked." } },
                    { has = 616 },
                  },
                  once = true,
                },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readCrumpled",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readTattered",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "buryCorpse",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = { 610, 604 } },
              },
            },
          },
        },
        {
          id = "searchForCorpse",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
                { has = 608 },
              },
            },
          },
        },
        {
          id = "searchForCrumpledScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
              },
            },
          },
        },
        {
          id = "searchForTatteredScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "enterDeeperCave",
          when = {
            {
              all = {
                { box = { 2870, 9330, 2950, 9407, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "useChiselOnStone",
          when = {
            { box = { 2870, 9330, 2950, 9407, 0 } },
          },
        },
        {
          id = "lookAtMound",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "searchFissure", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "useKeyOnDoor",
          when = {
            {
              all = {
                { has = 616 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "makeKey",
          when = {
            {
              all = {
                { has = 616 },
                {
                  any = {
                    { widget = { "examining the door," } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "searchDoors",
          when = {
            {
              all = {
                { has = 616 },
                { gte = 1, varbit = "ZQDOOR_MULTI" },
              },
            },
          },
        },
        {
          id = "searchPalms",
          when = {
            {
              all = {
                { has = 616 },
              },
            },
          },
        },
        {
          id = "useWireOnBeads",
          when = {
            { has = 618 },
          },
        },
        {
          id = "useChiselOnPommel",
          when = {
            { has = 623 },
          },
        },
        {
          id = "searchDolmen",
          when = {
            { box = { 2751, 9353, 2770, 9397, 0 } },
          },
        },
        {
          id = "searchRocksOnCairn",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                {
                  any = {
                    { widget = { "rashiliyia's rage went unchecked." } },
                    { has = 616 },
                  },
                  once = true,
                },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readCrumpled",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readTattered",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "buryCorpse",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = { 610, 604 } },
              },
            },
          },
        },
        {
          id = "searchForCorpse",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
                { has = 608 },
              },
            },
          },
        },
        {
          id = "searchForCrumpledScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
              },
            },
          },
        },
        {
          id = "searchForTatteredScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "enterDeeperCave",
          when = {
            {
              all = {
                { box = { 2870, 9330, 2950, 9407, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "useChiselOnStone",
          when = {
            { box = { 2870, 9330, 2950, 9407, 0 } },
          },
        },
        {
          id = "lookAtMound",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "searchFissure", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "useKeyOnDoor",
          when = {
            {
              all = {
                { has = 616 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "makeKey",
          when = {
            {
              all = {
                { has = 616 },
                {
                  any = {
                    { widget = { "examining the door," } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "searchDoors",
          when = {
            {
              all = {
                { has = 616 },
                { gte = 1, varbit = "ZQDOOR_MULTI" },
              },
            },
          },
        },
        {
          id = "searchPalms",
          when = {
            {
              all = {
                { has = 616 },
              },
            },
          },
        },
        {
          id = "useWireOnBeads",
          when = {
            { has = 618 },
          },
        },
        {
          id = "useChiselOnPommel",
          when = {
            { has = 623 },
          },
        },
        {
          id = "searchDolmen",
          when = {
            { box = { 2751, 9353, 2770, 9397, 0 } },
          },
        },
        {
          id = "searchRocksOnCairn",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                {
                  any = {
                    { widget = { "rashiliyia's rage went unchecked." } },
                    { has = 616 },
                  },
                  once = true,
                },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readCrumpled",
          when = {
            {
              all = {
                { has = 606 },
                { gte = 9, varbit = "ZOMBIEQUEEN" },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "readTattered",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = 604 },
              },
            },
          },
        },
        {
          id = "buryCorpse",
          when = {
            {
              all = {
                { has = 606 },
                { has = 607 },
                { has = 608 },
                { has = { 610, 604 } },
              },
            },
          },
        },
        {
          id = "searchForCorpse",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
                { has = 608 },
              },
            },
          },
        },
        {
          id = "searchForCrumpledScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
                { has = 607 },
              },
            },
          },
        },
        {
          id = "searchForTatteredScroll",
          when = {
            {
              all = {
                { box = { 2878, 9282, 2942, 9333, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "enterDeeperCave",
          when = {
            {
              all = {
                { box = { 2870, 9330, 2950, 9407, 0 } },
                { has = 606 },
              },
            },
          },
        },
        {
          id = "useChiselOnStone",
          when = {
            { box = { 2870, 9330, 2950, 9407, 0 } },
          },
        },
        {
          id = "lookAtMound",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "searchFissure", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "useBonesOnDoor",
          when = {
            { box = { 2833, 9463, 2943, 9533, 0 } },
          },
        },
        { id = "enterDoor", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "useBonesOnDoor",
          when = {
            { box = { 2833, 9463, 2943, 9533, 0 } },
          },
        },
        { id = "enterDoor", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "useCorpseOnDolmen",
          when = {
            {
              all = {
                { has = 609 },
                { box = { 2751, 9353, 2770, 9397, 0 } },
              },
            },
          },
        },
        {
          id = "enterCairnAgain",
          when = {
            { has = 609 },
          },
        },
        {
          id = "pickupCorpse",
          when = {
            { npc = 609 },
          },
        },
        {
          id = "killNazastarool",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchDolmenForFight",
          when = {
            { box = { 2833, 9463, 2943, 9533, 0 } },
          },
        },
        { id = "enterDoor", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "useCorpseOnDolmen",
          when = {
            {
              all = {
                { has = 609 },
                { box = { 2751, 9353, 2770, 9397, 0 } },
              },
            },
          },
        },
        {
          id = "enterCairnAgain",
          when = {
            { has = 609 },
          },
        },
        {
          id = "pickupCorpse",
          when = {
            { npc = 609 },
          },
        },
        {
          id = "killNazastarool",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchDolmenForFight",
          when = {
            { box = { 2833, 9463, 2943, 9533, 0 } },
          },
        },
        { id = "enterDoor", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "useCorpseOnDolmen",
          when = {
            {
              all = {
                { has = 609 },
                { box = { 2751, 9353, 2770, 9397, 0 } },
              },
            },
          },
        },
        {
          id = "enterCairnAgain",
          when = {
            { has = 609 },
          },
        },
        {
          id = "pickupCorpse",
          when = {
            { npc = 609 },
          },
        },
        {
          id = "killNazastarool",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchDolmenForFight",
          when = {
            { box = { 2833, 9463, 2943, 9533, 0 } },
          },
        },
        { id = "enterDoor", when = {} },
      },
      trackerValue = 14,
    },
  },
  spec = "1.0",
}
