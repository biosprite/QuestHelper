return {
  id = "wendlewicktasksfindingtali",
  title = "Wendlewick Tasks: Finding Tali",
  members = false,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Visions of Havenhythe" }
    }
  },
  rewards = {
    other = { "Access to Reuben as a tanner", "Tali as a member of the Archaeology research team." }
  },
  steps = {
    {
      id = "s25014",
      text = "Talk to Tali, she is found at the Archeology Material Caches (Excavation Site) located north-east of Wendlewick (lodestone: Wendlewick). North of Hollow Hill (Chat 1)",
      trackerValue = 0
    },
    {
      id = "s25015",
      text = "Talk to Reuben at the tannery north of Marigold Farm.",
      trackerValue = 1
    },
    { id = "s25016", text = "Return to Tali (Chat 3)", trackerValue = 2 },
    {
      id = "s25017",
      text = "Proceed south to the Wendlewick giant camp excavation site (Excavation Site). Pick up Tali's mattock on the ground within the ruins.",
      trackerValue = 3
    },
    { id = "s25018", text = "Pick up Tali's brush east of the campfire.", trackerValue = 4 },
    { id = "s25019", text = "Pick up Tali's Journal inside the giant cave.", trackerValue = 5 },
    { id = "s25020", text = "Return to Tali. (Chat 3)", trackerValue = 6 },
    {
      id = "s25021",
      text = "Go back to Reuben at the Marigold Farm where Tali will be waiting. Speak to either of them.",
      trackerValue = 7
    },
    { id = "s25022", text = "Achievement complete!", trackerValue = 8 }
  },
  spec = "1.0"
}
