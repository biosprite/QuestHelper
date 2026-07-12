return {
  id = "oneofakind",
  title = "One of a Kind",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Divination", level = 40, text = "40 Divination" },
      { skill = "Dungeoneering", level = 67, text = "67 Dungeoneering" },
      { skill = "Magic", level = 81, text = "81 Magic" },
      { skill = "Summoning", level = 74, text = "74 Summoning" }
    },
    quests = {
      { title = "A Tail of Two Cats" },
      { title = "Icthlarin's Little Helper" },
      { title = "Gertrude's Cat" },
      { title = "Diamond in the Rough" },
      { title = "Holy Grail" },
      { title = "Merlin's Crystal" },
      { title = "Murder Mystery" },
      { title = "One Small Favour" },
      { title = "Rune Mysteries" },
      { title = "Shilo Village" },
      { title = "Druidic Ritual" },
      { title = "The World Wakes" },
      { title = "Missing, Presumed Death" }
    }
  },
  itemsRequired = {
    { oneOf = { { id = 1605, name = "Emerald" }, { id = 1621, name = "Uncut emerald" } }, name = "Emerald or Uncut emerald" },
    { oneOf = { { id = 4677, name = "Catspeak amulet" }, { id = 20064, name = "cramulet" } }, name = "Catspeak amulet (e) or cramulet" },
    { oneOf = { { id = 552, name = "Ghostspeak amulet" }, { id = 20064, name = "cramulet" } }, name = "Ghostspeak amulet or cramulet (if Hard Morytania achievements aren't done)" },
    { name = "875 coins to enter Brimhaven Dungeon (if Hard Karamja achievements aren't done)" }
  },
  recommended = {
    items = {
      { name = "Ectophial and Remora's necklace for quick teleportation" },
      { id = 42379, name = "Dungeoneering cape, Hoardstalker ring, or Big Book o' Piracy" },
      { name = "5 metallic dragon trinkets for teleport" },
      { name = "Protection from dragonfire" },
      { name = "Combat equipment and food" }
    }
  },
  enemies = {
    { name = "3 iron dragon (level 98)" },
    { name = "Celestial dragon (level 127)" },
    { name = "Dragon-hunter archer (level 93)" },
    { name = "Dragon-hunter warrior (level 94)" },
    { name = "Dragon-hunter mage (level 92)" },
    { name = "Echo of Jas (level 133)" }
  },
  rewards = {
    other = {
      "90,000 Magic XP",
      "80,000 Summoning XP",
      "45,000 Dungeoneering XP",
      "5,000 Divination XP",
      "Dragon Rider amulet (enhances your Dragon Breath magic ability and increases XP when burying dragon bones)",
      "Access to 25,000 bonus XP (requires Ritual of the Mahjarrat)",
      "Access to celestial dragons in a new resource dungeon, who can drop Dragon Rider armour and upgrade kits"
    }
  },
  steps = {
    { id = "s5869", text = "Items recommended: 2 free inventory spaces", trackerValue = 0 },
    {
      id = "s5870",
      text = "Talk to Mr. Mordaut in the basement of Varrock (lodestone: Varrock) Museum that is located right behind the stairs. (Chat 1-1-OK)",
      trackerValue = 1
    },
    { id = "s5871", text = "Read the book Hannibus Hunted.", trackerValue = 2 },
    { id = "s5872", text = "Talk to Mr. Mordaut. (Chat 2-1-2-1)", trackerValue = 3 },
    {
      id = "s5873",
      text = "Items needed: Catspeak amulet (e), various teleports (lodestones help)",
      trackerValue = 4
    },
    {
      id = "s5874",
      text = "Locate Bob the Cat with the catspeak amulet. An easy method to locate him is to hop worlds at the west Varrock (lodestone: Varrock) anvils or searching nearby the Burthorpe lodestone (lodestone: Burthorpe).",
      trackerValue = 5
    },
    { id = "s5875", text = "Talk to Bob. (Chat 2-2-2)", trackerValue = 6 },
    {
      id = "s5876",
      text = "Travel to Unferth's house east of Burthorpe lodestone (lodestone: Burthorpe).",
      trackerValue = 7
    },
    { id = "s5877", text = "Talk to Unferth. (Chat 1-3-1-1-2)", trackerValue = 8 },
    { id = "s5878", text = "Search the bookcase.", trackerValue = 9 },
    { id = "s5879", text = "Investigate the fireplace.", trackerValue = 10 },
    { id = "s5880", text = "Inspect the table.", trackerValue = 11 },
    { id = "s5881", text = "Remove the carpet.", trackerValue = 12 },
    { id = "s5882", text = "Enter the trapdoor.", trackerValue = 13 },
    { id = "s5883", text = "Items needed: emerald", trackerValue = 14 },
    {
      id = "s5884",
      text = "Search the desk in the centre of the room. (Chat 1)",
      trackerValue = 15
    },
    { id = "s5885", text = "Investigate the weapon rack (north). (Chat 1)", trackerValue = 16 },
    {
      id = "s5886",
      text = "Read the Animate Rock Spell scroll by the statue (south).",
      trackerValue = 17
    },
    { id = "s5887", text = "Talk to Hannibus. (Chat 1-1-1-1-1-4-2)", trackerValue = 18 },
    {
      id = "s5888",
      text = "Search all bookcases for the Dragonkin Primer (east) and Flight of the Dragonkin (west).",
      trackerValue = 19
    },
    { id = "s5889", text = "Look at the map to the south (optional)", trackerValue = 20 },
    { id = "s5890", text = "Items needed: Animate Rock scroll", trackerValue = 21 },
    {
      id = "s5891",
      text = "Head to the the mysterious statue east of the Seers' Village (lodestone: Seers' Village) bank.",
      trackerValue = 22
    },
    { id = "s5892", text = "Read the Animate Rock scroll by it. (Chat 3-1-2)", trackerValue = 23 },
    {
      id = "s5893",
      text = "Repeat for the next 3 statues. Rotating all 4 statues gives access to 10,000 bonus experience in any skill.",
      trackerValue = 24
    },
    {
      id = "s5894",
      text = "North-west of the Karamja lodestone (lodestone: Karamja). (Chat 1-2)",
      trackerValue = 25
    },
    {
      id = "s5895",
      text = "North-west of the Ardougne lodestone (lodestone: Ardougne). (Chat 1-2)",
      trackerValue = 26
    },
    {
      id = "s5896",
      text = "North of the Tower of Life (fairy ring DJP or Ardougne (lodestone: Ardougne) Cloak for east of Kandarin Monastery). (Chat 1-2)",
      trackerValue = 27
    },
    { id = "s5897", text = "Travel to the north-west corner of Entrana.", trackerValue = 28 },
    {
      id = "s5898",
      text = "Read the Animate Rock Scroll by the Submerged statue (Chat 3-3-4)",
      trackerValue = 29
    },
    { id = "s5899", text = "Items needed: Dragonkin Primer", trackerValue = 30 },
    {
      id = "s5900",
      text = "Run to the Green dragons in the south east corner of the Forinthry (lodestone: Fort Forinthry) Dungeon. Hannibus will talk to you if you brought the Dragonkin Primer book.",
      trackerValue = 31
    },
    {
      id = "s5901",
      text = "A quick method is to use the wilderness (lodestone: Wilderness Crater) sword 2 Forinthry (lodestone: Fort Forinthry) teleport and run east to the dragons or wilderness lodestone (lodestone: Wilderness Crater) and run straight west to the dungeon entrance.",
      trackerValue = 32
    },
    {
      id = "s5902",
      text = "This dungeon is located in the wilderness (lodestone: Wilderness Crater), so make sure that you are not opted in to PvP combat by talking to Vala.",
      trackerValue = 33
    },
    {
      id = "s5903",
      text = "If you don't see Hannibus, exit the dungeon and re-enter it. Make sure you brought the Dragonkin Primer book.",
      trackerValue = 34
    },
    {
      id = "s5904",
      text = "Run closer to the south east corner of the room. (Chat 2)",
      trackerValue = 35
    },
    {
      id = "s5905",
      text = "Study the rock (on the ground south-east of the green dragon).",
      trackerValue = 36
    },
    {
      id = "s5906",
      text = "Items recommended: Antifire potion, method to kill 3 iron dragons weak to water spells, Dragonkin Primer, 875 coins (unless you use a dungeoneering cape to enter or have the hard Karamja (lodestone: Karamja) achievements completed)",
      trackerValue = 37
    },
    {
      id = "s5907",
      text = "Travel to the iron/steel dragons in Brimhaven Dungeon. (Chat 1)",
      trackerValue = 38
    },
    {
      id = "s5908",
      text = "A quick method is using the dungeoneering cape and selecting \"Brimhaven metal dragon dungeon\"",
      trackerValue = 39
    },
    {
      id = "s5909",
      text = "A slower method is walking west from the Karamja lodestone (lodestone: Karamja), entering the dungeon, and walking to the iron and steel dragons",
      trackerValue = 40
    },
    {
      id = "s5910",
      text = "If you don't get the question about 'One of a Kind' go back to the entrance of the room and walk slowly into the room again.",
      trackerValue = 41
    },
    { id = "s5911", text = "Kill 3 iron dragons. (Chat ~-~)", trackerValue = 42 },
    {
      id = "s5912",
      text = "Head to the west wall by the Mysterious entrance to study the Dragonkin writing.",
      trackerValue = 43
    },
    {
      id = "s5913",
      text = "Travel to the Grotworm Lair north-west of Port Sarim lodestone (lodestone: Port Sarim).",
      trackerValue = 44
    },
    {
      id = "s5914",
      text = "Remora's necklace will take you directly outside of the portal.",
      trackerValue = 45
    },
    {
      id = "s5915",
      text = "Enter the bottom level of the Queen Black Dragon's lair (you can use the shortcut to the south-east of the first floor to get there quickly). (Chat 1)",
      trackerValue = 46
    },
    { id = "s5916", text = "Investigate the Summoning Portal. (Chat 1)", trackerValue = 47 },
    { id = "s5917", text = "Talk with Hannibus. (Chat 3-1-1-1)", trackerValue = 48 },
    { id = "s5918", text = "Items needed: Ghostspeak amulet or cramulet", trackerValue = 49 },
    {
      id = "s5919",
      text = "Items recommended: Ectophial to get to Port Phasmatys or Big Book o' Piracy, or Dungeoneering Master Cape (0, 3) for Dragontooth Teleport. Antifire potion and food to survive fighting celestial dragons for 2 minutes",
      trackerValue = 50
    },
    {
      id = "s5920",
      text = "Travel to Dragontooth Island by talking to the Ghost captain east of Port Phasmatys (South, in the small boat). (Chat 1)",
      trackerValue = 51
    },
    {
      id = "s5921",
      text = "The fastest method is teleporting to Dragontooth Island directly, using the Dungeoneering cape teleport, or using the Elder divination outfit to teleport to the \"Radiant Wisp Colony\"",
      trackerValue = 52
    },
    {
      id = "s5922",
      text = "A quick method is heading to Port Sarim (lodestone: Port Sarim) and taking a charter ship to Port Phasmatys (talk to Trader Stan south-east of the lodestone)",
      trackerValue = 53
    },
    {
      id = "s5923",
      text = "There are two ghost captains, you need to talk to the southern one who is standing next to a rowboat, not a ship",
      trackerValue = 54
    },
    { id = "s5924", text = "Head south to the Mysterious entrance.", trackerValue = 55 },
    {
      id = "s5925",
      text = "Fight/Tank a celestial dragon until Hannibus's bond reaches 100% (approximately 2 minutes).",
      trackerValue = 56
    },
    { id = "s5926", text = "Attack multiple to reach 100% faster.", trackerValue = 57 },
    { id = "s5927", text = "Talk to Hannibus again.", trackerValue = 58 },
    {
      id = "s5928",
      text = "Items recommended: Combat gear, food and potions to fight 3 Dragon-Hunters (Ranged/Magic/Melee)",
      trackerValue = 59
    },
    {
      id = "s5929",
      text = "Activate the Artefact north of Monastery of Saradomin in Edgeville (lodestone: Edgeville) to meet with Hannibus in the King Black Dragon Lair. (Chat 1-1)",
      trackerValue = 60
    },
    {
      id = "s5930",
      text = "You will not enter a player-versus-player enabled area despite the warning.",
      trackerValue = 61
    },
    { id = "s5931", text = "Talk with the King Black Dragon. (Chat 1)", trackerValue = 62 },
    { id = "s5932", text = "Enter Mysterious entrance.", trackerValue = 63 },
    { id = "s5933", text = "Talk with Therragorn. (Chat 1-1)", trackerValue = 64 },
    { id = "s5934", text = "Kill the 3 Dragon-Hunters.", trackerValue = 65 },
    { id = "s5935", text = "Talk to Hannibus for a cutscene.", trackerValue = 66 },
    { id = "s5936", text = "Kerapac will talk to you. (Chat 3-2-1-1-1)", trackerValue = 67 },
    {
      id = "s5937",
      text = "Head into the far northern room. Kerapac will talk to you. (Chat 2)",
      trackerValue = 68
    },
    {
      id = "s5938",
      text = "Harvest 25 dragonkin memories from the protoplasmic wisps and channel them into the cage.",
      trackerValue = 69
    },
    { id = "s5939", text = "Talk with Kerapac to fight Echo of Jas. (Chat 1)", trackerValue = 70 },
    {
      id = "s5940",
      text = "Kill the Echo of Jas and then talk to it after you defeat it.",
      trackerValue = 71
    },
    { id = "s5941", text = "Items needed: 5 free inventory spaces", trackerValue = 72 },
    { id = "s5942", text = "Kerapac will talk to you. (Chat 4-1-1-~)", trackerValue = 73 },
    { id = "s5943", text = "Quest complete!", trackerValue = 74 }
  },
  spec = "1.0"
}
