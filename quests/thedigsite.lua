return {
  id = "the_dig_site",
  title = "The Dig Site",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ITDIGSITEMULTI" },
  requirements = {
    skills = {
      { boostable = true, level = 10, skill = "Agility" },
      { boostable = true, level = 10, skill = "Herblore" },
      { level = 25, skill = "Thieving" },
    },
  },
  itemsRequired = {
    { id = 233, name = "Pestle and mortar" },
    { id = 229, name = "Vial" },
    { id = 590, name = "Tinderbox" },
    { id = 1978, name = "Cup of tea" },
    { id = 954, name = "Rope", quantity = 2 },
    { id = 1609, name = "Opal" },
    { id = 973, name = "Charcoal" },
  },
  recommended = {
    items = {
      { id = 14806, name = "Digsite teleports", quantity = 2 },
      { id = 14753, name = "Varrock teleports", quantity = 2 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "15300 Mining XP", "2000 Herblore XP", "2 x Gold Bars", "Ability to clean specimens in the Varrock Museum" },
  },
  sections = {
    {
      requirements = {
        { id = 1978, name = "Cup of tea" },
      },
      steps = {
        "topStep",
        "talkToHaig",
        "talkToExaminer2",
        "searchBush",
        "takeTray",
        "talkToGuide",
        "panWater",
        "pickpocketWorkmen",
        "talkToFemaleStudent",
        "talkToFemaleStudent2",
        "talkToOrangeStudent",
        "talkToOrangeStudent2",
        "talkToGreenStudent",
        "talkToGreenStudent2",
        "takeTest1",
      },
      name = "Starting off",
    },
    {
      steps = { "talkToFemaleStudent3", "talkToOrangeStudent3", "talkToGreenStudent3", "takeTest2" },
      name = "Exam 2",
    },
    {
      requirements = {
        { id = 1609, name = "Opal" },
      },
      steps = { "talkToFemaleStudent4", "talkToFemaleStudent5", "talkToOrangeStudent4", "talkToGreenStudent4", "takeTest3" },
      name = "Exam 3",
    },
    {
      requirements = {
        { id = 676, name = "Trowel" },
        { id = 670, name = "Specimen brush" },
      },
      steps = { "getJar", "digForTalisman", "talkToExpert", "useInvitationOnWorkman" },
      name = "Discovery",
    },
    {
      requirements = {
        { id = 954, name = "Rope", quantity = 2 },
        { id = 676, name = "Trowel" },
        { id = 233, name = "Pestle and mortar" },
        { id = 229, name = "Vial" },
        { id = 590, name = "Tinderbox" },
        { id = 973, name = "Charcoal" },
      },
      steps = {
        "useRopeOnWinch",
        "goDownWinch",
        "pickUpRoot",
        "searchBricks",
        "goUpRope",
        "useRopeOnWinch2",
        "goDownToDoug",
        "talkToDoug",
        "goUpFromDoug",
        "unlockChest",
        "searchChest",
        "useTrowelOnBarrel",
        "useVialOnBarrel",
        "useLiquidOnExpert",
        "usePowderOnExpert",
        "mixNitroWithNitrate",
        "grindCharcoal",
        "addCharcoal",
        "addRoot",
        "goDownToExplode",
        "useCompound",
        "useTinderbox",
        "takeTablet",
        "useTabletOnExpert",
      },
      name = "Digging deeper",
    },
  },
  shared = {
    learnHowToMakeExplosives = {
      rules = {
        {
          id = "talkToDoug",
          when = {
            { box = { 3340, 9809, 3357, 9826, 0 } },
          },
        },
        {
          id = "goUpRope",
          when = {
            {
              all = {
                { box = { 3359, 9800, 3393, 9855, 0 } },
                { has = 708 },
              },
            },
          },
        },
        {
          id = "pickUpRoot",
          when = {
            { box = { 3359, 9800, 3393, 9855, 0 } },
          },
        },
        {
          id = "goDownToDoug",
          when = {
            {
              all = {
                { eq = 1, varbit = "ITDIGSITEWINCH2" },
              },
            },
          },
        },
        { id = "useRopeOnWinch2", when = {} },
      },
    },
    makeExplosives = {
      rules = {
        {
          id = "useCompound",
          when = {
            {
              all = {
                { has = 707 },
                { box = { 3359, 9800, 3393, 9855, 0 } },
              },
            },
          },
        },
        {
          id = "goUpFromDoug",
          when = {
            { box = { 3340, 9809, 3357, 9826, 0 } },
          },
        },
        {
          id = "goUpRope",
          when = {
            {
              all = {
                { box = { 3359, 9800, 3393, 9855, 0 } },
                { has = 708 },
              },
            },
          },
        },
        {
          id = "pickUpRoot",
          when = {
            { box = { 3359, 9800, 3393, 9855, 0 } },
          },
        },
        {
          id = "goDownToExplode",
          when = {
            { has = 707 },
          },
        },
        {
          id = "addRoot",
          when = {
            {
              all = {
                { has = 708 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "addCharcoal",
          when = {
            {
              all = {
                { has = 708 },
                { UNSUPPORTED = true },
                { has = 704 },
              },
            },
          },
        },
        {
          id = "grindCharcoal",
          when = {
            {
              all = {
                { has = 708 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "mixNitroWithNitrate",
          when = {
            {
              all = {
                { has = 708 },
                { has = 701 },
                { has = 703 },
              },
            },
          },
        },
        {
          id = "usePowderOnExpert",
          when = {
            {
              all = {
                { has = 708 },
                { has = 700 },
                { has = 703 },
              },
            },
          },
        },
        {
          id = "useLiquidOnExpert",
          when = {
            {
              all = {
                { has = 708 },
                { has = 700 },
                { has = 702 },
              },
            },
          },
        },
        {
          id = "useVialOnBarrel",
          when = {
            {
              all = {
                { has = 708 },
                { has = 700 },
                { has = 702 },
              },
            },
          },
        },
        {
          id = "useVialOnBarrel",
          when = {
            {
              all = {
                { has = 708 },
                { has = 700 },
                { eq = 1, varbit = "ITDIGSITEBARREL" },
              },
            },
          },
        },
        {
          id = "useTrowelOnBarrel",
          when = {
            {
              all = {
                { has = 708 },
                { has = 700 },
              },
            },
          },
        },
        {
          id = "searchChest",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 708 },
              },
            },
          },
        },
        {
          id = "unlockChest",
          when = {
            { has = 708 },
          },
        },
        { id = "goDownWinch", when = {} },
      },
    },
  },
  stepDefs = {
    addCharcoal = {
      id = "addCharcoal",
      requires = {
        { id = 704, name = "Ground charcoal" },
        { name = "Mixed chemicals" },
      },
      text = "Add the ground charcoal to the vial.",
    },
    addRoot = {
      id = "addRoot",
      requires = {
        { id = 708, name = "Arcenia root" },
        { name = "Mixed chemicals" },
      },
      text = "Add arcenia root to the vial.",
    },
    digForTalisman = {
      id = "digForTalisman",
      highlights = {
        { coords = { 3374, 3438, 0 }, kind = "object", name = "DIGDUGUPSOIL2" },
        { id = 676, kind = "item" },
      },
      requires = {
        { id = 676, name = "Trowel" },
        { id = 669, name = "Specimen jar" },
        { id = 670, name = "Specimen brush" },
      },
      substeps = {
        { id = "getBrush" },
      },
      text = "Dig in the north east dig spot in the Digsite until you get a talisman.",
    },
    getBrush = {
      id = "getBrush",
      highlights = {
        { coords = { 3372, 3390, 0 }, kind = "npc", name = "DIGWORKMAN1" },
        { kind = "npc", name = "QIP_DIGSITE_DIGWORKMAN_03" },
        { kind = "npc", name = "QIP_DIGSITE_DIGWORKMAN_04" },
      },
      text = "Pickpocket workmen until you get a specimen brush.",
    },
    getJar = {
      id = "getJar",
      highlights = {
        { coords = { 3355, 3332, 0 }, kind = "object", name = "DIGSITE_CUPBOARD_CLOSED" },
        { kind = "object", name = "QIP_DIGSITE_CUPBOARDOPEN" },
      },
      text = "Search the cupboard on the south wall of the west room of the Exam Centre for a specimen jar.",
    },
    goDownForTablet = {
      id = "goDownForTablet",
      highlights = {
        { coords = { 3353, 3417, 0 }, kind = "object", name = "DIGWINCH1" },
      },
      text = "Climb down the rope on the west winch.",
    },
    goDownToDoug = {
      id = "goDownToDoug",
      highlights = {
        { coords = { 3370, 3429, 0 }, kind = "object", name = "DIGWINCH2" },
      },
      text = "Climb down the north east winch.",
    },
    goDownToExplode = {
      id = "goDownToExplode",
      highlights = {
        { coords = { 3353, 3417, 0 }, kind = "object", name = "DIGWINCH1" },
      },
      requires = {
        { id = 707, name = "Chemical compound" },
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        { id = "goDownToExplode2" },
      },
      text = "Climb down the rope on the west winch.",
    },
    goDownToExplode2 = {
      id = "goDownToExplode2",
      highlights = {
        { coords = { 3353, 3417, 0 }, kind = "object", name = "DIGWINCH1" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Climb down the rope on the west winch.",
    },
    goDownWinch = {
      id = "goDownWinch",
      highlights = {
        { coords = { 3353, 3417, 0 }, kind = "object", name = "DIGWINCH1" },
      },
      text = "Climb down the west winch.",
    },
    goUpFromDoug = {
      id = "goUpFromDoug",
      highlights = {
        { coords = { 3352, 9816, 0 }, kind = "object", name = "WINCHLADDER1" },
      },
      text = "Leave Doug's cave.",
    },
    goUpRope = {
      id = "goUpRope",
      highlights = {
        { coords = { 3369, 9826, 0 }, kind = "object", name = "WINCHLADDER2" },
      },
      text = "Climb back to the surface.",
    },
    goUpWithTablet = {
      id = "goUpWithTablet",
      highlights = {
        { coords = { 3369, 9762, 0 }, kind = "object", name = "WINCHLADDER2" },
      },
      requires = {
        { name = "Stone tablet" },
      },
      text = "Use the tablet on the Archaeological expert in the Exam Centre to complete the quest.",
    },
    grindCharcoal = {
      id = "grindCharcoal",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 973, name = "Charcoal" },
      },
      text = "Grind charcoal with a pestle and mortar.",
    },
    mixNitroWithNitrate = {
      id = "mixNitroWithNitrate",
      requires = {
        { id = 703, name = "Nitroglycerin" },
        { id = 701, name = "Ammonium nitrate" },
      },
      text = "Mix the nitroglycerin and ammonium nitrate together.",
    },
    panWater = {
      id = "panWater",
      highlights = {
        { coords = { 3384, 3381, 0 }, kind = "object", name = "PANNING_POINT" },
      },
      requires = {
        { id = 677, name = "Panning tray" },
      },
      substeps = {
        { id = "searchPanningTray" },
      },
      text = "Pan in the river for a special cup.",
    },
    pickUpRoot = {
      id = "pickUpRoot",
      requires = {
        { id = 708, name = "Arcenia root" },
      },
      text = "Pick up some arcenia root.",
    },
    pickpocketWorkmen = {
      id = "pickpocketWorkmen",
      highlights = {
        { coords = { 3372, 3390, 0 }, kind = "npc", name = "DIGWORKMAN1" },
        { kind = "npc", name = "QIP_DIGSITE_DIGWORKMAN_03" },
        { kind = "npc", name = "QIP_DIGSITE_DIGWORKMAN_04" },
      },
      text = "Pickpocket workmen until you get an animal skull and a specimen brush.",
    },
    searchBricks = {
      id = "searchBricks",
      highlights = {
        { coords = { 3378, 9824, 0 }, kind = "object", name = "DIGBLASTBRICK" },
      },
      text = "Search the bricks to the south.",
    },
    searchBush = {
      id = "searchBush",
      highlights = {
        { coords = { 3357, 3372, 0 }, kind = "object", name = "DIGSITEBUSHSAMPLE" },
      },
      text = "Search the bushes north of the Exam Centre for a teddy.",
    },
    searchChest = {
      id = "searchChest",
      highlights = {
        { coords = { 3374, 3378, 0 }, kind = "object", name = "DIGCHESTOPEN" },
      },
      text = "Search the chest.",
    },
    searchPanningTray = {
      id = "searchPanningTray",
      requires = {
        { id = 677, name = "Panning tray" },
      },
      text = "Search the panning tray.",
    },
    syncStep = { id = "syncStep", text = "Open the quest's journal to sync your current quest state." },
    takeTablet = {
      id = "takeTablet",
      highlights = {
        {
          coords = { 3373, 9746, 0 },
          kind = "object",
          name = "QIP_DIGSITE_ZAROS_STONE_TABLET_MULTILOC",
        },
      },
      substeps = {
        { id = "goDownForTablet" },
      },
      text = "Take the stone tablet in the south room.",
    },
    takeTest1 = {
      id = "takeTest1",
      dialog = {
        "Yes, I certainly am.",
        "The study of the earth, its contents and history.",
        "All that have passed the appropriate Earth Sciences exam.",
        "Gloves and boots to be worn at all times; proper tools must be used.",
      },
      highlights = {
        { coords = { 3355, 3345, 0 }, kind = "npc", name = "EXAMINER" },
      },
      text = "Talk to an Examiner in the Exam Centre to take the first test.",
    },
    takeTest2 = {
      id = "takeTest2",
      dialog = {
        "I am ready for the next exam.",
        "Samples taken in rough form; kept only in sealed containers.",
        "Finds must be carefully handled, and gloves worn.",
        "Always handle with care; strike cleanly on its cleaving point.",
      },
      highlights = {
        { coords = { 3355, 3345, 0 }, kind = "npc", name = "EXAMINER" },
      },
      text = "Talk to an Examiner in the Exam Centre to take the second test.",
    },
    takeTest3 = {
      id = "takeTest3",
      dialog = {
        "I am ready for the last exam...",
        "Samples cleaned, and carried only in specimen jars.",
        "Brush carefully and slowly using short strokes.",
        "Handle bones very carefully and keep them away from other samples.",
      },
      highlights = {
        { coords = { 3355, 3345, 0 }, kind = "npc", name = "EXAMINER" },
      },
      text = "Talk to an Examiner in the Exam Centre to take the third test.",
    },
    takeTray = {
      id = "takeTray",
      highlights = {
        { coords = { 3369, 3378, 0 }, kind = "tile" },
      },
      requires = {
        { id = 677, name = "Panning tray" },
      },
      text = "Pick up the tray in the south east of the dig site.",
    },
    talkToDoug = {
      id = "talkToDoug",
      dialog = { "How could I move a large pile of rocks?" },
      highlights = {
        { coords = { 3351, 9819, 0 }, kind = "npc", name = "DIGWORKMAN2" },
      },
      text = "Talk to Doug Deeping.",
    },
    talkToExaminer2 = {
      id = "talkToExaminer2",
      highlights = {
        { coords = { 3355, 3345, 0 }, kind = "npc", name = "EXAMINER" },
      },
      requires = {
        { id = 683, name = "Sealed letter" },
      },
      text = "Return to an Examiner in the Exam Centre south east of Varrock.",
    },
    talkToExpert = {
      id = "talkToExpert",
      highlights = {
        { coords = { 3357, 3334, 0 }, kind = "npc", name = "ARCHAEOLOGICAL_EXPERT" },
      },
      requires = {
        { id = 681, name = "Ancient talisman" },
      },
      text = "Talk to the Archaeological expert in the Exam Centre.",
    },
    talkToFemaleStudent = {
      id = "talkToFemaleStudent",
      highlights = {
        { coords = { 3345, 3425, 0 }, kind = "npc", name = "STUDENT2" },
      },
      requires = {
        { id = 15663, name = "Teddy" },
      },
      substeps = {
        { id = "talkToFemaleStudent2" },
      },
      text = "Talk to the female student in the north west of the Digsite twice.",
    },
    talkToFemaleStudent2 = {
      id = "talkToFemaleStudent2",
      highlights = {
        { coords = { 3345, 3425, 0 }, kind = "npc", name = "STUDENT2" },
      },
      text = "Talk to the female student in the north west of the Digsite.",
    },
    talkToFemaleStudent3 = {
      id = "talkToFemaleStudent3",
      highlights = {
        { coords = { 3345, 3425, 0 }, kind = "npc", name = "STUDENT2" },
      },
      text = "Talk to the female student in the north west of the Digsite.",
    },
    talkToFemaleStudent4 = {
      id = "talkToFemaleStudent4",
      highlights = {
        { coords = { 3345, 3425, 0 }, kind = "npc", name = "STUDENT2" },
      },
      requires = {
        { id = 1609, name = "Opal" },
      },
      text = "Talk to the female student in the north west of the Digsite.",
    },
    talkToFemaleStudent5 = {
      id = "talkToFemaleStudent5",
      highlights = {
        { coords = { 3345, 3425, 0 }, kind = "npc", name = "STUDENT2" },
      },
      requires = {
        { id = 1609, name = "Opal" },
      },
      text = "Talk to the female student again.",
    },
    talkToGreenStudent = {
      id = "talkToGreenStudent",
      highlights = {
        { coords = { 3362, 3398, 0 }, kind = "npc", name = "STUDENT1" },
      },
      requires = {
        { id = 117230, name = "Animal skull" },
      },
      substeps = {
        { id = "talkToGreenStudent2" },
      },
      text = "Talk to the student in a green shirt in the south of the Digsite twice.",
    },
    talkToGreenStudent2 = {
      id = "talkToGreenStudent2",
      highlights = {
        { coords = { 3362, 3398, 0 }, kind = "npc", name = "STUDENT1" },
      },
      text = "Talk to the student in a green shirt in the south of the Digsite.",
    },
    talkToGreenStudent3 = {
      id = "talkToGreenStudent3",
      highlights = {
        { coords = { 3362, 3398, 0 }, kind = "npc", name = "STUDENT1" },
      },
      text = "Talk to the student in a green shirt in the south of the Digsite.",
    },
    talkToGreenStudent4 = {
      id = "talkToGreenStudent4",
      highlights = {
        { coords = { 3362, 3398, 0 }, kind = "npc", name = "STUDENT1" },
      },
      text = "Talk to the student in a green shirt in the south of the Digsite.",
    },
    talkToGuide = {
      id = "talkToGuide",
      highlights = {
        { coords = { 3375, 3371, 0 }, kind = "npc", name = "PANNING_GUIDE" },
      },
      requires = {
        { id = 1978, name = "Cup of tea" },
      },
      text = "Talk to the Panning Guide nearby.",
    },
    talkToHaig = {
      id = "talkToHaig",
      highlights = {
        { coords = { 3257, 3448, 0 }, kind = "npc", name = "CURATOR" },
      },
      requires = {
        { id = 682, name = "Unstamped letter" },
      },
      text = "Talk to Curator Haig in the Varrock Museum.",
    },
    talkToOrangeStudent = {
      id = "talkToOrangeStudent",
      highlights = {
        { coords = { 3369, 3419, 0 }, kind = "npc", name = "STUDENT3" },
      },
      requires = {
        { id = 672, name = "Special cup" },
      },
      substeps = {
        { id = "talkToOrangeStudent2" },
      },
      text = "Talk to the student in an orange shirt in the north east of the Digsite twice.",
    },
    talkToOrangeStudent2 = {
      id = "talkToOrangeStudent2",
      highlights = {
        { coords = { 3369, 3419, 0 }, kind = "npc", name = "STUDENT3" },
      },
      text = "Talk to the student in an orange shirt in the north east of the Digsite.",
    },
    talkToOrangeStudent3 = {
      id = "talkToOrangeStudent3",
      highlights = {
        { coords = { 3369, 3419, 0 }, kind = "npc", name = "STUDENT3" },
      },
      text = "Talk to the student in an orange shirt in the north east of the Digsite.",
    },
    talkToOrangeStudent4 = {
      id = "talkToOrangeStudent4",
      highlights = {
        { coords = { 3369, 3419, 0 }, kind = "npc", name = "STUDENT3" },
      },
      text = "Talk to the student in an orange shirt in the north east of the Digsite.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Can I take an exam?", "Yes." },
      highlights = {
        { coords = { 3355, 3345, 0 }, kind = "npc", name = "EXAMINER" },
        { kind = "npc", name = "QIP_DIGSITE_EXAMINER_02" },
        { kind = "npc", name = "QIP_DIGSITE_EXAMINER_03" },
      },
      text = "Talk to an Examiner in the Exam Centre south east of Varrock.",
    },
    unlockChest = {
      id = "unlockChest",
      highlights = {
        { coords = { 3374, 3378, 0 }, kind = "object", name = "DIGCHESTCLOSED" },
      },
      requires = {
        { name = "Chest key" },
      },
      text = "Use the key on the chest in the tent in the south of the Digsite.",
    },
    useCompound = {
      id = "useCompound",
      highlights = {
        { coords = { 3378, 9824, 0 }, kind = "object", name = "DIGBLASTBRICK" },
        { id = 707, kind = "item" },
      },
      requires = {
        { id = 707, name = "Chemical compound" },
      },
      text = "Use the compound on the bricks to the south.",
    },
    useInvitationOnWorkman = {
      id = "useInvitationOnWorkman",
      dialog = { "I lost the letter you gave me." },
      highlights = {
        { coords = { 3360, 3415, 0 }, kind = "npc", name = "DIGWORKMAN1" },
        { kind = "npc", name = "QIP_DIGSITE_DIGWORKMAN_03" },
        { kind = "npc", name = "QIP_DIGSITE_DIGWORKMAN_04" },
        { id = 696, kind = "item" },
      },
      requires = {
        { id = 696, name = "Invitation letter" },
      },
      text = "Use the invitation on any workman.",
    },
    useLiquidOnExpert = {
      id = "useLiquidOnExpert",
      highlights = {
        { coords = { 3357, 3334, 0 }, kind = "npc", name = "ARCHAEOLOGICAL_EXPERT" },
        { id = 702, kind = "item" },
      },
      requires = {
        { id = 702, name = "Unidentified liquid" },
      },
      text = "(DO NOT LEFT CLICK) Right-click use the liquid on the Archaeological expert in the Exam Centre.",
    },
    usePowderOnExpert = {
      id = "usePowderOnExpert",
      highlights = {
        { coords = { 3357, 3334, 0 }, kind = "npc", name = "ARCHAEOLOGICAL_EXPERT" },
        { id = 700, kind = "item" },
      },
      requires = {
        { id = 700, name = "Chemical powder" },
      },
      text = "Use the powder on the Archaeological expert in the Exam Centre.",
    },
    useRopeOnWinch = {
      id = "useRopeOnWinch",
      highlights = {
        { coords = { 3353, 3417, 0 }, kind = "object", name = "DIGWINCH1" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the west winch.",
    },
    useRopeOnWinch2 = {
      id = "useRopeOnWinch2",
      highlights = {
        { coords = { 3370, 3429, 0 }, kind = "object", name = "DIGWINCH2" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use a rope on the north east winch.",
    },
    useTabletOnExpert = {
      id = "useTabletOnExpert",
      highlights = {
        { coords = { 3357, 3334, 0 }, kind = "npc", name = "ARCHAEOLOGICAL_EXPERT" },
      },
      requires = {
        { name = "Stone tablet" },
      },
      substeps = {
        { id = "goUpWithTablet" },
      },
      text = "Use the tablet on the Archaeological expert in the Exam Centre to complete the quest.",
    },
    useTinderbox = {
      id = "useTinderbox",
      highlights = {
        { coords = { 3378, 9824, 0 }, kind = "object", name = "DIGBLASTBRICK" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        { id = "waitForBricksToBlowUp" },
      },
      text = "Use a tinderbox on the bricks to the south.",
    },
    useTrowelOnBarrel = {
      id = "useTrowelOnBarrel",
      highlights = {
        { coords = { 3364, 3378, 0 }, kind = "object", name = "DIGBARRELCLOSED" },
        { id = 676, kind = "item" },
      },
      requires = {
        { id = 676, name = "Trowel" },
      },
      text = "Use a trowel on the barrel west of the chest's tent.",
    },
    useVialOnBarrel = {
      id = "useVialOnBarrel",
      highlights = {
        { coords = { 3364, 3378, 0 }, kind = "object", name = "DIGBARRELCLOSED" },
        { id = 229, kind = "item" },
      },
      requires = {
        { id = 229, name = "Vial" },
      },
      text = "Use a vial on the barrel west of the chest's tent.",
    },
    waitForBricksToBlowUp = {
      id = "waitForBricksToBlowUp",
      highlights = {
        { coords = { 3378, 9824, 0 }, kind = "tile" },
      },
      text = "Use a tinderbox on the bricks to the south.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "topStep",
          when = {
            {
              ["not"] = { lte = 1, varbit = "ITEXAMLEVEL" },
            },
          },
        },
        {
          id = "talkToExaminer2",
          when = {
            { eq = 1, varbit = "ITCURATORLETTER" },
          },
        },
        { id = "talkToHaig", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "takeTest1",
          when = {
            {
              ["not"] = { lte = 2, varbit = "ITEXAMLEVEL" },
            },
          },
        },
        {
          id = "takeTest1",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The proper health and safety points are" },
                    { widget = { "she gave me an answer" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The people eligible to use the digsite are:" },
                    { widget = { "he gave me an answer to one of the questions" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The study of Earth Sciences is:" },
                    { widget = { "he gave me an answer to one of the questions" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToGreenStudent2",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The proper health and safety points are" },
                    { widget = { "she gave me an answer" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The people eligible to use the digsite are:" },
                    { widget = { "he gave me an answer to one of the questions" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Oh wow! You've found it!" },
                    { widget = { "he has lost his animal skull" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToGreenStudent",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The proper health and safety points are" },
                    { widget = { "she gave me an answer" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The people eligible to use the digsite are:" },
                    { widget = { "he gave me an answer to one of the questions" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 117230 },
                    {
                      any = {
                        { dialog = "Oh wow! You've found it!" },
                        { widget = { "he has lost his animal skull" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 670 },
              },
            },
          },
        },
        {
          id = "talkToOrangeStudent2",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The proper health and safety points are" },
                    { widget = { "she gave me an answer" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Look what I found!" },
                    { widget = { "he has lost his special cup" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 117230 },
                    {
                      any = {
                        { dialog = "Oh wow! You've found it!" },
                        { widget = { "he has lost his animal skull" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 670 },
              },
            },
          },
        },
        {
          id = "talkToOrangeStudent",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "The proper health and safety points are" },
                    { widget = { "she gave me an answer" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 672 },
                    {
                      any = {
                        { dialog = "Look what I found!" },
                        { widget = { "he has lost his special cup" } },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { has = 117230 },
                    {
                      any = {
                        { dialog = "Oh wow! You've found it!" },
                        { widget = { "he has lost his animal skull" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 670 },
              },
            },
          },
        },
        {
          id = "talkToFemaleStudent2",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "Hey! My lucky mascot!" },
                    { widget = { "i should talk to her to see if she can help" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 672 },
                    {
                      any = {
                        { dialog = "Look what I found!" },
                        { widget = { "he has lost his special cup" } },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { has = 117230 },
                    {
                      any = {
                        { dialog = "Oh wow! You've found it!" },
                        { widget = { "he has lost his animal skull" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 670 },
              },
            },
          },
        },
        {
          id = "talkToFemaleStudent",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 15663 },
                    {
                      any = {
                        { dialog = "Hey! My lucky mascot!" },
                        { widget = { "i should talk to her to see if she can help" } },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { has = 672 },
                    {
                      any = {
                        { dialog = "Look what I found!" },
                        { widget = { "he has lost his special cup" } },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { has = 117230 },
                    {
                      any = {
                        { dialog = "Oh wow! You've found it!" },
                        { widget = { "he has lost his animal skull" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 670 },
              },
            },
          },
        },
        {
          id = "pickpocketWorkmen",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 1, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 15663 },
                    {
                      any = {
                        { dialog = "Hey! My lucky mascot!" },
                        { widget = { "i should talk to her to see if she can help" } },
                      },
                      once = true,
                    },
                  },
                },
                {
                  any = {
                    { has = 672 },
                    {
                      any = {
                        { dialog = "Look what I found!" },
                        { widget = { "he has lost his special cup" } },
                      },
                      once = true,
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchPanningTray",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 1, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 15663 },
                    {
                      any = {
                        { dialog = "Hey! My lucky mascot!" },
                        { widget = { "i should talk to her to see if she can help" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 677 },
                { eq = 1, varbit = "ITDIGSITETEA" },
              },
            },
          },
        },
        {
          id = "panWater",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 1, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 15663 },
                    {
                      any = {
                        { dialog = "Hey! My lucky mascot!" },
                        { widget = { "i should talk to her to see if she can help" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 677 },
                { eq = 1, varbit = "ITDIGSITETEA" },
              },
            },
          },
        },
        {
          id = "talkToGuide",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 1, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 15663 },
                    {
                      any = {
                        { dialog = "Hey! My lucky mascot!" },
                        { widget = { "i should talk to her to see if she can help" } },
                      },
                      once = true,
                    },
                  },
                },
                { has = 677 },
              },
            },
          },
        },
        {
          id = "takeTray",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 1, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 15663 },
                    {
                      any = {
                        { dialog = "Hey! My lucky mascot!" },
                        { widget = { "i should talk to her to see if she can help" } },
                      },
                      once = true,
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "searchBush",
          when = {
            {
              any = {
                { lte = 1, varbit = "ITEXAMLEVEL" },
                { widget = { "the dig site" } },
              },
              once = true,
            },
          },
        },
        {
          id = "takeTest2",
          when = {
            {
              ["not"] = { lte = 3, varbit = "ITEXAMLEVEL" },
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "takeTest2",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 2, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                    { dialog = "You got all the questions correct. Well done!" },
                    { dialog = "Hey! Excellent!" },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Finds handling: Finds must" },
                    { widget = { "i need to speak to the student in the purple skirt about" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Correct sample transportation: " },
                    { widget = { "i need to speak to the student in the orange top about the" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Correct rock pick usage: Always handle" },
                    { widget = { "i need to speak to the student in the green top about the" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToGreenStudent3",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 2, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                    { dialog = "You got all the questions correct. Well done!" },
                    { dialog = "Hey! Excellent!" },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Finds handling: Finds must" },
                    { widget = { "i need to speak to the student in the purple skirt about" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Correct sample transportation: " },
                    { widget = { "i need to speak to the student in the orange top about the" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToOrangeStudent3",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 2, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                    { dialog = "You got all the questions correct. Well done!" },
                    { dialog = "Hey! Excellent!" },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Finds handling: Finds must" },
                    { widget = { "i need to speak to the student in the purple skirt about" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToFemaleStudent3",
          when = {
            {
              any = {
                { lte = 2, varbit = "ITEXAMLEVEL" },
                { widget = { "the dig site" } },
                { dialog = "You got all the questions correct. Well done!" },
                { dialog = "Hey! Excellent!" },
              },
              once = true,
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "takeTest3",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "Sample preparation: Samples cleaned" },
                    { widget = { "i need to bring her an opal" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The proper technique for handling bones is: Handle" },
                    { widget = { "i need to speak to the student in the orange top about the" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Specimen brush use: Brush carefully" },
                    { widget = { "i need to speak to the student in the green top about the" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToGreenStudent4",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 3, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                    { dialog = "You got all the questions correct, well done!" },
                    { dialog = "Great, I'm getting good at this." },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Sample preparation: Samples cleaned" },
                    { widget = { "i need to bring her an opal" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "The proper technique for handling bones is: Handle" },
                    { widget = { "i need to speak to the student in the orange top about the" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToOrangeStudent4",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 3, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                    { dialog = "You got all the questions correct, well done!" },
                    { dialog = "Great, I'm getting good at this." },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "Sample preparation: Samples cleaned" },
                    { widget = { "i need to bring her an opal" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToFemaleStudent5",
          when = {
            {
              all = {
                {
                  any = {
                    { lte = 3, varbit = "ITEXAMLEVEL" },
                    { widget = { "the dig site" } },
                    { dialog = "You got all the questions correct, well done!" },
                    { dialog = "Great, I'm getting good at this." },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "OK, I'll see what I can turn up for you." },
                    { dialog = "Well, I have seen people get them from panning" },
                    { widget = { "i need to bring her an opal" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToFemaleStudent4",
          when = {
            {
              any = {
                { lte = 3, varbit = "ITEXAMLEVEL" },
                { widget = { "the dig site" } },
                { dialog = "You got all the questions correct, well done!" },
                { dialog = "Great, I'm getting good at this." },
              },
              once = true,
            },
          },
        },
        { id = "syncStep", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "useInvitationOnWorkman",
          when = {
            {
              all = {
                { eq = 1, varbit = "ITEXPERTLETTER" },
              },
            },
          },
        },
        {
          id = "talkToExpert",
          when = {
            {
              all = {
                { has = 681 },
              },
            },
          },
        },
        {
          id = "digForTalisman",
          when = {
            {
              all = {
                { has = 669 },
                { has = 670 },
              },
            },
          },
        },
        {
          id = "getBrush",
          when = {
            {
              all = {
                { has = 669 },
              },
            },
          },
        },
        { id = "getJar", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          ["goto"] = "makeExplosives",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { has = 700 },
                { has = 701 },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 707 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          ["goto"] = "learnHowToMakeExplosives",
          when = {
            { eq = 1, varbit = "ITDIGSITEHINT" },
          },
        },
        {
          id = "searchBricks",
          when = {
            {
              all = {
                { box = { 3359, 9800, 3393, 9855, 0 } },
                { has = 708 },
              },
            },
          },
        },
        {
          id = "pickUpRoot",
          when = {
            { box = { 3359, 9800, 3393, 9855, 0 } },
          },
        },
        {
          id = "goDownWinch",
          when = {
            { eq = 1, varbit = "ITDIGSITEWINCH1" },
          },
        },
        { id = "useRopeOnWinch", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "useTinderbox",
          when = {
            { box = { 3359, 9800, 3393, 9855, 0 } },
          },
        },
        { id = "goDownToExplode2", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "goUpWithTablet",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3360, 9734, 3392, 9790, 0 } },
              },
            },
          },
        },
        {
          id = "useTabletOnExpert",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "takeTablet",
          when = {
            { box = { 3360, 9734, 3392, 9790, 0 } },
          },
        },
        {
          id = "waitForBricksToBlowUp",
          when = {
            { box = { 3359, 9800, 3393, 9855, 0 } },
          },
        },
        { id = "goDownForTablet", when = {} },
      },
      trackerValue = 8,
    },
  },
  spec = "1.0",
}
