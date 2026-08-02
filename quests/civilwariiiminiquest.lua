return {
  id = "civilwariiiminiquest",
  title = "Civil War III (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Farming", level = 50, text = "50 Farming" },
    },
    quests = {
      { title = "Civil War II (miniquest)" },
      { title = "Civil War I (miniquest)" },
      { title = "Daughter of Chaos" },
    },
  },
  recommended = {
    items = {
      { id = 54003, name = "Sand seed or Mystical sand seed for fast access to the Garden of Kharid" },
    },
  },
  rewards = { other = { "Small XP lamp", "Infernal Puzzle Box Tier 5." } },
  steps = {
    {
      id = "s11603",
      dialog = { "[Accept Quest]" },
      text = "Talk to Anne Dimitri, who is just north of Quercus in the Wilderness. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11604",
      dialog = { "How's it going? (Civil War III)" },
      text = "Head to the Garden of Kharid and talk to Polletix. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s11605",
      text = "If you haven't done so already, complete the Power Planter achievement, which involves earning 250 Crux Eqal favour and purchasing the first unlock in Sydekix's Shop of Balance. You can earn favour by planting and harvesting herbs from any herb patch in the game, including the one in the Garden of Kharid. You can right click Polletix to learn the daily herb, which always grants the maximum of 50 favour per seed planted. You will need to talk to Polletix again after completing the achievement. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s11606",
      text = "Return to Anne Dimitri and talk to her for a cutscene.",
      trackerValue = 3,
    },
    {
      id = "s11607",
      text = "Head to the Falador Castle throne room (3rd floor^([US])) and speak to Adrasteia.",
      trackerValue = 4,
    },
    { id = "s11608", text = "Miniquest complete!", trackerValue = 5 },
  },
  spec = "1.0",
}
