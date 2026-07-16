return {
  id = "nomadsrequiem",
  title = "Nomad's Requiem",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Construction", level = 60, text = "60 Construction" },
      { skill = "Hunter", level = 65, text = "65 Hunter" },
      { skill = "Magic", level = 75, text = "75 Magic" },
      { skill = "Mining", level = 66, text = "66 Mining" },
      { skill = "Prayer", level = 70, text = "70 Prayer" },
    },
    quests = {
      { title = "King's Ransom" },
    },
    other = {
      { text = "Complete the Knight Waves in Camelot" },
      { text = "Complete the Soul Wars tutorial" },
    },
  },
  itemsRequired = {
    { name = "A magic weapon to cast a fire spell" },
    {
      name = "Air runes and fire runes for the fire spell or runes to cast a fire-aligned ancient magicks spell. A staff alone will NOT work",
    },
  },
  recommended = {
    items = {
      { name = "76 Constitution highly recommended" },
      { name = "75 Combat or higher, unless you're particularly good at combat" },
      { name = "Combat equipment" },
      { name = "Food" },
      { id = 2394, name = "Potions" },
      { name = "Beast of Burden or healing Summoning familiar" },
      { name = "Standard prayer book active, or Restore Potions or Super Restores" },
    },
  },
  enemies = {
    { name = "Decaying avatar (level 98)" },
    { name = "Nomad (level 699)" },
  },
  rewards = {
    other = {
      "70 Soul Wars zeal points",
      "Soul Wars cape",
      "Soul Wars respawn point",
      "Talk to Zimberfizz to choose a Soul Wars cape",
      "Access to a bloodwood tree in the Soul Wars waiting area",
      "Nomad and decaying avatar in the Dominion Tower",
    },
  },
  steps = {
    {
      id = "s5617",
      highlights = {
        { coords = { 3082, 3474, 0 }, kind = "tile" },
      },
      text = "Teleport to Edgeville (lodestone: Edgeville) and run south-east into the Soul Wars portal.",
      trackerValue = 0,
    },
    {
      id = "s5618",
      dialog = { "Accept Quest" },
      highlights = {
        { id = 22205, coords = { 1886, 3179, 0 }, kind = "npc", name = "Zimberfizz" },
      },
      text = "Talk to Zimberfizz the imp in the lobby. (Chat OK)",
      trackerValue = 1,
    },
    {
      id = "s5619",
      highlights = {
        { coords = { 1894, 3179, 0 }, kind = "tile" },
        { coords = { 1894, 3178, 0 }, kind = "tile" },
        { coords = { 1895, 3178, 0 }, kind = "tile" },
        { coords = { 1895, 3179, 0 }, kind = "tile" },
        { coords = { 1895, 3180, 0 }, kind = "tile" },
        { coords = { 1896, 3180, 0 }, kind = "tile" },
        { coords = { 1896, 3179, 0 }, kind = "tile" },
      },
      text = "Investigate Nomad's tent and watch the cutscene.",
      trackerValue = 2,
    },
    {
      id = "s5620",
      dialog = { "Zimberfizz sent me here to see where you went." },
      highlights = {
        { id = 23843, coords = { 3312, 5875, 0 }, kind = "npc", name = "Nomad" },
      },
      text = "Talk to Nomad. (Chat 2)",
      trackerValue = 3,
    },
    {
      id = "s5621",
      highlights = {
        { coords = { 3317, 5875, 0 }, kind = "tile" },
      },
      text = "Climb the ladder.",
      trackerValue = 4,
    },
    {
      id = "s5622",
      dialog = { "Talk about Nomad's Requiem." },
      highlights = {
        { id = 22205, coords = { 1886, 3179, 0 }, kind = "npc", name = "Zimberfizz" },
      },
      text = "Talk to Zimberfizz. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s5623",
      highlights = {
        { coords = { 1894, 3178, 0 }, kind = "tile" },
        { coords = { 1894, 3179, 0 }, kind = "tile" },
        { coords = { 1895, 3179, 0 }, kind = "tile" },
        { coords = { 1895, 3178, 0 }, kind = "tile" },
        { coords = { 1896, 3179, 0 }, kind = "tile" },
        { coords = { 1896, 3180, 0 }, kind = "tile" },
        { coords = { 1895, 3180, 0 }, kind = "tile" },
      },
      text = "Investigate the tent.",
      trackerValue = 6,
    },
    {
      id = "s5624",
      highlights = {
        { coords = { 3285, 5865, 0 }, kind = "tile" },
      },
      text = "Enter the south-western doorway.",
      trackerValue = 7,
    },
    {
      id = "s5625",
      highlights = {
        { coords = { 3286, 5833, 0 }, kind = "tile" },
      },
      text = "Climb up the south-eastern ladder.",
      trackerValue = 8,
    },
    {
      id = "s5626",
      highlights = {
        { coords = { 3218, 5850, 0 }, kind = "tile" },
      },
      text = "Pull the north lever.",
      trackerValue = 9,
    },
    {
      id = "s5627",
      highlights = {
        { coords = { 3222, 5856, 0 }, kind = "tile" },
      },
      text = "Climb up the north-eastern ladder.",
      trackerValue = 10,
    },
    {
      id = "s5628",
      highlights = {
        { coords = { 3246, 5853, 0 }, kind = "tile" },
        { coords = { 3246, 5834, 0 }, kind = "tile" },
      },
      text = "Move both pillars over the drains.",
      trackerValue = 11,
    },
    {
      id = "s5629",
      highlights = {
        { coords = { 3254, 5856, 0 }, kind = "tile" },
      },
      info = {
        "If it is not, operate the levers until it is.",
        "The symbol at the top of a pillar represents the direction of water flow through the pillar.",
      },
      text = "Climb down the ladder and make sure that water is flowing through the southern channel.",
      trackerValue = 12,
    },
    {
      id = "s5630",
      highlights = {
        { coords = { 3222, 5833, 0 }, kind = "tile" },
      },
      text = "Climb down the south-eastern ladder and complete the puzzle.",
      trackerValue = 13,
    },
    {
      id = "s5631",
      highlights = {
        { coords = { 3274, 5844, 0 }, kind = "tile" },
      },
      text = "*Central, west statue*",
      trackerValue = 14,
    },
    {
      id = "s5632",
      highlights = {
        { coords = { 3274, 5848, 0 }, kind = "tile" },
      },
      text = "Northern, west statue",
      trackerValue = 15,
    },
    {
      id = "s5633",
      highlights = {
        { coords = { 3278, 5848, 0 }, kind = "tile" },
      },
      text = "*Northern, centre statue*",
      trackerValue = 16,
    },
    {
      id = "s5634",
      highlights = {
        { coords = { 3282, 5848, 0 }, kind = "tile" },
      },
      text = "Northern, east statue",
      trackerValue = 17,
    },
    {
      id = "s5635",
      highlights = {
        { coords = { 3282, 5844, 0 }, kind = "tile" },
      },
      text = "*Central, east statue*",
      trackerValue = 18,
    },
    {
      id = "s5636",
      highlights = {
        { coords = { 3282, 5840, 0 }, kind = "tile" },
      },
      text = "Southern, east statue",
      trackerValue = 19,
    },
    {
      id = "s5637",
      highlights = {
        { coords = { 3278, 5840, 0 }, kind = "tile" },
      },
      text = "*Southern, centre statue*",
      trackerValue = 20,
    },
    {
      id = "s5638",
      highlights = {
        { coords = { 3278, 5844, 0 }, kind = "tile" },
      },
      text = "Central, centre statue",
      trackerValue = 21,
    },
    {
      id = "s5639",
      highlights = {
        { coords = { 3278, 5848, 0 }, kind = "tile" },
      },
      text = "*Northern, centre statue*",
      trackerValue = 22,
    },
    {
      id = "s5640",
      highlights = {
        { coords = { 3282, 5848, 0 }, kind = "tile" },
      },
      text = "Northern, east statue",
      trackerValue = 23,
    },
    {
      id = "s5641",
      highlights = {
        { coords = { 3282, 5844, 0 }, kind = "tile" },
      },
      text = "*Central, east statue*",
      trackerValue = 24,
    },
    {
      id = "s5642",
      highlights = {
        { coords = { 3282, 5840, 0 }, kind = "tile" },
      },
      text = "Southern, east statue",
      trackerValue = 25,
    },
    {
      id = "s5643",
      highlights = {
        { coords = { 3278, 5840, 0 }, kind = "tile" },
      },
      text = "*Southern, centre statue*",
      trackerValue = 26,
    },
    {
      id = "s5644",
      highlights = {
        { coords = { 3274, 5840, 0 }, kind = "tile" },
      },
      text = "Southern, west statue",
      trackerValue = 27,
    },
    {
      id = "s5645",
      highlights = {
        { coords = { 3274, 5844, 0 }, kind = "tile" },
      },
      text = "*Central, west statue*",
      trackerValue = 28,
    },
    {
      id = "s5646",
      highlights = {
        { coords = { 3274, 5848, 0 }, kind = "tile" },
      },
      text = "Northern, west statue",
      trackerValue = 29,
    },
    {
      id = "s5647",
      highlights = {
        { coords = { 3278, 5848, 0 }, kind = "tile" },
      },
      text = "*Northern, centre statue*",
      trackerValue = 30,
    },
    {
      id = "s5648",
      highlights = {
        { coords = { 3282, 5848, 0 }, kind = "tile" },
      },
      text = "Northern, east statue",
      trackerValue = 31,
    },
    {
      id = "s5649",
      highlights = {
        { coords = { 3282, 5844, 0 }, kind = "tile" },
      },
      text = "*Central, east statue*",
      trackerValue = 32,
    },
    {
      id = "s5650",
      highlights = {
        { coords = { 3282, 5840, 0 }, kind = "tile" },
      },
      text = "Southern, east statue",
      trackerValue = 33,
    },
    {
      id = "s5651",
      highlights = {
        { coords = { 3286, 5833, 0 }, kind = "tile" },
      },
      text = "Climb up the ladder.",
      trackerValue = 34,
    },
    {
      id = "s5652",
      highlights = {
        { coords = { 3224, 5844, 0 }, kind = "tile" },
      },
      text = "Mine the rubble at the tunnel at the end of the eastern channel",
      trackerValue = 35,
    },
    {
      id = "s5653",
      highlights = {
        { coords = { 3218, 5838, 0 }, kind = "tile" },
      },
      text = "Pull the southern lever until water flows to the new tunnel.",
      trackerValue = 36,
    },
    {
      id = "s22914",
      highlights = {
        { coords = { 3222, 5833, 0 }, kind = "tile" },
      },
      text = "Climb down the ladder to the bottom floor.",
      trackerValue = 37,
    },
    {
      id = "s22915",
      highlights = {
        { coords = { 3278, 5860, 0 }, kind = "tile" },
      },
      text = "Enter the northern doorway,",
      trackerValue = 38,
    },
    {
      id = "s22916",
      highlights = {
        { coords = { 3303, 5865, 0 }, kind = "tile" },
      },
      text = "Enter the south-eastern doorway.",
      trackerValue = 39,
    },
    {
      id = "s22917",
      highlights = {
        { coords = { 3319, 5859, 0 }, kind = "tile" },
        { coords = { 3320, 5859, 0 }, kind = "tile" },
        { coords = { 3321, 5859, 0 }, kind = "tile" },
        { coords = { 3321, 5858, 0 }, kind = "tile" },
        { coords = { 3321, 5857, 0 }, kind = "tile" },
        { coords = { 3319, 5829, 0 }, kind = "tile" },
        { coords = { 3320, 5829, 0 }, kind = "tile" },
        { coords = { 3321, 5829, 0 }, kind = "tile" },
        { coords = { 3321, 5830, 0 }, kind = "tile" },
        { coords = { 3321, 5831, 0 }, kind = "tile" },
      },
      info = {
        "There should be a waterfall in this room. If water is only dripping, the levers were not operated properly.",
        "Take 6 if following the solution in the picture",
      },
      text = "Take some elemental fuel out of the fuel hopper located at the north-eastern or south-eastern corner of the room.",
      trackerValue = 40,
    },
    {
      id = "s22918",
      text = "Lure an elemental creature out of the strange device and into the waterfall by placing the fuel on the floor.",
      trackerValue = 41,
    },
    { id = "s22919", text = "Do the above step a total of three times.", trackerValue = 42 },
    {
      id = "s22920",
      highlights = {
        { coords = { 3311, 5860, 0 }, kind = "tile" },
      },
      text = "Exit the room through the northern doorway.",
      trackerValue = 43,
    },
    {
      id = "s22921",
      highlights = {
        { coords = { 3293, 5886, 0 }, kind = "tile" },
        { coords = { 3294, 5886, 0 }, kind = "tile" },
        { coords = { 3295, 5886, 0 }, kind = "tile" },
      },
      text = "Enter the arcane doorway.",
      trackerValue = 44,
    },
    {
      id = "s22922",
      highlights = {
        { coords = { 3264, 5919, 0 }, kind = "tile" },
      },
      text = "Enter the western doorway.",
      trackerValue = 45,
    },
    {
      id = "s22923",
      highlights = {
        { coords = { 3236, 5926, 0 }, kind = "tile" },
        { coords = { 3236, 5927, 0 }, kind = "tile" },
        { coords = { 3236, 5928, 0 }, kind = "tile" },
        { coords = { 3236, 5929, 0 }, kind = "tile" },
        { coords = { 3235, 5926, 0 }, kind = "tile" },
        { coords = { 3233, 5926, 0 }, kind = "tile" },
        { coords = { 3234, 5926, 0 }, kind = "tile" },
        { coords = { 3232, 5926, 0 }, kind = "tile" },
        { coords = { 3231, 5926, 0 }, kind = "tile" },
        { coords = { 3229, 5926, 0 }, kind = "tile" },
        { coords = { 3230, 5926, 0 }, kind = "tile" },
        { coords = { 3228, 5926, 0 }, kind = "tile" },
        { coords = { 3227, 5926, 0 }, kind = "tile" },
        { coords = { 3226, 5926, 0 }, kind = "tile" },
        { coords = { 3226, 5927, 0 }, kind = "tile" },
        { coords = { 3226, 5928, 0 }, kind = "tile" },
        { coords = { 3226, 5929, 0 }, kind = "tile" },
      },
      text = "Attempt to destroy a root surrounding the strange device.",
      trackerValue = 46,
    },
    {
      id = "s22924",
      highlights = {
        { coords = { 3253, 5939, 0 }, kind = "tile" },
        { coords = { 3207, 5942, 0 }, kind = "tile" },
        { coords = { 3252, 5898, 0 }, kind = "tile" },
        { coords = { 3208, 5897, 0 }, kind = "tile" },
      },
      text = "Follow the vines on the floor and destroy four lone roots to which the vines lead.",
      trackerValue = 47,
    },
    {
      id = "s22925",
      highlights = {
        { id = 17290, coords = { 3229, 5918, 0 }, kind = "npc", name = "Decaying avatar" },
      },
      info = {
        "Roots will heal the avatar to 100% should he eat them.",
        "Using bind or freeze spells is not advised as it will not prevent the avatar from walking to the roots.",
      },
      text = "Kill the Decaying avatar. Destroy the roots when they appear at the corners of the room.",
      trackerValue = 48,
    },
    {
      id = "s22926",
      highlights = {
        { coords = { 3261, 5919, 0 }, kind = "tile" },
      },
      text = "Exit the room through the eastern doorway.",
      trackerValue = 49,
    },
    {
      id = "s22927",
      highlights = {
        { id = 15777, coords = { 3321, 5921, 0 }, kind = "npc", name = "Knight" },
      },
      info = {
        "Before entering the next room, consider turning on Piety to avoid constant damage and stat reduction or bringing a super restore potion to keep your magic level high enough to cast a fire spell.",
        "The Corruption beasts inside restore prayer upon death.",
      },
      text = "Talk to the knight near the eastern doorway.",
      trackerValue = 50,
    },
    {
      id = "s22928",
      highlights = {
        { coords = { 3325, 5919, 0 }, kind = "tile" },
      },
      text = "Enter the eastern doorway.",
      trackerValue = 51,
    },
    {
      id = "s22929",
      highlights = {
        { coords = { 3336, 5947, 0 }, kind = "tile" },
        { coords = { 3338, 5931, 0 }, kind = "tile" },
        { coords = { 3356, 5928, 0 }, kind = "tile" },
        { coords = { 3341, 5906, 0 }, kind = "tile" },
        { coords = { 3335, 5893, 0 }, kind = "tile" },
      },
      text = "Pick up five stone slabs (Take-slab from the rubble piles all around the room).",
      trackerValue = 52,
    },
    {
      id = "s22930",
      highlights = {
        { coords = { 3358, 5926, 0 }, kind = "tile" },
        { coords = { 3359, 5926, 0 }, kind = "tile" },
        { coords = { 3360, 5926, 0 }, kind = "tile" },
        { coords = { 3361, 5926, 0 }, kind = "tile" },
        { coords = { 3362, 5926, 0 }, kind = "tile" },
        { coords = { 3363, 5926, 0 }, kind = "tile" },
        { coords = { 3364, 5926, 0 }, kind = "tile" },
      },
      text = "Place the stone slabs to complete and cross the bridge across the central body of water.",
      trackerValue = 53,
    },
    {
      id = "s22931",
      highlights = {
        { coords = { 3385, 5920, 0 }, kind = "tile" },
        { coords = { 3385, 5921, 0 }, kind = "tile" },
        { coords = { 3385, 5922, 0 }, kind = "tile" },
      },
      info = { "75 Magic required to ignite the barrels" },
      text = "Ignite the barrels with a magic weapon equipped and a fire spell active.",
      trackerValue = 54,
    },
    {
      id = "s22932",
      highlights = {
        { coords = { 3358, 5926, 0 }, kind = "tile" },
        { coords = { 3359, 5926, 0 }, kind = "tile" },
        { coords = { 3360, 5926, 0 }, kind = "tile" },
        { coords = { 3361, 5926, 0 }, kind = "tile" },
        { coords = { 3362, 5926, 0 }, kind = "tile" },
        { coords = { 3363, 5926, 0 }, kind = "tile" },
        { coords = { 3364, 5926, 0 }, kind = "tile" },
        { coords = { 3328, 5919, 0 }, kind = "tile" },
      },
      text = "Cross the bridge and exit the room through the western doorway.",
      trackerValue = 55,
    },
    {
      id = "s22933",
      info = { "You can teleport out, and bank to prepare for the fight." },
      text = "Make any necessary preparations to fight Nomad.",
      trackerValue = 56,
    },
    {
      id = "s22934",
      dialog = { "Yes.", "Any option" },
      highlights = {
        { coords = { 3293, 5904, 0 }, kind = "tile" },
        { coords = { 3294, 5904, 0 }, kind = "tile" },
        { coords = { 3295, 5904, 0 }, kind = "tile" },
      },
      text = "Enter the arcane doorway on the inner southern wall. (Chat 1-~)",
      trackerValue = 57,
    },
    {
      id = "s22935",
      highlights = {
        { id = 23843, coords = { 3357, 5855, 0 }, kind = "npc", name = "Nomad" },
      },
      text = "Kill Nomad.",
      trackerValue = 58,
    },
    {
      id = "s22936",
      dialog = { "Talk about Nomad's Requiem.", "Any option" },
      highlights = {
        { id = 22205, coords = { 1886, 3179, 0 }, kind = "npc", name = "Zimberfizz" },
      },
      text = "Talk to Zimberfizz. (Chat 1-~)",
      trackerValue = 59,
    },
    { id = "s22937", text = "Quest complete!", trackerValue = 60 },
  },
  spec = "1.0",
}
