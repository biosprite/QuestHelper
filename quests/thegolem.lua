return {
  id = "the_golem",
  title = "The Golem",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "GOLEM_QUEST" },
  requirements = {
    skills = {
      { level = 20, skill = "Crafting" },
      { boostable = true, level = 25, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { id = 1761, name = "Soft clay", quantity = 4 },
    { id = 229, name = "Vial" },
    { id = 233, name = "Pestle and mortar" },
    { id = 970, name = "Papyrus" },
  },
  recommended = {
    items = {
      { id = 14753, name = "Varrock teleport" },
      { id = 14806, name = "Digsite teleport" },
      { id = 9083, name = "Necklace of passage to Eagle's Eyrie", quantity = 3 },
      { id = 1831, name = "Waterskins", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1000 Thieving XP",
      "1000 Crafting XP",
      "2 x Rubies (by using a chisel and hammer on the throne)",
      "2 x Emeralds (by using a chisel and hammer on the throne)",
      "2 x Sapphires (by using a chisel and hammer on the throne)",
      "Ability to take the Carpet ride from Shantay Pass to Uzer.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 1761, name = "Soft clay", quantity = 4 },
      },
      steps = { "topStep", "useClay", "pickUpLetter", "enterRuinForFirstTime", "pickUpImplement" },
      name = "Starting off",
    },
    {
      steps = {
        "talkToElissa",
        "searchBookcase",
        "readBook",
        "talkToCurator",
        "pickpocketCurator",
        "goUpInMuseum",
        "openCabinet",
      },
      name = "Finding the statuette",
    },
    {
      requirements = {
        { id = 229, name = "Vial" },
        { id = 233, name = "Pestle and mortar" },
        { id = 970, name = "Papyrus" },
      },
      steps = {
        "enterRuin",
        "useStatuette",
        "turnStatue1",
        "enterThroneRoom",
        "leaveThroneRoom",
        "talkToGolemAfterPortal",
        "pickBlackMushroom",
        "grindMushroom",
        "stealFeather",
        "useFeatherOnInk",
        "useQuillOnPapyrus",
        "useImplementOnGolem",
        "useProgramOnGolem",
      },
      name = "Opening the portal",
    },
  },
  stepDefs = {
    enterRuin = {
      id = "enterRuin",
      dialog = { "Eagle's Eyrie" },
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP_CUSTOM" },
      },
      requires = {
        { name = "Statuette" },
        { id = 233, name = "Pestle and mortar" },
        { id = 229, name = "Vial" },
        { id = 970, name = "Papyrus" },
      },
      substeps = {
        { id = "enterRuinWithoutStatuette" },
      },
      text = "Enter the Uzer ruins.",
    },
    enterRuinForFirstTime = {
      id = "enterRuinForFirstTime",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP_CUSTOM" },
      },
      text = "Enter the Uzer ruins. You can drop the Letter you just read.",
    },
    enterRuinWithoutStatuette = {
      id = "enterRuinWithoutStatuette",
      highlights = {
        { coords = { 3493, 3090, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_TOP_CUSTOM" },
      },
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 229, name = "Vial" },
        { id = 970, name = "Papyrus" },
      },
      text = "Enter the Uzer ruins.",
    },
    enterThroneRoom = {
      id = "enterThroneRoom",
      highlights = {
        { coords = { 2720, 4912, 0 }, kind = "object", name = "GOLEM_PORTAL" },
      },
      text = "Enter the portal.",
    },
    goUpInMuseum = {
      id = "goUpInMuseum",
      highlights = {
        { coords = { 3266, 3452, 0 }, kind = "object", name = "FAI_VARROCK_WOODENSTAIRS_CASTLE" },
      },
      requires = {
        { id = 4617, name = "Display cabinet key" },
      },
      text = "Go to the first floor of the Varrock Museum and right-click open the golem statue's display case.",
    },
    grindMushroom = {
      id = "grindMushroom",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 4620, name = "Black mushroom" },
        { id = 229, name = "Vial" },
      },
      text = "Grind the mushrooms into a vial.",
    },
    leaveRuin = {
      id = "leaveRuin",
      highlights = {
        { coords = { 2722, 4885, 0 }, kind = "object", name = "GOLEM_INSIDESTAIRS_BASE" },
      },
      text = "Leave the ruins.",
    },
    leaveThroneRoom = {
      id = "leaveThroneRoom",
      highlights = {
        { coords = { 2720, 4883, 2 }, kind = "object", name = "GOLEM_DEMON_PORTAL" },
      },
      text = "Leave the throne room and return to the Golem.",
    },
    openCabinet = {
      id = "openCabinet",
      highlights = {
        { coords = { 3257, 3453, 1 }, kind = "object", name = "VM_TIMELINE_TERRACOTTA_STATUE" },
      },
      requires = {
        { id = 4617, name = "Display cabinet key" },
      },
      text = "Right-click open the golem statue's display case.",
    },
    pickBlackMushroom = {
      id = "pickBlackMushroom",
      highlights = {
        { coords = { 3495, 3088, 0 }, kind = "object", name = "GOLEM_BLACK_MUSHROOMS" },
      },
      text = "Pick up some black mushrooms.",
    },
    pickUpImplement = {
      id = "pickUpImplement",
      highlights = {
        { coords = { 2713, 4913, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4619, name = "Strange implement" },
      },
      text = "Pick up the strange implement in the north west corner of the ruin.",
    },
    pickUpLetter = {
      id = "pickUpLetter",
      dialog = { "Eagle's Eyrie" },
      highlights = {
        { coords = { 3479, 3092, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Letter" },
      },
      substeps = {
        { id = "readLetter" },
      },
      text = "Pick up the letter on the floor in Uzer and read it.",
    },
    pickpocketCurator = {
      id = "pickpocketCurator",
      highlights = {
        { coords = { 3256, 3449, 0 }, kind = "npc", name = "CURATOR" },
      },
      text = "Pickpocket Curator Haig for the Display cabinet key.",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 4616, name = "Varmen's notes" },
      },
      text = "Read Varmen's notes.",
    },
    readLetter = {
      id = "readLetter",
      requires = {
        { name = "Letter" },
      },
      text = "Read the letter.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 3367, 3332, 0 }, kind = "object", name = "DIGSITE_EXAM_BOOKCASE_01" },
      },
      text = "Search the bookcase in the south east corner of the Digsite Exam Centre.",
    },
    stealFeather = {
      id = "stealFeather",
      dialog = { "Eagle's Eyrie" },
      highlights = {
        { coords = { 3414, 3154, 0 }, kind = "npc", name = "GOLEM_PHOENIX" },
      },
      text = "Steal a feather from the desert phoenix north of Uzer.",
    },
    talkToCurator = {
      id = "talkToCurator",
      dialog = { "I'm looking for a statuette recovered from the city of Uzer." },
      highlights = {
        { coords = { 3256, 3449, 0 }, kind = "npc", name = "CURATOR" },
      },
      text = "Talk to Curator Haig in the Varrock Museum. You can drop Varmen's notes.",
    },
    talkToElissa = {
      id = "talkToElissa",
      dialog = { "I found a letter in the desert with your name on." },
      highlights = {
        { coords = { 3378, 3428, 0 }, kind = "npc", name = "GOLEM_ELISSA" },
      },
      text = "Talk to Elissa in the north east of the Digsite.",
    },
    talkToGolemAfterPortal = {
      id = "talkToGolemAfterPortal",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_FIXED_GOLEM" },
      },
      substeps = {
        { id = "leaveRuin" },
      },
      text = "Talk to the Golem in Uzer.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes.", "Eagle's Eyrie" },
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_BROKEN_GOLEM" },
      },
      text = "Talk to the Golem in Uzer to start the quest.",
    },
    turnStatue1 = {
      id = "turnStatue1",
      highlights = {
        { coords = { 2718, 4899, 0 }, kind = "object", name = "GOLEM_STATUETTEA" },
      },
      substeps = {
        { id = "turnStatue2" },
        { id = "turnStatue3" },
        { id = "turnStatue4" },
      },
      text = "Turn each of the statuettes to face the door.",
    },
    turnStatue2 = {
      id = "turnStatue2",
      highlights = {
        { coords = { 2718, 4896, 0 }, kind = "object", name = "GOLEM_STATUETTEB" },
      },
      text = "Turn each of the statuettes to face the door.",
    },
    turnStatue3 = {
      id = "turnStatue3",
      highlights = {
        { coords = { 2725, 4899, 0 }, kind = "object", name = "GOLEM_STATUETTEC" },
      },
      text = "Turn each of the statuettes to face the door.",
    },
    turnStatue4 = {
      id = "turnStatue4",
      highlights = {
        { coords = { 2725, 4896, 0 }, kind = "object", name = "GOLEM_STATUETTED" },
      },
      text = "Turn each of the statuettes to face the door.",
    },
    useClay = {
      id = "useClay",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_BROKEN_GOLEM" },
        { id = 1761, kind = "item" },
      },
      requires = {
        { id = 1761, name = "Soft clay", quantity = 4 },
      },
      substeps = {
        { id = "useClay2" },
        { id = "useClay3" },
        { id = "useClay4" },
      },
      text = "Use 4 soft clay on the Golem in Uzer.",
    },
    useClay2 = {
      id = "useClay2",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_BROKEN_GOLEM" },
        { id = 1761, kind = "item" },
      },
      requires = {
        { id = 1761, name = "Soft clay", quantity = 3 },
      },
      text = "Use 3 soft clay on the Golem in Uzer.",
    },
    useClay3 = {
      id = "useClay3",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_PARTIALLY_BROKEN_GOLEM" },
        { id = 1761, kind = "item" },
      },
      requires = {
        { id = 1761, name = "Soft clay", quantity = 2 },
      },
      text = "Use 2 soft clay on the Golem in Uzer.",
    },
    useClay4 = {
      id = "useClay4",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_PARTIALLY_BROKEN_GOLEM" },
        { id = 1761, kind = "item" },
      },
      requires = {
        { id = 1761, name = "Soft clay" },
      },
      text = "Use 1 soft clay on the Golem in Uzer.",
    },
    useFeatherOnInk = {
      id = "useFeatherOnInk",
      requires = {
        { id = 4621, name = "Phoenix feather" },
        { id = 4622, name = "Black mushroom ink" },
      },
      text = "Use the phoenix feather on the ink.",
    },
    useImplementOnGolem = {
      id = "useImplementOnGolem",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_FIXED_GOLEM" },
        { id = 4619, kind = "item" },
      },
      requires = {
        { id = 4619, name = "Strange implement" },
      },
      text = "Use the strange implement on the Golem in Uzer.",
    },
    useProgramOnGolem = {
      id = "useProgramOnGolem",
      highlights = {
        { coords = { 3485, 3088, 0 }, kind = "npc", name = "GOLEM_FIXED_GOLEM" },
        { id = 4624, kind = "item" },
      },
      requires = {
        { id = 4624, name = "Golem program" },
      },
      text = "Use the golem program on the Golem in Uzer.",
    },
    useQuillOnPapyrus = {
      id = "useQuillOnPapyrus",
      requires = {
        { id = 4623, name = "Phoenix quill pen" },
        { id = 970, name = "Papyrus" },
      },
      text = "Use the phoenix quill on the papyrus.",
    },
    useStatuette = {
      id = "useStatuette",
      highlights = {
        { coords = { 2725, 4896, 0 }, kind = "object", name = "GOLEM_STATUETTED" },
      },
      requires = {
        { name = "Statuette" },
      },
      text = "Use the statue on the empty alcove.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "useClay4",
          when = {
            { eq = 3, varbit = "GOLEM_CLAY" },
          },
        },
        {
          id = "useClay3",
          when = {
            { eq = 2, varbit = "GOLEM_CLAY" },
          },
        },
        {
          id = "useClay2",
          when = {
            { eq = 1, varbit = "GOLEM_CLAY" },
          },
        },
        { id = "useClay", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "pickpocketCurator",
          when = {
            { gte = 4, varbit = "GOLEM_B" },
          },
        },
        {
          id = "talkToCurator",
          when = {
            {
              all = {
                { gte = 3, varbit = "GOLEM_B" },
                { eq = 1, varbit = "GOLEM_SEEN_UNDERGROUND" },
              },
            },
          },
        },
        {
          id = "readBook",
          when = {
            {
              all = {
                { has = 4616 },
                { eq = 1, varbit = "GOLEM_SEEN_UNDERGROUND" },
              },
            },
          },
        },
        {
          id = "searchBookcase",
          when = {
            {
              all = {
                { gte = 2, varbit = "GOLEM_B" },
                { eq = 1, varbit = "GOLEM_SEEN_UNDERGROUND" },
              },
            },
          },
        },
        {
          id = "talkToElissa",
          when = {
            {
              all = {
                { box = { 2706, 4881, 2738, 4918, 0 } },
                { has = 4619 },
              },
            },
          },
        },
        {
          id = "pickUpImplement",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        {
          id = "talkToElissa",
          when = {
            {
              all = {
                { gte = 1, varbit = "GOLEM_B" },
                { eq = 1, varbit = "GOLEM_SEEN_UNDERGROUND" },
              },
            },
          },
        },
        {
          id = "enterRuinForFirstTime",
          when = {
            { gte = 1, varbit = "GOLEM_B" },
          },
        },
        {
          id = "readLetter",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "pickUpLetter", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "useStatuette",
          when = {
            {
              all = {
                { eq = 1, varbit = "GOLEM_RETRIEVED_STATUETTE" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "enterRuin",
          when = {
            { eq = 1, varbit = "GOLEM_RETRIEVED_STATUETTE" },
          },
        },
        {
          id = "openCabinet",
          when = {
            {
              all = {
                { has = 4617 },
                { box = { 3249, 3440, 3269, 3457, 1 } },
              },
            },
          },
        },
        {
          id = "goUpInMuseum",
          when = {
            { has = 4617 },
          },
        },
        { id = "pickpocketCurator", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "turnStatue1",
          when = {
            {
              all = {
                { eq = 2, varbit = "GOLEM_STATUETTESTATUSD" },
                { eq = 0, varbit = "GOLEM_STATUETTESTATUSC" },
                { eq = 1, varbit = "GOLEM_STATUETTESTATUSB" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "turnStatue2",
          when = {
            {
              all = {
                { eq = 2, varbit = "GOLEM_STATUETTESTATUSD" },
                { eq = 0, varbit = "GOLEM_STATUETTESTATUSC" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "turnStatue3",
          when = {
            {
              all = {
                { eq = 2, varbit = "GOLEM_STATUETTESTATUSD" },
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "turnStatue4",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuin", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "enterThroneRoom",
          when = {
            {
              all = {
                { box = { 2706, 4881, 2738, 4918, 0 } },
                { has = 4619 },
              },
            },
          },
        },
        {
          id = "pickUpImplement",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        { id = "enterRuinWithoutStatuette", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "leaveRuin",
          when = {
            {
              all = {
                { box = { 2706, 4881, 2738, 4918, 0 } },
                { has = 4619 },
              },
            },
          },
        },
        {
          id = "pickUpImplement",
          when = {
            { box = { 2706, 4881, 2738, 4918, 0 } },
          },
        },
        {
          id = "leaveThroneRoom",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        { id = "talkToGolemAfterPortal", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "useProgramOnGolem",
          when = {
            {
              all = {
                { eq = 1, varbit = "GOLEM_HEAD_OPEN" },
                { has = 4624 },
              },
            },
          },
        },
        {
          id = "useImplementOnGolem",
          when = {
            {
              all = {
                { has = 4619 },
                { has = 4624 },
              },
            },
          },
        },
        {
          id = "useQuillOnPapyrus",
          when = {
            {
              all = {
                { has = 4619 },
                { has = 4623 },
              },
            },
          },
        },
        {
          id = "useFeatherOnInk",
          when = {
            {
              all = {
                { has = 4619 },
                { has = 4621 },
                { has = 4622 },
              },
            },
          },
        },
        {
          id = "stealFeather",
          when = {
            {
              all = {
                { has = 4619 },
                { has = 4622 },
              },
            },
          },
        },
        {
          id = "grindMushroom",
          when = {
            {
              all = {
                { has = 4619 },
                { has = 4620 },
              },
            },
          },
        },
        {
          id = "leaveRuin",
          when = {
            {
              all = {
                { box = { 2706, 4881, 2738, 4918, 0 } },
                { has = 4619 },
              },
            },
          },
        },
        {
          id = "pickUpImplement",
          when = {
            {
              all = {
                { box = { 2706, 4881, 2738, 4918, 0 } },
              },
            },
          },
        },
        {
          id = "pickBlackMushroom",
          when = {
            { has = 4619 },
          },
        },
        {
          id = "leaveThroneRoom",
          when = {
            { box = { 2709, 4879, 2731, 4919, 2 } },
          },
        },
        { id = "enterRuinWithoutStatuette", when = {} },
      },
      trackerValue = 7,
    },
  },
  spec = "1.0",
}
