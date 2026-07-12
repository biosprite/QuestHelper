return {
  id = "themightyfall",
  title = "The Mighty Fall",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Attack", level = 79, text = "79 Attack" },
      { skill = "Constitution", level = 78, text = "78 Constitution" },
      { skill = "Defence", level = 72, text = "72 Defence" },
      { skill = "Slayer", level = 69, text = "69 Slayer" },
      { skill = "Strength", level = 79, text = "79 Strength" }
    },
    quests = {
      { title = "Land of the Goblins" },
      { title = "Another Slice of H.A.M." },
      { title = "Death to the Dorgeshuun" },
      { title = "The Lost Tribe" },
      { title = "The Dig Site" },
      { title = "The Giant Dwarf" },
      { title = "Fishing Contest" },
      { title = "My Arm's Big Adventure" },
      { title = "Eadgar's Ruse" },
      { title = "Troll Stronghold" },
      { title = "Death Plateau" },
      { title = "Druidic Ritual" },
      { title = "The Feud" },
      { title = "Jungle Potion" },
      { title = "Missing, Presumed Death" },
      { title = "What Lies Below" }
    },
    other = {
      { text = "Rescue Mad Eadgar from the Troll Stronghold" },
      { text = "Work on the Tai Bwo Wannai Cleanup" }
    }
  },
  itemsRequired = {
    { name = "Light source" }
  },
  recommended = {
    items = {
      { name = "The Chosen Commander" },
      { name = "Combat equipment, potions and food" },
      { name = "The Hunt for Surok (miniquest)" },
      { id = 11060, name = "Goblin village spheres or mind altar tablets or a Bandosian token" },
      { id = 10972, name = "Dorgesh-Kaan spheres" },
      { name = "Wicked hood for a teleport to the water altar and quick access to Lumbridge Swamp" }
    }
  },
  enemies = {
    { name = "5 human infiltrators (levels 98-112)" },
    { name = "Yelps (level 84)" },
    { name = "5 Yelps's bodyguards (level 112)" },
    { name = "Lol (level 110)" },
    { name = "General Graardor (level 210)" }
  },
  rewards = {
    other = {
      "75,000 combat XP lamp",
      "50,000 combat XP lamp",
      "80,000 Attack XP",
      "80,000 Strength XP",
      "Kyzaj and the ability to add a Bandos hilt to it",
      "Kyzaj override for mauls",
      "'the Champion' title",
      "Bandos's Memories book",
      "Access to the God Wars Dungeon Teleport spell",
      "Improved drops from Bork"
    }
  },
  steps = {
    { id = "s9497", text = "Items needed: Light source", trackerValue = 0 },
    {
      id = "s9498",
      dialog = { "How can I help?", "Accept Quest", "[Any option]" },
      highlights = {
        { id = 5858, coords = { 2730, 5364, 1 }, kind = "npc", name = "Ur-tag" }
      },
      text = "Speak to councillor [Ur-tag](https://runescape.wiki/w/Ur-tag) in the north-easternmost house on the 3rd floor^([US]) (upstairs) of Dorgesh-Kaan. (Chat 2-OK-2)",
      trackerValue = 1
    },
    {
      id = "s9499",
      highlights = {
        { coords = { 3163, 3168, 0 }, kind = "tile" }
      },
      text = "Go to the dark hole under the hollow tree in the Lumbridge Swamps.",
      trackerValue = 2
    },
    {
      id = "s9500",
      text = "Descend into the cave. Speak to any NPC to be directed to the leaders.",
      trackerValue = 3
    },
    {
      id = "s9501",
      dialog = { "[Any option]", "Enough questions.", "[Any option]", "[Any option]", "[Any option]", "I'm done here." },
      text = "Speak to one of the leaders and suggest a candidate for the new leader (Chat ~-5-~-~-~-2) to continue. The leaders will not agree and will insist upon having a Kyzaj Tournament to determine the new leader.",
      trackerValue = 4
    },
    {
      id = "s9502",
      dialog = { "They don't stand a chance!" },
      highlights = {
        { id = 30396, coords = { 2734, 5364, 1 }, kind = "npc", name = "Zanik" }
      },
      text = "Return to Dorgesh-Kaan and speak to Zanik, who is still with Ur-tag (Where you started the quest). (Chat 2)",
      trackerValue = 5
    },
    {
      id = "s9503",
      dialog = { "What do you mean, dying?", "Go on.", "Don't say that. We can still save them." },
      highlights = {
        { id = 30396, coords = { 2970, 3483, 1 }, kind = "npc", name = "Zanik" }
      },
      info = { "A teleport using the Wicked hood to the mind altar, or a Goblin Village sphere can be used." },
      text = "Travel to the Bandosian camp on the east side of the Goblin Village and talk to Zanik once more. (Chat 1-2-1)",
      trackerValue = 6
    },
    {
      id = "s9504",
      highlights = {
        { coords = { 2977, 3493, 0 }, kind = "tile" }
      },
      text = "Items needed: Weapons, Armour Enter the portal to travel to Yu'biusk.",
      trackerValue = 7
    },
    {
      id = "s9505",
      dialog = { "I have no more rules questions.", "I have no more questions." },
      highlights = {
        { id = 28447, coords = { 1316, 5091, 0 }, kind = "npc", name = "Zarador" },
        { coords = { 1302, 5099, 0 }, kind = "tile" }
      },
      text = "Go up one ladder and travel to the north-east corner to talk to Zarador, who will explain the rules of the tournament. (Chat 4-3)",
      trackerValue = 8
    },
    {
      id = "s9506",
      dialog = { "Enough questions.", "Great, thanks!" },
      highlights = {
        { id = 19381, coords = { 1259, 5070, 0 }, kind = "npc", name = "My Arm" },
        { id = 19383, coords = { 1261, 5070, 0 }, kind = "npc", name = "Burntmeat" },
        { coords = { 1266, 5071, 0 }, kind = "tile" },
        { coords = { 1260, 5061, 0 }, kind = "tile" }
      },
      text = "Head to your camp (travel west, down 2 ladders into a small room with a cooking pot) and talk to Burntmeat or My Arm. (Chat 4-1-1)",
      trackerValue = 9
    },
    {
      id = "s9507",
      dialog = { "That sure is a mystery." },
      text = "Continue the chat dialogue while a goblin messenger arrives to announce the details of your first fight (don't try to talk to him directly). He reveals that your first opponent is Yelps, champion of the goblins. (Chat 1)",
      trackerValue = 10
    },
    {
      id = "s9508",
      text = "Kill the human infiltrator when he appears. If Burntmeat doesn't suggest searching his body, check the normal guide for possible solutions to progress the quest.",
      trackerValue = 11
    },
    {
      id = "s9509",
      dialog = { "I'll get right on it." },
      highlights = {
        { id = 28447, coords = { 1316, 5091, 0 }, kind = "npc", name = "Zarador" }
      },
      text = "Return east to Zarador. (Chat 1)",
      trackerValue = 12
    },
    { id = "s9510", text = "Talk to the following goblins and kill them:", trackerValue = 13 },
    {
      id = "s9511",
      dialog = { "What is this secret weapon?", "Soldier! At attention!", "Are you really a human in disguise?", "(He's a human in disguise!)" },
      text = "Goblin guard, climb up the ladder south of Zarador, then south-east next to a big chest. (Chat 1-2-3-1)",
      trackerValue = 14
    },
    {
      id = "s9512",
      dialog = { "What are you doing here?", "You seem particularly surly.", "Are you really a human in disguise?", "(He's a human in disguise!)" },
      text = "Goblin guard at the crossroads west of Zarador. (Chat 1-2-3-1)",
      trackerValue = 15
    },
    {
      id = "s9513",
      dialog = { "Where have you been getting the goutweed from?", "Why is your name Trowel?", "Are you really a human in disguise?", "(He's a human in disguise!)" },
      text = "Goblin guard in the Troll tower near the entrance. (Chat 1-2-3-1)",
      trackerValue = 16
    },
    {
      id = "s9514",
      dialog = { "Why are you pretending to be an ork?", "Is it easy being green?", "Are you really a human in disguise?", "(He's a human in disguise!)" },
      text = "Goblin ork, in the Ork Tower next to Bork. (Chat 1-2-3-1)",
      trackerValue = 17
    },
    {
      id = "s9515",
      dialog = { "Isn't the camp set up already?", "A goblin... cleaning?", "Are you really a human in disguise?", "(He's a human in disguise!)", "[Any option]" },
      text = "Goblin cleaner in the Goblin camp to the west, near Yelps. (Chat 1-2-3-1)",
      trackerValue = 18
    },
    { id = "s9516", text = "Items needed: Weapon, Armour, food, potions", trackerValue = 19 },
    {
      id = "s9517",
      text = "If you die during the tournament, your gravestone will appear outside the Yu'biusk portal.",
      trackerValue = 20
    },
    {
      id = "s9518",
      text = "Return to Zarador once all infiltrators have been dealt with. (Chat ~)",
      trackerValue = 21
    },
    {
      id = "s9519",
      text = "Use the bank chest beside Zarador to bank any forbidden items. He will also explain the rules of the tournament. Talk to him once more to begin the tournament.",
      trackerValue = 22
    },
    { id = "s9520", text = "Your first opponent is Yelps, the goblin champion.", trackerValue = 23 },
    { id = "s9521", text = "Kill his bodyguards quickly.", trackerValue = 24 },
    {
      id = "s9522",
      text = "When he spins try to avoid him, he'll throw coins on the spot where he will teleport to and spin next. He will spin at 4-5 locations before cooling down. Avoid standing close to either Yelps or the coins he throws when he is using his spin attack.",
      trackerValue = 25
    },
    {
      id = "s9523",
      text = "Within the blue area (this cannot be seen if you have your idle animations on \"few\"), he will deal heavy damage over time.",
      trackerValue = 26
    },
    {
      id = "s9524",
      text = "After defeating Yelps, you can choose to kill or spare him. (Chat ~)",
      trackerValue = 27
    },
    {
      id = "s9525",
      text = "After you have made your choice speak to Zanik outside of the portal. (Chat ~-3)",
      trackerValue = 28
    },
    {
      id = "s9526",
      text = "Return to Zarador after talking to Zanik. He will inform you that your next opponent is Lol, the troll champion. (Chat 1)",
      trackerValue = 29
    },
    {
      id = "s9527",
      text = "You cannot wear armour in this fight (including auras, pocket items, and jewellery). To check which items you cannot bring, just try to start the battle. Lol is protected from ranged, necromancy and magic, meaning said damage is greatly reduced, so melee must be used.",
      trackerValue = 30
    },
    {
      id = "s9528",
      text = "When you are ready, talk to Zarador again to enter the fight.",
      trackerValue = 31
    },
    {
      id = "s9529",
      text = "Lol will throw rocks at you that deal heavy damage if you don't move, similar to ranger trolls' special attack. These can be destroyed, inflicting light damage; otherwise, they will explode later inflicting a greater amount of damage, although this damage can be avoided by standing more than 2 squares away from all rocks.",
      trackerValue = 32
    },
    {
      id = "s9530",
      text = "Try to dodge Lol's rock-throwing attack in such a way that all the rocks will be concentrated in a corner of the arena. When warned a rock is being thrown, step one space to the side, repeating in a clockwise or anticlockwise fashion.",
      trackerValue = 33
    },
    {
      id = "s9531",
      text = "After Lol has been defeated, you must once again choose to kill or spare him. (Chat ~)",
      trackerValue = 34
    },
    {
      id = "s9532",
      text = "Talk to Zarador again and, after some dialogue, he will give you a weapon known as the Kyzaj, the namesake of the tournament. He will tell you that you must use it against your final opponent, General Graardor, the champion of the ourgs. (Chat 3)",
      trackerValue = 35
    },
    {
      id = "s9533",
      text = "Talk to Zanik outside of the portal and she will explain a bit about the Kyzaj and teach you how to wield and use it. (Chat 3)",
      trackerValue = 36
    },
    {
      id = "s9534",
      text = "When you are ready to begin the final battle, return to Zarador and talk to him.",
      trackerValue = 37
    },
    {
      id = "s9535",
      text = "In this fight you cannot bring in your own weapons, and prayer is disabled. You may equip armour and jewellery, although non-combat items and runes are forbidden. The Kyzaj will automatically equip itself once the fight starts, and you will not be able to equip it beforehand.",
      trackerValue = 38
    },
    {
      id = "s9536",
      text = "Graardor attacks exclusively with melee, using his own Kyzaj to attack instead of his fists like he usually does. He has a number of special abilities that you must watch out for:",
      trackerValue = 39
    },
    {
      id = "s9537",
      text = "He will occasionally raise his Kyzaj to his side and use a sweeping attack, dealing 40% of your maximum life points. This can be avoided by stepping two squares to the side. Do not try to back up, the platform is small.",
      trackerValue = 40
    },
    {
      id = "s9538",
      text = "Graardor will periodically smash the centre of the platform, causing a large blast. The damage caused by these blasts is unavoidable, although the amount taken depends on how close you are to the centre of the arena. The further away you are from the centre, the less damage you take.",
      trackerValue = 41
    },
    {
      id = "s9539",
      text = "When he shouts \"GLORY TO BANDOS!\", he will break off part of the arena you are standing on into the deadly fluid below, dealing heavy damage and ending any combo attacks you have going. This can be avoided by moving away before he does.",
      trackerValue = 42
    },
    {
      id = "s9540",
      text = "If run under, Graardor will perform a stomp attack, dealing considerable damage and stunning you.",
      trackerValue = 43
    },
    {
      id = "s9541",
      text = "Zarador throws Zanik into the arena, giving you two choices: you may either slay Zanik or spare her.",
      trackerValue = 44
    },
    {
      id = "s9542",
      text = "Slaying Zanik not only disqualifies you from the fight and results in Graardor becoming the new Bandosian leader, but also shows you to be a true Bandosian before the assembled horde.",
      trackerValue = 45
    },
    {
      id = "s9543",
      text = "Sparing Zanik allows her to become the new Bandosian leader.",
      trackerValue = 46
    },
    {
      id = "s9544",
      text = "Regardless of your choice, the feud between the cave goblins and Bandosians will be resolved.",
      trackerValue = 47
    },
    {
      id = "s9545",
      text = "Your Kyzaj appearance will initially depend upon your decision to kill or spare Zanik (you receive the Bloodied kyzaj if you kill her or the Honourable kyzaj if you spare her), but these can be freely exchanged after the quest.",
      trackerValue = 48
    },
    {
      id = "s9546",
      text = "If you chose to kill Zanik, you must speak to General Graardor to find out his plans (Graardor can be found by going south from Zarador, up the ladder, and taking the first pathway to the west to the bank spot).",
      trackerValue = 49
    },
    {
      id = "s9547",
      text = "If you chose to spare Zanik, you must speak to her and find out her plans (Zanik is standing next to Zarador).",
      trackerValue = 50
    },
    { id = "s9548", text = "Speak to Zanik one final time.", trackerValue = 51 },
    { id = "s9549", text = "Return to Ur-tag in Dorgesh-Kaan.", trackerValue = 52 },
    { id = "s9550", text = "Congratulations, quest complete!", trackerValue = 53 }
  },
  spec = "1.0"
}
