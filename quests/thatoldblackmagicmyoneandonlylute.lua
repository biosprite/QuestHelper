return {
  id = "thatoldblackmagicmyoneandonlylute",
  title = "That Old Black Magic: My One and Only Lute",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 32, text = "32 Necromancy" },
    },
    quests = {
      { title = "The Blood Pact" },
    },
  },
  enemies = {
    { name = "Dragith Nurn (level 26; must be killed with necromancy)" },
  },
  rewards = { other = { "5,000 Necromancy XP lamp", "10 vessel souls" } },
  steps = {
    {
      id = "s8222",
      dialog = { "[Accept Quest]" },
      text = "Talk to Lady Grey, behind Death in the City of Um and agree to get her guitar back. (Chat OK)",
      trackerValue = 0,
    },
    { id = "s8223", text = "Travel to Lumbridge Catacombs.", trackerValue = 1 },
    {
      id = "s8224",
      text = "At the end of the catacombs, kill Dragith Nurn using Necromancy and pick up Lady Grey's guitar.",
      trackerValue = 2,
    },
    {
      id = "s8225",
      dialog = { "Yes.", "Trumpeter.", "None right now." },
      text = "Return to the City of Um and speak to Lady Grey. Hand her the guitar. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s8226",
      text = "Completed The First Part of That Old Black Magic: My One and Only Lute",
      trackerValue = 4,
    },
  },
  spec = "1.0",
}
