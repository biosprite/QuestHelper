return {
  id = "elementalworkshopiv",
  title = "Elemental Workshop IV",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Crafting", level = 41, text = "41 Crafting" },
      { skill = "Defence", level = 40, text = "40 Defence" },
      { skill = "Runecrafting", level = 39, text = "39 Runecrafting" },
      { skill = "Smithing", level = 42, text = "42 Smithing" },
      { skill = "Thieving", level = 39, text = "39 Thieving" },
    },
    quests = {
      { title = "Elemental Workshop III" },
      { title = "Elemental Workshop II" },
      { title = "Elemental Workshop I" },
    },
  },
  itemsRequired = {
    {
      name = "About 5 each of water, earth, air and fire runes. (Only 1 of each will be used in the final riddle)",
    },
    { id = 946, name = "A knife (knife on your tool belt won't work; can be obtained during quest)" },
    {
      name = "2 pieces of elemental ore to complete the quest, or 7 if you want the full chaos equipment set (obtainable during the quest)",
    },
    {
      name = "8 pieces of coal (or 28 for the full set of chaos equipment; must be carried and cannot be noted or stored in an ore box)",
    },
  },
  recommended = {
    items = {
      {
        name = "Super restores to help replenish drained Runecrafting and Thieving stats (not needed to finish the quest; only necessary if making multiple set pieces)",
      },
    },
  },
  enemies = {
    { name = "2 earth elementals (level 44) (for making the bars)" },
  },
  rewards = {
    other = { "9,000 Crafting XP", "7,500 Runecrafting XP", "50 coal", "Ability to make and equip elemental cosmic and chaos equipment" },
  },
  steps = {
    {
      id = "s2745",
      dialog = { "[Accept Quest]" },
      text = "Search the north bookcase on the 1st floor^([US]) of the Sorcerer's Tower to find a notched book. (Chat OK)",
      trackerValue = 0,
    },
    { id = "s2746", text = "Read the book completely.", trackerValue = 1 },
    {
      id = "s2747",
      text = "Pick up the knife next to you in the Sorcerer's Tower then head to the anvil near the bank in Seers' Village.",
      trackerValue = 2,
    },
    {
      id = "s2748",
      highlights = {
        { coords = { 2710, 3492, 0 }, kind = "tile" },
      },
      text = "Use a knife on the whetstone in the building of the Elemental Workshop, west of the bank, to receive a keyblade.",
      trackerValue = 3,
    },
    {
      id = "s2749",
      info = { "Optional: Make 5 more if you want a full set." },
      text = "Make 2 primed bars in the same way you did in the previous Elemental Workshop quests.",
      trackerValue = 4,
    },
    { id = "s2750", text = "Head to the basement.", trackerValue = 5 },
    {
      id = "s2751",
      highlights = {
        { coords = { 1947, 5128, 0 }, kind = "tile" },
        { coords = { 1948, 5128, 0 }, kind = "tile" },
      },
      text = "Use the keyblade on the southern door.",
      trackerValue = 6,
    },
    {
      id = "s2752",
      highlights = {
        { coords = { 4126, 5559, 0 }, kind = "tile" },
        { coords = { 4126, 5558, 0 }, kind = "tile" },
      },
      text = "Head through the door and east to the pillar room. (dismiss any followers)",
      trackerValue = 7,
    },
    {
      id = "s2753",
      highlights = {
        { coords = { 4134, 5560, 0 }, kind = "tile" },
        { coords = { 4137, 5560, 0 }, kind = "tile" },
        { coords = { 4130, 5556, 0 }, kind = "tile" },
        { coords = { 4130, 5553, 0 }, kind = "tile" },
      },
      info = {
        "Place the runes into the correct emitter locations.",
        "Operate the control panel south-east.",
        "Rotate the pillars using the controls interface.",
        "Pressing the circle on the control interface grid rotates the pillar.",
        'Press "Power Up".',
      },
      text = "First puzzle solution in Additional Information.",
      trackerValue = 8,
    },
    {
      id = "s2754",
      highlights = {
        { coords = { 4145, 5545, 0 }, kind = "tile" },
      },
      text = "Operate the control panel south-east",
      trackerValue = 9,
    },
    {
      id = "s2755",
      text = "Solve the second puzzle and third puzzle with the images at this step.",
      trackerValue = 10,
    },
    {
      id = "s2756",
      text = "Adjust the height of the emitters using the same Control Panel",
      trackerValue = 11,
    },
    {
      id = "s2757",
      text = "Operate the draining machine in the south-east corner of the room.",
      trackerValue = 12,
    },
    {
      id = "s2758",
      text = "After the cutscene, use a primed bar on the Machine directly south of the control panel.",
      trackerValue = 13,
    },
    { id = "s2759", text = "Correct the pillar that has changed position.", trackerValue = 14 },
    { id = "s2760", text = "Power up the control panel again.", trackerValue = 15 },
    {
      id = "s2761",
      info = { "You might need to drink a dose of restoration potion (operating this machine drains your runecrafting level)" },
      text = "Operate the draining machine.",
      trackerValue = 16,
    },
    { id = "s2762", text = "Take the cosmic bar.", trackerValue = 17 },
    {
      id = "s2763",
      text = "Head upstairs to the workbench to make cosmic gloves. You can log out and log back in to quickly be placed back in the first room of the Elemental Workshop.",
      trackerValue = 18,
    },
    {
      id = "s2764",
      text = "Head back downstairs into the newly-opened chaos room.",
      trackerValue = 19,
    },
    {
      id = "s2765",
      text = "Take the Shabby book from the table in the north-west corner. Read it and keep it in your inventory during the quest.",
      trackerValue = 20,
    },
    {
      id = "s2766",
      text = "Operate the CPU (using the 6 levers) and input the following commands in the following order. The Commands for the inputs are in the Additional Information sections of the steps.",
      trackerValue = 21,
    },
    {
      id = "s2767",
      info = {
        'The first command will need to be aligned with the left side of the belt. Once in place, push the cube down the belt using the lever to "input" the first command',
        'The second command will need to be aligned with the right side of the belt. Once in place, push the cube down the belt using the lever to "input" the second command',
      },
      text = "Make the automaton move cubes from shelves/belt by moving the cubes on the conveyor belt into the CPU (instruction cubes on belt are labelled get/put/break)",
      trackerValue = 22,
    },
    { id = "s2768", text = "Get + Nature (grabs cube from shelf)", trackerValue = 23 },
    {
      id = "s2769",
      text = "Put + Mind (this puts whatever he is holding onto the machine)",
      trackerValue = 24,
    },
    {
      id = "s2770",
      info = { "Get + Cosmic", "Put + Mind" },
      text = "Put the cube with the fire rune on it onto the conveyor belt.",
      trackerValue = 25,
    },
    {
      id = "s2771",
      info = { "Break + Law", "Get + Fire", "Put + Water" },
      text = "Put a blank token on the workbench.",
      trackerValue = 26,
    },
    { id = "s2772", text = "Carve the token using a chisel and hammer.", trackerValue = 27 },
    {
      id = "s2773",
      text = "Take the new astral token and use it on the broken astral token to replace it.",
      trackerValue = 28,
    },
    {
      id = "s2774",
      info = { "Get + Body", "Put + Mind" },
      text = "Put the cube with the astral rune on it onto the conveyor belt.",
      trackerValue = 29,
    },
    {
      id = "s2775",
      info = { "Get + Astral", "Put + Mind" },
      text = "Put the cube with the earth rune on it onto the conveyor belt.",
      trackerValue = 30,
    },
    {
      id = "s2776",
      info = { "Break + Earth", "Operate + Chaos" },
      text = "This instructs Da-Vi to break the second wall, then turn the chaos machine on.",
      trackerValue = 31,
    },
    { id = "s2777", text = "Equip your cosmic gloves.", trackerValue = 32 },
    { id = "s2778", text = "Use a primed bar on the machine table.", trackerValue = 33 },
    {
      id = "s2779",
      info = {
        "Requires level 39 thieving. Use Super restore if needed.",
        'If it says "machine unpowered" input "Operate+Chaos" again then try again.',
      },
      text = "Operate the draining machine (drains thieving level).",
      trackerValue = 34,
    },
    {
      id = "s2780",
      info = { "Optional: repeat the last 3 steps for each primed bar if you want to make more chaos pieces." },
      text = "Take the chaos bar.",
      trackerValue = 35,
    },
    {
      id = "s2781",
      text = "Head upstairs to a workbench to make chaos boots. Lobbying will automatically put you right next to the anvil.",
      trackerValue = 36,
    },
    { id = "s2782", text = "Quest complete!", trackerValue = 37 },
  },
  spec = "1.0",
}
