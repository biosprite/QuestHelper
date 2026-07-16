return {
  id = "jedhunterminiquest",
  title = "Jed Hunter (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Crafting", level = 91, text = "91 Crafting" },
      { skill = "Hunter", level = 90, text = "90 Hunter" },
    },
    quests = {
      { title = "Impressing the Locals" },
      { title = "Flag Fall" },
      { title = "Head of the Family" },
      { title = "Spiritual Enlightenment" },
    },
    other = {
      { text = "Complete the 'Meet the Assassin' voyage in player-owned port" },
    },
  },
  itemsRequired = {
    { id = 14735, name = "10 driftwood" },
    { id = 38602, name = "5 sea shells" },
    { id = 37745, name = "2 tortle shell bowls" },
    { id = 37758, name = "1 taijitu" },
    { name = "200+ chimes (for supplies)" },
  },
  enemies = {
    { name = "3 Gu ronin (level 119, scale to your level)" },
  },
  rewards = {
    other = {
      "2,000 chimes",
      "10 Taijitu",
      "1 Medium Hunter XP lamp",
      "Goshima teleport tablet in Waiko Reward Shop",
      "'of the Arc' title",
    },
  },
  steps = {
    {
      id = "s11703",
      text = "Talk to Lookout Ekahi beside your ship. (Chat 1-OK-1)",
      trackerValue = 0,
    },
    { id = "s11704", text = "Talk to Bosun Higgs beside your ship. (Chat 1)", trackerValue = 1 },
    { id = "s11705", text = "Talk to Sojobo in the centre of Waiko marketplace.", trackerValue = 2 },
    { id = "s11706", text = "Kill 3 Gu ronin on uncharted isles.", trackerValue = 3 },
    { id = "s11707", text = "Return to Sojobo on Waiko.", trackerValue = 4 },
    { id = "s11708", text = "Return to Bosun Higgs with the Tetsu set. (Chat 1)", trackerValue = 5 },
    { id = "s11709", text = "Items needed: 2 tortle shell bowls.", trackerValue = 6 },
    { id = "s11710", text = "Talk to Navigator Jemi beside your ship. (Chat 1)", trackerValue = 7 },
    {
      id = "s11711",
      text = "Talk to Sea Witch Kaula on the north-western shore of Whale's Maw. (Chat 4)",
      trackerValue = 8,
    },
    {
      id = "s11712",
      text = "Talk to Navigator Jemi while standing next to Kuala.",
      trackerValue = 9,
    },
    {
      id = "s11713",
      text = "Go back to the ship and talk to Navigator Jemi. (Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s11714",
      text = "Items needed: 10 driftwood, 5 Sea shells, 1 taijitu.",
      trackerValue = 11,
    },
    {
      id = "s11715",
      text = "Talk to Quartermaster Gully beside your ship. (Chat 1)",
      trackerValue = 12,
    },
    { id = "s11716", text = "Talk to Rosie in the centre of Waiko.", trackerValue = 13 },
    { id = "s11717", text = "Talk to Rosie again.", trackerValue = 14 },
    {
      id = "s11718",
      text = "Deliver the buoyancy materials back to Quartermaster Gully. (Chat 1)",
      trackerValue = 15,
    },
    { id = "s11719", text = "Talk to Lookout Ekahi. (Chat 1)", trackerValue = 16 },
    {
      id = "s11720",
      text = "Talk to Yuehanxun the Dealer in the south-east of Waiko. She is at the last hut in the South of Waiko, north of the water barrel.",
      trackerValue = 17,
    },
    { id = "s11721", text = "Talk to Lookout Ekahi to set sail. (Chat 1-1)", trackerValue = 18 },
    {
      id = "s11722",
      text = "Once on the ship, talk to Lookout Ekahi again. (Chat 1)",
      trackerValue = 19,
    },
    {
      id = "s11723",
      text = "Once on the other ship, unlock the hold in the centre of the ship. (Chat 1)",
      trackerValue = 20,
    },
    { id = "s11724", text = "Miniquest Complete!", trackerValue = 21 },
  },
  spec = "1.0",
}
