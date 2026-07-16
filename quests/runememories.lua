return {
  id = "runememories",
  title = "Rune Memories",
  members = true,
  questPoints = 1,
  requirements = {
    quests = {
      { title = "Rune Mysteries" },
    },
  },
  itemsRequired = {
    { name = "14 free inventory spaces" },
  },
  recommended = {
    items = {
      { id = 22332, name = "Wicked hood or a traveller's necklace for quick teleports to the Wizards' Tower" },
    },
  },
  rewards = {
    other = { "First tower robes", "300 Magic XP", "300 Runecrafting XP", "Access to Archmage Sedridor's personal rune essence chest." },
  },
  steps = {
    {
      id = "s7193",
      highlights = {
        { coords = { 3132, 3167, 0 }, kind = "tile" },
      },
      text = "Enter the ruins beneath the Wizards' Tower.",
      trackerValue = 0,
    },
    {
      id = "s7194",
      dialog = {
        "What do you need help with?",
        "I'd be happy to help.",
        "[Accept Quest]",
        "How can I get you out?",
        "Okay, what do you want me to do?",
      },
      highlights = {
        { id = 29761, coords = { 1628, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Pass through the two doors in the ruins. Talk to Ariane (Chat 2-2-OK-3-3)",
      trackerValue = 1,
    },
    {
      id = "s7195",
      text = "Use the Prepared fire rune on a red vortex and the Prepared air rune on a grey vortex.",
      trackerValue = 2,
    },
    {
      id = "s7196",
      dialog = { "OK, I'll do that now." },
      highlights = {
        { id = 29761, coords = { 1628, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane. (Chat 4)",
      trackerValue = 3,
    },
    {
      id = "s7197",
      highlights = {
        { coords = { 1655, 6176, 0 }, kind = "tile" },
      },
      text = "Head through the east library door.",
      trackerValue = 4,
    },
    {
      id = "s7198",
      highlights = {
        { coords = { 1693, 6176, 0 }, kind = "tile" },
        { coords = { 1690, 6176, 0 }, kind = "tile" },
      },
      text = "Put the glowing fire rune on the red chair and the glowing air rune on the grey chair.",
      trackerValue = 5,
    },
    {
      id = "s7199",
      highlights = {
        { coords = { 1672, 6174, 0 }, kind = "tile" },
      },
      text = "Head west back through the door.",
      trackerValue = 6,
    },
    {
      id = "s7200",
      dialog = { "I saw them talking about the 'teleportation problem'.", "So, what now?" },
      highlights = {
        { id = 29761, coords = { 1631, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane. (Chat 1-2)",
      trackerValue = 7,
    },
    { id = "s7201", text = "Use each rune on the vortex of the same colour.", trackerValue = 8 },
    {
      id = "s7202",
      dialog = { "OK, I'll do that now." },
      highlights = {
        { id = 29761, coords = { 1631, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane. (Chat 2)",
      trackerValue = 9,
    },
    {
      id = "s7203",
      highlights = {
        { coords = { 1607, 6176, 0 }, kind = "tile" },
      },
      text = "Head west and climb up the staircase to go *back to the room* with the Rune guardian.",
      trackerValue = 10,
    },
    {
      id = "s7204",
      highlights = {
        { coords = { 1688, 6118, 0 }, kind = "tile" },
      },
      text = "Use the Cosmic rune with the Armadyl statue (north-west)",
      trackerValue = 11,
    },
    {
      id = "s7205",
      highlights = {
        { coords = { 1700, 6118, 0 }, kind = "tile" },
      },
      text = "Use the Nature rune with the Guthix statue (north-east)",
      trackerValue = 12,
    },
    {
      id = "s7206",
      highlights = {
        { coords = { 1700, 6106, 0 }, kind = "tile" },
      },
      text = "Use the Law rune with the Saradomin statue (south-east)",
      trackerValue = 13,
    },
    {
      id = "s7207",
      highlights = {
        { coords = { 1688, 6106, 0 }, kind = "tile" },
      },
      text = "Use the Chaos rune with the Zamorak statue (south-west).",
      trackerValue = 14,
    },
    {
      id = "s7208",
      dialog = { "The Green master stole the Red apprentice's idea!", "Okay, so what do we do now?", "OK." },
      highlights = {
        { id = 29761, coords = { 1631, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Go back down to the main chamber and talk to Ariane. (Chat 1-3-3)",
      trackerValue = 15,
    },
    {
      id = "s7209",
      highlights = {
        { coords = { 1631, 6200, 0 }, kind = "tile" },
      },
      text = "Head through the north studies door.",
      trackerValue = 16,
    },
    {
      id = "s7210",
      highlights = {
        { coords = { 1647, 6249, 0 }, kind = "tile" },
      },
      text = "Head into the north-east room.",
      trackerValue = 17,
    },
    {
      id = "s7211",
      highlights = {
        { coords = { 1651, 6249, 0 }, kind = "tile" },
        { coords = { 1646, 6249, 0 }, kind = "tile" },
      },
      text = "Use the Glowing chaos rune on the large chair and the Glowing fire rune on the middle-west chair.",
      trackerValue = 18,
    },
    {
      id = "s7212",
      dialog = { "The Red master summoned a demon!", "So what do we do now?", "OK." },
      highlights = {
        { id = 29761, coords = { 1631, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Return to the main chamber and Talk to Ariane. (Chat 1-3-3)",
      trackerValue = 19,
    },
    {
      id = "s7213",
      highlights = {
        { coords = { 1655, 6176, 0 }, kind = "tile" },
      },
      text = "Head through the east library door.",
      trackerValue = 20,
    },
    {
      id = "s7214",
      highlights = {
        { coords = { 1690, 6176, 0 }, kind = "tile" },
      },
      text = "Use the glowing air rune on the gray chair",
      trackerValue = 21,
    },
    {
      id = "s7215",
      highlights = {
        { coords = { 1693, 6176, 0 }, kind = "tile" },
      },
      text = "Use the glowing fire rune on the red chair",
      trackerValue = 22,
    },
    {
      id = "s7216",
      highlights = {
        { coords = { 1693, 6172, 0 }, kind = "tile" },
      },
      text = "Use the glowing earth rune on the green chair",
      trackerValue = 23,
    },
    {
      id = "s7217",
      highlights = {
        { coords = { 1690, 6172, 0 }, kind = "tile" },
      },
      text = "Use the glowing water rune on the blue chair",
      trackerValue = 24,
    },
    {
      id = "s7218",
      highlights = {
        { coords = { 1691, 6174, 0 }, kind = "tile" },
        { coords = { 1691, 6175, 0 }, kind = "tile" },
        { coords = { 1692, 6175, 0 }, kind = "tile" },
        { coords = { 1692, 6174, 0 }, kind = "tile" },
        { coords = { 1692, 6173, 0 }, kind = "tile" },
        { coords = { 1691, 6173, 0 }, kind = "tile" },
      },
      text = "Use the glowing chaos rune on the table.",
      trackerValue = 25,
    },
    {
      id = "s7219",
      dialog = { "The wizards were about to start the ritual.", "OK, what now?", "OK." },
      highlights = {
        { id = 29761, coords = { 1631, 6176, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Return to the main chamber and talk to Ariane. (Chat 1-3-2)",
      trackerValue = 26,
    },
    {
      id = "s7220",
      highlights = {
        { coords = { 1655, 6176, 0 }, kind = "tile" },
      },
      text = "Head through the east library door.",
      trackerValue = 27,
    },
    {
      id = "s7221",
      highlights = {
        { coords = { 1687, 6183, 0 }, kind = "tile" },
        { coords = { 1686, 6183, 0 }, kind = "tile" },
        { coords = { 1685, 6183, 0 }, kind = "tile" },
        { coords = { 1684, 6183, 0 }, kind = "tile" },
        { coords = { 1697, 6183, 0 }, kind = "tile" },
        { coords = { 1696, 6183, 0 }, kind = "tile" },
        { coords = { 1695, 6183, 0 }, kind = "tile" },
        { coords = { 1694, 6183, 0 }, kind = "tile" },
      },
      text = "Search the shelves for document fragment (1/5) and document fragment (3/5).",
      trackerValue = 28,
    },
    {
      id = "s7222",
      highlights = {
        { coords = { 1672, 6174, 0 }, kind = "tile" },
      },
      text = "Return to the main chamber.",
      trackerValue = 29,
    },
    {
      id = "s7223",
      highlights = {
        { coords = { 1631, 6200, 0 }, kind = "tile" },
      },
      text = "Head through the north studies door.",
      trackerValue = 30,
    },
    {
      id = "s7224",
      highlights = {
        { coords = { 1644, 6237, 0 }, kind = "tile" },
        { coords = { 1619, 6244, 0 }, kind = "tile" },
        { coords = { 1642, 6245, 0 }, kind = "tile" },
        { coords = { 1643, 6245, 0 }, kind = "tile" },
      },
      text = "Search the crates and chests in each room for document fragment (2/5), document fragment (4/5), document fragment (5/5), and a diary.",
      trackerValue = 31,
    },
    {
      id = "s7225",
      dialog = { "I found some document fragments.", "I found a diary in the ruins.", "Enough about the diary.", "OK." },
      text = "Return to the main chamber and talk to Ariane. (Chat 2-2-3-2)",
      trackerValue = 32,
    },
    {
      id = "s7226",
      highlights = {
        { coords = { 1631, 6176, 0 }, kind = "tile" },
      },
      text = "Place the Runes in their corresponding positions on the floor surrounding the blue beam (if the cutscene doesn't trigger, the placement is incorrect):",
      trackerValue = 33,
    },
    {
      id = "s7227",
      highlights = {
        { coords = { 1631, 6181, 0 }, kind = "tile" },
      },
      text = "North: Law",
      trackerValue = 34,
    },
    {
      id = "s7228",
      highlights = {
        { coords = { 1635, 6180, 0 }, kind = "tile" },
      },
      text = "North-east: Fire",
      trackerValue = 35,
    },
    {
      id = "s7229",
      highlights = {
        { coords = { 1636, 6176, 0 }, kind = "tile" },
      },
      text = "East: Nature",
      trackerValue = 36,
    },
    {
      id = "s7230",
      highlights = {
        { coords = { 1635, 6172, 0 }, kind = "tile" },
      },
      text = "South-east: Air",
      trackerValue = 37,
    },
    {
      id = "s7231",
      highlights = {
        { coords = { 1631, 6171, 0 }, kind = "tile" },
      },
      text = "South: Chaos",
      trackerValue = 38,
    },
    {
      id = "s7232",
      highlights = {
        { coords = { 1627, 6172, 0 }, kind = "tile" },
      },
      text = "South-west: Water",
      trackerValue = 39,
    },
    {
      id = "s7233",
      highlights = {
        { coords = { 1626, 6176, 0 }, kind = "tile" },
      },
      text = "West: Cosmic",
      trackerValue = 40,
    },
    {
      id = "s7234",
      highlights = {
        { coords = { 1627, 6180, 0 }, kind = "tile" },
      },
      text = "North-west: Earth",
      trackerValue = 41,
    },
    {
      id = "s7235",
      dialog = {
        "Ariane is hurt in the ruins of the old Tower!",
        "I didn't say she was in a coma.",
        "Enough talk! Prepare to fight, Red Wizard!",
      },
      highlights = {
        { id = 17913, coords = { 3099, 3170, 0 }, kind = "npc", name = "Wizard Ellaron" },
      },
      text = "Head back up to the surface and talk to Wizard Ellaron at the Wizards' Tower entrance . (Chat 2-3-4)",
      trackerValue = 42,
    },
    {
      id = "s7236",
      highlights = {
        { id = 29761, coords = { 3101, 3156, 0 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane.",
      trackerValue = 43,
    },
    {
      id = "s7237",
      text = "Use the following prepared runes on Ariane corresponding to the beam:",
      trackerValue = 44,
    },
    { id = "s7238", text = "Cosmic rune - Thick (spinning) grey beam", trackerValue = 45 },
    { id = "s7239", text = "Water rune - Simple blue beam", trackerValue = 46 },
    { id = "s7240", text = "Ascend the beam", trackerValue = 47 },
    { id = "s7241", text = "Earth rune - Simple green beam", trackerValue = 48 },
    { id = "s7242", text = "Fire rune - Simple red beam", trackerValue = 49 },
    { id = "s7243", text = "Ascend the beam", trackerValue = 50 },
    { id = "s7244", text = "Law rune - Thick (spinning) blue beam", trackerValue = 51 },
    { id = "s7245", text = "Nature rune - Thick (spinning) green beam", trackerValue = 52 },
    { id = "s7246", text = "Ascend the beam", trackerValue = 53 },
    { id = "s7247", text = "Chaos rune - Thick (spinning) red beam", trackerValue = 54 },
    { id = "s7248", text = "Air rune - Simple grey beam", trackerValue = 55 },
    {
      id = "s7249",
      dialog = { "Are you OK?", "So... what now?", "So, is there a reward?", "We did find out what happened to the old tower." },
      highlights = {
        { id = 29761, coords = { 3101, 3155, 3 }, kind = "npc", name = "Ariane" },
      },
      text = "Talk to Ariane. (Chat 1-2-3-3)",
      trackerValue = 56,
    },
    { id = "s7250", text = "Quest complete!", trackerValue = 57 },
  },
  spec = "1.0",
}
