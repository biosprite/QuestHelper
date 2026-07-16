return {
  id = "spiritualenlightenmentminiquest",
  title = "Spiritual Enlightenment (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Slayer", level = 90, text = "90 Slayer" },
    },
    quests = {
      { title = "Impressing the Locals" },
    },
    other = {
      { text = "Complete the 'Meet the Assassin' voyage in player-owned port" },
    },
  },
  enemies = {
    { name = "Sotapanna, Sakadagami, and/or Anagami (level 111, 118 and 124 respectively)" },
  },
  rewards = {
    other = { "250 chimes", "3 Taijitu", "1 Medium Slayer XP lamp", "Access to Aminishi's Spirit Realm and arhat dragons" },
  },
  steps = {
    {
      id = "s11689",
      text = "Charter a ship to Aminishi and talk to Ling (if you have just completed Impressing the Locals you may need to relog for the chat option to show up). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11690",
      text = "Slay creatures on the island until you receive 3 books.",
      trackerValue = 1,
    },
    {
      id = "s11691",
      text = "Read each book after it's dropped or you will receive duplicates.",
      trackerValue = 2,
    },
    { id = "s11692", text = "The 3 book names are:", trackerValue = 3 },
    { id = "s11693", text = "The Path of the Dragon", trackerValue = 4 },
    { id = "s11694", text = "The Path of the Monk", trackerValue = 5 },
    { id = "s11695", text = "The Path of the Elemental", trackerValue = 6 },
    { id = "s11696", text = "The 3 creatures are equally likely to drop a book.", trackerValue = 7 },
    {
      id = "s11697",
      text = "Pick up some spirit dragon charms because you will need 1-2 later. (Note: Ensure to have toggled off your spirit imp destroy option)",
      trackerValue = 8,
    },
    { id = "s11698", text = "Return to Ling.", trackerValue = 9 },
    {
      id = "s11699",
      text = "Enter the well of spirits on the middle tier to travel to the spirit realm.",
      trackerValue = 10,
    },
    {
      id = "s11700",
      text = "Head south-west and talk to Yulong on the shore. He is exactly where you would find Ling outside the spirit realm. (Chat ~)",
      trackerValue = 11,
    },
    { id = "s11701", text = "Return to Ling.", trackerValue = 12 },
    { id = "s11702", text = "Miniquest complete!", trackerValue = 13 },
  },
  spec = "1.0",
}
