return {
  id = "civilwariiminiquest",
  title = "Civil War II (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Civil War I (miniquest)" },
      { title = "Daughter of Chaos" },
    },
    other = {
      {
        text = "Completed one Wilderness Flash Event as part of the Walk on the Wildy Side I achievement",
      },
    },
  },
  rewards = { other = { "Small XP lamp", "Infernal Puzzle Box Tier 4." } },
  steps = {
    {
      id = "s11598",
      dialog = { "[Accept Quest]" },
      text = "Talk to Anne Dimitri who is just north of Quercus in the Wilderness. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11600",
      dialog = { "Discuss Civil War II." },
      text = "Talk to Nikkel west of the PvP hatch, west of Quercus (Chat 1-~).",
      trackerValue = 1,
    },
    { id = "s11601", text = "Speak with Anne Dimitri and watch the cutscene.", trackerValue = 2 },
    { id = "s11602", text = "Miniquest complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
