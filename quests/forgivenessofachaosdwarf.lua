return {
  id = "forgivenessofachaosdwarf",
  title = "Forgiveness of a Chaos Dwarf",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Firemaking", level = 61, text = "61 Firemaking" },
      { skill = "Hunter", level = 61, text = "61 Hunter" },
      { skill = "Strength", level = 69, text = "69 Strength" },
    },
    quests = {
      { title = "Forgettable Tale of a Drunken Dwarf" },
      { title = "The Giant Dwarf" },
      { title = "Fishing Contest" },
      { title = "Between a Rock..." },
      { title = "Dwarf Cannon" },
      { title = "Fishing Contest" },
    },
  },
  itemsRequired = {
    { name = "At least 6 free inventory spaces" },
  },
  recommended = {
    items = {
      {
        name = "Ring of Wealth, Ring of Fortune, Luck of the Dwarves, Varrock Teleport runes, Edgeville or Varrock lodestones or spirit tree access to teleport to the Grand Exchange",
      },
    },
  },
  enemies = {
    { name = "Chaos dwarf hand cannoneer (level 70)" },
  },
  rewards = {
    other = {
      "30,000 Firemaking XP",
      "30,000 Hunter XP",
      "30,000 Strength XP",
      "Access to the chaos dwarf battlefield and the north Keldagrim mining area",
    },
  },
  steps = {
    {
      id = "s3223",
      dialog = { "Do you have a quest for me?", "Accept Quest", "Do you think the Red Axe is behind it?" },
      highlights = {
        { id = 18261, coords = { 2825, 10214, 0 }, kind = "npc", name = "Veldaban" },
      },
      text = "Talk to Commander Veldaban in the building west of the bank in west Keldagrim. (Chat 3-OK-2)",
      trackerValue = 0,
    },
    {
      id = "s3224",
      dialog = { "I'll deal with the chaos dwarf.", "I'm ready." },
      highlights = {
        {
          id = 50000,
          coords = { 2871, 10170, 0 },
          kind = "npc",
          name = "Veldaban (Forgiveness of a Chaos Dwarf)",
        },
      },
      text = "After the cutscene you will be transported next to the Keldagrim Watchtower, continue dialogue with Commander Veldaban. (Chat 4-1)",
      trackerValue = 1,
    },
    {
      id = "s3225",
      highlights = {
        { id = 50000, coords = { 2870, 10175, 2 }, kind = "npc", name = "Chaos Dwarf Cannoneer" },
      },
      text = "Head into the Keldagrim Watchtower next to you, climb upstairs to the roof, and kill the chaos dwarf cannoneer and pick up the mysterious slip.",
      trackerValue = 2,
    },
    {
      id = "s3226",
      dialog = { "The chaos dwarf dropped a slip of paper.", "I'll take the slip to the Grand Exchange now." },
      highlights = {
        {
          id = 50000,
          coords = { 2871, 10174, 2 },
          kind = "npc",
          name = "Veldaban (Forgiveness of a Chaos Dwarf)",
        },
      },
      text = "Talk to Commander Veldaban about the slip. (Chat 3-1)",
      trackerValue = 3,
    },
    {
      id = "s3227",
      dialog = { "I have this dwarven order slip..." },
      highlights = {
        { id = 24854, coords = { 3164, 3489, 0 }, kind = "npc", name = "Grand exchange clerk" },
      },
      info = {
        "Grand Exchange clerks in Prifddinas, the Max Guild, and Menaphos do not work.",
        'If you have never used the Grand Exchange (common for ironmen), the Grand Exchange clerk will refuse to talk to you. Speak to the Grand Exchange Tutor just south and state that "*I want the basics from you.*" before talking to the Grand Exchange clerk.',
      },
      text = "Talk to any Grand Exchange clerk at the Grand Exchange in Varrock (lodestone: Varrock). (Chat 5)",
      trackerValue = 4,
    },
    {
      id = "s3228",
      dialog = { "What are you doing here?", "Do you think the Red Axe is involved?" },
      highlights = {
        {
          id = 50000,
          coords = { 2909, 10195, 0 },
          kind = "npc",
          name = "Veldaban (Forgiveness of a Chaos Dwarf)",
        },
      },
      info = {
        "If he doesn't appear, logout and log back in.",
        "In some cases, even after a client restart, he may not appear visually, if this is the case you may click on an invisible Veldaban by clicking on the the northern seat of the most northwestern table in the Laughing Miner pub to speak to him)",
      },
      text = "Talk to Veldaban in the Laughing Miner pub in eastern Keldagrim. (Chat 2-4)",
      trackerValue = 5,
    },
    {
      id = "s3229",
      dialog = { "Commander Veldaban wants a Guardsman's Stout.", "Any option" },
      highlights = {
        { id = 24884, coords = { 2914, 10193, 0 }, kind = "npc", name = "Barmaid" },
      },
      text = "Ask the barmaid for his stout. (Chat 4-~)",
      trackerValue = 6,
    },
    {
      id = "s3230",
      dialog = {
        "I didn't know you had a lady-friend.",
        "What was the Battle of Barendir?",
        "The barmaid said she'd seen you with someone.",
        "Let's talk about something else.",
        "Are you drunk?",
        "What are you doing here?",
        "Do you think the Red Axe is involved?",
        "Do you think the missing persons are connected to the chaos dwarves?",
        "Who's on the case now?",
        "Why did he take you off the case?",
        "Let's talk about something else.",
        "I have the Grand Exchange Package",
        "Let's Talk about something else",
        "Let's go.",
      },
      text = "Talk to Veldaban about the battle then take him to the headquarters. (Chat 4-2-1-2-1-1-4-3-2-1-4-3-5-1)",
      trackerValue = 7,
    },
    {
      id = "s3231",
      highlights = {
        { coords = { 2871, 10176, 0 }, kind = "tile" },
      },
      info = { "Do not skip this cutscene" },
      text = "After the cutscene, head back to watchtower in the south area of west Keldagrim, where you fought the chaos dwarf.",
      trackerValue = 8,
    },
    { id = "s3232", text = "Open the package and take all the items.", trackerValue = 9 },
    {
      id = "s3233",
      highlights = {
        { coords = { 2870, 10168, 0 }, kind = "tile" },
        { coords = { 2870, 10167, 0 }, kind = "tile" },
      },
      info = { "High-contrast mode can help you spot the footprints" },
      text = "Use the boot on the footprints south of the watchtower.",
      trackerValue = 10,
    },
    {
      id = "s3234",
      highlights = {
        { coords = { 2827, 10151, 0 }, kind = "tile" },
      },
      info = { "The fire pit is the one across the bridge", "It looks different from the other fire pits in the area" },
      text = "Follow the footsteps south and then west to reach a small fire pit.",
      trackerValue = 11,
    },
    {
      id = "s3235",
      highlights = {
        { coords = { 2827, 10151, 0 }, kind = "tile" },
      },
      text = "Use the bowl on the fire pit, remove it, then use the rod on the fire pit.",
      trackerValue = 12,
    },
    {
      id = "s3236",
      highlights = {
        { coords = { 2827, 10151, 0 }, kind = "tile" },
      },
      text = "Turn the rod.",
      trackerValue = 13,
    },
    {
      id = "s3237",
      highlights = {
        { coords = { 2815, 10155, 0 }, kind = "tile" },
        { coords = { 1486, 4704, 0 }, kind = "tile" },
      },
      text = "Enter the tunnel west, then enter the doorway at the west end.",
      trackerValue = 14,
    },
    {
      id = "s3238",
      highlights = {
        { coords = { 1524, 4586, 0 }, kind = "tile" },
      },
      info = { "Your hands must be free" },
      text = "Attempt to ride the train cart.",
      trackerValue = 15,
    },
    {
      id = "s3239",
      dialog = { "Return to Keldagrim." },
      highlights = {
        { coords = { 1531, 4585, 0 }, kind = "tile" },
      },
      text = "Leave through the tunnel back to Keldagrim. (Chat 2)",
      trackerValue = 16,
    },
    {
      id = "s3240",
      dialog = { "I found a secret door in the mines.", "Let's go." },
      highlights = {
        { id = 18261, coords = { 2825, 10214, 0 }, kind = "npc", name = "Veldaban" },
      },
      info = { "Dismiss any followers" },
      text = "Talk to Commander Veldaban back where the quest started and walk back to the train cart system with him. (Chat 3-1)",
      trackerValue = 17,
    },
    {
      id = "s3241",
      dialog = { "You take the stones and man the board. I'll ride the cart." },
      highlights = {
        { coords = { 1523, 4588, 0 }, kind = "tile" },
      },
      text = "Try to control the Dwarven Machinery and have Veldaban do it while you ride the cart. (Chat 3)",
      trackerValue = 18,
    },
    { id = "s3242", text = "*Click* on the cart to begin.", trackerValue = 19 },
    {
      id = "s3243",
      dialog = {
        "Yellow Stone",
        "Green Stone",
        "Yellow Stone",
        "Green Stone",
        "Green Stone",
        "Yellow Stone",
        "Yellow Stone",
        "Yellow Stone",
        "Yellow Stone",
      },
      text = "*Yellow* (Chat 2)",
      trackerValue = 20,
    },
    { id = "s3244", text = "Green (Chat 1)", trackerValue = 21 },
    { id = "s3245", text = "*Yellow* (Chat 2)", trackerValue = 22 },
    { id = "s3246", text = "Green (Chat 1)", trackerValue = 23 },
    { id = "s3247", text = "*Green* (Chat 1)", trackerValue = 24 },
    { id = "s3248", text = "Yellow (Chat 2)", trackerValue = 25 },
    { id = "s3249", text = "*Yellow* (Chat 2)", trackerValue = 26 },
    { id = "s3250", text = "Yellow (Chat 2)", trackerValue = 27 },
    { id = "s3251", text = "*Yellow* (Chat 2)", trackerValue = 28 },
    {
      id = "s3252",
      highlights = {
        { coords = { 1522, 4579, 0 }, kind = "tile" },
      },
      text = "Pull the bridge lever.",
      trackerValue = 29,
    },
    {
      id = "s3253",
      highlights = {
        { coords = { 1525, 4563, 0 }, kind = "tile" },
      },
      text = "Head south to the prison and open the prison door.",
      trackerValue = 30,
    },
    {
      id = "s3254",
      dialog = { "You should get back to Keldagrim now.", "You told the prisoner we'd look for Hilda." },
      highlights = {
        { id = 8801, coords = { 1525, 4563, 0 }, kind = "npc", name = "Fjoila" },
      },
      text = "Talk to Fjoila. (Chat 4-1)",
      trackerValue = 31,
    },
    {
      id = "s3255",
      highlights = {
        { coords = { 1525, 4546, 0 }, kind = "tile" },
        { coords = { 1525, 4544, 0 }, kind = "tile" },
        { coords = { 1526, 4544, 0 }, kind = "tile" },
        { coords = { 1527, 4544, 0 }, kind = "tile" },
      },
      info = { "Commander Veldaban may be stuck up north." },
      text = "Head south, turn either of the switches and go through the doorway.",
      trackerValue = 32,
    },
    {
      id = "s3256",
      dialog = { "Any option" },
      text = "Watch the cutscene. (Chat ~)",
      trackerValue = 33,
    },
    {
      id = "s3257",
      dialog = { "Any option", "That wasn't Hilda. Hilda was gone by then.", "There are still some things in the package." },
      highlights = {
        {
          id = 50000,
          coords = { 1493, 4508, 0 },
          kind = "npc",
          name = "Veldaban (Forgiveness of a Chaos Dwarf)",
        },
      },
      text = "After the cutscene, talk to Veldaban in the room. (Chat ~-3-4)",
      trackerValue = 34,
    },
    {
      id = "s3258",
      highlights = {
        { coords = { 1489, 4505, 0 }, kind = "tile" },
        { coords = { 1490, 4505, 0 }, kind = "tile" },
      },
      text = "Use the metal rectangle then the turnscrew on the sorting machine.",
      trackerValue = 35,
    },
    {
      id = "s3259",
      highlights = {
        { coords = { 1488, 4505, 0 }, kind = "tile" },
        { coords = { 1486, 4508, 0 }, kind = "tile" },
      },
      text = "Squeeze through the hole and ride the train cart for a cutscene.",
      trackerValue = 36,
    },
    { id = "s3260", text = "Quest complete!", trackerValue = 37 },
  },
  spec = "1.0",
}
