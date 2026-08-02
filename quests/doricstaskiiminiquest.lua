return {
  id = "doricstaskiiminiquest",
  title = "Doric's Task II (miniquest)",
  members = false,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 20, text = "20 Smithing" },
    },
    quests = {
      { title = "Doric's Task I (miniquest)" },
      { title = "What's Mine is Yours" },
      { title = "Death Plateau" },
    },
    other = {
      { text = "Ironmen: 20 Mining" },
    },
  },
  itemsRequired = {
    { id = 2353, name = "10 steel bars" },
    { id = 2349, name = "2 bronze bars" },
  },
  recommended = {
    items = {
      { name = "Activated Falador lodestone" },
    },
  },
  rewards = { other = { "500 Smithing XP", "1,500 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11887",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Speak to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11888",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      info = {
        "Make sure you are smithing chainbodies, not platebodies.",
        "Purchasing chainbodies from the Grand Exchange will not complete the task.",
      },
      text = "Smith two steel chainbodies.",
      trackerValue = 1,
    },
    {
      id = "s11889",
      dialog = { "Ask about Doric's Tasks" },
      highlights = {
        { id = 17762, coords = { 2917, 3561, 0 }, kind = "npc", name = "Commander Denulth" },
      },
      info = { "There are breaks in the dialogue. Make sure the conversation is completed." },
      text = "Deliver the chainbodies to Commander Denulth, north-east of Burthorpe lodestone (lodestone: Burthorpe). (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s11890",
      dialog = { "Do you have any more Smithing tasks for me?" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Return to Doric and speak to him. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s11891",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      info = { "You can use the forge next to the anvil to pull out the bronze bars from your metal bank" },
      text = "Use the anvil in the same room as Doric to make the cannon part.",
      trackerValue = 4,
    },
    {
      id = "s11892",
      highlights = {
        { coords = { 2893, 3559, 0 }, kind = "tile" },
      },
      text = "Return to Burthorpe (lodestone: Burthorpe) and head north to the castle. Outside the castle, climb the ladder west of the entrance to reach the roof.",
      trackerValue = 5,
    },
    {
      id = "s11893",
      highlights = {
        { coords = { 2895, 3571, 2 }, kind = "tile" },
        { coords = { 2895, 3572, 2 }, kind = "tile" },
        { coords = { 2895, 3573, 2 }, kind = "tile" },
        { coords = { 2896, 3573, 2 }, kind = "tile" },
        { coords = { 2896, 3572, 2 }, kind = "tile" },
        { coords = { 2896, 3571, 2 }, kind = "tile" },
      },
      text = "Repair the middle broken cannon to the north.",
      trackerValue = 6,
    },
    {
      id = "s11894",
      dialog = { "I've fixed the cannon." },
      highlights = {
        { id = 17762, coords = { 2917, 3561, 0 }, kind = "npc", name = "Commander Denulth" },
      },
      text = "Return to Commander Denulth. (Chat 1)",
      trackerValue = 7,
    },
    { id = "s11895", text = "Miniquest complete!", trackerValue = 8 },
  },
  spec = "1.0",
}
