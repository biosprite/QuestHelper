return {
  id = "doricstaskviiiminiquest",
  title = "Doric's Task VIII (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 70, text = "70 Smithing" },
    },
    quests = {
      { title = "Doric's Task VII (miniquest)" },
      { title = "Doric's Task VI (miniquest)" },
      { title = "Doric's Task V (miniquest)" },
      { title = "Doric's Task IV (miniquest)" },
      { title = "Doric's Task III (miniquest)" },
    },
    other = {
      { text = "Ironmen: 70 Mining" },
    },
  },
  itemsRequired = {
    { name = "two backpack spaces" },
    { id = 44840, name = "20 necronium bars" },
  },
  recommended = {
    items = {
      { id = 8009, name = "Falador Teleport or activated Falador lodestone" },
    },
  },
  rewards = { other = { "20,000 Smithing XP", "60,000 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11941",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]", "I'm sure it will be fine." },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      info = { "You should now have a weapons crate." },
      text = "Speak to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK-1)",
      trackerValue = 0,
    },
    {
      id = "s11942",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      text = "Smith 5 necronium 2h greataxes on any anvil.",
      trackerValue = 1,
    },
    {
      id = "s11943",
      dialog = { "Yes." },
      text = "*Left-click* add items to the weapons crate. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s11944",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2944, 3329, 0 }, kind = "tile" },
      },
      text = "Head to the Gem Store in Falador (lodestone: Falador) and investigate the tree stump, just south. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s11945",
      highlights = {
        { coords = { 2944, 3329, 0 }, kind = "tile" },
      },
      text = "Watch the cutscene and investigate the tree stump again.",
      trackerValue = 4,
    },
    { id = "s11946", text = "Miniquest complete!", trackerValue = 5 },
  },
  spec = "1.0",
}
