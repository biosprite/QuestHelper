return {
  id = "thelightwithin",
  title = "The Light Within",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 80, text = "80 Agility" },
      { skill = "Crafting", level = 80, text = "80 Crafting" },
      { skill = "Divination", level = 80, text = "80 Divination" },
      { skill = "Herblore", level = 80, text = "80 Herblore" },
      { skill = "Prayer", level = 80, text = "80 Prayer" },
      { skill = "Slayer", level = 80, text = "80 Slayer" },
      { skill = "Woodcutting", level = 80, text = "80 Woodcutting" }
    },
    quests = {
      { title = "Meeting History" },
      { title = "Making History" },
      { title = "The Temple at Senntisten" },
      { title = "Devious Minds" },
      { title = "Desert Treasure" },
      { title = "The Curse of Arrav" },
      { title = "Plague's End" },
      { title = "Within the Light" },
      { title = "Catapult Construction" },
      { title = "The World Wakes" },
      { title = "Fate of the Gods" },
      { title = "Missing, Presumed Death" }
    },
    other = {
      { text = "125 Kudos" }
    }
  },
  itemsRequired = {
    { id = 6754, name = "Enchanted key" },
    { name = "Trahaearn exoskeleton set" },
    { name = "Grand defence potion (6)" },
    { id = 32609, name = "3 light cores" },
    { id = 295, name = "Glarial's amulet" },
    { id = 954, name = "Rope" }
  },
  recommended = {
    items = {
      { oneOf = { { id = 31436, name = "hoardstalker ring" }, { id = 15706, name = "Dungeoneering cape" } }, name = "The hoardstalker ring or Dungeoneering cape" },
      { name = "Food" },
      { id = 6103, name = "Crystal teleport seed" },
      { id = 1052, name = "The Sixth-Age circuit, modified diviner's headwear, or cape of legends" },
      { id = 3867, name = "Games necklace" },
      { id = 33721, name = "Tirannwn quiver 3 or 4" },
      "natureSentinelOutfit"
    }
  },
  enemies = {
    { name = "Multiple Crystal Shapeshifters (level 112; not needed if using the skilling option)" },
    {
      name = "Multiple shadows truthful, blissful or Manifest shadows (levels 98, 112 and 126 respectively; not needed if using other methods)"
    }
  },
  rewards = {
    other = {
      "90,000 Agility XP lamp",
      "90,000 Crafting XP lamp",
      "90,000 Herblore XP lamp",
      "90,000 Prayer XP lamp",
      "90,000 Slayer XP lamp",
      "90,000 Woodcutting XP lamp",
      "90,000 Divination XP lamp",
      "Access to Seren spells and prayers",
      "Access to post-quest content on Tarddiad"
    }
  },
  steps = {
    {
      id = "s9298",
      highlights = {
        { id = 21532, coords = { 2174, 3352, 0 }, kind = "npc", name = "Eluned" }
      },
      text = "Talk to Eluned in the Ithell Clan district. (Chat 1-OK)",
      trackerValue = 0
    },
    {
      id = "s9299",
      text = "Climb the stairs in the Tower of Voices. (Chat 1-2-3-1-3)",
      trackerValue = 1
    },
    {
      id = "s9300",
      text = "Use the enchanted key on Lady Trahaearn she will attune it.",
      trackerValue = 2
    },
    { id = "s9301", text = "Items needed: Enchanted key, 1 free inventory space", trackerValue = 3 },
    {
      id = "s9302",
      text = "Items recommended: Sixth-Age circuit to teleport to Guthix's shrine or Master archaeologist's outfit to teleport to Stormguard Citadel",
      trackerValue = 4
    },
    {
      id = "s9303",
      text = "Go to Guthix's shrine in the caves north-west of the Legends' Guild entrance.",
      trackerValue = 5
    },
    {
      id = "s9304",
      text = "Walk up to Guthix as close as possible and rub the enchanted key.",
      trackerValue = 6
    },
    { id = "s9305", text = "Talk to Guthix. (Chat 1-4)", trackerValue = 7 },
    { id = "s9306", text = "Go west and talk to Haluned. (Chat 1-1-2-3)", trackerValue = 8 },
    { id = "s9307", text = "Talk to Guthix. (Chat 2-~)", trackerValue = 9 },
    {
      id = "s9308",
      text = "Return to the conclave in the Tower of Voices. (Chat 1)",
      trackerValue = 10
    },
    { id = "s9309", text = "Talk to everyone except Eluned.", trackerValue = 11 },
    {
      id = "s9310",
      text = "Read Baxtorian's journal, given to you by Arianwyn.",
      trackerValue = 12
    },
    { id = "s9311", text = "The four shards may be obtained in any order", trackerValue = 13 },
    {
      id = "s9312",
      text = "Items needed: Trahaearn exoskeleton set, 1 free inventory space",
      trackerValue = 14
    },
    { id = "s9313", text = "Items recommended: crystal teleport seed", trackerValue = 15 },
    { id = "s9314", text = "Equip the Trahaearn exoskeleton set.", trackerValue = 16 },
    { id = "s9315", text = "Investigate the well in Lletya. (Chat 1)", trackerValue = 17 },
    {
      id = "s9316",
      text = "Attempt to pass the Trahaearn automaton mk V. (Chat 4-3-2-3)",
      trackerValue = 18
    },
    { id = "s9317", text = "Take the Seren shard (prudence).", trackerValue = 19 },
    {
      id = "s9318",
      text = "Items needed: grand defence potion, 3 free inventory spaces",
      trackerValue = 20
    },
    {
      id = "s9319",
      text = "Items recommended: crystal teleport seed, Tirannwn quiver 3 or 4, Nature's sentinel outfit to teleport to the currently active crystal tree",
      trackerValue = 21
    },
    {
      id = "s9320",
      text = "Talk to Coeden, the living tree surrounded by ivy in the Crwys Clan district. (Chat 1)",
      trackerValue = 22
    },
    {
      id = "s9321",
      text = "Click on the elven clan symbols which appear throughout the dialogue.",
      trackerValue = 23
    },
    {
      id = "s9322",
      text = "You will receive a wintercup mushroom. Pick a bloodcap mushroom just west of the Tirannwn mushroom farming patch. It can be reached by teleporting to the Tirannwn lodestone and going west through the dense forest. Players with a Tirannwn quiver 3 or 4 can use it to teleport directly to the mushroom patch.",
      trackerValue = 24
    },
    {
      id = "s9323",
      info = { "To find a crystal tree, you need to look at the image and find a crystal tree, if it's not active right click it and press look at, this will point you to an active crystal tree" },
      text = "Combine the mushrooms with a grand defence potion to create an Elixir of Revealment. Travel to the currently active crystal tree (excluding the one in Prifddinas) and use the elixir on any of the tree's shards. Players with the Nature's sentinel outfit can teleport there directly.",
      trackerValue = 25
    },
    {
      id = "s9324",
      text = "Enter the cave entrance that appears and take the Seren shard (harmony).",
      trackerValue = 26
    },
    {
      id = "s9325",
      text = "Items needed: Glarial's amulet and rope or hoardstalker ring/Dungeoneering cape, 2 free inventory spaces",
      trackerValue = 27
    },
    { id = "s9326", text = "Items recommended: Games necklace", trackerValue = 28 },
    { id = "s9327", text = "Go to the Waterfall Dungeon.", trackerValue = 29 },
    {
      id = "s9328",
      text = "It can be reached by teleporting to the Baxtorian Falls resource dungeon or by boarding the log raft at the top of Baxtorian Falls, using a rope on the rock and then the dead tree, and entering the door.",
      trackerValue = 30
    },
    { id = "s9329", text = "Enter the eastern room.", trackerValue = 31 },
    { id = "s9330", text = "Search the odd coloured crate to find a key.", trackerValue = 32 },
    {
      id = "s9331",
      text = "Ensure you have read Baxtorian's journal, then proceed to western room and enter through the two doors to the north.",
      trackerValue = 33
    },
    {
      id = "s9332",
      text = "Investigate the statue of King Baxtorian. (Chat 2-4)",
      trackerValue = 34
    },
    { id = "s9333", text = "Take the Seren shard (integrity).", trackerValue = 35 },
    { id = "s9334", text = "Items needed: three light cores", trackerValue = 36 },
    { id = "s9335", text = "Items recommended: crystal teleport seed", trackerValue = 37 },
    {
      id = "s9336",
      text = "Go to the Corrupted Seren Stone in the Hefin Cathedral, located in the northern-most part of Prifddinas, a chatbox will appear at the top of the steps. (Chat 1-2)",
      trackerValue = 38
    },
    {
      id = "s9337",
      text = "Lady Hefin will lead you through the 3 sets of poses and incantations, starting with 3 poses and 3 words, then 4, then 5 poses and words. After she speaks each incantation, you must speak the words in the same order she did.",
      trackerValue = 39
    },
    {
      id = "s9338",
      text = "Consider writing down the first letter of every word of the incantations.",
      trackerValue = 40
    },
    {
      id = "s9339",
      text = "Items needed: Seren shard (harmony), Seren shard (prudence), Seren shard (integrity), and Seren shard (wisdom)",
      trackerValue = 41
    },
    {
      id = "s9340",
      text = "Items recommended: Sixth-Age circuit, combat equipment, and food, your best tools if you skill for the shards instead of kill",
      trackerValue = 42
    },
    {
      id = "s9341",
      text = "Return to the Tower of Voices and climb up the stairs. (Chat 1)",
      trackerValue = 43
    },
    { id = "s9342", text = "There will be a short cutscene.", trackerValue = 44 },
    {
      id = "s9343",
      text = "Go up the stairs again to return to the conclave. (Chat 1)",
      trackerValue = 45
    },
    { id = "s9344", text = "Give the Seren shards to the respective Elders:", trackerValue = 46 },
    { id = "s9345", text = "Lady Meilyr or Lord Crwys - Harmony", trackerValue = 47 },
    { id = "s9346", text = "Lady Hefin or Lord Amlodd - Wisdom", trackerValue = 48 },
    { id = "s9347", text = "Lord Iorwerth or Arianwyn - Integrity", trackerValue = 49 },
    { id = "s9348", text = "Lady Ithell or Lady Trahaearn - Prudence", trackerValue = 50 },
    {
      id = "s9349",
      text = "Talk to Morvran in the Iorwerth Clan district. (Chat 1)",
      trackerValue = 51
    },
    { id = "s9350", text = "Enter the western door in the Grand Library.", trackerValue = 52 },
    {
      id = "s9351",
      text = "Take the Seren shard (dark) in the south-western corner on the edge of the platform. (Chat ~)",
      trackerValue = 53
    },
    { id = "s9352", text = "Return to the conclave in the Tower of Voices.", trackerValue = 54 },
    { id = "s9353", text = "Go to the World Gate.", trackerValue = 55 },
    {
      id = "s9354",
      info = { "There is currently a bug where the symbol is not synchronised with its actual rotation direction. The first sentence of the description on the \"Travel to Tarddiad\" prompt when you attempt to enter the World Gate is \"Through the gate you see a world covered almost entirely by trees.\"" },
      text = "Rotate the controls in front of the World Gate until \"1\" appears on the gate (not | ).",
      trackerValue = 56
    },
    { id = "s9355", text = "The world gate icon for Tarddiad", trackerValue = 57 },
    { id = "s9356", text = "Enter the World Gate.", trackerValue = 58 },
    {
      id = "s9357",
      text = "Obtain 50 Tarddian crystals by killing crystal shapeshifters, or by mining solid crystals, chopping branching crystals, or fishing floating crystals to collect 150 crystal fragments and exchanging them with Angof to the north at a ratio of 3 fragments to 1 crystal. (Fishing is the quickest, by the rock paths)",
      trackerValue = 59
    },
    {
      id = "s9358",
      text = "Talk to Angof to get the last piece of the Song of Restoration. (Chat 1-5)",
      trackerValue = 60
    },
    {
      id = "s9359",
      text = "Return to the Tower of Voices by talking to Eluned. (Chat 1)",
      trackerValue = 61
    },
    {
      id = "s9360",
      text = "If Eluned is beside Angof, you can return with her.",
      trackerValue = 62
    },
    { id = "s9361", text = "Climb up the stairs. (Chat 1)", trackerValue = 63 },
    {
      id = "s9362",
      info = { "Talk to Lady Ithell if you don't arrive at Freneskae" },
      text = "Watch the cutscene and go through the dialogue. Skipping won't work. At the end of the cutscene you will arrive on Freneskae with Seren in your arms. (If the options don't pop up leave and return to the room) (Chat ~-~-~-1-1)",
      trackerValue = 64
    },
    { id = "s9363", text = "Avoid Muspah attacks by walking around.", trackerValue = 65 },
    { id = "s9364", text = "Talk to Zaros.", trackerValue = 66 },
    {
      id = "s9365",
      text = "There are three rings in the puzzle: outer, middle and core. To solve the puzzles, rotate any crystal from each ring as many times and in the direction specified below.",
      trackerValue = 67
    },
    { id = "s9366", text = "Puzzle 1 Outer ring: +2 (2x clockwise)", trackerValue = 68 },
    { id = "s9367", text = "Middle ring: -2 (2x anti-clockwise)", trackerValue = 69 },
    { id = "s9368", text = "Core ring: -1 (1x anti-clockwise)", trackerValue = 70 },
    { id = "s9369", text = "Puzzle 2", trackerValue = 71 },
    { id = "s9370", text = "Outer ring: +2 (2x clockwise)", trackerValue = 72 },
    { id = "s9371", text = "Middle ring: +1 (1x clockwise)", trackerValue = 73 },
    { id = "s9372", text = "Core ring: -2 (2x anti-clockwise)", trackerValue = 74 },
    { id = "s9373", text = "Puzzle 3", trackerValue = 75 },
    { id = "s9374", text = "Outer ring: 0 (no movement)", trackerValue = 76 },
    { id = "s9375", text = "Middle ring: -2 (2x anti-clockwise)", trackerValue = 77 },
    { id = "s9376", text = "Core ring: -3 (3x anti-clockwise)", trackerValue = 78 },
    { id = "s9377", text = "Puzzle 4", trackerValue = 79 },
    { id = "s9378", text = "Outer ring: -2 (2x anti-clockwise)", trackerValue = 80 },
    { id = "s9379", text = "Middle ring: +2 (2x clockwise)", trackerValue = 81 },
    { id = "s9380", text = "Core ring: -2 (2x anti-clockwise)", trackerValue = 82 },
    { id = "s9381", text = "Seren's return", trackerValue = 83 },
    { id = "s9382", text = "Talk to Seren. (Chat ~-1)", trackerValue = 84 },
    { id = "s9383", text = "Return to the conclave in the Tower of Voices.", trackerValue = 85 },
    { id = "s9384", text = "Quest complete!", trackerValue = 86 }
  },
  spec = "1.0"
}
