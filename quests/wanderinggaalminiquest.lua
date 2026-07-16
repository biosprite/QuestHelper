return {
  id = "wanderinggaalminiquest",
  title = "Wandering Ga'al (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "The Brink of Extinction" },
      { title = "Desert Treasure" },
    },
  },
  itemsRequired = {
    { id = 6583, name = "Ring of stone" },
    { id = 4657, name = "Ring of visibility" },
  },
  recommended = {
    items = {
      { name = "TokKul-Zo for quick teleport to the TzHaar City" },
    },
  },
  rewards = { other = { "Ability to read the mysterious bookcase in the Fight Cauldron" } },
  steps = {
    {
      id = "s12012",
      text = "Items required Items from the tool belt are not listed unless they do not work or are not automatically added. The items listed below are not consumed during the miniquest. Ring of stone, Ring of visibility (The Gift from Sliske will not work)",
      trackerValue = 0,
    },
    {
      id = "s12013",
      text = "Use a ring of visibility on a ring of stone anywhere outside of the TzHaar City.",
      trackerValue = 1,
    },
    {
      id = "s12014",
      dialog = { "Can you read the ancient TzHaar Language?", "Go. I'll meet you at the Fight Cauldron." },
      text = "Talk to TzHaar-Ga'al-Kot. (Chat 3-1)",
      trackerValue = 2,
    },
    { id = "s12015", text = "Miniquest Complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
