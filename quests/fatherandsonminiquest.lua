return {
  id = "fatherandsonminiquest",
  title = "Father and Son (miniquest)",
  members = true,
  questPoints = 0,
  recommended = {
    items = {
      { name = "Enchanted lyre for quick teleport to Rellekka" },
    },
  },
  rewards = { other = { "A Medium Hunter XP lamp" } },
  steps = {
    {
      id = "s11109",
      dialog = { "Tell me more about yourself.", "[Accept Quest]" },
      text = "Talk to Irwinsson. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11110",
      text = "Talk to Sigli the Huntsman located at the main gate of Rellekka.",
      trackerValue = 1,
    },
    {
      id = "s11111",
      dialog = { "Talk about Sigli." },
      text = "Head back to Anachronia and give Irwinsson his greatbow. (Chat 1)",
      trackerValue = 2,
    },
    { id = "s11112", text = "Miniquest Complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
