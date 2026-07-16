return {
  id = "dimensionofdisastercoinoftherealm",
  title = "Dimension of Disaster: Coin of the Realm",
  members = true,
  questPoints = 1,
  itemsRequired = {
    { id = 995, name = "1 coin" },
  },
  rewards = {
    other = {
      "10 silver pennies in Aris' reward shop",
      "Ability to replay Dimension of Disaster",
      "Ability to wear cosmetic overrides in New Varrock",
    },
  },
  steps = {
    {
      id = "s2076",
      dialog = {
        "Dimension of Disaster.",
        "Accept Quest",
        "Here's the coin. Tell my fortune.",
        "What do you see?",
        "Any option",
        "Any option",
        "Any option",
        "Any option",
        "Dimension of Disaster.",
        "Accept Quest",
        "Here's the coin. Tell my fortune.",
        "Ugh, we've been through this already.",
      },
      highlights = {
        { id = 26831, coords = { 3201, 3424, 0 }, kind = "npc", name = "Aris" },
      },
      info = { "If this is a replay, skip to step(8){step 8}" },
      text = "Talk to Aris. (Chat 1-OK-1-1-~-~-~-~)",
      trackerValue = 0,
    },
    { id = "s2077", text = 'Investigate coin, choose "Flip".', trackerValue = 1 },
    {
      id = "s2078",
      dialog = { "Dimension of Disaster.", "Any option", "Dimension of Disaster.", "Skip it." },
      highlights = {
        { id = 26831, coords = { 3201, 3424, 0 }, kind = "npc", name = "Aris" },
      },
      text = "Talk to Aris. (Chat 1-~)",
      trackerValue = 2,
    },
    {
      id = "s2079",
      highlights = {
        { coords = { 3210, 3427, 0 }, kind = "tile" },
      },
      text = "Use Double-headed coin on fountain (at Varrock (lodestone: Varrock) Square).",
      trackerValue = 3,
    },
    {
      id = "s2080",
      highlights = {
        { coords = { 3211, 3429, 0 }, kind = "tile" },
        { coords = { 3211, 3428, 0 }, kind = "tile" },
        { coords = { 3212, 3428, 0 }, kind = "tile" },
        { coords = { 3212, 3429, 0 }, kind = "tile" },
      },
      text = "Enter dimensional portal.",
      trackerValue = 4,
    },
    {
      id = "s2081",
      dialog = { "Get to the point." },
      highlights = {
        { id = 20908, coords = { 3724, 9055, 0 }, kind = "npc", name = "Image of Zemouregal" },
      },
      text = "Talk to the Image of Zemouregal. (Chat 3)",
      trackerValue = 5,
    },
    { id = "s2082", text = "Subquest complete!", trackerValue = 6 },
    {
      id = "s2083",
      dialog = { "Dimension of Disaster.", "Accept Quest", "Here's the coin. Tell my fortune.", "Ugh, we've been through this already." },
      highlights = {
        { id = 26831, coords = { 3201, 3424, 0 }, kind = "npc", name = "Aris" },
      },
      text = "Talk to Aris. (Chat 1-OK-1-1)",
      trackerValue = 7,
    },
    { id = "s2084", text = 'Investigate coin, choose "Flip".', trackerValue = 8 },
    {
      id = "s2085",
      highlights = {
        { id = 26831, coords = { 3201, 3424, 0 }, kind = "npc", name = "Aris" },
      },
      text = "Talk to Aris. (Chat 1-2)",
      trackerValue = 9,
    },
    {
      id = "s19250",
      highlights = {
        { coords = { 3210, 3427, 0 }, kind = "tile" },
      },
      text = "Use Double-headed coin on fountain (at Varrock (lodestone: Varrock) Square).",
      trackerValue = 10,
    },
    {
      id = "s19251",
      highlights = {
        { coords = { 3211, 3429, 0 }, kind = "tile" },
        { coords = { 3211, 3428, 0 }, kind = "tile" },
        { coords = { 3212, 3428, 0 }, kind = "tile" },
        { coords = { 3212, 3429, 0 }, kind = "tile" },
      },
      text = "Enter dimensional portal.",
      trackerValue = 11,
    },
    {
      id = "s19252",
      highlights = {
        { id = 20908, coords = { 3724, 9055, 0 }, kind = "npc", name = "Image of Zemouregal" },
      },
      text = "Talk to the Image of Zemouregal. (Chat 3)",
      trackerValue = 12,
    },
    { id = "s19253", text = "Subquest replayed!", trackerValue = 13 },
  },
  spec = "1.0",
}
