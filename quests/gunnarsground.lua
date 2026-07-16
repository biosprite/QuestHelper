return {
  id = "gunnarsground",
  title = "Gunnar's Ground",
  members = false,
  questPoints = 5,
  requirements = {
    skills = {
      { skill = "Crafting", level = 5, text = "5 Crafting" },
    },
  },
  recommended = {
    items = {
      { id = 9013, name = "Skull sceptre (teleports you to Barbarian Village)" },
    },
  },
  enemies = {
    { name = "Haakon the Champion (level 32, optional); if he wants you to challenge him." },
  },
  rewards = {
    other = { "300 Crafting XP", "Antique lamp", "Swanky boots", "Talk to Dororan for more Crafting tasks" },
  },
  steps = {
    {
      id = "s3585",
      dialog = { "Any option", "Yes", "Any option", "Get to the point.", "There must be something you can do.", "Accept Quest" },
      highlights = {
        { id = 2863, coords = { 3097, 3422, 0 }, kind = "npc", name = "Dororan" },
      },
      info = { "Run south from Edgeville (lodestone: Edgeville)", "You will receive a scroll containing a love poem" },
      text = "Speak to Dororan near the eastern entrance to Barbarian Village. (Chat ~-1-~-2-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s3586",
      dialog = {
        "I'm here about a gold ring.",
        "I was hoping you would trade me a gold ring.",
        "This splendid love poem.",
        "Yes, he did.",
        "Just a plain, gold ring.",
      },
      highlights = {
        { id = 6298, coords = { 3106, 3500, 0 }, kind = "npc", name = "Jeffery" },
      },
      text = "Go to Edgeville (lodestone: Edgeville) and speak to Jeffery near the furnace. (Chat 1-1-1-1-1)",
      trackerValue = 1,
    },
    {
      id = "s3587",
      dialog = { "What do you want me to engrave?", "That sounds simple enough." },
      highlights = {
        { id = 2863, coords = { 3097, 3422, 0 }, kind = "npc", name = "Dororan" },
      },
      text = "Take the gold ring back to Dororan. (Chat 1-2)",
      trackerValue = 2,
    },
    {
      id = "s3588",
      dialog = { "It's come out perfectly.", "Of course.", "Very well." },
      highlights = {
        { id = 2863, coords = { 3097, 3422, 0 }, kind = "npc", name = "Dororan" },
      },
      text = "*Click* the ring to engrave it, and show it to Dororan. (Chat 1-1-1)",
      trackerValue = 3,
    },
    {
      id = "s3589",
      dialog = { "Yes.", "The ring isn't from me!", "A great poet.", "So, you want me to talk to your father?" },
      highlights = {
        { id = 2871, coords = { 3078, 3416, 0 }, kind = "npc", name = "Gudrun" },
      },
      text = "Speak to Gudrun (west of Dororan), but avoid telling her that Dororan is a dwarf. (Chat 1-1-1-1)",
      trackerValue = 4,
    },
    {
      id = "s3590",
      dialog = {
        "I need to speak with you, chieftain.",
        "Your daughter seeks permission to court an outlander.",
        "You're barbarians",
        "Please wait a moment.",
        "I'm going!",
      },
      highlights = {
        { id = 50000, coords = { 3077, 3441, 0 }, kind = "npc", name = "Gunthor" },
      },
      text = "Talk to Gunthor, found in the longhall. (Chat 1-1-1-1-1)",
      trackerValue = 5,
    },
    {
      id = "s3591",
      dialog = { "What should we do now?" },
      highlights = {
        { id = 2871, coords = { 3078, 3416, 0 }, kind = "npc", name = "Gudrun" },
      },
      text = "Return and talk to Gudrun. (Chat 2)",
      trackerValue = 6,
    },
    {
      id = "s3592",
      dialog = { "No, she liked the ring.", "What are we going to do?" },
      highlights = {
        { id = 2863, coords = { 3097, 3422, 0 }, kind = "npc", name = "Dororan" },
      },
      text = "Speak to Dororan. (Chat 1-2)",
      trackerValue = 7,
    },
    {
      id = "s3593",
      dialog = {
        "I'm sure that's not true.",
        "Any option",
        "More words",
        "Stray.",
        "Any option",
        "More words",
        "Threat.",
        "Any option",
        "More words",
        "Swept to war.",
      },
      highlights = {
        { id = 2863, coords = { 3097, 3422, 0 }, kind = "npc", name = "Dororan" },
      },
      info = { 'The phrases are "stray", "threat", and "swept to war".' },
      text = "Help him with his poem. (Chat 1-~-5-3-~-5-2-~-5-3)",
      trackerValue = 8,
    },
    {
      id = "s3594",
      dialog = { "Any option", "Any option", "Any option", "Any option", "Any option" },
      highlights = {
        { id = 2871, coords = { 3078, 3416, 0 }, kind = "npc", name = "Gudrun" },
      },
      text = "Give the poem to Gudrun to read to her father. (Chat ~-~-~-~-~)",
      trackerValue = 9,
    },
    {
      id = "s3595",
      highlights = {
        { id = 2871, coords = { 3078, 3416, 0 }, kind = "npc", name = "Gudrun" },
      },
      text = "Talk to Gudrun again.",
      trackerValue = 10,
    },
    { id = "s3596", text = "Quest complete!", trackerValue = 11 },
  },
  spec = "1.0",
}
