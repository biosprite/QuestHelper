return {
  id = "curseoftheblackstone",
  title = "Curse of the Black Stone",
  members = true,
  questPoints = 4,
  requirements = {
    skills = {
      { skill = "Agility", level = 12, text = "12 Agility" },
      { skill = "Woodcutting", level = 34, text = "34 Woodcutting" }
    },
    quests = {
      { title = "Impressing the Locals" }
    },
    other = {
      { text = "Completion of the Temple of Aminishi (any mode)" },
      { text = "Completion of the Dragonkin Laboratory (any mode)" },
      { text = "Completion of The Shadow Reef (any mode)" }
    }
  },
  itemsRequired = {
    { name = "Uncut dragonstone" },
    { id = 954, name = "Rope" },
    { name = "Raw fish" },
    { name = "Law rune" },
    { name = "Any set of equipment that allows access to the Black Knights' Fortress" },
    { name = "Bronze med helm and iron chainbody" },
    {
      name = "Black full helm, black platebody, and black platelegs (all variants work, including trimmed, gold-trimmed, heraldic, and bugged)"
    },
    { name = "Elite black helm, elite black platebody, and elite black platelegs" },
    { name = "Dagon'hai hat, Dagon'hai robe top, and Dagon'hai robe bottom" },
    {
      name = "Black Knight captain's helm, Black Knight captain's cuirass, and Black Knight captain's gown (the override version works)"
    },
    { name = "Cosmetic overrides will prevent access to the Black Knight's Fortress" },
    {
      name = "Pat of butter (optional, not needed if picking or breaking the locks on Tessa's manacles)"
    }
  },
  recommended = {
    items = {
      { name = "Combat equipment and food" },
      { name = "Ring of kinship for teleporting to Daemonheim" },
      { name = "Arc journal for teleporting to The Arc" },
      { id = 6465, name = "Ring of Charos (a)" },
      {
        name = "Means of teleportation to reach Adamant Dragon Dungeon, e.g., Dungeoneering cape or Dragon trinkets"
      },
      { name = "The Heart teleport or Desert amulet 2, 3, or 4" },
      { name = "Aminishi teleport for quick access to the Temple of Aminishi" },
      { name = "Dragonkin Laboratory teleport for quick access to the Dragonkin Laboratory" },
      { name = "Shadow Reef teleport for quick access to The Shadow Reef" },
      { name = "Wilderness sword for quick access to Edgeville" },
      {
        name = "Mask of the Yellow Wyrm or quick teleport to Kharid-et Dig Site for quick teleport to the Citharede Abbey"
      },
      { name = "2 Archaeology teleports for quick access to the Black Knight's Base" },
      { name = "Eek for extra dialogue" }
    }
  },
  enemies = {
    { name = "Enemies within the Temple of Aminishi (if not already done at least once before)" },
    { name = "Enemies within the Dragonkin Laboratory (if not already done at least once before)" },
    { name = "Enemies within The Shadow Reef (if not already done at least once before)" },
    { name = "6 Crassian warriors and 6 Crassian scouts (both level 75)" }
  },
  rewards = {
    other = { "3 huge XP lamps", "10% reduction of damage received in the Temple of Aminishi elite dungeon", "10% reduction of damage received in the Dragonkin Laboratory elite dungeon" }
  },
  steps = {
    {
      id = "s1456",
      text = "Use the Ring of kinship to quickly teleport to Daemonheim. You can get one for free as you'll need to visit Daemonheim many times during the quest.",
      trackerValue = 0
    },
    {
      id = "s1457",
      highlights = {
        { id = 14889, coords = { 3440, 3696, 0 }, kind = "npc", name = "Bryll Thoksdottir" }
      },
      text = "Talk to Bryll Thoksdottir in Daemonheim beside the rewards trader. (Chat 3-OK)",
      trackerValue = 1
    },
    {
      id = "s1458",
      highlights = {
        { id = 22942, coords = { 0, 0, 0 }, kind = "npc", name = "Quartermaster Gully" }
      },
      text = "Items needed: Combat gear and a free inventory space. Travel to Waiko via Quartermaster Gully in the northern part of Port Sarim.",
      trackerValue = 2
    },
    {
      id = "s1459",
      text = "Talk to Zhuka (bamboo merchant) at the southern part of the marketplace. (Chat 1)",
      trackerValue = 3
    },
    {
      id = "s1460",
      text = "Travel to Whale's Maw by talking to Quartermaster Gully (right-click travel and select Whale's Maw).",
      trackerValue = 4
    },
    {
      id = "s1461",
      text = "Talk to Sea Witch Kaula at the northwestern part of the island. (Chat 1)",
      trackerValue = 5
    },
    {
      id = "s1462",
      text = "Click the lump of sand near the south-western ship to dig it up (a spade is not required). (Chat 2)",
      trackerValue = 6
    },
    {
      id = "s1463",
      text = "Check the tortle to the south to obtain a Note from the Jade Spider.",
      trackerValue = 7
    },
    {
      id = "s1464",
      text = "Travel to Tuai Leit via Quartermaster Gully and speak to to Sensei Seaworth (Chat 1), who is south-east at the market.",
      trackerValue = 8
    },
    { id = "s1465", text = "Travel to Goshima via Quartermaster Gully. (Chat 1)", trackerValue = 9 },
    { id = "s1466", text = "Kill all 12 Crassians on the island.", trackerValue = 10 },
    {
      id = "s1467",
      text = "Go through the Gate of Goshima and talk to Madame Shih (the Jade Spider) in the easternmost building. (Chat 1)",
      trackerValue = 11
    },
    {
      id = "s1468",
      text = "Complete the Temple of Aminishi which you can do in story mode.",
      trackerValue = 12
    },
    {
      id = "s1469",
      text = "If you have already completed the dungeon, skip the battle. (Chat 1)",
      trackerValue = 13
    },
    {
      id = "s1470",
      text = "Items needed: Uncut dragonstone, Rope-- Items recommended: 'Chipped' Varrock teleport or Dave's spellbook, ring of kinship, dragon trinkets, or Dungeoneering cape--- Head to the Varrock Museum using a 'chipped' Varrock teleport, Dave's spellbook, or the Varrock lodestone. Go down the flight of stairs, and walk behind the first flight of stairs to find a door.",
      trackerValue = 14
    },
    {
      id = "s1471",
      text = "Talk to Mr. Mordaut who is behind the door. (Chat 2)",
      trackerValue = 15
    },
    { id = "s1472", text = "Speak to Bryll Thoksdottir at Daemonheim. (Chat 3)", trackerValue = 16 },
    {
      id = "s1473",
      text = "Investigate the fireplace to the south-east of Bryll to find a carved dragonstone (left).",
      trackerValue = 17
    },
    {
      id = "s1474",
      text = "Cut your dragonstone to create the right eye, making a carved dragonstone (right) and put it in the fountain. (Chat 1)",
      trackerValue = 18
    },
    { id = "s1475", text = "Enter the crumbling watchtower to the west.", trackerValue = 19 },
    { id = "s1476", text = "Talk to Hannibus in the west room.", trackerValue = 20 },
    {
      id = "s1477",
      text = "Head to the adamant dragon dungeon using a Dungeoneering cape teleport (Brimhaven metal dragon dungeon (0,6)) or travel to the Karamja lodestone and head to the dungeon.",
      trackerValue = 21
    },
    {
      id = "s1478",
      text = "Go to the room between the fire giants and black demons just north of the iron & steel dragons.",
      trackerValue = 22
    },
    {
      id = "s1479",
      text = "Go down the Adamant dragon dungeon (Chat 1) and investigate the Mithril smelter on the most eastern wall to get a metallic object. (Go out and back in if using Kethsi ring or dragon trinkets) If you have Eek with you, you may investigate the adamant smelter for some extra dialogue.",
      trackerValue = 23
    },
    {
      id = "s1480",
      text = "Talk to the adamant dragon in the south-western room to heat the metallic object. (Chat 1-3)",
      trackerValue = 24
    },
    {
      id = "s1481",
      text = "With a rope in your inventory, investigate one of the Pits north of the entrance. (Chat 2)",
      trackerValue = 25
    },
    {
      id = "s1482",
      text = "Investigate the dragon head near the stairs. (Chat 1)",
      trackerValue = 26
    },
    {
      id = "s1483",
      text = "Items needed: Combat gear Items recommended: Ring of kinship, Goshima teleport",
      trackerValue = 27
    },
    {
      id = "s1484",
      text = "Head back to Kerapac's Lab by entering the crumbling watchtower in Daemonheim.",
      trackerValue = 28
    },
    {
      id = "s1485",
      text = "Investigate the Effigy shelves in the small room in the middle of the middle room. (Chat 2)",
      trackerValue = 29
    },
    {
      id = "s1486",
      text = "Referencing the image in Quest Images, activate the following Dragonkin statues in any order activate statues numbered 5, 4, 3, and 2",
      trackerValue = 30
    },
    { id = "s1487", text = "Enter the portal in the northern room. (Chat 1)", trackerValue = 31 },
    { id = "s1488", text = "Speak to Kerapac.", trackerValue = 32 },
    {
      id = "s1489",
      text = "Speak to Bryll Thoksdottir back in Daemonheim. (Chat 3) Then complete the Dragonkin Laboratory which can be done in story mode or if you have already completed the dungeon, skip the battle. (Chat 2)",
      trackerValue = 33
    },
    {
      id = "s1490",
      text = "Travel back to Goshima. (Chat 1) (A cutscene will start)",
      trackerValue = 34
    },
    {
      id = "s1491",
      text = "Head back to Daemonheim and speak to Bryll Thoksdottir. (Chat 3)",
      trackerValue = 35
    },
    {
      id = "s1492",
      text = "Items needed: Law rune, Raw fish, and two free inventory spaces",
      trackerValue = 36
    },
    {
      id = "s1493",
      text = "Items recommended: Traveler's necklace or Wicked hood, Mask of the Yellow Wyrm, Ring of kinship",
      trackerValue = 37
    },
    {
      id = "s1494",
      text = "Use the Traveler's necklace or Wicked hood to navigate to the Wizards' Tower, or use the fairy ring to teleport, or run to it from the Draynor lodestone.",
      trackerValue = 38
    },
    {
      id = "s1495",
      text = "Speak to Wizard Myrtle near the Wizards' Tower. (Chat 1-4-1)",
      trackerValue = 39
    },
    {
      id = "s1496",
      text = "Give Wizard Myrtle any raw fish and a law rune to obtain small raw sillago.",
      trackerValue = 40
    },
    {
      id = "s1497",
      text = "Fill the empty enchanted \"vacuum\" vial on the Ice Mountain near Edgeville.",
      trackerValue = 41
    },
    { id = "s1498", text = "Dry the wet seaweed at Citharede Abbey.", trackerValue = 42 },
    { id = "s1499", text = "Mix the potion of waterbreathing and drink it.", trackerValue = 43 },
    { id = "s1500", text = "Return to speak with Hannibus, east of Daemonheim.", trackerValue = 44 },
    {
      id = "s1501",
      text = "If he is not visible, instead talk to Bryll Thoksdottir. (Chat 3)",
      trackerValue = 45
    },
    {
      id = "s1502",
      text = "Items needed: Disguise to enter the Black Knights' Fortress; Combat gear Items recommended: 'Chipped' Varrock teleport; Desert amulet 2,3,or 4 or The Heart teleport; Waiko teleport; Dragon trinkets or Dungeoneering cape; Ring of charos (a); Ring of kinship; Master archaeologist's outfit",
      trackerValue = 46
    },
    {
      id = "s1503",
      text = "Head to the Edgeville lodestone to activate the Artefact northwest. (Chat 1)",
      trackerValue = 47
    },
    {
      id = "s1504",
      text = "Talk to Mr. Mordaut at the Varrock Museum. (Chat 2)",
      trackerValue = 48
    },
    {
      id = "s1505",
      text = "Travel to The Heart of Gielinor (GWD2) to meet with Vindicta. Note: You may need to leave the heart via the lift, and re-enter for the chat option to appear. (Chat 1)",
      trackerValue = 49
    },
    {
      id = "s1506",
      text = "Talk to Bryll Thoksdottir near the Ring of Kinship's teleport location (Chat 3) and then Quartermaster Gully at the war table in east Daemonheim.",
      trackerValue = 50
    },
    {
      id = "s1507",
      text = "Travel to Waiko and speak to the Steven the seagull in the north-east (top of northernmost rock pillar)",
      trackerValue = 51
    },
    {
      id = "s1508",
      text = "Speak to the 6 seagulls (locations pictured in Images) to find evidence.",
      trackerValue = 52
    },
    { id = "s1509", text = "Go back to Steven and speak to him.", trackerValue = 53 },
    {
      id = "s1510",
      text = "Speak to Quartermaster Gully at the war table, east of Daemonheim.",
      trackerValue = 54
    },
    { id = "s1511", text = "Speak to Bryll Thoksdottir.", trackerValue = 55 },
    { id = "s1512", text = "Speak to Bosun Higgs.", trackerValue = 56 },
    {
      id = "s1513",
      text = "Can use the Master archaeologist's outfit (9,4) to teleport to Isaura or Dungeoneering cape (0,1), head East through the gate, then head south.",
      trackerValue = 57
    },
    {
      id = "s1514",
      text = "Speak to Lieutenant Crane next to the Map Table in the Black Knights' Base in the very south of Taverley Dungeon (Chat 1)",
      trackerValue = 58
    },
    {
      id = "s1515",
      text = "Teleport to Edgeville and run north-west of the lodestone to reach the Black Knights' Fortress. Speak to the Fortress Guard at the entrance of the Fortress while wearing the disguise.",
      trackerValue = 59
    },
    {
      id = "s1516",
      text = "Interact with Tessa's suit of armour in the western barracks room.",
      trackerValue = 60
    },
    {
      id = "s1517",
      text = "Head to the North West corner and head up the stairs.",
      trackerValue = 61
    },
    {
      id = "s1518",
      text = "Speak to the Slave standing along the north wall on the 2nd floor^([US]) of the Black Knights' Fortress.",
      trackerValue = 62
    },
    {
      id = "s1519",
      text = "Report back to Lieutenant Crane. (Chat ~) Wearing a ring of charos (a) allows lying to Crane and skipping the steps to free Tessa.",
      trackerValue = 63
    },
    {
      id = "s1520",
      text = "If you skip freeing Tessa Skip to step 72. If you did not skip freeing Tessa: Return to the fortress and interact with Tessa's suit of armour",
      trackerValue = 64
    },
    { id = "s1521", text = "Head upstairs to smuggle out Tessa. (Chat 3)", trackerValue = 65 },
    { id = "s1522", text = "Give her the suit of armour. (Chat 1-1-~)", trackerValue = 66 },
    { id = "s1523", text = "Speak to Lieutenant Crane.", trackerValue = 67 },
    { id = "s1524", text = "Head back to Daemonheim and speak to Bosun Higgs.", trackerValue = 68 },
    {
      id = "s1525",
      text = "Speak to Commandant Bletchley in the Black Knights' Fortress on the 2nd floor^([US]). He is standing along the north wall.",
      trackerValue = 69
    },
    { id = "s1526", text = "Speak to Lieutenant Crane.", trackerValue = 70 },
    { id = "s1527", text = "Speak to Bryll Thoksdottir near the war table.", trackerValue = 71 },
    { id = "s1528", text = "Choose any option for your speech. (Chat ~)", trackerValue = 72 },
    {
      id = "s1529",
      text = "If this is your first time completing the dungeon, Once finished with the dungeon return to Bryll otherwise. If you have already completed the dungeon, skip the battle. (Chat 2)",
      trackerValue = 73
    },
    { id = "s1530", text = "Quest Complete!", trackerValue = 74 }
  },
  spec = "1.0"
}
