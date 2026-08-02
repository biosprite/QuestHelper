return {
  id = "doricstaskviminiquest",
  title = "Doric's Task VI (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 60, text = "60 Smithing" },
    },
    quests = {
      { title = "Doric's Task V (miniquest)" },
      { title = "Doric's Task IV (miniquest)" },
      { title = "Doric's Task III (miniquest)" },
      { title = "Doric's Task II (miniquest)" },
      { title = "Doric's Task I (miniquest)" },
      { title = "Death Plateau" },
    },
    other = {
      { text = "Ironmen: 60 Mining" },
    },
  },
  itemsRequired = {
    { id = 44838, name = "16 orikalkum bars" },
  },
  recommended = {
    items = {
      { name = "Activated Falador lodestone" },
      {
        oneOf = { { id = 3690, name = "Enchanted lyre" }, { id = 18812, name = "Rellekka tablet" } },
        name = "Enchanted lyre or Rellekka tablet (or just the Fremennik Province lodestone)",
      },
    },
  },
  rewards = { other = { "8,000 Smithing XP", "24,000 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11924",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Speak to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11925",
      highlights = {
        { coords = { 2961, 3439, 0 }, kind = "tile" },
      },
      info = { "This cannot be one that was bought or traded, or smithed before accepting the quest." },
      text = "Smith an orikalkum warhammer +3.",
      trackerValue = 1,
    },
    {
      id = "s11926",
      dialog = { "I have your order from Doric & Son." },
      highlights = {
        { id = 1303, coords = { 2663, 3694, 0 }, kind = "npc", name = "Skulgrimen" },
      },
      text = "Deliver the warhammer to Skulgrimen, in the armour hut just north of the longhall in Rellekka (lodestone: Fremennik Province). (Chat 3)",
      trackerValue = 2,
    },
    { id = "s11927", text = "Miniquest complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
