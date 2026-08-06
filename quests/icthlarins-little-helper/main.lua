return {
  id = "icthlarins_little_helper",
  title = "Icthlarins Little Helper",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ICS_LITTLE_MULTI" },
  itemsRequired = {
    { name = "(FollowerItemRequirement — unsupported)" },
    { id = 590, name = "Tinderbox" },
    { id = 995, name = "Coins or more for various payments", quantity = 600 },
    { name = "Bag of Salt from a Slayer Master, or an empty bucket to get some" },
    { id = 1519, name = "Willow logs" },
    { id = 4687, name = "Bucket of sap" },
    { id = 1831, name = "Waterskin(4), bring a few to avoid drinking it" },
    { id = 4684, name = "1 x Linen or 30 coins to buy some" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat equipment", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 143, name = "Prayer potions", quantity = -1 },
      { id = 179, name = "Antipoison", quantity = -1 },
    },
  },
  enemies = {
    { name = "Level 75 or 81 guardian" },
    { name = "Possessed priest (level 91)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "4500 Thieving XP",
      "4000 Agility XP",
      "4000 Woodcutting XP",
      "1 x Catspeak Amulet",
      "Access to the city of Sophanem.",
      "Ability to take carpet rides from Pollnivneach to Sophanem and Menaphos.",
    },
  },
  sections = {
    {
      requirements = {
        { name = "(FollowerItemRequirement — unsupported)" },
        { id = 1831, name = "Waterskin(4), bring a few to avoid drinking it" },
        { id = 590, name = "Tinderbox" },
        { id = 995, name = "Coins or more for various payments", quantity = 600 },
        { name = "Bag of Salt from a Slayer Master, or an empty bucket to get some" },
        { id = 1519, name = "Willow logs" },
        { id = 4687, name = "Bucket of sap" },
      },
      steps = { "topStep", "talkToWandererAgain" },
      name = "Starting off",
    },
    { steps = { "touchPyramidDoor", "jumpPit", "openWestDoor" }, name = "Remembering" },
    {
      requirements = {
        { id = -1, name = "Combat equipment", quantity = -1 },
        { name = "Food", quantity = -1 },
        { name = "(FollowerItemRequirement — unsupported)" },
      },
      steps = {
        "talkToSphinx",
        "talkToHighPriest",
        "openPyramidDoor",
        "jumpPitAgain",
        "pickUpAnyJar",
        "pickUpAnyJarAgain",
        "returnOverPit",
        "jumpOverPitAgain",
        "solvePuzzleAgain",
        "dropJar",
        "leavePyramid",
      },
      name = "Returning the jar",
    },
    {
      requirements = {
        { id = 4687, name = "Bucket of sap" },
        { name = "Bag of Salt from a Slayer Master, or an empty bucket to get some" },
        { name = "1 x Linen or 30 coins to buy some" },
        { id = 1519, name = "Willow logs" },
      },
      steps = { "talkToEmbalmer", "buyLinen", "talkToEmbalmerAgain", "talkToCarpenter" },
      name = "Prepare the ritual",
    },
    {
      requirements = {
        { id = -1, name = "Combat equipment", quantity = -1 },
        { name = "Food", quantity = -1 },
        { name = "(FollowerItemRequirement — unsupported)" },
      },
      steps = {
        "openPyramidDoorWithSymbol",
        "jumpPitWithSymbol",
        "enterEastRoom",
        "useSymbolOnSarcopagus",
        "leaveEastRoom",
        "jumpPitWithSymbolAgain",
        "enterEastRoomAgain",
        "killPriest",
        "talkToHighPriestInPyramid",
        "leavePyramidToFinish",
        "talkToHighPriestToFinish",
      },
      name = "Save the ritual",
    },
  },
  stepDefs = {
    buyLinen = {
      id = "buyLinen",
      highlights = {
        { coords = { 3311, 2787, 0 }, kind = "npc", name = "ICS_LITTLE_LINEN1" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 30 },
      },
      text = "Get some linen. You can buy some from Raetul in east Sophanem for 30 coins.",
    },
    dropCrondisJar = {
      id = "dropCrondisJar",
      highlights = {
        { coords = { 3286, 9195, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Canopic jar" },
      },
      text = "Drop the canopic jar in the spot you took it from.",
    },
    dropHetJar = {
      id = "dropHetJar",
      highlights = {
        { coords = { 3286, 9194, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Canopic jar" },
      },
      text = "Drop the canopic jar in the spot you took it from.",
    },
    dropJar = {
      id = "dropJar",
      requires = {
        { name = "Canopic jar" },
      },
      substeps = {
        { id = "dropCrondisJar" },
        {
          highlights = {
            { coords = { 3286, 9193, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Canopic jar" },
          },
          text = "Drop the canopic jar in the spot you took it from.",
        },
        { id = "dropHetJar" },
        {
          highlights = {
            { coords = { 3286, 9196, 0 }, kind = "tile" },
          },
          requires = {
            { name = "Canopic jar" },
          },
          text = "Drop the canopic jar in the spot you took it from.",
        },
      },
      text = "Drop the canopic jar in the spot you took it from.",
    },
    enterEastRoom = {
      id = "enterEastRoom",
      highlights = {
        { coords = { 3306, 9199, 0 }, kind = "object", name = "ICTHALARINS_ANCIENT_TEMPLE_DOOR_2" },
      },
      text = "Enter the east room.",
    },
    enterEastRoomAgain = {
      id = "enterEastRoomAgain",
      highlights = {
        { coords = { 3306, 9199, 0 }, kind = "object", name = "ICTHALARINS_ANCIENT_TEMPLE_DOOR_2" },
      },
      text = "Enter the east room again.",
    },
    enterPyramidAtEnd = {
      id = "enterPyramidAtEnd",
      highlights = {
        { coords = { 3295, 2779, 0 }, kind = "object", name = "ICTHALARINS_TEMPLE_DOOR" },
      },
      text = "Open the door of the pyramid in the south of Sophanem to watch a cutscene.",
    },
    enterRock = {
      id = "enterRock",
      highlights = {
        { coords = { 3315, 2849, 0 }, kind = "object", name = "ICS_LITTLE_ENTRANCE_MULTI" },
      },
      text = "Enter the rock west of the Agility Pyramid to re-enter Sophanem.",
    },
    jumpOverPitAgain = {
      id = "jumpOverPitAgain",
      highlights = {
        { coords = { 3292, 9194, 0 }, kind = "object", name = "ICS_LITTLE_PIT_TO" },
      },
      text = "Jump back over to the north side of the pit. Move using the minimap to avoid all the traps inside the pyramid.",
    },
    jumpPit = {
      id = "jumpPit",
      highlights = {
        { coords = { 3292, 9194, 0 }, kind = "object", name = "ICS_LITTLE_PIT_TO" },
      },
      text = "Follow the path until you reach a pit, and jump it. Move using the minimap to avoid all the traps.",
    },
    jumpPitAgain = {
      id = "jumpPitAgain",
      highlights = {
        { coords = { 3292, 9194, 0 }, kind = "object", name = "ICS_LITTLE_PIT_TO" },
      },
      text = "Follow the path again until you reach a pit, and jump it. Move using the minimap to avoid all the traps.",
    },
    jumpPitWithSymbol = {
      id = "jumpPitWithSymbol",
      highlights = {
        { coords = { 3292, 9194, 0 }, kind = "object", name = "ICS_LITTLE_PIT_TO" },
      },
      requires = {
        { id = 1718, name = "Holy symbol" },
      },
      text = "Follow the path again until you reach a pit, and jump it. Move using the minimap to avoid all the traps.",
    },
    jumpPitWithSymbolAgain = {
      id = "jumpPitWithSymbolAgain",
      highlights = {
        { coords = { 3292, 9194, 0 }, kind = "object", name = "ICS_LITTLE_PIT_TO" },
      },
      requires = {
        { id = 1718, name = "Holy symbol" },
      },
      text = "Jump over the pit.",
    },
    killPriest = {
      id = "killPriest",
      highlights = {
        { coords = { 3306, 9196, 0 }, kind = "npc", name = "ICS_LITTLE_POSSESSEDPRIEST" },
      },
      text = "Kill the possessed priest. Pray protect from magic against the priest.",
    },
    leaveEastRoom = {
      id = "leaveEastRoom",
      highlights = {
        { coords = { 3306, 9199, 0 }, kind = "object", name = "ICTHALARINS_ANCIENT_TEMPLE_DOOR_2" },
      },
      text = "Leave the east room.",
    },
    leavePyramid = {
      id = "leavePyramid",
      highlights = {
        { coords = { 3277, 9172, 0 }, kind = "object", name = "ICS_LADDER" },
      },
      substeps = {
        { id = "returnToHighPriest" },
      },
      text = "Leave the pyramid and return to the High Priest.",
    },
    leavePyramidToFinish = {
      id = "leavePyramidToFinish",
      highlights = {
        { coords = { 3277, 9172, 0 }, kind = "object", name = "ICS_LADDER" },
      },
      substeps = {
        { id = "enterPyramidAtEnd" },
      },
      text = "Leave the pyramid and witness a cutscene at the exit.",
    },
    openPyramidDoor = {
      id = "openPyramidDoor",
      highlights = {
        { coords = { 3295, 2779, 0 }, kind = "object", name = "ICTHALARINS_TEMPLE_DOOR" },
      },
      text = "Enter the pyramid in the south of Sophanem.",
    },
    openPyramidDoorWithSymbol = {
      id = "openPyramidDoorWithSymbol",
      highlights = {
        { coords = { 3295, 2779, 0 }, kind = "object", name = "ICTHALARINS_TEMPLE_DOOR" },
      },
      requires = {
        { id = 1718, name = "Holy symbol" },
      },
      text = "Enter the pyramid in the south of Sophanem.",
    },
    openWestDoor = {
      id = "openWestDoor",
      highlights = {
        { coords = { 3280, 9199, 0 }, kind = "object", name = "ICTHALARINS_ANCIENT_TEMPLE_DOOR_1" },
      },
      text = "Attempt to open the western door.",
    },
    pickUpAnyJar = {
      id = "pickUpAnyJar",
      highlights = {
        { kind = "object", name = "ICS_LITTLE_POT_LIVER_MULTI" },
        { kind = "object", name = "ICS_LITTLE_POT_LUNGS_MULTI" },
        { kind = "object", name = "ICS_LITTLE_POT_STOMACH_MULTI" },
        { kind = "object", name = "ICS_LITTLE_POT_INTESTINES_MULTI" },
      },
      substeps = {
        { id = "pickUpCrondisJar" },
        {
          highlights = {
            { coords = { 3286, 9196, 0 }, kind = "object", name = "ICS_LITTLE_POT_STOMACH_MULTI" },
          },
          text = "Attempt to pick up the Scarabas Canopic Jar, and kill Apparition (level 75) when they appear. They will attack with melee.",
        },
        {
          highlights = {
            { coords = { 3286, 9193, 0 }, kind = "object", name = "ICS_LITTLE_POT_INTESTINES_MULTI" },
          },
          text = "Attempt to pick up the Apmeken Canopic Jar, and kill Apparition (level 75) when they appear. They will attack with magic.",
        },
        { id = "pickUpHetJar" },
      },
      text = "Try picking up the canopic jars in the north west room until a level 75-81 enemy spawns. Kill them. You can safespot them on the central table.",
    },
    pickUpAnyJarAgain = {
      id = "pickUpAnyJarAgain",
      highlights = {
        { kind = "object", name = "ICS_LITTLE_POT_LIVER_MULTI" },
        { kind = "object", name = "ICS_LITTLE_POT_LUNGS_MULTI" },
        { kind = "object", name = "ICS_LITTLE_POT_STOMACH_MULTI" },
        { kind = "object", name = "ICS_LITTLE_POT_INTESTINES_MULTI" },
      },
      substeps = {
        { id = "pickUpCrondisJarAgain" },
        {
          highlights = {
            { coords = { 3286, 9196, 0 }, kind = "object", name = "ICS_LITTLE_POT_STOMACH_MULTI" },
          },
          text = "Pick up the Scarabas Canopic Jar.",
        },
        {
          highlights = {
            { coords = { 3286, 9193, 0 }, kind = "object", name = "ICS_LITTLE_POT_INTESTINES_MULTI" },
          },
          text = "Pick up the Apmeken Canopic Jar.",
        },
        { id = "pickUpHetJarAgain" },
      },
      text = "Try picking up the canopic jars in the north west room again.",
    },
    pickUpCrondisJar = {
      id = "pickUpCrondisJar",
      highlights = {
        { coords = { 3286, 9195, 0 }, kind = "object", name = "ICS_LITTLE_POT_LUNGS_MULTI" },
      },
      text = "Attempt to pick up the Crondis Canopic Jar, and kill Apparition (level 75) when they appear. They will attack with magic.",
    },
    pickUpCrondisJarAgain = {
      id = "pickUpCrondisJarAgain",
      highlights = {
        { coords = { 3286, 9195, 0 }, kind = "object", name = "ICS_LITTLE_POT_LUNGS_MULTI" },
      },
      text = "Pick up the Crondis Canopic Jar.",
    },
    pickUpHetJar = {
      id = "pickUpHetJar",
      highlights = {
        { coords = { 3286, 9194, 0 }, kind = "object", name = "ICS_LITTLE_POT_LIVER_MULTI" },
      },
      text = "Attempt to pick up the Het Canopic Jar, and kill Apparition (level 81) when they appear. They will attack with melee.",
    },
    pickUpHetJarAgain = {
      id = "pickUpHetJarAgain",
      highlights = {
        { coords = { 3286, 9194, 0 }, kind = "object", name = "ICS_LITTLE_POT_LIVER_MULTI" },
      },
      text = "Pick up the Het Canopic Jar.",
    },
    returnOverPit = {
      id = "returnOverPit",
      highlights = {
        { coords = { 3292, 9196, 0 }, kind = "object", name = "ICS_LITTLE_PIT_FROM" },
      },
      text = "Jump back over the pit with the jar.",
    },
    returnToHighPriest = {
      id = "returnToHighPriest",
      dialog = { "Sure, no problem." },
      highlights = {
        { coords = { 3281, 2772, 0 }, kind = "npc", name = "ICS_LITTLE_HIPRIEST_VIS" },
      },
      text = "Return to the High Priest in the south west of Sophanem.",
    },
    solvePuzzleAgain = { id = "solvePuzzleAgain", text = "Solve the door puzzle again." },
    talkToCarpenter = {
      id = "talkToCarpenter",
      dialog = { "Alright, I'll get the wood for you." },
      highlights = {
        { coords = { 3313, 2770, 0 }, kind = "npc", name = "ICS_LITTLE_CARPENTER" },
      },
      requires = {
        { id = 1519, name = "Willow logs" },
      },
      substeps = {
        { id = "talkToCarpenterAgain" },
        { id = "talkToCarpenterOnceMore" },
      },
      text = "Talk to the Carpenter in the east of Sophanem until he gives you the holy symbol.",
    },
    talkToCarpenterAgain = {
      id = "talkToCarpenterAgain",
      highlights = {
        { coords = { 3313, 2770, 0 }, kind = "npc", name = "ICS_LITTLE_CARPENTER" },
      },
      text = "Talk to the Carpenter again in the east of Sophanem.",
    },
    talkToCarpenterOnceMore = {
      id = "talkToCarpenterOnceMore",
      highlights = {
        { coords = { 3313, 2770, 0 }, kind = "npc", name = "ICS_LITTLE_CARPENTER" },
      },
      text = "Talk to the Carpenter again in the east of Sophanem once more.",
    },
    talkToEmbalmer = {
      id = "talkToEmbalmer",
      highlights = {
        { coords = { 3287, 2755, 0 }, kind = "npc", name = "ICS_LITTLE_EMBALMER" },
      },
      requires = {
        { name = "Bag of Salt from a Slayer Master, or an empty bucket to get some" },
        { id = 4687, name = "Bucket of sap" },
      },
      text = "Talk to the Embalmer just south of the High Priest.",
    },
    talkToEmbalmerAgain = {
      id = "talkToEmbalmerAgain",
      highlights = {
        { coords = { 3287, 2755, 0 }, kind = "npc", name = "ICS_LITTLE_EMBALMER" },
      },
      requires = {
        { name = "Bag of Salt from a Slayer Master, or an empty bucket to get some" },
        { id = 4684, name = "Linen" },
        { id = 4687, name = "Bucket of sap" },
      },
      text = "Talk to the Embalmer again just south of the High Priest.",
    },
    talkToHighPriest = {
      id = "talkToHighPriest",
      highlights = {
        { coords = { 3281, 2772, 0 }, kind = "npc", name = "ICS_LITTLE_HIPRIEST_VIS" },
      },
      requires = {
        { id = 4691, name = "Sphinx's token" },
      },
      substeps = {
        { id = "talkToHighPriestWithoutToken" },
      },
      text = "Talk to the High Priest in the south west of Sophanem.",
    },
    talkToHighPriestInPyramid = {
      id = "talkToHighPriestInPyramid",
      highlights = {
        { coords = { 3306, 9196, 0 }, kind = "tile" },
      },
      text = "Talk to the High Priest in the north east room of the pyramid.",
    },
    talkToHighPriestToFinish = {
      id = "talkToHighPriestToFinish",
      highlights = {
        { coords = { 3281, 2772, 0 }, kind = "npc", name = "ICS_LITTLE_HIPRIEST_VIS" },
      },
      text = "Return to the High Priest in the south west of Sophanem to finish the quest.",
    },
    talkToHighPriestWithoutToken = {
      id = "talkToHighPriestWithoutToken",
      highlights = {
        { coords = { 3281, 2772, 0 }, kind = "npc", name = "ICS_LITTLE_HIPRIEST_VIS" },
      },
      text = "Talk to the High Priest in the south west of Sophanem.",
    },
    talkToSphinx = {
      id = "talkToSphinx",
      dialog = { "I need help.", "Okay, that sounds fair.", "9.", "Totally positive." },
      highlights = {
        { coords = { 3301, 2785, 0 }, kind = "npc", name = "ICS_LITTLE_SPHINX" },
      },
      text = "Talk to the Sphinx in Sophanem with your cat, and answer its riddle with '9.'.",
    },
    talkToWandererAgain = {
      id = "talkToWandererAgain",
      dialog = { "Yes. I have them all here." },
      highlights = {
        { coords = { 3316, 2849, 0 }, kind = "npc", name = "ICS_LITTLE_REDHEADLADY" },
      },
      requires = {
        { id = 1831, name = "Waterskin(4), bring a few to avoid drinking it" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Talk to the Wanderer again with the required items.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes.", "Why? What's your problem with it?", "Ok I'll get your supplies." },
      highlights = {
        { coords = { 3316, 2849, 0 }, kind = "npc", name = "ICS_LITTLE_REDHEADLADY" },
      },
      requires = {
        { id = 1831, name = "Waterskin(4), bring a few to avoid drinking it" },
        { id = 590, name = "Tinderbox" },
      },
      text = "Talk to the Wanderer west of the Agility Pyramid.",
    },
    touchPyramidDoor = {
      id = "touchPyramidDoor",
      highlights = {
        { coords = { 3295, 2779, 0 }, kind = "object", name = "ICTHALARINS_TEMPLE_DOOR" },
      },
      text = "Enter the pyramid in the south of Sophanem.",
    },
    useSymbolOnSarcopagus = {
      id = "useSymbolOnSarcopagus",
      highlights = {
        { coords = { 3312, 9197, 0 }, kind = "object", name = "DESERTTREASURE_SARCOPHIGI_WALL" },
        { id = 1724, kind = "item" },
      },
      requires = {
        { id = 1724, name = "Unholy symbol" },
      },
      text = "Use the unholy symbol on a sarcophagus.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    { id = "talkToWandererAgain", trackerValue = 1 },
    { id = "enterRock", trackerValue = 2 },
    {
      rules = {
        {
          ref = "src/quests/icthlarins-little-helper/door-puzzle",
          when = {
            { ref = "src/quests/icthlarins-little-helper/door-puzzle-open" },
          },
        },
        {
          id = "openWestDoor",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPit",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "touchPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ref = "src/steps/icsdoorpuzzle",
          when = {
            { ref = "src/steps/icsdoorpuzzleopen" },
          },
        },
        {
          id = "openWestDoor",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPit",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "touchPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToSphinx",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToHighPriestWithoutToken",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 1, varbit = "ICS_GIVENSPHINXSTATUE" },
              },
            },
          },
        },
        {
          id = "talkToHighPriest",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "returnOverPit",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpHetJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpHetJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJar",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitAgain",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "returnOverPit",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpHetJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpHetJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJar",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitAgain",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "returnOverPit",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpHetJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpHetJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJar",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitAgain",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "returnOverPit",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpHetJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpHetJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJar",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitAgain",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "returnOverPit",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "pickUpHetJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJarAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { gte = 11, varbit = "ICS_LITTLE_VAR" },
              },
            },
          },
        },
        {
          id = "pickUpHetJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpCrondisJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "pickUpAnyJar",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitAgain",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "solvePuzzleAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropHetJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "dropCrondisJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "dropJar",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpOverPitAgain",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "solvePuzzleAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "dropHetJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 1, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "dropCrondisJar",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3276, 9194, 3311, 9204, 0 } },
                    { box = { 3276, 9192, 3287, 9193, 0 } },
                    { box = { 3300, 9192, 3311, 9199, 0 } },
                  },
                },
                { eq = 4, varbit = "ICS_LITTLE_JAR_MULTI" },
              },
            },
          },
        },
        {
          id = "dropJar",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpOverPitAgain",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoor",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "returnToHighPriest",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        {
          id = "leavePyramid",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "talkToCarpenterOnceMore",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 7, varbit = "ICS_LITTLE_EMBALMER_MULTI" },
                { eq = 1, varbit = "ICS_LITTLE_CARPENTER_MULTI" },
              },
            },
          },
        },
        {
          id = "talkToCarpenterAgain",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 7, varbit = "ICS_LITTLE_EMBALMER_MULTI" },
                { eq = 1, varbit = "ICS_METCARPENTER" },
              },
            },
          },
        },
        {
          id = "talkToCarpenter",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 7, varbit = "ICS_LITTLE_EMBALMER_MULTI" },
              },
            },
          },
        },
        {
          id = "talkToEmbalmerAgain",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 1, varbit = "ICS_METEMBALMER" },
                {
                  any = {
                    { has = 4684 },
                    { eq = 1, varbit = "ICS_GOTLINEN" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { eq = 1, varbit = "ICS_GOTSALT" },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3305, 2756, 0 }, kind = "object", name = "ICTHALARINS_SUNTRAP_CENTRE" },
          },
          requires = {
            { name = "Bucket of saltwater" },
          },
          text = "Use the bucket of saltwater on the suntrap in the south east of Sophenam.",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 1, varbit = "ICS_METEMBALMER" },
                {
                  any = {
                    { has = 4684 },
                    { eq = 1, varbit = "ICS_GOTLINEN" },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3314, 2847, 0 }, kind = "object", name = "ICTHALARINS_WATERS_EDGE" },
          },
          requires = {
            { id = 1925, name = "Bucket" },
          },
          text = "Fill up a bucket with salt water from the lake north of Sophanem, or buy a bag of salt from a Slayer Master.",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 1, varbit = "ICS_METEMBALMER" },
                {
                  any = {
                    { has = 4684 },
                    { eq = 1, varbit = "ICS_GOTLINEN" },
                  },
                },
              },
            },
          },
        },
        {
          id = "buyLinen",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
                { eq = 1, varbit = "ICS_METEMBALMER" },
              },
            },
          },
        },
        {
          id = "talkToEmbalmer",
          when = {
            {
              all = {
                { box = { 3262, 2751, 3322, 2809, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3315, 2849, 0 }, kind = "object", name = "ICS_LITTLE_ENTRANCE_MULTI" },
          },
          requires = {
            { id = 4687, name = "Bucket of sap" },
            { name = "Bag of Salt from a Slayer Master, or an empty bucket to get some" },
            { id = 1519, name = "Willow logs" },
          },
          text = "Enter the rock west of the Agility Pyramid to re-enter Sophanem. Make sure to bring the items you need.",
          when = {},
        },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "killPriest",
          when = {
            {
              all = {
                { box = { 3300, 9192, 3311, 9199, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToHighPriestInPyramid",
          when = {
            { box = { 3300, 9192, 3311, 9199, 0 } },
          },
        },
        {
          id = "enterEastRoomAgain",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitWithSymbol",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoorWithSymbol",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "useSymbolOnSarcopagus",
          when = {
            { box = { 3300, 9192, 3311, 9199, 0 } },
          },
        },
        {
          id = "enterEastRoom",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoorWithSymbol",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 17,
    },
    { id = "leaveEastRoom", trackerValue = 18 },
    {
      rules = {
        {
          id = "killPriest",
          when = {
            {
              all = {
                { box = { 3300, 9192, 3311, 9199, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToHighPriestInPyramid",
          when = {
            { box = { 3300, 9192, 3311, 9199, 0 } },
          },
        },
        {
          id = "enterEastRoomAgain",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitWithSymbol",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoorWithSymbol",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 19,
    },
    {
      rules = {
        {
          id = "killPriest",
          when = {
            {
              all = {
                { box = { 3300, 9192, 3311, 9199, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToHighPriestInPyramid",
          when = {
            { box = { 3300, 9192, 3311, 9199, 0 } },
          },
        },
        {
          id = "enterEastRoomAgain",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitWithSymbol",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoorWithSymbol",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "killPriest",
          when = {
            {
              all = {
                { box = { 3300, 9192, 3311, 9199, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToHighPriestInPyramid",
          when = {
            { box = { 3300, 9192, 3311, 9199, 0 } },
          },
        },
        {
          id = "enterEastRoomAgain",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitWithSymbol",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoorWithSymbol",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 21,
    },
    {
      rules = {
        {
          id = "killPriest",
          when = {
            {
              all = {
                { box = { 3300, 9192, 3311, 9199, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToHighPriestInPyramid",
          when = {
            { box = { 3300, 9192, 3311, 9199, 0 } },
          },
        },
        {
          id = "enterEastRoomAgain",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitWithSymbol",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoorWithSymbol",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "killPriest",
          when = {
            {
              all = {
                { box = { 3300, 9192, 3311, 9199, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToHighPriestInPyramid",
          when = {
            { box = { 3300, 9192, 3311, 9199, 0 } },
          },
        },
        {
          id = "enterEastRoomAgain",
          when = {
            {
              any = {
                { box = { 3276, 9194, 3311, 9204, 0 } },
                { box = { 3276, 9192, 3287, 9193, 0 } },
                { box = { 3300, 9192, 3311, 9199, 0 } },
              },
            },
          },
        },
        {
          id = "jumpPitWithSymbol",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "openPyramidDoorWithSymbol",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 23,
    },
    {
      rules = {
        {
          id = "leavePyramidToFinish",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        { id = "enterPyramidAtEnd", when = {} },
      },
      trackerValue = 24,
    },
    {
      rules = {
        {
          id = "leavePyramidToFinish",
          when = {
            { box = { 3273, 9170, 3311, 9204, 0 } },
          },
        },
        {
          id = "talkToHighPriestToFinish",
          when = {
            { box = { 3262, 2751, 3322, 2809, 0 } },
          },
        },
        { id = "enterRock", when = {} },
      },
      trackerValue = 25,
    },
  },
  spec = "1.0",
}
