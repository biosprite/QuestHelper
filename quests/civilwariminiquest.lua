return {
  id = "civilwariminiquest",
  title = "Civil War I (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Daughter of Chaos" }
    }
  },
  recommended = {
    items = {
      {
        name = "Wilderness sword 1 or better for teleporting to Edgeville or activated Edgeville lodestone"
      },
      {
        name = "Falador Teleport, activated Falador lodestone or Master archaeologist's outfit to get to the White Knights' Castle"
      }
    }
  },
  enemies = {
    {
      name = "144 demons in the Wilderness as part of the Gross Misconduct achievement (can be done prior to starting the miniquest)"
    }
  },
  rewards = { other = { "Small XP lamp", "Infernal Puzzle Box Tier 3." } },
  steps = {
    {
      id = "s11592",
      text = "Talk to Adrasteia on the 3rd floor^([US]) of the White Knights' Castle east side to start the quest. (Chat OK-~)",
      trackerValue = 0
    },
    {
      id = "s11593",
      text = "Teleport to Edgeville and talk to Anne Dimitri, who is just north of Quercus in the Wilderness.",
      trackerValue = 1
    },
    {
      id = "s11594",
      text = "Kill 144 demons in the Wilderness for the Gross Misconduct achievement if not already completed.",
      trackerValue = 2
    },
    { id = "s11595", text = "Return to Anne Dimitri for a cutscene.", trackerValue = 3 },
    { id = "s11596", text = "Have one free inventory slot for the reward item.", trackerValue = 4 },
    { id = "s11597", text = "Miniquest Complete!", trackerValue = 5 }
  },
  spec = "1.0"
}
