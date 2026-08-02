return {
  id = "eyeforaneyeminiquest",
  title = "Eye for an Eye (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Impressing the Locals" },
      { title = "Jed Hunter (miniquest)" },
      { title = "Flag Fall (miniquest)" },
      { title = "Head of the Family (miniquest)" },
      { title = "Spiritual Enlightenment (miniquest)" },
    },
    other = {
      { text = "Complete the 'Meet the Assassin' voyage in player-owned port" },
      { text = "Discover the island of Cyclosis in player-owned port" },
      { text = "90 Mining Mining" },
    },
  },
  itemsRequired = {
    { name = "combat gear & food (prepare to kill enemies weak to fire spells)" },
    { name = "30 alaea or regular sea salt" },
  },
  recommended = {
    items = {
      { name = "Food and combat equipment" },
    },
  },
  enemies = {
    { name = "27 Zyclopes (level 93)" },
    { name = "Undead Jed" },
  },
  rewards = {
    other = { "250x Chimes", "25x Alaea sea salt", "Medium Prayer XP lamp", "Banky the crablet and Cyclosis teletab in Waiko reward shop." },
  },
  steps = {
    {
      id = "s11725",
      dialog = { "[Accept Quest]" },
      text = "Talk to Ichi on the east side of Cyclosis island (if you have just completed the Jed Hunter miniquest you may need to relog for the chat option to show up). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11726",
      dialog = { "Yes." },
      text = "Talk to Lookout Ekahi. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s11727",
      text = "Talk to Lookout Ekahi again, in the centre of the island.",
      trackerValue = 2,
    },
    { id = "s11728", text = "Kill all 27 Zyclopes.", trackerValue = 3 },
    {
      id = "s11729",
      dialog = { "Yes." },
      text = "Talk to Lookout Ekahi. (Chat 1)",
      trackerValue = 4,
    },
    { id = "s11730", text = "Talk to Lookout Ekahi again.", trackerValue = 5 },
    { id = "s11731", text = "Talk to Ichi.", trackerValue = 6 },
    {
      id = "s11732",
      dialog = { "Do you know anything about zyclopes?" },
      text = "Talk to See in the south-west corner of the island. (Chat 1)",
      trackerValue = 7,
    },
    {
      id = "s11733",
      text = "Mine 30 sea salt crystals from the salty crabletines on the north-west beach if you don't have them already.",
      trackerValue = 8,
    },
    {
      id = "s11734",
      dialog = { "Yes." },
      text = "Talk to Sinuman in the north-east corner for a bag of crushed salt. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s11735",
      dialog = { "Do you know anything about zyclopes?" },
      text = "Talk to Daya on the west side of the island to receive a bag of blessed salt. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s11736",
      dialog = { "Yes." },
      text = "Return to Ichi east on the island. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s11737",
      text = "Go along the northern coast and speak to Undead Jed. Do not click anywhere until Undead Jed becomes attackable.",
      trackerValue = 12,
    },
    { id = "s11738", text = "Kill Undead Jed.", trackerValue = 13 },
    { id = "s11739", text = "Talk to Lookout Ekahi.", trackerValue = 14 },
    {
      id = "s11740",
      dialog = { "Eye for an Eye miniquest." },
      text = "Talk to Lookout Ekahi again. (Chat 1)",
      trackerValue = 15,
    },
  },
  spec = "1.0",
}
