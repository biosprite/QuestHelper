return {
  id = "mournings_end_part_i",
  title = "Mournings End Part I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MOURNING_QUEST" },
  requirements = {
    quests = {
      { title = "Roving Elves" },
      { title = "Big Chompy Bird Hunting" },
      { title = "Sheep Herder" },
    },
    skills = {
      { level = 60, skill = "Ranged" },
      { level = 50, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { id = 948, name = "Bear fur" },
    { id = 950, name = "Silk", quantity = 2 },
    { id = 1763, name = "Red dye" },
    { id = 1765, name = "Yellow dye" },
    { id = 1767, name = "Blue dye" },
    { id = 1771, name = "Green dye" },
    { id = 1929, name = "Bucket of water" },
    { id = 314, name = "Feather" },
    { id = 1984, name = "Rotten apple" },
    { id = 2217, name = "Toad crunchies (can be Premade t'd crunch)" },
    { id = 1513, name = "Magic logs" },
    { id = 1741, name = "Leather" },
    { id = 2871, name = "Ogre bellows" },
    { id = 3221, name = "Barrel of coal tar + 10-20 coal, or a barrel of naphtha" },
  },
  recommended = {
    items = {
      { id = 9083, name = "Teleport to the Outpost. Necklace of passage (The Outpost [2])" },
      {
        id = 11762,
        name = "Teleport to Taverley. Taverley Teleport, Games necklace (Burthorpe. [1])",
      },
      { name = "Lletya teleport. Teleport crystal" },
      { id = 42609, name = "West ardougne teleport", quantity = 3 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "40000 Thieving XP", "25000 Hitpoints XP", "1 x Elven Teleport Crystal", "Access to the Mourner HQ" },
  },
  sections = {
    { steps = { "topStep", "talkToArianwyn" }, name = "Starting off" },
    {
      requirements = {
        { id = 9083, name = "Teleport to the Outpost. Necklace of passage (The Outpost [2])" },
        {
          id = 11762,
          name = "Teleport to Taverley. Taverley Teleport, Games necklace (Burthorpe. [1])",
        },
      },
      steps = { "killMourner", "pickUpLoot" },
      name = "Get Mourner's outfit",
    },
    {
      requirements = {
        { id = 1929, name = "Bucket of water" },
        { id = 6064, name = "Bloody mourner top" },
      },
      recommended = {
        {
          id = 11762,
          name = "Teleport to Taverley. Taverley Teleport, Games necklace (Burthorpe. [1])",
        },
        { name = "Lletya teleport. Teleport crystal" },
      },
      steps = { "searchLaundry", "useSoapOnTop" },
      name = "Clean Mourner top",
    },
    {
      requirements = {
        { id = 948, name = "Bear fur" },
        { id = 950, name = "Silk", quantity = 2 },
        { name = "Ripped mourner trousers" },
      },
      recommended = {
        { name = "Lletya teleport. Teleport crystal" },
      },
      steps = { "talkToOronwen" },
      name = "Repair Mourner trousers",
    },
    {
      requirements = {
        { name = "Full mourners' outfit" },
        { id = 6071, name = "Mourner letter" },
        { id = 314, name = "Feather" },
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
      },
      recommended = {
        { id = 42609, name = "West ardougne teleport" },
      },
      steps = {
        "enterMournerBase",
        "enterBasement",
        "talkToEssyllt",
        "talkToGnome",
        "useFeatherOnGnome",
        "talkToGnomeWithItems",
        "releaseGnome",
        "giveGnomeItems",
        "askAboutToads",
      },
      name = "Infiltrate the Mourners",
    },
    {
      requirements = {
        { name = "Full mourners' outfit" },
        { id = 6082, name = "Fixed device" },
        { id = 2871, name = "Ogre bellows" },
        { id = 1763, name = "Red dye" },
        { id = 1765, name = "Yellow dye" },
        { id = 1771, name = "Green dye" },
        { id = 1767, name = "Blue dye" },
      },
      steps = { "getToads", "dyeSheep", "enterBaseAfterSheep", "enterBasementAfterSheep", "talkToEssylltAfterSheep" },
      name = "Dye the sheep",
    },
    {
      requirements = {
        { name = "Barrel of coal tar + 10-20 coal, or a barrel of naphtha" },
        { name = "Full mourners' outfit" },
      },
      recommended = {
        { id = 42609, name = "West ardougne teleport" },
        { name = "Lletya teleport. Teleport crystal" },
      },
      steps = {
        "pickUpRottenApple",
        "talkToElena",
        "pickUpBarrel",
        "useBarrelOnPile",
        "useApplesOnPress",
        "getNaphtha",
        "useNaphthaOnBarrel",
        "useSieveOnBarrel",
        "cookNaphtha",
        "usePowderOnFood1",
        "usePowderOnFood2",
        "talkToEssylltAfterPoison",
      },
      name = "Poison the citizens",
    },
    { steps = { "returnToArianwyn" }, name = "Report back to Arianwyn" },
  },
  shared = {
    cleanTopSteps = {
      rules = {
        {
          id = "useSoapOnTop",
          when = {
            { has = 6072 },
          },
        },
        { id = "searchLaundry", when = {} },
      },
    },
    enterMournerHQ = {
      rules = {
        {
          id = "talkToEssyllt",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerBase", when = {} },
      },
    },
    getItems = {
      rules = {
        {
          id = "pickUpLoot",
          when = {
            {
              any = {
                { npc = 6064 },
                { npc = 6069 },
                { npc = 6068 },
                { npc = 6070 },
                { UNSUPPORTED = true },
                { npc = 1506 },
                { npc = 6071 },
              },
            },
          },
        },
        { id = "killMourner", when = {} },
      },
    },
    repairTrousersSteps = {
      rules = {
        { id = "talkToOronwen", when = {} },
      },
    },
  },
  stepDefs = {
    askAboutToads = {
      id = "askAboutToads",
      highlights = {
        { coords = { 2035, 4630, 0 }, kind = "npc", name = "MOURNER_HIDEOUT_GNOME_HEAD" },
      },
      text = "Ask the gnome about ammo.",
    },
    cookNaphtha = {
      id = "cookNaphtha",
      highlights = {
        { coords = { 2970, 3210, 0 }, kind = "object", name = "CARNILLEANRANGE" },
      },
      requires = {
        { id = 6096, name = "Toxic naphtha" },
      },
      text = "Cook the toxic naphtha on a range. DO NOT USE IT ON A FIRE, and MAKE SURE TO HAVE TWO FREE INVENTORY SPACES.",
    },
    dyeSheep = {
      id = "dyeSheep",
      substeps = {
        {
          requires = {
            { id = 6092, name = "Green toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a green toad to the fixed device.",
        },
        {
          requires = {
            { id = 6091, name = "Yellow toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a yellow toad to the fixed device.",
        },
        {
          requires = {
            { id = 6089, name = "Blue toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a blue toad to the fixed device.",
        },
        {
          requires = {
            { id = 6090, name = "Red toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a red toad to the fixed device.",
        },
        {
          highlights = {
            { coords = { 2562, 3390, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_3" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a blue sheep north of Ardougne.",
        },
        {
          highlights = {
            { coords = { 2621, 3368, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_2" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a green sheep north of Ardougne.",
        },
        {
          highlights = {
            { coords = { 2611, 3344, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_1" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a shoot the red toad at a red sheep north of Ardougne.",
        },
        {
          highlights = {
            { coords = { 2610, 3391, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_4" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a yellow sheep north of Ardougne.",
        },
      },
      text = "Dye each colour of sheep north of Ardougne by using the dyed toads on the fixed device and select Aim and Fire from your combat options to fire.",
    },
    enterBaseAfterSheep = {
      id = "enterBaseAfterSheep",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6069, name = "Mourner boots" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6070, name = "Mourner cloak" },
      },
      text = "Equip the full mourners outfit and enter the Mourners' Headquarters in West Ardougne.",
    },
    enterBasement = {
      id = "enterBasement",
      highlights = {
        { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
      },
      text = "Go down the trapdoor in the north west corner of the HQ.",
    },
    enterBasementAfterSheep = {
      id = "enterBasementAfterSheep",
      highlights = {
        { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
      },
      text = "Go down the trapdoor in the north west corner of the HQ.",
    },
    enterBasementForGnome = {
      id = "enterBasementForGnome",
      highlights = {
        { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
      },
      requires = {
        { id = 314, name = "Feather" },
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
      },
      text = "Go down the trapdoor in the north west corner of the HQ.",
    },
    enterMournerBase = {
      id = "enterMournerBase",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 314, name = "Feather" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6069, name = "Mourner boots" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6070, name = "Mourner cloak" },
        { id = 6071, name = "Mourner letter" },
      },
      substeps = {
        { id = "enterMournerBaseNoPass" },
      },
      text = "Equip the full mourners outfit and enter the Mourners' Headquarters in West Ardougne.",
    },
    enterMournerBaseAfterPoison = {
      id = "enterMournerBaseAfterPoison",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6069, name = "Mourner boots" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6070, name = "Mourner cloak" },
      },
      text = "Return to Essyllt in the Mourner HQ basement.",
    },
    enterMournerBaseForGnome = {
      id = "enterMournerBaseForGnome",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 314, name = "Feather" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6069, name = "Mourner boots" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6070, name = "Mourner cloak" },
      },
      text = "Equip the full mourners outfit and enter the Mourners' Headquarters in West Ardougne.",
    },
    enterMournerBaseNoPass = {
      id = "enterMournerBaseNoPass",
      highlights = {
        { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
      },
      requires = {
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 314, name = "Feather" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
        { id = 1506, name = "Gas mask" },
        { id = 6065, name = "Mourner top" },
        { id = 6067, name = "Mourner trousers" },
        { id = 6069, name = "Mourner boots" },
        { id = 6068, name = "Mourner gloves" },
        { id = 6070, name = "Mourner cloak" },
      },
      text = "Equip the full mourners outfit and enter the Mourners' Headquarters in West Ardougne.",
    },
    enterMournerBasementAfterPoison = {
      id = "enterMournerBasementAfterPoison",
      highlights = {
        { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
      },
      text = "Return to Essyllt in the Mourner HQ basement.",
    },
    getNaphtha = {
      id = "getNaphtha",
      highlights = {
        { coords = { 2927, 3212, 0 }, kind = "object", name = "REGICIDE_FRACTIONALIZING_STILL" },
      },
      info = {
        "To do this, rotate the 'Tar regulator' wheel twice. Wait until the 'Pressure' indicator is in the green, then rotate the 'Pressure valve' regulator clockwise once.",
        "Now all you need to do is occasionally click the 'Add coal' text to add coal, to push the 'Heat' into the green. Be careful to do this slowly so as to not hit the orange heat and ruin the tar.",
      },
      text = "Make some Naphtha. Grab another barrel, fill it on the swamp south of the elven lands, then refine it on the fractionalising still at the Chemist in Rimmington with 10-20 coal.",
    },
    getToads = {
      id = "getToads",
      highlights = {
        { coords = { 2599, 2966, 0 }, kind = "tile" },
      },
      requires = {
        { id = 6090, name = "Red toad" },
        { id = 6091, name = "Yellow toad" },
        { id = 6092, name = "Green toad" },
        { id = 6089, name = "Blue toad" },
      },
      text = "You need to make some dyed toads. Go to Feldip Hills, use a dye on your empty bellows, then use the bellows to inflate a toad. Get at least one toad of each colour.",
    },
    giveGnomeItems = {
      id = "giveGnomeItems",
      highlights = {
        { coords = { 2035, 4630, 0 }, kind = "npc", name = "MOURNER_HIDEOUT_GNOME_HEAD" },
      },
      requires = {
        { id = 6083, name = "Tarnished key" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 6081, name = "Broken device" },
      },
      text = "Give the gnome a magic log, some soft leather and some toad crunchies.",
    },
    killMourner = {
      id = "killMourner",
      highlights = {
        { coords = { 2385, 3326, 0 }, kind = "npc", name = "MOURNING_OVERPASS_MOURNER1" },
      },
      text = "Kill a mourner travelling through the Arandar pass. This is more easily accessed from the north entrance. You'll need 7 free inventory spaces.",
    },
    pickUpBarrel = {
      id = "pickUpBarrel",
      highlights = {
        { coords = { 2487, 3371, 0 }, kind = "tile" },
      },
      requires = {
        { id = 3216, name = "Barrel" },
      },
      text = "Pick up a barrel from the Orchard north of Ardougne.",
    },
    pickUpLoot = {
      id = "pickUpLoot",
      requires = {
        { id = 6069, name = "Mourner boots" },
        { id = 6070, name = "Mourner cloak" },
        { id = 6068, name = "Mourner gloves" },
        { name = "Ripped mourner trousers" },
        { id = 1506, name = "Gas mask" },
        { id = 6071, name = "Mourner letter" },
        { id = 6064, name = "Bloody mourner top" },
      },
      text = "Pick up everything the mourner dropped.",
    },
    pickUpRottenApple = {
      id = "pickUpRottenApple",
      highlights = {
        { coords = { 2535, 3333, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1984, name = "Rotten apple" },
      },
      text = "Pick up a rotten apple from north-west of the Mourner HQ.",
    },
    releaseGnome = {
      id = "releaseGnome",
      highlights = {
        { coords = { 2035, 4630, 0 }, kind = "object", name = "MOURNING_GNOME_RACK" },
      },
      requires = {
        { id = 6083, name = "Tarnished key" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 6081, name = "Broken device" },
      },
      text = "Right-click release the gnome with the items.",
    },
    returnToArianwyn = {
      id = "returnToArianwyn",
      highlights = {
        { coords = { 2354, 3170, 0 }, kind = "tile" },
      },
      text = "Return to Arianwyn in Lletya.",
    },
    searchLaundry = {
      id = "searchLaundry",
      dialog = { "Steal the soap." },
      highlights = {
        { coords = { 2916, 3419, 0 }, kind = "object", name = "EADGAR_LAUNDRY_BASKET" },
      },
      text = "Search Tegid's laundry basket in south Taverley for some soap.",
    },
    talkToArianwyn = {
      id = "talkToArianwyn",
      dialog = { "Okay, let's begin." },
      highlights = {
        { coords = { 2354, 3170, 0 }, kind = "tile" },
      },
      text = "Talk to Arianwyn in Lletya.",
    },
    talkToElena = {
      id = "talkToElena",
      highlights = {
        { coords = { 2592, 3335, 0 }, kind = "npc", name = "ELENA2_VIS" },
      },
      requires = {
        { id = 1984, name = "Rotten apple" },
      },
      substeps = {
        { id = "talkToElenaNoApple" },
      },
      text = "Talk to Elena in north-west of East Ardougne.",
    },
    talkToElenaNoApple = {
      id = "talkToElenaNoApple",
      highlights = {
        { coords = { 2592, 3335, 0 }, kind = "npc", name = "ELENA2_VIS" },
      },
      text = "Talk to Elena in north-west of East Ardougne.",
    },
    talkToEssyllt = {
      id = "talkToEssyllt",
      highlights = {
        { coords = { 2043, 4631, 0 }, kind = "npc", name = "MOURNER_HIDEOUT_HEAD_MOURNER" },
      },
      text = "Talk to Essyllt in the south room.",
    },
    talkToEssylltAfterPoison = {
      id = "talkToEssylltAfterPoison",
      highlights = {
        { coords = { 2043, 4631, 0 }, kind = "npc", name = "MOURNER_HIDEOUT_HEAD_MOURNER" },
      },
      substeps = {
        { id = "enterMournerBasementAfterPoison" },
        { id = "enterMournerBaseAfterPoison" },
      },
      text = "Return to Essyllt in the Mourner HQ basement.",
    },
    talkToEssylltAfterSheep = {
      id = "talkToEssylltAfterSheep",
      highlights = {
        { coords = { 2043, 4631, 0 }, kind = "npc", name = "MOURNER_HIDEOUT_HEAD_MOURNER" },
      },
      text = "Talk to Essyllt in the south room.",
    },
    talkToGnome = {
      id = "talkToGnome",
      dialog = { "You talked about toad crunchies and being tickled." },
      highlights = {
        { coords = { 2035, 4630, 0 }, kind = "object", name = "MOURNING_GNOME_RACK" },
      },
      requires = {
        { id = 6083, name = "Tarnished key" },
        { id = 314, name = "Feather" },
        { name = "Toad crunchies (can be Premade t'd crunch)" },
      },
      substeps = {
        { id = "enterMournerBaseForGnome" },
        { id = "enterBasementForGnome" },
      },
      text = "Talk to the gnome on a rack.",
    },
    talkToGnomeWithItems = {
      id = "talkToGnomeWithItems",
      highlights = {
        { coords = { 2035, 4630, 0 }, kind = "object", name = "MOURNING_GNOME_RACK" },
      },
      requires = {
        { name = "Toad crunchies (can be Premade t'd crunch)" },
        { id = 1513, name = "Magic logs" },
        { id = 1741, name = "Leather" },
      },
      text = "Talk to the gnome again with the required items.",
    },
    talkToOronwen = {
      id = "talkToOronwen",
      dialog = { "Do you mend clothes?", "I have all I need to mend my trousers." },
      highlights = {
        { coords = { 2327, 3176, 0 }, kind = "npc", name = "MOURNING_SEAMSTRESS" },
      },
      requires = {
        { name = "Ripped mourner trousers" },
        { id = 948, name = "Bear fur" },
        { id = 950, name = "Silk", quantity = 2 },
      },
      text = "Teleport to Lletya using a crystal teleport seed and talk to Oronwen to have them repair your trousers. Buy dyes here if you still need them.",
    },
    topStep = {
      id = "topStep",
      dialog = { "I'm ready now.", "I'm ready.", "Yes." },
      highlights = {
        { coords = { 2207, 3159, 0 }, kind = "tile" },
      },
      text = "Talk to Islwyn in Isafdar. If he's not at the marked location, try hopping worlds to find him here.",
    },
    useApplesOnPress = {
      id = "useApplesOnPress",
      highlights = {
        { coords = { 2484, 3374, 0 }, kind = "object", name = "MOURNING_ORCHARD_APPLEBARREL_EMPTY" },
        { id = 6093, kind = "item" },
      },
      requires = {
        { id = 6093, name = "Rotten apples" },
      },
      text = "Use the rotten apples on the apple press.",
    },
    useBarrelOnPile = {
      id = "useBarrelOnPile",
      highlights = {
        { coords = { 2487, 3374, 0 }, kind = "object", name = "MOURNING_ORCHARD_APPLEPILE" },
        { id = 3216, kind = "item" },
      },
      requires = {
        { id = 3216, name = "Barrel" },
      },
      text = "Use the barrel on a rotten apple pile.",
    },
    useFeatherOnGnome = {
      id = "useFeatherOnGnome",
      highlights = {
        { coords = { 2035, 4630, 0 }, kind = "object", name = "MOURNING_GNOME_RACK" },
        { id = 314, kind = "item" },
      },
      requires = {
        { id = 6083, name = "Tarnished key" },
        { id = 314, name = "Feather" },
        { name = "Toad crunchies (can be Premade t'd crunch)" },
      },
      text = "Use a feather on the gnome with toad crunchies in your inventory.",
    },
    useNaphthaOnBarrel = {
      id = "useNaphthaOnBarrel",
      requires = {
        { id = 3221, name = "Barrel of naphtha" },
        { id = 7403, name = "Apple barrel" },
      },
      text = "Use a barrel of naptha on the apple barrel.",
    },
    usePowderOnFood1 = {
      id = "usePowderOnFood1",
      highlights = {
        { coords = { 2517, 3315, 0 }, kind = "object", name = "MOURNING_SACK_FULL1" },
        { id = 6098, kind = "item" },
      },
      requires = {
        { id = 6098, name = "Toxic powder" },
      },
      text = "Use the toxic powder on the food store in the room north west of West Ardougne's town centre.",
    },
    usePowderOnFood2 = {
      id = "usePowderOnFood2",
      highlights = {
        { coords = { 2530, 3291, 0 }, kind = "object", name = "MOURNING_SACK_FULL2" },
        { id = 6098, kind = "item" },
      },
      requires = {
        { id = 6098, name = "Toxic powder" },
      },
      text = "Use the toxic powder on the food store in the church south of West Ardougne's town centre.",
    },
    useSieveOnBarrel = {
      id = "useSieveOnBarrel",
      requires = {
        { id = 6097, name = "Sieve" },
        { id = 6095, name = "Naphtha apple mix" },
      },
      text = "Use the sieve on the naphtha apple mix",
    },
    useSoapOnTop = {
      id = "useSoapOnTop",
      requires = {
        { id = 6072, name = "Tegid's soap" },
        { id = 1929, name = "Bucket of water" },
        { id = 6064, name = "Bloody mourner top" },
      },
      text = "Use the soap on the bloody mourner top",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "topStep", trackerValue = 1 },
    { id = "talkToArianwyn", trackerValue = 2 },
    {
      rules = {
        {
          ["goto"] = "enterMournerHQ",
          when = {
            {
              all = {
                { has = 1506 },
                { has = 6071 },
                { has = 1506 },
                { has = 6068 },
                { has = 6070 },
                { has = 6069 },
                {
                  any = {
                    { has = 6065 },
                    { has = 6064 },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 6067 },
                  },
                },
                { has = 6065 },
                { has = 6067 },
              },
            },
          },
        },
        {
          ["goto"] = "repairTrousersSteps",
          when = {
            {
              all = {
                { has = 1506 },
                { has = 6071 },
                { has = 1506 },
                { has = 6068 },
                { has = 6070 },
                { has = 6069 },
                {
                  any = {
                    { has = 6065 },
                    { has = 6064 },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 6067 },
                  },
                },
                { has = 6065 },
              },
            },
          },
        },
        {
          ["goto"] = "cleanTopSteps",
          when = {
            {
              all = {
                { has = 1506 },
                { has = 6071 },
                { has = 1506 },
                { has = 6068 },
                { has = 6070 },
                { has = 6069 },
                {
                  any = {
                    { has = 6065 },
                    { has = 6064 },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 6067 },
                  },
                },
              },
            },
          },
        },
        { ["goto"] = "getItems", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToEssyllt",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterBasement",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerBaseNoPass", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToEssylltAfterSheep",
          when = {
            {
              all = {
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                { box = { 2034, 4628, 2045, 4651, 0 } },
              },
            },
          },
        },
        {
          id = "enterBasementAfterSheep",
          when = {
            {
              all = {
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                {
                  any = {
                    { box = { 2547, 3321, 2555, 3327, 0 } },
                    { box = { 2542, 3324, 2546, 3327, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterBaseAfterSheep",
          when = {
            {
              all = {
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2562, 3390, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_3" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a blue sheep north of Ardougne.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                { eq = 3, varbit = "MOURNING_GUN_AMMO" },
              },
            },
          },
        },
        {
          requires = {
            { id = 6089, name = "Blue toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a blue toad to the fixed device.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2610, 3391, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_4" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a yellow sheep north of Ardougne.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                { eq = 4, varbit = "MOURNING_GUN_AMMO" },
              },
            },
          },
        },
        {
          requires = {
            { id = 6091, name = "Yellow toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a yellow toad to the fixed device.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_SHEEP_RED" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2611, 3344, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_1" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a shoot the red toad at a red sheep north of Ardougne.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                { eq = 1, varbit = "MOURNING_GUN_AMMO" },
              },
            },
          },
        },
        {
          requires = {
            { id = 6090, name = "Red toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a red toad to the fixed device.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2621, 3368, 0 }, kind = "npc", name = "HERDER_PLAGUESHEEP_2" },
          },
          requires = {
            { id = 6082, name = "Fixed device" },
          },
          text = "Wield the fixed device and select Aim and Fire from your combat options to fire at a green sheep north of Ardougne.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
                { eq = 2, varbit = "MOURNING_GUN_AMMO" },
              },
            },
          },
        },
        {
          requires = {
            { id = 6092, name = "Green toad" },
            { id = 6082, name = "Fixed device" },
          },
          text = "Add a green toad to the fixed device.",
          when = {
            {
              all = {
                {
                  all = {
                    {
                      any = {
                        { eq = 2, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6092 },
                        { eq = 1, varbit = "MOURNING_SHEEP_GREEN" },
                      },
                    },
                    {
                      any = {
                        { eq = 4, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6091 },
                        { eq = 1, varbit = "MOURNING_SHEEP_YELLOW" },
                      },
                    },
                    {
                      any = {
                        { eq = 1, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6090 },
                        { eq = 1, varbit = "MOURNING_SHEEP_RED" },
                      },
                    },
                    {
                      any = {
                        { eq = 3, varbit = "MOURNING_GUN_AMMO" },
                        { has = 6089 },
                        { eq = 1, varbit = "MOURNING_SHEEP_BLUE" },
                      },
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "getToads",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "MOURNING_DYE_CHAT" },
                    { has = 6082 },
                  },
                },
              },
            },
          },
        },
        {
          id = "askAboutToads",
          when = {
            {
              all = {
                { box = { 2034, 4628, 2045, 4651, 0 } },
                { gte = 9, varbit = "MOURNING_GNOME" },
              },
            },
          },
        },
        {
          id = "giveGnomeItems",
          when = {
            {
              all = {
                { box = { 2034, 4628, 2045, 4651, 0 } },
                { gte = 7, varbit = "MOURNING_GNOME" },
              },
            },
          },
        },
        {
          id = "releaseGnome",
          when = {
            {
              all = {
                { box = { 2034, 4628, 2045, 4651, 0 } },
                { gte = 6, varbit = "MOURNING_GNOME" },
              },
            },
          },
        },
        {
          id = "talkToGnomeWithItems",
          when = {
            {
              all = {
                { box = { 2034, 4628, 2045, 4651, 0 } },
                { gte = 5, varbit = "MOURNING_GNOME" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2542, 3327, 0 }, kind = "object", name = "MOURNING_HIDEOUT_TRAP_DOOR" },
          },
          requires = {
            { name = "Toad crunchies (can be Premade t'd crunch)" },
            { id = 1513, name = "Magic logs" },
            { id = 1741, name = "Leather" },
          },
          text = "Go down the trapdoor in the north west corner of the HQ.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2547, 3321, 2555, 3327, 0 } },
                    { box = { 2542, 3324, 2546, 3327, 0 } },
                  },
                },
                { gte = 5, varbit = "MOURNING_GNOME" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2551, 3320, 0 }, kind = "object", name = "MOURNERSTEWDOOR" },
          },
          requires = {
            { name = "Toad crunchies (can be Premade t'd crunch)" },
            { id = 314, name = "Feather" },
            { id = 1513, name = "Magic logs" },
            { id = 1741, name = "Leather" },
            { id = 1506, name = "Gas mask" },
            { id = 6065, name = "Mourner top" },
            { id = 6067, name = "Mourner trousers" },
            { id = 6069, name = "Mourner boots" },
            { id = 6068, name = "Mourner gloves" },
            { id = 6070, name = "Mourner cloak" },
          },
          text = "Equip the full mourners outfit and enter the Mourners' Headquarters in West Ardougne.",
          when = {
            {
              all = {
                { gte = 5, varbit = "MOURNING_GNOME" },
              },
            },
          },
        },
        {
          id = "useFeatherOnGnome",
          when = {
            {
              all = {
                { box = { 2034, 4628, 2045, 4651, 0 } },
                { gte = 3, varbit = "MOURNING_GNOME" },
              },
            },
          },
        },
        {
          id = "talkToGnome",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterBasementForGnome",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerBaseForGnome", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToEssylltAfterPoison",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MOURNING_FOOD_POISON1" },
                        { eq = 1, varbit = "MOURNING_FOOD_POISON2" },
                      },
                    },
                    {
                      all = {
                        { eq = 1, varbit = "MOURNING_FOOD_POISON1" },
                        { eq = 1, varbit = "MOURNING_FOOD_POISON3" },
                      },
                    },
                    {
                      all = {
                        { eq = 1, varbit = "MOURNING_FOOD_POISON2" },
                        { eq = 1, varbit = "MOURNING_FOOD_POISON3" },
                      },
                    },
                  },
                },
                { box = { 2034, 4628, 2045, 4651, 0 } },
              },
            },
          },
        },
        {
          id = "enterMournerBasementAfterPoison",
          when = {
            {
              all = {
                {
                  any = {
                    {
                      all = {
                        { eq = 1, varbit = "MOURNING_FOOD_POISON1" },
                        { eq = 1, varbit = "MOURNING_FOOD_POISON2" },
                      },
                    },
                    {
                      all = {
                        { eq = 1, varbit = "MOURNING_FOOD_POISON1" },
                        { eq = 1, varbit = "MOURNING_FOOD_POISON3" },
                      },
                    },
                    {
                      all = {
                        { eq = 1, varbit = "MOURNING_FOOD_POISON2" },
                        { eq = 1, varbit = "MOURNING_FOOD_POISON3" },
                      },
                    },
                  },
                },
                {
                  any = {
                    { box = { 2547, 3321, 2555, 3327, 0 } },
                    { box = { 2542, 3324, 2546, 3327, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterMournerBaseAfterPoison",
          when = {
            {
              any = {
                {
                  all = {
                    { eq = 1, varbit = "MOURNING_FOOD_POISON1" },
                    { eq = 1, varbit = "MOURNING_FOOD_POISON2" },
                  },
                },
                {
                  all = {
                    { eq = 1, varbit = "MOURNING_FOOD_POISON1" },
                    { eq = 1, varbit = "MOURNING_FOOD_POISON3" },
                  },
                },
                {
                  all = {
                    { eq = 1, varbit = "MOURNING_FOOD_POISON2" },
                    { eq = 1, varbit = "MOURNING_FOOD_POISON3" },
                  },
                },
              },
            },
          },
        },
        {
          id = "usePowderOnFood2",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { eq = 1, varbit = "MOURNING_FOOD_POISON1" },
              },
            },
          },
        },
        {
          id = "usePowderOnFood1",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { has = 6098 },
              },
            },
          },
        },
        {
          id = "cookNaphtha",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { has = 6096 },
              },
            },
          },
        },
        {
          id = "useSieveOnBarrel",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { has = 6095 },
              },
            },
          },
        },
        {
          id = "useNaphthaOnBarrel",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { has = 7403 },
                { has = 3221 },
              },
            },
          },
        },
        {
          id = "getNaphtha",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { has = 7403 },
              },
            },
          },
        },
        {
          id = "useApplesOnPress",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { has = 6093 },
              },
            },
          },
        },
        {
          id = "useBarrelOnPile",
          when = {
            {
              all = {
                { gte = 4, varbit = "MOURNING_ELENA" },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "pickUpBarrel",
          when = {
            { gte = 4, varbit = "MOURNING_ELENA" },
          },
        },
        {
          id = "talkToElenaNoApple",
          when = {
            { gte = 2, varbit = "MOURNING_ELENA" },
          },
        },
        {
          id = "talkToElena",
          when = {
            { has = 1984 },
          },
        },
        { id = "pickUpRottenApple", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToEssylltAfterPoison",
          when = {
            { box = { 2034, 4628, 2045, 4651, 0 } },
          },
        },
        {
          id = "enterMournerBasementAfterPoison",
          when = {
            {
              any = {
                { box = { 2547, 3321, 2555, 3327, 0 } },
                { box = { 2542, 3324, 2546, 3327, 0 } },
              },
            },
          },
        },
        { id = "enterMournerBaseAfterPoison", when = {} },
      },
      trackerValue = 7,
    },
    { id = "returnToArianwyn", trackerValue = 8 },
  },
  spec = "1.0",
}
