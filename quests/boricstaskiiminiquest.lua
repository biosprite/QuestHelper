return {
  id = "boricstaskiiminiquest",
  title = "Boric's Task II (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Mining", level = 40, text = "40 Mining" },
    },
    quests = {
      { title = "Boric's Task I (miniquest)" },
      { title = "What's Mine is Yours" },
    },
  },
  recommended = {
    items = {
      { id = 8009, name = "Falador Teleport or activated Falador lodestone" },
    },
  },
  enemies = {
    { name = "5 living rock brawlers (level 1)" },
  },
  rewards = { other = { "3,500 Mining XP", "10,500 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11873",
      dialog = { "Do you have any Mining tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 17896, coords = { 1559, 5987, 0 }, kind = "npc", name = "Boric" },
        { coords = { 2958, 3443, 0 }, kind = "tile" },
      },
      text = "Head down the stairs at Doric's workshop to speak to Boric. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11874",
      highlights = {
        { coords = { 3297, 3299, 0 }, kind = "tile" },
      },
      info = {
        "Multiple ores may need to be mined",
        "The brawler doesn't drop anything, but the mining sites list should show the location as completed",
      },
      text = "Head to Al Kharid (lodestone: Al Kharid) mine. Mine any ore until a living rock brawler spawns, then kill it.",
      trackerValue = 1,
    },
    {
      id = "s11875",
      highlights = {
        { coords = { 2700, 3332, 0 }, kind = "tile" },
      },
      info = { "The brawler doesn't drop anything, but the mining sites list should show the location as completed" },
      text = "Head to the north-east Ardougne (lodestone: Ardougne) mine (south-west of the Legends' Guild) and repeat.",
      trackerValue = 2,
    },
    {
      id = "s11876",
      highlights = {
        { coords = { 2732, 3224, 0 }, kind = "tile" },
      },
      info = { "The brawler doesn't drop anything, but the mining sites list should show the location as completed" },
      text = "Head to the north-west Brimhaven (lodestone: Karamja) mine and repeat",
      trackerValue = 3,
    },
    {
      id = "s16598",
      highlights = {
        { coords = { 3146, 3148, 0 }, kind = "tile" },
      },
      info = { "The brawler doesn't drop anything, but the mining sites list should show the location as completed" },
      text = "Head to the south-west Lumbridge (lodestone: Lumbridge) mine (located between the water altar and Wizard's Tower) and repeat",
      trackerValue = 4,
    },
    {
      id = "s16599",
      highlights = {
        { coords = { 3320, 2873, 0 }, kind = "tile" },
      },
      info = { "The brawler doesn't drop anything, but the mining sites list should show the location as completed" },
      text = "Head to the north-west Agility Pyramid mine and repeat.",
      trackerValue = 5,
    },
    {
      id = "s16600",
      highlights = {
        { id = 17896, coords = { 1559, 5987, 0 }, kind = "npc", name = "Boric" },
        { coords = { 2958, 3443, 0 }, kind = "tile" },
      },
      text = "Head back and talk to Boric.",
      trackerValue = 6,
    },
    { id = "s16601", text = "Miniquest Complete!", trackerValue = 7 },
  },
  spec = "1.0",
}
