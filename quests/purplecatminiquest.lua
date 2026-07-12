return {
  id = "purplecatminiquest",
  title = "Purple Cat (miniquest)",
  members = false,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Swept Away" },
      { title = "Gertrude's Cat" }
    }
  },
  itemsRequired = {
    { name = "Cat (not required for full completion)" }
  },
  rewards = { other = { "Magic unguent", "Ability to permanently dye cats purple." } },
  steps = {
    {
      id = "s11290",
      text = "Talk to Wendy, West of Draynor Village Lodestone. (Chat 4-2-OK)",
      trackerValue = 0
    },
    {
      id = "s11291",
      text = "Travel to Betty's Magic Emporium in Port Sarim and enter the trapdoor.",
      trackerValue = 1
    },
    { id = "s11292", text = "Talk to Lottie.", trackerValue = 2 },
    { id = "s11293", text = "Complete the puzzle as follows:", trackerValue = 3 },
    { id = "s11294", text = "Blackbird to empty holding pen", trackerValue = 4 },
    { id = "s11295", text = "Lizard to Blackbird pen", trackerValue = 5 },
    { id = "s11296", text = "Rat to Rat pen", trackerValue = 6 },
    { id = "s11297", text = "Snail to Reptile pen", trackerValue = 7 },
    { id = "s11298", text = "Spider to Spider pen", trackerValue = 8 },
    { id = "s11299", text = "Bat to Snail pen", trackerValue = 9 },
    { id = "s11300", text = "Lizard to Bat pen", trackerValue = 10 },
    { id = "s11301", text = "Spider to Blackbird pen", trackerValue = 11 },
    { id = "s11302", text = "Snail to Spider pen", trackerValue = 12 },
    { id = "s11303", text = "Rat to Reptile pen", trackerValue = 13 },
    { id = "s11304", text = "Spider to Rat pen", trackerValue = 14 },
    { id = "s11305", text = "Lizard to Blackbird pen", trackerValue = 15 },
    { id = "s11306", text = "Bat to Bat pen", trackerValue = 16 },
    { id = "s11307", text = "Snail to Snail pen", trackerValue = 17 },
    { id = "s11308", text = "Lizard to Spider pen", trackerValue = 18 },
    { id = "s11309", text = "Spider to Blackbird pen", trackerValue = 19 },
    { id = "s11310", text = "Rat to Rat pen", trackerValue = 20 },
    { id = "s11311", text = "Lizard to Reptile pen", trackerValue = 21 },
    { id = "s11312", text = "Spider to Spider pen", trackerValue = 22 },
    { id = "s11313", text = "Blackbird to Blackbird pen", trackerValue = 23 },
    { id = "s11314", text = "Open the chest to the northwest and search it.", trackerValue = 24 },
    { id = "s11315", text = "Bring the Magic unguent back to Wendy. (Chat 4)", trackerValue = 25 },
    { id = "s11316", text = "Miniquest Complete!", trackerValue = 26 }
  },
  spec = "1.0"
}
