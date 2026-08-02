return {
  id = "wolfwhistle",
  title = "Wolf Whistle",
  members = false,
  questPoints = 1,
  rewards = { other = { "276 Summoning XP lamp", "275 gold charms" } },
  steps = {
    {
      id = "s10962",
      dialog = { "Do you have a quest for me?", "[Accept Quest]" },
      highlights = {
        { id = 7953, coords = { 2929, 3448, 0 }, kind = "npc", name = "Pikkupstix" },
      },
      text = "Talk to Pikkupstix in his house just north of Taverley's (lodestone: Taverley) east entrance. (Chat 2-OK)",
      trackerValue = 0,
    },
    {
      id = "s10963",
      dialog = { "Look, I'll just go and take a look myself..." },
      highlights = {
        { id = 15055, coords = { 2881, 3430, 0 }, kind = "npc", name = "Scalectrix" },
      },
      text = "Talk to Scalectrix located south of the Taverley (lodestone: Taverley) lodestone near the well. Watch the short cutscene. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s10964",
      dialog = { "Bowloftrix has been kidnapped by trolls!", "I think I had better go." },
      highlights = {
        { id = 7953, coords = { 2929, 3448, 0 }, kind = "npc", name = "Pikkupstix" },
      },
      text = "Talk to Pikkupstix back at the east side of Taverley (lodestone: Taverley). (Chat 2-5)",
      trackerValue = 2,
    },
    {
      id = "s10965",
      highlights = {
        { coords = { 2927, 3445, 0 }, kind = "tile" },
        { coords = { 2927, 3451, 0 }, kind = "tile" },
      },
      text = "Go upstairs at Pikkupstix's house and search the cluttered drawers in the north-west corner.",
      trackerValue = 3,
    },
    {
      id = "s10966",
      dialog = { "Ask about the white hare meat." },
      highlights = {
        { id = 6893, coords = { 2931, 3433, 0 }, kind = "npc", name = "Pet Shop Owner" },
      },
      text = "Go to the pet shop south of Pikkupstix and ask the owner about White hare meat. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s10967",
      highlights = {
        { coords = { 2878, 3430, 0 }, kind = "tile" },
      },
      text = "Go back towards the well and go west onto White Wolf Mountain.",
      trackerValue = 5,
    },
    {
      id = "s10968",
      highlights = {
        { coords = { 2875, 3425, 0 }, kind = "tile" },
        { coords = { 2867, 3461, 0 }, kind = "tile" },
        { coords = { 2857, 3480, 0 }, kind = "tile" },
      },
      text = "Take the eastern path and search Stikklebrix's body.",
      trackerValue = 6,
    },
    {
      id = "s10969",
      dialog = { "I need to ask you something about the quest..." },
      highlights = {
        { id = 7953, coords = { 2929, 3448, 0 }, kind = "npc", name = "Pikkupstix" },
      },
      text = "Talk to Pikkupstix after the items are obtained. (Chat 2)",
      trackerValue = 7,
    },
    {
      id = "s10970",
      highlights = {
        { coords = { 2932, 3448, 0 }, kind = "tile" },
      },
      text = "Infuse the pouch using the obelisk on the eastern side of his house.",
      trackerValue = 8,
    },
    {
      id = "s10971",
      dialog = { "I need to ask you something about the quest...", "I made the giant wolpertinger pouch!" },
      highlights = {
        { id = 7953, coords = { 2929, 3448, 0 }, kind = "npc", name = "Pikkupstix" },
      },
      text = "Talk to him again. (Chat 2-1)",
      trackerValue = 9,
    },
    {
      id = "s10972",
      highlights = {
        { id = 15055, coords = { 2881, 3430, 0 }, kind = "npc", name = "Scalectrix" },
        { coords = { 2878, 3430, 0 }, kind = "tile" },
      },
      info = { "Make sure you dismiss your pet if you have one out." },
      text = "Go west back to the well and talk to Scalectrix.",
      trackerValue = 10,
    },
    { id = "s10973", text = "Watch the cutscene.", trackerValue = 11 },
    { id = "s10974", text = "Quest complete!", trackerValue = 12 },
  },
  spec = "1.0",
}
