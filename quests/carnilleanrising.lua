return {
  id = "carnilleanrising",
  title = "Carnillean Rising",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 31, text = "31 Construction" },
      { skill = "Thieving", level = 33, text = "33 Thieving" },
    },
    quests = {
      { title = "The Blood Pact" },
      { title = "Hazeel Cult" },
    },
    other = {
      { text = "50 quest points" },
    },
  },
  itemsRequired = {
    { name = "20 free inventory spaces to collect items during the quest" },
  },
  enemies = {
    {
      name = "None, but the players will need to dodge attacks from a Cave Wolf Matriarch (level 91)",
    },
  },
  rewards = {
    other = {
      "2x 1,500 XP lamps",
      "2,500 Thieving XP",
      "2,500 Construction XP",
      "Item worth 5,000 coins",
      "Bag of sweets",
      "Construction supplies",
      "Treasure chest for setting up treasure hunts",
    },
  },
  steps = {
    {
      id = "s1055",
      dialog = { "Yes, I remember you.", "Thanks for fixing it!", "[Accept Quest]" },
      highlights = {
        { id = 11476, coords = { 2567, 3280, 0 }, kind = "npc", name = "Xenia" },
      },
      text = "Outside the Carnillean Mansion south-west of East Ardougne, to talk to Xenia. (Chat 2-1-OK)",
      trackerValue = 0,
    },
    {
      id = "s1056",
      dialog = {
        "So, you want me to turn Philipe into an adventurer.",
        "How do you expect me to create a quest?",
        "Where can I find all that stuff?",
        "I'll come back later.",
      },
      highlights = {
        { id = 2953, coords = { 2565, 3270, 0 }, kind = "npc", name = "Ceril Carnillean" },
      },
      text = "Talk to Ceril Carnillean. (Chat 1-1-1-4)",
      trackerValue = 1,
    },
    {
      id = "s1057",
      highlights = {
        { coords = { 2570, 3273, 0 }, kind = "tile" },
        { coords = { 2570, 3272, 0 }, kind = "tile" },
      },
      text = "Search the bookcase in the room with Henryeta Carnillean for a book about the Carnillean family.",
      trackerValue = 2,
    },
    {
      id = "s1058",
      dialog = { "Sir Ceril says you'll help me create a quest.", "Yes, let's go." },
      highlights = {
        { id = 15608, coords = { 2567, 3273, 0 }, kind = "npc", name = "Butler Crichton" },
      },
      text = "Talk to Butler Crichton. (Chat 1-1)",
      trackerValue = 3,
    },
    {
      id = "s1059",
      highlights = {
        { coords = { 2568, 3267, 0 }, kind = "tile" },
      },
      text = "Climb down into the basement.",
      trackerValue = 4,
    },
    {
      id = "s1060",
      highlights = {
        { coords = { 2573, 9668, 0 }, kind = "tile" },
      },
      text = "Enter the hole on the east wall to trigger a cutscene.",
      trackerValue = 5,
    },
    {
      id = "s1061",
      highlights = {
        { coords = { 2568, 9667, 0 }, kind = "tile" },
      },
      text = "Climb up the Ladder.",
      trackerValue = 6,
    },
    {
      id = "s1062",
      highlights = {
        { coords = { 2567, 3268, 0 }, kind = "tile" },
      },
      text = "Go to the 2nd floor^([US]) using the stairs.",
      trackerValue = 7,
    },
    {
      id = "s1063",
      highlights = {
        { coords = { 2570, 3272, 0 }, kind = "tile" },
        { coords = { 2570, 3270, 0 }, kind = "tile" },
      },
      text = "Take the red and black dragon head from the wall (2 heads in total).",
      trackerValue = 8,
    },
    {
      id = "s1064",
      highlights = {
        { coords = { 2571, 3267, 0 }, kind = "tile" },
        { coords = { 2572, 3267, 0 }, kind = "tile" },
        { coords = { 2573, 3267, 0 }, kind = "tile" },
      },
      text = "Open and search the southern wardrobe for the armour and sword.",
      trackerValue = 9,
    },
    {
      id = "s1065",
      highlights = {
        { coords = { 2573, 3275, 0 }, kind = "tile" },
        { coords = { 2575, 3275, 0 }, kind = "tile" },
        { coords = { 2575, 3273, 0 }, kind = "tile" },
      },
      text = "Tear the net curtain from the northeast wall.",
      trackerValue = 10,
    },
    {
      id = "s1066",
      highlights = {
        { coords = { 2573, 3270, 0 }, kind = "tile" },
      },
      text = "Take the money pouch from the bed or Henryeta's necklace from the dresser.",
      trackerValue = 11,
    },
    {
      id = "s1067",
      highlights = {
        { coords = { 2566, 3274, 0 }, kind = "tile" },
      },
      text = "Search his painting set for red paint.",
      trackerValue = 12,
    },
    {
      id = "s1068",
      dialog = {
        "I'm creating a quest for Philipe. Will you help?",
        "Are you just going to stay in here?",
        "You were talking about your ambitions.",
        "I'm directing a drama. Would you like a part?",
        "Damsel in distress",
        "Yes, follow me.",
      },
      highlights = {
        { id = 15630, coords = { 2564, 3269, 0 }, kind = "npc", name = "Sarsaparilla" },
      },
      text = "Talk to Sarsaparilla. (Chat 3), then talk again. (Chat 3-2-2-4-1)",
      trackerValue = 13,
    },
    {
      id = "s1069",
      dialog = { "I need to borrow a costume." },
      highlights = {
        { coords = { 2564, 3270, 0 }, kind = "tile" },
        { coords = { 2565, 3270, 0 }, kind = "tile" },
        { coords = { 2566, 3270, 0 }, kind = "tile" },
      },
      text = "Open and search the wardrobe for her dress. (Chat 1)",
      trackerValue = 14,
    },
    {
      id = "s1070",
      dialog = { "Drunken jailer" },
      highlights = {
        { id = 15627, coords = { 2565, 9670, 0 }, kind = "npc", name = "Claus the chef" },
      },
      text = "Head to the cellar and talk to Claus the chef. (Chat 2)",
      trackerValue = 15,
    },
    {
      id = "s1071",
      highlights = {
        { coords = { 2568, 9670, 0 }, kind = "tile" },
      },
      text = "Search the cupboard, take everything (wooden boards, twine, shears, and Sir Ceril's wine).",
      trackerValue = 16,
    },
    {
      id = "s1072",
      highlights = {
        { coords = { 2572, 9670, 0 }, kind = "tile" },
      },
      text = "Search the barrel of junk to collect rusty spikes.",
      trackerValue = 17,
    },
    {
      id = "s1073",
      highlights = {
        { coords = { 2573, 9667, 0 }, kind = "tile" },
      },
      text = "Pick up the spider from the floor.",
      trackerValue = 18,
    },
    {
      id = "s1074",
      highlights = {
        { coords = { 2563, 9669, 0 }, kind = "tile" },
      },
      text = "Pick up 7 buckets of water for Floor Traps by clicking on Water Buckets by the sink.",
      trackerValue = 19,
    },
    {
      id = "s1075",
      dialog = { "Cobweb" },
      highlights = {
        { coords = { 2573, 9668, 0 }, kind = "tile" },
      },
      text = "Right-click build on the hole hotspot. (Chat 1)",
      trackerValue = 20,
    },
    {
      id = "s1076",
      dialog = { "Yes, follow me.", "Follow me." },
      highlights = {
        { id = 15630, coords = { 1799, 6339, 0 }, kind = "npc", name = "Sarsaparilla" },
        { id = 15627, coords = { 1798, 6339, 0 }, kind = "npc", name = "Claus the chef" },
      },
      text = "Enter the cave and talk to Sarsaparilla (Chat 1) and Claus. (Chat 1)",
      trackerValue = 21,
    },
    {
      id = "s1077",
      dialog = { "Can you help me?", "Here, you can have this armour.", "Patrolling guards" },
      highlights = {
        { id = 15605, coords = { 1819, 6365, 0 }, kind = "npc", name = "Nostrillia" },
        { id = 15603, coords = { 1818, 6364, 0 }, kind = "npc", name = "Slimepits" },
      },
      text = "Continue through the cave and talk to the goblins Nostrilla or Slimepits. (Chat 3-3-1)",
      trackerValue = 22,
    },
    {
      id = "s1078",
      highlights = {
        { coords = { 1841, 6341, 0 }, kind = "tile" },
        { coords = { 1842, 6341, 0 }, kind = "tile" },
        { coords = { 1842, 6342, 0 }, kind = "tile" },
        { coords = { 1841, 6342, 0 }, kind = "tile" },
      },
      text = "South-east of the fire, enter the passage and search the spoils heap for bone scraps.",
      trackerValue = 23,
    },
    {
      id = "s1079",
      highlights = {
        { coords = { 1852, 6345, 0 }, kind = "tile" },
      },
      text = "Take the cave mouse to have the wolves follow you out.",
      trackerValue = 24,
    },
    {
      id = "s1080",
      highlights = {
        { coords = { 1822, 6381, 0 }, kind = "tile" },
      },
      info = { "If the money pouch is in your inventory, right-click it and use it on Claus." },
      text = 'Head north to the centre bridge and "Build" the "jailer" hotspot by leading Claus to it.',
      trackerValue = 25,
    },
    {
      id = "s1081",
      highlights = {
        { coords = { 1821, 6401, 0 }, kind = "tile" },
        { coords = { 1825, 6401, 0 }, kind = "tile" },
      },
      text = "Cross the bridge and build the dragon hotspots. The wolves will move into position then use the dragon heads on the wolves.",
      trackerValue = 26,
    },
    {
      id = "s1082",
      highlights = {
        { coords = { 1823, 6411, 0 }, kind = "tile" },
      },
      info = { "If the necklace is in your inventory, use it on Sarsaparilla the Damsel." },
      text = "Build the Damsel hotspot.",
      trackerValue = 27,
    },
    {
      id = "s1083",
      highlights = {
        { coords = { 1830, 6367, 0 }, kind = "tile" },
        { coords = { 1808, 6363, 0 }, kind = "tile" },
        { coords = { 1824, 6350, 0 }, kind = "tile" },
        { coords = { 1813, 6364, 0 }, kind = "tile" },
        { coords = { 1825, 6364, 0 }, kind = "tile" },
        { coords = { 1814, 6342, 0 }, kind = "tile" },
      },
      info = {
        "Decoration - on the wall east of the fire (Chat 1)",
        "Traps - east and west of the fire (Chat 1)",
        "Decoration - west of the fire at the end of the hall (Chat 2)",
        "Decoration - on the north wall before turning around towards the cave entrance (Chat 3)",
        "Obstacle - on the floor in the southernmost corridor, heading towards the cave entrance (Chat 2)",
      },
      text = "Head back south across the bridge and build the following hotspots on your way back to the cellar. A list is in Additional Information.",
      trackerValue = 28,
    },
    {
      id = "s1084",
      highlights = {
        { id = 15612, coords = { 2571, 3268, 0 }, kind = "npc", name = "Philipe Carnillean" },
        { coords = { 1797, 6338, 0 }, kind = "tile" },
        { coords = { 2568, 9667, 0 }, kind = "tile" },
      },
      text = "Leave through the cave, climb up the ladder and talk to Philipe Carnillean. (Chat OK)",
      trackerValue = 29,
    },
    {
      id = "s1085",
      dialog = { "A bag of sweets.", "[Accept Quest]", "Okay, follow me." },
      highlights = {
        { id = 15612, coords = { 2571, 3268, 0 }, kind = "npc", name = "Philipe Carnillean" },
      },
      text = "Pickpocket him. Talk to him again. (Chat 4-OK-1)",
      trackerValue = 30,
    },
    {
      id = "s1086",
      highlights = {
        { coords = { 2568, 3267, 0 }, kind = "tile" },
        { coords = { 2573, 9668, 0 }, kind = "tile" },
        { coords = { 1811, 6341, 0 }, kind = "tile" },
        { coords = { 1812, 6341, 0 }, kind = "tile" },
        { coords = { 1813, 6341, 0 }, kind = "tile" },
        { coords = { 1815, 6341, 0 }, kind = "tile" },
        { coords = { 1814, 6341, 0 }, kind = "tile" },
        { coords = { 1816, 6341, 0 }, kind = "tile" },
      },
      text = "Climb down the ladder, enter the Ominous Portal and proceed through the cave climb over the ledge. (Chat ~)",
      trackerValue = 31,
    },
    {
      id = "s1087",
      info = { "Watch the cutscene where Philipe attempts to pass the guards." },
      text = 'Continue north to pass the "Guards". (Chat ~)',
      trackerValue = 32,
    },
    {
      id = "s1088",
      highlights = {
        { coords = { 1803, 6356, 0 }, kind = "tile" },
      },
      text = "Talk to one of the goblins until a dialogue window with the Butler appears - do not continue dialogue until Philipe passes.",
      trackerValue = 33,
    },
    {
      id = "s1089",
      highlights = {
        { id = 15612, coords = { 1810, 6359, 0 }, kind = "npc", name = "Philipe Carnillean" },
      },
      text = "Talk to Philipe again to have him follow.",
      trackerValue = 34,
    },
    {
      id = "s1090",
      highlights = {
        { coords = { 1813, 6364, 0 }, kind = "tile" },
        { coords = { 1825, 6364, 0 }, kind = "tile" },
      },
      text = "Continue towards Claus clicking both traps along the way. ( Chat 1 ) Continue until a cutscene triggers.",
      trackerValue = 35,
    },
    {
      id = "s1091",
      highlights = {
        { id = 15612, coords = { 1825, 6380, 0 }, kind = "npc", name = "Philipe Carnillean" },
      },
      text = "Talk to Philipe again to have him follow.",
      trackerValue = 36,
    },
    {
      id = "s1092",
      highlights = {
        { id = 15630, coords = { 1823, 6410, 0 }, kind = "npc", name = "Sarsaparilla" },
      },
      text = "Continue towards the dragons and click on Sarsaparilla. (Chat ~)",
      trackerValue = 37,
    },
    {
      id = "s1093",
      text = "Talk to Philipe to trigger a cutscene. ( Chat ~ ) After the dragons are slain, a cave wolf matriarch will arrive.",
      trackerValue = 38,
    },
    {
      id = "s1094",
      info = {
        "If you run in circles around the matriarch, most of her attacks will miss and you will take very little damage.",
        "Dont Pray Against it or it will lose aggro and attack Philipe.",
      },
      text = "Attempt to attack the matriarch to focus its attacks on you. Dodge or withstand the attacks until Philipe kills it.",
      trackerValue = 39,
    },
    {
      id = "s1095",
      dialog = { "Yes, let's go now!" },
      highlights = {
        { id = 15612, coords = { 1823, 6399, 0 }, kind = "npc", name = "Philipe Carnillean" },
      },
      text = "Talk to Philipe for a cutscene. (Chat 1)",
      trackerValue = 40,
    },
    {
      id = "s1096",
      highlights = {
        { id = 2953, coords = { 2565, 3270, 0 }, kind = "npc", name = "Ceril Carnillean" },
      },
      text = "Talk to Ceril.",
      trackerValue = 41,
    },
    {
      id = "s1097",
      dialog = { "So what happens now?" },
      highlights = {
        { id = 11476, coords = { 2567, 3280, 0 }, kind = "npc", name = "Xenia" },
      },
      text = "Talk to Xenia. (Chat 4)",
      trackerValue = 42,
    },
    {
      id = "s1098",
      highlights = {
        { id = 2953, coords = { 2565, 3270, 0 }, kind = "npc", name = "Ceril Carnillean" },
      },
      info = { "Loot the chest near Ceril." },
      text = "Talk to Ceril.",
      trackerValue = 43,
    },
    { id = "s1099", text = "Quest Complete!", trackerValue = 44 },
  },
  spec = "1.0",
}
