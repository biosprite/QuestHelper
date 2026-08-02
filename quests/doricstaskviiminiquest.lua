return {
  id = "doricstaskviiminiquest",
  title = "Doric's Task VII (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 65, text = "65 Smithing" },
    },
    quests = {
      { title = "Doric's Task V (miniquest)" },
    },
  },
  recommended = {
    items = {
      { name = "Activated Falador lodestone" },
      { id = 39812, name = "Luck of the Dwarves" },
      { name = "Ring of Slaying" },
      { name = "Access to Fairy Rings Code DKR or DKS" },
    },
  },
  rewards = { other = { "12,000 Smithing XP", "36,000 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11928",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Speak to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11929",
      text = "Head to the northwesternmost building in western Keldagrim.",
      trackerValue = 1,
    },
    {
      id = "s11930",
      dialog = { "Doric sent me here to make your dreams come true.", "I'll ask him for it now." },
      highlights = {
        { id = 2152, coords = { 2828, 10229, 0 }, kind = "npc", name = "Santiri" },
      },
      info = {
        "If this is your first time in Keldagrim, you may need to talk to Santiri to accept an unrelated task, talk to him again to cancel it, and then talk to him a final time to start dialogue about the miniquest.",
      },
      text = "Talk to Santiri. (Chat 1-1)",
      trackerValue = 2,
    },
    {
      id = "s11931",
      dialog = { "(3 or 4 depending on completed quests) I must go now." },
      highlights = {
        { id = 8820, coords = { 2826, 10213, 1 }, kind = "npc", name = "Supreme Commander" },
      },
      text = "Talk to the Supreme Commander in the building south of him up the stairs.",
      trackerValue = 3,
    },
    {
      id = "s11932",
      highlights = {
        { coords = { 2827, 10201, 0 }, kind = "tile" },
      },
      info = { "One is located south of the building the Supreme Commander is in." },
      text = "Use the black guard warhammer on an anvil .",
      trackerValue = 4,
    },
    {
      id = "s11933",
      dialog = { "I have your warhammer." },
      highlights = {
        { id = 2152, coords = { 2828, 10229, 0 }, kind = "npc", name = "Santiri" },
      },
      text = "Talk to Santiri. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s11934",
      dialog = { "(2, 3, or 4 depending on the situation) Can you tell me about first-generation black warhammers?" },
      highlights = {
        { id = 13363, coords = { 2858, 10225, 0 }, kind = "npc", name = "Librarian" },
      },
      text = "Talk to the Librarian, in the northeasternmost building in western Keldagrim. (Chat #)",
      trackerValue = 6,
    },
    {
      id = "s11935",
      dialog = { "Do you know anything about crushing warhammers?" },
      highlights = {
        { id = 28957, coords = { 2849, 10184, 0 }, kind = "npc", name = "Stonemason" },
      },
      text = "Head to the Stonemason in the southernmost building in western Keldagrim. (Chat 4)",
      trackerValue = 7,
    },
    {
      id = "s11936",
      highlights = {
        { coords = { 2845, 10186, 0 }, kind = "tile" },
      },
      text = "Use the cracked warhammer on the stone crusher in the northwest corner of the building.",
      trackerValue = 8,
    },
    {
      id = "s11937",
      dialog = { "I have your warhammer." },
      text = "Talk to Santiri. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s11938",
      highlights = {
        { coords = { 2920, 10219, 0 }, kind = "tile" },
        { coords = { 2920, 10218, 0 }, kind = "tile" },
        { coords = { 2921, 10218, 0 }, kind = "tile" },
        { coords = { 2921, 10219, 0 }, kind = "tile" },
      },
      text = "Head to eastern Keldagrim and use the crushed warhammer on the well.",
      trackerValue = 10,
    },
    {
      id = "s11939",
      dialog = { "I have your warhammer." },
      highlights = {
        { id = 2152, coords = { 2828, 10229, 0 }, kind = "npc", name = "Santiri" },
      },
      text = "Talk to Santiri. (Chat 1)",
      trackerValue = 11,
    },
    { id = "s11940", text = "Miniquest complete!", trackerValue = 12 },
  },
  spec = "1.0",
}
