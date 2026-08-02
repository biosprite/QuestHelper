return {
  id = "fromtinyacornsminiquest",
  title = "From Tiny Acorns (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Thieving", level = 24, text = "24 Thieving" },
    },
    quests = {
      { title = "Buyers and Cellars" },
    },
  },
  recommended = {
    items = {
      { name = "Activated Lumbridge and Varrock lodestone" },
    },
  },
  rewards = {
    other = {
      "1,000 Thieving XP",
      "Ability to steal a craftsman's monocle",
      "Ability to purchase crafting equipment from Urist Loric",
      "Access to the advanced pickpocketing trainer and coshing volunteers in the Thieves' Guild.",
    },
  },
  steps = {
    {
      id = "s11830",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 11274, coords = { 4759, 5903, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Talk to Darren Lightfinger in the Thieves' Guild. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11831",
      highlights = {
        { id = 20779, coords = { 3222, 3424, 0 }, kind = "npc", name = "Urist Loric" },
      },
      text = "Talk to Urist Loric by the crafting stall in Varrock Square.",
      trackerValue = 1,
    },
    {
      id = "s11832",
      dialog = { "Who's the dwarf over there?", "Do you know what he's working on?" },
      highlights = {
        { id = 11269, coords = { 3213, 3425, 0 }, kind = "npc", name = "Market guard" },
      },
      text = "Talk to the market guard in Varrock Square. (Chat 2-1)",
      trackerValue = 2,
    },
    {
      id = "s11833",
      highlights = {
        { id = 20779, coords = { 3222, 3424, 0 }, kind = "npc", name = "Urist Loric" },
      },
      text = "Pickpocket Urist.",
      trackerValue = 3,
    },
    {
      id = "s11834",
      text = "Walk north of Urist and *left-click* Urist's talisman.",
      trackerValue = 4,
    },
    {
      id = "s11835",
      highlights = {
        { id = 20779, coords = { 3222, 3424, 0 }, kind = "npc", name = "Urist Loric" },
      },
      text = "Speak to Urist again.",
      trackerValue = 5,
    },
    {
      id = "s11836",
      text = "Run to the guard quickly and *right-click* to distract him.",
      trackerValue = 6,
    },
    { id = "s11837", text = "Steal from the stall.", trackerValue = 7 },
    {
      id = "s11838",
      highlights = {
        { id = 20779, coords = { 3222, 3424, 0 }, kind = "npc", name = "Urist Loric" },
      },
      text = "Talk to Urist for the banker's note.",
      trackerValue = 8,
    },
    {
      id = "s11839",
      highlights = {
        { id = 11274, coords = { 4759, 5903, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Go back to the Thieves' Guild and use the banker's note on Darren.",
      trackerValue = 9,
    },
    { id = "s11840", text = "Miniquest complete!", trackerValue = 10 },
  },
  spec = "1.0",
}
