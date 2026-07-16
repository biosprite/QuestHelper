return {
  id = "hermitpermits",
  title = "Hermit Permits",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 5, text = "5 Construction" },
      { skill = "Crafting", level = 15, text = "15 Crafting" },
    },
    quests = {
      { title = "Visions of Havenhythe" },
    },
  },
  itemsRequired = {
    { id = 1759, name = "Ball of wool" },
    { id = 401, name = "6 seaweed" },
    { id = 954, name = "3 ropes" },
  },
  enemies = {
    { name = "You will need to kill a number of low-level crabs" },
  },
  rewards = {
    other = { "Crafting XP lamp (1,000 Crafting XP)", "Construction XP lamp (500 Construction XP)", "Snippers." },
  },
  steps = {
    {
      id = "s24486",
      dialog = { "HELP NEEDED! Crabs running amok.", "Accept Quest" },
      text = "Read the Noticeboard in Wendlewick(lodestone: Wendlewick), just north of the Burnt Lobster Tavern (Pub / Bar). (Chat 4-OK)",
      trackerValue = 0,
    },
    {
      id = "s24488",
      dialog = {
        "Talk about 'Hermit Permits'.",
        "Any option",
        "I could try herding them out?",
        "What if I threatened them?",
        "I could just kill them all.",
      },
      text = "Talk to Grocer Hannah in the eastern Wendlewick food shop (Food Shop), east of the bank. (Chat 1-~-1-2-3)",
      trackerValue = 1,
    },
    { id = "s24489", text = "Talk to Shelly, the crab in the store.", trackerValue = 2 },
    { id = "s24490", text = "Follow Shelly, talking to it every time it stops.", trackerValue = 3 },
    { id = "s24491", text = "Enter the cave entrance to the north.", trackerValue = 4 },
    { id = "s24492", text = "Talk to Hermit.", trackerValue = 5 },
    { id = "s24493", text = "Kill one of the crabs for a fresh crab claw.", trackerValue = 6 },
    { id = "s24494", text = "Craft the claw into an crab amulet (unstrung).", trackerValue = 7 },
    {
      id = "s24495",
      text = "Use the claw on a ball of wool to make a crab amulet.",
      trackerValue = 8,
    },
    {
      id = "s24496",
      dialog = { "Any option" },
      text = "Talk to Hermit again. (Chat ~)",
      trackerValue = 9,
    },
    { id = "s24497", text = "Equip the crabulet and talk to Shelly.", trackerValue = 10 },
    {
      id = "s24498",
      text = "Back at the Wendlewick (lodestone: Wendlewick) grocery store (Food Shop), and talk to Shelly.",
      trackerValue = 11,
    },
    {
      id = "s24499",
      info = { "Fairy ring BKS" },
      text = "South of the Shrine of Inanna, go to the beach and talk to any of the crabs (Finn, Sandy or Kai).",
      trackerValue = 12,
    },
    {
      id = "s24500",
      dialog = { "Talk about 'Hermit Permits'." },
      text = "Talk to Adam in his house in Wendlewick(lodestone: Wendlewick), north of the well(Water Source). (Chat 2)",
      trackerValue = 13,
    },
    {
      id = "s24501",
      dialog = { "Talk about 'Hermit Permits'." },
      text = "Talk to Zeke in the building to the east. (Chat 1)",
      trackerValue = 14,
    },
    {
      id = "s24502",
      dialog = { "Talk about 'Hermit Permits'." },
      text = "Talk to Esther upstairs in the Lighthouse. (Chat 1)",
      trackerValue = 15,
    },
    {
      id = "s24503",
      dialog = { "Talk about 'Hermit Permits'." },
      info = { "The stall owners work for this." },
      text = "Talk to 5 different villagers around Wendlewick to get them to sign the forms. (Chat 1)",
      trackerValue = 16,
    },
    {
      id = "s24504",
      dialog = { "Talk about 'Hermit Permits'." },
      text = "Talk to either Adam, Esther or Zeke again.",
      trackerValue = 17,
    },
    {
      id = "s24505",
      info = {
        "If you need seaweed, collect 6 pieces from the beach west of Wendlewick.",
        "If you have the Lorehound pet quest supplies track unlocked you can interact with the pet to obtain the ropes.",
        "BKS",
      },
      text = "Go back to the southern beach and talk to one of the crab leaders.",
      trackerValue = 18,
    },
    {
      id = "s24676",
      text = "Build the 3 piles of driftwood into driftwood huts.",
      trackerValue = 19,
    },
    { id = "s24677", text = "Talk to Finn, Sandy or Kai.", trackerValue = 20 },
    { id = "s24678", text = "Quest complete!", trackerValue = 21 },
  },
  spec = "1.0",
}
