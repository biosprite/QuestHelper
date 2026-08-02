return {
  id = "avoiddance",
  title = "A Void Dance",
  members = true,
  questPoints = 1,
  requirements = {
    skills = {
      { skill = "Construction", level = 47, text = "47 Construction" },
      { skill = "Herblore", level = 49, text = "49 Herblore" },
      { skill = "Hunter", level = 46, text = "46 Hunter" },
      { skill = "Mining", level = 47, text = "47 Mining" },
      { skill = "Summoning", level = 48, text = "48 Summoning" },
      { skill = "Thieving", level = 54, text = "54 Thieving" },
      { skill = "Woodcutting", level = 52, text = "52 Woodcutting" },
    },
    quests = {
      { title = "Quiet Before the Swarm" },
      { title = "Imp Catcher" },
      { title = "Wanted!" },
      { title = "The Lost Tribe" },
      { title = "Goblin Diplomacy" },
      { title = "Priest in Peril" },
      { title = "Recruitment Drive" },
      { title = "Enter the Abyss (miniquest)" },
      { title = "Rune Mysteries" },
    },
    other = {
      { text = "33 quest points" },
    },
  },
  itemsRequired = {
    { id = 6635, name = "Commorb (obtained during the quest, Commorb v2 will not work, nor will the Commorb from Wanted!)" },
    { id = 1957, name = "Onion (can be obtained during the quest)" },
    { id = 995, name = "65 coins (or fewer with Karamja gloves 3, Ring of charos (a), or Amulet of glory)" },
    { name = "16 free inventory spaces are needed for a section of the quest" },
  },
  recommended = {
    items = {
      {
        name = "Explorer's ring, clan vexillum, Falador teleport tablet, or access to the Falador lodestone.",
      },
      {
        name = "Good combat weapon (preferably magic) and food (lobsters or higher) (food is optional if one is using ice magic and/or Soul Split against the boss)",
      },
    },
  },
  enemies = {
    { name = "Black Knight guardian (level 77) (heals by draining your prayer)" },
    { name = "Black Knight guardian (level 110) (heals by draining your prayer)" },
  },
  rewards = {
    other = {
      "10,000 Hunter and Herblore XP",
      "8,000 Summoning and Woodcutting XP",
      "5,000 Thieving, Construction and Mining XP",
      "50 Commendations",
    },
  },
  steps = {
    {
      id = "s186",
      dialog = { "[Accept Quest]", "Why do you need me?", "Wait, you're sending Jessika?", "Where should I start?", "I'm on my way." },
      highlights = {
        { id = 11495, coords = { 2673, 2666, 0 }, kind = "npc", name = "Tyr" },
      },
      text = "Speak with Commodore Tyr at the Void Knights' Outpost. (Chat OK-1-1-2-3)",
      trackerValue = 0,
    },
    {
      id = "s187",
      highlights = {
        { id = 11506, coords = { 2671, 2666, 0 }, kind = "npc", name = "Korasi" },
      },
      text = "Speak with Captain Korasi.",
      trackerValue = 1,
    },
    {
      id = "s188",
      dialog = { "On my way." },
      highlights = {
        { id = 11506, coords = { 3028, 3205, 0 }, kind = "npc", name = "Korasi" },
      },
      text = "Head to the (lodestone: Port Sarim) Port Sarim docks and speak to Korasi. (Chat 2)",
      trackerValue = 2,
    },
    {
      id = "s189",
      dialog = { "No, thank you." },
      highlights = {
        { id = 11700, coords = { 3025, 3217, 0 }, kind = "npc", name = "Captain Tobias" },
      },
      text = "*Right-click* talk to Captain Tobias (in the blue sailor outfit), just north of Korasi. (Chat 2)",
      trackerValue = 3,
    },
    {
      id = "s190",
      dialog = { "I'm tracking an escaped animal." },
      highlights = {
        { id = 11699, coords = { 3013, 3228, 0 }, kind = "npc", name = "Gerrant" },
      },
      info = { "if Heroes' Quest is complete (Chat 2)" },
      text = "Speak with Gerrant in the fishing shop. (Chat 1)",
      trackerValue = 4,
    },
    {
      id = "s191",
      highlights = {
        { coords = { 3001, 3226, 0 }, kind = "tile" },
        { coords = { 3006, 3238, 0 }, kind = "tile" },
        { coords = { 3006, 3247, 0 }, kind = "tile" },
        { coords = { 3005, 3255, 0 }, kind = "tile" },
        { coords = { 3021, 3264, 0 }, kind = "tile" },
        { coords = { 3033, 3267, 0 }, kind = "tile" },
        { coords = { 3048, 3266, 0 }, kind = "tile" },
        { coords = { 3049, 3260, 0 }, kind = "tile" },
      },
      text = "Follow the path pictured, searching the bushes, plants, and stones. Finally check the mound.",
      trackerValue = 5,
    },
    {
      id = "s192",
      dialog = { "See you there." },
      highlights = {
        { id = 11506, coords = { 3028, 3205, 0 }, kind = "npc", name = "Korasi (Port Sarim)" },
      },
      text = "Return to Captain Korasi at the docks. (Chat 2)",
      trackerValue = 6,
    },
    {
      id = "s193",
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender" },
      },
      text = "Talk to the Bartender in Port Sarim's pub.",
      trackerValue = 7,
    },
    { id = "s194", text = "Search the piles of junk on the floor for a key.", trackerValue = 8 },
    {
      id = "s195",
      highlights = {
        { coords = { 3043, 3259, 0 }, kind = "tile" },
      },
      text = "Enter the trapdoor in the north-west corner of the pub.",
      trackerValue = 9,
    },
    {
      id = "s196",
      text = "Inspect the suspicious-looking wall on the north side wall.",
      trackerValue = 10,
    },
    { id = "s197", text = "Open the door to the room south.", trackerValue = 11 },
    { id = "s198", text = "Kick the barrel south of you twice (*Barrel #1*)", trackerValue = 12 },
    {
      id = "s199",
      text = "Walk 1 south, then 1 east, kick the barrel south of you *(Barrel #2)*",
      trackerValue = 13,
    },
    {
      id = "s200",
      text = "Walk 1 south, kick the barrel west of you *(Barrel #1) *",
      trackerValue = 14,
    },
    {
      id = "s201",
      text = "Walk 1 west, kick the barrel south of you *(Barrel #3)*",
      trackerValue = 15,
    },
    {
      id = "s202",
      text = "Walk 1 south and 1 west, kick the barrel west of you *(Barrel #8)*",
      trackerValue = 16,
    },
    {
      id = "s203",
      text = "Walk 1 west, 1 north, kick the barrel east of you twice *(Barrel #1)*",
      trackerValue = 17,
    },
    {
      id = "s204",
      text = "Walk 1 west, 1 north, kick the barrel north of you *(Barrel #7)*",
      trackerValue = 18,
    },
    {
      id = "s205",
      text = "Walk 1 north, kick the barrel west of you twice *(Barrel #12)*",
      trackerValue = 19,
    },
    {
      id = "s206",
      text = "Walk 1 west, kick the barrel south of you thrice *(Barrel #13)*",
      trackerValue = 20,
    },
    {
      id = "s207",
      text = "Walk 1 west, kick the barrel south of you *(Barrel #14)*",
      trackerValue = 21,
    },
    {
      id = "s208",
      text = "Run around to the other side of the crates (3 east, 1 south), kick the barrel west of you twice *(Barrel #8)*",
      trackerValue = 22,
    },
    {
      id = "s209",
      text = "Walk to the square 3 south, 2 west, kick the barrel south *(Barrel #15)*",
      trackerValue = 23,
    },
    {
      id = "s210",
      text = "Walk 2 east, 2 south, kick the barrel east of you twice *(Barrel #10) *",
      trackerValue = 24,
    },
    {
      id = "s211",
      text = "Walk 1 east and 2 north, kick the barrel north twice *(Barrel #4)*",
      trackerValue = 25,
    },
    {
      id = "s212",
      text = "Walk 1 west, 2 north, kick the barrel east *(Barrel #4)*",
      trackerValue = 26,
    },
    {
      id = "s213",
      text = "Walk to the spot 4 south, 1 east, kick the barrel west. *(Barrel #9)*",
      trackerValue = 27,
    },
    {
      id = "s214",
      text = "Walk 1 south, 2 west, kick the barrel north twice. *(Barrel #9)*",
      trackerValue = 28,
    },
    {
      id = "s215",
      text = "Walk to the other side of the empty barrel (2 west), kick the empty barrel east thrice",
      trackerValue = 29,
    },
    {
      id = "s216",
      text = "Walk 1 south, 2 east, kick the empty barrel 5 times north (until it hits the boxes)",
      trackerValue = 30,
    },
    {
      id = "s217",
      text = "Walk to the east of the empty barrel (1 north, 1 east), kick it west.",
      trackerValue = 31,
    },
    {
      id = "s218",
      text = "Walk to the south side of the empty barrel (1 south, 2 west), kick it north twice.",
      trackerValue = 32,
    },
    {
      id = "s219",
      text = "Walk to the east side of the empty barrel (2 north, 1 east), kick it west twice.",
      trackerValue = 33,
    },
    {
      id = "s220",
      text = "Walk to the south side of the empty barrel (1 south, 2 west), kick it north.",
      trackerValue = 34,
    },
    {
      id = "s221",
      highlights = {
        { id = 11676, coords = { 3044, 3257, 0 }, kind = "npc", name = "Bartender (Rusty Anchor)" },
      },
      text = "After completing the puzzle, leave the room. Speak with the Bartender again. (Chat ~)",
      trackerValue = 35,
    },
    {
      id = "s222",
      dialog = { "To Musa Point, then." },
      highlights = {
        { id = 11506, coords = { 3028, 3205, 0 }, kind = "npc", name = "Korasi" },
      },
      text = "Speak to Korasi on the dock. (Chat 3)",
      trackerValue = 36,
    },
    {
      id = "s223",
      dialog = { "Seen anything odd lately?" },
      highlights = {
        { id = 22710, coords = { 2923, 3143, 0 }, kind = "npc", name = "Zembo" },
      },
      text = "Travel to Musa Point by paying Captain Tobias, just north of Korasi. Speak with Zembo in the pub. (Chat 3)",
      trackerValue = 37,
    },
    {
      id = "s224",
      highlights = {
        { id = 11674, coords = { 2904, 3148, 0 }, kind = "npc", name = "Shopkeeper_Kofi" },
      },
      text = "Speak with Shopkeeper Kofi in the general store directly west of the pub.",
      trackerValue = 38,
    },
    {
      id = "s225",
      highlights = {
        { coords = { 2900, 3144, 0 }, kind = "tile" },
      },
      text = "Take-from the table in the south-west corner of the shop.",
      trackerValue = 39,
    },
    {
      id = "s226",
      text = "Use the chisel on the plank to make a jointed plank and a jointed log.",
      trackerValue = 40,
    },
    {
      id = "s227",
      text = "Use the jointed plank on the jointed log to make a joist.",
      trackerValue = 41,
    },
    {
      id = "s228",
      highlights = {
        { coords = { 2900, 3152, 0 }, kind = "tile" },
      },
      text = "Use the joist on the Shop wall on the north end of the shop.",
      trackerValue = 42,
    },
    {
      id = "s229",
      highlights = {
        { id = 11674, coords = { 2904, 3149, 0 }, kind = "npc", name = "Shopkeeper_Kofi" },
      },
      text = "Talk to Kofi for a cutscene.",
      trackerValue = 43,
    },
    {
      id = "s230",
      highlights = {
        { coords = { 2888, 3162, 0 }, kind = "tile" },
        { coords = { 2893, 3167, 0 }, kind = "tile" },
        { coords = { 2894, 3161, 0 }, kind = "tile" },
        { coords = { 2903, 3163, 0 }, kind = "tile" },
        { coords = { 2908, 3160, 0 }, kind = "tile" },
        { coords = { 2908, 3156, 0 }, kind = "tile" },
      },
      text = "Follow the trail just like the one at Port Sarim. After Korasi and Jessika appear, search the mound again to get wood shards. (Chat 3)",
      trackerValue = 44,
    },
    {
      id = "s231",
      dialog = { "I need to ask you about waxwood." },
      highlights = {
        { id = 585, coords = { 2944, 3195, 0 }, kind = "npc", name = "Rommik" },
      },
      text = "Ask Rommik in the Rimmingon crafting shop about the waxwood. (Chat 1)",
      trackerValue = 45,
    },
    {
      id = "s232",
      highlights = {
        { coords = { 2931, 3211, 0 }, kind = "tile" },
      },
      text = "Go to westernmost building in Rimmington (Chemists's House, long with a green Taskmaster asterisk in it).",
      trackerValue = 46,
    },
    {
      id = "s233",
      dialog = { "I'll see about this experiment, then." },
      highlights = {
        { id = 11506, coords = { 2938, 3209, 0 }, kind = "npc", name = "Korasi" },
      },
      text = "Inside, on the eastern wall, talk to Korasi (Chat 3)",
      trackerValue = 47,
    },
    {
      id = "s234",
      dialog = { "Ask about A Void Dance.", "Analyse the sample." },
      highlights = {
        { id = 367, coords = { 2930, 3211, 0 }, kind = "npc", name = "Chemist" },
      },
      text = "Talk to the Chemist. (Chat 3-1)",
      trackerValue = 48,
    },
    {
      id = "s235",
      dialog = { "Analyse the sample." },
      text = "Analyse the sample by keeping the power and heat at an OK level and keeping the current ingredient as the desired one. (Chat 2)",
      trackerValue = 49,
    },
    {
      id = "s236",
      dialog = { "Go with Jessika." },
      text = "Accept Jessika's offer to teleport you to Falador (lodestone: Falador) Park. (Chat 1)",
      trackerValue = 50,
    },
    {
      id = "s14611",
      highlights = {
        { id = 14328, coords = { 2996, 3373, 0 }, kind = "npc", name = "Sir Tiffy Cashien" },
      },
      info = { "(Chat 2) if Slug Menace has been completed." },
      text = "Talk to Sir Tiffy Cashien. (Chat 1)",
      trackerValue = 51,
    },
    {
      id = "s14612",
      dialog = { "Yes, I would." },
      highlights = {
        { id = 11642, coords = { 3010, 3349, 0 }, kind = "npc", name = "Ali Tist" },
      },
      text = "South of the east Falador bank, talk to Ali Tist. (Chat 2)",
      trackerValue = 52,
    },
    { id = "s14613", text = "Attempt-puzzle with the puzzle box.", trackerValue = 53 },
    {
      id = "s14614",
      highlights = {
        { id = 14328, coords = { 2996, 3373, 0 }, kind = "npc", name = "Sir Tiffy Cashien" },
      },
      info = { "(Chat 2) If The Slug Menace has not yet been started." },
      text = "Return to Sir Tiffy. (Chat 1 or 2)",
      trackerValue = 54,
    },
    { id = "s14615", text = "Propose a solution to open the box. (Chat ~-~-~)", trackerValue = 55 },
    {
      id = "s14616",
      highlights = {
        { id = 11642, coords = { 3010, 3349, 0 }, kind = "npc", name = "Ali Tist" },
      },
      text = "Talk to Ali Tist.",
      trackerValue = 56,
    },
    {
      id = "s14617",
      highlights = {
        { id = 30889, coords = { 2996, 3373, 0 }, kind = "npc", name = "Sir Tiffy Cashien" },
      },
      info = { "(Chat 2) If The Slug Menace has not yet been started." },
      text = "Speak to Sir Tiffy. (Chat 1)",
      trackerValue = 57,
    },
    {
      id = "s14618",
      dialog = { "Speak about the A Void Dance quest." },
      highlights = {
        { id = 13277, coords = { 2960, 3336, 2 }, kind = "npc", name = "Sir Amik Varze" },
      },
      text = "On the 3rd floor^([US]) of the western tower of White Knights' Castle, talk to Sir Amik Varze. (Chat 2)",
      trackerValue = 58,
    },
    {
      id = "s14619",
      dialog = { "I want to examine your stock." },
      highlights = {
        { id = 11642, coords = { 3010, 3349, 0 }, kind = "npc", name = "Ali Tist" },
      },
      text = "With the search warrant he gives, go back and talk to Ali Tist. (Chat 1)",
      trackerValue = 59,
    },
    {
      id = "s14620",
      highlights = {
        { id = 14328, coords = { 2996, 3373, 0 }, kind = "npc", name = "Sir Tiffy Cashien" },
      },
      info = { "(Chat 2) If Slug Menace has been completed." },
      text = "Speak with Sir Tiffy to get a commorb. (Chat 1)",
      trackerValue = 60,
    },
    {
      id = "s14621",
      highlights = {
        { coords = { 2894, 3385, 0 }, kind = "tile" },
      },
      info = { "You can right click the clue scroll to dig.", "Run west to the wall shortcut, then north past the house" },
      text = "Clue #1- South of the wheat field, west of Falador (lodestone: Falador), south of Taverley (lodestone: Taverley), and north of Nora T. Hagg's house.",
      trackerValue = 61,
    },
    {
      id = "s14622",
      dialog = { "Wave." },
      highlights = {
        { coords = { 2967, 3271, 0 }, kind = "tile" },
      },
      info = { "Run north-east from Port Sarim (lodestone: Port Sarim)", "There is an onion field nearby if you need one" },
      text = "Clue #2- Go east of the Crafting Guild and find the Man wandering with a walking stick around the area. Use an onion on him then select Wave (Chat 3) to receive another clue.",
      trackerValue = 62,
    },
    {
      id = "s14623",
      highlights = {
        { coords = { 3036, 3290, 0 }, kind = "tile" },
      },
      text = "Clue #3- Enter the farmhouse south of Falador and search the crate just beside the lobby entrance to receive another clue.",
      trackerValue = 63,
    },
    {
      id = "s14624",
      highlights = {
        { coords = { 3054, 3497, 0 }, kind = "tile" },
      },
      info = { "You can dig by *right-clicking* the clue" },
      text = "Clue #4- Go to the Edgeville (lodestone: Edgeville) Monastery. Dig on the red flower north of the north-eastern fountain.",
      trackerValue = 64,
    },
    {
      id = "s14625",
      highlights = {
        { coords = { 3014, 3518, 0 }, kind = "tile" },
      },
      text = "Clue #5- Go to the hatchway south-west of the Black Knights' Fortress and try to enter it.",
      trackerValue = 65,
    },
    {
      id = "s14626",
      highlights = {
        { id = 11506, coords = { 3014, 3517, 0 }, kind = "npc", name = "Korasi" },
      },
      text = "Talk to Korasi three times - once outside, twice inside for two cutscenes and a void drone 'bug'.",
      trackerValue = 66,
    },
    {
      id = "s14627",
      highlights = {
        { coords = { 4378, 5651, 0 }, kind = "tile" },
      },
      info = { "If you fail, you'll be kicked out.", "Just enter hatch again if that happens" },
      text = "Use the drone on the low box near the door without being caught by the workers.",
      trackerValue = 67,
    },
    {
      id = "s14628",
      highlights = {
        { coords = { 4378, 5651, 0 }, kind = "tile" },
      },
      text = "Wait until some workers go by, a cutscene will play and then investigate the low box to retrieve the drone.",
      trackerValue = 68,
    },
    {
      id = "s14629",
      highlights = {
        { id = 11494, coords = { 4382, 5644, 0 }, kind = "npc", name = "Jessika" },
      },
      text = "Talk to Jessika.",
      trackerValue = 69,
    },
    {
      id = "s14630",
      highlights = {
        { coords = { 4380, 5646, 0 }, kind = "tile" },
      },
      text = "Pick-pocket a worker walking south from the guarded door.",
      trackerValue = 70,
    },
    {
      id = "s14631",
      highlights = {
        { id = 11506, coords = { 4383, 5644, 0 }, kind = "npc", name = "Korasi" },
      },
      info = { "Unclear if necessary step.", "If possible, please skip and let us know in Discord!" },
      text = "Talk to Korasi.",
      trackerValue = 71,
    },
    {
      id = "s14632",
      highlights = {
        { coords = { 4380, 5653, 0 }, kind = "tile" },
        { coords = { 4381, 5653, 0 }, kind = "tile" },
      },
      text = "Knock on the guarded door. (Chat ~)",
      trackerValue = 72,
    },
    {
      id = "s14633",
      highlights = {
        { id = 11506, coords = { 4381, 5657, 0 }, kind = "npc", name = "Korasi" },
      },
      text = "Talk to Korasi.",
      trackerValue = 73,
    },
    {
      id = "s14634",
      highlights = {
        { id = 11688, coords = { 4375, 5664, 0 }, kind = "npc", name = "indentured worker" },
        { id = 11688, coords = { 4375, 5666, 0 }, kind = "npc", name = "indentured worker" },
        { id = 11688, coords = { 4384, 5666, 0 }, kind = "npc", name = "indentured worker" },
        { id = 11688, coords = { 4384, 5664, 0 }, kind = "npc", name = "indentured worker" },
      },
      text = "Enter the next room then *right-click* murder any indentured worker.",
      trackerValue = 74,
    },
    {
      id = "s14635",
      info = { "Thing to remember the enemies in this room can drain your prayer points to heal themselves." },
      text = "Use the key on the next door. Kill both Black Knight Guardians.",
      trackerValue = 75,
    },
    {
      id = "s14636",
      dialog = { "Enough of this." },
      highlights = {
        { id = 11698, coords = { 4380, 5679, 0 }, kind = "npc", name = "Void leech" },
      },
      text = "Talk to the pest cage (void leech). (Chat 4-~)",
      trackerValue = 76,
    },
    {
      id = "s14676",
      dialog = { "Go with Korasi." },
      text = "Accept the teleport to the Void Knights' Outpost. (Chat 1)",
      trackerValue = 77,
    },
    {
      id = "s14677",
      highlights = {
        { id = 11495, coords = { 2675, 2667, 0 }, kind = "npc", name = "Tyr" },
      },
      info = { "If you cancel the cutscene, you may need to lobby." },
      text = "Talk to Commodore Tyr for a cutscene.",
      trackerValue = 78,
    },
    { id = "s14678", text = "Quest complete!", trackerValue = 79 },
  },
  spec = "1.0",
}
