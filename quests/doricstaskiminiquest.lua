return {
  id = "doricstaskiminiquest",
  title = "Doric's Task I (miniquest)",
  members = false,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 10, text = "10 Smithing" },
      { skill = "Mining", level = 10, text = "10 Mining" },
    },
    quests = {
      { title = "What's Mine is Yours" },
    },
  },
  itemsRequired = {
    { id = 2351, name = "4 iron bars or an iron full helm and 2 iron bars" },
  },
  recommended = {
    items = {
      { name = "Activated Falador lodestone" },
    },
  },
  rewards = { other = { "250 Smithing XP", "750 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11882",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Talk to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11883",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      info = {
        "It can not be purchased off the Grand Exchange or smithed on any other anvil but Doric's, however players can buy an unimproved iron full helm from the Grand Exchange and upgrade themselves to +1.",
      },
      text = "Smith an iron full helm +1",
      trackerValue = 1,
    },
    {
      id = "s11884",
      dialog = { "Doric sent me here with another delivery." },
      highlights = {
        { id = 6664, coords = { 3037, 3343, 0 }, kind = "npc", name = "Aksel" },
      },
      text = "Deliver it to Aksel at Artisans' Workshop. (Chat 1)",
      trackerValue = 2,
    },
    { id = "s11885", text = "Miniquest complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
