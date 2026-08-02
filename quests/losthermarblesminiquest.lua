return {
  id = "losthermarblesminiquest",
  title = "Lost Her Marbles (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Thieving", level = 41, text = "41 Thieving" },
    },
    quests = {
      { title = "From Tiny Acorns (miniquest)" },
      { title = "Buyers and Cellars" },
    },
  },
  recommended = {
    items = {
      {
        name = "Ardougne cloak, gloves of silence, and food for players with low Thieving and Constitution levels",
      },
      {
        name = "Method for travelling to Draynor Village (e.g. Draynor lodestone or charged amulet of glory)",
      },
      { name = "Method for travelling to Varrock (e.g. Varrock lodestone or Varrock Teleport)" },
      { name = "Method for travelling to Lumbridge (e.g. Lumbridge lodestone or Lumbridge Teleport)" },
      {
        name = "Featherfingered necklace to avoid being stunned and damaged when caught pickpocketing",
      },
    },
  },
  rewards = {
    other = {
      "5,000 Thieving XP (plus 4,800 Thieving XP for turning in the flame fragments)",
      "Improved loot from pickpocketing NPCs up to level 40 Thieving",
      "Access to Dodgy Derek's Dirty Deals store",
      "Access to wall safes",
    },
  },
  steps = {
    {
      id = "s11841",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 11274, coords = { 4759, 5903, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Talk to Darren Lightfinger. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11842",
      info = {
        "Maximum 6 per type of NPC",
        "You only need to pickpocket 6 different NPCs and only need 2 fragments from the final type of NPC you choose to steal from",
      },
      text = "Collect a total of 32 flame fragments from any of the NPCs Table at this step{{table|border:#5a4a3a|hbg:#2a2318|htx:#c4a87a|ebg:#1e1a14|obg:#2a2318|NPC's|Locations||Citizens (men and women)|Lumbridge Market, and Al Kharid, at the marketplace.||H.A.M. members|Lockpick the trapdoor in the Lumbridge forest northwest of the Lumbridge Castle.||Farmers|Lumbridge, in the chicken pen area east of the river.[a 1]||Master Farmers|Draynor Village, roaming in the marketplace; Lumbridge near the vegetable stall.[a 1]||Warriors|Al Kharid, in the palace courtyard.||Guards|Varrock, near south and west entrances or palace courtyard.[a 1]||Rogues|Rogues' Castle, use teleport obelisks in the Wilderness.||Cave goblins|Dorgesh-Kaan, roaming in the centre of the marketplace.}}",
      trackerValue = 1,
    },
    {
      id = "s11843",
      highlights = {
        { id = 11274, coords = { 4759, 5903, 0 }, kind = "npc", name = "Darren Lightfinger" },
      },
      text = "Return to Darren Lightfinger.",
      trackerValue = 2,
    },
    {
      id = "s11844",
      dialog = { ". I've had some success tracking down flame fragments." },
      highlights = {
        { id = 11274, coords = { 4759, 5903, 0 }, kind = "npc", name = "Darren Lightfinger" },
        { id = 11280, coords = { 4761, 5904, 0 }, kind = "npc", name = "Chief Thief Robin" },
      },
      text = "Talk to Darren (Chat 3). Talk to Robin to collect your loot.",
      trackerValue = 3,
    },
    { id = "s11845", text = "Repeat 4 times in total.", trackerValue = 4 },
    { id = "s11846", text = "Miniquest Complete!", trackerValue = 5 },
  },
  spec = "1.0",
}
