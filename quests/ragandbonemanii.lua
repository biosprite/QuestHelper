return {
  id = "rag_and_bone_man_i_i",
  title = "Rag And Bone Man I I",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "RAG_QUEST" },
  requirements = {
    quests = {
      { title = "Rag And Bone Man I" },
      { title = "Skippy And The Mogres" },
    },
    skills = {
      { boostable = true, level = 40, skill = "Slayer" },
      { level = 20, skill = "Defence" },
    },
  },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 902 },
    { id = 1931, name = "Pot", quantity = 27 },
    { id = 1511, name = "Logs", quantity = 27 },
    { id = 590, name = "Tinderbox" },
    { name = "Light source" },
    { id = 954, name = "Rope" },
    { name = "Ranged weapon for killing vultures" },
    { name = "(KeyringRequirement — unsupported)" },
    { id = 6696, name = "Ice coolers", quantity = 10 },
    { id = 6664, name = "Fishing explosive", quantity = 10 },
    { id = 4156, name = "Mirror shield" },
    {
      name = "Any axe",
      oneOf = {
        { id = 1351, name = "Bronze hatchet" },
        { id = 1349, name = "Iron hatchet" },
        { id = 1353, name = "Steel hatchet" },
        { id = 1361, name = "Black hatchet" },
        { id = 1355, name = "Mithril hatchet" },
        { id = 1357, name = "Adamant hatchet" },
        { id = 1359, name = "Rune hatchet" },
        { id = 6739, name = "Dragon hatchet" },
        { id = 32645, name = "Crystal hatchet" },
        { id = 14108, name = "Sacred clay hatchet" },
        { id = 14100, name = "Volatile clay hatchet" },
        { id = 13661, name = "Inferno adze" },
      },
    },
  },
  recommended = {
    items = {
      { id = 1540, name = "Antifire shield" },
      { name = "Inoculation bracelet or a potion for Disease" },
      { id = 14806, name = "Digsite pendant" },
      { id = 4251, name = "Ectophial" },
      { id = 2566, name = "Ring of dueling" },
      { id = 3867, name = "Games necklace" },
      { id = 14753, name = "Varrock teleport" },
      { id = 14756, name = "Lumbridge teleport" },
      { id = 19475, name = "Nardah teleport" },
      { name = "Draynor teleport" },
      { id = 84762, name = "Karamja teleport" },
      { id = 11762, name = "Taverley teleport" },
      { id = 18812, name = "Rellekka teleport" },
      { id = -1, name = "Teleport to Gnome Stronghold (Spirit tree/Gnome Glider" },
      { name = "Teleport to Feldip Hills (Gnome Glider or Fairy Ring (AKS))" },
      { id = 772, name = "Dramen staff" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "5000 Prayer XP", "1 x A Bonesack", "1 x A Ram Skull Helm" },
  },
  sections = {
    {
      requirements = {
        { id = 4251, name = "Ectophial" },
      },
      steps = { "killBat", "killUndeadCow", "enterExperimentCave", "killExperiment", "killWerewolf", "killGhoul" },
      name = "Morytania bones",
    },
    { steps = { "enterSewer", "killZombie", "killRat" }, name = "Varrock Sewer bones" },
    {
      requirements = {
        { name = "Light source" },
        { id = 590, name = "Tinderbox" },
      },
      steps = { "enterSwamp", "killCaveGoblin" },
      name = "Lumbridge Swamp bone",
    },
    {
      requirements = {
        { id = 6696, name = "Ice coolers", quantity = 10 },
        { name = "Ranged weapon for killing vultures" },
      },
      steps = { "killJackal", "killSnake", "killLizard", "killVulture" },
      name = "Desert bones",
    },
    {
      requirements = {
        { id = 6664, name = "Fishing explosive", quantity = 10 },
      },
      steps = { "killSeagull", "enterAsgarniaDungeon", "killIceGiant", "throwExplosive", "killMogre" },
      name = "Port Sarim bones",
    },
    {
      requirements = {
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
      },
      steps = { "killJogre", "enterBrimhavenDungeon", "killMossGiant", "killFireGiant" },
      name = "Karamja bones",
    },
    {
      requirements = {
        { name = "(KeyringRequirement — unsupported)" },
      },
      recommended = {
        { id = 11762, name = "Taverley teleport" },
        { id = 1540, name = "Antifire shield" },
      },
      steps = { "enterTaverleyDungeon", "killBabyBlueDragon" },
      name = "Taverley Dungeon bone",
    },
    {
      requirements = {
        { id = 4156, name = "Mirror shield" },
      },
      recommended = {
        { id = 18812, name = "Rellekka teleport" },
        { name = "Fairy Ring (DKS)" },
      },
      steps = {
        "enterKeldagrimCave",
        "killTroll",
        "killRabbit",
        "enterFremmyDungeon",
        "killBasilisk",
        "travelToWaterbirth",
        "enterWaterbirthDungeon",
        "killDagannoth",
      },
      name = "Fremennik bones",
    },
    { steps = { "killTerrorbird" }, name = "Gnome Stronghold bones" },
    {
      requirements = {
        { name = "Teleport to Feldip Hills (Gnome Glider or Fairy Ring (AKS))" },
      },
      steps = { "killWolf", "killOgre", "killZogre" },
      name = "Feldip Hills bones",
    },
    { steps = { "makePotOfVinegar", "useBonesOnVinegar" }, name = "Preparing the bones" },
    {
      steps = { "placeLogs", "useBoneOnBoiler", "lightLogs", "waitForCooking", "removePot", "repeatSteps" },
      name = "Cleaning the bones",
    },
    { steps = { "giveBones" }, name = "Handing the bones in" },
  },
  shared = {
    cookingSteps = {
      rules = {
        {
          id = "removePot",
          when = {
            { eq = 4, varbit = "RAG_BOILER" },
          },
        },
        {
          id = "waitForCooking",
          when = {
            { gte = 3, varbit = "RAG_BOILER" },
          },
        },
        {
          id = "lightLogs",
          when = {
            { gte = 2, varbit = "RAG_BOILER" },
          },
        },
        {
          id = "useBoneOnBoiler",
          when = {
            { gte = 1, varbit = "RAG_BOILER" },
          },
        },
        { id = "placeLogs", when = {} },
      },
    },
    desertSteps = {
      rules = {
        { text = "Unknown state Desert", when = {} },
      },
    },
    feldipSteps = {
      rules = {
        { text = "Unknown state Feldip", when = {} },
      },
    },
    fremennikSteps = {
      rules = {
        { text = "Unknown state Fremennik", when = {} },
      },
    },
    karamjaSteps = {
      rules = {
        { text = "Unknown state Karamja", when = {} },
      },
    },
    lumbridgeSteps = {
      rules = {
        { text = "Unknown state Lumbridge", when = {} },
      },
    },
    morySteps = {
      rules = {
        { text = "Unknown state Morytania", when = {} },
      },
    },
    pickupBoneSteps = {
      rules = {
        { text = "", when = {} },
      },
    },
    preparingBonesSteps = {
      rules = {
        {
          id = "useBonesOnVinegar",
          when = {
            { has = 7811, quantity = 8 },
          },
        },
        { id = "makePotOfVinegar", when = {} },
      },
    },
    sarimSteps = {
      rules = {
        { text = "Unknown state Port Sarim", when = {} },
      },
    },
    strongholdSteps = {
      rules = {
        { text = "Unknown state Gnome", when = {} },
      },
    },
    taverleySteps = {
      rules = {
        { text = "Unknown state Taverley", when = {} },
      },
    },
    varrockSteps = {
      rules = {
        { text = "Unknown state Varrock", when = {} },
      },
    },
  },
  stepDefs = {
    enterAsgarniaDungeon = {
      id = "enterAsgarniaDungeon",
      highlights = {
        { coords = { 3008, 3150, 0 }, kind = "object", name = "FAI_TRAPDOOR" },
      },
      text = "Enter the Asgarnia Dungeon by Mudskipper Point.",
    },
    enterBrimhavenDungeon = {
      id = "enterBrimhavenDungeon",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2745, 3155, 0 }, kind = "object", name = "DUNGEON_TREE_OPEN" },
      },
      requires = {
        { name = "Any axe" },
        { id = 995, name = "Coins", quantity = 875 },
      },
      text = "Enter Brimhaven Dungeon.",
    },
    enterExperimentCave = {
      id = "enterExperimentCave",
      highlights = {
        { coords = { 3578, 3528, 0 }, kind = "object", name = "FENK_COFFIN" },
      },
      text = "Enter the Experiment Cave near Castle Fenkenstrain.",
    },
    enterFremmyDungeon = {
      id = "enterFremmyDungeon",
      highlights = {
        { coords = { 2798, 3615, 0 }, kind = "object", name = "SLAYER_DUNGEON_ENTRANCE" },
      },
      requires = {
        { id = 4156, name = "Mirror shield" },
      },
      text = "Enter the Fremennik Slayer Dungeon.",
    },
    enterKeldagrimCave = {
      id = "enterKeldagrimCave",
      highlights = {
        { coords = { 2732, 3713, 0 }, kind = "object", name = "TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL" },
      },
      text = "Enter the cave north east of Rellekka.",
    },
    enterSewer = {
      id = "enterSewer",
      highlights = {
        { coords = { 3237, 3458, 0 }, kind = "object", name = "MANHOLEOPEN" },
        { kind = "object", name = "MANHOLECLOSED" },
      },
      text = "Go down into Varrock Sewer via the Manhole south east of Varrock Castle.",
    },
    enterSwamp = {
      id = "enterSwamp",
      highlights = {
        { coords = { 3169, 3172, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
      },
      requires = {
        { name = "Light source" },
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 3169, 3172, 0 }, kind = "object", name = "GOBLIN_CAVE_ENTRANCE" },
            { id = 954, kind = "item" },
          },
          requires = {
            { id = 954, name = "Rope" },
            { name = "Light source" },
            { id = 590, name = "Tinderbox" },
          },
          text = "Enter the hole to the Lumbridge Swamp caves.",
        },
        {
          highlights = {
            { coords = { 3219, 9534, 2 }, kind = "object", name = "TOG_CAVE_UP" },
          },
          text = "Enter the Lumbridge Swamp caves.",
        },
      },
      text = "Enter the hole to the Lumbridge Swamp caves.",
    },
    enterTaverleyDungeon = {
      id = "enterTaverleyDungeon",
      highlights = {
        { coords = { 2884, 3397, 0 }, kind = "object", name = "LADDER_OUTSIDE_TO_UNDERGROUND" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 2888, 9799, 0 }, kind = "object", name = "TAVERLY_DUNGEON_PIPE_SC" },
          },
          text = "Squeeze through the obstacle pipe.",
        },
        {
          highlights = {
            { coords = { 2930, 9692, 0 }, kind = "npc", name = "JAILER" },
          },
          text = "Travel through Taverley Dungeon until you reach the Black Knights' Base. Kill the Jailer in the east side of the base for a jail key.",
        },
        {
          dialog = { "So... do you know anywhere good to explore?", "Yes please!" },
          highlights = {
            { coords = { 2930, 9685, 0 }, kind = "npc", name = "VELRAK_THE_EXPLORER" },
          },
          requires = {
            { id = 1591, name = "Jail key" },
          },
          text = "Use the jail key on the south door and talk to Velrak for a dusty key.",
        },
        {
          highlights = {
            { coords = { 2924, 9803, 0 }, kind = "object", name = "DEEPDUNGEONDOOR" },
          },
          text = "Enter the gate to the deeper Taverley dungeon.",
        },
      },
      text = "Go to Taverley Dungeon. Bring a dusty key if you have one, otherwise you can get one in the dungeon. Bring an antifire shield if you can.",
    },
    enterWaterbirthDungeon = {
      id = "enterWaterbirthDungeon",
      highlights = {
        { coords = { 2521, 3740, 0 }, kind = "object", name = "DAGANNOTH_CAVEENTRANCE_ROCK" },
      },
      text = "Enter waterbirth dungeon.",
    },
    finishP1 = { id = "finishP1", text = "Finish Rag and Bone Man I." },
    giveBones = {
      id = "giveBones",
      highlights = {
        { coords = { 3362, 3502, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "talkToFinish" },
      },
      text = "Give the Odd Old Man the bones.",
    },
    killBabyBlueDragon = {
      id = "killBabyBlueDragon",
      highlights = {
        { coords = { 2906, 9802, 0 }, kind = "npc", name = "BABYBLUEDRAGON" },
        { kind = "npc", name = "BABYBLUEDRAGON2" },
        { kind = "npc", name = "BABYBLUEDRAGON3" },
      },
      text = "Kill baby blue dragons. South east near the lava is a good spot without any adult dragons.",
    },
    killBasilisk = {
      id = "killBasilisk",
      highlights = {
        { coords = { 2743, 10010, 0 }, kind = "npc", name = "SLAYER_BASILISK" },
      },
      requires = {
        { id = 4156, name = "Mirror shield" },
      },
      text = "Kill basilisks in the middle of the dungeon.",
    },
    killBat = {
      id = "killBat",
      highlights = {
        { coords = { 3367, 3486, 0 }, kind = "npc", name = "SMALL_BAT" },
      },
      text = "Kill bats south of the Odd Old Man.",
    },
    killCaveGoblin = {
      id = "killCaveGoblin",
      highlights = {
        { coords = { 3248, 9574, 0 }, kind = "npc", name = "DORGESH_MALE_1" },
        { kind = "npc", name = "CAVE_GOBLIN2" },
        { kind = "npc", name = "CAVE_GOBLIN3" },
        { kind = "npc", name = "CAVE_GOBLIN4" },
        { coords = { 3161, 9573, 0 }, kind = "tile" },
        { coords = { 3163, 9573, 0 }, kind = "tile" },
        { coords = { 3163, 9555, 0 }, kind = "tile" },
        { coords = { 3165, 9555, 0 }, kind = "tile" },
        { coords = { 3197, 9553, 0 }, kind = "tile" },
        { coords = { 3199, 9553, 0 }, kind = "tile" },
        { coords = { 3214, 9559, 0 }, kind = "tile" },
        { coords = { 3216, 9559, 0 }, kind = "tile" },
      },
      text = "Kill Cave Goblins in the east of the Lumbridge Caves. Run between the marked tiles to avoid the Wall Beasts.",
    },
    killDagannoth = {
      id = "killDagannoth",
      highlights = {
        { coords = { 2452, 10146, 0 }, kind = "npc", name = "DUNGEON_DAGGANOTH_MAINROOM" },
      },
      text = "Kill dagannoths.",
    },
    killExperiment = {
      id = "killExperiment",
      highlights = {
        { coords = { 3557, 9946, 0 }, kind = "npc", name = "FENK_EXPERIMENT_2" },
        { kind = "npc", name = "FENK_EXPERIMENT_3" },
      },
      text = "Kill Experiments.",
    },
    killFireGiant = {
      id = "killFireGiant",
      highlights = {
        { coords = { 2662, 9494, 0 }, kind = "npc", name = "FIREGIANT_BIG" },
        { kind = "npc", name = "FIREGIANT_BIG2" },
        { kind = "npc", name = "FIREGIANT_BIG3" },
        { kind = "npc", name = "FIREGIANT" },
        { kind = "npc", name = "FIREGIANT2" },
        { kind = "npc", name = "FIREGIANT3" },
      },
      text = "Kill fire giants deep in the dungeon.",
    },
    killGhoul = {
      id = "killGhoul",
      highlights = {
        { coords = { 3434, 3461, 0 }, kind = "npc", name = "GHOUL" },
      },
      text = "Kill Ghouls west of Canifis.",
    },
    killIceGiant = {
      id = "killIceGiant",
      highlights = {
        { coords = { 3059, 9576, 0 }, kind = "npc", name = "ICEGIANT2" },
        { kind = "npc", name = "ICEGIANT3" },
        { kind = "npc", name = "ICEGIANT_LOW_WANDERRANGE" },
        { kind = "npc", name = "ICEGIANT_LOW_WANDERRANGE2" },
      },
      text = "Kill Ice Giants at the end of the dungeon.",
    },
    killJackal = {
      id = "killJackal",
      highlights = {
        { coords = { 3400, 2997, 0 }, kind = "npc", name = "ICS_LITTLE_JACKAL" },
      },
      text = "Kill Jackals north of Nardah.",
    },
    killJogre = {
      id = "killJogre",
      highlights = {
        { coords = { 2921, 3051, 0 }, kind = "npc", name = "JOGRE" },
      },
      text = "Kill Jogres on Karamja.",
    },
    killLizard = {
      id = "killLizard",
      highlights = {
        { coords = { 3439, 3036, 0 }, kind = "npc", name = "SLAYER_LIZARD_MASSIVE" },
      },
      requires = {
        { id = 6696, name = "Ice coolers", quantity = 10 },
      },
      text = "Kill the giant lizards north of Nardah.",
    },
    killMogre = {
      id = "killMogre",
      highlights = {
        { coords = { 2988, 3111, 0 }, kind = "npc", name = "MUDSKIPPER_OGRE" },
      },
      text = "Kill the Mogre.",
    },
    killMossGiant = {
      id = "killMossGiant",
      highlights = {
        { coords = { 2654, 9565, 0 }, kind = "npc", name = "MOSSGIANT" },
        { kind = "npc", name = "MOSSGIANT2" },
        { kind = "npc", name = "MOSSGIANT3" },
        { kind = "npc", name = "MOSSGIANT4" },
      },
      text = "Kill Moss Giants near the entrance.",
    },
    killOgre = {
      id = "killOgre",
      highlights = {
        { coords = { 2570, 2975, 0 }, kind = "npc", name = "OGRE" },
      },
      text = "Kill ogres in Feldip Hills.",
    },
    killRabbit = {
      id = "killRabbit",
      highlights = {
        { coords = { 2738, 3637, 0 }, kind = "npc", name = "VIKING_BUNNY_1" },
        { kind = "npc", name = "VIKING_BUNNY_2" },
      },
      text = "Kill bunnies south east of Rellekka.",
    },
    killRat = {
      id = "killRat",
      highlights = {
        { coords = { 3244, 9892, 0 }, kind = "npc", name = "PITRAT_SARIM_DEF" },
      },
      text = "Kill rats.",
    },
    killSeagull = {
      id = "killSeagull",
      highlights = {
        { coords = { 3033, 3235, 0 }, kind = "npc", name = "SARIM_SEAGULL_PIER" },
        { kind = "npc", name = "SARIM_SEAGULL_PIER_BIG" },
      },
      text = "Kill seagulls on the Port Sarim docks.",
    },
    killSnake = {
      id = "killSnake",
      highlights = {
        { coords = { 3400, 3035, 0 }, kind = "npc", name = "FEUD_DESERT_SNAKE" },
      },
      text = "Kill desert snakes north of Nardah.",
    },
    killTerrorbird = {
      id = "killTerrorbird",
      highlights = {
        { coords = { 2379, 3433, 0 }, kind = "npc", name = "TERRORBIRD" },
        { kind = "npc", name = "TERRORBIRD2" },
        { kind = "npc", name = "TERRORBIRD3" },
      },
      text = "Kill Terrorbirds in the Tree Gnome Stronghold.",
    },
    killTroll = {
      id = "killTroll",
      highlights = {
        { coords = { 2830, 10107, 0 }, kind = "npc", name = "DEATH_TROLL_MELEE1" },
        { kind = "npc", name = "DEATH_TROLL_MELEE2" },
        { kind = "npc", name = "DEATH_TROLL_MELEE3" },
        { kind = "npc", name = "DEATH_TROLL_MELEE4" },
        { kind = "npc", name = "DEATH_TROLL_MELEE5" },
        { kind = "npc", name = "DEATH_TROLL_MELEE6" },
        { kind = "npc", name = "DEATH_TROLL_MELEE7" },
      },
      text = "Kill trolls.",
    },
    killUndeadCow = {
      id = "killUndeadCow",
      highlights = {
        { coords = { 3617, 3526, 0 }, kind = "npc", name = "AHOY_UNDEAD_COW" },
      },
      text = "Kill undead cows west of the Ectofuntus.",
    },
    killVulture = {
      id = "killVulture",
      highlights = {
        { coords = { 3348, 2875, 0 }, kind = "npc", name = "RAG_VULTURE" },
        { kind = "npc", name = "RAG_VULTURE_FLYING" },
      },
      requires = {
        { name = "Ranged weapon for killing vultures" },
      },
      text = "Kill vultures south west of Nardah.",
    },
    killWerewolf = {
      id = "killWerewolf",
      highlights = {
        { coords = { 3491, 3487, 0 }, kind = "npc", name = "CANAFIS_WEREWOLF_WOMAN11" },
      },
      text = "Kill the citizens/werewolves in Canifis. (Do not use Wolfbane)",
    },
    killWolf = {
      id = "killWolf",
      highlights = {
        { coords = { 2591, 2966, 0 }, kind = "npc", name = "WOLF" },
      },
      text = "Kill wolves in Feldip Hills.",
    },
    killZogre = {
      id = "killZogre",
      highlights = {
        { coords = { 2460, 3048, 0 }, kind = "npc", name = "ZOGRE_1" },
        { kind = "npc", name = "ZOGRE_2" },
        { kind = "npc", name = "ZOGRE_3" },
        { kind = "npc", name = "ZOGRE_4" },
        { kind = "npc", name = "ZOGRE_5" },
        { kind = "npc", name = "ZOGRE_6" },
        { kind = "npc", name = "ZOGRE_DANCE_1" },
        { kind = "npc", name = "ZOGRE_DANCE_2" },
        { kind = "npc", name = "ZOGRE_DANCE_3" },
        { kind = "npc", name = "ZOGRE_DANCE_4" },
      },
      requires = {
        { name = "Inoculation bracelet or a potion for Disease" },
      },
      text = "Kill Zogres in Jiggig.",
    },
    killZombie = {
      id = "killZombie",
      highlights = {
        { coords = { 3244, 9892, 0 }, kind = "npc", name = "ZOMBIE_UNARMED_SEWER4" },
        { kind = "npc", name = "ZOMBIE_UNARMED_SEWER2" },
      },
      text = "Kill zombies in the sewer.",
    },
    lightLogs = {
      id = "lightLogs",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light the logs under the pot-boiler.",
    },
    makePotOfVinegar = {
      id = "makePotOfVinegar",
      requires = {
        { id = 7810, name = "Jug of vinegar", quantity = 8 },
        { id = 1931, name = "Pot", quantity = 8 },
      },
      text = "Buy 27 jugs of vinegar from Fortunato in Draynor Village, then use them on pots.",
    },
    placeLogs = {
      id = "placeLogs",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
        { id = 1511, kind = "item" },
      },
      requires = {
        { id = 1511, name = "Logs" },
      },
      text = "Place logs under the pot-boiler near the Odd Old Man. If you've already polished all the bones, hand them in to the Odd Old Man.",
    },
    removePot = {
      id = "removePot",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
      },
      text = "Take the pot from the pot-boiler.",
    },
    repeatSteps = { id = "repeatSteps", text = "Repeat the steps until all the bones are cleaned." },
    talkToFinish = {
      id = "talkToFinish",
      highlights = {
        { coords = { 3362, 3502, 0 }, kind = "tile" },
      },
      text = "Talk to the Odd Old Man to finish.",
    },
    throwExplosive = {
      id = "throwExplosive",
      highlights = {
        { coords = { 2982, 3113, 0 }, kind = "object", name = "OMINOUS_FISHING_SPOT_A" },
      },
      requires = {
        { id = 6664, name = "Fishing explosive", quantity = 10 },
      },
      text = "Throw a fishing explosive to attract a Mogre on Mudskipper Point.",
    },
    travelToWaterbirth = {
      id = "travelToWaterbirth",
      highlights = {
        { coords = { 2620, 3685, 0 }, kind = "npc", name = "VIKING_DAGGANOTH_CAVE_FERRYMAN_ISLAND" },
      },
      text = "Travel to Waterbirth Island.",
    },
    useBoneOnBoiler = {
      id = "useBoneOnBoiler",
      highlights = {
        { coords = { 3360, 3505, 0 }, kind = "object", name = "RAG_MULTI_POTBOILER" },
      },
      requires = {
        { name = "Bone in vinegar" },
      },
      text = "Add a bone to the pot boiler.",
    },
    useBonesOnVinegar = {
      id = "useBonesOnVinegar",
      requires = {
        { id = 7811, name = "Pot of vinegar" },
      },
      text = "Use the bones on the pots of vinegar.",
    },
    waitForCooking = {
      id = "waitForCooking",
      text = "Wait for the bones to be cleaned. You can hop worlds to make this happen instantly.",
    },
  },
  steps = {
    { id = "finishP1", trackerValue = 0 },
    { id = "finishP1", trackerValue = 1 },
    { id = "finishP1", trackerValue = 2 },
    { id = "finishP1", trackerValue = 3 },
    {
      rules = {
        {
          ["goto"] = "pickupBoneSteps",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "giveBones",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "cookingSteps",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "preparingBonesSteps",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          ["goto"] = "morySteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "varrockSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "lumbridgeSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "desertSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "sarimSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "karamjaSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "taverleySteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "fremennikSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "strongholdSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        {
          ["goto"] = "feldipSteps",
          when = {
            {
              ["not"] = {
                all = {
                  { UNSUPPORTED = true },
                },
              },
            },
          },
        },
        { text = "Unknown state general.", when = {} },
      },
      trackerValue = 4,
    },
    { id = "talkToFinish", trackerValue = 5 },
  },
  spec = "1.0",
}
