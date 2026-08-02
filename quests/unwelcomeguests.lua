return {
  id = "unwelcomeguests",
  title = "Unwelcome Guests",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 50, text = "50 Construction" },
      { skill = "Slayer", level = 10, text = "10 Slayer" },
    },
    quests = {
      { title = "Murder on the Border" },
      { title = "New Foundations" },
    },
    other = {
      { text = "Must have built Town Hall (Tier 1)" },
      { text = "Must have built Command Centre (Tier 1)" },
      { text = "Must have built Workshop (Tier 1)" },
      { text = "Must have built Chapel (Tier 1)" },
      { text = "Ironmen: 40 Woodcutting" },
    },
  },
  itemsRequired = {
    { id = 54850, name = "14 maple frames" },
    { id = 54460, name = "6 stone wall segments" },
    { name = "168 maple planks to make maple frames" },
    { name = "24 limestone bricks to make stone wall segments" },
  },
  enemies = {
    { name = "20 fetid zombies (level 66)" },
    {
      name = "Parts of the quest will have you building in places where more fetid zombies are located. You do not have to kill them, but should be able to withstand their attacks.",
    },
  },
  rewards = {
    other = {
      "Ability to build all three tiers of the Fort Forinthry guardhouse.",
      "The Raptor will operate as a slayer master inside Fort Forinthry.",
      "Access to the crypt north of Fort Forinthry",
    },
  },
  steps = {
    {
      id = "s10440",
      dialog = { "Talk about 'Unwelcome Guests'.", "[Accept Quest]" },
      text = "Talk to Overseer Siv in the Command Centre at Fort Forinthry. (Chat 2-OK)",
      trackerValue = 0,
    },
    { id = "s10441", text = "Talk to the Raptor, to the west.", trackerValue = 1 },
    { id = "s10442", dialog = { "Yes." }, text = "Go to the northern gates and open them. (Chat 1)", trackerValue = 2 },
    { id = "s10443", text = "Head west and slay ten fetid zombies.", trackerValue = 3 },
    { id = "s10444", text = "Talk to the Raptor once back inside the fort.", trackerValue = 4 },
    { id = "s10445", dialog = { "Talk about 'Unwelcome Guests'." }, text = "Talk to Bill. (Chat 1)", trackerValue = 5 },
    {
      id = "s10446",
      dialog = { "Yes, I understand the restrictions." },
      text = "Leave via the northern gates into the Wilderness. (Chat 1)",
      trackerValue = 6,
    },
    {
      id = "s10447",
      text = "Fully construct defences at the building supplies along the walls. Turning off auto-retaliate is recommended, otherwise construction will be interrupted when you are attacked.",
      trackerValue = 7,
    },
    { id = "s10448", text = "Three just outside the western walls of the fort.", trackerValue = 8 },
    { id = "s10449", text = "Two just outside the northern walls of the fort.", trackerValue = 9 },
    { id = "s10450", text = "One just outside the eastern walls of the fort.", trackerValue = 10 },
    {
      id = "s10451",
      dialog = { "Talk about 'Unwelcome Guests'." },
      text = "Talk to Overseer Siv in the Command Centre. (Chat 2)",
      trackerValue = 11,
    },
    { id = "s10452", dialog = { "Talk about 'Unwelcome Guests'." }, text = "Talk to Bill. (Chat 1)", trackerValue = 12 },
    {
      id = "s10453",
      text = "Start building the Guardhouse at the Fort Forinthry blueprints table.",
      trackerValue = 13,
    },
    { id = "s10454", text = "Talk with the Raptor.", trackerValue = 14 },
    { id = "s10455", text = "Watch the cutscene.", trackerValue = 15 },
    { id = "s10456", dialog = { "Yes." }, text = "Go to the northern gates and open them. (Chat 1)", trackerValue = 16 },
    { id = "s10457", text = "Head west and slay another ten fetid zombies.", trackerValue = 17 },
    { id = "s10458", text = "Watch the cutscene.", trackerValue = 18 },
    { id = "s10459", text = "Go back to the Raptor.", trackerValue = 19 },
    { id = "s10460", text = "Quest complete!", trackerValue = 20 },
  },
  spec = "1.0",
}
