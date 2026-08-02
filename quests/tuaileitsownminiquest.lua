return {
  id = "tuaileitsownminiquest",
  title = "Tuai Leit's Own (miniquest)",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Divination", level = 90, text = "90 Divination" },
      { skill = "Farming", level = 86, text = "86 Farming" },
      { skill = "Woodcutting", level = 90, text = "90 Woodcutting" },
    },
    quests = {
      { title = "Impressing the Locals" },
      { title = "Harbinger (miniquest)" },
    },
  },
  itemsRequired = {
    { id = 38627, name = "30 rumberries" },
    { name = "30 positive energies" },
    { name = "atleast 1 spirit dragon charm" },
  },
  recommended = {
    items = {
      { name = "Arc journal for teleporting to The Arc" },
    },
  },
  rewards = {
    other = { "500 chimes", "2 Taijitu", "50 Rumberry", "50 Ancestral energy", "Tuai Leit teleport tablet in the Waiko Reward Shop" },
  },
  steps = {
    {
      id = "s11750",
      text = "Items required Items from the tool belt are not listed unless they do not work or are not automatically added. 30 rumberries, 30 positive energies, At least 1 Spirit dragon charm",
      trackerValue = 0,
    },
    {
      id = "s11751",
      dialog = { "Tuai Leit's Own miniquest.", "[Accept Quest]" },
      text = "Talk to Navigator Jemi (if you have just completed the Harbinger miniquest you may need to relog for the chat option to show up). (Chat 1-OK)",
      trackerValue = 1,
    },
    { id = "s11752", text = "Travel to Tuai Leit.", trackerValue = 2 },
    { id = "s11753", text = "Talk to Sensei Hakase in the middle of the island.", trackerValue = 3 },
    {
      id = "s11754",
      text = "If you don't have them already, pick 30 rumberries at the south-west farming spot.",
      trackerValue = 4,
    },
    { id = "s11755", text = "Talk twice to Cheri the gnome on the south coast.", trackerValue = 5 },
    {
      id = "s11756",
      dialog = { "Tuai Leit's Own miniquest." },
      text = "Take the rumberry elixir to Lookout Ekahi. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s11757",
      text = "Do not exit the dialogue or you will have to get another elixir.",
      trackerValue = 7,
    },
    { id = "s11758", text = "Return to Sensei Hakase.", trackerValue = 8 },
    {
      id = "s11759",
      text = "Chop down the inferior bamboo to the west of the island to reach Tuai Leit moai.",
      trackerValue = 9,
    },
    {
      id = "s11760",
      dialog = { "I seek a cure for a spiritual affliction." },
      text = "Talk to Tuai Leit moai. (Chat 3)",
      trackerValue = 10,
    },
    {
      id = "s11761",
      text = "If you don't have them already, harvest 30 positive energy from Cyclosis island.",
      trackerValue = 11,
    },
    {
      id = "s11762",
      text = "Travel to Aminishi with some Spirit dragon charms.",
      trackerValue = 12,
    },
    {
      id = "s11763",
      text = "Enter the spirit realm via the well of spirits in the easternmost part of the island near the Sakadagami.",
      trackerValue = 13,
    },
    {
      id = "s11764",
      text = "Talk twice to Yulong in the spirit realm, on the south beach.",
      trackerValue = 14,
    },
    {
      id = "s11765",
      text = "Hand him the positive energy to trigger a cutscene with a white flash.",
      trackerValue = 15,
    },
    {
      id = "s11766",
      text = "Finish dialogue or you have to give positive energy again.",
      trackerValue = 16,
    },
    {
      id = "s11767",
      text = "Leave the spirit realm. You can quickly leave by exiting to lobby or by logging out then back in.",
      trackerValue = 17,
    },
    { id = "s11768", dialog = { "Tuai Leit's Own miniquest." }, text = "Talk to Lookout Ekahi. (Chat 1)", trackerValue = 18 },
    { id = "s11769", text = "Talk to Sensei Hakase in Tuai Leit.", trackerValue = 19 },
    { id = "s11770", text = "Talk to Sensei Seaworth nearby.", trackerValue = 20 },
    { id = "s11771", text = "Talk to Sojobo in the Waiko marketplace.", trackerValue = 21 },
    { id = "s11772", dialog = { "Tuai Leit's Own miniquest." }, text = "Talk to Navigator Jemi. (Chat 1)", trackerValue = 22 },
    { id = "s11773", text = "Miniquest Complete!", trackerValue = 23 },
  },
  spec = "1.0",
}
