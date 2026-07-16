return {
  id = "stellarborn",
  title = "Stellar Born",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Mining", level = 70, text = "70 Mining" },
      { skill = "Divination", level = 70, text = "70 Divination" },
    },
    quests = {
      { title = "Observatory Quest" },
    },
    other = {
      { text = "Complete the Wing Out mystery" },
    },
  },
  itemsRequired = {
    { id = 564, name = "152 cosmic runes" },
    { id = 9075, name = "52 astral runes" },
    {
      oneOf = { { id = 2054, name = "Wizard Blizzard" }, { id = 2040, name = "Premade Wizard Blizzard" } },
      name = "Wizard Blizzard or Premade Wizard Blizzard",
    },
  },
  recommended = {
    items = {
      { id = 22332, name = "Wicked hood or other means of teleporting to the Wizards' Tower" },
      { name = "Stardust will teleport you directly to Wizard Rosalina" },
      { id = 39486, name = "Memory strand or other means of teleporting to Piscatoris" },
      { id = 42610, name = "'Chipped' Watchtower teleport or other means of teleporting to the Observatory" },
      { name = "Leela's favour will teleport you near Desert goebie camp" },
    },
  },
  rewards = {
    other = {
      "Mining XP lamp (30,000 Mining experience)",
      "Divination XP lamp (30,000 Divination experience)",
      "Magical meteorite chunk",
      "Access to Zolarea",
      "Access to meteorites for meteorite chunks",
      "Access to a new single flower patch",
      "5% increased XP when mining shooting stars",
      "500 stardust",
    },
  },
  steps = {
    {
      id = "s7951",
      dialog = { "Accept Quest" },
      highlights = {
        { coords = { 2287, 3690, 0 }, kind = "tile" },
        { coords = { 2287, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3690, 0 }, kind = "tile" },
      },
      info = {
        "Dismiss any followers.",
        "Eagle's Peak lodestone (lodestone: Eagles' Peak) and run north",
        "Memory strands teleport and run north",
        "Fairy ring AKQ and run north",
      },
      text = "Talk to the crashed star west of the Piscatoris Fishing Colony. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s7952",
      highlights = {
        { coords = { 2287, 3690, 0 }, kind = "tile" },
        { coords = { 2287, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3690, 0 }, kind = "tile" },
      },
      text = "Mine the crashed star and finish the dialogue.",
      trackerValue = 1,
    },
    {
      id = "s7953",
      dialog = { "Talk about 'Stellar Born'.", "Any option", "Any option" },
      highlights = {
        { id = 32316, coords = { 3103, 3143, 2 }, kind = "npc", name = "Wizard Rosalina" },
      },
      info = { "Stardust takes you directly there", "Wicked hood teleport works well too" },
      text = "Go to the south side of the 3rd floor^([US]) of the Wizard's Tower and talk to Wizard Rosalina. (Chat 1-~-~)",
      trackerValue = 2,
    },
    {
      id = "s7954",
      highlights = {
        { coords = { 2287, 3690, 0 }, kind = "tile" },
        { coords = { 2287, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3690, 0 }, kind = "tile" },
      },
      text = "Return to the crashed star west of the Piscatoris Fishing Colony.",
      trackerValue = 3,
    },
    {
      id = "s7955",
      highlights = {
        { id = 32316, coords = { 2280, 3693, 0 }, kind = "npc", name = "Wizard Rosalina" },
      },
      info = { "AKQ" },
      text = "Talk to Wizard Rosalina back at the crashed star west of the Piscatoris Fishing Colony. Finish the cutscene.",
      trackerValue = 4,
    },
    {
      id = "s7956",
      dialog = { "Talk about 'Stellar Born'." },
      highlights = {
        { id = 32319, coords = { 3100, 2859, 0 }, kind = "npc", name = "Wizard Chambers" },
      },
      info = {
        "Players can use Leela's favour to get to the Merchant District and exit through the north Menaphos (lodestone: Menaphos) gate.",
      },
      text = "Talk to Wizard Chambers at the desert goebie camp, north-west of Menaphos (lodestone: Menaphos). (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s7957",
      highlights = {
        { id = 32316, coords = { 2280, 3693, 0 }, kind = "npc", name = "Wizard Rosalina" },
        { id = 32319, coords = { 2281, 3687, 0 }, kind = "npc", name = "Wizard Chambers" },
      },
      text = "Return to the Piscatoris crash site and talk to Wizard Chambers or Wizard Rosalina twice.",
      trackerValue = 6,
    },
    {
      id = "s7958",
      text = "Shoo away fireflies to keep them away from the crashed star until the portal progress at the top of your screen reaches 50.",
      trackerValue = 7,
    },
    {
      id = "s7959",
      highlights = {
        { coords = { 2287, 3690, 0 }, kind = "tile" },
        { coords = { 2287, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3690, 0 }, kind = "tile" },
      },
      text = "Teleport to Zolarea with the portal.",
      trackerValue = 8,
    },
    {
      id = "s7960",
      highlights = {
        { coords = { 4880, 5558, 0 }, kind = "tile" },
      },
      text = "Unequip any weapons and jump the rocky edge to the east.",
      trackerValue = 9,
    },
    {
      id = "s7961",
      highlights = {
        { coords = { 4899, 5537, 0 }, kind = "tile" },
      },
      info = { "You can Surge and Dive during flight." },
      text = "Fly to the large main island to the south-east and jump to the rocky edge to land.",
      trackerValue = 10,
    },
    {
      id = "s7962",
      dialog = { "Any option" },
      highlights = {
        { id = 32316, coords = { 4896, 5493, 0 }, kind = "npc", name = "Wizard Rosalina" },
        { coords = { 4889, 5492, 0 }, kind = "tile" },
        { coords = { 4889, 5493, 0 }, kind = "tile" },
        { coords = { 4889, 5494, 0 }, kind = "tile" },
        { coords = { 4890, 5494, 0 }, kind = "tile" },
        { coords = { 4890, 5493, 0 }, kind = "tile" },
        { coords = { 4890, 5492, 0 }, kind = "tile" },
        { coords = { 4891, 5493, 0 }, kind = "tile" },
        { coords = { 4891, 5494, 0 }, kind = "tile" },
        { coords = { 4891, 5492, 0 }, kind = "tile" },
      },
      text = "Head to the giant crystal towards the centre and talk to Wizard Rosalina. (Chat ~)",
      trackerValue = 11,
    },
    {
      id = "s7963",
      highlights = {
        { coords = { 4899, 5537, 0 }, kind = "tile" },
      },
      text = "Jump the rocky edge on the northernmost side of the main island.",
      trackerValue = 12,
    },
    {
      id = "s7964",
      highlights = {
        { coords = { 4954, 5553, 0 }, kind = "tile" },
        { coords = { 4954, 5552, 0 }, kind = "tile" },
        { coords = { 4955, 5552, 0 }, kind = "tile" },
        { coords = { 4955, 5553, 0 }, kind = "tile" },
      },
      text = "Head to the north-easternmost island and inspect the mysterious decay.",
      trackerValue = 13,
    },
    {
      id = "s7965",
      highlights = {
        { coords = { 4900, 5511, 0 }, kind = "tile" },
        { coords = { 4900, 5512, 0 }, kind = "tile" },
        { coords = { 4901, 5512, 0 }, kind = "tile" },
        { coords = { 4901, 5511, 0 }, kind = "tile" },
        { coords = { 4899, 5511, 0 }, kind = "tile" },
        { coords = { 4899, 5512, 0 }, kind = "tile" },
        { coords = { 4899, 5513, 0 }, kind = "tile" },
        { coords = { 4900, 5513, 0 }, kind = "tile" },
        { coords = { 4901, 5513, 0 }, kind = "tile" },
      },
      text = "Return to the main island and then inspect the mysterious decay south of the rocky edge and west of the flower patch.",
      trackerValue = 14,
    },
    {
      id = "s7966",
      highlights = {
        { coords = { 4874, 5498, 0 }, kind = "tile" },
        { coords = { 4874, 5497, 0 }, kind = "tile" },
        { coords = { 4875, 5497, 0 }, kind = "tile" },
        { coords = { 4876, 5497, 0 }, kind = "tile" },
      },
      text = "Attempt to enter the cave entrance to the west of the giant crystal. (1/12)",
      trackerValue = 15,
    },
    {
      id = "s7967",
      highlights = {
        { coords = { 4906, 5466, 0 }, kind = "tile" },
        { coords = { 4906, 5467, 0 }, kind = "tile" },
        { coords = { 4907, 5467, 0 }, kind = "tile" },
        { coords = { 4907, 5466, 0 }, kind = "tile" },
        { coords = { 4905, 5466, 0 }, kind = "tile" },
        { coords = { 4905, 5467, 0 }, kind = "tile" },
        { coords = { 4905, 5468, 0 }, kind = "tile" },
        { coords = { 4906, 5468, 0 }, kind = "tile" },
        { coords = { 4907, 5468, 0 }, kind = "tile" },
      },
      text = "Head to the south side of the main island and inspect the mysterious decay. (2/12)",
      trackerValue = 16,
    },
    {
      id = "s7968",
      highlights = {
        { id = 32331, coords = { 4901, 5467, 0 }, kind = "npc", name = "Rox" },
      },
      text = "Talk to Rox nearby. (3/12)",
      trackerValue = 17,
    },
    {
      id = "s7969",
      highlights = {
        { id = 32332, coords = { 4888, 5469, 0 }, kind = "npc", name = "Nuub" },
        { coords = { 4889, 5468, 0 }, kind = "tile" },
        { coords = { 4889, 5469, 0 }, kind = "tile" },
        { coords = { 4889, 5470, 0 }, kind = "tile" },
        { coords = { 4890, 5470, 0 }, kind = "tile" },
        { coords = { 4890, 5469, 0 }, kind = "tile" },
        { coords = { 4890, 5468, 0 }, kind = "tile" },
        { coords = { 4891, 5468, 0 }, kind = "tile" },
        { coords = { 4891, 5469, 0 }, kind = "tile" },
        { coords = { 4891, 5470, 0 }, kind = "tile" },
      },
      text = "Head into the southernmost house and lift the woven rug, then talk to Nuub. (4/12)",
      trackerValue = 18,
    },
    {
      id = "s7970",
      highlights = {
        { id = 32324, coords = { 4895, 5492, 0 }, kind = "npc", name = "Blip" },
      },
      text = "Talk to Blip near Wizard Rosalina. (5/12)",
      trackerValue = 19,
    },
    {
      id = "s7971",
      dialog = {
        "I found some information...",
        "Parts of the planet are dying.",
        "There is a cave in the center of the planet.",
        "The cave is where the elder star sprites go to die.",
        "The cave is where their power source can be found.",
      },
      highlights = {
        { id = 32316, coords = { 4896, 5493, 0 }, kind = "npc", name = "Wizard Rosalina" },
      },
      info = { 'If the necessary chat options display "*???*", you missed a clue.' },
      text = "Talk to Wizard Rosalina for a wrinkly scroll. (Chat 1-2-1-3-1)",
      trackerValue = 20,
    },
    {
      id = "s7972",
      dialog = { "Talk about 'Stellar Born'." },
      highlights = {
        { id = 32322, coords = { 2436, 3162, 1 }, kind = "npc", name = "Observatory professor" },
      },
      info = {
        "'Chipped' Watchtower teleport",
        "Ring of duelling to Castle Wars and run north",
        "Yanille lodestone (lodestone: Yanille) and run north-west",
        "Climb the rope outside the north side of the observatory, then go up the stairs.",
      },
      text = "Talk to the Observatory professor on the 2nd floor^([US]) of the Observatory. (Chat 1)",
      trackerValue = 21,
    },
    {
      id = "s7973",
      highlights = {
        { coords = { 2287, 3690, 0 }, kind = "tile" },
        { coords = { 2287, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3689, 0 }, kind = "tile" },
        { coords = { 2288, 3690, 0 }, kind = "tile" },
      },
      text = "After the cutscene, return to Zolarea via the portal at the crash site west of the Piscatoris Fishing Colony.",
      trackerValue = 22,
    },
    {
      id = "s7974",
      highlights = {
        { id = 32316, coords = { 4896, 5493, 0 }, kind = "npc", name = "Wizard Rosalina" },
      },
      text = "Talk to Wizard Rosalina in the centre of the main island.",
      trackerValue = 23,
    },
    {
      id = "s7975",
      highlights = {
        { coords = { 4874, 5497, 0 }, kind = "tile" },
        { coords = { 4875, 5497, 0 }, kind = "tile" },
      },
      text = "Enter the cave entrance to the west.",
      trackerValue = 24,
    },
    {
      id = "s7976",
      highlights = {
        { id = 32316, coords = { 5023, 5466, 0 }, kind = "npc", name = "Wizard Rosalina" },
      },
      text = "Talk to Wizard Rosalina.",
      trackerValue = 25,
    },
    {
      id = "s7977",
      highlights = {
        { id = 32341, coords = { 4893, 5512, 0 }, kind = "npc", name = "Dark star wisp" },
      },
      info = { "Wisps are visible on the minimap as a yellow dot" },
      text = "Exit the cave and gather the dark star wisp a bit north of the cave, west of the mysterious decay. (1/5)",
      trackerValue = 26,
    },
    {
      id = "s7978",
      highlights = {
        { id = 32341, coords = { 4872, 5558, 0 }, kind = "npc", name = "Dark star wisp" },
      },
      text = "Jump the rocky edge to the north and gather the wisp on the small north-western island. (2/5)",
      trackerValue = 27,
    },
    {
      id = "s7979",
      highlights = {
        { id = 32341, coords = { 4921, 5490, 0 }, kind = "npc", name = "Dark star wisp" },
      },
      info = { "Mining symbol on your minimap" },
      text = "Return to the east side of the main island and gather the wisp near the meteorites. (3/5)",
      trackerValue = 28,
    },
    {
      id = "s7980",
      highlights = {
        { id = 32341, coords = { 4891, 5458, 0 }, kind = "npc", name = "Dark star wisp" },
      },
      text = "Go to the south side of the main island and gather the wisp near the rocky edge. (4/5)",
      trackerValue = 29,
    },
    {
      id = "s7981",
      highlights = {
        { id = 32341, coords = { 4969, 5416, 0 }, kind = "npc", name = "Dark star wisp" },
      },
      text = "Jump the rocky edge to the south and gather the wisp on the south-easternmost island. (5/5)",
      trackerValue = 30,
    },
    {
      id = "s7982",
      dialog = { "Could we sacrifice a star sprite?", "Could we sacrifice Blip?", "Could I sacrifice myself?", "Could we sacrifice you?" },
      highlights = {
        { id = 32316, coords = { 5023, 5466, 0 }, kind = "npc", name = "Wizard Rosalina" },
      },
      text = "Return to the cave and talk to Wizard Rosalina. (Chat 1-2-3-4)",
      trackerValue = 31,
    },
    { id = "s7983", text = "Select the star sprites in the following order:", trackerValue = 32 },
    { id = "s7984", text = "1st Wave: Glorp, *Bop*, Rox", trackerValue = 33 },
    { id = "s7985", text = "2nd Wave: Zag, *Fuz*, Nuub, *Zorb*", trackerValue = 34 },
    { id = "s7986", text = "3rd Wave: Zig, *Eetee*, Bop, *Eetee*, Glorp", trackerValue = 35 },
    {
      id = "s22286",
      dialog = { "Yes please!" },
      highlights = {
        { id = 32316, coords = { 4896, 5493, 0 }, kind = "npc", name = "Wizard Rosalina" },
      },
      text = "Exit the cave and talk to Wizard Rosalina in the centre. (Chat 1)",
      trackerValue = 36,
    },
    {
      id = "s22287",
      highlights = {
        { id = 32316, coords = { 2280, 3693, 0 }, kind = "npc", name = "Wizard Rosalina" },
      },
      text = "Talk to Wizard Rosalina back at the crash site.",
      trackerValue = 37,
    },
    { id = "s22288", text = "Quest complete!", trackerValue = 38 },
  },
  spec = "1.0",
}
