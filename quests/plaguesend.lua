return {
  id = "plaguesend",
  title = "Plague's End",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 75, text = "75 Agility" },
      { skill = "Construction", level = 75, text = "75 Construction" },
      { skill = "Crafting", level = 75, text = "75 Crafting" },
      { skill = "Dungeoneering", level = 75, text = "75 Dungeoneering" },
      { skill = "Herblore", level = 75, text = "75 Herblore" },
      { skill = "Mining", level = 75, text = "75 Mining" },
      { skill = "Prayer", level = 75, text = "75 Prayer" },
      { skill = "Ranged", level = 75, text = "75 Ranged" },
      { skill = "Summoning", level = 75, text = "75 Summoning" },
      { skill = "Woodcutting", level = 75, text = "75 Woodcutting" }
    },
    quests = {
      { title = "Within the Light" },
      { title = "Mourning's End Part II" },
      { title = "Mourning's End Part I" },
      { title = "Roving Elves" },
      { title = "Regicide" },
      { title = "Waterfall Quest" },
      { title = "Sheep Herder" },
      { title = "Big Chompy Bird Hunting" },
      { title = "Catapult Construction" },
      { title = "Regicide" },
      { title = "Underground Pass" },
      { title = "Biohazard" },
      { title = "Plague City" },
      { title = "Making History" },
      { title = "Priest in Peril" },
      { title = "The Restless Ghost" }
    }
  },
  itemsRequired = {
    {
      name = "A full set of Mourner gear (gas mask, mourner boots, mourner cloak, mourner gloves, mourner top and mourner trousers)"
    },
    { id = 2363, name = "Rune bar" },
    { id = 6036,
      name = "Plant cure or runes to cast Cure Plant (requires access to the Lunar spellbook and 66 Magic)"
    },
    { id = 1513, name = "10 magic logs" },
    { id = 12183, name = "200 spirit shards" },
    { name = "1 gold, green, crimson and blue charm" },
    { id = 12155, name = "Pouch (blank summoning pouch)" },
    { name = "Super defence (3)" }
  },
  recommended = {
    items = {
      { id = 6103,
        name = "A crystal teleport seed or two; possibly runes for the NPC Contact spell if you're only using one seed, so that Eluned may remotely recharge your teleport seed"
      },
      {
        name = "Antipoison potions, poison purge aura or an anti-poison totem, which should be worn whilst traversing the woodlands"
      },
      {
        name = "Wearing the Tirannwn quiver 2 prevents tripwires from dealing damage and applying poison"
      },
      { name = "3200 coins (without reductions) for chartering a ship to Port Tyras" },
      { name = "Tirannwn quiver for extra damage against mourners" },
      { name = "Tirannwn quiver 1 provides free teleports to Lletya and Eluned" },
      { name = "Tirannwn quiver 2 additionally provides free teleports to Tyras Camp" },
      { name = "Ring of kinship to teleport to Daemonheim" }
    }
  },
  enemies = {
    { name = "Multiple mourners, up to level 83" },
    { name = "Head Mourner (level 100)" },
    { name = "Sir Hugo (level 107)" },
    {
      name = "3 Trahaearn automatons (level 70; all three are fought at once and each of them use a different style of the Combat Triangle)"
    },
    { name = "Multiple shadows and greater shadows (up to level 107)" },
    { name = "Dark Lord (level 107; five times and you may restock between each kill)" }
  },
  rewards = {
    other = { "50,000 XP each in Agility, Crafting, Construction, Dungeoneering, Herblore, Mining, Prayer, Ranged, Summoning and Woodcutting", "'of the Elves' title", "Trahaearn exoskeleton", "Access to Prifddinas" }
  },
  steps = {
    {
      id = "s6309",
      dialog = { "Let's go!", "Accept Quest", "I have the Mourner disguise with me.", "I'm ready to teleport." },
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" }
      },
      text = "Talk to Arianwyn in Lletya. (Chat 1-OK-1-1)",
      trackerValue = 0
    },
    { id = "s6310", text = "Enter western door.", trackerValue = 1 },
    {
      id = "s6311",
      dialog = { "We thought we saw a mouse.", "It might get into the food stores.", "We knew you were busy, so we dealt with it." },
      text = "Open northern door. (Chat 3-2-1)",
      trackerValue = 2
    },
    {
      id = "s6312",
      text = "Head to the north-western room and talk to a Mourner.",
      trackerValue = 3
    },
    {
      id = "s6313",
      dialog = { "The captain wants you to hurry." },
      text = "Talk to Iestin Edern. (Chat 2)",
      trackerValue = 4
    },
    { id = "s6314", text = "Climb up the nearby stairs (north wall).", trackerValue = 5 },
    {
      id = "s6315",
      dialog = { "I've got a report from Iestin Edern." },
      text = "Talk to the Mayor of Prifddinas in the house north of the camp. (Chat 2)",
      trackerValue = 6
    },
    {
      id = "s6316",
      dialog = { "The mayor wants you to distribute the food to the crowd." },
      text = "Talk to the Mourner at the bridge, south of the camp. (Chat 1)",
      trackerValue = 7
    },
    {
      id = "s6317",
      dialog = { "The guards are distributing it to the crowd!" },
      text = "Return to the Mayor. (Chat 1)",
      trackerValue = 8
    },
    { id = "s6318", text = "Take Iorwerth master plan from the desk.", trackerValue = 9 },
    {
      id = "s6319",
      dialog = { "I have a document with Lord Iorwerth's plans here.", "How can we stop him?" },
      text = "Head south-east back downstairs and talk to Iestin Edern. (Chat 1-3)",
      trackerValue = 10
    },
    {
      id = "s6320",
      dialog = { "I need to show you this document." },
      highlights = {
        { id = 2954, coords = { 2617, 3299, 0 }, kind = "npc", name = "Councillor Halgrive" }
      },
      info = { "South-west of lodestone, located just west of the main square." },
      text = "Talk to Councillor Halgrive outside the East Ardougne (lodestone: Ardougne) church (Chat 1)",
      trackerValue = 11
    },
    {
      id = "s6321",
      dialog = { "I need to show you this document.", "If you suspected, why didn't you do anything?", "We need to overthrow the Mourners." },
      highlights = {
        { id = 3212, coords = { 2536, 3315, 1 }, kind = "npc", name = "Bravek" }
      },
      text = "Talk to Bravek in the upper floor of Civic Office of West Ardougne (lodestone: Ardougne). (Chat 1-2-2)",
      trackerValue = 12
    },
    {
      id = "s6322",
      dialog = { "I need your help to overthrow the Mourners.", "We would if we tore down the city's walls. Join my revolution!", "I'd feel better if you joined my revolution.", "Join my revolution and avenge your son.", "I want to help you overthrow the Mourners.", "Yes - and it's time to stop them." },
      highlights = {
        { id = 19642, coords = { 2527, 3332, 0 }, kind = "npc", name = "Ted Rehnison" },
        { id = 19643, coords = { 2528, 3332, 0 }, kind = "npc", name = "Martha Rehnison" }
      },
      info = { "Unequip 1 mourner outfit piece. The people won't speak to you with a full set of mourner outfit equipped.", "In a building north of the Civic Office." },
      text = "Talk to Ted or Martha Rehnison. (Chat 1)",
      trackerValue = 13
    },
    {
      id = "s6323",
      highlights = {
        { id = 19644, coords = { 2542, 3307, 0 }, kind = "npc", name = "Jethick" }
      },
      info = { "On the eastern side of the large paved area outside the Civic Office" },
      text = "Talk to Jethick. (Chat 1)",
      trackerValue = 14
    },
    {
      id = "s6324",
      highlights = {
        { id = 19636, coords = { 2516, 3274, 0 }, kind = "npc", name = "Nurse Sarah" }
      },
      info = { "In a building south-west of the church" },
      text = "Talk to Nurse Sarah. (Chat 1)",
      trackerValue = 15
    },
    {
      id = "s6325",
      highlights = {
        { id = 19637, coords = { 2493, 3313, 0 }, kind = "npc", name = "Carla" }
      },
      info = { "In an open area, north of the graveyard to the west of the church." },
      text = "Talk to Carla. (Chat 1)",
      trackerValue = 16
    },
    {
      id = "s6326",
      highlights = {
        { id = 19646, coords = { 2439, 3315, 0 }, kind = "npc", name = "Koftik" }
      },
      info = { "Entrance to the Underground Pass" },
      text = "Talk to Koftik. (Chat 1)",
      trackerValue = 17
    },
    {
      id = "s6327",
      info = { "Found in the house just west of the log balance in the northern part of East Ardougne (lodestone: Ardougne)", "From the lodestone run south-west and then take log balance to cross the river)" },
      text = "Talk to Elena. (Chat 1)",
      trackerValue = 18
    },
    {
      id = "s6328",
      dialog = { "Yes - I'll explain everything, and then we'll strike!", "Enough talk - it's time to strike!" },
      highlights = {
        { id = 19637, coords = { 2527, 3293, 0 }, kind = "npc", name = "Carla" },
        { id = 19643, coords = { 2528, 3293, 0 }, kind = "npc", name = "Martha Rehnison" },
        { id = 19636, coords = { 2527, 3292, 0 }, kind = "npc", name = "Nurse Sarah" },
        { id = 19644, coords = { 2528, 3292, 0 }, kind = "npc", name = "Jethick" },
        { id = 19642, coords = { 2527, 3291, 0 }, kind = "npc", name = "Ted Rehnison" },
        { id = 19646, coords = { 2528, 3291, 0 }, kind = "npc", name = "Koftik" },
        { id = 19612, coords = { 2527, 3290, 0 }, kind = "npc", name = "Elena" }
      },
      text = "Talk to any of the 7 previous people at the church in West Ardougne. (Chat 1-5)",
      trackerValue = 19
    },
    {
      id = "s6329",
      highlights = {
        { coords = { 2550, 3321, 0 }, kind = "tile" }
      },
      info = { "If door is not closed, transport away and come back.", "No mourner gear needed." },
      text = "Kick down the door to the Mourner HQ and kill the mourners.",
      trackerValue = 20
    },
    {
      id = "s6330",
      highlights = {
        { coords = { 2541, 3327, 0 }, kind = "tile" }
      },
      text = "Open trapdoor in north-west corner and kill the mourners.",
      trackerValue = 21
    },
    {
      id = "s6331",
      dialog = { "I have some questions.", "How were you going to summon the Dark Lord?", "Enough questions.", "Any option" },
      highlights = {
        { id = 19623, coords = { 2044, 4630, 0 }, kind = "npc", name = "Head Mourner" }
      },
      text = "Defeat then talk to Head Mourner. (Chat 1-2-3-~)",
      trackerValue = 22
    },
    {
      id = "s6332",
      highlights = {
        { id = 19612, coords = { 2043, 4631, 0 }, kind = "npc", name = "Elena" }
      },
      text = "Talk to Elena with one free inventory space.",
      trackerValue = 23
    },
    {
      id = "s6333",
      highlights = {
        { coords = { 2546, 3321, 1 }, kind = "tile" }
      },
      text = "Go up to the 2nd floor^([US]) and replace the Mourners standard.",
      trackerValue = 24
    },
    {
      id = "s6334",
      dialog = { "Yes" },
      highlights = {
        { id = 19588, coords = { 2588, 3296, 0 }, kind = "npc", name = "Sir Edmond" }
      },
      text = "Talk to Sir Edmond at the entrance of Ardougne castle. (Chat 1)",
      trackerValue = 25
    },
    {
      id = "s6335",
      highlights = {
        { id = 19631, coords = { 2575, 3296, 1 }, kind = "npc", name = "King Lathas" }
      },
      text = "Head upstairs, talk to King Lathas.",
      trackerValue = 26
    },
    {
      id = "s6336",
      highlights = {
        { id = 19584, coords = { 2574, 3297, 1 }, kind = "npc", name = "Sir Hugo" }
      },
      text = "Kill Sir Hugo.",
      trackerValue = 27
    },
    {
      id = "s6337",
      dialog = { "You need to pay with your death." },
      highlights = {
        { id = 19631, coords = { 2575, 3296, 1 }, kind = "npc", name = "King Lathas" }
      },
      text = "Talk to King Lathas. (Chat 3) Finish dialogue with Sir Edmond.",
      trackerValue = 28
    },
    {
      id = "s6338",
      dialog = { "I'm ready to teleport." },
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" }
      },
      text = "Return to Lletya, switch back into full mourner's gear and talk to Arianwyn to go back to the undercity. (Chat 1)",
      trackerValue = 29
    },
    {
      id = "s6339",
      dialog = { "Okay - what do I do now?", "Go on...", "Yes - teleport me to Lletya now." },
      text = "Talk to Iestin Edern. (Chat 3-2-1)",
      trackerValue = 30
    },
    {
      id = "s6340",
      dialog = { "I need to find the Elders of Prifddinas." },
      highlights = {
        { id = 8894, coords = { 2354, 3179, 0 }, kind = "npc", name = "Gwir" }
      },
      text = "Talk to Gwir, just north. (Chat 1)",
      trackerValue = 31
    },
    {
      id = "s6341",
      dialog = { "The Lost Elders" },
      highlights = {
        { coords = { 2353, 3180, 0 }, kind = "tile" },
        { coords = { 2353, 3181, 0 }, kind = "tile" }
      },
      info = { "If you don't have 3 free inventory spaces, use the bank (Bank) in the building" },
      text = "Search a bookcase for The Lost Elders book. (Chat 1)",
      trackerValue = 32
    },
    { id = "s6342", text = "Read the book.", trackerValue = 33 },
    {
      id = "s6343",
      dialog = { "I need to find the Elders of Prifddinas.", "Lord Amlodd.", "More...", "Lady Meilyr.", "That's all." },
      text = "Talk to Gwir for 2 items. (Chat 1-4-5-2-5)",
      trackerValue = 34
    },
    {
      id = "s6344",
      highlights = {
        { coords = { 2323, 3165, 0 }, kind = "tile" }
      },
      info = { "Ranging shop (south west building), along western wall" },
      text = "Lady Ithell: In Lletya, inspect the blue symbol on the western wall of the ranging shop (Archery Shop) (1/5)",
      trackerValue = 35
    },
    {
      id = "s6345",
      highlights = {
        { coords = { 2338, 3155, 0 }, kind = "tile" }
      },
      text = "Inspect the symbol on the south wall of the southern building. (2/5)",
      trackerValue = 36
    },
    {
      id = "s6346",
      highlights = {
        { coords = { 2356, 3164, 0 }, kind = "tile" }
      },
      text = "Inspect the symbol on the east wall of the bank (Bank), south of the table. (3/5)",
      trackerValue = 37
    },
    {
      id = "s6347",
      highlights = {
        { coords = { 2356, 3177, 1 }, kind = "tile" }
      },
      text = "Inspect the symbol on the north wall outside the altar room (Altar) on the 2nd floor^([US]) (4/5)",
      trackerValue = 38
    },
    {
      id = "s6348",
      highlights = {
        { coords = { 2324, 3174, 1 }, kind = "tile" }
      },
      text = "Inspect the symbol on the west wall upstairs from the clothing store (Clothes Shop) (5/5)",
      trackerValue = 39
    },
    {
      id = "s6349",
      highlights = {
        { coords = { 2338, 3170, 0 }, kind = "tile" },
        { coords = { 2339, 3170, 0 }, kind = "tile" },
        { coords = { 2340, 3170, 0 }, kind = "tile" },
        { coords = { 2340, 3171, 0 }, kind = "tile" },
        { coords = { 2339, 3171, 0 }, kind = "tile" },
        { coords = { 2338, 3171, 0 }, kind = "tile" },
        { coords = { 2338, 3172, 0 }, kind = "tile" },
        { coords = { 2339, 3172, 0 }, kind = "tile" },
        { coords = { 2340, 3172, 0 }, kind = "tile" },
        { coords = { 2340, 3173, 0 }, kind = "tile" },
        { coords = { 2339, 3173, 0 }, kind = "tile" },
        { coords = { 2338, 3173, 0 }, kind = "tile" }
      },
      text = "Head to the centre of Lletya and build the statue hotspot.",
      trackerValue = 40
    },
    {
      id = "s6350",
      dialog = { "It's time. I'm gathering the clan leaders." },
      highlights = {
        { id = 19626, coords = { 2345, 3171, 1 }, kind = "npc", name = "Kelyn" }
      },
      text = "Climb upstairs and speak to Kelyn. (Chat 4)",
      trackerValue = 41
    },
    {
      id = "s6351",
      highlights = {
        { coords = { 2305, 3191, 0 }, kind = "tile" },
        { coords = { 2305, 3192, 0 }, kind = "tile" },
        { coords = { 2305, 3193, 0 }, kind = "tile" },
        { coords = { 2305, 3194, 0 }, kind = "tile" },
        { coords = { 2305, 3195, 0 }, kind = "tile" },
        { coords = { 2305, 3196, 0 }, kind = "tile" },
        { coords = { 2305, 3197, 0 }, kind = "tile" },
        { coords = { 2304, 3197, 0 }, kind = "tile" },
        { coords = { 2303, 3197, 0 }, kind = "tile" },
        { coords = { 2303, 3196, 0 }, kind = "tile" },
        { coords = { 2303, 3195, 0 }, kind = "tile" },
        { coords = { 2303, 3194, 0 }, kind = "tile" },
        { coords = { 2303, 3193, 0 }, kind = "tile" },
        { coords = { 2303, 3192, 0 }, kind = "tile" },
        { coords = { 2303, 3191, 0 }, kind = "tile" },
        { coords = { 2304, 3191, 0 }, kind = "tile" },
        { coords = { 2304, 3192, 0 }, kind = "tile" },
        { coords = { 2304, 3193, 0 }, kind = "tile" },
        { coords = { 2304, 3194, 0 }, kind = "tile" },
        { coords = { 2304, 3195, 0 }, kind = "tile" },
        { coords = { 2304, 3196, 0 }, kind = "tile" }
      },
      text = "Lady Trahaearn: Exit Lletya, pass tree (north-west).",
      trackerValue = 42
    },
    {
      id = "s6352",
      highlights = {
        { coords = { 2284, 3188, 0 }, kind = "tile" },
        { coords = { 2285, 3188, 0 }, kind = "tile" }
      },
      text = "Step-over tripwire (west).",
      trackerValue = 43
    },
    {
      id = "s6353",
      highlights = {
        { coords = { 2272, 3191, 0 }, kind = "tile" },
        { coords = { 2272, 3192, 0 }, kind = "tile" },
        { coords = { 2272, 3193, 0 }, kind = "tile" },
        { coords = { 2271, 3193, 0 }, kind = "tile" },
        { coords = { 2271, 3192, 0 }, kind = "tile" },
        { coords = { 2271, 3191, 0 }, kind = "tile" },
        { coords = { 2269, 3191, 0 }, kind = "tile" },
        { coords = { 2269, 3192, 0 }, kind = "tile" },
        { coords = { 2268, 3193, 0 }, kind = "tile" },
        { coords = { 2268, 3192, 0 }, kind = "tile" },
        { coords = { 2268, 3191, 0 }, kind = "tile" },
        { coords = { 2269, 3193, 0 }, kind = "tile" },
        { coords = { 2266, 3191, 0 }, kind = "tile" },
        { coords = { 2266, 3192, 0 }, kind = "tile" },
        { coords = { 2265, 3193, 0 }, kind = "tile" },
        { coords = { 2266, 3193, 0 }, kind = "tile" },
        { coords = { 2265, 3192, 0 }, kind = "tile" },
        { coords = { 2265, 3191, 0 }, kind = "tile" }
      },
      text = "Enter dense forest (west).",
      trackerValue = 44
    },
    {
      id = "s6354",
      highlights = {
        { coords = { 2266, 3203, 0 }, kind = "tile" }
      },
      text = "Jump leaves (north).",
      trackerValue = 45
    },
    {
      id = "s6355",
      highlights = {
        { coords = { 2311, 3216, 0 }, kind = "tile" },
        { coords = { 2311, 3217, 0 }, kind = "tile" },
        { coords = { 2311, 3218, 0 }, kind = "tile" },
        { coords = { 2312, 3218, 0 }, kind = "tile" },
        { coords = { 2312, 3217, 0 }, kind = "tile" },
        { coords = { 2312, 3216, 0 }, kind = "tile" },
        { coords = { 2313, 3215, 0 }, kind = "tile" },
        { coords = { 2313, 3216, 0 }, kind = "tile" },
        { coords = { 2313, 3217, 0 }, kind = "tile" },
        { coords = { 2313, 3218, 0 }, kind = "tile" },
        { coords = { 2313, 3219, 0 }, kind = "tile" },
        { coords = { 2312, 3219, 0 }, kind = "tile" },
        { coords = { 2312, 3220, 0 }, kind = "tile" },
        { coords = { 2313, 3220, 0 }, kind = "tile" },
        { coords = { 2314, 3220, 0 }, kind = "tile" },
        { coords = { 2314, 3219, 0 }, kind = "tile" },
        { coords = { 2314, 3218, 0 }, kind = "tile" },
        { coords = { 2314, 3217, 0 }, kind = "tile" },
        { coords = { 2314, 3216, 0 }, kind = "tile" },
        { coords = { 2314, 3215, 0 }, kind = "tile" },
        { coords = { 2314, 3214, 0 }, kind = "tile" },
        { coords = { 2313, 3214, 0 }, kind = "tile" },
        { coords = { 2315, 3214, 0 }, kind = "tile" },
        { coords = { 2315, 3215, 0 }, kind = "tile" },
        { coords = { 2315, 3216, 0 }, kind = "tile" },
        { coords = { 2315, 3217, 0 }, kind = "tile" },
        { coords = { 2315, 3218, 0 }, kind = "tile" },
        { coords = { 2315, 3219, 0 }, kind = "tile" },
        { coords = { 2315, 3220, 0 }, kind = "tile" },
        { coords = { 2316, 3220, 0 }, kind = "tile" },
        { coords = { 2316, 3219, 0 }, kind = "tile" },
        { coords = { 2316, 3218, 0 }, kind = "tile" },
        { coords = { 2316, 3217, 0 }, kind = "tile" },
        { coords = { 2316, 3216, 0 }, kind = "tile" },
        { coords = { 2316, 3215, 0 }, kind = "tile" },
        { coords = { 2316, 3214, 0 }, kind = "tile" },
        { coords = { 2317, 3215, 0 }, kind = "tile" },
        { coords = { 2317, 3216, 0 }, kind = "tile" },
        { coords = { 2317, 3217, 0 }, kind = "tile" },
        { coords = { 2317, 3218, 0 }, kind = "tile" },
        { coords = { 2317, 3219, 0 }, kind = "tile" },
        { coords = { 2317, 3220, 0 }, kind = "tile" }
      },
      text = "Head east until you find a cave entrance and enter it.",
      trackerValue = 46
    },
    {
      id = "s6356",
      highlights = {
        { coords = { 2336, 9613, 0 }, kind = "tile" },
        { coords = { 2335, 9613, 0 }, kind = "tile" },
        { coords = { 2337, 9613, 0 }, kind = "tile" }
      },
      text = "Head east, mine cracked wall.",
      trackerValue = 47
    },
    {
      id = "s6357",
      highlights = {
        { coords = { 2336, 9613, 0 }, kind = "tile" },
        { coords = { 2335, 9613, 0 }, kind = "tile" },
        { coords = { 2337, 9613, 0 }, kind = "tile" }
      },
      text = "Enter tunnel.",
      trackerValue = 48
    },
    {
      id = "s6358",
      info = { "Each automaton uses a different side of the combat triangle" },
      text = "Kill the three automatons.",
      trackerValue = 49
    },
    {
      id = "s6359",
      dialog = { "Repair the exoskeleton.", "It's time. I'm gathering the clan leaders." },
      text = "Wake Lady Trahaearn. (Chat 1-4)",
      trackerValue = 50
    },
    {
      id = "s6360",
      text = "Lord Amlodd: Go north back into the room where you mined the wall.",
      trackerValue = 51
    },
    {
      id = "s6361",
      dialog = { "Create the Amlodd pouch." },
      highlights = {
        { coords = { 2322, 9629, 0 }, kind = "tile" },
        { coords = { 2322, 9630, 0 }, kind = "tile" },
        { coords = { 2323, 9630, 0 }, kind = "tile" },
        { coords = { 2323, 9629, 0 }, kind = "tile" }
      },
      text = "Use the Amlodd Charm on the obelisk (Summoning Obelisk) to the north-west. (Chat 1)",
      trackerValue = 52
    },
    {
      id = "s6362",
      dialog = { "Are you my summoned creature now? Can I command you?", "It's time. I'm gathering the clan leaders." },
      text = "Summon Amlodd pouch. (Chat 1-3)",
      trackerValue = 53
    },
    {
      id = "s6363",
      highlights = {
        { coords = { 2253, 3150, 0 }, kind = "tile" }
      },
      text = "Lord Crwys: Teleport to Tirannwn Lodestone (lodestone: Tirannwn).",
      trackerValue = 54
    },
    {
      id = "s6364",
      highlights = {
        { coords = { 2246, 3147, 0 }, kind = "tile" }
      },
      info = { "You must have the Meilyr potion recipe in order to pick the mushrooms" },
      text = "Pick a blue mushroom.",
      trackerValue = 55
    },
    {
      id = "s6365",
      highlights = {
        { coords = { 2237, 3148, 0 }, kind = "tile" },
        { coords = { 2237, 3149, 0 }, kind = "tile" },
        { coords = { 2237, 3150, 0 }, kind = "tile" },
        { coords = { 2238, 3150, 0 }, kind = "tile" },
        { coords = { 2238, 3149, 0 }, kind = "tile" },
        { coords = { 2238, 3148, 0 }, kind = "tile" },
        { coords = { 2234, 3148, 0 }, kind = "tile" },
        { coords = { 2234, 3149, 0 }, kind = "tile" },
        { coords = { 2234, 3150, 0 }, kind = "tile" },
        { coords = { 2235, 3150, 0 }, kind = "tile" },
        { coords = { 2235, 3149, 0 }, kind = "tile" },
        { coords = { 2235, 3148, 0 }, kind = "tile" },
        { coords = { 2231, 3148, 0 }, kind = "tile" },
        { coords = { 2231, 3149, 0 }, kind = "tile" },
        { coords = { 2231, 3150, 0 }, kind = "tile" },
        { coords = { 2232, 3150, 0 }, kind = "tile" },
        { coords = { 2232, 3149, 0 }, kind = "tile" },
        { coords = { 2232, 3148, 0 }, kind = "tile" }
      },
      text = "Enter the dense forest nearby (west of Tirannwn lodestone (lodestone: Tirannwn)).",
      trackerValue = 56
    },
    {
      id = "s6366",
      highlights = {
        { coords = { 2222, 3143, 0 }, kind = "tile" }
      },
      info = { "These mushrooms are for later.", "Might appear very light shade of red." },
      text = "Pick a red mushroom.",
      trackerValue = 57
    },
    {
      id = "s6367",
      highlights = {
        { coords = { 2219, 3153, 0 }, kind = "tile" },
        { coords = { 2219, 3154, 0 }, kind = "tile" }
      },
      text = "Step-over tripwire (north-west).",
      trackerValue = 58
    },
    {
      id = "s6368",
      highlights = {
        { coords = { 2215, 3161, 0 }, kind = "tile" },
        { coords = { 2216, 3161, 0 }, kind = "tile" },
        { coords = { 2217, 3161, 0 }, kind = "tile" },
        { coords = { 2217, 3162, 0 }, kind = "tile" },
        { coords = { 2216, 3162, 0 }, kind = "tile" },
        { coords = { 2215, 3162, 0 }, kind = "tile" },
        { coords = { 2215, 3164, 0 }, kind = "tile" },
        { coords = { 2215, 3165, 0 }, kind = "tile" },
        { coords = { 2217, 3165, 0 }, kind = "tile" },
        { coords = { 2216, 3165, 0 }, kind = "tile" },
        { coords = { 2216, 3164, 0 }, kind = "tile" },
        { coords = { 2217, 3164, 0 }, kind = "tile" }
      },
      text = "Enter dense forest twice (north - do not enter the third one).",
      trackerValue = 59
    },
    {
      id = "s6369",
      highlights = {
        { coords = { 2218, 3166, 0 }, kind = "tile" },
        { coords = { 2219, 3166, 0 }, kind = "tile" },
        { coords = { 2220, 3166, 0 }, kind = "tile" },
        { coords = { 2220, 3167, 0 }, kind = "tile" },
        { coords = { 2219, 3167, 0 }, kind = "tile" },
        { coords = { 2218, 3167, 0 }, kind = "tile" },
        { coords = { 2218, 3165, 0 }, kind = "tile" },
        { coords = { 2219, 3165, 0 }, kind = "tile" },
        { coords = { 2220, 3165, 0 }, kind = "tile" }
      },
      text = "Chop down tree (east).",
      trackerValue = 60
    },
    {
      id = "s6370",
      highlights = {
        { coords = { 2214, 3166, 0 }, kind = "tile" }
      },
      text = "Inspect tree (west).",
      trackerValue = 61
    },
    {
      id = "s6371",
      highlights = {
        { coords = { 2214, 3166, 0 }, kind = "tile" }
      },
      info = { "You can also cast Cure Plant" },
      text = "Use plant cure on the tree.",
      trackerValue = 62
    },
    {
      id = "s6372",
      dialog = { "It's time. I'm gathering the clan leaders." },
      highlights = {
        { id = 21618, coords = { 2214, 3166, 0 }, kind = "npc", name = "Lord Crwys" }
      },
      text = "Talk to Lord Crwys. (Chat 4)",
      trackerValue = 63
    },
    {
      id = "s6373",
      info = { "Take Fairy ring code DLR to the small island in the swamp.", "Alternatively, go to Lletya:", "Exit Lletya, pass tree (north-west).", "Head far south to the large swamp area, past the magic trees." },
      text = "Lady Hefin: Make your way to the Poison Waste:",
      trackerValue = 64
    },
    {
      id = "s6374",
      highlights = {
        { coords = { 2212, 3099, 0 }, kind = "tile" },
        { coords = { 2207, 3103, 0 }, kind = "tile" },
        { coords = { 2207, 3105, 0 }, kind = "tile" },
        { coords = { 2202, 3107, 0 }, kind = "tile" },
        { coords = { 2202, 3109, 0 }, kind = "tile" },
        { coords = { 2202, 3111, 0 }, kind = "tile" },
        { coords = { 2197, 3111, 0 }, kind = "tile" },
        { coords = { 2197, 3109, 0 }, kind = "tile" },
        { coords = { 2197, 3107, 0 }, kind = "tile" },
        { coords = { 2197, 3105, 0 }, kind = "tile" },
        { coords = { 2192, 3098, 0 }, kind = "tile" },
        { coords = { 2192, 3096, 0 }, kind = "tile" },
        { coords = { 2192, 3094, 0 }, kind = "tile" },
        { coords = { 2187, 3093, 0 }, kind = "tile" },
        { coords = { 2187, 3096, 0 }, kind = "tile" },
        { coords = { 2182, 3096, 0 }, kind = "tile" },
        { coords = { 2180, 3096, 0 }, kind = "tile" },
        { coords = { 2178, 3096, 0 }, kind = "tile" },
        { coords = { 2173, 3097, 0 }, kind = "tile" },
        { coords = { 2173, 3095, 0 }, kind = "tile" },
        { coords = { 2173, 3093, 0 }, kind = "tile" },
        { coords = { 2173, 3091, 0 }, kind = "tile" },
        { coords = { 2171, 3091, 0 }, kind = "tile" }
      },
      info = { "Read the map from right to left" },
      text = "Jump the small rocks to each island, going west, referencing the map attached.",
      trackerValue = 65
    },
    {
      id = "s6375",
      dialog = { "I seek the wisdom of Seren.", "Seren's faithfulness to the elves.", "The symmetry of crystals.", "I don't know.", "It's time. I'm gathering the clan leaders." },
      highlights = {
        { id = 19519, coords = { 2169, 3086, 0 }, kind = "npc", name = "Elf hermit" }
      },
      text = "Talk to Elf Hermit. (Chat 2-2-1-3-4)",
      trackerValue = 66
    },
    {
      id = "s6376",
      text = "Lady Meilyr: Grind your red and blue Isafdar mushrooms.",
      trackerValue = 67
    },
    {
      id = "s6377",
      text = "Use the ground mushrooms on a super defence (3) potion.",
      trackerValue = 68
    },
    {
      id = "s6378",
      highlights = {
        { coords = { 3448, 3722, 0 }, kind = "tile" },
        { coords = { 3449, 3722, 0 }, kind = "tile" }
      },
      text = "Drink Meilyr potion in the Dungeoneering lobby at Daemonheim.",
      trackerValue = 69
    },
    {
      id = "s6379",
      highlights = {
        { coords = { 3442, 3728, 0 }, kind = "tile" }
      },
      text = "Enter the portal that appears on the west side.",
      trackerValue = 70
    },
    {
      id = "s6380",
      dialog = { "It's time. I'm gathering the clan leaders." },
      text = "Talk to Lady Meilyr. (Chat 4)",
      trackerValue = 71
    },
    {
      id = "s6381",
      dialog = { "I'm ready to teleport." },
      highlights = {
        { id = 23894, coords = { 2351, 3172, 0 }, kind = "npc", name = "Arianwyn" }
      },
      text = "Talk to Arianwyn back in Lletya. (Chat 1)",
      trackerValue = 72
    },
    {
      id = "s6382",
      dialog = { "That's all for now." },
      text = "Talk to Iestin Edern. (Chat 3)",
      trackerValue = 73
    },
    { id = "s6383", text = "Travel to Tyras Camp ( or", trackerValue = 74 },
    {
      id = "s6384",
      dialog = { "The time has come to face the darkness." },
      highlights = {
        { id = 7121, coords = { 2187, 3149, 0 }, kind = "npc", name = "General Hining" }
      },
      info = { "west of Tirannwn lodestone (lodestone: Tirannwn) or", "Charter ship to Port Tyras via Port Sarim (lodestone: Port Sarim)." },
      text = "Talk to General Hining at Tyras Camp. (Chat 4)",
      trackerValue = 75
    },
    {
      id = "s23782",
      dialog = { "I'm ready to teleport." },
      info = { "Prepare for combat" },
      text = "Talk to Arianwyn in Lletya. (Chat 1)",
      trackerValue = 76
    },
    { id = "s23783", text = "Talk to Iestin Edern.", trackerValue = 77 },
    {
      id = "s23784",
      dialog = { "Okay, what do I do now?" },
      text = "Enter the Grand Library door and walk west to the puzzle. (Chat 2)",
      trackerValue = 78
    },
    {
      id = "s23785",
      info = { "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Cadarn seal by reflecting the light according to image (1/8)",
      trackerValue = 79
    },
    {
      id = "s23786",
      info = { "Kill the Shadows", "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Trahaern seal. (2/8)",
      trackerValue = 80
    },
    {
      id = "s23787",
      info = { "Kill the Shadows", "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Iorwerth seal. (3/8)",
      trackerValue = 81
    },
    {
      id = "s23788",
      info = { "You can either kill the enemies between puzzles or tank their hits.", "Each puzzle completed saves, so you can leave for more food and return between puzzles/fights." },
      text = "Use Protect/Deflect Magic (Deflect Magic) (Protect from Magic) and keep moving when Dark Lord is alive.",
      trackerValue = 82
    },
    {
      id = "s23858",
      info = { "Defeat the Dark Lord", "Kill the Shadows", "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Ithell seal. (4/8)",
      trackerValue = 83
    },
    {
      id = "s23859",
      info = { "Defeat the Dark Lord", "Kill the Shadows", "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Amlodd seal. (5/8)",
      trackerValue = 84
    },
    {
      id = "s23860",
      info = { "Defeat the Dark Lord", "Kill the Shadows", "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Hefin seal. (6/8)",
      trackerValue = 85
    },
    {
      id = "s23861",
      info = { "Defeat the Dark Lord", "Kill the Shadows", "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Meilyr seal. (7/8)",
      trackerValue = 86
    },
    {
      id = "s23862",
      info = { "Defeat the Dark Lord", "Kill the Shadows", "Place mirrors and rotate them to direct the light", "Once set, activate the seal" },
      text = "Solve the Crwys seal. (8/8)",
      trackerValue = 87
    },
    {
      id = "s23863",
      info = { "If you don't have enough space, a bank deposit box will be offered.", "You need 14 empty inventory slots for the rewards." },
      text = "After directing the beam into the Crwys Crystal, there will be some dialogue.",
      trackerValue = 88
    },
    { id = "s23864", text = "Quest complete!", trackerValue = 89 },
    {
      id = "s23865",
      text = "Recommended: speak to Arianwyn to teleport to the entrance of Prifddinas (lodestone: Prifddinas), or walk there yourself. After a skippable cutscene, the city of Prifddinas (lodestone: Prifddinas) will be unlocked.",
      trackerValue = 90
    }
  },
  spec = "1.0"
}
