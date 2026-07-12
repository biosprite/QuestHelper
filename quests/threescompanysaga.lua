return {
  id = "threescompanysaga",
  title = "Three's Company (saga)",
  members = false,
  questPoints = 0,
  requirements = {
    skills = {
      { skill = "Dungeoneering", level = 6, text = "6 Dungeoneering" }
    },
    other = {
      { text = "Find and free Skaldrun from the frozen floors in Daemonheim" }
    }
  },
  recommended = {
    items = {
      { name = "30 Attack" },
      { name = "30 Magic" },
      { name = "30 Range" }
    }
  },
  enemies = {
    { name = "Wolves (level 35)" },
    { name = "Bandit Warriors (level 35)" },
    { name = "Bandit Rangers (level 35)" },
    { name = "Mysterious Shades (level 35)" },
    { name = "2 Arctic Bears (level 35)" },
    { name = "Carn (level 38)" }
  },
  rewards = { other = { "Dungeoneering XP (saga completion)", "Access to saga replays from Skaldrun" } },
  steps = {
    {
      id = "s11384",
      dialog = { "Yes", "Tell me a story" },
      info = { "Use the Ring of kinship to teleport to Daemonheim", "You need to bank everything, including the Ring of kinship" },
      text = "Talk to Skaldrun and ask him to tell you a story. (Chat 1-1) Select the correct saga and press Play",
      trackerValue = 0
    },
    {
      id = "s11385",
      info = { "You can *right-click* Switch or select the portrait to change the character controlled." },
      text = "Control Ariane, pick up the dusk eels from the tables.",
      trackerValue = 1
    },
    {
      id = "s11386",
      text = "As Ariane, enter the south door, kill all the enemies and pick up the dusk eels.",
      trackerValue = 2
    },
    {
      id = "s11387",
      info = { "They're used for *unabridged *rewards" },
      text = "Pick up the gold charm and heim crabs but do not eat them.",
      trackerValue = 3
    },
    {
      id = "s11388",
      text = "Control Sir Owen and check the rocky debris for a novite ore.",
      trackerValue = 4
    },
    { id = "s11389", text = "Enter the south door.", trackerValue = 5 },
    {
      id = "s11390",
      info = { "The puzzle is different for everyone and every time.", "You can slide diagonally." },
      text = "Control Ozan and unlock the door by stepping on each of the 4 pressure plates.",
      trackerValue = 6
    },
    { id = "s11391", text = "Enter the east door.", trackerValue = 7 },
    {
      id = "s11392",
      text = "Quickly switch to Ariane once in the next room and kill all the enemies.",
      trackerValue = 8
    },
    {
      id = "s11393",
      dialog = { "Yes" },
      text = "As Ariane, make a cub skinweaver by summoning the summoning obelisk. (Chat 1)",
      trackerValue = 9
    },
    { id = "s11394", text = "As Ariane, talk to the cub skinweaver.", trackerValue = 10 },
    { id = "s11395", text = "Enter the east door.", trackerValue = 11 },
    {
      id = "s11396",
      info = { "You can *right click* force to flip individual tiles at the cost of life points" },
      text = "As Ariane, flip all tiles until all yellow or green.",
      trackerValue = 12
    },
    {
      id = "s11397",
      text = "As Ariane, enter the north door, quickly pick up the green rectangle key, and exit the room.",
      trackerValue = 13
    },
    {
      id = "s11398",
      text = "Switch to Ozan and return to the starting room without teleporting (west, west, north, north).",
      trackerValue = 14
    },
    { id = "s11399", text = "Switch to Ariane.", trackerValue = 15 },
    { id = "s11400", text = "Unlock the green rectangle door and enter.", trackerValue = 16 },
    {
      id = "s11401",
      dialog = { "Ozan", "Owen" },
      text = "\"Wait\" on each of the pressure pads for Owen and Ozan. (Chat 1) (Chat 2)",
      trackerValue = 17
    },
    { id = "s11402", text = "Imbue energy on the south door.", trackerValue = 18 },
    { id = "s11403", text = "Take the crimson triangle key.", trackerValue = 19 },
    {
      id = "s11404",
      text = "*Right-click* \"Get-premonition\" on any strange crystal.",
      trackerValue = 20
    },
    {
      id = "s11405",
      text = "Touch the following crystals in order: South red (Easternmost of the Southern pair)",
      trackerValue = 21
    },
    { id = "s11406", text = "2× West blue (Northernmost of Western pair)", trackerValue = 22 },
    { id = "s11407", text = "North green (Westernmost of Northern pair)", trackerValue = 23 },
    { id = "s11408", text = "West green (Southernmost of Western pair)", trackerValue = 24 },
    { id = "s11409", text = "South yellow (Westernmost of Southern pair)", trackerValue = 25 },
    { id = "s11410", text = "Enter the north door.", trackerValue = 26 },
    {
      id = "s11411",
      text = "*Right-click* call Owen and Ozan to walk them off the pressure plates.",
      trackerValue = 27
    },
    { id = "s11412", text = "Enter the west door.", trackerValue = 28 },
    {
      id = "s11413",
      text = "As Ariane, unlock the crimson triangle door and enter it.",
      trackerValue = 29
    },
    {
      id = "s11414",
      text = "As Ariane, kill all the enemies and pick up the dusk eels.",
      trackerValue = 30
    },
    { id = "s11415", text = "Control Ozan, and enter the east door.", trackerValue = 31 },
    {
      id = "s11416",
      dialog = { "[Charm] What are you guarding?", "Isn't guarding a door in these dungeons a little...redundant?", "Who put you up to guarding the door?", "Why are you bothering to guard it?" },
      text = "As Ozan, talk to the guard. (Chat 1-2-1-2)",
      trackerValue = 32
    },
    { id = "s11417", text = "Enter the east door.", trackerValue = 33 },
    {
      id = "s11418",
      info = { "The four southern statues should match the position of the statues in the north.", "You can also* right-click* pull", "You can ask the others to Wait in the middle, but remember to call them when done" },
      text = "Control Owen and push the statues into place.",
      trackerValue = 34
    },
    {
      id = "s11419",
      text = "Enter the east door and pick up the fractite pickaxe and exit the room.",
      trackerValue = 35
    },
    {
      id = "s11420",
      text = "Return west to the guard room and mine the zephyrium rock hidden behind the northwest pillar.",
      trackerValue = 36
    },
    { id = "s11421", text = "Return east to the statue room.", trackerValue = 37 },
    { id = "s11422", text = "Control Ozan and enter the northern door.", trackerValue = 38 },
    {
      id = "s11423",
      text = "Proceed through the traps (Ozan will dodge them all) and investigate the broken longsword.",
      trackerValue = 39
    },
    { id = "s11424", text = "Control Ariane and return to the previous room.", trackerValue = 40 },
    {
      id = "s11425",
      text = "Enter the southern door, kill the enemies and pick up the dusk eel.",
      trackerValue = 41
    },
    {
      id = "s11426",
      text = "Enter the east door and pick up the gold crescent key.",
      trackerValue = 42
    },
    {
      id = "s11427",
      dialog = { "Leave" },
      text = "Talk to Pikkupstix (in the northwest corner of the room). (Chat 4)",
      trackerValue = 43
    },
    {
      id = "s11428",
      text = "Return to the room north of the starting room without teleporting (west, north, west, west).",
      trackerValue = 44
    },
    {
      id = "s11429",
      text = "Unlock the gold crescent door north of the starting room.",
      trackerValue = 45
    },
    {
      id = "s11430",
      dialog = { "Sir Owen", "Ozan", "Ariane" },
      text = "Enter the room and continue through the dialogue. (Chat 1-2-3)",
      trackerValue = 46
    },
    {
      id = "s11431",
      text = "Kill the two arctic bears and then kill Carn. (Chat ~-~)",
      trackerValue = 47
    },
    { id = "s11432", text = "Saga complete!", trackerValue = 48 }
  },
  spec = "1.0"
}
