return {
  id = "rum_deal",
  title = "Rum Deal",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DEAL_QUEST" },
  requirements = {
    other = {
      { text = "(PrayerPointRequirement — unsupported)" },
    },
    quests = {
      { title = "Zogre Flesh Eaters" },
      { title = "Priest In Peril" },
    },
    skills = {
      { boostable = true, level = 42, skill = "Crafting" },
      { boostable = true, level = 50, skill = "Fishing" },
      { boostable = true, level = 40, skill = "Farming" },
      { boostable = true, level = 47, skill = "Prayer" },
      { level = 42, skill = "Slayer" },
    },
  },
  itemsRequired = {
    { id = -1, name = "Combat gear", quantity = -1 },
    { id = 5343, name = "Seed dibber" },
    { id = 5341, name = "Rake" },
    { id = 6720, name = "Slayer gloves" },
  },
  enemies = {
    { name = "Evil spirit (level 150)" },
    { name = "Fever spider (level 49)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "7000 Fishing XP", "7000 Prayer XP", "7000 Farming XP", "1 x A Holy Wrench" },
  },
  sections = {
    {
      requirements = {
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
        { id = 6720, name = "Slayer gloves" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = { "talkToPete", "talkToBraindeath" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      steps = {
        "goDownstairs",
        "rakePatch",
        "plantSeed",
        "waitForGrowth",
        "pickPlant",
        "goUpStairsWithPlant",
        "dropPlant",
      },
      name = "Get blindweed",
    },
    {
      steps = { "talkToBraindeathAfterPlant", "useBucketOnWater", "dropWater" },
      name = "Get stagnant water",
    },
    {
      steps = { "talkToBraindeathAfterWater", "fish5Slugs", "addSluglings", "pressure" },
      name = "Get sluglings",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = { "talkToBraindeathAfterSlugs", "talkToDavey", "useWrenchOnControl", "killSpirit" },
      name = "Kill evil spirit",
    },
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 6720, name = "Slayer gloves" },
      },
      steps = { "talkToBraindeathAfterSpirit", "killSpider", "pickUpCarcass", "dropSpider" },
      name = "Get spider carcass",
    },
    {
      steps = { "talkToBraindeathAfterSpider", "useBucketOnTap", "talkToDonnie", "talkToBraindeathToFinish" },
      name = "Giving swill to Donnie",
    },
  },
  shared = {
    getSluglings = {
      rules = {
        {
          id = "fish5Slugs",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        {
          id = "goDownToSluglings",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownToSluglings",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
    },
    getSlugs = {
      rules = {
        {
          ["goto"] = "pullPressureLever",
          when = {
            { eq = 5, varbit = "DEAL_BARREL" },
          },
        },
        {
          ["goto"] = "pressureSluglings",
          when = {
            { has = 6715, quantity = 5 },
          },
        },
        { ["goto"] = "getSluglings", when = {} },
      },
    },
    pressureSluglings = {
      rules = {
        {
          id = "addSluglings",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2163, 5092, 1 }, kind = "object", name = "DEAL_LADDER_UP" },
          },
          requires = {
            { id = 6715, name = "Sluglings", quantity = 5 },
          },
          text = "Add the sea creatures to the pressure barrel on the top floor.",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2150, 5088, 0 }, kind = "object", name = "DEAL_STAIRS_BOTTOM" },
          },
          requires = {
            { id = 6715, name = "Sluglings", quantity = 5 },
          },
          text = "Go to the top floor to pull the pressure lever.",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
    },
    pullPressureLever = {
      rules = {
        {
          id = "pressure",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2163, 5092, 1 }, kind = "object", name = "DEAL_LADDER_UP" },
          },
          text = "Go to the top floor to pull the pressure lever.",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2150, 5088, 0 }, kind = "object", name = "DEAL_STAIRS_BOTTOM" },
          },
          text = "Go to the top floor to pull the pressure lever.",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
    },
  },
  stepDefs = {
    addSluglings = {
      id = "addSluglings",
      highlights = {
        { coords = { 2142, 5102, 2 }, kind = "object", name = "DEAL_PRESSURE" },
        { id = 6715, kind = "item" },
      },
      requires = {
        { id = 6715, name = "Sluglings", quantity = 5 },
      },
      text = "Add the sea creatures to the pressure barrel on the top floor.",
    },
    climbUpToDropPlant = {
      id = "climbUpToDropPlant",
      highlights = {
        { coords = { 2163, 5092, 1 }, kind = "object", name = "DEAL_LADDER_UP" },
      },
      requires = {
        { id = 6711, name = "Blindweed" },
      },
      text = "Go to the top floor and put the blindweed into the hopper.",
    },
    dropPlant = {
      id = "dropPlant",
      highlights = {
        { coords = { 2142, 5102, 2 }, kind = "object", name = "DEAL_HOPPER" },
        { id = 6711, kind = "item" },
      },
      requires = {
        { id = "Blindweed", name = "Blindweed", quantity = 6711 },
      },
      substeps = {
        { id = "climbUpToDropPlant" },
      },
      text = "Go to the top floor and put the blindweed into the hopper.",
    },
    dropSpider = {
      id = "dropSpider",
      highlights = {
        { coords = { 2142, 5102, 2 }, kind = "object", name = "DEAL_HOPPER" },
        { id = 6718, kind = "item" },
      },
      requires = {
        { id = 6718, name = "Fever spider body" },
      },
      substeps = {
        { id = "goUpFromSpidersWithCorpse" },
        { id = "goUpToDropSpider" },
      },
      text = "Add the spider body to the hopper on the top floor.",
    },
    dropWater = {
      id = "dropWater",
      highlights = {
        { coords = { 2142, 5102, 2 }, kind = "object", name = "DEAL_HOPPER" },
        { id = 1929, kind = "item" },
      },
      requires = {
        { id = 1929, name = "Bucket of water" },
      },
      substeps = {
        { id = "goUpWithWater" },
        { id = "goUpToDropWater" },
      },
      text = "Take the water back to the hopper on the top floor.",
    },
    fish5Slugs = {
      id = "fish5Slugs",
      highlights = {
        { coords = { 2173, 5073, 0 }, kind = "tile" },
      },
      requires = {
        { id = 6673, name = "Fishbowl and net" },
      },
      text = "Fish 5 sluglings or karamthulu from around the coast of the island.",
    },
    goDownAfterSlugs = {
      id = "goDownAfterSlugs",
      highlights = {
        { coords = { 2163, 5092, 2 }, kind = "object", name = "DEAL_LADDERTOP" },
      },
      text = "Return to Captain Braindeath.",
    },
    goDownAfterSpider = {
      id = "goDownAfterSpider",
      highlights = {
        { coords = { 2163, 5092, 2 }, kind = "object", name = "DEAL_LADDERTOP" },
      },
      text = "Return to Captain Braindeath.",
    },
    goDownForWater = {
      id = "goDownForWater",
      highlights = {
        { coords = { 2138, 5088, 1 }, kind = "object", name = "DEAL_STAIRS_TOP" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Go to the north part of the island and get some stagnant water.",
    },
    goDownFromDropPlant = {
      id = "goDownFromDropPlant",
      highlights = {
        { coords = { 2163, 5092, 2 }, kind = "object", name = "DEAL_LADDERTOP" },
      },
      text = "Return to Captain Braindeath.",
    },
    goDownFromTop = {
      id = "goDownFromTop",
      highlights = {
        { coords = { 2163, 5092, 2 }, kind = "object", name = "DEAL_LADDERTOP" },
      },
      text = "Go down the ladder.",
    },
    goDownFromTopAfterDropWater = {
      id = "goDownFromTopAfterDropWater",
      highlights = {
        { coords = { 2163, 5092, 2 }, kind = "object", name = "DEAL_LADDERTOP" },
      },
      text = "Return to Captain Braindeath.",
    },
    goDownToDonnie = {
      id = "goDownToDonnie",
      highlights = {
        { coords = { 2150, 5088, 1 }, kind = "object", name = "DEAL_STAIRS_TOP" },
      },
      requires = {
        { id = 6719, name = "Unsanitary swill" },
      },
      text = "Bring the unsanitary swill to Captain Donnie south of the Brewery.",
    },
    goDownToSluglings = {
      id = "goDownToSluglings",
      highlights = {
        { coords = { 2150, 5088, 1 }, kind = "object", name = "DEAL_STAIRS_TOP" },
      },
      requires = {
        { id = 6673, name = "Fishbowl and net" },
      },
      text = "Go fish 5 sluglings.",
    },
    goDownToSpiders = {
      id = "goDownToSpiders",
      highlights = {
        { coords = { 2139, 5105, 1 }, kind = "object", name = "DEAL_LADDERTOP" },
      },
      requires = {
        { id = 6720, name = "Slayer gloves" },
      },
      text = "Go into the brewery's basement and kill a fever spider. If you're not wearing slayer gloves they'll afflict you with disease.",
    },
    goDownstairs = {
      id = "goDownstairs",
      highlights = {
        { coords = { 2150, 5088, 1 }, kind = "object", name = "DEAL_STAIRS_TOP" },
      },
      requires = {
        { id = 6710, name = "Blindweed seed" },
        { id = 5341, name = "Rake" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Go down to the island's farming patch to plant the blindweed seed.",
    },
    goUpFromBottom = {
      id = "goUpFromBottom",
      highlights = {
        { coords = { 2150, 5088, 0 }, kind = "object", name = "DEAL_STAIRS_BOTTOM" },
      },
      text = "Go up to the first floor.",
    },
    goUpFromSpiders = {
      id = "goUpFromSpiders",
      highlights = {
        { coords = { 2139, 5105, 0 }, kind = "object", name = "DEAL_LADDER_UP" },
      },
      text = "Go up the ladder.",
    },
    goUpFromSpidersWithCorpse = {
      id = "goUpFromSpidersWithCorpse",
      highlights = {
        { coords = { 2139, 5105, 0 }, kind = "object", name = "DEAL_LADDER_UP" },
      },
      requires = {
        { id = 6718, name = "Fever spider body" },
      },
      text = "Add the spider body to the hopper on the top floor.",
    },
    goUpStairsWithPlant = {
      id = "goUpStairsWithPlant",
      highlights = {
        { coords = { 2150, 5088, 0 }, kind = "object", name = "DEAL_STAIRS_BOTTOM" },
      },
      requires = {
        { id = 6711, name = "Blindweed" },
      },
      substeps = {
        { id = "talkToPeteWithPlant" },
        { id = "talkToBraindeathWithPlant" },
      },
      text = "Take the blindweed back to Captain Braindeath.",
    },
    goUpToBraindeathToFinish = {
      id = "goUpToBraindeathToFinish",
      highlights = {
        { coords = { 2150, 5088, 0 }, kind = "object", name = "DEAL_STAIRS_BOTTOM" },
      },
      text = "Return to Captain Braindeath to finish.",
    },
    goUpToDropSpider = {
      id = "goUpToDropSpider",
      highlights = {
        { coords = { 2163, 5092, 1 }, kind = "object", name = "DEAL_LADDER_UP" },
      },
      requires = {
        { id = 6718, name = "Fever spider body" },
      },
      text = "Add the spider body to the hopper on the top floor.",
    },
    goUpToDropWater = {
      id = "goUpToDropWater",
      dialog = { "What exactly do you want me to do?" },
      highlights = {
        { coords = { 2163, 5092, 1 }, kind = "object", name = "DEAL_LADDER_UP" },
      },
      requires = {
        { id = 1929, name = "Bucket of water" },
      },
      text = "Take the water back to the hopper on the top floor.",
    },
    goUpWithWater = {
      id = "goUpWithWater",
      highlights = {
        { coords = { 2150, 5088, 0 }, kind = "object", name = "DEAL_STAIRS_BOTTOM" },
      },
      requires = {
        { id = 1929, name = "Bucket of water" },
      },
      text = "Take the water back to the hopper on the top floor.",
    },
    killSpider = {
      id = "killSpider",
      highlights = {
        { kind = "npc", name = "DEAL_FEVER_SPIDERS1" },
      },
      requires = {
        { id = 6720, name = "Slayer gloves" },
      },
      substeps = {
        { id = "goDownToSpiders" },
      },
      text = "Go into the brewery's basement and kill a fever spider. If you're not wearing slayer gloves they'll afflict you with disease.",
    },
    killSpirit = {
      id = "killSpirit",
      highlights = {
        { kind = "npc", name = "DEAL_EVIL_SPIRIT" },
      },
      text = "Kill the Evil Spirit.",
    },
    openGate = {
      id = "openGate",
      highlights = {
        { coords = { 2120, 5098, 0 }, kind = "object", name = "DEAL_GATE_CLOSED" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Go to the north part of the island and get some stagnant water.",
    },
    pickPlant = {
      id = "pickPlant",
      highlights = {
        { coords = { 2163, 5070, 0 }, kind = "object", name = "DEAL_BLINDWEED" },
      },
      text = "Pick the blindweed on Braindeath Island.",
    },
    pickUpCarcass = {
      id = "pickUpCarcass",
      requires = {
        { id = 6718, name = "Fever spider body" },
      },
      text = "Pick up the fever spider body.",
    },
    plantSeed = {
      id = "plantSeed",
      highlights = {
        { coords = { 2163, 5070, 0 }, kind = "object", name = "DEAL_BLINDWEED" },
        { id = 6710, kind = "item" },
      },
      requires = {
        { id = 6710, name = "Blindweed seed" },
        { id = 5343, name = "Seed dibber" },
      },
      text = "Plant the seed in the blindweed patch.",
    },
    pressure = {
      id = "pressure",
      highlights = {
        { coords = { 2141, 5103, 2 }, kind = "object", name = "DEAL_MULTI_LEVER" },
      },
      text = "Pull the pressure lever.",
    },
    rakePatch = {
      id = "rakePatch",
      highlights = {
        { coords = { 2163, 5070, 0 }, kind = "object", name = "DEAL_BLINDWEED" },
        { id = 5341, kind = "item" },
      },
      requires = {
        { id = 5341, name = "Rake" },
      },
      text = "Rake the blindweed patch.",
    },
    talkToBraindeath = {
      id = "talkToBraindeath",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      text = "Talk to Captain Braindeath.",
    },
    talkToBraindeathAfterPlant = {
      id = "talkToBraindeathAfterPlant",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      substeps = {
        { id = "goDownFromDropPlant" },
      },
      text = "Talk to Captain Braindeath.",
    },
    talkToBraindeathAfterSlugs = {
      id = "talkToBraindeathAfterSlugs",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      substeps = {
        { id = "goDownAfterSlugs" },
      },
      text = "Talk to Captain Braindeath.",
    },
    talkToBraindeathAfterSpider = {
      id = "talkToBraindeathAfterSpider",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      substeps = {
        { id = "goDownAfterSpider" },
      },
      text = "Talk to Captain Braindeath.",
    },
    talkToBraindeathAfterSpirit = {
      id = "talkToBraindeathAfterSpirit",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      text = "Talk to Captain Braindeath.",
    },
    talkToBraindeathAfterWater = {
      id = "talkToBraindeathAfterWater",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      substeps = {
        { id = "goDownFromTopAfterDropWater" },
      },
      text = "Talk to Captain Braindeath.",
    },
    talkToBraindeathToFinish = {
      id = "talkToBraindeathToFinish",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      substeps = {
        { id = "goUpToBraindeathToFinish" },
      },
      text = "Talk to Captain Braindeath to finish.",
    },
    talkToBraindeathWithPlant = {
      id = "talkToBraindeathWithPlant",
      highlights = {
        { coords = { 2145, 5108, 1 }, kind = "npc", name = "DEAL_CAPTIAN_BRAINDEATH" },
      },
      requires = {
        { id = 6711, name = "Blindweed" },
      },
      text = "Talk to Captain Braindeath.",
    },
    talkToDavey = {
      id = "talkToDavey",
      highlights = {
        { coords = { 2132, 5100, 1 }, kind = "npc", name = "DEAL_DAVEY" },
      },
      requires = {
        { id = 6713, name = "Wrench" },
      },
      text = "Talk to Davey south west of Captain Braindeath.",
    },
    talkToDonnie = {
      id = "talkToDonnie",
      highlights = {
        { coords = { 2152, 5078, 0 }, kind = "npc", name = "DEAL_CAPTIAN_DONNIE" },
      },
      requires = {
        { id = 6719, name = "Unsanitary swill" },
      },
      substeps = {
        { id = "goDownToDonnie" },
      },
      text = "Bring the unsanitary swill to Captain Donnie south of the Brewery.",
    },
    talkToPete = {
      id = "talkToPete",
      dialog = { "Yes.", "Yes!", "Of course, I fear no demon!", "Nonsense! Keep the money!", "I've decided to help you for free.", "Okay!" },
      highlights = {
        { coords = { 3680, 3537, 0 }, kind = "npc", name = "DEAL_PETE" },
      },
      text = "Talk to Pirate Pete north east of the Ectofuntus.",
    },
    talkToPeteWithPlant = {
      id = "talkToPeteWithPlant",
      highlights = {
        { coords = { 3680, 3537, 0 }, kind = "npc", name = "DEAL_PETE" },
      },
      requires = {
        { id = 6711, name = "Blindweed" },
      },
      text = "Talk to Pirate Pete north east of the Ectofuntus.",
    },
    useBucketOnTap = {
      id = "useBucketOnTap",
      highlights = {
        { coords = { 2142, 5093, 1 }, kind = "object", name = "DEAL_BREWVAT_TAP" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      text = "Fill a bucket from the output tap in the south west of the brewery.",
    },
    useBucketOnWater = {
      id = "useBucketOnWater",
      highlights = {
        { coords = { 2135, 5161, 0 }, kind = "object", name = "DEAL_STAGNANT" },
        { id = 1925, kind = "item" },
      },
      requires = {
        { id = 1925, name = "Bucket" },
      },
      substeps = {
        { id = "goDownForWater" },
        { id = "openGate" },
      },
      text = "Go to the north part of the island and get some stagnant water.",
    },
    useWrenchOnControl = {
      id = "useWrenchOnControl",
      highlights = {
        { coords = { 2144, 5101, 1 }, kind = "object", name = "DEAL_MULTICONTROL" },
        { id = 6714, kind = "item" },
      },
      requires = {
        { id = 6714, name = "Holy wrench" },
      },
      text = "Use the holy wrench on the brewing control. Be prepared to fight an evil spirit.",
    },
    waitForGrowth = { id = "waitForGrowth", text = "Wait 5 minutes for the blindweed to grow." },
  },
  steps = {
    { id = "talkToPete", trackerValue = 0 },
    { id = "talkToPete", trackerValue = 1 },
    {
      rules = {
        {
          id = "talkToBraindeath",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "pickPlant",
          when = {
            { eq = 5, varbit = "DEAL_FARMING" },
          },
        },
        {
          id = "waitForGrowth",
          when = {
            { eq = 4, varbit = "DEAL_FARMING" },
          },
        },
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "plantSeed",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 0 } },
                { eq = 3, varbit = "DEAL_FARMING" },
              },
            },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "rakePatch",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        {
          id = "goDownstairs",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "pickPlant",
          when = {
            { eq = 5, varbit = "DEAL_FARMING" },
          },
        },
        {
          id = "waitForGrowth",
          when = {
            { eq = 4, varbit = "DEAL_FARMING" },
          },
        },
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "plantSeed",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 0 } },
                { eq = 3, varbit = "DEAL_FARMING" },
              },
            },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "rakePatch",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        {
          id = "goDownstairs",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "talkToBraindeathWithPlant",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 1 } },
              },
            },
          },
        },
        {
          id = "goUpStairsWithPlant",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 0 } },
              },
            },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        { id = "talkToPeteWithPlant", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "climbUpToDropPlant",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        {
          id = "dropPlant",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        { id = "talkToPeteWithPlant", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "talkToBraindeathAfterPlant",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        {
          id = "goDownFromDropPlant",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "dropWater",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 2 } },
                { has = 1929 },
              },
            },
          },
        },
        {
          id = "goUpToDropWater",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 1 } },
                { has = 1929 },
              },
            },
          },
        },
        {
          id = "goUpWithWater",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 0 } },
                { has = 1929 },
              },
            },
          },
        },
        {
          id = "useBucketOnWater",
          when = {
            { box = { 2110, 5099, 2178, 5185, 2 } },
          },
        },
        {
          id = "openGate",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        {
          id = "goDownForWater",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "dropWater",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpToDropWater",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goUpWithWater",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "goDownFromTopAfterDropWater",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "talkToBraindeathAfterWater",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        { ["goto"] = "getSlugs", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "talkToBraindeathAfterSlugs",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownAfterSlugs",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "killSpirit",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 1 } },
                { has = 6714 },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useWrenchOnControl",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 1 } },
                { has = 6714 },
              },
            },
          },
        },
        {
          id = "talkToDavey",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "talkToBraindeathAfterSpirit",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "dropSpider",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 2 } },
                { has = 6718 },
              },
            },
          },
        },
        {
          id = "goUpToDropSpider",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 1 } },
                { has = 6718 },
              },
            },
          },
        },
        {
          id = "goUpFromSpidersWithCorpse",
          when = {
            {
              all = {
                { box = { 2138, 5091, 2164, 5106, 0 } },
                { has = 6718 },
              },
            },
          },
        },
        {
          id = "pickUpCarcass",
          when = {
            { npc = 6718 },
          },
        },
        {
          id = "killSpider",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "goDownToSpiders",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "talkToBraindeathAfterSpider",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownAfterSpider",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "talkToDonnie",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 0 } },
                { has = 6719 },
              },
            },
          },
        },
        {
          id = "goDownToDonnie",
          when = {
            {
              all = {
                { box = { 2110, 5054, 2178, 5185, 1 } },
                { has = 6719 },
              },
            },
          },
        },
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "useBucketOnTap",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownAfterSpider",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpFromBottom",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 17,
    },
    {
      rules = {
        {
          id = "goUpFromSpiders",
          when = {
            { box = { 2138, 5091, 2164, 5106, 0 } },
          },
        },
        {
          id = "talkToBraindeathToFinish",
          when = {
            { box = { 2110, 5054, 2178, 5185, 1 } },
          },
        },
        {
          id = "goDownFromTop",
          when = {
            { box = { 2110, 5054, 2178, 5185, 2 } },
          },
        },
        {
          id = "goUpToBraindeathToFinish",
          when = {
            { box = { 2110, 5054, 2178, 5185, 0 } },
          },
        },
        { id = "talkToPete", when = {} },
      },
      trackerValue = 18,
    },
  },
  spec = "1.0",
}
