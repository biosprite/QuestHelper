return {
  id = "runemythos",
  title = "Rune Mythos",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 24, text = "24 Necromancy" },
    },
  },
  itemsRequired = {
    { name = "200 noted pure essence (will be given to you)" },
    { id = 55235, name = "8 basic ghostly ink (will be given to you)" },
    { id = 55595, name = "4 regular ghostly ink (will be given to you)" },
  },
  rewards = {
    other = {
      "1,500 Necromancy XP lamp",
      "250 Runecrafting XP lamp",
      "Access to lesser, regular and greater essence rituals",
      "Access to necromancy runecrafting",
      "Access to necromancy incantations",
      "City of Um Teleport incantation",
      "Lesser Bone Shield incantation",
    },
  },
  steps = {
    {
      id = "s7276",
      dialog = { "Yes.", "[Accept Quest]", "I'm good. What's next?" },
      highlights = {
        { id = 50000, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer (Um)" },
      },
      text = "Talk to Malignius Mortifer next to the ritual site. (Chat 1-OK-4)",
      trackerValue = 0,
    },
    {
      id = "s7277",
      highlights = {
        { coords = { 1037, 1776, 0 }, kind = "tile" },
        { coords = { 1037, 1770, 0 }, kind = "tile" },
        { coords = { 1032, 1762, 0 }, kind = "tile" },
      },
      info = {
        "Malignius Mortifer will give you eight basic ghostly ink, four regular ghostly ink, and 200 pure essence for the ritual.",
        "You need two Elemental I glyphs, two Change I glyphs, and four candles.",
      },
      text = "Perform a lesser essence ritual and collect impure essence from the ritual chest.",
      trackerValue = 1,
    },
    {
      id = "s7278",
      highlights = {
        { coords = { 1163, 1820, 0 }, kind = "tile" },
      },
      text = "Head to north-eastern area of the city and enter through the dark portal with some *unnoted* impure essence.",
      trackerValue = 2,
    },
    {
      id = "s7279",
      highlights = {
        { id = 30254, coords = { 1314, 1969, 0 }, kind = "npc", name = "Rasial, the First Necromancer" },
      },
      info = { "Make sure to actually talk to him after his initial message, otherwise the quest will not progress." },
      text = "Attempt to make some spirit runes and interact with Rasial, the First Necromancer.",
      trackerValue = 3,
    },
    {
      id = "s7280",
      highlights = {
        { coords = { 1313, 1971, 0 }, kind = "tile" },
        { coords = { 1314, 1971, 0 }, kind = "tile" },
        { coords = { 1314, 1970, 0 }, kind = "tile" },
        { coords = { 1315, 1970, 0 }, kind = "tile" },
        { coords = { 1315, 1971, 0 }, kind = "tile" },
      },
      text = "Craft your runes.",
      trackerValue = 4,
    },
    {
      id = "s7281",
      dialog = { "Yes." },
      highlights = {
        { id = 50000, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer (Um)" },
      },
      text = "Head back to Malignius. (Chat 1)",
      trackerValue = 5,
    },
    { id = "s7282", text = "Quest complete!", trackerValue = 6 },
  },
  spec = "1.0",
}
