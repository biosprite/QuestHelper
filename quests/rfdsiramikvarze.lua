return {
  id = "r_f_d_sir_amik_varze",
  title = "R F D Sir Amik Varze",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "_100_OGRE" },
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
      { text = "(VarplayerRequirement — unsupported)" },
    },
    quests = {
      { title = "Family Crest" },
      { title = "Heroes Quest" },
      { title = "Shilo Village" },
      { title = "Underground Pass" },
      { title = "Waterfall Quest" },
    },
  },
  itemsRequired = {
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
    { name = "Machete and Radimus notes" },
    { id = 772, name = "Dramen/lunar staff" },
    { id = 2138, name = "Raw chicken" },
    { id = 1927, name = "Bucket of milk" },
    { id = 2130, name = "Pot of cream" },
    { id = 7468, name = "Pot of cornflour" },
    { id = 771, name = "Dramen branch" },
    { id = 7465, name = "Vanilla pod" },
    { id = 233, name = "Pestle and mortar" },
    { id = 1580, name = "Ice gloves or smiths gloves(i)" },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { id = 1540, name = "Anti-dragon shield" },
      { id = 2458, name = "Antifire potion" },
      { name = "Draynor Village teleport" },
      { id = 14756, name = "Lumbridge Teleport" },
    },
  },
  enemies = {
    { name = "Evil Chicken (level 19)" },
    { name = "Black dragon (level 227) (Can be safespotted)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "4000 Cooking XP",
      "4000 Hitpoints XP",
      "Access to the Evil Chickens Lair",
      "Further access to the Culinaromancer's Chest",
    },
  },
  sections = {
    {
      requirements = {
        { name = "Draynor Village teleport" },
      },
      steps = { "inspectAmik", "talkToCook", "talkToWom" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 772, name = "Dramen/lunar staff" },
        { id = 2138, name = "Raw chicken" },
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 1540, name = "Anti-dragon shield" },
        { id = 2458, name = "Antifire potion" },
      },
      steps = {
        "enterZanaris",
        "useChickenOnShrine",
        "killEvilChicken",
        "pickUpEgg",
        "killBlackDragon",
        "pickUpToken",
      },
      name = "Get token and egg",
    },
    {
      requirements = {
        { id = 1927, name = "Bucket of milk" },
        { id = 2130, name = "Pot of cream" },
        { id = 7470, name = "Cornflour mixture" },
        { id = 233, name = "Pestle and mortar" },
        { id = 771, name = "Dramen branch" },
        { id = 7465, name = "Vanilla pod" },
        { name = "Evil chickens egg" },
        { id = 7478, name = "Dragon token" },
        { name = "Ice gloves or smiths gloves(i)" },
      },
      recommended = {
        { name = "Lumbridge Teleport" },
      },
      steps = {
        "useMilkOnCream",
        "useCornflourOnMilky",
        "addPodToCornflourMixture",
        "useEggOnBrulee",
        "grindBranch",
        "useCinnamonOnBrulee",
        "rubToken",
        "useBruleeOnVarze",
      },
      name = "Making the brulee",
    },
  },
  shared = {
    makeBrulee = {
      rules = {
        {
          id = "rubToken",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useCinnamonOnBrulee",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 7472 },
              },
            },
          },
        },
        {
          id = "grindBranch",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useEggOnBrulee",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "addPodToCornflourMixture",
          when = {
            { has = 7470 },
          },
        },
        {
          id = "useCornflourOnMilky",
          when = {
            { has = 7471 },
          },
        },
        { id = "useMilkOnCream", when = {} },
      },
    },
    tokenAndEggSteps = {
      rules = {
        {
          id = "pickUpToken",
          when = {
            { npc = 7478 },
          },
        },
        {
          id = "killBlackDragon",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2430, 4355, 2492, 4407, 0 } },
              },
            },
          },
        },
        {
          id = "pickUpEgg",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killEvilChicken",
          when = {
            { box = { 2430, 4355, 2492, 4407, 0 } },
          },
        },
        {
          id = "useChickenOnShrine",
          when = {
            { box = { 2368, 4353, 2495, 4479, 0 } },
          },
        },
        { id = "enterZanaris", when = {} },
      },
    },
  },
  stepDefs = {
    addPodToCornflourMixture = {
      id = "addPodToCornflourMixture",
      requires = {
        { id = 7465, name = "Vanilla pod" },
        { id = 7470, name = "Cornflour mixture" },
      },
      text = "Add a vanilla pod to the cornflour mixture.",
    },
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect Sir Amik Varze in Lumbridge Castle.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3207, 3217, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOOR" },
      },
      requires = {
        { id = 7476, name = "Brulee supreme" },
      },
      text = "Go give the Brulee to Sir Amik Varze to finish the quest.",
    },
    enterKitchen = {
      id = "enterKitchen",
      highlights = {
        { coords = { 1861, 5316, 0 }, kind = "object", name = "HUNDRED_PORTAL_DOOR1" },
      },
      text = "Talk to the Lumbridge Cook.",
    },
    enterZanaris = {
      id = "enterZanaris",
      requires = {
        { id = 772, name = "Dramen/lunar staff" },
      },
      text = "Travel to Zanaris.",
    },
    grindBranch = {
      id = "grindBranch",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 771, name = "Dramen branch" },
      },
      text = "Use a pestle and mortar on the dramen branch.",
    },
    inspectAmik = {
      id = "inspectAmik",
      highlights = {
        { coords = { 1865, 5321, 0 }, kind = "object", name = "HUNDRED_VARZE_BASE" },
      },
      substeps = {
        { id = "enterDiningRoom" },
      },
      text = "Inspect Sir Amik Varze.",
    },
    killBlackDragon = {
      id = "killBlackDragon",
      highlights = {
        { coords = { 2461, 4367, 0 }, kind = "npc", name = "BLACK_DRAGON" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
        { id = 1540, name = "Anti-dragon shield" },
      },
      text = "Kill a black dragon.",
    },
    killEvilChicken = {
      id = "killEvilChicken",
      highlights = {
        { coords = { 2455, 4399, 0 }, kind = "npc", name = "CHICKENQUEST_EVIL_CHICKEN" },
      },
      text = "Kill the Evil Chicken in the north of the range. Pray protect from magic against it.",
    },
    pickUpEgg = {
      id = "pickUpEgg",
      requires = {
        { name = "Evil chickens egg" },
      },
      text = "Pick up the evil chicken egg.",
    },
    pickUpToken = {
      id = "pickUpToken",
      requires = {
        { id = 7478, name = "Dragon token" },
      },
      text = "Pick up the dragon token.",
    },
    rubToken = {
      id = "rubToken",
      dialog = { "Please flambe this creme brulee for me." },
      requires = {
        { id = 7478, name = "Dragon token" },
        { name = "Brulee" },
        { name = "Ice gloves or smiths gloves(i)" },
      },
      text = "Equip your Ice Gloves and rub the dragon token in Lumbridge or Zanaris. Ask the fairy dragon to cook your brulee.",
    },
    talkToCook = {
      id = "talkToCook",
      dialog = { "More...", "Protecting Sir Amik Varze" },
      highlights = {
        { coords = { 3209, 3215, 0 }, kind = "npc", name = "COOK" },
      },
      substeps = {
        { id = "enterKitchen" },
      },
      text = "Talk to the Lumbridge Cook and ask him all the options about Sir Amik Varze.",
    },
    talkToWom = {
      id = "talkToWom",
      dialog = {
        "Draynor Village",
        "I'd just like to ask you something.",
        "Strange beasts",
        "The Evil Chicken",
      },
      highlights = {
        { coords = { 3088, 3255, 0 }, kind = "npc", name = "WISE_OLD_MAN" },
      },
      text = "Talk to the Wise Old Man in Draynor Village about strange beasts and the Evil Chicken.",
    },
    useBruleeOnVarze = {
      id = "useBruleeOnVarze",
      highlights = {
        { coords = { 1865, 5321, 0 }, kind = "object", name = "HUNDRED_VARZE_BASE" },
        { id = 7476, kind = "item" },
      },
      requires = {
        { id = 7476, name = "Brulee supreme" },
      },
      substeps = {
        { id = "enterDiningRoomAgain" },
      },
      text = "Give the Brulee to Sir Amik Varze to finish the quest.",
    },
    useChickenOnShrine = {
      id = "useChickenOnShrine",
      highlights = {
        { coords = { 2453, 4477, 0 }, kind = "object", name = "FAIRY_CHICKEN_SHRINE" },
        { id = 2138, kind = "item" },
      },
      requires = {
        { id = 2138, name = "Raw chicken" },
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Use a raw chicken on the Chicken Shrine in the north east of Zanaris.",
    },
    useCinnamonOnBrulee = {
      id = "useCinnamonOnBrulee",
      requires = {
        { id = 7472, name = "Cinnamon" },
        { name = "Brulee" },
      },
      text = "Use the cinnamon on the brulee.",
    },
    useCornflourOnMilky = {
      id = "useCornflourOnMilky",
      requires = {
        { id = 7468, name = "Pot of cornflour" },
        { id = 7471, name = "Milky mixture" },
      },
      text = "Use cornflour on the milky mixture.",
    },
    useEggOnBrulee = {
      id = "useEggOnBrulee",
      requires = {
        { name = "Evil chickens egg" },
        { name = "Brulee" },
        { id = 233, name = "Pestle and mortar" },
      },
      text = "Use the evil chickens egg on the brulee.",
    },
    useMilkOnCream = {
      id = "useMilkOnCream",
      requires = {
        { id = 1927, name = "Bucket of milk" },
        { id = 2130, name = "Pot of cream" },
      },
      text = "Use a bucket of milk on a pot of cream.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "inspectAmik",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoom", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "enterKitchen",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "talkToCook", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "useBruleeOnVarze",
          when = {
            {
              all = {
                { box = { 1856, 5313, 1870, 5333, 0 } },
                { has = 7476 },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            { has = 7476 },
          },
        },
        {
          ["goto"] = "makeBrulee",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = { 7478, 7476 } },
              },
            },
          },
        },
        {
          ["goto"] = "tokenAndEggSteps",
          when = {
            { gte = 1, varbit = "CHICKENQUEST_WOM_WARNING" },
          },
        },
        { id = "talkToWom", when = {} },
      },
      trackerValue = 10,
    },
  },
  spec = "1.0",
}
