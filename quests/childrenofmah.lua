return {
  id = "childrenofmah",
  title = "Children of Mah",
  members = true,
  questPoints = 2,
  requirements = {
    quests = {
      { title = "The Light Within" },
      { title = "Dishonour among Thieves" }
    }
  },
  itemsRequired = {
    { name = "Combat Equipment" },
    { name = "Food" },
    { id = 2394, name = "Potions" }
  },
  recommended = {
    items = {
      { name = "TokKul-Zo or Portable fairy ring for quick access to fairy rings" },
      { name = "Sixth-Age circuit for quick access to World Gate" },
      { id = 49429, name = "Dig Site pendant or Archaeology journal" },
      { id = 31075, name = "Shard of Zaros" },
      { id = 29292, name = "Sign or Portent of life" },
      { name = "Ancient Magicks for Increased Damage" }
    }
  },
  enemies = {
    { name = "Bladed Muspahs ( Level 150 )" },
    { name = "Force Muspahs ( Level 150 )" },
    { name = "Throwing Muspahs ( Level 150 )" }
  },
  rewards = {
    other = {
      "Tome of XP with three chapters, each worth 100,000 XP in a skill of your choice",
      "100,000 Agility XP",
      "100,000 Divination XP",
      "Shard of Mah",
      "Access to nightmare creatures as a Slayer task",
      "Access to ancient memories in Guthixian caches",
      "Zamorak armour override",
      "Tiny Kharshai pet"
    }
  },
  steps = {
    {
      id = "s1133",
      highlights = {
        { id = 16890, coords = { 2729, 3882, 0 }, kind = "npc", name = "Kharshai" }
      },
      info = { "Talk to Kharshai beneath the helmet shop in Rellekka." },
      text = "Most north hunter area in Rellekka, next to the Arctic (azure) habitat, east of the banite mine. (Chat 1-OK-5-1-1)",
      trackerValue = 0
    },
    {
      id = "s1134",
      highlights = {
        { coords = { 2888, 3864, 0 }, kind = "tile" }
      },
      info = { "Kharshai can teleport you there.", "DKQ, exit the glacor cave, and then go north-west.", "Alternatively, use the canoe in the snowy hunter area north of Rellekka." },
      text = "Go to the Mahjarrat Ritual Site using either methods of transport in Additional Information.",
      trackerValue = 1
    },
    {
      id = "s1135",
      highlights = {
        { coords = { 2888, 3865, 0 }, kind = "tile" },
        { coords = { 2889, 3865, 0 }, kind = "tile" },
        { coords = { 2888, 3866, 0 }, kind = "tile" },
        { coords = { 2889, 3866, 0 }, kind = "tile" }
      },
      text = "Investigate the ritual marker to summon Kharshai",
      trackerValue = 2
    },
    {
      id = "s1136",
      text = "Talk to Kharshai with a free inventory slot to receive the charged engrammeter.",
      trackerValue = 3
    },
    {
      id = "s1137",
      text = "Investigate the ritual marker to leave, or teleport to Varrock Dig Site using a Dig Site pendant or Archaeology journal.",
      trackerValue = 4
    },
    {
      id = "s1138",
      text = "Go to the entrance of the throne room of Senntisten on the east side of the Varrock Dig Site.",
      trackerValue = 5
    },
    {
      id = "s1139",
      text = "Harvest the memory spring near the entrance of the Zarosian throne room.",
      trackerValue = 6
    },
    {
      id = "s1140",
      text = "Enter the throne room and harvest the 4 other memory springs inside.",
      trackerValue = 7
    },
    {
      id = "s1141",
      text = "Return to the ritual site. (If you have not completed Ritual of the Mahjarrat, then return to Kharsai at the quest starting point to teleport back.)",
      trackerValue = 8
    },
    { id = "s1142", text = "Continue Azzanadra's dialogue. (Chat 1)", trackerValue = 9 },
    { id = "s1143", text = "Talk to Perjour. (Chat 3-4)", trackerValue = 10 },
    { id = "s1144", text = "Talk to Zebub. (Chat 2)", trackerValue = 11 },
    {
      id = "s1145",
      text = "Inspect the broken mouthpiece on the pillar next to Zebub.",
      trackerValue = 12
    },
    { id = "s1146", text = "Talk to Duke Sucellus to the north. (Chat 3-4)", trackerValue = 13 },
    { id = "s1147", text = "Talk to Jhallan. (Chat 2)", trackerValue = 14 },
    {
      id = "s1148",
      text = "Inspect the wall marking on the pillar next to Jhallan.",
      trackerValue = 15
    },
    {
      id = "s1149",
      text = "Inspect the broken enchantment down the first flight of stairs.",
      trackerValue = 16
    },
    { id = "s1150", text = "Talk to Pernix. (Chat 2-3-2-2)", trackerValue = 17 },
    {
      id = "s1151",
      text = "Head down a flight of stairs and talk to Akthanakos. (Chat 3-3-1-2)",
      trackerValue = 18
    },
    {
      id = "s1152",
      text = "Head back up and then down the staircase to the south. Talk to the warpriest. (Chat 1)",
      trackerValue = 19
    },
    {
      id = "s1153",
      text = "Inspect the stashed weapons south of the stairway. They are partially hidden under the stairway.",
      trackerValue = 20
    },
    {
      id = "s1154",
      text = "Inspect the wall marking on the north-eastern pillar. Rotate your camera to face south-east if having trouble seeing the marking.",
      trackerValue = 21
    },
    { id = "s1155", text = "Talk to Sliske. (Chat 3-4)", trackerValue = 22 },
    { id = "s1156", text = "Talk to Azzanadra. (Chat ~)", trackerValue = 23 },
    { id = "s1157", text = "Talk to the 3 suspects. (Chat ~)", trackerValue = 24 },
    {
      id = "s1158",
      text = "Talk to either Azzanadra or Zamorak to choose a side. (Chat 1)",
      trackerValue = 25
    },
    { id = "s1159", text = "Watch or skip the cutscene. (Chat 1)", trackerValue = 26 },
    {
      id = "s1160",
      text = "Go through the dialogue at the Ritual marker. (Chat 1)",
      trackerValue = 27
    },
    {
      id = "s1161",
      text = "Items recommended: Sixth-Age circuit, combat equipment, food, Shard of Zaros, sign of life or portent of life, 1-2 free inventory spaces to remove weapon and shield",
      trackerValue = 28
    },
    {
      id = "s1162",
      text = "Go to the World Gate, dial Freneskae, and enter it (left click, select \"Children of Mah\"). (Chat 1)",
      trackerValue = 29
    },
    {
      id = "s1163",
      text = "Optionally inspect the four Mahjarrat deathstones along the route for a master quest cape requirement.",
      trackerValue = 30
    },
    { id = "s1164", text = "Talk to Kharshai.", trackerValue = 31 },
    {
      id = "s1165",
      text = "Unequip weapon(s) and jump on the rock. The first deathstone is before the first lava ride. (Chat 1)",
      trackerValue = 32
    },
    {
      id = "s1166",
      text = "Avoid taking damage using the keyboard or on-screen arrows.",
      trackerValue = 33
    },
    {
      id = "s1167",
      text = "The mini-map can help you predict upcoming obstacles.",
      trackerValue = 34
    },
    {
      id = "s1168",
      text = "The off-hand Enhanced Excalibur can be activated prior to departure, and will heal you during the ride.",
      trackerValue = 35
    },
    {
      id = "s1169",
      text = "Equip weapon(s) and attack muspahs until a grand force muspah appears.",
      trackerValue = 36
    },
    {
      id = "s1170",
      text = "Stand next to the interactable wall and attack it until its adrenaline bar fills and it destroys the wall with its special attack.",
      trackerValue = 37
    },
    {
      id = "s1171",
      text = "Repeat in next area. (Note: There is a checkpoint right before the second river of lava)",
      trackerValue = 38
    },
    {
      id = "s1172",
      text = "Heal up, un-equip weapon(s), and jump on the rock. The second deathstone is before the second lava ride. (Chat 1)",
      trackerValue = 39
    },
    {
      id = "s1173",
      text = "Avoid taking damage using the keyboard or on-screen arrows as before.",
      trackerValue = 40
    },
    {
      id = "s1174",
      text = "Talk to Seren. The third deathstone is to the east of Seren. (Chat ~-2)",
      trackerValue = 41
    },
    {
      id = "s1175",
      text = "Enter the cave. The final deathstone is right before meeting with the mahjarrat.",
      trackerValue = 42
    },
    { id = "s1176", text = "Go west and talk to Zemouregal. (Chat ~-2-2-2)", trackerValue = 43 },
    { id = "s1177", text = "Watch or skip the cutscene.", trackerValue = 44 },
    {
      id = "s1178",
      text = "Items recommended: 3 empty inventory spaces. Bank all your equipment and bring food. If you want to speed up this part, whenever you need to up or down the northern path teleport to the world gate and re-enter the quest instance",
      trackerValue = 45
    },
    {
      id = "s1179",
      text = "Go up the northern path and talk to Seren at the end. (Chat 1)",
      trackerValue = 46
    },
    { id = "s1180", text = "Investigate the core of Mah.", trackerValue = 47 },
    {
      id = "s1181",
      text = "Intercept the shadows heading towards the core from the muspahs.",
      trackerValue = 48
    },
    {
      id = "s1182",
      text = "Insert the glowing orb into the light shard between the core and the shadow heading towards it. The orb must be retrieved from the light shard it's in before it can be inserted into another.",
      trackerValue = 49
    },
    {
      id = "s1183",
      text = "Navigate the area by going from one circle of light to another.",
      trackerValue = 50
    },
    { id = "s1184", text = "Touch the light shard at the end of the path.", trackerValue = 51 },
    { id = "s1185", text = "Go back half way and exit on Zemouregal.", trackerValue = 52 },
    {
      id = "s1186",
      text = "Investigate the core and intercept the shadows as before. Two orbs will be given this time.",
      trackerValue = 53
    },
    {
      id = "s1187",
      text = "Navigate the area using the circles of light as before.",
      trackerValue = 54
    },
    { id = "s1188", text = "Touch the western light shard.", trackerValue = 55 },
    { id = "s1189", text = "Touch the eastern light shard.", trackerValue = 56 },
    { id = "s1190", text = "Touch the central light shard.", trackerValue = 57 },
    { id = "s1191", text = "Go south and exit on Seren.", trackerValue = 58 },
    {
      id = "s1192",
      text = "Investigate the core and intercept the shadows as before. Three orbs will be given this time. If you're having issues completing this round, after three failed attempts, there will be an option for easy mode.",
      trackerValue = 59
    },
    { id = "s1193", text = "Talk to Seren. (Chat 2)", trackerValue = 60 },
    {
      id = "s1194",
      text = "Go down the path and talk to Seren at the ritual site. (Chat 2)",
      trackerValue = 61
    },
    { id = "s1195", text = "Go back up the path and talk to Zaros. (Chat 2)", trackerValue = 62 },
    { id = "s1196", text = "Quest complete!", trackerValue = 63 }
  },
  spec = "1.0"
}
