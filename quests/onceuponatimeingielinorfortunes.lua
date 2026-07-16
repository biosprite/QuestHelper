return {
  id = "onceuponatimeingielinorfortunes",
  title = "Once Upon a Time in Gielinor: Fortunes",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Once Upon a Time in Gielinor: Flashback" },
      { title = "Once Upon a Time in Gielinor: Foreshadowing" },
    },
  },
  enemies = {
    { name = "A scaled, safe combat encounter. You cannot bring food or equipment." },
  },
  rewards = { other = { "Medium XP lamp", "Relomia's wand cosmetic override." } },
  steps = {
    {
      id = "s5826",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s5827",
      highlights = {
        { id = 29761, coords = { 475, 658, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane.",
      trackerValue = 1,
    },
    {
      id = "s5828",
      highlights = {
        { id = 30889, coords = { 475, 661, 0 }, kind = "npc", name = "Sir Tiffy Cashien" },
      },
      text = "Talk to Sir Tiffy.",
      trackerValue = 2,
    },
    {
      id = "s5829",
      highlights = {
        { id = 30396, coords = { 482, 660, 0 }, kind = "npc", name = "Zanik" },
      },
      text = "Talk to Zanik.",
      trackerValue = 3,
    },
    {
      id = "s5830",
      dialog = { "Icthlarin", "Sliske", "Death" },
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure. (Chat 1-2-3)",
      trackerValue = 4,
    },
    {
      id = "s5831",
      highlights = {
        { coords = { 3120, 3273, 0 }, kind = "tile" },
        { coords = { 3111, 3280, 0 }, kind = "tile" },
        { coords = { 3126, 3291, 0 }, kind = "tile" },
      },
      text = "Go into the wheat field in Draynor Village (lodestone: Draynor) south-east of the lodestone and pick up three spooky scarecrows.",
      trackerValue = 5,
    },
    {
      id = "s5832",
      highlights = {
        { coords = { 3087, 3313, 0 }, kind = "tile" },
        { coords = { 3097, 3317, 0 }, kind = "tile" },
        { coords = { 3078, 3311, 0 }, kind = "tile" },
      },
      info = { "Look for the lit candles near wooden markers.", "Click on the wooden markers to plant the scarecrows." },
      text = "Place the scarecrows at the markers north-west of the lodestone, just west the entrance to Death's Office.",
      trackerValue = 6,
    },
    {
      id = "s5833",
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Go back and talk to Closure again.",
      trackerValue = 7,
    },
    {
      id = "s5834",
      highlights = {
        { coords = { 3076, 3311, 0 }, kind = "tile" },
      },
      text = "Hide the confiscated sword at the marker just west of the scarecrow markers.",
      trackerValue = 8,
    },
    {
      id = "s5835",
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Go back and talk to Closure again.",
      trackerValue = 9,
    },
    {
      id = "s5836",
      dialog = { "[Any option]" },
      highlights = {
        { id = 23808, coords = { 3777, 9020, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" },
      },
      text = "Go to the Dancing Donkey Inn (south-east Varrock (lodestone: Varrock)) and talk to Relomia twice. (Chat ~)",
      trackerValue = 10,
    },
    {
      id = "s5837",
      dialog = { "Yes!" },
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Empty your Backpack and get rid of all your worn equipment, aura, and followers, and talk to Closure. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s5838",
      highlights = {
        { id = 23808, coords = { 3103, 3305, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" },
      },
      text = "Talk to Relomia.",
      trackerValue = 12,
    },
    {
      id = "s5839",
      highlights = {
        { coords = { 3097, 3317, 0 }, kind = "tile" },
        { coords = { 3087, 3313, 0 }, kind = "tile" },
        { coords = { 3078, 3311, 0 }, kind = "tile" },
        { coords = { 3076, 3311, 0 }, kind = "tile" },
      },
      text = "Follow Relomia and talk to her each time she approaches the Evil Goons, and finally at the sword.",
      trackerValue = 13,
    },
    {
      id = "s5840",
      text = "Equip the wand. *Attempt* to kill Relomia but let her defeat you.",
      trackerValue = 14,
    },
    {
      id = "s5841",
      highlights = {
        { id = 23808, coords = { 3103, 3305, 0 }, kind = "npc", name = "Relomia, Emissary of Sliske" },
      },
      text = "Talk to Relomia.",
      trackerValue = 15,
    },
    {
      id = "s5842",
      highlights = {
        { id = 28033, coords = { 481, 675, 0 }, kind = "npc", name = "Closure" },
      },
      text = "Talk to Closure.",
      trackerValue = 16,
    },
    { id = "s22522", text = "Sub-Quest Complete!", trackerValue = 17 },
  },
  spec = "1.0",
}
