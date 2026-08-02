return {
  id = "crocodiletears",
  title = "Crocodile Tears",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Agility", level = 30, text = "30 Agility" },
      { skill = "Fishing", level = 72, text = "72 Fishing" },
      { skill = "Hunter", level = 73, text = "73 Hunter" },
      { skill = "Woodcutting", level = 47, text = "47 Woodcutting" },
    },
    quests = {
      { title = "The Jack of Spades" },
      { title = "Spirits of the Elid" },
      { title = "Missing My Mummy" },
      { title = "Dealing with Scabaras" },
    },
    other = {
      { text = "Bring Leela to Senliten's tomb" },
    },
  },
  itemsRequired = {
    { id = 954, name = "Rope" },
    {
      name = "Enough fishing bait (3-5 recommended) to catch 1 beltfish or activation of Tier 1 prawn perks",
    },
    { name = "Some bait can be obtained during the quest from Meena's Fishing Shop" },
    { name = "Cat (or kitten)" },
    { name = "At least 28,000 coins for buying croc ice" },
  },
  recommended = {
    items = {
      { name = "100 Combat" },
      { name = "Food and combat equipment for the boss fight" },
      { name = "Pharaoh's sceptre, Sceptre of the gods or Sophanem Slayer Dungeon teleport tablets" },
      { id = 27094, name = "Desert amulet 2 or higher" },
      { name = "TokKul-Zo" },
      { name = "Waterskins or enchanted water tiara for desert heat" },
      { name = "Port district teleport/Slayer Codex" },
      { name = "Imperial district teleport tablets" },
      { name = "access to the Menaphos lodestone" },
    },
  },
  enemies = {
    { name = "Ukunduka (level 108)" },
  },
  rewards = {
    other = {
      "35,000 XP in Fishing and Hunter",
      "15,000 XP in Agility and Woodcutting",
      "Immunity from desert heat",
      "Relic of Crondis",
      "Menaphos reputation gain increased to 150%",
    },
  },
  steps = {
    {
      id = "s1426",
      dialog = { "Head directly to the Pharaoh Queen." },
      highlights = {
        { coords = { 3491, 3023, 0 }, kind = "tile" },
        { coords = { 3491, 3024, 0 }, kind = "tile" },
        { coords = { 3491, 3025, 0 }, kind = "tile" },
        { coords = { 3491, 3026, 0 }, kind = "tile" },
        { coords = { 3491, 3027, 0 }, kind = "tile" },
        { coords = { 3491, 3028, 0 }, kind = "tile" },
      },
      info = {
        "If you haven't already, bring Leela to Senliten by talking to her along the fence north of the prison in Draynor Village (lodestone: Draynor). Agree to travel with her and you will end up in front of Senliten.",
        "Fairy ring DLQ or Desert amulet 2",
      },
      text = "Travel to Uzer Mastaba and enter the pyramid (Chat 1)",
      trackerValue = 0,
    },
    {
      id = "s1427",
      dialog = { "Talk about Crocodile Tears.", "Where are you going with this?", "[Accept Quest]" },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" },
      },
      text = "Speak with Senliten. (Chat 3-3-OK)",
      trackerValue = 1,
    },
    {
      id = "s1428",
      dialog = {
        "Can you tell me about the gods of the Menaphites?",
        "Tell me about the minor gods.",
        "Tell me about Crondis.",
        "Thanks, I think I now have a better understanding of this place.",
      },
      highlights = {
        { id = 32096, coords = { 3298, 2787, 0 }, kind = "npc", name = "Sphinx" },
      },
      info = { "Do not wear a catspeak amulet or cramulet." },
      text = "Talk to the Sphinx in Sophanem with your cat. (Chat 2-3-3-2)",
      trackerValue = 2,
    },
    {
      id = "s1429",
      dialog = {
        "Could you tell me more about the minor gods?",
        "Could you tell me more about Crondis?",
        "Could you tell me more about Crondis's connection with crocodiles?",
        "Could you tell me more about Crondis's followers?",
        "Could you tell me more about the Crondis's influence over the desert?",
      },
      highlights = {
        { id = 32099, coords = { 3302, 2801, 0 }, kind = "npc", name = "Jex" },
      },
      text = "Talk to Jex, who is north of the Sphinx. (Chat 2-3-1-2-3)",
      trackerValue = 3,
    },
    {
      id = "s1430",
      dialog = { "Talk about Crocodile Tears." },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" },
      },
      text = "Return to Senliten. (Chat 3)",
      trackerValue = 4,
    },
    { id = "s1431", text = "*Right click* Leela to return to surface.", trackerValue = 5 },
    {
      id = "s1432",
      dialog = { "Explore the temple." },
      highlights = {
        { coords = { 3491, 3023, 0 }, kind = "tile" },
        { coords = { 3491, 3024, 0 }, kind = "tile" },
        { coords = { 3491, 3025, 0 }, kind = "tile" },
        { coords = { 3491, 3026, 0 }, kind = "tile" },
        { coords = { 3491, 3027, 0 }, kind = "tile" },
        { coords = { 3491, 3028, 0 }, kind = "tile" },
      },
      text = "Enter the pyramid again but select the explore option. (Chat 2)",
      trackerValue = 6,
    },
    {
      id = "s1433",
      highlights = {
        { coords = { 1497, 4977, 0 }, kind = "tile" },
        { coords = { 1497, 4976, 0 }, kind = "tile" },
        { coords = { 1498, 4976, 0 }, kind = "tile" },
        { coords = { 1498, 4977, 0 }, kind = "tile" },
        { coords = { 1499, 4977, 0 }, kind = "tile" },
        { coords = { 1499, 4976, 0 }, kind = "tile" },
        { coords = { 1500, 4976, 0 }, kind = "tile" },
        { coords = { 1500, 4977, 0 }, kind = "tile" },
      },
      text = "Head north and pick up relic on the massive stone boat to get the dowsing rod.",
      trackerValue = 7,
    },
    {
      id = "s1434",
      highlights = {
        { coords = { 1499, 4937, 0 }, kind = "tile" },
      },
      text = "Exit the Uzer Mastaba and locate with the dowsing rod.",
      trackerValue = 8,
    },
    {
      id = "s1435",
      highlights = {
        { coords = { 3471, 3051, 0 }, kind = "tile" },
      },
      info = { "Your character should say something and the arrow should update." },
      text = "Follow the arrow to the oasis just north-west of the pyramid.",
      trackerValue = 9,
    },
    {
      id = "s1436",
      highlights = {
        { coords = { 3377, 2725, 0 }, kind = "tile" },
      },
      info = { "Your character should say something and the arrow should update." },
      text = "Follow the arrow to the oasis by the Camel Warriors, east of Sophanem.",
      trackerValue = 10,
    },
    {
      id = "s1437",
      highlights = {
        { coords = { 3167, 3038, 0 }, kind = "tile" },
      },
      info = { "Your character should say something and the arrow should update." },
      text = "Follow the arrow to the oasis in the Bedabin Camp.",
      trackerValue = 11,
    },
    {
      id = "s1438",
      dialog = { "Talk about Crocodile Tears." },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" },
      },
      text = "Return to Senliten. (Chat 3)",
      trackerValue = 12,
    },
    {
      id = "s1439",
      highlights = {
        { coords = { 3370, 3130, 0 }, kind = "tile" },
        { coords = { 3369, 3130, 0 }, kind = "tile" },
        { coords = { 3368, 3130, 0 }, kind = "tile" },
        { coords = { 3367, 3130, 0 }, kind = "tile" },
        { coords = { 3367, 3131, 0 }, kind = "tile" },
        { coords = { 3368, 3131, 0 }, kind = "tile" },
        { coords = { 3369, 3131, 0 }, kind = "tile" },
        { coords = { 3370, 3131, 0 }, kind = "tile" },
        { coords = { 3370, 3132, 0 }, kind = "tile" },
        { coords = { 3369, 3132, 0 }, kind = "tile" },
        { coords = { 3368, 3132, 0 }, kind = "tile" },
        { coords = { 3367, 3132, 0 }, kind = "tile" },
      },
      text = "Head to the waterfall north of the Dominion Tower and climb it.",
      trackerValue = 13,
    },
    {
      id = "s1440",
      highlights = {
        { coords = { 3352, 9545, 0 }, kind = "tile" },
        { coords = { 3353, 9545, 0 }, kind = "tile" },
        { coords = { 3353, 9559, 0 }, kind = "tile" },
        { coords = { 3354, 9559, 0 }, kind = "tile" },
      },
      text = "Walk north through both sets of double doors.",
      trackerValue = 14,
    },
    {
      id = "s1441",
      dialog = { "I need your help to charge the dowsing rod." },
      highlights = {
        { id = 3023, coords = { 3367, 9586, 0 }, kind = "npc", name = "Nirrie" },
        { id = 3024, coords = { 3368, 9587, 0 }, kind = "npc", name = "Tirrie" },
        { id = 3025, coords = { 3368, 9585, 0 }, kind = "npc", name = "Hallak" },
      },
      text = "Talk to the spirits (Tirrie, Nirrie, or Hallak) in the north part of the cave. (Chat 1)",
      trackerValue = 15,
    },
    {
      id = "s1442",
      dialog = { "Transport to Crondis's pyramid." },
      highlights = {
        { id = 24570, coords = { 3122, 2631, 0 }, kind = "npc", name = "Portmaster Kags" },
      },
      text = "Talk to Portmaster Kags in the Menaphos (lodestone: Menaphos) Port district on the southwest pier by the house portal (POH Portal). (Chat 3)",
      trackerValue = 16,
    },
    {
      id = "s1443",
      highlights = {
        { coords = { 3266, 2644, 0 }, kind = "tile" },
        { coords = { 3266, 2645, 0 }, kind = "tile" },
      },
      text = "Enter Crondis's pyramid.",
      trackerValue = 17,
    },
    {
      id = "s1444",
      highlights = {
        { id = 24614, coords = { 2206, 6756, 0 }, kind = "npc", name = "High Priest of Crondis" },
      },
      text = "Talk to the High Priest of Crondis.",
      trackerValue = 18,
    },
    {
      id = "s1445",
      highlights = {
        { coords = { 3208, 2625, 0 }, kind = "tile" },
        { coords = { 3209, 2625, 0 }, kind = "tile" },
        { coords = { 3210, 2625, 0 }, kind = "tile" },
        { coords = { 3211, 2625, 0 }, kind = "tile" },
        { coords = { 3212, 2625, 0 }, kind = "tile" },
        { coords = { 3213, 2625, 0 }, kind = "tile" },
        { coords = { 3214, 2625, 0 }, kind = "tile" },
      },
      info = {
        "You must wait until after Crondis asks for each item before gathering it or the requirement will not be satisfied.",
        "Bait and Switch won't work, since it cooks the fish.",
      },
      text = "Catch a raw beltfish either on the northwest or southeast pier of the Menaphos (lodestone: Menaphos) Port district or in the VIP skilling area.",
      trackerValue = 19,
    },
    {
      id = "s1446",
      dialog = { "Yes, of course." },
      highlights = {
        { id = 24614, coords = { 2206, 6756, 0 }, kind = "npc", name = "High Priest of Crondis" },
      },
      text = "Return to the High Priest of Crondis (Chat 1)",
      trackerValue = 20,
    },
    {
      id = "s1447",
      highlights = {
        { coords = { 3186, 2714, 0 }, kind = "tile" },
      },
      info = { "Best not to use any doubling methods, like spirits." },
      text = "Cut two acadia logs at the acadia trees in the Menaphos (lodestone: Menaphos) Imperial district.",
      trackerValue = 21,
    },
    {
      id = "s1448",
      dialog = { "Yes, of course." },
      highlights = {
        { id = 24614, coords = { 2206, 6756, 0 }, kind = "npc", name = "High Priest of Crondis" },
      },
      text = "Return to the High Priest of Crondis. (Chat 1)",
      trackerValue = 22,
    },
    {
      id = "s1449",
      highlights = {
        { coords = { 3353, 2831, 0 }, kind = "tile" },
        { coords = { 3354, 2831, 0 }, kind = "tile" },
      },
      text = "Collect four pyramid tops from the Agility Pyramid.",
      trackerValue = 23,
    },
    {
      id = "s1450",
      dialog = { "Yes, of course." },
      highlights = {
        { id = 24614, coords = { 2206, 6756, 0 }, kind = "npc", name = "High Priest of Crondis" },
      },
      text = "Return to the High Priest of Crondis. (Chat 1)",
      trackerValue = 24,
    },
    {
      id = "s1451",
      highlights = {
        { coords = { 3274, 2684, 0 }, kind = "tile" },
        { coords = { 3275, 2684, 0 }, kind = "tile" },
      },
      info = {
        "Any sort of double drop will not count for this. It must be 8 catches, not just 8 plover birds.",
        "Sophanem Slayer Dungeon teleport and run south is the fastest way to get there.",
      },
      text = "Catch eight plover birds in southern Sophanem.",
      trackerValue = 25,
    },
    {
      id = "s1452",
      dialog = { "Yes, of course." },
      highlights = {
        { id = 24614, coords = { 2206, 6756, 0 }, kind = "npc", name = "High Priest of Crondis" },
      },
      text = "Return to High Priest of Crondis. (Chat 1)",
      trackerValue = 26,
    },
    {
      id = "s1453",
      highlights = {
        { id = 13180, coords = { 3429, 2914, 0 }, kind = "npc", name = "Rokuh" },
      },
      info = {
        "Ensure you will have to turn in at least 16.",
        "One croc ice is eaten automatically every *15 seconds*.",
        "Teleporting with croc ice turns them into chocolatey goo.",
      },
      text = "Purchase at least 20 (preferably 24) croc ices from Rokuh in Nardah near the fountain.",
      trackerValue = 27,
    },
    {
      id = "s1454",
      highlights = {
        { id = 13238, coords = { 3400, 2918, 0 }, kind = "npc", name = "Rug merchant" },
      },
      text = "Take the magic carpet to Menaphos.",
      trackerValue = 28,
    },
    {
      id = "s1455",
      highlights = {
        { id = 24570, coords = { 3122, 2631, 0 }, kind = "npc", name = "Portmaster Kags" },
        { coords = { 3226, 2780, 0 }, kind = "tile" },
      },
      text = "*Right-click* travel to the Ports district at the Shifting Tombs entrance and return to Crondis' pyramid. (Chat 3)",
      trackerValue = 29,
    },
    {
      id = "s24803",
      dialog = { "THAT'S ENOUGH!" },
      highlights = {
        { id = 24614, coords = { 2206, 6756, 0 }, kind = "npc", name = "High Priest of Crondis" },
      },
      info = {
        'If not already equipped for combat, leave the conversation just before the player yells "THAT\'S ENOUGH!" to prepare for the fight.',
      },
      text = "Talk to the High Priest of Crondis. Use any chat option except 1 for all dialogue boxes.",
      trackerValue = 30,
    },
    {
      id = "s24804",
      highlights = {
        { id = 24616, coords = { 2202, 6736, 0 }, kind = "npc", name = "Ukunduka" },
      },
      info = {
        "There is a safe spot on the stairs leading up to Crondis.",
        "Stay out of melee distance and pray against Ranged (Protect from Ranged)",
      },
      text = "Kill Ukunduka.",
      trackerValue = 31,
    },
    {
      id = "s24805",
      highlights = {
        { id = 24614, coords = { 2206, 6756, 0 }, kind = "npc", name = "High Priest of Crondis" },
      },
      text = "Talk to the High Priest of Crondis.",
      trackerValue = 32,
    },
    {
      id = "s24806",
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" },
      },
      text = "Return to Senliten.",
      trackerValue = 33,
    },
    {
      id = "s24807",
      dialog = { "Talk about Crocodile Tears." },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" },
      },
      text = "After the cutscene, speak with Senliten. (Chat 3)",
      trackerValue = 34,
    },
    { id = "s24808", text = "Quest complete!", trackerValue = 35 },
  },
  spec = "1.0",
}
