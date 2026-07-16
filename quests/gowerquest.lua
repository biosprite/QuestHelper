return {
  id = "gowerquest",
  title = "Gower Quest",
  members = false,
  questPoints = 1,
  requirements = {
    other = {
      { text = "34 quest points" },
    },
  },
  recommended = {
    items = {
      { name = "Food and combat gear for the final battle" },
      { name = "Use the desktop version on The Black Hole Experience to find objects" },
    },
  },
  enemies = {
    { name = "Black Knight Titan (scales to the player) six times" },
  },
  rewards = {
    other = {
      "15 coins",
      "Brassica Prime godsword (two-handed melee) override",
      "Cabbagemancer outfit override",
      "Retro login home teleport animation",
    },
  },
  steps = {
    {
      id = "s3472",
      dialog = { "So about that quest, then?", "Accept Quest" },
      highlights = {
        { id = 22791, coords = { 3254, 3355, 0 }, kind = "npc", name = "Andrew Gower" },
      },
      text = "Speak to the Gowers in the house next to rats and a cabbage patch south-east of the Varrock lodestone. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s3473",
      highlights = {
        { coords = { 3248, 3356, 0 }, kind = "tile" },
      },
      text = "Search the crate in the room to the west.",
      trackerValue = 1,
    },
    {
      id = "s3474",
      highlights = {
        { coords = { 3245, 3348, 0 }, kind = "tile" },
      },
      text = "Search the largest water barrel to the west of the south entrance.",
      trackerValue = 2,
    },
    {
      id = "s3475",
      highlights = {
        { coords = { 3239, 3345, 0 }, kind = "tile" },
      },
      text = "Search the scarecrow in the south-west part of the farm with the cabbages.",
      trackerValue = 3,
    },
    {
      id = "s3476",
      highlights = {
        { coords = { 3262, 3349, 0 }, kind = "tile" },
        { coords = { 3262, 3348, 0 }, kind = "tile" },
      },
      text = "Search the food trough on the east side of the farm in the area with the giant rats.",
      trackerValue = 4,
    },
    {
      id = "s3477",
      highlights = {
        { coords = { 3255, 3352, 0 }, kind = "tile" },
      },
      text = "Spin the broccoli root into broccoli string on the spinning wheel in the main room.",
      trackerValue = 5,
    },
    {
      id = "s3478",
      text = "Use the brussels sprout on the cruciferous mounting to make it into a brassican amulet (unstrung).",
      trackerValue = 6,
    },
    { id = "s3479", text = "Right click and flip the essence.", trackerValue = 7 },
    {
      id = "s3480",
      text = "Use the broccoli string on the unstrung brassican amulet, followed by the life rune, combining everything into a cabbagespeak amulet.",
      trackerValue = 8,
    },
    {
      id = "s3481",
      highlights = {
        { id = 22883, coords = { 3240, 3344, 0 }, kind = "npc", name = "Crispy the Cabbage" },
      },
      text = "Equip the amulet and talk to Crispy the Cabbage south-west on the cabbage field.",
      trackerValue = 9,
    },
    {
      id = "s3482",
      dialog = { "[Any option]" },
      highlights = {
        { id = 22791, coords = { 3254, 3355, 0 }, kind = "npc", name = "Andrew Gower" },
      },
      text = "Talk to the brothers. (Chat ~)",
      trackerValue = 10,
    },
    {
      id = "s3483",
      highlights = {
        { id = 22883, coords = { 3240, 3344, 0 }, kind = "npc", name = "Crispy the Cabbage" },
      },
      text = "Speak to the Cabbages again.",
      trackerValue = 11,
    },
    {
      id = "s3484",
      highlights = {
        { id = 22791, coords = { 3254, 3355, 0 }, kind = "npc", name = "Andrew Gower" },
      },
      text = "Speak to Andrew to receive the disk of returning.",
      trackerValue = 12,
    },
    {
      id = "s3485",
      info = { 'If you destroy "Crispy The Cabbage", you can reclaim "Crispy" from the Gower Farm.' },
      text = "Items recommended: Armour, weapon, and food *(Note: keep 6-7 free spaces)*",
      trackerValue = 13,
    },
    {
      id = "s3486",
      highlights = {
        { coords = { 3017, 3450, 0 }, kind = "tile" },
      },
      text = "Go to Dwarven Mines (entrance north-east of Falador lodestone).",
      trackerValue = 14,
    },
    {
      id = "s3487",
      highlights = {
        { coords = { 2983, 9806, 0 }, kind = "tile" },
      },
      text = "Go to the passage south-west of the pickaxe shop the area of Boot.",
      trackerValue = 15,
    },
    {
      id = "s3488",
      highlights = {
        { coords = { 2983, 9806, 0 }, kind = "tile" },
      },
      text = "Scan with the disk of returning.",
      trackerValue = 16,
    },
    {
      id = "s3489",
      text = "The room is intentionally black. Move your cursor around to find the hidden objects: Search the table for a rock.",
      trackerValue = 17,
    },
    { id = "s3490", text = "Use the rock on the wall to the west.", trackerValue = 18 },
    {
      id = "s3491",
      text = "Look under the table for an orange. Eat the orange for a key.",
      trackerValue = 19,
    },
    {
      id = "s3492",
      text = "Use the small key on the bumpy wall on the right for a tinderbox.",
      trackerValue = 20,
    },
    {
      id = "s3493",
      text = "Use the tinderbox on the scary wispy thing and take the skull.",
      trackerValue = 21,
    },
    { id = "s3494", text = "Use the skull on the unusual shape.", trackerValue = 22 },
    { id = "s3495", text = "Enter The Gate of Lloigh-enn.", trackerValue = 23 },
    {
      id = "s3496",
      dialog = { "[Any option]", "[Any option]", "Off I go, then." },
      text = "Talk to Thordur. (Chat ~-~-1)",
      trackerValue = 24,
    },
    {
      id = "s3497",
      dialog = { "What's up with the cabbage patches?", "I'll take a look around myself." },
      text = "Talk to Spiral Orb (the purple spider DJ in the middle). (Chat 1-2)",
      trackerValue = 25,
    },
    {
      id = "s3498",
      text = "Look around in this area for 3 NPCs: Lucien, Steve the Chaos Elemental, and Thok.",
      trackerValue = 26,
    },
    {
      id = "s3499",
      dialog = { "Can you help me fix the life altar?", "Not much, man." },
      highlights = {
        { id = 50000, coords = { 1164, 5421, 0 }, kind = "npc", name = "Lucien (Gower Quest)" },
      },
      text = "Talk to Lucien, north-west of spiral orb and next to central bank portal. (Chat 2-3)",
      trackerValue = 27,
    },
    {
      id = "s3500",
      highlights = {
        { coords = { 1159, 5424, 0 }, kind = "tile" },
        { coords = { 1158, 5424, 0 }, kind = "tile" },
      },
      text = "Enter the Central Bank Portal.",
      trackerValue = 28,
    },
    {
      id = "s3501",
      highlights = {
        { id = 50000, coords = { 1050, 5483, 0 }, kind = "npc", name = "Claire Hick (Gower Quest)" },
      },
      text = "Talk to Claire Hick.",
      trackerValue = 29,
    },
    {
      id = "s3502",
      highlights = {
        { id = 50000, coords = { 1037, 5481, 0 }, kind = "npc", name = "Ernie (Gower Quest)" },
      },
      text = "Talk to Ernie.",
      trackerValue = 30,
    },
    {
      id = "s3503",
      highlights = {
        { coords = { 1037, 5481, 0 }, kind = "tile" },
      },
      text = "Check out the Locked Vault Door.",
      trackerValue = 31,
    },
    {
      id = "s3504",
      highlights = {
        { coords = { 1062, 5483, 0 }, kind = "tile" },
      },
      text = "Leave the area.",
      trackerValue = 32,
    },
    {
      id = "s3505",
      dialog = { "Will you help me break into the bank?" },
      highlights = {
        { id = 50000, coords = { 1104, 5404, 0 }, kind = "npc", name = "Sphenishchev (Gower Quest)" },
      },
      text = "Talk to Sphenishchev, located south of the portal, the penguin next to Beastmaster Durzag. (Chat 2)",
      trackerValue = 33,
    },
    {
      id = "s3506",
      dialog = { "Will you help me break into the bank?" },
      highlights = {
        { id = 50000, coords = { 1113, 5401, 0 }, kind = "npc", name = "Tim (Gower Quest)" },
        { id = 50001, coords = { 1112, 5401, 0 }, kind = "npc", name = "Crunchy (Gower Quest)" },
      },
      text = "Talk to Tim or Crunchy, just south-west of Spiral Orb (the DJ). (Chat 3)",
      trackerValue = 34,
    },
    {
      id = "s3507",
      highlights = {
        { id = 50000, coords = { 1116, 5404, 0 }, kind = "npc", name = "Bartender (Gower Quest)" },
        { coords = { 1110, 5404, 0 }, kind = "tile" },
        { coords = { 1132, 5404, 0 }, kind = "tile" },
        { coords = { 1102, 5407, 0 }, kind = "tile" },
        { coords = { 1137, 5408, 0 }, kind = "tile" },
        { coords = { 1112, 5411, 0 }, kind = "tile" },
      },
      text = "Ask the bartender for 5 cups of tea and hand them out to all 5 Environment artists around the bar.",
      trackerValue = 35,
    },
    {
      id = "s3508",
      dialog = { "Everyone's been watered!" },
      highlights = {
        { id = 50000, coords = { 1113, 5401, 0 }, kind = "npc", name = "Tim (Gower Quest)" },
        { id = 50001, coords = { 1112, 5401, 0 }, kind = "npc", name = "Crunchy (Gower Quest)" },
      },
      text = "Return to Tim and Crunchy. (Chat 1)",
      trackerValue = 36,
    },
    {
      id = "s3509",
      dialog = { "Will you help me break into the bank?", "I'll see who I can find." },
      highlights = {
        { id = 50000, coords = { 1103, 5396, 0 }, kind = "npc", name = "Romeo (Gower Quest)" },
      },
      text = "Talk to Romeo, southeast of Beastmaster Durzag. (Chat 2-2)",
      trackerValue = 37,
    },
    {
      id = "s3510",
      highlights = {
        { coords = { 1074, 5402, 0 }, kind = "tile" },
        { coords = { 1075, 5402, 0 }, kind = "tile" },
        { coords = { 1077, 5401, 0 }, kind = "tile" },
        { coords = { 1074, 5397, 0 }, kind = "tile" },
        { coords = { 1074, 5398, 0 }, kind = "tile" },
        { coords = { 1075, 5398, 0 }, kind = "tile" },
        { coords = { 1070, 5398, 0 }, kind = "tile" },
        { coords = { 1071, 5401, 0 }, kind = "tile" },
        { coords = { 1070, 5401, 0 }, kind = "tile" },
        { coords = { 1070, 5399, 0 }, kind = "tile" },
        { coords = { 1071, 5399, 0 }, kind = "tile" },
        { coords = { 1071, 5398, 0 }, kind = "tile" },
        { coords = { 1074, 5401, 0 }, kind = "tile" },
        { coords = { 1075, 5401, 0 }, kind = "tile" },
        { coords = { 1077, 5402, 0 }, kind = "tile" },
        { coords = { 1078, 5402, 0 }, kind = "tile" },
        { coords = { 1078, 5401, 0 }, kind = "tile" },
        { coords = { 1075, 5397, 0 }, kind = "tile" },
        { coords = { 1070, 5402, 0 }, kind = "tile" },
        { coords = { 1071, 5402, 0 }, kind = "tile" },
      },
      text = "Talk to each God Wars Boss: Commander Zilyana, K'ril, Tsutsaroth, General Graardoor, Kree'arra, Nex",
      trackerValue = 38,
    },
    {
      id = "s3511",
      dialog = { "Yes, some people had ideas." },
      highlights = {
        { id = 50000, coords = { 1103, 5396, 0 }, kind = "npc", name = "Romeo (Gower Quest)" },
      },
      text = "Return to Romeo. (Chat 1)",
      trackerValue = 39,
    },
    {
      id = "s3512",
      dialog = { "Will you help me break into the bank?" },
      highlights = {
        { id = 50000, coords = { 1124, 5399, 0 }, kind = "npc", name = "Guthix (Gower Quest)" },
      },
      text = "Talk to Guthix, south of the bar. (Chat 2)",
      trackerValue = 40,
    },
    {
      id = "s3513",
      highlights = {
        { id = 50000, coords = { 1125, 5414, 0 }, kind = "npc", name = "Cabbage (Gower Quest)" },
      },
      text = "Talk to one of the cabbages on the north-side of the bar.",
      trackerValue = 41,
    },
    {
      id = "s3514",
      dialog = { "Yes, they're very interested in working with you!" },
      highlights = {
        { id = 50000, coords = { 1124, 5399, 0 }, kind = "npc", name = "Guthix (Gower Quest)" },
      },
      text = "Return to Guthix. (Chat 1)",
      trackerValue = 42,
    },
    {
      id = "s3515",
      highlights = {
        { coords = { 1159, 5424, 0 }, kind = "tile" },
        { coords = { 1158, 5424, 0 }, kind = "tile" },
      },
      text = "Enter the Central Bank Portal.",
      trackerValue = 43,
    },
    {
      id = "s3516",
      highlights = {
        { id = 50000, coords = { 1050, 5483, 0 }, kind = "npc", name = "Claire Hick (Gower Quest)" },
      },
      text = "Talk to Claire Hick.",
      trackerValue = 44,
    },
    {
      id = "s3517",
      dialog = { "I have someone who wants to speak to you." },
      highlights = {
        { id = 50000, coords = { 1037, 5481, 0 }, kind = "npc", name = "Ernie (Gower Quest)" },
      },
      text = "Talk to Ernie. (Chat 1)",
      trackerValue = 45,
    },
    {
      id = "s3518",
      highlights = {
        { coords = { 1037, 5481, 0 }, kind = "tile" },
      },
      text = "Check out the locked vault door, then enter it.",
      trackerValue = 46,
    },
    {
      id = "s3519",
      highlights = {
        { coords = { 1037, 5476, 0 }, kind = "tile" },
        { coords = { 1037, 5475, 0 }, kind = "tile" },
      },
      text = "Open the Bank Safety box, then search it for a fragment.",
      trackerValue = 47,
    },
    {
      id = "s3520",
      highlights = {
        { coords = { 1062, 5483, 0 }, kind = "tile" },
      },
      text = "Leave the bank area.",
      trackerValue = 48,
    },
    {
      id = "s3521",
      dialog = { "Can you help me fix the life altar?", "NO! No, thank you.", "Goodbye Steve!" },
      highlights = {
        { id = 50000, coords = { 1091, 5398, 0 }, kind = "npc", name = "Chaos Elemental (Gower Quest)" },
      },
      text = "Talk to Chaos Elemental, north of the Grand Exchange Maintenance. (Chat 2-2-3)",
      trackerValue = 49,
    },
    {
      id = "s3522",
      highlights = {
        { coords = { 1094, 5388, 0 }, kind = "tile" },
        { coords = { 1095, 5388, 0 }, kind = "tile" },
      },
      text = "Enter the Grand Exchange Maintenance portal.",
      trackerValue = 50,
    },
    {
      id = "s3523",
      highlights = {
        { coords = { 1074, 5458, 0 }, kind = "tile" },
      },
      text = "Repair the Grand Exchange pipes. (there are 3 different thickness pipes, each size must fit each other from the beginning to the end, the interface will close when it's correct)",
      trackerValue = 51,
    },
    {
      id = "s3524",
      dialog = { "Yes." },
      highlights = {
        { coords = { 1074, 5449, 0 }, kind = "tile" },
      },
      text = "Leave the Grand Exchange area (Chat 1)",
      trackerValue = 52,
    },
    {
      id = "s3525",
      dialog = { "Can you help me fix the life altar?" },
      highlights = {
        { id = 50000, coords = { 1073, 5416, 0 }, kind = "npc", name = "Thok (Gower Quest)" },
      },
      text = "Talk to Thok, just north-west of Clawdia. (Chat 2)",
      trackerValue = 53,
    },
    {
      id = "s3526",
      dialog = { "[Any option]", "I'll get right on with that then." },
      highlights = {
        { id = 50000, coords = { 1010, 5537, 0 }, kind = "npc", name = "Max (Gower Quest)" },
        { coords = { 1078, 5426, 0 }, kind = "tile" },
        { coords = { 1079, 5426, 0 }, kind = "tile" },
      },
      text = "Enter Beta Room Portal and talk to Max. (Chat ~-2)",
      trackerValue = 54,
    },
    { id = "s3527", text = "Max all 3 skills. Enter All Green Doors (3 Doors)", trackerValue = 55 },
    {
      id = "s3528",
      highlights = {
        { coords = { 1006, 5537, 0 }, kind = "tile" },
        { coords = { 1006, 5550, 0 }, kind = "tile" },
      },
      text = "First room: You get options to rock, trot, gallop, turn. Just click on the action displayed on top of the screen.",
      trackerValue = 56,
    },
    {
      id = "s3529",
      highlights = {
        { coords = { 991, 5533, 0 }, kind = "tile" },
        { coords = { 991, 5526, 0 }, kind = "tile" },
      },
      text = "Second room: Fire at other battleships (searching desert island and bubbles give more xp too).",
      trackerValue = 57,
    },
    {
      id = "s3530",
      highlights = {
        { coords = { 976, 5537, 0 }, kind = "tile" },
        { coords = { 976, 5553, 0 }, kind = "tile" },
      },
      text = "Third room: Stay inside the bank on the white floor tiles.",
      trackerValue = 58,
    },
    {
      id = "s3531",
      highlights = {
        { id = 50000, coords = { 978, 5544, 0 }, kind = "npc", name = "Max (Gower Quest)" },
      },
      text = "Talk to Max for the third fragment.",
      trackerValue = 59,
    },
    {
      id = "s3532",
      highlights = {
        { coords = { 1014, 5535, 0 }, kind = "tile" },
      },
      text = "Leave the area.",
      trackerValue = 60,
    },
    {
      id = "s3533",
      highlights = {
        { coords = { 1014, 5388, 0 }, kind = "tile" },
        { coords = { 1015, 5388, 0 }, kind = "tile" },
      },
      text = "Enter the Life Altar Portal south, opposite of the Beta Room Portal.",
      trackerValue = 61,
    },
    {
      id = "s3534",
      highlights = {
        { coords = { 1055, 5545, 0 }, kind = "tile" },
      },
      text = "Investigate Life altar.",
      trackerValue = 62,
    },
    {
      id = "s3535",
      dialog = { "Can we just get on with the boss fight?" },
      highlights = {
        {
          id = 50000,
          coords = { 1055, 5541, 0 },
          kind = "npc",
          name = "Black Knight Titan (Gower Quest)",
        },
      },
      text = "Speak with the Black Knight Titan. (Chat 4)",
      trackerValue = 63,
    },
    { id = "s3536", text = "Kill it 6 times. 3 Before cutscene, 3 after.", trackerValue = 64 },
    {
      id = "s3537",
      highlights = {
        { id = 50000, coords = { 1056, 5540, 0 }, kind = "npc", name = "Paul Gower (Gower Quest)" },
      },
      text = "Talk to any of the brothers.",
      trackerValue = 65,
    },
    { id = "s12996", text = "Quest complete!", trackerValue = 66 },
  },
  spec = "1.0",
}
