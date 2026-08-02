return {
  id = "rakshatheshadowcolossus",
  title = "Raksha, the Shadow Colossus",
  members = true,
  questPoints = 0,
  recommended = {
    items = {
      {
        oneOf = { { id = 9786, name = "Slayer Cape" }, { id = 31282, name = "Slayer master cape" } },
        name = "Slayer Cape or Slayer master cape",
      },
      { name = "Food" },
    },
  },
  rewards = { other = { "Access to Raksha, the Shadow Colossus boss encounter" } },
  steps = {
    {
      id = "s6437",
      dialog = { "The doorway at the top of the ruins.", "[Accept Quest]", "Zaros?", "Can we open the door somehow?" },
      info = {
        "She is also at the ruins around the lodestone but she tells you to go to the south-east and talk to her there.",
        "You can use option 2 on the Slayer cape to get to her quickly or teleport to Xolo City X via the Orthen teleportation device, then run south-east.",
      },
      text = "Talk to Laniakea at south-east of the ruins on Anachronia. (Chat 2-OK-1-3)",
      trackerValue = 0,
    },
    { id = "s6438", text = "Run west, up to the top of the stairs.", trackerValue = 1 },
    { id = "s6439", text = "Siphon the shadow anima pools until you reach 100%.", trackerValue = 2 },
    {
      id = "s6440",
      text = "Completing each pool will damage you 200 points. Be aware of that in case you are on low health points.",
      trackerValue = 3,
    },
    { id = "s6441", text = "Unlock the door.", trackerValue = 4 },
    { id = "s6442", text = "Talk to Zaros.", trackerValue = 5 },
    { id = "s6443", text = "Quest complete!", trackerValue = 6 },
  },
  spec = "1.0",
}
