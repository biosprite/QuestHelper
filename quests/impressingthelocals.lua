return {
  id = "impressingthelocals",
  title = "Impressing the Locals",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Impressing the Locals" },
    },
  },
  itemsRequired = {
    { id = 995, name = "1,000 coins" },
  },
  recommended = {
    items = {
      { name = "Activated Port Sarim and Draynor lodestone" },
    },
  },
  rewards = {
    other = { "Access to the Arc", "A fledgling crew to sail you to the Wushanko Isles", "Stan-ing Around Rest animation override" },
  },
  steps = {
    {
      id = "s4014",
      dialog = { "Talk about the Skulls pirate, Jed.", "[Accept Quest]", "About a quartermaster.", "About a navigator.", "About a bosun." },
      highlights = {
        { id = 4650, coords = { 3032, 3190, 0 }, kind = "npc", name = "Trader Stan" },
      },
      text = "Talk to Trader Stan, at south-east dock of Port Sarim (lodestone: Port Sarim). (Chat 2-OK-1-2-3-4)",
      trackerValue = 0,
    },
    {
      id = "s4015",
      highlights = {
        { id = 22930, coords = { 3012, 3185, 0 }, kind = "npc", name = "Guard Captain Roarkwin" },
      },
      text = "Talk to Guard Captain Roarkwin in the Port Sarim Jail located to the west.",
      trackerValue = 1,
    },
    {
      id = "s4016",
      highlights = {
        { coords = { 3033, 3243, 0 }, kind = "tile" },
      },
      info = { "Ignore the dialogue about Meg which triggers after you enter the portal." },
      text = "Enter the Port portal near the north dock.",
      trackerValue = 2,
    },
    {
      id = "s4017",
      highlights = {
        { id = 18807, coords = { 4455, 7526, 0 }, kind = "npc", name = "Seasinger Umi" },
      },
      text = "Talk to Seasinger Umi, south-east of the portal.",
      trackerValue = 3,
    },
    {
      id = "s4018",
      dialog = { "Yes." },
      highlights = {
        { id = 16551, coords = { 4435, 7542, 0 }, kind = "npc", name = "The Barmaid" },
      },
      text = "Talk to The Barmaid, in the bar to the north-west of the portal. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s4019",
      highlights = {
        { id = 22941, coords = { 4446, 7544, 1 }, kind = "npc", name = "Mister Gully" },
        { coords = { 4432, 7547, 0 }, kind = "tile" },
      },
      text = "Climb the stairs and talk to Mister Gully.",
      trackerValue = 5,
    },
    {
      id = "s4020",
      highlights = {
        { id = 26045, coords = { 3091, 3284, 0 }, kind = "npc", name = "Bosun Higgs" },
      },
      text = "Talk to the Black Knight sergeant upstairs in the pottery house south-west of the Draynor lodestone (lodestone: Draynor).",
      trackerValue = 6,
    },
    {
      id = "s4021",
      highlights = {
        { id = 22952, coords = { 2956, 3208, 0 }, kind = "npc", name = "Seasinger Jemi" },
      },
      text = "Talk to Seasinger Jemi at the Rimmington well.",
      trackerValue = 7,
    },
    {
      id = "s4022",
      dialog = { "Talk about the Skulls pirate, Jed." },
      highlights = {
        { id = 4650, coords = { 3032, 3190, 0 }, kind = "npc", name = "Trader Stan" },
      },
      text = "Return to Trader Stan. (Chat 2)",
      trackerValue = 8,
    },
    { id = "s21432", text = "Quest complete!", trackerValue = 9 },
  },
  spec = "1.0",
}
