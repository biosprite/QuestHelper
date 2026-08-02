return {
  id = "harbingerminiquest",
  title = "Harbinger (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Impressing the Locals" },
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
  rewards = { other = { "250 chimes", "2 Taijitu", "1 Medium Construction XP lamp" } },
  steps = {
    {
      id = "s11743",
      dialog = { "Harbinger miniquest.", "[Accept Quest]" },
      text = "Speak to Navigator Jemi on Cyclosis (if you have just completed the Eye for an Eye miniquest you may need to relog for the chat option to show up). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11744",
      text = "Some low level food is suggested for the next part of the quest.",
      trackerValue = 1,
    },
    { id = "s11745", text = "Travel to Tuai Leit. (Chat ~-~-~)", trackerValue = 2 },
    {
      id = "s11746",
      text = "Survive for 2 minutes. The player can simply stand there and wait.",
      trackerValue = 3,
    },
    {
      id = "s11747",
      text = "Repairing the hull is unnecessary as the damage dealt by the cannonballs is not enough to sink the ship in 2 minutes.",
      trackerValue = 4,
    },
    { id = "s11748", text = "Talk to Navigator Jemi to finish.", trackerValue = 5 },
    { id = "s11749", text = "Miniquest complete!", trackerValue = 6 },
  },
  spec = "1.0",
}
