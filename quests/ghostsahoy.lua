return {
  id = "ghosts_ahoy",
  title = "Ghosts Ahoy",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "AHOY_VARBITS_1" },
  requirements = {
    quests = {
      { title = "Priest In Peril" },
      { title = "The Restless Ghost" },
    },
    skills = {
      { boostable = true, level = 25, skill = "Agility" },
      { boostable = true, level = 20, skill = "Cooking" },
    },
  },
  itemsRequired = {
    { id = 552, name = "Ghostspeak amulet" },
    { id = 6465, name = "Ring of Charos (a)" },
    {
      id = 4278,
      name = "Ecto-token, OR 10 Ecto-Tokens and coins to travel by Charter Ship",
      quantity = 20,
    },
    { id = 995, name = "400+ coins", quantity = -1 },
    { id = 4239, name = "Nettle tea" },
    { id = 1927, name = "Bucket of milk" },
    { id = 950, name = "Silk" },
    { id = 946, name = "Knife" },
    { name = "Needle/Thread or Costume needle" },
    {
      name = "3 colours of dyes. Which you'll need is random. To be prepared, bring 3 red/blue/yellow dyes",
    },
    { id = 952, name = "Spade" },
    { id = 845, name = "Oak longbow" },
    { id = 4286, name = "Bucket of slime" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "2400 Prayer XP", "1 x Ectophial", "Free passage into Port Phasmatys" },
  },
  sections = {
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 4278, name = "Ecto-token, or travel by Charter Ship", quantity = 4 },
      },
      steps = { "enterPhas", "talkToVelorina", "talkToNecrovarus", "talkToVelorinaAfterNecro" },
      name = "Start the quest",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 4239, name = "Nettle tea" },
        { id = 1927, name = "Bucket of milk" },
      },
      steps = { "talkToCrone", "useTeaOnCup", "useMilkOnTea", "talkToCroneAgain", "talkToCroneAgainForShip" },
      name = "Getting help",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 950, name = "Silk" },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread" },
        { id = 946, name = "Knife" },
        {
          name = "3 colours of dyes. Which you'll need is random. To be prepared, bring 3 red/blue/yellow dyes",
        },
        { id = 952, name = "Spade" },
        { id = 4278, name = "Ecto-token, or travel by Charter Ship and 10 ecto-tokens", quantity = 12 },
        { id = 6465, name = "Ring of Charos (a)" },
      },
      steps = {
        "repairShip",
        "searchChestForLobster",
        "killLobster",
        "searchChestAfterLobster",
        "goUpToDeckForMast",
        "goUpToMast",
        "searchMast",
        "dyeTop",
        "dyeBottom",
        "dyeSkull",
        "goDownToMan",
        "talkToMan",
        "useKeyOnChest",
        "goAcrossPlank",
        "openThirdChest",
        "useMapsTogether",
        "enterPhasForDigging",
        "takeRowingBoat",
        "digForBook",
        "returnToPhas",
        "ghostspeak",
        "silk",
        "needle",
        "thread",
        "knife",
        "dyes",
        "spade",
        "ectoToken12",
        "charos",
      },
      name = "Finding the book",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 950, name = "Silk" },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread" },
        { id = 946, name = "Knife" },
        {
          name = "3 colours of dyes. Which you'll need is random. To be prepared, bring 3 red/blue/yellow dyes",
        },
        { id = 952, name = "Spade" },
        { id = 4278, name = "Ecto-token, or travel by Charter Ship and 25 ecto-tokens", quantity = 27 },
      },
      steps = {
        "repairShip",
        "searchChestForLobster",
        "killLobster",
        "searchChestAfterLobster",
        "goUpToDeckForMast",
        "goUpToMast",
        "searchMast",
        "dyeTop",
        "dyeBottom",
        "dyeSkull",
        "goDownToMan",
        "talkToMan",
        "useKeyOnChest",
        "goAcrossPlank",
        "openThirdChest",
        "useMapsTogether",
        "enterPhasForDigging",
        "takeRowingBoat",
        "digForBook",
        "returnToPhas",
        "ghostspeak",
        "silk",
        "needle",
        "thread",
        "knife",
        "dyes",
        "spade",
        "ectoToken27",
      },
      name = "Finding the book",
    },
    {
      requirements = {
        { id = 995, name = "400+ coins", quantity = -1 },
        { id = 845, name = "Oak longbow" },
      },
      steps = { "talkToAkHaranu", "talkToRobin", "bringBowToAkHaranu" },
      name = "Finding the manual",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 4286, name = "Bucket of slime" },
      },
      steps = {
        "talkToInnkeeper",
        "useSlimeOnSheet",
        "talkToGravingas",
        "talkToVillagers",
        "showPetitionToNecro",
        "goUpFromNecro",
        "useKeyOnDoor",
        "takeRobes",
      },
      name = "Finding the robes",
    },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 4248, name = "Book of haricanto" },
        { id = 4249, name = "Translation manual" },
        { id = 4247, name = "Mystical robes" },
      },
      steps = { "returnToCrone", "talkToNecroAfterCurse", "talkToVelorinaFinal" },
      name = "Undoing the curse",
    },
  },
  shared = {
    dyeFlags = {
      rules = {
        {
          id = "searchMast",
          when = {
            { box = { 3616, 3541, 3622, 3545, 2 } },
          },
        },
        {
          id = "goUpToMast",
          when = {
            { box = { 3600, 3541, 3623, 3545, 1 } },
          },
        },
        { id = "goUpToDeckForMast", when = {} },
      },
    },
    getBookSteps = {
      rules = {
        {
          id = "returnToPhas",
          when = {
            {
              all = {
                { eq = 1, varbit = "AHOY_GIVEN_BOOK" },
                {
                  any = {
                    { box = { 3653, 3457, 3710, 3507, 0 } },
                    { box = { 3669, 3508, 3710, 3510, 0 } },
                    { box = { 3672, 3511, 3710, 3513, 0 } },
                    { box = { 3675, 3514, 3710, 3516, 0 } },
                    { box = { 3684, 3517, 3693, 3532, 0 } },
                    { box = { 3661, 3454, 3674, 3456, 0 } },
                    { box = { 3675, 3456, 3709, 3456, 0 } },
                    { box = { 3694, 3454, 3706, 3455, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "returnToPhas",
          when = {
            {
              all = {
                { eq = 1, varbit = "AHOY_GIVEN_BOOK" },
                { box = { 3775, 3520, 3836, 3581, 0 } },
              },
            },
          },
        },
        {
          id = "returnToPhas",
          when = {
            {
              all = {
                { eq = 1, varbit = "AHOY_GIVEN_BOOK" },
                { box = { 3775, 3520, 3836, 3581, 0 } },
              },
            },
          },
        },
        {
          id = "digForBook",
          when = {
            {
              all = {
                { has = 4277 },
                { box = { 3775, 3520, 3836, 3581, 0 } },
              },
            },
          },
        },
        {
          id = "takeRowingBoat",
          when = {
            {
              all = {
                { has = 4277 },
                {
                  any = {
                    { box = { 3653, 3457, 3710, 3507, 0 } },
                    { box = { 3669, 3508, 3710, 3510, 0 } },
                    { box = { 3672, 3511, 3710, 3513, 0 } },
                    { box = { 3675, 3514, 3710, 3516, 0 } },
                    { box = { 3684, 3517, 3693, 3532, 0 } },
                    { box = { 3661, 3454, 3674, 3456, 0 } },
                    { box = { 3675, 3456, 3709, 3456, 0 } },
                    { box = { 3694, 3454, 3706, 3455, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "enterPhasForDigging",
          when = {
            {
              all = {
                { has = 4277 },
              },
            },
          },
        },
        {
          id = "useMapsTogether",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openThirdChest",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { box = { 3592, 3547, 3609, 3571, 0 } },
              },
            },
          },
        },
        {
          id = "goAcrossPlank",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { box = { 3600, 3541, 3623, 3545, 1 } },
              },
            },
          },
        },
        {
          id = "goDownFromMast",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { box = { 3616, 3541, 3622, 3545, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToDeck",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "openSecondChest",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 3, varbit = "AHOY_SUBQUEST_TOYBOAT" },
                { box = { 3600, 3541, 3623, 3545, 1 } },
              },
            },
          },
        },
        {
          id = "useKeyOnChest",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 2, varbit = "AHOY_SUBQUEST_TOYBOAT" },
                { box = { 3600, 3541, 3623, 3545, 1 } },
              },
            },
          },
        },
        {
          id = "goDownFromMast",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 2, varbit = "AHOY_SUBQUEST_TOYBOAT" },
                { box = { 3616, 3541, 3622, 3545, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToDeck",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { gte = 2, varbit = "AHOY_SUBQUEST_TOYBOAT" },
              },
            },
          },
        },
        {
          ["goto"] = "dyeFlags",
          when = {
            {
              all = {
                { has = 4253 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchChestAfterLobster",
          when = {
            {
              all = {
                { has = 4253 },
                { eq = 1, varbit = "AHOY_KILLED_LOBSTER" },
              },
            },
          },
        },
        {
          id = "killLobster",
          when = {
            {
              all = {
                { has = 4253 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchChestForLobster",
          when = {
            { has = 4253 },
          },
        },
        {
          id = "repairShip",
          when = {
            { has = 4253 },
          },
        },
        { id = "talkToCroneAgainForShip", when = {} },
      },
    },
    getManualSteps = {
      rules = {
        {
          id = "returnToPhas",
          when = {
            { box = { 3775, 3520, 3836, 3581, 0 } },
          },
        },
        {
          id = "bringBowToAkHaranu",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3653, 3457, 3710, 3507, 0 } },
                    { box = { 3669, 3508, 3710, 3510, 0 } },
                    { box = { 3672, 3511, 3710, 3513, 0 } },
                    { box = { 3675, 3514, 3710, 3516, 0 } },
                    { box = { 3684, 3517, 3693, 3532, 0 } },
                    { box = { 3661, 3454, 3674, 3456, 0 } },
                    { box = { 3675, 3456, 3709, 3456, 0 } },
                    { box = { 3694, 3454, 3706, 3455, 0 } },
                  },
                },
                { has = 4236 },
              },
            },
          },
        },
        {
          id = "talkToRobin",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3653, 3457, 3710, 3507, 0 } },
                    { box = { 3669, 3508, 3710, 3510, 0 } },
                    { box = { 3672, 3511, 3710, 3513, 0 } },
                    { box = { 3675, 3514, 3710, 3516, 0 } },
                    { box = { 3684, 3517, 3693, 3532, 0 } },
                    { box = { 3661, 3454, 3674, 3456, 0 } },
                    { box = { 3675, 3456, 3709, 3456, 0 } },
                    { box = { 3694, 3454, 3706, 3455, 0 } },
                  },
                },
                { gte = 1, varbit = "AHOY_SUBQUEST_BOW" },
              },
            },
          },
        },
        {
          id = "talkToAkHaranu",
          when = {
            {
              any = {
                { box = { 3653, 3457, 3710, 3507, 0 } },
                { box = { 3669, 3508, 3710, 3510, 0 } },
                { box = { 3672, 3511, 3710, 3513, 0 } },
                { box = { 3675, 3514, 3710, 3516, 0 } },
                { box = { 3684, 3517, 3693, 3532, 0 } },
                { box = { 3661, 3454, 3674, 3456, 0 } },
                { box = { 3675, 3456, 3709, 3456, 0 } },
                { box = { 3694, 3454, 3706, 3455, 0 } },
              },
            },
          },
        },
        { id = "enterPhasForManual", when = {} },
      },
    },
    getRobesSteps = {
      rules = {
        {
          id = "returnToPhas",
          when = {
            { box = { 3775, 3520, 3836, 3581, 0 } },
          },
        },
        {
          id = "takeRobes",
          when = {
            {
              all = {
                { box = { 3652, 3512, 3667, 3527, 1 } },
                { eq = 1, varbit = "AHOY_TEMPLEDOOR_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useKeyOnDoor",
          when = {
            {
              all = {
                { box = { 3652, 3512, 3667, 3527, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "AHOY_TEMPLEDOOR_UNLOCKED" },
                  },
                },
              },
            },
          },
        },
        {
          id = "goUpFromNecro",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "AHOY_TEMPLEDOOR_UNLOCKED" },
                  },
                },
              },
            },
          },
        },
        {
          requires = {
            { name = "Bone key" },
          },
          text = "Pick up the bone key.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToNecroForKey",
          when = {
            {
              all = {
                { gte = 31, varbit = "AHOY_SIGNATURECOUNTER" },
              },
            },
          },
        },
        {
          id = "showPetitionToNecro",
          when = {
            {
              all = {
                { gte = 11, varbit = "AHOY_SIGNATURECOUNTER" },
              },
            },
          },
        },
        {
          id = "talkToVillagers",
          when = {
            {
              all = {
                { has = 4284 },
                {
                  any = {
                    { box = { 3653, 3457, 3710, 3507, 0 } },
                    { box = { 3669, 3508, 3710, 3510, 0 } },
                    { box = { 3672, 3511, 3710, 3513, 0 } },
                    { box = { 3675, 3514, 3710, 3516, 0 } },
                    { box = { 3684, 3517, 3693, 3532, 0 } },
                    { box = { 3661, 3454, 3674, 3456, 0 } },
                    { box = { 3675, 3456, 3709, 3456, 0 } },
                    { box = { 3694, 3454, 3706, 3455, 0 } },
                  },
                },
                { has = 4283 },
              },
            },
          },
        },
        {
          id = "talkToGravingas",
          when = {
            {
              all = {
                { has = 4284 },
                {
                  any = {
                    { box = { 3653, 3457, 3710, 3507, 0 } },
                    { box = { 3669, 3508, 3710, 3510, 0 } },
                    { box = { 3672, 3511, 3710, 3513, 0 } },
                    { box = { 3675, 3514, 3710, 3516, 0 } },
                    { box = { 3684, 3517, 3693, 3532, 0 } },
                    { box = { 3661, 3454, 3674, 3456, 0 } },
                    { box = { 3675, 3456, 3709, 3456, 0 } },
                    { box = { 3694, 3454, 3706, 3455, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "useSlimeOnSheet",
          when = {
            { has = 4284 },
          },
        },
        {
          id = "talkToInnkeeper",
          when = {
            {
              any = {
                { box = { 3653, 3457, 3710, 3507, 0 } },
                { box = { 3669, 3508, 3710, 3510, 0 } },
                { box = { 3672, 3511, 3710, 3513, 0 } },
                { box = { 3675, 3514, 3710, 3516, 0 } },
                { box = { 3684, 3517, 3693, 3532, 0 } },
                { box = { 3661, 3454, 3674, 3456, 0 } },
                { box = { 3675, 3456, 3709, 3456, 0 } },
                { box = { 3694, 3454, 3706, 3455, 0 } },
              },
            },
          },
        },
        { id = "enterPhasForRobe", when = {} },
      },
    },
  },
  stepDefs = {
    bringBowToAkHaranu = {
      id = "bringBowToAkHaranu",
      highlights = {
        { coords = { 3689, 3499, 0 }, kind = "npc", name = "AHOY_AKHARANU" },
      },
      requires = {
        { id = 4236, name = "Signed oak bow" },
      },
      text = "Bring the signed bow to Ak-Haranu.",
    },
    bringCroneAmulet = {
      id = "bringCroneAmulet",
      dialog = { "I'm here about Necrovarus." },
      highlights = {
        { coords = { 3462, 3558, 0 }, kind = "npc", name = "AHOY_CRONE" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Bring a ghostspeak amulet to the Old Crone east of the Slayer Tower.",
    },
    charos = { id = "charos", text = "" },
    digForBook = {
      id = "digForBook",
      highlights = {
        { coords = { 3803, 3530, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4277, name = "Treasure map" },
      },
      text = "Dig on the south of the island for a book.",
    },
    dyeBottom = {
      id = "dyeBottom",
      dialog = { "Bottom half" },
      requires = {
        { id = 4253, name = "Model ship" },
      },
      text = "Dye the bottom of the model ship's flag to match the real ship.",
    },
    dyeSkull = {
      id = "dyeSkull",
      dialog = { "Skull emblem" },
      requires = {
        { id = 4253, name = "Model ship" },
      },
      text = "Dye the skull of the model ship's flag to match the real ship.",
    },
    dyeTop = {
      id = "dyeTop",
      dialog = { "Top half" },
      requires = {
        { id = 4253, name = "Model ship" },
      },
      text = "Dye the top of the model ship's flag to match the real ship.",
    },
    dyes = { id = "dyes", text = "" },
    ectoToken12 = { id = "ectoToken12", text = "" },
    ectoToken27 = { id = "ectoToken27", text = "" },
    enterPhas = {
      id = "enterPhas",
      highlights = {
        { coords = { 3660, 3508, 0 }, kind = "object", name = "AHOY_TOWN_BARRIER" },
      },
      requires = {
        { id = 4278, name = "Ecto-token, or travel by Charter Ship", quantity = 2 },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter Port Phasmatys.",
    },
    enterPhasAfterNecro = {
      id = "enterPhasAfterNecro",
      highlights = {
        { coords = { 3660, 3508, 0 }, kind = "object", name = "AHOY_TOWN_BARRIER" },
      },
      requires = {
        { id = 4278, name = "Ecto-token, or travel by Charter Ship", quantity = 2 },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter Port Phasmatys.",
    },
    enterPhasForDigging = {
      id = "enterPhasForDigging",
      highlights = {
        { coords = { 3660, 3508, 0 }, kind = "object", name = "AHOY_TOWN_BARRIER" },
      },
      requires = {
        { id = 4278, name = "Ecto-token, or travel by Charter Ship and 25 ecto-tokens", quantity = 27 },
        { id = 952, name = "Spade" },
        { id = 4277, name = "Treasure map" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter Port Phasmatys.",
    },
    enterPhasForManual = {
      id = "enterPhasForManual",
      highlights = {
        { coords = { 3660, 3508, 0 }, kind = "object", name = "AHOY_TOWN_BARRIER" },
      },
      requires = {
        { id = 4278, name = "Ecto-token, or travel by Charter Ship", quantity = 2 },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter Port Phasmatys.",
    },
    enterPhasForRobe = {
      id = "enterPhasForRobe",
      highlights = {
        { coords = { 3660, 3508, 0 }, kind = "object", name = "AHOY_TOWN_BARRIER" },
      },
      requires = {
        { id = 4278, name = "Ecto-token, or travel by Charter Ship", quantity = 2 },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Enter Port Phasmatys.",
    },
    ghostspeak = { id = "ghostspeak", text = "" },
    goAcrossPlank = {
      id = "goAcrossPlank",
      highlights = {
        { coords = { 3605, 3546, 1 }, kind = "object", name = "AHOY_GANGPLANK_SHIPWRECK_ON" },
      },
      substeps = {
        { id = "goDownFromMast" },
        { id = "goUpToDeck" },
      },
      text = "Go across the gangplank to the north.",
    },
    goDownFromMast = {
      id = "goDownFromMast",
      highlights = {
        { coords = { 3615, 3541, 2 }, kind = "object", name = "AHOY_GHOSTSHIP_LADDERTOP" },
      },
      text = "Go to the main deck of the ship.",
    },
    goDownToMan = {
      id = "goDownToMan",
      highlights = {
        { coords = { 3615, 3541, 2 }, kind = "object", name = "AHOY_GHOSTSHIP_LADDERTOP" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 3613, 3543, 0 }, kind = "object", name = "AHOY_GHOSTSHIP_LADDER" },
          },
          text = "Go up the ladder in the ship west of Port Phasmatys.",
        },
      },
      text = "Go to the main deck of the ship.",
    },
    goUpFromNecro = {
      id = "goUpFromNecro",
      highlights = {
        { coords = { 3667, 3520, 0 }, kind = "object", name = "AHOY_TOWER_STAIRS_LV1" },
      },
      text = "Go upstairs at the Ectofuntus.",
    },
    goUpToDeck = {
      id = "goUpToDeck",
      highlights = {
        { coords = { 3613, 3543, 0 }, kind = "object", name = "AHOY_GHOSTSHIP_LADDER" },
      },
      text = "Go up the ladder in the ship west of Port Phasmatys.",
    },
    goUpToDeckForMast = {
      id = "goUpToDeckForMast",
      highlights = {
        { coords = { 3613, 3543, 0 }, kind = "object", name = "AHOY_GHOSTSHIP_LADDER" },
      },
      text = "Go up the ladder in the ship west of Port Phasmatys.",
    },
    goUpToMast = {
      id = "goUpToMast",
      highlights = {
        { coords = { 3615, 3541, 1 }, kind = "object", name = "AHOY_GHOSTSHIP_LADDER" },
      },
      text = "Go up to the mast of the ship.",
    },
    killLobster = {
      id = "killLobster",
      highlights = {
        { kind = "npc", name = "GIANT_LOBSTER" },
      },
      text = "Kill the Giant Lobster.",
    },
    knife = { id = "knife", text = "" },
    needle = { id = "needle", text = "" },
    openSecondChest = {
      id = "openSecondChest",
      highlights = {
        { coords = { 3619, 3545, 1 }, kind = "object", name = "AHOY_CHEST_LOCKED" },
      },
      text = "Search the chest in the Captain's Room.",
    },
    openThirdChest = {
      id = "openThirdChest",
      highlights = {
        { coords = { 3606, 3564, 0 }, kind = "object", name = "AHOY_CHEST_CLOSED" },
        { kind = "object", name = "AHOY_CHEST_OPEN" },
      },
      text = "Jump across the rocks to the chest and search it for a map piece.",
    },
    repairShip = {
      id = "repairShip",
      requires = {
        { id = 950, name = "Silk" },
        { id = 1733, name = "Needle" },
        { id = 1734, name = "Thread" },
        { id = 946, name = "Knife" },
        { id = 4253, name = "Model ship" },
      },
      text = "Use the silk on the model ship.",
    },
    returnToCrone = {
      id = "returnToCrone",
      dialog = { "I'm here about Necrovarus." },
      highlights = {
        { coords = { 3462, 3558, 0 }, kind = "npc", name = "AHOY_CRONE" },
      },
      requires = {
        { id = 4247, name = "Mystical robes" },
        { id = 4248, name = "Book of haricanto" },
        { id = 4249, name = "Translation manual" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      substeps = {
        { id = "bringCroneAmulet" },
      },
      text = "Bring the items to the Old Crone east of the Slayer Tower.",
    },
    returnToPhas = {
      id = "returnToPhas",
      highlights = {
        { coords = { 3791, 3559, 0 }, kind = "npc", name = "AHOY_GHOST_CAPTAIN_1" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Return to Port Phasmatys with the Ghost Captain.",
    },
    searchChestAfterLobster = {
      id = "searchChestAfterLobster",
      highlights = {
        { coords = { 3618, 3542, 0 }, kind = "object", name = "AHOY_CHEST_CLOSED" },
        { kind = "object", name = "AHOY_CHEST_OPEN" },
      },
      text = "Search the chest in the east of the hull again.",
    },
    searchChestForLobster = {
      id = "searchChestForLobster",
      highlights = {
        { coords = { 3618, 3542, 0 }, kind = "object", name = "AHOY_CHEST_CLOSED" },
        { kind = "object", name = "AHOY_CHEST_OPEN" },
      },
      text = "Attempt to search the chest in the east of the hull of the ship west of Port Phasmatys. A giant lobster will spawn you need to kill.",
    },
    searchMast = {
      id = "searchMast",
      highlights = {
        { coords = { 3619, 3543, 2 }, kind = "object", name = "AHOY_MAST" },
      },
      substeps = {
        { id = "dyeTop" },
        { id = "dyeBottom" },
        { id = "dyeSkull" },
        { id = "goDownToMan" },
        { id = "talkToMan" },
      },
      text = "Search the Mast repeatedly until you've found out all the colours for the toy boat.",
    },
    showPetitionToNecro = {
      id = "showPetitionToNecro",
      highlights = {
        { coords = { 3660, 3516, 0 }, kind = "npc", name = "AHOY_NECROVARUS" },
      },
      requires = {
        { id = 4283, name = "Petition form" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      substeps = {
        { id = "talkToNecroForKey" },
      },
      text = "Bring the petition to Necrovarus at the Ectofuntus to cause him to drop a bone key.",
    },
    silk = { id = "silk", text = "" },
    spade = { id = "spade", text = "" },
    takeRobes = {
      id = "takeRobes",
      highlights = {
        { coords = { 3660, 3514, 1 }, kind = "object", name = "AHOY_COFFIN" },
        { kind = "object", name = "AHOY_COFFIN_OPEN" },
      },
      text = "Search the coffin.",
    },
    takeRowingBoat = {
      id = "takeRowingBoat",
      highlights = {
        { coords = { 3703, 3487, 0 }, kind = "npc", name = "AHOY_GHOST_CAPTAIN_1" },
      },
      requires = {
        { id = 4278, name = "Ecto-token", quantity = 25 },
        { id = 952, name = "Spade" },
        { id = 4277, name = "Treasure map" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Travel on the rowing boat on the docks.",
    },
    talkToAkHaranu = {
      id = "talkToAkHaranu",
      dialog = { "Okay, wait here - I'll get you your bow." },
      highlights = {
        { coords = { 3689, 3499, 0 }, kind = "npc", name = "AHOY_AKHARANU" },
      },
      substeps = {
        { id = "enterPhasForManual" },
      },
      text = "Talk to Ak-Haranu.",
    },
    talkToCrone = {
      id = "talkToCrone",
      dialog = { "I'm here about Necrovarus." },
      highlights = {
        { coords = { 3462, 3558, 0 }, kind = "npc", name = "AHOY_CRONE" },
      },
      requires = {
        { id = 4239, name = "Nettle tea" },
        { id = 1927, name = "Bucket of milk" },
      },
      text = "Talk to the Old Crone east of the Slayer Tower.",
    },
    talkToCroneAgain = {
      id = "talkToCroneAgain",
      dialog = { "I'm here about Necrovarus." },
      highlights = {
        { coords = { 3462, 3558, 0 }, kind = "npc", name = "AHOY_CRONE" },
      },
      requires = {
        { id = 1978, name = "Cup of tea" },
      },
      text = "Talk to the Old Crone east of the Slayer Tower.",
    },
    talkToCroneAgainForShip = {
      id = "talkToCroneAgainForShip",
      dialog = {
        "I'm here about Necrovarus.",
        "You are doing so much for me - is there anything I can do for you?",
        "I am afraid I have lost the boat you gave to me.",
      },
      highlights = {
        { coords = { 3462, 3558, 0 }, kind = "npc", name = "AHOY_CRONE" },
      },
      text = "Talk to the Old Crone and offer to help.",
    },
    talkToGravingas = {
      id = "talkToGravingas",
      dialog = { "After hearing Velorina's story I will be happy to help out." },
      highlights = {
        { coords = { 3660, 3499, 0 }, kind = "npc", name = "AHOY_GHOST_PROTESTOR" },
      },
      requires = {
        { id = 4284, name = "Bedsheet" },
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Gravingas wearing the bedsheet.",
    },
    talkToInnkeeper = {
      id = "talkToInnkeeper",
      dialog = { "Do you have any jobs I can do?", "Yes, I'd be delighted." },
      highlights = {
        { coords = { 3681, 3495, 0 }, kind = "npc", name = "AHOY_GHOST_INNKEEPER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      substeps = {
        { id = "enterPhasForRobe" },
      },
      text = "Talk to the Ghost Innkeeper.",
    },
    talkToMan = {
      id = "talkToMan",
      dialog = { "Is this your toy boat?" },
      highlights = {
        { coords = { 3616, 3543, 1 }, kind = "npc", name = "AHOY_OLDMAN" },
      },
      text = "Talk to the Old Man with the model ship to get a key.",
    },
    talkToNecroAfterCurse = {
      id = "talkToNecroAfterCurse",
      dialog = { "Let any ghost who so wishes pass on into the next world." },
      highlights = {
        { coords = { 3660, 3516, 0 }, kind = "npc", name = "AHOY_NECROVARUS" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Necrovarus at the Ectofuntus.",
    },
    talkToNecroForKey = {
      id = "talkToNecroForKey",
      highlights = {
        { coords = { 3660, 3516, 0 }, kind = "npc", name = "AHOY_NECROVARUS" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Necrovarus at the Ectofuntus until he drops a bone key.",
    },
    talkToNecrovarus = {
      id = "talkToNecrovarus",
      highlights = {
        { coords = { 3660, 3516, 0 }, kind = "npc", name = "AHOY_NECROVARUS" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Necrovarus at the Ectofuntus.",
    },
    talkToRobin = {
      id = "talkToRobin",
      dialog = { "Yes, I'll give you a game." },
      highlights = {
        { coords = { 3675, 3495, 0 }, kind = "npc", name = "AHOY_ROBIN" },
      },
      requires = {
        { id = 845, name = "Oak longbow" },
        { id = 995, name = "400+ coins", quantity = -1 },
      },
      text = "Talk to Robin in the Port Phasmatys pub. Keep playing runedraw until he agrees to sign your bow.",
    },
    talkToVelorina = {
      id = "talkToVelorina",
      dialog = { "Why, what is the matter?", "Yes, I do. It is a very sad story.", "Yes." },
      highlights = {
        { coords = { 3677, 3508, 0 }, kind = "npc", name = "AHOY_VELORINA" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Velorina in east Port Phasmatys.",
    },
    talkToVelorinaAfterNecro = {
      id = "talkToVelorinaAfterNecro",
      highlights = {
        { coords = { 3677, 3508, 0 }, kind = "npc", name = "AHOY_VELORINA" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      substeps = {
        { id = "enterPhasAfterNecro" },
      },
      text = "Return to Velorina in east Port Phasmatys.",
    },
    talkToVelorinaFinal = {
      id = "talkToVelorinaFinal",
      highlights = {
        { coords = { 3677, 3508, 0 }, kind = "npc", name = "AHOY_VELORINA" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Velorina in east Port Phasmatys to finish!",
    },
    talkToVillagers = {
      id = "talkToVillagers",
      highlights = {
        { coords = { 3662, 3497, 0 }, kind = "npc", name = "AHOY_GHOST_VILLAGER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Alternate talking with the ghost villagers until you have 10 signatures.",
    },
    thread = { id = "thread", text = "" },
    useKeyOnChest = {
      id = "useKeyOnChest",
      highlights = {
        { coords = { 3619, 3545, 1 }, kind = "object", name = "AHOY_CHEST_LOCKED" },
      },
      requires = {
        { name = "Chest key" },
      },
      substeps = {
        { id = "openSecondChest" },
      },
      text = "Use the key on the chest in the Captain's Room, then search it.",
    },
    useKeyOnDoor = {
      id = "useKeyOnDoor",
      highlights = {
        { coords = { 3656, 3514, 1 }, kind = "object", name = "AHOY_HARBOUR_DOOR" },
      },
      requires = {
        { name = "Bone key" },
      },
      text = "Use the key on the south room's door.",
    },
    useMapsTogether = {
      id = "useMapsTogether",
      requires = {
        { name = "Map scrap" },
        { name = "Map scrap" },
        { name = "Map scrap" },
      },
      text = "Use the map pieces together.",
    },
    useMilkOnTea = {
      id = "useMilkOnTea",
      requires = {
        { id = 1927, name = "Bucket of milk" },
        { id = 1978, name = "Cup of tea" },
      },
      text = "Use the bucket of milk on the porcelain cup.",
    },
    useSlimeOnSheet = {
      id = "useSlimeOnSheet",
      requires = {
        { id = 4286, name = "Bucket of slime" },
        { id = 4284, name = "Bedsheet" },
      },
      text = "Use a bucket of slime on the bedsheets.",
    },
    useTeaOnCup = {
      id = "useTeaOnCup",
      requires = {
        { id = 4239, name = "Nettle tea" },
        { id = 4244, name = "Porcelain cup" },
      },
      text = "Use the nettle tea on the porcelain cup.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToVelorina",
          when = {
            {
              any = {
                { box = { 3653, 3457, 3710, 3507, 0 } },
                { box = { 3669, 3508, 3710, 3510, 0 } },
                { box = { 3672, 3511, 3710, 3513, 0 } },
                { box = { 3675, 3514, 3710, 3516, 0 } },
                { box = { 3684, 3517, 3693, 3532, 0 } },
                { box = { 3661, 3454, 3674, 3456, 0 } },
                { box = { 3675, 3456, 3709, 3456, 0 } },
                { box = { 3694, 3454, 3706, 3455, 0 } },
              },
            },
          },
        },
        { id = "enterPhas", when = {} },
      },
      trackerValue = 0,
    },
    { id = "talkToNecrovarus", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToVelorinaAfterNecro",
          when = {
            {
              any = {
                { box = { 3653, 3457, 3710, 3507, 0 } },
                { box = { 3669, 3508, 3710, 3510, 0 } },
                { box = { 3672, 3511, 3710, 3513, 0 } },
                { box = { 3675, 3514, 3710, 3516, 0 } },
                { box = { 3684, 3517, 3693, 3532, 0 } },
                { box = { 3661, 3454, 3674, 3456, 0 } },
                { box = { 3675, 3456, 3709, 3456, 0 } },
                { box = { 3694, 3454, 3706, 3455, 0 } },
              },
            },
          },
        },
        { id = "enterPhasAfterNecro", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToCroneAgain",
          when = {
            { has = 1978 },
          },
        },
        {
          id = "useMilkOnTea",
          when = {
            { has = 1978 },
          },
        },
        {
          id = "useTeaOnCup",
          when = {
            { has = 4244 },
          },
        },
        { id = "talkToCrone", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "returnToCrone",
          when = {
            {
              all = {
                { eq = 1, varbit = "AHOY_GIVEN_BOOK" },
                { eq = 1, varbit = "AHOY_GIVEN_MANUAL" },
                { eq = 1, varbit = "AHOY_GIVEN_ROBES" },
              },
            },
          },
        },
        {
          ["goto"] = "getRobesSteps",
          when = {
            {
              all = {
                { eq = 1, varbit = "AHOY_GIVEN_BOOK" },
                { eq = 1, varbit = "AHOY_GIVEN_MANUAL" },
              },
            },
          },
        },
        {
          ["goto"] = "getManualSteps",
          when = {
            { eq = 1, varbit = "AHOY_GIVEN_BOOK" },
          },
        },
        { ["goto"] = "getBookSteps", when = {} },
      },
      trackerValue = 4,
    },
    { id = "bringCroneAmulet", trackerValue = 5 },
    { id = "talkToNecroAfterCurse", trackerValue = 6 },
    {
      rules = {
        {
          id = "talkToVelorinaFinal",
          when = {
            {
              any = {
                { box = { 3653, 3457, 3710, 3507, 0 } },
                { box = { 3669, 3508, 3710, 3510, 0 } },
                { box = { 3672, 3511, 3710, 3513, 0 } },
                { box = { 3675, 3514, 3710, 3516, 0 } },
                { box = { 3684, 3517, 3693, 3532, 0 } },
                { box = { 3661, 3454, 3674, 3456, 0 } },
                { box = { 3675, 3456, 3709, 3456, 0 } },
                { box = { 3694, 3454, 3706, 3455, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3660, 3508, 0 }, kind = "object", name = "AHOY_TOWN_BARRIER" },
          },
          requires = {
            { id = 552, name = "Ghostspeak amulet" },
          },
          text = "Enter Port Phasmatys. You don't need ecto-tokens for this any more.",
          when = {},
        },
      },
      trackerValue = 7,
    },
  },
  spec = "1.0",
}
