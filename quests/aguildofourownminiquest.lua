return {
  id = "aguildofourownminiquest",
  title = "A Guild of Our Own (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Agility", level = 40, text = "40 Agility" },
      { skill = "Herblore", level = 46, text = "46 Herblore" },
      { skill = "Thieving", level = 62, text = "62 Thieving" },
    },
    quests = {
      { title = "Lost Her Marbles (miniquest)" },
      { title = "From Tiny Acorns (miniquest)" },
      { title = "Buyers and Cellars" },
    },
    other = {
      { text = "Partial completion of The Feud" },
    },
  },
  itemsRequired = {
    { name = "Any blackjack (not including the rubber blackjack)" },
    { id = 1523, name = "Lockpick (or hair clip)" },
    { name = "Irit potion (unf) (or a clean irit and a vial of water)" },
    { id = 1871, name = "Chopped onion (or bowl, onion)" },
  },
  recommended = {
    items = {
      { name = "Ardougne teleport runes, tablet (recommended) or Ardougne lodestone." },
    },
  },
  rewards = {
    other = {
      "30,000 Thieving XP",
      "4,000 Herblore XP",
      "Ability to mix vials of stench",
      "Full access to the Thieves' Guild, including a bank",
    },
  },
  steps = {
    {
      id = "s11848",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 11274, coords = { 4631, 5775, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Talk to Darren Lightfinger just inside of the Thieves' Guild in Lumbridge (lodestone: Lumbridge). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11849",
      dialog = { "About this caper..." },
      highlights = {
        { id = 11280, coords = { 4632, 5776, 0 }, kind = "npc", name = "Chief Thief Robin" },
      },
      text = "Talk to Chief Thief Robin. (Chat 3)",
      trackerValue = 1,
    },
    {
      id = "s11850",
      info = { "Use a bowl on an onion to make chopped onion." },
      text = "Use irit potion (unf) with chopped onion to get a vial of stench.",
      trackerValue = 2,
    },
    {
      id = "s11851",
      highlights = {
        { id = 11280, coords = { 4632, 5776, 0 }, kind = "npc", name = "Chief Thief Robin" },
      },
      info = { "If it does not work, talk to Darren Lightfinger about a disguise, and then talk to Robin again." },
      text = "Talk to Chief Thief Robin to get a vial of stench (a).",
      trackerValue = 3,
    },
    {
      id = "s11852",
      highlights = {
        { id = 11272, coords = { 2681, 3288, 0 }, kind = "npc", name = "Registrar" },
      },
      text = "In a building in south-east Ardougne (lodestone: Ardougne) market, pickpocket the Registrar for a cuckoo clock key.",
      trackerValue = 4,
    },
    {
      id = "s11853",
      info = {
        "In the north room, wind the clock on the wall.",
        "Go in the south room, wait for the Registrar to get to the clock room.",
        "*Right-click* lure, knock out, then steal-from the guard.",
        "Pull the vault lever behind the desk.",
        "Go down the trapdoor that opens",
        "*The following steps are no longer time sensitive.*",
      },
      text = "Get ready, the next steps are time sensitive. You can try again if you fail with no consequence. Make sure to equip a blackjack first.",
      trackerValue = 5,
    },
    { id = "s11854", text = "*Right-click* pick-lock on the vault door.", trackerValue = 6 },
    {
      id = "s11855",
      info = { "You should receive some bonds." },
      text = "*Right-click* check the chest for traps, then open it.",
      trackerValue = 7,
    },
    {
      id = "s11856",
      dialog = { "Leave the vault." },
      text = "Inspect the boxes under the square hole in the wall to exit. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s11857",
      highlights = {
        { coords = { 2655, 3286, 0 }, kind = "tile" },
        { coords = { 2655, 3283, 0 }, kind = "tile" },
      },
      text = "Bank (recommended) or destroy your vial of stench (a).",
      trackerValue = 9,
    },
    {
      id = "s11858",
      highlights = {
        { id = 11272, coords = { 2681, 3288, 0 }, kind = "npc", name = "Registrar" },
      },
      text = "Re-enter the building and talk to the Registrar.",
      trackerValue = 10,
    },
    {
      id = "s11859",
      dialog = { "I'd like to talk about the caper I'm doing for you." },
      highlights = {
        { id = 11274, coords = { 4631, 5775, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Return to Darren Lightfinger. (Chat 3)",
      trackerValue = 11,
    },
    { id = "s11860", text = "Miniquest complete!", trackerValue = 12 },
  },
  spec = "1.0",
}
