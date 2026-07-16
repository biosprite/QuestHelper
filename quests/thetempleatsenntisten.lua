return {
  id = "thetempleatsenntisten",
  title = "The Temple at Senntisten",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Prayer", level = 50, text = "50 Prayer" },
    },
    quests = {
      { title = "Devious Minds" },
      { title = "Desert Treasure" },
      { title = "The Curse of Arrav" },
    },
    other = {
      { text = "125 Kudos Total" },
    },
  },
  itemsRequired = {
    {
      name = "Telekinetic Grab Runes (one air and law rune for each cast; you must be on the standard spellbook)",
    },
  },
  recommended = {
    items = {
      { name = "Food and combat equipment" },
      { id = 30030, name = "3 Barrows amulets" },
      { name = "Methods of teleportation to Nardah" },
      { name = "Coins (and optionally Ring of charos (a)) for carpet rides" },
      { name = "Access to fairy rings" },
      { name = "Archaeology journal to teleport to Exam Centre" },
      { name = "Drakan's medallion to reach the Barrows faster." },
    },
  },
  enemies = {
    { name = "Dharok the Wretched (level 150)" },
    { name = "Karil the Tainted (level 150)" },
    { name = "Verac the Defiled (level 150)" },
    { name = "Ahrim the Blighted (level 150)" },
    { name = "Torag the Corrupted (level 150)" },
    { name = "Guthan the Infested (level 150)" },
    { name = "Ice demon (level 98)" },
  },
  rewards = {
    other = {
      "2x 20,000 XP combat lamps",
      "23,000 XP lamp",
      "10,000 Prayer XP",
      "Access to ancient curses",
      "Access to the Senntisten altar",
    },
  },
  steps = {
    {
      id = "s9763",
      dialog = {
        "How goes the research?",
        "Well, I certainly don't like those of the Zamorakian faction.",
        "Zaros seems to be an honourable god.",
        "Accept Quest",
        "Can you help me get to the Digsite Exam Centre?",
      },
      highlights = {
        { id = 27916, coords = { 3418, 2938, 0 }, kind = "npc", name = "Ali the Wise" },
      },
      info = { "You cannot start the quest until you have at least 125 Kudos with the Varrock (lodestone: Varrock) Museum." },
      text = "Talk to Ali the Wise in the northernmost building in Nardah. (Chat 1-1-1-OK-2)",
      trackerValue = 0,
    },
    {
      id = "s9764",
      dialog = {
        "(Whisper) Why are we speaking so quietly?",
        "Azzanadra? You are quite the master of disguise.",
        "Why are you here, away from the pyramid?",
        "What's Ali's part in this?",
        "Why all the secrecy?",
        "Just tell me what you want.",
      },
      highlights = {
        { id = 50000, coords = { 3354, 3353, 0 }, kind = "npc", name = "Dr Nabanik (Exam Centre)" },
      },
      text = "Talk to Dr. Nabanik outside of the Exam Centre south of the Digsite. (Chat 1-1-1-2-3-4)",
      trackerValue = 1,
    },
    {
      id = "s9765",
      dialog = {
        "I'm here about a close friend of mine: Dr Nabanik.",
        "He was in the pyramid for a very long time.",
        "I've seen those beetles and they're huge.",
        "He studies pyramids, particularly their interiors.",
        "He has an aged benefactor.",
      },
      highlights = {
        { id = 619, coords = { 3360, 3346, 0 }, kind = "npc", name = "Terry Balando" },
      },
      text = "Talk to Terry Balando inside the exam centre for a restoration certificate. (Chat 1-1-1-1-1)",
      trackerValue = 2,
    },
    {
      id = "s9766",
      highlights = {
        { id = 50000, coords = { 3354, 3353, 0 }, kind = "npc", name = "Dr Nabanik (Exam Centre)" },
      },
      text = "Talk to Dr. Nabanik. He will give you a rope.",
      trackerValue = 3,
    },
    {
      id = "s9767",
      highlights = {
        { coords = { 3376, 3444, 0 }, kind = "tile" },
      },
      text = "Use the rope on the winch in the north-east dig site, north of The Stormbreaker ship. Operate the winch.",
      trackerValue = 4,
    },
    {
      id = "s9768",
      dialog = {
        "I'd like to talk about the temple.",
        "Is there anything I can do to help?",
        "Okay, what do I need to do?",
        "Tell me about the mission in the north.",
        "Any option",
      },
      highlights = {
        { id = 23746, coords = { 3308, 5714, 0 }, kind = "npc", name = "Azzanadra" },
      },
      text = "Talk to Azzanadra in the southern part of the dungeon. (Chat 1-1-1-2-~)",
      trackerValue = 5,
    },
    {
      id = "s9769",
      text = "Open the ruined backpack for a battered letter and heat globe.",
      trackerValue = 6,
    },
    {
      id = "s9770",
      dialog = {
        "I'd like to talk about the temple.",
        "Tell me about the mission in Morytania.",
        "I have some questions about the mission in Morytania.",
        "Do you have any advice for me?",
        "Let's talk about something else.",
        "Tell me about the artefacts you need.",
        "Tell me about the fortress artefact.",
        "Tell me about the Barrows artefact.",
        "Never mind.",
      },
      highlights = {
        { id = 23746, coords = { 3308, 5714, 0 }, kind = "npc", name = "Azzanadra" },
      },
      text = "Read the letter and then talk to Azzanadra. (Chat 1-1-1-2-3-4-1-2-4)",
      trackerValue = 7,
    },
    {
      id = "s9771",
      highlights = {
        { coords = { 3563, 3311, 0 }, kind = "tile" },
        { coords = { 3564, 3311, 0 }, kind = "tile" },
        { coords = { 3565, 3311, 0 }, kind = "tile" },
      },
      info = {
        "If you've never done Barrows before, please refer to the strategy guide.",
        "You can use barrow amulets here to skip killing some brothers, up to a maximum of 3.",
        "You can only use the amulets on the tombs before the brother is summoned. You have to kill the last one without the amulet.",
      },
      text = "Complete a Barrows kill with the original six brothers. Loot the chest for a Barrows Icon.",
      trackerValue = 8,
    },
    {
      id = "s9772",
      highlights = {
        { coords = { 2690, 3794, 0 }, kind = "tile" },
        { coords = { 2690, 3793, 0 }, kind = "tile" },
        { coords = { 2690, 3792, 0 }, kind = "tile" },
      },
      info = { "It is located on the west coast of the Rellekka Hunter area, north of fairy ring code DKS." },
      text = "Use the canoe near Erjolf from *Tale of the Muspah* for a quick access.",
      trackerValue = 9,
    },
    {
      id = "s9773",
      highlights = {
        { coords = { 2882, 3932, 0 }, kind = "tile" },
      },
      text = "Go east and place the heat globe on the pedestal near the ice block entrance.",
      trackerValue = 10,
    },
    {
      id = "s9774",
      highlights = {
        { coords = { 2885, 3931, 0 }, kind = "tile" },
        { coords = { 2885, 3930, 0 }, kind = "tile" },
        { coords = { 2885, 3929, 0 }, kind = "tile" },
        { coords = { 2886, 3931, 0 }, kind = "tile" },
        { coords = { 2886, 3930, 0 }, kind = "tile" },
        { coords = { 2886, 3929, 0 }, kind = "tile" },
        { coords = { 2887, 3929, 0 }, kind = "tile" },
        { coords = { 2887, 3930, 0 }, kind = "tile" },
        { coords = { 2887, 3931, 0 }, kind = "tile" },
      },
      text = "Squeeze-past the ice block.",
      trackerValue = 11,
    },
    {
      id = "s9775",
      highlights = {
        { coords = { 2905, 3934, 0 }, kind = "tile" },
        { coords = { 2906, 3934, 0 }, kind = "tile" },
      },
      text = "Enter the fortress through the south entrance and climb-up the stairs to the west.",
      trackerValue = 12,
    },
    {
      id = "s9776",
      highlights = {
        { coords = { 2920, 3932, 1 }, kind = "tile" },
      },
      text = "Run to the south-east corner of the fortress and climb-down the stairs east.",
      trackerValue = 13,
    },
    {
      id = "s9777",
      highlights = {
        { coords = { 2920, 3937, 0 }, kind = "tile" },
      },
      text = "Scale up the damaged wall north of the door.",
      trackerValue = 14,
    },
    {
      id = "s9778",
      highlights = {
        { coords = { 2908, 3942, 1 }, kind = "tile" },
      },
      text = "Climb down the smashed rampart in the north-west corner.",
      trackerValue = 15,
    },
    {
      id = "s9779",
      highlights = {
        { coords = { 2913, 3942, 0 }, kind = "tile" },
        { coords = { 2914, 3942, 0 }, kind = "tile" },
      },
      text = "Enter the trapdoor in front of you.",
      trackerValue = 16,
    },
    {
      id = "s9780",
      text = "Run east and take the heat globe from the pedestal.",
      trackerValue = 17,
    },
    {
      id = "s9781",
      info = { "A waterfiend will be released. It is immune to fire damage." },
      text = "Return to the entrance room of the basement, and place the heat globe on the pedestal on the west side.",
      trackerValue = 18,
    },
    {
      id = "s9782",
      text = "Go inside the west room, then *right-click* the radiant pedestal to cast Telekinetic Grab on it.",
      trackerValue = 19,
    },
    {
      id = "s9783",
      info = { "A waterfiend will be released. It is immune to fire damage, but does not need to be killed." },
      text = "Use the globe on this room's pedestal. Climb down the trapdoor.",
      trackerValue = 20,
    },
    {
      id = "s9784",
      highlights = {
        { coords = { 2898, 10402, 0 }, kind = "tile" },
      },
      text = "Pick up the globe in the southern room.",
      trackerValue = 21,
    },
    {
      id = "s9785",
      highlights = {
        { coords = { 2895, 10415, 0 }, kind = "tile" },
      },
      info = { "Two waterfiends will be released. It is immune to fire damage." },
      text = "Use it on the pedestal back in the northern room with the ladder. 2 waterfiends will spawn.",
      trackerValue = 22,
    },
    {
      id = "s9786",
      highlights = {
        { coords = { 2901, 10405, 0 }, kind = "tile" },
      },
      info = { "Unclear whether this step is required" },
      text = "Loot the crates in the south room for 40 law runes and 300 air runes.",
      trackerValue = 23,
    },
    {
      id = "s9787",
      highlights = {
        { coords = { 2926, 10415, 0 }, kind = "tile" },
      },
      text = "Go to the east room and take the globe from the pedestal for an imperfect heat globe.",
      trackerValue = 24,
    },
    { id = "s9788", text = "Exit the dungeon the way you entered.", trackerValue = 25 },
    {
      id = "s9789",
      highlights = {
        { coords = { 2908, 3942, 0 }, kind = "tile" },
      },
      text = "Scale the damaged wall to the west, then head to the north-east corner to the destroyed pedestal.",
      trackerValue = 26,
    },
    {
      id = "s9790",
      highlights = {
        { coords = { 2918, 3941, 1 }, kind = "tile" },
      },
      text = "Insert-globe in the smashed globe-holder on the ground.",
      trackerValue = 27,
    },
    {
      id = "s9791",
      highlights = {
        { coords = { 2918, 3941, 1 }, kind = "tile" },
      },
      text = "*Right-click* push the smashed pedestal on the ground.",
      trackerValue = 28,
    },
    {
      id = "s9792",
      highlights = {
        { coords = { 2908, 3942, 0 }, kind = "tile" },
      },
      text = "After a cutscene, climb down the smashed rampart in the north-west corner.",
      trackerValue = 29,
    },
    {
      id = "s9793",
      dialog = { "Yes, carry on from where I was." },
      highlights = {
        { coords = { 2913, 3942, 0 }, kind = "tile" },
        { coords = { 2914, 3942, 0 }, kind = "tile" },
      },
      text = "Return to the dungeon by re-entering the trapdoor. (Chat 1)",
      trackerValue = 30,
    },
    { id = "s9794", text = "Go down the trapdoor in the western room.", trackerValue = 31 },
    {
      id = "s9795",
      highlights = {
        { coords = { 2895, 10383, 0 }, kind = "tile" },
      },
      text = "Run through the dungeon and take the heat globe from the pedestal in the southwestern corner.",
      trackerValue = 32,
    },
    {
      id = "s9796",
      text = "Head back east through the hallway you ran through until you reach the southeast corner, where the path turns north.",
      trackerValue = 33,
    },
    {
      id = "s9797",
      highlights = {
        { coords = { 2926, 10389, 0 }, kind = "tile" },
      },
      text = "At that corner, look for a pipe on the south wall. Place-globe on the pipe.",
      trackerValue = 34,
    },
    {
      id = "s9798",
      highlights = {
        { coords = { 2926, 10389, 0 }, kind = "tile" },
      },
      text = "*Right-click* whack the pipe.",
      trackerValue = 35,
    },
    {
      id = "s9799",
      highlights = {
        { coords = { 2928, 10381, 0 }, kind = "tile" },
        { coords = { 2929, 10381, 0 }, kind = "tile" },
      },
      text = "Continue into the southeastern room and climb the ladder to go up.",
      trackerValue = 36,
    },
    {
      id = "s9800",
      info = { "Be sure you are not in group, otherwise no loot will drop from the monster." },
      text = "Head west and kill the ice demon (it cannot be damaged by water spells).",
      trackerValue = 37,
    },
    { id = "s9801", text = "Take the Frostenhorn that it drops.", trackerValue = 38 },
    {
      id = "s9802",
      dialog = {
        "I'd like to talk about the temple.",
        "I have something here for you.",
        "What does the Frosthorn do?",
        "Okay, what do I need to obtain next?",
      },
      highlights = {
        { id = 23746, coords = { 3181, 5713, 0 }, kind = "npc", name = "Azzanadra" },
      },
      info = { "The digsite pendant can be used to teleport outside the temple." },
      text = "Return to Azzanadra with the items back at the Senntisten Temple underneath the Dig Site. (Chat 1-1-1-1)",
      trackerValue = 39,
    },
    {
      id = "s9803",
      dialog = { "Mask or no mask, I remember you.", "Any option", "Any option", "Any option" },
      highlights = {
        { id = 29952, coords = { 3376, 3442, 0 }, kind = "npc", name = "Assassin" },
      },
      info = { "If there is no Assassin close to the winch, go talk to Azzanadra again" },
      text = "Back outside near the winch, talk to the Assassin for a relic. (Chat 1-~-~-~)",
      trackerValue = 40,
    },
    {
      id = "s9804",
      dialog = {
        "I'd like to talk about the temple.",
        "Anyway, what now?",
        "I'm not interested, I just want a reward",
        "Boring! Get on with it!",
      },
      highlights = {
        { id = 23746, coords = { 3181, 5713, 0 }, kind = "npc", name = "Azzanadra" },
      },
      info = { "Don't skip the cutscene" },
      text = "Return to Azzanadra. (Chat 1-5-2-3)",
      trackerValue = 41,
    },
    {
      id = "s9805",
      dialog = { "I'm glad I could help.", "Any option" },
      highlights = {
        { id = 23746, coords = { 3181, 5713, 0 }, kind = "npc", name = "Azzanadra" },
      },
      text = "After the cutscene, speak to Azzanadra again. (Chat 1-~)",
      trackerValue = 42,
    },
    { id = "s9806", text = "Quest complete!", trackerValue = 43 },
  },
  spec = "1.0",
}
