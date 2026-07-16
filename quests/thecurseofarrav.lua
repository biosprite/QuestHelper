return {
  id = "the_curse_of_arrav",
  title = "The Curse Of Arrav",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "Q200_COA_BASEVAR1" },
  requirements = {
    quests = {
      { title = "Defender Of Varrock" },
      { title = "Troll Romance" },
    },
    skills = {
      { level = 64, skill = "Mining" },
      { level = 62, skill = "Ranged" },
      { level = 62, skill = "Thieving" },
      { level = 61, skill = "Agility" },
      { level = 58, skill = "Strength" },
      { level = 37, skill = "Slayer" },
    },
  },
  itemsRequired = {
    { id = 2126, name = "Dwellberries", quantity = 3 },
    { id = 2570, name = "Ring of life" },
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
    { name = "Any crossbow" },
    { id = 9419, name = "Mith grapple" },
    { id = 7159, name = "Insulated boots" },
  },
  recommended = {
    items = {
      { id = 48227, name = "Stamina potion" },
      { id = 143, name = "Prayer potion" },
      { name = "Anti-venom" },
      { id = -1, name = "Crush or ranged combat gear to fight the Golem guard", quantity = -1 },
      { id = -1, name = "Ranged or melee combat gear for killing Arrav", quantity = -1 },
      { name = "Food", quantity = -1 },
      { name = "Fairy Ring [DLQ]" },
      { name = "Trollheim Teleport" },
      { id = 19480, name = "Lumberyard teleport" },
    },
  },
  enemies = {
    { name = "Golem guard (lvl 141)" },
    { name = "Arrav (lvl 339)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "40000 Mining XP", "40000 Thieving XP", "40000 Agility XP", "Access to Zemouregal's Fort" },
  },
  sections = {
    {
      requirements = {
        { id = 2126, name = "Dwellberries", quantity = 3 },
        { id = 2570, name = "Ring of life" },
        { id = -1, name = "Crush or ranged combat gear to fight the Golem guard", quantity = -1 },
      },
      recommended = {
        { name = "2 free inventory slots" },
        { name = "Fairy Ring [DLQ]" },
        { id = 48227, name = "Stamina potion" },
        { id = 143, name = "Prayer potion" },
        { name = "Food", quantity = -1 },
      },
      steps = {
        "startQuest",
        "enterTomb",
        "getFirstKey",
        "getSecondKey",
        "pullSouthLever",
        "pullNorthLever",
        "enterGolemArena",
        "fightGolemGuard",
        "enterTombBasement",
        "solveTilePuzzle",
        "searchShelvesForUrn",
        "inspectMurals",
        "combineJarWithDwellberries",
        "combineJarWithRingOfLife",
        "returnToElias",
      },
      name = "Tomb Raiding",
    },
    {
      requirements = {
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
      recommended = {
        { name = "Fairy Ring [DLQ]" },
        { name = "Trollheim Teleport" },
        { id = 48227, name = "Stamina potion" },
      },
      steps = {
        "headToTrollheim",
        "continueThroughTrollheimCave",
        "enterTrollweissCave",
        "rubbleMiner1",
        "climbUpstairsAndTalkToArrav",
        "talkToArrav",
        "goToNextRoom",
        "searchTapestry",
        "returnToEliasWithBaseItems",
      },
      name = "Fort Invasion",
    },
    {
      requirements = {
        { id = 15107, name = "Base plans" },
        { id = 15108, name = "Base key" },
        { name = "Any crossbow" },
        { id = 9419, name = "Mith grapple" },
        { id = -1, name = "Ranged or melee combat gear for killing Arrav", quantity = -1 },
        { id = 7159, name = "Insulated boots" },
        { name = "Canopic jar (full)" },
      },
      recommended = {
        { id = 19480, name = "Lumberyard teleport" },
        { id = 48227, name = "Stamina potion" },
        { id = 143, name = "Prayer potion" },
        { name = "Anti-venom" },
        { name = "Food", quantity = -1 },
      },
      steps = {
        "headToZemouregalsBaseAndTalkToElias",
        "enterZemouregalsBase",
        "getToBackOfZemouregalsBase",
        "enterStorageRoom",
        "searchTableForDecoderStrips",
        "openChestForCodeKey",
        "metalDoorSolverReal",
        "openMetalDoors",
        "grappleAcross",
        "enterBossRoom",
        "fightArrav",
        "finishQuest",
      },
      name = "Hearty Heist",
    },
  },
  shared = {
    stepsNearNorthLever = {
      rules = {
        {
          id = "pullNorthLever",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_1" },
                  },
                },
                {
                  ["not"] = { eq = 2, varbit = "COA_MASTABA_LEVER_1" },
                },
              },
            },
          },
        },
        { id = "leaveNorthLever", when = {} },
      },
    },
    stepsNearSouthLever = {
      rules = {
        {
          id = "pullSouthLever",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_2" },
                  },
                },
                {
                  ["not"] = { eq = 2, varbit = "COA_MASTABA_LEVER_2" },
                },
              },
            },
          },
        },
        { id = "leaveSouthLever", when = {} },
      },
    },
  },
  stepDefs = {
    climbUpstairsAndTalkToArrav = {
      id = "climbUpstairsAndTalkToArrav",
      highlights = {
        { coords = { 2811, 10267, 0 }, kind = "object", name = "MAH3_CELLAR_STAIRS" },
      },
      text = "Climb up the stairs in the room with the red tile floor and talk to Arrav.",
    },
    combineJarWithDwellberries = {
      id = "combineJarWithDwellberries",
      requires = {
        { name = "Oil-filled canopic jar" },
        { id = 2126, name = "Dwellberries", quantity = 3 },
        { id = 2570, name = "Ring of life" },
      },
      text = "Put the Dwellberries in the Canopic jar.",
    },
    combineJarWithRingOfLife = {
      id = "combineJarWithRingOfLife",
      requires = {
        { name = "Canopic jar (oil and berries)" },
        { id = 2570, name = "Ring of life" },
      },
      text = "Put the Ring of life in the Canopic jar.",
    },
    continueThroughTrollheimCave = {
      id = "continueThroughTrollheimCave",
      highlights = {
        { coords = { 2772, 10233, 0 }, kind = "object", name = "TROLLROMANCE_SNOW_CAVEWALL_CREVIS" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Continue through the Trollheim cave, exiting at the Crevasse to the north-west. Use Protect from Melee to avoid taking damage from the Ice Trolls.",
    },
    enterBossRoom = {
      id = "enterBossRoom",
      highlights = {
        { coords = { 3638, 4582, 0 }, kind = "object", name = "MAH3_BASE_PEDESTAL_HEART" },
      },
      requires = {
        { name = "Canopic jar (full)" },
        { id = -1, name = "Ranged or melee combat gear for killing Arrav", quantity = -1 },
      },
      text = "Attempt to take Arrav's heart from the pedestal, ready for a fight with Arrav. Kill zombies as they appear (ranged weapons are handy here). Avoid the venom pools they spawn. Use Protect from Melee to avoid some of the incoming damage. When Arrav throws an axe towards you, step to the side or behind him.",
    },
    enterGolemArena = {
      id = "enterGolemArena",
      highlights = {
        { coords = { 3885, 4597, 0 }, kind = "object", name = "COA_MASTABA_SLIDE_DOOR" },
      },
      text = "Open the imposing doors, ready to fight the Golem guard.",
    },
    enterGolemArenaWithoutFight = {
      id = "enterGolemArenaWithoutFight",
      highlights = {
        { coords = { 3885, 4597, 0 }, kind = "object", name = "COA_MASTABA_SLIDE_DOOR" },
      },
      text = "Open the imposing doors to the north-east of the tomb.",
    },
    enterStorageRoom = {
      id = "enterStorageRoom",
      highlights = {
        { coords = { 3609, 4572, 0 }, kind = "object", name = "MAH3_BASE_GATE_CLOSED2" },
      },
      text = "Enter the storage room to the south-east.",
    },
    enterTomb = {
      id = "enterTomb",
      highlights = {
        { coords = { 3486, 3023, 0 }, kind = "object", name = "COA_MASTABA_ENTRY" },
      },
      requires = {
        { id = 2126, name = "Dwellberries", quantity = 3 },
        { id = 2570, name = "Ring of life" },
        { id = -1, name = "Crush or ranged combat gear to fight the Golem guard", quantity = -1 },
      },
      text = "Enter the tomb south-west of Elias.",
    },
    enterTombBasement = {
      id = "enterTombBasement",
      highlights = {
        { coords = { 3860, 4596, 0 }, kind = "object", name = "COA_MASTABA_INNER_STAIRS_DOWN" },
      },
      substeps = {
        { id = "enterGolemArenaWithoutFight" },
      },
      text = "Climb the stairs down the tomb basement.",
    },
    enterTrollweissCave = {
      id = "enterTrollweissCave",
      highlights = {
        { coords = { 2809, 3861, 0 }, kind = "object", name = "MAH3_UNBLOCKEDTUNNEL" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Enter the Trollweiss cave to the east.",
    },
    enterZemouregalsBase = {
      id = "enterZemouregalsBase",
      highlights = {
        { coords = { 3343, 3515, 0 }, kind = "object", name = "DOV_BASE_ENTRY" },
      },
      requires = {
        { name = "Any crossbow" },
        { id = 9419, name = "Mith grapple" },
        { id = -1, name = "Ranged or melee combat gear for killing Arrav", quantity = -1 },
        { id = 7159, name = "Insulated boots" },
        { name = "Canopic jar (full)" },
        { id = 15108, name = "Base key" },
      },
      text = "Enter Zemouregal's base east of Varrock's sawmill.",
    },
    enterZemouregalsBaseSewer = {
      id = "enterZemouregalsBaseSewer",
      highlights = {
        { coords = { 3609, 4598, 0 }, kind = "object", name = "MAH3_SEWER_WALL_ENTRANCE" },
      },
      requires = {
        { name = "Canopic jar (full)" },
        { id = 7159, name = "Insulated boots" },
      },
      text = "Enter the sewers and make your way to the back of Zemouregal's base.",
    },
    exitStorageRoom = {
      id = "exitStorageRoom",
      highlights = {
        { coords = { 3609, 4572, 0 }, kind = "object", name = "MAH3_BASE_GATE_CLOSED2" },
      },
      text = "Exit the storage room.",
    },
    exitZemouregalsBaseSewer = {
      id = "exitZemouregalsBaseSewer",
      highlights = {
        { coords = { 3741, 4573, 0 }, kind = "object", name = "MAH3_SEWER_WALL_EXIT2" },
      },
      requires = {
        { name = "Canopic jar (full)" },
        { id = 7159, name = "Insulated boots" },
      },
      text = "Head south to exit the sewers and make your way to the back of Zemouregal's base.",
    },
    fightArrav = {
      id = "fightArrav",
      highlights = {
        { coords = { 3635, 4582, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Canopic jar (full)" },
      },
      substeps = {
        { id = "watchTheDialog" },
      },
      text = "Fight Arrav. Kill zombies as they appear (ranged weapons are handy here). Avoid the venom pools they spawn. Use Protect from Melee to avoid some of the incoming damage. When Arrav throws an axe towards you, step to the side or behind him.",
    },
    fightGolemGuard = {
      id = "fightGolemGuard",
      highlights = {
        { coords = { 3860, 4595, 0 }, kind = "tile" },
      },
      text = "Fight the Golem guard. It is weak to crush style weapons. Use Protect from Melee to avoid damage from his attacks. When the screen shakes, step away from him to avoid taking damage.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 3505, 3037, 0 }, kind = "tile" },
      },
      text = "Talk to Elias to finish the quest.",
    },
    getFirstKey = {
      id = "getFirstKey",
      highlights = {
        { coords = { 3875, 4554, 0 }, kind = "object", name = "MOM2_SKELETON_LOOTER_03" },
      },
      text = "Get the first Mastaba key from the skeleton in the cave south of the entrance.",
    },
    getSecondKey = {
      id = "getSecondKey",
      highlights = {
        { coords = { 3880, 4585, 0 }, kind = "object", name = "MOM2_SKELETON_LOOTER_06" },
      },
      text = "Get the second Mastaba key from the skeleton east of the entrance.",
    },
    getToBackOfZemouregalsBase = {
      id = "getToBackOfZemouregalsBase",
      substeps = {
        { id = "passZemouregalsBaseDoor1" },
        { id = "passZemouregalsBaseDoor2" },
        { id = "passZemouregalsBaseDoor3" },
        { id = "passZemouregalsBaseDoor4" },
        { id = "enterZemouregalsBaseSewer" },
        { id = "exitZemouregalsBaseSewer" },
      },
      text = "Make your way to the back of Zemouregal's base. Protect from Melee against the zombies to avoid most damage.",
    },
    getToNorthLever = {
      id = "getToNorthLever",
      highlights = {
        { coords = { 3891, 4597, 0 }, kind = "object", name = "COA_MASTABA_SPEAR_TRAP_2" },
      },
      text = "Search the Odd markings to the north to get to the north lever. Search the markings again if you fail.",
    },
    getToSouthLever = {
      id = "getToSouthLever",
      highlights = {
        { coords = { 3891, 4554, 0 }, kind = "object", name = "COA_MASTABA_SPEAR_TRAP_1" },
      },
      text = "Search the Odd markings to the south to get to the south lever. Search the markings again if you fail.",
    },
    goToNextRoom = {
      id = "goToNextRoom",
      highlights = {
        { coords = { 2859, 3870, 0 }, kind = "object", name = "MAH3_DOOR_TO_TAPESTRY" },
      },
      text = "Enter the room to your east and search the tapestry for something to help you with your heist.",
    },
    grappleAcross = {
      id = "grappleAcross",
      highlights = {
        { coords = { 3615, 4582, 0 }, kind = "object", name = "MAH3_BASE_PIPE_JUNCTION" },
      },
      requires = {
        { name = "Canopic jar (full)" },
        { name = "Any crossbow" },
        { id = 9419, name = "Mith grapple" },
      },
      text = "Grapple across the pipe",
    },
    headToTrollheim = {
      id = "headToTrollheim",
      highlights = {
        { coords = { 2821, 3744, 0 }, kind = "object", name = "TROLLROMANCE_CAVEENTRANCE" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Enter the cave next to Trollheim. You can use a Trollheim teleport tablet or the GWD Ghommal's Hilt teleport to get close.",
    },
    headToZemouregalsBaseAndTalkToElias = {
      id = "headToZemouregalsBaseAndTalkToElias",
      dialog = { "Ready when you are." },
      highlights = {
        { coords = { 3341, 3516, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Any crossbow" },
        { id = 9419, name = "Mith grapple" },
        { id = -1, name = "Ranged or melee combat gear for killing Arrav", quantity = -1 },
        { id = 7159, name = "Insulated boots" },
        { name = "Canopic jar (full)" },
        { id = 15108, name = "Base key" },
      },
      text = "Head to Zemouregal's base east of Varrock's sawmill and talk to Elias.",
    },
    inspectMurals = {
      id = "inspectMurals",
      highlights = {
        { coords = { 3852, 4687, 0 }, kind = "object", name = "COA_MURAL_MIDDLE_2" },
      },
      requires = {
        { name = "Oil-filled canopic jar" },
      },
      text = "Inspect the murals in the room to the south.",
    },
    interpretPlansWithElias = {
      id = "interpretPlansWithElias",
      highlights = {
        { coords = { 3505, 3037, 0 }, kind = "tile" },
      },
      requires = {
        { id = 15108, name = "Base key" },
      },
      text = "Return to Elias south of Ruins of Uzer and ask him for help interpreting the plans.",
    },
    leaveNorthLever = {
      id = "leaveNorthLever",
      highlights = {
        { coords = { 3892, 4597, 0 }, kind = "object", name = "COA_MASTABA_SPEAR_TRAP_1" },
      },
      text = "Search the Odd markings next to you to get out.",
    },
    leaveSouthLever = {
      id = "leaveSouthLever",
      highlights = {
        { coords = { 3892, 4554, 0 }, kind = "object", name = "COA_MASTABA_SPEAR_TRAP_2" },
      },
      text = "Search the Odd markings next to you to get out.",
    },
    metalDoorSolverReal = {
      id = "metalDoorSolverReal",
      highlights = {
        { coords = { 3612, 4582, 0 }, kind = "object", name = "MAH3_BASE_DOOR" },
      },
      requires = {
        { id = 15114, name = "Code key" },
      },
      substeps = {
        { id = "exitStorageRoom" },
      },
      text = "Open the metal doors and solve the puzzle. Read the Code key and use the decoder strips to work out the four-digit password.",
    },
    openChestForCodeKey = {
      id = "openChestForCodeKey",
      highlights = {
        { coords = { 3609, 4565, 0 }, kind = "object", name = "MAH3_BASE_CHEST_CLOSED" },
      },
      text = "Open the chest for the code key.",
    },
    openMetalDoors = {
      id = "openMetalDoors",
      highlights = {
        { coords = { 3612, 4582, 0 }, kind = "object", name = "MAH3_BASE_DOOR" },
      },
      requires = {
        { name = "Canopic jar (full)" },
        { name = "Any crossbow" },
        { id = 9419, name = "Mith grapple" },
      },
      text = "Step through through the metal doors.",
    },
    passZemouregalsBaseDoor1 = {
      id = "passZemouregalsBaseDoor1",
      highlights = {
        { coords = { 3536, 4571, 0 }, kind = "object", name = "DOV_BASE_GATE_CLOSED_1" },
      },
      requires = {
        { id = 15108, name = "Base key" },
        { name = "Canopic jar (full)" },
        { id = 7159, name = "Insulated boots" },
      },
      text = "Open the gate and make your way to the back of Zemouregal's base. Protect from Melee against the zombies to avoid most damage.",
    },
    passZemouregalsBaseDoor2 = {
      id = "passZemouregalsBaseDoor2",
      highlights = {
        { coords = { 3540, 4597, 0 }, kind = "object", name = "DOV_BASE_GATE_CLOSED_2" },
      },
      requires = {
        { id = 15108, name = "Base key" },
        { name = "Canopic jar (full)" },
        { id = 7159, name = "Insulated boots" },
      },
      text = "Open the gate and make your way to the back of Zemouregal's base. Protect from Melee against the zombies to avoid most damage.",
    },
    passZemouregalsBaseDoor3 = {
      id = "passZemouregalsBaseDoor3",
      highlights = {
        { coords = { 3576, 4604, 0 }, kind = "object", name = "DOV_BASE_DOOR_CLOSED" },
      },
      requires = {
        { id = 15108, name = "Base key" },
        { name = "Canopic jar (full)" },
        { id = 7159, name = "Insulated boots" },
      },
      text = "Open the door and make your way to the back of Zemouregal's base. Protect from Melee against the zombies to avoid most damage.",
    },
    passZemouregalsBaseDoor4 = {
      id = "passZemouregalsBaseDoor4",
      highlights = {
        { coords = { 3605, 4603, 0 }, kind = "object", name = "MAH3_BASE_GATE_CLOSED2" },
      },
      requires = {
        { name = "Canopic jar (full)" },
        { id = 7159, name = "Insulated boots" },
      },
      text = "Open the gate and make your way to the back of Zemouregal's base.",
    },
    pullNorthLever = {
      id = "pullNorthLever",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3894, 4598, 0 }, kind = "object", name = "COA_MASTABA_LEVER_OFF" },
      },
      requires = {
        { name = "Mastaba Key" },
      },
      substeps = {
        { id = "getToNorthLever" },
        { id = "leaveNorthLever" },
      },
      text = "Pull the lever to the north-east.",
    },
    pullSouthLever = {
      id = "pullSouthLever",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3894, 4553, 0 }, kind = "object", name = "COA_MASTABA_LEVER_OFF" },
      },
      requires = {
        { name = "Mastaba Key" },
      },
      substeps = {
        { id = "getToSouthLever" },
        { id = "leaveSouthLever" },
      },
      text = "Pull the lever to the south-east.",
    },
    returnToElias = {
      id = "returnToElias",
      highlights = {
        { coords = { 3505, 3037, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Canopic jar (full)" },
      },
      substeps = {
        { id = "returnToEliasByWalking" },
        { id = "returnToEliasByWalkingMidway" },
        { id = "returnToEliasByWalkingMidwayGolem" },
      },
      text = "Return to Elias south of Ruins of Uzer, either by walking out of the tomb or using the fairy ring.",
    },
    returnToEliasByWalking = {
      id = "returnToEliasByWalking",
      highlights = {
        { coords = { 3894, 4714, 0 }, kind = "object", name = "COA_MASTABA_INNER_STAIRS_UP" },
      },
      text = "Return to Elias south of Ruins of Uzer, either by walking out of the tomb or using the fairy ring.",
    },
    returnToEliasByWalkingMidway = {
      id = "returnToEliasByWalkingMidway",
      highlights = {
        { coords = { 3848, 4577, 0 }, kind = "object", name = "COA_MASTABA_EXIT" },
      },
      text = "Return to Elias south of Ruins of Uzer, either by walking out of the tomb or using the fairy ring.",
    },
    returnToEliasByWalkingMidwayGolem = {
      id = "returnToEliasByWalkingMidwayGolem",
      highlights = {
        { coords = { 3885, 4597, 0 }, kind = "object", name = "COA_MASTABA_SLIDE_DOOR" },
      },
      text = "Return to Elias south of Ruins of Uzer, either by walking out of the tomb or using the fairy ring.",
    },
    returnToEliasWithBaseItems = {
      id = "returnToEliasWithBaseItems",
      highlights = {
        { coords = { 3505, 3037, 0 }, kind = "tile" },
      },
      requires = {
        { id = 15107, name = "Base plans" },
        { id = 15108, name = "Base key" },
      },
      substeps = {
        { id = "interpretPlansWithElias" },
      },
      text = "Return to Elias south of Ruins of Uzer and ask him for help interpreting the plans.",
    },
    rubbleMiner1 = {
      id = "rubbleMiner1",
      highlights = {
        { coords = { 2764, 10266, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      substeps = {
        { id = "rubbleMiner2Real" },
        { id = "rubbleMiner3" },
        { id = "rubbleMiner4" },
      },
      text = "Mine the rubble and make your way through the cave.",
    },
    rubbleMiner2Real = {
      id = "rubbleMiner2Real",
      highlights = {
        { coords = { 2766, 10279, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine the rubble and make your way through the cave.",
    },
    rubbleMiner3 = {
      id = "rubbleMiner3",
      highlights = {
        { coords = { 2787, 10267, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine the rubble and make your way through the cave.",
    },
    rubbleMiner4 = {
      id = "rubbleMiner4",
      highlights = {
        { coords = { 2787, 10267, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Mine the rubble and make your way through the cave.",
    },
    searchShelvesForUrn = {
      id = "searchShelvesForUrn",
      highlights = {
        { coords = { 3854, 4722, 0 }, kind = "object", name = "COA_CANOPIC_SHELVES" },
      },
      text = "Search the shelves to the west for an oil-filled canopic jar.",
    },
    searchTableForDecoderStrips = {
      id = "searchTableForDecoderStrips",
      highlights = {
        { kind = "object", name = "MAH3_BASE_TABLE_CHARTS2" },
      },
      text = "Search the table for some decoder strips.",
    },
    searchTapestry = {
      id = "searchTapestry",
      highlights = {
        { coords = { 2861, 3865, 0 }, kind = "object", name = "MAH3_FORT_TAPESTRY1" },
      },
      text = "Search the tapestry in the south of the room.",
    },
    solveTilePuzzle = {
      id = "solveTilePuzzle",
      highlights = {
        { coords = { 3734, 4714, 0 }, kind = "tile" },
      },
      text = "Move across the floor tile puzzle, then finish the puzzle by pulling the lever on the far side.",
    },
    startQuest = {
      id = "startQuest",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3505, 3037, 0 }, kind = "tile" },
      },
      text = "Talk to Elias south of Ruins of Uzer to start the quest.",
    },
    talkToArrav = {
      id = "talkToArrav",
      highlights = {
        { coords = { 2856, 3871, 0 }, kind = "tile" },
      },
      text = "Talk to Arrav.",
    },
    watchTheDialog = { id = "watchTheDialog", text = "Watch the dialog." },
  },
  steps = {
    { id = "startQuest", trackerValue = 0 },
    { id = "startQuest", trackerValue = 2 },
    { id = "enterTomb", trackerValue = 4 },
    {
      rules = {
        {
          id = "enterTomb",
          when = {
            {
              ["not"] = { box = { 3842, 4547, 3900, 4603, 0 } },
            },
          },
        },
        {
          ["goto"] = "stepsNearSouthLever",
          when = {
            { box = { 3893, 4552, 3894, 4554, 0 } },
          },
        },
        {
          ["goto"] = "stepsNearNorthLever",
          when = {
            { box = { 3893, 4597, 3894, 4599, 0 } },
          },
        },
        {
          id = "getToSouthLever",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_1" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_2" },
                  },
                },
                {
                  ["not"] = { eq = 2, varbit = "COA_MASTABA_LEVER_2" },
                },
              },
            },
          },
        },
        {
          id = "getToNorthLever",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_1" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_2" },
                  },
                },
                {
                  ["not"] = { eq = 2, varbit = "COA_MASTABA_LEVER_1" },
                },
              },
            },
          },
        },
        {
          id = "getFirstKey",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { gte = 1, varbit = "COA_MASTABA_LEVER_1" },
                },
              },
            },
          },
        },
        {
          id = "getSecondKey",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { gte = 1, varbit = "COA_MASTABA_LEVER_2" },
                },
              },
            },
          },
        },
        { id = "enterTomb", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "enterTomb",
          when = {
            {
              ["not"] = { box = { 3842, 4547, 3900, 4603, 0 } },
            },
          },
        },
        {
          ["goto"] = "stepsNearSouthLever",
          when = {
            { box = { 3893, 4552, 3894, 4554, 0 } },
          },
        },
        {
          ["goto"] = "stepsNearNorthLever",
          when = {
            { box = { 3893, 4597, 3894, 4599, 0 } },
          },
        },
        {
          id = "getToSouthLever",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_1" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_2" },
                  },
                },
                {
                  ["not"] = { eq = 2, varbit = "COA_MASTABA_LEVER_2" },
                },
              },
            },
          },
        },
        {
          id = "getToNorthLever",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_1" },
                  },
                },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 1, varbit = "COA_MASTABA_LEVER_2" },
                  },
                },
                {
                  ["not"] = { eq = 2, varbit = "COA_MASTABA_LEVER_1" },
                },
              },
            },
          },
        },
        {
          id = "getFirstKey",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { gte = 1, varbit = "COA_MASTABA_LEVER_1" },
                },
              },
            },
          },
        },
        {
          id = "getSecondKey",
          when = {
            {
              ["not"] = {
                any = {
                  { UNSUPPORTED = true },
                  { gte = 1, varbit = "COA_MASTABA_LEVER_2" },
                },
              },
            },
          },
        },
        { id = "enterTomb", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          id = "enterTomb",
          when = {
            {
              ["not"] = { box = { 3842, 4547, 3900, 4603, 0 } },
            },
          },
        },
        {
          id = "leaveNorthLever",
          when = {
            { box = { 3893, 4597, 3894, 4599, 0 } },
          },
        },
        {
          id = "leaveSouthLever",
          when = {
            { box = { 3893, 4552, 3894, 4554, 0 } },
          },
        },
        {
          id = "fightGolemGuard",
          when = {
            { box = { 3856, 4592, 3884, 4599, 0 } },
          },
        },
        { id = "enterGolemArena", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "inspectMurals",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3719, 4674, 3770, 4732, 0 } },
                    { box = { 3845, 4674, 3900, 4732, 0 } },
                  },
                },
                { eq = 1, varbit = "COA_FLOOR_PUZZLE_DISABLED" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchShelvesForUrn",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3719, 4674, 3770, 4732, 0 } },
                    { box = { 3845, 4674, 3900, 4732, 0 } },
                  },
                },
                { eq = 1, varbit = "COA_FLOOR_PUZZLE_DISABLED" },
              },
            },
          },
        },
        {
          id = "solveTilePuzzle",
          when = {
            {
              any = {
                { box = { 3719, 4674, 3770, 4732, 0 } },
                { box = { 3845, 4674, 3900, 4732, 0 } },
              },
            },
          },
        },
        {
          id = "enterTombBasement",
          when = {
            {
              all = {
                { box = { 3842, 4547, 3900, 4603, 0 } },
                { box = { 3856, 4592, 3884, 4599, 0 } },
              },
            },
          },
        },
        {
          id = "enterGolemArenaWithoutFight",
          when = {
            {
              all = {
                { box = { 3842, 4547, 3900, 4603, 0 } },
              },
            },
          },
        },
        { id = "enterTomb", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "inspectMurals",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3719, 4674, 3770, 4732, 0 } },
                    { box = { 3845, 4674, 3900, 4732, 0 } },
                  },
                },
                { eq = 1, varbit = "COA_FLOOR_PUZZLE_DISABLED" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchShelvesForUrn",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3719, 4674, 3770, 4732, 0 } },
                    { box = { 3845, 4674, 3900, 4732, 0 } },
                  },
                },
                { eq = 1, varbit = "COA_FLOOR_PUZZLE_DISABLED" },
              },
            },
          },
        },
        {
          id = "solveTilePuzzle",
          when = {
            {
              any = {
                { box = { 3719, 4674, 3770, 4732, 0 } },
                { box = { 3845, 4674, 3900, 4732, 0 } },
              },
            },
          },
        },
        {
          id = "enterTombBasement",
          when = {
            {
              all = {
                { box = { 3842, 4547, 3900, 4603, 0 } },
                { box = { 3856, 4592, 3884, 4599, 0 } },
              },
            },
          },
        },
        {
          id = "enterGolemArenaWithoutFight",
          when = {
            {
              all = {
                { box = { 3842, 4547, 3900, 4603, 0 } },
              },
            },
          },
        },
        { id = "enterTomb", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "combineJarWithRingOfLife",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "combineJarWithDwellberries",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "searchShelvesForUrn",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3719, 4674, 3770, 4732, 0 } },
                    { box = { 3845, 4674, 3900, 4732, 0 } },
                  },
                },
                { eq = 1, varbit = "COA_FLOOR_PUZZLE_DISABLED" },
              },
            },
          },
        },
        {
          id = "enterTomb",
          when = {
            {
              ["not"] = { box = { 3842, 4547, 3900, 4603, 0 } },
            },
          },
        },
        {
          id = "enterTombBasement",
          when = {
            {
              all = {
                { box = { 3842, 4547, 3900, 4603, 0 } },
                { box = { 3856, 4592, 3884, 4599, 0 } },
              },
            },
          },
        },
        {
          id = "enterGolemArenaWithoutFight",
          when = {
            {
              all = {
                { box = { 3842, 4547, 3900, 4603, 0 } },
              },
            },
          },
        },
        {
          text = "This state should not be reachable, please make a report with a screenshot in the Quest Helper discord.",
          when = {},
        },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "returnToEliasByWalking",
          when = {
            {
              any = {
                { box = { 3719, 4674, 3770, 4732, 0 } },
                { box = { 3845, 4674, 3900, 4732, 0 } },
              },
            },
          },
        },
        {
          id = "returnToEliasByWalkingMidwayGolem",
          when = {
            { box = { 3856, 4592, 3884, 4599, 0 } },
          },
        },
        {
          id = "returnToEliasByWalkingMidway",
          when = {
            { box = { 3842, 4547, 3900, 4603, 0 } },
          },
        },
        { id = "returnToElias", when = {} },
      },
      trackerValue = 18,
    },
    {
      rules = {
        {
          id = "rubbleMiner1",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "rubbleMiner1",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          id = "rubbleMiner2Real",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 24,
    },
    {
      rules = {
        {
          id = "rubbleMiner3",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 26,
    },
    {
      rules = {
        {
          id = "rubbleMiner4",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 28,
    },
    {
      rules = {
        {
          id = "climbUpstairsAndTalkToArrav",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToArrav",
          when = {
            { box = { 2848, 3868, 2858, 3873, 0 } },
          },
        },
        {
          id = "climbUpstairsAndTalkToArrav",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 32,
    },
    {
      rules = {
        {
          id = "searchTapestry",
          when = {
            { box = { 2859, 3865, 2863, 3873, 0 } },
          },
        },
        {
          id = "goToNextRoom",
          when = {
            { box = { 2848, 3868, 2858, 3873, 0 } },
          },
        },
        {
          id = "climbUpstairsAndTalkToArrav",
          when = {
            { box = { 2752, 10240, 2815, 10303, 0 } },
          },
        },
        {
          id = "enterTrollweissCave",
          when = {
            { box = { 2752, 3840, 2815, 3903, 0 } },
          },
        },
        {
          id = "continueThroughTrollheimCave",
          when = {
            { box = { 2752, 10176, 2815, 10239, 0 } },
          },
        },
        { id = "headToTrollheim", when = {} },
      },
      trackerValue = 34,
    },
    { id = "returnToEliasWithBaseItems", trackerValue = 36 },
    { id = "interpretPlansWithElias", trackerValue = 38 },
    { id = "interpretPlansWithElias", trackerValue = 40 },
    { id = "headToZemouregalsBaseAndTalkToElias", trackerValue = 42 },
    {
      rules = {
        {
          id = "passZemouregalsBaseDoor3",
          when = {
            { box = { 3540, 4588, 3576, 4610, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor2",
          when = {
            {
              any = {
                { box = { 3523, 4562, 3535, 4602, 0 } },
                { box = { 3523, 4594, 3539, 4602, 0 } },
              },
            },
          },
        },
        {
          id = "passZemouregalsBaseDoor1",
          when = {
            { box = { 3536, 4547, 3564, 4577, 0 } },
          },
        },
        { id = "enterZemouregalsBase", when = {} },
      },
      trackerValue = 44,
    },
    {
      rules = {
        {
          id = "exitZemouregalsBaseSewer",
          when = {
            { box = { 3712, 4544, 3775, 4607, 0 } },
          },
        },
        {
          id = "enterZemouregalsBaseSewer",
          when = {
            { box = { 3606, 4598, 3613, 4604, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor4",
          when = {
            { box = { 3577, 4592, 3605, 4615, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor3",
          when = {
            { box = { 3540, 4588, 3576, 4610, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor2",
          when = {
            {
              any = {
                { box = { 3523, 4562, 3535, 4602, 0 } },
                { box = { 3523, 4594, 3539, 4602, 0 } },
              },
            },
          },
        },
        {
          id = "passZemouregalsBaseDoor1",
          when = {
            { box = { 3536, 4547, 3564, 4577, 0 } },
          },
        },
        { id = "enterZemouregalsBase", when = {} },
      },
      trackerValue = 46,
    },
    {
      rules = {
        {
          id = "metalDoorSolverReal",
          when = {
            {
              all = {
                { box = { 3590, 4538, 3622, 4597, 0 } },
                {
                  ["not"] = { box = { 3605, 4563, 3614, 4571, 0 } },
                },
                { has = 15114 },
              },
            },
          },
        },
        {
          id = "exitStorageRoom",
          when = {
            {
              all = {
                { box = { 3605, 4563, 3614, 4571, 0 } },
                { has = 15114 },
              },
            },
          },
        },
        {
          id = "openChestForCodeKey",
          when = {
            {
              all = {
                { box = { 3605, 4563, 3614, 4571, 0 } },
              },
            },
          },
        },
        {
          id = "enterStorageRoom",
          when = {
            {
              all = {
                { box = { 3590, 4538, 3622, 4597, 0 } },
                {
                  ["not"] = { has = 15114 },
                },
              },
            },
          },
        },
        {
          id = "exitZemouregalsBaseSewer",
          when = {
            { box = { 3712, 4544, 3775, 4607, 0 } },
          },
        },
        {
          id = "enterZemouregalsBaseSewer",
          when = {
            { box = { 3606, 4598, 3613, 4604, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor4",
          when = {
            { box = { 3577, 4592, 3605, 4615, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor3",
          when = {
            { box = { 3540, 4588, 3576, 4610, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor2",
          when = {
            {
              any = {
                { box = { 3523, 4562, 3535, 4602, 0 } },
                { box = { 3523, 4594, 3539, 4602, 0 } },
              },
            },
          },
        },
        {
          id = "passZemouregalsBaseDoor1",
          when = {
            { box = { 3536, 4547, 3564, 4577, 0 } },
          },
        },
        { id = "enterZemouregalsBase", when = {} },
      },
      trackerValue = 48,
    },
    {
      rules = {
        {
          id = "metalDoorSolverReal",
          when = {
            {
              all = {
                { box = { 3590, 4538, 3622, 4597, 0 } },
                {
                  ["not"] = { box = { 3605, 4563, 3614, 4571, 0 } },
                },
                { has = 15114 },
              },
            },
          },
        },
        {
          id = "exitStorageRoom",
          when = {
            {
              all = {
                { box = { 3605, 4563, 3614, 4571, 0 } },
                { has = 15114 },
              },
            },
          },
        },
        {
          id = "openChestForCodeKey",
          when = {
            {
              all = {
                { box = { 3605, 4563, 3614, 4571, 0 } },
              },
            },
          },
        },
        {
          id = "enterStorageRoom",
          when = {
            {
              all = {
                { box = { 3590, 4538, 3622, 4597, 0 } },
                {
                  ["not"] = { has = 15114 },
                },
              },
            },
          },
        },
        {
          id = "exitZemouregalsBaseSewer",
          when = {
            { box = { 3712, 4544, 3775, 4607, 0 } },
          },
        },
        {
          id = "enterZemouregalsBaseSewer",
          when = {
            { box = { 3606, 4598, 3613, 4604, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor4",
          when = {
            { box = { 3577, 4592, 3605, 4615, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor3",
          when = {
            { box = { 3540, 4588, 3576, 4610, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor2",
          when = {
            {
              any = {
                { box = { 3523, 4562, 3535, 4602, 0 } },
                { box = { 3523, 4594, 3539, 4602, 0 } },
              },
            },
          },
        },
        {
          id = "passZemouregalsBaseDoor1",
          when = {
            { box = { 3536, 4547, 3564, 4577, 0 } },
          },
        },
        { id = "enterZemouregalsBase", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "enterBossRoom",
          when = {
            { box = { 3621, 4578, 3645, 4589, 0 } },
          },
        },
        {
          id = "grappleAcross",
          when = {
            { box = { 3613, 4579, 3625, 4587, 0 } },
          },
        },
        {
          id = "openMetalDoors",
          when = {
            { box = { 3590, 4538, 3622, 4597, 0 } },
          },
        },
        {
          id = "exitZemouregalsBaseSewer",
          when = {
            { box = { 3712, 4544, 3775, 4607, 0 } },
          },
        },
        {
          id = "enterZemouregalsBaseSewer",
          when = {
            { box = { 3606, 4598, 3613, 4604, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor4",
          when = {
            { box = { 3577, 4592, 3605, 4615, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor3",
          when = {
            { box = { 3540, 4588, 3576, 4610, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor2",
          when = {
            {
              any = {
                { box = { 3523, 4562, 3535, 4602, 0 } },
                { box = { 3523, 4594, 3539, 4602, 0 } },
              },
            },
          },
        },
        {
          id = "passZemouregalsBaseDoor1",
          when = {
            { box = { 3536, 4547, 3564, 4577, 0 } },
          },
        },
        { id = "enterZemouregalsBase", when = {} },
      },
      trackerValue = 52,
    },
    {
      rules = {
        {
          id = "fightArrav",
          when = {
            {
              any = {
                { box = { 3621, 4578, 3645, 4589, 0 } },
                { box = { 3613, 4579, 3625, 4587, 0 } },
              },
            },
          },
        },
        {
          id = "openMetalDoors",
          when = {
            { box = { 3590, 4538, 3622, 4597, 0 } },
          },
        },
        {
          id = "exitZemouregalsBaseSewer",
          when = {
            { box = { 3712, 4544, 3775, 4607, 0 } },
          },
        },
        {
          id = "enterZemouregalsBaseSewer",
          when = {
            { box = { 3606, 4598, 3613, 4604, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor4",
          when = {
            { box = { 3577, 4592, 3605, 4615, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor3",
          when = {
            { box = { 3540, 4588, 3576, 4610, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor2",
          when = {
            {
              any = {
                { box = { 3523, 4562, 3535, 4602, 0 } },
                { box = { 3523, 4594, 3539, 4602, 0 } },
              },
            },
          },
        },
        {
          id = "passZemouregalsBaseDoor1",
          when = {
            { box = { 3536, 4547, 3564, 4577, 0 } },
          },
        },
        { id = "enterZemouregalsBase", when = {} },
      },
      trackerValue = 54,
    },
    {
      rules = {
        {
          id = "watchTheDialog",
          when = {
            {
              any = {
                { box = { 3621, 4578, 3645, 4589, 0 } },
                { box = { 3613, 4579, 3625, 4587, 0 } },
              },
            },
          },
        },
        {
          id = "openMetalDoors",
          when = {
            { box = { 3590, 4538, 3622, 4597, 0 } },
          },
        },
        {
          id = "exitZemouregalsBaseSewer",
          when = {
            { box = { 3712, 4544, 3775, 4607, 0 } },
          },
        },
        {
          id = "enterZemouregalsBaseSewer",
          when = {
            { box = { 3606, 4598, 3613, 4604, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor4",
          when = {
            { box = { 3577, 4592, 3605, 4615, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor3",
          when = {
            { box = { 3540, 4588, 3576, 4610, 0 } },
          },
        },
        {
          id = "passZemouregalsBaseDoor2",
          when = {
            {
              any = {
                { box = { 3523, 4562, 3535, 4602, 0 } },
                { box = { 3523, 4594, 3539, 4602, 0 } },
              },
            },
          },
        },
        {
          id = "passZemouregalsBaseDoor1",
          when = {
            { box = { 3536, 4547, 3564, 4577, 0 } },
          },
        },
        { id = "enterZemouregalsBase", when = {} },
      },
      trackerValue = 56,
    },
    { id = "finishQuest", trackerValue = 58 },
  },
  spec = "1.0",
}
