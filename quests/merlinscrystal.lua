return {
  id = "merlins_crystal",
  title = "Merlins Crystal",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MERLINSCRYSTALVAR" },
  itemsRequired = {
    { id = -1, name = "Combat gear + food for Sir Mordred (level 39)", quantity = -1 },
    { id = 2309, name = "Bread" },
    { id = 590, name = "Tinderbox" },
    { id = 30, name = "Bucket of wax" },
    { id = 530, name = "Bat bones" },
  },
  recommended = {
    items = {
      { id = 14753, name = "Teleport to Varrock" },
      { id = 14763, name = "Teleport to Camelot" },
      { id = 14759, name = "Teleports to Falador", quantity = 2 },
    },
  },
  enemies = {
    { name = "Sir Mordred (level 39)" },
  },
  rewards = { questPoints = 0, experience = {}, other = { "6 Quest Points", "1 x Excalibur" } },
  sections = {
    {
      steps = { "topStep", "talkToGawain", "goUpstairsInCamelot", "talkToLancelot" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear + food for Sir Mordred (level 39)", quantity = -1 },
      },
      steps = { "hideInArheinCrate", "goToFirstFloor", "goToSecondFloor", "attackMordred", "talkToMorgan" },
      name = "Infiltrate the fortress",
    },
    { steps = { "climbDownFaye2", "getBatBones" }, name = "Get bat bones" },
    {
      steps = { "goToCatherbyAfterFortress", "optionalGetRepellent", "optionalGetBucket", "optionalUseRepellent", "talkToCandleMaker" },
      name = "Get a Black Candle",
    },
    {
      requirements = {
        { id = 2309, name = "Bread" },
      },
      steps = { "talkToLadyOfLake", "enterSarimShopAndTalk", "talkToBeggar" },
      name = "Get Excalibur",
    },
    { steps = { "goReadMagicWords" }, name = "Learn magic words" },
    {
      requirements = {
        { id = 38, name = "Black candle" },
        { id = 530, name = "Bat bones" },
        { id = 35, name = "Excalibur" },
        { id = 590, name = "Tinderbox" },
      },
      steps = { "returnToCamelot", "goStandInStar", "lightCandle", "dropBatBones", "sayWords" },
      name = "Perform the spell",
    },
    {
      steps = { "goUpLadder1Camelot", "goUpLadder2Camelot", "smashCrystal", "finishQuest" },
      name = "Free Merlin",
    },
  },
  shared = {
    cGetBatBones = {
      rules = {
        {
          id = "climbDownFaye2",
          when = {
            { box = { 2764, 3395, 2781, 3410, 2 } },
          },
        },
        {
          id = "climbDownFaye1",
          when = {
            { box = { 2764, 3395, 2781, 3410, 1 } },
          },
        },
        { id = "getBatBones", when = {} },
      },
    },
    getBlackCandle = {
      rules = {
        {
          id = "goToCatherbyAfterFortress",
          when = {
            {
              any = {
                { box = { 2764, 3395, 2781, 3410, 1 } },
                { box = { 2764, 3395, 2781, 3410, 0 } },
                { box = { 2764, 3395, 2781, 3410, 2 } },
              },
            },
          },
        },
        {
          id = "talkToCandleMaker",
          when = {
            { has = 30 },
          },
        },
        {
          id = "optionalUseRepellent",
          when = {
            {
              all = {
                { has = 28 },
                { has = 1925 },
              },
            },
          },
        },
        {
          id = "optionalGetBucket",
          when = {
            { has = 28 },
          },
        },
        { id = "optionalGetRepellent", when = {} },
      },
    },
    getExcalibur = {
      rules = {
        {
          id = "talkToBeggar",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterSarimShopAndTalk",
          when = {
            {
              all = {
                { dialog = { "", "Ok. That seems easy enough.", "" } },
              },
              once = true,
            },
          },
        },
        { id = "talkToLadyOfLake", when = {} },
      },
    },
    performSpell = {
      rules = {
        {
          id = "sayWords",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropBatBones",
          when = {
            {
              all = {
                { box = { 2780, 3515, 2780, 3515, 0 } },
                { has = 32 },
              },
            },
          },
        },
        {
          id = "lightCandle",
          when = {
            { box = { 2780, 3515, 2780, 3515, 0 } },
          },
        },
        {
          id = "goStandInStar",
          when = {
            {
              any = {
                { box = { 2744, 3483, 2774, 3517, 0 } },
                { box = { 2775, 3511, 2783, 3517, 0 } },
                { box = { 2774, 3505, 2776, 3511, 0 } },
              },
            },
          },
        },
        { id = "returnToCamelot", when = {} },
      },
    },
  },
  stepDefs = {
    attackMordred = {
      id = "attackMordred",
      dialog = { "Tell me how to untrap Merlin and I might.", "Ok I will do all that." },
      highlights = {
        { coords = { 2770, 3403, 2 }, kind = "npc", name = "SIR_MORDRED" },
      },
      text = "Attack Sir Mordred down to 0hp to cause Morgan Le Faye to spawn.",
    },
    climbDownFaye1 = {
      id = "climbDownFaye1",
      highlights = {
        { coords = { 2769, 3405, 1 }, kind = "object", name = "STAIRSTOP" },
      },
      text = "Climb down from Keep Le Faye and step through the front door, then kill a Giant bat for some bat bones.",
    },
    climbDownFaye2 = {
      id = "climbDownFaye2",
      highlights = {
        { coords = { 2769, 3399, 2 }, kind = "object", name = "STAIRSTOP" },
      },
      substeps = {
        { id = "climbDownFaye1" },
      },
      text = "Climb down from Keep Le Faye and step through the front door, then kill a Giant bat for some bat bones.",
    },
    dropBatBones = {
      id = "dropBatBones",
      dialog = { "Snarthon Candtrick Termanto" },
      requires = {
        { id = 530, name = "Bat bones" },
        { id = 35, name = "Excalibur" },
        { id = 32, name = "Lit black candle" },
      },
      text = "Right-click drop the bat bones in the star.",
    },
    enterSarimShopAndTalk = {
      id = "enterSarimShopAndTalk",
      dialog = { "Yes certainly.", "Yes, here you go." },
      highlights = {
        { coords = { 3016, 3246, 0 }, kind = "object", name = "JEWELLERSDOOR" },
      },
      requires = {
        { id = 2309, name = "Bread" },
      },
      text = "Attempt to enter the jewelery store in Port Sarim.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2763, 3513, 0 }, kind = "npc", name = "KING_ARTHUR" },
      },
      substeps = {
        { id = "goDownLadder1Camelot" },
        { id = "goDownLadder2Camelot" },
      },
      text = "Tell King Arthur you've freed Merlin.",
    },
    getBatBones = {
      id = "getBatBones",
      highlights = {
        { coords = { 2768, 3404, 0 }, kind = "npc", name = "BAT" },
      },
      requires = {
        { id = 530, name = "Bat bones" },
      },
      text = "Kill a Giant bat outside Keep Le Faye for some bat bones.",
    },
    goBackDownStairsCamelot = {
      id = "goBackDownStairsCamelot",
      highlights = {
        { coords = { 2751, 3512, 1 }, kind = "object", name = "KR_CAM_WOODENSTAIRSTOP" },
      },
      text = "Hide in Arhein's crate behind the Candle Maker's shop in Catherby.",
    },
    goDownLadder1Camelot = {
      id = "goDownLadder1Camelot",
      highlights = {
        { coords = { 2769, 3493, 1 }, kind = "object", name = "KR_CAM_LADDERTOP" },
      },
      text = "Tell King Arthur you've freed Merlin.",
    },
    goDownLadder2Camelot = {
      id = "goDownLadder2Camelot",
      highlights = {
        { coords = { 2767, 3491, 2 }, kind = "object", name = "KR_CAM_LADDERTOP" },
      },
      text = "Tell King Arthur you've freed Merlin.",
    },
    goReadMagicWords = {
      id = "goReadMagicWords",
      highlights = {
        { coords = { 3260, 3381, 0 }, kind = "object", name = "THRANTAXALTAR" },
      },
      text = "Check the altar in the Zamorak Temple in south east Varrock. If you've already learnt the spell, just mark this step complete in the Quest Helper sidebar.",
    },
    goStandInStar = {
      id = "goStandInStar",
      dialog = { "Snarthon Candtrick Termanto" },
      highlights = {
        { coords = { 2780, 3515, 0 }, kind = "tile" },
      },
      requires = {
        { id = 35, name = "Excalibur" },
        { id = 38, name = "Black candle" },
        { id = 530, name = "Bat bones" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Go stand in the star symbol north east of Camelot Castle.",
    },
    goToCatherbyAfterFortress = { id = "goToCatherbyAfterFortress", text = "Return to Catherby." },
    goToFirstFloor = {
      id = "goToFirstFloor",
      highlights = {
        { coords = { 2770, 3405, 0 }, kind = "object", name = "STAIRS" },
      },
      text = "Go up the stairs in the fortress.",
    },
    goToSecondFloor = {
      id = "goToSecondFloor",
      highlights = {
        { coords = { 2770, 3399, 1 }, kind = "object", name = "STAIRS" },
      },
      text = "Go up another floor.",
    },
    goUpLadder1Camelot = {
      id = "goUpLadder1Camelot",
      highlights = {
        { coords = { 2769, 3493, 0 }, kind = "object", name = "KR_CAM_LADDER" },
      },
      requires = {
        { id = 35, name = "Excalibur" },
      },
      text = "Go up the ladder in the south east of Camelot castle.",
    },
    goUpLadder2Camelot = {
      id = "goUpLadder2Camelot",
      highlights = {
        { coords = { 2767, 3491, 1 }, kind = "object", name = "KR_CAM_LADDER" },
      },
      requires = {
        { id = 35, name = "Excalibur" },
      },
      text = "Go up the next ladder.",
    },
    goUpstairsInCamelot = {
      id = "goUpstairsInCamelot",
      highlights = {
        { coords = { 2751, 3511, 0 }, kind = "object", name = "KR_CAM_WOODENSTAIRS" },
      },
      text = "Go upstairs to talk to Lancelot.",
    },
    hideInArheinCrate = {
      id = "hideInArheinCrate",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2794, 3428, 0 }, kind = "object", name = "MERLINCRATE_EMPTY" },
      },
      substeps = {
        { id = "goBackDownStairsCamelot" },
      },
      text = "Hide in Arhein's crate behind the Candle Maker's shop in Catherby.",
    },
    lightCandle = {
      id = "lightCandle",
      requires = {
        { id = 38, name = "Black candle" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Light the Black candle with your tinderbox.",
    },
    optionalGetBucket = {
      id = "optionalGetBucket",
      highlights = {
        { coords = { 2762, 3443, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Go grab the bucket in the bee field west of Catherby.",
    },
    optionalGetRepellent = {
      id = "optionalGetRepellent",
      highlights = {
        { coords = { 2794, 3428, 0 }, kind = "tile" },
      },
      requires = {
        { id = 28, name = "Insect repellent" },
      },
      text = "If you still need wax, speak to the beekeeper at the beehives north-west of Catherby for insect repellent. Otherwise, get your wax out.",
    },
    optionalUseRepellent = {
      id = "optionalUseRepellent",
      highlights = {
        { coords = { 2762, 3443, 0 }, kind = "object", name = "MERLIN_BEEHIVE" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
        { id = 28, name = "Insect repellent" },
      },
      text = "Use the insect repellent on a bee hive, then try to take some wax.",
    },
    returnToCamelot = {
      id = "returnToCamelot",
      highlights = {
        { coords = { 2758, 3482, 0 }, kind = "object", name = "KR_CAMELOT_METALGATECLOSEDR" },
      },
      requires = {
        { id = 35, name = "Excalibur" },
        { id = 38, name = "Black candle" },
        { id = 530, name = "Bat bones" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Enter the gates towards Camelot Castle.",
    },
    sayWords = {
      id = "sayWords",
      dialog = { "Snarthon Candtrick Termanto" },
      requires = {
        { id = 35, name = "Excalibur" },
      },
      text = "Say the spell 'Snarthon Candtrick Termanto'. Be careful not to click the wrong option or you'll have to get another Black Candle.",
    },
    smashCrystal = {
      id = "smashCrystal",
      highlights = {
        { coords = { 2768, 3494, 2 }, kind = "object", name = "MERLINS_CRYSTAL" },
      },
      requires = {
        { id = 35, name = "Excalibur" },
      },
      text = "Smash the Giant Crystal with Excalibur equipped.",
    },
    talkToBeggar = {
      id = "talkToBeggar",
      dialog = { "Yes certainly.", "Yes, here you go." },
      highlights = {
        { coords = { 3016, 3247, 0 }, kind = "npc", name = "LAKE_BEGGAR" },
      },
      requires = {
        { id = 2309, name = "Bread" },
      },
      text = "Talk to the beggar who appears and give him some bread.",
    },
    talkToCandleMaker = {
      id = "talkToCandleMaker",
      dialog = { "Have you got any black candles?" },
      highlights = {
        { coords = { 2794, 3428, 0 }, kind = "npc", name = "CANDLE_MAKER" },
      },
      requires = {
        { id = 30, name = "Bucket of wax" },
      },
      text = "Talk to the Candle Maker in Catherby twice until he gives you a black candle.",
    },
    talkToGawain = {
      id = "talkToGawain",
      dialog = { "Do you know how Merlin got trapped?" },
      highlights = {
        { coords = { 2758, 3504, 0 }, kind = "npc", name = "SIR_GAWAIN" },
      },
      text = "Talk to Sir Gawain about how Merlin got trapped.",
    },
    talkToLadyOfLake = {
      id = "talkToLadyOfLake",
      dialog = { "I seek the sword Excalibur." },
      highlights = {
        { coords = { 2924, 3404, 0 }, kind = "npc", name = "LADYOFTHELAKE" },
      },
      text = "Talk to the Lady of the Lake in Taverley.",
    },
    talkToLancelot = {
      id = "talkToLancelot",
      dialog = { "Any ideas on how to get into Morgan Le Faye's stronghold?", "Thank you for the information." },
      highlights = {
        { coords = { 2760, 3511, 1 }, kind = "npc", name = "SIR_LANCELOT" },
      },
      text = "Talk to Sir Lancelot about getting into Morgan Le Faye's stronghold.",
    },
    talkToMorgan = {
      id = "talkToMorgan",
      dialog = { "Tell me how to untrap Merlin and I might.", "Ok I will do all that." },
      text = "Go through Morgan le Faye's dialog. IF YOU EXIT FROM THIS DIALOG YOU WILL HAVE TO FIGHT MORDRED AGAIN.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes.", "I want to become a Knight of the Round Table!" },
      highlights = {
        { coords = { 2763, 3513, 0 }, kind = "npc", name = "KING_ARTHUR" },
      },
      text = "Talk to King Arthur in Camelot Castle to start.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToGawain", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToLancelot",
          when = {
            { box = { 2744, 3483, 2769, 3517, 1 } },
          },
        },
        { id = "goUpstairsInCamelot", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToMorgan",
          when = {
            {
              all = {
                { box = { 2764, 3395, 2781, 3410, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "attackMordred",
          when = {
            { box = { 2764, 3395, 2781, 3410, 2 } },
          },
        },
        {
          id = "goToSecondFloor",
          when = {
            { box = { 2764, 3395, 2781, 3410, 1 } },
          },
        },
        {
          id = "goToFirstFloor",
          when = {
            { box = { 2764, 3395, 2781, 3410, 0 } },
          },
        },
        {
          id = "goBackDownStairsCamelot",
          when = {
            { box = { 2744, 3483, 2769, 3517, 1 } },
          },
        },
        { id = "hideInArheinCrate", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "cGetBatBones",
          when = {
            {
              ["not"] = { has = 530 },
            },
          },
        },
        {
          ["goto"] = "performSpell",
          when = {
            {
              all = {
                { has = { 38, 32 } },
                { has = 35 },
                {
                  all = {
                    { widget = { "you find a small inscription" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "goReadMagicWords",
          when = {
            {
              all = {
                { has = { 38, 32 } },
                { has = 35 },
              },
            },
          },
        },
        {
          ["goto"] = "getExcalibur",
          when = {
            { has = { 38, 32 } },
          },
        },
        { ["goto"] = "getBlackCandle", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "smashCrystal",
          when = {
            { box = { 2765, 3490, 2770, 3494, 2 } },
          },
        },
        {
          id = "goUpLadder2Camelot",
          when = {
            { box = { 2765, 3490, 2770, 3495, 1 } },
          },
        },
        { id = "goUpLadder1Camelot", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "goDownLadder1Camelot",
          when = {
            { box = { 2765, 3490, 2770, 3495, 1 } },
          },
        },
        {
          id = "goDownLadder2Camelot",
          when = {
            { box = { 2765, 3490, 2770, 3494, 2 } },
          },
        },
        { id = "finishQuest", when = {} },
      },
      trackerValue = 6,
    },
  },
  spec = "1.0",
}
