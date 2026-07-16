return {
  id = "plague_city",
  title = "Plague City",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ELENAQUEST" },
  itemsRequired = {
    { id = 2126, name = "Dwellberries" },
    { id = 952, name = "Spade" },
    { id = 954, name = "Rope" },
    { id = 1927, name = "Bucket of milk" },
    { id = 1975, name = "Chocolate dust" },
    { id = 231, name = "Snape grass" },
  },
  recommended = {
    items = {
      { id = 1929, name = "Bucket of water", quantity = 4 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "2425 Mining XP", "Ability to use Ardougne teleport spell and tablets" },
  },
  sections = {
    {
      requirements = {
        { id = 2126, name = "Dwellberries" },
        { id = 952, name = "Spade" },
        { id = 954, name = "Rope" },
        { id = 1927, name = "Bucket of milk" },
        { id = 1975, name = "Chocolate dust" },
        { id = 231, name = "Snape grass" },
      },
      steps = { "talkToEdmond" },
      name = "Start the quest",
    },
    {
      steps = {
        "talkToAlrena",
        "grabPictureOfElena",
        "talkToEdmondAgain",
        "useWaterOnMudPatch1",
        "digHole",
        "goDownHole",
        "attemptToPullGrill",
        "useRopeOnGrill",
        "talkToEdmondUnderground",
        "climbThroughPipe",
      },
      name = "Infiltrate West Ardougne",
    },
    {
      steps = { "talkToJethick", "enterMarthasHouse", "talkToMartha", "goUpstairsInMarthasHouse" },
      name = "Discover Elena's location",
    },
    {
      steps = {
        "tryToEnterPlagueHouse",
        "talkToClerk",
        "talkToBravek",
        "useDustOnMilk",
        "useSnapeGrassOnChocolateMilk",
        "giveHangoverCureToBravek",
        "talkToBravekAgain",
        "tryToEnterPlagueHouseAgain",
        "searchBarrel",
        "goDownstairsInPlagueHouse",
        "talkToElena",
      },
      name = "Freeing Elena",
    },
    { steps = { "talkToEdmondToFinish" }, name = "Finishing off" },
  },
  stepDefs = {
    attemptToPullGrill = {
      id = "attemptToPullGrill",
      highlights = {
        { coords = { 2514, 9739, 0 }, kind = "object", name = "PLAGUE_GRILL" },
      },
      text = "Attempt to pull the grill in the south of the sewer.",
    },
    climbMudPile = {
      id = "climbMudPile",
      highlights = {
        { coords = { 2519, 9760, 0 }, kind = "object", name = "PLAGUEMUDPILE" },
      },
      text = "Climb the mud pile.",
    },
    climbMudPileToFinish = {
      id = "climbMudPileToFinish",
      highlights = {
        { coords = { 2519, 9760, 0 }, kind = "object", name = "PLAGUEMUDPILE" },
      },
      text = "Climb the mud pile to return to Edmond.",
    },
    climbThroughPipe = {
      id = "climbThroughPipe",
      highlights = {
        { coords = { 2514, 9738, 0 }, kind = "object", name = "PLAGUESEWERPIPE_OPEN" },
      },
      requires = {
        { id = 1506, name = "Gas mask" },
      },
      text = "Equip the gas mask and climb through the pipe.",
    },
    digHole = {
      id = "digHole",
      highlights = {
        { coords = { 2566, 3332, 0 }, kind = "object", name = "PLAGUEMUDPATCH2" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Use a spade on the mud patch.",
    },
    enterMarthasHouse = {
      id = "enterMarthasHouse",
      highlights = {
        { coords = { 2531, 3328, 0 }, kind = "object", name = "REHNISONDOORSHUT" },
      },
      text = "Enter the tall house in north West Ardougne.",
    },
    giveHangoverCureToBravek = {
      id = "giveHangoverCureToBravek",
      highlights = {
        { coords = { 2534, 3314, 0 }, kind = "npc", name = "BRAVEK" },
      },
      requires = {
        { id = 1504, name = "Hangover cure" },
      },
      text = "Give the hangover cure to Bravek.",
    },
    goDownHole = {
      id = "goDownHole",
      highlights = {
        { coords = { 2566, 3332, 0 }, kind = "object", name = "PLAGUEMUDPATCH2" },
      },
      text = "Go down the hole.",
    },
    goDownManhole = {
      id = "goDownManhole",
      highlights = {
        { coords = { 2529, 3303, 0 }, kind = "object", name = "PLAGUEMANHOLEOPEN" },
      },
      text = "Go back down the manhole to return to Edmond.",
    },
    goDownManhole2 = {
      id = "goDownManhole2",
      highlights = {
        { coords = { 2529, 3303, 0 }, kind = "object", name = "PLAGUEMANHOLECLOSED" },
      },
      text = "Go back down the manhole to return to Edmond.",
    },
    goDownstairsInPlagueHouse = {
      id = "goDownstairsInPlagueHouse",
      highlights = {
        { coords = { 2537, 3269, 0 }, kind = "object", name = "PLAGUEHOUSESTAIRSDOWN" },
      },
      requires = {
        { id = 1507, name = "A small key" },
      },
      text = "Go downstairs in the plague house.",
    },
    goUpstairsInMarthasHouse = {
      id = "goUpstairsInMarthasHouse",
      highlights = {
        { coords = { 2528, 3333, 0 }, kind = "object", name = "REHNISONSTAIRS" },
      },
      substeps = {
        { id = "talkToMilli" },
      },
      text = "Talk to Milli upstairs.",
    },
    goUpstairsInPlagueHouse = {
      id = "goUpstairsInPlagueHouse",
      highlights = {
        { coords = { 2537, 9672, 0 }, kind = "object", name = "PLAGUEHOUSESTAIRSUP" },
      },
      text = "Go back upstairs to get the key for Elena's cell.",
    },
    goUpstairsInPlagueHouseToFinish = {
      id = "goUpstairsInPlagueHouseToFinish",
      highlights = {
        { coords = { 2537, 9672, 0 }, kind = "object", name = "PLAGUEHOUSESTAIRSUP" },
      },
      text = "Go back upstairs and return to Edmond to finish the quest.",
    },
    grabPictureOfElena = {
      id = "grabPictureOfElena",
      highlights = {
        { coords = { 2576, 3334, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1510, name = "Picture" },
      },
      substeps = {
        { id = "climbMudPile" },
      },
      text = "Grab the Picture from Edmond's house.",
    },
    searchBarrel = {
      id = "searchBarrel",
      highlights = {
        { coords = { 2534, 3268, 0 }, kind = "object", name = "PLAGUEKEYBARREL" },
      },
      substeps = {
        { id = "goUpstairsInPlagueHouse" },
      },
      text = "Search the barrel in the room for a small key.",
    },
    talkToAlrena = {
      id = "talkToAlrena",
      highlights = {
        { coords = { 2573, 3333, 0 }, kind = "npc", name = "ALRENA" },
      },
      requires = {
        { id = 2126, name = "Dwellberries" },
      },
      text = "Talk to Alrena and give her the dwellberries.",
    },
    talkToBravek = {
      id = "talkToBravek",
      dialog = { "This is really important though!", "Do you know what's in the cure?" },
      highlights = {
        { coords = { 2534, 3314, 0 }, kind = "npc", name = "BRAVEK" },
      },
      text = "Talk to Bravek in the room to the east.",
    },
    talkToBravekAgain = {
      id = "talkToBravekAgain",
      dialog = { "They won't listen to me!" },
      highlights = {
        { coords = { 2534, 3314, 0 }, kind = "npc", name = "BRAVEK" },
      },
      text = "Talk to Bravek to receive the warrant you need to enter the plague house.",
    },
    talkToClerk = {
      id = "talkToClerk",
      dialog = { "I need permission to enter a plague house.", "This is urgent though! Someone's been kidnapped!" },
      highlights = {
        { coords = { 2528, 3317, 0 }, kind = "npc", name = "CLERK" },
      },
      text = "Talk to the Clerk in the large building north of the manhole.",
    },
    talkToEdmond = {
      id = "talkToEdmond",
      dialog = { "What's happened to her?", "Yes." },
      highlights = {
        { coords = { 2568, 3333, 0 }, kind = "npc", name = "EDMOND" },
      },
      text = "Talk to Edmond in the north-west corner of East Ardougne.",
    },
    talkToEdmondAgain = {
      id = "talkToEdmondAgain",
      highlights = {
        { coords = { 2568, 3332, 0 }, kind = "npc", name = "EDMOND" },
      },
      text = "Talk to Edmond again.",
    },
    talkToEdmondToFinish = {
      id = "talkToEdmondToFinish",
      highlights = {
        { coords = { 2568, 3333, 0 }, kind = "npc", name = "EDMOND" },
      },
      substeps = {
        { id = "goUpstairsInPlagueHouseToFinish" },
        { id = "goDownManhole" },
        { id = "goDownManhole2" },
        { id = "climbMudPileToFinish" },
      },
      text = "Return to Edmond to finish the quest.",
    },
    talkToEdmondUnderground = {
      id = "talkToEdmondUnderground",
      highlights = {
        { coords = { 2517, 9753, 0 }, kind = "npc", name = "EDMOND" },
      },
      text = "Talk to Edmond and ask him to help you pull off the grill.",
    },
    talkToElena = {
      id = "talkToElena",
      highlights = {
        { coords = { 2541, 9671, 0 }, kind = "npc", name = "ELENAP_VIS" },
      },
      requires = {
        { id = 1507, name = "A small key" },
      },
      text = "Enter the jail and talk to Elena.",
    },
    talkToJethick = {
      id = "talkToJethick",
      dialog = { "Yes, I'll return it for you." },
      highlights = {
        { coords = { 2540, 3305, 0 }, kind = "npc", name = "JETHICK_VIS" },
      },
      requires = {
        { id = 1506, name = "Gas mask" },
        { id = 1510, name = "Picture" },
      },
      text = "Talk to Jethick east of where you emerge.",
    },
    talkToMartha = {
      id = "talkToMartha",
      highlights = {
        { coords = { 2531, 3331, 0 }, kind = "npc", name = "MARTHA_REHNISON" },
        { kind = "npc", name = "TED_REHNISON" },
      },
      text = "Talk to Martha or Ted Rehnison",
    },
    talkToMilli = {
      id = "talkToMilli",
      highlights = {
        { coords = { 2531, 3331, 1 }, kind = "npc", name = "MILLI" },
      },
      text = "Talk to Milli.",
    },
    tryToEnterPlagueHouse = {
      id = "tryToEnterPlagueHouse",
      dialog = { "I fear not a mere plague.", "I want to check anyway." },
      highlights = {
        { coords = { 2540, 3273, 0 }, kind = "object", name = "PLAGUEELENADOORSHUT" },
      },
      text = "Try to enter the house in the south-east corner of West Ardougne.",
    },
    tryToEnterPlagueHouseAgain = {
      id = "tryToEnterPlagueHouseAgain",
      highlights = {
        { coords = { 2540, 3273, 0 }, kind = "object", name = "PLAGUEELENADOORSHUT" },
      },
      requires = {
        { id = 1503, name = "Warrant" },
      },
      text = "Try to enter the plague house again.",
    },
    useDustOnMilk = {
      id = "useDustOnMilk",
      requires = {
        { id = 1927, name = "Bucket of milk" },
        { id = 1975, name = "Chocolate dust" },
      },
      text = "Use your chocolate dust on the bucket of milk.",
    },
    useRopeOnGrill = {
      id = "useRopeOnGrill",
      highlights = {
        { coords = { 2514, 9739, 0 }, kind = "object", name = "PLAGUE_GRILL" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the grill.",
    },
    useSnapeGrassOnChocolateMilk = {
      id = "useSnapeGrassOnChocolateMilk",
      requires = {
        { id = 1977, name = "Chocolatey milk" },
        { id = 231, name = "Snape grass" },
      },
      text = "Use the snape grass on the chocolatey milk",
    },
    useWaterOnMudPatch1 = {
      id = "useWaterOnMudPatch1",
      highlights = {
        { coords = { 2566, 3332, 0 }, kind = "object", name = "PLAGUEMUDPATCH2" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water", quantity = 4 },
      },
      substeps = {
        { id = "useWaterOnMudPatch2" },
        { id = "useWaterOnMudPatch3" },
        { id = "useWaterOnMudPatch4" },
      },
      text = "Use four buckets of water on the mud patch in Edmond's garden patch.",
    },
    useWaterOnMudPatch2 = {
      id = "useWaterOnMudPatch2",
      highlights = {
        { coords = { 2566, 3332, 0 }, kind = "object", name = "PLAGUEMUDPATCH2" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water", quantity = 3 },
      },
      text = "Use three more buckets of water on the mud patch in Edmond's garden patch.",
    },
    useWaterOnMudPatch3 = {
      id = "useWaterOnMudPatch3",
      highlights = {
        { coords = { 2566, 3332, 0 }, kind = "object", name = "PLAGUEMUDPATCH2" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water", quantity = 2 },
      },
      text = "Use two more buckets of water on the mud patch in Edmond's garden patch.",
    },
    useWaterOnMudPatch4 = {
      id = "useWaterOnMudPatch4",
      highlights = {
        { coords = { 2566, 3332, 0 }, kind = "object", name = "PLAGUEMUDPATCH2" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water" },
      },
      text = "Use one more bucket of water on the mud patch in Edmond's garden patch.",
    },
  },
  steps = {
    { id = "talkToEdmond", trackerValue = 0 },
    { id = "talkToAlrena", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToEdmondAgain",
          when = {
            { has = 1510 },
          },
        },
        { id = "grabPictureOfElena", when = {} },
      },
      trackerValue = 2,
    },
    { id = "useWaterOnMudPatch1", trackerValue = 3 },
    { id = "useWaterOnMudPatch2", trackerValue = 4 },
    { id = "useWaterOnMudPatch3", trackerValue = 5 },
    { id = "useWaterOnMudPatch4", trackerValue = 6 },
    {
      rules = {
        {
          id = "digHole",
          when = {
            { has = 1510 },
          },
        },
        { id = "grabPictureOfElena", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "useRopeOnGrill",
          when = {
            {
              all = {
                { eq = 1, varbit = "PLAGUECITY_CHECKED_GRILL" },
                { box = { 2506, 9737, 2532, 9781, 0 } },
                { has = 1510 },
              },
            },
          },
        },
        {
          id = "attemptToPullGrill",
          when = {
            {
              all = {
                { box = { 2506, 9737, 2532, 9781, 0 } },
                { has = 1510 },
              },
            },
          },
        },
        {
          id = "climbMudPile",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        {
          id = "goDownHole",
          when = {
            { has = 1510 },
          },
        },
        { id = "grabPictureOfElena", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "talkToEdmondUnderground",
          when = {
            {
              all = {
                { box = { 2506, 9737, 2532, 9781, 0 } },
                { has = 1510 },
              },
            },
          },
        },
        {
          id = "climbMudPile",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        {
          id = "goDownHole",
          when = {
            { has = 1510 },
          },
        },
        { id = "grabPictureOfElena", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "talkToJethick",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
                { has = 1510 },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            {
              all = {
                { box = { 2506, 9737, 2532, 9781, 0 } },
                { has = 1510 },
              },
            },
          },
        },
        {
          id = "climbMudPile",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        {
          id = "goDownHole",
          when = {
            { has = 1510 },
          },
        },
        { id = "grabPictureOfElena", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "enterMarthasHouse",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToJethick",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "goDownHole", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToMartha",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "goDownHole", when = {} },
      },
      trackerValue = 21,
    },
    {
      rules = {
        {
          id = "talkToMilli",
          when = {
            { box = { 2527, 3329, 2533, 3333, 1 } },
          },
        },
        {
          id = "goUpstairsInMarthasHouse",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "goDownHole", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "tryToEnterPlagueHouse",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "goDownHole", when = {} },
      },
      trackerValue = 23,
    },
    {
      rules = {
        {
          id = "talkToClerk",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "goDownHole", when = {} },
      },
      trackerValue = 24,
    },
    {
      rules = {
        {
          id = "talkToBravek",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "goDownHole", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "giveHangoverCureToBravek",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
                { has = 1504 },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            {
              all = {
                { has = 1504 },
                { box = { 2506, 9737, 2532, 9781, 0 } },
              },
            },
          },
        },
        {
          id = "goDownHole",
          when = {
            { has = 1504 },
          },
        },
        {
          id = "useSnapeGrassOnChocolateMilk",
          when = {
            { has = 1977 },
          },
        },
        { id = "useDustOnMilk", when = {} },
      },
      trackerValue = 26,
    },
    {
      rules = {
        {
          id = "talkToElena",
          when = {
            {
              all = {
                { box = { 2535, 9670, 2542, 9673, 0 } },
                { has = 1507 },
              },
            },
          },
        },
        {
          id = "goDownstairsInPlagueHouse",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2532, 3268, 2541, 3271, 0 } },
                    { box = { 2535, 3272, 2541, 3272, 0 } },
                  },
                },
                { has = 1507 },
              },
            },
          },
        },
        {
          id = "searchBarrel",
          when = {
            {
              any = {
                { box = { 2532, 3268, 2541, 3271, 0 } },
                { box = { 2535, 3272, 2541, 3272, 0 } },
              },
            },
          },
        },
        {
          id = "goUpstairsInPlagueHouse",
          when = {
            { box = { 2535, 9670, 2542, 9673, 0 } },
          },
        },
        {
          id = "tryToEnterPlagueHouseAgain",
          when = {
            {
              all = {
                { has = 1503 },
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToBravekAgain",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbThroughPipe",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "goDownHole", when = {} },
      },
      trackerValue = 27,
    },
    {
      rules = {
        {
          id = "goUpstairsInPlagueHouseToFinish",
          when = {
            { box = { 2535, 9670, 2542, 9673, 0 } },
          },
        },
        {
          id = "goDownManhole2",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2460, 3279, 2556, 3334, 0 } },
                    { box = { 2434, 3305, 2464, 3323, 0 } },
                    { box = { 2510, 3265, 2556, 3280, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "goDownManhole",
          when = {
            {
              any = {
                { box = { 2460, 3279, 2556, 3334, 0 } },
                { box = { 2434, 3305, 2464, 3323, 0 } },
                { box = { 2510, 3265, 2556, 3280, 0 } },
              },
            },
          },
        },
        {
          id = "climbMudPileToFinish",
          when = {
            { box = { 2506, 9737, 2532, 9781, 0 } },
          },
        },
        { id = "talkToEdmondToFinish", when = {} },
      },
      trackerValue = 28,
    },
  },
  spec = "1.0",
}
