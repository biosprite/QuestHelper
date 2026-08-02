return {
  id = "toktzketdill",
  title = "TokTz-Ket-Dill",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 50, text = "50 Construction" },
      { skill = "Crafting", level = 43, text = "43 Crafting" },
      { skill = "Mining", level = 40, text = "40 Mining" },
      { skill = "Strength", level = 45, text = "45 Strength" },
    },
    quests = {
      { title = "TokTz-Ket-Dill" },
    },
  },
  itemsRequired = {
    { id = 45521, name = "Adamant pickaxe or better" },
    { id = 48071, name = "17 blocks of stone" },
    { id = 8778, name = "14 oak planks" },
    { name = "Runes for water spells and a magic main hand weapon" },
    { name = "Ranged weapon that can shoot 5 tiles+ away" },
    { name = "Ammo for your ranged weapon" },
    { name = "A melee weapon" },
  },
  recommended = {
    items = {
      { name = "Food for the final fight" },
      { name = "Varrock armour for mining the obsidian" },
      { name = "Transportation to Varrock for quick access to the palace library" },
      { name = "TokKul-Zo for quick teleportation around TzHaar City" },
    },
  },
  rewards = {
    other = {
      "5,000 Attack XP",
      "5,000 Strength XP",
      "10,000 Crafting XP",
      "15,000 Mining XP",
      "20,000 Construction XP",
      "Access to the TzHaar mine and ability to mine stone slabs",
      "Invitation to a production of the TokTz-Ket-Ek-Mack opera",
    },
  },
  steps = {
    {
      id = "s10100",
      dialog = { "What has happened here?", "[Accept Quest]" },
      highlights = {
        { id = 27637, coords = { 4750, 5115, 0 }, kind = "npc", name = "TzHaar-Xil-Tog" },
      },
      text = "After entering the TzHaar City, go east as far as possible along the southern wall, then directly north. Speak to one of the three guards. (Chat 1-OK)",
      trackerValue = 0,
    },
    {
      id = "s10101",
      dialog = { "I was told to talk to you" },
      highlights = {
        { id = 7749, coords = { 4739, 5068, 0 }, kind = "npc", name = "TzHaar-Ket-Grol" },
      },
      text = "Talk to TzHaar-Ket-Grol south-west, at the crack in the wall. (Chat 1)",
      trackerValue = 1,
    },
    {
      id = "s10102",
      highlights = {
        { coords = { 4622, 5168, 0 }, kind = "tile" },
      },
      text = "Enter the tunnel to the library north-west of the Main Plaza.",
      trackerValue = 2,
    },
    {
      id = "s10103",
      dialog = { "I need help with the TzHaar language." },
      highlights = {
        { id = 7752, coords = { 4431, 5095, 0 }, kind = "npc", name = "TzHaar-Mej-Lor" },
      },
      text = "Speak to TzHaar-Mej-Lor. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s10104",
      dialog = { "I have a question about the TzHaar language." },
      highlights = {
        { id = 20835, coords = { 1885, 5613, 0 }, kind = "npc", name = "Reldo" },
      },
      text = "Talk to Reldo in the Varrock library about TzHaar language. (Chat 3)",
      trackerValue = 4,
    },
    {
      id = "s10105",
      highlights = {
        { coords = { 3206, 3492, 0 }, kind = "tile" },
      },
      text = "Search the second bookcase from the south on the west wall.",
      trackerValue = 5,
    },
    {
      id = "s10106",
      text = "Read the stone tablet and the TzHaar Tourist Guide along with the note inside.",
      trackerValue = 6,
    },
    {
      id = "s10107",
      dialog = { "I know what to bring now.", "A pickaxe.", "Oak planks.", "Blocks of stone." },
      highlights = {
        { id = 7749, coords = { 4739, 5068, 0 }, kind = "npc", name = "TzHaar-Ket-Grol" },
      },
      text = "Return to TzHaar-Ket-Grol. (Chat 1-5-5-4)",
      trackerValue = 7,
    },
    {
      id = "s10108",
      highlights = {
        { id = 7750, coords = { 4763, 5064, 0 }, kind = "npc", name = "TzHaar-Ket-Rok" },
      },
      text = "Go east, talk to TzHaar-Ket-Rok for permission to enter. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s10109",
      dialog = { "Can you teach me magma mining?", "But it's very important!", "We should change the plot.", "The humans started it." },
      highlights = {
        { id = 7757, coords = { 4793, 5075, 0 }, kind = "npc", name = "TzHaar-Hur-Brekt" },
        { coords = { 4767, 5064, 0 }, kind = "tile" },
      },
      text = "Enter the mine directly east and speak with TzHaar-Hur-Brekt on the east side (Chat 2-1), then talk again. (Chat 2-3)",
      trackerValue = 9,
    },
    {
      id = "s10110",
      dialog = { "How can I make the story better?", "TzHaar who gets assaulted in its home is TzHaar-Hur.", "That was it." },
      text = "Speak to TzHaar-Hur-Klag on the west wall. (Chat 3-2-4)",
      trackerValue = 10,
    },
    {
      id = "s10111",
      dialog = { "How can I make the story better?", "One is a TzHaar-Mej who is aware of the situation.", "That was it." },
      highlights = {
        { id = 7763, coords = { 4776, 5079, 0 }, kind = "npc", name = "TzHaar-Mej-Kol" },
      },
      text = "Speak to TzHaar-Mej-Kol, just north. (Chat 3-2-4)",
      trackerValue = 11,
    },
    {
      id = "s10112",
      dialog = { "How can I make the story better?", "The criminal could be a TzHaar-Xil." },
      highlights = {
        { id = 7761, coords = { 4791, 5065, 0 }, kind = "npc", name = "TzHaar-Xil-Mor" },
      },
      text = "Speak to TzHaar-Xil-Mor, south-east in the mine. (Chat 3-1)",
      trackerValue = 12,
    },
    {
      id = "s10113",
      dialog = { "We should decide an ending.", "The criminal's plans are foiled." },
      highlights = {
        { id = 7757, coords = { 4793, 5075, 0 }, kind = "npc", name = "TzHaar-Hur-Brekt" },
      },
      text = "Speak to TzHaar-Hur-Brekt. (Chat 1-1)",
      trackerValue = 13,
    },
    {
      id = "s10114",
      dialog = { "How can I make the story better?", "The plans aren't always foiled." },
      highlights = {
        { id = 7761, coords = { 4791, 5065, 0 }, kind = "npc", name = "TzHaar-Xil-Mor" },
      },
      text = "Speak to TzHaar-Xil-Mor. (Chat 3-2)",
      trackerValue = 14,
    },
    {
      id = "s10115",
      dialog = { "They are all happy with the plot." },
      highlights = {
        { id = 7757, coords = { 4793, 5075, 0 }, kind = "npc", name = "TzHaar-Hur-Brekt" },
      },
      text = "Speak to TzHaar-Hur-Brekt. (Chat 3)",
      trackerValue = 15,
    },
    {
      id = "s10116",
      dialog = {
        "You will play the role...",
        "...JalYt-Jenny",
        "What do you think of your current role?",
        "We should modify your current role.",
        "No, we can't have that.",
        "That was it.",
      },
      highlights = {
        { id = 7759, coords = { 4782, 5061, 0 }, kind = "npc", name = "TzHaar-Ket-Jok" },
      },
      text = "Speak with TzHaar-Ket-Jok, south-west in the mine. (Chat 1-3-2-3-2-4)",
      trackerValue = 16,
    },
    {
      id = "s10117",
      dialog = { "You will play the role...", "...TokTz-Ket-Ek-Mack.", "What do you think of your current role?", "That was it." },
      highlights = {
        { id = 7761, coords = { 4791, 5065, 0 }, kind = "npc", name = "TzHaar-Xil-Mor" },
      },
      text = "Speak with TzHaar-Xil-Mor. (Chat 1-1-2-4)",
      trackerValue = 17,
    },
    {
      id = "s10118",
      dialog = {
        "You will play the role...",
        "...TzHaar-Hur.",
        "What do you think of your current role?",
        "We should modify your current role.",
        "Eh, I guess so.",
        "That was it.",
      },
      highlights = {
        { id = 7765, coords = { 4776, 5076, 0 }, kind = "npc", name = "TzHaar-Hur-Klag" },
      },
      text = "Speak with TzHaar-Hur-Klag. (Chat 1-4-2-3-1-4)",
      trackerValue = 18,
    },
    {
      id = "s10119",
      dialog = { "You will play the role...", "...KetKul-Schmul.", "We should modify your current role.", "That was it." },
      highlights = {
        { id = 7763, coords = { 4776, 5079, 0 }, kind = "npc", name = "TzHaar-Mej-Kol" },
      },
      text = "Speak with TzHaar-Mej-Kol. (Chat 1-2-3-4)",
      trackerValue = 19,
    },
    {
      id = "s10120",
      dialog = { "Yes, all roles have been given out." },
      highlights = {
        { id = 7757, coords = { 4793, 5075, 0 }, kind = "npc", name = "TzHaar-Hur-Brekt" },
      },
      text = "Finally speak to TzHaar-Hur-Brekt. (Chat 2)",
      trackerValue = 20,
    },
    {
      id = "s10121",
      highlights = {
        { coords = { 4796, 5074, 0 }, kind = "tile" },
      },
      info = {
        "You will need to make 17 stone pillars in total, but not all at once as there isn't enough space for 17 pillars and 14 planks.",
        "bank at Fight Cauldron or the Main Plaza if needed",
      },
      text = "Mine the obsidian walls and craft 4 pillars for the first cave section.",
      trackerValue = 21,
    },
    {
      id = "s10122",
      dialog = { "Can you treat these oak planks for me?", "Here you go." },
      highlights = {
        { id = 7748, coords = { 4752, 5114, 0 }, kind = "npc", name = "TzHaar-Hur-Frok" },
      },
      text = "Go to the quest start location and have your planks treated by the small TzHaar-Hur-Frok. (Chat 1-1).",
      trackerValue = 22,
    },
    {
      id = "s10123",
      highlights = {
        { coords = { 4738, 5065, 0 }, kind = "tile" },
      },
      text = "Enter the crack in the south wall by TzHaar-Ket-Grol.",
      trackerValue = 23,
    },
    {
      id = "s10124",
      info = {
        'If the examine info for a cave-in says "The damage in this location is bad / isn\'t too badly damaged", use a plank on it.',
        'If the examine info for a cave-in says "The damage in this location is very bad/badly damaged/very badly damaged", use a pillar on it. You cannot walk through these, and must place them from 1 tile away. Don\'t accidentally block yourself off with them, or you will need to push them over and get more pillars.',
        "If you run out of pillars, you can simply lobby and you'll end up outside of the cave, near the mine. You can then return to where you left off.",
        "Using the wrong pillar causes minor damage, but you lose the item",
      },
      text = "Some sections of the walls have caved-in (shown as red corridor sections on the minimap) and some sections of the ceiling have caved-in (shown as piles of rubble, as well as pale brown shapes on the minimap).",
      trackerValue = 24,
    },
    {
      id = "s10125",
      info = { "Reminder:", "Not Bad, Bad, Not Badly -> Plank", "Badly, Very Bad, Very Badly -> Pillar" },
      text = "Cave 1 of 3: Fix all the cave-ins, mine the blocked tunnel and proceed to the next checkpoint.",
      trackerValue = 25,
    },
    {
      id = "s10126",
      info = {
        "Reminder:",
        "Not Bad, Bad, Not Badly -> Plank",
        "Badly, Very Bad, Very Badly -> Pillar",
        "Relog to quickly get out and go mine more pillars",
      },
      text = "Cave 2 of 3: Fix all the cave-ins, mine the blocked tunnel and proceed to the next checkpoint. The fire monster can only be harmed by water spells.",
      trackerValue = 26,
    },
    {
      id = "s10127",
      info = {
        "Reminder:",
        "Not Bad, Bad, Not Badly -> Plank",
        "Badly, Very Bad, Very Badly -> Pillar",
        "Relog to quickly get out and go mine more pillars",
        "The fire monster can only be harmed by water spells.",
      },
      text = "Cave 3 of 3: Fix all the cave-ins, mine the blocked tunnel and proceed to the next checkpoint. The two lava monsters can only be harmed by ranged weapons with an attack range of 5 spaces or higher.",
      trackerValue = 27,
    },
    {
      id = "s10128",
      dialog = { "Yes." },
      info = {
        "You can mine the entrance south to be able toget back from the quest start more quickly",
        "If you die, your gravestone will appear in the chamber with the trapped TzHaar-Hurs, outside the tunnel to the TokTz-Ket-Dill.",
      },
      text = "Once you are ready to fight the TokTz-Ket-Dill, enter the tunnel to the north. (Chat 1)",
      trackerValue = 28,
    },
    {
      id = "s10129",
      info = { "Do not use prayers until the shell is broken." },
      text = "Kill the TokTz-Ket-Dill.",
      trackerValue = 29,
    },
    {
      id = "s10130",
      highlights = {
        { id = 7748, coords = { 4752, 5114, 0 }, kind = "npc", name = "TzHaar-Hur-Frok" },
      },
      text = "After killing the TokTz-Ket-Dill, exit to the north, head south out of the caves, and then talk to any of the three TzHaar to finish the quest.",
      trackerValue = 30,
    },
    { id = "s10131", text = "Quest Complete!", trackerValue = 31 },
  },
  spec = "1.0",
}
