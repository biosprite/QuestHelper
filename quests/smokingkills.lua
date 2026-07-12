return {
  id = "smokingkills",
  title = "Smoking Kills",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Crafting", level = 25, text = "25 Crafting" },
      { skill = "Slayer", level = 35, text = "35 Slayer" }
    },
    quests = {
      { title = "The Restless Ghost" },
      { title = "Icthlarin's Little Helper" },
      { title = "Gertrude's Cat" },
      { title = "Diamond in the Rough" },
      { title = "Stolen Hearts" }
    }
  },
  itemsRequired = {
    { name = "Ranged/Magic weapon or spells" },
    { id = 4677, name = "Catspeak amulet" },
    { id = 6549, name = "Kitten, cat, overgrown cat, hellcat, wily cat, or lazy cat" },
    { id = 552, name = "Ghostspeak amulet" },
    { id = 4166, name = "Earmuffs" },
    { id = 4164, name = "Face mask" }
  },
  recommended = {
    items = {
      { name = "60 Combat Combat" },
      { name = "40 Prayer" },
      { name = "Ranged/Magic equipment and food" },
      { name = "Desert heat protection" },
      {
        name = "Player-owned house in Pollnivneach, Pollnivneach Teleport scroll or a few coins for Magic carpet rides"
      },
      { name = "Ring of slaying" },
      { id = 954, name = "Rope (if you haven't completed Dealing with Scabaras and have at least 40 Agility)" }
    }
  },
  enemies = {
    { name = "zombies and skeletons" },
    { name = "2x Mummy warrior (level 77)" },
    { name = "Mighty banshee (level 91)" },
    { name = "Banshee mistress (level 93)" }
  },
  rewards = {
    other = { "5,000 Slayer XP", "Increased Slayer points for completing Slayer tasks", "Access to a new Slayer Master and dungeon in Pollnivneach and the Tomb of Catolax", "Ability to construct combined Slayer items", "Access to the Desert Slayer Dungeon miniquest" }
  },
  steps = {
    {
      id = "s7689",
      text = "Head to Pollnivneach. You can use the magic carpet network from Shantay Pass or Al Kharid lodestone to travel to Al Kharid and head south-east.",
      trackerValue = 0
    },
    {
      id = "s7690",
      text = "Speak to Sumona in Pollnivneach (Chat OK) (without a cat pet out).",
      trackerValue = 1
    },
    { id = "s7691", text = "Equip your catspeak amulet.", trackerValue = 2 },
    {
      id = "s7692",
      text = "Run south to the well in the town centre. Attempt to climb down the well.",
      trackerValue = 3
    },
    {
      id = "s7693",
      info = { "*If you do not wear a catspeak amulet or skip the conversation, you will be unable to open the sealed tomb door later in the quest.*" },
      text = "Speak to the cat, finish all prompts.",
      trackerValue = 4
    },
    {
      id = "s7694",
      highlights = {
        { id = 6786, coords = { 3408, 2812, 0 }, kind = "npc", name = "Lead archaeologist Abigail" },
        { id = 6787, coords = { 3407, 2813, 0 }, kind = "npc", name = "Assistant archaeologist Kerner" }
      },
      text = "Location of the archaeologists in the swamp",
      trackerValue = 5
    },
    {
      id = "s7695",
      text = "Items needed: Bring all items needed for the next section.",
      trackerValue = 6
    },
    {
      id = "s7696",
      info = { "Use the Magic carpet Network, and then run south-east to the swamp.", "Menaphos lodestone teleport, then run east across the bridge to Sophanem (requires completion of The Jack of Spades and Contact!)" },
      text = "Teleport to Sophanem by either one of the following methods listed in additional information.",
      trackerValue = 7
    },
    { id = "s7697", text = "Head south-east towards the sea/swamp land", trackerValue = 8 },
    {
      id = "s7698",
      text = "Enter the swamp using the entrance at the south end of the swamp, by the seashore.",
      trackerValue = 9
    },
    {
      id = "s7699",
      text = "Make your way to the north-west part of the swamp, \"climb fallen pillar\", and go up the stairs.",
      trackerValue = 10
    },
    {
      id = "s7700",
      text = "*Optional:* Go west, \"climb low wall\", use your rope on the \"rock\", jutting out over the edge - this will give you quicker access in the future.",
      trackerValue = 11
    },
    {
      id = "s7701",
      text = "Walk north past the archaeologist's fire, through the opening between the cliffs.",
      trackerValue = 12
    },
    {
      id = "s7702",
      highlights = {
        { coords = { 3403, 2839, 0 }, kind = "tile" },
        { coords = { 3403, 2840, 0 }, kind = "tile" }
      },
      text = "Search the western wall for a sealed door to enter the dungeon.",
      trackerValue = 13
    },
    {
      id = "s7703",
      text = "Inside the tomb *Note: leaving the tomb or logging out may revert some of your progress in this section.*",
      trackerValue = 14
    },
    {
      id = "s7704",
      text = "Drop your cat, search the western \"holey wall\". Agree, and your cat will enter, opening the wall.",
      trackerValue = 15
    },
    {
      id = "s7705",
      info = { "*Alternatively, you can ignore them.*" },
      text = "Go west, kill the 3 skeletons to the south with spells or ranged abilities.",
      trackerValue = 16
    },
    {
      id = "s7706",
      text = "Destroy the broken door until you can walk through it.",
      trackerValue = 17
    },
    {
      id = "s7707",
      text = "Search the west wall (not the odd markings on the east wall) twice to temporarily disable and pass two traps.",
      trackerValue = 18
    },
    { id = "s7708", text = "Enter the door to the north.", trackerValue = 19 },
    { id = "s7709", text = "Kill the zombies and skeletons.", trackerValue = 20 },
    {
      id = "s7710",
      text = "After about 10-20 seconds, a level 77 mummy warrior will spawn. Kill it and take the Ranged path key.",
      trackerValue = 21
    },
    {
      id = "s7711",
      text = "Use the key on the door to the east, pull the lever on the northern wall.",
      trackerValue = 22
    },
    {
      id = "s7712",
      info = { "*Traps on this side are now permanently disabled*" },
      text = "Return to the starting room to repeat steps on the other side.",
      trackerValue = 23
    },
    {
      id = "s7713",
      text = "Run east, kill the 3 skeletons to the south with spells or ranged abilities *(or ignore them).*",
      trackerValue = 24
    },
    { id = "s7714", text = "Destroy the broken door", trackerValue = 25 },
    {
      id = "s7715",
      text = "Search the east wall (not odd markings on the west wall) twice to disable and pass two traps.",
      trackerValue = 26
    },
    { id = "s7716", text = "Enter the door to the north.", trackerValue = 27 },
    { id = "s7717", text = "Kill the zombies and skeletons.", trackerValue = 28 },
    {
      id = "s7718",
      text = "After about 10-20 seconds, a level 77 mummy warrior will spawn. Kill it and take the Magic path key.",
      trackerValue = 29
    },
    {
      id = "s7719",
      text = "Use the key on the door to the west, pull the lever on the northern wall.",
      trackerValue = 30
    },
    {
      id = "s7720",
      info = { "*Traps on this side are now permanently disabled*" },
      text = "Return to the starting room.",
      trackerValue = 31
    },
    {
      id = "s7721",
      text = "Walk north, all traps have been disabled and can be ignored.",
      trackerValue = 32
    },
    { id = "s7722", text = "Equip your Ghostspeak amulet and talk to Catolax.", trackerValue = 33 },
    {
      id = "s7723",
      text = "Use your Earmuffs on your Face mask to create Masked earmuffs.",
      trackerValue = 34
    },
    { id = "s7724", text = "Return to Pollnivneach.", trackerValue = 35 },
    {
      id = "s7725",
      text = "The Final Fight: Equip your masked earmuffs and combat gear.",
      trackerValue = 36
    },
    { id = "s7726", text = "Enter the well in the town centre.", trackerValue = 37 },
    {
      id = "s7727",
      info = { "*Area loot will not pick up the banshee voice.*" },
      text = "Head north, kill a mighty banshee to get a Banshee voice.",
      trackerValue = 38
    },
    {
      id = "s7728",
      text = "Run all the way north to the large red barrier and enter it.",
      trackerValue = 39
    },
    {
      id = "s7729",
      info = { "*She is weak to bolts so using range is recommended if you're lower leveled.*" },
      text = "After the cutscene, attack the Banshee Mistress.",
      trackerValue = 40
    },
    {
      id = "s7730",
      text = "Enable the Protect from Ranged prayer after she gets to 50% health.",
      trackerValue = 41
    },
    { id = "s7731", text = "Finish the fight and watch the cutscene.", trackerValue = 42 },
    {
      id = "s7732",
      text = "Return to Pollnivneach *(you can climb out of the well)*.",
      trackerValue = 43
    },
    {
      id = "s7733",
      text = "*Pick up your cat if you have not already done so.*",
      trackerValue = 44
    },
    { id = "s7734", text = "Talk to Sumona again to complete the quest.", trackerValue = 45 },
    { id = "s7735", text = "Quest Complete!", trackerValue = 46 }
  },
  spec = "1.0"
}
