return {
  id = "donoevil",
  title = "Do No Evil",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 64, text = "64 Construction" },
      { skill = "Crafting", level = 68, text = "68 Crafting" },
      { skill = "Magic", level = 70, text = "70 Magic" },
      { skill = "Thieving", level = 70, text = "70 Thieving" }
    },
    quests = {
      { title = "Animal Magnetism" },
      { title = "Shadow of the Storm" },
      { title = "Desert Treasure" },
      { title = "Smoking Kills" },
      { title = "Missing My Mummy" },
      { title = "Recipe for Disaster: Freeing King Awowogei" },
      { title = "Recipe for Disaster: Another Cook's Quest" },
      { title = "Dealing with Scabaras" }
    },
    other = {
      { text = "50 Range" },
      { text = "Fully restore Senliten from the 'Missing My Mummy' Quest (100%)" },
      { text = "Bring Leela to Senlitens Tomb" }
    }
  },
  itemsRequired = {
    { id = 5408, name = "10 bananas" },
    { id = 8780, name = "6 teak planks" },
    { id = 8790, name = "10 bolts of cloth" },
    { id = 952, name = "A spade" },
    { id = 954, name = "3 ropes" },
    { name = "3 knives" },
    { id = 1623, name = "Uncut sapphire" },
    { id = 1621, name = "Uncut emerald" },
    { id = 1619, name = "Uncut ruby" },
    { id = 1617, name = "Uncut diamond" },
    { id = 1831, name = "3 Waterskin (4)" },
    { id = 7582, name = "Any type of cat, kitten, or hellcat" },
    { name = "Desert attire (shirt, robe, boots)" },
    { id = 10499, name = "Ava's accumulator" },
    { name = "Greegree" },
    { id = 13277, name = "Masked earmuffs" },
    { id = 4021, name = "Monkeyspeak amulet" },
    { id = 552, name = "Ghostspeak amulet" },
    { id = 6465, name = "Ring of Charos (a)" },
    { id = 4020, name = "Monkeyspeak amulet mould" },
    { name = "Enough runes for 20+ casts of ice spells" },
    { id = 995, name = "At least 1,000 coins (11,000+ recommended)" }
  },
  recommended = {
    items = {
      { name = "100 Combat Level" },
      { id = 11969, name = "Waterskins or an enchanted water tiara" },
      { name = "TokKul-Zo and a ninja monkey greegree (small)" },
      { id = 18811, name = "Pollnivneach tablet" },
      { id = 27094, name = "Desert amulet 2" },
      { name = "Armour and food" },
      { id = 179, name = "Antipoisons" },
      { id = 41076, name = "Portable fairy ring" },
      { name = "Ape Atoll Teleport (64 Magic)" }
    }
  },
  enemies = {
    { name = "1-3 small scarabs (level 50)" },
    { name = "10 lesser demons (level 70)" },
    { name = "Leeuni (level 98)" },
    { name = "Ayuni (level 98)" },
    { name = "Eruni (level 90)" }
  },
  rewards = {
    other = { "50,000 Magic XP", "50,000 Thieving XP", "40,000 Crafting XP", "30,000 Construction XP", "New magic carpet station at the monkey colony." }
  },
  steps = {
    {
      id = "s2337",
      highlights = {
        { id = 31712, coords = { 3116, 3259, 0 }, kind = "npc", name = "Leela" }
      },
      info = { "She will teleport the player to Senliten.", "Leela can only be found there afterwards.", "If you need to return later, you can pick the option to return to the Pharaoh Queen directly (without having to go through the pyramid)." },
      text = "If you did not bring Leela to Senliten's tomb, speak to Leela in Draynor Village (lodestone: Draynor);",
      trackerValue = 0
    },
    {
      id = "s2338",
      dialog = { "Talk about Do No Evil.", "Where are you going with this?", "Accept Quest" },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" }
      },
      info = { "Inside the pyramid east of fairy ring code DLQ", "North-east of Nardah which is easily reached by using Desert amulet 2 or above." },
      text = "Talk to Senliten in Uzer Mastaba. (Chat 2-3-OK)",
      trackerValue = 1
    },
    {
      id = "s2339",
      dialog = { "Could you tell me more about the minor gods?", "Could you tell me more about Apmeken?", "Could you tell me more about Apmeken's connection with monkeys?", "Could you tell me more about Apmeken's followers?", "Could you tell me more about Apmeken's influence over the desert?" },
      highlights = {
        { id = 32099, coords = { 3301, 2801, 0 }, kind = "npc", name = "Jex" }
      },
      info = { "After Contact!, you can *right-click* on Coenus by the Menaphos (lodestone: Menaphos) bridge to pass through to Sophanem.", "To quickly enter the magic carpet network, use a charged amulet of glory and teleport to Al Kharid (lodestone: Al Kharid), or use a Desert amulet 2 to teleport to Nardah." },
      text = "Head to Sophanem and talk to Jex north of the Sphinx. (Chat 2-4-1-2-3)",
      trackerValue = 2
    },
    {
      id = "s2340",
      dialog = { "Can you tell me about the gods of the Menaphites?", "Tell me about the minor gods.", "Tell me about Apmeken." },
      highlights = {
        { id = 32096, coords = { 3298, 2787, 0 }, kind = "npc", name = "Sphinx" }
      },
      text = "Drop your cat and talk to the Sphinx (Chat 2-3-4)",
      trackerValue = 3
    },
    {
      id = "s2341",
      dialog = { "Talk about Do No Evil." },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" }
      },
      info = { "DLQ" },
      text = "Go back and talk to Senliten. (Chat 2)",
      trackerValue = 4
    },
    {
      id = "s2342",
      dialog = { "I'm trying to take some of our kind back to the desert.", "Admit to being a human." },
      highlights = {
        { id = 32150, coords = { 2787, 2795, 1 }, kind = "npc", name = "Kikazaru" },
        { id = 32147, coords = { 2786, 2795, 1 }, kind = "npc", name = "Mizaru" },
        { id = 32153, coords = { 2788, 2795, 1 }, kind = "npc", name = "Iwazaru" }
      },
      info = { "CLR if you've done Fairy Tale part III" },
      text = "Head to Ape Atoll and equip the monkey greegree and monkeyspeak amulet, then speak to three wise monkeys in the Temple of Marimbo (north-easternmost temple). (Chat 1-1)",
      trackerValue = 5
    },
    {
      id = "s2343",
      highlights = {
        { coords = { 2792, 2791, 0 }, kind = "tile" },
        { coords = { 2791, 2785, 0 }, kind = "tile" },
        { coords = { 2805, 2793, 0 }, kind = "tile" },
        { coords = { 2797, 2783, 0 }, kind = "tile" },
        { coords = { 2801, 2783, 0 }, kind = "tile" },
        { coords = { 2803, 2784, 0 }, kind = "tile" },
        { coords = { 2803, 2787, 0 }, kind = "tile" },
        { coords = { 2801, 2790, 0 }, kind = "tile" },
        { coords = { 2801, 2793, 0 }, kind = "tile" },
        { coords = { 2805, 2795, 0 }, kind = "tile" },
        { coords = { 2792, 2788, 0 }, kind = "tile" },
        { coords = { 2793, 2782, 0 }, kind = "tile" }
      },
      info = { "Fill your entire backpack with Green bananas by using take banana from the pile of bananas crate to the east", "Lay a trail to lure the guard to the crate", "You can place bananas every few squares to ensure the guard does not give up.", "*Key-binding the Green banana will make this step easier.*", "You will have to go counter-clockwise around the building due to the large gorilla posted on the north side.", "If you're having trouble, read the full wiki guide for advice on luring the guard efficiently." },
      text = "Lure the Monkey Guard to the pile of bananas",
      trackerValue = 6
    },
    {
      id = "s2344",
      highlights = {
        { id = 32150, coords = { 2787, 2795, 1 }, kind = "npc", name = "Kikazaru" },
        { id = 32147, coords = { 2786, 2795, 1 }, kind = "npc", name = "Mizaru" },
        { id = 32153, coords = { 2788, 2795, 1 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Return to the three wise monkeys and talk to them.",
      trackerValue = 7
    },
    {
      id = "s2345",
      highlights = {
        { id = 32150, coords = { 2787, 2795, 1 }, kind = "npc", name = "Kikazaru" },
        { id = 32147, coords = { 2786, 2795, 1 }, kind = "npc", name = "Mizaru" },
        { id = 32153, coords = { 2788, 2795, 1 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Unequip your greegree and speak to them in human form.",
      trackerValue = 8
    },
    {
      id = "s2346",
      dialog = { "The baboon head.", "On the monkey's shoulder." },
      highlights = {
        { id = 32150, coords = { 2787, 2795, 1 }, kind = "npc", name = "Kikazaru" },
        { id = 32147, coords = { 2786, 2795, 1 }, kind = "npc", name = "Mizaru" },
        { id = 32153, coords = { 2788, 2795, 1 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Equip your greegree and speak to them again. (Chat 2-4)",
      trackerValue = 9
    },
    {
      id = "s2347",
      dialog = { "To build the greatest monkey colony ever!", "Next.", "Choc ices from Nardah." },
      highlights = {
        { id = 3397, coords = { 2802, 2765, 1 }, kind = "npc", name = "Awowogei" }
      },
      info = { "If you dont already have a mould Hamab's crafting stall sells a Monkeyspeak amulet mould which is needed later in the quest." },
      text = "Talk to Awowogei, who is in the building south of the temple. (Chat 1-5-3)",
      trackerValue = 10
    },
    {
      id = "s2348",
      dialog = { "Commission Awowogei's choc ice.", "Deal!", "So, if I don't teleport it won't melt?" },
      highlights = {
        { id = 13180, coords = { 3429, 2914, 0 }, kind = "npc", name = "Rokuh" }
      },
      info = { "You should receive one chimp ice.", "If not or it melts, right click on Rokuh to buy another.", "Click and choose spell your using to freeze it temporarily again.", "Unlike standard ancient spell casting, you do not need a staff for this. Only the runes are enough." },
      text = "Talk to Rokuh in Nardah next to the fountain. (Chat 1-1-2)",
      trackerValue = 11
    },
    {
      id = "s2349",
      info = { "Looking at the world map prevents the chimp ice from melting.", "If you are out of run energy, rest and pull up the world map.", "Talking to NPCs prevents the chimp ice from melting.", "Using transportation such as magic carpets and eagles prevents the chimp ice from melting." },
      text = "Take the chimp ice to King Awowogei without teleporting:",
      trackerValue = 12
    },
    {
      id = "s2350",
      highlights = {
        { id = 13238, coords = { 3400, 2918, 0 }, kind = "npc", name = "Rug merchant" }
      },
      info = { "If your chimp ice melts, go back to step(12){Step 12} and try again" },
      text = "From Nardah, use the magic carpet to Uzer.",
      trackerValue = 13
    },
    {
      id = "s2351",
      highlights = {
        { coords = { 3422, 3142, 0 }, kind = "tile" },
        { coords = { 3423, 3142, 0 }, kind = "tile" },
        { coords = { 3424, 3142, 0 }, kind = "tile" }
      },
      info = { "If your chimp ice melts, go back to step(12){Step 12} and try again" },
      text = "Run north-west to the desert eagle lair located north of the Uzer Hunter area and north-east of the Dominion Tower.",
      trackerValue = 14
    },
    {
      id = "s2352",
      highlights = {
        { id = 5130, coords = { 3422, 9568, 0 }, kind = "npc", name = "Desert eagle" },
        { coords = { 3422, 3142, 0 }, kind = "tile" },
        { coords = { 3423, 3142, 0 }, kind = "tile" },
        { coords = { 3424, 3142, 0 }, kind = "tile" }
      },
      info = { "If your chimp ice melts, go back to step(12){Step 12} and try again" },
      text = "Enter the lair, push the boulder and use the rope on an eagle to be transported.",
      trackerValue = 15
    },
    {
      id = "s2353",
      highlights = {
        { coords = { 1992, 4984, 0 }, kind = "tile" },
        { coords = { 1992, 4983, 0 }, kind = "tile" },
        { coords = { 1992, 4982, 0 }, kind = "tile" }
      },
      info = { "If your chimp ice melts, go back to step(12){Step 12} and try again" },
      text = "Exit the cave via the north-west entrance and climb down the mountain.",
      trackerValue = 16
    },
    {
      id = "s2354",
      highlights = {
        { coords = { 2464, 3492, 0 }, kind = "tile" },
        { coords = { 2465, 3492, 0 }, kind = "tile" }
      },
      info = { "If your chimp ice melts, go back to step(12){Step 12} and try again" },
      text = "Run east into Tree Gnome Stronghold, up 2nd floor^([US]) of the Grand Tree.",
      trackerValue = 17
    },
    {
      id = "s2355",
      highlights = {
        { id = 1996, coords = { 2482, 3487, 1 }, kind = "npc", name = "Daero" },
        { id = 2176, coords = { 2647, 4513, 0 }, kind = "npc", name = "Waydar" },
        { id = 2212, coords = { 2892, 2725, 0 }, kind = "npc", name = "Lumdo" }
      },
      info = { "You get a checkpoint here where you can restart if the chimp ice melts.", "If your chimp ice melts before the checkpoint, go back to step(12){Step 12} and try again" },
      text = "*Right-click* travel Daero, then Waydar and finally Lumdo to travel to Ape Atoll.",
      trackerValue = 18
    },
    {
      id = "s2356",
      highlights = {
        { coords = { 2727, 2736, 0 }, kind = "tile" }
      },
      info = { "The chimp ice can't be frozen while transformed as a monkey, so choose your moments carefully", "If your chimp ice melts, go back to step(19){Step 19} and try again" },
      text = "Run mahogany tree before the main gate, freeze the chimp ice, turn into a monkey and enter the gate.",
      trackerValue = 19
    },
    {
      id = "s2357",
      highlights = {
        { coords = { 2777, 2765, 1 }, kind = "tile" }
      },
      info = { "If your chimp ice melts, go back to step(19){Step 19} and try again" },
      text = "Run east to the small obelisk (Small obelisk) across from the agility course and hide in the grass to freeze it again.",
      trackerValue = 20
    },
    {
      id = "s2358",
      highlights = {
        { id = 3397, coords = { 2802, 2765, 1 }, kind = "npc", name = "Awowogei" }
      },
      info = { "If your chimp ice melts, go back to step(19){Step 19} and try again" },
      text = "Then turn back into a monkey, and run to King Awowogei.",
      trackerValue = 21
    },
    {
      id = "s2359",
      highlights = {
        { id = 32150, coords = { 2787, 2795, 1 }, kind = "npc", name = "Kikazaru" },
        { id = 32147, coords = { 2786, 2795, 1 }, kind = "npc", name = "Mizaru" },
        { id = 32153, coords = { 2788, 2795, 1 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Talk to the wise monkeys and add them to the barrel.",
      trackerValue = 22
    },
    {
      id = "s2360",
      highlights = {
        { coords = { 3223, 2986, 0 }, kind = "tile" },
        { coords = { 3222, 2986, 0 }, kind = "tile" },
        { coords = { 3221, 2986, 0 }, kind = "tile" },
        { coords = { 3221, 2985, 0 }, kind = "tile" },
        { coords = { 3221, 2984, 0 }, kind = "tile" },
        { coords = { 3221, 2983, 0 }, kind = "tile" },
        { coords = { 3222, 2983, 0 }, kind = "tile" },
        { coords = { 3223, 2983, 0 }, kind = "tile" },
        { coords = { 3224, 2983, 0 }, kind = "tile" },
        { coords = { 3225, 2983, 0 }, kind = "tile" },
        { coords = { 3227, 2983, 0 }, kind = "tile" },
        { coords = { 3226, 2983, 0 }, kind = "tile" },
        { coords = { 3227, 2984, 0 }, kind = "tile" },
        { coords = { 3226, 2984, 0 }, kind = "tile" },
        { coords = { 3225, 2984, 0 }, kind = "tile" },
        { coords = { 3224, 2984, 0 }, kind = "tile" },
        { coords = { 3223, 2984, 0 }, kind = "tile" },
        { coords = { 3222, 2984, 0 }, kind = "tile" },
        { coords = { 3222, 2985, 0 }, kind = "tile" },
        { coords = { 3223, 2985, 0 }, kind = "tile" },
        { coords = { 3224, 2985, 0 }, kind = "tile" },
        { coords = { 3225, 2985, 0 }, kind = "tile" },
        { coords = { 3226, 2985, 0 }, kind = "tile" },
        { coords = { 3227, 2985, 0 }, kind = "tile" },
        { coords = { 3227, 2986, 0 }, kind = "tile" },
        { coords = { 3226, 2986, 0 }, kind = "tile" },
        { coords = { 3225, 2986, 0 }, kind = "tile" },
        { coords = { 3224, 2986, 0 }, kind = "tile" },
        { coords = { 3220, 2986, 0 }, kind = "tile" },
        { coords = { 3219, 2986, 0 }, kind = "tile" },
        { coords = { 3219, 2987, 0 }, kind = "tile" },
        { coords = { 3219, 2988, 0 }, kind = "tile" },
        { coords = { 3219, 2989, 0 }, kind = "tile" },
        { coords = { 3219, 2990, 0 }, kind = "tile" },
        { coords = { 3219, 2991, 0 }, kind = "tile" },
        { coords = { 3220, 2991, 0 }, kind = "tile" },
        { coords = { 3222, 2991, 0 }, kind = "tile" },
        { coords = { 3221, 2991, 0 }, kind = "tile" },
        { coords = { 3223, 2991, 0 }, kind = "tile" },
        { coords = { 3224, 2991, 0 }, kind = "tile" },
        { coords = { 3225, 2991, 0 }, kind = "tile" },
        { coords = { 3226, 2991, 0 }, kind = "tile" },
        { coords = { 3227, 2991, 0 }, kind = "tile" },
        { coords = { 3228, 2991, 0 }, kind = "tile" },
        { coords = { 3228, 2990, 0 }, kind = "tile" },
        { coords = { 3228, 2989, 0 }, kind = "tile" },
        { coords = { 3228, 2988, 0 }, kind = "tile" },
        { coords = { 3228, 2987, 0 }, kind = "tile" },
        { coords = { 3228, 2986, 0 }, kind = "tile" },
        { coords = { 3228, 2985, 0 }, kind = "tile" },
        { coords = { 3228, 2984, 0 }, kind = "tile" },
        { coords = { 3228, 2983, 0 }, kind = "tile" },
        { coords = { 3220, 2983, 0 }, kind = "tile" },
        { coords = { 3220, 2984, 0 }, kind = "tile" },
        { coords = { 3220, 2985, 0 }, kind = "tile" },
        { coords = { 3219, 2985, 0 }, kind = "tile" },
        { coords = { 3219, 2984, 0 }, kind = "tile" },
        { coords = { 3219, 2983, 0 }, kind = "tile" },
        { coords = { 3220, 2987, 0 }, kind = "tile" },
        { coords = { 3220, 2988, 0 }, kind = "tile" },
        { coords = { 3220, 2989, 0 }, kind = "tile" },
        { coords = { 3220, 2990, 0 }, kind = "tile" },
        { coords = { 3221, 2990, 0 }, kind = "tile" },
        { coords = { 3221, 2989, 0 }, kind = "tile" },
        { coords = { 3221, 2988, 0 }, kind = "tile" },
        { coords = { 3221, 2987, 0 }, kind = "tile" },
        { coords = { 3222, 2987, 0 }, kind = "tile" },
        { coords = { 3222, 2988, 0 }, kind = "tile" },
        { coords = { 3222, 2989, 0 }, kind = "tile" },
        { coords = { 3222, 2990, 0 }, kind = "tile" },
        { coords = { 3223, 2990, 0 }, kind = "tile" },
        { coords = { 3223, 2989, 0 }, kind = "tile" },
        { coords = { 3223, 2988, 0 }, kind = "tile" },
        { coords = { 3223, 2987, 0 }, kind = "tile" },
        { coords = { 3224, 2988, 0 }, kind = "tile" },
        { coords = { 3224, 2989, 0 }, kind = "tile" },
        { coords = { 3224, 2990, 0 }, kind = "tile" },
        { coords = { 3225, 2990, 0 }, kind = "tile" },
        { coords = { 3225, 2989, 0 }, kind = "tile" },
        { coords = { 3225, 2988, 0 }, kind = "tile" },
        { coords = { 3225, 2987, 0 }, kind = "tile" },
        { coords = { 3224, 2987, 0 }, kind = "tile" },
        { coords = { 3226, 2987, 0 }, kind = "tile" },
        { coords = { 3226, 2988, 0 }, kind = "tile" },
        { coords = { 3227, 2987, 0 }, kind = "tile" },
        { coords = { 3227, 2988, 0 }, kind = "tile" },
        { coords = { 3227, 2989, 0 }, kind = "tile" },
        { coords = { 3227, 2990, 0 }, kind = "tile" },
        { coords = { 3226, 2990, 0 }, kind = "tile" },
        { coords = { 3226, 2989, 0 }, kind = "tile" }
      },
      info = { "you need to be below the cliff" },
      text = "Teleport to the Bandit Camp (lodestone: Bandit Camp) and head north-east around the cliff to the area shown in attached image and open the barrel of monkeys.",
      trackerValue = 23
    },
    {
      id = "s2361",
      highlights = {
        { id = 32147, coords = { 3222, 2983, 0 }, kind = "npc", name = "Mizaru" },
        { id = 32150, coords = { 3223, 2983, 0 }, kind = "npc", name = "Kikazaru" },
        { id = 32153, coords = { 3224, 2983, 0 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Equip the monkeyspeak amulet and talk to one of the wise monkeys.",
      trackerValue = 24
    },
    {
      id = "s2362",
      dialog = { "Talk about Do No Evil." },
      highlights = {
        { id = 31205, coords = { 3302, 3211, 0 }, kind = "npc", name = "Ali Morrisane" }
      },
      info = { "North of the Al Kharid lodestone (lodestone: Al Kharid)", "There is currently an issue where this option might only show up after completing The Feud, despite this quest not being listed as a requirement any more." },
      text = "With your ring of charos (a) equipped, speak to Ali Morrisane. (Chat 2)",
      trackerValue = 25
    },
    {
      id = "s2363",
      dialog = { "Talk about making a metal detector." },
      highlights = {
        { id = 27776, coords = { 3091, 3358, 0 }, kind = "npc", name = "Ava" }
      },
      info = { "Unequip your Ava's accumulator if you're wearing it.", "Pick up the spade in the easternmost room if you do not already have one." },
      text = "Talk to Ava in Draynor Manor (lodestone: Draynor) until you get Ava's alerter. (Chat 5)",
      trackerValue = 26
    },
    {
      id = "s2364",
      text = "Go to the fountain in the south-western corner of the manor's grounds.",
      trackerValue = 27
    },
    {
      id = "s2365",
      highlights = {
        { coords = { 3093, 3340, 0 }, kind = "tile" }
      },
      text = "Wear your Ava's alerter and walk two steps east from the dead tree that can be converted to a hidey-hole, just north-east of the fountain. Dig when the chatbox says *Bwuk! Bwuk! Bwuk! Bwuk!*",
      trackerValue = 28
    },
    {
      id = "s2366",
      dialog = { "Talk about Ava's alerter." },
      highlights = {
        { id = 27776, coords = { 3091, 3358, 0 }, kind = "npc", name = "Ava" }
      },
      text = "Return to Ava. (Chat 5)",
      trackerValue = 29
    },
    {
      id = "s2367",
      info = { "You should dig up 5 crates, repeat this until you receive bundle of carpets.", "If you obtain any uncut gems or noted waterskins, save them for the next step.", "If you discover a scarab, kill it and then dig again." },
      text = "Teleport to Bandit Camp (lodestone: Bandit Camp) and in the area north-east of the monkey camp search for crates using the map attached.",
      trackerValue = 30
    },
    {
      id = "s2368",
      highlights = {
        { id = 32147, coords = { 3222, 2983, 0 }, kind = "npc", name = "Mizaru" },
        { id = 32150, coords = { 3223, 2983, 0 }, kind = "npc", name = "Kikazaru" },
        { id = 32153, coords = { 3224, 2983, 0 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Talk to the three wise monkeys twice for a book.",
      trackerValue = 31
    },
    { id = "s2369", text = "Read the book or at least open it.", trackerValue = 32 },
    {
      id = "s2370",
      highlights = {
        { coords = { 3226, 2986, 0 }, kind = "tile" },
        { coords = { 3226, 2985, 0 }, kind = "tile" },
        { coords = { 3227, 2985, 0 }, kind = "tile" },
        { coords = { 3227, 2986, 0 }, kind = "tile" },
        { coords = { 3219, 2986, 0 }, kind = "tile" },
        { coords = { 3219, 2987, 0 }, kind = "tile" },
        { coords = { 3221, 2991, 0 }, kind = "tile" },
        { coords = { 3222, 2991, 0 }, kind = "tile" },
        { coords = { 3225, 2991, 0 }, kind = "tile" },
        { coords = { 3226, 2991, 0 }, kind = "tile" }
      },
      info = { "The desert equipment", "knives and waterskins can be bought at the Bandit Camp (lodestone: Bandit Camp) general store nearby." },
      text = "Clear Rubble from the four building spots in the colony.",
      trackerValue = 33
    },
    {
      id = "s2371",
      highlights = {
        { coords = { 3219, 2986, 0 }, kind = "tile" },
        { coords = { 3219, 2987, 0 }, kind = "tile" },
        { coords = { 3221, 2991, 0 }, kind = "tile" },
        { coords = { 3222, 2991, 0 }, kind = "tile" },
        { coords = { 3225, 2991, 0 }, kind = "tile" },
        { coords = { 3226, 2991, 0 }, kind = "tile" }
      },
      text = "Build-on the 3 stall plots using your supplies.",
      trackerValue = 34
    },
    {
      id = "s2372",
      info = { "Careful not to stock a stall twice - each one needs to be stocked with one set of items." },
      text = "Stock the stalls.",
      trackerValue = 35
    },
    {
      id = "s2373",
      highlights = {
        { coords = { 3226, 2985, 0 }, kind = "tile" },
        { coords = { 3226, 2986, 0 }, kind = "tile" },
        { coords = { 3227, 2986, 0 }, kind = "tile" },
        { coords = { 3227, 2985, 0 }, kind = "tile" }
      },
      text = "Build-on Tent plot.",
      trackerValue = 36
    },
    {
      id = "s2374",
      highlights = {
        { id = 32147, coords = { 3222, 2983, 0 }, kind = "npc", name = "Mizaru" },
        { id = 32150, coords = { 3223, 2983, 0 }, kind = "npc", name = "Kikazaru" },
        { id = 32153, coords = { 3224, 2983, 0 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Talk to the wise monkeys.",
      trackerValue = 37
    },
    {
      id = "s2375",
      dialog = { "Right, I'll get on with it." },
      highlights = {
        { id = 32147, coords = { 3222, 2983, 0 }, kind = "npc", name = "Mizaru" },
        { id = 32150, coords = { 3223, 2983, 0 }, kind = "npc", name = "Kikazaru" },
        { id = 32153, coords = { 3224, 2983, 0 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Talk to them again. (Chat 2)",
      trackerValue = 38
    },
    {
      id = "s2376",
      highlights = {
        { id = 13213, coords = { 2751, 2799, 0 }, kind = "npc", name = "Monkey Knife Fighter" }
      },
      info = { "CLR", "Monkey Knife Fighters are located just east of the building with the Monkey Child.", "The success rate is fairly low so be prepared to punch at least 30 monkeys.", "If you are fast enough, you can get three pickpockets until the monkey wakes up again" },
      text = "Head back to Ape Atoll and punch and then quickly pickpocket monkey knife fighters for *6* Monkey knives.",
      trackerValue = 39
    },
    {
      id = "s2377",
      highlights = {
        { id = 32147, coords = { 3222, 2983, 0 }, kind = "npc", name = "Mizaru" },
        { id = 32150, coords = { 3223, 2983, 0 }, kind = "npc", name = "Kikazaru" },
        { id = 32153, coords = { 3224, 2983, 0 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Return to the three wise monkeys and hand the knives over.",
      trackerValue = 40
    },
    {
      id = "s2378",
      highlights = {
        { id = 32147, coords = { 3222, 2983, 0 }, kind = "npc", name = "Mizaru" },
        { id = 32150, coords = { 3223, 2983, 0 }, kind = "npc", name = "Kikazaru" },
        { id = 32153, coords = { 3224, 2983, 0 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Talk to the monkeys again.",
      trackerValue = 41
    },
    {
      id = "s2379",
      info = { "DLQ and run east", "Uzer and run south" },
      text = "Return to the Uzer Mastaba and enter the pyramid for a cutscene.",
      trackerValue = 42
    },
    {
      id = "s2380",
      dialog = { "Talk about Do No Evil.", "Any option" },
      text = "Speak to Senliten. (Chat 2-~)",
      trackerValue = 43
    },
    {
      id = "s2381",
      text = "Teleport to Bandit Camp (lodestone: Bandit Camp) and head back to the colony.",
      trackerValue = 44
    },
    {
      id = "s2382",
      highlights = {
        { id = 50000, coords = { 3223, 2990, 0 }, kind = "npc", name = "Ghost monkey" },
        { coords = { 3222, 2989, 0 }, kind = "tile" }
      },
      text = "Investigate any corpse to make a ghost monkey appear.",
      trackerValue = 45
    },
    {
      id = "s2383",
      highlights = {
        { id = 50000, coords = { 3223, 2990, 0 }, kind = "npc", name = "Ghost monkey" }
      },
      text = "Try to talk to the ghost monkey.",
      trackerValue = 46
    },
    {
      id = "s2384",
      text = "Use the ghostspeak and monkeyspeak amulets on each other to create a cramulet.",
      trackerValue = 47
    },
    {
      id = "s2385",
      dialog = { "I must try to rescue them." },
      highlights = {
        { id = 50000, coords = { 3223, 2990, 0 }, kind = "npc", name = "Ghost monkey" }
      },
      text = "Talk to the ghost monkey. (Chat 3)",
      trackerValue = 48
    },
    {
      id = "s2386",
      dialog = { "You're going to die here." },
      highlights = {
        { coords = { 3357, 2972, 0 }, kind = "tile" },
        { coords = { 3357, 2971, 0 }, kind = "tile" },
        { coords = { 3358, 2972, 0 }, kind = "tile" },
        { coords = { 3358, 2971, 0 }, kind = "tile" }
      },
      text = "Climb down the well in the middle of Pollnivneach, pass through the wavering mystic barrier to the north . (Chat 2)",
      trackerValue = 49
    },
    { id = "s22370", text = "Kill Leeuni.", trackerValue = 50 },
    {
      id = "s22371",
      highlights = {
        { id = 50000, coords = { 3223, 2990, 0 }, kind = "npc", name = "Ghost monkey" }
      },
      text = "Return to the monkey colony and speak to the ghost monkey again to unlock the next boss.",
      trackerValue = 51
    },
    {
      id = "s22372",
      info = { "The Kalphite Queen can be avoided if you set up a custom encounter, as her spawn will be delayed initially. Use practice mode to avoid paying." },
      text = "Kill Ayuni, who is accessed through a tunnel north of the Kalphite Queen within the Kalphite Hive (not the Exiled Kalphite Hive).",
      trackerValue = 52
    },
    {
      id = "s22373",
      dialog = { "Return to the colony." },
      text = "After the battle, talk to Mizaru. Leave through the east exit to unlock a shortcut or get transported . (Chat 5)",
      trackerValue = 53
    },
    {
      id = "s22374",
      highlights = {
        { id = 50000, coords = { 3223, 2990, 0 }, kind = "npc", name = "Ghost monkey" }
      },
      info = { "Eruni hits much harder than the other two. Although he has lower defence. Be prepared for an intense fight. Protection prayers and high-healing food strongly recommended." },
      text = "Return to the monkey colony and speak to the ghost monkey again to unlock the next boss.",
      trackerValue = 54
    },
    {
      id = "s22375",
      info = { "Eruni will be invincible whenever she summons lesser demons; they must be killed immediately to then deal damage to her." },
      text = "Head to the ruins of Uzer, down the steps and through the door to the north into the demonic realm. Kill Eruni.",
      trackerValue = 55
    },
    {
      id = "s22376",
      text = "After defeating Eruni, speak to Kikazaru, who will take you to the colony.",
      trackerValue = 56
    },
    {
      id = "s22377",
      dialog = { "And what of Apmeken?" },
      highlights = {
        { id = 32147, coords = { 3222, 2983, 0 }, kind = "npc", name = "Mizaru" },
        { id = 32150, coords = { 3223, 2983, 0 }, kind = "npc", name = "Kikazaru" },
        { id = 32153, coords = { 3224, 2983, 0 }, kind = "npc", name = "Iwazaru" }
      },
      text = "Speak to the three wise monkeys at the colony - Apmeken will appear and speak to you. (Chat 2)",
      trackerValue = 57
    },
    {
      id = "s22378",
      dialog = { "Talk about Do No Evil." },
      highlights = {
        { id = 13171, coords = { 1491, 4815, 0 }, kind = "npc", name = "Senliten" }
      },
      info = { "DLQ" },
      text = "Return to Senliten. (Chat 2)",
      trackerValue = 58
    },
    { id = "s22379", text = "Quest complete!", trackerValue = 59 }
  },
  spec = "1.0"
}
