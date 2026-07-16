return {
  id = "duckquest",
  title = "Duck Quest",
  members = false,
  questPoints = 1,
  itemsRequired = {
    { id = 49318, name = "1 Duck Food" },
    { id = 227, name = "1 Vial of Water" },
  },
  recommended = {
    items = {
      { name = "Activated Draynor Lodestone" },
      { name = "Activated Varrock Lodestone" },
    },
  },
  rewards = {
    other = {
      "500 Herblore experience as a lamp",
      "Duckling pet",
      "Access to Paddlington via Monty the rubber duckie or Waddle Willow",
      "2 Treasure Hunter keys (Ironman accounts will not receive these)",
    },
  },
  steps = {
    {
      id = "s11060",
      dialog = { "Accept Quest", "Any option" },
      highlights = {
        { coords = { 3086, 3224, 0 }, kind = "tile" },
      },
      text = "Head south of the bank in Draynor Village (lodestone: Draynor) and fish the fishing spot?. (Chat OK-~)",
      trackerValue = 0,
    },
    {
      id = "s11061",
      highlights = {
        { coords = { 3102, 3212, 0 }, kind = "tile" },
      },
      text = "Pick up the nest debris just north of the bridge leading to the Wizards' Tower.",
      trackerValue = 1,
    },
    {
      id = "s11062",
      highlights = {
        { coords = { 3115, 3206, 0 }, kind = "tile" },
        { coords = { 3124, 3197, 0 }, kind = "tile" },
        { coords = { 3134, 3194, 0 }, kind = "tile" },
        { coords = { 3145, 3196, 0 }, kind = "tile" },
        { coords = { 3170, 3195, 0 }, kind = "tile" },
        { coords = { 3181, 3196, 0 }, kind = "tile" },
        { coords = { 3237, 3193, 0 }, kind = "tile" },
        { coords = { 3229, 3232, 0 }, kind = "tile" },
        { coords = { 3209, 3260, 0 }, kind = "tile" },
        { coords = { 3199, 3279, 0 }, kind = "tile" },
        { coords = { 3189, 3283, 0 }, kind = "tile" },
        { coords = { 3172, 3286, 0 }, kind = "tile" },
        { coords = { 3165, 3294, 0 }, kind = "tile" },
        { coords = { 3172, 3304, 0 }, kind = "tile" },
        { coords = { 3176, 3318, 0 }, kind = "tile" },
        { coords = { 3177, 3337, 0 }, kind = "tile" },
        { coords = { 3175, 3358, 0 }, kind = "tile" },
        { coords = { 3163, 3357, 0 }, kind = "tile" },
        { coords = { 3160, 3359, 0 }, kind = "tile" },
      },
      text = "Continue picking it up south-east along the coast, east through the swamp, when you reach the graveyard head north past the Lumbridge castle (lodestone: Lumbridge) towards Fred the Farmer's house (through Lumbridge (lodestone: Lumbridge) market), north over the bridge, then just west near the Waddle Willow tree.",
      trackerValue = 2,
    },
    {
      id = "s11063",
      dialog = { "What are you up to at the moment?", "What's the language? (Continue Quest)" },
      highlights = {
        { id = 31814, coords = { 3160, 3356, 0 }, kind = "npc", name = "Breadstix" },
      },
      text = "Talk to Breadstix. (Chat 2-2)",
      trackerValue = 3,
    },
    {
      id = "s11064",
      highlights = {
        { coords = { 2995, 3359, 0 }, kind = "tile" },
      },
      info = {
        "Duck food can be found south of Falador (lodestone: Falador) Park; behind and southeast of the house with the cooking spot.",
      },
      text = "Use duck food on a vial of water to make a duckspeak potion.",
      trackerValue = 4,
    },
    {
      id = "s11065",
      highlights = {
        { id = 31814, coords = { 3160, 3356, 0 }, kind = "npc", name = "Breadstix" },
      },
      text = "Talk to Breadstix again.",
      trackerValue = 5,
    },
    { id = "s11066", dialog = { "Yes." }, text = "Drink the potion. (Chat 1)", trackerValue = 6 },
    {
      id = "s11067",
      dialog = { "Okay - I'll start the Inducktion." },
      highlights = {
        { id = 31815, coords = { 2281, 1625, 0 }, kind = "npc", name = "Jemima" },
      },
      text = "Talk to Jemima. (Chat 3)",
      trackerValue = 7,
    },
    {
      id = "s11068",
      dialog = { "Yes." },
      highlights = {
        { id = 31816, coords = { 2279, 1625, 0 }, kind = "npc", name = "Invigilatoad" },
      },
      text = "Talk to Invigilatoad. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s11069",
      highlights = {
        { coords = { 2281, 1619, 0 }, kind = "tile" },
        { coords = { 2274, 1613, 0 }, kind = "tile" },
        { coords = { 2260, 1619, 0 }, kind = "tile" },
        { coords = { 2247, 1632, 0 }, kind = "tile" },
        { coords = { 2251, 1642, 0 }, kind = "tile" },
        { coords = { 2251, 1630, 0 }, kind = "tile" },
      },
      text = "Eat each of the six peas. They are indicated as red dots on the minimap.",
      trackerValue = 9,
    },
    {
      id = "s11070",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2279, 1625, 0 }, kind = "tile" },
      },
      text = "Talk to Invigilatoad again. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s11071",
      highlights = {
        { coords = { 2261, 1646, 0 }, kind = "tile" },
      },
      text = "Sit down at the relaxing spot at the end of the path to the west.",
      trackerValue = 11,
    },
    {
      id = "s11072",
      highlights = {
        { id = 31832, coords = { 2267, 1646, 0 }, kind = "npc", name = "Paddlington Badger" },
      },
      text = "Talk to Paddlington Badger on the west edge of the sanctuary.",
      trackerValue = 12,
    },
    {
      id = "s11073",
      highlights = {
        { coords = { 2287, 1642, 0 }, kind = "tile" },
      },
      text = "Interact with the floor button on the east side of the sanctuary.",
      trackerValue = 13,
    },
    {
      id = "s11074",
      dialog = { "Something might happen?" },
      highlights = {
        { coords = { 2266, 1631, 0 }, kind = "tile" },
      },
      text = "Press the floor button south from Paddlington badger. (Chat 4)",
      trackerValue = 14,
    },
    {
      id = "s11075",
      highlights = {
        { coords = { 2287, 1642, 0 }, kind = "tile" },
      },
      text = "Press the floor button on the east side of the sanctuary.",
      trackerValue = 15,
    },
    {
      id = "s11076",
      highlights = {
        { coords = { 2288, 1645, 0 }, kind = "tile" },
      },
      text = "Interact with the tree bud directly north of the east button.",
      trackerValue = 16,
    },
    {
      id = "s11077",
      highlights = {
        { coords = { 2278, 1654, 0 }, kind = "tile" },
      },
      text = "Interact with the toad statue twice.",
      trackerValue = 17,
    },
    {
      id = "s11078",
      highlights = {
        { id = 31824, coords = { 2275, 1644, 1 }, kind = "npc", name = "Duckling's dad" },
        { id = 31823, coords = { 2277, 1644, 1 }, kind = "npc", name = "Duckling's mum" },
      },
      text = "Talk to duckling's dad or mum.",
      trackerValue = 18,
    },
    { id = "s11079", text = "Quest complete!", trackerValue = 19 },
  },
  spec = "1.0",
}
