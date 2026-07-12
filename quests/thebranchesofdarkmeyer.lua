return {
  id = "thebranchesofdarkmeyer",
  title = "The Branches of Darkmeyer",
  members = true,
  questPoints = 2,
  requirements = {
    skills = {
      { skill = "Agility", level = 63, text = "63 Agility" },
      { skill = "Crafting", level = 64, text = "64 Crafting" },
      { skill = "Farming", level = 63, text = "63 Farming" },
      { skill = "Fletching", level = 70, text = "70 Fletching" },
      { skill = "Magic", level = 70, text = "70 Magic" },
      { skill = "Slayer", level = 67, text = "67 Slayer" },
      { skill = "Woodcutting", level = 76, text = "76 Woodcutting" }
    },
    quests = {
      { title = "Legacy of Seergaze" },
      { title = "Priest in Peril" }
    }
  },
  recommended = {
    items = {
      { id = 7668, name = "Gadderhammer (recommended if you want a higher vampyric title)" },
      { name = "Wolfbane dagger (recommended if you don't want to kill captured citizens)" },
      { name = "Combat equipment and food" },
      { id = 1734,
        name = "4 Thread (obtainable during the quest by talking to Vanescula when entering Darkmeyer)"
      }
    }
  },
  enemies = {
    { name = "Harold (level 98)" },
    { name = "Vanstrom Klause (level 140)" }
  },
  rewards = {
    other = { "XP tome with three 50,000 XP chapters", "20,000 Agility XP", "50,000 Woodcutting XP", "20,000 Farming XP", "40,000 Fletching XP", "30,000 Crafting XP" }
  },
  steps = {
    {
      id = "s8261",
      dialog = { "What's wrong?", "Is there anything I can do to help?", "Accept Quest", "Okay, I'll go." },
      highlights = {
        { id = 21675, coords = { 3492, 9630, 0 }, kind = "npc", name = "Veliaf Hurtz" }
      },
      text = "Talk to Veliaf Hurtz in the Burgh de Rott pub's (Pub / Bar) basement. (Chat 1-1-OK-1)",
      trackerValue = 0
    },
    {
      id = "s8262",
      highlights = {
        { coords = { 3495, 3204, 0 }, kind = "tile" },
        { coords = { 3495, 3203, 0 }, kind = "tile" },
        { coords = { 3496, 3203, 0 }, kind = "tile" },
        { coords = { 3496, 3204, 0 }, kind = "tile" }
      },
      text = "South of the Burgh de Rott bank (Bank), enter the cave entrance (Dungeon Entrance).",
      trackerValue = 1
    },
    {
      id = "s8263",
      highlights = {
        { coords = { 2270, 5150, 0 }, kind = "tile" }
      },
      text = "Take the letter on the floor.",
      trackerValue = 2
    },
    {
      id = "s8264",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2263, 5152, 0 }, kind = "tile" },
        { coords = { 2262, 5152, 0 }, kind = "tile" }
      },
      info = { "This deals a small amount of damage" },
      text = "Search the coffin for a mysterious medallion. (Chat 1)",
      trackerValue = 3
    },
    {
      id = "s8265",
      dialog = { "I found a medallion.", "Yes, please send me!" },
      highlights = {
        { id = 21675, coords = { 3492, 9630, 0 }, kind = "npc", name = "Veliaf Hurtz" },
        { coords = { 2273, 5152, 0 }, kind = "tile" }
      },
      text = "Climb the rope to leave the cave and return to Veliaf Hurtz. (Chat 1-1)",
      trackerValue = 4
    },
    {
      id = "s8266",
      text = "Once teleported, . The medallion can also teleport you to the Meiyerditch laboratory.",
      trackerValue = 5
    },
    {
      id = "s8267",
      dialog = { "What do you think of this medallion?", "What have the vampyres been doing?", "I've got a letter for you.", "What do you think?", "What do you think we should do?", "Of course." },
      highlights = {
        { id = 22593, coords = { 3625, 9645, 0 }, kind = "npc", name = "Safalaan" }
      },
      text = "Head to the northernmost room and talk to Safalaan. (Chat 2-2-1-1-1-1)",
      trackerValue = 6
    },
    {
      id = "s8268",
      highlights = {
        { coords = { 3625, 9617, 0 }, kind = "tile" }
      },
      text = "Exit the base.",
      trackerValue = 7
    },
    {
      id = "s25334",
      highlights = {
        { coords = { 3639, 3253, 0 }, kind = "tile" }
      },
      text = "Push the wall to the north.",
      trackerValue = 8
    },
    {
      id = "s25335",
      highlights = {
        { coords = { 3638, 3257, 0 }, kind = "tile" },
        { coords = { 3638, 3256, 0 }, kind = "tile" }
      },
      text = "Climb up the stairs.",
      trackerValue = 9
    },
    {
      id = "s8269",
      highlights = {
        { coords = { 3632, 3256, 1 }, kind = "tile" }
      },
      text = "Jump-to the floorboards to the west.",
      trackerValue = 10
    },
    {
      id = "s25336",
      highlights = {
        { coords = { 3630, 3258, 1 }, kind = "tile" }
      },
      text = "Climb down the ladder.",
      trackerValue = 11
    },
    {
      id = "s25337",
      highlights = {
        { coords = { 3630, 3259, 0 }, kind = "tile" }
      },
      text = "Open the door.",
      trackerValue = 12
    },
    {
      id = "s25338",
      highlights = {
        { coords = { 3624, 3261, 0 }, kind = "tile" },
        { coords = { 3630, 3261, 0 }, kind = "tile" },
        { coords = { 3623, 3255, 0 }, kind = "tile" }
      },
      text = "Go a bit west (to scythe symbol), then south to the building with the fireplace and portrait.",
      trackerValue = 13
    },
    {
      id = "s25339",
      highlights = {
        { coords = { 3624, 3252, 0 }, kind = "tile" },
        { coords = { 3625, 3251, 0 }, kind = "tile" }
      },
      text = "Open the door in the building and climb up the ladder, where you will briefly be held up by two vyrewatch.",
      trackerValue = 14
    },
    {
      id = "s8271",
      highlights = {
        { coords = { 3621, 3252, 1 }, kind = "tile" }
      },
      text = "Now jump over the wall to the building to the west.",
      trackerValue = 15
    },
    {
      id = "s25340",
      highlights = {
        { coords = { 3619, 3255, 1 }, kind = "tile" }
      },
      text = "Climb down the ladder.",
      trackerValue = 16
    },
    {
      id = "s8272",
      highlights = {
        { coords = { 3616, 3254, 0 }, kind = "tile" }
      },
      text = "Open the door, exit and close the door.",
      trackerValue = 17
    },
    {
      id = "s8273",
      highlights = {
        { id = 22624, coords = { 3610, 3265, 0 }, kind = "npc", name = "Vertida Sefalatis" },
        { coords = { 3616, 3270, 0 }, kind = "tile" },
        { coords = { 3615, 3256, 0 }, kind = "tile" },
        { coords = { 3608, 3263, 0 }, kind = "tile" }
      },
      text = "Now go north and west around the next building. Enter it and go east, where Vertida will be standing and talk to him.",
      trackerValue = 18
    },
    {
      id = "s8274",
      highlights = {
        { id = 22621, coords = { 3601, 3263, 1 }, kind = "npc", name = "Mekritus A'hara" },
        { coords = { 3609, 3266, 0 }, kind = "tile" }
      },
      text = "Climb the wall and speak to Mekritus A'hara.",
      trackerValue = 19
    },
    {
      id = "s8275",
      highlights = {
        { coords = { 3602, 3262, 1 }, kind = "tile" }
      },
      text = "Stand on the lookout point for a cutscene.",
      trackerValue = 20
    },
    {
      id = "s8276",
      highlights = {
        { coords = { 3609, 3263, 1 }, kind = "tile" }
      },
      text = "Drop-down the floorboards to the east.",
      trackerValue = 21
    },
    {
      id = "s8277",
      dialog = { "How do you know my name?", "What are you doing here?" },
      highlights = {
        { id = 3613, coords = { 3603, 3259, 0 }, kind = "npc", name = "Nessie" }
      },
      text = "Talk to Nessie who is in the courtyard south of the building. (Chat 1-1)",
      trackerValue = 22
    },
    {
      id = "s8278",
      highlights = {
        { id = 27675, coords = { 3603, 3259, 0 }, kind = "npc", name = "Vanescula Drakan" }
      },
      info = { "If she does not knock you back, try:", "dismissing any active conjured spirits", "unequipping any armour", "climbing up and back down the wall to the east, then trying to talk to her again" },
      text = "Attack Vanescula Drakan - she will knock you back.",
      trackerValue = 23
    },
    {
      id = "s8279",
      dialog = {
        "What are you doing here?",
        "How can you help?",
        "I'm not telling you anything, vampyre scum!",
        "How do you plan on freeing Meiyerditch?",
        "You won't get any information out of me.",
        "Why do you want to kill Drakan?",
        "Why should I trust you?",
        "I'll listen, for now.",
        "Tell me more about this tree.",
        "How do I know you are telling the truth?"
      },
      highlights = {
        { id = 27675, coords = { 3603, 3260, 0 }, kind = "npc", name = "Vanescula Drakan" }
      },
      text = "Talk to Vanescula Drakan. (Chat 1-1-3-2-3-1-3-1-3-1)",
      trackerValue = 24
    },
    {
      id = "s8280",
      dialog = { "Meiyerditch" },
      highlights = {
        { id = 22593, coords = { 3625, 9645, 0 }, kind = "npc", name = "Safalaan" }
      },
      text = "Teleport to Meiyerditch with the medallion (Chat 2) and talk to Safalaan.",
      trackerValue = 25
    },
    {
      id = "s8281",
      dialog = { "What do I need to go to Darkmeyer?" },
      highlights = {
        { id = 22624, coords = { 3630, 9643, 0 }, kind = "npc", name = "Vertida Sefalatis" }
      },
      text = "In the same room, talk to Vertida Sefalatis. (Chat 1)",
      trackerValue = 26
    },
    {
      id = "s8282",
      highlights = {
        { coords = { 3617, 9620, 0 }, kind = "tile" }
      },
      text = "Head to the most south-western point within the Meiyerditch hideout. Search the crate for 30 smoke bombs.",
      trackerValue = 27
    },
    {
      id = "s8283",
      dialog = { "Meiyerditch Laboratories" },
      text = "With your medallion, teleport to the Meiyerditch laboratory. (Chat 3)",
      trackerValue = 28
    },
    {
      id = "s8284",
      highlights = {
        { coords = { 3636, 9696, 0 }, kind = "tile" }
      },
      text = "Climb up the stairs.",
      trackerValue = 29
    },
    {
      id = "s25341",
      highlights = {
        { coords = { 3640, 3307, 0 }, kind = "tile" },
        { coords = { 3637, 3304, 0 }, kind = "tile" },
        { coords = { 3639, 3302, 0 }, kind = "tile" }
      },
      text = "Open the door, walk through the slashed tapestry, and then out of the building.",
      trackerValue = 30
    },
    {
      id = "s8285",
      highlights = {
        { coords = { 3629, 3328, 0 }, kind = "tile" }
      },
      text = "Run north and squeeze-through the grate on the north wall.",
      trackerValue = 31
    },
    {
      id = "s8286",
      dialog = { "What did you tell Safalaan?", "So, where's this tree?", "Yes", "I'll get on with it, then." },
      highlights = {
        { id = 27675, coords = { 3631, 3332, 0 }, kind = "npc", name = "Vanescula Drakan" }
      },
      info = { "In Darkmeyer, the vyrewatch will attack you when you pass them as opposed to in Meiyerditch." },
      text = "Talk to Vanescula on the other side of the grate. (Chat 1-1-1-2)",
      trackerValue = 32
    },
    {
      id = "s8287",
      text = "Use the smoke bombs to avoid being caught by vampyre juvinates. Do not go near vyrewatch.",
      trackerValue = 33
    },
    {
      id = "s8288",
      highlights = {
        { coords = { 3644, 3341, 0 }, kind = "tile" },
        { coords = { 3644, 3333, 0 }, kind = "tile" },
        { coords = { 3655, 3344, 0 }, kind = "tile" },
        { coords = { 3661, 3344, 0 }, kind = "tile" },
        { coords = { 3654, 3362, 0 }, kind = "tile" },
        { coords = { 3660, 3362, 0 }, kind = "tile" },
        { coords = { 3670, 3369, 0 }, kind = "tile" },
        { coords = { 3670, 3361, 0 }, kind = "tile" }
      },
      info = { "You can use another smoke bomb before the previous one dissipates.", "Enter a building before your smoke shroud vanishes.", "Once in a building, immediately close the door." },
      text = "Search chests inside buildings to find clothing (four pieces in total).",
      trackerValue = 34
    },
    {
      id = "s8289",
      info = { "You no longer need to hide in smoke." },
      text = "Fix all four pieces and equip them.",
      trackerValue = 35
    },
    {
      id = "s8290",
      dialog = { "So can I go and get those logs now?", "No, of course not." },
      highlights = {
        { id = 27675, coords = { 3631, 3332, 0 }, kind = "npc", name = "Vanescula Drakan" }
      },
      text = "Return to Vanescula. (Chat 1-1)",
      trackerValue = 36
    },
    {
      id = "s8292",
      dialog = { "Any option", "Any option" },
      highlights = {
        { id = 14078, coords = { 3659, 3378, 0 }, kind = "npc", name = "Sanguinus Varnis" }
      },
      text = "Talk to Sanguinus Varnis at the top of the ramp north-east, picking your vampyre name. (Chat ~-~)",
      trackerValue = 37
    },
    {
      id = "s8294",
      highlights = {
        { id = 14116, coords = { 3671, 3398, 0 }, kind = "npc", name = "Vyrewatch guard" }
      },
      text = "Talk to the Vyrewatch guard in the north-eastern jail.",
      trackerValue = 38
    },
    {
      id = "s8295",
      info = { "Reaching full rating is a MQC requirement." },
      text = "Complete any of the following tasks until you reach a half-full rating bar and access to the upper tier.",
      trackerValue = 39
    },
    {
      id = "s25342",
      dialog = { "Quiet, rat.", "What a shame. I'm going to be back later for a tithe.", "Enough, vermin!", "He's dead.", "Silence, wretch!", "Perhaps we need to 'dispose' of this one." },
      highlights = {
        { id = 14104, coords = { 3667, 3401, 0 }, kind = "npc", name = "Maria Gadderanks" }
      },
      info = { "Gives 12 status total", "If you have enough for the upper tier, you can skip to step(48){step 48}." },
      text = "Terrorising Maria Gadderanks three times (Chat 1-1) (Chat 1-1) (Chat 1-1)",
      trackerValue = 40
    },
    {
      id = "s25343",
      highlights = {
        { id = 14104, coords = { 3667, 3401, 0 }, kind = "npc", name = "Maria Gadderanks" }
      },
      info = { "Works for 9 status total", "If you have enough for the upper tier, you can skip to step(48){step 48}." },
      text = "Use the Angry (Angry) or Laugh (Laugh) emotes several times next to Maria Gadderanks.",
      trackerValue = 41
    },
    {
      id = "s25344",
      highlights = {
        { id = 14104, coords = { 3667, 3401, 0 }, kind = "npc", name = "Maria Gadderanks" }
      },
      info = { "Gives 8 status", "If you have enough for the upper tier, you can skip to step(48){step 48}." },
      text = "Talk to Maria while wielding the Gadderhammer.",
      trackerValue = 42
    },
    {
      id = "s25345",
      dialog = { "Ok.", "Yes", "Any option" },
      highlights = {
        { id = 14080, coords = { 3628, 3387, 0 }, kind = "npc", name = "Valentina Kaust" }
      },
      info = { "This will damage you for half your health", "This should give you 23 status.", "If you have enough for the upper tier, you can skip to step(48){step 48}." },
      text = "Talk to Valentina Kaust (Chat 1), drink the vial of blood she gives you (Chat 1), and then use either chat option. (Chat ~)",
      trackerValue = 43
    },
    {
      id = "s25346",
      highlights = {
        { id = 14078, coords = { 3666, 3379, 0 }, kind = "npc", name = "Sanguinus Varnis" },
        { coords = { 3663, 3391, 0 }, kind = "tile" },
        { coords = { 3646, 3387, 0 }, kind = "tile" },
        { coords = { 3627, 3392, 0 }, kind = "tile" },
        { coords = { 3611, 3383, 0 }, kind = "tile" }
      },
      info = { "This should earn you 21 total status.", "If you have enough for the upper tier, you can skip to step(48){step 48}." },
      text = "Talk to Sanguinus Varnis. vandalise the four posters, shown as orange squares on the image, and then report back to Sanguinus Varnis again.",
      trackerValue = 44
    },
    {
      id = "s25347",
      dialog = { "Perhaps I could help you get them back?" },
      highlights = {
        { id = 14079, coords = { 3636, 3378, 0 }, kind = "npc", name = "Grigan Kaninus" },
        { coords = { 3600, 3380, 0 }, kind = "tile" },
        { coords = { 3607, 3402, 0 }, kind = "tile" },
        { coords = { 3606, 3390, 0 }, kind = "tile" },
        { coords = { 3629, 3405, 0 }, kind = "tile" },
        { coords = { 3625, 3384, 0 }, kind = "tile" },
        { coords = { 3632, 3378, 0 }, kind = "tile" },
        { coords = { 3651, 3405, 0 }, kind = "tile" },
        { coords = { 3678, 3384, 0 }, kind = "tile" },
        { coords = { 3658, 3384, 0 }, kind = "tile" },
        { coords = { 3660, 3386, 0 }, kind = "tile" },
        { coords = { 3667, 3384, 0 }, kind = "tile" },
        { coords = { 3653, 3368, 0 }, kind = "tile" },
        { coords = { 3653, 3339, 0 }, kind = "tile" },
        { coords = { 3629, 3344, 0 }, kind = "tile" }
      },
      info = { "These vanish for long periods of time, so they can appear in places you've already checked.", "They are displayed as yellow dots on the minimap.", "If you have enough for the upper tier, you can skip to step(48){step 48}." },
      text = "Talk to Grigan Kaninus. Recapture six bloodveld younglings and bring them back. (Chat 1)",
      trackerValue = 45
    },
    {
      id = "s25348",
      highlights = {
        { id = 14082, coords = { 3620, 3401, 0 }, kind = "npc", name = "Sentinel Draemus" },
        { id = 14083, coords = { 3612, 3385, 0 }, kind = "npc", name = "Sentinel Gorthaur" },
        { id = 14081, coords = { 3659, 3378, 0 }, kind = "npc", name = "Sentinel Mortshade" }
      },
      info = { "If you have enough for the upper tier, you can skip to step(48){step 48}." },
      text = "Talking to Sentinel Draemus, Sentinel Gorthaur, or Sentinel Mortshade about citizens in Meiyerditch, the Myreque, and Burgh de Rott (three conversations).",
      trackerValue = 46
    },
    {
      id = "s8306",
      dialog = { "Yes!", "Ok." },
      highlights = {
        { id = 14116, coords = { 3599, 3322, 0 }, kind = "npc", name = "Vyrewatch guard" }
      },
      info = { "Killing Captured Meiyerditch citizens for the Vyrewatch guards is the fastest way to fill the reputation bar, as each kill gives 2 reputation but there is a limit to how many you can kill in a short period of time.", "There are about a dozen locked in the jail and they respawn fairly quick.", "If you have enough status to enter Arboretum and don't want full status, you can skip to step(52){step 52}" },
      text = "Upper tier: Start the task by talking to a Vyrewatch guard in the south-western jail. (Chat 1-1)",
      trackerValue = 47
    },
    {
      id = "s8304",
      dialog = { "What do I need to do?", "Punch the blood tither", "No, I didn't see anything!", "I think he deserves to die." },
      highlights = {
        { id = 14119, coords = { 3603, 3367, 0 }, kind = "npc", name = "Misdrievus Vakan" },
        { id = 14158, coords = { 3608, 3365, 0 }, kind = "npc", name = "Blood tither" }
      },
      info = { "If you have enough status to enter Arboretum and don't want full status, you can skip to step(52){step 52}" },
      text = "Talk to Misdrievus Vakan (Chat 1), then approach the nearby blood tither (Chat 1). Talk to Misdrievus Vakan again and then enter the building to the west for a cutscene. (Chat 2-1)",
      trackerValue = 48
    },
    {
      id = "s8305",
      dialog = { "How do I do that?", "I pledge fealty to the Drakan family.", "I devote my service, land an power to the Drakan before me." },
      highlights = {
        { id = 27675, coords = { 3598, 3356, 0 }, kind = "npc", name = "Vanescula Drakan" }
      },
      info = { "If you have enough status to enter Arboretum and don't want full status, you can skip to step(52){step 52}" },
      text = "Speak to Vanescula Drakan to pledge allegiance to the Drakan family. (Chat 1-1-1)",
      trackerValue = 49
    },
    {
      id = "s25349",
      dialog = { "He should be killed.", "I think he should be removed from power." },
      highlights = {
        { id = 14114, coords = { 3598, 3339, 0 }, kind = "npc", name = "Sentinel Bloodmortis" },
        { id = 14112, coords = { 3602, 3374, 0 }, kind = "npc", name = "Sentinel Noctantine" },
        { id = 14113, coords = { 3586, 3358, 0 }, kind = "npc", name = "Sentinel Plaguemanst" }
      },
      info = { "If you have enough status to enter Arboretum and don't want full status, you can skip to step(52){step 52}" },
      text = "Talking to Sentinel Bloodmortis, Sentinel Noctantine, or Sentinel Plaguemanst about Vanstrom Klause (Chat 3) and Lord Drakan (two conversations). (Chat 1)",
      trackerValue = 50
    },
    {
      id = "s8309",
      dialog = { "I'll be off to the Arboretum, then." },
      highlights = {
        { id = 27675, coords = { 3598, 3356, 0 }, kind = "npc", name = "Vanescula Drakan" }
      },
      text = "After gaining enough status in the upper tier, talk to Vanescula about entering the Arboretum. (Chat 1)",
      trackerValue = 51
    },
    {
      id = "s8310",
      dialog = { "Of course not!", "I hereby pledge fealty to you, Ranis Drakan." },
      highlights = {
        { coords = { 3622, 3365, 0 }, kind = "tile" },
        { coords = { 3622, 3364, 0 }, kind = "tile" }
      },
      info = { "Arboretum is a big temple-like building to the east", "Ranis will stop you" },
      text = "Enter the Arboretum. (Chat 1-1)",
      trackerValue = 52
    },
    {
      id = "s8313",
      highlights = {
        { coords = { 3639, 3371, 0 }, kind = "tile" },
        { coords = { 3640, 3371, 0 }, kind = "tile" },
        { coords = { 3641, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3372, 0 }, kind = "tile" },
        { coords = { 3641, 3372, 0 }, kind = "tile" },
        { coords = { 3640, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3373, 0 }, kind = "tile" },
        { coords = { 3640, 3373, 0 }, kind = "tile" },
        { coords = { 3641, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3372, 0 }, kind = "tile" },
        { coords = { 3638, 3371, 0 }, kind = "tile" },
        { coords = { 3647, 3365, 0 }, kind = "tile" },
        { coords = { 3647, 3364, 0 }, kind = "tile" }
      },
      info = { "Check the health of the tree for the orb pattern.", "Pull the lever (along the eastern edge) to start the first puzzle.", "Rotating the orbs by *clicking *the left-bottom orb of a group of four orbs.", "Match the orbs to the puzzle solution.", "When the puzzle is complete, pull the lever." },
      text = "Check health of the bloodwood tree, pull the lever and solve the first puzzle.",
      trackerValue = 53
    },
    {
      id = "s8319",
      highlights = {
        { coords = { 3639, 3371, 0 }, kind = "tile" },
        { coords = { 3640, 3371, 0 }, kind = "tile" },
        { coords = { 3641, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3372, 0 }, kind = "tile" },
        { coords = { 3641, 3372, 0 }, kind = "tile" },
        { coords = { 3640, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3373, 0 }, kind = "tile" },
        { coords = { 3640, 3373, 0 }, kind = "tile" },
        { coords = { 3641, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3372, 0 }, kind = "tile" },
        { coords = { 3638, 3371, 0 }, kind = "tile" },
        { coords = { 3647, 3365, 0 }, kind = "tile" },
        { coords = { 3647, 3364, 0 }, kind = "tile" }
      },
      text = "Check health of the bloodwood tree, pull the lever and solve the second puzzle.",
      trackerValue = 54
    },
    {
      id = "s25350",
      highlights = {
        { coords = { 3639, 3371, 0 }, kind = "tile" },
        { coords = { 3640, 3371, 0 }, kind = "tile" },
        { coords = { 3641, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3372, 0 }, kind = "tile" },
        { coords = { 3641, 3372, 0 }, kind = "tile" },
        { coords = { 3640, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3373, 0 }, kind = "tile" },
        { coords = { 3640, 3373, 0 }, kind = "tile" },
        { coords = { 3641, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3372, 0 }, kind = "tile" },
        { coords = { 3638, 3371, 0 }, kind = "tile" },
        { coords = { 3647, 3365, 0 }, kind = "tile" },
        { coords = { 3647, 3364, 0 }, kind = "tile" }
      },
      text = "Check health of the bloodwood tree, pull the lever and solve the third puzzle.",
      trackerValue = 55
    },
    {
      id = "s25351",
      highlights = {
        { coords = { 3639, 3371, 0 }, kind = "tile" },
        { coords = { 3640, 3371, 0 }, kind = "tile" },
        { coords = { 3641, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3372, 0 }, kind = "tile" },
        { coords = { 3641, 3372, 0 }, kind = "tile" },
        { coords = { 3640, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3373, 0 }, kind = "tile" },
        { coords = { 3640, 3373, 0 }, kind = "tile" },
        { coords = { 3641, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3372, 0 }, kind = "tile" },
        { coords = { 3638, 3371, 0 }, kind = "tile" },
        { coords = { 3647, 3365, 0 }, kind = "tile" },
        { coords = { 3647, 3364, 0 }, kind = "tile" }
      },
      text = "Check health of the bloodwood tree, pull the lever and solve the fourth puzzle.",
      trackerValue = 56
    },
    {
      id = "s8320",
      highlights = {
        { coords = { 3639, 3371, 0 }, kind = "tile" },
        { coords = { 3640, 3371, 0 }, kind = "tile" },
        { coords = { 3641, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3371, 0 }, kind = "tile" },
        { coords = { 3642, 3372, 0 }, kind = "tile" },
        { coords = { 3641, 3372, 0 }, kind = "tile" },
        { coords = { 3640, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3372, 0 }, kind = "tile" },
        { coords = { 3639, 3373, 0 }, kind = "tile" },
        { coords = { 3640, 3373, 0 }, kind = "tile" },
        { coords = { 3641, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3373, 0 }, kind = "tile" },
        { coords = { 3638, 3372, 0 }, kind = "tile" },
        { coords = { 3638, 3371, 0 }, kind = "tile" }
      },
      text = "Chop the tree for three blisterwood logs and a cutscene will play.",
      trackerValue = 57
    },
    {
      id = "s8321",
      dialog = { "But the vampyres will be furious! You've betrayed us!" },
      highlights = {
        { id = 27675, coords = { 3627, 3363, 0 }, kind = "npc", name = "Vanescula Drakan" }
      },
      text = "In the entrance room to the west, talk to Vanescula to be teleported to out of Darkmeyer. (Chat 1)",
      trackerValue = 58
    },
    {
      id = "s8322",
      dialog = { "Meiyerditch" },
      text = "Use the medallion to go to Meiyerditch. (Chat 3)",
      trackerValue = 59
    },
    {
      id = "s8323",
      dialog = { "I managed to get some logs from the blisterwood tree.", "We may be able to trust her, yes.", "I'd be happy to dispatch one of the Myreque's most fearsome opponents." },
      highlights = {
        { id = 22624, coords = { 3631, 9643, 0 }, kind = "npc", name = "Vertida Sefalatis" }
      },
      text = "Talk to Vertida Sefalatis. (Chat 1-1-1)",
      trackerValue = 60
    },
    {
      id = "s8324",
      highlights = {
        { id = 22624, coords = { 3631, 9643, 0 }, kind = "npc", name = "Vertida Sefalatis" }
      },
      text = "Talk to Vertida again for a bottle of holy water.",
      trackerValue = 61
    },
    {
      id = "s8325",
      dialog = { "Do you have any sickles I could use?", "That's all, thanks." },
      highlights = {
        { id = 22618, coords = { 3626, 9646, 0 }, kind = "npc", name = "Kael Forshaw" }
      },
      text = "Talk to Kael Forshaw for two silver sickles. (Chat 1-2)",
      trackerValue = 62
    },
    {
      id = "s8326",
      dialog = { "Darkmeyer" },
      info = { "This will complete the achievement On Wings Of Bling." },
      text = "Use the medallion to teleport back to Darkmeyer. (Chat 4)",
      trackerValue = 63
    },
    {
      id = "s8327",
      info = { "If you forgot to cut three logs, you can enter Arboretum without any issues and cut some more.", "Remember to set the quantity to 1 in the Build-X interface or you will you up all logs.", "Fletching the blisterwood polearm leads to the achievement Raising The Stakes." },
      text = "Craft each of the logs into a staff, a polearm, and a set of stakes.",
      trackerValue = 64
    },
    {
      id = "s8329",
      highlights = {
        { coords = { 3612, 3373, 0 }, kind = "tile" }
      },
      info = { "The bottle of holy water is required for the fights with Vanstrom Klause and Harold." },
      text = "Bank at the Darkmeyer Treasury (Bank).",
      trackerValue = 65
    },
    {
      id = "s8330",
      highlights = {
        { id = 22615, coords = { 3610, 3342, 0 }, kind = "npc", name = "Harold" },
        { coords = { 3606, 3342, 0 }, kind = "tile" },
        { coords = { 3606, 3341, 0 }, kind = "tile" }
      },
      info = { "You must throw the bottle of holy water over him to be able to kill him." },
      text = "Enter the house with Harold in it (just north-east of the captured citizens) and kill him with any weapon.",
      trackerValue = 66
    },
    {
      id = "s8337",
      highlights = {
        { id = 25887, coords = { 3618, 3343, 0 }, kind = "npc", name = "Vanstrom Klause" }
      },
      info = {
        "If you're attacking at a distance use Deflect/Protect from Magic (Protect from Magic); otherwise, Deflect/Protect from Melee.(Protect from Melee)",
        "If he shouts \"Stare into the darkness!\" run to the edge of the arena and rotate your camera away from him. Maximum 4000 damage.",
        "If he shouts \"Let the blood consume you!\" run away from the blood splodge on the floor. Maximum 6000 damage.",
        "If he shouts \"Come, fiends, and aid your master!\" kill the two easy minions that he spawns.",
        "If he throws blood bombs towards you, keep running around the room to avoid them. Maximum 4000 damage per bomb.",
        "Once he is very low health he turns into a cloud. Keep using holy water near him until he loses all health.",
        "Use Deflect/Protect from Magic (Protect from Magic) for his last phase as Vanstom can do rapid magic damage to you whilst he is dying."
      },
      text = "Enter the next room and kill Vanstrom with a blisterwood weapon of choice.",
      trackerValue = 67
    },
    {
      id = "s8344",
      info = { "It is recommended to use the Shriek attack repeatedly as soon as it recharges." },
      text = "Take control of Vanescula and kill the Bloodveld guardians.",
      trackerValue = 68
    },
    {
      id = "s8345",
      dialog = { "What happened?", "Vanstrom believed that Safalaan may be the Icyene blood." },
      highlights = {
        { id = 22624, coords = { 3631, 9643, 0 }, kind = "npc", name = "Vertida Sefalatis" }
      },
      text = "When you awaken, speak with Vertida , and watch a short cutscene. (Chat 1-1)",
      trackerValue = 69
    },
    {
      id = "s8346",
      dialog = { "Burgh de Rott", "Vanstrom is dead!" },
      highlights = {
        { id = 21675, coords = { 3492, 9630, 0 }, kind = "npc", name = "Veliaf Hurtz" }
      },
      text = "Teleport to Burgh de Rott with the medallion (Chat 2) and talk to Veliaf Hurtz. (Chat 1)",
      trackerValue = 70
    },
    { id = "s8347", text = "Quest complete!", trackerValue = 71 }
  },
  spec = "1.0"
}
