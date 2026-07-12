return {
  id = "heroswelcome",
  title = "Hero's Welcome",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Divination", level = 60, text = "60 Divination" },
      { skill = "Mining", level = 67, text = "67 Mining" },
      { skill = "Slayer", level = 62, text = "62 Slayer" },
      { skill = "Smithing", level = 67, text = "67 Smithing" }
    },
    quests = {
      { title = "Lunar Diplomacy" },
      { title = "The Fremennik Trials" },
      { title = "Lost City" },
      { title = "Shilo Village" },
      { title = "Jungle Potion" }
    },
    other = {
      { text = "Access to the Ancient Cavern from Barbarian Training" },
      { text = "Completed all of Otto Godblessed's Barbarian Training activities" }
    }
  },
  itemsRequired = {
    { id = 1761, name = "Soft clay" },
    { id = 2359, name = "Mithril bar" },
    { name = "Protection from dragonfire" },
    {
      name = "875 coins to enter Brimhaven Dungeon, unless Karamja gloves 3 or Dungeoneering cape are owned"
    }
  },
  recommended = {
    items = {
      { name = "100 Combat or more is strongly recommended." },
      {
        name = "An Enchanted lyre to take you near quest start point in Rellekka (or Fremennik sea boots 4)"
      },
      { id = 9786,
        name = "Either a charged ferocious ring, games necklace, Fairy rings BJQ (after restored) or a Slayer cape (to reach the Ancient Cavern)"
      },
      { name = "Remora's necklace to teleport to the Grotworm Lair" },
      { id = 31436,
        name = "A Hoardstalker ring or Dungeoneering cape to teleport to the Brimhaven Dungeon resource dungeon near the Abomination cave"
      },
      { name = "A beast of burden to store food for the final fight" }
    }
  },
  enemies = {
    { name = "Bronze, iron, steel, mithril, or adamant dragon (depending on your combat level)" },
    { name = "Tarshak" },
    { name = "Abomination" }
  },
  rewards = {
    other = {
      "10,000 Smithing XP",
      "10,000 Mining XP",
      "10,000 Slayer XP",
      "10,000 Divination XP",
      "Ability to produce 5% more runes when Runecrafting",
      "Access to replayable abomination boss fight",
      "Access to additional adamant dragons in the dragonkin lair",
      "Access to additional banite ore rocks in the abomination cave"
    }
  },
  steps = {
    {
      id = "s3750",
      dialog = { "Any option", "Any option", "Accept Quest" },
      highlights = {
        { id = 21253, coords = { 2628, 3683, 0 }, kind = "npc", name = "Alfrick the Planner" },
        { id = 21252, coords = { 2630, 3683, 0 }, kind = "npc", name = "Freya Lune" }
      },
      text = "Talk to Freya Lune or Alfrick the Planner near Rellekka (lodestone: Fremennik Province) docks. (Chat ~-~-OK)",
      trackerValue = 0
    },
    {
      id = "s3751",
      dialog = { "Can I ask you about V?", "Can I ask you about V?", "Can I ask you about V?", "Can I ask you about V?", "Can I ask you about V?", "Can I ask you about V?" },
      highlights = {
        { id = 1301, coords = { 2625, 3675, 0 }, kind = "npc", name = "Yrsa" }
      },
      text = "Talk to Yrsa in the clothes shop nearby. (Chat 1)",
      trackerValue = 1
    },
    {
      id = "s3752",
      highlights = {
        { id = 1288, coords = { 2634, 3668, 0 }, kind = "npc", name = "Peer the Seer" }
      },
      text = "Talk to Peer the Seer who is south-west of the marketplace. (Chat 1)",
      trackerValue = 2
    },
    {
      id = "s3753",
      highlights = {
        { id = 13286, coords = { 2644, 3660, 0 }, kind = "npc", name = "Swensen the Navigator" }
      },
      text = "Talk to Swensen the Navigator who is in the house south of the marketplace.",
      trackerValue = 3
    },
    {
      id = "s3754",
      highlights = {
        { id = 1282, coords = { 2641, 3680, 0 }, kind = "npc", name = "Sigmund The Merchant" }
      },
      text = "Talk to Sigmund The Merchant in the middle of the marketplace. (Chat 1)",
      trackerValue = 4
    },
    {
      id = "s3755",
      highlights = {
        { id = 29647, coords = { 2658, 3667, 0 }, kind = "npc", name = "Brundt the Chieftain" }
      },
      text = "Talk to Brundt the Chieftain in the main hall. (Chat 1)",
      trackerValue = 5
    },
    {
      id = "s3756",
      highlights = {
        { id = 13283, coords = { 2658, 3674, 0 }, kind = "npc", name = "Manni the Reveller" }
      },
      text = "Talk to Manni the Reveller, also in the hall. (Chat 1)",
      trackerValue = 6
    },
    {
      id = "s3757",
      highlights = {
        { id = 13287, coords = { 2669, 3684, 0 }, kind = "npc", name = "Olaf the Bard" }
      },
      text = "Talk to Olaf the Bard, east of the hall. (Chat 1)",
      trackerValue = 7
    },
    {
      id = "s3758",
      highlights = {
        { id = 21252, coords = { 2630, 3683, 0 }, kind = "npc", name = "Freya Lune" },
        { id = 21253, coords = { 2628, 3683, 0 }, kind = "npc", name = "Alfrick the Planner" }
      },
      text = "Return to Alfrick or Freya, *right-click* celebrate with them.{{table|border:#5a4a3a|hbg:#2a2318|htx:#c4a87a|ebg:#1e1a14|obg:#2a2318|Question|Answer||What ballad should be played on V's arrival?|The ballad of the giant basilisk.||What flowers should be used to decorate the stage?|Winter's Eye.||Should magic be used in the ceremony?|Yes - Simple air and water magic.||What sort of feast did V have before he left?|A victory feast.||How should V be welcomed?|As a returning hero.||When did V leave the world?|At the end of the Third Age.||Why did V leave the world?|Out of respect for Guthix.}}",
      trackerValue = 8
    },
    {
      id = "s3759",
      dialog = { "Any option" },
      info = { "You can only skip the part of the cutscene that has the 'Esc' key displayed" },
      text = "Watch the cutscene. (Chat ~)",
      trackerValue = 9
    },
    {
      id = "s3760",
      dialog = { "Yes." },
      highlights = {
        { id = 21253, coords = { 2628, 3683, 0 }, kind = "npc", name = "Alfrick the Planner" }
      },
      text = "Return to Alfrick at the docks. (Chat 1)",
      trackerValue = 10
    },
    {
      id = "s3761",
      dialog = { "Any option", "Why can't you do it yourself?", "I need to get moving." },
      highlights = {
        { id = 21250, coords = { 1374, 4184, 0 }, kind = "npc", name = "V" },
        { coords = { 2019, 3811, 0 }, kind = "tile" },
        { coords = { 2020, 3811, 0 }, kind = "tile" },
        { coords = { 2018, 3812, 0 }, kind = "tile" },
        { coords = { 2021, 3812, 0 }, kind = "tile" }
      },
      text = "Enter cave entrance and talk to V. (Chat ~-1-4)",
      trackerValue = 11
    },
    {
      id = "s3762",
      text = "Investigate 5 locations on the island. There are 2 of each location that you must pair up.",
      trackerValue = 12
    },
    {
      id = "s3763",
      highlights = {
        { coords = { 2014, 3786, 0 }, kind = "tile" },
        { coords = { 2014, 3793, 0 }, kind = "tile" },
        { coords = { 2014, 3792, 0 }, kind = "tile" },
        { coords = { 2014, 3791, 0 }, kind = "tile" },
        { coords = { 2014, 3790, 0 }, kind = "tile" },
        { coords = { 2014, 3789, 0 }, kind = "tile" },
        { coords = { 2014, 3788, 0 }, kind = "tile" },
        { coords = { 2014, 3787, 0 }, kind = "tile" },
        { coords = { 2013, 3786, 0 }, kind = "tile" },
        { coords = { 2012, 3786, 0 }, kind = "tile" },
        { coords = { 2011, 3786, 0 }, kind = "tile" },
        { coords = { 2010, 3786, 0 }, kind = "tile" },
        { coords = { 2010, 3787, 0 }, kind = "tile" },
        { coords = { 2010, 3788, 0 }, kind = "tile" },
        { coords = { 2010, 3789, 0 }, kind = "tile" },
        { coords = { 2010, 3790, 0 }, kind = "tile" },
        { coords = { 2010, 3791, 0 }, kind = "tile" },
        { coords = { 2010, 3792, 0 }, kind = "tile" },
        { coords = { 2011, 3792, 0 }, kind = "tile" },
        { coords = { 2012, 3792, 0 }, kind = "tile" },
        { coords = { 2013, 3792, 0 }, kind = "tile" },
        { coords = { 2013, 3791, 0 }, kind = "tile" },
        { coords = { 2013, 3790, 0 }, kind = "tile" },
        { coords = { 2013, 3789, 0 }, kind = "tile" },
        { coords = { 2013, 3788, 0 }, kind = "tile" },
        { coords = { 2013, 3787, 0 }, kind = "tile" },
        { coords = { 2012, 3787, 0 }, kind = "tile" },
        { coords = { 2012, 3788, 0 }, kind = "tile" },
        { coords = { 2012, 3789, 0 }, kind = "tile" },
        { coords = { 2012, 3791, 0 }, kind = "tile" },
        { coords = { 2012, 3790, 0 }, kind = "tile" },
        { coords = { 2011, 3791, 0 }, kind = "tile" },
        { coords = { 2011, 3790, 0 }, kind = "tile" },
        { coords = { 2011, 3789, 0 }, kind = "tile" },
        { coords = { 2011, 3788, 0 }, kind = "tile" },
        { coords = { 2011, 3787, 0 }, kind = "tile" },
        { coords = { 2038, 3815, 0 }, kind = "tile" },
        { coords = { 2038, 3814, 0 }, kind = "tile" },
        { coords = { 2038, 3813, 0 }, kind = "tile" },
        { coords = { 2038, 3812, 0 }, kind = "tile" },
        { coords = { 2039, 3812, 0 }, kind = "tile" },
        { coords = { 2040, 3812, 0 }, kind = "tile" },
        { coords = { 2041, 3812, 0 }, kind = "tile" },
        { coords = { 2042, 3812, 0 }, kind = "tile" },
        { coords = { 2043, 3812, 0 }, kind = "tile" },
        { coords = { 2044, 3812, 0 }, kind = "tile" },
        { coords = { 2043, 3813, 0 }, kind = "tile" },
        { coords = { 2044, 3813, 0 }, kind = "tile" },
        { coords = { 2044, 3814, 0 }, kind = "tile" },
        { coords = { 2043, 3814, 0 }, kind = "tile" },
        { coords = { 2044, 3815, 0 }, kind = "tile" },
        { coords = { 2043, 3815, 0 }, kind = "tile" },
        { coords = { 2042, 3815, 0 }, kind = "tile" },
        { coords = { 2041, 3815, 0 }, kind = "tile" },
        { coords = { 2040, 3815, 0 }, kind = "tile" },
        { coords = { 2039, 3815, 0 }, kind = "tile" },
        { coords = { 2039, 3814, 0 }, kind = "tile" },
        { coords = { 2039, 3813, 0 }, kind = "tile" },
        { coords = { 2040, 3813, 0 }, kind = "tile" },
        { coords = { 2040, 3814, 0 }, kind = "tile" },
        { coords = { 2041, 3814, 0 }, kind = "tile" },
        { coords = { 2041, 3813, 0 }, kind = "tile" },
        { coords = { 2042, 3813, 0 }, kind = "tile" },
        { coords = { 2042, 3814, 0 }, kind = "tile" }
      },
      text = "2 old docks. One to the south of the island and one to the east",
      trackerValue = 13
    },
    {
      id = "s3764",
      highlights = {
        { coords = { 2039, 3809, 0 }, kind = "tile" },
        { coords = { 2039, 3808, 0 }, kind = "tile" },
        { coords = { 2039, 3807, 0 }, kind = "tile" },
        { coords = { 2039, 3806, 0 }, kind = "tile" },
        { coords = { 2040, 3806, 0 }, kind = "tile" },
        { coords = { 2040, 3807, 0 }, kind = "tile" },
        { coords = { 2040, 3808, 0 }, kind = "tile" },
        { coords = { 2040, 3809, 0 }, kind = "tile" },
        { coords = { 2041, 3807, 0 }, kind = "tile" },
        { coords = { 2041, 3806, 0 }, kind = "tile" },
        { coords = { 2041, 3808, 0 }, kind = "tile" },
        { coords = { 2004, 3806, 0 }, kind = "tile" },
        { coords = { 2004, 3805, 0 }, kind = "tile" },
        { coords = { 2005, 3805, 0 }, kind = "tile" },
        { coords = { 2005, 3806, 0 }, kind = "tile" },
        { coords = { 2006, 3806, 0 }, kind = "tile" },
        { coords = { 2006, 3805, 0 }, kind = "tile" },
        { coords = { 2007, 3805, 0 }, kind = "tile" },
        { coords = { 2007, 3806, 0 }, kind = "tile" }
      },
      info = { "The western boat is located on land not in the water" },
      text = "2 fishing boats. One to the east of the island and one to the west",
      trackerValue = 14
    },
    {
      id = "s3765",
      highlights = {
        { coords = { 2001, 3820, 0 }, kind = "tile" },
        { coords = { 2002, 3820, 0 }, kind = "tile" },
        { coords = { 2003, 3820, 0 }, kind = "tile" },
        { coords = { 2003, 3821, 0 }, kind = "tile" },
        { coords = { 2002, 3821, 0 }, kind = "tile" },
        { coords = { 2001, 3821, 0 }, kind = "tile" },
        { coords = { 2002, 3822, 0 }, kind = "tile" },
        { coords = { 1997, 3790, 0 }, kind = "tile" },
        { coords = { 1997, 3791, 0 }, kind = "tile" },
        { coords = { 1997, 3792, 0 }, kind = "tile" },
        { coords = { 1998, 3792, 0 }, kind = "tile" },
        { coords = { 1998, 3791, 0 }, kind = "tile" },
        { coords = { 1998, 3790, 0 }, kind = "tile" },
        { coords = { 1999, 3791, 0 }, kind = "tile" }
      },
      text = "2 gnarled trees. One to the south-west of the island and one to the north-west",
      trackerValue = 15
    },
    {
      id = "s3766",
      highlights = {
        { coords = { 2014, 3803, 0 }, kind = "tile" },
        { coords = { 2014, 3804, 0 }, kind = "tile" },
        { coords = { 2015, 3804, 0 }, kind = "tile" },
        { coords = { 2015, 3803, 0 }, kind = "tile" },
        { coords = { 2023, 3791, 0 }, kind = "tile" },
        { coords = { 2023, 3790, 0 }, kind = "tile" },
        { coords = { 2024, 3790, 0 }, kind = "tile" },
        { coords = { 2024, 3791, 0 }, kind = "tile" }
      },
      info = { "The trapdoors, not the cave you went in earlier" },
      text = "2 cave entrances. One in the middle of the island and one to the south-east",
      trackerValue = 16
    },
    {
      id = "s3767",
      highlights = {
        { coords = { 2015, 3822, 0 }, kind = "tile" },
        { coords = { 2015, 3823, 0 }, kind = "tile" },
        { coords = { 1995, 3819, 0 }, kind = "tile" },
        { coords = { 1995, 3818, 0 }, kind = "tile" }
      },
      info = { "Looks like a small rock wall" },
      text = "2 rock formations. One to the north of the island and one to the north-west",
      trackerValue = 17
    },
    {
      id = "s3768",
      highlights = {
        { id = 21250, coords = { 1374, 4184, 0 }, kind = "npc", name = "V" }
      },
      info = { "You can only skip the part of the cutscene that has the 'Esc' key displayed" },
      text = "Return to V in the cave.",
      trackerValue = 18
    },
    {
      id = "s3769",
      highlights = {
        { coords = { 1373, 4187, 0 }, kind = "tile" }
      },
      text = "After the cutscene, pass the door into the north room.",
      trackerValue = 19
    },
    {
      id = "s3770",
      highlights = {
        { coords = { 1377, 4196, 0 }, kind = "tile" }
      },
      text = "Search the belongings to the east of the door (south-east corner of the room) and read the journal.",
      trackerValue = 20
    },
    { id = "s3771", text = "Solve the map fragments.", trackerValue = 21 },
    {
      id = "s3772",
      info = { "Fairy ring BJQ (if repaired beforehand)", "If using a games necklace, travel to the Barbarian Outpost and run south to dive into the whirlpool. Then climb-down the rough hewn steps to the north-east." },
      text = "Travel to the Ancient Cavern.",
      trackerValue = 22
    },
    {
      id = "s3773",
      highlights = {
        { coords = { 1743, 5324, 0 }, kind = "tile" },
        { coords = { 1744, 5324, 0 }, kind = "tile" }
      },
      text = "Go to the south-west corner of the cavern and climb-up the rough hewn steps.",
      trackerValue = 23
    },
    {
      id = "s3774",
      highlights = {
        { coords = { 1694, 5272, 0 }, kind = "tile" }
      },
      text = "South of Kuradal in the Ancient Cavern is an ancient door along the western wall. Try to open the door, then use your soft clay on it.",
      trackerValue = 24
    },
    {
      id = "s3775",
      highlights = {
        { id = 21201, coords = { 1780, 5342, 1 }, kind = "npc", name = "Mithril dragon" }
      },
      info = { "Head north, go down the rough hewn steps, then up the stairs to the north-east." },
      text = "Go to the mithril dragons. Attack a mithril dragon, then use your key mould on the dragon.",
      trackerValue = 25
    },
    {
      id = "s3776",
      dialog = { "Yes, I am ready." },
      text = "Go back to the ancient door and open it with the key then enter. (Chat 1)",
      trackerValue = 26
    },
    { id = "s3777", text = "Kill the iron dragon.", trackerValue = 27 },
    {
      id = "s3778",
      info = { "Optional: Talking to Sakirth will lower your life points to 10 - you can then ask him some questions" },
      text = "After the cutscene, run west to the stepping stones.",
      trackerValue = 28
    },
    {
      id = "s3779",
      text = "Jump diagonally to the chest and open it, then continue north.",
      trackerValue = 29
    },
    {
      id = "s3780",
      info = { "Don't step on any pressure plates.", "Push the crates out of your way", "You are able to push the 2 crates in a line" },
      text = "Push the first eastern crate north twice.",
      trackerValue = 30
    },
    {
      id = "s3781",
      text = "Walk around to the middle and push the two crates north twice.",
      trackerValue = 31
    },
    {
      id = "s3782",
      text = "Push the eastern crate to the east twice, then push the northernmost crate to the west once.",
      trackerValue = 32
    },
    {
      id = "s3783",
      text = "Push the crate to your south once, and walk to the door.",
      trackerValue = 33
    },
    { id = "s3784", text = "Open the eastern door and search the chest.", trackerValue = 34 },
    {
      id = "s3785",
      text = "Read the notes and equip the dragonkin protection charm.",
      trackerValue = 35
    },
    {
      id = "s3786",
      info = { "There's an agility shortcut from the entrance requiring level 50 Agility." },
      text = "Enter the bottom floor of the Grotworm Lair near Port Sarim (lodestone: Port Sarim).",
      trackerValue = 36
    },
    {
      id = "s3787",
      highlights = {
        { coords = { 1159, 6499, 0 }, kind = "tile" },
        { coords = { 1158, 6499, 0 }, kind = "tile" },
        { coords = { 1157, 6499, 0 }, kind = "tile" },
        { coords = { 1156, 6499, 0 }, kind = "tile" },
        { coords = { 1155, 6499, 0 }, kind = "tile" },
        { coords = { 1154, 6499, 0 }, kind = "tile" },
        { coords = { 1154, 6500, 0 }, kind = "tile" },
        { coords = { 1155, 6500, 0 }, kind = "tile" },
        { coords = { 1156, 6500, 0 }, kind = "tile" },
        { coords = { 1157, 6500, 0 }, kind = "tile" },
        { coords = { 1158, 6500, 0 }, kind = "tile" },
        { coords = { 1159, 6500, 0 }, kind = "tile" },
        { coords = { 1159, 6498, 0 }, kind = "tile" },
        { coords = { 1158, 6498, 0 }, kind = "tile" },
        { coords = { 1157, 6498, 0 }, kind = "tile" },
        { coords = { 1156, 6498, 0 }, kind = "tile" },
        { coords = { 1155, 6498, 0 }, kind = "tile" },
        { coords = { 1154, 6498, 0 }, kind = "tile" },
        { coords = { 1155, 6497, 0 }, kind = "tile" },
        { coords = { 1156, 6497, 0 }, kind = "tile" },
        { coords = { 1157, 6497, 0 }, kind = "tile" },
        { coords = { 1158, 6497, 0 }, kind = "tile" },
        { coords = { 1159, 6497, 0 }, kind = "tile" },
        { coords = { 1156, 6501, 0 }, kind = "tile" },
        { coords = { 1155, 6501, 0 }, kind = "tile" },
        { coords = { 1157, 6501, 0 }, kind = "tile" },
        { coords = { 1158, 6501, 0 }, kind = "tile" },
        { coords = { 1159, 6501, 0 }, kind = "tile" }
      },
      text = "Climb the stairs in the centre of the open area, west of the Queen Black Dragon entrance.",
      trackerValue = 37
    },
    {
      id = "s3788",
      text = "Defeat Tarshak, avoiding his charge attack by moving out of the way.",
      trackerValue = 38
    },
    {
      id = "s3789",
      dialog = { "I'm done here." },
      text = "Talk to Phalaks. (Chat 5)",
      trackerValue = 39
    },
    {
      id = "s3790",
      info = { "Take lots of high-healing food, including a full BoB if possible.", "Wear the Dragonkin protective charm at all times", "As of writing this guide, the bossfight is somewhat buggy.", "The room is filled with Banite rocks that you can accidentally click on.", "The banite rocks can be walked through, but it does block Dive and Surge." },
      text = "The next step is the boss fight and as it has some mechanics, its recommended to read through the following steps before going in.",
      trackerValue = 40
    },
    {
      id = "s3791",
      info = { "Your character sometimes won't actually start mining. Based on some testing, it seems some specific tiles from which the pillars are unreachable, so stepping to the side helps", "The visual of the fireball and where it actually is are not very closely tied. Therefore it's recommended to stand next to the pillar and just tank it, as properly aiming them is mostly guesswork." },
      text = "Phase 1: Run around mining each of the 4 pillars twice, then luring a fireball attack into each pillar. The Abomination cycles through a spinning firebreath, 2x quarter-room AoE and a fireball attack that follows you.",
      trackerValue = 41
    },
    {
      id = "s3792",
      info = { "Pray against melee.", "You can lure the boss into its own AoE rocks if you're having trouble dealing damage.", "Sometimes the boss stuns you when it starts its charge attack, summoning a lingering aoe, stun and charge at the same time. This can hit some 5000 in a tick if you get unlucky. It's unclear whether this is a bug." },
      text = "Phase 2: Standard fight, where the Abomination has aimed charge attacks and lingering AoE",
      trackerValue = 42
    },
    {
      id = "s3793",
      highlights = {
        { coords = { 2691, 9427, 0 }, kind = "tile" }
      },
      text = "Defeat Abomination in the Brimhaven Dungeon in the tunnel found in the south-west corner where steel dragons are.",
      trackerValue = 43
    },
    {
      id = "s3794",
      dialog = { "Any option" },
      text = "Watch the cutscene. (Chat ~)",
      trackerValue = 44
    },
    {
      id = "s3795",
      dialog = { "Yes." },
      highlights = {
        { id = 21253, coords = { 2628, 3683, 0 }, kind = "npc", name = "Alfrick the Planner" },
        { id = 21252, coords = { 2630, 3683, 0 }, kind = "npc", name = "Freya Lune" }
      },
      text = "Return to Freya and Alfrick in Rellekka (lodestone: Fremennik Province). (Chat 1)",
      trackerValue = 45
    },
    { id = "s3796", text = "Enter the cave entance and pass the door.", trackerValue = 46 },
    {
      id = "s19549",
      highlights = {
        { id = 21253, coords = { 1372, 4197, 0 }, kind = "npc", name = "Alfrick the Planner" },
        { id = 21252, coords = { 1374, 4197, 0 }, kind = "npc", name = "Freya Lune" }
      },
      text = "Talk to Freya or Alfrick.",
      trackerValue = 47
    },
    { id = "s19550", text = "Quest complete!", trackerValue = 48 }
  },
  spec = "1.0"
}
