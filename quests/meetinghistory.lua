return {
  id = "meetinghistory",
  title = "Meeting History",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Herblore", level = 3, text = "3 Herblore" },
    },
    quests = {
      { title = "Making History" },
      { title = "Priest in Peril" },
      { title = "The Restless Ghost" },
    },
  },
  itemsRequired = {
    { name = "Enchanted key from Making History" },
  },
  recommended = {
    items = {
      { id = 39372, name = "Traveller's necklace" },
    },
  },
  rewards = {
    other = {
      "Tome containing 2,500 XP in 3 skills",
      "Even more treasure hunting with the enchanted key",
      "5 kudos from the Varrock museum if you talk to Historian Minas",
    },
  },
  steps = {
    {
      id = "s4774",
      highlights = {
        { id = 2932, coords = { 2436, 3347, 0 }, kind = "npc", name = "Jorral" },
      },
      text = "Go to the Outpost and speak to Jorral. Accept his offer to bank your items. (Chat 2-OK-1-1)",
      trackerValue = 0,
    },
    {
      id = "s4775",
      text = "Run east to the sheep pen across the river, or run north-west from Ardougne lodestone.",
      trackerValue = 1,
    },
    {
      id = "s4776",
      text = "Right-click rub the key (stand on the flowers west of the sheep pen west of the lodestone image is at step).",
      trackerValue = 2,
    },
    { id = "s4777", text = "Talk to Laura.", trackerValue = 3 },
    { id = "s4778", text = "Rub the enchanted key again.", trackerValue = 4 },
    {
      id = "s4779",
      highlights = {
        { id = 2932, coords = { 2436, 3347, 0 }, kind = "npc", name = "Jorral" },
      },
      text = "Return to Jorral and talk to him.",
      trackerValue = 5,
    },
    {
      id = "s4780",
      text = "After the cutscene, rub the key again, choosing \"Past - A.\" (Don't forget to bank your traveller's necklace if you used it to get back to the outpost.)",
      trackerValue = 6,
    },
    { id = "s4781", text = "While in Past A, talk to Jack.", trackerValue = 7 },
    {
      id = "s4782",
      text = "Rub the key, go to Past B, talk to Jack. (Chat 2) The following steps are the responses.",
      trackerValue = 8,
    },
    {
      id = "s4783",
      text = "(Chat Option) Perhaps you'd spare the time if I read your mind with magic?",
      trackerValue = 9,
    },
    { id = "s4784", text = "(Chat Option) Super Jack The Fantasmic.", trackerValue = 10 },
    { id = "s4785", text = "(Chat Option) Cosmic, mind, body, and fire runes.", trackerValue = 11 },
    { id = "s4786", text = "(Chat Option) Misalionar.", trackerValue = 12 },
    { id = "s4787", text = "(Chat Option) Seven.", trackerValue = 13 },
    { id = "s4788", text = "(Chat Option) Trying to create fire.", trackerValue = 14 },
    { id = "s4789", text = "(Chat Option) Create chocolate cakes.", trackerValue = 15 },
    { id = "s4790", text = "(Chat Option) Good.", trackerValue = 16 },
    { id = "s4791", text = "(Chat Option) Strawberry.", trackerValue = 17 },
    { id = "s4792", text = "Go to Past A, take a spade and 6 plant pots.", trackerValue = 18 },
    { id = "s4793", text = "Use the spade or a plant pot on each seedling.", trackerValue = 19 },
    {
      id = "s4794",
      text = "Use the seedling pots on the correct tree spots using Image at step.",
      trackerValue = 20,
    },
    { id = "s4795", text = "Go to Past B, talk to Sarah about the trees.", trackerValue = 21 },
    { id = "s4796", text = "Talk to Jack for a cutscene.", trackerValue = 22 },
    { id = "s4797", text = "Go to Past A, talk to Roger.", trackerValue = 23 },
    { id = "s4798", text = "Go to Past B, talk to Sarah.", trackerValue = 24 },
    {
      id = "s4799",
      text = "Go to Past A, search the south-east side table inside to find clean guam, a bucket of milk, and a pestle and mortar and the middle shelf (south side) for a bowl.",
      trackerValue = 25,
    },
    {
      id = "s4800",
      text = "Use the bowl on the beehive just west of the house.",
      trackerValue = 26,
    },
    {
      id = "s4801",
      text = "Use the pestle and mortar on the clean guam. Use the bucket of milk on the bowl of honey. Add the ground guam.",
      trackerValue = 27,
    },
    {
      id = "s4802",
      text = "Use the bowl of milk, honey and guam on Baby Sarah (right click so that you don't use the bowl on the basket).",
      trackerValue = 28,
    },
    { id = "s4803", text = "Speak to Roger for a cutscene.", trackerValue = 29 },
    { id = "s4804", text = "Go to Past B, talk to Laura.", trackerValue = 30 },
    {
      id = "s4805",
      text = "Go to Past A, search either the south-western or south-eastern shelves in the house for a papyrus and charcoal.",
      trackerValue = 31,
    },
    { id = "s4806", text = "Use the charcoal on the papyrus.", trackerValue = 32 },
    { id = "s4807", text = "Give this to Laura.", trackerValue = 33 },
    { id = "s4808", text = "Go to Past B, talk to Laura.", trackerValue = 34 },
    {
      id = "s4809",
      text = "Go to Past A. Inside the house, search the 3 stone bedside tables (One of them should contain the brooch)",
      trackerValue = 35,
    },
    {
      id = "s4810",
      text = "Use the brooch on the soil mound west of the shed Laura is building.",
      trackerValue = 36,
    },
    { id = "s4811", text = "Go to Past B, take the spade from the shed.", trackerValue = 37 },
    { id = "s4812", text = "Dig up the brooch.", trackerValue = 38 },
    { id = "s4813", text = "Talk to Laura for a cutscene.", trackerValue = 39 },
    { id = "s4814", text = "Return to the present.", trackerValue = 40 },
    { id = "s4815", text = "Talk to Jorral.", trackerValue = 41 },
    { id = "s4816", text = "Quest complete!", trackerValue = 42 },
  },
  spec = "1.0",
}
