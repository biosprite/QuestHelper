return {
  id = "flagfallminiquest",
  title = "Flag Fall (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Impressing the Locals" },
    },
  },
  itemsRequired = {
    { name = "0 to 1,000+ chimes (for supplies)" },
    { id = 14735, name = "5 driftwood (obtained during the miniquest)" },
  },
  rewards = {
    other = { "500 chimes", "2 Taijitu", "Ability to claim an uncharted isle", "Claim island flag in the Waiko Reward Shop" },
  },
  steps = {
    {
      id = "s11664",
      dialog = { "How do I claim an uncharted isle?", "[Accept Quest]" },
      text = "Speak to Boni at the Waiko market. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11665",
      text = "If you have just completed Impressing the Locals you may need to relog for the chat option to show up.",
      trackerValue = 1,
    },
    {
      id = "s11666",
      text = "Buy at least 5 supplies from Rosie in the marketplace, or take them from the crate next to her.",
      trackerValue = 2,
    },
    {
      id = "s11667",
      text = "Talk to Quartermaster Gully to charter your ship on a voyage.",
      trackerValue = 3,
    },
    {
      id = "s11668",
      text = "Collect all the driftwood (if any) from the island.",
      trackerValue = 4,
    },
    {
      id = "s11669",
      text = "Repeat this process until 5 driftwood has been gathered.",
      trackerValue = 5,
    },
    { id = "s11670", dialog = { "How do I claim an uncharted isle?" }, text = "Return to Boni. (Chat 1)", trackerValue = 6 },
    { id = "s11671", text = "Miniquest complete!", trackerValue = 7 },
  },
  spec = "1.0",
}
