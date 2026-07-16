return {
  id = "kings_ransom",
  title = "Kings Ransom",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "KR_VARP1" },
  requirements = {
    quests = {
      { title = "Black Knights Fortress" },
      { title = "Holy Grail" },
      { title = "Murder Mystery" },
      { title = "One Small Favour" },
    },
    skills = {
      { level = 45, skill = "Magic" },
      { level = 65, skill = "Defence" },
    },
  },
  itemsRequired = {
    { id = 1523, name = "Runes for telekinetic grab or a lockpick" },
    { id = 6983, name = "Any granite" },
    { id = 1165, name = "Black full helm" },
    { id = 1125, name = "Black platebody" },
    { id = 1077, name = "Black platelegs" },
    { id = 1139, name = "Bronze med helm" },
    { id = 1101, name = "Iron chainbody" },
    { id = 4428, name = "Animate rock scroll" },
  },
  recommended = {
    items = {
      { id = 14768, name = "Ardougne teleport" },
      { id = 14763, name = "Camelot teleport", quantity = 3 },
      { name = "Monastery with Combat Bracelet or Edgeville glory teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "33000 Defence XP", "5000 Magic XP", "1 x 5,000 Experience Lamp (any skill over 50)." },
  },
  sections = {
    {
      steps = {
        "talkToGossip",
        "talkToGuard",
        "breakWindow",
        "grabPaper",
        "goUpstairsManor",
        "takeForm",
        "searchBookcase",
        "goDownstairsManor",
        "leaveWindow",
        "returnToGuard",
        "talkToGossipAgain",
      },
      name = "Investigating",
    },
    {
      steps = {
        "talkToAnna",
        "goIntoTrial",
        "callHandlerAboutPoison",
        "callButlerAboutDagger",
        "callMaidAboutNight",
        "callAboutThread",
        "leaveCourt",
        "talkToAnnaAfterTrial",
      },
      name = "Freeing Anna",
    },
    {
      requirements = {
        { name = "Runes for telekinetic grab or a lockpick" },
      },
      steps = {
        "enterStatue",
        "talkToMerlin",
        "reachForVent",
        "useGrabOnGuard",
        "useHairClipOnOnDoor",
        "solvePuzzle",
        "climbF0ToF1",
        "searchTable",
        "talkToCromperty",
      },
      name = "Saving Merlin and Knights",
    },
    {
      requirements = {
        { id = 1139, name = "Bronze med helm" },
        { id = 1101, name = "Iron chainbody" },
        { id = 1165, name = "Black full helm" },
        { id = 1125, name = "Black platebody" },
        { id = 1077, name = "Black platelegs" },
        { id = 6983, name = "Any granite" },
        { id = 4428, name = "Animate rock scroll" },
      },
      steps = { "enterFortress", "enterWallInFortress", "goDownToArthur", "freeArthur", "talkToArthur", "talkToArthurInCamelot" },
      name = "Saving Arthur",
    },
  },
  stepDefs = {
    breakWindow = {
      id = "breakWindow",
      highlights = {
        { coords = { 2748, 3577, 0 }, kind = "object", name = "MURDERWINDOW" },
      },
      text = "Right-click break the east window of the mansion, and enter it.",
    },
    callAboutThread = {
      id = "callAboutThread",
      dialog = { "Ask about the thread" },
      highlights = {
        { kind = "npc", name = "MARY_THE_MAID" },
        { kind = "npc", name = "HOBBES_THE_BUTLER" },
        { kind = "npc", name = "PIERRE_THE_FAMILY_DOG_HANDLER" },
        { kind = "npc", name = "DONOVAN_THE_FAMILY_HANDYMAN" },
        { kind = "npc", name = "LOUISA_THE_COOK" },
        { kind = "npc", name = "STANFORD_THE_GARDENER" },
      },
      substeps = {
        { id = "waitForVerdict" },
      },
      text = "Ask anyone about the thread.",
    },
    callButlerAboutDagger = {
      id = "callButlerAboutDagger",
      dialog = { "Butler", "Previous page" },
      highlights = {
        { coords = { 1820, 4276, 0 }, kind = "object", name = "KR_JUDGE" },
      },
      substeps = {
        { id = "talkToButlerAboutDagger" },
      },
      text = "Talk to the judge to call the Butler and ask them about the dagger.",
    },
    callHandlerAboutPoison = {
      id = "callHandlerAboutPoison",
      dialog = { "Dog handler", "Previous page" },
      highlights = {
        { coords = { 1820, 4276, 0 }, kind = "object", name = "KR_JUDGE" },
      },
      substeps = {
        { id = "talkToHandlerAboutPoison" },
      },
      text = "Talk to the judge to call the Dog Handler and ask them about the poison.",
    },
    callMaidAboutNight = {
      id = "callMaidAboutNight",
      dialog = { "Maid", "Next page" },
      highlights = {
        { coords = { 1820, 4276, 0 }, kind = "object", name = "KR_JUDGE" },
      },
      substeps = {
        { id = "talkToMaidAboutNight" },
      },
      text = "Talk to the judge to call the Maid and ask them about the night of the murder.",
    },
    climbF0ToF1 = {
      id = "climbF0ToF1",
      highlights = {
        { coords = { 1696, 4260, 0 }, kind = "object", name = "KR_STAIRS" },
      },
      substeps = {
        { id = "climbF1ToF2" },
      },
      text = "Climb to the top of the keep.",
    },
    climbF1ToF2 = {
      id = "climbF1ToF2",
      highlights = {
        { coords = { 1696, 4254, 1 }, kind = "object", name = "KR_STAIRS" },
      },
      text = "Climb to the top of the keep.",
    },
    enterBasementAfterFreeing = {
      id = "enterBasementAfterFreeing",
      highlights = {
        { coords = { 3016, 3519, 0 }, kind = "object", name = "KR_BKF_BASEMENT_LADDERTOP" },
      },
      text = "Enter the Black Knight Fortress basement.",
    },
    enterFortress = {
      id = "enterFortress",
      highlights = {
        { coords = { 3016, 3514, 0 }, kind = "object", name = "BKFORTRESSDOOR1" },
      },
      requires = {
        { id = 1139, name = "Bronze med helm" },
        { id = 1101, name = "Iron chainbody" },
        { id = 1165, name = "Black full helm" },
        { id = 1125, name = "Black platebody" },
        { id = 1077, name = "Black platelegs" },
        { id = 4428, name = "Animate rock scroll" },
        { id = 112, name = "Holy grail" },
        { id = 6983, name = "Any granite" },
      },
      text = "Enter the Black Knight Fortress wearing the bronze med helm and iron chainbody.",
    },
    enterFortressAfterFreeing = {
      id = "enterFortressAfterFreeing",
      highlights = {
        { coords = { 3016, 3514, 0 }, kind = "object", name = "BKFORTRESSDOOR1" },
      },
      requires = {
        { id = 1139, name = "Bronze med helm" },
        { id = 1101, name = "Iron chainbody" },
        { id = 1165, name = "Black full helm" },
        { id = 1125, name = "Black platebody" },
        { id = 1077, name = "Black platelegs" },
      },
      text = "Enter the Black Knight Fortress.",
    },
    enterStatue = {
      id = "enterStatue",
      highlights = {
        { coords = { 2780, 3508, 0 }, kind = "object", name = "KR_CAMELOT_KNIGHT_STATUE" },
      },
      text = "Search the statue east of Camelot.",
    },
    enterWallInFortress = {
      id = "enterWallInFortress",
      highlights = {
        { coords = { 3016, 3517, 0 }, kind = "object", name = "BKSECRETDOOR" },
      },
      requires = {
        { id = 1165, name = "Black full helm" },
        { id = 1125, name = "Black platebody" },
        { id = 1077, name = "Black platelegs" },
        { id = 4428, name = "Animate rock scroll" },
        { id = 112, name = "Holy grail" },
        { id = 6983, name = "Any granite" },
      },
      text = "Enter the secret room wearing the black knight armour.",
    },
    enterWallInFortressAfterFreeing = {
      id = "enterWallInFortressAfterFreeing",
      highlights = {
        { coords = { 3016, 3517, 0 }, kind = "object", name = "BKSECRETDOOR" },
      },
      requires = {
        { id = 1165, name = "Black full helm" },
        { id = 1125, name = "Black platebody" },
        { id = 1077, name = "Black platelegs" },
        { id = 1139, name = "Bronze med helm" },
        { id = 1101, name = "Iron chainbody" },
      },
      text = "Enter the secret room.",
    },
    freeArthur = {
      id = "freeArthur",
      highlights = {
        { coords = { 1867, 4233, 0 }, kind = "object", name = "KR_ARTHUR_STATUE_MULTI" },
      },
      requires = {
        { id = 4428, name = "Animate rock scroll" },
        { id = 112, name = "Holy grail" },
        { id = 6983, name = "Any granite" },
      },
      text = "Free King Arthur by using the animate rock scroll.",
    },
    getLockpickOrRunes = {
      id = "getLockpickOrRunes",
      text = "Get a lockpick or runes for telegrab. Talking to the knights in the room can give you a lockpick.",
    },
    goDownToArthur = {
      id = "goDownToArthur",
      highlights = {
        { coords = { 3016, 3519, 0 }, kind = "object", name = "KR_BKF_BASEMENT_LADDERTOP" },
      },
      text = "Enter the Black Knight Fortress basement.",
    },
    goDownstairsForPaper = {
      id = "goDownstairsForPaper",
      highlights = {
        { coords = { 2736, 3581, 1 }, kind = "object", name = "MURDER_QIP_SPIRALSTAIRSTOP" },
      },
      text = "Pick up the scrap paper downstairs.",
    },
    goDownstairsManor = {
      id = "goDownstairsManor",
      highlights = {
        { coords = { 2736, 3581, 1 }, kind = "object", name = "MURDER_QIP_SPIRALSTAIRSTOP" },
      },
      text = "Go down the staircase.",
    },
    goIntoTrial = {
      id = "goIntoTrial",
      dialog = { "Yes, I'm ready." },
      highlights = {
        { coords = { 2738, 3470, 0 }, kind = "object", name = "KR_COURTHOUSE_STAIRS_TOP" },
      },
      text = "Go down the stairs to the court room.",
    },
    goUpstairsManor = {
      id = "goUpstairsManor",
      highlights = {
        { coords = { 2737, 3582, 0 }, kind = "object", name = "MURDER_QIP_SPIRALSTAIRS" },
      },
      text = "Go upstairs.",
    },
    grabPaper = {
      id = "grabPaper",
      highlights = {
        { coords = { 2746, 3580, 0 }, kind = "tile" },
      },
      requires = {
        { id = 11681, name = "Scrap paper" },
      },
      substeps = {
        { id = "goDownstairsForPaper" },
      },
      text = "Pick up the scrap paper.",
    },
    leaveCourt = {
      id = "leaveCourt",
      highlights = {
        { coords = { 1820, 4268, 0 }, kind = "object", name = "KR_COURT_FENCE_DOOR" },
      },
      text = "Leave the court room.",
    },
    leaveWindow = {
      id = "leaveWindow",
      highlights = {
        { coords = { 2748, 3577, 0 }, kind = "object", name = "MURDERWINDOW" },
      },
      text = "Step out of the window.",
    },
    reachForVent = {
      id = "reachForVent",
      highlights = {
        {
          coords = { 1904, 4283, 0 },
          kind = "object",
          name = "KR_UNDERGROUND_JAIL_CELL_WALL_BOTTOM_WITH_VENT",
        },
      },
      text = "Reach for the vent on the north wall.",
    },
    returnToGuard = {
      id = "returnToGuard",
      dialog = {
        "I have proof that the Sinclairs have left.",
        "I have proof that links the Sinclairs to Camelot.",
        "I have proof of foul play.",
      },
      highlights = {
        { coords = { 2741, 3561, 0 }, kind = "npc", name = "MURDERGUARD" },
      },
      text = "Return to the guard with the 3 items.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 2738, 3580, 1 }, kind = "object", name = "KR_SIN_BOOKCASE3A" },
      },
      text = "Search the west bookcase for a black knight helm.",
    },
    searchTable = {
      id = "searchTable",
      highlights = {
        { coords = { 1696, 4259, 2 }, kind = "object", name = "KR_JEWELRY_BOX_TABLE" },
      },
      substeps = {
        { id = "selectPurpleBox" },
      },
      text = "Search the table and take the purple round box.",
    },
    selectPurpleBox = { id = "selectPurpleBox", text = "Take the purple round box." },
    solvePuzzle = { id = "solvePuzzle", text = "Pick the door's lock." },
    takeForm = {
      id = "takeForm",
      highlights = {
        { coords = { 2739, 3581, 1 }, kind = "tile" },
      },
      requires = {
        { id = 11680, name = "Address form" },
      },
      text = "Pick up the address form.",
    },
    talkToAnna = {
      id = "talkToAnna",
      dialog = { "Okay, I guess I don't have much of a choice." },
      highlights = {
        { coords = { 2737, 3466, 0 }, kind = "npc", name = "KR_ANNA_SINCLAIR" },
      },
      text = "Talk to Anna in the Seers' Village Court House.",
    },
    talkToAnnaAfterTrial = {
      id = "talkToAnnaAfterTrial",
      highlights = {
        { coords = { 2737, 3466, 0 }, kind = "npc", name = "KR_ANNA_SINCLAIR" },
      },
      text = "Talk to Anna in the Seers' Village Court House.",
    },
    talkToArthur = {
      id = "talkToArthur",
      highlights = {
        { coords = { 1867, 4235, 0 }, kind = "npc", name = "KING_ARTHUR" },
      },
      requires = {
        { id = 1139, name = "Bronze med helm" },
        { id = 1101, name = "Iron chainbody" },
      },
      substeps = {
        { id = "enterBasementAfterFreeing" },
        { id = "enterFortressAfterFreeing" },
        { id = "enterWallInFortressAfterFreeing" },
      },
      text = "Talk to King Arthur in the basement.",
    },
    talkToArthurInCamelot = {
      id = "talkToArthurInCamelot",
      highlights = {
        { coords = { 2763, 3512, 0 }, kind = "npc", name = "KING_ARTHUR" },
      },
      text = "Talk to King Arthur in Camelot to finish the quest.",
    },
    talkToButlerAboutDagger = {
      id = "talkToButlerAboutDagger",
      dialog = { "Ask about the dagger" },
      highlights = {
        { kind = "npc", name = "HOBBES_THE_BUTLER" },
      },
      text = "Ask Hobbes about the dagger.",
    },
    talkToCromperty = {
      id = "talkToCromperty",
      dialog = { "Chat." },
      highlights = {
        { coords = { 2684, 3323, 0 }, kind = "tile" },
      },
      text = "Talk to Wizard Cromperty in East Ardougne.",
    },
    talkToGossip = {
      id = "talkToGossip",
      dialog = { "Yes.", "How curious. Maybe I should investigate it." },
      highlights = {
        { coords = { 2741, 3557, 0 }, kind = "npc", name = "GOSSIPY_MAN" },
      },
      text = "Talk to Gossip, just south of the Sinclair Mansion.",
    },
    talkToGossipAgain = {
      id = "talkToGossipAgain",
      highlights = {
        { coords = { 2741, 3557, 0 }, kind = "npc", name = "GOSSIPY_MAN" },
      },
      text = "Ask Gossip all 3 chat options.",
    },
    talkToGuard = {
      id = "talkToGuard",
      highlights = {
        { coords = { 2741, 3561, 0 }, kind = "npc", name = "MURDERGUARD" },
      },
      text = "Talk to the Guard in the Sinclair Manor.",
    },
    talkToHandlerAboutPoison = {
      id = "talkToHandlerAboutPoison",
      dialog = { "Ask about the poison" },
      highlights = {
        { kind = "npc", name = "PIERRE_THE_FAMILY_DOG_HANDLER" },
      },
      text = "Ask Pierre about the poison.",
    },
    talkToMaidAboutNight = {
      id = "talkToMaidAboutNight",
      dialog = { "Ask about the night of the murder" },
      highlights = {
        { kind = "npc", name = "MARY_THE_MAID" },
      },
      text = "Ask Mary about the night of the murder.",
    },
    talkToMerlin = {
      id = "talkToMerlin",
      dialog = { "What do we do now?" },
      highlights = {
        { coords = { 1907, 4281, 0 }, kind = "npc", name = "MERLIN" },
      },
      text = "Talk to Merlin.",
    },
    useGrabOnGuard = {
      id = "useGrabOnGuard",
      highlights = {
        { coords = { 1906, 4270, 0 }, kind = "npc", name = "KR_KEEP_GUARD_HAIR" },
      },
      requires = {
        { id = 563, name = "Law rune" },
        { id = 556, name = "Air rune" },
      },
      substeps = {
        { id = "getLockpickOrRunes" },
      },
      text = "Use telekinetic grab on the guard grooming their hair.",
    },
    useHairClipOnOnDoor = {
      id = "useHairClipOnOnDoor",
      highlights = {
        { coords = { 1904, 4273, 0 }, kind = "object", name = "KR_UNDERGROUND_JAIL_BARS_GATE" },
      },
      requires = {
        { id = 1523, name = "Hair clip or Lockpick" },
      },
      text = "Attempt to open the cell door.",
    },
    waitForVerdict = { id = "waitForVerdict", text = "Wait for the jury to reach their verdict." },
  },
  steps = {
    { id = "talkToGossip", trackerValue = 0 },
    { id = "talkToGuard", trackerValue = 5 },
    {
      rules = {
        {
          id = "leaveWindow",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2733, 3574, 2747, 3582, 0 } },
                    { box = { 2739, 3573, 2742, 3573, 0 } },
                  },
                },
                { eq = 1, varbit = "KR_CLUE_NOTE" },
                { eq = 1, varbit = "KR_CLUE_FORM" },
                { eq = 1, varbit = "KR_CLUE_ARMOUR" },
              },
            },
          },
        },
        {
          id = "goDownstairsManor",
          when = {
            {
              all = {
                { box = { 2729, 3572, 2749, 3584, 1 } },
                { eq = 1, varbit = "KR_CLUE_NOTE" },
                { eq = 1, varbit = "KR_CLUE_FORM" },
                { eq = 1, varbit = "KR_CLUE_ARMOUR" },
              },
            },
          },
        },
        {
          id = "returnToGuard",
          when = {
            {
              all = {
                { eq = 1, varbit = "KR_CLUE_NOTE" },
                { eq = 1, varbit = "KR_CLUE_FORM" },
                { eq = 1, varbit = "KR_CLUE_ARMOUR" },
              },
            },
          },
        },
        {
          id = "searchBookcase",
          when = {
            {
              all = {
                { box = { 2729, 3572, 2749, 3584, 1 } },
                { eq = 1, varbit = "KR_CLUE_NOTE" },
                { eq = 1, varbit = "KR_CLUE_FORM" },
              },
            },
          },
        },
        {
          id = "takeForm",
          when = {
            {
              all = {
                { box = { 2729, 3572, 2749, 3584, 1 } },
                { eq = 1, varbit = "KR_CLUE_NOTE" },
              },
            },
          },
        },
        {
          id = "goDownstairsForPaper",
          when = {
            { box = { 2729, 3572, 2749, 3584, 1 } },
          },
        },
        {
          id = "goUpstairsManor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2733, 3574, 2747, 3582, 0 } },
                    { box = { 2739, 3573, 2742, 3573, 0 } },
                  },
                },
                { eq = 1, varbit = "KR_CLUE_NOTE" },
              },
            },
          },
        },
        {
          id = "grabPaper",
          when = {
            {
              any = {
                { box = { 2733, 3574, 2747, 3582, 0 } },
                { box = { 2739, 3573, 2742, 3573, 0 } },
              },
            },
          },
        },
        { id = "breakWindow", when = {} },
      },
      trackerValue = 10,
    },
    { id = "talkToGossipAgain", trackerValue = 15 },
    { id = "talkToGossipAgain", trackerValue = 20 },
    { id = "talkToAnna", trackerValue = 25 },
    {
      rules = {
        {
          id = "waitForVerdict",
          when = {
            {
              all = {
                { eq = 1, varbit = "KR_COURT_DOG_PROOF" },
                { eq = 1, varbit = "KR_COURT_BUTL_PROOF" },
                { eq = 1, varbit = "KR_COURT_MAID_PROOF" },
                { eq = 1, varbit = "KR_COURT_THREAD" },
              },
            },
          },
        },
        {
          id = "callAboutThread",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "KR_COURT_DOG_PROOF" },
                { eq = 1, varbit = "KR_COURT_BUTL_PROOF" },
                { eq = 1, varbit = "KR_COURT_MAID_PROOF" },
              },
            },
          },
        },
        {
          id = "talkToMaidAboutNight",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "KR_COURT_DOG_PROOF" },
                { eq = 1, varbit = "KR_COURT_BUTL_PROOF" },
                { eq = 5, varbit = "KR_COURT_WITNESS" },
              },
            },
          },
        },
        {
          id = "callMaidAboutNight",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "KR_COURT_DOG_PROOF" },
                { eq = 1, varbit = "KR_COURT_BUTL_PROOF" },
              },
            },
          },
        },
        {
          id = "talkToButlerAboutDagger",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "KR_COURT_DOG_PROOF" },
                { eq = 3, varbit = "KR_COURT_WITNESS" },
              },
            },
          },
        },
        {
          id = "callButlerAboutDagger",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "KR_COURT_DOG_PROOF" },
              },
            },
          },
        },
        {
          id = "talkToHandlerAboutPoison",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 2, varbit = "KR_COURT_WITNESS" },
              },
            },
          },
        },
        {
          id = "callHandlerAboutPoison",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1815, 4260, 1825, 4276, 0 } },
              },
            },
          },
        },
        {
          id = "goIntoTrial",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToAnna", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "leaveCourt",
          when = {
            { box = { 1815, 4260, 1825, 4276, 0 } },
          },
        },
        { id = "talkToAnnaAfterTrial", when = {} },
      },
      trackerValue = 35,
    },
    { id = "enterStatue", trackerValue = 40 },
    {
      rules = {
        {
          id = "talkToMerlin",
          when = {
            { box = { 1690, 4250, 1909, 4283, 0 } },
          },
        },
        { id = "enterStatue", when = {} },
      },
      trackerValue = 45,
    },
    {
      rules = {
        {
          id = "reachForVent",
          when = {
            { box = { 1690, 4250, 1909, 4283, 0 } },
          },
        },
        { id = "enterStatue", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "solvePuzzle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useHairClipOnOnDoor",
          when = {
            {
              all = {
                { box = { 1690, 4250, 1909, 4283, 0 } },
                { has = { 1523, 11682 } },
              },
            },
          },
        },
        {
          id = "useGrabOnGuard",
          when = {
            {
              all = {
                { box = { 1690, 4250, 1909, 4283, 0 } },
                { has = { 556, 1381 } },
                { has = 563 },
              },
            },
          },
        },
        {
          id = "getLockpickOrRunes",
          when = {
            { box = { 1690, 4250, 1909, 4283, 0 } },
          },
        },
        { id = "enterStatue", when = {} },
      },
      trackerValue = 55,
    },
    {
      rules = {
        {
          id = "solvePuzzle",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useHairClipOnOnDoor",
          when = {
            {
              all = {
                { box = { 1690, 4250, 1909, 4283, 0 } },
                { has = { 1523, 11682 } },
              },
            },
          },
        },
        {
          id = "useGrabOnGuard",
          when = {
            {
              all = {
                { box = { 1690, 4250, 1909, 4283, 0 } },
                { has = { 556, 1381 } },
                { has = 563 },
              },
            },
          },
        },
        {
          id = "getLockpickOrRunes",
          when = {
            { box = { 1690, 4250, 1909, 4283, 0 } },
          },
        },
        { id = "enterStatue", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "selectPurpleBox",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchTable",
          when = {
            { box = { 1689, 4250, 1701, 4264, 2 } },
          },
        },
        {
          id = "climbF1ToF2",
          when = {
            { box = { 1689, 4250, 1701, 4264, 1 } },
          },
        },
        {
          id = "climbF0ToF1",
          when = {
            { box = { 1689, 4250, 1701, 4264, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 1904, 4273, 0 }, kind = "object", name = "KR_UNDERGROUND_JAIL_BARS_GATE" },
          },
          text = "Go through the cell door.",
          when = {
            { box = { 1690, 4250, 1909, 4283, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 2780, 3508, 0 }, kind = "object", name = "KR_CAMELOT_KNIGHT_STATUE" },
          },
          text = "Search the statue east of Camelot.",
          when = {},
        },
      },
      trackerValue = 65,
    },
    { id = "talkToCromperty", trackerValue = 70 },
    {
      rules = {
        {
          id = "freeArthur",
          when = {
            { box = { 1862, 4231, 1871, 4246, 0 } },
          },
        },
        {
          id = "goDownToArthur",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "enterWallInFortress",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3012, 3514, 3014, 3516, 0 } },
                { box = { 3015, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3517, 0 } },
              },
            },
          },
        },
        { id = "enterFortress", when = {} },
      },
      trackerValue = 75,
    },
    {
      rules = {
        {
          id = "talkToArthur",
          when = {
            { box = { 1862, 4231, 1871, 4246, 0 } },
          },
        },
        {
          id = "enterBasementAfterFreeing",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "enterWallInFortressAfterFreeing",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3012, 3514, 3014, 3516, 0 } },
                { box = { 3015, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3517, 0 } },
              },
            },
          },
        },
        { id = "enterFortressAfterFreeing", when = {} },
      },
      trackerValue = 80,
    },
    { id = "talkToArthurInCamelot", trackerValue = 85 },
  },
  spec = "1.0",
}
