return {
  id = "kilirow",
  title = "Kili Row",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 20, text = "20 Necromancy" },
    },
    quests = {
      { title = "Necromancy!" },
    },
    other = {
      { text = "Collect a set of necromancer robes from Sostratus" },
    },
  },
  itemsRequired = {
    {
      name = "2 regular ghostly ink for drawing glyphs, or having the required glyphs already drawn",
    },
    { name = "7 basic ghostly ink for drawing glyphs, or having the required glyphs already drawn" },
    {
      name = "4 light sources for rituals, or having them already set up (can be substituted with a pumpkin mask or its ensouled version)",
    },
  },
  recommended = {
    items = {
      {
        name = "11 more basic ghostly ink and bones for conducting a lesser communion ritual, if doing this instead of killing chickens and if not having already drawn the required glyphs",
      },
      {
        name = "Necromancy weapons for killing chickens, if doing this instead of a lesser communion ritual",
      },
    },
  },
  enemies = {
    { name = "5 chickens (level 1, optional; must be damaged with Necromancy)" },
  },
  rewards = {
    other = {
      "Access to lesser, regular and greater ensoul material rituals",
      "Ability to upgrade Death Skull and Deathwarden equipment to tier 20",
      "Ability to learn further equipment upgrades from Kili",
    },
  },
  steps = {
    {
      id = "s4249",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 30308, coords = { 1147, 1807, 0 }, kind = "npc", name = "Kili" },
      },
      text = "Talk to Kili by the anvils in north-eastern corner of the City of Um (lodestone: City of Um) (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s4250",
      text = "Go to the ritual site in the City of Um (lodestone: City of Um)",
      trackerValue = 1,
    },
    {
      id = "s4251",
      highlights = {
        { coords = { 1037, 1776, 0 }, kind = "tile" },
      },
      text = "Select the Lesser ensoul material (Kili Row) with the pedestal.",
      trackerValue = 2,
    },
    {
      id = "s4252",
      highlights = {
        { coords = { 1037, 1770, 0 }, kind = "tile" },
      },
      info = { "Requires Change I glyph which requires two inkwells of regular ghostly ink and one inkwell of basic ghostly ink to draw" },
      text = "Complete the ritual.",
      trackerValue = 3,
    },
    {
      id = "s4253",
      highlights = {
        { coords = { 1032, 1762, 0 }, kind = "tile" },
      },
      text = "Withdraw the output of the ritual from the ritual chest on the ritual site.",
      trackerValue = 4,
    },
    {
      id = "s4254",
      highlights = {
        { id = 30308, coords = { 1147, 1807, 0 }, kind = "npc", name = "Kili" },
      },
      text = "Go back to Kili to get a soul urn",
      trackerValue = 5,
    },
    {
      id = "s4255",
      text = "Kill five chickens using necromancy (Necromancy) anywhere OR go back to the ritual site and perform a lesser communion ritual",
      trackerValue = 6,
    },
    {
      id = "s4256",
      highlights = {
        { id = 30308, coords = { 1147, 1807, 0 }, kind = "npc", name = "Kili" },
      },
      text = "Talk to Kili",
      trackerValue = 7,
    },
    { id = "s4257", text = "Quest complete!", trackerValue = 8 },
  },
  spec = "1.0",
}
