return {
  id = "thebrinkofextinction",
  title = "The Brink of Extinction",
  members = true,
  questPoints = 3,
  requirements = {
    skills = {
      { skill = "Mining", level = 72, text = "72 Mining" },
      { skill = "Smithing", level = 80, text = "80 Smithing" }
    },
    quests = {
      { title = "The Elder Kiln" }
    }
  },
  itemsRequired = {
    { name = "Any pickaxe (toolbelt will work)" }
  },
  recommended = {
    items = {
      { name = "6 free inventory slots" },
      {
        name = "A TokKul-Zo for increased damage against enemies and teleports around the TzHaar City"
      },
      { name = "Combat equipment, potions and food" }
    }
  },
  enemies = {
    { name = "Must be ableToDefeat a considerable number of level 100+ foes, including:" },
    { name = "TokHaar-Hur (level 112)" },
    { name = "TokHaar-Xil (level 119)" },
    { name = "TokHaar-Ket Champion (level 112)" },
    { name = "TokHaar-Hok (level 108)" }
  },
  rewards = {
    other = { "275,000 XP lamp (for either Attack, Strength, Defence, Magic or Ranged)", "100,000 Mining XP", "TzHaar title", "Ability to smith obsidian armour and donate TokKul", "Access to the Fight Cauldron" }
  },
  steps = {
    {
      id = "s8348",
      text = "Items needed: 4 free inventory spaces--- Speak to TzHaar-Mej-Ak or TzHaar-Mej-Jeh in the main plaza of TzHaar City. (Chat OK)",
      trackerValue = 0
    },
    { id = "s8349", text = "Run east through the arch. A cutscene will begin.", trackerValue = 1 },
    {
      id = "s8350",
      text = "Run north-east to the Birthing Pool and speak to TzHaar-Mej-Het. (Chat 4-1)",
      trackerValue = 2
    },
    {
      id = "s8351",
      text = "Run around the wall to where the Fight Kiln entrance is, and mine the Statue of TzHaar-Ket-Teg.",
      trackerValue = 3
    },
    {
      id = "s8352",
      text = "Run south-west to the TzHaar City entrance. Mine the nearby Statue of TzHaar-Xil-Kal.",
      trackerValue = 4
    },
    {
      id = "s8353",
      text = "Return to the main plaza. Melt the two stacks of fragments into TokKul with the furnace slightly south-east of the main plaza.",
      trackerValue = 5
    },
    {
      id = "s8354",
      text = "Speak to TzHaar-Mej-Ak or TzHaar-Mej-Jeh again. (Chat 5)",
      trackerValue = 6
    },
    { id = "s8355", text = "Items needed: Communication orb", trackerValue = 7 },
    {
      id = "s8356",
      text = "Note: There are several Ga'al around the city. Speak to any three of them. The locations below are recommended.",
      trackerValue = 8
    },
    {
      id = "s8357",
      text = "Go to the entrance to the Library, north-west of the main plaza and speak to Ga'al. (Chat ~)",
      trackerValue = 9
    },
    {
      id = "s8358",
      text = "Run south until you reach the cooking icon on the minimap. Speak to the next Ga'al. (Chat ~)",
      trackerValue = 10
    },
    {
      id = "s8359",
      text = "Continue south along the eastern wall (east of the mining icon), and speak to the final Ga'al. (Chat ~)",
      trackerValue = 11
    },
    {
      id = "s8360",
      text = "Return to the main plaza and speak to TzHaar-Mej-Ak or TzHaar-Mej-Jeh again.",
      trackerValue = 12
    },
    {
      id = "s8361",
      text = "Enter the Fight Kiln entrance east of Main Plaza. (Chat 1)",
      trackerValue = 13
    },
    { id = "s8362", text = "A cutscene plays. (Chat 1)", trackerValue = 14 },
    {
      id = "s8363",
      text = "Run to the easternmost part of TzHaar City, where a cave entrance is. (The entrance is not clickable until after you interact with the orb, cave entrance is indicated on your map.)",
      trackerValue = 15
    },
    { id = "s8364", text = "Activate the Communication orb. (Chat 1)", trackerValue = 16 },
    { id = "s8365", text = "Enter the cave.", trackerValue = 17 },
    {
      id = "s8366",
      text = "Room 1--- Kill the 4 Tz-Kih.--- Pick up the mace, sword and knife.",
      trackerValue = 18
    },
    {
      id = "s8367",
      text = "Put the mace on the western and the sword on the eastern scales.",
      trackerValue = 19
    },
    { id = "s8368", text = "Go through the Ancient gate.", trackerValue = 20 },
    {
      id = "s8369",
      text = "Room 2--- Kill the 2 Tz-Kek.--- Kill the Tz-Kih and Tok-Xil",
      trackerValue = 21
    },
    {
      id = "s8370",
      text = "Solution--- Move the statues such that TzHaar-Mej faces TzHaar-Ket, who faces TzHaar-Xil, who faces TzHaar-Mej. This involves a triangle formed by Xil and Mej (parallel) to the south and Ket to the north. If it doesn't work, make the triangle smaller.",
      trackerValue = 22
    },
    { id = "s8371", text = "Go through the Ancient gate.", trackerValue = 23 },
    {
      id = "s8372",
      text = "Room 3--- Turn off Auto Retaliate so your character does not inadvertently step on a glowing square when running to attack a monster (they deal 1000+ damage per second).",
      trackerValue = 24
    },
    { id = "s8373", text = "Pass the Hot vent door to the east.", trackerValue = 25 },
    { id = "s8374", text = "Avoid standing on glowing floor squares.", trackerValue = 26 },
    {
      id = "s8375",
      text = "Kill the 2 TokHaar-Kets and 2 TokHaar-Hurs.--- Kill the 3 TokHaar-Xils.",
      trackerValue = 27
    },
    {
      id = "s8376",
      text = "Kill the TokHaar-Ket Champion and pick up the Obsidian maul it drops.",
      trackerValue = 28
    },
    { id = "s8377", text = "Pass back through the Hot vent door.", trackerValue = 29 },
    { id = "s8378", text = "Place the maul on the scales.", trackerValue = 30 },
    { id = "s8379", text = "Go through the Ancient gate.", trackerValue = 31 },
    {
      id = "s8380",
      text = "Room 4--- Kill the 4 Tz-Kils.--- Pick up each of the obsidian weapons: throwing ring, sword, mace and staff.",
      trackerValue = 32
    },
    {
      id = "s8381",
      text = "Place each of the obsidian weapons on the scales according to their location as follows -> North-West: Obsidian Sword -> North-East: Obsidian Mace -> South-West: Obsidian Staff -> South-East: Obsidian Throwing Ring",
      trackerValue = 33
    },
    { id = "s8382", text = "Go through the Ancient gate.", trackerValue = 34 },
    {
      id = "s8383",
      text = "Room 5--- Kill the 3 Tz-Kihs.--- Kill the 2 Tz-Kils and Yt-MejKot.",
      trackerValue = 35
    },
    { id = "s8384", text = "Touch one of the pedestals.", trackerValue = 36 },
    {
      id = "s8385",
      text = "Touch the pedestals in the order that they light up until the puzzle is complete. (Easy completion method: Give each pedestal a number between 1-4. Write in your chatbox the number of the last pedestal that lights up each round, forming a list. When touching pedestals, simply follow the numbers in your chatbox.) There are 8 combinations you will need to complete correctly.",
      trackerValue = 37
    },
    { id = "s8386", text = "Go through the Ancient gate.", trackerValue = 38 },
    {
      id = "s8387",
      text = "Room 6--- Turn off Auto Retaliate so your character does not inadvertently step on a glowing square when running to attack a monster (they deal 1000+ damage per second).",
      trackerValue = 39
    },
    { id = "s8388", text = "Pass the Hot vent door to the east.", trackerValue = 40 },
    { id = "s8389", text = "Avoid standing on glowing floor squares.", trackerValue = 41 },
    {
      id = "s8390",
      text = "Kill the 4 TokHaar-Hurs.--- Kill the 2 TokHaar-Xils.--- Kill the 2 TokHaar-Mejs.",
      trackerValue = 42
    },
    {
      id = "s8391",
      text = "Kill the 2 TokHaar-Ket Champion and pick up the Obsidian maul dropped.",
      trackerValue = 43
    },
    { id = "s8392", text = "Pass back through the Hot vent door.", trackerValue = 44 },
    { id = "s8393", text = "Place the maul on the scales.", trackerValue = 45 },
    { id = "s8394", text = "Go through the Ancient gate.", trackerValue = 46 },
    { id = "s8395", text = "Room 7--- Kill the 3 Tz-Keks.", trackerValue = 47 },
    { id = "s8396", text = "Pick up the sword, maul, mace, knife and staff.", trackerValue = 48 },
    {
      id = "s8397",
      text = "Inspect each scale for the TzHaar word. Use the correct obsidian weapon on each scale as follows -> Xil: Obsidian Sword -> Mej: Obsidian Staff -> Ket: Obsidian Maul -> Ket and Hur: Obsidian Mace -> Xil and Hur: Obsidian Knife",
      trackerValue = 49
    },
    { id = "s8398", text = "Go through the Ancient gate.", trackerValue = 50 },
    {
      id = "s8399",
      text = "Room 8---- The completed symbol. Refer to Images---- Rotate the tiles on the ground to form the TzHaar symbol.",
      trackerValue = 51
    },
    {
      id = "s8400",
      text = "Kill the 3 Tz-Kils.--- Kill the Ket-Zek and 2 Tz-Keks.",
      trackerValue = 52
    },
    { id = "s8401", text = "Go through the Ancient gate.", trackerValue = 53 },
    {
      id = "s8402",
      text = "Room 9 (Boss)---- In legacy mode, bring a weapon with more than one special attack (dragon dagger recommended). If you're not using legacy mode, click the picture for a list of stun abilities you need to use on the boss.",
      trackerValue = 54
    },
    { id = "s8403", text = "Pass the Hot vent door to the east.", trackerValue = 55 },
    { id = "s8404", text = "Talk to Ga'al-Xox. (Chat 1)", trackerValue = 56 },
    { id = "s8405", text = "Pray melee the entire fight.", trackerValue = 57 },
    {
      id = "s8406",
      text = "Avoid standing on glowing floor squares, as always.",
      trackerValue = 58
    },
    {
      id = "s8407",
      text = "You do not need to kill the spawned enemies - higher level players may focus on TokHaar-Hok. When he is defeated, the spawned enemies will die.",
      trackerValue = 59
    },
    {
      id = "s8408",
      text = "Stun TokHaar-Hok once he has lost half his health, this prevents him from healing at the flowing lava.",
      trackerValue = 60
    },
    {
      id = "s8409",
      text = "In legacy mode, you need to stun him with a special attack.--- In non-legacy, you can easily stun-lock him with Backhand, Kick, Forceful Backhand, Stomp (threshold), Destroy (Dual-wield threshold), or by using Death Grasp (T70+ weapon special attack) with Necromancy.",
      trackerValue = 61
    },
    { id = "s8410", text = "Rotate the eastern valve.", trackerValue = 62 },
    { id = "s8411", text = "Kill TokHaar-Hok.", trackerValue = 63 },
    { id = "s8412", text = "Talk to TokHaar-Hok.", trackerValue = 64 },
    { id = "s8413", text = "Talk to Ga'al-Xox. (Chat 5)", trackerValue = 65 },
    {
      id = "s8414",
      text = "Return to the main plaza in the city through the north door and talk to TzHaar-Mej-Jeh.",
      trackerValue = 66
    },
    { id = "s8415", text = "Go back to the Fight Kiln entrance. (Chat 1)", trackerValue = 67 },
    { id = "s8416", text = "A cutscene ensues. (Chat 1-~)", trackerValue = 68 },
    { id = "s8417", text = "Quest complete!", trackerValue = 69 }
  },
  spec = "1.0"
}
