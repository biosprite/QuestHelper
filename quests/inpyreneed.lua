return {
  id = "inpyreneed",
  title = "In Pyre Need",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Crafting", level = 52, text = "52 Crafting" },
      { skill = "Firemaking", level = 55, text = "55 Firemaking" },
      { skill = "Fletching", level = 53, text = "53 Fletching" },
    },
  },
  itemsRequired = {
    { name = "5 free inventory spaces" },
  },
  recommended = {
    items = {
      {
        name = "Access to fairy rings, a Phoenix lair teleport, or memory strands for quick travel to starting location.",
      },
    },
  },
  rewards = {
    other = {
      "14,400 Firemaking XP",
      "12,500 Fletching XP",
      "11,556 Crafting XP",
      "Access to the Phoenix Lair once per day (5 phoenix quills, chance to receive phoenix eggling)",
    },
  },
  steps = {
    {
      id = "s4078",
      dialog = { "[Accept Quest]", "No more questions." },
      highlights = {
        { id = 8556, coords = { 2292, 3625, 0 }, kind = "npc", name = "Brian Twitcher" },
      },
      info = { "fairy ring AKQ", "Memory strands teleport and run north", "Eagles peak (lodestone: Eagles' Peak) lodestone and run north" },
      text = "Talk to the Priest of Guthix just southwest of the Piscatoris Fishing Colony. (Chat OK-4)",
      trackerValue = 0,
    },
    {
      id = "s4079",
      highlights = {
        { coords = { 2292, 3627, 0 }, kind = "tile" },
        { coords = { 2293, 3627, 0 }, kind = "tile" },
        { coords = { 2292, 3628, 0 }, kind = "tile" },
        { coords = { 2293, 3628, 0 }, kind = "tile" },
        { coords = { 2294, 3628, 0 }, kind = "tile" },
        { coords = { 2294, 3627, 0 }, kind = "tile" },
        { coords = { 2294, 3629, 0 }, kind = "tile" },
        { coords = { 2292, 3629, 0 }, kind = "tile" },
        { coords = { 2293, 3629, 0 }, kind = "tile" },
        { coords = { 2293, 3630, 0 }, kind = "tile" },
        { coords = { 2294, 3630, 0 }, kind = "tile" },
        { coords = { 2295, 3629, 0 }, kind = "tile" },
        { coords = { 2295, 3628, 0 }, kind = "tile" },
        { coords = { 2295, 3627, 0 }, kind = "tile" },
        { coords = { 2295, 3630, 0 }, kind = "tile" },
        { coords = { 2292, 3630, 0 }, kind = "tile" },
        { coords = { 2291, 3628, 0 }, kind = "tile" },
        { coords = { 2291, 3627, 0 }, kind = "tile" },
      },
      text = "Enter the cave.",
      trackerValue = 1,
    },
    {
      id = "s4080",
      info = { "You should collect 5 total", "Trees are always in the green area" },
      text = "Proceed through the caves whilst cutting twigs from the trees along the way",
      trackerValue = 2,
    },
    { id = "s4081", text = "In the final cave, fletch the twigs into ribbons.", trackerValue = 3 },
    { id = "s4082", text = "Craft the pyre then light it.", trackerValue = 4 },
    { id = "s4083", text = "Talk to the Phoenix.", trackerValue = 5 },
    { id = "s4084", text = "Exit via the cave entrance. (Chat 1)", trackerValue = 6 },
    { id = "s4085", text = "Talk to Brian Twitcher (Priest of Guthix).", trackerValue = 7 },
    { id = "s4086", text = "Quest complete!", trackerValue = 8 },
  },
  spec = "1.0",
}
