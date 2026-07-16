return {
  id = "grand_tree_balloon_flight",
  title = "Grand Tree Balloon Flight",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TREEQUEST" },
  requirements = {
    quests = {
      { title = "Enlightened Journey" },
    },
    skills = {
      { level = 60, skill = "Firemaking" },
    },
  },
  itemsRequired = {
    { id = 1513, name = "Magic logs", quantity = 3 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2000 Firemaking XP", "Ability to fly via balloon to the Grand Tree with 1 magic log" },
  },
  sections = {
    {
      requirements = {
        { id = 1513, name = "Magic logs", quantity = 3 },
      },
      steps = { "topStep" },
      name = "Flying to the Grand Tree",
    },
  },
  stepDefs = {
    topStep = { id = "topStep", text = "Navigate the balloon on Entrana to the Grand Tree." },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
  },
  spec = "1.0",
}
