return {
  id = "wendlewicktaskstheluteoflove",
  title = "Wendlewick Tasks: The Lute of Love",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Crafting", level = 20, text = "20 Crafting" },
      { skill = "Fletching", level = 40, text = "40 Fletching" }
    },
    quests = {
      { title = "Visions of Havenhythe" }
    }
  },
  itemsRequired = {
    { id = 1515, name = "3 Yew Logs" },
    { id = 1517, name = "10 Maple Logs" },
    { name = "15 Sinew (obtainable)" }
  },
  rewards = {
    other = { "Access to Dalia's tree nursery.", "Tree farming plot", "Fruit tree farming plot", "3 Eternal magic saplings" }
  },
  steps = {
    {
      id = "s25023",
      highlights = {
        { id = 50000, coords = { 3497, 1414, 0 }, kind = "npc", name = "Dalia" }
      },
      text = "Talk to Dalia at the farm west of the Shrine of Inanna.",
      trackerValue = 0
    },
    {
      id = "s25024",
      dialog = { "Talk about Dalia's lute." },
      highlights = {
        { id = 50000, coords = { 3481, 1573, 0 }, kind = "npc", name = "Adam" }
      },
      text = "Talk to Adam north from well at Wendlewick (lodestone: Wendlewick). (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s25025",
      text = "With the lute blueprint and logs in your backpack, Fletch an unstrung lute.",
      trackerValue = 2
    },
    {
      id = "s25026",
      info = { "Use 15 raw beef on a range and select the sinew option.", "Players can obtain raw beef from cows at the Marigold Farm." },
      text = "String the unstrung lute into a lute.",
      trackerValue = 3
    },
    {
      id = "s25027",
      highlights = {
        { id = 50000, coords = { 3497, 1414, 0 }, kind = "npc", name = "Dalia" }
      },
      text = "Return to Dalia.",
      trackerValue = 4
    },
    {
      id = "s25028",
      dialog = { "Can I plant these trees elsewhere?" },
      info = { "You can now collect 3 Eternal Magic Saplings from Heedi at the Eternal Magic Trees north of Eagles' Peak (lodestone: Eagles' Peak) (Chat 4)" },
      text = "Achievement complete!",
      trackerValue = 5
    }
  },
  spec = "1.0"
}
