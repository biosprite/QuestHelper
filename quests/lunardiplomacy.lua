return {
  id = "lunar_diplomacy",
  title = "Lunar Diplomacy",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "LUNAR_QUEST" },
  requirements = {
    other = {
      { text = "Access to the following altars: \nAir, Earth, Fire, Water" },
    },
    quests = {
      { title = "The Fremennik Trials" },
      { title = "Lost City" },
      { title = "Rune Mysteries" },
      { title = "Shilo Village" },
    },
    skills = {
      { level = 5, skill = "Herblore" },
      { level = 61, skill = "Crafting" },
      { level = 40, skill = "Defence" },
      { level = 49, skill = "Firemaking" },
      { level = 65, skill = "Magic" },
      { level = 60, skill = "Mining" },
      { level = 55, skill = "Woodcutting" },
    },
  },
  itemsRequired = {
    { id = 4544, name = "Bullseye lantern" },
    { id = 590, name = "Tinderbox" },
    { id = 249, name = "Guam leaf" },
    { name = "Marrentill" },
    { id = 772, name = "Dramen staff" },
    { name = "Access to the Air Altar" },
    { name = "Access to the Earth Altar" },
    { name = "Access to the Fire Altar" },
    { name = "Access to the Water Altar" },
    {
      name = "Any pickaxe",
      oneOf = {
        { id = 1265, name = "Bronze pickaxe" },
        { id = 1267, name = "Iron pickaxe" },
        { id = 45467, name = "Steel pickaxe" },
        { id = 45494, name = "Mithril pickaxe" },
        { id = 45521, name = "Adamant pickaxe" },
        { id = 45548, name = "Rune pickaxe" },
        { id = 15259, name = "Dragon pickaxe" },
        { id = 32646, name = "Crystal pickaxe" },
        { id = 29522, name = "Imcando pickaxe" },
        { id = 14107, name = "Sacred clay pickaxe" },
        { id = 14099, name = "Volatile clay pickaxe" },
      },
    },
    { id = 233, name = "Pestle and mortar" },
    { id = 2347, name = "Hammer" },
    { id = 1734, name = "Thread" },
    { id = 1733, name = "Needle" },
    { id = 952, name = "Spade" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { id = -1, name = "Combat runes", quantity = -1 },
      { id = -1, name = "Moonclan Teleport", quantity = -1 },
    },
  },
  enemies = {
    { name = "Multiple Suqah (level 111)" },
    { name = "Me (level 79)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "5000 Magic XP",
      "5000 Runecraft XP",
      "50 x Astral Runes",
      "1 x A Seal of Passage",
      "1 x A set of Lunar Equipment",
      "Access to Lunar Island",
      "Access to the Lunar Spellbook",
      "Access to the Astral Altar",
    },
  },
  sections = {
    {
      requirements = {
        { name = "Bullseye lantern" },
        { id = 590, name = "Tinderbox" },
      },
      steps = { "topStep", "talkToBrundt", "talkToLokarAgain", "climbLadder", "talkToBentley" },
      name = "Investigating",
    },
    {
      requirements = {
        { name = "Bullseye lantern" },
        { id = 590, name = "Tinderbox" },
      },
      steps = {
        "climbDownSouthStairs",
        "climbUpSouthStairs",
        "goDownToJackAgain",
        "goUpToShultz",
        "goDownToBurns1",
        "goUpToLee1",
        "goDownToDavey",
        "goUpToCabinBoy",
        "replaceLens",
        "lightLantern",
        "goUpToCannon1",
        "goDownToChart",
        "useLanternOnChest",
        "useLanternOnPillar",
        "useLanternOnCrate",
        "talkToBentleyToSail",
      },
      name = "The curse",
    },
    {
      requirements = {
        { id = 249, name = "Guam leaf" },
        { name = "Marrentill" },
        { id = 233, name = "Pestle and mortar" },
        { id = 9083, name = "Seal of passage" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = {
        "enterTown",
        "talkToOneiromancer",
        "returnToTalkToYaga",
        "fillVial",
        "addGuam",
        "addMarrentil",
        "returnToMakePotion",
        "grindTooth",
        "addToothToPotion",
        "returnToOneWithPotion",
      },
      name = "Starting diplomacy",
    },
    {
      requirements = {
        { id = 772, name = "Dramen staff" },
        { name = "Access to the Air Altar" },
        { name = "Access to the Fire Altar" },
        { name = "Access to the Water Altar" },
        { name = "Access to the Earth Altar" },
      },
      steps = { "enterAirAltar", "enterFireAltar", "enterWaterAltar", "enterEarthAltar", "returnWithStaff" },
      name = "Making the staff",
    },
    {
      requirements = {
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
        { id = 2347, name = "Hammer" },
      },
      steps = { "enterMine", "mineOre", "smeltBar", "makeHelmet" },
      name = "Making the helmet",
    },
    { steps = { "talkToPauline" }, name = "Getting the cape" },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = { "talkToMeteora", "killSuqahForTiara", "returnTiaraToMeteora" },
      name = "Getting the amulet",
    },
    {
      requirements = {
        { id = 952, name = "Spade" },
      },
      steps = { "talkToSelene", "digForRing" },
      name = "Getting the ring",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 400 },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread" },
        { id = 9080, name = "Suqah hide", quantity = 4 },
      },
      steps = { "makeClothes" },
      name = "Making the clothing",
    },
    { steps = { "bringItemsToOneiromancer" }, name = "Return to Oneiromancer" },
    {
      requirements = {
        { id = 590, name = "Tinderbox" },
      },
      steps = { "useVialOnKindling", "lightBrazier", "useKindlingOnBrazier", "talkToEthereal" },
      name = "Entering the Dreamland",
    },
    { steps = { "goToRace", "startRace", "doRaceChallenge" }, name = "Racing challenge" },
    { steps = { "goToNumbers", "startNumber", "doNumberChallenge" }, name = "Number challenge" },
    { steps = { "goToMimic", "doMimicChallenge" }, name = "Mimic challenge" },
    { steps = { "goToChance", "doChanceChallenge" }, name = "Chance challenge" },
    { steps = { "goToMemory", "doMemoryChallenge" }, name = "Memory challenge" },
    { steps = { "goToTrees", "doTreeChallenge" }, name = "Tree challenge" },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = { "talkWithEtherealToFight", "fightMe", "leaveLecturn", "finishQuest" },
      name = "Final challenge",
    },
  },
  shared = {
    boardingTheBoat = {
      rules = {
        {
          id = "boardShip",
          when = {
            { box = { 2212, 3796, 2215, 3810, 1 } },
          },
        },
        {
          id = "climbLadder",
          when = {
            { box = { 2212, 3794, 2214, 3795, 0 } },
          },
        },
        { id = "travelWithLokar", when = {} },
      },
    },
    enterDream = {
      rules = {
        {
          id = "useKindlingOnBrazier",
          when = {
            {
              all = {
                { has = 9095 },
                { eq = 1, varbit = "LUNAR_BRAZIER_LIT" },
              },
            },
          },
        },
        {
          id = "lightBrazier",
          when = {
            { has = 9095 },
          },
        },
        { id = "useVialOnKindling", when = {} },
      },
    },
    enteringTheIsland = {
      rules = {
        {
          id = "goDownToIsle2",
          when = {
            { box = { 2116, 3889, 2131, 3902, 1 } },
          },
        },
        {
          id = "goDownToIsle1",
          when = {
            {
              any = {
                { box = { 2128, 3890, 2135, 3903, 2 } },
                { box = { 2133, 3888, 2147, 3919, 0 } },
              },
            },
          },
        },
        { ["goto"] = "setSail", when = {} },
      },
    },
    gettingAmulet = {
      rules = {
        {
          id = "returnTiaraToMeteora",
          when = {
            { has = 9103 },
          },
        },
        {
          id = "pickUpTiara",
          when = {
            { npc = 9103 },
          },
        },
        {
          id = "killSuqahForTiara",
          when = {
            { eq = 1, varbit = "LUNAR_MONK_AMULET_INTRO" },
          },
        },
        { id = "talkToMeteora", when = {} },
      },
    },
    gettingCape = {
      rules = {
        { id = "talkToPauline", when = {} },
      },
    },
    gettingClothes = {
      rules = {
        {
          id = "makeClothes",
          when = {
            { eq = 1, varbit = "LUNAR_MONK_TANCLOTHES_INTRO" },
          },
        },
        {
          dialog = { "You know the ceremonial clothes?" },
          highlights = {
            { coords = { 2101, 3904, 0 }, kind = "npc", name = "LUNAR_MOONCLAN_MONK5" },
          },
          requires = {
            { id = 9083, name = "Seal of passage" },
            { id = 9080, name = "Suqah hide", quantity = 4 },
            { id = 995, name = "Coins", quantity = 400 },
            { id = 1733, name = "Needle" },
            { id = 1734, name = "Thread" },
          },
          text = "Talk to Rimae in the east of Lunar Isle's town.",
          when = {},
        },
      },
    },
    gettingRing = {
      rules = {
        {
          id = "digForRing",
          when = {
            { eq = 1, varbit = "LUNAR_MONK_RING_INTRO" },
          },
        },
        { id = "talkToSelene", when = {} },
      },
    },
    makingHelm = {
      rules = {
        {
          id = "makeHelmet",
          when = {
            { has = 9077 },
          },
        },
        {
          id = "smeltBar",
          when = {
            { has = 9076 },
          },
        },
        {
          id = "mineOre",
          when = {
            { box = { 2300, 10313, 2370, 10354, 2 } },
          },
        },
        { id = "enterMine", when = {} },
      },
    },
    returnToMakePotion = {
      rules = {
        { ["goto"] = "enteringTheIsland", when = {} },
      },
      text = "Kill the Suqah outside the town on Lunar Isle for a tooth. You'll also need 4 hides for later, so pick them up.",
    },
    returnToOneWithPotion = {
      rules = {
        { ["goto"] = "enteringTheIsland", when = {} },
      },
      text = "Return to the Oneiromancer with the waking sleep vial.",
    },
    returnToTalkToYaga = {
      rules = {
        { ["goto"] = "enteringTheIsland", when = {} },
      },
      text = "Talk to Baba Yaga in the chicken-legged house in the north of Lunar Isle's town.",
    },
    returnWithStaff = {
      rules = {
        { ["goto"] = "enteringTheIsland", when = {} },
      },
      text = "Return to the Oneiromancer with the Lunar Staff.",
    },
    setSail = {
      rules = {
        {
          id = "goDownToSail",
          when = {
            { box = { 2216, 3784, 2235, 3820, 3 } },
          },
        },
        {
          id = "talkToBentleyToSail",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        {
          id = "goUpToSail2",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        {
          id = "goUpToSail1",
          when = {
            { box = { 2216, 3784, 2235, 3820, 0 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
    },
  },
  stepDefs = {
    addGuam = {
      id = "addGuam",
      requires = {
        { id = 9085, name = "Empty vial" },
        { id = 249, name = "Guam leaf" },
      },
      substeps = {
        { id = "addGuamToMarrentill" },
      },
      text = "Add guam to the vial of water.",
    },
    addGuamToMarrentill = {
      id = "addGuamToMarrentill",
      requires = {
        { id = 9089, name = "Marr vial" },
        { id = 249, name = "Guam leaf" },
      },
      text = "Add guam to the marr vial.",
    },
    addMarrentil = {
      id = "addMarrentil",
      requires = {
        { name = "Marrentill" },
        { id = 9088, name = "Guam vial" },
      },
      text = "Add marrentill to the guam vial.",
    },
    addToothToPotion = {
      id = "addToothToPotion",
      requires = {
        { id = 9082, name = "Ground tooth" },
        { id = 9090, name = "Guam-marr vial" },
      },
      text = "Add the ground tooth to the guam-marr potion.",
    },
    boardShip = {
      id = "boardShip",
      highlights = {
        { coords = { 2219, 3797, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_PIER_STAIRS_BASE" },
      },
      text = "Climb up to the ship.",
    },
    bringItemsToOneiromancer = {
      id = "bringItemsToOneiromancer",
      highlights = {
        { coords = { 2151, 3867, 0 }, kind = "npc", name = "LUNAR_ONEIROMANCER" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Bring all the ceremonial items to the Oneiromancer in the south-east of Lunar Isle.",
    },
    climbDownSouthStairs = {
      id = "climbDownSouthStairs",
      highlights = {
        { coords = { 2222, 3792, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      substeps = {
        { id = "talkToJack" },
      },
      text = "Go down to talk to 'Birds-Eye' Jack.",
    },
    climbLadder = {
      id = "climbLadder",
      highlights = {
        {
          coords = { 2217, 3793, 0 },
          kind = "object",
          name = "QUEST_LUNAR_GALLEON_PIER_STAIRS_BASE_LOWER",
        },
      },
      substeps = {
        { id = "travelWithLokar" },
        { id = "boardShip" },
      },
      text = "Climb up to the ship.",
    },
    climbUpSouthStairs = {
      id = "climbUpSouthStairs",
      highlights = {
        { coords = { 2222, 3792, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      substeps = {
        { id = "talkToBentleyAfterJack" },
      },
      text = "Go upstairs to talk to Bentley again.",
    },
    digForRing = {
      id = "digForRing",
      highlights = {
        { coords = { 2078, 3863, 0 }, kind = "tile" },
      },
      text = "Dig in the south west of Lunar Isle for the ring.",
    },
    doChanceChallenge = { id = "doChanceChallenge", text = "Flip the dice to sum up to the correct number." },
    doMemoryChallenge = {
      id = "doMemoryChallenge",
      highlights = {
        { coords = { 1737, 5083, 2 }, kind = "tile" },
      },
      text = "Work out the route across the cloud tiles through trial and error.",
    },
    doMimicChallenge = { id = "doMimicChallenge", text = "Copy the emotes that the NPC does." },
    doNumberChallenge = { id = "doNumberChallenge", text = "Select the correct numbers to finish the pattern." },
    doRaceChallenge = { id = "doRaceChallenge", text = "Race to the end of the course to win!" },
    doTreeChallenge = { id = "doTreeChallenge", text = "Chop 20 logs and deposit them in the log pile." },
    enterAirAltar = {
      id = "enterAirAltar",
      highlights = {
        { coords = { 2985, 3292, 0 }, kind = "object", name = "AIRTEMPLE_RUINED" },
      },
      requires = {
        { name = "Access to the Air Altar" },
        { id = 772, name = "Dramen staff" },
      },
      substeps = {
        { id = "useOnAir" },
      },
      text = "Enter the Air Altar and use a dramen staff on it.",
    },
    enterEarthAltar = {
      id = "enterEarthAltar",
      highlights = {
        { coords = { 3306, 3474, 0 }, kind = "object", name = "EARTHTEMPLE_RUINED" },
      },
      requires = {
        { name = "Access to the Earth Altar" },
        { id = 9093, name = "Lunar staff - pt3" },
      },
      substeps = {
        { id = "useOnEarth" },
      },
      text = "Enter the Earth Altar and use a partially made lunar staff on it.",
    },
    enterFireAltar = {
      id = "enterFireAltar",
      highlights = {
        { coords = { 3313, 3255, 0 }, kind = "object", name = "FIRETEMPLE_RUINED" },
      },
      requires = {
        { name = "Access to the Fire Altar" },
        { id = 9091, name = "Lunar staff - pt1" },
      },
      substeps = {
        { id = "useOnFire" },
      },
      text = "Enter the Fire Altar and use a partially made lunar staff on it.",
    },
    enterMine = {
      id = "enterMine",
      highlights = {
        { coords = { 2142, 3944, 0 }, kind = "object", name = "LUNAR_MINE_SLANTY_LADDER_DOWN" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Enter the mine in the north east of Lunar Isle.",
    },
    enterTown = {
      id = "enterTown",
      highlights = {
        { coords = { 2100, 3914, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "goDownToIsle1" },
        { id = "goDownToIsle2" },
      },
      text = "Enter the town on Lunar Isle.",
    },
    enterWaterAltar = {
      id = "enterWaterAltar",
      highlights = {
        { coords = { 3181, 3159, 0 }, kind = "object", name = "WATERTEMPLE_RUINED" },
      },
      requires = {
        { name = "Access to the Water Altar" },
        { id = 9092, name = "Lunar staff - pt2" },
      },
      substeps = {
        { id = "useOnWater" },
      },
      text = "Enter the Water Altar and use the partially made lunar staff on it.",
    },
    fightMe = {
      id = "fightMe",
      highlights = {
        { coords = { 1823, 5087, 2 }, kind = "npc", name = "QUEST_LUNAR_MIRROR_OF_PLAYER" },
        { kind = "npc", name = "QUEST_LUNAR_MIRROR_OF_PLAYER_FEMALE" },
      },
      text = "Fight Me.",
    },
    fillVial = {
      id = "fillVial",
      highlights = {
        { coords = { 2091, 3922, 0 }, kind = "object", name = "LUNAR_MOONCLAN_SINK" },
        { id = 9085, kind = "item" },
      },
      requires = {
        { id = 9085, name = "Empty vial" },
      },
      substeps = {
        { id = "leaveChickenHouse" },
      },
      text = "Fill the vial with water.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2151, 3867, 0 }, kind = "npc", name = "LUNAR_ONEIROMANCER" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to the Oneiromancer in the south east of Lunar Isle to finish the quest!\n(Remember to equip the seal of passage)",
    },
    goDownToBurns1 = {
      id = "goDownToBurns1",
      highlights = {
        { coords = { 2222, 3798, 3 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      substeps = {
        { id = "goDownToBurns2" },
        { id = "goDownToBurns3" },
        { id = "talkToBurns" },
      },
      text = "Go to the bottom deck to talk to 'Beefy' Burns.",
    },
    goDownToBurns2 = {
      id = "goDownToBurns2",
      highlights = {
        { coords = { 2222, 3792, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      text = "Go to the bottom deck to talk to 'Beefy' Burns.",
    },
    goDownToBurns3 = {
      id = "goDownToBurns3",
      highlights = {
        { coords = { 2225, 3808, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP_LEVEL1" },
      },
      text = "Go to the bottom deck to talk to 'Beefy' Burns.",
    },
    goDownToChart = {
      id = "goDownToChart",
      highlights = {
        { coords = { 2222, 3798, 3 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      substeps = {
        { id = "goUpToChart1" },
        { id = "goUpToChart2" },
        { id = "useLanternOnChart" },
      },
      text = "Go to the main deck to remove a wallchart's symbol.",
    },
    goDownToChest1 = {
      id = "goDownToChest1",
      highlights = {
        { coords = { 2222, 3798, 3 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      text = "Go to the bottom deck to remove more symbols.",
    },
    goDownToChest2 = {
      id = "goDownToChest2",
      highlights = {
        { coords = { 2222, 3792, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      text = "Go to the bottom deck to remove more symbols.",
    },
    goDownToChest3 = {
      id = "goDownToChest3",
      highlights = {
        { coords = { 2225, 3808, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP_LEVEL1" },
      },
      text = "Go to the bottom deck to remove more symbols.",
    },
    goDownToDavey = {
      id = "goDownToDavey",
      highlights = {
        { coords = { 2222, 3798, 3 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      substeps = {
        { id = "talkToDavey" },
      },
      text = "Go down to the deck to talk to First mate 'Davey-boy'.",
    },
    goDownToIsle1 = {
      id = "goDownToIsle1",
      highlights = {
        { coords = { 2127, 3893, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_PIER_STAIRS_TOP" },
      },
      text = "Climb down to Lunar Isle.",
    },
    goDownToIsle2 = {
      id = "goDownToIsle2",
      highlights = {
        {
          coords = { 2126, 3893, 1 },
          kind = "object",
          name = "QUEST_LUNAR_GALLEON_PIER_STAIRS_TOP_LOWER",
        },
      },
      text = "Climb down to Lunar Isle.",
    },
    goDownToJackAgain = {
      id = "goDownToJackAgain",
      highlights = {
        { coords = { 2222, 3792, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      substeps = {
        { id = "talkToJackAgain" },
      },
      text = "Go down to talk to 'Birds-Eye' Jack again.",
    },
    goDownToSail = {
      id = "goDownToSail",
      highlights = {
        { coords = { 2222, 3798, 3 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_TOP" },
      },
      text = "Go to the main deck and talk to Captain Bentley to set sail.",
    },
    goToChance = {
      id = "goToChance",
      highlights = {
        { coords = { 1751, 5080, 2 }, kind = "object", name = "QUEST_LUNAR_SPRING_DICE_MULTI" },
      },
      text = "Go on the platform to the chance challenge.",
    },
    goToMemory = {
      id = "goToMemory",
      highlights = {
        { coords = { 1751, 5095, 2 }, kind = "object", name = "QUEST_LUNAR_SPRING_JUMP_MULTI" },
      },
      text = "Go on the platform to the memory challenge.",
    },
    goToMimic = {
      id = "goToMimic",
      highlights = {
        { coords = { 1765, 5079, 2 }, kind = "object", name = "QUEST_LUNAR_SPRING_MUSIC_MULTI" },
      },
      text = "Go on the platform to the mimic challenge.",
    },
    goToNumbers = {
      id = "goToNumbers",
      highlights = {
        { coords = { 1768, 5080, 2 }, kind = "object", name = "QUEST_LUNAR_SPRING_NUMBERS_MULTI" },
      },
      text = "Go on the platform to the number challenge.",
    },
    goToRace = {
      id = "goToRace",
      highlights = {
        { coords = { 1770, 5088, 2 }, kind = "object", name = "QUEST_LUNAR_SPRING_POWER_MULTI" },
      },
      text = "Go on the platform to the race challenge.",
    },
    goToTrees = {
      id = "goToTrees",
      highlights = {
        { coords = { 1764, 5098, 2 }, kind = "object", name = "QUEST_LUNAR_SPRING_TREE_MULTI" },
      },
      text = "Go on the platform to the trees challenge.",
    },
    goUpToCabinBoy = {
      id = "goUpToCabinBoy",
      highlights = {
        { coords = { 2222, 3798, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      substeps = {
        { id = "talkToCabinBoy" },
      },
      text = "Go up to the Cabin Boy.",
    },
    goUpToCannon1 = {
      id = "goUpToCannon1",
      highlights = {
        { coords = { 2225, 3808, 0 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE_LEVEL1" },
      },
      substeps = {
        { id = "goUpToCannon2" },
        { id = "goUpToCannon3" },
        { id = "useLanternOnCannon" },
      },
      text = "Go to the top deck to remove the cannon's symbol.",
    },
    goUpToCannon2 = {
      id = "goUpToCannon2",
      highlights = {
        { coords = { 2222, 3792, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      text = "Go to the top deck to remove the cannon's symbol.",
    },
    goUpToCannon3 = {
      id = "goUpToCannon3",
      highlights = {
        { coords = { 2222, 3798, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      text = "Go to the top deck to remove the cannon's symbol.",
    },
    goUpToChart1 = {
      id = "goUpToChart1",
      highlights = {
        { coords = { 2225, 3808, 0 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE_LEVEL1" },
      },
      text = "Go to the main deck to remove a wallchart's symbol.",
    },
    goUpToChart2 = {
      id = "goUpToChart2",
      highlights = {
        { coords = { 2222, 3792, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      text = "Go to the main deck to remove a wallchart's symbol.",
    },
    goUpToLee1 = {
      id = "goUpToLee1",
      highlights = {
        { coords = { 2225, 3808, 0 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE_LEVEL1" },
      },
      substeps = {
        { id = "goUpToLee2" },
        { id = "goUpToLee3" },
        { id = "talkToLee" },
      },
      text = "Go to the top deck to talk to 'Lecherous' Lee.",
    },
    goUpToLee2 = {
      id = "goUpToLee2",
      highlights = {
        { coords = { 2222, 3792, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      text = "Go to the top deck to talk to 'Lecherous' Lee.",
    },
    goUpToLee3 = {
      id = "goUpToLee3",
      highlights = {
        { coords = { 2222, 3798, 2 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      text = "Go to the top deck to talk to 'Lecherous' Lee.",
    },
    goUpToSail1 = {
      id = "goUpToSail1",
      highlights = {
        { coords = { 2225, 3808, 0 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE_LEVEL1" },
      },
      text = "Go to the main deck and talk to Captain Bentley to set sail.",
    },
    goUpToSail2 = {
      id = "goUpToSail2",
      highlights = {
        { coords = { 2222, 3792, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      text = "Go to the main deck and talk to Captain Bentley to set sail.",
    },
    goUpToShultz = {
      id = "goUpToShultz",
      highlights = {
        { coords = { 2222, 3792, 1 }, kind = "object", name = "QUEST_LUNAR_GALLEON_STAIRS_BASE" },
      },
      substeps = {
        { id = "talkToShultz" },
      },
      text = "Talk to 'Eagle-eye' Shultz on the north end of the ship.",
    },
    grindTooth = {
      id = "grindTooth",
      requires = {
        { id = 9079, name = "Suqah tooth" },
        { id = 233, name = "Pestle and mortar" },
      },
      text = "Grind the suqah tooth.",
    },
    killSuqahForTiara = {
      id = "killSuqahForTiara",
      highlights = {
        { kind = "npc", name = "LUNAR_SUQKA" },
      },
      substeps = {
        { id = "pickUpTiara" },
      },
      text = "Kill the Suqah outside the town for a special tiara. You'll also need 4 hides for making clothes, so pick them up.",
    },
    leaveChickenHouse = {
      id = "leaveChickenHouse",
      highlights = {
        { coords = { 2451, 4644, 0 }, kind = "object", name = "LUNAR_MOONCLAN_DOOR_BABA_YAGA" },
      },
      requires = {
        { id = 9085, name = "Empty vial" },
      },
      text = "Leave Baba Yaga's house.",
    },
    leaveLecturn = {
      id = "leaveLecturn",
      dialog = { "Yes" },
      highlights = {
        { coords = { 1760, 5088, 2 }, kind = "object", name = "LUNAR_DREAM_DREAM_PLINTH" },
      },
      text = "Read My life to return to Lunar Isle.",
    },
    lightBrazier = {
      id = "lightBrazier",
      highlights = {
        { coords = { 2073, 3912, 0 }, kind = "object", name = "LUNAR_MOONCLAN_BRAZIER_MULTI" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
        { id = 590, name = "Tinderbox" },
        { id = 9095, name = "Soaked kindling" },
        { id = 9096, name = "Lunar helm" },
        { id = 9097, name = "Lunar torso" },
        { id = 9098, name = "Lunar legs" },
        { id = 9100, name = "Lunar boots" },
        { id = 9099, name = "Lunar gloves" },
        { id = 9101, name = "Lunar cape" },
        { id = 9102, name = "Lunar amulet" },
        { id = 9104, name = "Lunar ring" },
        { id = 9084, name = "Lunar staff" },
      },
      text = "Equip your lunar equipment, some combat runes, and light the Brazier in the west of Lunar Isle's town.",
    },
    lightLantern = {
      id = "lightLantern",
      requires = {
        { id = 590, name = "Tinderbox" },
        { id = 9064, name = "Emerald lantern" },
      },
      text = "Light the emerald lantern.",
    },
    makeClothes = {
      id = "makeClothes",
      dialog = { "You know the ceremonial clothes?", "That seems like a fair deal." },
      highlights = {
        { coords = { 2101, 3904, 0 }, kind = "npc", name = "LUNAR_MOONCLAN_MONK5" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
        { id = 9080, name = "Suqah hide", quantity = 4 },
        { id = 995, name = "Coins", quantity = 400 },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread" },
      },
      text = "Have Rimae in the east of Lunar Isle's town tan 4 suqah hides, and craft them into the torso, gloves, boots and legs.",
    },
    makeHelmet = {
      id = "makeHelmet",
      dialog = { "Yes." },
      requires = {
        { id = 9077, name = "Lunar bar" },
        { id = 2347, name = "Hammer" },
      },
      text = "Make the lunar helmet on an anvil.",
    },
    mineOre = {
      id = "mineOre",
      highlights = {
        { kind = "object", name = "LUNAR_MINE_STALAGMITE_SMALL" },
        { kind = "object", name = "LUNAR_MINE_STALAGMITE_TWIN" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine a lunar ore from one of the stalagmites in the area. (Tip: Grab 3 extra ores to save time during The Fremennik Exiles quest)",
    },
    pickUpTiara = {
      id = "pickUpTiara",
      requires = {
        { id = 9103, name = "A special tiara" },
      },
      text = "Pick up the tiara.",
    },
    replaceLens = {
      id = "replaceLens",
      requires = {
        { id = 9066, name = "Emerald lens" },
        { name = "Bullseye lantern" },
      },
      text = "Use the emerald lens on the lantern.",
    },
    returnTiaraToMeteora = {
      id = "returnTiaraToMeteora",
      highlights = {
        { coords = { 2083, 3890, 0 }, kind = "npc", name = "LUNAR_MOONCLAN_MONK2" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
        { id = 9103, name = "A special tiara" },
      },
      text = "Return the tiara to Meteora in the south of Lunar Isle's town.",
    },
    smeltBar = {
      id = "smeltBar",
      requires = {
        { id = 9076, name = "Lunar ore" },
      },
      text = "Smelt the ore at a furnace.",
    },
    startNumber = {
      id = "startNumber",
      highlights = {
        { coords = { 1786, 5066, 2 }, kind = "npc", name = "LUNAR_MOON_DREAM_NUMBERS_GAME_MAN" },
      },
      text = "Talk to the Ethereal Numerator to begin the challenge.",
    },
    startRace = {
      id = "startRace",
      dialog = { "Ok." },
      highlights = {
        { coords = { 1788, 5068, 2 }, kind = "npc", name = "LUNAR_MOON_DREAM_POWER_GAME_MAN" },
      },
      text = "Talk to the Ethereal Expert. Be prepared to race!",
    },
    talkToBentley = {
      id = "talkToBentley",
      dialog = { "Can we sail to Lunar Isle now?" },
      highlights = {
        { coords = { 2222, 3796, 2 }, kind = "npc", name = "LUNAR_PIRATE_CAPTAIN_1OP" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to Captain Bentley.",
    },
    talkToBentleyAfterJack = {
      id = "talkToBentleyAfterJack",
      dialog = { "Perhaps it's the Navigator's fault?" },
      highlights = {
        { coords = { 2222, 3796, 2 }, kind = "npc", name = "LUNAR_PIRATE_CAPTAIN_1OP" },
      },
      text = "Talk to Captain Bentley again.",
    },
    talkToBentleyToSail = {
      id = "talkToBentleyToSail",
      highlights = {
        { coords = { 2222, 3796, 2 }, kind = "npc", name = "LUNAR_PIRATE_CAPTAIN_1OP" },
        { kind = "npc", name = "LUNAR_PIRATE_CAPTAIN_2OPS" },
      },
      substeps = {
        { id = "goDownToSail" },
        { id = "goUpToSail1" },
        { id = "goUpToSail2" },
      },
      text = "Talk to Captain Bentley to set sail.",
    },
    talkToBrundt = {
      id = "talkToBrundt",
      dialog = { "Ask about a Seal of Passage." },
      highlights = {
        { coords = { 2658, 3667, 0 }, kind = "tile" },
      },
      text = "Talk to Brundt in Rellekka's longhall.",
    },
    talkToBurns = {
      id = "talkToBurns",
      highlights = {
        { coords = { 2221, 3788, 0 }, kind = "npc", name = "LUNAR_PIRATE_COOK" },
      },
      text = "Talk to 'Beefy' Burns in the south of the ship.",
    },
    talkToCabinBoy = {
      id = "talkToCabinBoy",
      highlights = {
        { coords = { 2225, 3789, 3 }, kind = "npc", name = "LUNAR_PIRATE_CABIN_BOY_BASE_CONFIG" },
      },
      text = "Talk to the Cabin Boy.",
    },
    talkToDavey = {
      id = "talkToDavey",
      highlights = {
        { coords = { 2223, 3791, 2 }, kind = "npc", name = "LUNAR_PIRATE_FIRST_MATE" },
      },
      text = "Talk to First mate 'Davey-boy'.",
    },
    talkToEthereal = {
      id = "talkToEthereal",
      highlights = {
        { coords = { 1762, 5088, 2 }, kind = "npc", name = "LUNAR_MOON_DREAM_MAN" },
        { kind = "npc", name = "LUNAR_MOON_DREAM_LADY" },
      },
      text = "Talk to the Ethereal Being.",
    },
    talkToJack = {
      id = "talkToJack",
      highlights = {
        { coords = { 2222, 3788, 1 }, kind = "npc", name = "LUNAR_PIRATE_NAVIGATOR" },
      },
      text = "Talk to 'Birds-Eye' Jack.",
    },
    talkToJackAgain = {
      id = "talkToJackAgain",
      highlights = {
        { coords = { 2222, 3788, 1 }, kind = "npc", name = "LUNAR_PIRATE_NAVIGATOR" },
      },
      text = "Talk to 'Birds-Eye' Jack.",
    },
    talkToLee = {
      id = "talkToLee",
      highlights = {
        { coords = { 2224, 3788, 3 }, kind = "npc", name = "LUNAR_PIRATE_GENERIC_PIRATE_9" },
      },
      text = "Talk to 'Lecherous' Lee.",
    },
    talkToLokarAgain = {
      id = "talkToLokarAgain",
      dialog = { "Arrr! Yar! Let's be on our way, yar!" },
      highlights = {
        { coords = { 2620, 3688, 0 }, kind = "tile" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Return to Lokar Searunner on Rellekka's docks.",
    },
    talkToMeteora = {
      id = "talkToMeteora",
      highlights = {
        { coords = { 2083, 3890, 0 }, kind = "npc", name = "LUNAR_MOONCLAN_MONK2" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to Meteora in the south of Lunar Isle's town.",
    },
    talkToOneiromancer = {
      id = "talkToOneiromancer",
      highlights = {
        { coords = { 2151, 3867, 0 }, kind = "npc", name = "LUNAR_ONEIROMANCER" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to the Oneiromancer in the south east of Lunar Isle.",
    },
    talkToPauline = {
      id = "talkToPauline",
      dialog = { "Pauline?", "Jane Blud-Hagic-Maid" },
      highlights = {
        { coords = { 2072, 3922, 0 }, kind = "npc", name = "LUNAR_MOONCLAN_MONK1" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to Pauline Polaris in the west of Lunar Isle's town.",
    },
    talkToSelene = {
      id = "talkToSelene",
      dialog = { "I'm looking for a ring." },
      highlights = {
        { coords = { 2079, 3912, 0 }, kind = "npc", name = "LUNAR_MOONCLAN_MONK4" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Talk to Selene in the west of Lunar Isle's town.",
    },
    talkToShultz = {
      id = "talkToShultz",
      highlights = {
        { coords = { 2224, 3813, 2 }, kind = "npc", name = "LUNAR_PIRATE_LOOKOUT" },
      },
      text = "Talk to 'Eagle-eye' Shultz on the north end of the ship.",
    },
    talkWithEtherealToFight = {
      id = "talkWithEtherealToFight",
      dialog = { "Of course. I'm ready." },
      highlights = {
        { coords = { 1762, 5088, 2 }, kind = "npc", name = "LUNAR_MOON_DREAM_MAN" },
        { kind = "npc", name = "LUNAR_MOON_DREAM_LADY" },
      },
      text = "Talk to the Ethereal Being. Be prepared to fight.",
    },
    topStep = {
      id = "topStep",
      dialog = {
        "Yes.",
        "You've been away from these parts a while?",
        "Why did you leave?",
        "Why not, I've always wondered what the state of my innards are!",
      },
      highlights = {
        { coords = { 2620, 3688, 0 }, kind = "tile" },
      },
      text = "Talk to Lokar Searunner on Rellekka's docks.",
    },
    travelWithLokar = {
      id = "travelWithLokar",
      dialog = { "Go now." },
      highlights = {
        { coords = { 2620, 3688, 0 }, kind = "npc", name = "LUNAR_FREMENNIK_PIRATE_BY_PIRATESHIP" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
      },
      text = "Travel with Lokar in Rellekka.",
    },
    useKindlingOnBrazier = {
      id = "useKindlingOnBrazier",
      highlights = {
        { coords = { 2073, 3912, 0 }, kind = "object", name = "LUNAR_MOONCLAN_BRAZIER_MULTI" },
        { id = 9095, kind = "item" },
      },
      requires = {
        { id = 9083, name = "Seal of passage" },
        { id = 9095, name = "Soaked kindling" },
        { id = 9096, name = "Lunar helm" },
        { id = 9097, name = "Lunar torso" },
        { id = 9098, name = "Lunar legs" },
        { id = 9100, name = "Lunar boots" },
        { id = 9099, name = "Lunar gloves" },
        { id = 9101, name = "Lunar cape" },
        { id = 9102, name = "Lunar amulet" },
        { id = 9104, name = "Lunar ring" },
        { id = 9084, name = "Lunar staff" },
      },
      text = "Add the soaked kindling the Brazier in the west of Lunar Isle's town.",
    },
    useLanternOnCannon = {
      id = "useLanternOnCannon",
      dialog = { "Rub away!" },
      highlights = {
        { coords = { 2227, 3786, 3 }, kind = "object", name = "QUEST_LUNAR_CANNON_SYMBOL_MULTI" },
        { id = 9064, kind = "item" },
      },
      requires = {
        { id = 9064, name = "Emerald lantern" },
      },
      text = "Use the emerald lantern on the east cannon.",
    },
    useLanternOnChart = {
      id = "useLanternOnChart",
      dialog = { "Rub away!" },
      highlights = {
        { coords = { 2222, 3790, 2 }, kind = "object", name = "QUEST_LUNAR_WALLCHART_SYMBOL_MULTI" },
        { id = 9064, kind = "item" },
      },
      requires = {
        { id = 9064, name = "Emerald lantern" },
      },
      text = "Use the emerald lantern on the wallchart in the south room.",
    },
    useLanternOnChest = {
      id = "useLanternOnChest",
      dialog = { "Rub away!" },
      highlights = {
        { coords = { 2223, 3811, 0 }, kind = "object", name = "QUEST_LUNAR_CHEST_SYMBOL_MULTI" },
        { id = 9064, kind = "item" },
      },
      requires = {
        { id = 9064, name = "Emerald lantern" },
      },
      substeps = {
        { id = "goDownToChest1" },
        { id = "goDownToChest2" },
        { id = "goDownToChest3" },
      },
      text = "Use the emerald lantern on the chest in the north of the bottom deck.",
    },
    useLanternOnCrate = {
      id = "useLanternOnCrate",
      dialog = { "Rub away!" },
      highlights = {
        { coords = { 2226, 3790, 0 }, kind = "object", name = "QUEST_LUNAR_SACK_PILE_SYMBOL_MULTI" },
        { id = 9064, kind = "item" },
      },
      requires = {
        { id = 9064, name = "Emerald lantern" },
      },
      text = "Use the emerald lantern on the crate in the kitchen of the bottom deck.",
    },
    useLanternOnPillar = {
      id = "useLanternOnPillar",
      dialog = { "Rub away!" },
      highlights = {
        { coords = { 2220, 3789, 0 }, kind = "object", name = "QUEST_LUNAR_SUPPORT_SYMBOL_MULTI" },
        { id = 9064, kind = "item" },
      },
      requires = {
        { id = 9064, name = "Emerald lantern" },
      },
      text = "Use the emerald lantern on the pillar next to the kitchen of the bottom deck.",
    },
    useOnAir = {
      id = "useOnAir",
      highlights = {
        { coords = { 2844, 4834, 0 }, kind = "object", name = "AIR_ALTAR" },
        { id = 772, kind = "item" },
      },
      requires = {
        { id = 772, name = "Dramen staff" },
      },
      text = "Use the staff on the altar.",
    },
    useOnEarth = {
      id = "useOnEarth",
      highlights = {
        { coords = { 2658, 4841, 0 }, kind = "object", name = "EARTH_ALTAR" },
        { id = 9093, kind = "item" },
      },
      requires = {
        { id = 9093, name = "Lunar staff - pt3" },
      },
      text = "Use the staff on the altar.",
    },
    useOnFire = {
      id = "useOnFire",
      highlights = {
        { coords = { 2585, 4838, 0 }, kind = "object", name = "FIRE_ALTAR" },
        { id = 9091, kind = "item" },
      },
      requires = {
        { id = 9091, name = "Lunar staff - pt1" },
      },
      text = "Use the staff on the altar.",
    },
    useOnWater = {
      id = "useOnWater",
      highlights = {
        { coords = { 2716, 4836, 0 }, kind = "object", name = "WATER_ALTAR" },
        { id = 9092, kind = "item" },
      },
      requires = {
        { id = 9092, name = "Lunar staff - pt2" },
      },
      text = "Use the staff on the altar.",
    },
    useVialOnKindling = {
      id = "useVialOnKindling",
      requires = {
        { id = 9087, name = "Waking sleep vial" },
        { id = 9094, name = "Kindling" },
      },
      text = "Use the waking sleep potion on the kindling",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToBrundt", trackerValue = 10 },
    { id = "talkToLokarAgain", trackerValue = 20 },
    {
      rules = {
        {
          id = "talkToBentley",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToJack",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        {
          id = "climbDownSouthStairs",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "climbUpSouthStairs",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        {
          id = "talkToBentleyAfterJack",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 45,
    },
    {
      rules = {
        {
          id = "talkToJackAgain",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        {
          id = "goDownToJackAgain",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "talkToShultz",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        {
          id = "goUpToShultz",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "goDownToBurns1",
          when = {
            { box = { 2216, 3784, 2235, 3820, 3 } },
          },
        },
        {
          id = "goDownToBurns2",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        {
          id = "goDownToBurns3",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        {
          id = "talkToBurns",
          when = {
            { box = { 2216, 3784, 2235, 3820, 0 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "talkToLee",
          when = {
            { box = { 2216, 3784, 2235, 3820, 3 } },
          },
        },
        {
          id = "goUpToLee3",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        {
          id = "goUpToLee2",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        {
          id = "goUpToLee1",
          when = {
            { box = { 2216, 3784, 2235, 3820, 0 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "goDownToDavey",
          when = {
            { box = { 2216, 3784, 2235, 3820, 3 } },
          },
        },
        {
          id = "talkToDavey",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "talkToCabinBoy",
          when = {
            { box = { 2216, 3784, 2235, 3820, 3 } },
          },
        },
        {
          id = "goUpToCabinBoy",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "useLanternOnCrate",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES1" },
              },
            },
          },
        },
        {
          id = "useLanternOnPillar",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
              },
            },
          },
        },
        {
          id = "goDownToChest1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "useLanternOnChest",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnCannon",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "boardingTheBoat",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "lightLantern",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "replaceLens",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { id = 4702, name = "Bullseye lantern" },
          },
          text = "Extinguish the bullseye lantern.",
          when = {
            { has = 4702 },
          },
        },
        {
          requires = {
            { name = "Bullseye lantern" },
            { id = 9066, name = "Emerald lens" },
          },
          text = "Go get a bullseye lantern to add the emerald lens to.",
          when = {},
        },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "useLanternOnCrate",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES1" },
              },
            },
          },
        },
        {
          id = "useLanternOnPillar",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
              },
            },
          },
        },
        {
          id = "goDownToChest1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "useLanternOnChest",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnCannon",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "boardingTheBoat",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "lightLantern",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "replaceLens",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { id = 4702, name = "Bullseye lantern" },
          },
          text = "Extinguish the bullseye lantern.",
          when = {
            { has = 4702 },
          },
        },
        {
          requires = {
            { name = "Bullseye lantern" },
            { id = 9066, name = "Emerald lens" },
          },
          text = "Go get a bullseye lantern to add the emerald lens to.",
          when = {},
        },
      },
      trackerValue = 112,
    },
    {
      rules = {
        {
          id = "useLanternOnCrate",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES1" },
              },
            },
          },
        },
        {
          id = "useLanternOnPillar",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
              },
            },
          },
        },
        {
          id = "goDownToChest1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "useLanternOnChest",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnCannon",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "boardingTheBoat",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "lightLantern",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "replaceLens",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { id = 4702, name = "Bullseye lantern" },
          },
          text = "Extinguish the bullseye lantern.",
          when = {
            { has = 4702 },
          },
        },
        {
          requires = {
            { name = "Bullseye lantern" },
            { id = 9066, name = "Emerald lens" },
          },
          text = "Go get a bullseye lantern to add the emerald lens to.",
          when = {},
        },
      },
      trackerValue = 114,
    },
    {
      rules = {
        {
          id = "useLanternOnCrate",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES1" },
              },
            },
          },
        },
        {
          id = "useLanternOnPillar",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
              },
            },
          },
        },
        {
          id = "goDownToChest1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "useLanternOnChest",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnCannon",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "boardingTheBoat",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "lightLantern",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "replaceLens",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { id = 4702, name = "Bullseye lantern" },
          },
          text = "Extinguish the bullseye lantern.",
          when = {
            { has = 4702 },
          },
        },
        {
          requires = {
            { name = "Bullseye lantern" },
            { id = 9066, name = "Emerald lens" },
          },
          text = "Go get a bullseye lantern to add the emerald lens to.",
          when = {},
        },
      },
      trackerValue = 116,
    },
    {
      rules = {
        {
          id = "useLanternOnCrate",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES1" },
              },
            },
          },
        },
        {
          id = "useLanternOnPillar",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES5" },
              },
            },
          },
        },
        {
          id = "goDownToChest1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChest3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "useLanternOnChest",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES4" },
              },
            },
          },
        },
        {
          id = "goDownToChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnChart",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "goUpToChart1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
                { eq = 2, varbit = "LUNAR_QUEST_SYMBOLPRES2" },
              },
            },
          },
        },
        {
          id = "useLanternOnCannon",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 3 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon3",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2214, 3784, 2235, 3820, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon2",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToCannon1",
          when = {
            {
              all = {
                { has = 9064 },
                { box = { 2216, 3784, 2235, 3820, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "boardingTheBoat",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "lightLantern",
          when = {
            { has = 9064 },
          },
        },
        {
          id = "replaceLens",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          requires = {
            { id = 4702, name = "Bullseye lantern" },
          },
          text = "Extinguish the bullseye lantern.",
          when = {
            { has = 4702 },
          },
        },
        {
          requires = {
            { name = "Bullseye lantern" },
            { id = 9066, name = "Emerald lens" },
          },
          text = "Go get a bullseye lantern to add the emerald lens to.",
          when = {},
        },
      },
      trackerValue = 118,
    },
    {
      rules = {
        {
          id = "goDownToSail",
          when = {
            { box = { 2216, 3784, 2235, 3820, 3 } },
          },
        },
        {
          id = "talkToBentleyToSail",
          when = {
            { box = { 2214, 3784, 2235, 3820, 2 } },
          },
        },
        {
          id = "goUpToSail2",
          when = {
            { box = { 2216, 3784, 2235, 3820, 1 } },
          },
        },
        {
          id = "goUpToSail1",
          when = {
            { box = { 2216, 3784, 2235, 3820, 0 } },
          },
        },
        { ["goto"] = "boardingTheBoat", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "enterTown",
          when = {
            { box = { 2048, 3841, 2174, 3968, 0 } },
          },
        },
        { ["goto"] = "enteringTheIsland", when = {} },
      },
      trackerValue = 125,
    },
    {
      rules = {
        {
          id = "talkToOneiromancer",
          when = {
            { box = { 2048, 3841, 2174, 3968, 0 } },
          },
        },
        { ["goto"] = "enteringTheIsland", when = {} },
      },
      trackerValue = 130,
    },
    {
      rules = {
        {
          dialog = { "The Oneiromancer told me you may be able to help..." },
          highlights = {
            { coords = { 2451, 4646, 0 }, kind = "npc", name = "LUNAR_MOONCLAN_BABA_YAGA" },
          },
          requires = {
            { id = 9083, name = "Seal of passage" },
          },
          text = "Talk to Baba Yaga.",
          when = {
            { box = { 2449, 4645, 2453, 4649, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2085, 3931, 0 }, kind = "npc", name = "LUNAR_BABA_YAGA_HOUSE" },
          },
          requires = {
            { id = 9083, name = "Seal of passage" },
          },
          text = "Talk to Baba Yaga in the chicken-legged house in the north of Lunar Isle's town.",
          when = {
            { box = { 2048, 3841, 2174, 3968, 0 } },
          },
        },
        { ["goto"] = "returnToTalkToYaga", when = {} },
      },
      trackerValue = 135,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2151, 3867, 0 }, kind = "npc", name = "LUNAR_ONEIROMANCER" },
          },
          requires = {
            { id = 9083, name = "Seal of passage" },
            { id = 9087, name = "Waking sleep vial" },
          },
          text = "Return to the Oneiromancer with the waking sleep vial.",
          when = {
            {
              all = {
                { box = { 2048, 3841, 2174, 3968, 0 } },
                { has = 9087 },
              },
            },
          },
        },
        {
          ["goto"] = "returnToOneWithPotion",
          when = {
            {
              all = {
                { has = 9087 },
              },
            },
          },
        },
        {
          id = "addToothToPotion",
          when = {
            {
              all = {
                { has = 9082 },
                { has = 9090 },
              },
            },
          },
        },
        {
          id = "grindTooth",
          when = {
            {
              all = {
                { has = 9079 },
                { has = 9090 },
              },
            },
          },
        },
        {
          requires = {
            { id = 9079, name = "Suqah tooth" },
          },
          text = "Pick up the suqah tooth.",
          when = {
            {
              all = {
                { npc = 9079 },
                { has = 9090 },
              },
            },
          },
        },
        {
          highlights = {
            { kind = "npc", name = "LUNAR_SUQKA" },
          },
          text = "Kill the Suqah outside the town for a tooth. You'll also need 4 hides for later, so pick them up.",
          when = {
            {
              all = {
                { has = 9090 },
                { box = { 2048, 3841, 2174, 3968, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "returnToMakePotion",
          when = {
            { has = 9090 },
          },
        },
        {
          id = "addGuamToMarrentill",
          when = {
            { has = 9089 },
          },
        },
        {
          id = "addMarrentil",
          when = {
            { has = 9088 },
          },
        },
        {
          id = "addGuam",
          when = {
            { has = 9085 },
          },
        },
        {
          id = "leaveChickenHouse",
          when = {
            { box = { 2449, 4645, 2453, 4649, 0 } },
          },
        },
        { id = "fillVial", when = {} },
      },
      trackerValue = 140,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2151, 3867, 0 }, kind = "npc", name = "LUNAR_ONEIROMANCER" },
          },
          requires = {
            { id = 9083, name = "Seal of passage" },
            { id = 9084, name = "Lunar staff" },
          },
          text = "Bring the staff to the Oneiromancer in the south east of Lunar Isle.",
          when = {
            {
              all = {
                { box = { 2048, 3841, 2174, 3968, 0 } },
                { has = 9084 },
              },
            },
          },
        },
        {
          ["goto"] = "returnWithStaff",
          when = {
            { has = 9084 },
          },
        },
        {
          id = "useOnEarth",
          when = {
            {
              all = {
                { has = 9093 },
                { box = { 2644, 4820, 2675, 4856, 0 } },
              },
            },
          },
        },
        {
          id = "enterEarthAltar",
          when = {
            { has = 9093 },
          },
        },
        {
          id = "useOnWater",
          when = {
            {
              all = {
                { has = 9092 },
                { box = { 2704, 4820, 2733, 4846, 0 } },
              },
            },
          },
        },
        {
          id = "enterWaterAltar",
          when = {
            { has = 9092 },
          },
        },
        {
          id = "useOnFire",
          when = {
            {
              all = {
                { has = 9091 },
                { box = { 2570, 4815, 2615, 4856, 0 } },
              },
            },
          },
        },
        {
          id = "enterFireAltar",
          when = {
            { has = 9091 },
          },
        },
        {
          id = "useOnAir",
          when = {
            { box = { 2832, 4826, 2855, 4849, 0 } },
          },
        },
        { id = "enterAirAltar", when = {} },
      },
      trackerValue = 145,
    },
    {
      rules = {
        {
          id = "bringItemsToOneiromancer",
          when = {
            {
              all = {
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_HELM" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_CAPE" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_AMULET" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_RING" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_GLOVES" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_TORSO" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_BOOTS" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_TROUSERS" },
              },
            },
          },
        },
        {
          ["goto"] = "gettingClothes",
          when = {
            {
              all = {
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_HELM" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_CAPE" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_AMULET" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_RING" },
              },
            },
          },
        },
        {
          ["goto"] = "gettingRing",
          when = {
            {
              all = {
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_HELM" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_CAPE" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_AMULET" },
              },
            },
          },
        },
        {
          ["goto"] = "gettingAmulet",
          when = {
            {
              all = {
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_HELM" },
                { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_CAPE" },
              },
            },
          },
        },
        {
          ["goto"] = "gettingCape",
          when = {
            { eq = 1, varbit = "LUNAR_PT2_ONEIRO_GIVEN_HELM" },
          },
        },
        { ["goto"] = "makingHelm", when = {} },
      },
      trackerValue = 155,
    },
    {
      rules = {
        {
          id = "useKindlingOnBrazier",
          when = {
            {
              all = {
                { has = 9095 },
                { eq = 1, varbit = "LUNAR_BRAZIER_LIT" },
              },
            },
          },
        },
        {
          id = "lightBrazier",
          when = {
            { has = 9095 },
          },
        },
        { id = "useVialOnKindling", when = {} },
      },
      trackerValue = 160,
    },
    {
      rules = {
        {
          id = "talkToEthereal",
          when = {
            { box = { 1748, 5076, 1771, 5099, 2 } },
          },
        },
        { ["goto"] = "enterDream", when = {} },
      },
      trackerValue = 165,
    },
    {
      rules = {
        {
          id = "talkToEthereal",
          when = {
            {
              all = {
                { box = { 1748, 5076, 1771, 5099, 2 } },
                { eq = 1, varbit = "LUNAR_SPOKEN_CENTRE" },
              },
            },
          },
        },
        {
          id = "doNumberChallenge",
          when = {
            {
              all = {
                { box = { 1780, 5060, 1788, 5068, 2 } },
                { eq = 1, varbit = "LUNAR_NUM_INTRO" },
              },
            },
          },
        },
        {
          id = "doMimicChallenge",
          when = {
            { box = { 1765, 5056, 1774, 5071, 2 } },
          },
        },
        {
          id = "startNumber",
          when = {
            { box = { 1780, 5060, 1788, 5068, 2 } },
          },
        },
        {
          id = "doChanceChallenge",
          when = {
            { box = { 1730, 5059, 1741, 5070, 2 } },
          },
        },
        {
          id = "doMemoryChallenge",
          when = {
            { box = { 1730, 5078, 1741, 5113, 2 } },
          },
        },
        {
          id = "doTreeChallenge",
          when = {
            {
              all = {
                { box = { 1749, 5108, 1770, 5115, 2 } },
                { eq = 1, varbit = "LUNAR_TREE_PLAYING" },
              },
            },
          },
        },
        {
          dialog = { "Ok, let's go!" },
          highlights = {
            { coords = { 1765, 5112, 2 }, kind = "npc", name = "LUNAR_MOON_DREAM_TREES_GAME_MAN" },
          },
          text = "Talk to Ethereal Perceptive to begin. Cut 20 logs and deposit them on the log piles faster than the NPC.",
          when = {
            { box = { 1749, 5108, 1770, 5115, 2 } },
          },
        },
        {
          id = "doRaceChallenge",
          when = {
            {
              all = {
                { box = { 1781, 5078, 1788, 5109, 2 } },
                { eq = 1, varbit = "LUNAR_SKILL_INTRO" },
              },
            },
          },
        },
        {
          id = "startRace",
          when = {
            { box = { 1781, 5078, 1788, 5109, 2 } },
          },
        },
        {
          id = "talkWithEtherealToFight",
          when = {
            {
              all = {
                { box = { 1748, 5076, 1771, 5099, 2 } },
                { gte = 1, varbit = "LUNAR_SKILL_PROG" },
                { gte = 6, varbit = "LUNAR_NUM_PROG" },
                { gte = 5, varbit = "LUNAR_EMOTE_PROG" },
                { gte = 5, varbit = "LUNAR_DICE_PROG" },
                { gte = 1, varbit = "LUNAR_FLOOR_PROG" },
                { gte = 1, varbit = "LUNAR_TREE_PROG" },
              },
            },
          },
        },
        {
          id = "goToTrees",
          when = {
            {
              all = {
                { box = { 1748, 5076, 1771, 5099, 2 } },
                { gte = 1, varbit = "LUNAR_SKILL_PROG" },
                { gte = 6, varbit = "LUNAR_NUM_PROG" },
                { gte = 5, varbit = "LUNAR_EMOTE_PROG" },
                { gte = 5, varbit = "LUNAR_DICE_PROG" },
                { gte = 1, varbit = "LUNAR_FLOOR_PROG" },
              },
            },
          },
        },
        {
          id = "goToMemory",
          when = {
            {
              all = {
                { box = { 1748, 5076, 1771, 5099, 2 } },
                { gte = 1, varbit = "LUNAR_SKILL_PROG" },
                { gte = 6, varbit = "LUNAR_NUM_PROG" },
                { gte = 5, varbit = "LUNAR_EMOTE_PROG" },
                { gte = 5, varbit = "LUNAR_DICE_PROG" },
              },
            },
          },
        },
        {
          id = "goToChance",
          when = {
            {
              all = {
                { box = { 1748, 5076, 1771, 5099, 2 } },
                { gte = 1, varbit = "LUNAR_SKILL_PROG" },
                { gte = 6, varbit = "LUNAR_NUM_PROG" },
                { gte = 5, varbit = "LUNAR_EMOTE_PROG" },
              },
            },
          },
        },
        {
          id = "goToMimic",
          when = {
            {
              all = {
                { box = { 1748, 5076, 1771, 5099, 2 } },
                { gte = 1, varbit = "LUNAR_SKILL_PROG" },
                { gte = 6, varbit = "LUNAR_NUM_PROG" },
              },
            },
          },
        },
        {
          id = "goToNumbers",
          when = {
            {
              all = {
                { box = { 1748, 5076, 1771, 5099, 2 } },
                { gte = 1, varbit = "LUNAR_SKILL_PROG" },
              },
            },
          },
        },
        {
          id = "goToRace",
          when = {
            { box = { 1748, 5076, 1771, 5099, 2 } },
          },
        },
        { ["goto"] = "enterDream", when = {} },
      },
      trackerValue = 170,
    },
    {
      rules = {
        {
          id = "fightMe",
          when = {
            { box = { 1812, 5076, 1840, 5099, 2 } },
          },
        },
        {
          id = "talkWithEtherealToFight",
          when = {
            { box = { 1748, 5076, 1771, 5099, 2 } },
          },
        },
        { ["goto"] = "enterDream", when = {} },
      },
      trackerValue = 175,
    },
    {
      rules = {
        {
          id = "leaveLecturn",
          when = {
            { box = { 1748, 5076, 1771, 5099, 2 } },
          },
        },
        { id = "finishQuest", when = {} },
      },
      trackerValue = 180,
    },
  },
  spec = "1.0",
}
