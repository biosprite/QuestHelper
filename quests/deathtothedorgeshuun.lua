return {
  id = "death_to_the_dorgeshuun",
  title = "Death To The Dorgeshuun",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DTTD_BASE" },
  requirements = {
    quests = {
      { title = "The Lost Tribe" },
    },
    skills = {
      { boostable = true, level = 23, skill = "Agility" },
      { level = 23, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { name = "A light source" },
    { name = "2 full ham robe sets (7 pieces/set)" },
    { id = 590, name = "Tinderbox" },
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
    { id = -1, name = "Magic or melee combat gear", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 14756, name = "Lumbridge teleports", quantity = 3 },
      { id = 3867, name = "Games necklace (requires Tears of Guthix to teleport to Juna)" },
    },
  },
  enemies = {
    { name = "3 H.A.M. Guards (level 22)" },
    { name = "Sigmund (level 50, melee or magic only)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "2000 Thieving XP",
      "2000 Ranged XP",
      "Ability to use Dorgeshuun Special Attacks",
      "Access to H.A.M. Store Rooms.",
      "Access to Dorgesh-Kann.",
    },
  },
  sections = {
    {
      requirements = {
        { name = "A light source" },
        { name = "2 full ham robe sets (7 pieces/set)" },
      },
      steps = { "goTalkToMistag", "goTalkToZanik" },
      name = "Starting off",
    },
    {
      requirements = {
        { name = "A light source" },
        { name = "2 full ham robe sets (7 pieces/set)" },
      },
      steps = {
        "goTalkToCook",
        "goTalkToDuke",
        "goOutsideSteps",
        "goTalkToWoman",
        "goTalkToGuide",
        "goTalkToBob",
        "goTalkToAereck",
        "goNearGoblins",
        "goTalkToShopkeeper",
        "talkToZanikAboutOrigin",
      },
      name = "Exploring Lumbridge",
    },
    {
      requirements = {
        { name = "A light source" },
        { name = "Full ham robe sets (7 pieces)(equipped)" },
      },
      steps = { "goIntoHamLair", "talkToJohanhus", "listenToSpeaker", "standNearTrapdoor", "goDownTrapdoor" },
      name = "Infiltrate the H.A.M",
    },
    {
      steps = {
        "standBehindGuard1",
        "talkToGuard2",
        "tellZanikToKillGuard3RealStep",
        "standNearGuard4",
        "tellZanikToWaitForGuard4",
        "runSouthToLureGuard4",
        "standNearGuard5",
        "tellZanikToWaitForGuard5RealStep",
        "lureGuard5RealStep",
        "listenToDoor",
      },
      name = "Reaching the meeting",
    },
    {
      requirements = {
        { name = "A light source" },
        { id = 590, name = "Tinderbox" },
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
      },
      steps = { "checkZanikCorpse", "goToJunaSteps", "learnZanikStory" },
      name = "Saving Zanik",
    },
    {
      requirements = {
        { name = "Full ham robe sets (7 pieces)(equipped)" },
        { id = -1, name = "Magic or melee combat gear", quantity = -1 },
      },
      steps = {
        "goGetZanikForMill",
        "searchCrate",
        "enterMill",
        "killGuards",
        "killSigmund",
        "smashDrill",
        "enterExit",
      },
      name = "Foiling H.A.M",
    },
  },
  shared = {
    goClearRocks = {
      rules = {
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Take Zanik to Juna in the Lumbridge Swamp. Using a games necklace is recommended.",
    },
    goDownToBasement = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 3209, 3216, 0 }, kind = "object", name = "QIP_COOK_TRAPDOOR_OPEN" },
          },
          text = "Enter the Lumbridge Castle basement.",
          when = {},
        },
      },
    },
    goGetZanikForMill = {
      dialog = { "Let's go!" },
      rules = {
        { ["goto"] = "goHaveZanikFollow", when = {} },
      },
      text = "Talk to Zanik under the Lumbridge Castle.",
    },
    goHaveZanikFollow = {
      dialog = { "Yes.", "Yes please!" },
      rules = {
        {
          id = "talkToZanik",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Talk to Zanik in Lumbridge Castle's basement.",
    },
    goIntoHamLair = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3166, 3252, 0 }, kind = "object", name = "HAM_MULTI_TRAPDOOR" },
          },
          text = "",
          when = {},
        },
      },
      text = "Enter the H.A.M lair west of Lumbridge.",
    },
    goNearGoblins = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3247, 3235, 0 }, kind = "tile" },
          },
          text = "",
          when = {},
        },
      },
      text = "Approach the goblins east of the River Lum.",
    },
    goOutsideSteps = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3217, 3219, 0 }, kind = "tile" },
          },
          text = "",
          when = {},
        },
      },
      text = "Leave the castle, and go through the entire leaving cutscene. If you cut it short, enter/leave again.",
    },
    goTalkToAereck = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3244, 3210, 0 }, kind = "npc", name = "FATHER_AERECK" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to Father Aereck.",
    },
    goTalkToDuke = {
      rules = {
        {
          highlights = {
            { coords = { 3210, 3222, 1 }, kind = "npc", name = "DUKE_OF_LUMBRIDGE" },
          },
          text = "",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 3205, 3208, 0 }, kind = "object", name = "SPIRALSTAIRS" },
          },
          text = "Go up to the first floor of Lumbridge Castle.",
          when = {},
        },
      },
      text = "Talk to the Duke.",
    },
    goTalkToShopkeeper = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3211, 3247, 0 }, kind = "npc", name = "GENERALSHOPKEEPER1" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Lumbridge General Store shopkeeper.",
    },
    goTalkToWoman = {
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3224, 3218, 0 }, kind = "npc", name = "DSKIN_W_ARDOUNGECITIZEN2" },
            { kind = "npc", name = "MAN3" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to any man or woman around Lumbridge.",
    },
    goToJunaSteps = {
      rules = {
        {
          highlights = {
            { coords = { 3224, 9602, 0 }, kind = "object", name = "LOST_TRIBE_HOLE_2" },
          },
          text = "Climb into the Lumbridge Swamp.",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Take Zanik to Juna in the Lumbridge Swamp. Using a games necklace is recommended.",
    },
  },
  stepDefs = {
    checkZanikCorpse = {
      id = "checkZanikCorpse",
      highlights = {
        { coords = { 3161, 3246, 0 }, kind = "object", name = "DTTD_ZANIK_CORPSE" },
      },
      substeps = {
        { id = "leaveHamBase" },
      },
      text = "Inspect Zanik outside the H.A.M base.",
    },
    climbThroughHole = {
      id = "climbThroughHole",
      highlights = {
        { coords = { 3219, 9618, 0 }, kind = "object", name = "LOST_TRIBE_CELLAR_WALL" },
      },
      text = "",
    },
    enterExit = {
      id = "enterExit",
      highlights = {
        { coords = { 3245, 9661, 0 }, kind = "object", name = "DTTD_TUNNEL_MILLSIDE" },
      },
      text = "Leave the area via the exit to the south to finish the quest.",
    },
    enterMill = {
      id = "enterMill",
      highlights = {
        { coords = { 3230, 3286, 0 }, kind = "object", name = "DTTD_MILL_TRAPDOOR" },
      },
      requires = {
        { id = -1, name = "Magic or melee combat gear", quantity = -1 },
      },
      text = "Enter the trapdoor outside the farm.",
    },
    goDownFromF1 = {
      id = "goDownFromF1",
      dialog = { "Climb down the stairs." },
      highlights = {
        { coords = { 3205, 3208, 1 }, kind = "object", name = "SPIRALSTAIRSMIDDLE" },
      },
      text = "Go down the staircase.",
    },
    goDownFromF2 = {
      id = "goDownFromF2",
      highlights = {
        { coords = { 3205, 3208, 2 }, kind = "object", name = "SPIRALSTAIRSTOP" },
      },
      text = "Go downstairs.",
    },
    goDownTrapdoor = {
      id = "goDownTrapdoor",
      highlights = {
        { coords = { 3166, 9622, 0 }, kind = "object", name = "DTTD_HAM_TRAPDOOR" },
      },
      text = "Picklock the trapdoor south of the stage and go down it.",
    },
    goTalkToBob = {
      id = "goTalkToBob",
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3231, 3208, 0 }, kind = "npc", name = "TWOCATS_BOB_CUTSCENE" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to Bob in south Lumbridge.",
    },
    goTalkToCook = {
      id = "goTalkToCook",
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3209, 3215, 0 }, kind = "npc", name = "COOK" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Lumbridge Cook.",
    },
    goTalkToGuide = {
      id = "goTalkToGuide",
      rules = {
        {
          id = "goDownFromF2",
          when = {
            { box = { 3203, 3206, 3217, 3231, 2 } },
          },
        },
        {
          id = "goDownFromF1",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        {
          id = "goUpFromBasement",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3238, 3220, 0 }, kind = "npc", name = "LUMBRIDGE_GUIDE" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to the Lumbridge Sage.",
    },
    goTalkToMistag = {
      id = "goTalkToMistag",
      dialog = { "What is this favour?", "I'll act as a guide.", "Yes." },
      rules = {
        {
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "npc", name = "LOST_TRIBE_MISTAG" },
          },
          text = "",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3230, 9610, 0 }, kind = "npc", name = "LOST_TRIBE_GUIDE" },
          },
          text = "Travel with Kazgar to shortcut to Mistag.",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Travel through the tunnels under Lumbridge Castle until you reach Mistag, then talk to him.",
    },
    goTalkToZanik = {
      id = "goTalkToZanik",
      rules = {
        {
          dialog = { "Can you show me the way out of the mines?" },
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "npc", name = "LOST_TRIBE_MISTAG" },
          },
          text = "Travel with Mistag back to Lumbridge.",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "talkToZanik",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Talk to Zanik in Lumbridge Castle's basement.",
    },
    goUpFromBasement = {
      id = "goUpFromBasement",
      highlights = {
        { coords = { 3209, 9616, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "Go up to the surface.",
    },
    killGuards = {
      id = "killGuards",
      highlights = {
        { coords = { 2000, 5087, 0 }, kind = "tile" },
      },
      text = "Kill the guards to the west.",
    },
    killSigmund = {
      id = "killSigmund",
      highlights = {
        { coords = { 2000, 5087, 0 }, kind = "npc", name = "DTTD_SIGMUND_MELEE" },
      },
      requires = {
        { id = -1, name = "Magic or melee combat gear", quantity = -1 },
      },
      text = "Defeat Sigmund. You need to use magic or melee to hurt him.",
    },
    learnZanikStory = {
      id = "learnZanikStory",
      rules = {
        {
          id = "talkToZanik",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "goHaveZanikFollow", when = {} },
      },
      text = "Talk to Zanik about what happened to her.",
    },
    leaveHamBase = {
      id = "leaveHamBase",
      highlights = {
        { coords = { 3149, 9653, 0 }, kind = "object", name = "OSF_HAM_LADDER" },
      },
      text = "Leave the H.A.M base and inspect Zanik just outside it.",
    },
    listenToDoor = {
      id = "listenToDoor",
      highlights = {
        { coords = { 2571, 5204, 0 }, kind = "object", name = "DTTD_DOORL_LISTENAT" },
      },
      text = "Listen to the large door.",
    },
    listenToSpeaker = {
      id = "listenToSpeaker",
      highlights = {
        { coords = { 3166, 9623, 0 }, kind = "tile" },
      },
      text = "Go stand at the south of the stage until Zanik talks about the speaker. Don't skip the dialog.",
    },
    lureGuard5RealStep = {
      id = "lureGuard5RealStep",
      highlights = {
        { coords = { 2566, 5201, 0 }, kind = "tile" },
      },
      text = "Approach the final guard from the west so Zanik can kill them.",
    },
    runSouthToLureGuard4 = {
      id = "runSouthToLureGuard4",
      highlights = {
        { coords = { 2577, 5191, 0 }, kind = "tile" },
      },
      text = "Run east then south to lure the guard past Zanik.",
    },
    searchCrate = {
      id = "searchCrate",
      dialog = { "I don't know, what are you thinking?", "Good idea." },
      highlights = {
        { coords = { 3228, 3280, 0 }, kind = "object", name = "DTTD_MACHINE_CRATE_OPEN_WITH_LID" },
      },
      requires = {
        { id = -1, name = "Magic or melee combat gear", quantity = -1 },
      },
      text = "Search a crate south of the farm east of Lumbridge. If Zanik isn't appearing when doing so, call her in the 'Worn equipment' tab with the 'Call follower' button with a whistle icon.",
    },
    smashDrill = {
      id = "smashDrill",
      highlights = {
        { coords = { 1998, 5088, 0 }, kind = "object", name = "DTTD_DRILLING_MACHINE" },
      },
      text = "Destroy the drilling machine.",
    },
    standBehindGuard1 = {
      id = "standBehindGuard1",
      highlights = {
        { coords = { 2569, 5189, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "talkToGuard1" },
      },
      text = "Stand behind the guard and talk to them so they turn their back to Zanik.",
    },
    standNearGuard4 = {
      id = "standNearGuard4",
      highlights = {
        { coords = { 2576, 5195, 0 }, kind = "tile" },
      },
      text = "Stand near to the next guard, then tell Zanik to wait there.",
    },
    standNearGuard5 = {
      id = "standNearGuard5",
      highlights = {
        { coords = { 2577, 5200, 0 }, kind = "tile" },
      },
      text = "Stand in the north east, just out of sight of the last guard, and tell Zanik to wait there.",
    },
    standNearTrapdoor = {
      id = "standNearTrapdoor",
      highlights = {
        { coords = { 3166, 9623, 0 }, kind = "tile" },
      },
      text = "Go stand next to the rubble south of the stage until Zanik notices it.",
    },
    talkToGuard1 = {
      id = "talkToGuard1",
      highlights = {
        { coords = { 2570, 5189, 0 }, kind = "npc", name = "DTTD_HAM_GUARD_1" },
      },
      text = "Talk to them so they turn their back to Zanik.",
    },
    talkToGuard2 = {
      id = "talkToGuard2",
      highlights = {
        { coords = { 2566, 5192, 0 }, kind = "npc", name = "DTTD_HAM_GUARD_2" },
      },
      text = "Go through the nearby crack, then out the other side. Talk to the second guard to turn them around so Zanik can kill them.",
    },
    talkToJohanhus = {
      id = "talkToJohanhus",
      dialog = { "Are you planning to do anything about the cave goblins?" },
      highlights = {
        { coords = { 3173, 9619, 0 }, kind = "npc", name = "FAVOUR_JOHANHUS_ULSBRECHT" },
      },
      text = "Talk to Johanhus in the south east of the base.",
    },
    talkToZanik = {
      id = "talkToZanik",
      highlights = {
        { coords = { 3212, 9620, 0 }, kind = "npc", name = "DTTD_ZANIK_MARKED" },
      },
      text = "",
    },
    talkToZanikAboutOrigin = {
      id = "talkToZanikAboutOrigin",
      dialog = { "Have you seen enough of Lumbridge yet?", "Yes please!" },
      highlights = {
        { kind = "npc", name = "DTTD_ZANIK_FOLLOWER" },
      },
      text = "Talk to Zanik about her head sign.",
    },
    tellZanikToKillGuard3RealStep = {
      id = "tellZanikToKillGuard3RealStep",
      dialog = { "Now!" },
      highlights = {
        { kind = "npc", name = "DTTD_ZANIK_FOLLOWER_HAM" },
      },
      text = "Wait for the third guard to be walking away, then tell Zanik to kill them.",
    },
    tellZanikToWaitForGuard4 = {
      id = "tellZanikToWaitForGuard4",
      dialog = { "Wait here." },
      highlights = {
        { kind = "npc", name = "DTTD_ZANIK_FOLLOWER_HAM" },
      },
      text = "Tell Zanik to wait.",
    },
    tellZanikToWaitForGuard5RealStep = {
      id = "tellZanikToWaitForGuard5RealStep",
      dialog = { "Wait here." },
      highlights = {
        { kind = "npc", name = "DTTD_ZANIK_FOLLOWER_HAM" },
      },
      text = "Tell Zanik to wait.",
    },
  },
  steps = {
    {
      id = "goTalkToMistag",
      dialog = { "What is this favour?", "I'll act as a guide.", "Yes." },
      rules = {
        {
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "npc", name = "LOST_TRIBE_MISTAG" },
          },
          text = "",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3230, 9610, 0 }, kind = "npc", name = "LOST_TRIBE_GUIDE" },
          },
          text = "Travel with Kazgar to shortcut to Mistag.",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Travel through the tunnels under Lumbridge Castle until you reach Mistag, then talk to him.",
      trackerValue = 0,
    },
    {
      id = "goTalkToZanik",
      rules = {
        {
          dialog = { "Can you show me the way out of the mines?" },
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "npc", name = "LOST_TRIBE_MISTAG" },
          },
          text = "Travel with Mistag back to Lumbridge.",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "talkToZanik",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Talk to Zanik in Lumbridge Castle's basement.",
      trackerValue = 1,
    },
    {
      id = "goTalkToZanik",
      rules = {
        {
          dialog = { "Can you show me the way out of the mines?" },
          highlights = {
            { coords = { 3319, 9615, 0 }, kind = "npc", name = "LOST_TRIBE_MISTAG" },
          },
          text = "Travel with Mistag back to Lumbridge.",
          when = {
            { box = { 3309, 9600, 3327, 9655, 0 } },
          },
        },
        {
          id = "climbThroughHole",
          when = {
            { box = { 3221, 9602, 3308, 9661, 0 } },
          },
        },
        {
          id = "talkToZanik",
          when = {
            { box = { 3208, 9614, 3219, 9625, 0 } },
          },
        },
        { ["goto"] = "goDownToBasement", when = {} },
      },
      text = "Talk to Zanik in Lumbridge Castle's basement.",
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToZanikAboutOrigin",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DTTD_TOUR_SUN" },
                { eq = 1, varbit = "DTTD_TOUR_DUKE" },
                { eq = 1, varbit = "DTTD_TOUR_CITIZENS" },
                { eq = 1, varbit = "DTTD_TOUR_PRIEST" },
                { eq = 1, varbit = "DTTD_TOUR_GOBLINS" },
                { eq = 1, varbit = "DTTD_TOUR_SHOP" },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToShopkeeper",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DTTD_TOUR_SUN" },
                { eq = 1, varbit = "DTTD_TOUR_DUKE" },
                { eq = 1, varbit = "DTTD_TOUR_CITIZENS" },
                { eq = 1, varbit = "DTTD_TOUR_PRIEST" },
                { eq = 1, varbit = "DTTD_TOUR_GOBLINS" },
              },
            },
          },
        },
        {
          ["goto"] = "goNearGoblins",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DTTD_TOUR_SUN" },
                { eq = 1, varbit = "DTTD_TOUR_DUKE" },
                { eq = 1, varbit = "DTTD_TOUR_CITIZENS" },
                { eq = 1, varbit = "DTTD_TOUR_PRIEST" },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToAereck",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DTTD_TOUR_SUN" },
                { eq = 1, varbit = "DTTD_TOUR_DUKE" },
                { eq = 1, varbit = "DTTD_TOUR_CITIZENS" },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToWoman",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DTTD_TOUR_SUN" },
                { eq = 1, varbit = "DTTD_TOUR_DUKE" },
              },
            },
          },
        },
        {
          ["goto"] = "goOutsideSteps",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DTTD_TOUR_DUKE" },
              },
            },
          },
        },
        {
          ["goto"] = "goTalkToDuke",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "goHaveZanikFollow", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "standNearTrapdoor",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3140, 9600, 3190, 9655, 0 } },
                { eq = 1, varbit = "DTTD_TOUR_HAM_JOHANHUS" },
                { eq = 1, varbit = "DTTD_TOUR_HAM_DEACON" },
              },
            },
          },
        },
        {
          id = "listenToSpeaker",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3140, 9600, 3190, 9655, 0 } },
                { eq = 1, varbit = "DTTD_TOUR_HAM_JOHANHUS" },
              },
            },
          },
        },
        {
          id = "talkToJohanhus",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3140, 9600, 3190, 9655, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "goIntoHamLair",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "goHaveZanikFollow", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "listenToDoor",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_5_DEAD" },
              },
            },
          },
        },
        {
          id = "lureGuard5RealStep",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_4_DEAD" },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tellZanikToWaitForGuard5RealStep",
          when = {
            {
              all = {
                { box = { 2577, 5200, 2577, 5200, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_4_DEAD" },
              },
            },
          },
        },
        {
          id = "standNearGuard5",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_4_DEAD" },
              },
            },
          },
        },
        {
          id = "runSouthToLureGuard4",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_3_DEAD" },
                {
                  ["not"] = { UNSUPPORTED = true },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "tellZanikToWaitForGuard4",
          when = {
            {
              all = {
                { box = { 2576, 5195, 2576, 5195, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_3_DEAD" },
              },
            },
          },
        },
        {
          id = "standNearGuard4",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_3_DEAD" },
              },
            },
          },
        },
        {
          id = "tellZanikToKillGuard3RealStep",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_2_DEAD" },
              },
            },
          },
        },
        {
          id = "talkToGuard2",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
                { eq = 1, varbit = "DTTD_GUARD_1_DEAD" },
              },
            },
          },
        },
        {
          id = "talkToGuard1",
          when = {
            {
              all = {
                { box = { 2569, 5189, 2569, 5189, 0 } },
              },
            },
          },
        },
        {
          id = "standBehindGuard1",
          when = {
            {
              all = {
                { box = { 2566, 5185, 2577, 5203, 0 } },
              },
            },
          },
        },
        {
          id = "goDownTrapdoor",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3140, 9600, 3190, 9655, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "goIntoHamLair",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "goHaveZanikFollow", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 3252, 9517, 2 }, kind = "object", name = "TOG_JUNA" },
          },
          requires = {
            { name = "A light source" },
            { id = 26997, name = "Zanik" },
          },
          text = "Talk to Juna.",
          when = {
            {
              all = {
                { eq = 0, varbit = "DTTD_ZANIK_CORPSE" },
                { box = { 3205, 9484, 3263, 9537, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3226, 9540, 0 }, kind = "object", name = "TOG_CAVE_DOWN" },
          },
          requires = {
            { name = "A light source" },
            { id = 26997, name = "Zanik" },
          },
          text = "Enter the cave in the south east corner of the swamp.",
          when = {
            {
              all = {
                { eq = 0, varbit = "DTTD_ZANIK_CORPSE" },
                { box = { 3138, 9536, 3261, 9601, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "goToJunaSteps",
          when = {
            {
              all = {
                { eq = 0, varbit = "DTTD_ZANIK_CORPSE" },
                { eq = 1, varbit = "LOST_TRIBE_HOLE_2_DUG" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3224, 9602, 0 }, kind = "object", name = "LOST_TRIBE_HOLE_2" },
          },
          requires = {
            { name = "Any pickaxe" },
            { name = "A light source" },
          },
          text = "Use a pickaxe on the rocks to the south.",
          when = {
            {
              all = {
                { eq = 0, varbit = "DTTD_ZANIK_CORPSE" },
                { box = { 3221, 9602, 3308, 9661, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "goClearRocks",
          when = {
            { eq = 0, varbit = "DTTD_ZANIK_CORPSE" },
          },
        },
        {
          id = "leaveHamBase",
          when = {
            { box = { 3140, 9600, 3190, 9655, 0 } },
          },
        },
        { id = "checkZanikCorpse", when = {} },
      },
      trackerValue = 6,
    },
    {
      dialog = { "Yes." },
      highlights = {
        { coords = { 3252, 9517, 2 }, kind = "object", name = "TOG_JUNA" },
      },
      requires = {
        { name = "A light source" },
      },
      text = "Talk to Juna with both hands free. Collect 20 tears of Guthix.",
      trackerValue = 7,
    },
    {
      id = "learnZanikStory",
      rules = {
        {
          id = "talkToZanik",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "goHaveZanikFollow", when = {} },
      },
      text = "Talk to Zanik about what happened to her.",
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "killGuards",
          when = {
            {
              any = {
                { box = { 3204, 9661, 3246, 9663, 0 } },
                { box = { 1991, 5056, 2030, 5097, 0 } },
              },
            },
          },
        },
        {
          id = "enterMill",
          when = {
            { has = 8871 },
          },
        },
        {
          id = "searchCrate",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "goGetZanikForMill", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "killSigmund",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3204, 9661, 3246, 9663, 0 } },
                    { box = { 1991, 5056, 2030, 5097, 0 } },
                  },
                },
                { eq = 3, varbit = "DTTD_MILL_GUARDS_DEAD" },
              },
            },
          },
        },
        {
          id = "killGuards",
          when = {
            {
              any = {
                { box = { 3204, 9661, 3246, 9663, 0 } },
                { box = { 1991, 5056, 2030, 5097, 0 } },
              },
            },
          },
        },
        { id = "enterMill", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "smashDrill",
          when = {
            {
              any = {
                { box = { 3204, 9661, 3246, 9663, 0 } },
                { box = { 1991, 5056, 2030, 5097, 0 } },
              },
            },
          },
        },
        { id = "enterMill", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "enterExit",
          when = {
            {
              any = {
                { box = { 3204, 9661, 3246, 9663, 0 } },
                { box = { 1991, 5056, 2030, 5097, 0 } },
              },
            },
          },
        },
        { id = "enterMill", when = {} },
      },
      trackerValue = 12,
    },
  },
  spec = "1.0",
}
