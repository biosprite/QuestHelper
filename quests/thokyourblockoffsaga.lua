return {
  id = "thokyourblockoffsaga",
  title = "Thok Your Block Off (saga)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Dungeoneering", level = 71, text = "71 Dungeoneering" },
    },
    other = {
      { text = "Find and free Skaldrun from the frozen floors in Daemonheim" },
    },
  },
  itemsRequired = {
    {
      name = "Ring of kinship to find the rock and twine bundle. Players cannot bring it into the saga itself.",
    },
  },
  recommended = {
    items = {
      { name = "75 Strength" },
    },
  },
  enemies = {
    { name = "Huge troll (level 42)" },
    { name = "Brutes (level 70)" },
    { name = "skeletons (magic and melee, level 56)" },
    { name = "dungeon spiders (level 42)" },
    { name = "forgotten mages (level 42)" },
    { name = "forgotten rangers (level 42)" },
    { name = "forgotten warriors (level 42)" },
    { name = "zombies (level 56)" },
    { name = "2 Hellhounds (level 42)" },
    { name = "Gravecreeper (level 98)" },
    { name = "Gluttonous behemoth (level 147)" },
    { name = "Unholy Cursebearer" },
    { name = "Hobgoblin Geomancer (level 98)" },
  },
  rewards = { other = { "You receive two new books.", "Abridged", "Unabridged" } },
  steps = {
    {
      id = "s11571",
      text = "Items required: Items from the tool belt are not listed unless they do not work or are not automatically added.",
      trackerValue = 0,
    },
    {
      id = "s11572",
      text = "Ring of kinship to find the rock and twine bundle. Players cannot bring it into the saga itself.",
      trackerValue = 1,
    },
    {
      id = "s11573",
      text = "Find the rock and twine bundle while raiding the 36-40 occult floors of Daemonheim, and recover memory of it.",
      trackerValue = 2,
    },
    {
      id = "s11574",
      dialog = { "Forgot what he says here", "Tell me a story" },
      text = "Talk to Skaldrun and ask him to tell you a story. (Chat 1-1)",
      trackerValue = 3,
    },
    {
      id = "s11575",
      text = "You need to bank everything, including the ring of kinship.",
      trackerValue = 4,
    },
    {
      id = "s11576",
      text = "Kill all the enemies in the first room and finish dialogue with Marmaros.",
      trackerValue = 5,
    },
    { id = "s11577", text = "Enter the boss door to the west.", trackerValue = 6 },
    {
      id = "s11578",
      text = "Watch the cutscene and climb down the ladder to the west.",
      trackerValue = 7,
    },
    {
      id = "s11579",
      text = "Head north and clear more enemies than Marmaros by clearing out the rooms as fast as possible, you are required to have at least 4 more kills than Marmaros at the end of the dungeon for unabridged tome. Continue this throughout the entire dungeon (legacy mode greatly increases hits). Auto-retaliate helps too.",
      trackerValue = 8,
    },
    {
      id = "s11580",
      text = "Head west, then west (reinforcement room) and pick up the Orange thing, west and enter the Orange shield door.",
      trackerValue = 9,
    },
    {
      id = "s11581",
      text = "Pick Frilly plants to the north of the room and mine Crumbly stuff just west of that. Make stuff on the Spinny stuff-maker south-east of the room to make the Best Thing Ever.",
      trackerValue = 10,
    },
    {
      id = "s11582",
      text = "Head east, north, east (reinforcement room) and pick up the Blue brick, unlock and proceed through the Blue rectangle room.",
      trackerValue = 11,
    },
    {
      id = "s11583",
      text = "Enter the Blue rectangle room again to give Pretty Lass the Best thing ever.",
      trackerValue = 12,
    },
    {
      id = "s11584",
      text = "Continue north then west and fish the bubbling water to find Mini-marm and Mrs mini-marm. This equips them as weapons which increases damage dealt.",
      trackerValue = 13,
    },
    {
      id = "s11585",
      dialog = { "Let's go!" },
      text = "Continue north, then east (reinforcement room), then east again, and then south. (Chat 1)",
      trackerValue = 14,
    },
    { id = "s11586", text = "DO NOT pick up the Red pointy stone.", trackerValue = 15 },
    { id = "s11587", text = "Attack and kill the Gluttonous behemoth", trackerValue = 16 },
    {
      id = "s11588",
      text = "Note: there is a common glitch, where the behemoth is stuck on 1HP and you cannot finish it off. To fix this, you can relog by quitting the RS client and logging back in. You will spawn outside, but you can continue from last checkpoint, which is right before the bossfight.",
      trackerValue = 17,
    },
    {
      id = "s11589",
      text = "It will heal from, and subsequently kill, the Grave Creeper and Hobgoblin Geomancer.",
      trackerValue = 18,
    },
    { id = "s11590", text = "Head west and watch the cutscene.", trackerValue = 19 },
    { id = "s11591", text = "Saga complete!", trackerValue = 20 },
  },
  spec = "1.0",
}
