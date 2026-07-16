return {
  id = "buyersandcellars",
  title = "Buyers and Cellars",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Thieving", level = 5, text = "5 Thieving" },
    },
  },
  itemsRequired = {
    { id = 1511, name = "Logs (can be acquired during the quest)" },
  },
  rewards = {
    other = { "500 Thieving XP", "Access to the thieves' guild", "Thieves' guild literature", "Ability to collect hanky points" },
  },
  steps = {
    {
      id = "s970",
      highlights = {
        { id = 11274, coords = { 4661, 5903, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Talk to Guildmaster Darren Lightfinger in the Thieves' Guild north of the house with a furnace in Lumbridge (lodestone: Lumbridge) (enter the trapdoor). (Chat 2-2-OK-2-1)",
      trackerValue = 0,
    },
    {
      id = "s971",
      highlights = {
        { id = 11280, coords = { 4662, 5904, 0 }, kind = "npc", name = "Chief Thief Robin" },
      },
      text = "Talk to Chief Thief Robin, south of Lumbridge Castle (lodestone: Lumbridge) by the castle wall. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s972",
      highlights = {
        { id = 458, coords = { 3205, 3149, 0 }, kind = "npc", name = "Father Urhney" },
      },
      info = { "If The Restless Ghost has been completed, (Chat 4-3)" },
      text = "Speak to Father Urhney in his house, south in the Lumbridge Swamp. (Chat 3-3)",
      trackerValue = 2,
    },
    {
      id = "s973",
      highlights = {
        { coords = { 3208, 3152, 0 }, kind = "tile" },
      },
      text = "Light a fire outside one of Urhney's windows.",
      trackerValue = 3,
    },
    {
      id = "s974",
      highlights = {
        { id = 458, coords = { 3205, 3149, 0 }, kind = "npc", name = "Father Urhney" },
      },
      info = { "If The Restless Ghost has been completed, (Chat 4-4)" },
      text = "Talk to Urhney and mention the chalice then the fire. (Chat 3-4)",
      trackerValue = 4,
    },
    { id = "s975", text = "Pickpocket Urhney quickly to get a complex key.", trackerValue = 5 },
    {
      id = "s976",
      highlights = {
        { coords = { 3202, 3151, 0 }, kind = "tile" },
      },
      text = "Use the key on the chalice display case.",
      trackerValue = 6,
    },
    {
      id = "s977",
      highlights = {
        { id = 11274, coords = { 4661, 5903, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Return to Darren's cellar and use the chalice on him.",
      trackerValue = 7,
    },
    { id = "s978", text = "Quest complete!", trackerValue = 8 },
  },
  spec = "1.0",
}
