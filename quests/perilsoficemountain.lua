return {
  id = "perilsoficemountain",
  title = "Perils of Ice Mountain",
  members = false,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 5, text = "5 Construction" },
      { skill = "Farming", level = 5, text = "5 Farming" },
      { skill = "Hunter", level = 5, text = "5 Hunter" },
      { skill = "Thieving", level = 5, text = "5 Thieving" },
    },
  },
  itemsRequired = {
    { id = 5331, name = "1 Watering can (with water, magic watering can from toolbelt works as well)" },
    { name = "1 Bucket of Compost (or Supercompost)" },
    { id = 19651, name = "2 Wooden planks (protean planks won't work)" },
    { name = "2 nails of any metal (Non-members must use steel nails or lower)" },
  },
  recommended = {
    items = {
      { name = "Activated Falador and Edgeville lodestone" },
      { name = "Combat Bracelet for faster teleport to Edgeville Monastery" },
    },
  },
  rewards = {
    other = {
      "500 Farming XP lamp, 500 Hunter XP lamp, 500 Thieving XP lamp and 500 Construction XP lamp",
      "Permission to use the power station ladder (to access mine carts and Nurmof)",
      "Brother Bordiss will attach sigils to blessed spirit shields for a price",
    },
  },
  steps = {
    {
      id = "s6094",
      dialog = { "What's the matter?", "I could help you find the crate.", "[Accept Quest]" },
      highlights = {
        { id = 7722, coords = { 3008, 3434, 0 }, kind = "npc", name = "Lakki the delivery dwarf" },
      },
      text = "Talk to Lakki the delivery dwarf who can be found to the east of the Invention Guild, north of Falador. (Chat 1-2-OK)",
      trackerValue = 0,
    },
    {
      id = "s6095",
      highlights = {
        { coords = { 2978, 3414, 0 }, kind = "tile" },
        { coords = { 2976, 3417, 0 }, kind = "tile" },
        { coords = { 2983, 3417, 0 }, kind = "tile" },
        { coords = { 2981, 3420, 0 }, kind = "tile" },
        { coords = { 2986, 3422, 0 }, kind = "tile" },
        { coords = { 2989, 3422, 0 }, kind = "tile" },
        { coords = { 2990, 3426, 0 }, kind = "tile" },
        { coords = { 2984, 3427, 0 }, kind = "tile" },
      },
      text = "Along the path west towards Falador are eight bushes you can search. Search each of them until a crate is found.",
      trackerValue = 1,
    },
    {
      id = "s6096",
      dialog = { "Yes.", "Okay." },
      highlights = {
        { id = 22158, coords = { 2995, 3449, 0 }, kind = "npc", name = "Drorkar" },
      },
      text = "Give the crate to Drorkar who is in the Power Station west of the Dwarven Mines. (Chat 1-2)",
      trackerValue = 2,
    },
    {
      id = "s6097",
      highlights = {
        { id = 7724, coords = { 3048, 3505, 0 }, kind = "npc", name = "Brother Bordiss" },
      },
      text = "Head to the Edgeville Monastery (use the Edgeville lodestone to save time).",
      trackerValue = 3,
    },
    {
      id = "s6098",
      dialog = { "I have a letter for you." },
      highlights = {
        { id = 7724, coords = { 3048, 3505, 0 }, kind = "npc", name = "Brother Bordiss" },
      },
      text = "Give the letter to Brother Bordiss in the garden. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s6099",
      dialog = { "Can I help?", "I'll go and get some compost." },
      highlights = {
        { id = 7719, coords = { 3048, 3504, 0 }, kind = "npc", name = "Brother Althric" },
      },
      text = "Talk to Brother Althric. (Chat 2-1)",
      trackerValue = 5,
    },
    {
      id = "s6100",
      highlights = {
        { coords = { 3047, 3503, 0 }, kind = "tile" },
        { coords = { 3047, 3504, 0 }, kind = "tile" },
        { coords = { 3047, 3505, 0 }, kind = "tile" },
        { coords = { 3047, 3506, 0 }, kind = "tile" },
      },
      text = "Use compost on the dying roses then water them. If your watering can is empty, you may use the fountains in the monastery to fill it.",
      trackerValue = 6,
    },
    {
      id = "s6101",
      dialog = { "What are you doing?", "Can I help?" },
      highlights = {
        { id = 7725, coords = { 2998, 3476, 0 }, kind = "npc", name = "Professor Arblenap" },
      },
      text = "Talk to Professor Arblenap (the gnome) half way up to the top of Ice Mountain. (Chat 1-2)",
      trackerValue = 7,
    },
    {
      id = "s6102",
      highlights = {
        { id = 7736, coords = { 3002, 3481, 0 }, kind = "npc", name = "Baby icefiend" },
        { id = 7736, coords = { 3008, 3482, 0 }, kind = "npc", name = "Baby icefiend" },
        { id = 7736, coords = { 3006, 3471, 0 }, kind = "npc", name = "Baby icefiend" },
        { id = 7736, coords = { 2999, 3469, 0 }, kind = "npc", name = "Baby icefiend" },
      },
      text = "Wield the icefiend net and catch the four baby icefiends.",
      trackerValue = 8,
    },
    {
      id = "s6103",
      highlights = {
        { id = 7725, coords = { 3005, 3477, 0 }, kind = "npc", name = "Professor Arblenap" },
      },
      text = "Talk to Professor Arblenap.",
      trackerValue = 9,
    },
    {
      id = "s6104",
      dialog = { "What happened to your tent?", "I could fix your tent for you." },
      highlights = {
        { id = 746, coords = { 3013, 3501, 0 }, kind = "npc", name = "Oracle" },
      },
      text = "Talk to the Oracle, just north on the mountain. (Chat 1-1)",
      trackerValue = 10,
    },
    {
      id = "s6105",
      highlights = {
        { coords = { 3022, 3500, 0 }, kind = "tile" },
      },
      text = "Take wrecked tent from the base of the mountain, south of the Black Knights' Fortress entrance and east of the Oracle. It does not appear as a red dot on the minimap.",
      trackerValue = 11,
    },
    {
      id = "s6106",
      highlights = {
        { coords = { 3013, 3503, 0 }, kind = "tile" },
        { coords = { 3014, 3503, 0 }, kind = "tile" },
        { coords = { 3013, 3504, 0 }, kind = "tile" },
        { coords = { 3014, 3504, 0 }, kind = "tile" },
      },
      text = "With the tent, two planks, and two nails, use the tent on the remains atop the mountain, next to the Oracle.",
      trackerValue = 12,
    },
    {
      id = "s6107",
      dialog = { "I'm going to go and do something." },
      highlights = {
        { id = 746, coords = { 3013, 3501, 0 }, kind = "npc", name = "Oracle" },
      },
      text = "Continue dialogue with the Oracle. (Chat 5)",
      trackerValue = 13,
    },
    {
      id = "s6108",
      dialog = {
        "You've got to shut down this power station.",
        "The Oracle predicted it would cause the end of civilisation!",
        "I'll go and talk to Nurmof, then.",
      },
      highlights = {
        { id = 22158, coords = { 2995, 3450, 0 }, kind = "npc", name = "Drorkar" },
      },
      text = "Talk to Drorkar at the Power Station. (Chat 1-4-4)",
      trackerValue = 14,
    },
    {
      id = "s6109",
      highlights = {
        { id = 22158, coords = { 2995, 3450, 0 }, kind = "npc", name = "Drorkar" },
      },
      text = "Pickpocket Drorkar for a Dwarven key.",
      trackerValue = 15,
    },
    {
      id = "s6110",
      dialog = { "You've got to shut down the power station!", "What was this other power source?", "Goodbye." },
      highlights = {
        { id = 30853, coords = { 2996, 9844, 0 }, kind = "npc", name = "Nurmof" },
        { coords = { 3017, 3450, 0 }, kind = "tile" },
      },
      text = "Go in the Dwarven Mines and talk to Nurmof in the north-western corner of the mines, at the pickaxe shop. (Chat 4-1-3)",
      trackerValue = 16,
    },
    {
      id = "s6111",
      dialog = { "Nurmof says you made plans for an alternative power station." },
      highlights = {
        { id = 7724, coords = { 3048, 3505, 0 }, kind = "npc", name = "Brother Bordiss" },
      },
      text = "Talk to Brother Bordiss at the Edgeville Monastery. (Chat 1)",
      trackerValue = 17,
    },
    {
      id = "s6112",
      highlights = {
        { coords = { 3017, 3450, 0 }, kind = "tile" },
        { coords = { 3031, 9849, 0 }, kind = "tile" },
      },
      text = "Head back down into the Dwarven Mines, then immediately east into a small alcove.",
      trackerValue = 18,
    },
    {
      id = "s6113",
      highlights = {
        { coords = { 3031, 9849, 0 }, kind = "tile" },
      },
      text = "Open the small, bright chest against the north wall.",
      trackerValue = 19,
    },
    {
      id = "s6114",
      dialog = { "You've got to shut down the power station.", "I have the plans to the alternative power station here." },
      highlights = {
        { id = 30853, coords = { 2996, 9844, 0 }, kind = "npc", name = "Nurmof" },
      },
      text = "Return to the pickaxe shop and talk to Nurmof. (Chat 4-1)",
      trackerValue = 20,
    },
    { id = "s6115", text = "Quest complete!", trackerValue = 21 },
  },
  spec = "1.0",
}
