return {
  id = "rebuildingedgevilleminiquest",
  title = "Rebuilding Edgeville (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Ritual of the Mahjarrat" },
      { title = "A Fairy Tale III: Battle at Ork's Rift" },
    },
  },
  itemsRequired = {
    { id = 6004, name = "5 Bittercap Mushrooms" },
    { id = 960, name = "20 Planks" },
    { id = 8778, name = "10 Oak Planks" },
    { id = 8782, name = "10 Mahogany Planks" },
    { id = 1775, name = "Molten Glass" },
    { id = 8786, name = "Marble Block" },
    { id = 555, name = "100 Water Runes" },
    { id = 18682, name = "Magic Watering Can" },
  },
  recommended = {
    items = {
      { id = 1704, name = "Amulet of glory" },
    },
  },
  rewards = {
    other = {
      "50,000 Magic XP",
      "18,000 Construction XP",
      "20,000 Farming XP",
      "10,000 Mining XP",
      "5,000 Prayer XP",
      "Dragonkin lamp",
      "Chance to receive Effy after opening dragonkin lamps.",
    },
  },
  steps = {
    {
      id = "s11317",
      text = "Items required: Items from the tool belt are not listed unless they do not work or are not automatically added. 5 bittercap mushrooms, 20 planks (protean planks don't work)10 oak planks (protean planks don't work), 10 mahogany planks (protean planks don't work), Molten glass,, 100 water runes, Magic watering can (tool belt works)",
      trackerValue = 0,
    },
    {
      id = "s11318",
      dialog = { "Did you see what attacked Edgeville?", "[Accept Quest]" },
      text = "Start by talking to Vannakah in Edgeville, for a To-Do list. (Chat 3-OK).",
      trackerValue = 1,
    },
    {
      id = "s11319",
      text = "Head to Aggie's house which is north-west of the Draynor Village bank and take the broom when Aggie is not looking at you to obtain Aggie's broom (uncharged).",
      trackerValue = 2,
    },
    {
      id = "s11320",
      text = "Charge the uncharged broom with 100 water runes to obtain Aggie's broom.",
      trackerValue = 3,
    },
    {
      id = "s11321",
      text = "Head back to Edgeville and sweep four scorch marks.",
      trackerValue = 4,
    },
    {
      id = "s11322",
      dialog = { "Have you seen the damage done to Edgeville?" },
      text = "Talk to Jeffery, who is east of the bank and near a furnace, for Jeffery's hammer. (Chat 2)",
      trackerValue = 5,
    },
    {
      id = "s11323",
      text = "Fix the following buildings by getting close to the locations and selecting the first option of the hammer in your backpack. You will need to remove them from your plank box if using that to carry them.",
      trackerValue = 6,
    },
    {
      id = "s11324",
      text = "The house north of the bank, requiring ten mahogany planks.",
      trackerValue = 7,
    },
    {
      id = "s11325",
      text = "The market stall north of the bank, requiring ten planks.",
      trackerValue = 8,
    },
    {
      id = "s11326",
      text = "The broken window on the north side of the bank, requiring five planks and a unit of molten glass.",
      trackerValue = 9,
    },
    {
      id = "s11327",
      text = "Jeffery's Armoury, east of the bank, requiring five planks.",
      trackerValue = 10,
    },
    {
      id = "s11328",
      text = "The guard house, north-east of the bank, requiring a marble block.",
      trackerValue = 11,
    },
    {
      id = "s11329",
      text = "The house across River Lum, between the river and Grand Exchange, requiring ten oak planks.",
      trackerValue = 12,
    },
    {
      id = "s11330",
      text = "Use five bittercap mushrooms on the fairy ring south of Quercus.",
      trackerValue = 13,
    },
    {
      id = "s11331",
      text = "Clear the Destroyed Roof and Destroyed Wall just west of the fairy ring.",
      trackerValue = 14,
    },
    {
      id = "s11332",
      text = "Consecrate or desecrate the burnt skeleton north of the bank.",
      trackerValue = 15,
    },
    {
      id = "s11333",
      text = "Nurture four burnt trees. Any four around Edgeville work.",
      trackerValue = 16,
    },
    { id = "s11334", text = "Go back to Mandrith for your reward. (Chat 3)", trackerValue = 17 },
    { id = "s11335", text = "Miniquest complete!", trackerValue = 18 },
  },
  spec = "1.0",
}
