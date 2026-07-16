return {
  id = "holy_grail",
  title = "Holy Grail",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "GRAIL" },
  requirements = {
    quests = {
      { title = "Merlins Crystal" },
    },
    skills = {
      { level = 20, skill = "Attack" },
    },
  },
  itemsRequired = {
    { id = 35, name = "Excalibur" },
  },
  recommended = {
    items = {
      { id = 14763, name = "Camelot Teleports", quantity = 3 },
      { id = 14768, name = "Ardougne Teleport", quantity = 2 },
      { name = "Draynor Teleport Tablet" },
      { id = 14759, name = "Falador Teleport" },
      { id = 995, name = "Coins", quantity = 60 },
      { id = 179, name = "Antipoison" },
      { name = "Food", quantity = -1 },
      { id = -1, name = "A weapon and armour (melee recommended)", quantity = -1 },
    },
  },
  enemies = {
    { name = "Black Knight Titan (level 120)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "11000 Prayer XP",
      "15300 Defence XP",
      "Access to the Fisher Realm.",
      "Ability to put King Arthur picture on the wall in the POH.",
    },
  },
  sections = {
    { steps = { "topStep", "talkToMerlin" }, name = "Starting off" },
    { steps = { "goToEntrana", "talkToHighPriest", "talkToGalahad" }, name = "Getting the Napkin" },
    {
      requirements = {
        { id = 15, name = "Holy Table Napkin" },
      },
      recommended = {
        { name = "Draynor Teleport Tablet" },
      },
      steps = { "goToDraynorManor", "enterDraynorManor", "goUpStairsDraynor1", "goUpStairsDraynor2", "openWhistleDoor", "takeWhistles" },
      name = "Getting the Magic Whistles",
    },
    {
      requirements = {
        { id = 16, name = "Magic Whistles", quantity = 2 },
        { id = 35, name = "Excalibur" },
      },
      recommended = {
        { id = 995, name = "Coins", quantity = 30 },
        { id = 179, name = "Antipoison" },
      },
      steps = {
        "goToTeleportLocation1",
        "blowWhistle1",
        "attackTitan",
        "talkToFisherman",
        "pickupBell",
        "ringBell",
        "goUpStairsBrokenCastle",
        "talkToFisherKing",
      },
      name = "Fisher King Realm Pt.1",
    },
    {
      requirements = {
        { id = -1, name = "Empty Inventory Spot" },
        { id = 16, name = "Magic Whistles", quantity = 2 },
      },
      steps = { "talkToKingArthur2", "openSack" },
      name = "Finding Percival",
    },
    {
      requirements = {
        { id = 16, name = "Magic Whistle" },
      },
      recommended = {
        { id = 995, name = "Coins", quantity = 30 },
        { id = 179, name = "Antipoison" },
      },
      steps = {
        "goToTeleportLocation2",
        "blowWhistle2",
        "openFisherKingCastleDoor",
        "goUpNewCastleStairs",
        "goUpNewCastleLadder",
        "takeGrail",
      },
      name = "Fisher King Realm Pt.2",
    },
    {
      requirements = {
        { id = 112, name = "Holy Grail" },
      },
      steps = { "finishQuest" },
      name = "Finishing up",
    },
  },
  shared = {
    finishQuest = {
      rules = {
        {
          ["goto"] = "finishQuest",
          when = {
            { has = 112 },
          },
        },
        {
          id = "takeGrail",
          when = {
            { box = { 2647, 4682, 2651, 4686, 2 } },
          },
        },
        {
          id = "goUpNewCastleLadder",
          when = {
            { box = { 2646, 4681, 2652, 4687, 1 } },
          },
        },
        {
          id = "goUpNewCastleStairs",
          when = {
            {
              any = {
                { box = { 2628, 4675, 2652, 4692, 0 } },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          id = "openFisherKingCastleDoor",
          when = {
            { box = { 2625, 4672, 2683, 4733, 0 } },
          },
        },
        {
          id = "blowWhistle2",
          when = {
            { box = { 2740, 3234, 2743, 3237, 0 } },
          },
        },
        { id = "goToTeleportLocation2", when = {} },
      },
    },
  },
  stepDefs = {
    attackTitan = {
      id = "attackTitan",
      highlights = {
        { kind = "npc", name = "BLACK_KNIGHT_TITAN" },
      },
      requires = {
        { id = 16, name = "Magic Whistles", quantity = 2 },
        { id = 35, name = "Excalibur" },
      },
      text = "Kill the Black Knight Titan with Excalibur. Melee is recommended as it has high Ranged and Magic defence. (You only need to deal the killing blow with excalibur!)",
    },
    blowWhistle1 = {
      id = "blowWhistle1",
      requires = {
        { id = 16, name = "Magic Whistle", quantity = 2 },
        { id = 35, name = "Excalibur" },
      },
      text = "Blow the whistle once you are underneath of the tower.",
    },
    blowWhistle2 = {
      id = "blowWhistle2",
      requires = {
        { id = 16, name = "Magic Whistle" },
      },
      text = "Blow the whistle once you are underneath of the tower.",
    },
    enterDraynorManor = {
      id = "enterDraynorManor",
      highlights = {
        { kind = "object", name = "HAUNTEDDOORR" },
      },
      requires = {
        { id = 15, name = "Holy Table Napkin" },
      },
      text = "Enter Draynor Manor.",
    },
    goGetExcalibur = {
      id = "goGetExcalibur",
      requires = {
        { id = 16, name = "Magic Whistles", quantity = 2 },
        { id = 35, name = "Excalibur" },
      },
      text = "Go retrieve Excalibur from your bank. If you do not own Excalibur, you can retrieve it from the Lady of the Lake in Taverley for 500 coins.",
    },
    goToDraynorManor = {
      id = "goToDraynorManor",
      highlights = {
        { coords = { 3108, 3350, 0 }, kind = "tile" },
      },
      requires = {
        { id = 15, name = "Holy Table Napkin" },
      },
      text = "Travel to Draynor Manor.",
    },
    goToEntrana = {
      id = "goToEntrana",
      highlights = {
        { coords = { 3048, 3235, 0 }, kind = "npc", name = "SHIPMONK1_C" },
      },
      text = "Head to Port Sarim and talk to a monk of Entrana for passage to Entrana. Bank all combat gear.",
    },
    goToTeleportLocation1 = {
      id = "goToTeleportLocation1",
      recommended = {
        { id = 995, name = "Coins", quantity = 30 },
        { id = 179, name = "Antipoison" },
      },
      dialog = { "I'd like to go to Brimhaven." },
      highlights = {
        { coords = { 2742, 3236, 0 }, kind = "tile" },
      },
      requires = {
        { id = 16, name = "Magic Whistles", quantity = 2 },
        { id = 35, name = "Excalibur" },
      },
      substeps = {
        { id = "goGetExcalibur" },
      },
      text = "Go to the tower on Karamja near gold mine west of Brimhaven.",
    },
    goToTeleportLocation2 = {
      id = "goToTeleportLocation2",
      recommended = {
        { id = 995, name = "Coins", quantity = 30 },
        { id = 179, name = "Antipoison" },
      },
      dialog = { "I'd like to go to Brimhaven." },
      highlights = {
        { coords = { 2742, 3236, 0 }, kind = "tile" },
      },
      requires = {
        { id = 16, name = "Magic Whistle" },
        { id = 18, name = "Magic gold feather" },
      },
      text = "Go to the tower on Karamja near gold mine west of Brimhaven.",
    },
    goUpNewCastleLadder = {
      id = "goUpNewCastleLadder",
      highlights = {
        { kind = "object", name = "LADDER" },
      },
      text = "Climb the ladder on the second floor.",
    },
    goUpNewCastleStairs = {
      id = "goUpNewCastleStairs",
      highlights = {
        { coords = { 2649, 4684, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Go up the stairs to the east.",
    },
    goUpStairsBrokenCastle = {
      id = "goUpStairsBrokenCastle",
      highlights = {
        { coords = { 2762, 4681, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Go up the stairs inside of the castle.",
    },
    goUpStairsCamelot = {
      id = "goUpStairsCamelot",
      highlights = {
        { coords = { 2751, 3511, 0 }, kind = "object", name = "KR_CAM_WOODENSTAIRS" },
      },
      text = "Go upstairs and talk to Merlin.",
    },
    goUpStairsDraynor1 = {
      id = "goUpStairsDraynor1",
      highlights = {
        { coords = { 3109, 3364, 0 }, kind = "object", name = "DRAYNOR_MANOR_STAIRS_UP" },
      },
      requires = {
        { id = 15, name = "Holy Table Napkin" },
      },
      text = "Go up the stairs in Draynor Manor.",
    },
    goUpStairsDraynor2 = {
      id = "goUpStairsDraynor2",
      highlights = {
        { coords = { 3105, 3363, 1 }, kind = "object", name = "DRAYNOR_SPIRALSTAIRS" },
      },
      requires = {
        { id = 15, name = "Holy Table Napkin" },
      },
      text = "Go up the second set of stairs in Draynor Manor.",
    },
    openFisherKingCastleDoor = {
      id = "openFisherKingCastleDoor",
      highlights = {
        { kind = "object", name = "CASTLEDOUBLEDOORR" },
      },
      text = "Open the door to the castle and enter.",
    },
    openMerlinDoor = {
      id = "openMerlinDoor",
      highlights = {
        { kind = "object", name = "MERLINWORKSHOP" },
      },
      text = "Go upstairs and talk to Merlin.",
    },
    openSack = {
      id = "openSack",
      dialog = { "Come with me, I shall make you a king." },
      highlights = {
        { coords = { 2962, 3506, 0 }, kind = "object", name = "PERCY_SACKS" },
      },
      requires = {
        { id = 16, name = "Magic Whistles", quantity = 2 },
      },
      text = "Travel to the Goblin Village, north of Falador. Right click and open the sacks.",
    },
    openWhistleDoor = {
      id = "openWhistleDoor",
      highlights = {
        { kind = "object", name = "WHISTLEDOOR" },
      },
      requires = {
        { id = 15, name = "Holy Table Napkin" },
      },
      text = "Open the door to the Magic Whistles.",
    },
    pickupBell = {
      id = "pickupBell",
      dialog = { "Any idea how to get into the castle?" },
      highlights = {
        { coords = { 2762, 4694, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Grail Bell" },
      },
      text = "Pickup the grail bell outside of the castle. If it's not there, return to the fisherman and finish the conversation.",
    },
    ringBell = {
      id = "ringBell",
      highlights = {
        { coords = { 2762, 4694, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Grail Bell" },
      },
      substeps = {
        { id = "ringBellHighlighted" },
      },
      text = "Ring the grail bell while standing directly north of the broken castle wall (Where you picked up the bell)",
    },
    ringBellHighlighted = {
      id = "ringBellHighlighted",
      highlights = {
        { coords = { 2762, 4694, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Grail Bell" },
      },
      text = "Ring the grail bell while standing directly north of the broken castle wall (Where you picked up the bell)",
    },
    takeGrail = {
      id = "takeGrail",
      highlights = {
        { coords = { 2649, 4684, 2 }, kind = "tile" },
      },
      requires = {
        { id = 112, name = "Holy Grail" },
      },
      text = "Pickup the Holy grail.",
    },
    takeWhistles = {
      id = "takeWhistles",
      highlights = {
        { coords = { 3107, 3359, 2 }, kind = "tile" },
      },
      requires = {
        { id = 15, name = "Holy Table Napkin" },
      },
      text = "Pickup 2 Magic Whistles.",
    },
    talkToFisherKing = {
      id = "talkToFisherKing",
      dialog = { "You don't look too well." },
      highlights = {
        { kind = "npc", name = "FISHER_KING" },
      },
      text = "Talk to The Fisher King.",
    },
    talkToFisherman = {
      id = "talkToFisherman",
      dialog = { "Any idea how to get into the castle?" },
      highlights = {
        { coords = { 2798, 4706, 0 }, kind = "npc", name = "GRAIL_FISHERMAN" },
      },
      text = "Talk to the fisherman by the river. After talking to him walk West to the castle.",
    },
    talkToGalahad = {
      id = "talkToGalahad",
      dialog = { "I seek an item from the realm of the Fisher King." },
      highlights = {
        { coords = { 2612, 3475, 0 }, kind = "npc", name = "BROTHER_GALAHAD" },
      },
      text = "Talk to Galahad in his house west of McGrubor's Woods.",
    },
    talkToHighPriest = {
      id = "talkToHighPriest",
      dialog = { "Ask about the Holy Grail Quest", "Ok, I will go searching." },
      highlights = {
        { coords = { 2851, 3348, 0 }, kind = "npc", name = "HIGH_PRIEST_OF_ENTRANA" },
      },
      text = "Talk to the High Priest on Entrana.",
    },
    talkToKingArthur2 = {
      id = "talkToKingArthur2",
      highlights = {
        { coords = { 2763, 3513, 0 }, kind = "npc", name = "KING_ARTHUR" },
      },
      requires = {
        { id = -1, name = "Empty Inventory Spot" },
      },
      text = "Return to Camelot and talk to King Arthur.",
    },
    talkToMerlin = {
      id = "talkToMerlin",
      highlights = {
        { coords = { 2763, 3513, 1 }, kind = "npc", name = "MERLIN2" },
      },
      substeps = {
        { id = "goUpStairsCamelot" },
        { id = "openMerlinDoor" },
      },
      text = "Go upstairs and talk to Merlin.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Tell me of this quest.", "Yes." },
      highlights = {
        { coords = { 2763, 3513, 0 }, kind = "npc", name = "KING_ARTHUR" },
      },
      text = "Talk to King Arthur in Camelot Castle to start the quest.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToMerlin",
          when = {
            {
              all = {
                { box = { 2765, 3496, 2768, 3505, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openMerlinDoor",
          when = {
            {
              any = {
                { box = { 2757, 3506, 2768, 3517, 1 } },
                { box = { 2748, 3496, 2764, 3517, 1 } },
              },
            },
          },
        },
        { id = "goUpStairsCamelot", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToHighPriest",
          when = {
            {
              any = {
                { box = { 2823, 3328, 2841, 3332, 0 } },
                { box = { 2800, 3329, 2871, 3393, 0 } },
              },
            },
          },
        },
        { id = "goToEntrana", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToFisherKing",
          when = {
            { box = { 2756, 4675, 2771, 4692, 1 } },
          },
        },
        {
          id = "goUpStairsBrokenCastle",
          when = {
            { box = { 2756, 4675, 2780, 4692, 0 } },
          },
        },
        {
          id = "ringBellHighlighted",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2761, 4694, 2762, 4694, 0 } },
              },
            },
          },
        },
        {
          id = "ringBell",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2752, 4671, 2791, 4734, 0 } },
                    { box = { 2791, 4688, 2808, 4707, 0 } },
                    { box = { 2781, 4707, 2798, 4710, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickupBell",
          when = {
            {
              any = {
                {
                  all = {
                    { dialog = "You must be blind then. There's ALWAYS bells there when I go to the castle." },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToFisherman",
          when = {
            {
              any = {
                { box = { 2752, 4671, 2791, 4734, 0 } },
                { box = { 2791, 4688, 2808, 4707, 0 } },
                { box = { 2781, 4707, 2798, 4710, 0 } },
              },
            },
          },
        },
        {
          id = "attackTitan",
          when = {
            {
              all = {
                { has = 35 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "blowWhistle1",
          when = {
            {
              all = {
                { has = 16, quantity = 2 },
                { box = { 2740, 3234, 2743, 3237, 0 } },
                { has = 35 },
              },
            },
          },
        },
        {
          id = "goToTeleportLocation1",
          when = {
            {
              all = {
                { has = 16, quantity = 2 },
                { has = 35 },
              },
            },
          },
        },
        {
          id = "goGetExcalibur",
          when = {
            { has = 16, quantity = 2 },
          },
        },
        {
          id = "takeWhistles",
          when = {
            {
              all = {
                { box = { 3104, 3357, 3112, 3361, 2 } },
                { has = 15 },
              },
            },
          },
        },
        {
          id = "openWhistleDoor",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3104, 3362, 3112, 3370, 2 } },
              },
            },
          },
        },
        {
          id = "goUpStairsDraynor2",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3098, 3354, 3118, 3373, 1 } },
              },
            },
          },
        },
        {
          id = "goUpStairsDraynor1",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3097, 3354, 3119, 3373, 0 } },
              },
            },
          },
        },
        {
          id = "enterDraynorManor",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3100, 3347, 3116, 3353, 0 } },
              },
            },
          },
        },
        {
          id = "goToDraynorManor",
          when = {
            { has = 15 },
          },
        },
        { id = "talkToGalahad", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToFisherKing",
          when = {
            { box = { 2756, 4675, 2771, 4692, 1 } },
          },
        },
        {
          id = "goUpStairsBrokenCastle",
          when = {
            { box = { 2756, 4675, 2780, 4692, 0 } },
          },
        },
        {
          id = "ringBellHighlighted",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2761, 4694, 2762, 4694, 0 } },
              },
            },
          },
        },
        {
          id = "ringBell",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                {
                  any = {
                    { box = { 2752, 4671, 2791, 4734, 0 } },
                    { box = { 2791, 4688, 2808, 4707, 0 } },
                    { box = { 2781, 4707, 2798, 4710, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickupBell",
          when = {
            {
              any = {
                {
                  all = {
                    { dialog = "You must be blind then. There's ALWAYS bells there when I go to the castle." },
                  },
                  once = true,
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToFisherman",
          when = {
            {
              any = {
                { box = { 2752, 4671, 2791, 4734, 0 } },
                { box = { 2791, 4688, 2808, 4707, 0 } },
                { box = { 2781, 4707, 2798, 4710, 0 } },
              },
            },
          },
        },
        {
          id = "attackTitan",
          when = {
            {
              all = {
                { has = 35 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "blowWhistle1",
          when = {
            {
              all = {
                { has = 16, quantity = 2 },
                { box = { 2740, 3234, 2743, 3237, 0 } },
                { has = 35 },
              },
            },
          },
        },
        {
          id = "goToTeleportLocation1",
          when = {
            {
              all = {
                { has = 16, quantity = 2 },
                { has = 35 },
              },
            },
          },
        },
        {
          id = "goGetExcalibur",
          when = {
            { has = 16, quantity = 2 },
          },
        },
        {
          id = "takeWhistles",
          when = {
            {
              all = {
                { box = { 3104, 3357, 3112, 3361, 2 } },
                { has = 15 },
              },
            },
          },
        },
        {
          id = "openWhistleDoor",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3104, 3362, 3112, 3370, 2 } },
              },
            },
          },
        },
        {
          id = "goUpStairsDraynor2",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3098, 3354, 3118, 3373, 1 } },
              },
            },
          },
        },
        {
          id = "goUpStairsDraynor1",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3097, 3354, 3119, 3373, 0 } },
              },
            },
          },
        },
        {
          id = "enterDraynorManor",
          when = {
            {
              all = {
                { has = 15 },
                { box = { 3100, 3347, 3116, 3353, 0 } },
              },
            },
          },
        },
        {
          id = "goToDraynorManor",
          when = {
            { has = 15 },
          },
        },
        { id = "talkToGalahad", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "openSack",
          when = {
            { has = 18 },
          },
        },
        { id = "talkToKingArthur2", when = {} },
      },
      trackerValue = 8,
    },
    {
      id = "finishQuest",
      rules = {
        {
          ["goto"] = "finishQuest",
          when = {
            { has = 112 },
          },
        },
        {
          id = "takeGrail",
          when = {
            { box = { 2647, 4682, 2651, 4686, 2 } },
          },
        },
        {
          id = "goUpNewCastleLadder",
          when = {
            { box = { 2646, 4681, 2652, 4687, 1 } },
          },
        },
        {
          id = "goUpNewCastleStairs",
          when = {
            {
              any = {
                { box = { 2628, 4675, 2652, 4692, 0 } },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          id = "openFisherKingCastleDoor",
          when = {
            { box = { 2625, 4672, 2683, 4733, 0 } },
          },
        },
        {
          id = "blowWhistle2",
          when = {
            { box = { 2740, 3234, 2743, 3237, 0 } },
          },
        },
        { id = "goToTeleportLocation2", when = {} },
      },
      trackerValue = 9,
    },
  },
  spec = "1.0",
}
