return {
  id = "wendlewicktaskstraderwoes",
  title = "Wendlewick Tasks: Trader Woes",
  members = false,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Visions of Havenhythe" }
    }
  },
  itemsRequired = {
    { name = "30 Iron Nails" }
  },
  rewards = {
    other = { "Access to Bank chests and Deposit boxes around Havenhythe", "Access to the Havenhythe fish farm" }
  },
  steps = {
    {
      id = "s25029",
      text = "Talk to Nathan at bank (Bank) in Wendlewick (lodestone: Wendlewick).",
      trackerValue = 0
    },
    {
      id = "s25030",
      text = "Talk to Adam in his house north of the well (Water Source) in Wendlewick (lodestone: Wendlewick).",
      trackerValue = 1
    },
    {
      id = "s25031",
      text = "Go north-west of Wendlewick (lodestone: Wendlewick) and talk to Geva.",
      trackerValue = 2
    },
    {
      id = "s25032",
      text = "Light the beacon at the peak (lodestone: Eagles' Peak) north of Geva.",
      trackerValue = 3
    },
    { id = "s25033", text = "Talk to Geva.", trackerValue = 4 },
    { id = "s25034", text = "Return and Talk to Adam.", trackerValue = 5 },
    {
      id = "s25035",
      text = "Talk to Maya at the Wendlewick fish farm located on the west-south-west coastline.",
      trackerValue = 6
    },
    {
      id = "s25036",
      text = "Find and push Maya's boat located south-east of the Hollow Hill excavation site (Excavation Site)",
      trackerValue = 7
    },
    {
      id = "s25037",
      text = "Return to the shoreline south-west of Wendlewick (lodestone: Wendlewick)",
      trackerValue = 8
    },
    {
      id = "s25038",
      text = "Inspect Maya's boat, which can be found on the beach east of where Maya was originally spoken to.",
      trackerValue = 9
    },
    {
      id = "s25039",
      info = { "Must be iron, better will not work" },
      text = "Repair Maya's boat.",
      trackerValue = 10
    },
    { id = "s25040", text = "Talk to Maya.", trackerValue = 11 },
    {
      id = "s25041",
      text = "Return to Nathan at the bank (Bank) in Wendlewick (lodestone: Wendlewick).",
      trackerValue = 12
    },
    { id = "s25042", text = "Achievement complete!", trackerValue = 13 }
  },
  spec = "1.0"
}
