return {
  id = "animal_magnetism",
  title = "Animal Magnetism",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ANMA_BASE_1" },
  requirements = {
    quests = {
      { title = "The Restless Ghost" },
      { title = "Ernest The Chicken" },
      { title = "Priest In Peril" },
    },
    skills = {
      { level = 18, skill = "Slayer" },
      { level = 19, skill = "Crafting" },
      { level = 30, skill = "Ranged" },
      { level = 35, skill = "Woodcutting" },
    },
  },
  itemsRequired = {
    { id = 1355, name = "Mithril Axe" },
    { id = 2351, name = "Iron Bar", quantity = 5 },
    { id = 552, name = "Ghostspeak amulet" },
    { id = 4278, name = "Ecto-token", quantity = 20 },
    { id = 2347, name = "Hammer" },
    { id = 1743, name = "Hard Leather" },
    { id = 1718, name = "Holy Symbol" },
    { id = 10496, name = "Polished Buttons" },
  },
  recommended = {
    items = {
      { name = "Teleport to Draynor", quantity = 5 },
      { id = 3867, name = "Teleport to Burthorpe" },
      { name = "Teleport to Port Phasmatys" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1000 Crafting XP",
      "1000 Fletching XP",
      "1000 Slayer XP",
      "2500 Woodcutting XP",
      "1 x Ava's Attractor",
      "Ability to purchase Ava's Devices",
    },
  },
  sections = {
    { steps = { "talkToAva" }, name = "Starting off" },
    {
      requirements = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 4278, name = "Ecto-token", quantity = 20 },
      },
      steps = {
        "talkToAlicesHusband",
        "talkToAlice",
        "talkToAlicesHusband2",
        "talkToAlice2",
        "talkToOldCrone",
        "giveAmuletToHusband",
        "talkToAlicesHusband3",
        "buyUndeadChickens",
        "giveChickensToAva",
      },
      name = "Undead Chickens",
    },
    {
      requirements = {
        { id = 2351, name = "Iron Bar", quantity = 5 },
        { id = 2347, name = "Hammer" },
      },
      steps = { "talkToWitch", "goToIronMine", "useHammerOnMagnet", "giveMagnetToAva" },
      name = "Magnet",
    },
    {
      requirements = {
        { id = 1355, name = "Mithril Axe" },
        { id = 10496, name = "Polished Buttons" },
        { id = 1743, name = "Hard Leather" },
        { id = 1718, name = "Holy Symbol" },
      },
      steps = {
        "attemptToCutTree",
        "talkToTurael",
        "cutTree",
        "giveTwigsToAva",
        "getNotesFromAva",
        "translateNotes",
        "giveNotesToAva",
        "buildPattern",
        "giveContainerToAva",
      },
      name = "Undead twigs",
    },
  },
  stepDefs = {
    attemptToCutTree = {
      id = "attemptToCutTree",
      highlights = {
        { kind = "npc", name = "NASTY_TREE_CHOPPABLE" },
      },
      requires = {
        { id = 1355, name = "Mithril Axe" },
      },
      text = "Try to chop an undead tree outside Draynor manor.",
    },
    buildPattern = {
      id = "buildPattern",
      requires = {
        { id = 10494, name = "A pattern" },
        { id = 1743, name = "Hard Leather" },
        { id = 10496, name = "Polished Buttons" },
      },
      text = "Combine Hard leather and Polished buttons with the pattern.",
    },
    buyUndeadChickens = {
      id = "buyUndeadChickens",
      dialog = { "Could I buy those chickens now, then?", "Could I buy 2 chickens?" },
      highlights = {
        { coords = { 3618, 3526, 0 }, kind = "npc", name = "ANMA_GHOST_FARMER_AMULET" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 4278, name = "Ecto-token", quantity = 20 },
      },
      text = "Buy two undead chickens from Malcolm. You can acquire ecto-tokens using the Ectofuntus to the east.",
    },
    cutTree = {
      id = "cutTree",
      highlights = {
        { kind = "npc", name = "NASTY_TREE_CHOPPABLE" },
      },
      requires = {
        { id = 10491, name = "Blessed axe" },
      },
      text = "Try to chop an undead tree outside Draynor manor with the Blessed axe until you receive undead twigs.",
    },
    getNotesFromAva = {
      id = "getNotesFromAva",
      highlights = {
        { coords = { 3093, 3357, 0 }, kind = "npc", name = "ANMA_ASSISTANT" },
      },
      text = "Talk to Ava to receive the research notes.",
    },
    giveAmuletToHusband = {
      id = "giveAmuletToHusband",
      dialog = { "Okay, you need it more than I do, I suppose." },
      highlights = {
        { coords = { 3618, 3526, 0 }, kind = "npc", name = "ANMA_GHOST_FARMER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
        { id = 10500, name = "Crone-made amulet" },
      },
      text = "Give the Crone-made amulet to Malcolm.",
    },
    giveChickensToAva = {
      id = "giveChickensToAva",
      highlights = {
        { coords = { 3093, 3357, 0 }, kind = "npc", name = "ANMA_ASSISTANT" },
      },
      requires = {
        { id = 1692, name = "Undead chicken", quantity = 2 },
      },
      text = "Give the two Undead chickens to Ava.",
    },
    giveContainerToAva = {
      id = "giveContainerToAva",
      highlights = {
        { coords = { 3093, 3357, 0 }, kind = "npc", name = "ANMA_ASSISTANT" },
      },
      requires = {
        { id = 10495, name = "A container" },
      },
      text = "Give Ava the container.",
    },
    giveMagnetToAva = {
      id = "giveMagnetToAva",
      highlights = {
        { coords = { 3093, 3357, 0 }, kind = "npc", name = "ANMA_ASSISTANT" },
      },
      requires = {
        { id = 10489, name = "Bar magnet" },
      },
      text = "Give the Bar magnet to Ava.",
    },
    giveNotesToAva = {
      id = "giveNotesToAva",
      highlights = {
        { coords = { 3093, 3357, 0 }, kind = "npc", name = "ANMA_ASSISTANT" },
      },
      requires = {
        { id = 10493, name = "Translated notes" },
      },
      text = "Give Ava the translated research notes.",
    },
    giveTwigsToAva = {
      id = "giveTwigsToAva",
      highlights = {
        { coords = { 3093, 3357, 0 }, kind = "npc", name = "ANMA_ASSISTANT" },
      },
      requires = {
        { id = 10490, name = "Undead twigs" },
      },
      text = "Give the Undead twigs to Ava.",
    },
    goToIronMine = {
      id = "goToIronMine",
      highlights = {
        { coords = { 2971, 3234, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { name = "Selected Iron" },
      },
      text = "Go to the iron mine in Rimmington northeast of the house portal.",
    },
    talkToAlice = {
      id = "talkToAlice",
      dialog = { "I'm here about a quest." },
      highlights = {
        { coords = { 3627, 3526, 0 }, kind = "npc", name = "FARMING_SHOPKEEPER_4" },
      },
      text = "Talk to Alice.",
    },
    talkToAlice2 = {
      id = "talkToAlice2",
      dialog = { "I'm here about a quest." },
      highlights = {
        { coords = { 3627, 3526, 0 }, kind = "npc", name = "FARMING_SHOPKEEPER_4" },
      },
      text = "Talk to Alice again.",
    },
    talkToAlicesHusband = {
      id = "talkToAlicesHusband",
      highlights = {
        { coords = { 3618, 3526, 0 }, kind = "npc", name = "ANMA_GHOST_FARMER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Malcolm at the farm west of the Ectofuntus.",
    },
    talkToAlicesHusband2 = {
      id = "talkToAlicesHusband2",
      highlights = {
        { coords = { 3618, 3526, 0 }, kind = "npc", name = "ANMA_GHOST_FARMER" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Malcolm again.",
    },
    talkToAlicesHusband3 = {
      id = "talkToAlicesHusband3",
      highlights = {
        { coords = { 3618, 3526, 0 }, kind = "npc", name = "ANMA_GHOST_FARMER_AMULET" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to Malcolm again to watch a cutscene.",
    },
    talkToAva = {
      id = "talkToAva",
      dialog = { "I would be happy to make your home a better place." },
      highlights = {
        { coords = { 3093, 3357, 0 }, kind = "npc", name = "ANMA_ASSISTANT" },
      },
      text = "Talk to Ava to begin the quest.",
    },
    talkToOldCrone = {
      id = "talkToOldCrone",
      dialog = { "I'm here about the farmers east of here." },
      highlights = {
        { coords = { 3461, 3558, 0 }, kind = "npc", name = "AHOY_CRONE" },
      },
      requires = {
        { id = 552, name = "Ghostspeak amulet" },
      },
      text = "Talk to the Old crone just east of the Slayer Tower twice.",
    },
    talkToTurael = {
      id = "talkToTurael",
      dialog = { "I'm here about a quest.", "Hello, I'm here about those trees again.", "I'd love one, thanks." },
      highlights = {
        { coords = { 2931, 3536, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1355, name = "Mithril Axe" },
        { id = 1718, name = "Holy Symbol" },
      },
      text = "Talk to Turael in Burthorpe twice, giving him the Mithril axe and Holy symbol.",
    },
    talkToWitch = {
      id = "talkToWitch",
      highlights = {
        { coords = { 3099, 3370, 0 }, kind = "npc", name = "ANMA_WITCH" },
      },
      requires = {
        { id = 2351, name = "Iron Bar", quantity = 5 },
      },
      text = "Talk to the witch in the manor twice.",
    },
    translateNotes = {
      id = "translateNotes",
      text = "Translate research notes by clicking on all the highlighted switches.",
    },
    useHammerOnMagnet = {
      id = "useHammerOnMagnet",
      requires = {
        { id = 2347, name = "Hammer" },
        { name = "Selected Iron" },
      },
      text = "While looking north, use the hammer on the Selected iron.",
    },
  },
  steps = {
    { id = "talkToAva", trackerValue = 0 },
    { id = "talkToAlicesHusband", trackerValue = 10 },
    { id = "talkToAlice", trackerValue = 20 },
    { id = "talkToAlicesHusband2", trackerValue = 30 },
    { id = "talkToAlice2", trackerValue = 40 },
    { id = "talkToAlicesHusband2", trackerValue = 50 },
    { id = "talkToAlice2", trackerValue = 60 },
    { id = "talkToOldCrone", trackerValue = 70 },
    { id = "talkToOldCrone", trackerValue = 73 },
    { id = "giveAmuletToHusband", trackerValue = 76 },
    { id = "talkToAlicesHusband3", trackerValue = 80 },
    { id = "talkToAlicesHusband3", trackerValue = 90 },
    {
      rules = {
        {
          id = "giveChickensToAva",
          when = {
            { has = 1692, quantity = 2 },
          },
        },
        { id = "buyUndeadChickens", when = {} },
      },
      trackerValue = 100,
    },
    {
      rules = {
        {
          id = "giveChickensToAva",
          when = {
            { has = 1692, quantity = 2 },
          },
        },
        { id = "buyUndeadChickens", when = {} },
      },
      trackerValue = 110,
    },
    { id = "talkToWitch", trackerValue = 120 },
    { id = "talkToWitch", trackerValue = 130 },
    {
      rules = {
        {
          id = "giveMagnetToAva",
          when = {
            { has = 10489 },
          },
        },
        {
          id = "useHammerOnMagnet",
          when = {
            { box = { 2971, 3234, 2987, 3248, 0 } },
          },
        },
        { id = "goToIronMine", when = {} },
      },
      trackerValue = 140,
    },
    { id = "attemptToCutTree", trackerValue = 150 },
    { id = "talkToTurael", trackerValue = 160 },
    { id = "talkToTurael", trackerValue = 170 },
    {
      rules = {
        {
          id = "giveTwigsToAva",
          when = {
            { has = 10490 },
          },
        },
        { id = "cutTree", when = {} },
      },
      trackerValue = 180,
    },
    { id = "getNotesFromAva", trackerValue = 190 },
    { id = "translateNotes", trackerValue = 200 },
    { id = "giveNotesToAva", trackerValue = 210 },
    { id = "buildPattern", trackerValue = 220 },
    { id = "giveContainerToAva", trackerValue = 230 },
  },
  spec = "1.0",
}
