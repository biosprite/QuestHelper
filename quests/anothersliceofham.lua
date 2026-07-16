return {
  id = "another_slice_of_ham",
  title = "Another Slice Of Ham",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "SLICE_BASE" },
  requirements = {
    quests = {
      { title = "Death To The Dorgeshuun" },
      { title = "The Giant Dwarf" },
      { title = "The Dig Site" },
    },
    skills = {
      { level = 15, skill = "Attack" },
      { level = 25, skill = "Prayer" },
    },
  },
  itemsRequired = {
    { name = "A light source" },
    { id = 590, name = "Tinderbox" },
    { id = -1, name = "Magic or ranged combat gear", quantity = -1 },
    { id = 954, name = "Rope" },
  },
  recommended = {
    items = {
      { id = 14756, name = "Lumbridge teleports", quantity = 3 },
    },
  },
  enemies = {
    { name = "H.A.M. Archer (level 30)" },
    { name = "H.A.M. Mage (level 30)" },
    { name = "Sigmund (level 64)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "3000 Mining XP",
      "3000 Prayer XP",
      "1 x An Ancient Mace",
      "Dorgeshuun Train Access.",
      "Ability to buy Goblin Village Teleport Spheres",
    },
  },
  sections = {
    {
      requirements = {
        { name = "A light source" },
      },
      steps = { "goTalkToUrtag", "goTalkToTegdak", "goGetArtefacts", "goTalkToScribe" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = -1, name = "Magic or ranged combat gear", quantity = -1 },
      },
      steps = { "goTalkToOldak", "talkToGenerals", "goUpLadder", "killHamMageAndArcher", "talkToGeneralsAgain" },
      name = "To Goblin Village",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 11061, name = "Ancient mace" },
        { name = "A light source" },
        { id = 954, name = "Rope" },
      },
      steps = {
        "talkToSergeant",
        "enterSwamp",
        "climbEnterHamBase",
        "goToCrate",
        "lureHamMember",
        "enterFinalFight",
        "useSpecial",
        "untieZanik",
      },
      name = "Saving Zanik",
    },
  },
  shared = {
    goToCityF0 = {
      rules = {
        {
          highlights = {
            { coords = { 3317, 9601, 0 }, kind = "object", name = "CAVE_GOBLIN_CITY_DOORR" },
          },
          text = "Enter Dorgesh-Kaan.",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3230, 9610, 0 }, kind = "npc", name = "LOST_TRIBE_GUIDE" },
          },
          text = "Travel with Kazgar to shortcut to Mistag.",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3219, 9618, 0 }, kind = "object", name = "LOST_TRIBE_CELLAR_WALL" },
          },
          text = "",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3209, 3216, 0 }, kind = "object", name = "QIP_COOK_TRAPDOOR_OPEN" },
          },
          text = "Enter the Lumbridge Castle basement.",
          when = {},
        },
      },
    },
    goToCityF1 = {
      rules = {
        {
          highlights = {
            { coords = { 2721, 5360, 0 }, kind = "object", name = "DORGESH_1STAIRS_POSH" },
          },
          text = "Climb up to the next floor.",
          when = {
            { box = { 2688, 5248, 2750, 5375, 0 } },
          },
        },
        { ["goto"] = "goToCityF0", when = {} },
      },
    },
  },
  stepDefs = {
    climbEnterHamBase = {
      id = "climbEnterHamBase",
      highlights = {
        { coords = { 3171, 9568, 0 }, kind = "object", name = "SLICE_LADDER_SWAMP" },
      },
      text = "Climb down the ladder to the secret H.A.M. base.",
    },
    defeatSigmund = {
      id = "defeatSigmund",
      highlights = {
        { coords = { 2543, 5511, 0 }, kind = "npc", name = "SLICE_SIGMUND_NOPRAYER" },
      },
      text = "Defeat Sigmund.",
    },
    enterFinalFight = {
      id = "enterFinalFight",
      highlights = {
        { coords = { 2413, 5526, 0 }, kind = "object", name = "SLICE_LADDERTOP" },
      },
      text = "Climb down the ladder.",
    },
    enterRailway = {
      id = "enterRailway",
      highlights = {
        { coords = { 2695, 5277, 1 }, kind = "object", name = "SLICE_GOBLIN_STATION_ENTRANCE" },
      },
      text = "Enter the railway entrance in the south west of Dorgesh-Kaan.",
    },
    enterSwamp = {
      id = "enterSwamp",
      highlights = {
        { coords = { 3188, 3161, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 11061, name = "Ancient mace" },
        { name = "A light source" },
        { id = 954, name = "Rope" },
      },
      text = "Enter the Lumbridge Swamp Caves.",
    },
    goGetArtefacts = {
      id = "goGetArtefacts",
      rules = {
        {
          highlights = {
            { coords = { 2512, 5564, 0 }, kind = "npc", name = "SLICE_GOBLIN_ARCHAEOLOGIST" },
          },
          requires = {
            { id = 11048, name = "Armour shard" },
            { id = 11054, name = "Shield fragment" },
            { id = 11052, name = "Helmet fragment" },
            { id = 11056, name = "Sword fragment" },
            { name = "Axe head" },
            { name = "Mace" },
          },
          text = "Show Tegdak the artefacts.",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_1" },
                    { has = 11048 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_2" },
                    { has = 11054 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_3" },
                    { has = 11052 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_4" },
                    { has = 11056 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_5" },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_6" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5559, 0 }, kind = "object", name = "SLICE_TABLE_01" },
          },
          requires = {
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
          },
          text = "Clean the artefacts on the specimen table.",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
                { gte = 1, varbit = "SLICE_ARTIFACT_4" },
                { gte = 1, varbit = "SLICE_ARTIFACT_5" },
                { gte = 1, varbit = "SLICE_ARTIFACT_6" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5539, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_06" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
                { gte = 1, varbit = "SLICE_ARTIFACT_4" },
                { gte = 1, varbit = "SLICE_ARTIFACT_5" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2512, 5544, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_05" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
                { gte = 1, varbit = "SLICE_ARTIFACT_4" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2511, 5547, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_04" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5550, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_03" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2511, 5561, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_02" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5563, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_01" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Dig up the 6 artefacts in the railway tunnel, clean them, and show them to Tegdak.",
    },
    goTalkToOldak = {
      id = "goTalkToOldak",
      dialog = { "Yes" },
      rules = {
        {
          highlights = {
            { coords = { 2704, 5365, 0 }, kind = "npc", name = "LOTG_OLDAK_CUTSCENE" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 0 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2721, 5360, 1 }, kind = "object", name = "DORGESH_1STAIRS_POSH_TOP" },
          },
          text = "Go downstairs.",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 1 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "leaveRailway",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "talkToZanikRailway",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF0", when = {} },
      },
      text = "Talk to Oldak in the north west of Dorgesh-Kaan with Zanik.",
    },
    goTalkToScribe = {
      id = "goTalkToScribe",
      dialog = { "Yes" },
      rules = {
        {
          highlights = {
            { coords = { 2716, 5369, 1 }, kind = "npc", name = "DORGESH_MALE_SCRIBE" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 1 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "leaveRailway",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "talkToZanikRailway",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Talk to Zanik in the railway, and then go talk to the Goblin Scribe in the north of Dorgesh-Kaan with her.",
    },
    goTalkToTegdak = {
      id = "goTalkToTegdak",
      rules = {
        {
          highlights = {
            { coords = { 2512, 5564, 0 }, kind = "npc", name = "SLICE_GOBLIN_ARCHAEOLOGIST" },
          },
          text = "",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Talk to Tegdak through the doorway in south-west Dorgesh-Kaan.",
    },
    goTalkToUrtag = {
      id = "goTalkToUrtag",
      dialog = { "What are you arguing about?", "I'd love to help!" },
      rules = {
        {
          highlights = {
            { coords = { 2733, 5366, 1 }, kind = "npc", name = "DORGESH_URTAQ" },
          },
          text = "Talk to Ur-tag in the north east building.",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Travel to Dorgesh-Kaan under Lumbridge, and talk to Ur-tag there.",
    },
    goToCrate = {
      id = "goToCrate",
      highlights = {
        { coords = { 2408, 5538, 0 }, kind = "object", name = "SLICE_STEALTH_CRATE_STACKED" },
      },
      substeps = {
        { id = "waitAtCrate" },
      },
      text = "Hide behind the marked crate, and wait for the guards to walk past and around the corner.",
    },
    goUpLadder = {
      id = "goUpLadder",
      highlights = {
        { coords = { 2949, 3496, 0 }, kind = "object", name = "SLICE_GOBLIN_LADDER_BOTTOM" },
      },
      text = "Make your way to the tower to the north-east, using the buildings as cover, and climb up the ladder.",
    },
    killHamMageAndArcher = {
      id = "killHamMageAndArcher",
      highlights = {
        { coords = { 2957, 3496, 0 }, kind = "npc", name = "SLICE_HAM_MAGE" },
        { kind = "npc", name = "SLICE_HAM_ARCHER" },
      },
      requires = {
        { id = -1, name = "Magic or ranged combat gear", quantity = -1 },
      },
      text = "Kill the H.A.M. Mage and H.A.M. Archer with a ranged/magic weapon.",
    },
    leaveRailway = {
      id = "leaveRailway",
      highlights = {
        { coords = { 2521, 5607, 0 }, kind = "object", name = "SLICE_UNDERGROUND_WALL_EXIT_GOBLIN" },
      },
      text = "Leave the railway.",
    },
    lureHamMember = {
      id = "lureHamMember",
      highlights = {
        { coords = { 2412, 5537, 0 }, kind = "tile" },
      },
      text = "Run out in front of the final guard, and wait for one of the sergeants to attack them.",
    },
    talkToGenerals = {
      id = "talkToGenerals",
      highlights = {
        { coords = { 2957, 3512, 0 }, kind = "npc", name = "GENERAL_WARTFACE_GREEN" },
      },
      requires = {
        { id = -1, name = "Magic or ranged combat gear", quantity = -1 },
      },
      text = "Talk to General Wartface and General Bentnoze in Goblin Village.",
    },
    talkToGeneralsAgain = {
      id = "talkToGeneralsAgain",
      highlights = {
        { coords = { 2957, 3512, 0 }, kind = "npc", name = "GENERAL_WARTFACE_GREEN" },
      },
      text = "Talk to General Wartface and General Bentnoze in Goblin Village again.",
    },
    talkToSergeant = {
      id = "talkToSergeant",
      highlights = {
        { coords = { 3188, 3161, 0 }, kind = "npc", name = "SLICE_SERGEANT_SLIMETOES" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 11061, name = "Ancient mace" },
        { name = "A light source" },
      },
      text = "Talk to the Sergeants in Lumbridge Swamp.",
    },
    talkToZanikRailway = {
      id = "talkToZanikRailway",
      highlights = {
        { coords = { 2512, 5564, 0 }, kind = "npc", name = "SLICE_ZANIK_MULTI_THERE" },
      },
      text = "Talk to Zanik.",
    },
    untieZanik = {
      id = "untieZanik",
      highlights = {
        { coords = { 2542, 5513, 0 }, kind = "object", name = "SLICE_ZANIK_TIED_UP" },
      },
      text = "Untie Zanik.",
    },
    useSpecial = {
      id = "useSpecial",
      highlights = {
        { coords = { 2543, 5511, 0 }, kind = "npc", name = "SLICE_SIGMUND_SHOWDOWN" },
        { kind = "npc", name = "SLICE_SIGMUND_MELEE" },
        { kind = "npc", name = "SLICE_SIGMUND_RANGED" },
        { kind = "npc", name = "SLICE_SIGMUND_MAGIC" },
      },
      requires = {
        { id = 11061, name = "Ancient mace" },
      },
      substeps = {
        { id = "defeatSigmund" },
      },
      text = "When Sigmund starts using protection prayers, use the ancient mace's special attack on Sigmund to remove them and then defeat him.",
    },
    waitAtCrate = { id = "waitAtCrate", text = "Wait for the guards to go around the corner." },
  },
  steps = {
    {
      id = "goTalkToUrtag",
      dialog = { "What are you arguing about?", "I'd love to help!" },
      rules = {
        {
          highlights = {
            { coords = { 2733, 5366, 1 }, kind = "npc", name = "DORGESH_URTAQ" },
          },
          text = "Talk to Ur-tag in the north east building.",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Travel to Dorgesh-Kaan under Lumbridge, and talk to Ur-tag there.",
      trackerValue = 0,
    },
    {
      id = "goTalkToTegdak",
      rules = {
        {
          highlights = {
            { coords = { 2512, 5564, 0 }, kind = "npc", name = "SLICE_GOBLIN_ARCHAEOLOGIST" },
          },
          text = "",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Talk to Tegdak through the doorway in south-west Dorgesh-Kaan.",
      trackerValue = 1,
    },
    {
      id = "goGetArtefacts",
      rules = {
        {
          highlights = {
            { coords = { 2512, 5564, 0 }, kind = "npc", name = "SLICE_GOBLIN_ARCHAEOLOGIST" },
          },
          requires = {
            { id = 11048, name = "Armour shard" },
            { id = 11054, name = "Shield fragment" },
            { id = 11052, name = "Helmet fragment" },
            { id = 11056, name = "Sword fragment" },
            { name = "Axe head" },
            { name = "Mace" },
          },
          text = "Show Tegdak the artefacts.",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_1" },
                    { has = 11048 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_2" },
                    { has = 11054 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_3" },
                    { has = 11052 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_4" },
                    { has = 11056 },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_5" },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { eq = 2, varbit = "SLICE_ARTIFACT_6" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5559, 0 }, kind = "object", name = "SLICE_TABLE_01" },
          },
          requires = {
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
            { name = "Artefact" },
          },
          text = "Clean the artefacts on the specimen table.",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
                { gte = 1, varbit = "SLICE_ARTIFACT_4" },
                { gte = 1, varbit = "SLICE_ARTIFACT_5" },
                { gte = 1, varbit = "SLICE_ARTIFACT_6" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5539, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_06" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
                { gte = 1, varbit = "SLICE_ARTIFACT_4" },
                { gte = 1, varbit = "SLICE_ARTIFACT_5" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2512, 5544, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_05" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
                { gte = 1, varbit = "SLICE_ARTIFACT_4" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2511, 5547, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_04" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
                { gte = 1, varbit = "SLICE_ARTIFACT_3" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5550, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_03" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
                { gte = 1, varbit = "SLICE_ARTIFACT_2" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2511, 5561, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_02" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { gte = 1, varbit = "SLICE_ARTIFACT_1" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2513, 5563, 0 }, kind = "object", name = "SLICE_ARTIFACT_HOTSPOT_01" },
            { id = 676, kind = "item" },
          },
          requires = {
            { id = 676, name = "Trowel" },
          },
          text = "",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Dig up the 6 artefacts in the railway tunnel, clean them, and show them to Tegdak.",
      trackerValue = 2,
    },
    {
      id = "goTalkToScribe",
      dialog = { "Yes" },
      rules = {
        {
          highlights = {
            { coords = { 2716, 5369, 1 }, kind = "npc", name = "DORGESH_MALE_SCRIBE" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 1 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "leaveRailway",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "talkToZanikRailway",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF1", when = {} },
      },
      text = "Talk to Zanik in the railway, and then go talk to the Goblin Scribe in the north of Dorgesh-Kaan with her.",
      trackerValue = 3,
    },
    {
      id = "goTalkToOldak",
      dialog = { "Yes" },
      rules = {
        {
          highlights = {
            { coords = { 2704, 5365, 0 }, kind = "npc", name = "LOTG_OLDAK_CUTSCENE" },
          },
          text = "",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 0 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2721, 5360, 1 }, kind = "object", name = "DORGESH_1STAIRS_POSH_TOP" },
          },
          text = "Go downstairs.",
          when = {
            {
              all = {
                { box = { 2688, 5248, 2750, 5375, 1 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "leaveRailway",
          when = {
            {
              all = {
                { box = { 2505, 5527, 2523, 5630, 0 } },
                { eq = 0, varbit = "SLICE_ZANIK_AT_DIG" },
              },
            },
          },
        },
        {
          id = "talkToZanikRailway",
          when = {
            { box = { 2505, 5527, 2523, 5630, 0 } },
          },
        },
        {
          id = "enterRailway",
          when = {
            { box = { 2688, 5248, 2750, 5375, 1 } },
          },
        },
        { ["goto"] = "goToCityF0", when = {} },
      },
      text = "Talk to Oldak in the north west of Dorgesh-Kaan with Zanik.",
      trackerValue = 4,
    },
    { id = "talkToGenerals", trackerValue = 5 },
    {
      rules = {
        {
          id = "killHamMageAndArcher",
          when = {
            { box = { 2946, 3493, 2960, 3500, 0 } },
          },
        },
        {
          id = "goUpLadder",
          when = {
            { box = { 2944, 3488, 2965, 3520, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2955, 3501, 0 }, kind = "tile" },
          },
          requires = {
            { id = -1, name = "Magic or ranged combat gear", quantity = -1 },
          },
          text = "Go to Goblin Village, ready to fight.",
          when = {},
        },
      },
      trackerValue = 6,
    },
    { id = "talkToGeneralsAgain", trackerValue = 7 },
    { id = "talkToSergeant", trackerValue = 8 },
    {
      rules = {
        {
          id = "defeatSigmund",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useSpecial",
          when = {
            { box = { 2532, 5509, 2553, 5520, 0 } },
          },
        },
        {
          id = "enterFinalFight",
          when = {
            {
              all = {
                { box = { 2393, 5525, 2414, 5560, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "lureHamMember",
          when = {
            {
              all = {
                { box = { 2393, 5525, 2414, 5560, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "waitAtCrate",
          when = {
            {
              all = {
                { box = { 2393, 5525, 2414, 5560, 0 } },
                { eq = 1, varbit = "SLICE_HIDING" },
              },
            },
          },
        },
        {
          id = "goToCrate",
          when = {
            { box = { 2393, 5525, 2414, 5560, 0 } },
          },
        },
        {
          id = "climbEnterHamBase",
          when = {
            { box = { 3138, 9536, 3261, 9601, 0 } },
          },
        },
        { id = "enterSwamp", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "untieZanik",
          when = {
            { box = { 2532, 5509, 2553, 5520, 0 } },
          },
        },
        {
          id = "enterFinalFight",
          when = {
            { box = { 2393, 5525, 2414, 5560, 0 } },
          },
        },
        {
          id = "climbEnterHamBase",
          when = {
            { box = { 3138, 9536, 3261, 9601, 0 } },
          },
        },
        { id = "enterSwamp", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
