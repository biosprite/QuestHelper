return {
  id = "catapultconstruction",
  title = "Catapult Construction",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Construction", level = 44, text = "44 Construction" },
      { skill = "Fletching", level = 42, text = "42 Fletching" },
    },
    quests = {
      { title = "Regicide" },
      { title = "Underground Pass" },
      { title = "Biohazard" },
      { title = "Plague City" },
    },
    other = {
      { text = "30 Smithing (to smith mithril nails)" },
      { text = "60 Woodcutting (to cut Mahogany trees)" },
    },
  },
  itemsRequired = {
    { id = 4822, name = "90 mithril nails (or better)" },
    { id = 8782, name = "10 mahogany planks (protean planks will not work)" },
  },
  recommended = {
    items = {
      { name = "Access to the Tirannwn lodestone" },
      { id = 11126, name = "A charged amulet of glory or combat bracelet" },
      {
        name = "An arc journal for teleport outside the pub in Port Sarim and Thaki the delivery dwarf",
      },
      { name = "Some food and antipoison" },
    },
  },
  rewards = {
    other = {
      "15,000 Construction XP",
      "5,000 Fletching XP",
      "30 teak planks, 2,000 coins",
      "Adamant halberd",
      "Increased damage when using Castle Wars catapults",
    },
  },
  steps = {
    {
      id = "s1100",
      dialog = {
        "[Accept Quest]",
        "I guess you're going to get fired, then.",
        "What do you suggest?",
        "Alright, I'll go and speak to General Hining.",
      },
      highlights = {
        { id = 1200, coords = { 2178, 3183, 0 }, kind = "npc", name = "Tyras Guard" },
      },
      text = "North of the Tyras camp, talk to the Tyras guard next to the catapult. (Chat OK-1-1-1)",
      trackerValue = 0,
    },
    {
      id = "s1101",
      dialog = {
        "So, the Tyras Camp catapult is broken?",
        "Perhaps I can help to repair it?",
        "General, I believe I can be of service to you.",
      },
      highlights = {
        { id = 7121, coords = { 2186, 3150, 0 }, kind = "npc", name = "General Hining" },
      },
      text = "Talk to General Hining in Tyras Camp. (Chat 1-1-2)",
      trackerValue = 1,
    },
    {
      id = "s1102",
      highlights = {
        { id = 7118, coords = { 2179, 3200, 0 }, kind = "npc", name = "Catapult engineer" },
        { coords = { 2208, 3203, 0 }, kind = "tile" },
        { coords = { 2180, 3210, 0 }, kind = "tile" },
        { coords = { 2253, 3150, 0 }, kind = "tile" },
      },
      text = "Teleport to the Tirannwn (lodestone: Tirannwn) lodestone, then take the north-western path, cross the leaves trap, and then the sticks trap (south west of the log crossing shortcut) to find the Catapult engineer.",
      trackerValue = 2,
    },
    {
      id = "s1103",
      dialog = { "General Hining asked me to find you.", "I'm quite an experienced carpenter." },
      highlights = {
        { id = 7118, coords = { 2186, 3202, 0 }, kind = "npc", name = "Catapult engineer" },
      },
      text = "Talk to the Catapult engineer for schematics. (Chat 3-2)",
      trackerValue = 3,
    },
    {
      id = "s1104",
      dialog = { "Make the repair parts." },
      text = "Read the schematics. (Chat 3)",
      trackerValue = 4,
    },
    {
      id = "s1105",
      dialog = { "Can I read the letter?" },
      highlights = {
        { id = 7118, coords = { 2186, 3202, 0 }, kind = "npc", name = "Catapult engineer" },
      },
      text = "Talk to the engineer again. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s1106",
      dialog = { "Can I have the metal parts for the Tyras Camp catapult please?" },
      highlights = {
        { id = 1841, coords = { 3021, 3453, 0 }, kind = "npc", name = "Rolad" },
      },
      text = "Talk to Rolad at the Dwarven Mine camp, south of Ice Mountain. (North-east of Falador (lodestone: Falador) lodestone) (Chat 2)",
      trackerValue = 6,
    },
    {
      id = "s1107",
      dialog = { "You're right, I'm not a sailor." },
      highlights = {
        { id = 7115, coords = { 3050, 3259, 0 }, kind = "npc", name = "Thaki the delivery dwarf" },
      },
      text = "Talk to Thaki inside Port Sarim's pub. (Chat 2)",
      trackerValue = 7,
    },
    {
      id = "s1108",
      highlights = {
        { id = 7116, coords = { 3054, 3254, 0 }, kind = "npc", name = "Drunken sailor" },
      },
      text = "Search the drunken sailor outside.",
      trackerValue = 8,
    },
    {
      id = "s1109",
      highlights = {
        { id = 7115, coords = { 3050, 3259, 0 }, kind = "npc", name = "Thaki the delivery dwarf" },
      },
      text = "Wear the sailor's hat and talk to Thaki again.",
      trackerValue = 9,
    },
    {
      id = "s1110",
      highlights = {
        { id = 1200, coords = { 2178, 3183, 0 }, kind = "npc", name = "Tyras guard" },
      },
      text = "Return to the catapult north of the Tyras Camp and talk to the guard.",
      trackerValue = 10,
    },
    {
      id = "s1111",
      text = "Copy the solution at this step. Use the big buttons to swap sides.",
      trackerValue = 11,
    },
    {
      id = "s1112",
      dialog = { "Yes, I'll have a go." },
      highlights = {
        { id = 1200, coords = { 2178, 3183, 0 }, kind = "npc", name = "Tyras guard" },
      },
      text = "Talk to the guard. (Chat 1)",
      trackerValue = 12,
    },
    {
      id = "s1113",
      highlights = {
        { coords = { 2200, 3185, 0 }, kind = "tile" },
        { coords = { 2205, 3189, 0 }, kind = "tile" },
        { coords = { 2207, 3183, 0 }, kind = "tile" },
      },
      text = "Shoot the middle rock - 0/6 green bars on Counterweight. Move the catapult left or right so the arrow at the bottom middle aligns with the target rock.",
      trackerValue = 13,
    },
    { id = "s1114", text = "Left rock - 5/6 green bars on Counterweight.", trackerValue = 14 },
    { id = "s1115", text = "Right rock - 6/6 green bars on Counterweight.", trackerValue = 15 },
    {
      id = "s15546",
      highlights = {
        { id = 1200, coords = { 2178, 3183, 0 }, kind = "npc", name = "Tyras guard" },
      },
      text = "Talk to the guard again.",
      trackerValue = 16,
    },
    { id = "s15547", text = "Quest complete!", trackerValue = 17 },
  },
  spec = "1.0",
}
