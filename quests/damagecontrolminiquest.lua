return {
  id = "damagecontrolminiquest",
  title = "Damage Control (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Impressing the Locals" },
      { title = "Harbinger (miniquest)" },
      { title = "Impressing the Locals" },
      { title = "Eye for an Eye (miniquest)" },
      { title = "Impressing the Locals" },
      { title = "Jed Hunter (miniquest)" },
      { title = "Impressing the Locals" },
      { title = "Flag Fall (miniquest)" },
      { title = "Impressing the Locals" },
      { title = "Head of the Family (miniquest)" },
      { title = "Impressing the Locals" },
      { title = "Spiritual Enlightenment (miniquest)" },
      { title = "Impressing the Locals" },
    },
    other = {
      { text = "Complete the 'Meet the Assassin' voyage in player-owned port" },
      { text = "Discover the island of Cyclosis in player-owned port" },
    },
  },
  itemsRequired = {
    { name = "2,500 chimes" },
  },
  recommended = {
    items = {
      { name = "Seven empty backpack slots" },
      {
        name = "Access to a Spa, either from As A First Resort or at the Anachronia Base Camp, or the Endurance relic power.",
      },
    },
  },
  rewards = {
    other = {
      "3,000 chimes",
      "2 taijitu",
      "1 medium Thieving XP lamp",
      "Fully armed and prepared ship",
      "Whereabouts of Stan's stolen property and Jacob",
    },
  },
  steps = {
    { id = "s11781", text = "Travel to Waiko.", trackerValue = 0 },
    {
      id = "s11782",
      dialog = { "Damage Control miniquest.", "[Accept Quest]" },
      text = "Talk to Bosun Higgs who is next to your ship (if you have just completed the Harbinger miniquest you may need to relog for the chat option to show up). (Chat 1-OK)",
      trackerValue = 1,
    },
    {
      id = "s11783",
      text = "Talk to Rosie (supplies) in the Waiko marketplace for a ship repair kit in exchange for 2,500 chimes.",
      trackerValue = 2,
    },
    { id = "s11784", dialog = { "Damage Control miniquest." }, text = "Talk to Bosun Higgs to set sail. (Chat 1)", trackerValue = 3 },
    { id = "s11785", text = "Cannon parts", trackerValue = 4 },
    {
      id = "s11786",
      text = "Collect the 6 cannon parts at the locations shown, while avoiding the malignant entity.",
      trackerValue = 5,
    },
    {
      id = "s11787",
      text = "Take the Goshima note on the wooden pillar next to the gate entrance.",
      trackerValue = 6,
    },
    { id = "s11788", dialog = { "Damage Control miniquest." }, text = "Talk to Bosun Higgs. (Chat 1)", trackerValue = 7 },
    { id = "s11789", text = "Miniquest Complete!", trackerValue = 8 },
  },
  spec = "1.0",
}
