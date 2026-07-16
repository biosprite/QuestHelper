return {
  id = "crafting_guild_balloon_flight",
  title = "Crafting Guild Balloon Flight",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "CRAFTING_STOCK" },
  requirements = {
    quests = {
      { title = "Enlightened Journey" },
    },
    skills = {
      { level = 30, skill = "Firemaking" },
    },
  },
  itemsRequired = {
    { id = 1521, name = "Oak logs", quantity = 10 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2000 Firemaking XP", "Ability to fly via balloon to the Crafting Guild with 1 oak log" },
  },
  sections = {
    {
      requirements = {
        { id = 1521, name = "Oak logs", quantity = 10 },
      },
      steps = { "topStep" },
      name = "Flying to the Crafting Guild",
    },
  },
  stepDefs = {
    topStep = { id = "topStep", text = "Navigate the balloon on Entrana to the Crafting Guild." },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
  },
  spec = "1.0",
}
