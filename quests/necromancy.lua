return {
  id = "necromancy",
  title = "Necromancy!",
  members = false,
  questPoints = 1,
  enemies = {
    { name = "1 ghost troll brute (level 3)" },
    { name = "1 ghost troll lout (level 3)" },
  },
  rewards = {
    other = { "200 Necromancy XP", "Death guard and Skull lantern", "25 ectoplasm", "Access to Necromancy abilities" },
  },
  steps = {
    {
      id = "s5535",
      dialog = { "[Accept Quest]" },
      highlights = {
        { coords = { 3102, 3312, 0 }, kind = "tile" },
        { coords = { 3103, 3312, 0 }, kind = "tile" },
      },
      text = "Interact with the Underworld portal north of the Draynor lodestone (lodestone: Draynor). (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s5536",
      highlights = {
        { id = 31378, coords = { 1037, 1765, 0 }, kind = "npc", name = "Death" },
      },
      text = "Speak to Death.",
      trackerValue = 1,
    },
    {
      id = "s5537",
      highlights = {
        { id = 31378, coords = { 1102, 1776, 0 }, kind = "npc", name = "Death" },
        { coords = { 1098, 1776, 0 }, kind = "tile" },
      },
      text = "After the cutscene ends, speak to Death again.",
      trackerValue = 2,
    },
    {
      id = "s5538",
      highlights = {
        { id = 2713, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer" },
      },
      text = "Speak to Malignius Mortifer.",
      trackerValue = 3,
    },
    { id = "s5539", text = "Clear the mounds of dust around the ritual site.", trackerValue = 4 },
    {
      id = "s5540",
      info = { "This whole section is a tutorial on how to do rituals" },
      text = "Place the bones on the pedestal.",
      trackerValue = 5,
    },
    {
      id = "s5541",
      highlights = {
        { id = 2713, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer" },
      },
      text = "Speak to Malignius again.",
      trackerValue = 6,
    },
    {
      id = "s5542",
      text = "Place the Basic ritual candles on the four pentagon-shaped Light source spots around the ritual site.",
      trackerValue = 7,
    },
    {
      id = "s5543",
      highlights = {
        { id = 2713, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer" },
      },
      text = "Speak to Malignius again.",
      trackerValue = 8,
    },
    {
      id = "s5544",
      text = "Draw the Commune I glyph on a nearby Glyph spot. Repeat this again at another glyph spot.",
      trackerValue = 9,
    },
    {
      id = "s5545",
      highlights = {
        { id = 2713, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer" },
      },
      text = "Speak to Malignius again.",
      trackerValue = 10,
    },
    { id = "s5546", text = "Repair the broken glyph.", trackerValue = 11 },
    {
      id = "s5547",
      highlights = {
        { coords = { 1037, 1770, 0 }, kind = "tile" },
      },
      text = "Stand on the nearby skull Platform.",
      trackerValue = 12,
    },
    {
      id = "s5548",
      highlights = {
        { coords = { 1037, 1786, 0 }, kind = "tile" },
      },
      text = "After the dialogue, manage the Well of Souls.",
      trackerValue = 13,
    },
    {
      id = "s5549",
      text = "Select the Conjure Skeleton Warrior talent at the *bottom of the interface*.",
      trackerValue = 14,
    },
    { id = "s5550", text = "Wield the Death guard that Sostratus gives you.", trackerValue = 15 },
    {
      id = "s5551",
      text = "Kill the nearby Ghost troll brute and Ghost troll lout.",
      trackerValue = 16,
    },
    {
      id = "s5552",
      highlights = {
        { coords = { 1037, 1786, 0 }, kind = "tile" },
      },
      text = "Interact with the Well of Souls again, and unlock the Conjure Skeleton Warrior talent.",
      trackerValue = 17,
    },
    {
      id = "s5553",
      highlights = {
        { id = 2713, coords = { 1034, 1763, 0 }, kind = "npc", name = "Malignius Mortifer" },
      },
      text = "Speak to Malignius Mortifer.",
      trackerValue = 18,
    },
    { id = "s16975", text = "Quest complete!", trackerValue = 19 },
  },
  spec = "1.0",
}
