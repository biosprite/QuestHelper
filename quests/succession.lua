return {
  id = "succession",
  title = "Succession",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Mining", level = 60, text = "60 Mining" },
      { skill = "Smithing", level = 60, text = "60 Smithing" },
    },
    quests = {
      { title = "Civil War III (miniquest)" },
      { title = "Civil War II (miniquest)" },
      { title = "Civil War I (miniquest)" },
      { title = "Daughter of Chaos" },
    },
    other = {
      { text = "Unlock Infernal Puzzle Box Tier 5" },
    },
  },
  recommended = {
    items = {
      {
        name = "Various teleportation methods like Falador lodestone, Archaeology journal, Slayer cape, etc., for efficient travel.",
      },
    },
  },
  enemies = {
    { name = "scaled, safe combat encounters" },
    { name = "Later, a journey into the Wilderness." },
  },
  rewards = {
    other = {
      "Combat XP lamp (50,000 Attack or Strength or Defence or Constitution or Ranged or Magic XP - requires level 60)",
      "Prismatic XP lamp (60,000 XP - requires level 60)",
      "Infernal Puzzle Box Tier 6",
      "Ability to add the Infernal Puzzle Box to your tool belt",
      "Access to the Dive ability (requires 5 Agility) when Bladed Dive is unavailable.",
    },
  },
  steps = {
    {
      id = "s7987",
      text = "Talk to Adrasteia in the Falador throne room on the 3rd floor^([US]) of the White Knights' Castle. (Chat OK-1-4)",
      trackerValue = 0,
    },
    {
      id = "s7988",
      text = "Travel to the Varrock Digsite and enter the ancient door into Senntisten. (Chat 1)",
      trackerValue = 1,
    },
    { id = "s7989", text = "Discover the Large footprint on the ground (1/5).", trackerValue = 2 },
    { id = "s7990", text = "Walk up the stairs and up to the surface.", trackerValue = 3 },
    {
      id = "s7991",
      text = "Discover the rest of the clues. All clues are indicated as red dots on the minimap.",
      trackerValue = 4,
    },
    {
      id = "s7992",
      text = "In the center of the room, discover the body of a demon cultist (2/5), scratch marks (3/5), and Ancient Zarosian architecture (4/5).",
      trackerValue = 5,
    },
    {
      id = "s7993",
      text = "Finally, discover the note from a worker (5/5) in the west room along the south part of the building where the wall is crumbled.",
      trackerValue = 6,
    },
    {
      id = "s7994",
      text = "You must disable followers for this step. You may speak to Adrasteia again to continue.",
      trackerValue = 7,
    },
    {
      id = "s7995",
      text = "With your character playing as General Khazard, speak to one of the Khazard guards.",
      trackerValue = 8,
    },
    {
      id = "s7996",
      text = "To skip the puzzle: Talk to one of the guards by the crates, then right-click one of the objects and reset the puzzle 2 times. (Chat 1-1), then right click one of the objects and skip the puzzle. (Chat 2)",
      trackerValue = 9,
    },
    {
      id = "s7997",
      text = "Otherwise, move one of guards or objects to start the puzzle. The objective is to move the large crate onto the ritual circle. You can push the crate onto the guards to kill them.",
      trackerValue = 10,
    },
    {
      id = "s7998",
      text = "Continue speaking to Adrasteia after the cutscene. (Chat 1-4)",
      trackerValue = 11,
    },
    {
      id = "s7999",
      text = "Speak to Adrasteia inside the Grand Library (entrance next to the bank deposit box icon) of the Imperial district in Menaphos (Chat 1) .",
      trackerValue = 12,
    },
    {
      id = "s8000",
      text = "If you have access to Menaphos already you may teleport to Menaphos lodestone to get there, otherwise you may need to teleport to Bandit Camp lodestone and go south to the main gate of Menaphos to proceed the quest.",
      trackerValue = 13,
    },
    {
      id = "s8001",
      text = "Head down one level and discover The Corruption (1/3) on the southern part of the east wall, then The Secret Chamber (2/3) on the southern part of the west wall.",
      trackerValue = 14,
    },
    {
      id = "s8002",
      text = "Head down to the bottom of the library and discover The Living Dead (3/3) on the north wall.",
      trackerValue = 15,
    },
    {
      id = "s8003",
      text = "Continue speaking with Adrasteia to travel to the Soul Altar. (Chat 2)",
      trackerValue = 16,
    },
    {
      id = "s8004",
      text = "Discover the Scorch marks (1/3), the Soul Altar (2/3), and finally talk to Ka, the kitten (3/3). These are all indicated as red dots on the minimap.",
      trackerValue = 17,
    },
    {
      id = "s8005",
      text = "Continue speaking to Adrasteia and head to the Magister's chamber. (Chat 2-1)",
      trackerValue = 18,
    },
    {
      id = "s8006",
      text = "Discover all the clues. All clues are indicated as red dots on the minimap.",
      trackerValue = 19,
    },
    { id = "s8007", text = "Discover the Imbued bones (1/3) to the west.", trackerValue = 20 },
    {
      id = "s8008",
      text = "Discover the Fragments of an obelisk (2/3) just north.",
      trackerValue = 21,
    },
    { id = "s8009", text = "Touch the soul obelisk to remove the barriers.", trackerValue = 22 },
    {
      id = "s8010",
      text = "Climb the stairs and discover the Magical residue (3/3).",
      trackerValue = 23,
    },
    { id = "s8011", text = "Continue speaking with Adrasteia.", trackerValue = 24 },
    {
      id = "s8012",
      text = "Unequip and bank all your items. You can deposit your items via the popup. (If you left, you can resume the quest via entering the Menaphos Library)",
      trackerValue = 25,
    },
    { id = "s8013", text = "Talk to The Magister.", trackerValue = 26 },
    {
      id = "s8014",
      text = "Attack The Magister and defeat him. (All prayers are disabled, therefore use abilities in order to win the fight). If you die, you will be teleported to Menaphos gate. Enter the gate to return to the quest. (Chat 1) If you fail to defeat him twice, there will be an option to skip the combat phase.",
      trackerValue = 27,
    },
    { id = "s8015", text = "Talk to The Magister after defeating him.", trackerValue = 28 },
    { id = "s8016", text = "Continue speaking with Adrasteia. (Chat 1-4)", trackerValue = 29 },
    {
      id = "s8017",
      text = "Return to the Falador throne room and speak to Adrasteia. (Chat 1-4)",
      trackerValue = 30,
    },
    {
      id = "s8018",
      text = "Head to the south-eastern wilderness mining site to the east of Fort Forinthry and mine 28 argonlike ore. The ore will stack, so 28 backpack slots are not required.",
      trackerValue = 31,
    },
    {
      id = "s8019",
      text = "After speaking with Adrasteia (Chat 4), head north-west to the Ruins located at level 25 to 31 Wilderness.",
      trackerValue = 32,
    },
    { id = "s8020", text = "Smelt the ores into bars at the furnace.", trackerValue = 33 },
    {
      id = "s8021",
      text = "Head to the anvil building west of the Mage Arena. Fastest teleport is using the Slayer cape to Mandrith, or use the lever south of Edgeville bank to teleport into deep Wilderness.",
      trackerValue = 34,
    },
    {
      id = "s8022",
      text = "Smith on the anvil. Your character will create the armour and weaponry needed.",
      trackerValue = 35,
    },
    { id = "s8023", text = "Talk to Adrasteia.", trackerValue = 36 },
    {
      id = "s8024",
      text = "Wear only the Argonlike armour and speak to Adrasteia the Forgotten to the east up the stairs leading up to the Mage Arena. (Chat 1)",
      trackerValue = 37,
    },
    {
      id = "s8025",
      text = "Deposit your items via the popup. Talk to Vengeance. (Chat 3-1-3-1)",
      trackerValue = 38,
    },
    {
      id = "s8026",
      text = "Fight through 3 waves of enemies. You can use prayers. It is recommended to use magic protection prayers in waves 1, 2 and use melee protection in wave 3. After each enemy is defeated, click on the healing orbs to restore health. If you fail a wave five times, the wave can be skipped to continue.",
      trackerValue = 39,
    },
    {
      id = "s8027",
      text = "Discover the Scuff marks (1/4) and Scorch mark (2/4), then eavesdrop the Defeated forgotten mage (3/4) and Defeated forgotten warrior (4/4).",
      trackerValue = 40,
    },
    {
      id = "s8028",
      text = "As Bilrach, talk to Kolodion then exit the Mage Arena to search the caves beneath. (Chat 1)",
      trackerValue = 41,
    },
    {
      id = "s8029",
      text = "Head to the centre of the cave, inspect the Modified ritual marker.",
      trackerValue = 42,
    },
    {
      id = "s8030",
      text = "Take the Rune pouch (Succession) just southeast of the ritual marker and search it for One measly fire rune.",
      trackerValue = 43,
    },
    {
      id = "s8031",
      text = "Take the White dust directly north, and choose the Empty rune pouch (Succession).",
      trackerValue = 44,
    },
    {
      id = "s8032",
      text = "Use the measly fire rune on a Sharp rock to receive Inert fire rune fragments.",
      trackerValue = 45,
    },
    {
      id = "s8033",
      text = "Talk to Adrasteia and show her the inert rune fragments for Volatile fire rune fragments. (Chat 2)",
      trackerValue = 46,
    },
    {
      id = "s8034",
      text = "Sabotage the Modified ritual marker by choosing the Volatile fire rune fragments.",
      trackerValue = 47,
    },
    {
      id = "s8035",
      text = "Use the Pouch of white dust on the sparkling pool to the south for a Soggy pouch of grey paste.",
      trackerValue = 48,
    },
    {
      id = "s8036",
      text = "Conceal the Blatantly sabotaged ritual marker and choose the Soggy pouch of grey paste.",
      trackerValue = 49,
    },
    {
      id = "s8037",
      text = "Step into the sparkling pool to the south. (Chat 1)",
      trackerValue = 50,
    },
    {
      id = "s8038",
      text = "After the cutscene, continue speaking with Adrasteia. (Chat ~)",
      trackerValue = 51,
    },
    { id = "s8039", text = "Talk to Adrasteia. (Chat 2-1-3-4-2-~-1)", trackerValue = 52 },
    {
      id = "s8040",
      text = "DO NOT CLICK WHILE Moia cutscene is playing, or you will have to watch all of Adrasteia cutscene over again.",
      trackerValue = 53,
    },
    { id = "s8041", text = "Watch the cutscene.", trackerValue = 54 },
    {
      id = "s8042",
      text = "As Moia, kill 10 forgotten warriors using the abilities via the interface at the top of the screen. Make frequent use of the Blast ability (3) to kill multiple enemies around you.",
      trackerValue = 55,
    },
    { id = "s8043", text = "Watch the cutscene.", trackerValue = 56 },
    { id = "s8044", text = "Defeat an additional 20 forgotten warriors.", trackerValue = 57 },
    { id = "s8045", text = "Watch the cutscene.", trackerValue = 58 },
    { id = "s8046", text = "Continue dialogue with Adrasteia.", trackerValue = 59 },
    { id = "s8047", text = "Quest complete!", trackerValue = 60 },
  },
  spec = "1.0",
}
