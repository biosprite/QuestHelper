return {
  id = "housingofparliament",
  title = "Housing of Parliament",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Necromancy", level = 54, text = "54 Necromancy" },
    },
  },
  itemsRequired = {
    { id = 1929, name = "2 buckets of water" },
    { id = 2162, name = "King Worm" },
    { id = 12127, name = "beetle bits" },
    { name = "2 nail meat of any type" },
    { name = "raw or cooked ghostly sole" },
  },
  enemies = {
    { name = "Snail (lvl 14)" },
  },
  rewards = { other = { "20,000 Necromancy XP lamp", "Uncut moonstone" } },
  steps = {
    {
      id = "s6252",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 30801, coords = { 1157, 1847, 0 }, kind = "npc", name = "Deryn" },
      },
      text = "Talk to Deryn in the owlery, in the north-east corner of the City of Um (lodestone: City of Um). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s6253",
      dialog = { "Cleaning cloth." },
      highlights = {
        { coords = { 1151, 1846, 0 }, kind = "tile" },
        { coords = { 1151, 1847, 0 }, kind = "tile" },
      },
      text = "Take from the cleaning supplies (in the western corner of the owlery) a cleaning cloth. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s6254",
      dialog = { "Brush." },
      highlights = {
        { coords = { 1151, 1846, 0 }, kind = "tile" },
        { coords = { 1151, 1847, 0 }, kind = "tile" },
      },
      text = "Take from the cleaning supplies (in the western corner of the owlery) a scrubby brush. (Chat 2)",
      trackerValue = 2,
    },
    {
      id = "s6255",
      highlights = {
        { coords = { 1158, 1841, 0 }, kind = "tile" },
        { coords = { 1163, 1847, 0 }, kind = "tile" },
      },
      text = "Clean up the owl droppings (either inside or outside on the ground).",
      trackerValue = 3,
    },
    {
      id = "s6256",
      highlights = {
        { coords = { 1151, 1845, 0 }, kind = "tile" },
      },
      text = "Slash the cobweb (near the cleaning supplies).",
      trackerValue = 4,
    },
    {
      id = "s6257",
      highlights = {
        { coords = { 1155, 1839, 0 }, kind = "tile" },
      },
      text = "Brush away the dirt pile (near the southern corner on the ground).",
      trackerValue = 5,
    },
    {
      id = "s6258",
      highlights = {
        { id = 30801, coords = { 1157, 1847, 0 }, kind = "npc", name = "Deryn" },
      },
      text = "Talk to Deryn.",
      trackerValue = 6,
    },
    {
      id = "s6259",
      highlights = {
        { coords = { 1159, 1847, 0 }, kind = "tile" },
      },
      text = "Take 6 nails from the tool box under the ladder.",
      trackerValue = 7,
    },
    {
      id = "s6260",
      highlights = {
        { coords = { 1155, 1843, 0 }, kind = "tile" },
        { coords = { 1156, 1844, 0 }, kind = "tile" },
        { coords = { 1156, 1843, 0 }, kind = "tile" },
        { coords = { 1157, 1844, 0 }, kind = "tile" },
        { coords = { 1157, 1845, 0 }, kind = "tile" },
        { coords = { 1158, 1844, 0 }, kind = "tile" },
        { coords = { 1157, 1843, 0 }, kind = "tile" },
        { coords = { 1158, 1845, 0 }, kind = "tile" },
      },
      text = "Build the pile of planks on the inside of the building.",
      trackerValue = 8,
    },
    {
      id = "s6261",
      highlights = {
        { coords = { 1157, 1842, 0 }, kind = "tile" },
        { coords = { 1158, 1842, 0 }, kind = "tile" },
        { coords = { 1157, 1843, 0 }, kind = "tile" },
        { coords = { 1158, 1843, 0 }, kind = "tile" },
        { coords = { 1159, 1843, 0 }, kind = "tile" },
        { coords = { 1159, 1842, 0 }, kind = "tile" },
        { coords = { 1159, 1844, 0 }, kind = "tile" },
        { coords = { 1158, 1844, 0 }, kind = "tile" },
      },
      text = "Build the pile of planks on the south-east side outside of the building.",
      trackerValue = 9,
    },
    {
      id = "s6262",
      highlights = {
        { id = 30801, coords = { 1157, 1847, 0 }, kind = "npc", name = "Deryn" },
      },
      text = "Talk to Deryn.",
      trackerValue = 10,
    },
    {
      id = "s6263",
      highlights = {
        { coords = { 1157, 1842, 0 }, kind = "tile" },
        { coords = { 1158, 1843, 0 }, kind = "tile" },
        { coords = { 1159, 1844, 0 }, kind = "tile" },
      },
      text = "Fill the trough outside.",
      trackerValue = 11,
    },
    {
      id = "s6264",
      highlights = {
        { id = 30801, coords = { 1157, 1847, 0 }, kind = "npc", name = "Deryn" },
      },
      text = "Talk to Deryn.",
      trackerValue = 12,
    },
    {
      id = "s6265",
      highlights = {
        { id = 50000, coords = { 2931, 3432, 0 }, kind = "npc", name = "Pet shop owner (Taverley)" },
        { id = 50001, coords = { 2577, 3078, 0 }, kind = "npc", name = "Pet shop owner (Yanille)" },
      },
      text = "Talk to the pet shop owner in either Yanille (lodestone: Yanille) or Taverly (lodestone: Taverley)",
      trackerValue = 13,
    },
    {
      id = "s6266",
      highlights = {
        { id = 30801, coords = { 1157, 1847, 0 }, kind = "npc", name = "Deryn" },
      },
      text = "Talk to Deryn.",
      trackerValue = 14,
    },
    {
      id = "s6267",
      highlights = {
        { coords = { 1111, 1798, 0 }, kind = "tile" },
        { coords = { 1111, 1799, 0 }, kind = "tile" },
      },
      text = "Go to the City of Um (lodestone: City of Um) clock tower, located east of Soul Supplies, and climb up the stairs in the eastern room.",
      trackerValue = 15,
    },
    { id = "s6268", text = "Take an hourglass from the crate of hourglasses.", trackerValue = 16 },
    { id = "s6269", text = "Smash the hourglass.", trackerValue = 17 },
    { id = "s6270", text = "Use hourglass sprinkles on the remaining snail.", trackerValue = 18 },
    { id = "s6271", text = "Return to the owlery and fill the trough inside.", trackerValue = 19 },
    {
      id = "s6272",
      highlights = {
        { id = 30801, coords = { 1157, 1847, 0 }, kind = "npc", name = "Deryn" },
      },
      text = "Talk to Deryn.",
      trackerValue = 20,
    },
    { id = "s6273", text = "Quest Complete!", trackerValue = 21 },
  },
  spec = "1.0",
}
