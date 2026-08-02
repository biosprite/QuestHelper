return {
  id = "fateofthegods",
  title = "Fate of the Gods",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 73, text = "73 Agility" },
      { skill = "Divination", level = 75, text = "75 Divination" },
      { skill = "Magic", level = 79, text = "79 Magic" },
      { skill = "Slayer", level = 76, text = "76 Slayer" },
      { skill = "Summoning", level = 67, text = "67 Summoning" },
    },
    quests = {
      { title = "Missing, Presumed Death" },
    },
  },
  recommended = {
    items = {
      { name = "Combat equipment and food" },
      { name = "Restore potions or Overloads for dealing with nihils' stat-reducing magic" },
      { name = "A fully charged engrammeter (after Mahjarrat Memories (miniquest))" },
      {
        oneOf = { { id = 4164, name = "face mask" }, { id = 13263, name = "Slayer helmet" } },
        name = "A face mask or any item that acts as one, such as masked earmuffs or a Slayer helmet",
      },
      { name = "Ancient magicks spell book" },
      { name = "Ancient curses prayer book" },
    },
  },
  enemies = {
    { name = "Shadow nihil (level 160)" },
    { name = "Smoke nihil (level 160)" },
    { name = "Blood nihil (level 160)" },
    { name = "Ice nihil (level 160)" },
    { name = "Multiple bladed, force, and throwing muspahs (level 150)" },
  },
  rewards = {
    other = {
      "125,000 Magic XP",
      "100,000 Divination XP",
      "100,000 Slayer XP",
      "75,000 Agility XP",
      "50,000 Summoning XP",
      "Access to 3x75k combat lamps and a large prismatic lamp",
      "Shard of Zaros",
      "The Measure",
      "Find all memoriam crystals for two cosmetic overrides",
    },
  },
  steps = {
    {
      id = "s3142",
      highlights = {
        { id = 14277, coords = { 2368, 3359, 0 }, kind = "npc", name = "Azzanadra (Deity)" },
      },
      info = {
        "Equip a Ring of visibility to skip some dialogue.",
        "The following part can be skipped if you already activated the World Gate after Mahjarrat Memories.",
      },
      text = "Find the World Gate, south of the Eagles' Peak lodestone. Speak to Azzanadra. (Chat OK-2-~-4-~-~)",
      trackerValue = 0,
    },
    {
      id = "s3143",
      info = {
        "Images from left to right are World Gate Icons.",
        "Can be skipped if you already activated the World Gate after Mahjarrat Memories.",
        "There is a bug with this quest where Sliske gives you the wrong symbols. To fix this, just keep rotating right until the portal flashes, then keep rotating left until the portal flashes and then keep rotating right until Sliske says you completed the task.",
      },
      text = "Click the controls right near the gate until you reach first image at step. Rotate left until you reach second image at step. Rotate right until you reach third image at step. Step away from the controls, and speak to Sliske.",
      trackerValue = 1,
    },
    {
      id = "s3144",
      text = "Put on a face mask or equivalent protection and enter the World Gate to enter Freneskae.",
      trackerValue = 2,
    },
    {
      id = "s3145",
      info = {
        "Collect the memoriam crystals along the way. They are numbered on the map below, start with collecting number 9 and then the rest as you move along",
      },
      text = "Run through Freneskae using the map below to reach the Sanctum. Move fast and avoid the hazards. There are healing points along the way if needed.",
      trackerValue = 3,
    },
    {
      id = "s3146",
      text = "Go to North side of the room to the door puzzle. Match the symbols up together to light up the lines in between them three times to open the door, then enter.",
      trackerValue = 4,
    },
    {
      id = "s3147",
      info = {
        "All nihils use a special attack after hissing.",
        "The smoke nihil attacks with Magic. Its special attack will decrease Attack, Strength, Magic, Ranged, and Defence by 15. Its charge will decrease these stats by 5.",
        "The shadow nihil attacks with Ranged, and its special attack creates Nex-like shadow bomb at the position of player that deals rapid damage. Players should move away as soon as the floor below them is darkened by a circular spot. Shadow nihil darkens the whole screen whenever it approaches the player, both when charging or fighting the player, but this causes no gameplay difference.",
        "The blood nihil attacks with melee. Its special attack causes all incoming damage to heal it, indicated when the creature lowers its head and begin to glow. It also will passively heal other nihil if it is damaged. Its charge inflicts a bleed similar to Slaughter that begins at 100 damage.",
        "The ice nihil attacks with Magic, and its special attack applies a six second stun and drains player's Prayer points by 50% of its maximum. Its charge drains the player's Prayer points by 25% of its maximum.",
      },
      text = "All Nihil Specials are in Additional Info. Kill the four nihils, DO NOT STAND IN THE MIDDLE, then enter the next area to the north.",
      trackerValue = 5,
    },
    {
      id = "s3148",
      dialog = { "I've heard all I need to.", "No, just tell me the crucial info.", "Yes, allow him in for now." },
      info = {
        "Defend against monsters while Mah has her nightmare. Progress can be tracked at the top.",
        "Use Freedom or Anticipate when Mah clenches her hands to avoid being stunned when she screams in agony.",
        "When the progress is 0%, climb down the ledge next to Mah's hand.",
      },
      text = "If you accept Zaros' help against Mah, he will provide you with full prayer for use with Ancient Curses along the fight and less damage from Mah. Attempt to descend the ledge (to the north) then speak to Zaros. (Chat ~-5-2-2)",
      trackerValue = 6,
    },
    {
      id = "s3149",
      info = { "Wisps can be found on the centre and edges of the cave. After revealing one, it will be a yellow dot on minimap." },
      text = "Collect The Measure and place it on the ground near faint wisps to activate them for harvesting.",
      trackerValue = 7,
    },
    {
      id = "s3150",
      text = "Convert Mah memories into Mah Energy using the Energy rift. When you gather 250 energy, weave it into a simulacrum (dark to help Zaros, light to hinder Zaros).",
      trackerValue = 8,
    },
    {
      id = "s3151",
      text = "Return to Zaros by exiting the rock face on the wall between two hallways west of the energy rift. (Chat ~)",
      trackerValue = 9,
    },
    {
      id = "s3152",
      dialog = { "I'm ready." },
      text = "Talk to Azzanadra through the world gate. (Chat 1-~)",
      trackerValue = 10,
    },
    {
      id = "s3153",
      highlights = {
        { coords = { 0, 0, 0 }, kind = "tile" },
      },
      text = "Quest Complete!",
      trackerValue = 11,
    },
  },
  spec = "1.0",
}
