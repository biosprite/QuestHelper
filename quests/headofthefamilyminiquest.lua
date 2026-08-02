return {
  id = "headofthefamilyminiquest",
  title = "Head of the Family (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Cooking", level = 91, text = "91 Cooking" },
      { skill = "Fishing", level = 90, text = "90 Fishing" },
      { skill = "Woodcutting", level = 90, text = "90 Woodcutting" },
    },
    quests = {
      { title = "Impressing the Locals" },
    },
  },
  itemsRequired = {
    { name = "450 chimes" },
    { id = 37770, name = "5 bamboo" },
    { name = "15 fish oil" },
  },
  enemies = {
    { name = "Cap'n Ekahi" },
    { name = "2 Cyclops labourers" },
  },
  rewards = {
    other = {
      "1,000 chimes",
      "5 Taijitu",
      "30 Fish oil",
      "4 Bundles of bamboo",
      "1 Medium Agility XP lamp",
      "Moai decoration in the Waiko Reward Shop",
      "An additional crew member",
    },
  },
  steps = {
    {
      id = "s11672",
      dialog = { "[Accept Quest]", "Hello. Who are you?", "Farewell." },
      text = "Talk to the Waiko moai on the hill north-east of Waiko (if you have just completed Impressing the Locals you may need to relog for the chat options to appear). (Chat OK-1-4)",
      trackerValue = 0,
    },
    { id = "s11673", text = "Charter a ship to Aminishi.", trackerValue = 1 },
    {
      id = "s11674",
      text = "Run north along the west coast and talk to Aminishi moai.",
      trackerValue = 2,
    },
    {
      id = "s11675",
      text = "Sail back to Waiko and talk to Rosie in the north-west section of the marketplace. Don't buy any supplies.",
      trackerValue = 3,
    },
    {
      id = "s11676",
      text = "Run south-east past the bamboo stalks and talk to Yuehanxun the Dealer.",
      trackerValue = 4,
    },
    { id = "s11677", text = "Pay her 15 fish oil.", trackerValue = 5 },
    {
      id = "s11678",
      dialog = { "Tell me of the moai that travelled on water." },
      text = "Sail to Whale's Maw and on the north-west coast, talk to Sea Witch Kaula. (Chat 3)",
      trackerValue = 6,
    },
    {
      id = "s11679",
      text = "Return to Rosie for a soil bag. Don't buy any supplies.",
      trackerValue = 7,
    },
    { id = "s11680", text = "Sail to Aminishi and fill the bag on the beach.", trackerValue = 8 },
    {
      id = "s11681",
      text = "Return to Rosie (with filled bag and 5 bamboo) and confirm the payment. Don't buy any supplies.",
      trackerValue = 9,
    },
    {
      id = "s11682",
      text = "Sail to Aminishi, run east and talk to Cap'n Ekahi. Confirm the payment of 300 chimes.",
      trackerValue = 10,
    },
    { id = "s11683", text = "Talk to Aminishi moai, north of your ship.", trackerValue = 11 },
    { id = "s11684", text = "Prepare for a fight scaled to your combat level.", trackerValue = 12 },
    { id = "s11685", text = "Use the Rowboat next to Cap'n Ekahi on Aminishi.", trackerValue = 13 },
    {
      id = "s11686",
      text = "Enable melee protection and defeat the 3 cyclopes. There is a safespot behind the mast.",
      trackerValue = 14,
    },
    { id = "s11687", text = "Return to Waiko moai where you started the quest.", trackerValue = 15 },
    { id = "s11688", text = "Miniquest complete!", trackerValue = 16 },
  },
  spec = "1.0",
}
