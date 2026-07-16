return {
  id = "rat_catchers",
  title = "Rat Catchers",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MAIN_RATCATCH_VAR" },
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Icthlarins Little Helper" },
    },
  },
  itemsRequired = {
    { name = "(FollowerItemRequirement — unsupported)" },
    { id = 1985, name = "Cheese", quantity = 4 },
    { name = "Marrentill" },
    { id = 235, name = "Unicorn horn dust" },
    { id = 1927, name = "Bucket of milk" },
    { id = 4677, name = "Catspeak amulet" },
    { id = 229, name = "Empty vial" },
    { id = 263, name = "Clean kwuarm" },
    { id = 223, name = "Red spiders' eggs" },
    { id = 6771, name = "Pot of weeds" },
    { id = 590, name = "Tinderbox" },
    { id = 995, name = "Coins", quantity = 101 },
    { id = 4605, name = "Snake charm" },
    { id = 272, name = "Fish or more, raw or cooked", quantity = 8 },
  },
  recommended = {
    items = {
      { id = 24, name = "Rat poison" },
      { id = 14753, name = "Varrock teleport" },
      { name = "Port Sarim teleport" },
      { id = 19475, name = "Pollnivneach teleport" },
      { id = 14768, name = "Ardougne teleport" },
      { id = -1, name = "Mine cart access to Keldagrim from the GE", quantity = -1 },
      { id = 995, name = "Coins for magic carpet travel", quantity = 1000 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "4500 Thieving XP",
      "1 x A Rat Pole",
      "Access to the Rat Pits",
      "Ability to train Overgrown Cats into Wiley and Lazy Cats",
    },
  },
  sections = {
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
      },
      steps = { "talkToGertrude", "enterSewer", "talkToPhingspet", "catch8Rats", "talkToPhingspetAgain" },
      name = "Starting off",
    },
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
      },
      steps = {
        "talkToJimmy",
        "readDirections",
        "climbTrellis",
        "catchRat1",
        "catchRat2And3",
        "climbDownLadderInMansion",
        "catchRemainingRats",
        "talkToJimmyAgain",
      },
      name = "Helping Jimmy",
    },
    {
      requirements = {
        { id = 1927, name = "Bucket of milk" },
        { name = "Marrentill" },
        { id = 235, name = "Unicorn horn dust" },
        { name = "(FollowerItemRequirement — unsupported)" },
        { id = 272, name = "Fish or more, raw or cooked", quantity = 8 },
        { id = 229, name = "Empty vial" },
        { id = 263, name = "Clean kwuarm" },
        { id = 223, name = "Red spiders' eggs" },
        { id = 24, name = "Rat poison" },
      },
      steps = {
        "talkToJack",
        "useRatPoisonOnCheese",
        "climbJackLadder",
        "useCheeseOnHole1",
        "talkToJackAfterCheese",
        "talkToApoth",
        "talkToJackAfterApoth",
        "climbJackLadderAgain",
        "useCatOnHole",
        "feedCatAsItFights",
        "talkToJackAfterFight",
      },
      name = "Helping Jack",
    },
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
        { id = 4677, name = "Catspeak amulet" },
        { id = 6771, name = "Pot of weeds" },
        { id = 590, name = "Tinderbox" },
      },
      steps = { "travelToKeldagrim", "talkToSmokinJoe", "usePotOnHole", "usePotOnHoleAgain", "talkToJoeAgain" },
      name = "Helping Joe",
    },
    {
      requirements = {
        { id = 4605, name = "Snake charm" },
        { id = 995, name = "Coins", quantity = 101 },
      },
      steps = {
        "enterSarimRatPits",
        "talkToFelkrash",
        "leaveSarimRatPits",
        "talkToTheFaceAgain",
        "useCoinOnPot",
        "returnToSarim",
        "clickSnakeCharm",
        "talkToFelkrashForEnd",
      },
      name = "Helping Felkrash",
    },
  },
  stepDefs = {
    catch8Rats = {
      id = "catch8Rats",
      highlights = {
        { coords = { 3243, 9867, 0 }, kind = "npc", name = "PITRAT_SARIM_DEF" },
      },
      text = "Have your cat catch 8 rats.",
    },
    catchRat1 = {
      id = "catchRat1",
      highlights = {
        { coords = { 2835, 5098, 1 }, kind = "npc", name = "VC_PARTY_RAT" },
        { coords = { 2841, 5104, 1 }, kind = "tile" },
      },
      text = "Catch the rat in the north west room with your cat.",
    },
    catchRat2And3 = {
      id = "catchRat2And3",
      highlights = {
        { coords = { 2859, 5091, 1 }, kind = "npc", name = "VC_PARTY_RAT" },
        { coords = { 2857, 5098, 1 }, kind = "tile" },
      },
      text = "Hide in the north east room until it's safe to go to the south east room, then catch the rats there.",
    },
    catchRemainingRats = {
      id = "catchRemainingRats",
      highlights = {
        { coords = { 2860, 5093, 0 }, kind = "npc", name = "VC_PARTY_RAT" },
      },
      text = "Catch the 3 rats down here.",
    },
    clickSnakeCharm = {
      id = "clickSnakeCharm",
      requires = {
        { id = 4605, name = "Snake charm" },
      },
      text = "Click your snake charm and play it.",
    },
    climbDownLadderInMansion = {
      id = "climbDownLadderInMansion",
      highlights = {
        { coords = { 2862, 5092, 1 }, kind = "object", name = "LADDERTOP" },
      },
      text = "Climb down the ladder.",
    },
    climbJackLadder = {
      id = "climbJackLadder",
      highlights = {
        { coords = { 3268, 3379, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
      },
      requires = {
        { id = 1985, name = "Cheese", quantity = 4 },
        { id = 24, name = "Rat poison" },
      },
      text = "Climb up the ladder south of Jack.",
    },
    climbJackLadderAgain = {
      id = "climbJackLadderAgain",
      highlights = {
        { coords = { 3268, 3379, 0 }, kind = "object", name = "FAI_VARROCK_LADDER" },
      },
      requires = {
        { id = 272, name = "Fish or more, raw or cooked", quantity = 8 },
      },
      text = "Climb up the ladder south of Jack.",
    },
    climbTrellis = {
      id = "climbTrellis",
      highlights = {
        { coords = { 2844, 5105, 0 }, kind = "object", name = "VC_TRELLIS_BASE" },
      },
      substeps = {
        { id = "climbTrellisNoPath" },
      },
      text = "Climb the trellis around the back of the mansion, avoiding the guards. You may need to deviate from the marked path depending on what the guards are doing.",
    },
    climbTrellisNoPath = {
      id = "climbTrellisNoPath",
      highlights = {
        { coords = { 2844, 5105, 0 }, kind = "object", name = "VC_TRELLIS_BASE" },
      },
      text = "Climb the trellis.",
    },
    enterPitsForEnd = {
      id = "enterPitsForEnd",
      highlights = {
        { coords = { 3018, 3232, 0 }, kind = "object", name = "VC_MANHOLE_OPEN" },
      },
      text = "Return to Felkrash to finish.",
    },
    enterSarimRatPits = {
      id = "enterSarimRatPits",
      highlights = {
        { coords = { 3018, 3232, 0 }, kind = "object", name = "VC_MANHOLE_OPEN" },
      },
      text = "Go down the manhole near The Face.",
    },
    enterSewer = {
      id = "enterSewer",
      highlights = {
        { coords = { 3237, 3458, 0 }, kind = "object", name = "MANHOLEOPEN" },
        { kind = "object", name = "MANHOLECLOSED" },
      },
      text = "Go down into Varrock Sewer via the Manhole south east of Varrock Castle.",
    },
    feedCatAsItFights = {
      id = "feedCatAsItFights",
      highlights = {
        { coords = { 3270, 3379, 1 }, kind = "object", name = "VC_BLANK_WALLDECOR" },
      },
      requires = {
        { id = 272, name = "Fish or more, raw or cooked", quantity = 8 },
      },
      text = "Use fish on the wall whenever your cat's health gets low.",
    },
    goDownToJack = {
      id = "goDownToJack",
      highlights = {
        { coords = { 3268, 3379, 1 }, kind = "object", name = "FAI_VARROCK_LADDERTOP" },
      },
      text = "Return to Jack.",
    },
    goDownToJackAfterFight = {
      id = "goDownToJackAfterFight",
      highlights = {
        { coords = { 3268, 3379, 1 }, kind = "object", name = "FAI_VARROCK_LADDERTOP" },
      },
      text = "Return to Jack.",
    },
    leaveSarimRatPits = {
      id = "leaveSarimRatPits",
      highlights = {
        { coords = { 2962, 9651, 0 }, kind = "object", name = "VC_LADDER" },
      },
      text = "Leave the rat pits.",
    },
    readDirections = {
      id = "readDirections",
      dialog = { "Follow the directions to the house." },
      requires = {
        { id = 6770, name = "Directions" },
      },
      text = "Read the directions.",
    },
    returnToSarim = {
      id = "returnToSarim",
      highlights = {
        { coords = { 3019, 3232, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4605, name = "Snake charm" },
        { id = 6769, name = "Music scroll" },
      },
      text = "Return to just outside the Port Sarim Rat Pits.",
    },
    talkToApoth = {
      id = "talkToApoth",
      dialog = { "Talk about something else.", "Talk about the Ratcatchers Quest." },
      highlights = {
        { coords = { 3196, 3404, 0 }, kind = "npc", name = "APOTHECARY" },
      },
      requires = {
        { id = 1927, name = "Bucket of milk" },
        { id = 235, name = "Unicorn horn dust" },
        { name = "Marrentill" },
      },
      text = "Talk to the Apothecary in west Varrock.",
    },
    talkToFelkrash = {
      id = "talkToFelkrash",
      highlights = {
        { coords = { 2978, 9640, 0 }, kind = "npc", name = "VC_FELKRASH_THE_BARD" },
      },
      text = "Talk to Felkrash in the Port Sarim Rat Pits.",
    },
    talkToFelkrashForEnd = {
      id = "talkToFelkrashForEnd",
      highlights = {
        { coords = { 2978, 9640, 0 }, kind = "npc", name = "VC_FELKRASH_THE_BARD" },
      },
      substeps = {
        { id = "enterPitsForEnd" },
      },
      text = "Return to Felkrash to finish.",
    },
    talkToGertrude = {
      id = "talkToGertrude",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3151, 3413, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4677, name = "Catspeak amulet" },
      },
      text = "Talk to Gertrude west of Varrock.",
    },
    talkToJack = {
      id = "talkToJack",
      highlights = {
        { coords = { 3268, 3401, 0 }, kind = "npc", name = "VC_HOOKNOSED_JACK" },
      },
      requires = {
        { id = 263, name = "Clean kwuarm" },
        { id = 229, name = "Empty vial" },
        { id = 223, name = "Red spiders' eggs" },
      },
      text = "Talk to Hooknosed Jack in south east Varrock. You can give Jack your vial, kwuarm, and red spiders' eggs for the rat poison",
    },
    talkToJackAfterApoth = {
      id = "talkToJackAfterApoth",
      highlights = {
        { coords = { 3268, 3401, 0 }, kind = "npc", name = "VC_HOOKNOSED_JACK" },
      },
      requires = {
        { id = 6766, name = "Cat antipoison" },
      },
      substeps = {
        { id = "talkToJackAfterCure" },
      },
      text = "Talk to Jack again.",
    },
    talkToJackAfterCheese = {
      id = "talkToJackAfterCheese",
      highlights = {
        { coords = { 3268, 3401, 0 }, kind = "npc", name = "VC_HOOKNOSED_JACK" },
      },
      substeps = {
        { id = "goDownToJack" },
      },
      text = "Return to Jack.",
    },
    talkToJackAfterCure = {
      id = "talkToJackAfterCure",
      highlights = {
        { coords = { 3268, 3401, 0 }, kind = "npc", name = "VC_HOOKNOSED_JACK" },
      },
      requires = {
        { id = 6766, name = "Cat antipoison" },
      },
      text = "Talk to Jack again.",
    },
    talkToJackAfterFight = {
      id = "talkToJackAfterFight",
      highlights = {
        { coords = { 3268, 3401, 0 }, kind = "npc", name = "VC_HOOKNOSED_JACK" },
      },
      substeps = {
        { id = "goDownToJackAfterFight" },
      },
      text = "Return to Jack.",
    },
    talkToJimmy = {
      id = "talkToJimmy",
      highlights = {
        { coords = { 2563, 3320, 0 }, kind = "npc", name = "VC_JIMMY_DAZZLER" },
      },
      text = "Talk to Jimmy Dazzler north of Ardougne Castle.",
    },
    talkToJimmyAgain = {
      id = "talkToJimmyAgain",
      highlights = {
        { coords = { 2563, 3320, 0 }, kind = "npc", name = "VC_JIMMY_DAZZLER" },
      },
      text = "Talk to Jimmy Dazzler again.",
    },
    talkToJoeAgain = {
      id = "talkToJoeAgain",
      highlights = {
        { coords = { 2929, 10213, 0 }, kind = "npc", name = "VC_SMOKIN_JOE" },
      },
      text = "Talk to Smokin' Joe again.",
    },
    talkToPhingspet = {
      id = "talkToPhingspet",
      highlights = {
        { coords = { 3243, 9867, 0 }, kind = "npc", name = "VC_PHINGSPET" },
      },
      text = "Talk to Phingspet in Varrock Sewer.",
    },
    talkToPhingspetAgain = {
      id = "talkToPhingspetAgain",
      highlights = {
        { coords = { 3243, 9867, 0 }, kind = "npc", name = "VC_PHINGSPET" },
      },
      text = "Talk to Phingspet in Varrock Sewer again.",
    },
    talkToSmokinJoe = {
      id = "talkToSmokinJoe",
      highlights = {
        { coords = { 2929, 10213, 0 }, kind = "npc", name = "VC_SMOKIN_JOE" },
      },
      requires = {
        { id = 6771, name = "Pot of weeds" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Talk to Smokin' Joe in the north east of Keldagrim.",
    },
    talkToTheFaceAgain = {
      id = "talkToTheFaceAgain",
      dialog = { 3, "I just don't think Felkrash was that impressive." },
      highlights = {
        { coords = { 3019, 3232, 0 }, kind = "npc", name = "VC_FACE" },
      },
      requires = {
        { id = 4677, name = "Catspeak amulet" },
      },
      text = "Talk to The Face in Port Sarim again.",
    },
    travelToKeldagrim = {
      id = "travelToKeldagrim",
      highlights = {
        { coords = { 3140, 3504, 0 }, kind = "object", name = "GE_KELDAGRIM_TRAPDOOR" },
      },
      requires = {
        { id = 6771, name = "Pot of weeds" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Travel to Keldagrim.",
    },
    useCatOnHole = {
      id = "useCatOnHole",
      dialog = { "Yes", "Be careful in there, cat!" },
      highlights = {
        { coords = { 3270, 3379, 1 }, kind = "object", name = "VC_BLANK_WALLDECOR" },
      },
      requires = {
        { id = 272, name = "Fish or more, raw or cooked", quantity = 8 },
      },
      text = "Use your cat on the hole in the wall. You'll need to feed it by using fish ON THE WALL whenever its health gets low.",
    },
    useCheeseOnHole1 = {
      id = "useCheeseOnHole1",
      highlights = {
        { coords = { 3265, 3378, 1 }, kind = "object", name = "RATCATCHERS_RATHOLE1" },
      },
      requires = {
        { id = 6768, name = "Poisoned cheese" },
      },
      substeps = {
        { id = "useCheeseOnHole2" },
        { id = "useCheeseOnHole3" },
        { id = "useCheeseOnHole4" },
      },
      text = "Use a poisoned cheese on the rat holes.",
    },
    useCheeseOnHole2 = {
      id = "useCheeseOnHole2",
      highlights = {
        { coords = { 3273, 3377, 1 }, kind = "object", name = "RATCATCHERS_RATHOLE2" },
      },
      requires = {
        { id = 6768, name = "Poisoned cheese" },
      },
      text = "Use a poisoned cheese on the rat holes.",
    },
    useCheeseOnHole3 = {
      id = "useCheeseOnHole3",
      highlights = {
        { coords = { 3273, 3381, 1 }, kind = "object", name = "RATCATCHERS_RATHOLE3" },
      },
      requires = {
        { id = 6768, name = "Poisoned cheese" },
      },
      text = "Use a poisoned cheese on the rat holes.",
    },
    useCheeseOnHole4 = {
      id = "useCheeseOnHole4",
      highlights = {
        { coords = { 3271, 3384, 1 }, kind = "object", name = "RATCATCHERS_RATHOLE4" },
      },
      requires = {
        { id = 6768, name = "Poisoned cheese" },
      },
      text = "Use a poisoned cheese on the rat holes.",
    },
    useCoinOnPot = {
      id = "useCoinOnPot",
      dialog = {
        "I want to talk to you about animal charming.",
        "What if I offered you some money?",
        "Forget about it. I don't care that much.",
        "Walk away slowly",
        "Stop",
      },
      highlights = {
        { coords = { 3355, 2953, 0 }, kind = "object", name = "FEUD_MONEY_BOWL" },
        { id = 995, kind = "item" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 101 },
      },
      text = "Use a coin on the pot next to the Snake Charmer in Pollnivneach.",
    },
    usePotOnHole = {
      id = "usePotOnHole",
      highlights = {
        { coords = { 2933, 10212, 0 }, kind = "object", name = "RATCATCHERS_RATHOLE5" },
        { id = 6772, kind = "item" },
      },
      requires = {
        { id = 6772, name = "Smouldering pot" },
        { id = 4677, name = "Catspeak amulet" },
      },
      text = "Use the smouldering pot on the hole east of Joe with your cat following you and your catspeak amulet equipped.",
    },
    usePotOnHoleAgain = {
      id = "usePotOnHoleAgain",
      highlights = {
        { coords = { 2933, 10212, 0 }, kind = "object", name = "RATCATCHERS_RATHOLE5" },
        { id = 6772, kind = "item" },
      },
      requires = {
        { id = 6772, name = "Smouldering pot" },
        { id = 4677, name = "Catspeak amulet" },
      },
      text = "Use the smouldering pot on the rat hole again.",
    },
    useRatPoisonOnCheese = {
      id = "useRatPoisonOnCheese",
      requires = {
        { id = 24, name = "Rat poison" },
        { id = 1985, name = "Cheese" },
      },
      text = "Add rat poison to your cheese.",
    },
  },
  steps = {
    { id = "talkToGertrude", trackerValue = 0 },
    {
      rules = {
        {
          id = "talkToPhingspet",
          when = {
            { box = { 3151, 9855, 3290, 9919, 0 } },
          },
        },
        { id = "enterSewer", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "catch8Rats",
          when = {
            { box = { 3151, 9855, 3290, 9919, 0 } },
          },
        },
        { id = "enterSewer", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToPhingspetAgain",
          when = {
            { box = { 3151, 9855, 3290, 9919, 0 } },
          },
        },
        { id = "enterSewer", when = {} },
      },
      trackerValue = 15,
    },
    { id = "talkToJimmy", trackerValue = 20 },
    {
      rules = {
        {
          id = "climbTrellis",
          when = {
            { box = { 2821, 5061, 2874, 5120, 0 } },
          },
        },
        { id = "readDirections", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "catchRemainingRats",
          when = {
            {
              all = {
                { box = { 2831, 5085, 2864, 5101, 0 } },
                { eq = 1, varbit = "VC_RATON_OFF1" },
                { eq = 1, varbit = "VC_RATON_OFF2" },
              },
            },
          },
        },
        {
          id = "climbDownLadderInMansion",
          when = {
            {
              all = {
                { box = { 2829, 5083, 2869, 5108, 1 } },
                { eq = 1, varbit = "VC_RATON_OFF1" },
                { eq = 1, varbit = "VC_RATON_OFF2" },
              },
            },
          },
        },
        {
          id = "catchRat2And3",
          when = {
            {
              all = {
                { box = { 2829, 5083, 2869, 5108, 1 } },
                { eq = 1, varbit = "VC_RATON_OFF1" },
              },
            },
          },
        },
        {
          id = "catchRat1",
          when = {
            { box = { 2829, 5083, 2869, 5108, 1 } },
          },
        },
        {
          id = "climbTrellisNoPath",
          when = {
            { box = { 2821, 5061, 2874, 5120, 0 } },
          },
        },
        { id = "readDirections", when = {} },
      },
      trackerValue = 30,
    },
    { id = "talkToJimmyAgain", trackerValue = 35 },
    { id = "talkToJack", trackerValue = 40 },
    { id = "talkToJack", trackerValue = 45 },
    {
      rules = {
        {
          id = "useCheeseOnHole4",
          when = {
            {
              all = {
                { box = { 3263, 3375, 3274, 3386, 1 } },
                { has = 6768 },
                { eq = 1, varbit = "RATCATCH_RATHOLE_1" },
                { eq = 1, varbit = "RATCATCH_RATHOLE_2" },
                { eq = 1, varbit = "RATCATCH_RATHOLE_3" },
              },
            },
          },
        },
        {
          id = "useCheeseOnHole3",
          when = {
            {
              all = {
                { box = { 3263, 3375, 3274, 3386, 1 } },
                { has = 6768 },
                { eq = 1, varbit = "RATCATCH_RATHOLE_1" },
                { eq = 1, varbit = "RATCATCH_RATHOLE_2" },
              },
            },
          },
        },
        {
          id = "useCheeseOnHole2",
          when = {
            {
              all = {
                { box = { 3263, 3375, 3274, 3386, 1 } },
                { has = 6768 },
                { eq = 1, varbit = "RATCATCH_RATHOLE_1" },
              },
            },
          },
        },
        {
          id = "useCheeseOnHole1",
          when = {
            {
              all = {
                { box = { 3263, 3375, 3274, 3386, 1 } },
                { has = 6768 },
              },
            },
          },
        },
        {
          id = "useRatPoisonOnCheese",
          when = {
            {
              all = {
                { box = { 3263, 3375, 3274, 3386, 1 } },
              },
            },
          },
        },
        { id = "climbJackLadder", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "goDownToJack",
          when = {
            { box = { 3263, 3375, 3274, 3386, 1 } },
          },
        },
        { id = "talkToJackAfterCheese", when = {} },
      },
      trackerValue = 55,
    },
    {
      rules = {
        {
          id = "goDownToJack",
          when = {
            { box = { 3263, 3375, 3274, 3386, 1 } },
          },
        },
        { id = "talkToJackAfterCheese", when = {} },
      },
      trackerValue = 57,
    },
    { id = "talkToApoth", trackerValue = 60 },
    { id = "talkToApoth", trackerValue = 65 },
    { id = "talkToJackAfterApoth", trackerValue = 70 },
    { id = "talkToJackAfterCure", trackerValue = 75 },
    {
      rules = {
        {
          id = "useCatOnHole",
          when = {
            { box = { 3263, 3375, 3274, 3386, 1 } },
          },
        },
        { id = "climbJackLadderAgain", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "goDownToJackAfterFight",
          when = {
            { box = { 3263, 3375, 3274, 3386, 1 } },
          },
        },
        { id = "talkToJackAfterFight", when = {} },
      },
      trackerValue = 85,
    },
    {
      rules = {
        {
          id = "talkToSmokinJoe",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "usePotOnHoleAgain",
          when = {
            {
              all = {
                { box = { 2816, 10112, 2950, 10239, 0 } },
                { has = 6772 },
                { eq = 1, varbit = "RATCATCH_CATKNOWSDRILL" },
              },
            },
          },
        },
        {
          id = "usePotOnHole",
          when = {
            {
              all = {
                { box = { 2816, 10112, 2950, 10239, 0 } },
                { has = 6772 },
              },
            },
          },
        },
        {
          requires = {
            { id = 6771, name = "Pot of weeds" },
            { id = 590, name = "Tinderbox" },
          },
          text = "Use a tinderbox on the pot of weeds.",
          when = {
            {
              all = {
                { box = { 2816, 10112, 2950, 10239, 0 } },
              },
            },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      trackerValue = 95,
    },
    {
      rules = {
        {
          id = "talkToJoeAgain",
          when = {
            { box = { 2816, 10112, 2950, 10239, 0 } },
          },
        },
        { id = "travelToKeldagrim", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "talkToFelkrash",
          when = {
            { box = { 2945, 9622, 3005, 9680, 0 } },
          },
        },
        { id = "enterSarimRatPits", when = {} },
      },
      trackerValue = 105,
    },
    {
      rules = {
        {
          id = "leaveSarimRatPits",
          when = {
            { box = { 2945, 9622, 3005, 9680, 0 } },
          },
        },
        { id = "talkToTheFaceAgain", when = {} },
      },
      trackerValue = 110,
    },
    { id = "useCoinOnPot", trackerValue = 115 },
    {
      rules = {
        {
          substeps = {
            { text = "Go to the next page." },
            { text = "Go to the previous page." },
            { text = "Click the raise octave button." },
            { text = "Click play." },
          },
          text = "Click the marked note on each page to play the tune Felkrash taught you, then click play.",
          when = {
            {
              all = {
                { box = { 3019, 3232, 3019, 3232, 0 } },
                { widget = { "play" } },
              },
            },
          },
        },
        {
          id = "clickSnakeCharm",
          when = {
            { box = { 3019, 3232, 3019, 3232, 0 } },
          },
        },
        { id = "returnToSarim", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "talkToFelkrashForEnd",
          when = {
            { box = { 2945, 9622, 3005, 9680, 0 } },
          },
        },
        { id = "enterPitsForEnd", when = {} },
      },
      trackerValue = 125,
    },
  },
  spec = "1.0",
}
