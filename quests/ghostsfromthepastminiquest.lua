return {
  id = "ghostsfromthepastminiquest",
  title = "Ghosts from the Past (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Impressing the Locals" },
      { title = "Harbinger (miniquest)" },
      { title = "Eye for an Eye (miniquest)" },
      { title = "Jed Hunter (miniquest)" },
      { title = "Flag Fall (miniquest)" },
      { title = "Head of the Family (miniquest)" },
      { title = "Spiritual Enlightenment (miniquest)" },
    },
    other = {
      { text = "Complete the 'Meet the Assassin' voyage in player-owned port" },
      { text = "Discover the island of Cyclosis in player-owned port" },
    },
  },
  rewards = {
    other = {
      "500 chimes",
      "2 Taijitu",
      "1 Medium XP lamp",
      "Islands That Once Were Turtles teleport tablet unlocked in the Waiko Reward Shop",
    },
  },
  steps = {
    { id = "s11774", text = "Travel to The Islands That Once Were Turtles.", trackerValue = 0 },
    {
      id = "s11775",
      dialog = { "Ghosts from the Past miniquest.", "[Accept Quest]", "Enough questions. Let's move on." },
      info = { "If you have just completed Harbringer you may need to relog for the chat option to show up" },
      text = "Talk to Quartermaster Gully. (Chat 1-OK-5)",
      trackerValue = 1,
    },
    {
      id = "s11776",
      text = "Climb both watchtowers on the island and talk to both skeletons of the Skulls pirate and the Skulls mercenary.",
      trackerValue = 2,
    },
    { id = "s11777", text = "Continue north and climb up the observatory.", trackerValue = 3 },
    {
      id = "s11778",
      text = "Talk to the skeleton of the Skulls thief at the top.",
      trackerValue = 4,
    },
    { id = "s11779", dialog = { "Ghosts from the Past miniquest." }, text = "Return to Quartermaster Gully. (Chat 1)", trackerValue = 5 },
    { id = "s11780", text = "Miniquest Complete!", trackerValue = 6 },
  },
  spec = "1.0",
}
