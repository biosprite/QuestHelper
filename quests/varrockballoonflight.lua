return {
  id = "varrock_balloon_flight",
  title = "Varrock Balloon Flight",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "BALLOON_PETS" },
  requirements = {
    quests = {
      { title = "Enlightened Journey" },
    },
    skills = {
      { level = 40, skill = "Firemaking" },
    },
  },
  itemsRequired = {
    { id = 1519, name = "Willow logs", quantity = 10 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2000 Firemaking XP", "Ability to fly via balloon to Varrock with 1 willow log" },
  },
  sections = {
    {
      requirements = {
        { id = 1519, name = "Willow logs", quantity = 10 },
      },
      steps = { "topStep" },
      name = "Flying to Varrock",
    },
  },
  stepDefs = {
    topStep = { id = "topStep", text = "Navigate the balloon on Entrana to Varrock." },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
  },
  spec = "1.0",
}
