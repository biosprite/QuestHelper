return {
  id = "defender_of_varrock",
  title = "Defender Of Varrock",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DOV_MAIN" },
  requirements = {
    other = {
      { text = "(QuestRequirement — unsupported)" },
    },
    quests = {
      { title = "Temple Of Ikov" },
      { title = "Below Ice Mountain" },
      { title = "Family Crest" },
      { title = "Garden Of Tranquillity" },
      { title = "What Lies Below" },
      { title = "Romeo Juliet" },
      { title = "Demon Slayer" },
    },
    skills = {
      { level = 55, skill = "Smithing" },
      { level = 52, skill = "Hunter" },
    },
  },
  itemsRequired = {
    { id = -1, name = "Combat gear and food", quantity = -1 },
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
  recommended = {
    items = {
      { id = 19480, name = "Teleport to the Lumberyard" },
      { id = 14753, name = "Varrock teleport", quantity = 2 },
      { name = "Mind Altar or Lassar teleport tablet or spell" },
    },
  },
  enemies = {
    { name = "At least six armoured zombies (level 85)" },
    { name = "Multiple Chaos Golems (level 70)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "15000 Smithing XP",
      "15000 Hunter XP",
      "Access to Zemouregal's Base",
      "5000 exp lamp and 5 kudos from Historian Minas",
    },
  },
  sections = {
    {
      requirements = {
        { id = -1, name = "Combat gear and food", quantity = -1 },
        { id = 19480, name = "Teleport to the Lumberyard" },
        { id = 14753, name = "Varrock teleport" },
      },
      steps = {
        "talkToElias",
        "inspectPlant",
        "inspectRock",
        "inspectPlant2",
        "inspectBush1",
        "inspectBush2",
        "inspectBush3",
        "inspectTrapdoor",
        "listenToElias",
        "lookOverBalcony",
        "pickupBottles",
        "killZombies",
        "collectRedMist",
        "openDoorToArrav",
        "goThroughSecondGate",
        "lookOverSecondBalcony",
      },
      name = "Intrigue",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear and food", quantity = -1 },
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
        { name = "Mind Altar or Lassar teleport tablet or spell" },
      },
      steps = {
        "talkToEliasInPalace",
        "talkToRovin",
        "enterCamdozaal",
        "talkToRamarno",
        "mineBarronite",
        "killChaosGolems",
        "useCoreOnDeposit",
        "useBarroniteOnForge",
      },
      name = "Crisis",
    },
    {
      requirements = {
        { id = 14753, name = "Varrock teleport" },
      },
      steps = {
        "talkToRovinAfterForge",
        "talkToReldo",
        "searchScrolls",
        "readList",
        "readCensus",
        "talkToRoald",
        "talkToAeonisig",
        "talkToPrysin",
        "talkToRomeo",
        "talkToHorvik",
        "talkToHalen",
        "talkToDimintheis",
        "finishQuest",
      },
      name = "Invasion",
    },
  },
  shared = {
    searchWithElias = {
      rules = {
        {
          id = "inspectPlant",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_HUNTING_TRAIL_1" },
            },
          },
        },
        {
          id = "inspectRock",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_HUNTING_TRAIL_2" },
            },
          },
        },
        {
          id = "inspectPlant2",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_HUNTING_TRAIL_3" },
            },
          },
        },
        {
          id = "inspectBush1",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_HUNTING_TRAIL_4" },
            },
          },
        },
        {
          id = "inspectBush2",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_HUNTING_TRAIL_5" },
            },
          },
        },
        {
          id = "inspectBush3",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_HUNTING_TRAIL_6" },
            },
          },
        },
        {
          id = "inspectTrapdoor",
          when = {
            {
              ["not"] = { eq = 1, varbit = "SETTINGS_DISABLE_TOOLTIP_IN_INTERFACE" },
            },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
    },
  },
  stepDefs = {
    collectRedMist = {
      id = "collectRedMist",
      highlights = {
        { kind = "object", name = "DOV_RED_MIST" },
      },
      text = "Collect the red mist in a bottle.",
    },
    collectRedMistAgain = {
      id = "collectRedMistAgain",
      highlights = {
        { kind = "object", name = "DOV_RED_MIST" },
      },
      text = "Collect the red mist in a bottle.",
    },
    enterCamdozaal = {
      id = "enterCamdozaal",
      highlights = {
        { coords = { 3000, 3494, 0 }, kind = "object", name = "BIM_ENTRANCE" },
      },
      requires = {
        { name = "Any pickaxe" },
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      text = "Enter Camdozaal, west of Ice Mountain.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 3205, 3498, 2 }, kind = "npc", name = "CAPTAIN_ROVIN" },
      },
      substeps = {
        { id = "goToF1ToFinish" },
        { id = "goToF2ToFinish" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle to finish the quest.",
    },
    goThroughSecondGate = {
      id = "goThroughSecondGate",
      highlights = {
        { coords = { 3540, 4597, 0 }, kind = "object", name = "DOV_BASE_GATE_CLOSED_2" },
      },
      requires = {
        { id = 13761, name = "Bottle of mist", quantity = 3 },
      },
      substeps = {
        { id = "pickupBottlesAgain" },
        { id = "killZombiesAgain" },
        { id = "collectRedMistAgain" },
      },
      text = "Kill zombies to fill 3 bottles with mist again, and continue deeper into the dungeon.",
    },
    goToF0ForReldo = {
      id = "goToF0ForReldo",
      dialog = { "Climb down" },
      highlights = {
        { coords = { 3906, 4969, 1 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_MIDDLE_TALLER" },
      },
      text = "Go to the bottom floor and talk to Reldo in the castle library.",
    },
    goToF1ForReldo = {
      id = "goToF1ForReldo",
      highlights = {
        { coords = { 3906, 4969, 2 }, kind = "object", name = "VARROCK_SPIRALSTAIRSTOP" },
      },
      text = "Go to the bottom floor and talk to Reldo in the castle library.",
    },
    goToF1ForRovin = {
      id = "goToF1ForRovin",
      highlights = {
        { coords = { 3906, 4969, 0 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    goToF1ForRovinNonInstance = {
      id = "goToF1ForRovinNonInstance",
      highlights = {
        { coords = { 3203, 3498, 0 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    goToF1ToFinish = {
      id = "goToF1ToFinish",
      highlights = {
        { coords = { 3203, 3498, 0 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle to finish the quest.",
    },
    goToF2ForRovin = {
      id = "goToF2ForRovin",
      dialog = { "Climb up" },
      highlights = {
        { coords = { 3906, 4969, 1 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_MIDDLE_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    goToF2ToFinish = {
      id = "goToF2ToFinish",
      highlights = {
        { coords = { 3203, 3498, 1 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_MIDDLE_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle to finish the quest.",
    },
    goUpToRovin = {
      id = "goUpToRovin",
      highlights = {
        { coords = { 3203, 3498, 0 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    goUpToRovin2 = {
      id = "goUpToRovin2",
      dialog = { "Climb up" },
      highlights = {
        { coords = { 3203, 3498, 1 }, kind = "object", name = "VARROCK_SPIRALSTAIRS_MIDDLE_TALLER" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    inspectBush1 = {
      id = "inspectBush1",
      highlights = {
        { coords = { 3293, 3463, 0 }, kind = "object", name = "DOV_HUNTING_PLANT2" },
      },
      text = "Continue south-east of the Saradomin statue, and inspect the bush there.",
    },
    inspectBush2 = {
      id = "inspectBush2",
      highlights = {
        { coords = { 3325, 3470, 0 }, kind = "object", name = "DOV_HUNTING_BUSH1" },
      },
      text = "Search the bush next to the gate to the east, by the gate to Silvarea.",
    },
    inspectBush3 = {
      id = "inspectBush3",
      highlights = {
        { coords = { 3349, 3495, 0 }, kind = "object", name = "DOV_HUNTING_BUSH2" },
      },
      text = "Inspect the small bush further to the east.",
    },
    inspectPlant = {
      id = "inspectPlant",
      highlights = {
        { coords = { 3280, 3516, 0 }, kind = "object", name = "DOV_HUNTING_PLANT_INITIAL" },
      },
      text = "Inspect the tree stump just south of the west graveyard entrance to uncover footprints.",
    },
    inspectPlant2 = {
      id = "inspectPlant2",
      highlights = {
        { coords = { 3269, 3480, 0 }, kind = "object", name = "DOV_HUNTING_PLANT1" },
      },
      text = "Follow the path to the south and inspect the plant south west of the Jolly Boar Inn.",
    },
    inspectRock = {
      id = "inspectRock",
      highlights = {
        { coords = { 3260, 3514, 0 }, kind = "object", name = "DOV_HUNTING_BOULDER1" },
      },
      text = "Inspect the small rocks to the west.",
    },
    inspectTrapdoor = {
      id = "inspectTrapdoor",
      dialog = { "Let's do it." },
      highlights = {
        { coords = { 3343, 3515, 0 }, kind = "object", name = "DOV_BASE_ENTRY" },
      },
      requires = {
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      text = "Unlock the trapdoor south near the Chaos Temple with the grubby key and climb down.",
    },
    killChaosGolems = {
      id = "killChaosGolems",
      highlights = {
        { coords = { 3022, 5782, 0 }, kind = "tile" },
      },
      requires = {
        { id = 48544, name = "Chaos core" },
      },
      text = "Kill chaos golems in the eastern cavern for a chaos core.",
    },
    killZombies = {
      id = "killZombies",
      substeps = {
        { id = "collectRedMist" },
      },
      text = "Kill armoured zombies and fill the 3 bottles with the clouds they leave behind.",
    },
    killZombiesAgain = {
      id = "killZombiesAgain",
      text = "Kill armoured zombies and fill 3 the bottles with the clouds they leave behind.",
    },
    listenToElias = {
      id = "listenToElias",
      highlights = {
        { coords = { 3560, 4551, 0 }, kind = "tile" },
      },
      text = "Talk to Elias in the dungeon.",
    },
    lookOverBalcony = {
      id = "lookOverBalcony",
      highlights = {
        { coords = { 3564, 4569, 0 }, kind = "object", name = "DOV_BASE_BALCONY_1" },
      },
      text = "Look over the balcony to the north.",
    },
    lookOverSecondBalcony = {
      id = "lookOverSecondBalcony",
      highlights = {
        { coords = { 3562, 4591, 0 }, kind = "object", name = "DOV_BASE_BALCONY_2" },
      },
      text = "Look over the balcony facing over the zombie army.",
    },
    mineBarronite = {
      id = "mineBarronite",
      highlights = {
        { coords = { 2941, 5810, 0 }, kind = "object", name = "CAMDOZAALROCK1" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine blurite ore in the snowy dungeon nearby.",
    },
    openDoorToArrav = {
      id = "openDoorToArrav",
      highlights = {
        { coords = { 3536, 4571, 0 }, kind = "object", name = "DOV_BASE_GATE_CLOSED_1" },
      },
      text = "Go through the gate, and finish the cutscene with Arrav. If you skip it, try re-entering the gate.",
    },
    pickupBottles = {
      id = "pickupBottles",
      highlights = {
        { coords = { 3537, 4572, 0 }, kind = "tile" },
      },
      requires = {
        { id = 13760, name = "Bottle", quantity = 3 },
      },
      text = "Pick up 3 bottles nearby.",
    },
    pickupBottlesAgain = {
      id = "pickupBottlesAgain",
      highlights = {
        { coords = { 3537, 4572, 0 }, kind = "tile" },
      },
      requires = {
        { id = 13760, name = "Bottle", quantity = 3 },
      },
      text = "Pick up 3 bottles nearby.",
    },
    readCensus = {
      id = "readCensus",
      highlights = {
        { coords = { 3918, 4969, 0 }, kind = "object", name = "DOV_VARROCK_LEDGER" },
      },
      text = "Read the Varrock Census.",
    },
    readList = {
      id = "readList",
      requires = {
        { id = 13762, name = "List of elders" },
      },
      text = "Read the list of elders.",
    },
    searchScrolls = {
      id = "searchScrolls",
      highlights = {
        { coords = { 3920, 4968, 0 }, kind = "object", name = "DOV_VARROCK_FALLEN_SCROLLS" },
      },
      text = "Search the scrolls in the north-east of the library.",
    },
    talkToAeonisig = {
      id = "talkToAeonisig",
      highlights = {
        { coords = { 3926, 4945, 0 }, kind = "tile" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      substeps = {
        { id = "talkToAeonisigOutsideInstance" },
      },
      text = "Talk to Aeonisig Raispher next to King Roald.",
    },
    talkToAeonisigOutsideInstance = {
      id = "talkToAeonisigOutsideInstance",
      highlights = {
        { coords = { 3221, 3473, 0 }, kind = "npc", name = "MYQ3_AEONISIG_ROALDS_ADVISOR" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      text = "Talk to Aeonisig Raispher next to King Roald.",
    },
    talkToDimintheis = {
      id = "talkToDimintheis",
      dialog = { "Other", "I need your help with the zombie invasion." },
      highlights = {
        { coords = { 3280, 3404, 0 }, kind = "npc", name = "DIMINTHEIS" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      substeps = {
        { id = "talkToDimintheisFromInstance" },
      },
      text = "Talk to Dimintheis in the south-east of Varrock.",
    },
    talkToDimintheisFromInstance = {
      id = "talkToDimintheisFromInstance",
      highlights = {
        { coords = { 3952, 4897, 0 }, kind = "npc", name = "DIMINTHEIS" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      text = "Talk to Dimintheis in the south-east of Varrock.",
    },
    talkToElias = {
      id = "talkToElias",
      dialog = { "Yes.", "Ready when you are." },
      highlights = {
        { coords = { 3283, 3501, 0 }, kind = "tile" },
      },
      requires = {
        { id = -1, name = "Combat gear and food", quantity = -1 },
      },
      text = "Talk to Captain Rovin in the north-west tower of Varrock Palace to start the quest.",
    },
    talkToEliasInPalace = {
      id = "talkToEliasInPalace",
      highlights = {
        { coords = { 3208, 3475, 0 }, kind = "tile" },
      },
      text = "Report back to Elias White in the Varrock Palace.",
    },
    talkToHalen = {
      id = "talkToHalen",
      dialog = { "I need your help with the zombie invasion." },
      highlights = {
        { coords = { 3257, 3448, 0 }, kind = "npc", name = "CURATOR" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      substeps = {
        { id = "talkToHalenFromInstance" },
      },
      text = "Talk to Curator Haig in the Varrock Museum.",
    },
    talkToHalenFromInstance = {
      id = "talkToHalenFromInstance",
      highlights = {
        { coords = { 3964, 4920, 0 }, kind = "npc", name = "CURATOR" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      text = "Talk to Curator Haig in the Varrock Museum.",
    },
    talkToHorvik = {
      id = "talkToHorvik",
      dialog = { "I need your help with a shield." },
      highlights = {
        { coords = { 3229, 3436, 0 }, kind = "npc", name = "HORVIK_THE_ARMOURER" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      substeps = {
        { id = "talkToHorvikFromInstance" },
      },
      text = "Talk to Horvik north-east of Varrock Square.",
    },
    talkToHorvikFromInstance = {
      id = "talkToHorvikFromInstance",
      highlights = {
        { coords = { 3933, 4908, 0 }, kind = "npc", name = "HORVIK_THE_ARMOURER" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      text = "Talk to Horvik north-east of Varrock Square.",
    },
    talkToPrysin = {
      id = "talkToPrysin",
      highlights = {
        { coords = { 3908, 4944, 0 }, kind = "tile" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      substeps = {
        { id = "talkToPrysinOutsideInstance" },
      },
      text = "Talk to Sir Prysin in the south west corner of Varrock Castle.",
    },
    talkToPrysinOutsideInstance = {
      id = "talkToPrysinOutsideInstance",
      highlights = {
        { coords = { 3203, 3472, 0 }, kind = "npc", name = "SIR_PRYSIN" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      text = "Talk to Sir Prysin in the south west corner of Varrock Castle.",
    },
    talkToRamarno = {
      id = "talkToRamarno",
      dialog = { "I need your help with a shield." },
      highlights = {
        { coords = { 2959, 5809, 0 }, kind = "tile" },
      },
      text = "Talk to Ramarno to the north by the sacred forge.",
    },
    talkToReldo = {
      id = "talkToReldo",
      highlights = {
        { coords = { 3914, 4966, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "goToF1ForReldo" },
        { id = "goToF0ForReldo" },
      },
      text = "Talk to Reldo in the Varrock Castle library.",
    },
    talkToRoald = {
      id = "talkToRoald",
      highlights = {
        { coords = { 3926, 4945, 0 }, kind = "tile" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      substeps = {
        { id = "talkToRoaldOutsideInstance" },
      },
      text = "Talk to King Roald.",
    },
    talkToRoaldOutsideInstance = {
      id = "talkToRoaldOutsideInstance",
      highlights = {
        { coords = { 3221, 3473, 0 }, kind = "npc", name = "KING_ROALD_CUTSCENE" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      text = "Talk to King Roald.",
    },
    talkToRomeo = {
      id = "talkToRomeo",
      highlights = {
        { coords = { 3211, 3422, 0 }, kind = "tile" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      substeps = {
        { id = "talkToRomeoFromInstance" },
      },
      text = "Talk to Romeo in Varrock Square.",
    },
    talkToRomeoFromInstance = {
      id = "talkToRomeoFromInstance",
      highlights = {
        { coords = { 3915, 4900, 0 }, kind = "tile" },
      },
      requires = {
        { id = 63, name = "Shield of arrav" },
      },
      text = "Talk to Romeo in Varrock Square",
    },
    talkToRovin = {
      id = "talkToRovin",
      highlights = {
        { coords = { 3205, 3498, 2 }, kind = "npc", name = "CAPTAIN_ROVIN" },
      },
      substeps = {
        { id = "goUpToRovin" },
        { id = "goUpToRovin2" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    talkToRovinAfterForge = {
      id = "talkToRovinAfterForge",
      highlights = {
        { coords = { 3906, 4969, 2 }, kind = "tile" },
      },
      substeps = {
        { id = "goToF1ForRovinNonInstance" },
        { id = "goToF1ForRovin" },
        { id = "goToF2ForRovin" },
      },
      text = "Talk to Captain Rovin upstairs in the north west of Varrock Castle.",
    },
    useBarroniteOnForge = {
      id = "useBarroniteOnForge",
      highlights = {
        { coords = { 2957, 5811, 0 }, kind = "object", name = "BIM_RUINS_WALLKIT_SACRED_FORGE_MULTI" },
      },
      requires = {
        { name = "Imbued barronite" },
      },
      text = "Use the blurite ore on the sacred forge.",
    },
    useCoreOnDeposit = {
      id = "useCoreOnDeposit",
      requires = {
        { id = 48544, name = "Chaos core" },
        { name = "Barronite deposit" },
      },
      text = "Use a chaos core on a barronite deposit.",
    },
  },
  steps = {
    { id = "talkToElias", trackerValue = 0 },
    { id = "talkToElias", trackerValue = 2 },
    {
      rules = {
        {
          ["goto"] = "searchWithElias",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToElias", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          ["goto"] = "searchWithElias",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToElias", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          ["goto"] = "searchWithElias",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToElias", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          ["goto"] = "searchWithElias",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToElias", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          ["goto"] = "searchWithElias",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToElias", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "listenToElias",
          when = {
            { box = { 3520, 4544, 3583, 4607, 0 } },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "lookOverBalcony",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "listenToElias",
          when = {
            { box = { 3520, 4544, 3583, 4607, 0 } },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "openDoorToArrav",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = 13761, quantity = 3 },
              },
            },
          },
        },
        {
          id = "collectRedMist",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = { 13760, 13761 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killZombies",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = { 13760, 13761 }, quantity = 3 },
              },
            },
          },
        },
        {
          id = "pickupBottles",
          when = {
            { box = { 3520, 4544, 3583, 4607, 0 } },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
      trackerValue = 18,
    },
    {
      rules = {
        {
          id = "openDoorToArrav",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = 13761, quantity = 3 },
              },
            },
          },
        },
        {
          id = "collectRedMist",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = { 13760, 13761 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killZombies",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = { 13760, 13761 }, quantity = 3 },
              },
            },
          },
        },
        {
          id = "pickupBottles",
          when = {
            { box = { 3520, 4544, 3583, 4607, 0 } },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "openDoorToArrav",
          when = {
            { box = { 3520, 4544, 3583, 4607, 0 } },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "goThroughSecondGate",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = 13761, quantity = 3 },
              },
            },
          },
        },
        {
          id = "collectRedMistAgain",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = { 13760, 13761 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killZombiesAgain",
          when = {
            {
              all = {
                { box = { 3520, 4544, 3583, 4607, 0 } },
                { has = { 13760, 13761 }, quantity = 3 },
              },
            },
          },
        },
        {
          id = "pickupBottlesAgain",
          when = {
            { box = { 3520, 4544, 3583, 4607, 0 } },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
      trackerValue = 24,
    },
    {
      rules = {
        {
          id = "lookOverSecondBalcony",
          when = {
            { box = { 3520, 4544, 3583, 4607, 0 } },
          },
        },
        { id = "inspectTrapdoor", when = {} },
      },
      trackerValue = 26,
    },
    { id = "talkToEliasInPalace", trackerValue = 28 },
    {
      rules = {
        {
          id = "talkToRovin",
          when = {
            { box = { 3200, 3494, 3206, 3500, 2 } },
          },
        },
        {
          id = "goUpToRovin2",
          when = {
            { box = { 3200, 3490, 3206, 3500, 1 } },
          },
        },
        { id = "goUpToRovin", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToRamarno",
          when = {
            { box = { 2897, 5757, 3047, 5869, 0 } },
          },
        },
        { id = "enterCamdozaal", when = {} },
      },
      trackerValue = 32,
    },
    {
      rules = {
        {
          id = "useBarroniteOnForge",
          when = {
            {
              all = {
                { box = { 2897, 5757, 3047, 5869, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useCoreOnDeposit",
          when = {
            {
              all = {
                { has = 48544 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killChaosGolems",
          when = {
            {
              all = {
                { box = { 2897, 5757, 3047, 5869, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "mineBarronite",
          when = {
            { box = { 2897, 5757, 3047, 5869, 0 } },
          },
        },
        { id = "enterCamdozaal", when = {} },
      },
      trackerValue = 34,
    },
    {
      rules = {
        {
          id = "talkToRovinAfterForge",
          when = {
            { box = { 2899, 4934, 3934, 4975, 2 } },
          },
        },
        {
          id = "goToF2ForRovin",
          when = {
            { box = { 2899, 4934, 3934, 4975, 1 } },
          },
        },
        {
          id = "goToF1ForRovin",
          when = {
            { box = { 3904, 4928, 3967, 4991, 0 } },
          },
        },
        { id = "goToF1ForRovinNonInstance", when = {} },
      },
      trackerValue = 36,
    },
    {
      rules = {
        {
          id = "talkToRovinAfterForge",
          when = {
            { box = { 2899, 4934, 3934, 4975, 2 } },
          },
        },
        {
          id = "goToF2ForRovin",
          when = {
            { box = { 2899, 4934, 3934, 4975, 1 } },
          },
        },
        {
          id = "goToF1ForRovin",
          when = {
            { box = { 3904, 4928, 3967, 4991, 0 } },
          },
        },
        { id = "goToF1ForRovinNonInstance", when = {} },
      },
      trackerValue = 38,
    },
    {
      rules = {
        {
          id = "goToF1ForReldo",
          when = {
            { box = { 3200, 3494, 3206, 3500, 2 } },
          },
        },
        {
          id = "goToF0ForReldo",
          when = {
            { box = { 3200, 3490, 3206, 3500, 1 } },
          },
        },
        { id = "talkToReldo", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "readList",
          when = {
            { has = 13762 },
          },
        },
        { id = "searchScrolls", when = {} },
      },
      trackerValue = 42,
    },
    { id = "readCensus", trackerValue = 44 },
    {
      rules = {
        {
          id = "talkToRoald",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "DOV_SHIELD_ROALD" },
                },
                { box = { 3904, 4928, 3967, 4991, 0 } },
              },
            },
          },
        },
        {
          id = "talkToRoaldOutsideInstance",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_SHIELD_ROALD" },
            },
          },
        },
        {
          id = "talkToAeonisig",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "DOV_SHIELD_AEONISIG" },
                },
                { box = { 3904, 4928, 3967, 4991, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAeonisigOutsideInstance",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_SHIELD_AEONISIG" },
            },
          },
        },
        {
          id = "talkToPrysin",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "DOV_SHIELD_PRYSIN" },
                },
                { box = { 3904, 4928, 3967, 4991, 0 } },
              },
            },
          },
        },
        {
          id = "talkToPrysinOutsideInstance",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_SHIELD_PRYSIN" },
            },
          },
        },
        {
          id = "talkToRomeoFromInstance",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "DOV_SHIELD_ROMEO" },
                },
                { box = { 3904, 4928, 3967, 4991, 0 } },
              },
            },
          },
        },
        {
          id = "talkToRomeo",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_SHIELD_ROMEO" },
            },
          },
        },
        {
          id = "talkToHorvikFromInstance",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "DOV_SHIELD_HORVIK" },
                },
                { box = { 3904, 4928, 3967, 4991, 0 } },
              },
            },
          },
        },
        {
          id = "talkToHorvik",
          when = {
            {
              ["not"] = { eq = 1, varbit = "DOV_SHIELD_HORVIK" },
            },
          },
        },
        {
          id = "talkToHalenFromInstance",
          when = {
            {
              all = {
                {
                  ["not"] = { eq = 1, varbit = "DOV_SHIELD_HAIG" },
                },
                { box = { 3904, 4928, 3967, 4991, 0 } },
              },
            },
          },
        },
        { id = "talkToHalen", when = {} },
      },
      trackerValue = 46,
    },
    {
      rules = {
        {
          id = "talkToDimintheisFromInstance",
          when = {
            { box = { 3904, 4928, 3967, 4991, 0 } },
          },
        },
        { id = "talkToDimintheis", when = {} },
      },
      trackerValue = 48,
    },
    {
      rules = {
        {
          id = "talkToDimintheisFromInstance",
          when = {
            { box = { 3904, 4928, 3967, 4991, 0 } },
          },
        },
        { id = "talkToDimintheis", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            { box = { 3200, 3494, 3206, 3500, 2 } },
          },
        },
        {
          id = "goToF2ToFinish",
          when = {
            { box = { 3200, 3490, 3206, 3500, 1 } },
          },
        },
        { id = "goToF1ToFinish", when = {} },
      },
      trackerValue = 52,
    },
    {
      rules = {
        {
          id = "finishQuest",
          when = {
            { box = { 3200, 3494, 3206, 3500, 2 } },
          },
        },
        {
          id = "goToF2ToFinish",
          when = {
            { box = { 3200, 3490, 3206, 3500, 1 } },
          },
        },
        { id = "goToF1ToFinish", when = {} },
      },
      trackerValue = 54,
    },
  },
  spec = "1.0",
}
