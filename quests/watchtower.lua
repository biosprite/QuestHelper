return {
  id = "watchtower",
  title = "Watchtower",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ITWATCHTOWER" },
  requirements = {
    skills = {
      { level = 15, skill = "Magic" },
      { level = 15, skill = "Thieving" },
      { boostable = true, level = 25, skill = "Agility" },
      { boostable = true, level = 14, skill = "Herblore" },
      { boostable = true, level = 40, skill = "Mining" },
    },
  },
  recommended = {
    items = {
      { id = 1540, name = "Shields/potions that mitigate dragon's fire", quantity = -1 },
    },
  },
  enemies = {
    { name = "Gorad (level 68)" },
    { name = "Able to survive blue dragons, ogres, and greater demons attacking you" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "4 Quest Points", "15250 Magic XP", "5000 x Coins", "Ability to use the Watchtower Teleport" },
  },
  sections = {
    { steps = { "talkToWizard" }, name = "Starting off" },
    {
      requirements = {
        { id = 536, name = "Dragon bones" },
        { id = 954, name = "Rope", quantity = 2 },
      },
      steps = {
        "searchBush",
        "talkToWizardAgain",
        "talkToOg",
        "useRopeOnBranch",
        "talkToGrew",
        "leaveGrewIsland",
        "enterHoleSouthOfGuTanoth",
        "killGorad",
        "talkToToban",
        "giveTobanDragonBones",
        "searchChestForTobansGold",
        "talkToOgAgain",
        "useRopeOnBranchAgain",
        "talkToGrewAgain",
        "talkToWizardWithRelic",
      },
      name = "Investigate",
    },
    {
      requirements = {
        { id = 2372, name = "Ogre relic" },
        { id = 995, name = "Coins", quantity = 20 },
        { id = 560, name = "Death rune" },
        { id = 2357, name = "Gold bar" },
        { name = "A light source" },
      },
      steps = {
        "enterGuTanoth",
        "stealRockCake",
        "talkToGuardBattlement",
        "talkToGuardWithRockCake",
        "jumpGap",
        "talkToCityGuard",
        "talkToCityGuardAgain",
      },
      name = "Enter Gu'Tanoth",
    },
    {
      requirements = {
        { id = 2357, name = "Gold bar" },
        { name = "A light source" },
        { id = 2376, name = "Skavid map" },
      },
      recommended = {
        { id = 1540, name = "Shields/potions that mitigate dragon's fire", quantity = -1 },
      },
      steps = {
        "enterScaredSkavidCave",
        "talkToScaredSkavid",
        "enterSkavid1Cave",
        "tryToGoThroughToInsaneSkavid",
        "enterInsaneSkavidCave",
        "talkToInsaneSkavid",
        "pickUp2Nightshade",
        "useNightshadeOnGuard",
      },
      name = "Learn the Skavid language",
    },
    {
      requirements = {
        { id = 91, name = "Guam potion (unf)" },
        { id = 247, name = "Jangerberries" },
        { id = 233, name = "Pestle and mortar" },
        { id = 530, name = "Bat bones" },
        { id = 2398, name = "Cave nightshade" },
        {
          name = "Any pickaxe",
          oneOf = {
            { id = 1265, name = "Bronze pickaxe" },
            { id = 1267, name = "Iron pickaxe" },
            { id = 45467, name = "Steel pickaxe" },
            { id = 45494, name = "Mithril pickaxe" },
            { id = 45521, name = "Adamant pickaxe" },
            { id = 45548, name = "Rune pickaxe" },
            { id = 15259, name = "Dragon pickaxe" },
            { id = 32646, name = "Crystal pickaxe" },
            { id = 29522, name = "Imcando pickaxe" },
            { id = 14107, name = "Sacred clay pickaxe" },
            { id = 14099, name = "Volatile clay pickaxe" },
          },
        },
      },
      steps = {
        "talkToWizardAgainEnclave",
        "useJangerberriesOnGuam",
        "grindBatBones",
        "useBonesOnPotion",
        "talkToWizardWithPotion",
        "useNightshadeOnGuardAgain",
        "usePotionOnOgre1",
        "mineRock",
        "talkToWizardWithCrystals",
        "useCrystal1",
        "pullLever",
      },
      name = "Getting the other crystals",
    },
  },
  stepDefs = {
    bringRelicUpToFirstFloor = {
      id = "bringRelicUpToFirstFloor",
      highlights = {
        { coords = { 2544, 3111, 0 }, kind = "object", name = "TOWERLADDER" },
      },
      requires = {
        { id = 2373, name = "Relic part 1" },
        { id = 2374, name = "Relic part 2" },
        { id = 2375, name = "Relic part 3" },
      },
      text = "Return to the Watchtower Wizard with the relic pieces.",
    },
    bringRelicUpToWizard = {
      id = "bringRelicUpToWizard",
      highlights = {
        { coords = { 2549, 3111, 1 }, kind = "object", name = "WATCHLADDERUP" },
      },
      requires = {
        { id = 2373, name = "Relic part 1" },
        { id = 2374, name = "Relic part 2" },
        { id = 2375, name = "Relic part 3" },
      },
      text = "Return to the Watchtower Wizard with the relic pieces.",
    },
    enterGuTanoth = {
      id = "enterGuTanoth",
      highlights = {
        { coords = { 2504, 3063, 0 }, kind = "npc", name = "OGRE_GUARD2" },
      },
      requires = {
        { id = 2372, name = "Ogre relic" },
      },
      text = "Talk to the Ogre Guard at the entrance of Gu'Tanoth and give them the ogre relic.",
    },
    enterHoleSouthOfGuTanoth = {
      id = "enterHoleSouthOfGuTanoth",
      highlights = {
        { coords = { 2500, 2990, 0 }, kind = "object", name = "TOBANCAVE" },
      },
      text = "Enter the hole south of Gu'Tanoth.",
    },
    enterInsaneSkavidCave = {
      id = "enterInsaneSkavidCave",
      dialog = { "I'll be fine without a tinderbox." },
      highlights = {
        { coords = { 2528, 3013, 0 }, kind = "object", name = "SKAVID_CAVE6" },
      },
      text = "Enter the mad skavid's cave.",
    },
    enterScaredSkavidCave = {
      id = "enterScaredSkavidCave",
      highlights = {
        { coords = { 2554, 3035, 0 }, kind = "object", name = "SKAVID_CAVE5" },
      },
      requires = {
        { id = 2376, name = "Skavid map" },
        { name = "A light source" },
      },
      text = "Enter the skavid cave entrance in east Gu'Tanoth.",
    },
    enterSkavid1Cave = {
      id = "enterSkavid1Cave",
      dialog = { "I'll be fine without a tinderbox." },
      highlights = {
        { coords = { 2554, 3053, 0 }, kind = "object", name = "SKAVID_CAVE4" },
      },
      requires = {
        { id = 2376, name = "Skavid map" },
        { name = "A light source" },
      },
      substeps = {
        { id = "enterSkavid2Cave" },
        { id = "enterSkavid3Cave" },
        { id = "enterSkavid4Cave" },
        { id = "talkToSkavid1" },
        { id = "talkToSkavid2" },
        { id = "talkToSkavid3" },
        { id = "talkToSkavid4" },
        { id = "leaveSkavid1" },
        { id = "leaveSkavid2" },
        { id = "leaveSkavid3" },
        { id = "leaveSkavid4" },
        { id = "leaveScaredSkavidRoom" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    enterSkavid2Cave = {
      id = "enterSkavid2Cave",
      dialog = { "I'll be fine without a tinderbox." },
      highlights = {
        { coords = { 2541, 3053, 0 }, kind = "object", name = "SKAVID_CAVE3" },
      },
      requires = {
        { id = 2376, name = "Skavid map" },
        { name = "A light source" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    enterSkavid3Cave = {
      id = "enterSkavid3Cave",
      dialog = { "I'll be fine without a tinderbox." },
      highlights = {
        { coords = { 2524, 3069, 0 }, kind = "object", name = "SKAVID_CAVE2" },
      },
      requires = {
        { id = 2376, name = "Skavid map" },
        { name = "A light source" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    enterSkavid4Cave = {
      id = "enterSkavid4Cave",
      dialog = { "I'll be fine without a tinderbox." },
      highlights = {
        { coords = { 2561, 3024, 0 }, kind = "object", name = "SKAVID_CAVE1" },
      },
      requires = {
        { id = 2376, name = "Skavid map" },
        { name = "A light source" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    giveTobanDragonBones = {
      id = "giveTobanDragonBones",
      highlights = {
        { coords = { 2574, 3027, 0 }, kind = "npc", name = "TOBAN" },
      },
      requires = {
        { id = 536, name = "Dragon bones" },
      },
      text = "Give Toban some dragon bones on the island east of Gu'Tanoth.",
    },
    goBackUpToFirstFloor = {
      id = "goBackUpToFirstFloor",
      highlights = {
        { coords = { 2544, 3111, 0 }, kind = "object", name = "TOWERLADDER" },
      },
      requires = {
        { id = 2384, name = "Fingernails" },
      },
      text = "Return to the Watchtower Wizard with the fingernails.",
    },
    goBackUpToFirstFloorAfterEnclave = {
      id = "goBackUpToFirstFloorAfterEnclave",
      highlights = {
        { coords = { 2544, 3111, 0 }, kind = "object", name = "TOWERLADDER" },
      },
      text = "Return to the Watchtower Wizard.",
    },
    goBackUpToWizard = {
      id = "goBackUpToWizard",
      highlights = {
        { coords = { 2549, 3111, 1 }, kind = "object", name = "WATCHLADDERUP" },
      },
      requires = {
        { id = 2384, name = "Fingernails" },
      },
      text = "Return to the Watchtower Wizard with the fingernails.",
    },
    goBackUpToWizardAfterEnclave = {
      id = "goBackUpToWizardAfterEnclave",
      highlights = {
        { coords = { 2549, 3111, 1 }, kind = "object", name = "WATCHLADDERUP" },
      },
      text = "Return to the Watchtower Wizard.",
    },
    goDownFromFirstFloor = {
      id = "goDownFromFirstFloor",
      highlights = {
        { coords = { 2544, 3111, 1 }, kind = "object", name = "QIP_WATCHTOWER_LADDER_TOP" },
      },
      text = "Search the bushes north of the Watchtower.",
    },
    goDownFromWizard = {
      id = "goDownFromWizard",
      highlights = {
        { coords = { 2549, 3111, 2 }, kind = "object", name = "WATCHLADDERDOWN" },
      },
      text = "Search the bushes north of the Watchtower.",
    },
    goUpLadderToWizard = {
      id = "goUpLadderToWizard",
      highlights = {
        { coords = { 2549, 3111, 1 }, kind = "object", name = "WATCHLADDERUP" },
      },
      text = "Go to the top floor of the Watchtower north of Yanille and talk to the Watchtower Wizard.",
    },
    goUpToFirstFloorWithCrystals = {
      id = "goUpToFirstFloorWithCrystals",
      highlights = {
        { coords = { 2544, 3111, 0 }, kind = "object", name = "TOWERLADDER" },
      },
      requires = {
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
      },
      text = "Return to the Watchtower Wizard with the crystals.",
    },
    goUpToFirstFloorWithPotion = {
      id = "goUpToFirstFloorWithPotion",
      highlights = {
        { coords = { 2544, 3111, 0 }, kind = "object", name = "TOWERLADDER" },
      },
      requires = {
        { name = "Potion" },
      },
      text = "Return to the Watchtower Wizard with the potion.",
    },
    goUpToWizardWithCrystals = {
      id = "goUpToWizardWithCrystals",
      highlights = {
        { coords = { 2549, 3111, 1 }, kind = "object", name = "WATCHLADDERUP" },
      },
      requires = {
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
      },
      text = "Return to the Watchtower Wizard with the crystals.",
    },
    goUpToWizardWithPotion = {
      id = "goUpToWizardWithPotion",
      highlights = {
        { coords = { 2549, 3111, 1 }, kind = "object", name = "WATCHLADDERUP" },
      },
      requires = {
        { name = "Potion" },
      },
      text = "Return to the Watchtower Wizard with the potion.",
    },
    goUpTrellis = {
      id = "goUpTrellis",
      highlights = {
        { coords = { 2548, 3119, 0 }, kind = "object", name = "QIP_WATCHTOWER_TRELLIS_BASE" },
      },
      text = "Go to the top floor of the Watchtower north of Yanille and talk to the Watchtower Wizard.",
    },
    grindBatBones = {
      id = "grindBatBones",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 530, name = "Bat bones" },
      },
      text = "Use a pestle and mortar on some bat bones.",
    },
    jumpGap = {
      id = "jumpGap",
      dialog = { "Okay, I'll pay it." },
      highlights = {
        { coords = { 2530, 3026, 0 }, kind = "object", name = "TANOTHJUMP1" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 20 },
      },
      text = "Jump over the broken bridge.",
    },
    killGorad = {
      id = "killGorad",
      highlights = {
        { coords = { 2578, 3022, 0 }, kind = "npc", name = "GORAD" },
      },
      text = "Kill Gorad and pick up his tooth.",
    },
    leaveEnclave = {
      id = "leaveEnclave",
      highlights = {
        { coords = { 2600, 9469, 0 }, kind = "object", name = "ENCLAVECAVE" },
      },
      text = "Leave the enclave and return to the Watchtower Wizard.",
    },
    leaveEnclaveWithCrystals = {
      id = "leaveEnclaveWithCrystals",
      highlights = {
        { coords = { 2600, 9469, 0 }, kind = "object", name = "ENCLAVECAVE" },
      },
      requires = {
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
      },
      text = "Leave the enclave and return to the Watchtower Wizard with the crystals.",
    },
    leaveGrewIsland = {
      id = "leaveGrewIsland",
      highlights = {
        { coords = { 2511, 3093, 0 }, kind = "object", name = "TREE_ROPESWING3" },
      },
      text = "Leave Grew's island.",
    },
    leaveMadSkavid = {
      id = "leaveMadSkavid",
      highlights = {
        { coords = { 2521, 9411, 0 }, kind = "object", name = "CAVE6EXIT" },
      },
      text = "Leave the mad skavid's cave.",
    },
    leaveScaredSkavidRoom = {
      id = "leaveScaredSkavidRoom",
      highlights = {
        { coords = { 2504, 9442, 0 }, kind = "object", name = "CAVE5EXIT" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    leaveSkavid1 = {
      id = "leaveSkavid1",
      highlights = {
        { coords = { 2497, 9451, 0 }, kind = "object", name = "CAVE4EXIT" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    leaveSkavid2 = {
      id = "leaveSkavid2",
      highlights = {
        { coords = { 2518, 9456, 0 }, kind = "object", name = "CAVE3EXIT" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    leaveSkavid3 = {
      id = "leaveSkavid3",
      highlights = {
        { coords = { 2532, 9470, 0 }, kind = "object", name = "CAVE2EXIT" },
      },
      text = "Talk to four other skavids in their caves.",
    },
    leaveSkavid4 = {
      id = "leaveSkavid4",
      highlights = {
        { coords = { 2497, 9418, 0 }, kind = "object", name = "CAVE1EXIT" },
      },
      text = "Go talk to the mad skavid.",
    },
    mineRock = {
      id = "mineRock",
      highlights = {
        { coords = { 2591, 9450, 0 }, kind = "object", name = "ROCK_OF_DALGROTH" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine the Rock of Dalgorth in the enclave.",
    },
    pickUp2Nightshade = {
      id = "pickUp2Nightshade",
      highlights = {
        { coords = { 2528, 9415, 0 }, kind = "tile" },
      },
      requires = {
        { id = 2398, name = "Cave nightshade", quantity = 2 },
      },
      text = "Pick up 2 cave nightshade. You can world hop to get a second one.",
    },
    pullLever = {
      id = "pullLever",
      highlights = {
        { coords = { 2543, 3115, 2 }, kind = "object", name = "WATCHLEVERUP" },
      },
      text = "Pull the lever to finish the quest.",
    },
    searchBush = {
      id = "searchBush",
      highlights = {
        { coords = { 2544, 3134, 0 }, kind = "object", name = "WATCHTOWERBUSHNAIL" },
      },
      substeps = {
        { id = "goDownFromWizard" },
        { id = "goDownFromFirstFloor" },
      },
      text = "Search the bushes north of the Watchtower.",
    },
    searchChestForTobansGold = {
      id = "searchChestForTobansGold",
      highlights = {
        { coords = { 2575, 3031, 0 }, kind = "object", name = "TOBANCHEST" },
      },
      requires = {
        { id = 2378, name = "Toban's key" },
      },
      text = "Open the chest on the island east of Gu'Tanoth using Toban's Key.",
    },
    stealRockCake = {
      id = "stealRockCake",
      highlights = {
        { coords = { 2514, 3036, 0 }, kind = "object", name = "ROCKCOUNTER_WITHCAKES" },
      },
      text = "Steal a rock cake from Gu'Tanoth's market.",
    },
    talkToCityGuard = {
      id = "talkToCityGuard",
      dialog = { "I seek passage into the skavid caves." },
      highlights = {
        { coords = { 2543, 3032, 0 }, kind = "npc", name = "CITY_GUARD" },
      },
      text = "Talk to the City Guard.",
    },
    talkToCityGuardAgain = {
      id = "talkToCityGuardAgain",
      highlights = {
        { coords = { 2543, 3032, 0 }, kind = "npc", name = "CITY_GUARD" },
      },
      requires = {
        { id = 560, name = "Death rune" },
      },
      text = "Talk to the City Guard again.",
    },
    talkToGrew = {
      id = "talkToGrew",
      dialog = { "Don't eat me; I can help you." },
      highlights = {
        { coords = { 2511, 3086, 0 }, kind = "npc", name = "GREW" },
      },
      text = "Talk to Grew on the island west of Yanille.",
    },
    talkToGrewAgain = {
      id = "talkToGrewAgain",
      highlights = {
        { coords = { 2511, 3086, 0 }, kind = "npc", name = "GREW" },
      },
      requires = {
        { id = 2377, name = "Ogre tooth" },
      },
      text = "Return to Grew with Gorad's teeth on the island west of Yanille.",
    },
    talkToGuardBattlement = {
      id = "talkToGuardBattlement",
      dialog = { "But I am a friend to ogres..." },
      highlights = {
        { coords = { 2503, 3012, 0 }, kind = "npc", name = "OGRE_GUARD3" },
      },
      text = "Talk to an Ogre Guard next to the battelement.",
    },
    talkToGuardWithRockCake = {
      id = "talkToGuardWithRockCake",
      highlights = {
        { coords = { 2507, 3012, 0 }, kind = "object", name = "OGRE_GUARD3" },
      },
      requires = {
        { id = 2379, name = "Rock cake" },
      },
      text = "Attempt to cross the battlement again with a rock cake.",
    },
    talkToInsaneSkavid = {
      id = "talkToInsaneSkavid",
      highlights = {
        { coords = { 2526, 9413, 0 }, kind = "npc", name = "MAD_SKAVID" },
      },
      text = "Talk to the mad skavid.",
    },
    talkToOg = {
      id = "talkToOg",
      dialog = { "I seek entrance to the city of ogres." },
      highlights = {
        { coords = { 2506, 3115, 0 }, kind = "npc", name = "OG" },
      },
      text = "Talk to Og north west of Yanille.",
    },
    talkToOgAgain = {
      id = "talkToOgAgain",
      highlights = {
        { coords = { 2506, 3115, 0 }, kind = "npc", name = "OG" },
      },
      requires = {
        { id = 2393, name = "Toban's gold" },
      },
      text = "Return to Og with his stolen gold north west of Yanille.",
    },
    talkToScaredSkavid = {
      id = "talkToScaredSkavid",
      dialog = { "Okay, okay, I'm not going to hurt you." },
      highlights = {
        { coords = { 2502, 9433, 0 }, kind = "npc", name = "SCARED_SKAVID" },
      },
      text = "Talk to the scared skavid.",
    },
    talkToSkavid1 = {
      id = "talkToSkavid1",
      dialog = { "Cur." },
      highlights = {
        { coords = { 2503, 9449, 0 }, kind = "npc", name = "SKAVIDTALKER3" },
      },
      text = "Talk to the skavid.",
    },
    talkToSkavid2 = {
      id = "talkToSkavid2",
      dialog = { "Ar." },
      highlights = {
        { coords = { 2516, 9451, 0 }, kind = "npc", name = "SKAVIDTALKER2" },
      },
      text = "Talk to the skavid.",
    },
    talkToSkavid3 = {
      id = "talkToSkavid3",
      dialog = { "Ig." },
      highlights = {
        { coords = { 2531, 9465, 0 }, kind = "npc", name = "SKAVIDTALKER1" },
      },
      text = "Talk to the skavid.",
    },
    talkToSkavid4 = {
      id = "talkToSkavid4",
      dialog = { "Nod." },
      highlights = {
        { coords = { 2503, 9449, 0 }, kind = "npc", name = "SKAVIDTALKER4" },
      },
      text = "Talk to the skavid.",
    },
    talkToToban = {
      id = "talkToToban",
      dialog = { "I seek entrance to the city of ogres.", "I could do something for you..." },
      highlights = {
        { coords = { 2574, 3027, 0 }, kind = "npc", name = "TOBAN" },
      },
      text = "Talk to Toban on the island east of Gu'Tanoth.",
    },
    talkToWizard = {
      id = "talkToWizard",
      dialog = { "What's the matter?", "So how come the spell doesn't work?", "Can I be of help?" },
      highlights = {
        { coords = { 2546, 3114, 2 }, kind = "npc", name = "WATCHTOWER_WIZARD" },
      },
      substeps = {
        { id = "goUpTrellis" },
        { id = "goUpLadderToWizard" },
      },
      text = "Go to the top floor of the Watchtower north of Yanille and talk to the Watchtower Wizard.",
    },
    talkToWizardAgain = {
      id = "talkToWizardAgain",
      dialog = { "What do you suggest I do?", "So what do I do?" },
      highlights = {
        { coords = { 2546, 3114, 2 }, kind = "npc", name = "WATCHTOWER_WIZARD" },
      },
      requires = {
        { id = 2384, name = "Fingernails" },
      },
      substeps = {
        { id = "goBackUpToFirstFloor" },
        { id = "goBackUpToWizard" },
      },
      text = "Return to the Watchtower Wizard with the fingernails.",
    },
    talkToWizardAgainEnclave = {
      id = "talkToWizardAgainEnclave",
      highlights = {
        { coords = { 2546, 3114, 2 }, kind = "npc", name = "WATCHTOWER_WIZARD" },
      },
      substeps = {
        { id = "leaveEnclave" },
        { id = "goBackUpToFirstFloorAfterEnclave" },
        { id = "goBackUpToWizardAfterEnclave" },
      },
      text = "Return to the Watchtower Wizard.",
    },
    talkToWizardWithCrystals = {
      id = "talkToWizardWithCrystals",
      highlights = {
        { coords = { 2546, 3114, 2 }, kind = "npc", name = "WATCHTOWER_WIZARD" },
      },
      requires = {
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
        { name = "Crystal" },
      },
      substeps = {
        { id = "leaveEnclaveWithCrystals" },
        { id = "goUpToFirstFloorWithCrystals" },
        { id = "goUpToWizardWithCrystals" },
      },
      text = "Return to the Watchtower Wizard with the crystals.",
    },
    talkToWizardWithPotion = {
      id = "talkToWizardWithPotion",
      highlights = {
        { coords = { 2546, 3114, 2 }, kind = "npc", name = "WATCHTOWER_WIZARD" },
      },
      requires = {
        { name = "Potion" },
      },
      substeps = {
        { id = "goUpToFirstFloorWithPotion" },
        { id = "goUpToWizardWithPotion" },
      },
      text = "Return to the Watchtower Wizard with the potion.",
    },
    talkToWizardWithRelic = {
      id = "talkToWizardWithRelic",
      highlights = {
        { coords = { 2546, 3114, 2 }, kind = "npc", name = "WATCHTOWER_WIZARD" },
      },
      requires = {
        { id = 2373, name = "Relic part 1" },
        { id = 2374, name = "Relic part 2" },
        { id = 2375, name = "Relic part 3" },
      },
      substeps = {
        { id = "bringRelicUpToWizard" },
        { id = "bringRelicUpToFirstFloor" },
      },
      text = "Return to the Watchtower Wizard with the relic pieces.",
    },
    tryToGoThroughToInsaneSkavid = {
      id = "tryToGoThroughToInsaneSkavid",
      highlights = {
        { coords = { 2550, 3028, 0 }, kind = "object", name = "OGREGUARDGATE1" },
      },
      requires = {
        { id = 2357, name = "Gold bar" },
      },
      text = "Try to go through the gate to the south east cave of Gu'Tanoth. Give the guard a gold bar and go through.",
    },
    useBonesOnPotion = {
      id = "useBonesOnPotion",
      requires = {
        { id = 2391, name = "Ground bat bones" },
        { id = 229, name = "Vial" },
      },
      text = "Use the ground bat bones on the potion",
    },
    useCrystal1 = {
      id = "useCrystal1",
      highlights = {
        {
          coords = { 2545, 3113, 2 },
          kind = "object",
          name = "QIP_WATCHTOWER_PILLAR_NOCRYSTAL_MULTI_YELLOW",
        },
      },
      requires = {
        { name = "Crystal" },
      },
      substeps = {
        { id = "useCrystal2" },
        { id = "useCrystal3" },
        { id = "useCrystal4" },
      },
      text = "Use the crystals on the pillars.",
    },
    useCrystal2 = {
      id = "useCrystal2",
      highlights = {
        {
          coords = { 2548, 3116, 2 },
          kind = "object",
          name = "QIP_WATCHTOWER_PILLAR_NOCRYSTAL_MULTI_MAGENTA",
        },
      },
      requires = {
        { name = "Crystal" },
      },
      text = "Use the crystals on the pillars.",
    },
    useCrystal3 = {
      id = "useCrystal3",
      highlights = {
        {
          coords = { 2545, 3116, 2 },
          kind = "object",
          name = "QIP_WATCHTOWER_PILLAR_NOCRYSTAL_MULTI_CYAN",
        },
      },
      requires = {
        { name = "Crystal" },
      },
      text = "Use the crystals on the pillars.",
    },
    useCrystal4 = {
      id = "useCrystal4",
      highlights = {
        {
          coords = { 2548, 3113, 2 },
          kind = "object",
          name = "QIP_WATCHTOWER_PILLAR_NOCRYSTAL_MULTI_WHITE",
        },
      },
      requires = {
        { name = "Crystal" },
      },
      text = "Use the crystals on the pillars.",
    },
    useJangerberriesOnGuam = {
      id = "useJangerberriesOnGuam",
      requires = {
        { id = 91, name = "Guam potion (unf)" },
        { id = 247, name = "Jangerberries" },
      },
      text = "Use some jangerberries on a guam potion (unf)",
    },
    useNightshadeOnGuard = {
      id = "useNightshadeOnGuard",
      highlights = {
        { coords = { 2507, 3036, 0 }, kind = "npc", name = "ENCLAVE_GUARD" },
      },
      requires = {
        { id = 2398, name = "Cave nightshade" },
      },
      substeps = {
        { id = "leaveMadSkavid" },
      },
      text = "Use a nightshade on an Enclave Guard in the Gu'Tanoth market.",
    },
    useNightshadeOnGuardAgain = {
      id = "useNightshadeOnGuardAgain",
      highlights = {
        { coords = { 2507, 3036, 0 }, kind = "npc", name = "ENCLAVE_GUARD" },
      },
      requires = {
        { id = 2398, name = "Cave nightshade" },
        { id = 2395, name = "Magic ogre potion" },
        { name = "Any pickaxe" },
      },
      text = "Use a nightshade on an Enclave Guard in the Gu'Tanoth market to enter the enclave again.",
    },
    usePotionOnOgre1 = {
      id = "usePotionOnOgre1",
      highlights = {
        { coords = { 2590, 9438, 0 }, kind = "npc", name = "QIP_WATCHTOWER_OGRE_SHAMAN_01_NORMAL" },
      },
      requires = {
        { id = 2395, name = "Magic ogre potion" },
      },
      substeps = {
        { id = "usePotionOnOgre2" },
        { id = "usePotionOnOgre3" },
        { id = "usePotionOnOgre4" },
        { id = "usePotionOnOgre5" },
        { id = "usePotionOnOgre6" },
      },
      text = "Use the magic ogre potion on all the ogre shamans.",
    },
    usePotionOnOgre2 = {
      id = "usePotionOnOgre2",
      highlights = {
        { coords = { 2579, 9436, 0 }, kind = "npc", name = "QIP_WATCHTOWER_OGRE_SHAMAN_02_NORMAL" },
      },
      requires = {
        { id = 2395, name = "Magic ogre potion" },
      },
      text = "Use the magic ogre potion on all the ogre shamans.",
    },
    usePotionOnOgre3 = {
      id = "usePotionOnOgre3",
      highlights = {
        { coords = { 2578, 9450, 0 }, kind = "npc", name = "QIP_WATCHTOWER_OGRE_SHAMAN_03_NORMAL" },
      },
      requires = {
        { id = 2395, name = "Magic ogre potion" },
      },
      text = "Use the magic ogre potion on all the ogre shamans.",
    },
    usePotionOnOgre4 = {
      id = "usePotionOnOgre4",
      highlights = {
        { coords = { 2600, 9461, 0 }, kind = "npc", name = "QIP_WATCHTOWER_OGRE_SHAMAN_04_NORMAL" },
      },
      requires = {
        { id = 2395, name = "Magic ogre potion" },
      },
      text = "Use the magic ogre potion on all the ogre shamans.",
    },
    usePotionOnOgre5 = {
      id = "usePotionOnOgre5",
      highlights = {
        { coords = { 2608, 9450, 0 }, kind = "npc", name = "QIP_WATCHTOWER_OGRE_SHAMAN_05_NORMAL" },
      },
      requires = {
        { id = 2395, name = "Magic ogre potion" },
      },
      text = "Use the magic ogre potion on all the ogre shamans.",
    },
    usePotionOnOgre6 = {
      id = "usePotionOnOgre6",
      highlights = {
        { coords = { 2610, 9435, 0 }, kind = "npc", name = "QIP_WATCHTOWER_OGRE_SHAMAN_06_NORMAL" },
      },
      requires = {
        { id = 2395, name = "Magic ogre potion" },
      },
      text = "Use the magic ogre potion on all the ogre shamans.",
    },
    useRopeOnBranch = {
      id = "useRopeOnBranch",
      highlights = {
        { coords = { 2502, 3087, 0 }, kind = "object", name = "TREE_ROPESWING4_NOROPE" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use your rope on a branch to swing to the island west of Yanille.",
    },
    useRopeOnBranchAgain = {
      id = "useRopeOnBranchAgain",
      highlights = {
        { coords = { 2502, 3087, 0 }, kind = "object", name = "TREE_ROPESWING4_NOROPE" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Return to Grew with Gorad's teeth on the island west of Yanille.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToWizard",
          when = {
            { box = { 2543, 3111, 2550, 3118, 2 } },
          },
        },
        {
          id = "goUpLadderToWizard",
          when = {
            { box = { 2543, 3111, 2550, 3118, 1 } },
          },
        },
        { id = "goUpTrellis", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToWizardAgain",
          when = {
            {
              all = {
                { has = 2384 },
                { box = { 2543, 3111, 2550, 3118, 2 } },
              },
            },
          },
        },
        {
          id = "goBackUpToWizard",
          when = {
            {
              all = {
                { has = 2384 },
                { box = { 2543, 3111, 2550, 3118, 1 } },
              },
            },
          },
        },
        {
          id = "goBackUpToFirstFloor",
          when = {
            { has = 2384 },
          },
        },
        {
          id = "goDownFromWizard",
          when = {
            { box = { 2543, 3111, 2550, 3118, 2 } },
          },
        },
        {
          id = "goDownFromFirstFloor",
          when = {
            { box = { 2543, 3111, 2550, 3118, 1 } },
          },
        },
        { id = "searchBush", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          id = "talkToWizardWithRelic",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2373 },
                    { widget = { "i returned og's stolen gold." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2374 },
                    { widget = { "i knocked out one of gorad's teeth and gave it to grew." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2375 },
                    { widget = { "i gave the dragon bones to toban." } },
                  },
                  once = true,
                },
                { box = { 2543, 3111, 2550, 3118, 2 } },
              },
            },
          },
        },
        {
          id = "bringRelicUpToWizard",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2373 },
                    { widget = { "i returned og's stolen gold." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2374 },
                    { widget = { "i knocked out one of gorad's teeth and gave it to grew." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2375 },
                    { widget = { "i gave the dragon bones to toban." } },
                  },
                  once = true,
                },
                { box = { 2543, 3111, 2550, 3118, 1 } },
              },
            },
          },
        },
        {
          id = "bringRelicUpToFirstFloor",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2373 },
                    { widget = { "i returned og's stolen gold." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2374 },
                    { widget = { "i knocked out one of gorad's teeth and gave it to grew." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2375 },
                    { widget = { "i gave the dragon bones to toban." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToGrewAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2373 },
                    { widget = { "i returned og's stolen gold." } },
                  },
                  once = true,
                },
                {
                  all = {
                    { has = 2377 },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2375 },
                    { widget = { "i gave the dragon bones to toban." } },
                  },
                  once = true,
                },
                { box = { 2504, 3078, 2520, 3092, 0 } },
              },
            },
          },
        },
        {
          id = "useRopeOnBranchAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 2373 },
                    { widget = { "i returned og's stolen gold." } },
                  },
                  once = true,
                },
                {
                  all = {
                    { has = 2377 },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2375 },
                    { widget = { "i gave the dragon bones to toban." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToOgAgain",
          when = {
            {
              all = {
                {
                  all = {
                    { has = 2393 },
                  },
                  once = true,
                },
                {
                  all = {
                    { has = 2377 },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2375 },
                    { widget = { "i gave the dragon bones to toban." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "searchChestForTobansGold",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Here is a key to the chest it's in.", "Where my gold from dat dirty Toban?" } },
                    { widget = { "og wants me to", "i have og's stolen gold" } },
                    {
                      all = {
                        { has = 2378 },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                { box = { 2569, 3021, 2582, 3038, 0 } },
                {
                  all = {
                    { has = 2377 },
                  },
                  once = true,
                },
                {
                  any = {
                    { has = 2375 },
                    { widget = { "i gave the dragon bones to toban." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "giveTobanDragonBones",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Here is a key to the chest it's in.", "Where my gold from dat dirty Toban?" } },
                    { widget = { "og wants me to", "i have og's stolen gold" } },
                    {
                      all = {
                        { has = 2378 },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                { box = { 2569, 3021, 2582, 3038, 0 } },
                {
                  all = {
                    { has = 2377 },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = { "Prove to me your might", "Hahaha! Small t'ing returns." } },
                    { widget = { "toban wants me to give him", "i have the dragon bones" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToToban",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Here is a key to the chest it's in.", "Where my gold from dat dirty Toban?" } },
                    { widget = { "og wants me to", "i have og's stolen gold" } },
                    {
                      all = {
                        { has = 2378 },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                { box = { 2569, 3021, 2582, 3038, 0 } },
                {
                  all = {
                    { has = 2377 },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "killGorad",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Here is a key to the chest it's in.", "Where my gold from dat dirty Toban?" } },
                    { widget = { "og wants me to", "i have og's stolen gold" } },
                    {
                      all = {
                        { has = 2378 },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                { box = { 2569, 3021, 2582, 3038, 0 } },
              },
            },
          },
        },
        {
          id = "leaveGrewIsland",
          when = {
            {
              all = {
                { box = { 2504, 3078, 2520, 3092, 0 } },
                {
                  any = {
                    { dialog = { "The morsel is back.", "Heheheheh!" } },
                    { widget = { "grew wants me to give him", "i have one of gorad's teeth" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "enterHoleSouthOfGuTanoth",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "In the meantime, I'll throw those fingernails out for you." },
                    { widget = { "deal with the tribal ogres." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = { "Here is a key to the chest it's in.", "Where my gold from dat dirty Toban?" } },
                    { widget = { "og wants me to", "i have og's stolen gold" } },
                    {
                      all = {
                        { has = 2378 },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = { "The morsel is back.", "Heheheheh!" } },
                    { widget = { "grew wants me to give him", "i have one of gorad's teeth" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToGrew",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "In the meantime, I'll throw those fingernails out for you." },
                    { widget = { "deal with the tribal ogres." } },
                  },
                  once = true,
                },
                { box = { 2504, 3078, 2520, 3092, 0 } },
              },
            },
          },
        },
        {
          id = "useRopeOnBranch",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "In the meantime, I'll throw those fingernails out for you." },
                    { widget = { "deal with the tribal ogres." } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = { "Here is a key to the chest it's in.", "Where my gold from dat dirty Toban?" } },
                    { widget = { "og wants me to", "i have og's stolen gold" } },
                    {
                      all = {
                        { has = 2378 },
                      },
                      once = true,
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToOg",
          when = {
            {
              any = {
                { dialog = "In the meantime, I'll throw those fingernails out for you." },
                { widget = { "deal with the tribal ogres." } },
              },
              once = true,
            },
          },
        },
        { text = "Please open the Watchtower quest journal to sync your state.", when = {} },
      },
      trackerValue = 2,
    },
    { id = "enterGuTanoth", trackerValue = 3 },
    {
      rules = {
        {
          id = "talkToCityGuardAgain",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_PUZZLE_CHAT" },
                { box = { 2526, 3027, 2545, 3036, 0 } },
              },
            },
          },
        },
        {
          id = "talkToCityGuard",
          when = {
            { box = { 2526, 3027, 2545, 3036, 0 } },
          },
        },
        {
          id = "jumpGap",
          when = {
            {
              any = {
                { dialog = "This time we will let it go." },
                { dialog = "Well, well, look at this." },
                { widget = { "i gave the north-east guard a rock cake." } },
                { box = { 2507, 3004, 2532, 3026, 0 } },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToGuardWithRockCake",
          when = {
            {
              all = {
                { has = 2379 },
                { eq = 1, varbit = "WATCHTOWER_GATE_CHAT_3" },
              },
            },
          },
        },
        {
          id = "talkToGuardBattlement",
          when = {
            { has = 2379 },
          },
        },
        { id = "stealRockCake", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "talkToCityGuardAgain",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_PUZZLE_CHAT" },
                { box = { 2526, 3027, 2545, 3036, 0 } },
              },
            },
          },
        },
        {
          id = "talkToCityGuard",
          when = {
            { box = { 2526, 3027, 2545, 3036, 0 } },
          },
        },
        {
          id = "jumpGap",
          when = {
            {
              any = {
                { dialog = "This time we will let it go." },
                { dialog = "Well, well, look at this." },
                { widget = { "i gave the north-east guard a rock cake." } },
                { box = { 2507, 3004, 2532, 3026, 0 } },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToGuardWithRockCake",
          when = {
            {
              all = {
                { has = 2379 },
                { eq = 1, varbit = "WATCHTOWER_GATE_CHAT_3" },
              },
            },
          },
        },
        {
          id = "talkToGuardBattlement",
          when = {
            { has = 2379 },
          },
        },
        { id = "stealRockCake", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "talkToInsaneSkavid",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'cur bidith'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor nod'" } },
                  },
                  once = true,
                },
                { box = { 2522, 9410, 2530, 9415, 0 } },
              },
            },
          },
        },
        {
          id = "enterInsaneSkavidCave",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'cur bidith'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor nod'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { box = { 2546, 3011, 2553, 3027, 0 } },
                    { box = { 2529, 3011, 2545, 3015, 0 } },
                  },
                },
              },
            },
          },
        },
        {
          id = "tryToGoThroughToInsaneSkavid",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'cur bidith'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor nod'" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "leaveSkavid4",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'cur bidith'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor nod'" } },
                  },
                  once = true,
                },
                { box = { 2498, 9410, 2505, 9420, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSkavid4",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'cur bidith'" } },
                  },
                  once = true,
                },
                { box = { 2498, 9410, 2505, 9420, 0 } },
              },
            },
          },
        },
        {
          id = "leaveSkavid3",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'cur bidith'" } },
                  },
                  once = true,
                },
                { box = { 2528, 9461, 2535, 9469, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSkavid3",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                { box = { 2528, 9461, 2535, 9469, 0 } },
              },
            },
          },
        },
        {
          id = "leaveSkavid2",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                { box = { 2512, 9446, 2522, 9455, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSkavid2",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                { box = { 2512, 9446, 2522, 9455, 0 } },
              },
            },
          },
        },
        {
          id = "leaveSkavid1",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                { box = { 2498, 9445, 2509, 9453, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSkavid1",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                { box = { 2498, 9445, 2509, 9453, 0 } },
              },
            },
          },
        },
        {
          id = "leaveScaredSkavidRoom",
          when = {
            {
              all = {
                { box = { 2498, 9424, 2510, 9441, 0 } },
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "enterSkavid4Cave",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'cur bidith'" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "enterSkavid3Cave",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'gor cur'" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "enterSkavid2Cave",
          when = {
            {
              all = {
                {
                  any = {
                    { dialog = { "Master, how are you doing", "Those will gets you started." } },
                    { widget = { "ar, nod, gor, ig, cur" } },
                  },
                  once = true,
                },
                {
                  any = {
                    { dialog = "" },
                    { widget = { "'bidith tanath'" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "enterSkavid1Cave",
          when = {
            {
              any = {
                { dialog = { "Master, how are you doing", "Those will gets you started." } },
                { widget = { "ar, nod, gor, ig, cur" } },
              },
              once = true,
            },
          },
        },
        {
          id = "talkToScaredSkavid",
          when = {
            { box = { 2498, 9424, 2510, 9441, 0 } },
          },
        },
        { id = "enterScaredSkavidCave", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToWizardAgainEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
                { box = { 2543, 3111, 2550, 3118, 2 } },
              },
            },
          },
        },
        {
          id = "goBackUpToWizardAfterEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
                { box = { 2543, 3111, 2550, 3118, 1 } },
              },
            },
          },
        },
        {
          id = "leaveEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
                { box = { 2563, 9408, 2621, 9470, 0 } },
              },
            },
          },
        },
        {
          id = "goBackUpToFirstFloorAfterEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
              },
            },
          },
        },
        {
          id = "leaveMadSkavid",
          when = {
            {
              all = {
                { box = { 2522, 9410, 2530, 9415, 0 } },
                { has = 2398, quantity = 2 },
              },
            },
          },
        },
        {
          id = "pickUp2Nightshade",
          when = {
            { box = { 2522, 9410, 2530, 9415, 0 } },
          },
        },
        { id = "useNightshadeOnGuard", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "talkToWizardAgainEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
                { box = { 2543, 3111, 2550, 3118, 2 } },
              },
            },
          },
        },
        {
          id = "goBackUpToWizardAfterEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
                { box = { 2543, 3111, 2550, 3118, 1 } },
              },
            },
          },
        },
        {
          id = "leaveEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
                { box = { 2563, 9408, 2621, 9470, 0 } },
              },
            },
          },
        },
        {
          id = "goBackUpToFirstFloorAfterEnclave",
          when = {
            {
              all = {
                { eq = 1, varbit = "WATCHTOWER_NIGHTSHADE_USED" },
              },
            },
          },
        },
        {
          id = "leaveMadSkavid",
          when = {
            {
              all = {
                { box = { 2522, 9410, 2530, 9415, 0 } },
                { has = 2398, quantity = 2 },
              },
            },
          },
        },
        {
          id = "pickUp2Nightshade",
          when = {
            { box = { 2522, 9410, 2530, 9415, 0 } },
          },
        },
        { id = "useNightshadeOnGuard", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "talkToWizardWithPotion",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2543, 3111, 2550, 3118, 2 } },
              },
            },
          },
        },
        {
          id = "goUpToWizardWithPotion",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 2543, 3111, 2550, 3118, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToFirstFloorWithPotion",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "useBonesOnPotion",
          when = {
            {
              all = {
                { has = 229 },
                { has = 2391 },
              },
            },
          },
        },
        {
          id = "grindBatBones",
          when = {
            { has = 229 },
          },
        },
        { id = "useJangerberriesOnGuam", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          id = "talkToWizardWithCrystals",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_ROCK_MINED" },
              },
            },
          },
        },
        {
          id = "goUpToWizardWithCrystals",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 1 } },
                { eq = 1, varbit = "WATCHTOWER_ROCK_MINED" },
              },
            },
          },
        },
        {
          id = "leaveEnclaveWithCrystals",
          when = {
            {
              all = {
                { box = { 2563, 9408, 2621, 9470, 0 } },
                { eq = 1, varbit = "WATCHTOWER_ROCK_MINED" },
              },
            },
          },
        },
        {
          id = "goUpToFirstFloorWithCrystals",
          when = {
            { eq = 1, varbit = "WATCHTOWER_ROCK_MINED" },
          },
        },
        {
          id = "mineRock",
          when = {
            {
              all = {
                { box = { 2563, 9408, 2621, 9470, 0 } },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_1" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_2" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_3" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_4" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_5" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_6" },
              },
            },
          },
        },
        {
          id = "usePotionOnOgre6",
          when = {
            {
              all = {
                { box = { 2563, 9408, 2621, 9470, 0 } },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_1" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_2" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_3" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_4" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_5" },
              },
            },
          },
        },
        {
          id = "usePotionOnOgre5",
          when = {
            {
              all = {
                { box = { 2563, 9408, 2621, 9470, 0 } },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_1" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_2" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_3" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_4" },
              },
            },
          },
        },
        {
          id = "usePotionOnOgre4",
          when = {
            {
              all = {
                { box = { 2563, 9408, 2621, 9470, 0 } },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_1" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_2" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_3" },
              },
            },
          },
        },
        {
          id = "usePotionOnOgre3",
          when = {
            {
              all = {
                { box = { 2563, 9408, 2621, 9470, 0 } },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_1" },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_2" },
              },
            },
          },
        },
        {
          id = "usePotionOnOgre2",
          when = {
            {
              all = {
                { box = { 2563, 9408, 2621, 9470, 0 } },
                { eq = 1, varbit = "WATCHTOWER_SHAMAN_1" },
              },
            },
          },
        },
        {
          id = "usePotionOnOgre1",
          when = {
            { box = { 2563, 9408, 2621, 9470, 0 } },
          },
        },
        { id = "useNightshadeOnGuardAgain", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "pullLever",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_3" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_1" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_4" },
              },
            },
          },
        },
        {
          id = "useCrystal4",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_3" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_1" },
              },
            },
          },
        },
        {
          id = "useCrystal3",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_3" },
              },
            },
          },
        },
        {
          id = "useCrystal2",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
              },
            },
          },
        },
        {
          id = "useCrystal1",
          when = {
            { box = { 2543, 3111, 2550, 3118, 2 } },
          },
        },
        {
          id = "goUpToWizardWithCrystals",
          when = {
            { box = { 2543, 3111, 2550, 3118, 1 } },
          },
        },
        { id = "goUpToFirstFloorWithCrystals", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "pullLever",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_3" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_1" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_4" },
              },
            },
          },
        },
        {
          id = "useCrystal4",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_3" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_1" },
              },
            },
          },
        },
        {
          id = "useCrystal3",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_3" },
              },
            },
          },
        },
        {
          id = "useCrystal2",
          when = {
            {
              all = {
                { box = { 2543, 3111, 2550, 3118, 2 } },
                { eq = 1, varbit = "WATCHTOWER_PILLAR_2" },
              },
            },
          },
        },
        {
          id = "useCrystal1",
          when = {
            { box = { 2543, 3111, 2550, 3118, 2 } },
          },
        },
        {
          id = "goUpToWizardWithCrystals",
          when = {
            { box = { 2543, 3111, 2550, 3118, 1 } },
          },
        },
        { id = "goUpToFirstFloorWithCrystals", when = {} },
      },
      trackerValue = 12,
    },
  },
  spec = "1.0",
}
