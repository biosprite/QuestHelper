return {
  id = "runemysteries",
  title = "Rune Mysteries",
  members = false,
  questPoints = 1,
  itemsRequired = {
    { name = "You must be using the standard spellbook." },
    { name = "Some free inventory spaces." },
  },
  recommended = {
    items = {
      { name = "Wicked Hood for Teleports to Wizards' Tower" },
    },
  },
  enemies = {
    { name = "Magical vortex (no level)" },
  },
  rewards = {
    other = {
      "250 Magic XP lamp",
      "250 Runecrafting XP",
      "Wizards' Tower mindspike",
      "First Tower hat",
      "Air talisman",
      "70 mind runes",
      "4 wizard titles",
    },
  },
  steps = {
    {
      id = "s7163",
      dialog = { "What's happening here?", "What can I do to help?", "[Accept Quest]" },
      highlights = {
        { id = 13929, coords = { 1180, 4834, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane in the entrance to Wizards' Tower. (Chat 1-2-OK)",
      trackerValue = 0,
    },
    {
      id = "s7164",
      highlights = {
        { id = 21310, coords = { 3098, 3156, 0 }, kind = "npc", name = "Wizard Borann" },
      },
      info = { "You must unequip any ranged or melee armour or you may not be able to lure the vortex." },
      text = "Head into the tower, pick up the Tower mindspike (west of Wizard Borann} and attack the vortex with any spell.",
      trackerValue = 1,
    },
    {
      id = "s7165",
      highlights = {
        { coords = { 3101, 3155, 0 }, kind = "tile" },
        { coords = { 3101, 3156, 0 }, kind = "tile" },
        { coords = { 3102, 3156, 0 }, kind = "tile" },
        { coords = { 3102, 3155, 0 }, kind = "tile" },
      },
      text = "Lure the vortex into the energy beam.",
      trackerValue = 2,
    },
    {
      id = "s7166",
      dialog = { "What do you want me to do?", "I'll get on it." },
      highlights = {
        { id = 29761, coords = { 3103, 3197, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane on the bridge *outside*. (Chat 3-2)",
      trackerValue = 3,
    },
    {
      id = "s7167",
      dialog = { "Have you seen anything unusual lately?", "In the power beam?", "Where do these things come from?" },
      highlights = {
        { id = 21316, coords = { 3092, 3159, 0 }, kind = "npc", name = "Wizard Traiborn" },
        { coords = { 3101, 3156, 0 }, kind = "tile" },
        { coords = { 3102, 3156, 0 }, kind = "tile" },
        { coords = { 3102, 3155, 0 }, kind = "tile" },
        { coords = { 3101, 3155, 0 }, kind = "tile" },
      },
      text = "Ascend the beam twice, and talk to Wizard Traiborn in the north-west room. (Chat 1-2-2)",
      trackerValue = 4,
    },
    {
      id = "s7168",
      dialog = { "Ariane says the tower is in danger.", "What are you going to do?", "Goodbye." },
      highlights = {
        { id = 21313, coords = { 3096, 3147, 2 }, kind = "npc", name = "Archmage Sedridor" },
      },
      info = { "If Love Story has been completed. (Chat 4-3-4)" },
      text = "Talk to Archmage Sedridor in the south room. (Chat 3-3-4)",
      trackerValue = 5,
    },
    {
      id = "s7169",
      dialog = { "Ariane says the tower is in danger.", "Thanks." },
      highlights = {
        { id = 17913, coords = { 3110, 3159, 2 }, kind = "npc", name = "Wizard Ellaron" },
      },
      text = "Talk to Wizard Ellaron in the north-east room. (Chat 2-2)",
      trackerValue = 6,
    },
    {
      id = "s7170",
      highlights = {
        { coords = { 3101, 3156, 2 }, kind = "tile" },
        { coords = { 3102, 3156, 2 }, kind = "tile" },
        { coords = { 3102, 3155, 2 }, kind = "tile" },
        { coords = { 3101, 3155, 2 }, kind = "tile" },
      },
      text = 'Descend the beam twice or right-click and select "Bottom floor Beam" back to the 1st floor^([US]).',
      trackerValue = 7,
    },
    {
      id = "s7171",
      dialog = {
        "I've spoken to some of the wizards...",
        "Wizard Traiborn said something came through the library floor.",
        "Then let's get down there and investigate!",
        "I'll get right on it.",
      },
      highlights = {
        { id = 29761, coords = { 3103, 3187, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane. (Chat 2-3-2-2)",
      trackerValue = 8,
    },
    {
      id = "s7172",
      highlights = {
        { coords = { 3101, 3156, 0 }, kind = "tile" },
        { coords = { 3102, 3156, 0 }, kind = "tile" },
        { coords = { 3102, 3155, 0 }, kind = "tile" },
        { coords = { 3101, 3155, 0 }, kind = "tile" },
      },
      text = "Ascend the beam twice.",
      trackerValue = 9,
    },
    {
      id = "s7173",
      dialog = {
        "How can I get into the old tower?",
        "You do know, though?",
        "You mean the rumour about Water Surge?",
        "What do you mean, the key lies in understanding Water Surge?",
        "It's such a pity you couldn't help me, Maybe I'll visit the library.",
      },
      highlights = {
        { id = 17913, coords = { 3110, 3159, 2 }, kind = "npc", name = "Wizard Ellaron" },
      },
      text = "Talk to Wizard Ellaron. (Chat 2-3-3-3-2)",
      trackerValue = 10,
    },
    {
      id = "s7174",
      highlights = {
        { coords = { 3101, 3156, 0 }, kind = "tile" },
        { coords = { 3102, 3156, 0 }, kind = "tile" },
        { coords = { 3101, 3155, 0 }, kind = "tile" },
        { coords = { 3102, 3155, 0 }, kind = "tile" },
      },
      text = "Descend the beam twice, to the 1st floor^([US]).",
      trackerValue = 11,
    },
    {
      id = "s7175",
      highlights = {
        { coords = { 3112, 3155, 0 }, kind = "tile" },
        { coords = { 3112, 3156, 0 }, kind = "tile" },
        { coords = { 3111, 3156, 0 }, kind = "tile" },
        { coords = { 3111, 3155, 0 }, kind = "tile" },
      },
      text = "Search the eastern most bookcase for The Harmony of the Runes and The Runes of the Spells of Water.",
      trackerValue = 12,
    },
    { id = "s7176", text = "Read both books.", trackerValue = 13 },
    {
      id = "s7177",
      highlights = {
        { coords = { 3101, 3138, 0 }, kind = "tile" },
        { coords = { 3102, 3138, 0 }, kind = "tile" },
        { coords = { 3102, 3139, 0 }, kind = "tile" },
        { coords = { 3101, 3139, 0 }, kind = "tile" },
      },
      text = "Play the organ at the south end of the 1st floor^([US]).",
      trackerValue = 14,
    },
    {
      id = "s7178",
      text = 'Press the organ keys in the following order: 10x "B", 7x "A#", 1x "G#", and 1x "G". (small black keys are # notes)',
      trackerValue = 15,
    },
    { id = "s7179", text = "Take the organ key.", trackerValue = 16 },
    {
      id = "s7180",
      dialog = { "I've got the key to the ruins.", "[Any option]" },
      highlights = {
        { id = 29761, coords = { 3103, 3187, 0 }, kind = "npc", name = "Ariane" },
        { coords = { 3132, 3168, 0 }, kind = "tile" },
      },
      text = "Head to the north side of the island and talk to Ariane, (Chat 2-~) then head east and enter the door on the seashore.",
      trackerValue = 17,
    },
    {
      id = "s7181",
      dialog = { "We should keep our minds on the job.", "Yes, it's inspiring.", "Okay, what should we do now?" },
      highlights = {
        { id = 29761, coords = { 1697, 6112, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane (Chat 2-1-2)",
      trackerValue = 18,
    },
    {
      id = "s7182",
      dialog = { "I'm ready to be tested.", "[Any option]", "[Any option]", "[Any option]", "[Any option]", "[Any option]" },
      highlights = {
        {
          id = 31647,
          coords = { 1683, 6112, 0 },
          kind = "npc",
          name = "Rune guardian (Rune Mysteries)",
        },
      },
      info = {
        "The options you pick only dictate the title you're given. See the full guide to learn more.",
        "https://runescape.wiki/w/Rune_Mysteries",
      },
      text = "Talk to the Rune guardian and answer the questions any way. (Chat 3-~-~-~-~-~)",
      trackerValue = 19,
    },
    {
      id = "s7183",
      highlights = {
        { coords = { 1682, 6112, 0 }, kind = "tile" },
      },
      text = "Enter the door behind the Rune guardian.",
      trackerValue = 20,
    },
    {
      id = "s7184",
      highlights = {
        { id = 29761, coords = { 1632, 6105, 0 }, kind = "npc", name = "Ariane" },
        { coords = { 1629, 6105, 0 }, kind = "tile" },
      },
      text = "Walk down the stairs to the gap in front of Ariane.",
      trackerValue = 21,
    },
    {
      id = "s7185",
      dialog = { "I'm making us a bridge.", "Do you have a better idea?" },
      highlights = {
        { coords = { 1629, 6103, 0 }, kind = "tile" },
        { coords = { 1630, 6103, 0 }, kind = "tile" },
        { coords = { 1631, 6103, 0 }, kind = "tile" },
      },
      text = "Climb behind the statue (on the wall above the gap). (Chat 1-1)",
      trackerValue = 22,
    },
    {
      id = "s7186",
      highlights = {
        { coords = { 1630, 6105, 0 }, kind = "tile" },
        { coords = { 1629, 6105, 0 }, kind = "tile" },
        { coords = { 1628, 6105, 0 }, kind = "tile" },
        { coords = { 1627, 6105, 0 }, kind = "tile" },
      },
      text = "Cross the statue (gap) and go down the staircase.",
      trackerValue = 23,
    },
    {
      id = "s7187",
      dialog = { "I wish I could have seen it." },
      highlights = {
        { id = 29761, coords = { 1620, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane. (Chat 1)",
      trackerValue = 24,
    },
    {
      id = "s7188",
      highlights = {
        { coords = { 1622, 6176, 0 }, kind = "tile" },
        { coords = { 1621, 6176, 0 }, kind = "tile" },
        { coords = { 1621, 6177, 0 }, kind = "tile" },
        { coords = { 1622, 6177, 0 }, kind = "tile" },
        { coords = { 1623, 6177, 0 }, kind = "tile" },
        { coords = { 1623, 6176, 0 }, kind = "tile" },
        { coords = { 1623, 6175, 0 }, kind = "tile" },
        { coords = { 1622, 6175, 0 }, kind = "tile" },
        { coords = { 1621, 6175, 0 }, kind = "tile" },
      },
      text = "Use magic to *lure* a vortex into Ariane's circle, and keep it there until the circle disappears. You can lure them by attacking them.",
      trackerValue = 25,
    },
    {
      id = "s7189",
      dialog = { "Never mind the history, what does that mean for us?", "Okay, so what do we do?", "Okay, I'll do that now." },
      highlights = {
        { id = 29761, coords = { 1620, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane again. (Chat 2-2-3)",
      trackerValue = 26,
    },
    {
      id = "s7190",
      highlights = {
        { coords = { 3102, 3139, 0 }, kind = "tile" },
        { coords = { 3101, 3139, 0 }, kind = "tile" },
      },
      text = "Head back to the organ on the 1st Floor ^([US]) of the tower and play notes from the lowest set of keys to trigger several cutscenes.",
      trackerValue = 27,
    },
    {
      id = "s7191",
      dialog = { "Is there a reward?" },
      highlights = {
        { id = 29761, coords = { 3129, 3168, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane (east side of the island at the entrance to the lower tower). (Chat 3)",
      trackerValue = 28,
    },
    { id = "s7192", text = "Quest complete", trackerValue = 29 },
  },
  spec = "1.0",
}
