return {
  id = "barbarian_training",
  title = "Barbarian Training",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "BRUT_BASE_1" },
  itemsRequired = {
    { name = "Any seed that can be planted directly" },
    { name = "Any sapling you can plant" },
    { id = 952, name = "Spade" },
    { name = "Any bow" },
    { id = 1521, name = "Oak logs" },
    { id = 590, name = "Tinderbox" },
    {
      name = "Any axe",
      oneOf = {
        { id = 1351, name = "Bronze hatchet" },
        { id = 1349, name = "Iron hatchet" },
        { id = 1353, name = "Steel hatchet" },
        { id = 1361, name = "Black hatchet" },
        { id = 1355, name = "Mithril hatchet" },
        { id = 1357, name = "Adamant hatchet" },
        { id = 1359, name = "Rune hatchet" },
        { id = 6739, name = "Dragon hatchet" },
        { id = 32645, name = "Crystal hatchet" },
        { id = 14108, name = "Sacred clay hatchet" },
        { id = 14100, name = "Volatile clay hatchet" },
        { id = 13661, name = "Inferno adze" },
      },
    },
    { id = 314, name = "Feathers" },
    { id = 946, name = "Knife" },
    { id = 2347, name = "Hammer" },
    { id = 2349, name = "Bronze bar", quantity = 2 },
    { id = 1511, name = "Logs", quantity = 3 },
    { id = 125, name = "Attack potion (2)" },
    { id = 11324, name = "Roe" },
    { id = 1540, name = "Anti-dragon shield or DFS" },
    { id = -1, name = "Combat gear", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 3867, name = "Games necklace", quantity = 5 },
      { id = 14763, name = "Catherby teleport for fishing" },
    },
  },
  rewards = { questPoints = 0, experience = {}, other = {} },
  sections = {
    {
      requirements = {
        { name = "Level 48 Fishing" },
        { name = "Level 15 Agility" },
        { name = "Level 15 Strength" },
        { id = 314, name = "Feathers" },
      },
      recommended = {
        { id = 3867, name = "Games necklace" },
        { id = 14763, name = "Catherby teleport for fishing" },
      },
      steps = { "talkToOttoAboutFishing", "searchBed", "catchFish", "talkToOttoAfterFish" },
      name = "Barbarian Fishing",
    },
    {
      requirements = {
        { name = "Druidic Ritual" },
        { name = "(TODO: finishedFishing — unimplemented step)" },
        { id = 125, name = "Attack potion (2)" },
        { id = 946, name = "Knife" },
        { id = 11323, name = "Barbarian rod" },
        { id = 314, name = "Feathers" },
      },
      steps = { "talkToOttoAboutHerblore", "fishForHerblore", "dissectFish", "useRoeOnAttackPotion", "talkToOttoAfterPotion" },
      name = "Barbarian Herblore",
    },
    {
      requirements = {
        { name = "Level 55 Fishing" },
        { name = "Level 15 Agility" },
        { name = "Level 35 Strength" },
      },
      steps = { "talkToOttoAboutBarehanded", "fishHarpoon", "talkToOttoAfterHarpoon" },
      name = "Barbarian Harpooning",
    },
    {
      requirements = {
        { name = "Any seed that can be planted directly" },
      },
      steps = { "talkToOttoAboutFarming", "plantSeed", "talkToOttoAfterPlantingSeed" },
      name = "Barbarian Planting",
    },
    {
      requirements = {
        { name = "(TODO: finishedSeedPlanting — unimplemented step)" },
        { name = "Level 15 Farming" },
        { name = "Any sapling you can plant" },
        { id = 952, name = "Spade" },
      },
      steps = { "talkToOttoAboutPots", "plantSapling", "talkToOttoAfterSmashingPot" },
      name = "Barb Plant Pot Smashing",
    },
    {
      requirements = {
        { name = "Level 35 Firemaking" },
        { name = "Level 11 Crafting" },
        { name = "Any bow" },
        { id = 1521, name = "Oak logs" },
      },
      steps = { "talkToOttoAboutBow", "lightLogWithBow", "talkToOttoAfterBow" },
      name = "Barbarian Firemaking",
    },
    {
      requirements = {
        { name = "Tai Bwo Wannai Trio" },
        { name = "(TODO: finishedHarpoon — unimplemented step)" },
        { name = "Level 5 Smithing" },
        { id = 2347, name = "Hammer" },
      },
      steps = {
        "talkToOttoAboutSpears",
        "makeBronzeSpear",
        "talkToOttoAfterBronzeSpear",
        "talkToOttoAboutHastae",
        "makeBronzeHasta",
        "talkToOttoAfterMakingHasta",
      },
      name = "Barbarian Smithing",
    },
    {
      requirements = {
        { name = "(TODO: finishedFiremaking — unimplemented step)" },
        { id = 1511, name = "Logs" },
        { id = 590, name = "Tinderbox" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 1540, name = "Anti-dragon shield or DFS" },
      },
      steps = {
        "talkToOttoAboutPyre",
        "enterWhirlpool",
        "goDownToBrutalGreen",
        "goUpToMithrilDragons",
        "killMithrilDragons",
        "pickupChewedBones",
        "useLogOnPyre",
        "talkToOttoAfterPyre",
      },
      name = "Barbarian Pyremaking",
    },
  },
  shared = {
    firemakingSteps = {
      rules = {
        {
          id = "talkToOttoAfterBow",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "lightLogWithBow",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutBow", when = {} },
      },
    },
    fishingSteps = {
      rules = {
        {
          id = "talkToOttoAfterFish",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "catchFish",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 11323 },
              },
            },
          },
        },
        {
          id = "searchBed",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutFishing", when = {} },
      },
    },
    harpoonSteps = {
      rules = {
        {
          id = "talkToOttoAfterHarpoon",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "fishHarpoon",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutBarehanded", when = {} },
      },
    },
    herbloreSteps = {
      rules = {
        {
          id = "talkToOttoAfterPotion",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useRoeOnAttackPotion",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 11324 },
              },
            },
          },
        },
        {
          id = "dissectFish",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "fishForHerblore",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 11323 },
              },
            },
          },
        },
        {
          id = "getBarbRodForHerblore",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutHerblore", when = {} },
      },
    },
    potSmashingSteps = {
      rules = {
        {
          id = "talkToOttoAfterSmashingPot",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "plantSapling",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutPots", when = {} },
      },
    },
    pyreSteps = {
      rules = {
        {
          id = "talkToOttoAfterPyre",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useLogOnPyre",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 11338 },
              },
            },
          },
        },
        {
          id = "pickupChewedBones",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { npc = 11338 },
              },
            },
          },
        },
        {
          id = "enterWhirlpool",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1762, 5359, 1769, 5364, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToMithrilDragons",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1734, 5318, 1800, 5400, 0 } },
              },
            },
          },
        },
        {
          id = "killMithrilDragons",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1734, 5318, 1800, 5400, 1 } },
              },
            },
          },
        },
        {
          id = "enterWhirlpool",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutPyre", when = {} },
      },
    },
    seedSteps = {
      rules = {
        {
          id = "talkToOttoAfterPlantingSeed",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "plantSeed",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutFarming", when = {} },
      },
    },
    spearAndHastaeSteps = {
      rules = {
        {
          id = "talkToOttoAfterMakingHasta",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "makeBronzeHasta",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "talkToOttoAboutHastae",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { ["goto"] = "spearSteps", when = {} },
      },
    },
    spearSteps = {
      rules = {
        {
          id = "talkToOttoAfterBronzeSpear",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "makeBronzeSpear",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToOttoAboutSpears", when = {} },
      },
    },
  },
  stepDefs = {
    catchFish = {
      id = "catchFish",
      highlights = {
        { coords = { 2500, 3510, 0 }, kind = "npc", name = "_0_39_54_BRUT_FISHING_SPOT" },
      },
      requires = {
        { id = 11323, name = "Barbarian rod" },
        { id = 314, name = "Feathers" },
      },
      text = "Fish from one of the fishing spots near Otto's hut.",
    },
    dissectFish = {
      id = "dissectFish",
      requires = {
        { id = 946, name = "Knife" },
        { name = "Leaping trout/salmon/sturgeon" },
      },
      text = "Dissect the fish with a knife until you get some roe.",
    },
    enterWhirlpool = {
      id = "enterWhirlpool",
      highlights = {
        { coords = { 2513, 3509, 0 }, kind = "object", name = "BRUT_WHIRLPOOL" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 1540, name = "Anti-dragon shield or DFS" },
      },
      text = "Jump into the whirlpool north of Otto. Be prepared to fight mithril dragons.",
    },
    fishForHerblore = {
      id = "fishForHerblore",
      highlights = {
        { coords = { 2500, 3510, 0 }, kind = "npc", name = "_0_39_54_BRUT_FISHING_SPOT" },
      },
      requires = {
        { id = 11323, name = "Barbarian rod" },
      },
      substeps = {
        { id = "getBarbRodForHerblore" },
      },
      text = "Fish from one of the fishing spots near Otto's hut.",
    },
    fishHarpoon = {
      id = "fishHarpoon",
      highlights = {
        { coords = { 2845, 3429, 0 }, kind = "npc", name = "_0_44_53_RAREFISH" },
      },
      text = "Fish in a fishing spot which requires a harpoon WITHOUT a harpoon.",
    },
    getBarbRodForHerblore = {
      id = "getBarbRodForHerblore",
      highlights = {
        { coords = { 2500, 3490, 0 }, kind = "object", name = "BRUT_BARBARIAN_BED" },
      },
      text = "Search the bed in Otto's hut.",
    },
    goDownToBrutalGreen = {
      id = "goDownToBrutalGreen",
      highlights = {
        { coords = { 1769, 5365, 1 }, kind = "object", name = "BRUT_STAIR_LRG_TOP" },
      },
      text = "Climb down the stairs. There are brutal green dragons there, so have antifire protection and Protect from Magic on!",
    },
    goUpToMithrilDragons = {
      id = "goUpToMithrilDragons",
      highlights = {
        { coords = { 1778, 5344, 0 }, kind = "object", name = "BRUT_CAVE_STAIRS_LOW" },
      },
      text = "Climb up the stairs to the south-east. Be ready to fight the mithril dragons!",
    },
    killMithrilDragons = {
      id = "killMithrilDragons",
      highlights = {
        { coords = { 1773, 5348, 1 }, kind = "npc", name = "BRUT_MITHRIL_DRAGON" },
      },
      text = "Kill mithril dragons until you get some chewed bones.",
    },
    lightLogWithBow = {
      id = "lightLogWithBow",
      requires = {
        { name = "Any bow" },
        { id = 1521, name = "Oak logs" },
      },
      text = "Use a bow on some oak logs to light it.",
    },
    makeBronzeHasta = {
      id = "makeBronzeHasta",
      highlights = {
        { coords = { 2502, 3485, 0 }, kind = "object", name = "BRUT_ANVIL" },
      },
      requires = {
        { id = 2349, name = "Bronze bar" },
        { id = 1511, name = "Logs" },
        { id = 2347, name = "Hammer" },
      },
      text = "Make a bronze hasta on the anvil south of Otto.",
    },
    makeBronzeSpear = {
      id = "makeBronzeSpear",
      highlights = {
        { coords = { 2502, 3485, 0 }, kind = "object", name = "BRUT_ANVIL" },
      },
      requires = {
        { id = 2349, name = "Bronze bar" },
        { id = 1511, name = "Logs" },
        { id = 2347, name = "Hammer" },
      },
      text = "Make a bronze spear on the anvil south of Otto.",
    },
    pickupChewedBones = {
      id = "pickupChewedBones",
      requires = {
        { id = 11338, name = "Chewed bones" },
      },
      text = "Pick up the chewed bones.",
    },
    plantSapling = {
      id = "plantSapling",
      requires = {
        { name = "Any sapling you can plant" },
        { id = 952, name = "Spade" },
      },
      text = "Plant a sapling in a tree or fruit tree patch.",
    },
    plantSeed = {
      id = "plantSeed",
      requires = {
        { name = "Any seed that can be planted directly", quantity = 9 },
      },
      text = "Plant a seed in a patch WITHOUT a dibber. This can fail, so bring multiple and preferably use cheap seeds.",
    },
    searchBed = {
      id = "searchBed",
      highlights = {
        { coords = { 2500, 3490, 0 }, kind = "object", name = "BRUT_BARBARIAN_BED" },
      },
      text = "Search the bed in Otto's hut.",
    },
    talkToOttoAboutBarehanded = {
      id = "talkToOttoAboutBarehanded",
      dialog = { "You think so?", "Please teach me of your cunning with harpoons." },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about barehand fishing.",
    },
    talkToOttoAboutBow = {
      id = "talkToOttoAboutBow",
      dialog = { "You think so?", "I'm ready for your firemaking wisdom. Please instruct me." },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about firemaking.",
    },
    talkToOttoAboutFarming = {
      id = "talkToOttoAboutFarming",
      dialog = { "You think so?", "How can I use my strength in the ways of agriculture?" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about farming.",
    },
    talkToOttoAboutFishing = {
      id = "talkToOttoAboutFishing",
      dialog = { "You think so?", "What can I learn about the use of a fishing rod?" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about fishing.",
    },
    talkToOttoAboutHastae = {
      id = "talkToOttoAboutHastae",
      dialog = { "Tell me more about the use of spears." },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about hastae.",
    },
    talkToOttoAboutHerblore = {
      id = "talkToOttoAboutHerblore",
      dialog = { "What was that secret knowledge of herblore we talked of?" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about herblore.",
    },
    talkToOttoAboutPots = {
      id = "talkToOttoAboutPots",
      dialog = { "Are there any other fist related farming activities I can learn?" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about advanced farming.",
    },
    talkToOttoAboutPyre = {
      id = "talkToOttoAboutPyre",
      dialog = { "I have completed firemaking with a bow. What follows this?" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about advanced firemaking.",
    },
    talkToOttoAboutSpears = {
      id = "talkToOttoAboutSpears",
      dialog = { "Tell me more about the use of spears." },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls about spears.",
    },
    talkToOttoAfterBow = {
      id = "talkToOttoAfterBow",
      dialog = { "I've set fire to logs with a bow!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Return to Otto in his hut north-west of Baxtorian Falls.",
    },
    talkToOttoAfterBronzeSpear = {
      id = "talkToOttoAfterBronzeSpear",
      dialog = { "I've created a spear!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls.",
    },
    talkToOttoAfterFish = {
      id = "talkToOttoAfterFish",
      dialog = { "I've fished with a barbarian rod!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Return to Otto and tell him about your success.",
    },
    talkToOttoAfterHarpoon = {
      id = "talkToOttoAfterHarpoon",
      dialog = { "Barbarian Outpost.", "I've fished with my hands!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Return to Otto in his hut north-west of Baxtorian Falls.",
    },
    talkToOttoAfterMakingHasta = {
      id = "talkToOttoAfterMakingHasta",
      dialog = { "I've created a hasta!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls.",
    },
    talkToOttoAfterPlantingSeed = {
      id = "talkToOttoAfterPlantingSeed",
      dialog = { "I've planted seeds with my fists!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Return to Otto in his hut north-west of Baxtorian Falls.",
    },
    talkToOttoAfterPotion = {
      id = "talkToOttoAfterPotion",
      dialog = { "I've made a barbarian potion!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      requires = {
        { id = 11431, name = "Attack mix (2)" },
      },
      text = "Talk to Otto in his hut north-west of Baxtorian Falls.",
    },
    talkToOttoAfterPyre = {
      id = "talkToOttoAfterPyre",
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Return to Otto and tell him about the succesful pyre-making.",
    },
    talkToOttoAfterSmashingPot = {
      id = "talkToOttoAfterSmashingPot",
      dialog = { "I've smashed a pot whilst farming!" },
      highlights = {
        { coords = { 2500, 3488, 0 }, kind = "npc", name = "BRUT_OTTO" },
      },
      text = "Return to Otto in his hut north-west of Baxtorian Falls.",
    },
    useLogOnPyre = {
      id = "useLogOnPyre",
      dialog = { "I've created a pyre ship!" },
      highlights = {
        { coords = { 2506, 3518, 0 }, kind = "object", name = "BRUT_BURNED_GROUND" },
      },
      requires = {
        { id = 1511, name = "Logs" },
        { id = 11338, name = "Chewed bones" },
        { id = 590, name = "Tinderbox" },
        { name = "Any axe" },
      },
      text = "Construct a pyre on the lake near Otto.",
    },
    useRoeOnAttackPotion = {
      id = "useRoeOnAttackPotion",
      requires = {
        { id = 11324, name = "Roe" },
        { id = 125, name = "Attack potion (2)" },
      },
      text = "Use roe on an attack potion (2).",
    },
  },
  steps = {
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 0,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 1,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 2,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 3,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 4,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 5,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 6,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 7,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 8,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 9,
    },
    {
      dialog = { "Let's talk about my training.", "I seek more knowledge." },
      rules = {
        {
          ["goto"] = "fishingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "herbloreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "harpoonSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "seedSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "potSmashingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "firemakingSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        {
          ["goto"] = "spearAndHastaeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "pyreSteps",
          when = {
            {
              ["not"] = { UNSUPPORTED = true },
            },
          },
        },
        { ["goto"] = "fishingSteps", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
