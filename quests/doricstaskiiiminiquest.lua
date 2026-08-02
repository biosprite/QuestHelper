return {
  id = "doricstaskiiiminiquest",
  title = "Doric's Task III (miniquest)",
  members = false,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 30, text = "30 Smithing" },
    },
    quests = {
      { title = "Doric's Task II (miniquest)" },
      { title = "Doric's Task I (miniquest)" },
      { title = "What's Mine is Yours" },
      { title = "Death Plateau" },
    },
    other = {
      { text = "Ironmen: 30 Mining" },
    },
  },
  itemsRequired = {
    { id = 2359, name = "8 mithril bars" },
  },
  recommended = {
    items = {
      { name = "Activated Falador lodestone" },
    },
  },
  rewards = { other = { "750 Smithing XP", "2,250 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11900",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Speak to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11901",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      text = "Smith a mithril longsword +1 and a mithril warhammer +1.",
      trackerValue = 1,
    },
    {
      id = "s11902",
      highlights = {
        { id = 27541, coords = { 2955, 3513, 0 }, kind = "npc", name = "General Bentnoze" },
        { id = 27542, coords = { 2956, 3513, 0 }, kind = "npc", name = "General Wartface" },
      },
      text = "Head north to Goblin village and talk to either General Bentnoze or General Wartface twice in the building in the back.",
      trackerValue = 2,
    },
    { id = "s11903", text = "Miniquest complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
