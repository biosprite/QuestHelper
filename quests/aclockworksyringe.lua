return {
  id = "aclockworksyringe",
  title = "A Clockwork Syringe",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 62, text = "62 Construction" },
      { skill = "Defence", level = 76, text = "76 Defence" },
      { skill = "Dungeoneering", level = 50, text = "50 Dungeoneering" },
      { skill = "Slayer", level = 61, text = "61 Slayer" },
      { skill = "Smithing", level = 74, text = "74 Smithing" },
      { skill = "Summoning", level = 65, text = "65 Summoning" },
      { skill = "Thieving", level = 74, text = "74 Thieving" }
    },
    quests = {
      { title = "Rocking Out" },
      { title = "The Great Brain Robbery" },
      { title = "Creature of Fenkenstrain" },
      { title = "The Restless Ghost" },
      { title = "Priest in Peril" },
      { title = "Cabin Fever" },
      { title = "Pirate's Treasure" },
      { title = "Rum Deal" },
      { title = "Zogre Flesh Eaters" },
      { title = "Recipe for Disaster: Freeing Pirate Pete" },
      { title = "Recipe for Disaster: Another Cook's Quest" },
      { title = "Cook's Assistant" }
    }
  },
  itemsRequired = {
    { id = 7535, name = "Diving apparatus (obtainable during quest)" },
    { id = 7534, name = "Fishbowl helmet (obtainable during quest)" },
    { name = "At least six free inventory spaces" }
  },
  recommended = {
    items = {
      { name = "Combat gear" },
      { id = 143, name = "Prayer potions" },
      { id = 20958, name = "Antipoison, prayer book with holy symbol, or a poison purge aura" },
      { name = "Food" },
      { id = 4251, name = "Ectophial" },
      { id = 4081, name = "Salve amulet (e)" },
      { name = "Dungeoneering Cape for Braindeath Island 'Rum'-geon teleport" }
    }
  },
  enemies = {
    {
      name = "Level 120 foe that uses melee and ranged, and can drain your Constitution, and a multi-way combat dungeon."
    },
    { name = "3 Grimterns (level 70)" },
    { name = "Barrelchest Mk II (level 98)" },
    {
      name = "Beware of particularly strong General malpractitioners and 'rum'-pumped crabs, who hit high and are poisonous."
    }
  },
  rewards = {
    other = {
      "18,000 Smithing XP",
      "18,000 Thieving XP",
      "15,000 Summoning XP",
      "11,250 Construction XP",
      "11,000 Slayer XP",
      "5,000 Dungeoneering XP",
      "19,000 Defence XP",
      "Access to a new combat 'rum'geon on Braindeath Island",
      "Pirate spell sheet allowing quick transport between Mos Le'Harmless and Braindeath Island"
    }
  },
  steps = {
    {
      id = "s7524",
      highlights = {
        { coords = { 2951, 3226, 0 }, kind = "tile" },
        { coords = { 2950, 3226, 0 }, kind = "tile" },
        { coords = { 2950, 3225, 0 }, kind = "tile" },
        { coords = { 2950, 3224, 0 }, kind = "tile" },
        { coords = { 2951, 3224, 0 }, kind = "tile" },
        { coords = { 2951, 3223, 0 }, kind = "tile" },
        { coords = { 2950, 3223, 0 }, kind = "tile" },
        { coords = { 2951, 3225, 0 }, kind = "tile" },
        { coords = { 2755, 3177, 0 }, kind = "tile" },
        { coords = { 2755, 3176, 0 }, kind = "tile" },
        { coords = { 2754, 3176, 0 }, kind = "tile" },
        { coords = { 2754, 3177, 0 }, kind = "tile" },
        { coords = { 2754, 3178, 0 }, kind = "tile" },
        { coords = { 2754, 3179, 0 }, kind = "tile" },
        { coords = { 2755, 3179, 0 }, kind = "tile" },
        { coords = { 2755, 3180, 0 }, kind = "tile" },
        { coords = { 2754, 3180, 0 }, kind = "tile" },
        { coords = { 2755, 3178, 0 }, kind = "tile" },
        { coords = { 2670, 3630, 0 }, kind = "tile" },
        { coords = { 2671, 3630, 0 }, kind = "tile" },
        { coords = { 2671, 3629, 0 }, kind = "tile" },
        { coords = { 2670, 3629, 0 }, kind = "tile" },
        { coords = { 2669, 3629, 0 }, kind = "tile" },
        { coords = { 2668, 3629, 0 }, kind = "tile" },
        { coords = { 2667, 3629, 0 }, kind = "tile" },
        { coords = { 2667, 3630, 0 }, kind = "tile" },
        { coords = { 2668, 3630, 0 }, kind = "tile" },
        { coords = { 2669, 3630, 0 }, kind = "tile" },
        { coords = { 2166, 3332, 0 }, kind = "tile" },
        { coords = { 3340, 3002, 0 }, kind = "tile" },
        { coords = { 3341, 3002, 0 }, kind = "tile" },
        { coords = { 3341, 3001, 0 }, kind = "tile" },
        { coords = { 3340, 3001, 0 }, kind = "tile" },
        { coords = { 3339, 3001, 0 }, kind = "tile" },
        { coords = { 3338, 3001, 0 }, kind = "tile" },
        { coords = { 3337, 3001, 0 }, kind = "tile" },
        { coords = { 3337, 3002, 0 }, kind = "tile" },
        { coords = { 3338, 3002, 0 }, kind = "tile" },
        { coords = { 3339, 3002, 0 }, kind = "tile" },
        { coords = { 2880, 3452, 0 }, kind = "tile" },
        { coords = { 2880, 3451, 0 }, kind = "tile" },
        { coords = { 2880, 3450, 0 }, kind = "tile" },
        { coords = { 2879, 3450, 0 }, kind = "tile" },
        { coords = { 2879, 3451, 0 }, kind = "tile" },
        { coords = { 2879, 3452, 0 }, kind = "tile" },
        { coords = { 2879, 3453, 0 }, kind = "tile" },
        { coords = { 2879, 3454, 0 }, kind = "tile" },
        { coords = { 2880, 3454, 0 }, kind = "tile" },
        { coords = { 2880, 3455, 0 }, kind = "tile" },
        { coords = { 2879, 3455, 0 }, kind = "tile" },
        { coords = { 2880, 3453, 0 }, kind = "tile" },
        { coords = { 2544, 3097, 0 }, kind = "tile" },
        { coords = { 2545, 3097, 0 }, kind = "tile" },
        { coords = { 2545, 3098, 0 }, kind = "tile" },
        { coords = { 2544, 3098, 0 }, kind = "tile" },
        { coords = { 2543, 3098, 0 }, kind = "tile" },
        { coords = { 2542, 3098, 0 }, kind = "tile" },
        { coords = { 2541, 3098, 0 }, kind = "tile" },
        { coords = { 2541, 3097, 0 }, kind = "tile" },
        { coords = { 2542, 3097, 0 }, kind = "tile" },
        { coords = { 2543, 3097, 0 }, kind = "tile" },
        { coords = { 3122, 2636, 0 }, kind = "tile" },
        { coords = { 3122, 2635, 0 }, kind = "tile" },
        { coords = { 3124, 2635, 0 }, kind = "tile" },
        { coords = { 3124, 2636, 0 }, kind = "tile" },
        { coords = { 3123, 2635, 0 }, kind = "tile" },
        { coords = { 3121, 2635, 0 }, kind = "tile" },
        { coords = { 3121, 2636, 0 }, kind = "tile" },
        { coords = { 3125, 2636, 0 }, kind = "tile" },
        { coords = { 3125, 2635, 0 }, kind = "tile" },
        { coords = { 3123, 2636, 0 }, kind = "tile" },
        { coords = { 4194, 926, 0 }, kind = "tile" },
        { coords = { 4192, 926, 0 }, kind = "tile" },
        { coords = { 4193, 927, 0 }, kind = "tile" },
        { coords = { 4194, 927, 0 }, kind = "tile" },
        { coords = { 4193, 926, 0 }, kind = "tile" }
      },
      text = "Go to your player-owned house portal (POH Portal), and attempt to enter your house.",
      trackerValue = 0
    },
    {
      id = "s7525",
      dialog = { "A Clockwork Syringe.", "Yes." },
      highlights = {
        { coords = { 2951, 3226, 0 }, kind = "tile" },
        { coords = { 2950, 3226, 0 }, kind = "tile" },
        { coords = { 2950, 3225, 0 }, kind = "tile" },
        { coords = { 2950, 3224, 0 }, kind = "tile" },
        { coords = { 2951, 3224, 0 }, kind = "tile" },
        { coords = { 2951, 3223, 0 }, kind = "tile" },
        { coords = { 2950, 3223, 0 }, kind = "tile" },
        { coords = { 2951, 3225, 0 }, kind = "tile" },
        { coords = { 2755, 3177, 0 }, kind = "tile" },
        { coords = { 2755, 3176, 0 }, kind = "tile" },
        { coords = { 2754, 3176, 0 }, kind = "tile" },
        { coords = { 2754, 3177, 0 }, kind = "tile" },
        { coords = { 2754, 3178, 0 }, kind = "tile" },
        { coords = { 2754, 3179, 0 }, kind = "tile" },
        { coords = { 2755, 3179, 0 }, kind = "tile" },
        { coords = { 2755, 3180, 0 }, kind = "tile" },
        { coords = { 2754, 3180, 0 }, kind = "tile" },
        { coords = { 2755, 3178, 0 }, kind = "tile" },
        { coords = { 2670, 3630, 0 }, kind = "tile" },
        { coords = { 2671, 3630, 0 }, kind = "tile" },
        { coords = { 2671, 3629, 0 }, kind = "tile" },
        { coords = { 2670, 3629, 0 }, kind = "tile" },
        { coords = { 2669, 3629, 0 }, kind = "tile" },
        { coords = { 2668, 3629, 0 }, kind = "tile" },
        { coords = { 2667, 3629, 0 }, kind = "tile" },
        { coords = { 2667, 3630, 0 }, kind = "tile" },
        { coords = { 2668, 3630, 0 }, kind = "tile" },
        { coords = { 2669, 3630, 0 }, kind = "tile" },
        { coords = { 2166, 3332, 0 }, kind = "tile" },
        { coords = { 3340, 3002, 0 }, kind = "tile" },
        { coords = { 3341, 3002, 0 }, kind = "tile" },
        { coords = { 3341, 3001, 0 }, kind = "tile" },
        { coords = { 3340, 3001, 0 }, kind = "tile" },
        { coords = { 3339, 3001, 0 }, kind = "tile" },
        { coords = { 3338, 3001, 0 }, kind = "tile" },
        { coords = { 3337, 3001, 0 }, kind = "tile" },
        { coords = { 3337, 3002, 0 }, kind = "tile" },
        { coords = { 3338, 3002, 0 }, kind = "tile" },
        { coords = { 3339, 3002, 0 }, kind = "tile" },
        { coords = { 2880, 3452, 0 }, kind = "tile" },
        { coords = { 2880, 3451, 0 }, kind = "tile" },
        { coords = { 2880, 3450, 0 }, kind = "tile" },
        { coords = { 2879, 3450, 0 }, kind = "tile" },
        { coords = { 2879, 3451, 0 }, kind = "tile" },
        { coords = { 2879, 3452, 0 }, kind = "tile" },
        { coords = { 2879, 3453, 0 }, kind = "tile" },
        { coords = { 2879, 3454, 0 }, kind = "tile" },
        { coords = { 2880, 3454, 0 }, kind = "tile" },
        { coords = { 2880, 3455, 0 }, kind = "tile" },
        { coords = { 2879, 3455, 0 }, kind = "tile" },
        { coords = { 2880, 3453, 0 }, kind = "tile" },
        { coords = { 2544, 3097, 0 }, kind = "tile" },
        { coords = { 2545, 3097, 0 }, kind = "tile" },
        { coords = { 2545, 3098, 0 }, kind = "tile" },
        { coords = { 2544, 3098, 0 }, kind = "tile" },
        { coords = { 2543, 3098, 0 }, kind = "tile" },
        { coords = { 2542, 3098, 0 }, kind = "tile" },
        { coords = { 2541, 3098, 0 }, kind = "tile" },
        { coords = { 2541, 3097, 0 }, kind = "tile" },
        { coords = { 2542, 3097, 0 }, kind = "tile" },
        { coords = { 2543, 3097, 0 }, kind = "tile" },
        { coords = { 3122, 2636, 0 }, kind = "tile" },
        { coords = { 3122, 2635, 0 }, kind = "tile" },
        { coords = { 3124, 2635, 0 }, kind = "tile" },
        { coords = { 3124, 2636, 0 }, kind = "tile" },
        { coords = { 3123, 2635, 0 }, kind = "tile" },
        { coords = { 3121, 2635, 0 }, kind = "tile" },
        { coords = { 3121, 2636, 0 }, kind = "tile" },
        { coords = { 3125, 2636, 0 }, kind = "tile" },
        { coords = { 3125, 2635, 0 }, kind = "tile" },
        { coords = { 3123, 2636, 0 }, kind = "tile" },
        { coords = { 4194, 926, 0 }, kind = "tile" },
        { coords = { 4192, 926, 0 }, kind = "tile" },
        { coords = { 4193, 927, 0 }, kind = "tile" },
        { coords = { 4194, 927, 0 }, kind = "tile" },
        { coords = { 4193, 926, 0 }, kind = "tile" }
      },
      text = "Attempt to enter again and choose the \"A Clockwork Syringe\" option from your portal. (Chat 4-1)",
      trackerValue = 1
    },
    {
      id = "s7526",
      dialog = { "Accept Quest" },
      text = "Read the delivery note (Chat OK)",
      trackerValue = 2
    },
    {
      id = "s7527",
      dialog = { "A Clockwork Syringe.", "Yes." },
      highlights = {
        { coords = { 2951, 3225, 0 }, kind = "tile" },
        { coords = { 2755, 3178, 0 }, kind = "tile" },
        { coords = { 2669, 3630, 0 }, kind = "tile" },
        { coords = { 2166, 3332, 0 }, kind = "tile" },
        { coords = { 3339, 3002, 0 }, kind = "tile" },
        { coords = { 2880, 3453, 0 }, kind = "tile" },
        { coords = { 2543, 3097, 0 }, kind = "tile" },
        { coords = { 3123, 2636, 0 }, kind = "tile" },
        { coords = { 4193, 926, 0 }, kind = "tile" }
      },
      text = "Attempt to enter your house again and select the \"A Clockwork Syringe\" option once more. (Chat 4-1)",
      trackerValue = 3
    },
    {
      id = "s7528",
      dialog = { "Yes." },
      text = "Investigate the large crate. (Chat 1) and kill the level 98 Barrelchest Mk II.",
      trackerValue = 4
    },
    { id = "s7529", text = "Talk to the estate agent.", trackerValue = 5 },
    {
      id = "s7530",
      info = { "Torture the head using all five options." },
      text = "Interrogate the zombie head.",
      trackerValue = 6
    },
    {
      id = "s7531",
      text = "Interrogate it again when it reaches maximum stress.",
      trackerValue = 7
    },
    {
      id = "s7532",
      highlights = {
        { id = 25303, coords = { 3683, 2949, 1 }, kind = "npc", name = "Bill Teach" }
      },
      info = { "Speak about A Clockwork Syringe." },
      text = "Take the head to Bill Teach on The Adventurous (the boat) in Mos Le'Harmless. (Chat 1)",
      trackerValue = 8
    },
    {
      id = "s7534",
      highlights = {
        { coords = { 3668, 2995, 0 }, kind = "tile" }
      },
      text = "Go to the northernmost pub (Pub / Bar) (Joe's pub) in Mos Le'Harmless and sit in the chair in the north-east corner and ask Joe for a \"Long Drop\". (Chat 1)",
      trackerValue = 9
    },
    {
      id = "s7535",
      highlights = {
        { id = 25303, coords = { 3666, 9394, 0 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill and explain what happened.",
      trackerValue = 10
    },
    {
      id = "s7536",
      highlights = {
        { coords = { 3665, 9394, 0 }, kind = "tile" },
        { coords = { 3665, 9393, 0 }, kind = "tile" },
        { coords = { 3664, 9393, 0 }, kind = "tile" },
        { coords = { 3664, 9394, 0 }, kind = "tile" }
      },
      text = "Place-evidence on the table.",
      trackerValue = 11
    },
    {
      id = "s25296",
      highlights = {
        { id = 25303, coords = { 3666, 9394, 0 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill again.",
      trackerValue = 12
    },
    {
      id = "s25297",
      highlights = {
        { coords = { 3668, 9396, 0 }, kind = "tile" }
      },
      text = "Climb-up the ladder.",
      trackerValue = 13
    },
    {
      id = "s7537",
      dialog = { "Braindeath Island." },
      text = "Use the teleport scroll's option to travel to Braindeath Island. (Chat 1)",
      trackerValue = 14
    },
    {
      id = "s25298",
      dialog = { "Talk about A Clockwork Syringe.", "Talk about diving gear." },
      highlights = {
        { id = 25338, coords = { 2143, 5109, 1 }, kind = "npc", name = "Captain Braindeath" }
      },
      info = { "Get a diving apparatus and a fishbowl helmet from him, if you don't already have them. (Chat 2)" },
      text = "Speak to Captain Braindeath. (Chat 1)",
      trackerValue = 15
    },
    {
      id = "s7538",
      highlights = {
        { coords = { 2136, 5088, 0 }, kind = "tile" }
      },
      text = "Climb-down the wooden stair to the south-west.",
      trackerValue = 16
    },
    {
      id = "s7539",
      highlights = {
        { id = 25365, coords = { 2119, 5096, 0 }, kind = "npc", name = "50% Luke" },
        { coords = { 2119, 5099, 0 }, kind = "tile" }
      },
      text = "Head north past 50% Luke and open the gate.",
      trackerValue = 17
    },
    {
      id = "s7540",
      highlights = {
        { coords = { 2124, 5149, 0 }, kind = "tile" },
        { coords = { 2124, 5148, 0 }, kind = "tile" },
        { coords = { 2125, 5148, 0 }, kind = "tile" },
        { coords = { 2126, 5148, 0 }, kind = "tile" },
        { coords = { 2126, 5149, 0 }, kind = "tile" },
        { coords = { 2125, 5149, 0 }, kind = "tile" }
      },
      text = "Head north across the two bridges towards the volcano until you reach the entrance to a resource dungeon (Mysterious entrance).",
      trackerValue = 18
    },
    {
      id = "s25299",
      highlights = {
        { coords = { 2124, 5149, 0 }, kind = "tile" },
        { coords = { 2124, 5148, 0 }, kind = "tile" },
        { coords = { 2125, 5148, 0 }, kind = "tile" },
        { coords = { 2126, 5148, 0 }, kind = "tile" },
        { coords = { 2126, 5149, 0 }, kind = "tile" },
        { coords = { 2125, 5149, 0 }, kind = "tile" }
      },
      text = "Equip your diving apparatus and fishbowl helmet and enter the mysterious entrance.",
      trackerValue = 19
    },
    {
      id = "s7541",
      highlights = {
        { coords = { 1042, 5046, 0 }, kind = "tile" },
        { coords = { 1058, 5038, 0 }, kind = "tile" },
        { coords = { 1076, 5043, 0 }, kind = "tile" },
        { coords = { 1052, 5008, 0 }, kind = "tile" }
      },
      info = { "(Optional) Kill a crab in order to complete the hard Daemonheim achievement Alcrabholic." },
      text = "Go down all three paths and investigate the worker's bodies to discover their names.",
      trackerValue = 20
    },
    {
      id = "s7542",
      dialog = { "Talk about A Clockwork Syringe.", "I found the three missing brewers...", "Yes, I'm ready." },
      highlights = {
        { id = 25338, coords = { 2143, 5109, 1 }, kind = "npc", name = "Captain Braindeath" }
      },
      text = "Tell Captain Braindeath the news, take the oath and receive the Twiblick night special. (Chat 1-1-1)",
      trackerValue = 21
    },
    {
      id = "s7543",
      dialog = { "Mos Le'Harmless.", "A Long Drop." },
      highlights = {
        { coords = { 3668, 2995, 0 }, kind = "tile" }
      },
      text = "Teleport back to Mos Le'Harmless with the teleport scroll (Chat 2) and head back to the basement in Joe's pub (Pub / Bar). (Chat 1)",
      trackerValue = 22
    },
    {
      id = "s7544",
      highlights = {
        { id = 25303, coords = { 3666, 9394, 0 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill Teach to receive the unlocked Twiblick night special.",
      trackerValue = 23
    },
    {
      id = "s7545",
      dialog = { "Yes.", "Yes!", "Just open it already!" },
      text = "Open the box. (Chat 1-1-1)",
      trackerValue = 24
    },
    {
      id = "s25300",
      dialog = { "How are we going to use this to get information?", "Any option", "Any option", "Any option", "Any option" },
      highlights = {
        { id = 25303, coords = { 3666, 9394, 0 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill Teach again. (Chat 2-~-~-~-~)",
      trackerValue = 25
    },
    {
      id = "s7546",
      dialog = { "A Long Drop." },
      highlights = {
        { id = 25303, coords = { 3666, 9394, 0 }, kind = "npc", name = "Bill Teach" },
        { coords = { 3668, 9396, 0 }, kind = "tile" }
      },
      text = "Speak to Bill Teach again, then climb-up the ladder.",
      trackerValue = 26
    },
    {
      id = "s7547",
      highlights = {
        { id = 25303, coords = { 3683, 2949, 1 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill Teach on his ship to begin your travel. (Chat 2-1)",
      trackerValue = 27
    },
    {
      id = "s7548",
      dialog = { "Awesome! I'll get right on it!" },
      highlights = {
        { id = 25303, coords = { 3038, 5787, 2 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Speak to Bill. (Chat 3)",
      trackerValue = 28
    },
    {
      id = "s7549",
      highlights = {
        { coords = { 3040, 5789, 1 }, kind = "tile" },
        { coords = { 3038, 5797, 1 }, kind = "tile" }
      },
      text = "Climb-down two ladders to the hold of the ship (lowest level).",
      trackerValue = 29
    },
    {
      id = "s25301",
      highlights = {
        { coords = { 3039, 5794, 0 }, kind = "tile" }
      },
      text = "Open and search the gun locker.",
      trackerValue = 30
    },
    {
      id = "s25302",
      highlights = {
        { coords = { 3037, 5793, 0 }, kind = "tile" }
      },
      text = "Open and search the repair locker.",
      trackerValue = 31
    },
    {
      id = "s25303",
      highlights = {
        { coords = { 3037, 5789, 0 }, kind = "tile" },
        { coords = { 3037, 5787, 0 }, kind = "tile" }
      },
      text = "Take 3 gunpowder from the powder barrel.",
      trackerValue = 32
    },
    {
      id = "s25304",
      highlights = {
        { coords = { 3039, 5788, 0 }, kind = "tile" },
        { coords = { 3039, 5787, 0 }, kind = "tile" },
        { coords = { 3037, 5788, 0 }, kind = "tile" }
      },
      text = "Take a barrel from the Barrel stack.",
      trackerValue = 33
    },
    { id = "s25305", text = "Use the gunpowder on the chain.", trackerValue = 34 },
    {
      id = "s25306",
      highlights = {
        { coords = { 3038, 5785, 0 }, kind = "tile" }
      },
      text = "Use the anvil to smith the heated chain and cannonball together.",
      trackerValue = 35
    },
    {
      id = "s25307",
      text = "Use your cannonball and chain on the barrel to receive a cannonball barrel-boat.",
      trackerValue = 36
    },
    {
      id = "s7550",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3040, 5794, 1 }, kind = "tile" },
        { coords = { 3038, 5797, 0 }, kind = "tile" }
      },
      text = "Go back up the ladder to the main deck. *Left-click* the eastern cannon to 'take-the-ride' and go to Bloodsplatter Isle. (Chat 1)",
      trackerValue = 37
    },
    {
      id = "s7551",
      dialog = { "Any option", "I'm ready to begin." },
      highlights = {
        { coords = { 3031, 5831, 0 }, kind = "tile" }
      },
      text = "Investigate the perch rock. (Chat ~-2)",
      trackerValue = 38
    },
    {
      id = "s25308",
      text = "Steer the seagull around while dropping cannonballs on the barrelchests.",
      trackerValue = 39
    },
    {
      id = "s7552",
      dialog = { "Swim." },
      highlights = {
        { coords = { 3023, 5832, 0 }, kind = "tile" }
      },
      text = "Leave the isle by diving at the pier and swim. (Chat 1)",
      trackerValue = 40
    },
    {
      id = "s7553",
      dialog = { "Can you take me to Bloodsplatter Isle?" },
      highlights = {
        { id = 25303, coords = { 3038, 5787, 2 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill Teach on his ship, request to go to Bloodsplatter Isle (Chat 2).",
      trackerValue = 41
    },
    {
      id = "s7554",
      highlights = {
        { coords = { 3042, 5857, 0 }, kind = "tile" }
      },
      text = "Walk in to the middle of the factory building in order to get caught.",
      trackerValue = 42
    },
    {
      id = "s7555",
      highlights = {
        { coords = { 3045, 5837, 0 }, kind = "tile" },
        { coords = { 3047, 5840, 0 }, kind = "tile" },
        { coords = { 3048, 5840, 0 }, kind = "tile" },
        { coords = { 3049, 5841, 0 }, kind = "tile" },
        { coords = { 3047, 5843, 0 }, kind = "tile" },
        { coords = { 3049, 5843, 0 }, kind = "tile" }
      },
      text = "Leave your cell and collect the items in *Items Required* from directly north of your cell.",
      trackerValue = 43
    },
    {
      id = "s7556",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3013, 5836, 0 }, kind = "tile" },
        { coords = { 3013, 5835, 0 }, kind = "tile" }
      },
      text = "Signal the Adventurous by using the signalling point at the end of the dock where you arrived (Chat 1).",
      trackerValue = 44
    },
    {
      id = "s7557",
      dialog = { "Cap'n...I've a problem.", "I've gathered the things you asked for." },
      highlights = {
        { id = 25303, coords = { 3038, 5787, 2 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Get a barrelchest disguise from Bill. (Chat 1-1)",
      trackerValue = 45
    },
    {
      id = "s7558",
      dialog = { "Can you take me to Bloodsplatter Isle?" },
      highlights = {
        { id = 25303, coords = { 3038, 5787, 2 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill again and have him send you back to the island (Chat 2).",
      trackerValue = 46
    },
    {
      id = "s7559",
      highlights = {
        { coords = { 3049, 5842, 0 }, kind = "tile" },
        { coords = { 3049, 5843, 0 }, kind = "tile" }
      },
      info = { "Same place where you picked up the supplies for the disguise" },
      text = "Enter the compound and take 3 barrels from the stack and 3 gunpowder from the powder barrel.",
      trackerValue = 47
    },
    {
      id = "s7560",
      info = { "A 3x3 area must be clear around your character." },
      text = "Change into the barrelchest disguise.",
      trackerValue = 48
    },
    {
      id = "s7561",
      highlights = {
        { coords = { 3035, 5846, 0 }, kind = "tile" }
      },
      text = "Letter One: Go to the south-west room and sabotage the southern gas canister.",
      trackerValue = 49
    },
    {
      id = "s25309",
      highlights = {
        { coords = { 3037, 5851, 0 }, kind = "tile" },
        { coords = { 3036, 5849, 0 }, kind = "tile" },
        { coords = { 3037, 5848, 0 }, kind = "tile" }
      },
      text = "Tell-joke to each of the Dis-orderly and then brutalise each of them.",
      trackerValue = 50
    },
    {
      id = "s25310",
      highlights = {
        { coords = { 3039, 5853, 0 }, kind = "tile" }
      },
      text = "Investigate the noticeboard.",
      trackerValue = 51
    },
    {
      id = "s7562",
      highlights = {
        { id = 13591, coords = { 3027, 5854, 0 }, kind = "npc", name = "Grimtern" },
        { id = 13591, coords = { 3025, 5858, 0 }, kind = "npc", name = "Grimtern" },
        { id = 13591, coords = { 3028, 5861, 0 }, kind = "npc", name = "Grimtern" }
      },
      text = "Letter Two: Kill each of Grimterns in the western-most room.",
      trackerValue = 52
    },
    {
      id = "s25311",
      highlights = {
        { coords = { 3029, 5854, 0 }, kind = "tile" }
      },
      text = "Investigate the noticeboard after killing them.",
      trackerValue = 53
    },
    {
      id = "s7563",
      highlights = {
        { coords = { 3033, 5864, 0 }, kind = "tile" },
        { coords = { 3033, 5865, 0 }, kind = "tile" },
        { coords = { 3032, 5864, 0 }, kind = "tile" },
        { coords = { 3032, 5865, 0 }, kind = "tile" },
        { coords = { 3039, 5867, 0 }, kind = "tile" },
        { coords = { 3039, 5866, 0 }, kind = "tile" },
        { coords = { 3040, 5866, 0 }, kind = "tile" },
        { coords = { 3040, 5867, 0 }, kind = "tile" }
      },
      text = "Letter Three: Talk to one of the occupied surgery beds in the north-west room.",
      trackerValue = 54
    },
    {
      id = "s25312",
      highlights = {
        { coords = { 3031, 5861, 0 }, kind = "tile" }
      },
      text = "Investigate the noticeboard.",
      trackerValue = 55
    },
    {
      id = "s7564",
      highlights = {
        { coords = { 3046, 5864, 0 }, kind = "tile" },
        { coords = { 3045, 5864, 0 }, kind = "tile" },
        { coords = { 3051, 5866, 0 }, kind = "tile" },
        { coords = { 3051, 5867, 0 }, kind = "tile" },
        { coords = { 3051, 5864, 0 }, kind = "tile" },
        { coords = { 3051, 5863, 0 }, kind = "tile" }
      },
      text = "Letter Four: Loosen-straps on each of the three undead arms in the north-east room.",
      trackerValue = 56
    },
    {
      id = "s25313",
      highlights = {
        { coords = { 3046, 5864, 0 }, kind = "tile" },
        { coords = { 3045, 5864, 0 }, kind = "tile" },
        { coords = { 3051, 5866, 0 }, kind = "tile" },
        { coords = { 3051, 5867, 0 }, kind = "tile" },
        { coords = { 3051, 5864, 0 }, kind = "tile" },
        { coords = { 3051, 5863, 0 }, kind = "tile" }
      },
      text = "Inspect one of the arms.",
      trackerValue = 57
    },
    {
      id = "s25314",
      highlights = {
        { coords = { 3046, 5861, 0 }, kind = "tile" }
      },
      text = "Investigate the noticeboard.",
      trackerValue = 58
    },
    {
      id = "s7565",
      info = { "Do not try this unless you have 300+ life points." },
      text = "Letter Five: Use the three gunpowder on each of your three barrels.",
      trackerValue = 59
    },
    {
      id = "s25315",
      highlights = {
        { coords = { 3053, 5847, 0 }, kind = "tile" },
        { coords = { 3050, 5847, 0 }, kind = "tile" },
        { coords = { 3047, 5847, 0 }, kind = "tile" }
      },
      text = "Finish the three barrelchests in the south-eastern room.",
      trackerValue = 60
    },
    {
      id = "s25316",
      highlights = {
        { coords = { 3053, 5847, 0 }, kind = "tile" },
        { coords = { 3050, 5847, 0 }, kind = "tile" },
        { coords = { 3047, 5847, 0 }, kind = "tile" },
        { coords = { 3054, 5852, 0 }, kind = "tile" }
      },
      text = "Detonate any of them and investigate the noticeboard.",
      trackerValue = 61
    },
    { id = "s7566", text = "Change out of the barrelchest disguise.", trackerValue = 62 },
    {
      id = "s7567",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3013, 5836, 0 }, kind = "tile" },
        { coords = { 3013, 5835, 0 }, kind = "tile" }
      },
      text = "Return back to Bill by signalling him from the dock (Chat 1).",
      trackerValue = 63
    },
    {
      id = "s7568",
      dialog = { "Can you take me to Bloodsplatter Isle?" },
      highlights = {
        { id = 25303, coords = { 3038, 5787, 2 }, kind = "npc", name = "Bill Teach" }
      },
      text = "Talk to Bill Teach onboard his ship. (Chat 2)",
      trackerValue = 64
    },
    {
      id = "s7571",
      dialog = { "Yes" },
      highlights = {
        { coords = { 3060, 5851, 0 }, kind = "tile" }
      },
      info = { "You won't get caught anymore.", "Maximize your screen." },
      text = "Head to the eastern-most room and Pull the lever. (Chat 1)",
      trackerValue = 65
    },
    {
      id = "s7572",
      highlights = {
        { coords = { 3057, 5854, 0 }, kind = "tile" },
        { coords = { 3059, 5855, 0 }, kind = "tile" },
        { coords = { 3061, 5856, 0 }, kind = "tile" }
      },
      info = { "Continue loading the conveyer belts until each of the conveyor belts explode.", "Each conveyor takes 3 explosions to stop.", "You can safely ignore the zombies that make it to you; killing them does nothing and they automatically die when all three belts explode." },
      text = "*Left-click* the conveyer belts to load Bundle o' kegs onto them.",
      trackerValue = 66
    },
    {
      id = "s7573",
      highlights = {
        { coords = { 3058, 5859, 0 }, kind = "tile" }
      },
      text = "Jump over the destroyed wall between the conveyor lines, and head east through the door opening to the docks.",
      trackerValue = 67
    },
    {
      id = "s25317",
      highlights = {
        { coords = { 3089, 5860, 0 }, kind = "tile" }
      },
      text = "Climb-down the ladder at the end of the dock.",
      trackerValue = 68
    },
    {
      id = "s7574",
      highlights = {
        { coords = { 3084, 5864, 0 }, kind = "tile" }
      },
      text = "Board the unoccupied zomboat and sink all the boats.",
      trackerValue = 69
    },
    {
      id = "s7575",
      info = { "Don't forget to repair your boat when it gets to about 25% health - it is not instant." },
      text = "Fire cannonballs at the boats either by left-clicking on them, or using the minigame menu.",
      trackerValue = 70
    },
    {
      id = "s7576",
      highlights = {
        { id = 25303, coords = { 3038, 5787, 2 }, kind = "npc", name = "Bill Teach" }
      },
      text = "After you sink all of the other boats, talk to Bill Teach on his ship.",
      trackerValue = 71
    },
    {
      id = "s7577",
      highlights = {
        { id = 25303, coords = { 3666, 9394, 0 }, kind = "npc", name = "Bill Teach" },
        { coords = { 3668, 2995, 0 }, kind = "tile" }
      },
      text = "Go back to Joe's Pub basement and talk to Bill Teach.",
      trackerValue = 72
    },
    { id = "s7578", text = "Quest complete!", trackerValue = 73 }
  },
  spec = "1.0"
}
