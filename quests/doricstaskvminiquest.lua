return {
  id = "doricstaskvminiquest",
  title = "Doric's Task V (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 50, text = "50 Smithing" },
    },
    quests = {
      { title = "Doric's Task IV (miniquest)" },
      { title = "Doric's Task III (miniquest)" },
      { title = "Doric's Task II (miniquest)" },
      { title = "Doric's Task I (miniquest)" },
      { title = "What's Mine is Yours" },
      { title = "Death Plateau" },
    },
    other = {
      { text = "Ironmen: 50 Mining" },
    },
  },
  itemsRequired = {
    { id = 2363, name = "12 rune bars" },
    {
      oneOf = { { id = 2353, name = "steel bars", quantity = 20 }, { id = 45462, name = "steel platebodies", quantity = 4 } },
      name = "20 steel bars or 4 steel platebodies",
    },
  },
  recommended = {
    items = {
      { id = 8009, name = "Falador Teleport or activated Falador lodestone" },
      {
        id = 8011,
        name = "Ardougne Teleport or activated Ardougne lodestone; optionally, the Kandarin monastery Teleport can be used after completing the easy Ardougne achievements.",
      },
    },
  },
  rewards = { other = { "5,000 Smithing XP", "15,000 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11917",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Speak to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11918",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      info = { "Have 4 steel platebodies in the backpack to make them." },
      text = "Smith 4 Gnome platebodies on Doric's anvil.",
      trackerValue = 1,
    },
    {
      id = "s11919",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      text = "Smith 3 rune swords +1 on any anvil.",
      trackerValue = 2,
    },
    {
      id = "s11920",
      highlights = {
        { id = 470, coords = { 2523, 3211, 0 }, kind = "npc", name = "Commander Montai" },
      },
      text = "Talk to Commander Montai on the Battlefield south of Ardougne (lodestone: Ardougne).",
      trackerValue = 3,
    },
    { id = "s11921", text = "Miniquest complete!", trackerValue = 4 },
  },
  spec = "1.0",
}
