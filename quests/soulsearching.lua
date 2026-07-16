return {
  id = "soulsearching",
  title = "Soul Searching",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Necromancy!" },
    },
  },
  itemsRequired = {
    { id = 753, name = "3 cadava berries" },
    { id = 313, name = "10 fishing bait" },
    { id = 179, name = "Antipoison (3)" },
    { id = 973, name = "Charcoal" },
    { id = 970, name = "Papyrus" },
  },
  recommended = {
    items = {
      { id = 55337, name = "Spirit runes or Underworld Grimoire (2 or higher) for teleportation to the Um ritual site" },
    },
  },
  rewards = { other = { "Access to the 'Sanctum of Rebirth' dungeon." } },
  steps = {
    {
      id = "s7512",
      highlights = {
        { id = 31128, coords = { 1080, 1817, 0 }, kind = "npc", name = "Trista" },
      },
      text = "Talk to Trista on the dock north of Soul Supplies in the City of Um (lodestone: City of Um).",
      trackerValue = 0,
    },
    {
      id = "s7513",
      dialog = { "[Accept Quest]" },
      text = 'Choose the "Eavesdrop" option on Trista. (Chat OK)',
      trackerValue = 1,
    },
    {
      id = "s7514",
      dialog = { "Talk about 'Soul Searching'" },
      highlights = {
        { id = 31378, coords = { 1102, 1776, 0 }, kind = "npc", name = "Death" },
      },
      text = "Talk to Death in the City of Um (lodestone: City of Um). (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s7515",
      dialog = { "Convince", "Persuade.", "Threaten." },
      highlights = {
        { id = 31129, coords = { 1084, 1829, 0 }, kind = "npc", name = "Suspicious Stranger" },
      },
      text = "Talk to the Suspicious Stranger on the dock where Trista was earlier. (Chat 1-2-3)",
      trackerValue = 3,
    },
    {
      id = "s7516",
      dialog = { "Talk about 'Soul Searching'" },
      highlights = {
        { id = 31378, coords = { 1102, 1776, 0 }, kind = "npc", name = "Death" },
      },
      text = "Talk to Death in the City of Um (lodestone: City of Um). (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s7517",
      dialog = { "Quests.", "[Varies] Soul Searching.", "Yes." },
      highlights = {
        { id = 2713, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer" },
      },
      text = "Talk to Malignius Mortifer at the Um ritual site with the required items in your backpack. (Chat 2-[varies]-1)",
      trackerValue = 5,
    },
    {
      id = "s7518",
      highlights = {
        { id = 31129, coords = { 1084, 1829, 0 }, kind = "npc", name = "Suspicious Stranger" },
      },
      text = "Return to the dock with the Suspicious Stranger.",
      trackerValue = 6,
    },
    {
      id = "s7519",
      text = "Drink the Potion of zombification at least 8 paces away from the Suspicious Stranger but still closer than the bottom of the stairs to transmogrify into a zombie.",
      trackerValue = 7,
    },
    { id = "s7520", text = "Talk to the Suspicious Stranger.", trackerValue = 8 },
    {
      id = "s7521",
      highlights = {
        { coords = { 1091, 1833, 0 }, kind = "tile" },
      },
      text = "Board the Gondola.",
      trackerValue = 9,
    },
    {
      id = "s7522",
      dialog = { "What now? (Continue Quest)" },
      text = "Continue dialogue with Icthlarin. (Chat 3)",
      trackerValue = 10,
    },
    { id = "s7523", text = "Quest complete!", trackerValue = 11 },
  },
  spec = "1.0",
}
