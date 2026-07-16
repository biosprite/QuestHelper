return {
  id = "my_arms_big_adventure",
  title = "My Arms Big Adventure",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MYARM_QUEST" },
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Eadgars Ruse" },
      { title = "The Feud" },
      { title = "Jungle Potion" },
    },
    skills = {
      { level = 10, skill = "Woodcutting" },
      { boostable = true, level = 29, skill = "Farming" },
    },
  },
  itemsRequired = {
    { id = 18788, name = "Climbing boots" },
    { id = 4601, name = "Ugthanki dung", quantity = 3 },
    { id = 6034, name = "Supercompost", quantity = 8 },
    { id = 5341, name = "Rake" },
    { id = 5343, name = "Seed dibber" },
    { id = 952, name = "Spade" },
    { id = 1925, name = "Bucket" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear, preferably magic", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 143, name = "Prayer potions", quantity = -1 },
      { id = 3867, name = "Games necklace for Burthorpe teleport" },
    },
  },
  enemies = {
    { name = "Baby Roc (level 75)" },
    { name = "Giant Roc (level 172)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "10000 Herblore XP",
      "5000 Farming XP",
      "Access to a disease-free herb patch on top of the Troll Stronghold.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 18788, name = "Climbing boots" },
      },
      recommended = {
        { id = 3867, name = "Games necklace for Burthorpe teleport" },
      },
      steps = { "talkToBurntmeat", "talkToMyArm" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 18788, name = "Climbing boots" },
        { id = 1925, name = "Bucket" },
        { id = 952, name = "Spade" },
        { id = 6034, name = "Supercompost", quantity = 7 },
        { id = 4601, name = "Ugthanki dung", quantity = 3 },
      },
      recommended = {
        { id = 3867, name = "Games necklace for Burthorpe teleport" },
      },
      steps = {
        "useBucketOnPot",
        "talkToArmWithLump",
        "talkToMyArmUpstairs",
        "readBook",
        "talkToMyArmAfterReading",
        "useUgthankiDung",
        "useCompost",
        "talkToMyArmAfterFertilising",
      },
      name = "Preparing to grow",
    },
    {
      steps = { "talkToBarnaby", "talkAfterBoat", "talkToMyArmAtTai", "talkToMurcaily", "talkToMyArmAfterMurcaily" },
      name = "Karamja adventure",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear, preferably magic", quantity = -1 },
        { id = 5341, name = "Rake" },
        { id = 6034, name = "Supercompost" },
        { id = 5343, name = "Seed dibber" },
        { id = 952, name = "Spade" },
        { id = 9902, name = "Hardy gout tubers" },
      },
      steps = {
        "talkToMyArmForFight",
        "giveRake",
        "giveSupercompost",
        "giveHardyGout",
        "giveDibber",
        "talkToMyArmAfterGrow",
        "killBabyRoc",
        "killGiantRoc",
        "giveSpade",
        "talkToMyArmAfterHarvest",
        "talkToBurntmeatAgain",
        "talkToMyArmFinish",
      },
      name = "Troll farming",
    },
  },
  stepDefs = {
    enterStronghold = {
      id = "enterStronghold",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      text = "Enter the Troll Stronghold.",
    },
    enterStrongholdAfterLump = {
      id = "enterStrongholdAfterLump",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      text = "Return to My Arm.",
    },
    enterStrongholdFinish = {
      id = "enterStrongholdFinish",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      text = "Talk to My Arm to finish the quest.",
    },
    enterStrongholdForFight = {
      id = "enterStrongholdForFight",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      requires = {
        { id = -1, name = "Combat gear, preferably magic", quantity = -1 },
        { id = 5341, name = "Rake" },
        { id = 6034, name = "Supercompost" },
        { id = 9902, name = "Hardy gout tubers" },
        { id = 5343, name = "Seed dibber" },
        { id = 952, name = "Spade" },
      },
      text = "Return to My Arm on the roof. Be prepared to fight a baby and giant Roc.",
    },
    enterStrongholdWithLump = {
      id = "enterStrongholdWithLump",
      highlights = {
        { coords = { 2839, 3690, 0 }, kind = "object", name = "TROLL_STRONGHOLD_DOOR" },
      },
      requires = {
        { id = 9901, name = "Goutweedy lump" },
      },
      text = "Return to My Arm with the goutweedy lump.",
    },
    giveDibber = {
      id = "giveDibber",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
        { id = 5343, kind = "item" },
      },
      requires = {
        { id = 5343, name = "Seed dibber" },
      },
      text = "Give My Arm a seed dibber.",
    },
    giveHardyGout = {
      id = "giveHardyGout",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
        { id = 9902, kind = "item" },
      },
      requires = {
        { id = 9902, name = "Hardy gout tubers" },
      },
      text = "Give My Arm some hardy gout tubers.",
    },
    giveRake = {
      id = "giveRake",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
        { id = 5341, kind = "item" },
      },
      requires = {
        { id = 5341, name = "Rake" },
      },
      substeps = {
        { id = "pickUpRakeHead" },
        { id = "repairRake" },
      },
      text = "Give My Arm a rake.",
    },
    giveSpade = {
      id = "giveSpade",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Give My Arm a spade.",
    },
    giveSupercompost = {
      id = "giveSupercompost",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
        { id = 6034, kind = "item" },
      },
      requires = {
        { id = 6034, name = "Supercompost" },
      },
      text = "Give My Arm some supercompost.",
    },
    goDownAfterLump = {
      id = "goDownAfterLump",
      highlights = {
        { coords = { 2844, 10052, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Return to My Arm.",
    },
    goDownFromMyArmToBurntmeat = {
      id = "goDownFromMyArmToBurntmeat",
      highlights = {
        { coords = { 2831, 3677, 0 }, kind = "object", name = "MYARM_EXIT" },
      },
      text = "Go talk to Burntmeat.",
    },
    goDownToArmWithLump = {
      id = "goDownToArmWithLump",
      highlights = {
        { coords = { 2844, 10052, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      requires = {
        { id = 9901, name = "Goutweedy lump" },
      },
      text = "Return to My Arm with the goutweedy lump.",
    },
    goDownToBurntmeat = {
      id = "goDownToBurntmeat",
      highlights = {
        { coords = { 2844, 10052, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Go talk to Burntmeat.",
    },
    goDownToChef = {
      id = "goDownToChef",
      highlights = {
        { coords = { 2844, 10052, 2 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRSTOP" },
      },
      text = "Go down the south staircase.",
    },
    goUpAfterLump = {
      id = "goUpAfterLump",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Return to My Arm.",
    },
    goUpFromBurntmeatFinish = {
      id = "goUpFromBurntmeatFinish",
      highlights = {
        { coords = { 2843, 10052, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Go up to the roof of the Stronghold and talk to My Arm.",
    },
    goUpFromF1ForFight = {
      id = "goUpFromF1ForFight",
      highlights = {
        { coords = { 2843, 10052, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Go up to the roof of the Stronghold and talk to My Arm.",
    },
    goUpFromF1ToMyArm = {
      id = "goUpFromF1ToMyArm",
      highlights = {
        { coords = { 2843, 10052, 1 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Go up to the roof of the Stronghold and talk to My Arm.",
    },
    goUpFromPrisonForFight = {
      id = "goUpFromPrisonForFight",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Return to My Arm, ready to fight.",
    },
    goUpToArmWithLump = {
      id = "goUpToArmWithLump",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      requires = {
        { id = 9901, name = "Goutweedy lump" },
      },
      text = "Return to My Arm with the goutweedy lump.",
    },
    goUpToChef = {
      id = "goUpToChef",
      highlights = {
        { coords = { 2853, 10107, 0 }, kind = "object", name = "TROLL_STRONGHOLD_STAIRS" },
      },
      text = "Go up the stairs from the prison.",
    },
    goUpToMyArm = {
      id = "goUpToMyArm",
      highlights = {
        { coords = { 2831, 10077, 2 }, kind = "object", name = "MYARM_LADDER" },
      },
      text = "Climb back up to My Arm.",
    },
    goUpToMyArmFinish = {
      id = "goUpToMyArmFinish",
      highlights = {
        { coords = { 2831, 10077, 2 }, kind = "object", name = "MYARM_LADDER" },
      },
      text = "Climb back up to My Arm.",
    },
    goUpToRoofForFight = {
      id = "goUpToRoofForFight",
      highlights = {
        { coords = { 2831, 10077, 2 }, kind = "object", name = "MYARM_LADDER" },
      },
      text = "Climb back up to My Arm.",
    },
    killBabyRoc = {
      id = "killBabyRoc",
      highlights = {
        { kind = "npc", name = "MYARM_BABY_ROC" },
      },
      text = "Kill the Baby Roc.",
    },
    killGiantRoc = {
      id = "killGiantRoc",
      highlights = {
        { kind = "npc", name = "MYARM_GIANT_ROC" },
      },
      text = "Kill the Giant Roc. Use protect from missiles, and keep your distance. You can dodge the boulders it throws.",
    },
    pickUpRakeHead = {
      id = "pickUpRakeHead",
      requires = {
        { id = 5348, name = "Rake head" },
      },
      text = "Pick up the rake head and repair the rake.",
    },
    readBook = {
      id = "readBook",
      requires = {
        { id = 9903, name = "Farming manual" },
      },
      text = "Read the farming manual.",
    },
    repairRake = {
      id = "repairRake",
      requires = {
        { id = 5348, name = "Rake head" },
        { id = 5347, name = "Rake handle" },
      },
      text = "Repair the rake.",
    },
    talkAfterBoat = {
      id = "talkAfterBoat",
      highlights = {
        { coords = { 2772, 3223, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm on Brimhaven dock.",
    },
    talkToArmAfterLump = {
      id = "talkToArmAfterLump",
      highlights = {
        { coords = { 2855, 10053, 1 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Return to My Arm.",
    },
    talkToArmWithLump = {
      id = "talkToArmWithLump",
      highlights = {
        { coords = { 2855, 10053, 1 }, kind = "npc", name = "MYARM_FIXED" },
      },
      requires = {
        { id = 9901, name = "Goutweedy lump" },
      },
      substeps = {
        { id = "goUpToArmWithLump" },
        { id = "goDownToArmWithLump" },
        { id = "enterStrongholdWithLump" },
        { id = "goUpToArmWithLump" },
        { id = "goDownToArmWithLump" },
        { id = "enterStrongholdWithLump" },
        { id = "goUpAfterLump" },
        { id = "goDownAfterLump" },
        { id = "enterStrongholdAfterLump" },
        { id = "talkToArmAfterLump" },
      },
      text = "Return to My Arm with the goutweedy lump.",
    },
    talkToBarnaby = {
      id = "talkToBarnaby",
      dialog = { "This is My Arm. We'd like to go to Karamja." },
      highlights = {
        { coords = { 2683, 3275, 0 }, kind = "npc", name = "MYARM_BARNABY_SHIP" },
      },
      text = "Talk to Captain Barnaby on Ardougne dock.",
    },
    talkToBurntmeat = {
      id = "talkToBurntmeat",
      dialog = { "What do you want now?" },
      highlights = {
        { coords = { 2845, 10057, 1 }, kind = "npc", name = "EADGAR_TROLL_CHIEF_COOK" },
      },
      substeps = {
        { id = "enterStronghold" },
        { id = "goDownToChef" },
        { id = "goUpToChef" },
      },
      text = "Talk to Burntmeat in the Troll Stronghold.",
    },
    talkToBurntmeatAgain = {
      id = "talkToBurntmeatAgain",
      highlights = {
        { coords = { 2845, 10057, 1 }, kind = "npc", name = "EADGAR_TROLL_CHIEF_COOK" },
      },
      substeps = {
        { id = "goDownFromMyArmToBurntmeat" },
        { id = "goDownToBurntmeat" },
      },
      text = "Talk to Burntmeat in the Troll Stronghold.",
    },
    talkToMurcaily = {
      id = "talkToMurcaily",
      dialog = {
        "A troll called My Arm wants a favour...",
        "I was asking you about goutweed...",
        "I was asking you about hardy goutweed...",
      },
      highlights = {
        { coords = { 2815, 3083, 0 }, kind = "npc", name = "TBWCU_MURCAILY" },
      },
      text = "Talk to Murcaily in east Tai Bwo Wannai.",
    },
    talkToMyArm = {
      id = "talkToMyArm",
      dialog = { "Alright, I'll lend him a hand." },
      highlights = {
        { coords = { 2855, 10053, 1 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm near Burntmeat.",
    },
    talkToMyArmAfterFertilising = {
      id = "talkToMyArmAfterFertilising",
      highlights = {
        { coords = { 2835, 3694, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm on the roof of the Troll Stronghold.",
    },
    talkToMyArmAfterGrow = {
      id = "talkToMyArmAfterGrow",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm. Be prepared to fight a baby and giant Roc.",
    },
    talkToMyArmAfterHarvest = {
      id = "talkToMyArmAfterHarvest",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm.",
    },
    talkToMyArmAfterMurcaily = {
      id = "talkToMyArmAfterMurcaily",
      highlights = {
        { coords = { 2781, 3123, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm again east of the Tai Bwo Wannai general store.",
    },
    talkToMyArmAfterReading = {
      id = "talkToMyArmAfterReading",
      highlights = {
        { coords = { 2835, 3694, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm on the roof of the Troll Stronghold.",
    },
    talkToMyArmAtTai = {
      id = "talkToMyArmAtTai",
      highlights = {
        { coords = { 2781, 3123, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      text = "Talk to My Arm east of the Tai Bwo Wannai general store.",
    },
    talkToMyArmFinish = {
      id = "talkToMyArmFinish",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      substeps = {
        { id = "goUpToMyArmFinish" },
        { id = "goUpFromBurntmeatFinish" },
        { id = "enterStrongholdFinish" },
      },
      text = "Talk to My Arm to finish the quest.",
    },
    talkToMyArmForFight = {
      id = "talkToMyArmForFight",
      highlights = {
        { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      substeps = {
        { id = "enterStrongholdForFight" },
        { id = "goUpToRoofForFight" },
        { id = "goUpFromF1ForFight" },
        { id = "goUpFromPrisonForFight" },
      },
      text = "Talk to My Arm on the roof of the Troll Stronghold.",
    },
    talkToMyArmUpstairs = {
      id = "talkToMyArmUpstairs",
      highlights = {
        { coords = { 2835, 3694, 0 }, kind = "npc", name = "MYARM_FIXED" },
      },
      substeps = {
        { id = "goUpFromF1ToMyArm" },
        { id = "goUpToMyArm" },
      },
      text = "Talk to My Arm on the roof of the Troll Stronghold.",
    },
    useBucketOnPot = {
      id = "useBucketOnPot",
      highlights = {
        { coords = { 2864, 3591, 0 }, kind = "object", name = "DEATH_TROLL_CAULDRON" },
        { id = 1925, kind = "item" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Use a bucket on the cooking pot on the Death Plateau. You can find a bucket next to the pot.",
    },
    useCompost = {
      id = "useCompost",
      highlights = {
        { coords = { 2831, 3696, 0 }, kind = "object", name = "MYARM_FAKEFARMINGPATCH" },
        { id = 6034, kind = "item" },
      },
      text = "Add 7 supercompost on My Arm's soil patch.",
    },
    useUgthankiDung = {
      id = "useUgthankiDung",
      highlights = {
        { coords = { 2831, 3696, 0 }, kind = "object", name = "MYARM_FAKEFARMINGPATCH" },
        { id = 4601, kind = "item" },
      },
      text = "Add 3 ugthanki dung on My Arm's soil patch.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToBurntmeat",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToChef",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToChef",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToBurntmeat",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToChef",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToChef",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToBurntmeat",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToChef",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToChef",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToBurntmeat",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToChef",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToChef",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToMyArm",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToChef",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToChef",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "talkToMyArm",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToChef",
          when = {
            { box = { 2822, 10049, 2859, 10110, 0 } },
          },
        },
        {
          id = "goDownToChef",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStronghold", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "talkToArmWithLump",
          when = {
            {
              all = {
                { has = 9901 },
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goDownToArmWithLump",
          when = {
            {
              all = {
                { has = 9901 },
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToArmWithLump",
          when = {
            {
              all = {
                { has = 9901 },
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        {
          id = "enterStrongholdWithLump",
          when = {
            { has = 9901 },
          },
        },
        { id = "useBucketOnPot", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "talkToArmWithLump",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goDownToArmWithLump",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpAfterLump",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdAfterLump", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "talkToMyArmUpstairs",
          when = {
            {
              all = {
                { box = { 2822, 3665, 2838, 3701, 0 } },
              },
            },
          },
        },
        {
          id = "goUpToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpFromF1ToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goUpAfterLump",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdAfterLump", when = {} },
      },
      trackerValue = 80,
    },
    { id = "readBook", trackerValue = 90 },
    {
      rules = {
        {
          id = "talkToMyArmAfterReading",
          when = {
            {
              all = {
                { box = { 2822, 3665, 2838, 3701, 0 } },
              },
            },
          },
        },
        {
          id = "goUpToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpFromF1ToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goUpAfterLump",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdAfterLump", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "useCompost",
          when = {
            { eq = 3, varbit = "MYARM_DUNG" },
          },
        },
        { id = "useUgthankiDung", when = {} },
      },
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "talkToMyArmAfterFertilising",
          when = {
            {
              all = {
                { box = { 2822, 3665, 2838, 3701, 0 } },
              },
            },
          },
        },
        {
          id = "goUpToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpFromF1ToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goUpAfterLump",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdAfterLump", when = {} },
      },
      trackerValue = 120,
    },
    {
      rules = {
        {
          id = "talkToMyArmAfterFertilising",
          when = {
            {
              all = {
                { box = { 2822, 3665, 2838, 3701, 0 } },
              },
            },
          },
        },
        {
          id = "goUpToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpFromF1ToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goUpAfterLump",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdAfterLump", when = {} },
      },
      trackerValue = 130,
    },
    {
      rules = {
        {
          id = "talkToMyArmAfterFertilising",
          when = {
            {
              all = {
                { box = { 2822, 3665, 2838, 3701, 0 } },
              },
            },
          },
        },
        {
          id = "goUpToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpFromF1ToMyArm",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goUpAfterLump",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdAfterLump", when = {} },
      },
      trackerValue = 140,
    },
    { id = "talkToBarnaby", trackerValue = 150 },
    { id = "talkAfterBoat", trackerValue = 160 },
    { id = "talkToMyArmAtTai", trackerValue = 170 },
    { id = "talkToMurcaily", trackerValue = 180 },
    { id = "talkToMurcaily", trackerValue = 190 },
    { id = "talkToMurcaily", trackerValue = 200 },
    { id = "talkToMyArmAfterMurcaily", trackerValue = 210 },
    {
      rules = {
        {
          id = "talkToMyArmForFight",
          when = {
            {
              all = {
                { box = { 2822, 3665, 2838, 3701, 0 } },
              },
            },
          },
        },
        {
          id = "goUpToRoofForFight",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpFromF1ForFight",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goUpFromPrisonForFight",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdForFight", when = {} },
      },
      trackerValue = 220,
    },
    {
      rules = {
        {
          id = "talkToMyArmForFight",
          when = {
            {
              all = {
                { box = { 2822, 3665, 2838, 3701, 0 } },
              },
            },
          },
        },
        {
          id = "goUpToRoofForFight",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 2 } },
              },
            },
          },
        },
        {
          id = "goUpFromF1ForFight",
          when = {
            {
              all = {
                { box = { 2820, 10048, 2862, 10110, 1 } },
              },
            },
          },
        },
        {
          id = "goUpFromPrisonForFight",
          when = {
            {
              all = {
                { box = { 2822, 10049, 2859, 10110, 0 } },
              },
            },
          },
        },
        { id = "enterStrongholdForFight", when = {} },
      },
      trackerValue = 230,
    },
    {
      rules = {
        {
          id = "giveDibber",
          when = {
            {
              all = {
                { eq = 1, varbit = "MYARM_TUBERS" },
                { eq = 7, varbit = "MYARM_FAKEPATCH" },
              },
            },
          },
        },
        {
          id = "giveHardyGout",
          when = {
            { eq = 7, varbit = "MYARM_FAKEPATCH" },
          },
        },
        {
          id = "giveSupercompost",
          when = {
            { eq = 6, varbit = "MYARM_FAKEPATCH" },
          },
        },
        {
          id = "repairRake",
          when = {
            {
              all = {
                { has = 5348 },
                { has = 5347 },
              },
            },
          },
        },
        {
          id = "pickUpRakeHead",
          when = {
            { npc = 5348 },
          },
        },
        { id = "giveRake", when = {} },
      },
      trackerValue = 240,
    },
    {
      rules = {
        {
          id = "killBabyRoc",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToMyArmAfterGrow", when = {} },
      },
      trackerValue = 250,
    },
    {
      rules = {
        {
          id = "killGiantRoc",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          highlights = {
            { coords = { 2829, 3695, 0 }, kind = "npc", name = "MYARM_FIXED" },
          },
          requires = {
            { id = -1, name = "Combat gear, preferably magic", quantity = -1 },
            { id = 952, name = "Spade" },
          },
          text = "Talk to My Arm. Be prepared to fight the Giant Roc.",
          when = {},
        },
      },
      trackerValue = 260,
    },
    { id = "giveSpade", trackerValue = 270 },
    { id = "talkToMyArmAfterHarvest", trackerValue = 280 },
    {
      rules = {
        {
          id = "talkToBurntmeatAgain",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goDownToBurntmeat",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "goDownFromMyArmToBurntmeat", when = {} },
      },
      trackerValue = 290,
    },
    {
      rules = {
        {
          id = "talkToBurntmeatAgain",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goDownToBurntmeat",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "goDownFromMyArmToBurntmeat", when = {} },
      },
      trackerValue = 300,
    },
    {
      rules = {
        {
          id = "talkToMyArmFinish",
          when = {
            { box = { 2822, 3665, 2838, 3701, 0 } },
          },
        },
        {
          id = "goUpFromBurntmeatFinish",
          when = {
            { box = { 2820, 10048, 2862, 10110, 1 } },
          },
        },
        {
          id = "goUpToMyArmFinish",
          when = {
            { box = { 2820, 10048, 2862, 10110, 2 } },
          },
        },
        { id = "enterStrongholdFinish", when = {} },
      },
      trackerValue = 310,
    },
  },
  spec = "1.0",
}
