return {
  id = "underground_pass",
  title = "Underground Pass",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Biohazard" },
    },
    skills = {
      { level = 25, skill = "Ranged" },
    },
  },
  enemies = {
    { name = "3 Demons (level 91, safespottable)" },
    { name = "3 Paladins (level 62, safespottable)" },
    { name = "Kalrag (level 89)" },
    { name = "Disciple of Iban (level 13)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "5 Quest Points", "3000 Agility XP", "3000 Attack XP", "1 x Iban's Staff" },
  },
  sections = {
    { steps = { "talkToKingLathas", "talkToKoftik" }, name = "Starting out" },
    {
      requirements = {
        { id = 954, name = "Rope, multiple in case you fail an agility check" },
        { name = "Bow (not crossbow)" },
        { name = "Arrows (metal, unpoisoned)" },
        { id = 952, name = "Spade" },
        { id = 960, name = "Plank" },
        { id = 1925, name = "Bucket" },
        { id = 590, name = "Tinderbox" },
        { id = -1, name = "Combat Equipment", quantity = -1 },
      },
      steps = {
        "talkToKoftikAtBridge",
        "shootBridgeRope",
        "crossThePit",
        "crossTheGrid",
        "passTrap1",
        "collectOrb1",
        "collectOrb2",
        "collectOrb3",
        "collectOrb4",
        "orbsToFurnace",
        "climbDownWell",
      },
      name = "The Underground Pass",
    },
    {
      steps = { "navigateMaze", "searchUnicornCage", "useRailingOnBoulder" },
      name = "Descending Deeper",
    },
    {
      steps = {
        "searchUnicornCageAgain",
        "walkToKnights",
        "killJerro",
        "killHarry",
        "killCarl",
        "useBadgeJerroOnWell",
        "openIbansDoor",
      },
      name = "Cold-blooded Killing",
    },
    {
      steps = { "talkToNiloof", "goTalkToKlankForGauntlets", "pickUpWitchsCat", "useCatOnDoor", "searchWitchsChest" },
      name = "The Witch Kardia",
    },
    {
      steps = {
        "killHolthion",
        "killDoomion",
        "killOthainian",
        "searchDoomionsChest",
        "returnToDwarfs",
        "useBucketOnBrew",
        "useBrewOnTomb",
        "useTinderboxOnTomb",
        "killKalrag",
        "searchCage",
      },
      name = "Imbuing the Doll",
    },
    { steps = { "killDisciple", "enterTemple", "useDollOnWell" }, name = "Entering the Temple" },
    {
      steps = { "talkToKoftikAfterTemple", "talkToKingLathasAfterTemple" },
      name = "Foggy Memories",
    },
  },
  shared = {
    crossTheBridge = {
      rules = {
        {
          highlights = {
            { coords = { 2443, 9652, 0 }, kind = "object", name = "CAVEROCKPILE" },
          },
          text = "Follow the path west to leave.",
          when = {
            { box = { 2440, 9628, 2486, 9657, 0 } },
          },
        },
        {
          id = "climbOverRockslide1",
          when = {
            { box = { 2473, 9713, 2500, 9720, 0 } },
          },
        },
        {
          id = "climbOverRockslide2",
          when = {
            { box = { 2471, 9705, 2481, 9712, 0 } },
          },
        },
        {
          id = "climbOverRockslide3",
          when = {
            { box = { 2457, 9704, 2470, 9711, 0 } },
          },
        },
        {
          id = "shootBridgeRope",
          when = {
            {
              all = {
                { box = { 2445, 9719, 2456, 9727, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "walkNorthEastOfBridge",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "lightArrow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useClothOnArrow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchBagForCloth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { eq = 1, varbit = "UPASS_KOFTIK_OUTSIDE" },
              },
            },
          },
        },
        {
          id = "talkToKoftikAtBridge",
          when = {
            {
              any = {
                { box = { 2445, 9713, 2467, 9719, 0 } },
                { box = { 2445, 9719, 2456, 9727, 0 } },
              },
            },
          },
        },
        { id = "enterTheDungeon", when = {} },
      },
    },
    descendingDeeper = {
      rules = {
        {
          id = "goThroughPipe",
          when = {
            {
              any = {
                { box = { 2416, 9597, 2432, 9645, 0 } },
                { box = { 2404, 9615, 2420, 9624, 0 } },
              },
            },
          },
        },
        {
          id = "navigateMaze",
          when = {
            {
              any = {
                { box = { 2369, 9616, 2415, 9638, 0 } },
                { box = { 2398, 9639, 2404, 9646, 0 } },
              },
            },
          },
        },
        {
          id = "crossLedge",
          when = {
            { box = { 2374, 9639, 2395, 9647, 0 } },
          },
        },
        {
          id = "digMud",
          when = {
            { box = { 2392, 9650, 2394, 9654, 0 } },
          },
        },
        {
          id = "useRailingOnBoulder",
          when = {
            {
              all = {
                { box = { 2391, 9586, 2415, 9612, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchUnicornCage",
          when = {
            { box = { 2391, 9586, 2415, 9612, 0 } },
          },
        },
        { id = "pickCellLock", when = {} },
      },
    },
    gettingToFinalSection = {
      rules = {
        {
          id = "openIbansDoor",
          when = {
            {
              any = {
                { box = { 2369, 9666, 2379, 9728, 0 } },
                { box = { 2379, 9693, 2413, 9728, 0 } },
                { box = { 2414, 9705, 2429, 9728, 0 } },
              },
            },
          },
        },
        {
          id = "leaveUnicornArea",
          when = {
            { box = { 2366, 9586, 2390, 9612, 0 } },
          },
        },
        { ["goto"] = "travelThroughPassSection3", when = {} },
      },
    },
    goTalkToKlankForGauntlets = {
      rules = {
        {
          dialog = { "What happened to them?" },
          highlights = {
            { kind = "npc", name = "UPASSDWARF2" },
          },
          text = "",
          when = {
            { box = { 2304, 9789, 2365, 9921, 0 } },
          },
        },
        {
          id = "descendCave",
          when = {
            { box = { 2110, 4544, 2177, 4739, 1 } },
          },
        },
        { ["goto"] = "gettingToFinalSection", when = {} },
      },
      text = "Talk to Klank to obtain his gauntlets. If you've done so before, you may need to pay 5,000gp for them.",
    },
    theUndergroundPass = {
      rules = {
        {
          id = "collectPlank",
          when = {
            {
              ["not"] = { has = 960 },
            },
          },
        },
        {
          id = "crossThePit",
          when = {
            {
              any = {
                { box = { 2431, 9684, 2443, 9728, 0 } },
                { box = { 2439, 9691, 2463, 9703, 0 } },
              },
            },
          },
        },
        {
          id = "climbOverRockslide4",
          when = {
            { box = { 2463, 9691, 2493, 9709, 0 } },
          },
        },
        {
          id = "climbOverRockslide5",
          when = {
            { box = { 2482, 9668, 2494, 9690, 0 } },
          },
        },
        {
          id = "crossTheGrid",
          when = {
            { box = { 2467, 9672, 2482, 9684, 0 } },
          },
        },
        {
          id = "pullLeverAfterGrid",
          when = {
            { box = { 2466, 9672, 2466, 9683, 0 } },
          },
        },
        {
          id = "climbDownWell",
          when = {
            {
              all = {
                { eq = 1, varbit = "UPASS_CAVEORB_4" },
                { eq = 1, varbit = "UPASS_CAVEORB_3" },
                { eq = 1, varbit = "UPASS_CAVEORB_2" },
                { eq = 1, varbit = "UPASS_CAVEORB_1" },
              },
            },
          },
        },
        {
          id = "orbsToFurnace",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_4" },
                    { has = 1481 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_3" },
                    { has = 1481 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_2" },
                    { has = 1481 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_1" },
                    { has = 1481 },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectOrb4",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_4" },
                    { has = 1481 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_3" },
                    { has = 1481 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_2" },
                    { has = 1481 },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectOrb3",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_4" },
                    { has = 1481 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_3" },
                    { has = 1481 },
                  },
                },
              },
            },
          },
        },
        {
          id = "collectOrb2",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "UPASS_CAVEORB_4" },
                    { has = 1481 },
                  },
                },
              },
            },
          },
        },
        {
          id = "plankRock1",
          when = {
            { box = { 2409, 9663, 2430, 9680, 0 } },
          },
        },
        {
          id = "plankRock2",
          when = {
            { box = { 2416, 9682, 2420, 9684, 0 } },
          },
        },
        {
          id = "plankRock3",
          when = {
            { box = { 2414, 9686, 2420, 9688, 0 } },
          },
        },
        {
          id = "collectOrb1",
          when = {
            { box = { 2412, 9690, 2422, 9698, 0 } },
          },
        },
        {
          id = "passTrap1",
          when = {
            { box = { 2444, 9668, 2465, 9690, 0 } },
          },
        },
        {
          id = "passTrap2",
          when = {
            { box = { 2441, 9676, 2442, 9678, 0 } },
          },
        },
        {
          id = "passTrap3",
          when = {
            { box = { 2436, 9675, 2439, 9683, 0 } },
          },
        },
        {
          id = "passTrap4",
          when = {
            { box = { 2433, 9675, 2434, 9677, 0 } },
          },
        },
        {
          id = "passTrap5",
          when = {
            { box = { 2431, 9675, 2431, 9677, 0 } },
          },
        },
        { id = "climbDownWell", when = {} },
      },
    },
    travelThroughPassSection3 = {
      rules = {
        {
          ["goto"] = "descendingDeeper",
          when = {
            { box = { 2365, 9590, 2430, 9661, 0 } },
          },
        },
        {
          ["goto"] = "theUndergroundPass",
          when = {
            {
              any = {
                { box = { 2431, 9660, 2443, 9728, 0 } },
                { box = { 2444, 9660, 2494, 9703, 0 } },
                { box = { 2485, 9704, 2494, 9707, 0 } },
                { box = { 2380, 9663, 2430, 9698, 0 } },
              },
            },
          },
        },
        { ["goto"] = "crossTheBridge", when = {} },
      },
    },
  },
  stepDefs = {
    ascendToHalfSoulless = {
      id = "ascendToHalfSoulless",
      highlights = {
        { coords = { 2304, 9915, 0 }, kind = "object", name = "CAVEWALLTUNNEL_UPASS_UP" },
      },
      text = "Ascend to the upper level of the cave again via the north west exit.",
    },
    climbDownWell = {
      id = "climbDownWell",
      highlights = {
        { coords = { 2417, 9675, 0 }, kind = "object", name = "CAVE_WELL" },
      },
      text = "Climb down the well.",
    },
    climbOverRockslide1 = {
      id = "climbOverRockslide1",
      highlights = {
        { coords = { 2480, 9713, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
      },
      text = "Climb-over rockslide.",
    },
    climbOverRockslide2 = {
      id = "climbOverRockslide2",
      highlights = {
        { coords = { 2471, 9706, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
      },
      text = "Climb-over rockslide.",
    },
    climbOverRockslide3 = {
      id = "climbOverRockslide3",
      highlights = {
        { coords = { 2458, 9712, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
      },
      text = "Climb-over rockslide.",
    },
    climbOverRockslide4 = {
      id = "climbOverRockslide4",
      highlights = {
        { coords = { 2491, 9691, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
      },
      text = "Climb-over rockslide",
    },
    climbOverRockslide5 = {
      id = "climbOverRockslide5",
      highlights = {
        { coords = { 2482, 9679, 0 }, kind = "object", name = "ROCKSLIDE2_OBSTACLE_UPASS" },
      },
      text = "Climb-over rockslide",
    },
    collectOrb1 = {
      id = "collectOrb1",
      substeps = {
        { id = "plankRock1" },
        { id = "plankRock2" },
        { id = "plankRock3" },
      },
      text = "Take the first orb of light.",
    },
    collectOrb2 = {
      id = "collectOrb2",
      highlights = {
        { coords = { 2385, 9685, 0 }, kind = "tile" },
      },
      text = "Take the second orb of light north west of the well.",
    },
    collectOrb3 = {
      id = "collectOrb3",
      highlights = {
        { coords = { 2386, 9677, 0 }, kind = "tile" },
      },
      text = "Take the third orb of light west of the well. Remember to use a plank on the flat rocks to cross them.",
    },
    collectOrb4 = {
      id = "collectOrb4",
      dialog = { "Yes, I'll give it a go." },
      highlights = {
        { coords = { 2382, 9668, 0 }, kind = "object", name = "UPASS_LOGTRAP_TRIGGER" },
      },
      text = "Search the flat rock to remove the trap and take the fourth orb to the south west of the well.",
    },
    collectPlank = {
      id = "collectPlank",
      highlights = {
        { coords = { 2435, 9726, 0 }, kind = "tile" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Pick up the plank in the north room.",
    },
    crossLedge = {
      id = "crossLedge",
      highlights = {
        { coords = { 2374, 9644, 0 }, kind = "object", name = "UPASS_LEDGE" },
      },
      text = "Cross the ledge.",
    },
    crossTheGrid = {
      id = "crossTheGrid",
      substeps = {
        { id = "climbOverRockslide4" },
        { id = "climbOverRockslide5" },
        { id = "pullLeverAfterGrid" },
      },
      text = "Cross the grid by trial and error. Keep health above 15, and remember the path for Regicide.",
    },
    crossThePit = {
      id = "crossThePit",
      highlights = {
        { coords = { 2463, 9699, 0 }, kind = "object", name = "OBSTICAL_ROCKSWING_NOROPE" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      substeps = {
        { id = "collectPlank" },
      },
      text = "Swing across the pit with a rope.",
    },
    descendCave = {
      id = "descendCave",
      highlights = {
        { coords = { 2150, 4545, 1 }, kind = "object", name = "CAVEWALLTUNNEL_UPASS_DOWN" },
      },
      text = "Follow the edge of the cavern down to enter a cave on the south wall.",
    },
    digMud = {
      id = "digMud",
      highlights = {
        { coords = { 2393, 9650, 0 }, kind = "object", name = "UPASS_MUD" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Dig the loose mud.",
    },
    enterTemple = {
      id = "enterTemple",
      highlights = {
        { coords = { 2144, 4648, 1 }, kind = "object", name = "UPASS_TEMPLEDOOR_CLOSED_RIGHT" },
      },
      requires = {
        { name = "Zamorak monk top" },
        { name = "Zamorak monk bottom" },
      },
      text = "Enter the Temple of Iban wearing monk robes. Prepare to use Iban's doll on the well, as Iban can deal lots of damage quickly.",
    },
    enterTheDungeon = {
      id = "enterTheDungeon",
      highlights = {
        { coords = { 2434, 3315, 0 }, kind = "object", name = "UPASS_CAVEENTRANCE2" },
      },
      requires = {
        { id = 954, name = "Rope" },
        { name = "Bow (not crossbow)" },
        { name = "Arrows (metal, unpoisoned)" },
        { id = 952, name = "Spade" },
        { id = 960, name = "Plank" },
        { id = 1925, name = "Bucket" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Enter the dungeon.",
    },
    enterWestArdougne = {
      id = "enterWestArdougne",
      highlights = {
        { coords = { 2558, 3300, 0 }, kind = "object", name = "ARDOUGNEDOOR_R" },
      },
      text = "Talk to Koftik in West Ardougne.",
    },
    goBackUpToIbansCavern = {
      id = "goBackUpToIbansCavern",
      highlights = {
        { coords = { 2336, 9793, 0 }, kind = "object", name = "CAVEWALLTUNNEL_UPASS_UP" },
      },
      text = "Return up to Iban's Cavern.",
    },
    goDownCastleStairs = {
      id = "goDownCastleStairs",
      highlights = {
        { coords = { 2572, 3296, 1 }, kind = "object", name = "STAIRSTOP" },
      },
      text = "Talk to Koftik in West Ardougne.",
    },
    goThroughPipe = {
      id = "goThroughPipe",
      highlights = {
        { coords = { 2418, 9605, 0 }, kind = "object", name = "UPASS_PIPE6" },
      },
      text = "Enter the pipe to the next section.",
    },
    goToArdougneCastleFloor2 = {
      id = "goToArdougneCastleFloor2",
      highlights = {
        { coords = { 2572, 3296, 0 }, kind = "object", name = "STAIRS" },
      },
      text = "Go to the second floor of Ardougne Castle.",
    },
    killCarl = {
      id = "killCarl",
      highlights = {
        { coords = { 2425, 9720, 0 }, kind = "npc", name = "UPASS_PALADIN2" },
      },
      requires = {
        { name = "Badge (Sir Carl)" },
      },
      text = "Kill Sir Carl and take his badge.",
    },
    killDisciple = {
      id = "killDisciple",
      highlights = {
        { coords = { 2163, 4648, 1 }, kind = "npc", name = "IBANMONK" },
      },
      requires = {
        { id = 1492, name = "Doll of Iban" },
      },
      text = "Travel along the pathways from the north west corner of the area to the middle. Kill a disciple of Iban and take their robes.",
    },
    killDoomion = {
      id = "killDoomion",
      highlights = {
        { coords = { 2135, 4566, 1 }, kind = "npc", name = "DOOMION" },
      },
      requires = {
        { id = 1498, name = "Amulet of Doomion" },
      },
      text = "Kill Doomion and pick up his amulet.",
    },
    killHarry = {
      id = "killHarry",
      highlights = {
        { coords = { 2425, 9720, 0 }, kind = "npc", name = "UPASS_PALADIN3" },
      },
      requires = {
        { name = "Badge (Sir Harry)" },
      },
      text = "Kill Sir Harry and take his badge.",
    },
    killHolthion = {
      id = "killHolthion",
      highlights = {
        { coords = { 2133, 4555, 1 }, kind = "npc", name = "HOLTHION" },
      },
      requires = {
        { id = 1499, name = "Amulet of Holthion" },
      },
      text = "From the south east corner of the area, head west then south along the pathways. Kill Holthion and pick up his amulet.",
    },
    killJerro = {
      id = "killJerro",
      highlights = {
        { coords = { 2425, 9720, 0 }, kind = "npc", name = "UPASS_PALADIN1" },
      },
      requires = {
        { name = "Badge (Sir Jerro)" },
      },
      text = "Kill Sir Jerro and take his badge. Optionally: talk to one of the knights first to receive food and potions.",
    },
    killKalrag = {
      id = "killKalrag",
      highlights = {
        { coords = { 2356, 9913, 0 }, kind = "npc", name = "KALRAG" },
      },
      requires = {
        { id = 1492, name = "Doll of Iban" },
      },
      text = "Kill Kalrag the spider. Protect From Melee can keep you safe in this fight.",
    },
    killOthainian = {
      id = "killOthainian",
      highlights = {
        { coords = { 2123, 4563, 1 }, kind = "npc", name = "OTHAINIAN" },
      },
      requires = {
        { id = 1497, name = "Amulet of Othanian" },
      },
      text = "Kill Othainian and pick up his amulet.",
    },
    leaveUnicornArea = {
      id = "leaveUnicornArea",
      highlights = {
        { coords = { 2375, 9611, 0 }, kind = "object", name = "UPASS_UNICORN_DOORL" },
      },
      text = "Enter the tunnel.",
    },
    lightArrow = {
      id = "lightArrow",
      requires = {
        { name = "Fire Arrow" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Use the tinderbox on the fire arrow. If you don't have a tinderbox, use the arrow on the nearby fire instead.",
    },
    navigateMaze = {
      id = "navigateMaze",
      substeps = {
        { id = "pickCellLock" },
        { id = "digMud" },
        { id = "crossLedge" },
        { id = "goThroughPipe" },
      },
      text = "Navigate the maze, or use the shortcut to the south with 50 Thieving.",
    },
    openIbansDoor = {
      id = "openIbansDoor",
      highlights = {
        { coords = { 2369, 9720, 0 }, kind = "object", name = "CAVETEMPLEDOOR2R" },
      },
      text = "Open the door at the end of the path.",
    },
    orbsToFurnace = {
      id = "orbsToFurnace",
      highlights = {
        { coords = { 2455, 9683, 0 }, kind = "object", name = "FURNACE_UPASS" },
      },
      text = "Return to the furnace to the east, and use the orbs on it.",
    },
    passTrap1 = {
      id = "passTrap1",
      highlights = {
        { coords = { 2443, 9678, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      substeps = {
        { id = "passTrap2" },
        { id = "passTrap3" },
        { id = "passTrap4" },
        { id = "passTrap5" },
      },
      text = "Either disable or walk past the traps.",
    },
    passTrap2 = {
      id = "passTrap2",
      highlights = {
        { coords = { 2440, 9678, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    passTrap3 = {
      id = "passTrap3",
      highlights = {
        { coords = { 2435, 9676, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    passTrap4 = {
      id = "passTrap4",
      highlights = {
        { coords = { 2432, 9676, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    passTrap5 = {
      id = "passTrap5",
      highlights = {
        { coords = { 2430, 9676, 0 }, kind = "object", name = "UPASS_SPEARTRAP" },
      },
      text = "Either disable or walk past the traps.",
    },
    pickCellLock = {
      id = "pickCellLock",
      highlights = {
        { coords = { 2393, 9655, 0 }, kind = "object", name = "CAVE_RAILINGS2" },
      },
      text = "Pick the lock to enter the cell.",
    },
    pickUpWitchsCat = {
      id = "pickUpWitchsCat",
      highlights = {
        { coords = { 2131, 4602, 1 }, kind = "npc", name = "CAVEWITCHCAT" },
      },
      substeps = {
        { id = "goBackUpToIbansCavern" },
      },
      text = "Start from the south east corner of the bridges, and go northwest along them and retrieve the witch's cat.",
    },
    plankRock1 = {
      id = "plankRock1",
      highlights = {
        { coords = { 2418, 9681, 0 }, kind = "object", name = "UPASS_DOUBLE_SPRINGTRAP_TRIGGER" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Use a plank on the flat rock to cross it.",
    },
    plankRock2 = {
      id = "plankRock2",
      highlights = {
        { coords = { 2418, 9685, 0 }, kind = "object", name = "UPASS_DOUBLE_SPRINGTRAP_TRIGGER" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Use a plank on the flat rock to cross it.",
    },
    plankRock3 = {
      id = "plankRock3",
      highlights = {
        { coords = { 2416, 9689, 0 }, kind = "object", name = "UPASS_DOUBLE_SPRINGTRAP_TRIGGER" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Plank" },
      },
      text = "Use a plank on the flat rock to cross it.",
    },
    pullLeverAfterGrid = {
      id = "pullLeverAfterGrid",
      highlights = {
        { kind = "object", name = "PORTCULLIS_LEVER_UP" },
      },
      text = "Pull the lever to raise the gate.",
    },
    returnToDwarfs = {
      id = "returnToDwarfs",
      highlights = {
        { coords = { 2150, 4545, 1 }, kind = "object", name = "CAVEWALLTUNNEL_UPASS_DOWN" },
      },
      text = "Return to the dwarf encampment on the lower level.",
    },
    searchBagForCloth = {
      id = "searchBagForCloth",
      highlights = {
        { coords = { 2452, 9715, 0 }, kind = "object", name = "UPASS_GEAR" },
      },
      text = "Search the abandoned equipment for an oily cloth.",
    },
    searchCage = {
      id = "searchCage",
      highlights = {
        { coords = { 2135, 4703, 1 }, kind = "object", name = "UPASS_CAGE_DUMMY" },
      },
      requires = {
        { id = 1495, name = "Klank's gauntlets" },
      },
      substeps = {
        { id = "ascendToHalfSoulless" },
        { id = "useDoveOnDoll" },
      },
      text = "Search the marked cage in the north west of the area while wearing Klank's gauntlets.",
    },
    searchDoomionsChest = {
      id = "searchDoomionsChest",
      highlights = {
        { coords = { 2136, 4578, 1 }, kind = "object", name = "UPASSSHUTCHEST1" },
      },
      substeps = {
        { id = "useShadowOnDoll" },
      },
      text = "Search the chest north of Doomion.",
    },
    searchUnicornCage = {
      id = "searchUnicornCage",
      highlights = {
        { coords = { 2398, 9605, 0 }, kind = "object", name = "CAVE_RAILINGS3" },
      },
      text = "Search the unicorn cage.",
    },
    searchUnicornCageAgain = {
      id = "searchUnicornCageAgain",
      highlights = {
        { coords = { 2372, 9605, 0 }, kind = "object", name = "UNICORNCAGE_DESTROYED_UPASS" },
      },
      text = "Search the cage again.",
    },
    searchWitchsChest = {
      id = "searchWitchsChest",
      highlights = {
        { coords = { 2157, 4564, 1 }, kind = "object", name = "CAVEWITCHCHEST" },
      },
      text = "Search the chest in the witch's house. You'll need 4 empty inventory slots.",
    },
    shootBridgeRope = {
      id = "shootBridgeRope",
      highlights = {
        { kind = "object", name = "OLDBRIDGE_GUIDEROPE" },
      },
      requires = {
        { name = "Bow (not crossbow)" },
        { name = "Lit Arrow" },
      },
      substeps = {
        { id = "searchBagForCloth" },
        { id = "useClothOnArrow" },
        { id = "lightArrow" },
        { id = "walkNorthEastOfBridge" },
      },
      text = "Wield a lit arrow and shoot the guide-rope.",
    },
    talkToKingLathas = {
      id = "talkToKingLathas",
      dialog = { "I am. What's our plan?", "I'm ready.", "Yes." },
      highlights = {
        { coords = { 2578, 3293, 1 }, kind = "npc", name = "KINGLATHAS" },
      },
      substeps = {
        { id = "goToArdougneCastleFloor2" },
      },
      text = "Talk to King Lathas.",
    },
    talkToKingLathasAfterTemple = {
      id = "talkToKingLathasAfterTemple",
      highlights = {
        { coords = { 2578, 3293, 1 }, kind = "npc", name = "KINGLATHAS" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 2572, 3296, 0 }, kind = "object", name = "STAIRS" },
          },
          text = "Return to King Lathas to finish the quest.",
        },
      },
      text = "Return to King Lathas to finish the quest.",
    },
    talkToKoftik = {
      id = "talkToKoftik",
      dialog = { "I'll take my chances." },
      highlights = {
        { coords = { 2435, 3314, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "goDownCastleStairs" },
        { id = "enterWestArdougne" },
      },
      text = "Talk to Koftik outside the West Ardougne cave.",
    },
    talkToKoftikAfterTemple = {
      id = "talkToKoftikAfterTemple",
      highlights = {
        { coords = { 2444, 9607, 0 }, kind = "tile" },
      },
      text = "Talk to Koftik.",
    },
    talkToKoftikAtBridge = {
      id = "talkToKoftikAtBridge",
      substeps = {
        { id = "enterTheDungeon" },
        { id = "climbOverRockslide1" },
        { id = "climbOverRockslide2" },
        { id = "climbOverRockslide3" },
      },
      text = "Talk to Koftik inside the cave.",
    },
    talkToNiloof = {
      id = "talkToNiloof",
      highlights = {
        { coords = { 2313, 9806, 0 }, kind = "npc", name = "UPASSDWARF1" },
      },
      substeps = {
        { id = "descendCave" },
      },
      text = "Talk to Niloof.",
    },
    useAshOnDoll = {
      id = "useAshOnDoll",
      requires = {
        { id = 1502, name = "Iban's ashes" },
        { id = 1492, name = "Doll of Iban" },
      },
      text = "Use the ashes on the doll.",
    },
    useBadgeCarlOnWell = {
      id = "useBadgeCarlOnWell",
      highlights = {
        { coords = { 2374, 9719, 0 }, kind = "object", name = "BLOODWELL_UPASS" },
      },
      requires = {
        { name = "Badge (Sir Carl)" },
      },
      text = "Use the badges and unicorn horn on the well.",
    },
    useBadgeHarryOnWell = {
      id = "useBadgeHarryOnWell",
      highlights = {
        { coords = { 2374, 9719, 0 }, kind = "object", name = "BLOODWELL_UPASS" },
      },
      requires = {
        { name = "Badge (Sir Harry)" },
      },
      text = "Use the badges and unicorn horn on the well.",
    },
    useBadgeJerroOnWell = {
      id = "useBadgeJerroOnWell",
      highlights = {
        { coords = { 2374, 9719, 0 }, kind = "object", name = "BLOODWELL_UPASS" },
      },
      requires = {
        { name = "Badge (Sir Jerro)" },
      },
      substeps = {
        { id = "useBadgeHarryOnWell" },
        { id = "useBadgeCarlOnWell" },
        { id = "useUnicornHornOnWell" },
      },
      text = "Use the badges and unicorn horn on the well.",
    },
    useBrewOnTomb = {
      id = "useBrewOnTomb",
      highlights = {
        { coords = { 2357, 9802, 0 }, kind = "object", name = "IBANTOMB_LEFT" },
        { id = 1501, kind = "item" },
      },
      requires = {
        { id = 1501, name = "Dwarf brew" },
      },
      text = "Use the bucket of brew on the tomb in the south east corner of the area.",
    },
    useBucketOnBrew = {
      id = "useBucketOnBrew",
      highlights = {
        { coords = { 2327, 9799, 0 }, kind = "object", name = "UPASSDWARFBREWBARREL" },
        { id = 1925, kind = "item" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Use a bucket on the brew barrel in the dwarf encampment on the south west.",
    },
    useCatOnDoor = {
      id = "useCatOnDoor",
      highlights = {
        { coords = { 2158, 4566, 1 }, kind = "object", name = "CAVEWITCH_DOOR" },
      },
      requires = {
        { name = "Witch's Cat" },
      },
      text = "Use the cat on the witch's door in the south east corner of the area to distract her.",
    },
    useClothOnArrow = {
      id = "useClothOnArrow",
      requires = {
        { name = "Oily Cloth" },
        { name = "Arrows (metal, unpoisoned)" },
      },
      text = "Use the oily cloth on an arrow.",
    },
    useDollOnWell = {
      id = "useDollOnWell",
      highlights = {
        { coords = { 2137, 4648, 1 }, kind = "object", name = "CAVE_TEMPLE_ALTAR" },
        { id = 1492, kind = "item" },
      },
      requires = {
        { id = 1492, name = "Doll of Iban" },
      },
      text = "Right-click USE the doll on the well. Standing north of the well can prevent Iban from hitting.",
    },
    useDoveOnDoll = {
      id = "useDoveOnDoll",
      requires = {
        { id = 1496, name = "Iban's dove" },
        { id = 1492, name = "Doll of Iban" },
      },
      text = "Use the dove on the doll.",
    },
    useRailingOnBoulder = {
      id = "useRailingOnBoulder",
      highlights = {
        { coords = { 2397, 9596, 0 }, kind = "npc", name = "BOULDER_UPASS" },
      },
      requires = {
        { name = "Railing" },
      },
      text = "Use the railing on the boulder.",
    },
    useShadowOnDoll = {
      id = "useShadowOnDoll",
      requires = {
        { id = 1500, name = "Iban's shadow" },
        { id = 1492, name = "Doll of Iban" },
      },
      text = "Use the shadow on the doll.",
    },
    useTinderboxOnTomb = {
      id = "useTinderboxOnTomb",
      highlights = {
        { coords = { 2357, 9802, 0 }, kind = "object", name = "IBANTOMB_LEFT" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        { id = "useAshOnDoll" },
      },
      text = "Light the tomb with a tinderbox.",
    },
    useUnicornHornOnWell = {
      id = "useUnicornHornOnWell",
      highlights = {
        { coords = { 2374, 9719, 0 }, kind = "object", name = "BLOODWELL_UPASS" },
        { id = 237, kind = "item" },
      },
      requires = {
        { id = 237, name = "Unicorn Horn" },
      },
      text = "Use the badges and unicorn horn on the well.",
    },
    walkNorthEastOfBridge = {
      id = "walkNorthEastOfBridge",
      highlights = {
        { coords = { 2447, 9722, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Lit Arrow" },
      },
      text = "Walk to the room north of Koftik.",
    },
    walkToKnights = {
      id = "walkToKnights",
      highlights = {
        { coords = { 2424, 9715, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "leaveUnicornArea" },
      },
      text = "Travel through the tunnel to find some knights.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToKingLathas",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        { id = "goToArdougneCastleFloor2", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "goDownCastleStairs",
          when = {
            { box = { 2568, 3283, 2591, 3310, 1 } },
          },
        },
        {
          id = "talkToKoftik",
          when = {
            { box = { 2433, 3264, 2557, 3337, 0 } },
          },
        },
        { id = "enterWestArdougne", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2443, 9652, 0 }, kind = "object", name = "CAVEROCKPILE" },
          },
          text = "Follow the path west to leave.",
          when = {
            { box = { 2440, 9628, 2486, 9657, 0 } },
          },
        },
        {
          id = "climbOverRockslide1",
          when = {
            { box = { 2473, 9713, 2500, 9720, 0 } },
          },
        },
        {
          id = "climbOverRockslide2",
          when = {
            { box = { 2471, 9705, 2481, 9712, 0 } },
          },
        },
        {
          id = "climbOverRockslide3",
          when = {
            { box = { 2457, 9704, 2470, 9711, 0 } },
          },
        },
        {
          id = "shootBridgeRope",
          when = {
            {
              all = {
                { box = { 2445, 9719, 2456, 9727, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "walkNorthEastOfBridge",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "lightArrow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useClothOnArrow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchBagForCloth",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2445, 9713, 2467, 9719, 0 } },
                    { box = { 2445, 9719, 2456, 9727, 0 } },
                  },
                },
                { eq = 1, varbit = "UPASS_KOFTIK_OUTSIDE" },
              },
            },
          },
        },
        {
          id = "talkToKoftikAtBridge",
          when = {
            {
              any = {
                { box = { 2445, 9713, 2467, 9719, 0 } },
                { box = { 2445, 9719, 2456, 9727, 0 } },
              },
            },
          },
        },
        { id = "enterTheDungeon", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "theUndergroundPass",
          when = {
            {
              any = {
                { box = { 2431, 9660, 2443, 9728, 0 } },
                { box = { 2444, 9660, 2494, 9703, 0 } },
                { box = { 2485, 9704, 2494, 9707, 0 } },
                { box = { 2380, 9663, 2430, 9698, 0 } },
              },
            },
          },
        },
        { ["goto"] = "crossTheBridge", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "descendingDeeper",
          when = {
            { box = { 2365, 9590, 2430, 9661, 0 } },
          },
        },
        {
          ["goto"] = "theUndergroundPass",
          when = {
            {
              any = {
                { box = { 2431, 9660, 2443, 9728, 0 } },
                { box = { 2444, 9660, 2494, 9703, 0 } },
                { box = { 2485, 9704, 2494, 9707, 0 } },
                { box = { 2380, 9663, 2430, 9698, 0 } },
              },
            },
          },
        },
        { ["goto"] = "crossTheBridge", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "openIbansDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2369, 9666, 2379, 9728, 0 } },
                    { box = { 2379, 9693, 2413, 9728, 0 } },
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                  },
                },
                { eq = 1, varbit = "UPASS_CAVE_UNICORN" },
                { eq = 1, varbit = "UPASS_PALADINBADGE_2" },
                { eq = 1, varbit = "UPASS_PALADINBADGE_3" },
                { eq = 1, varbit = "UPASS_PALADINBADGE_1" },
              },
            },
          },
        },
        {
          id = "useBadgeJerroOnWell",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                    { box = { 2367, 9709, 2386, 9727, 0 } },
                  },
                },
                { eq = 1, varbit = "UPASS_CAVE_UNICORN" },
                { eq = 1, varbit = "UPASS_PALADINBADGE_2" },
                { eq = 1, varbit = "UPASS_PALADINBADGE_3" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_1" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useBadgeHarryOnWell",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                    { box = { 2367, 9709, 2386, 9727, 0 } },
                  },
                },
                { eq = 1, varbit = "UPASS_CAVE_UNICORN" },
                { eq = 1, varbit = "UPASS_PALADINBADGE_2" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_3" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_1" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useBadgeCarlOnWell",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                    { box = { 2367, 9709, 2386, 9727, 0 } },
                  },
                },
                { eq = 1, varbit = "UPASS_CAVE_UNICORN" },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_2" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_3" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_1" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useUnicornHornOnWell",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                    { box = { 2367, 9709, 2386, 9727, 0 } },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_2" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_3" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "UPASS_PALADINBADGE_1" },
                  },
                },
              },
            },
          },
        },
        {
          id = "killJerro",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                    { box = { 2367, 9709, 2386, 9727, 0 } },
                  },
                },
                {
                  ["not"] = {
                    any = {
                      { UNSUPPORTED = true },
                      { eq = 1, varbit = "UPASS_PALADINBADGE_1" },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killCarl",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                    { box = { 2367, 9709, 2386, 9727, 0 } },
                  },
                },
                {
                  ["not"] = {
                    any = {
                      { UNSUPPORTED = true },
                      { eq = 1, varbit = "UPASS_PALADINBADGE_2" },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killHarry",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2414, 9705, 2429, 9728, 0 } },
                    { box = { 2367, 9709, 2386, 9727, 0 } },
                  },
                },
                {
                  ["not"] = {
                    any = {
                      { UNSUPPORTED = true },
                      { eq = 1, varbit = "UPASS_PALADINBADGE_3" },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "walkToKnights",
          when = {
            {
              any = {
                { box = { 2369, 9666, 2379, 9728, 0 } },
                { box = { 2379, 9693, 2413, 9728, 0 } },
                { box = { 2414, 9705, 2429, 9728, 0 } },
              },
            },
          },
        },
        {
          id = "leaveUnicornArea",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 237 },
                    { eq = 1, varbit = "UPASS_CAVE_UNICORN" },
                  },
                },
                { box = { 2366, 9586, 2390, 9612, 0 } },
              },
            },
          },
        },
        {
          id = "searchUnicornCageAgain",
          when = {
            { box = { 2366, 9586, 2390, 9612, 0 } },
          },
        },
        { ["goto"] = "travelThroughPassSection3", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToNiloof",
          when = {
            { box = { 2304, 9789, 2365, 9921, 0 } },
          },
        },
        {
          id = "descendCave",
          when = {
            { box = { 2110, 4544, 2177, 4739, 1 } },
          },
        },
        { ["goto"] = "gettingToFinalSection", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "searchWitchsChest",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { eq = 1, varbit = "UPASS_GAVECAT" },
              },
            },
          },
        },
        {
          id = "useCatOnDoor",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpWitchsCat",
          when = {
            { box = { 2110, 4544, 2177, 4739, 1 } },
          },
        },
        {
          id = "goBackUpToIbansCavern",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { has = 1495 },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToKlankForGauntlets",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
              },
            },
          },
        },
        { ["goto"] = "gettingToFinalSection", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "enterTemple",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_ASHES_ON_DOLL" },
                { eq = 1, varbit = "UPASS_VENOM_ON_DOLL" },
                { eq = 1, varbit = "UPASS_DOVE_ON_DOLL" },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killDisciple",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_ASHES_ON_DOLL" },
                { eq = 1, varbit = "UPASS_VENOM_ON_DOLL" },
                { eq = 1, varbit = "UPASS_DOVE_ON_DOLL" },
              },
            },
          },
        },
        {
          id = "useDoveOnDoll",
          when = {
            {
              all = {
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_ASHES_ON_DOLL" },
                { eq = 1, varbit = "UPASS_VENOM_ON_DOLL" },
                { has = 1496 },
              },
            },
          },
        },
        {
          id = "searchCage",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_ASHES_ON_DOLL" },
                { eq = 1, varbit = "UPASS_VENOM_ON_DOLL" },
                { has = 1495 },
              },
            },
          },
        },
        {
          id = "ascendToHalfSoulless",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_ASHES_ON_DOLL" },
                { eq = 1, varbit = "UPASS_VENOM_ON_DOLL" },
                { has = 1495 },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToKlankForGauntlets",
          when = {
            {
              all = {
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_ASHES_ON_DOLL" },
                { eq = 1, varbit = "UPASS_VENOM_ON_DOLL" },
              },
            },
          },
        },
        {
          id = "killKalrag",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_ASHES_ON_DOLL" },
              },
            },
          },
        },
        {
          id = "useAshOnDoll",
          when = {
            {
              all = {
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_BREW_TOMB" },
                { has = 1502 },
              },
            },
          },
        },
        {
          id = "useTinderboxOnTomb",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { eq = 1, varbit = "UPASS_BREW_TOMB" },
                { has = 590 },
              },
            },
          },
        },
        {
          id = "useBrewOnTomb",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { has = 1501 },
                { has = 590 },
              },
            },
          },
        },
        {
          id = "useBucketOnBrew",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { has = 1925 },
                { has = 590 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2324, 9800, 0 }, kind = "tile" },
          },
          requires = {
            { id = 590, name = "Tinderbox" },
          },
          text = "Pick up a tinderbox in the small dwarf encampment building.",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
                { has = 1925 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2309, 9798, 0 }, kind = "tile" },
          },
          requires = {
            { id = 1925, name = "Bucket" },
          },
          text = "Pick up a bucket in the large dwarf encampment building.",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
              },
            },
          },
        },
        {
          id = "returnToDwarfs",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { eq = 1, varbit = "UPASS_SHADOW_ON_DOLL" },
              },
            },
          },
        },
        {
          id = "useShadowOnDoll",
          when = {
            {
              all = {
                { has = 1500 },
              },
            },
          },
        },
        {
          id = "searchDoomionsChest",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { has = 1499 },
                { has = 1498 },
                { has = 1497 },
              },
            },
          },
        },
        {
          id = "killOthainian",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { has = 1499 },
                { has = 1498 },
              },
            },
          },
        },
        {
          id = "killDoomion",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { has = 1499 },
              },
            },
          },
        },
        {
          id = "killHolthion",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
              },
            },
          },
        },
        {
          id = "goBackUpToIbansCavern",
          when = {
            {
              all = {
                { box = { 2304, 9789, 2365, 9921, 0 } },
              },
            },
          },
        },
        { ["goto"] = "gettingToFinalSection", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "useDollOnWell",
          when = {
            {
              all = {
                { box = { 2132, 4641, 2143, 4654, 1 } },
              },
            },
          },
        },
        {
          id = "enterTemple",
          when = {
            {
              all = {
                { box = { 2110, 4544, 2177, 4739, 1 } },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killDisciple",
          when = {
            { box = { 2110, 4544, 2177, 4739, 1 } },
          },
        },
        {
          id = "ascendToHalfSoulless",
          when = {
            { box = { 2304, 9789, 2365, 9921, 0 } },
          },
        },
        { ["goto"] = "gettingToFinalSection", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "talkToKoftikAfterTemple",
          when = {
            { box = { 2439, 9603, 2491, 9615, 0 } },
          },
        },
        { id = "talkToKingLathasAfterTemple", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
