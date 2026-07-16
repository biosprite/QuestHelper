return {
  id = "enlightened_journey",
  title = "Enlightened Journey",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ZEP_VAR" },
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
    },
    skills = {
      { level = 20, skill = "Firemaking" },
      { boostable = true, level = 30, skill = "Farming" },
      { boostable = true, level = 36, skill = "Crafting" },
    },
  },
  itemsRequired = {
    { id = 970, name = "Papyrus", quantity = 3 },
    { id = 1759, name = "Ball of wool" },
    { name = "Sack of potatoes (10)" },
    { id = 5418, name = "Empty sack", quantity = 8 },
    { id = 36, name = "Unlit candle" },
    { id = 1765, name = "Yellow dye" },
    { id = 1763, name = "Red dye" },
    { id = 950, name = "Silk", quantity = 10 },
    { id = 1923, name = "Bowl" },
    { id = 1511, name = "Logs", quantity = 10 },
    { id = 590, name = "Tinderbox" },
    { id = 5933, name = "Willow branches", quantity = 12 },
  },
  recommended = {
    items = {
      { name = "Draynor/Port Sarim teleport" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "2000 Crafting XP",
      "3000 Farming XP",
      "1500 Woodcutting XP",
      "4000 Firemaking XP",
      "1 x Bomber Jacket",
      "1 x Bomber Cap",
      "Access to the Hot Air Balloon transport system.",
      "Ability to make origami balloons.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 970, name = "Papyrus", quantity = 3 },
        { id = 1759, name = "Ball of wool" },
        { id = 36, name = "Unlit candle" },
        { name = "Sack of potatoes (10)" },
        { id = 5418, name = "Empty sack", quantity = 8 },
        { id = 1765, name = "Yellow dye" },
        { id = 1763, name = "Red dye" },
        { id = 950, name = "Silk", quantity = 10 },
        { id = 1923, name = "Bowl" },
      },
      steps = {
        "travelToEntrana",
        "talkToAuguste",
        "usePapyrusOnWool",
        "useCandleOnBalloon",
        "talkToAugusteAgain",
        "talkToAugusteWithPapyrus",
        "talkToAugusteAfterMob",
        "fillSacks",
        "talkToAugusteWithDye",
      },
      name = "Making a balloon",
    },
    {
      requirements = {
        { id = 5933, name = "Willow branches", quantity = 12 },
        { id = 1511, name = "Logs", quantity = 10 },
        { id = 590, name = "Tinderbox" },
      },
      steps = { "talkToAugusteWithBranches", "talkToAugusteWithLogsAndTinderbox", "doPuzzle", "talkToAugusteToFinish" },
      name = "Flying",
    },
  },
  stepDefs = {
    doPuzzle = { id = "doPuzzle", text = "Navigate the balloon." },
    fillSacks = {
      id = "fillSacks",
      highlights = {
        { coords = { 2817, 3342, 0 }, kind = "object", name = "SANDPIT" },
        { id = 5418, kind = "item" },
      },
      requires = {
        { id = 5418, name = "Empty sack", quantity = 8 },
      },
      text = "Fill your empty sacks on the sand pit south of Auguste.",
    },
    talkToAuguste = {
      id = "talkToAuguste",
      dialog = { "Yes! Sign me up.", "Umm, yes. What's your point?", "Yes." },
      highlights = {
        { coords = { 2809, 3354, 0 }, kind = "npc", name = "ZEP_PICCARD" },
      },
      requires = {
        { id = 970, name = "Papyrus", quantity = 3 },
        { id = 1759, name = "Ball of wool" },
      },
      text = "Talk to Auguste on Entrana 3 times.",
    },
    talkToAugusteAfterMob = {
      id = "talkToAugusteAfterMob",
      highlights = {
        { coords = { 2809, 3354, 0 }, kind = "npc", name = "ZEP_PICCARD" },
      },
      text = "Talk to Auguste after the flash mob.",
    },
    talkToAugusteAgain = {
      id = "talkToAugusteAgain",
      dialog = { "Yes, I have them here." },
      highlights = {
        { coords = { 2809, 3354, 0 }, kind = "npc", name = "ZEP_PICCARD" },
      },
      requires = {
        { id = 9934, name = "Origami balloon" },
      },
      text = "Talk to Auguste again.",
    },
    talkToAugusteToFinish = {
      id = "talkToAugusteToFinish",
      highlights = {
        { coords = { 2937, 3421, 0 }, kind = "npc", name = "ZEP_PICCARD" },
      },
      text = "Talk to Auguste in Taverley to finish the quest.",
    },
    talkToAugusteWithBranches = {
      id = "talkToAugusteWithBranches",
      highlights = {
        { coords = { 2807, 3356, 0 }, kind = "object", name = "ZEP_MULTI_BASKET_ENTRANA" },
        { id = 5933, kind = "item" },
      },
      requires = {
        { id = 5933, name = "Willow branches", quantity = 12 },
      },
      text = "Get 12 willow branches and use them to make the basket.",
    },
    talkToAugusteWithDye = {
      id = "talkToAugusteWithDye",
      dialog = { "Yes, I want to give you some items.", "Dye.", "Sandbags.", "Silk.", "Bowl." },
      highlights = {
        { coords = { 2809, 3354, 0 }, kind = "npc", name = "ZEP_PICCARD" },
      },
      requires = {
        { id = 9943, name = "Sandbag", quantity = 8 },
        { id = 950, name = "Silk", quantity = 10 },
        { id = 1763, name = "Red dye" },
        { id = 1765, name = "Yellow dye" },
        { id = 1923, name = "Bowl" },
      },
      text = "Give Auguste the sandbags, silk, dyes, and bowl.",
    },
    talkToAugusteWithLogsAndTinderbox = {
      id = "talkToAugusteWithLogsAndTinderbox",
      dialog = { "Okay." },
      highlights = {
        { coords = { 2809, 3354, 0 }, kind = "npc", name = "ZEP_PICCARD" },
      },
      requires = {
        { id = 1511, name = "Logs", quantity = 10 },
        { id = 590, name = "Tinderbox" },
      },
      text = "Talk to Auguste to fly.",
    },
    talkToAugusteWithPapyrus = {
      id = "talkToAugusteWithPapyrus",
      dialog = { "Yes, I have them here." },
      highlights = {
        { coords = { 2809, 3354, 0 }, kind = "npc", name = "ZEP_PICCARD" },
      },
      requires = {
        { id = 970, name = "Papyrus", quantity = 2 },
        { name = "Sack of potatoes (10)" },
      },
      text = "Talk to Auguste with 2 papyrus and a sack of potatoes.",
    },
    travelToEntrana = {
      id = "travelToEntrana",
      highlights = {
        { coords = { 3047, 3236, 0 }, kind = "npc", name = "SHIPMONK1_C" },
      },
      text = "Bank all weapons and armour you have, and go to Port Sarim to get a boat to Entrana.",
    },
    useCandleOnBalloon = {
      id = "useCandleOnBalloon",
      requires = {
        { id = 36, name = "Unlit candle" },
        { id = 9933, name = "Balloon structure" },
      },
      text = "Use a candle on the balloon.",
    },
    usePapyrusOnWool = {
      id = "usePapyrusOnWool",
      requires = {
        { id = 970, name = "Papyrus" },
        { id = 1759, name = "Ball of wool" },
      },
      text = "Use papyrus on a ball of wool.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToAuguste",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "travelToEntrana", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToAuguste",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "travelToEntrana", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToAuguste",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "travelToEntrana", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToAuguste",
          when = {
            { box = { 2798, 3327, 2878, 3394, 0 } },
          },
        },
        { id = "travelToEntrana", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToAugusteAgain",
          when = {
            { has = 9934 },
          },
        },
        {
          id = "useCandleOnBalloon",
          when = {
            { has = 9933 },
          },
        },
        { id = "usePapyrusOnWool", when = {} },
      },
      trackerValue = 20,
    },
    { id = "talkToAugusteWithPapyrus", trackerValue = 40 },
    { id = "talkToAugusteAfterMob", trackerValue = 60 },
    {
      rules = {
        {
          id = "talkToAugusteWithDye",
          when = {
            { eq = 1, varbit = "ZEP_SANDBAGS" },
          },
        },
        { id = "fillSacks", when = {} },
      },
      trackerValue = 70,
    },
    { id = "talkToAugusteWithBranches", trackerValue = 80 },
    {
      rules = {
        {
          id = "doPuzzle",
          when = {
            { widget = { "balloon controls" } },
          },
        },
        { id = "talkToAugusteWithLogsAndTinderbox", when = {} },
      },
      trackerValue = 90,
    },
    { id = "talkToAugusteToFinish", trackerValue = 100 },
  },
  spec = "1.0",
}
