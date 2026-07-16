return {
  id = "in_search_of_the_myreque",
  title = "In Search Of The Myreque",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MYREQUE4_2ND_VAR" },
  requirements = {
    quests = {
      { title = "Nature Spirit" },
    },
    skills = {
      { boostable = true, level = 25, skill = "Agility" },
    },
  },
  itemsRequired = {
    { id = 45449, name = "Steel longsword" },
    { id = 45445, name = "Steel sword", quantity = 2 },
    { id = 45443, name = "Steel mace" },
    { id = 45451, name = "Steel warhammer" },
    { id = 45441, name = "Steel dagger" },
    { id = 1539, name = "Steel nails", quantity = 225 },
    {
      oneOf = { { id = 995, name = "Coins", quantity = 10 }, { id = 4202, name = "Ring of Charos" } },
      name = "10 coins or a Ring of Charos (a)",
    },
    { name = "Charges in a druid pouch", quantity = 5 },
    { id = 2347, name = "Hammer" },
    { id = 960, name = "Plank", quantity = 6 },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { name = "Teleport to Mort'ton, such as minigame teleport or Barrows Teleport" },
      { id = 2963, name = "Silver sickle (b) to collect Mort Myre fungi (requires prayer points)" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "600 Attack XP",
      "600 Defence XP",
      "600 Strength XP",
      "600 Hitpoints XP",
      "600 Crafting XP",
      "A quick route to Mort'ton",
    },
  },
  sections = {
    {
      requirements = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45443, name = "Steel mace" },
        { id = 45451, name = "Steel warhammer" },
        { id = 45441, name = "Steel dagger" },
        { id = 1539, name = "Steel nails", quantity = 225 },
        { name = "10 coins or a Ring of Charos (a)" },
        { name = "Charges in a druid pouch", quantity = 5 },
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 6 },
      },
      steps = {
        "talkToVanstrom",
        "fillDruidPouch",
        "talkToCyreg",
        "boardBoat",
        "climbTree",
        "repairBridge1",
        "talkToCurpile",
        "enterDoors",
        "enterCave",
        "talkToVeliaf",
        "talkToMembers",
        "talkToVeliafAgain",
        "killHellhound",
        "talkToVeliafToLeave",
        "leaveCave",
        "goUpToCanifis",
        "talkToStranger",
      },
      name = "Helping the Myreque",
    },
  },
  stepDefs = {
    boardBoat = {
      id = "boardBoat",
      dialog = { "Yes. I'll pay the ten gold." },
      highlights = {
        { coords = { 3524, 3285, 0 }, kind = "object", name = "ROUTE_ROWBOAT_MORTTON" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { name = "Steel nails", quantity = 225 },
        { id = 45451, name = "Steel warhammer" },
        { id = 960, name = "Plank", quantity = 3 },
        { id = 2347, name = "Hammer" },
      },
      text = "Board the swamp boaty in Mort'ton. If you forgot coins, you can obtain some by killing afflicted.",
    },
    climbTree = {
      id = "climbTree",
      highlights = {
        { coords = { 3502, 3426, 0 }, kind = "object", name = "SPOOKY_TREE_BASE_FORBRIDGE" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { name = "Steel nails", quantity = 225 },
        { id = 45451, name = "Steel warhammer" },
        { id = 960, name = "Plank", quantity = 3 },
        { id = 2347, name = "Hammer" },
      },
      substeps = {
        { id = "climbTree2" },
        { id = "climbTree3" },
        { id = "climbTree4" },
      },
      text = "Climb the tree to the north of the boat.",
    },
    climbTree2 = {
      id = "climbTree2",
      highlights = {
        { coords = { 3502, 3426, 0 }, kind = "object", name = "SPOOKY_TREE_BASE_FORBRIDGE" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { name = "Steel nails", quantity = 150 },
        { id = 45451, name = "Steel warhammer" },
        { id = 960, name = "Plank", quantity = 2 },
        { id = 2347, name = "Hammer" },
      },
      text = "Climb the tree to the north of the boat.",
    },
    climbTree3 = {
      id = "climbTree3",
      highlights = {
        { coords = { 3502, 3426, 0 }, kind = "object", name = "SPOOKY_TREE_BASE_FORBRIDGE" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { name = "Steel nails", quantity = 75 },
        { id = 45451, name = "Steel warhammer" },
        { id = 960, name = "Plank" },
        { id = 2347, name = "Hammer" },
      },
      text = "Climb the tree to the north of the boat.",
    },
    climbTree4 = {
      id = "climbTree4",
      highlights = {
        { coords = { 3502, 3426, 0 }, kind = "object", name = "SPOOKY_TREE_BASE_FORBRIDGE" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { id = 45451, name = "Steel warhammer" },
      },
      text = "Climb the tree to the north of the boat.",
    },
    climbTreeHellhound = {
      id = "climbTreeHellhound",
      highlights = {
        { coords = { 3502, 3426, 0 }, kind = "object", name = "SPOOKY_TREE_BASE_FORBRIDGE" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Climb the tree to the north of the boat.",
    },
    climbTreeLeave = {
      id = "climbTreeLeave",
      highlights = {
        { coords = { 3502, 3426, 0 }, kind = "object", name = "SPOOKY_TREE_BASE_FORBRIDGE" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { id = 45451, name = "Steel warhammer" },
      },
      text = "Climb the tree to the north of the boat.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 3492, 9823, 0 }, kind = "object", name = "ROUTE_CAVEWALLTUNNEL" },
      },
      text = "Enter the cave to the north on the east side.",
    },
    enterCaveHellhound = {
      id = "enterCaveHellhound",
      highlights = {
        { coords = { 3492, 9823, 0 }, kind = "object", name = "ROUTE_CAVEWALLTUNNEL" },
      },
      text = "Enter the cave to the north on the east side.",
    },
    enterCaveLeave = {
      id = "enterCaveLeave",
      highlights = {
        { coords = { 3492, 9823, 0 }, kind = "object", name = "ROUTE_CAVEWALLTUNNEL" },
      },
      text = "Enter the cave to the north on the east side.",
    },
    enterDoors = {
      id = "enterDoors",
      highlights = {
        { coords = { 3509, 3448, 0 }, kind = "object", name = "FREEDOMFIGHTERENTRANCER" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { id = 45451, name = "Steel warhammer" },
      },
      text = "Enter the wooden doors north of Curpile.",
    },
    enterDoorsHellhound = {
      id = "enterDoorsHellhound",
      highlights = {
        { coords = { 3509, 3448, 0 }, kind = "object", name = "FREEDOMFIGHTERENTRANCER" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Enter the wooden doors north of Curpile.",
    },
    enterDoorsLeave = {
      id = "enterDoorsLeave",
      highlights = {
        { coords = { 3509, 3448, 0 }, kind = "object", name = "FREEDOMFIGHTERENTRANCER" },
      },
      text = "Enter the wooden doors north of Curpile.",
    },
    fillDruidPouch = {
      id = "fillDruidPouch",
      dialog = { "I'd better be off." },
      requires = {
        { name = "Charges in a druid pouch", quantity = 5 },
      },
      text = "Fill a druid pouch with at least 5 Mort Myre items. Try to have more in case a ghast hits you.",
    },
    goUpToCanifis = {
      id = "goUpToCanifis",
      highlights = {
        { coords = { 3477, 9846, 0 }, kind = "object", name = "THRTTAVERNBASEMENTLADDER" },
      },
      text = "Leave up the ladder in the north of the cave.",
    },
    killHellhound = {
      id = "killHellhound",
      highlights = {
        { coords = { 3506, 9837, 0 }, kind = "npc", name = "SKELETON_HELLHOUND" },
      },
      substeps = {
        { id = "climbTreeHellhound" },
        { id = "enterCaveHellhound" },
        { id = "enterDoorsHellhound" },
      },
      text = "Kill the Skeleton Hellhound. To safespot the hellhound using Magic, position it on the south side of the chair in the eastern part of the room.",
    },
    leaveCave = {
      id = "leaveCave",
      dialog = { "Okay, thanks." },
      highlights = {
        { coords = { 3505, 9831, 0 }, kind = "object", name = "ROUTE_CAVEWALLTUNNEL" },
      },
      text = "Leave the cave.",
    },
    repairBridge1 = {
      id = "repairBridge1",
      highlights = {
        { coords = { 3502, 3428, 0 }, kind = "object", name = "ROUTE_SWAMPBRIDGE_1" },
      },
      requires = {
        { name = "Steel nails", quantity = 225 },
        { id = 960, name = "Plank", quantity = 3 },
        { id = 2347, name = "Hammer" },
      },
      substeps = {
        { id = "repairBridge2" },
        { id = "repairBridge3" },
      },
      text = "Repair the bridge.",
    },
    repairBridge2 = {
      id = "repairBridge2",
      highlights = {
        { coords = { 3502, 3429, 0 }, kind = "object", name = "ROUTE_SWAMPBRIDGE_2" },
      },
      requires = {
        { name = "Steel nails", quantity = 150 },
        { id = 960, name = "Plank", quantity = 2 },
        { id = 2347, name = "Hammer" },
      },
      text = "Repair the bridge.",
    },
    repairBridge3 = {
      id = "repairBridge3",
      highlights = {
        { coords = { 3502, 3430, 0 }, kind = "object", name = "ROUTE_SWAMPBRIDGE_3" },
      },
      requires = {
        { name = "Steel nails", quantity = 75 },
        { id = 960, name = "Plank" },
        { id = 2347, name = "Hammer" },
      },
      text = "Repair the bridge.",
    },
    talkToCurpile = {
      id = "talkToCurpile",
      dialog = { "I've come to help the Myreque. I've brought weapons." },
      highlights = {
        { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
      },
      substeps = {
        { id = "talkToCurpile1" },
        { id = "talkToCurpile3" },
        { id = "talkToCurpile4" },
        { id = "talkToCurpile5" },
        { id = "talkToCurpile6" },
      },
      text = "Talk to Curpile Fyod.",
    },
    talkToCurpile1 = {
      id = "talkToCurpile1",
      dialog = { "Sani Piliu." },
      highlights = {
        { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
      },
      text = "Talk to Curpile Fyod.",
    },
    talkToCurpile3 = {
      id = "talkToCurpile3",
      dialog = { "Veliaf Hurtz." },
      highlights = {
        { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
      },
      text = "Talk to Curpile Fyod.",
    },
    talkToCurpile4 = {
      id = "talkToCurpile4",
      dialog = { "Cyreg Paddlehorn." },
      highlights = {
        { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
      },
      text = "Talk to Curpile Fyod.",
    },
    talkToCurpile5 = {
      id = "talkToCurpile5",
      dialog = { "Drakan." },
      highlights = {
        { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
      },
      text = "Talk to Curpile Fyod.",
    },
    talkToCurpile6 = {
      id = "talkToCurpile6",
      dialog = { "Polmafi Ferdygris." },
      highlights = {
        { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
      },
      text = "Talk to Curpile Fyod.",
    },
    talkToCyreg = {
      id = "talkToCyreg",
      dialog = {
        "I'd better be off.",
        "Well, I guess they'll just die without weapons.",
        "Resourceful enough to get their own steel weapons?",
        "If you don't tell me, their deaths are on your head!",
        "What kind of a man are you to say that you don't care?",
        "Here are some planks for you.",
      },
      highlights = {
        { coords = { 3522, 3284, 0 }, kind = "npc", name = "ROUTE_CYREG_PADDLEHORN" },
      },
      requires = {
        { name = "Charges in a druid pouch", quantity = 5 },
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45441, name = "Steel dagger" },
        { id = 45443, name = "Steel mace" },
        { name = "Steel nails", quantity = 225 },
        { id = 45451, name = "Steel warhammer" },
        { id = 960, name = "Plank", quantity = 6 },
        { id = 2347, name = "Hammer" },
      },
      text = "Talk to Cyreg in Mort'ton.",
    },
    talkToMembers = {
      id = "talkToMembers",
      substeps = {
        {
          highlights = {
            { coords = { 3504, 9833, 0 }, kind = "npc", name = "ROUTE_HAROLD_EVANS" },
          },
          text = "Talk to Harold Evans.",
        },
        {
          highlights = {
            { coords = { 3510, 9833, 0 }, kind = "npc", name = "ROUTE_RADIGAD_PONFIT" },
          },
          text = "Talk to Radigad Ponfit.",
        },
        {
          highlights = {
            { coords = { 3511, 9838, 0 }, kind = "npc", name = "ROUTE_SANI_PILIU" },
          },
          text = "Talk to Sani Piliu.",
        },
        {
          highlights = {
            { coords = { 3512, 9839, 0 }, kind = "npc", name = "ROUTE_POLMAFI_FERDYGRIS" },
          },
          text = "Talk to Polmafi Ferdygris.",
        },
        {
          highlights = {
            { coords = { 3512, 9843, 0 }, kind = "npc", name = "ROUTE_IVAN_STROM" },
          },
          text = "Talk to Ivan Strom.",
        },
      },
      text = "Talk to each of the members of the Myreque.",
    },
    talkToStranger = {
      id = "talkToStranger",
      highlights = {
        { coords = { 3503, 3477, 0 }, kind = "npc", name = "CANAFIS_STRANGER" },
      },
      text = "Talk to the Stranger in the Canifis pub to finish the quest!",
    },
    talkToVanstrom = {
      id = "talkToVanstrom",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3503, 3477, 0 }, kind = "npc", name = "ROUTE_VANSTROM_KLAUSE_SITTING" },
      },
      text = "Talk to Vanstrom Klause in the Canifis pub.",
    },
    talkToVeliaf = {
      id = "talkToVeliaf",
      highlights = {
        { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_VELIAF_HURTZ" },
      },
      text = "Talk to Veliaf Hurtz.",
    },
    talkToVeliafAgain = {
      id = "talkToVeliafAgain",
      dialog = { "Let's talk about the weapons." },
      highlights = {
        { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_VELIAF_HURTZ" },
      },
      requires = {
        { id = 45449, name = "Steel longsword" },
        { id = 45445, name = "Steel sword", quantity = 2 },
        { id = 45451, name = "Steel warhammer" },
        { id = 45443, name = "Steel mace" },
        { id = 45441, name = "Steel dagger" },
      },
      substeps = {
        { id = "talkToVeliafForCutscene" },
      },
      text = "Talk to Veliaf Hurtz again and give him the steel weapons. Be ready to fight the Skeleton Hellhound",
    },
    talkToVeliafForCutscene = {
      id = "talkToVeliafForCutscene",
      highlights = {
        { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_VELIAF_HURTZ" },
      },
      text = "Talk to Veliaf Hurtz.",
    },
    talkToVeliafToLeave = {
      id = "talkToVeliafToLeave",
      highlights = {
        { coords = { 3506, 9837, 0 }, kind = "npc", name = "ROUTE_VELIAF_HURTZ" },
      },
      substeps = {
        { id = "climbTreeLeave" },
        { id = "enterDoorsLeave" },
        { id = "enterCaveLeave" },
      },
      text = "Talk to Veliaf Hurtz to learn the way out.",
    },
  },
  steps = {
    { id = "talkToVanstrom", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToCyreg",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillDruidPouch", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToCyreg",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillDruidPouch", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToCyreg",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "fillDruidPouch", when = {} },
      },
      trackerValue = 15,
    },
    { id = "boardBoat", trackerValue = 20 },
    {
      rules = {
        {
          id = "talkToCurpile6",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "scholar" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile5",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "vampyre" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile4",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "boatman" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile3",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "leader" } },
              },
            },
          },
        },
        {
          dialog = { "Ivan Strom." },
          highlights = {
            { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
          },
          text = "Talk to Curpile Fyod.",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "youngest" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile1",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "female" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
              },
            },
          },
        },
        {
          id = "repairBridge3",
          when = {
            {
              all = {
                { box = { 3502, 3426, 3502, 3430, 0 } },
                { eq = 1, varbit = "BRIDGERUNG2" },
              },
            },
          },
        },
        {
          id = "repairBridge2",
          when = {
            {
              all = {
                { box = { 3502, 3426, 3502, 3430, 0 } },
                { eq = 1, varbit = "BRIDGERUNG1" },
              },
            },
          },
        },
        {
          id = "repairBridge1",
          when = {
            { box = { 3502, 3426, 3502, 3430, 0 } },
          },
        },
        {
          id = "climbTree4",
          when = {
            { eq = 1, varbit = "BRIDGERUNG3" },
          },
        },
        {
          id = "climbTree3",
          when = {
            { eq = 1, varbit = "BRIDGERUNG2" },
          },
        },
        {
          id = "climbTree2",
          when = {
            { eq = 1, varbit = "BRIDGERUNG1" },
          },
        },
        { id = "climbTree", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "talkToCurpile6",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "scholar" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile5",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "vampyre" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile4",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "boatman" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile3",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "leader" } },
              },
            },
          },
        },
        {
          dialog = { "Ivan Strom." },
          highlights = {
            { coords = { 3508, 3440, 0 }, kind = "npc", name = "ROUTE_CURPILE_FYOD_CHILD" },
          },
          text = "Talk to Curpile Fyod.",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "youngest" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile1",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
                { widget = { "female" } },
              },
            },
          },
        },
        {
          id = "talkToCurpile",
          when = {
            {
              all = {
                { box = { 3480, 3430, 3513, 3464, 0 } },
              },
            },
          },
        },
        {
          id = "repairBridge3",
          when = {
            {
              all = {
                { box = { 3502, 3426, 3502, 3430, 0 } },
                { eq = 1, varbit = "BRIDGERUNG2" },
              },
            },
          },
        },
        {
          id = "repairBridge2",
          when = {
            {
              all = {
                { box = { 3502, 3426, 3502, 3430, 0 } },
                { eq = 1, varbit = "BRIDGERUNG1" },
              },
            },
          },
        },
        {
          id = "repairBridge1",
          when = {
            { box = { 3502, 3426, 3502, 3430, 0 } },
          },
        },
        {
          id = "climbTree4",
          when = {
            { eq = 1, varbit = "BRIDGERUNG3" },
          },
        },
        {
          id = "climbTree3",
          when = {
            { eq = 1, varbit = "BRIDGERUNG2" },
          },
        },
        {
          id = "climbTree2",
          when = {
            { eq = 1, varbit = "BRIDGERUNG1" },
          },
        },
        { id = "climbTree", when = {} },
      },
      trackerValue = 52,
    },
    {
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoors",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTree4", when = {} },
      },
      trackerValue = 55,
    },
    {
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoors",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTree4", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToVeliafAgain",
          when = {
            {
              all = {
                { box = { 3502, 9829, 3515, 9846, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3512, 9843, 0 }, kind = "npc", name = "ROUTE_IVAN_STROM" },
          },
          text = "Talk to Ivan Strom.",
          when = {
            {
              all = {
                { box = { 3502, 9829, 3515, 9846, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3512, 9839, 0 }, kind = "npc", name = "ROUTE_POLMAFI_FERDYGRIS" },
          },
          text = "Talk to Polmafi Ferdygris.",
          when = {
            {
              all = {
                { box = { 3502, 9829, 3515, 9846, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3511, 9838, 0 }, kind = "npc", name = "ROUTE_SANI_PILIU" },
          },
          text = "Talk to Sani Piliu.",
          when = {
            {
              all = {
                { box = { 3502, 9829, 3515, 9846, 0 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3510, 9833, 0 }, kind = "npc", name = "ROUTE_RADIGAD_PONFIT" },
          },
          text = "Talk to Radigad Ponfit.",
          when = {
            {
              all = {
                { box = { 3502, 9829, 3515, 9846, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3504, 9833, 0 }, kind = "npc", name = "ROUTE_HAROLD_EVANS" },
          },
          text = "Talk to Harold Evans.",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoors",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTree4", when = {} },
      },
      trackerValue = 65,
    },
    {
      rules = {
        {
          id = "talkToVeliafForCutscene",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoors",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTree4", when = {} },
      },
      trackerValue = 67,
    },
    {
      rules = {
        {
          id = "talkToVeliafForCutscene",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCave",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoors",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTree4", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 71,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 72,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 73,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 74,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 75,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 76,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 77,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 78,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 79,
    },
    {
      rules = {
        {
          id = "killHellhound",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveHellhound",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsHellhound",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeHellhound", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "talkToVeliafToLeave",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "enterCaveLeave",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsLeave",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeLeave", when = {} },
      },
      trackerValue = 85,
    },
    {
      rules = {
        {
          id = "leaveCave",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "goUpToCanifis",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsLeave",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeLeave", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "leaveCave",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "goUpToCanifis",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        {
          id = "enterDoorsLeave",
          when = {
            { box = { 3480, 3430, 3513, 3464, 0 } },
          },
        },
        { id = "climbTreeLeave", when = {} },
      },
      trackerValue = 95,
    },
    {
      rules = {
        {
          id = "leaveCave",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "goUpToCanifis",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { id = "talkToStranger", when = {} },
      },
      trackerValue = 97,
    },
    {
      rules = {
        {
          id = "leaveCave",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "goUpToCanifis",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { id = "talkToStranger", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "leaveCave",
          when = {
            { box = { 3502, 9829, 3515, 9846, 0 } },
          },
        },
        {
          id = "goUpToCanifis",
          when = {
            { box = { 3450, 9792, 3504, 9847, 0 } },
          },
        },
        { id = "talkToStranger", when = {} },
      },
      trackerValue = 105,
    },
  },
  spec = "1.0",
}
