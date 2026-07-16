return {
  id = "eadgars_ruse",
  title = "Eadgars Ruse",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "EADGAR_QUEST" },
  requirements = {
    quests = {
      { title = "Druidic Ritual" },
      { title = "Troll Stronghold" },
    },
    skills = {
      { boostable = true, level = 31, skill = "Herblore" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "11000 Herblore XP",
      "Ability to use the Trollheim teleport",
      "Ability to use Scrolls of Redirection to Trollheim.",
      "Ability to trade Goutweed to Sanfew for herbs.",
    },
  },
  sections = {
    { steps = { "talkToSanfew" }, name = "Start the quest" },
    {
      requirements = {
        { id = 18788, name = "Climbing boots" },
      },
      steps = { "leaveEadgarsCave", "enterStronghold", "goDownSouthStairs", "talkToCook", "talkToEadgarFromCook" },
      name = "Talk to Burntmeat",
    },
    {
      requirements = {
        { id = 2015, name = "Vodka" },
        { id = 2116, name = "Pineapple chunks" },
        { id = 18788, name = "Climbing boots" },
      },
      steps = { "talkToPete", "useChunksOnParrot", "talkToEadgarWithParrot", "enterStrongholdWithParrot" },
      name = "Get a parrot",
    },
    {
      requirements = {
        { id = 18788, name = "Climbing boots" },
        { id = 1511, name = "Logs", quantity = 2 },
        { id = 590, name = "Tinderbox" },
        { id = 233, name = "Pestle and Mortar" },
        { id = 1947, name = "Grain", quantity = 10 },
        { id = 2138, name = "Raw chicken", quantity = 5 },
        { id = 99, name = "Ranarr potion (unf)" },
      },
      steps = {
        "talkToTegid",
        "talkToEadgarWithItems",
        "pickThistle",
        "lightFire",
        "useThistleOnFire",
        "grindThistle",
        "useGroundThistleOnRanarr",
        "giveTrollPotionToEadgar",
        "enterStrongholdForParrot",
        "leaveStrongholdWithParrot",
      },
      name = "Making a fake man",
    },
    {
      steps = {
        "enterStrongholdWithScarecrow",
        "searchDrawers",
        "goDownToStoreroom",
        "enterStoreroomDoor",
        "getGoutweed",
        "returnToSanfew",
      },
      name = "Get the Goutweed",
    },
  },
  stepDefs = {
    buyClimbingBoots = {
      id = "buyClimbingBoots",
      dialog = { "Can I buy some Climbing boots?", "OK, sounds good." },
      highlights = {
        { coords = { 2820, 3555, 0 }, kind = "npc", name = "DEATH_SHERPA" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 12 },
      },
      text = "Follow the path west of Burthorpe, then go along the path going south. Buy some climbing boots from Tenzing in his hut here.",
    },
    climbOverRocks = {
      id = "climbOverRocks",
      highlights = {
        { coords = { 2856, 3612, 0 }, kind = "object", name = "TROLL_CLIMBINGROCKS" },
      },
      requires = {
        { id = 18788, name = "Climbing boots" },
      },
      text = "Follow the path until you reach some rocks. Climb over them.",
    },
    climbOverStile = {
      id = "climbOverStile",
      highlights = {
        { coords = { 2817, 3563, 0 }, kind = "object", name = "DEATH_FULLSTYLE" },
      },
      text = "Climb over the stile north of Tenzing.",
    },
    enterEadgarCaveWithTrainedParrot = {
      id = "enterEadgarCaveWithTrainedParrot",
      highlights = {
        { coords = { 2893, 3673, 0 }, kind = "object", name = "TROLL_MAD_EADGAR_ENTRANCE" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Return to Eadgar with the parrot.",
    },
    enterEadgarsCaveFromCook = {
      id = "enterEadgarsCaveFromCook",
      highlights = {
        { coords = { 2893, 3673, 0 }, kind = "object", name = "TROLL_MAD_EADGAR_ENTRANCE" },
      },
      text = "Climb to the top of Trollheim and enter Eadgar's cave.",
    },
    enterEadgarsCaveWithItems = {
      id = "enterEadgarsCaveWithItems",
      highlights = {
        { coords = { 2893, 3673, 0 }, kind = "object", name = "TROLL_MAD_EADGAR_ENTRANCE" },
      },
      requires = {
        { name = "Robe" },
        { id = 1947, name = "Grain", quantity = 10 },
        { id = 2138, name = "Raw chicken", quantity = 5 },
        { id = 1511, name = "Logs", quantity = 2 },
        { id = 18788, name = "Climbing boots" },
        { id = 99, name = "Ranarr potion (unf)" },
        { id = 590, name = "Tinderbox" },
        { id = 233, name = "Pestle and Mortar" },
      },
      text = "Bring Eadgar all the listed items. Check the quest log if you're not sure what items you've already handed in.",
    },
    enterEadgarsCaveWithParrot = {
      id = "enterEadgarsCaveWithParrot",
      highlights = {
        { coords = { 2893, 3673, 0 }, kind = "object", name = "TROLL_MAD_EADGAR_ENTRANCE" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
        { id = 18788, name = "Climbing boots" },
      },
      text = "Return the parrot to Eadgar on top of Trollheim.",
    },
    enterEadgarsCaveWithTrollPotion = {
      id = "enterEadgarsCaveWithTrollPotion",
      highlights = {
        { coords = { 2893, 3673, 0 }, kind = "object", name = "TROLL_MAD_EADGAR_ENTRANCE" },
      },
      requires = {
        { id = 3265, name = "Troll potion" },
      },
      text = "Bring Eadgar the troll potion.",
    },
    enterPrisonForParrot = {
      id = "enterPrisonForParrot",
      highlights = {
        { coords = { 2828, 3647, 0 }, kind = "object", name = "TROLL_STRONGHOLD_ENTRANCE" },
      },
      requires = {
        { id = 18788, name = "Climbing boots" },
      },
      text = "Get the parrot from the Troll Stronghold prison.",
    },
    enterPrisonWithParrot = {
      id = "enterPrisonWithParrot",
      highlights = {
        { coords = { 2828, 3647, 0 }, kind = "object", name = "TROLL_STRONGHOLD_ENTRANCE" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
        { id = 18788, name = "Climbing boots" },
      },
      text = "Take the parrot to the Troll Stronghold prison, and hide it in the rack there.",
    },
    enterSecretEntrance = {
      id = "enterSecretEntrance",
      highlights = {
        { coords = { 2828, 3647, 0 }, kind = "object", name = "TROLL_STRONGHOLD_ENTRANCE" },
      },
      text = "Enter the Secret Door to the Troll Stronghold.",
    },
    enterStoreroomDoor = {
      id = "enterStoreroomDoor",
      highlights = {
        { coords = { 2869, 10085, 0 }, kind = "object", name = "EADGAR_STOREROOMDOOR" },
      },
      requires = {
        { id = 3269, name = "Storeroom key" },
      },
      text = "Enter the storeroom.",
    },
    enterStronghold = {
      id = "enterStronghold",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      text = "Enter the Troll Stronghold.",
    },
    enterStrongholdForParrot = {
      id = "enterStrongholdForParrot",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      substeps = {
        { id = "leaveEadgarsCaveForParrot" },
        { id = "goDownNorthStairsForParrot" },
        { id = "goDownToPrisonForParrot" },
        { id = "enterPrisonForParrot" },
        { id = "getParrotFromRack" },
      },
      text = "Get the parrot from the Troll Stronghold prison.",
    },
    enterStrongholdWithParrot = {
      id = "enterStrongholdWithParrot",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      substeps = {
        { id = "leaveEadgarsCaveWithParrot" },
        { id = "goDownNorthStairsWithParrot" },
        { id = "goDownToPrisonWithParrot" },
        { id = "parrotOnRack" },
        { id = "enterPrisonWithParrot" },
      },
      text = "Take the parrot to the Troll Stronghold prison, and hide it in the rack there.",
    },
    enterStrongholdWithScarecrow = {
      id = "enterStrongholdWithScarecrow",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      requires = {
        { id = 3268, name = "Fake man" },
      },
      substeps = {
        { id = "leaveEadgarsCaveWithScarecrow" },
        { id = "goDownSouthStairsWithScarecrow" },
        { id = "talkToCookWithScarecrow" },
        { id = "talkToBurntmeat" },
      },
      text = "Take the fake man to Burntmeat.",
    },
    exitStrongholdFromCook = {
      id = "exitStrongholdFromCook",
      highlights = {
        { coords = { 2838, 10091, 2 }, kind = "object", name = "TROLL_STRONGHOLD_TOP_EXIT_LEFT" },
      },
      text = "Leave the Stronghold.",
    },
    freeEadgar = {
      id = "freeEadgar",
      highlights = {
        { coords = { 2832, 10082, 0 }, kind = "object", name = "TROLL_CELLDOOR_EADGAR" },
      },
      text = "Unlock Eadgar's cell.",
    },
    getCoinsOrBoots = { id = "getCoinsOrBoots", text = "Get some climbing boots or 12 coins." },
    getGoutweed = {
      id = "getGoutweed",
      highlights = {
        { coords = { 2857, 10074, 0 }, kind = "object", name = "EADGAR_CRATE_GOUTWEED" },
      },
      text = "Search the goutweed crates for goutweed. You'll need to avoid the troll guards or you'll be kicked out and take damage.",
    },
    getParrotFromRack = {
      id = "getParrotFromRack",
      highlights = {
        { coords = { 2829, 10097, 0 }, kind = "object", name = "EADGAR_RACK" },
      },
      text = "Get the parrot from the rack in the prison.",
    },
    giveTrollPotionToEadgar = {
      id = "giveTrollPotionToEadgar",
      highlights = {
        { coords = { 2891, 10086, 2 }, kind = "npc", name = "TROLL_EADGAR" },
      },
      requires = {
        { id = 3265, name = "Troll potion" },
      },
      substeps = {
        { id = "enterEadgarsCaveWithTrollPotion" },
      },
      text = "Bring Eadgar the troll potion.",
    },
    goDownNorthStairsForParrot = {
      id = "goDownNorthStairsForParrot",
      highlights = {
        { coords = { 2844, 10109, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Get the parrot from the Troll Stronghold prison.",
    },
    goDownNorthStairsWithParrot = {
      id = "goDownNorthStairsWithParrot",
      highlights = {
        { coords = { 2844, 10109, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Take the parrot to the Troll Stronghold prison, and hide it in the rack there.",
    },
    goDownSouthStairs = {
      id = "goDownSouthStairs",
      highlights = {
        { coords = { 2844, 10052, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Go down the south staircase.",
    },
    goDownSouthStairsWithScarecrow = {
      id = "goDownSouthStairsWithScarecrow",
      highlights = {
        { coords = { 2844, 10052, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      requires = {
        { id = 3268, name = "Fake man" },
      },
      text = "Take the fake man to Burntmeat.",
    },
    goDownToPrisonForParrot = {
      id = "goDownToPrisonForParrot",
      highlights = {
        { coords = { 2853, 10108, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Get the parrot from the Troll Stronghold prison.",
    },
    goDownToPrisonWithParrot = {
      id = "goDownToPrisonWithParrot",
      highlights = {
        { coords = { 2853, 10108, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Take the parrot to the Troll Stronghold prison, and hide it in the rack there.",
    },
    goDownToStoreroom = {
      id = "goDownToStoreroom",
      highlights = {
        { coords = { 2852, 10061, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Go down to the storeroom from the Troll Stronghold kitchen.",
    },
    goUpStairsPrison = {
      id = "goUpStairsPrison",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Go up the stairs from the prison.",
    },
    goUpToSanfew = {
      id = "goUpToSanfew",
      highlights = {
        { coords = { 2899, 3429, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Talk to Sanfew upstairs in the Taverley herblore store.",
    },
    goUpToTopFloorStrongholdFromCook = {
      id = "goUpToTopFloorStrongholdFromCook",
      highlights = {
        { coords = { 2843, 10052, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Go up to the next floor of the Stronghold.",
    },
    goUpToTopFloorWithParrot = {
      id = "goUpToTopFloorWithParrot",
      highlights = {
        { coords = { 2843, 10109, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Return to Eadgar with the parrot.",
    },
    grindThistle = {
      id = "grindThistle",
      requires = {
        { id = 233, name = "Pestle and Mortar" },
        { id = 3263, name = "Dried thistle" },
      },
      text = "Use the pestle and mortar on the dried thistle",
    },
    leaveEadgarsCave = {
      id = "leaveEadgarsCave",
      highlights = {
        { coords = { 2893, 10073, 2 }, kind = "object", name = "TROLL_MAD_EADGAR_EXIT" },
      },
      text = "Leave Eadgar's cave.",
    },
    leaveEadgarsCaveForParrot = {
      id = "leaveEadgarsCaveForParrot",
      highlights = {
        { coords = { 2893, 10073, 2 }, kind = "object", name = "TROLL_MAD_EADGAR_EXIT" },
      },
      text = "Get the parrot from the Troll Stronghold prison.",
    },
    leaveEadgarsCaveForThistle = {
      id = "leaveEadgarsCaveForThistle",
      dialog = { "No thanks, Eadgar." },
      highlights = {
        { coords = { 2893, 10073, 2 }, kind = "object", name = "TROLL_MAD_EADGAR_EXIT" },
      },
      requires = {
        { id = 99, name = "Ranarr potion (unf)" },
      },
      text = "Go pick a troll thistle from outside Eadgar's cave.",
    },
    leaveEadgarsCaveWithParrot = {
      id = "leaveEadgarsCaveWithParrot",
      dialog = { "No thanks, Eadgar." },
      highlights = {
        { coords = { 2893, 10073, 2 }, kind = "object", name = "TROLL_MAD_EADGAR_EXIT" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Take the parrot to the Troll Stronghold prison.",
    },
    leaveEadgarsCaveWithScarecrow = {
      id = "leaveEadgarsCaveWithScarecrow",
      dialog = { "No thanks, Eadgar." },
      highlights = {
        { coords = { 2893, 10073, 2 }, kind = "object", name = "TROLL_MAD_EADGAR_EXIT" },
      },
      requires = {
        { id = 3268, name = "Fake man" },
      },
      text = "Take the fake man to Burntmeat.",
    },
    leavePrisonWithParrot = {
      id = "leavePrisonWithParrot",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Return to Eadgar with the parrot.",
    },
    leaveStrongholdWithParrot = {
      id = "leaveStrongholdWithParrot",
      highlights = {
        { coords = { 2838, 10091, 2 }, kind = "object", name = "TROLL_STRONGHOLD_TOP_EXIT_LEFT" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      substeps = {
        { id = "leavePrisonWithParrot" },
        { id = "goUpToTopFloorWithParrot" },
        { id = "leaveStrongholdWithParrot" },
        { id = "enterEadgarCaveWithTrainedParrot" },
        { id = "talkToEadgarWithTrainedParrot" },
      },
      text = "Return to Eadgar with the parrot.",
    },
    lightFire = {
      id = "lightFire",
      requires = {
        { id = 1511, name = "Logs" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Light a fire then use the troll thistle on it.",
    },
    parrotOnRack = {
      id = "parrotOnRack",
      highlights = {
        { coords = { 2829, 10097, 0 }, kind = "object", name = "EADGAR_RACK" },
        { id = 3266, kind = "item" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Use the parrot on a rack in the prison.",
    },
    pickThistle = {
      id = "pickThistle",
      highlights = {
        { coords = { 2887, 3675, 0 }, kind = "npc", name = "EADGAR_TROLL_THISTLE" },
      },
      requires = {
        { id = 99, name = "Ranarr potion (unf)" },
        { id = 1511, name = "Logs" },
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        { id = "leaveEadgarsCaveForThistle" },
      },
      text = "Go pick a troll thistle from outside Eadgar's cave.",
    },
    returnToSanfew = {
      id = "returnToSanfew",
      dialog = { "Ask general questions." },
      highlights = {
        { coords = { 2899, 3429, 1 }, kind = "npc", name = "SANFEW" },
      },
      requires = {
        { id = 3261, name = "Goutweed" },
      },
      substeps = {
        { id = "returnUpToSanfew" },
      },
      text = "If you wish to do Dream Mentor or Dragon Slayer II, grab two more goutweed. Afterwards, return to Sanfew upstairs in the Taverley herblore store.",
    },
    returnUpToSanfew = {
      id = "returnUpToSanfew",
      highlights = {
        { coords = { 2899, 3429, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      requires = {
        { id = 3261, name = "Goutweed" },
      },
      text = "If you wish to do Dream Mentor or Dragon Slayer II, grab two more goutweed. Afterwards, return to Sanfew upstairs in the Taverley herblore store.",
    },
    searchDrawers = {
      id = "searchDrawers",
      highlights = {
        { coords = { 2853, 10050, 1 }, kind = "object", name = "EADGAR_KITCHEN_DRAWERS" },
        { kind = "object", name = "EADGAR_KITCHEN_DRAWERS_OPEN" },
      },
      text = "Search the kitchen drawers south east of Burntmeat.",
    },
    talkToBurntmeat = {
      id = "talkToBurntmeat",
      dialog = { "So, where can I get some goutweed?" },
      highlights = {
        { coords = { 2845, 10057, 1 }, kind = "npc", name = "EADGAR_TROLL_CHIEF_COOK" },
      },
      text = "Talk to Burntmeat in the Troll Stronghold kitchen.",
    },
    talkToCook = {
      id = "talkToCook",
      highlights = {
        { coords = { 2845, 10057, 1 }, kind = "npc", name = "EADGAR_TROLL_CHIEF_COOK" },
      },
      text = "Talk to Burntmeat.",
    },
    talkToCookWithScarecrow = {
      id = "talkToCookWithScarecrow",
      highlights = {
        { coords = { 2845, 10057, 1 }, kind = "npc", name = "EADGAR_TROLL_CHIEF_COOK" },
      },
      requires = {
        { id = 3268, name = "Fake man" },
      },
      text = "Take the fake man to Burntmeat.",
    },
    talkToEadgarFromCook = {
      id = "talkToEadgarFromCook",
      highlights = {
        { coords = { 2891, 10086, 2 }, kind = "npc", name = "TROLL_EADGAR" },
      },
      substeps = {
        { id = "goUpToTopFloorStrongholdFromCook" },
        { id = "exitStrongholdFromCook" },
        { id = "enterEadgarsCaveFromCook" },
      },
      text = "Talk to Eadgar in his cave on top of Trollheim.",
    },
    talkToEadgarWithItems = {
      id = "talkToEadgarWithItems",
      highlights = {
        { coords = { 2891, 10086, 2 }, kind = "npc", name = "TROLL_EADGAR" },
      },
      requires = {
        { name = "Robe" },
        { id = 1947, name = "Grain", quantity = 10 },
        { id = 2138, name = "Raw chicken", quantity = 5 },
        { id = 1511, name = "Logs", quantity = 2 },
        { id = 18788, name = "Climbing boots" },
        { id = 99, name = "Ranarr potion (unf)" },
        { id = 590, name = "Tinderbox" },
        { id = 233, name = "Pestle and Mortar" },
      },
      substeps = {
        { id = "enterEadgarsCaveWithItems" },
      },
      text = "Bring Eadgar all the listed items. Check the quest log if you're not sure what items you've already handed in.",
    },
    talkToEadgarWithParrot = {
      id = "talkToEadgarWithParrot",
      highlights = {
        { coords = { 2891, 10086, 2 }, kind = "npc", name = "TROLL_EADGAR" },
      },
      substeps = {
        { id = "enterEadgarsCaveWithParrot" },
      },
      text = "Return the parrot to Eadgar on top of Trollheim.",
    },
    talkToEadgarWithTrainedParrot = {
      id = "talkToEadgarWithTrainedParrot",
      highlights = {
        { coords = { 2891, 10086, 2 }, kind = "npc", name = "TROLL_EADGAR" },
      },
      requires = {
        { id = 3266, name = "Drunk parrot" },
      },
      text = "Return to Eadgar with the parrot.",
    },
    talkToPete = {
      id = "talkToPete",
      dialog = { "No thanks, Eadgar.", "What do you feed them?", "When did you add it?" },
      highlights = {
        { coords = { 2612, 3285, 0 }, kind = "npc", name = "EADGAR_ZOO_KEEPER_AVIARY" },
      },
      requires = {
        { id = 2116, name = "Pineapple chunks" },
        { id = 2015, name = "Vodka" },
      },
      substeps = {
        { id = "talkToPeteAboutAlcohol" },
        { id = "talkToPeteAboutPineapple" },
        { id = "useVodkaOnChunks" },
      },
      text = "Travel to Ardougne Zoo and talk to Parroty Pete. Ask him both question 2 and 3, then use the vodka on the pineapple chunks.",
    },
    talkToPeteAboutAlcohol = {
      id = "talkToPeteAboutAlcohol",
      dialog = { "When did you add it?" },
      highlights = {
        { coords = { 2612, 3285, 0 }, kind = "npc", name = "EADGAR_ZOO_KEEPER_AVIARY" },
      },
      requires = {
        { id = 2116, name = "Pineapple chunks" },
        { id = 2015, name = "Vodka" },
      },
      text = "Travel to Ardougne Zoo and talk to Parroty Pete. Ask him question 2 then use the vodka on the pineapple chunks.",
    },
    talkToPeteAboutPineapple = {
      id = "talkToPeteAboutPineapple",
      dialog = { "What do you feed them?" },
      highlights = {
        { coords = { 2612, 3285, 0 }, kind = "npc", name = "EADGAR_ZOO_KEEPER_AVIARY" },
      },
      requires = {
        { id = 2116, name = "Pineapple chunks" },
        { id = 2015, name = "Vodka" },
      },
      text = "Travel to Ardougne Zoo and talk to Parroty Pete. Ask him question 3 then use the vodka on the pineapple chunks.",
    },
    talkToSanfew = {
      id = "talkToSanfew",
      dialog = { "Ask general questions.", "Have you any more work for me, to help reclaim the circle?", "I'll do it.", "Yes." },
      highlights = {
        { coords = { 2899, 3429, 1 }, kind = "npc", name = "SANFEW" },
      },
      substeps = {
        { id = "goUpToSanfew" },
      },
      text = "Talk to Sanfew upstairs in the Taverley herblore store.",
    },
    talkToTegid = {
      id = "talkToTegid",
      dialog = { "Sanfew won't be happy..." },
      highlights = {
        { coords = { 2910, 3417, 0 }, kind = "npc", name = "EADGAR_DRUID_WASHING" },
      },
      requires = {
        { name = "Robe" },
        { id = 1947, name = "Grain", quantity = 10 },
        { id = 2138, name = "Raw chicken", quantity = 5 },
        { id = 1511, name = "Logs", quantity = 2 },
        { id = 18788, name = "Climbing boots" },
        { id = 99, name = "Ranarr potion (unf)" },
        { id = 590, name = "Tinderbox" },
        { id = 233, name = "Pestle and Mortar" },
      },
      text = "Talk to Tegid in the south of Taverley for a dirty robe. Once you have it, return to Eadgar with all the items he needs.",
    },
    travelToTenzing = {
      id = "travelToTenzing",
      highlights = {
        { coords = { 2820, 3555, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "getCoinsOrBoots" },
        { id = "buyClimbingBoots" },
      },
      text = "Follow the path west of Burthorpe, then go along the path going south.",
    },
    useChunksOnParrot = {
      id = "useChunksOnParrot",
      highlights = {
        { coords = { 2611, 3287, 0 }, kind = "object", name = "EADGAR_AVIARY_WALL_HATCH" },
        { id = 3270, kind = "item" },
      },
      requires = {
        { id = 3270, name = "Alco-chunks" },
      },
      text = "Use the alco-chunks on the aviary hatch of the parrot cage.",
    },
    useGroundThistleOnRanarr = {
      id = "useGroundThistleOnRanarr",
      requires = {
        { id = 3264, name = "Ground thistle" },
        { id = 99, name = "Ranarr potion (unf)" },
      },
      text = "Use the ground thistle on a ranarr potion (unf)",
    },
    useThistleOnFire = {
      id = "useThistleOnFire",
      highlights = {
        { kind = "object", name = "FIRE" },
      },
      requires = {
        { id = 3262, name = "Troll thistle" },
      },
      substeps = {
        { id = "useThistleOnTrollFire" },
      },
      text = "Use the troll thistle on the fire.",
    },
    useThistleOnTrollFire = {
      id = "useThistleOnTrollFire",
      highlights = {
        { coords = { 2849, 3678, 0 }, kind = "object", name = "TROLL_STRONGHOLD_CAMP_FIRE" },
      },
      requires = {
        { id = 3262, name = "Troll thistle" },
      },
      text = "Use the troll thistle on one of the fire outside the Troll Stronghold.",
    },
    useVodkaOnChunks = {
      id = "useVodkaOnChunks",
      requires = {
        { id = 2116, name = "Pineapple chunks" },
        { id = 2015, name = "Vodka" },
      },
      text = "Use vodka on your pineapple chunks",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToSanfew",
          when = {
            { box = { 2893, 3423, 2903, 3433, 1 } },
          },
        },
        { id = "goUpToSanfew", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          dialog = { "I need to find some goutweed." },
          highlights = {
            { coords = { 2891, 10086, 2 }, kind = "npc", name = "TROLL_EADGAR" },
          },
          text = "Talk to Eadgar.",
          when = {
            {
              all = {
                { box = { 2884, 10074, 2901, 10091, 2 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2893, 3673, 0 }, kind = "object", name = "TROLL_MAD_EADGAR_ENTRANCE" },
          },
          text = "Climb to the top of Trollheim and enter Eadgar's cave.",
          when = {
            {
              all = {
                { box = { 2836, 3651, 2934, 3773, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2838, 10091, 2 }, kind = "object", name = "TROLL_STRONGHOLD_TOP_EXIT_LEFT" },
          },
          text = "Leave the Stronghold.",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2843, 10109, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
          },
          text = "Go up to the next floor of the Stronghold.",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "goUpStairsPrison",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { has = 3137 },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "enterSecretEntrance",
          when = {
            { box = { 2822, 3613, 2896, 3646, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        {
          id = "buyClimbingBoots",
          when = {
            { has = 995, quantity = 12 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "leaveEadgarsCave",
          when = {
            { box = { 2884, 10074, 2901, 10091, 2 } },
          },
        },
        {
          id = "enterStronghold",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "goDownSouthStairs",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          id = "talkToCook",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpStairsPrison",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "enterSecretEntrance",
          when = {
            { box = { 2822, 3613, 2896, 3646, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        {
          id = "buyClimbingBoots",
          when = {
            { has = 995, quantity = 12 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          dialog = { "I need to find some goutweed." },
          highlights = {
            { coords = { 2891, 10086, 2 }, kind = "npc", name = "TROLL_EADGAR" },
          },
          text = "Talk to Eadgar.",
          when = {
            {
              all = {
                { box = { 2884, 10074, 2901, 10091, 2 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2893, 3673, 0 }, kind = "object", name = "TROLL_MAD_EADGAR_ENTRANCE" },
          },
          text = "Climb to the top of Trollheim and enter Eadgar's cave.",
          when = {
            {
              all = {
                { box = { 2836, 3651, 2934, 3773, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2838, 10091, 2 }, kind = "object", name = "TROLL_STRONGHOLD_TOP_EXIT_LEFT" },
          },
          text = "Leave the Stronghold.",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2843, 10109, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
          },
          text = "Go up to the next floor of the Stronghold.",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "goUpStairsPrison",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { eq = 1, varbit = "TROLL_FREED_EADGAR" },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
                { has = 3137 },
              },
            },
          },
        },
        {
          id = "freeEadgar",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "enterSecretEntrance",
          when = {
            { box = { 2822, 3613, 2896, 3646, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        {
          id = "buyClimbingBoots",
          when = {
            { has = 995, quantity = 12 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToEadgarFromCook",
          when = {
            { box = { 2884, 10074, 2901, 10091, 2 } },
          },
        },
        {
          id = "enterEadgarsCaveFromCook",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "exitStrongholdFromCook",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          id = "goUpToTopFloorStrongholdFromCook",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpStairsPrison",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "enterSecretEntrance",
          when = {
            { box = { 2822, 3613, 2896, 3646, 0 } },
          },
        },
        {
          id = "climbOverRocks",
          when = {
            {
              all = {
                { has = 18788 },
                {
                  any = {
                    { box = { 2814, 3563, 2823, 3593, 0 } },
                    { box = { 2824, 3589, 2831, 3599, 0 } },
                    { box = { 2832, 3595, 2836, 3603, 0 } },
                    { box = { 2837, 3601, 2843, 3607, 0 } },
                    { box = { 2844, 3607, 2876, 3611, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbOverStile",
          when = {
            {
              all = {
                { has = 18788 },
                { box = { 2814, 3553, 2822, 3562, 0 } },
              },
            },
          },
        },
        {
          id = "travelToTenzing",
          when = {
            { has = 18788 },
          },
        },
        { id = "getCoinsOrBoots", when = {} },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          id = "talkToEadgarWithParrot",
          when = {
            {
              all = {
                { has = 3266 },
                { box = { 2884, 10074, 2901, 10091, 2 } },
              },
            },
          },
        },
        {
          id = "enterEadgarsCaveWithParrot",
          when = {
            { has = 3266 },
          },
        },
        {
          id = "useChunksOnParrot",
          when = {
            { has = 3270 },
          },
        },
        {
          id = "useVodkaOnChunks",
          when = {
            {
              all = {
                {
                  all = {
                    { dialog = "Just recently." },
                  },
                  once = true,
                },
                {
                  all = {
                    { dialog = "fruit and grain mostly" },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToPeteAboutAlcohol",
          when = {
            {
              all = {
                { dialog = "fruit and grain mostly" },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToPeteAboutPineapple",
          when = {
            {
              all = {
                { dialog = "Just recently." },
              },
              once = true,
            },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "enterStrongholdWithParrot",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "goDownNorthStairsWithParrot",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          id = "goDownToPrisonWithParrot",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "parrotOnRack",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "leaveEadgarsCaveWithParrot",
          when = {
            { box = { 2884, 10074, 2901, 10091, 2 } },
          },
        },
        { id = "enterPrisonWithParrot", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "talkToEadgarWithItems",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2884, 10074, 2901, 10091, 2 } },
              },
            },
          },
        },
        {
          id = "enterEadgarsCaveWithItems",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToTegid", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToEadgarWithItems",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2884, 10074, 2901, 10091, 2 } },
              },
            },
          },
        },
        {
          id = "enterEadgarsCaveWithItems",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToTegid", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "giveTrollPotionToEadgar",
          when = {
            {
              all = {
                { has = 3265 },
                { box = { 2884, 10074, 2901, 10091, 2 } },
              },
            },
          },
        },
        {
          id = "enterEadgarsCaveWithTrollPotion",
          when = {
            { has = 3265 },
          },
        },
        {
          id = "useGroundThistleOnRanarr",
          when = {
            { has = 3264 },
          },
        },
        {
          id = "grindThistle",
          when = {
            { has = 3263 },
          },
        },
        {
          id = "useThistleOnFire",
          when = {
            {
              all = {
                { has = 3262 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "lightFire",
          when = {
            {
              all = {
                { has = 1511 },
                { has = 590 },
                { has = 3262 },
              },
            },
          },
        },
        {
          id = "useThistleOnTrollFire",
          when = {
            { has = 3262 },
          },
        },
        {
          id = "leaveEadgarsCaveForThistle",
          when = {
            { box = { 2884, 10074, 2901, 10091, 2 } },
          },
        },
        { id = "pickThistle", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "enterStrongholdForParrot",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "goDownNorthStairsForParrot",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          id = "goDownToPrisonForParrot",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "getParrotFromRack",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "leaveEadgarsCaveForParrot",
          when = {
            { box = { 2884, 10074, 2901, 10091, 2 } },
          },
        },
        { id = "enterPrisonForParrot", when = {} },
      },
      trackerValue = 85,
    },
    {
      rules = {
        {
          id = "talkToEadgarWithTrainedParrot",
          when = {
            { box = { 2884, 10074, 2901, 10091, 2 } },
          },
        },
        {
          id = "enterEadgarCaveWithTrainedParrot",
          when = {
            { box = { 2836, 3651, 2934, 3773, 0 } },
          },
        },
        {
          id = "leaveStrongholdWithParrot",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          id = "goUpToTopFloorWithParrot",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "leavePrisonWithParrot",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        { id = "enterEadgarCaveWithTrainedParrot", when = {} },
      },
      trackerValue = 86,
    },
    {
      rules = {
        {
          id = "leaveEadgarsCaveWithScarecrow",
          when = {
            { box = { 2884, 10074, 2901, 10091, 2 } },
          },
        },
        {
          id = "goDownSouthStairsWithScarecrow",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        {
          id = "talkToCookWithScarecrow",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpStairsPrison",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        { id = "enterStrongholdWithScarecrow", when = {} },
      },
      trackerValue = 87,
    },
    {
      rules = {
        {
          id = "returnToSanfew",
          when = {
            {
              all = {
                { box = { 2893, 3423, 2903, 3433, 1 } },
                { has = 3261 },
              },
            },
          },
        },
        {
          id = "returnUpToSanfew",
          when = {
            { has = 3261 },
          },
        },
        {
          id = "getGoutweed",
          when = {
            {
              all = {
                { box = { 2850, 10063, 2870, 10093, 0 } },
                { has = 3269 },
              },
            },
          },
        },
        {
          id = "goDownToStoreroom",
          when = {
            { has = 3269 },
          },
        },
        {
          id = "searchDrawers",
          when = {
            {
              all = {
                { dialog = "That's some well-guarded secret alright" },
              },
              once = true,
            },
          },
        },
        { id = "talkToBurntmeat", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "returnToSanfew",
          when = {
            {
              all = {
                { box = { 2893, 3423, 2903, 3433, 1 } },
                { has = 3261 },
              },
            },
          },
        },
        {
          id = "returnUpToSanfew",
          when = {
            { has = 3261 },
          },
        },
        {
          id = "getGoutweed",
          when = {
            { box = { 2850, 10063, 2870, 10093, 0 } },
          },
        },
        { id = "goDownToStoreroom", when = {} },
      },
      trackerValue = 100,
    },
  },
  spec = "1.0",
}
