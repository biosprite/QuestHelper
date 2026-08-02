return {
  id = "boricstaskiminiquest",
  title = "Boric's Task I (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Mining", level = 30, text = "30 Mining" },
    },
    quests = {
      { title = "What's Mine is Yours" },
    },
  },
  itemsRequired = {
    { id = 453, name = "30 coal" },
  },
  recommended = {
    items = {
      { name = "20 Agility" },
      { id = 8009, name = "Falador Teleport or activated Falador lodestone" },
    },
  },
  rewards = { other = { "1,500 Mining XP", "4,500 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11868",
      dialog = { "Do you have any Mining tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 17896, coords = { 1559, 5987, 0 }, kind = "npc", name = "Boric" },
        { coords = { 2958, 3443, 0 }, kind = "tile" },
      },
      info = { "Doric's hut is located North of the Falador Lodestone (lodestone: Falador)." },
      text = "Head down the stairs behind Doric's hut to speak to Boric. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11869",
      highlights = {
        { coords = { 2583, 3482, 0 }, kind = "tile" },
      },
      text = "Head to Seers' Village (lodestone: Seers' Village) coal truck mining site, west of McGrubor's Wood.",
      trackerValue = 1,
    },
    {
      id = "s11870",
      highlights = {
        { coords = { 2583, 3487, 0 }, kind = "tile" },
      },
      info = { "It does not need to be mined, it can be purchased off the Grand exchange. Make sure it isn't noted." },
      text = "Deposit 30 coal into the coal truck.",
      trackerValue = 2,
    },
    {
      id = "s11871",
      dialog = { "Yes." },
      highlights = {
        { id = 15947, coords = { 2575, 3479, 0 }, kind = "npc", name = "Dwarvern Miner" },
      },
      text = "Talk to the Dwarven Miner to the south. (Chat 1)",
      trackerValue = 3,
    },
    { id = "s11872", text = "Miniquest complete!", trackerValue = 4 },
  },
  spec = "1.0",
}
