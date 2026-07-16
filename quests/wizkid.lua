return {
  id = "wizkid",
  title = "Wiz Kid",
  members = false,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Magic", level = 33, text = "33 Magic" },
    },
  },
  itemsRequired = {
    { id = 556, name = "8 Air Runes" },
    { id = 555, name = "6 Water Runes" },
    { id = 557, name = "4 Earth Runes" },
    { id = 561, name = "2 Nature Runes" },
    { id = 563, name = "4 Law Runes" },
  },
  recommended = {
    items = {
      { name = "Stardust for a quick teleport to the Wizards' Tower" },
    },
  },
  rewards = {
    other = {
      "10,000 coins",
      "Magic XP Lamp (3,500 Magix XP)",
      "Ben's spare hat",
      "Right click option added on Wendlewick Teleport to Marigold Farm",
    },
  },
  steps = {
    {
      id = "s24507",
      dialog = { "Accept Quest", "What could go wrong? Let's learn!" },
      text = "Talk to Ben at Marigold Farm in Havenhythe. (Chat OK-2)",
      trackerValue = 0,
    },
    {
      id = "s24508",
      dialog = { "Yes, I brought enough runes for me too." },
      text = "Talk to Ben again to give him the runes. (Chat 1)",
      trackerValue = 1,
    },
    { id = "s24509", text = "Talk to him again.", trackerValue = 2 },
    {
      id = "s24510",
      text = "Cast the Wendlewick Teleport (Wendlewick teleport) from your teleport spells.",
      trackerValue = 3,
    },
    { id = "s24511", text = "Talk to Ben again.", trackerValue = 4 },
    {
      id = "s24512",
      text = "Enter the windmill (Windmill) to the north, *right-click* climb top on the ladder and talk to Ben.",
      trackerValue = 5,
    },
    {
      id = "s24513",
      text = "Go back to the bottom floor and talk to him outside.",
      trackerValue = 6,
    },
    {
      id = "s24514",
      text = "Go into the farmhouse to the south and take the flowers off the counter in the eastern room.",
      trackerValue = 7,
    },
    { id = "s24515", text = "Place the flowers on the stool east of Ben.", trackerValue = 8 },
    {
      id = "s24516",
      text = "Cast Telekenetic grab (Telekinetic Grab) on the bunch of flowers.",
      trackerValue = 9,
    },
    {
      id = "s24517",
      text = "Place the flowers back on the stool and talk to Ben.",
      trackerValue = 10,
    },
    {
      id = "s24518",
      text = "On the western side of the farmhouse dig in the dirt mound for 2 sets of crow bones.",
      trackerValue = 11,
    },
    { id = "s24519", text = "Return to Ben and place a bone on the stool.", trackerValue = 12 },
    {
      id = "s24520",
      text = "Cast the Bones to Bananas(Bones to Bananas) spell.",
      trackerValue = 13,
    },
    { id = "s24521", text = "Talk to Ben.", trackerValue = 14 },
    {
      id = "s24597",
      dialog = { "Talk about 'Wiz Kid'." },
      highlights = {
        { id = 21313, coords = { 3096, 3147, 2 }, kind = "npc", name = "Archmage Sedridor" },
      },
      info = { "You can use stardust to get very close." },
      text = "Go to the 3rd floor^([US]) of the Wizards' Tower and talk to Archmage Sedridor. (Chat 1)",
      trackerValue = 15,
    },
    {
      id = "s24598",
      dialog = { "Talk about 'Wiz Kid'." },
      highlights = {
        { id = 18841, coords = { 3092, 3156, 1 }, kind = "npc", name = "Wizard Isidor" },
      },
      text = "Go down one floor and talk to Wizard Isidor to the west. (Chat 1)",
      trackerValue = 16,
    },
    {
      id = "s24599",
      dialog = { "Yes." },
      text = "Return to Ben and talk to him. (Chat 1)",
      trackerValue = 17,
    },
    { id = "s24600", text = "Quest Complete!", trackerValue = 18 },
  },
  spec = "1.0",
}
