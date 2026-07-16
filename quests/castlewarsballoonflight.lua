return {
  id = "castle_wars_balloon_flight",
  title = "Castle Wars Balloon Flight",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "CASTLEWARS_TIMER" },
  requirements = {
    quests = {
      { title = "Enlightened Journey" },
    },
    skills = {
      { level = 50, skill = "Firemaking" },
    },
  },
  itemsRequired = {
    { id = 1515, name = "Yew logs", quantity = 10 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2000 Firemaking XP", "Ability to fly via balloon to Castle Wars with 1 yew log" },
  },
  sections = {
    {
      requirements = {
        { id = 1515, name = "Yew logs", quantity = 10 },
      },
      steps = { "topStep" },
      name = "Flying to Castle Wars",
    },
  },
  stepDefs = {
    topStep = { id = "topStep", text = "Fly the balloon on Entrana to Castle Wars." },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
  },
  spec = "1.0",
}
