return {
  id = "zogre_flesh_eaters",
  title = "Zogre Flesh Eaters",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Big Chompy Bird Hunting" },
      { title = "Jungle Potion" },
    },
    skills = {
      { level = 4, skill = "Smithing" },
      { level = 8, skill = "Herblore" },
      { level = 30, skill = "Ranged" },
    },
  },
  itemsRequired = {
    {
      id = -1,
      name = "Either brutal arrows or Crumble Undead for fighting Slash Bash",
      quantity = -1,
    },
  },
  enemies = {
    { name = "Slash Bash (level 111)" },
    { name = "Zombie (level 39)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "2000 Fletching XP",
      "2000 Ranged XP",
      "2000 Herblore XP",
      "3 x Ourg Bones",
      "2 x Zogre Bones",
      "Ability to make Relicym's balm",
      "Ability to fletch Comp Ogre Bows and Brutal Arrows",
      "Ability to wear Inoculation Bracelets",
    },
  },
  sections = {
    {
      steps = {
        "talkToGrish",
        "talkToGuard",
        "goDownStairs",
        "searchSkeleton",
        "killZombie",
        "openBackpack",
        "searchLectern",
        "searchCoffin",
        "useKnifeOnCoffin",
        "openCoffin",
        "searchCoffinProperly",
      },
      name = "Starting off",
    },
    {
      steps = {
        "talkToZavistic",
        "goUpToSith",
        "searchWardrobe",
        "searchCupboard",
        "searchDrawers",
        "usePapyrusOnSith",
        "useTankardOnBartender",
        "usePortraitOnBartender",
        "bringSignedPortraitToZavistic",
      },
      name = "Investigating",
    },
    {
      steps = { "goUpToSithAgain", "usePotionOnTea", "goDownstairsFromSith", "goUpToOgreSith", "talkToSithForAnswers" },
      name = "Discover the truth",
    },
    {
      requirements = {
        {
          id = -1,
          name = "Either brutal arrows or Crumble Undead for fighting Slash Bash",
          quantity = -1,
        },
      },
      steps = {
        "talkToGrishForKey",
        "talkToGrishForBow",
        "climbBarricadeForBoss",
        "goDownStairsForBoss",
        "enterDoors",
        "goDownToBoss",
        "searchStand",
        "pickUpOgreArtefact",
        "returnArtefactToGrish",
      },
      name = "Help the ogres",
    },
  },
  stepDefs = {
    askAboutRemovingDisease = {
      id = "askAboutRemovingDisease",
      dialog = { "How do I get rid of the disease?" },
      highlights = {
        { coords = { 2591, 3104, 1 }, kind = "object", name = "ZOGRE_SITHIK_BED_ENTITY" },
      },
      text = "Talk to the transformed Sithik Ints for answers.",
    },
    askAboutRemovingUndead = {
      id = "askAboutRemovingUndead",
      dialog = { "How do I get rid of the undead ogres?" },
      highlights = {
        { coords = { 2591, 3104, 1 }, kind = "object", name = "ZOGRE_SITHIK_BED_ENTITY" },
      },
      text = "Talk to the transformed Sithik Ints for answers.",
    },
    bringSignedPortraitToZavistic = {
      id = "bringSignedPortraitToZavistic",
      dialog = { "I'm here about the sicks...err Zogres", "I have some items that I'd like you to look at." },
      highlights = {
        { coords = { 2598, 3087, 0 }, kind = "npc", name = "ZOGRE_HUMAN_ZAVISTIC_RARVE" },
      },
      requires = {
        { id = 4816, name = "Signed portrait" },
        { id = 4829, name = "Book of 'h.a.m'" },
        { id = 4837, name = "Necromancy book" },
      },
      text = "Bring the books and signed portrait to Zavistic Rarve at the Yanille Wizards' Guild. If you don't have 66 Magic, ring the bell outside the guild.",
    },
    climbBarricadeForBoss = {
      id = "climbBarricadeForBoss",
      dialog = { "Sorry, I have to go." },
      highlights = {
        { coords = { 2456, 3048, 0 }, kind = "object", name = "ZOGRE_MULTI_BLOCKING_BARRICADE_L" },
      },
      requires = {
        { id = 4839, name = "Ogre gate key" },
      },
      text = "Climb over the barricade east of Grish, prepared to fight Slash Bash.",
    },
    dropPortraitAndSearchDrawers = {
      id = "dropPortraitAndSearchDrawers",
      highlights = {
        { coords = { 2593, 3103, 1 }, kind = "object", name = "SITHIKS_DRAWERS" },
      },
      text = "The portrait drawn is wrong. Drop it and try drawing him again.",
    },
    enterDoors = {
      id = "enterDoors",
      highlights = {
        { coords = { 2442, 9433, 2 }, kind = "object", name = "OGRE_CAVEDOORL" },
      },
      requires = {
        { id = 4839, name = "Ogre gate key" },
      },
      text = "Enter the doors at the west side of the area.",
    },
    goDownStairs = {
      id = "goDownStairs",
      highlights = {
        { coords = { 2486, 3043, 0 }, kind = "object", name = "OGRE_STAIRS_DOWN" },
      },
      text = "Climb down the stairs to the east.",
    },
    goDownStairsForBoss = {
      id = "goDownStairsForBoss",
      highlights = {
        { coords = { 2486, 3043, 0 }, kind = "object", name = "OGRE_STAIRS_DOWN" },
      },
      text = "Climb down the stairs to the east.",
    },
    goDownToBoss = {
      id = "goDownToBoss",
      highlights = {
        { coords = { 2444, 9418, 2 }, kind = "object", name = "OGRE_STAIRS_DOWN" },
      },
      text = "Go down the stairs to the boss.",
    },
    goDownstairsFromSith = {
      id = "goDownstairsFromSith",
      highlights = {
        { coords = { 2597, 3107, 1 }, kind = "object", name = "LADDERTOP2" },
      },
      text = "Leave Sithik Int's house.",
    },
    goUpToOgreSith = {
      id = "goUpToOgreSith",
      highlights = {
        { coords = { 2597, 3107, 0 }, kind = "object", name = "LADDER" },
      },
      text = "Go upstairs to Sithik again.",
    },
    goUpToSith = {
      id = "goUpToSith",
      highlights = {
        { coords = { 2597, 3107, 0 }, kind = "object", name = "LADDER" },
      },
      substeps = {
        { id = "talkToSith" },
      },
      text = "Go upstairs and talk to Sithik in the house north of the Wizards' Guild.",
    },
    goUpToSithAgain = {
      id = "goUpToSithAgain",
      highlights = {
        { coords = { 2597, 3107, 0 }, kind = "object", name = "LADDER" },
      },
      requires = {
        { id = 4836, name = "Strange potion" },
      },
      text = "Go upstairs and talk to Sithik in the house north of the Wizards' Guild.",
    },
    killZombie = {
      id = "killZombie",
      highlights = {
        { coords = { 2442, 9459, 2 }, kind = "npc", name = "ZOGRE_HUMAN_BRENTLE_VAHN" },
      },
      text = "Kill the zombie which appeared, and pick up the ruined backpack that appeared.",
    },
    openBackpack = {
      id = "openBackpack",
      requires = {
        { name = "Ruined backpack" },
      },
      text = "Open the backpack for a knife and a dragon inn tankard.",
    },
    openCoffin = {
      id = "openCoffin",
      highlights = {
        { coords = { 2439, 9459, 2 }, kind = "object", name = "ZOGRE_COFFIN_SPECIAL_ENTITY" },
      },
      text = "Search the coffin next to the skeleton again. It may take a few attempts to open.",
    },
    pickUpOgreArtefact = {
      id = "pickUpOgreArtefact",
      requires = {
        { id = 4818, name = "Ogre artefact" },
      },
      text = "Pick up the ogre artefact.",
    },
    returnArtefactToGrish = {
      id = "returnArtefactToGrish",
      dialog = { "Yeah, I have them here!" },
      highlights = {
        { coords = { 2447, 3049, 0 }, kind = "npc", name = "ZOGRE_OGRE_SHAMAN" },
      },
      requires = {
        { id = 4818, name = "Ogre artefact" },
      },
      text = "Return to Grish with the ogre artefact.",
    },
    searchCoffin = {
      id = "searchCoffin",
      highlights = {
        { coords = { 2439, 9459, 2 }, kind = "object", name = "ZOGRE_COFFIN_SPECIAL_ENTITY" },
      },
      text = "Search the ogre coffin next to the skeleton.",
    },
    searchCoffinProperly = {
      id = "searchCoffinProperly",
      highlights = {
        { coords = { 2439, 9459, 2 }, kind = "object", name = "ZOGRE_COFFIN_SPECIAL_ENTITY" },
      },
      text = "Search the coffin for a black prism.",
    },
    searchCupboard = {
      id = "searchCupboard",
      highlights = {
        { coords = { 2593, 3105, 1 }, kind = "object", name = "SITHIKS_CUPBOARD" },
      },
      text = "Search Sithik's cupboard.",
    },
    searchDrawers = {
      id = "searchDrawers",
      highlights = {
        { coords = { 2593, 3103, 1 }, kind = "object", name = "SITHIKS_DRAWERS" },
      },
      substeps = {
        { id = "dropPortraitAndSearchDrawers" },
      },
      text = "Search Sithik's drawers for more papyrus.",
    },
    searchLectern = {
      id = "searchLectern",
      highlights = {
        { coords = { 2443, 9459, 2 }, kind = "object", name = "ZOGRE_LECTURN" },
      },
      text = "Search the broken lecturn in the north west corner of the tombs.",
    },
    searchSkeleton = {
      id = "searchSkeleton",
      highlights = {
        { coords = { 2442, 9459, 2 }, kind = "object", name = "ZOGRE_BRENTLE_SKELETON" },
      },
      text = "Search the skeleton in the north west corner of this area.",
    },
    searchStand = {
      id = "searchStand",
      highlights = {
        { coords = { 2483, 9445, 0 }, kind = "object", name = "ZOGRE_STAND" },
      },
      text = "Search the stand in the north east corner, and kill Slash Bash when he spawns.",
    },
    searchWardrobe = {
      id = "searchWardrobe",
      highlights = {
        { coords = { 2590, 3103, 1 }, kind = "object", name = "SITHIKS_WARDROBE" },
      },
      text = "Search Sithik's wardrobe.",
    },
    talkToGrish = {
      id = "talkToGrish",
      dialog = {
        "What do you mean sickies?",
        "Can I help in any way?",
        "Ok, I'll check things out then and report back.",
        "Yes, I'm really sure!",
        "Yes, I want to help you out and find out about the zogres.",
      },
      highlights = {
        { coords = { 2447, 3049, 0 }, kind = "npc", name = "ZOGRE_OGRE_SHAMAN" },
      },
      text = "Talk to Grish south of Castle Wars.",
    },
    talkToGrishForBow = {
      id = "talkToGrishForBow",
      dialog = { "There must be an easier way to kill these zogres!" },
      highlights = {
        { coords = { 2447, 3049, 0 }, kind = "npc", name = "ZOGRE_OGRE_SHAMAN" },
      },
      text = "Talk to Grish south of Castle Wars again to learn how to make composite ogre bows.",
    },
    talkToGrishForKey = {
      id = "talkToGrishForKey",
      dialog = { "I found who's responsible for the Zogres being here." },
      highlights = {
        { coords = { 2447, 3049, 0 }, kind = "npc", name = "ZOGRE_OGRE_SHAMAN" },
      },
      text = "Talk to Grish south of Castle Wars. Be prepared to fight Slash Bash. You'll need to use either brutal arrows or the Crumble Undead spell.",
    },
    talkToGuard = {
      id = "talkToGuard",
      highlights = {
        { coords = { 2454, 3048, 0 }, kind = "npc", name = "ZOGRE_OGRE_GUARD" },
      },
      text = "Talk to the guard east of Grish.",
    },
    talkToSith = {
      id = "talkToSith",
      dialog = { "Do you mind if I look around?" },
      highlights = {
        { coords = { 2591, 3104, 1 }, kind = "object", name = "ZOGRE_SITHIK_BED_ENTITY" },
      },
      text = "Talk to Sithik Ints in the bed to the west.",
    },
    talkToSithForAnswers = {
      id = "talkToSithForAnswers",
      dialog = { "How do I remove the effects of the spell from the area?" },
      highlights = {
        { coords = { 2591, 3104, 1 }, kind = "object", name = "ZOGRE_SITHIK_BED_ENTITY" },
      },
      substeps = {
        { id = "askAboutRemovingDisease" },
        { id = "askAboutRemovingUndead" },
      },
      text = "Talk to the transformed Sithik Ints for answers.",
    },
    talkToZavistic = {
      id = "talkToZavistic",
      dialog = { "I'm here about the sicks...err Zogres" },
      highlights = {
        { coords = { 2598, 3087, 0 }, kind = "npc", name = "ZOGRE_HUMAN_ZAVISTIC_RARVE" },
      },
      text = "Talk to Zavistic Rarve at the Yanille Wizards' Guild. If you don't have 66 Magic, ring the bell outside the guild.",
    },
    useKnifeOnCoffin = {
      id = "useKnifeOnCoffin",
      highlights = {
        { coords = { 2439, 9459, 2 }, kind = "object", name = "ZOGRE_COFFIN_SPECIAL_ENTITY" },
        { id = 946, kind = "item" },
      },
      requires = {
        { id = 946, name = "Knife" },
      },
      text = "Use a knife on the ogre coffin next to the skeleton.",
    },
    usePapyrusOnSith = {
      id = "usePapyrusOnSith",
      highlights = {
        { coords = { 2591, 3104, 1 }, kind = "object", name = "ZOGRE_SITHIK_BED_ENTITY" },
        { id = 970, kind = "item" },
      },
      requires = {
        { id = 970, name = "Papyrus" },
        { id = 973, name = "Charcoal" },
      },
      text = "Use the papyrus on Sithik Ints.",
    },
    usePortraitOnBartender = {
      id = "usePortraitOnBartender",
      highlights = {
        { coords = { 2555, 3080, 0 }, kind = "npc", name = "DRAGON_BARTENDER" },
        { id = 4814, kind = "item" },
      },
      requires = {
        { id = 4814, name = "Sithik portrait" },
      },
      text = "Use the portrait on the bartender.",
    },
    usePotionOnTea = {
      id = "usePotionOnTea",
      highlights = {
        { coords = { 2593, 3103, 1 }, kind = "tile" },
        { id = 4836, kind = "item" },
      },
      requires = {
        { id = 4836, name = "Strange potion" },
      },
      text = "Use the strange potion on the cup of tea next to Sithik.",
    },
    useTankardOnBartender = {
      id = "useTankardOnBartender",
      highlights = {
        { coords = { 2555, 3080, 0 }, kind = "npc", name = "DRAGON_BARTENDER" },
        { id = 4811, kind = "item" },
      },
      requires = {
        { id = 4811, name = "Dragon inn tankard" },
      },
      text = "Travel to the Dragon Inn in Yanille and use the dragon inn tankard on the bartender.",
    },
  },
  steps = {
    { id = "talkToGrish", trackerValue = 0 },
    { id = "talkToGuard", trackerValue = 2 },
    {
      rules = {
        {
          id = "bringSignedPortraitToZavistic",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNHAMBOOK" },
                    { has = 4829 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNNECROBOOK" },
                    { has = 4837 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNSIGNEDPORTRAIT" },
                    { has = 4816 },
                  },
                },
              },
            },
          },
        },
        {
          id = "usePortraitOnBartender",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNHAMBOOK" },
                    { has = 4829 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNNECROBOOK" },
                    { has = 4837 },
                  },
                },
                { has = 4814 },
                { eq = 1, varbit = "THZFE_INNKEEPERMUGSHOWN" },
              },
            },
          },
        },
        {
          id = "useTankardOnBartender",
          when = {
            {
              all = {
                { has = 4811 },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNHAMBOOK" },
                    { has = 4829 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNNECROBOOK" },
                    { has = 4837 },
                  },
                },
                { has = 4814 },
              },
            },
          },
        },
        {
          id = "usePapyrusOnSith",
          when = {
            {
              all = {
                { has = 4811 },
                { box = { 2590, 3102, 2598, 3108, 1 } },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNHAMBOOK" },
                    { has = 4829 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNNECROBOOK" },
                    { has = 4837 },
                  },
                },
                { has = 970 },
              },
            },
          },
        },
        {
          id = "dropPortraitAndSearchDrawers",
          when = {
            {
              all = {
                { has = 4811 },
                { box = { 2590, 3102, 2598, 3108, 1 } },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNHAMBOOK" },
                    { has = 4829 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNNECROBOOK" },
                    { has = 4837 },
                  },
                },
                { has = 4814 },
              },
            },
          },
        },
        {
          id = "searchDrawers",
          when = {
            {
              all = {
                { has = 4811 },
                { box = { 2590, 3102, 2598, 3108, 1 } },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNHAMBOOK" },
                    { has = 4829 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNNECROBOOK" },
                    { has = 4837 },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchCupboard",
          when = {
            {
              all = {
                { has = 4811 },
                { box = { 2590, 3102, 2598, 3108, 1 } },
                {
                  any = {
                    { eq = 1, varbit = "THZFE_SHOWNHAMBOOK" },
                    { has = 4829 },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchWardrobe",
          when = {
            {
              all = {
                { has = 4811 },
                { box = { 2590, 3102, 2598, 3108, 1 } },
                { eq = 5, varbit = "THZFE_PRISMSEARCH" },
              },
            },
          },
        },
        {
          id = "talkToSith",
          when = {
            {
              all = {
                { has = 4811 },
                { gte = 4, varbit = "THZFE_PRISMSEARCH" },
                { box = { 2590, 3102, 2598, 3108, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToSith",
          when = {
            {
              all = {
                { has = 4811 },
                { gte = 4, varbit = "THZFE_PRISMSEARCH" },
              },
            },
          },
        },
        {
          id = "talkToZavistic",
          when = {
            {
              all = {
                { has = 4811 },
                { has = 4809 },
                { has = 4808 },
              },
            },
          },
        },
        {
          id = "searchCoffinProperly",
          when = {
            {
              all = {
                { box = { 2434, 9400, 2494, 9474, 2 } },
                { has = 4811 },
                { has = 4809 },
                { eq = 3, varbit = "THZFE_PRISMSEARCH" },
              },
            },
          },
        },
        {
          id = "openCoffin",
          when = {
            {
              all = {
                { box = { 2434, 9400, 2494, 9474, 2 } },
                { has = 4811 },
                { has = 4809 },
                { eq = 2, varbit = "THZFE_PRISMSEARCH" },
              },
            },
          },
        },
        {
          id = "useKnifeOnCoffin",
          when = {
            {
              all = {
                { box = { 2434, 9400, 2494, 9474, 2 } },
                { has = 4811 },
                { has = 4809 },
                { eq = 1, varbit = "THZFE_PRISMSEARCH" },
              },
            },
          },
        },
        {
          id = "searchCoffin",
          when = {
            {
              all = {
                { box = { 2434, 9400, 2494, 9474, 2 } },
                { has = 4811 },
                { has = 4809 },
              },
            },
          },
        },
        {
          id = "searchLectern",
          when = {
            {
              all = {
                { box = { 2434, 9400, 2494, 9474, 2 } },
                { has = 4811 },
              },
            },
          },
        },
        {
          id = "openBackpack",
          when = {
            {
              all = {
                { box = { 2434, 9400, 2494, 9474, 2 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchSkeleton",
          when = {
            { box = { 2434, 9400, 2494, 9474, 2 } },
          },
        },
        {
          id = "goDownStairs",
          when = {
            { box = { 2456, 3037, 2491, 3058, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2456, 3048, 0 }, kind = "object", name = "ZOGRE_MULTI_BLOCKING_BARRICADE_L" },
          },
          text = "Climb over the barricade east of Grish.",
          when = {},
        },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "usePotionOnTea",
          when = {
            { box = { 2590, 3102, 2598, 3108, 1 } },
          },
        },
        { id = "goUpToSithAgain", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "usePotionOnTea",
          when = {
            { box = { 2590, 3102, 2598, 3108, 1 } },
          },
        },
        { id = "goUpToSithAgain", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToSithForAnswers",
          when = {
            {
              all = {
                { eq = 1, varbit = "THZFE_SITHIK_TRANSFORMED" },
                { box = { 2590, 3102, 2598, 3108, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToOgreSith",
          when = {
            { eq = 1, varbit = "THZFE_SITHIK_TRANSFORMED" },
          },
        },
        { id = "goDownstairsFromSith", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToGrishForKey",
          when = {
            {
              all = {
                { eq = 1, varbit = "THZFE_MAKEBRUTALARROW" },
                { eq = 1, varbit = "THZFE_MAKECUREDISEASE" },
              },
            },
          },
        },
        {
          id = "askAboutRemovingDisease",
          when = {
            {
              all = {
                { eq = 1, varbit = "THZFE_MAKEBRUTALARROW" },
                { box = { 2590, 3102, 2598, 3108, 1 } },
              },
            },
          },
        },
        {
          id = "askAboutRemovingUndead",
          when = {
            { box = { 2590, 3102, 2598, 3108, 1 } },
          },
        },
        { id = "goUpToOgreSith", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "searchStand",
          when = {
            { box = { 2432, 9409, 2492, 9465, 0 } },
          },
        },
        {
          id = "goDownToBoss",
          when = {
            {
              all = {
                { box = { 2433, 9408, 2449, 9432, 2 } },
                { eq = 1, varbit = "THZFE_MAKECOMPOZOGREBOW" },
              },
            },
          },
        },
        {
          id = "enterDoors",
          when = {
            {
              all = {
                { box = { 2434, 9400, 2494, 9474, 2 } },
                { eq = 1, varbit = "THZFE_MAKECOMPOZOGREBOW" },
              },
            },
          },
        },
        {
          id = "goDownStairsForBoss",
          when = {
            {
              all = {
                { box = { 2456, 3037, 2491, 3058, 0 } },
                { eq = 1, varbit = "THZFE_MAKECOMPOZOGREBOW" },
              },
            },
          },
        },
        {
          id = "climbBarricadeForBoss",
          when = {
            { eq = 1, varbit = "THZFE_MAKECOMPOZOGREBOW" },
          },
        },
        { id = "talkToGrishForBow", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "pickUpOgreArtefact",
          when = {
            { npc = 4818 },
          },
        },
        { id = "returnArtefactToGrish", when = {} },
      },
      trackerValue = 12,
    },
  },
  spec = "1.0",
}
