return {
  id = "thecurseofzarosminiquest",
  title = "The Curse of Zaros (miniquest)",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "The Restless Ghost" },
      { title = "The Dig Site" },
      { title = "The Tourist Trap" },
      { title = "Temple of Ikov" },
      { title = "Priest in Peril" },
      { title = "Waterfall Quest" },
      { title = "Troll Stronghold" },
      { title = "Death Plateau" },
    },
  },
  itemsRequired = {
    { id = 4657, name = "Ring of visibility" },
    {
      oneOf = { { id = 552, name = "Ghostspeak amulet" }, { id = 20064, name = "cramulet" } },
      name = "Ghostspeak amulet or cramulet or hard Morytania achievements completed",
    },
  },
  recommended = {
    items = {
      { name = "3-5 energy potions or an explorer's ring" },
      { name = "Weapons and armourToDefeat some enemies which are aggressive in the Wilderness." },
      { id = 11113, name = "Ardougne lodestone or skills necklace" },
    },
  },
  rewards = {
    other = { "Ghostly robes", "10 kudos (and a 10,000 XP lamp) from the Varrock museum if you talk to Historian Minas" },
  },
  steps = {
    {
      id = "s11609",
      dialog = { "[Accept Quest]" },
      highlights = {
        { id = 50000, coords = { 2555, 3445, 0 }, kind = "npc", name = "Mysterious ghost (Valdez)" },
      },
      info = { "Ardougne lodestone (lodestone: Ardougne) and run north-west", "You should receive a ghostly robe top." },
      text = "Speak to the Mysterious ghost near Glarial's tombstone north-west of the Fishing Guild. (Chat OK)",
      trackerValue = 0,
    },
    {
      id = "s11610",
      highlights = {
        { id = 50000, coords = { 2555, 3445, 0 }, kind = "npc", name = "Mysterious ghost (Valdez)" },
      },
      info = {
        "If he mentions pirates and a shipwreck, go to step(3){step 3}",
        "If he mentions north-east, go to step(9){step 9}",
        "If he mentions south-east, go to step(15){step 15}",
      },
      text = "Speak to the ghost again and he will mention one of three things: pirates and a shipwreck or thief being north-east or thief being south-east.",
      trackerValue = 1,
    },
    {
      id = "s11611",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3020, 3946, 0 }, kind = "npc", name = "Mysterious ghost (Rennard)" },
      },
      info = {
        "Edgeville (lodestone: Edgeville) wilderness lever and running west is a quick way to get to this step",
        "You should receive the ghostly gloves.",
      },
      text = "Pirate sequence: Talk to the mysterious ghost (Rennard) near the shipwrecked ship west of the Wilderness pirates hideout. (Chat 1)",
      trackerValue = 2,
    },
    {
      id = "s11612",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 2948, 3819, 0 }, kind = "npc", name = "Mysterious ghost (Kharrim)" },
      },
      info = {
        "If you've completed hard Wilderness achievements, then the level 44 obelisk is close.",
        "You should receive ghostly boots.",
      },
      text = "Talk to the mysterious ghost (Kharrim) in the Chaos temple hut west of the Lava maze entrance. (Chat 1)",
      trackerValue = 3,
    },
    {
      id = "s11613",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 2848, 3349, 0 }, kind = "npc", name = "Mysterious ghost (Lennissa)" },
      },
      info = { "Travel via monk of Entrana in Port Sarim (lodestone: Port Sarim)", "You should receive ghostly robe bottoms." },
      text = "Talk to mysterious ghost (Lennissa) in the church on Entrana. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s11614",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3111, 3157, 0 }, kind = "npc", name = "Mysterious ghost (Dhalak)" },
      },
      info = { "Stardust, wicked hood, travellers necklace, fairy ring DIS", "You should receive a ghostly hood." },
      text = "Talk to mysterious ghost (Dhalak) on the 1st floor^([US]) of the Wizards' Tower in the north-east corner. (Chat 1)",
      trackerValue = 5,
    },
    {
      id = "s11615",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3293, 3934, 1 }, kind = "npc", name = "Mysterious ghost (Viggora)" },
      },
      info = { "Edgeville (lodestone: Edgeville) lever and go east", "You should receive a ghostly cloak." },
      text = "Talk to mysterious ghost (Viggora) in the north-east corner of the 2nd floor^([US]) of the Rogues' Castle in level 52 Wilderness. (Chat 1)",
      trackerValue = 6,
    },
    { id = "s11616", text = "Miniquest complete!", trackerValue = 7 },
    {
      id = "s11617",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3032, 3700, 0 }, kind = "npc", name = "Mysterious ghost (Rennard)" },
      },
      info = {
        "WARNING You must be skulled to talk to the ghost or you will be constantly attacked.",
        "You can speak to Vala in north-east Edgeville (lodestone: Edgeville) to become skulled.",
        "West of the Wilderness lodestone (lodestone: Wilderness Crater)",
        "You should receive the ghostly gloves.",
      },
      text = "North-east sequence: Talk to mysterious ghost (Rennard) in the Bandit Camp in the Wilderness. (Chat 1)",
      trackerValue = 8,
    },
    {
      id = "s11618",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3217, 3677, 0 }, kind = "npc", name = "Mysterious ghost (Kharrim)" },
      },
      info = { "North-east of Wilderness lodestone (lodestone: Wilderness Crater)", "You should receive the ghostly boots." },
      text = "Talk to mysterious ghost (Kharrim) in the building in the Graveyard of Shadows. (Chat 1)",
      trackerValue = 9,
    },
    {
      id = "s11619",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3043, 3204, 0 }, kind = "npc", name = "Mysterious ghost (Lennissa)" },
      },
      info = { "You should receive the ghostly robe bottoms." },
      text = "Talk to mysterious ghost (Lennissa) on the Port Sarim (lodestone: Port Sarim) docks, near the squire that takes you to Void Knights' Outpost.(Chat 1)",
      trackerValue = 10,
    },
    {
      id = "s11620",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3111, 3157, 0 }, kind = "npc", name = "Mysterious ghost (Dhalak)" },
      },
      info = { "You should receive the ghostly hood." },
      text = "Talk to mysterious ghost (Dhalak) on the 1st floor^([US]) of the Wizards' Tower in the north-east corner. (Chat 1)",
      trackerValue = 11,
    },
    {
      id = "s11621",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3437, 3544, 1 }, kind = "npc", name = "Mysterious ghost (Viggora)" },
      },
      info = { "You should receive the ghostly cloak." },
      text = "Talk to mysterious ghost (Viggora) on the 2nd floor ^([US]) of the Slayer Tower in the south-east corner. (Chat 1)",
      trackerValue = 12,
    },
    { id = "s11622", text = "Miniquest complete!", trackerValue = 13 },
    {
      id = "s11623",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3161, 2982, 0 }, kind = "npc", name = "Mysterious ghost (Rennard)" },
      },
      info = { "North-west of the Bandit Camp lodestone (lodestone: Bandit Camp)", "You should receive the ghostly gloves." },
      text = "Talk to mysterious ghost (Rennard) in the desert Bandit Camp pub(Pub / Bar). (Chat 1)",
      trackerValue = 14,
    },
    {
      id = "s11624",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3067, 3858, 0 }, kind = "npc", name = "Mysterious ghost (Kharrim)" },
      },
      info = { "WARNING: the Lava Maze is filled with ripper demons. Bring food and protection.", "You should receive the ghostly boots." },
      text = "Talk to mysterious ghost (Kharrim) at the end of the Wilderness Lava Maze, behind the second fenced-in area. (Chat 1)",
      trackerValue = 15,
    },
    {
      id = "s11625",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 2395, 3481, 0 }, kind = "npc", name = "Mysterious ghost (Lennissa)" },
      },
      info = {
        "Either spirit tree to stronghold and run west, or Eagles Peak lodestone (lodestone: Eagles' Peak) and run east",
        "You should receive the ghostly robe bottoms.",
      },
      text = "Talk to mysterious ghost (Lennissa) just south of the Gnomeball field, in western Tree Gnome Stronghold. (Chat 1)",
      trackerValue = 16,
    },
    {
      id = "s11626",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3051, 3378, 1 }, kind = "npc", name = "Mysterious ghost (Dhalak)" },
      },
      info = { "Large building in the north-east part of Falador (lodestone: Falador)", "You should receive the ghostly hood." },
      text = "Talk to mysterious ghost (Dhalak) on the 2nd floor^([US]) of the Falador Party Room. (Chat 1)",
      trackerValue = 17,
    },
    {
      id = "s11627",
      dialog = { "Tell me your story" },
      highlights = {
        { id = 50000, coords = { 3120, 9962, 0 }, kind = "npc", name = "Mysterious ghost (Viggora)" },
      },
      info = {
        "It's near the agility shortcut to earth warriors.",
        "Combat gear may be needed as the nearby skeletons can interrupt the conversation.",
        "You should receive the ghostly cloak.",
      },
      text = "Talk to mysterious ghost (Viggora) in the northern section of the Edgeville Dungeon (lodestone: Edgeville). (Chat 1)",
      trackerValue = 18,
    },
    { id = "s11628", text = "Miniquest Complete!", trackerValue = 19 },
  },
  spec = "1.0",
}
