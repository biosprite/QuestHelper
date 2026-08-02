return {
  id = "theneedleskips",
  title = "The Needle Skips",
  members = true,
  questPoints = 1,
  recommended = {
    items = {
      { name = "Four empty backpack spaces" },
      {
        name = "Phoenix Lair Teleport, access to the fairy ring AKQ, or Memory strands for quick access to the quest area",
      },
    },
  },
  rewards = {
    other = { "1 small XP lamp", "If you unlock all chapters: 1 medium XP lamp", "If you unlock all words: 1 large XP lamp", "The Needle" },
  },
  steps = {
    {
      id = "s9551",
      text = "Before starting the quest, you must know that you have the option to enter more words for full completion. (View Images for Words)",
      trackerValue = 0,
    },
    {
      id = "s9552",
      text = "If you progress through the story you will not be able to go back until the quest is complete then you can redo the quest and enter the words.",
      trackerValue = 1,
    },
    {
      id = "s9553",
      text = "Start off using the fairy ring code AKQ or a Phoenix Lair Teleport scroll (can be bought on the Grand Exchange).",
      trackerValue = 2,
    },
    {
      id = "s9554",
      text = "Run west of the Piscatoris Fishing Colony until you find a house.",
      trackerValue = 3,
    },
    {
      id = "s9555",
      dialog = { "[Accept Quest]" },
      text = "Cross the water eastward over the rocks and go east to search the Needle. (Chat OK)",
      trackerValue = 4,
    },
    {
      id = "s9556",
      text = "After the cutscene investigate the body on the ground.",
      trackerValue = 5,
    },
    {
      id = "s9557",
      text = "Search the Needle to obtain the shard of the needle.",
      trackerValue = 6,
    },
    { id = "s9558", text = "Commune with the shard.", trackerValue = 7 },
    { id = "s9559", text = "Enter the word fire.", trackerValue = 8 },
    {
      id = "s9560",
      text = "Go into the house to the north-west and interact/explore the fireplace.",
      trackerValue = 9,
    },
    {
      id = "s9561",
      dialog = { "Yes. Continue to Chapter 2" },
      text = "Go back to where the Needle is on the hill to the south-east and enter the temporal portal. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s9562",
      text = "Commune with the shard again and enter the word birthday.",
      trackerValue = 11,
    },
    {
      id = "s9563",
      text = "Descend the stairs to the east and go back to the Needle.",
      trackerValue = 12,
    },
    { id = "s9564", dialog = { "Yes. Continue to Chapter 3" }, text = "Enter the temporal portal. (Chat 1)", trackerValue = 13 },
    {
      id = "s9565",
      text = "Commune with the shard again and enter the word wenla.",
      trackerValue = 14,
    },
    { id = "s9566", dialog = { "Continue to the finale" }, text = "Go back to the Needle and search it. (Chat 1)", trackerValue = 15 },
    {
      id = "s9567",
      text = "Run back towards the house and harvest the buckthorn bush near the river twice.",
      trackerValue = 16,
    },
    { id = "s9568", text = "Grind and crush both the leaf and berry.", trackerValue = 17 },
    {
      id = "s9569",
      text = "Go upstairs in the house and give Primrose the smelling salts. Go back downstairs, search the bookcase to the north-east.",
      trackerValue = 18,
    },
    {
      id = "s9570",
      dialog = { "Name the demon", "Metum" },
      text = "Talk to Megan. (Chat 1), then choose option: Metum.",
      trackerValue = 19,
    },
    {
      id = "s9571",
      text = "Use the bottle of crushed berries on the stove on the west side of the house.",
      trackerValue = 20,
    },
    {
      id = "s9572",
      text = "Return back to the Needle and use the buckthorn salve on Gail.",
      trackerValue = 21,
    },
    { id = "s9573", text = "Talk to Megan.", trackerValue = 22 },
    {
      id = "s9574",
      text = "Go back to the Needle and pick up the note from gail.",
      trackerValue = 23,
    },
    {
      id = "s9575",
      text = "Read the note then return to Megan inside the house.",
      trackerValue = 24,
    },
    { id = "s9576", text = "Quest complete!", trackerValue = 25 },
  },
  spec = "1.0",
}
