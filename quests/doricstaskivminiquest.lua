return {
  id = "doricstaskivminiquest",
  title = "Doric's Task IV (miniquest)",
  members = false,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Smithing", level = 40, text = "40 Smithing" },
    },
    quests = {
      { title = "Doric's Task III (miniquest)" },
      { title = "Doric's Task II (miniquest)" },
      { title = "Doric's Task I (miniquest)" },
      { title = "What's Mine is Yours" },
      { title = "Death Plateau" },
    },
    other = {
      { text = "Ironmen: 40 Mining" },
    },
  },
  itemsRequired = {
    {
      oneOf = {
        { id = 2361, name = "48 adamant bars", quantity = 48 },
        {
          allOf = {
            { id = 44990, name = "Adamant full helm +2" },
            { id = 45006, name = "Adamant platelegs +2" },
            { id = 45022, name = "Adamant platebody +2" },
            { id = 45054, name = "Adamant armoured boots +2" },
            { id = 45064, name = "Adamant gauntlets +2" },
          },
          name = "A set of adamant +2 armour",
        },
      },
      name = "48 adamant bars or a set of adamant +2 armour",
    },
  },
  recommended = {
    items = {
      { name = "Activated Falador lodestone" },
    },
  },
  rewards = { other = { "1,500 Smithing XP", "4,500 charges on the Gofannon amulet" } },
  steps = {
    {
      id = "s11905",
      dialog = { "Do you have any more Smithing tasks for me?", "[Accept Quest]" },
      highlights = {
        { id = 27688, coords = { 2959, 3439, 0 }, kind = "npc", name = "Doric" },
      },
      text = "Speak to Doric in his hut north of Falador (lodestone: Falador). (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s11906",
      dialog = { "How can I make burial armour?" },
      highlights = {
        { coords = { 3051, 3341, 0 }, kind = "tile" },
        { coords = { 3053, 3341, 0 }, kind = "tile" },
        { coords = { 3055, 3341, 0 }, kind = "tile" },
        { coords = { 3057, 3341, 0 }, kind = "tile" },
        { coords = { 3057, 3338, 0 }, kind = "tile" },
        { coords = { 3055, 3338, 0 }, kind = "tile" },
        { coords = { 3053, 3338, 0 }, kind = "tile" },
        { coords = { 3051, 3338, 0 }, kind = "tile" },
      },
      info = {
        'You must make the "burial set" and not make the burial items individually.',
        "If the player has never made burial armour before they must first talk to Suak.",
        "To make a burial set the player first needs to acquire:",
        "Adamant full helm +2.",
        "Adamant platelegs +2.",
        "Adamant platebody +2.",
        "Adamant armoured boots +2.",
        "Adamant gauntlets +2.",
        "It is possible to buy all five pieces off the Grand exchange to complete this task.",
      },
      text = "Make an adamant burial set in the Artisans' Workshop located in southeast Falador. (Chat 2)",
      trackerValue = 1,
    },
    {
      id = "s11907",
      highlights = {
        { id = 27003, coords = { 3058, 3344, 0 }, kind = "npc", name = "Suak" },
      },
      text = "Talk to Suak in the north-east corner of the workshop.",
      trackerValue = 2,
    },
    { id = "s11908", text = "Miniquest complete!", trackerValue = 3 },
  },
  spec = "1.0",
}
