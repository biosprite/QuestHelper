return {
  id = "the_great_brain_robbery",
  title = "The Great Brain Robbery",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "BRAIN_QUEST_VAR" },
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Creature Of Fenkenstrain" },
      { title = "Rum Deal" },
      { title = "Cabin Fever" },
    },
    skills = {
      { level = 16, skill = "Crafting" },
      { level = 30, skill = "Construction" },
      { level = 50, skill = "Prayer" },
    },
  },
  itemsRequired = {
    { id = 7534, name = "Fishbowl helmet" },
    { id = 7535, name = "Diving apparatus" },
    { name = "10 Wooden cats, or 10 planks and 10 furs to make them" },
    { id = 960, name = "Plank", quantity = 8 },
    { id = 2347, name = "Hammer" },
    { id = 56392, name = "Nails", quantity = 200 },
    { id = 1718, name = "Holy symbol" },
    { id = 4202, name = "Ring of Charos" },
    { id = -1, name = "No pet following you or in your inventory", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 4251, name = "Ectophial or Mos le'harmless teleport", quantity = 3 },
      { id = 7122, name = "Monastery teleport" },
      { name = "Fenkenstrain's Castle teleport" },
      { name = "Watermelon seeds to plant on Harmony for Hard Morytania Diary", quantity = 3 },
      { id = -1, name = "Combat gear for safespotting", quantity = -1 },
      { name = "Food" },
      { id = 143, name = "Prayer potion" },
    },
  },
  enemies = {
    { name = "Barrelchest (level 190, safespottable)" },
    { name = "4 Sorebones (level 57)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "6000 Prayer XP",
      "2000 Crafting XP",
      "2000 Construction XP",
      "1 x Barrelchest Anchor",
      "1 x 5,000 Exp Reward Lamp (Any skill above 30)",
      "1 x Prayer Book",
    },
  },
  sections = {
    {
      requirements = {
        { id = 960, name = "Plank", quantity = 4 },
        { name = "Nails", quantity = 100 },
        { id = 2347, name = "Hammer" },
        { id = 7534, name = "Fishbowl helmet" },
        { id = 7535, name = "Diving apparatus" },
        { id = 1718, name = "Holy symbol" },
        { id = -1, name = "No pet following you or in your inventory", quantity = -1 },
      },
      steps = {
        "talkToTranquility",
        "pullStatue",
        "enterWater",
        "repairWaterStairs",
        "climbFromWater",
        "climbFromWaterCaveToPeep",
        "peerThroughHole",
        "talkToTranquilityAfterPeeping",
      },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 1718, name = "Holy symbol" },
      },
      steps = { "searchBookcase", "readBook", "returnToTranquility", "recitePrayer", "talkToTranquilityAfterPrayer" },
      name = "Protecting the windmill",
    },
    {
      requirements = {
        { id = 4202, name = "Ring of Charos" },
        { name = "10 Wooden cats, or 10 planks and 10 furs to make them" },
        { id = 2347, name = "Hammer" },
      },
      steps = {
        "talkToFenk",
        "talkToRufus",
        "makeOrGetWoodenCats",
        "buildCrate",
        "addBottomToCrate",
        "fillCrate",
        "blowWhistle",
        "putOrderOnCrate",
      },
      name = "Finding a Doctor",
    },
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 7534, name = "Fishbowl helmet" },
        { id = 7535, name = "Diving apparatus" },
        { id = -1, name = "Combat gear for safespotting", quantity = -1 },
      },
      steps = {
        "talkToFenkOnHarmony",
        "getFuse",
        "climbShipLadder",
        "getTinderbox",
        "getKeg",
        "climbDownFromShip",
        "useKegOnDoor",
        "useFuseOnDoor",
        "lightFuse",
        "killSorebones",
        "talkToFenkWithItems",
        "talkToTranquilityAfterHelping",
      },
      name = "Saving the Monks",
    },
    {
      requirements = {
        { id = 7534, name = "Fishbowl helmet" },
        { id = 7535, name = "Diving apparatus" },
        { id = -1, name = "Combat gear for safespotting", quantity = -1 },
      },
      steps = { "enterChurchForFight", "confrontMigor", "defeatBarrelchest", "talkToTranquilityToFinish" },
      name = "Defeating a Barrelchest",
    },
  },
  shared = {
    goSortCrate = {
      rules = {
        {
          id = "blowWhistle",
          when = {
            {
              all = {
                { box = { 3544, 3551, 3553, 3558, 2 } },
                { gte = 4, varbit = "BRAIN_CRATE" },
              },
            },
          },
        },
        {
          id = "fillCrate",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 4, varbit = "BRAIN_CRATE" },
                    { has = 10891, quantity = 10 },
                  },
                },
                { box = { 3544, 3551, 3553, 3558, 2 } },
                { gte = 3, varbit = "BRAIN_CRATE" },
              },
            },
          },
        },
        {
          id = "addBottomToCrate",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 4, varbit = "BRAIN_CRATE" },
                    { has = 10891, quantity = 10 },
                  },
                },
                { box = { 3544, 3551, 3553, 3558, 2 } },
                { gte = 2, varbit = "BRAIN_CRATE" },
              },
            },
          },
        },
        {
          id = "buildCrate",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 4, varbit = "BRAIN_CRATE" },
                    { has = 10891, quantity = 10 },
                  },
                },
                { box = { 3544, 3551, 3553, 3558, 2 } },
              },
            },
          },
        },
        {
          id = "goToF2FenkForCrate",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 4, varbit = "BRAIN_CRATE" },
                    { has = 10891, quantity = 10 },
                  },
                },
                { box = { 3526, 3531, 3566, 3574, 1 } },
              },
            },
          },
        },
        {
          id = "goToF1FenkForCrate",
          when = {
            {
              all = {
                {
                  any = {
                    { gte = 4, varbit = "BRAIN_CRATE" },
                    { has = 10891, quantity = 10 },
                  },
                },
              },
            },
          },
        },
        { id = "makeOrGetWoodenCats", when = {} },
      },
    },
    goStart = {
      rules = {
        {
          id = "moveToMos",
          when = {
            { box = { 3709, 3489, 3721, 3508, 1 } },
          },
        },
        {
          id = "talkToTranquility",
          when = {
            { box = { 3642, 2924, 3855, 3077, 0 } },
          },
        },
        {
          id = "talkToTranquilityOnIsland",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { id = "moveToCapt", when = {} },
      },
    },
    goToHarmonyAfterFenk = {
      rules = {
        {
          highlights = {
            { coords = { 3681, 2963, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
          },
          text = "Speak to Brother Tranquility to transport to Harmony.",
          when = {
            { box = { 3642, 2924, 3855, 3077, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3714, 3497, 1 }, kind = "npc", name = "FEVER_HARMLESS_PORT_SHIP_TEACH" },
          },
          text = "Talk to Bill Teach to travel to Mos Le'Harmless.",
          when = {
            { box = { 3709, 3489, 3721, 3508, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 3681, 2963, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
          },
          text = "Talk to Fenkenstrain in the windmill's basement.",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3710, 3496, 0 }, kind = "object", name = "FEVER_GANGPLANK" },
          },
          text = "Cross the gangplank to Bill Teach's ship.",
          when = {},
        },
      },
      text = "Talk to Dr. Fenkenstrain in the Harmony Windmill basement.",
    },
    returnToTranquility = {
      rules = {
        {
          highlights = {
            { coords = { 3681, 2963, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
          },
          text = "Speak to Brother Tranquility to transport to Harmony.",
          when = {
            { box = { 3642, 2924, 3855, 3077, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3714, 3497, 1 }, kind = "npc", name = "FEVER_HARMLESS_PORT_SHIP_TEACH" },
          },
          text = "Talk to Bill Teach to travel to Mos Le'Harmless.",
          when = {
            { box = { 3709, 3489, 3721, 3508, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 3710, 3496, 0 }, kind = "object", name = "FEVER_GANGPLANK" },
          },
          text = "Cross the gangplank to Bill Teach's ship.",
          when = {},
        },
      },
      text = "Return to Harmony",
    },
  },
  stepDefs = {
    addBottomToCrate = {
      id = "addBottomToCrate",
      highlights = {
        { coords = { 3550, 3554, 2 }, kind = "object", name = "BRAIN_FENK_CRATE" },
      },
      requires = {
        { id = 960, name = "Plank", quantity = 4 },
        { name = "Nails", quantity = 100 },
        { id = 2347, name = "Hammer" },
      },
      text = "Add a bottom to the crate.",
    },
    blowWhistle = {
      id = "blowWhistle",
      requires = {
        { id = 324, name = "Wolf whistle" },
        { id = 4202, name = "Ring of Charos" },
      },
      text = "Blow the wolf whistle.",
    },
    buildCrate = {
      id = "buildCrate",
      highlights = {
        { coords = { 3550, 3554, 2 }, kind = "object", name = "BRAIN_FENK_CRATE" },
      },
      requires = {
        { id = 4202, name = "Ring of Charos" },
        { id = 960, name = "Plank", quantity = 4 },
        { name = "Nails", quantity = 100 },
        { id = 2347, name = "Hammer" },
        { id = 10891, name = "Wooden cat", quantity = 10 },
        { id = 10899, name = "Crate part", quantity = 6 },
        { id = 324, name = "Wolf whistle" },
      },
      substeps = {
        { id = "goToF1FenkForCrate" },
        { id = "goToF2FenkForCrate" },
      },
      text = "Return to Dr. Fenkenstrain and build the crate next to him.",
    },
    climbDownFromShip = {
      id = "climbDownFromShip",
      highlights = {
        { coords = { 3802, 2873, 1 }, kind = "object", name = "BRAIN_BOAT_LOC_LADDER_TOP" },
      },
      text = "Climb down the ship's ladder.",
    },
    climbFromWater = {
      id = "climbFromWater",
      highlights = {
        { coords = { 3829, 9254, 1 }, kind = "object", name = "BRAIN_UNDERWATER_STAIRS_MULTI" },
      },
      text = "Climb up the stairs to the east.",
    },
    climbFromWaterCaveToPeep = {
      id = "climbFromWaterCaveToPeep",
      highlights = {
        { coords = { 3831, 9254, 0 }, kind = "object", name = "BRAIN_UNDERWATER_LADDER_SECRET_ROOM" },
      },
      text = "Climb up the ladder.",
    },
    climbShipLadder = {
      id = "climbShipLadder",
      highlights = {
        { coords = { 3802, 2873, 0 }, kind = "object", name = "BRAIN_BOAT_LOC_LADDER_BOTTOM" },
      },
      text = "Climb the ship's ladder.",
    },
    confrontMigor = {
      id = "confrontMigor",
      highlights = {
        { coords = { 3815, 2844, 0 }, kind = "npc", name = "BRAIN_MI_GOR" },
      },
      text = "Confront Migor.",
    },
    defeatBarrelchest = {
      id = "defeatBarrelchest",
      highlights = {
        { coords = { 3815, 2844, 0 }, kind = "npc", name = "BRAIN_BARREL_CHEST" },
      },
      text = "Defeat the barrelchest. You can safespot it from the door if you leave and re-enter the instance.",
    },
    enterChurchForFight = {
      id = "enterChurchForFight",
      highlights = {
        { coords = { 3805, 2844, 0 }, kind = "object", name = "BRAIN_MON_ENTRANCE_DOOR_MULTI" },
      },
      requires = {
        { id = 7534, name = "Fishbowl helmet" },
        { id = 7535, name = "Diving apparatus" },
        { id = -1, name = "Combat gear for safespotting", quantity = -1 },
      },
      text = "Enter the church, ready to fight Barrelchest. If after initially entering you leave then re-enter, the Barrelchest will get stuck and you can safespot it from the door.",
    },
    enterWater = {
      id = "enterWater",
      highlights = {
        { coords = { 3788, 9254, 0 }, kind = "object", name = "BRAIN_UNDERWATER_FALLOFF_STAIRS" },
      },
      text = "Enter the water.",
    },
    enterWaterReturn = {
      id = "enterWaterReturn",
      highlights = {
        {
          coords = { 3827, 9254, 0 },
          kind = "object",
          name = "BRAIN_UNDERWATER_FALLOFF_REPAIRED_STAIRS",
        },
      },
      text = "Return to Brother Tranquility on Harmony.",
    },
    fillCrate = {
      id = "fillCrate",
      highlights = {
        { coords = { 3550, 3554, 2 }, kind = "object", name = "BRAIN_FENK_CRATE" },
        { id = 10891, kind = "item" },
      },
      requires = {
        { id = 10891, name = "Wooden cat", quantity = 10 },
      },
      text = "Fill the crate next to Fenkenstrain with wooden cats.",
    },
    getFuse = {
      id = "getFuse",
      highlights = {
        { coords = { 3791, 2873, 0 }, kind = "object", name = "BRAIN_BOAT_LOCKER" },
        { kind = "object", name = "BRAIN_BOAT_LOCKER_OPEN" },
      },
      requires = {
        { id = 7534, name = "Fishbowl helmet" },
        { id = 7535, name = "Diving apparatus" },
      },
      substeps = {
        { id = "goToHarmonyForBrainItems" },
        { id = "leaveWindmillBasement" },
      },
      text = "Search the locker on the ship on the north of Harmony.",
    },
    getKeg = {
      id = "getKeg",
      requires = {
        { id = 10885, name = "Keg" },
      },
      text = "Take a keg.",
    },
    getTinderbox = {
      id = "getTinderbox",
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Take a tinderbox.",
    },
    goBackDownToFenk = {
      id = "goBackDownToFenk",
      highlights = {
        { coords = { 3789, 2826, 0 }, kind = "object", name = "BRAIN_GRANERY_BASEMENT_LADDER_TOP" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 10893, name = "Cranial clamp" },
        { id = 10894, name = "Brain tongs" },
      },
      text = "Return to Dr. Fenkenstrain in the Harmony Windmill basement.",
    },
    goDownToFenk = {
      id = "goDownToFenk",
      highlights = {
        { coords = { 3789, 2826, 0 }, kind = "object", name = "BRAIN_GRANERY_BASEMENT_LADDER_TOP" },
      },
      text = "Talk to Dr. Fenkenstrain in the Harmony Windmill basement.",
    },
    goF1WithOrder = {
      id = "goF1WithOrder",
      highlights = {
        { coords = { 3538, 3552, 0 }, kind = "object", name = "FENK_STAIRS_LV1" },
      },
      requires = {
        { id = 10897, name = "Shipping order" },
      },
      text = "Return to Dr. Fenkenstrain and place the shipping order on the crate.",
    },
    goF2WithOrder = {
      id = "goF2WithOrder",
      highlights = {
        { coords = { 3548, 3554, 1 }, kind = "object", name = "LADDER" },
      },
      requires = {
        { id = 10897, name = "Shipping order" },
      },
      text = "Return to Dr. Fenkenstrain and place the shipping order on the crate.",
    },
    goFromHoleToWater = {
      id = "goFromHoleToWater",
      highlights = {
        { coords = { 3819, 2843, 0 }, kind = "object", name = "BRAIN_MON_LADDER_TOP_SECRET_ROOM" },
      },
      text = "Return to Brother Tranquility on Harmony.",
    },
    goToF1Fenk = {
      id = "goToF1Fenk",
      dialog = { "Yes, please." },
      highlights = {
        { coords = { 3538, 3552, 0 }, kind = "object", name = "FENK_STAIRS_LV1" },
      },
      text = "Go up to the second floor of Fenkenstrain's Castle and talk to Dr. Fenkenstrain.",
    },
    goToF1FenkForCrate = {
      id = "goToF1FenkForCrate",
      highlights = {
        { coords = { 3538, 3552, 0 }, kind = "object", name = "FENK_STAIRS_LV1" },
      },
      requires = {
        { id = 4202, name = "Ring of Charos" },
        { id = 960, name = "Plank", quantity = 4 },
        { name = "Nails", quantity = 100 },
        { id = 2347, name = "Hammer" },
        { id = 10891, name = "Wooden cat", quantity = 10 },
        { id = 10899, name = "Crate part", quantity = 6 },
        { id = 324, name = "Wolf whistle" },
      },
      text = "Return to Dr. Fenkenstrain.",
    },
    goToF2Fenk = {
      id = "goToF2Fenk",
      highlights = {
        { coords = { 3548, 3554, 1 }, kind = "object", name = "LADDER" },
      },
      text = "Go up to the second floor of Fenkenstrain's Castle and talk to Dr. Fenkenstrain.",
    },
    goToF2FenkForCrate = {
      id = "goToF2FenkForCrate",
      highlights = {
        { coords = { 3548, 3554, 1 }, kind = "object", name = "LADDER" },
      },
      requires = {
        { id = 4202, name = "Ring of Charos" },
        { id = 960, name = "Plank", quantity = 4 },
        { name = "Nails", quantity = 100 },
        { id = 2347, name = "Hammer" },
        { id = 10891, name = "Wooden cat", quantity = 10 },
        { id = 10899, name = "Crate part", quantity = 6 },
        { id = 324, name = "Wolf whistle" },
      },
      text = "Return to Dr. Fenkenstrain.",
    },
    goToHarmonyForBrainItems = {
      id = "goToHarmonyForBrainItems",
      highlights = {
        { coords = { 3681, 2963, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
      },
      text = "Return to Harmony.",
    },
    goUpFromFenkAfterItems = {
      id = "goUpFromFenkAfterItems",
      highlights = {
        { coords = { 3789, 9226, 0 }, kind = "object", name = "BRAIN_GRANERY_BASEMENT_LADDER_BOTTOM" },
      },
      text = "Talk to Brother Tranquility on Harmony.",
    },
    killSorebones = {
      id = "killSorebones",
      highlights = {
        { coords = { 3815, 2843, 0 }, kind = "npc", name = "BRAIN_SAWBONES_1" },
        { kind = "npc", name = "BRAIN_SAWBONES_2" },
      },
      requires = {
        { id = 10893, name = "Cranial clamp" },
        { id = 10894, name = "Brain tongs" },
      },
      text = "Kill sorebones in the church for items.",
    },
    leaveWaterBack = {
      id = "leaveWaterBack",
      highlights = {
        { coords = { 3784, 9254, 0 }, kind = "object", name = "BRAIN_UNDERWATER_LADDER_STATUE" },
      },
      text = "Return to Brother Tranquility on Harmony.",
    },
    leaveWaterEntranceReturn = {
      id = "leaveWaterEntranceReturn",
      highlights = {
        { coords = { 3785, 9254, 1 }, kind = "object", name = "BRAIN_UNDERWATER_STAIRS" },
      },
      text = "Return to Brother Tranquility on Harmony.",
    },
    leaveWindmillBasement = {
      id = "leaveWindmillBasement",
      highlights = {
        { coords = { 3789, 9226, 0 }, kind = "object", name = "BRAIN_GRANERY_BASEMENT_LADDER_BOTTOM" },
      },
      text = "Leave the basement.",
    },
    lightFuse = {
      id = "lightFuse",
      highlights = {
        { coords = { 3803, 2844, 0 }, kind = "object", name = "BRAIN_MULTI_FUSE_2" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light the fuse.",
    },
    makeOrGetWoodenCats = {
      id = "makeOrGetWoodenCats",
      dialog = { "Wooden cat" },
      text = "Either buy 10 wooden cats from the G.E., or make them on a clockmaker's bench in your POH.",
    },
    moveToCapt = {
      id = "moveToCapt",
      highlights = {
        { coords = { 3710, 3496, 0 }, kind = "object", name = "FEVER_GANGPLANK" },
      },
      text = "Cross the gangplank to Bill Teach's ship.",
    },
    moveToMos = {
      id = "moveToMos",
      highlights = {
        { coords = { 3714, 3497, 1 }, kind = "npc", name = "FEVER_HARMLESS_PORT_SHIP_TEACH" },
      },
      text = "Talk to Bill Teach to travel to Mos Le'Harmless.",
    },
    peerThroughHole = {
      id = "peerThroughHole",
      highlights = {
        { coords = { 3817, 2844, 0 }, kind = "object", name = "BRAIN_SECRET_ROOM_SPYHOLE" },
      },
      text = "Peer through the nearby peephole.",
    },
    pickupAnchor = {
      id = "pickupAnchor",
      requires = {
        { id = 10887, name = "Barrelchest anchor" },
      },
      text = "Pickup the anchor.",
    },
    pullStatue = {
      id = "pullStatue",
      highlights = {
        { coords = { 3795, 2844, 0 }, kind = "object", name = "BRAIN_STATUE_SARADOMIN" },
      },
      requires = {
        { id = 7534, name = "Fishbowl helmet" },
        { id = 7535, name = "Diving apparatus" },
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 4 },
        { name = "Nails", quantity = 100 },
      },
      text = "Pull the saradomin statue on Harmony, then enter it.\nPlant the watermelon seeds in the patch first if you brought them for the Hard Morytania Diary.",
    },
    putOrderOnCrate = {
      id = "putOrderOnCrate",
      highlights = {
        { coords = { 3550, 3554, 2 }, kind = "object", name = "BRAIN_FENK_CRATE" },
        { id = 10897, kind = "item" },
      },
      requires = {
        { id = 10897, name = "Shipping order" },
      },
      substeps = {
        { id = "goF1WithOrder" },
        { id = "goF2WithOrder" },
      },
      text = "Return to Dr. Fenkenstrain and place the shipping order on the crate..",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 10890, name = "Prayer book" },
      },
      text = "Read the prayer book.",
    },
    recitePrayer = {
      id = "recitePrayer",
      highlights = {
        { coords = { 3787, 2825, 0 }, kind = "tile" },
      },
      requires = {
        { id = 10890, name = "Prayer book" },
        { id = 1718, name = "Holy symbol" },
      },
      text = "Right-click recite the prayer book on Harmony.",
    },
    repairWaterStairs = {
      id = "repairWaterStairs",
      highlights = {
        { coords = { 3829, 9254, 1 }, kind = "object", name = "BRAIN_UNDERWATER_STAIRS_MULTI" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 4 },
        { name = "Nails", quantity = 100 },
      },
      text = "Repair the stairs to the east.",
    },
    returnToHarmonyAfterPrayer = {
      id = "returnToHarmonyAfterPrayer",
      dialog = { "Yes, please." },
      highlights = {
        { coords = { 3681, 2963, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
      },
      text = "Return to Brother Tranquility on Harmony.",
    },
    searchBookcase = {
      id = "searchBookcase",
      dialog = { "Monastery" },
      highlights = {
        { coords = { 3049, 3484, 0 }, kind = "object", name = "BOOKCASE" },
      },
      requires = {
        { id = 1718, name = "Holy symbol" },
      },
      text = "Search the south west bookcase in the Edgeville Monastery.",
    },
    talkToFenk = {
      id = "talkToFenk",
      highlights = {
        { coords = { 3548, 3554, 2 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      substeps = {
        { id = "goToF1Fenk" },
        { id = "goToF2Fenk" },
      },
      text = "Go up to the second floor of Fenkenstrain's Castle and talk to Dr. Fenkenstrain.",
    },
    talkToFenkOnHarmony = {
      id = "talkToFenkOnHarmony",
      highlights = {
        { coords = { 3785, 9225, 0 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      substeps = {
        { text = "Talk to Dr. Fenkenstrain in the Harmony Windmill basement." },
        { id = "goDownToFenk" },
      },
      text = "Talk to Dr. Fenkenstrain in the Harmony Windmill basement.",
    },
    talkToFenkWithItems = {
      id = "talkToFenkWithItems",
      highlights = {
        { coords = { 3785, 9225, 0 }, kind = "npc", name = "FENK_FENKENSTRAIN_MODEL" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 10893, name = "Cranial clamp" },
        { id = 10894, name = "Brain tongs" },
      },
      substeps = {
        { id = "goBackDownToFenk" },
      },
      text = "Return to Dr. Fenkenstrain in the Harmony Windmill basement.",
    },
    talkToRufus = {
      id = "talkToRufus",
      dialog = { "Talk about the meat shipment" },
      highlights = {
        { coords = { 3507, 3494, 0 }, kind = "npc", name = "WEREWOLFSHOPKEEPER1" },
      },
      requires = {
        { id = 4202, name = "Ring of Charos" },
      },
      text = "Talk to Rufus in Canifis' food store.",
    },
    talkToTranquility = {
      id = "talkToTranquility",
      dialog = { "Yes.", "Yes, please." },
      highlights = {
        { coords = { 3681, 2963, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
      },
      substeps = {
        { id = "moveToCapt" },
        { id = "moveToMos" },
        { id = "talkToTranquilityOnIsland" },
      },
      text = "Talk to Brother Tranquility on Mos Le'Harmless.",
    },
    talkToTranquilityAfterHelping = {
      id = "talkToTranquilityAfterHelping",
      highlights = {
        { coords = { 3787, 2825, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_HUMAN" },
      },
      substeps = {
        { id = "goUpFromFenkAfterItems" },
      },
      text = "Talk to Brother Tranquility on Harmony.",
    },
    talkToTranquilityAfterPeeping = {
      id = "talkToTranquilityAfterPeeping",
      highlights = {
        { coords = { 3787, 2825, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
      },
      substeps = {
        { id = "goFromHoleToWater" },
        { id = "enterWaterReturn" },
        { id = "leaveWaterEntranceReturn" },
        { id = "leaveWaterBack" },
        { id = "talkToTranquilityMosAfterPeeping" },
      },
      text = "Return to Brother Tranquility.",
    },
    talkToTranquilityAfterPrayer = {
      id = "talkToTranquilityAfterPrayer",
      highlights = {
        { coords = { 3787, 2825, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
      },
      substeps = {
        { id = "returnToHarmonyAfterPrayer" },
      },
      text = "Talk to Brother Tranquility again.",
    },
    talkToTranquilityMosAfterPeeping = {
      id = "talkToTranquilityMosAfterPeeping",
      dialog = { "Yes, please." },
      highlights = {
        { coords = { 3681, 2963, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
      },
      text = "Return to Brother Tranquility on Harmony.",
    },
    talkToTranquilityOnIsland = {
      id = "talkToTranquilityOnIsland",
      highlights = {
        { coords = { 3787, 2825, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_ZOMBIE" },
      },
      text = "Talk to Brother Tranquility on Harmony.",
    },
    talkToTranquilityToFinish = {
      id = "talkToTranquilityToFinish",
      highlights = {
        { coords = { 3787, 2825, 0 }, kind = "npc", name = "BRAIN_BROTHER_TRANQUILITY_HUMAN" },
      },
      substeps = {
        { id = "pickupAnchor" },
      },
      text = "Talk to Brother Tranquility on Harmony to complete the quest.",
    },
    useFuseOnDoor = {
      id = "useFuseOnDoor",
      highlights = {
        { coords = { 3805, 2844, 0 }, kind = "object", name = "BRAIN_MON_ENTRANCE_DOOR_MULTI" },
      },
      requires = {
        { name = "Fuse" },
      },
      text = "Use the fuse on the keg.",
    },
    useKegOnDoor = {
      id = "useKegOnDoor",
      highlights = {
        { coords = { 3805, 2844, 0 }, kind = "object", name = "BRAIN_MON_ENTRANCE_DOOR_MULTI" },
        { id = 10885, kind = "item" },
      },
      requires = {
        { id = 10885, name = "Keg" },
      },
      text = "Use the keg on the church's door.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "moveToMos",
          when = {
            { box = { 3709, 3489, 3721, 3508, 1 } },
          },
        },
        {
          id = "talkToTranquility",
          when = {
            { box = { 3642, 2924, 3855, 3077, 0 } },
          },
        },
        {
          id = "talkToTranquilityOnIsland",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { id = "moveToCapt", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "peerThroughHole",
          when = {
            { box = { 3817, 2842, 3821, 2846, 0 } },
          },
        },
        {
          id = "climbFromWaterCaveToPeep",
          when = {
            { box = { 3822, 9251, 3833, 9258, 0 } },
          },
        },
        {
          id = "climbFromWater",
          when = {
            {
              all = {
                { box = { 3777, 9242, 3835, 9267, 1 } },
                { eq = 1, varbit = "BRAIN_BROKEN_STEPS" },
              },
            },
          },
        },
        {
          id = "repairWaterStairs",
          when = {
            { box = { 3777, 9242, 3835, 9267, 1 } },
          },
        },
        {
          id = "enterWater",
          when = {
            { box = { 3782, 9250, 3795, 9259, 0 } },
          },
        },
        {
          id = "pullStatue",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { ["goto"] = "goStart", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "goFromHoleToWater",
          when = {
            { box = { 3817, 2842, 3821, 2846, 0 } },
          },
        },
        {
          id = "enterWaterReturn",
          when = {
            { box = { 3822, 9251, 3833, 9258, 0 } },
          },
        },
        {
          id = "leaveWaterEntranceReturn",
          when = {
            { box = { 3777, 9242, 3835, 9267, 1 } },
          },
        },
        {
          id = "leaveWaterBack",
          when = {
            { box = { 3782, 9250, 3795, 9259, 0 } },
          },
        },
        {
          id = "talkToTranquilityAfterPeeping",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { id = "talkToTranquilityMosAfterPeeping", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "recitePrayer",
          when = {
            {
              all = {
                { has = 10890 },
                { eq = 1, varbit = "BRAIN_READ_PRAYERS" },
                { box = { 3771, 2813, 3840, 2881, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "returnToTranquility",
          when = {
            {
              all = {
                { has = 10890 },
                { eq = 1, varbit = "BRAIN_READ_PRAYERS" },
              },
            },
          },
        },
        {
          id = "readBook",
          when = {
            { has = 10890 },
          },
        },
        { id = "searchBookcase", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "recitePrayer",
          when = {
            {
              all = {
                { has = 10890 },
                { eq = 1, varbit = "BRAIN_READ_PRAYERS" },
                { box = { 3771, 2813, 3840, 2881, 0 } },
              },
            },
          },
        },
        {
          ["goto"] = "returnToTranquility",
          when = {
            {
              all = {
                { has = 10890 },
                { eq = 1, varbit = "BRAIN_READ_PRAYERS" },
              },
            },
          },
        },
        {
          id = "readBook",
          when = {
            { has = 10890 },
          },
        },
        { id = "searchBookcase", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "talkToTranquilityAfterPrayer",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { id = "returnToHarmonyAfterPrayer", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "putOrderOnCrate",
          when = {
            {
              all = {
                { gte = 5, varbit = "BRAIN_CRATE" },
                { box = { 3544, 3551, 3553, 3558, 2 } },
              },
            },
          },
        },
        {
          id = "goF2WithOrder",
          when = {
            {
              all = {
                { gte = 5, varbit = "BRAIN_CRATE" },
                { box = { 3526, 3531, 3566, 3574, 1 } },
              },
            },
          },
        },
        {
          id = "goF1WithOrder",
          when = {
            { gte = 5, varbit = "BRAIN_CRATE" },
          },
        },
        {
          ["goto"] = "goSortCrate",
          when = {
            { gte = 3, varbit = "BRAIN_FENK_PUZZLE" },
          },
        },
        {
          id = "talkToRufus",
          when = {
            { gte = 2, varbit = "BRAIN_FENK_PUZZLE" },
          },
        },
        {
          id = "goToF2Fenk",
          when = {
            { box = { 3526, 3531, 3566, 3574, 1 } },
          },
        },
        {
          id = "talkToFenk",
          when = {
            { box = { 3544, 3551, 3553, 3558, 2 } },
          },
        },
        { id = "goToF1Fenk", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToFenkOnHarmony",
          when = {
            { box = { 3778, 9219, 3792, 9232, 0 } },
          },
        },
        {
          id = "goDownToFenk",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { ["goto"] = "goToHarmonyAfterFenk", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "talkToFenkWithItems",
          when = {
            {
              all = {
                { box = { 3778, 9219, 3792, 9232, 0 } },
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_CLAMP_GIVEN" },
                    { has = 10893 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_TONGS_GIVEN" },
                    { has = 10894 },
                  },
                },
                {
                  any = {
                    { eq = 3, varbit = "BRAIN_JARS_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { eq = 30, varbit = "BRAIN_STAPLES_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "goBackDownToFenk",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_CLAMP_GIVEN" },
                    { has = 10893 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_TONGS_GIVEN" },
                    { has = 10894 },
                  },
                },
                {
                  any = {
                    { eq = 3, varbit = "BRAIN_JARS_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { eq = 30, varbit = "BRAIN_STAPLES_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownFromShip",
          when = {
            {
              all = {
                { box = { 3790, 2870, 3810, 2876, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = 10885 },
                    { gte = 2, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "killSorebones",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                { gte = 5, varbit = "BRAIN_BARREL_SETUP" },
              },
            },
          },
        },
        {
          id = "lightFuse",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useFuseOnDoor",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                { gte = 2, varbit = "BRAIN_BARREL_SETUP" },
              },
            },
          },
        },
        {
          id = "useKegOnDoor",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = 10885 },
                    { gte = 2, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "getKeg",
          when = {
            {
              all = {
                { box = { 3790, 2870, 3810, 2876, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "getTinderbox",
          when = {
            {
              all = {
                { box = { 3790, 2870, 3810, 2876, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbShipLadder",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownFromShip",
          when = {
            { box = { 3790, 2870, 3810, 2876, 1 } },
          },
        },
        {
          id = "leaveWindmillBasement",
          when = {
            { box = { 3778, 9219, 3792, 9232, 0 } },
          },
        },
        {
          id = "getFuse",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { id = "goToHarmonyForBrainItems", when = {} },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "talkToFenkWithItems",
          when = {
            {
              all = {
                { box = { 3778, 9219, 3792, 9232, 0 } },
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_CLAMP_GIVEN" },
                    { has = 10893 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_TONGS_GIVEN" },
                    { has = 10894 },
                  },
                },
                {
                  any = {
                    { eq = 3, varbit = "BRAIN_JARS_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { eq = 30, varbit = "BRAIN_STAPLES_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "goBackDownToFenk",
          when = {
            {
              all = {
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_CLAMP_GIVEN" },
                    { has = 10893 },
                  },
                },
                {
                  any = {
                    { eq = 1, varbit = "BRAIN_TONGS_GIVEN" },
                    { has = 10894 },
                  },
                },
                {
                  any = {
                    { eq = 3, varbit = "BRAIN_JARS_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { eq = 30, varbit = "BRAIN_STAPLES_GIVEN" },
                    { UNSUPPORTED = true },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownFromShip",
          when = {
            {
              all = {
                { box = { 3790, 2870, 3810, 2876, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = 10885 },
                    { gte = 2, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "killSorebones",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                { gte = 5, varbit = "BRAIN_BARREL_SETUP" },
              },
            },
          },
        },
        {
          id = "lightFuse",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useFuseOnDoor",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                { gte = 2, varbit = "BRAIN_BARREL_SETUP" },
              },
            },
          },
        },
        {
          id = "useKegOnDoor",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = 10885 },
                    { gte = 2, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "getKeg",
          when = {
            {
              all = {
                { box = { 3790, 2870, 3810, 2876, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
                {
                  any = {
                    { has = { 590, 590 } },
                    { gte = 4, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "getTinderbox",
          when = {
            {
              all = {
                { box = { 3790, 2870, 3810, 2876, 1 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbShipLadder",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 3, varbit = "BRAIN_BARREL_SETUP" },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownFromShip",
          when = {
            { box = { 3790, 2870, 3810, 2876, 1 } },
          },
        },
        {
          id = "leaveWindmillBasement",
          when = {
            { box = { 3778, 9219, 3792, 9232, 0 } },
          },
        },
        {
          id = "getFuse",
          when = {
            { box = { 3771, 2813, 3840, 2881, 0 } },
          },
        },
        { id = "goToHarmonyForBrainItems", when = {} },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "goUpFromFenkAfterItems",
          when = {
            { box = { 3778, 9219, 3792, 9232, 0 } },
          },
        },
        { id = "talkToTranquilityAfterHelping", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "defeatBarrelchest",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                { UNSUPPORTED = true },
                { eq = 1, varbit = "BRAIN_SEEN_WALLBREAKER" },
              },
            },
          },
        },
        {
          id = "confrontMigor",
          when = {
            {
              all = {
                { box = { 3771, 2813, 3840, 2881, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterChurchForFight", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "pickupAnchor",
          when = {
            { npc = 10887 },
          },
        },
        { id = "talkToTranquilityToFinish", when = {} },
      },
      trackerValue = 120,
    },
  },
  spec = "1.0",
}
