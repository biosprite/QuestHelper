return {
  id = "while_guthix_sleeps",
  title = "While Guthix Sleeps",
  members = true,
  questPoints = 0,
  requirements = {
    other = {
      { text = "(QuestPointRequirement — unsupported)" },
      { text = "(WarriorsGuildAccessRequirement — unsupported)" },
    },
    quests = {
      { title = "Defender Of Varrock" },
      { title = "The Path Of Glouphrie" },
      { title = "Fight Arena" },
      { title = "Dream Mentor" },
      { title = "The Hand In The Sand" },
      { title = "Wanted" },
      { title = "Temple Of The Eye" },
      { title = "A Tail Of Two Cats" },
      { title = "Tears Of Guthix" },
      { title = "Nature Spirit" },
    },
    skills = {
      { level = 72, skill = "Thieving" },
      { level = 67, skill = "Magic" },
      { level = 66, skill = "Agility" },
      { level = 65, skill = "Herblore" },
      { level = 65, skill = "Farming" },
      { level = 62, skill = "Hunter" },
    },
  },
  itemsRequired = {
    { id = 946, name = "Knife" },
    { id = 1511, name = "Logs" },
    { id = 995, name = "Coins", quantity = 520 },
    { id = 5343, name = "Seed dibber (only if not done barb training)" },
    { id = 4542, name = "Lantern lens" },
    { id = 567, name = "Unpowered orb" },
    { id = 1139, name = "Bronze med helm" },
    { id = 1101, name = "Iron chainbody" },
    { id = 4702, name = "Lit sapphire lantern" },
    { id = 9075, name = "Astral rune", quantity = 4 },
    { id = 564, name = "Cosmic rune", quantity = 4 },
    { id = 556, name = "Air rune", quantity = 8 },
    { name = "Runes for any charge orb spell you have the level to cast" },
    { id = -1, name = "Melee weapon", quantity = -1 },
    { id = -1, name = "Magic weapon", quantity = -1 },
    { id = -1, name = "Ranged weapon", quantity = -1 },
    { name = "Food", quantity = -1 },
  },
  recommended = {
    items = {
      { id = 11762, name = "Taverley teleport", quantity = 2 },
      { id = 6063, name = "Khazard teleports, Ardougne cloak or Spirit tree (3)", quantity = 2 },
      { id = 14763, name = "Seers' Village teleport" },
      { id = 14759, name = "Falador teleport", quantity = 4 },
      { name = "Feldip hills teleport or Hunter/Max cape" },
      { id = 3867, name = "Teleport to Burthorpe" },
    },
  },
  enemies = {
    { name = "2 Assassins (level 167)" },
    { name = "2 Mercenary axemen (level 131)" },
    { name = "Mercenary mage (level 112)" },
    { name = "3 Elite Black Knights (level 138)" },
    { name = "Surok Magis (level 265)" },
    { name = "Balance Elemental (level 524)" },
    { name = "2 Tormented Demons (level 450)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "5 Quest Points",
      "80000 Thieving XP",
      "75000 Farming XP",
      "75000 Herblore XP",
      "50000 Hunter XP",
      "1 x Elite black knight armour",
      "1 x Dark squall robes",
      "100 x Death runes from Movario's base",
      "100 x Fire runes from Movario's base",
      "100 x Coal from Movario's base",
      "100 x Magic logs from Movario's base",
      "1 x Duradel's notes, obtainable from Kuradel",
      "Access to Tormented Demons in the Ancient Guthixian Temple",
      "Access to Black Knight Catacombs",
    },
  },
  sections = {
    {
      requirements = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      recommended = {
        { id = 179, name = "Antipoison" },
        { name = "Food", quantity = 15 },
        { id = 11762, name = "Taverley teleport" },
      },
      steps = { "topStep", "goUpLadderNextToIvy", "talkToThaerisk", "killAssassins", "talkToThaeriskAgain" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 500 },
        { id = 946, name = "Knife" },
        { id = 1511, name = "Logs" },
      },
      recommended = {
        { name = "Khazard teleports, Ardougne cloak or Spirit tree (3)", quantity = 2 },
        { name = "Feldip hills teleport or Hunter/Max cape" },
      },
      steps = {
        "talkToLaunderer",
        "talkToHuntingExpert",
        "setupTrap",
        "useFungusOnTrap",
        "waitForBroavToGetTrapped",
        "retrieveBroav",
        "returnBroavToHuntingExpert",
        "goToBrokenTable",
        "dropBroav",
        "useDirtyShirtOnBroav",
        "searchBrokenTable",
      },
      name = "Investigating",
    },
    {
      requirements = {
        { id = 556, name = "Air rune" },
        { id = 555, name = "Water rune" },
        { id = 557, name = "Earth rune" },
        { id = 554, name = "Fire rune" },
        { id = 558, name = "Mind rune" },
      },
      steps = {
        "enterMovarioBase",
        "claimRunes",
        "climbDownMovarioFirstRoom",
        "inspectDoor",
        "useRuneOnDoor",
        "enterDoorToLibrary",
        "solveElectricityPuzzle",
        "enterElectricDoor",
        "searchStaircaseInLibrary",
        "climbStaircaseInLibrary",
        "searchDesk",
        "pickupWasteBasket",
        "searchWasteBasket",
        "useKeyOnBookcase",
        "climbUpHiddenStaircase",
        "searchBed",
        "useKeyOnChest",
        "searchChestForTraps",
        "getNotesFromChest",
        "readNotes1",
        "readNotes2",
        "goDownFromHiddenRoom",
        "inspectPainting",
      },
      name = "Movario's Base",
    },
    { steps = { "takeWeights", "useWeights", "openDoor" }, name = "Weight puzzle" },
    {
      requirements = {
        { id = 4542, name = "Lantern lens" },
        { id = 5343, name = "Seed dibber (only if not done barb training)" },
        { id = 995, name = "Coins", quantity = 20 },
      },
      recommended = {
        { id = 11762, name = "Taverley teleport" },
        { id = 14763, name = "Seers' Village teleport" },
        { id = 14759, name = "Falador teleport", quantity = 2 },
      },
      steps = {
        "goUpToThaeriskWithNotes",
        "killMercenaries",
        "talkToIdria",
        "talkToAkrisae",
        "talkToAkrisaeForTeleport",
        "useOrbOnShadyStranger",
        "talkToAkrisaeAfterOrb",
        "buySnapdragonSeed",
        "getSarimTeleport",
        "talkToBetty",
        "talkToBettyForDye",
        "usePinkDyeOnLanternLens",
        "useLensOnCounter",
        "searchCounterForSeed",
        "talkToThaeriskWithSeed",
        "goPlantSnapdragon",
        "talkToIdriaAfterPlanting",
      },
      name = "Gathering",
    },
    {
      requirements = {
        { name = "(SpellbookRequirement — unsupported)" },
        { id = 9075, name = "Astral rune", quantity = 4 },
        { id = 564, name = "Cosmic rune", quantity = 4 },
        { id = 556, name = "Air rune", quantity = 8 },
      },
      recommended = {
        { id = 11762, name = "Taverley teleport" },
        { id = 14759, name = "Falador teleport" },
        { id = 3867, name = "Teleport to Burthorpe" },
      },
      steps = {
        "activeLunars",
        "contactCyrisus",
        "contactTurael",
        "contactMazchna",
        "contactDuradel",
        "goHarvestSnapdragon",
        "talkToThaeriskWithSnapdragon",
        "useSnapdragonOnSerum",
        "searchDrawersForCharcoalAndPapyrus",
        "enterJailCell",
        "useSerumOnSpy",
        "talkToSpy",
        "giveSketchToIdria",
        "talkToGhommal",
        "talkToHarrallak",
        "talkToSloane",
      },
      name = "United Front",
    },
    {
      requirements = {
        { name = "(SpellbookRequirement — unsupported)" },
        { name = "9 free inventory slots" },
        { id = 1139, name = "Bronze med helm" },
        { id = 1101, name = "Iron chainbody" },
        { id = -1, name = "Magic weapon", quantity = -1 },
        { id = -1, name = "Melee weapon", quantity = -1 },
        { id = 567, name = "Unpowered orb" },
        { name = "Runes for any charge orb spell you have the level to cast" },
      },
      recommended = {
        { name = "Many casts of a Bind spell" },
        { name = "Many casts of a Weaken spell" },
        { name = "Many casts of Low level alchemy spell" },
        { name = "Many casts of a Telekinetic grab" },
        { name = "Many casts of your strongest wind, water, earth, and fire spells" },
        { name = "Food" },
        { id = 143, name = "Prayer potions" },
        { id = 14759, name = "Falador teleport" },
        { id = 48227, name = "Stamina potions" },
      },
      steps = {
        "talkToAkrisaeAfterRecruitment",
        "enterBlackKnightFortress",
        "pushHiddenWall",
        "climbDownBlackKnightBasement",
        "inspectCarvedTile",
        "castChargedOrbOnTile",
        "enterCatacombs",
        "jumpBridge",
        "climbWallInCatacombs",
        "useWesternSolidDoor",
        "enterNorthernSolidDoor",
        "killKnightsForEliteArmour",
        "searchWardrobeForEliteArmour",
        "searchKeyRack",
        "searchWardrobeForSquallRobes",
        "searchDeskForTeleorb",
        "searchDeskForLawAndDeathRune",
        "searchDeskForLobster",
        "leaveSolidDoor",
        "openSilifsCell",
        "useLobsterOnSilif",
        "useRestoreOnSilif",
        "giveSilifEliteArmour",
        "talkToSilifToFollow",
        "enterNorthernSolidDoorAgain",
        "goNearMap",
        "talkToSilifAtMap",
        "climbUpCatacombLadder",
        "defeatSurokSidebar",
        "plantOrbOnSurok",
        "talkToAkrisaeAfterSurok",
      },
      name = "Infiltration",
    },
    {
      steps = {
        "enterCellWithRobesOn",
        "goDownForOrbAndRunes",
        "takeRunes",
        "takeStrangeTeleorb",
        "goUpToUseTeleorb",
        "standAtTeleportSpot",
        "activateStrangeTeleorb",
        "climbIceWall",
        "jumpToLedge",
      },
      name = "Confrontation",
    },
    {
      requirements = {
        { name = "Full dark squall outfit" },
        { id = 4702, name = "Lit sapphire lantern" },
        { name = "16 free inventory slots" },
        { id = 48227, name = "Stamina potions", quantity = 2 },
      },
      recommended = {
        { id = 3867, name = "Games necklace" },
        { name = "Food" },
        { id = 143, name = "Prayer potions" },
      },
      steps = {
        "talkToIdriaAfterChapel",
        "teleportToJuna",
        "talkToMovario",
        "useLitSapphireLanternOnLightCreature",
        "searchRemainsForSpade",
        "searchRemainsForHammerAndChisel",
        "useSpadeOnFireRocks",
        "useChiselOnFireBrazier",
        "useSpadeOnEarthRocks",
        "useChiselOnEarthBrazier",
        "useChiselOnAirBrazier",
        "useChiselOnWaterBrazier",
        "useOrbOnAirRecessedBlock",
        "useOrbOnFireRecessedBlock",
        "useOrbOnEarthRecessedBlock",
        "climbWallNextToSkullF0ToF1",
        "useOrbOnWaterRecessedBlock",
        "useFireBlockOnRecess",
        "climbDownFromSkullF2ToF1",
        "enterWestCavity",
        "useAirBlockOnRecess",
        "leaveAirRecess",
        "enterMiddleCavity",
        "useEarthBlockOnRecess",
        "leaveEarthRecess",
        "enterEastCavity",
        "useWaterBlockOnRecess",
        "leaveWaterRecess",
        "climbUpToCubeF0ToF1",
        "touchCube",
        "enterSkull",
      },
      name = "Delving Deeper",
    },
    {
      requirements = {
        { id = -1, name = "Melee weapon", quantity = -1 },
        { id = -1, name = "Ranged weapon", quantity = -1 },
        { id = -1, name = "Magic weapon", quantity = -1 },
      },
      recommended = {
        { id = 3867, name = "Games necklace" },
        { name = "Food" },
        { id = 3030, name = "Super restore potions", quantity = 4 },
      },
      steps = {
        "approachStoneOfJas",
        "fightBalanceElemental",
        "touchStone",
        "talkToMovarioAtStone",
        "fightTormentedDemons",
        "teleportWithIdria",
        "finishQuest",
      },
      name = "The Stone",
    },
  },
  shared = {
    enterLibrary = {
      rules = {
        {
          id = "enterDoorToLibrary",
          when = {
            { box = { 4207, 4973, 4214, 4986, 0 } },
          },
        },
        { ["goto"] = "goDoDoorPuzzle", when = {} },
      },
    },
    goDoDoorPuzzle = {
      rules = {
        {
          id = "inspectDoor",
          when = {
            { box = { 4207, 4973, 4214, 4986, 0 } },
          },
        },
        {
          id = "climbDownMovarioFirstRoom",
          when = {
            {
              all = {
                { box = { 4097, 4931, 4156, 4988, 0 } },
                { eq = 1, varbit = "WGS_MOVARIO_RUNE_CHEST" },
              },
            },
          },
        },
        {
          id = "claimRunes",
          when = {
            { box = { 4097, 4931, 4156, 4988, 0 } },
          },
        },
        { id = "enterMovarioBase", when = {} },
      },
    },
    goIntoAbyss = {
      rules = {
        {
          id = "useLitSapphireLanternOnLightCreature",
          when = {
            { box = { 3205, 9484, 3263, 9537, 0 } },
          },
        },
        { id = "teleportToJuna", when = {} },
      },
    },
    goPlantSnapdragon = {
      rules = {
        { ["goto"] = "goToF3WhiteKnight", when = {} },
      },
      text = "Plant the enriched snapdragon seed in the herb patch on the top floor of the west side of the White Knights' Castle.",
    },
    goToF3WhiteKnight = {
      rules = {
        {
          highlights = {
            { coords = { 2957, 3338, 2 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
          },
          text = "",
          when = {
            { box = { 2954, 3327, 2998, 3353, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2961, 3339, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
          },
          text = "",
          when = {
            { box = { 2954, 3327, 2998, 3353, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2955, 3339, 0 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
          },
          text = "",
          when = {},
        },
      },
    },
    goTrapBroav = {
      rules = {
        {
          id = "returnBroavToHuntingExpert",
          when = {
            { has = 14459 },
          },
        },
        {
          id = "retrieveBroav",
          when = {
            { eq = 4, varbit = "WGS_PIT_TRAP_BROAV" },
          },
        },
        {
          id = "waitForBroavToGetTrapped",
          when = {
            { gte = 2, varbit = "WGS_PIT_TRAP_BROAV" },
          },
        },
        {
          id = "useFungusOnTrap",
          when = {
            { eq = 1, varbit = "WGS_PIT_TRAP_BROAV" },
          },
        },
        { id = "setupTrap", when = {} },
      },
    },
    goUpFromLibrary = {
      rules = {
        {
          id = "useKeyOnBookcase",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { gte = 19, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "searchWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { has = 40944 },
              },
            },
          },
        },
        {
          id = "pickupWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
              },
            },
          },
        },
        {
          id = "searchDesk",
          when = {
            { box = { 4169, 4942, 4189, 4962, 1 } },
          },
        },
        { ["goto"] = "goUpToF1Movario", when = {} },
      },
    },
    goUpToF1Movario = {
      rules = {
        {
          id = "climbStaircaseInLibrary",
          when = {
            {
              all = {
                { box = { 4180, 4949, 4183, 4952, 0 } },
                { eq = 1, varbit = "WGS_STAIR_TRAP_DEAD" },
              },
            },
          },
        },
        {
          id = "searchStaircaseInLibrary",
          when = {
            { box = { 4180, 4949, 4183, 4952, 0 } },
          },
        },
        {
          id = "enterElectricDoor",
          when = {
            { box = { 4166, 4946, 4190, 4968, 0 } },
          },
        },
        { ["goto"] = "enterLibrary", when = {} },
      },
    },
    goUpToF2Movario = {
      rules = {
        {
          id = "climbUpHiddenStaircase",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { gte = 19, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "searchWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 40944 },
              },
            },
          },
        },
        {
          id = "pickupWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
              },
            },
          },
        },
        { ["goto"] = "goUpToF1Movario", when = {} },
      },
    },
    solveWeightPuzzle = {
      rules = {
        { id = "takeWeights", when = {} },
      },
    },
  },
  stepDefs = {
    activateStrangeTeleorb = {
      id = "activateStrangeTeleorb",
      requires = {
        { id = 14534, name = "Strange teleorb" },
      },
      text = "Activate the strange teleorb. Make sure your law and death rune are not in a rune pouch.",
    },
    activeLunars = {
      id = "activeLunars",
      highlights = {
        { coords = { 2158, 3864, 0 }, kind = "object", name = "ASTRAL_ALTAR" },
      },
      requires = {
        { id = 9075, name = "Astral rune", quantity = 4 },
        { id = 564, name = "Cosmic rune", quantity = 4 },
        { id = 556, name = "Air rune", quantity = 8 },
      },
      text = "Activate the lunar spellbook for NPC Contact. Either use the altar on Lunar Isle, your POH altar, or your Magic Cape.",
    },
    approachStoneOfJas = {
      id = "approachStoneOfJas",
      highlights = {
        { coords = { 4139, 4383, 0 }, kind = "object", name = "LUC2_STONE_OF_JAS_NAMED_NOOP" },
      },
      text = "Head through the now open entrance to the south and approach the Stone of Jas, ready to fight.",
    },
    buySnapdragonSeed = {
      id = "buySnapdragonSeed",
      dialog = { "Could I have that seed?", "Sounds good to me." },
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      text = "Get a snapdragon seed from Thaerisk for free.",
    },
    castChargedOrbOnTile = {
      id = "castChargedOrbOnTile",
      highlights = {
        { coords = { 1870, 4237, 0 }, kind = "object", name = "WGS_BLACK_KNIGHTS_TUNNEL_MULTI" },
      },
      requires = {
        { id = 567, name = "Unpowered orb" },
      },
      text = "Cast one of the charge orb spells on the tile.",
    },
    claimRunes = {
      id = "claimRunes",
      highlights = {
        { coords = { 4124, 4984, 0 }, kind = "object", name = "WGS_MOVARIO_RUNE_CHEST" },
      },
      text = "Search the open chest in the far north of the area for some runes.",
    },
    climbDownBlackKnightBasement = {
      id = "climbDownBlackKnightBasement",
      highlights = {
        { coords = { 3016, 3519, 0 }, kind = "object", name = "KR_BKF_BASEMENT_LADDERTOP" },
      },
      text = "Go down the ladder.",
    },
    climbDownFromSkullF1ToF0 = {
      id = "climbDownFromSkullF1ToF0",
      highlights = {
        { coords = { 4061, 4555, 1 }, kind = "object", name = "LUC2_GT_CLIMB_TRIGGER" },
      },
      text = "Climb back down.",
    },
    climbDownFromSkullF2ToF1 = {
      id = "climbDownFromSkullF2ToF1",
      highlights = {
        { coords = { 4060, 4553, 2 }, kind = "object", name = "LUC2_GT_CLIMB_TRIGGER" },
      },
      substeps = {
        { id = "climbDownFromSkullF1ToF0" },
      },
      text = "Climb back down.",
    },
    climbDownMovarioFirstRoom = {
      id = "climbDownMovarioFirstRoom",
      highlights = {
        { coords = { 4117, 4973, 0 }, kind = "object", name = "LUC2_MOV_STEPS_DOWN" },
      },
      text = "Climb down the stairs to the north-west.",
    },
    climbIceWall = {
      id = "climbIceWall",
      highlights = {
        { coords = { 2942, 3822, 0 }, kind = "object", name = "LUC2_OUTPOST_WALL_CLIMABLE" },
      },
      text = "Climb the ice wall in the north-east, next to the chaos temple.",
    },
    climbStaircaseInLibrary = {
      id = "climbStaircaseInLibrary",
      highlights = {
        { coords = { 4182, 4951, 0 }, kind = "object", name = "LUC2_MOV_SPIRAL_STAIRS" },
      },
      text = "Climb up the spiral staircase.",
    },
    climbUpCatacombLadder = {
      id = "climbUpCatacombLadder",
      highlights = {
        { coords = { 4142, 4855, 1 }, kind = "object", name = "LUC2_DARKSQUALL_LADDER" },
      },
      requires = {
        { name = "Dark squall hood" },
        { name = "Dark squall robe top" },
        { name = "Dark squall robe bottom" },
      },
      text = "Climb up the ladder to the east, ready to fight Surok.",
    },
    climbUpHiddenStaircase = {
      id = "climbUpHiddenStaircase",
      highlights = {
        {
          coords = { 4173, 4956, 1 },
          kind = "object",
          name = "LUC2_MOVARIO_MECHANICAL_STAIRS_COMPLETE",
        },
      },
      text = "Go up the stairs that appeared.",
    },
    climbUpToCubeF0ToF1 = {
      id = "climbUpToCubeF0ToF1",
      highlights = {
        { coords = { 4061, 4554, 0 }, kind = "object", name = "LUC2_GT_TEMPLE_WALL_CLIMB1" },
      },
      substeps = {
        { id = "climbUpToCubeF1ToF2" },
      },
      text = "Climb up the walls to the south.",
    },
    climbUpToCubeF1ToF2 = {
      id = "climbUpToCubeF1ToF2",
      highlights = {
        { coords = { 4060, 4552, 1 }, kind = "object", name = "LUC2_GT_TEMPLE_WALL_CLIMB2" },
      },
      text = "Climb up the walls to the south.",
    },
    climbWallInCatacombs = {
      id = "climbWallInCatacombs",
      highlights = {
        { coords = { 4134, 4725, 1 }, kind = "object", name = "LUC2_DWT_WALL_CLIMB" },
      },
      text = "Climb up the northern wall in the north-east area.",
    },
    climbWallNextToSkullF0ToF1 = {
      id = "climbWallNextToSkullF0ToF1",
      highlights = {
        { coords = { 4061, 4554, 0 }, kind = "object", name = "LUC2_GT_TEMPLE_WALL_CLIMB1" },
      },
      substeps = {
        { id = "climbWallNextToSkullF1ToF2" },
      },
      text = "Climb up the walls to the south.",
    },
    climbWallNextToSkullF1ToF2 = {
      id = "climbWallNextToSkullF1ToF2",
      highlights = {
        { coords = { 4060, 4552, 1 }, kind = "object", name = "LUC2_GT_TEMPLE_WALL_CLIMB2" },
      },
      text = "Climb up the walls to the south.",
    },
    contactCyrisus = {
      id = "contactCyrisus",
      requires = {
        { id = 9075, name = "Astral rune" },
        { id = 564, name = "Cosmic rune" },
        { id = 556, name = "Air rune", quantity = 2 },
      },
      text = "Use NPC Contact to talk to Cyrisus.",
    },
    contactDuradel = {
      id = "contactDuradel",
      dialog = { "I need to talk to you about Lucien." },
      requires = {
        { id = 9075, name = "Astral rune" },
        { id = 564, name = "Cosmic rune" },
        { id = 556, name = "Air rune", quantity = 2 },
      },
      text = "Use NPC Contact to talk to Duradel, or go talk to him in Shilo Village.",
    },
    contactMazchna = {
      id = "contactMazchna",
      dialog = { "I need to talk to you about Lucien." },
      requires = {
        { id = 9075, name = "Astral rune" },
        { id = 564, name = "Cosmic rune" },
        { id = 556, name = "Air rune", quantity = 2 },
      },
      text = "Use NPC Contact to talk to Mazchna, or go talk to him in Canifis.",
    },
    contactTurael = {
      id = "contactTurael",
      dialog = { "I need to talk to you about Lucien." },
      requires = {
        { id = 9075, name = "Astral rune" },
        { id = 564, name = "Cosmic rune" },
        { id = 556, name = "Air rune", quantity = 2 },
      },
      text = "Use NPC Contact to talk to Turael, or go talk to him in Burthorpe.",
    },
    defeatSurokSidebar = {
      id = "defeatSurokSidebar",
      highlights = {
        { coords = { 4145, 4850, 2 }, kind = "tile" },
      },
      info = {
        "He has three special attacks:",
        "1. A henchman appears. Cast 'Weaken' on a 'Strong' one, or 'Bind' on a 'Agile' one. If they reach you you will take 40+ damage.",
        "2. Surok throws an explosive orb. You must telegrab it, and then alch it, or you will take 45+ damage.",
        "3. Surok casts a surge attack. Cast the opposite elemental spell back. Cast Air for Earth, Water for Fire, Earth for Air, Fire for Water.",
      },
      substeps = {
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
        },
      },
      text = "Defeat Surok. You must use magic to hurt him. You cannot use powered staves.",
    },
    dropBroav = {
      id = "dropBroav",
      requires = {
        { id = 14533, name = "Broav" },
      },
      text = "Drop your broav.",
    },
    enterBlackKnightFortress = {
      id = "enterBlackKnightFortress",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3016, 3514, 0 }, kind = "object", name = "BKFORTRESSDOOR1" },
      },
      requires = {
        { id = 1101, name = "Iron chainbody" },
        { id = 1139, name = "Bronze med helm" },
        { id = 567, name = "Unpowered orb" },
      },
      text = "Enter the Black Knights' Fortress. Akrisae will give you a one-off teleport there.",
    },
    enterCatacombShortcut = {
      id = "enterCatacombShortcut",
      highlights = {
        { coords = { 4117, 4689, 1 }, kind = "object", name = "LUC2_DWT_DOOR_STRONG_OUTER" },
      },
      text = "Enter the solid door shortcut just to the north-east.",
    },
    enterCatacombs = {
      id = "enterCatacombs",
      highlights = {
        { coords = { 1870, 4237, 0 }, kind = "object", name = "WGS_BLACK_KNIGHTS_TUNNEL_MULTI" },
      },
      text = "Enter the tile trapdoor.",
    },
    enterCellWithRobesOn = {
      id = "enterCellWithRobesOn",
      dialog = { "I'm ready." },
      highlights = {
        { coords = { 2988, 3343, 0 }, kind = "object", name = "WGS_PRISON_DOOR_LOCKED" },
      },
      requires = {
        { name = "Dark squall hood" },
        { name = "Dark squall robe top" },
        { name = "Dark squall robe bottom" },
      },
      substeps = {
        { id = "talkToSilifForRobes" },
      },
      text = "Enter the cell near Akrisae.",
    },
    enterDoorToLibrary = {
      id = "enterDoorToLibrary",
      highlights = {
        { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
      },
      text = "Enter the old battered door. You must weight over 0kg to enter.",
    },
    enterEastCavity = {
      id = "enterEastCavity",
      highlights = {
        { coords = { 4069, 4557, 0 }, kind = "object", name = "LUC2_GT_GIANT_SKULL_BOTTOM" },
      },
      text = "Enter the eastern cavity.",
    },
    enterElectricDoor = {
      id = "enterElectricDoor",
      highlights = {
        { coords = { 4181, 4953, 0 }, kind = "object", name = "LUC2_MOV_ELECTRIC_RAIL_GATE_MULTI" },
      },
      text = "Enter the gate to the staircase.",
    },
    enterJailCell = {
      id = "enterJailCell",
      highlights = {
        { coords = { 2988, 3343, 0 }, kind = "object", name = "WGS_PRISON_DOOR_LOCKED" },
      },
      text = "Enter the cell just north of Thaerisk.",
    },
    enterMiddleCavity = {
      id = "enterMiddleCavity",
      highlights = {
        { coords = { 4063, 4554, 0 }, kind = "object", name = "LUC2_GT_GIANT_SKULL_BOTTOM" },
      },
      text = "Enter the middle cavity.",
    },
    enterMovarioBase = {
      id = "enterMovarioBase",
      highlights = {
        { coords = { 2519, 3249, 0 }, kind = "object", name = "WGS_BF_TABLE_BROKEN2_OPEN" },
      },
      text = "Enter Movario's base under the broken table in the Khazard Battlefield.",
    },
    enterNorthernSolidDoor = {
      id = "enterNorthernSolidDoor",
      highlights = {
        { coords = { 4104, 4799, 2 }, kind = "object", name = "LUC2_DARKSQUALL_BASE_MAIN_DOOR_ACTIVE" },
      },
      text = "Enter the most northern solid door.",
    },
    enterNorthernSolidDoorAgain = {
      id = "enterNorthernSolidDoorAgain",
      highlights = {
        { coords = { 4104, 4799, 2 }, kind = "object", name = "LUC2_DARKSQUALL_BASE_MAIN_DOOR_ACTIVE" },
      },
      text = "Enter the most northern solid door again.",
    },
    enterSkull = {
      id = "enterSkull",
      highlights = {
        { coords = { 4063, 4548, 2 }, kind = "object", name = "LUC2_GT_MAIN_TEMPLE_DOOR" },
      },
      text = "Enter the skull's mouth to the south.",
    },
    enterWestCavity = {
      id = "enterWestCavity",
      highlights = {
        { coords = { 4057, 4557, 0 }, kind = "object", name = "LUC2_GT_GIANT_SKULL_BOTTOM" },
      },
      text = "Enter the western cavity.",
    },
    fightBalanceElemental = {
      id = "fightBalanceElemental",
      highlights = {
        { coords = { 4139, 4383, 0 }, kind = "tile" },
      },
      info = {
        "As its health gets lower, it starts to attack faster.",
        " When it has a fire head, it attacks with ranged.",
        "When it has an air head, it attacks with melee.",
        "When it has a water head, it attacks with magic.",
      },
      text = "Fight the Balance Elemental. You need all 3 combat styles to defeat it.",
    },
    fightTormentedDemons = {
      id = "fightTormentedDemons",
      highlights = {
        { coords = { 4139, 4383, 0 }, kind = "tile" },
      },
      text = "Defeat the Tormented Demons. Your stats are 255 each.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      text = "Return to Akrisae in the White Knights' Castle, on the ground floor on the east side, to finish the quest!",
    },
    getNotesFromChest = {
      id = "getNotesFromChest",
      highlights = {
        { coords = { 4179, 4954, 2 }, kind = "object", name = "LUC2_MOVARIO_BED_CHEST_OPEN" },
        { kind = "object", name = "LUC2_MOVARIO_BED_CHEST_CLOSED_SEARCH" },
      },
      text = "Take the second pair of notes from the bed chest.",
    },
    getSarimTeleport = {
      id = "getSarimTeleport",
      dialog = { "Could you teleport me to Port Sarim?", "Yes." },
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      requires = {
        { id = 5300, name = "Snapdragon seed" },
        { id = 4542, name = "Lantern lens" },
        { id = 995, name = "Coins", quantity = 20 },
      },
      text = "Talk to Thaerisk to teleport to Port Sarim.",
    },
    giveSilifEliteArmour = {
      id = "giveSilifEliteArmour",
      highlights = {
        { coords = { 4134, 4790, 2 }, kind = "tile" },
        { id = 14494, kind = "item" },
      },
      text = "Use the elite black armour on Silif.",
    },
    giveSketchToIdria = {
      id = "giveSketchToIdria",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      requires = {
        { id = 14489, name = "Suspect sketch" },
      },
      substeps = {
        { id = "talkToIdriaAfterSketch" },
      },
      text = "Use the sketch on Idria.",
    },
    goDownForOrbAndRunes = {
      id = "goDownForOrbAndRunes",
      highlights = {
        { coords = { 4142, 4855, 2 }, kind = "object", name = "LUC2_DARKSQUALL_LADDERTOP" },
      },
      text = "Climb down the ladder to retrieve a strange teleorb and runes.",
    },
    goDownFromHiddenRoom = {
      id = "goDownFromHiddenRoom",
      highlights = {
        { coords = { 4173, 4956, 2 }, kind = "object", name = "LUC2_MOV_SPIRAL_STAIRS_TOP_SMALL" },
      },
      text = "Go back downstairs.",
    },
    goDownToF1MovarioBase = {
      id = "goDownToF1MovarioBase",
      highlights = {
        { coords = { 4173, 4956, 2 }, kind = "object", name = "LUC2_MOV_SPIRAL_STAIRS_TOP_SMALL" },
      },
      text = "Go back downstairs.",
    },
    goFromF1ToF0WhiteKnight = {
      id = "goFromF1ToF0WhiteKnight",
      highlights = {
        { coords = { 2955, 3338, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Return to Idria downstairs near Thaerisk.",
    },
    goFromF1ToF0WhiteKnightThaerisk = {
      id = "goFromF1ToF0WhiteKnightThaerisk",
      highlights = {
        { coords = { 2955, 3338, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Return to Thaerisk downstairs.",
    },
    goFromF2ToF1WhiteKnight = {
      id = "goFromF2ToF1WhiteKnight",
      highlights = {
        { coords = { 2960, 3339, 2 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Return to Idria downstairs near Thaerisk.",
    },
    goFromF2ToF1WhiteKnightThaerisk = {
      id = "goFromF2ToF1WhiteKnightThaerisk",
      highlights = {
        { coords = { 2960, 3339, 2 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Return to Thaerisk downstairs.",
    },
    goFromF3ToF2WhiteKnight = {
      id = "goFromF3ToF2WhiteKnight",
      highlights = {
        { coords = { 2958, 3338, 3 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Return to Idria downstairs near Thaerisk.",
    },
    goFromF3ToF2WhiteKnightThaerisk = {
      id = "goFromF3ToF2WhiteKnightThaerisk",
      highlights = {
        { coords = { 2958, 3338, 3 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Return to Thaerisk downstairs.",
    },
    goHarvestSnapdragon = {
      id = "goHarvestSnapdragon",
      rules = {
        {
          highlights = {
            { coords = { 2962, 3338, 3 }, kind = "object", name = "WGS_RICH_SNAPDRAGON_HERB_FULLYGROWN" },
          },
          text = "",
          when = {
            { box = { 2954, 3327, 2998, 3353, 3 } },
          },
        },
        { ["goto"] = "goToF3WhiteKnight", when = {} },
      },
      text = "Go back onto the normal spellbook, then go harvest the enriched snapdragon in the herb patch on the top floor of the west side of the White Knights' Castle.",
    },
    goNearMap = {
      id = "goNearMap",
      highlights = {
        { coords = { 4120, 4840, 1 }, kind = "tile" },
      },
      text = "Stand near the map just east of the door until Silif talks about it.",
    },
    goToBrokenTable = {
      id = "goToBrokenTable",
      highlights = {
        { coords = { 2519, 3248, 0 }, kind = "tile" },
      },
      requires = {
        { id = 14533, name = "Broav" },
      },
      text = "Go to the broken table in the middle of the Khazard side of the Khazard-Gnome battlefield.",
    },
    goToF1WarriorsGuild = {
      id = "goToF1WarriorsGuild",
      highlights = {
        { coords = { 2839, 3537, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Talk to Sloane in the middle of the first floor of the Warriors' Guild.",
    },
    goUpLadderNextToIvy = {
      id = "goUpLadderNextToIvy",
      highlights = {
        { coords = { 2915, 3450, 0 }, kind = "object", name = "WGS_TAVERLEY_LADDER" },
      },
      text = "Go up the ladder next to Ivy.",
    },
    goUpToThaeriskWithNotes = {
      id = "goUpToThaeriskWithNotes",
      highlights = {
        { coords = { 2915, 3450, 0 }, kind = "object", name = "WGS_TAVERLEY_LADDER" },
      },
      requires = {
        { id = 14464, name = "Movario's notes (volume 1)" },
        { id = 14465, name = "Movario's notes (volume 2)" },
      },
      substeps = {
        { id = "talkToThaeriskWithNotes" },
        { id = "goUpToThaeriskWithoutNotes" },
        { id = "talkToThaeriskWithoutNotes" },
      },
      text = "Return to Thaerisk upstairs in Taverley with the notes.",
    },
    goUpToThaeriskWithoutNotes = {
      id = "goUpToThaeriskWithoutNotes",
      highlights = {
        { coords = { 2915, 3450, 0 }, kind = "object", name = "WGS_TAVERLEY_LADDER" },
      },
      text = "Return to Thaerisk upstairs in Taverley",
    },
    goUpToUseTeleorb = {
      id = "goUpToUseTeleorb",
      highlights = {
        { coords = { 4142, 4855, 1 }, kind = "object", name = "LUC2_DARKSQUALL_LADDER" },
      },
      requires = {
        { id = 14534, name = "Strange teleorb" },
        { id = 563, name = "Law rune" },
        { id = 560, name = "Death rune" },
      },
      text = "Climb back up the ladder to the east.",
    },
    inspectCarvedTile = {
      id = "inspectCarvedTile",
      highlights = {
        { coords = { 1870, 4237, 0 }, kind = "object", name = "WGS_BLACK_KNIGHTS_TUNNEL_MULTI" },
      },
      text = "Inspect the tile on the floor on the east side of the room.",
    },
    inspectDoor = {
      id = "inspectDoor",
      highlights = {
        { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
      },
      text = "Inspect the old battered door.",
    },
    inspectPainting = {
      id = "inspectPainting",
      dialog = { "Pull the lever." },
      highlights = {
        { coords = { 4179, 4948, 1 }, kind = "object", name = "LUC2_MOVARIO_BASE_PAINTING" },
      },
      text = "Inspect the painting in the south of the room.",
    },
    jumpBridge = {
      id = "jumpBridge",
      highlights = {
        { coords = { 4112, 4697, 1 }, kind = "object", name = "LUC2_DK_CATA_BRIDGE_JUMP_SOUTH" },
      },
      text = "Jump over the west bridge.",
    },
    jumpToLedge = {
      id = "jumpToLedge",
      highlights = {
        { coords = { 2943, 3822, 1 }, kind = "object", name = "LUC2_SNOW_ROCK_TOP_JUMP" },
      },
      text = "Jump across the ledge, and watch the following cutscene.",
    },
    killAssassins = {
      id = "killAssassins",
      highlights = {
        { coords = { 2909, 3449, 1 }, kind = "tile" },
      },
      text = "Kill the assassins. Use Protect from Ranged. If one says 'Now!' they will fire a hard-hitting ranged attack if not prayed against. Straight after, the other will say 'Nothing personal, adventurer', they will teleport to you and dragon dagger spec you. Protect from Melee straight after the strong ranged attack hits to be safe.",
    },
    killKnightsForEliteArmour = {
      id = "killKnightsForEliteArmour",
      highlights = {
        { coords = { 4122, 4849, 1 }, kind = "tile" },
      },
      requires = {
        { id = 14494, name = "Elite black full helm" },
        { id = 14492, name = "Elite black platebody" },
        { id = 14490, name = "Elite black platelegs" },
      },
      text = "Kill elite black knights for their full armour set.",
    },
    killMercenaries = {
      id = "killMercenaries",
      highlights = {
        { coords = { 2657, 3501, 0 }, kind = "tile" },
      },
      text = "Kill the mercenaries just north of McGrubor's Wood. You can also destroy Movario's notes now.",
    },
    leaveAirRecess = {
      id = "leaveAirRecess",
      highlights = {
        { coords = { 4109, 5113, 0 }, kind = "object", name = "LUC2_GUTHIX_TEMPLE_FLOOR_LIGHT3" },
      },
      text = "Return back to the main area.",
    },
    leaveEarthRecess = {
      id = "leaveEarthRecess",
      highlights = {
        { coords = { 4143, 5103, 0 }, kind = "object", name = "LUC2_GUTHIX_TEMPLE_FLOOR_LIGHT2" },
      },
      text = "Return back to the main area.",
    },
    leaveSolidDoor = {
      id = "leaveSolidDoor",
      highlights = {
        {
          coords = { 4113, 4841, 1 },
          kind = "object",
          name = "LUC2_DARKSQUALL_BASE_MAIN_DOOR_EXIT_ACTIVE",
        },
      },
      text = "Return back through the solid door to the south.",
    },
    leaveWaterRecess = {
      id = "leaveWaterRecess",
      highlights = {
        { coords = { 4126, 5081, 0 }, kind = "object", name = "LUC2_GUTHIX_TEMPLE_FLOOR_LIGHT1" },
      },
      text = "Return back to the main area.",
    },
    openDoor = {
      id = "openDoor",
      highlights = {
        { coords = { 4187, 4953, 1 }, kind = "object", name = "LUC2_MOV_BARRACKS_DOOR_BACKING_01" },
      },
      text = "Leave through the door in the north-east.",
    },
    openSilifsCell = {
      id = "openSilifsCell",
      highlights = {
        { coords = { 4132, 4791, 2 }, kind = "object", name = "LUC2_DARKSQUALL_CELL_DOOR_CLOSED" },
      },
      requires = {
        { id = 14496, name = "Cell key" },
      },
      text = "Open Silif's cell door in the north-east of the area.",
    },
    pickupWasteBasket = {
      id = "pickupWasteBasket",
      highlights = {
        { coords = { 4177, 4955, 1 }, kind = "object", name = "LUC2_MOV_WASTEPAPERBASKET" },
      },
      text = "Pick-up the waste-paper basket west of the desk.",
    },
    plantOrbOnSurok = {
      id = "plantOrbOnSurok",
      highlights = {
        { coords = { 4145, 4850, 2 }, kind = "tile" },
      },
      requires = {
        { name = "Teleorb" },
      },
      text = "Use the teleorb on Surok Magis.",
    },
    pushHiddenWall = {
      id = "pushHiddenWall",
      highlights = {
        { coords = { 3016, 3517, 0 }, kind = "object", name = "BKSECRETDOOR" },
      },
      text = "Push the wall to enter a secret room.",
    },
    readNotes1 = {
      id = "readNotes1",
      requires = {
        { id = 14464, name = "Movario's notes (volume 1)" },
      },
      text = "Read Movario's notes (vol. 1).",
    },
    readNotes2 = {
      id = "readNotes2",
      requires = {
        { id = 14465, name = "Movario's notes (volume 2)" },
      },
      text = "Read Movario's notes (vol. 2).",
    },
    retrieveBroav = {
      id = "retrieveBroav",
      highlights = {
        { coords = { 2499, 2910, 0 }, kind = "object", name = "WGS_PIT_TRAP_BROAV_CAUGHT" },
      },
      text = "Dismantle the trap to retrieve the broav.",
    },
    returnBroavToHuntingExpert = {
      id = "returnBroavToHuntingExpert",
      dialog = { "Do you think you could train this broav for me?", "A creature to help track down a person." },
      highlights = {
        { coords = { 2525, 2916, 0 }, kind = "npc", name = "HUNTING_JUNGLE_INFORMATION" },
      },
      requires = {
        { id = 14459, name = "Unconscious broav" },
      },
      text = "Bring the unconscious broav to the Feldip Hills hunting expert.",
    },
    searchBed = {
      id = "searchBed",
      highlights = {
        { coords = { 4179, 4954, 2 }, kind = "object", name = "LUC2_MOVARIO_BED_CHEST_BED" },
      },
      text = "Search the bed.",
    },
    searchBrokenTable = {
      id = "searchBrokenTable",
      highlights = {
        { coords = { 2519, 3249, 0 }, kind = "object", name = "WGS_MOVARIO_BASE_TABLE_TUNNEL_MULTI" },
      },
      text = "Search the broken table.",
    },
    searchChestForTraps = {
      id = "searchChestForTraps",
      highlights = {
        { coords = { 4179, 4954, 2 }, kind = "object", name = "LUC2_MOVARIO_BED_CHEST_CLOSED_SEARCH" },
      },
      text = "RIGHT-CLICK search the bed chest for traps.",
    },
    searchCounterForSeed = {
      id = "searchCounterForSeed",
      highlights = {
        { coords = { 3013, 3258, 0 }, kind = "object", name = "HANDSAND_COUNTER_MULTILOC" },
      },
      text = "Take the seed from Betty's counter.",
    },
    searchDesk = {
      id = "searchDesk",
      highlights = {
        { coords = { 4178, 4955, 1 }, kind = "object", name = "LUC2_MOV_DESK_EMPTY" },
      },
      substeps = {
        { id = "goDownToF1MovarioBase" },
      },
      text = "Search the desk north-west of the staircase.",
    },
    searchDeskForLawAndDeathRune = {
      id = "searchDeskForLawAndDeathRune",
      highlights = {
        { coords = { 4113, 4849, 1 }, kind = "object", name = "LUC2_DARKSQUALL_DESK_RUNES_MULTI" },
      },
      text = "Search the west desk for a law and death rune.",
    },
    searchDeskForLobster = {
      id = "searchDeskForLobster",
      highlights = {
        { coords = { 4124, 4851, 1 }, kind = "object", name = "LUC2_DARKSQUALL_DESK_SUPPLIES_MULTI" },
      },
      text = "Search the north-east table for some lobster and a restore potion. DON'T EAT OR DRINK EITHER.",
    },
    searchDeskForTeleorb = {
      id = "searchDeskForTeleorb",
      highlights = {
        { coords = { 4119, 4844, 1 }, kind = "object", name = "LUC2_DARKSQUALL_STUDYDESK_MULTI" },
      },
      text = "Search the south table for a strange teleorb.",
    },
    searchDrawersForCharcoalAndPapyrus = {
      id = "searchDrawersForCharcoalAndPapyrus",
      highlights = {
        { coords = { 2990, 3335, 0 }, kind = "object", name = "WGS_FALADOR_CUPBOARD_OPEN" },
        { kind = "object", name = "WGS_FALADOR_CUPBOARD" },
      },
      text = "Search the drawers in the south-east of the room.",
    },
    searchKeyRack = {
      id = "searchKeyRack",
      highlights = {
        { coords = { 4123, 4857, 1 }, kind = "object", name = "LUC2_DWT_WALL_PILLAR2_LVL3" },
      },
      text = "Search the key rack just east of the northern wardrobe.",
    },
    searchRemainsForHammerAndChisel = {
      id = "searchRemainsForHammerAndChisel",
      highlights = {
        { coords = { 4067, 4600, 0 }, kind = "object", name = "LUC2_GOBLIN_REMAINS_1" },
      },
      text = "Search the remains in the middle of the area for a hammer and chisel.",
    },
    searchRemainsForSpade = {
      id = "searchRemainsForSpade",
      highlights = {
        { coords = { 4070, 4605, 0 }, kind = "object", name = "LUC2_GOBLIN_REMAINS_2" },
      },
      text = "Search the remains to the north-east for a spade.",
    },
    searchStaircaseInLibrary = {
      id = "searchStaircaseInLibrary",
      highlights = {
        { coords = { 4182, 4951, 0 }, kind = "object", name = "LUC2_MOV_SPIRAL_STAIRS" },
      },
      text = "Right-click SEARCH the spiral staircase.",
    },
    searchWardrobeForEliteArmour = {
      id = "searchWardrobeForEliteArmour",
      highlights = {
        { coords = { 4119, 4857, 1 }, kind = "object", name = "LUC2_DARKSQUALL_WARDROBE_CLOSED" },
        { kind = "object", name = "LUC2_DARKSQUALL_WARDROBE_OPEN" },
      },
      requires = {
        { id = 14494, name = "Elite black full helm" },
        { id = 14492, name = "Elite black platebody" },
        { id = 14490, name = "Elite black platelegs" },
      },
      text = "Search the wardrobe to the north.",
    },
    searchWardrobeForSquallRobes = {
      id = "searchWardrobeForSquallRobes",
      highlights = {
        {
          coords = { 4123, 4841, 1 },
          kind = "object",
          name = "WGS_DARKSQUALL_WARDROBE_DAGONHAI_CLOSED",
        },
        { kind = "object", name = "WGS_DARKSQUALL_WARDROBE_DAGONHAI_OPEN_FULL" },
      },
      requires = {
        { id = 14494, name = "Elite black full helm" },
        { id = 14492, name = "Elite black platebody" },
        { id = 14490, name = "Elite black platelegs" },
      },
      text = "Search the wardrobe to the south.",
    },
    searchWasteBasket = {
      id = "searchWasteBasket",
      requires = {
        { id = 40944, name = "Waste-paper basket" },
      },
      text = "Search the waste-paper basket.",
    },
    setupTrap = {
      id = "setupTrap",
      highlights = {
        { coords = { 2499, 2910, 0 }, kind = "object", name = "WGS_PIT_TRAP_INVISIBLE" },
      },
      requires = {
        { id = 946, name = "Knife" },
        { id = 1511, name = "Logs" },
        { id = 2970, name = "Mort myre fungus" },
      },
      text = "Set up the trap west of the Hunting Expert.",
    },
    solveElectricityPuzzle = {
      id = "solveElectricityPuzzle",
      substeps = {
        {
          highlights = {
            { coords = { 4181, 4959, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_1" },
          },
          text = "Search the east-facing bookcase in the east of the room.",
        },
        {
          highlights = {
            { coords = { 4174, 4957, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_2" },
          },
          text = "Search the west-facing bookcase in the west of the room.",
        },
        {
          highlights = {
            { coords = { 4172, 4950, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_3" },
          },
          text = "Search the southern bookcase in the west of the room.",
        },
        {
          highlights = {
            { coords = { 4169, 4953, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_4" },
          },
          text = "Search the most western bookcase on the north end of the west wall of the room.",
        },
        {
          highlights = {
            { coords = { 4169, 4961, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_5" },
          },
          text = "Search the most western bookcase on the south end of the west wall of the room.",
        },
        {
          highlights = {
            { coords = { 4175, 4964, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_6" },
          },
          text = "Search the northern bookcase in the room.",
        },
        {
          highlights = {
            { coords = { 4187, 4962, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_7" },
          },
          text = "Search the eastern bookcase in the room.",
        },
      },
      text = "Solve the electricity puzzle.",
    },
    standAtTeleportSpot = {
      id = "standAtTeleportSpot",
      highlights = {
        { coords = { 4136, 4849, 2 }, kind = "tile" },
      },
      text = "Stand in the middle of the room.",
    },
    standInDoorway = {
      id = "standInDoorway",
      highlights = {
        { coords = { 3016, 3259, 0 }, kind = "tile" },
      },
      text = "Stand in Betty's doorway and use the rose-tinted lens on the counter.",
    },
    takeRunes = {
      id = "takeRunes",
      highlights = {
        { coords = { 4113, 4849, 1 }, kind = "object", name = "LUC2_DARKSQUALL_DESK_RUNES_MULTI" },
      },
      text = "Search the west desk for a law and death rune.",
    },
    takeStrangeTeleorb = {
      id = "takeStrangeTeleorb",
      highlights = {
        { coords = { 4119, 4844, 1 }, kind = "object", name = "LUC2_DARKSQUALL_STUDYDESK_MULTI" },
      },
      text = "Search the south table for a strange teleorb.",
    },
    takeWeights = {
      id = "takeWeights",
      substeps = {
        {
          highlights = {
            { coords = { 4179, 4947, 1 }, kind = "object", name = "LUC2_MOVARIO_BASE_PAINTING_WALL_CLICK" },
          },
          text = "Cross over the broken wall into the south room.",
        },
        {
          dialog = { "1kg weight." },
          highlights = {
            { coords = { 4177, 4945, 1 }, kind = "object", name = "LUC2_MOV_WEIGHTS" },
          },
          text = "Take 1 kg from the pile of weights in the room.",
        },
        {
          dialog = { "2kg weight." },
          highlights = {
            { coords = { 4177, 4945, 1 }, kind = "object", name = "LUC2_MOV_WEIGHTS" },
          },
          text = "Take 2 kg from the pile of weights in the room.",
        },
        {
          dialog = { "5kg weight." },
          highlights = {
            { coords = { 4177, 4945, 1 }, kind = "object", name = "LUC2_MOV_WEIGHTS" },
          },
          text = "Take 5 kg from the pile of weights in the room.",
        },
        {
          dialog = { "Remove the weights from the statue." },
          highlights = {
            { coords = { 4182, 4956, 1 }, kind = "object", name = "LUC2_MOV_STATUE_ATLAS_MULTI" },
          },
          text = "Remove weights from the statue in the north-east of the room.",
        },
        { text = "Drop some of the weights on you." },
      },
      text = "Take weights to equal the difference between you on entering and now.",
    },
    talkToAkrisae = {
      id = "talkToAkrisae",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      text = "Talk to Akrisae in the White Knights' Castle, on the ground floor on the east side.",
    },
    talkToAkrisaeAfterOrb = {
      id = "talkToAkrisaeAfterOrb",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4542, name = "Lantern lens" },
      },
      text = "Return to Akrisae in the White Knights' Castle.",
    },
    talkToAkrisaeAfterRecruitment = {
      id = "talkToAkrisaeAfterRecruitment",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      requires = {
        { id = 1101, name = "Iron chainbody" },
        { id = 1139, name = "Bronze med helm" },
        { id = 567, name = "Unpowered orb" },
      },
      text = "Return to Akrisae in the White Knights' Castle, on the ground floor on the east side.",
    },
    talkToAkrisaeAfterSurok = {
      id = "talkToAkrisaeAfterSurok",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      requires = {
        { id = 14534, name = "Strange teleorb" },
      },
      text = "Return to Akrisae in the White Knights' Castle, on the ground floor on the east side.",
    },
    talkToAkrisaeForTeleport = {
      id = "talkToAkrisaeForTeleport",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      text = "Talk to Akrisae again to teleport to Draynor Village.",
    },
    talkToBetty = {
      id = "talkToBetty",
      dialog = { "Could you help me make some enriched snapdragon?" },
      highlights = {
        { coords = { 3014, 3258, 0 }, kind = "npc", name = "BETTY" },
      },
      requires = {
        { id = 5300, name = "Snapdragon seed" },
        { id = 4542, name = "Lantern lens" },
        { id = 995, name = "Coins", quantity = 20 },
      },
      text = "Talk to Betty in Port Sarim's magic shop with a snapdragon seed and lantern lens.",
    },
    talkToBettyForDye = {
      id = "talkToBettyForDye",
      dialog = { "About that enriched snapdragon...", "Sounds good." },
      highlights = {
        { coords = { 3014, 3258, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4542, name = "Lantern lens" },
        { id = 995, name = "Coins", quantity = 20 },
      },
      text = "Talk to Betty in Port Sarim's magic shop for some pink dye.",
    },
    talkToGhommal = {
      id = "talkToGhommal",
      dialog = { "I need to talk to you about Lucien." },
      highlights = {
        { coords = { 2878, 3546, 0 }, kind = "tile" },
      },
      text = "Talk to Ghommal outside of the entrance to the Warriors' Guild.",
    },
    talkToHarrallak = {
      id = "talkToHarrallak",
      dialog = { "I need to talk to you about Lucien." },
      highlights = {
        { coords = { 2868, 3546, 0 }, kind = "tile" },
      },
      text = "Talk to Harrallak Menarous in the entrance to the Warriors' Guild.",
    },
    talkToHuntingExpert = {
      id = "talkToHuntingExpert",
      dialog = { "Do you think you could help me with broavs?", "A creature to help track down a person." },
      highlights = {
        { coords = { 2525, 2916, 0 }, kind = "npc", name = "HUNTING_JUNGLE_INFORMATION" },
      },
      requires = {
        { id = 946, name = "Knife" },
        { id = 1511, name = "Logs" },
      },
      text = "Talk to the Hunting Expert in her hut in the middle of the Feldip Hills hunting area.",
    },
    talkToIdria = {
      id = "talkToIdria",
      highlights = {
        { coords = { 2657, 3501, 0 }, kind = "tile" },
      },
      text = "Talk to Idria just north of McGrubor's Wood.",
    },
    talkToIdriaAfterChapel = {
      id = "talkToIdriaAfterChapel",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      text = "Return to Idria in Falador Castle.",
    },
    talkToIdriaAfterPlanting = {
      id = "talkToIdriaAfterPlanting",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      substeps = {
        { id = "goFromF3ToF2WhiteKnight" },
        { id = "goFromF2ToF1WhiteKnight" },
        { id = "goFromF1ToF0WhiteKnight" },
      },
      text = "Return to Idria downstairs near Thaerisk.",
    },
    talkToIdriaAfterSketch = {
      id = "talkToIdriaAfterSketch",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      text = "Use the sketch on Idria.",
    },
    talkToLaunderer = {
      id = "talkToLaunderer",
      dialog = { "Would 500 coins change your mind?" },
      highlights = {
        { coords = { 2564, 3172, 0 }, kind = "tile" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 500 },
      },
      text = "Talk to the Khazard Launderer west of the Khazard Fight Arena.",
    },
    talkToMovario = {
      id = "talkToMovario",
      highlights = {
        { coords = { 3229, 9528, 2 }, kind = "tile" },
      },
      requires = {
        { name = "Dark squall hood" },
        { name = "Dark squall robe top" },
        { name = "Dark squall robe bottom" },
      },
      text = "Talk to Movario in the north-west of the area.",
    },
    talkToMovarioAtStone = {
      id = "talkToMovarioAtStone",
      highlights = {
        { coords = { 4133, 4384, 0 }, kind = "tile" },
      },
      text = "Talk to Movario.",
    },
    talkToSilifAtMap = {
      id = "talkToSilifAtMap",
      highlights = {
        { coords = { 4142, 4855, 1 }, kind = "tile" },
      },
      text = "Talk to Silif near the map until he gives you a teleorb.",
    },
    talkToSilifForRobes = {
      id = "talkToSilifForRobes",
      highlights = {
        { coords = { 2989, 3338, 0 }, kind = "tile" },
      },
      text = "Talk to Silif near Akrisae for the dark squall robes.",
    },
    talkToSilifToFollow = {
      id = "talkToSilifToFollow",
      dialog = { "Let's go." },
      highlights = {
        { coords = { 4134, 4790, 2 }, kind = "tile" },
      },
      text = "Talk to Silif until he follows you.",
    },
    talkToSloane = {
      id = "talkToSloane",
      dialog = { "I need to talk to you about Lucien." },
      highlights = {
        { coords = { 2856, 3552, 1 }, kind = "tile" },
      },
      substeps = {
        { id = "goToF1WarriorsGuild" },
      },
      text = "Talk to Sloane in the middle of the first floor of the Warriors' Guild.",
    },
    talkToSpy = {
      id = "talkToSpy",
      highlights = {
        { coords = { 2989, 3344, 0 }, kind = "tile" },
      },
      requires = {
        { id = 973, name = "Charcoal" },
        { id = 970, name = "Papyrus" },
      },
      text = "Talk to the shady stranger.",
    },
    talkToThaerisk = {
      id = "talkToThaerisk",
      highlights = {
        { coords = { 2909, 3449, 1 }, kind = "tile" },
      },
      text = "Talk to Thaerisk.",
    },
    talkToThaeriskAgain = {
      id = "talkToThaeriskAgain",
      highlights = {
        { coords = { 2909, 3449, 1 }, kind = "tile" },
      },
      text = "Talk to Thaerisk again.",
    },
    talkToThaeriskWithNotes = {
      id = "talkToThaeriskWithNotes",
      highlights = {
        { coords = { 2909, 3449, 1 }, kind = "tile" },
      },
      requires = {
        { id = 14464, name = "Movario's notes (volume 1)" },
        { id = 14465, name = "Movario's notes (volume 2)" },
      },
      text = "Talk to Thaerisk.",
    },
    talkToThaeriskWithSeed = {
      id = "talkToThaeriskWithSeed",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      requires = {
        { id = 14506, name = "Enriched snapdragon seed" },
        { id = 5343, name = "Seed dibber (only if not done barb training)" },
      },
      text = "Return to Thaerisk with the enriched snapdragon seed.",
    },
    talkToThaeriskWithSnapdragon = {
      id = "talkToThaeriskWithSnapdragon",
      highlights = {
        { coords = { 2989, 3342, 0 }, kind = "tile" },
      },
      requires = {
        { id = 14487, name = "Enriched snapdragon" },
      },
      substeps = {
        { id = "goFromF3ToF2WhiteKnightThaerisk" },
        { id = "goFromF2ToF1WhiteKnightThaerisk" },
        { id = "goFromF1ToF0WhiteKnightThaerisk" },
      },
      text = "Return to Thaerisk with the enriched snapdragon.",
    },
    talkToThaeriskWithoutNotes = {
      id = "talkToThaeriskWithoutNotes",
      highlights = {
        { coords = { 2909, 3449, 1 }, kind = "tile" },
      },
      text = "Talk to Thaerisk.",
    },
    teleportToJuna = {
      id = "teleportToJuna",
      dialog = { "Tears of Guthix." },
      requires = {
        { id = 4702, name = "Lit sapphire lantern" },
        { id = -1, name = "Melee weapon", quantity = -1 },
        { id = -1, name = "Ranged weapon", quantity = -1 },
        { id = -1, name = "Magic weapon", quantity = -1 },
      },
      text = "Teleport to the Tears of Guthix using a games necklace, or travel there through the Lumbridge Swamp.",
    },
    teleportWithIdria = {
      id = "teleportWithIdria",
      dialog = { "Yes." },
      highlights = {
        { coords = { 4133, 4381, 0 }, kind = "tile" },
      },
      text = "Talk to Idria to teleport back to Falador Castle.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2907, 3450, 0 }, kind = "tile" },
      },
      text = "Talk to Ivy Sophista in Taverley south of the witch's house.",
    },
    touchCube = {
      id = "touchCube",
      highlights = {
        { coords = { 4063, 4552, 2 }, kind = "object", name = "LUC2_GT_MAIN_DOOR_BUTTON_COMPLETE" },
      },
      text = "Inspect the stone cube.",
    },
    touchStone = {
      id = "touchStone",
      highlights = {
        { coords = { 4139, 4383, 0 }, kind = "object", name = "LUC2_STONE_OF_JAS_NAMED" },
      },
      text = "Touch the Stone of Jas.",
    },
    useAirBlockOnRecess = {
      id = "useAirBlockOnRecess",
      highlights = {
        { coords = { 4113, 5098, 0 }, kind = "object", name = "LUC2_GT_TUNNEL_LOCK_EMPTY_AIR" },
      },
      requires = {
        { name = "Air block" },
      },
      text = "Use the air block on the recess.",
    },
    useChiselOnAirBrazier = {
      id = "useChiselOnAirBrazier",
      dialog = { "Yes." },
      highlights = {
        { coords = { 4053, 4589, 0 }, kind = "object", name = "LUC2_GUTHIX_TEMPLE_BRAZIER_AIR" },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 2347, name = "Hammer" },
      },
      text = "Use a chisel on the south-west brazier.",
    },
    useChiselOnEarthBrazier = {
      id = "useChiselOnEarthBrazier",
      dialog = { "Yes." },
      highlights = {
        {
          coords = { 4056, 4602, 0 },
          kind = "object",
          name = "LUC2_GUTHIX_TEMPLE_BRAZIER_UNCOVERED_EARTH",
        },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 2347, name = "Hammer" },
      },
      text = "Use a chisel on the north-west brazier.",
    },
    useChiselOnFireBrazier = {
      id = "useChiselOnFireBrazier",
      dialog = { "Yes." },
      highlights = {
        {
          coords = { 4072, 4604, 0 },
          kind = "object",
          name = "LUC2_GUTHIX_TEMPLE_BRAZIER_UNCOVERED_FIRE",
        },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Use a chisel on the brazier in the north-east of the area.",
    },
    useChiselOnWaterBrazier = {
      id = "useChiselOnWaterBrazier",
      dialog = { "Yes." },
      highlights = {
        { coords = { 4073, 4588, 0 }, kind = "object", name = "LUC2_GUTHIX_TEMPLE_BRAZIER_WATER" },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 2347, name = "Hammer" },
      },
      text = "Use a chisel on the south-east brazier.",
    },
    useDirtyShirtOnBroav = { id = "useDirtyShirtOnBroav", text = "Use the dirty shirt on your broav." },
    useEarthBlockOnRecess = {
      id = "useEarthBlockOnRecess",
      highlights = {
        { coords = { 4147, 5094, 0 }, kind = "object", name = "LUC2_GT_TUNNEL_LOCK_EMPTY_EARTH" },
      },
      requires = {
        { name = "Earth block" },
      },
      text = "Use the earth block on the recess.",
    },
    useFireBlockOnRecess = {
      id = "useFireBlockOnRecess",
      highlights = {
        { coords = { 4063, 4548, 2 }, kind = "object", name = "LUC2_GT_MAIN_TEMPLE_DOOR" },
      },
      requires = {
        { name = "Fire block" },
      },
      text = "Use the fire block on the recessed block just to the south, in the skeleton's mouth.",
    },
    useFungusOnTrap = {
      id = "useFungusOnTrap",
      highlights = {
        { coords = { 2499, 2910, 0 }, kind = "object", name = "WGS_PIT_TRAP_SET" },
      },
      requires = {
        { id = 2970, name = "Mort myre fungus" },
      },
      text = "Use the mort myre fungus on the trap west of the Hunting Expert.",
    },
    useKeyOnBookcase = {
      id = "useKeyOnBookcase",
      dialog = { "Yes." },
      highlights = {
        { coords = { 4172, 4954, 1 }, kind = "object", name = "LUC2_MOV_BOOKCASE_RUBY_STAIRS_LOCK" },
        { id = 14462, kind = "item" },
      },
      requires = {
        { id = 14462, name = "Ruby key" },
      },
      text = "Use the ruby key on the most north-west bookcase.",
    },
    useKeyOnChest = {
      id = "useKeyOnChest",
      dialog = { "Yes." },
      highlights = {
        { coords = { 4179, 4954, 2 }, kind = "object", name = "LUC2_MOVARIO_BED_CHEST_CLOSED" },
        { id = 14462, kind = "item" },
      },
      requires = {
        { id = 14462, name = "Ruby key" },
      },
      text = "Use the ruby key on the bed chest.",
    },
    useLensOnCounter = {
      id = "useLensOnCounter",
      highlights = {
        { coords = { 3013, 3258, 0 }, kind = "object", name = "HANDSAND_COUNTER_MULTILOC" },
        { id = 6956, kind = "item" },
      },
      requires = {
        { id = 6956, name = "Rose-tinted lens" },
      },
      substeps = {
        { id = "standInDoorway" },
      },
      text = "Stand in Betty's doorway and use the rose-tinted lens on the counter.",
    },
    useLitSapphireLanternOnLightCreature = {
      id = "useLitSapphireLanternOnLightCreature",
      dialog = { "Travel into the chasm." },
      highlights = {
        { coords = { 3228, 9525, 2 }, kind = "npc", name = "TOG_LIGHT_CREATURE_OP" },
        { id = 4702, kind = "item" },
      },
      requires = {
        { id = 4702, name = "Lit sapphire lantern" },
      },
      text = "Use a lit sapphire lantern on one of the light creatures to descend into the abyss.",
    },
    useLobsterOnSilif = {
      id = "useLobsterOnSilif",
      highlights = {
        { coords = { 4134, 4790, 2 }, kind = "tile" },
      },
      requires = {
        { name = "Lobster, or some other food" },
      },
      text = "Use a lobster or other food on Silif.",
    },
    useOrbOnAirRecessedBlock = {
      id = "useOrbOnAirRecessedBlock",
      highlights = {
        { coords = { 4068, 4557, 0 }, kind = "object", name = "LUC2_GT_GIANT_SKULL_BOTTOM_AIR_KEY" },
        { id = 573, kind = "item" },
      },
      requires = {
        { id = 573, name = "Air orb" },
      },
      text = "Use the air orb on the recessed block just next to the east cavity to the far south, with the air symbol next to it.",
    },
    useOrbOnEarthRecessedBlock = {
      id = "useOrbOnEarthRecessedBlock",
      highlights = {
        { coords = { 4056, 4557, 0 }, kind = "object", name = "LUC2_GT_GIANT_SKULL_BOTTOM_EARTH_KEY" },
        { id = 575, kind = "item" },
      },
      requires = {
        { id = 575, name = "Earth orb" },
      },
      text = "Use the earth orb on the recessed block just next to the west cavity to the far south, with the earth symbol next to it.",
    },
    useOrbOnFireRecessedBlock = {
      id = "useOrbOnFireRecessedBlock",
      highlights = {
        { coords = { 4062, 4554, 0 }, kind = "object", name = "LUC2_GT_GIANT_SKULL_BOTTOM_FIRE_KEY" },
        { id = 569, kind = "item" },
      },
      requires = {
        { id = 569, name = "Fire orb" },
      },
      text = "You can drop the spade, chisel and hammer now. Use the fire orb on the recessed block just next to the middle cavity to the far south, with the fire symbol next to it.",
    },
    useOrbOnShadyStranger = {
      id = "useOrbOnShadyStranger",
      highlights = {
        { coords = { 3085, 3243, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Teleorb" },
      },
      text = "Use the orb on the shady stranger near Draynor Village bank.",
    },
    useOrbOnWaterRecessedBlock = {
      id = "useOrbOnWaterRecessedBlock",
      highlights = {
        { coords = { 4063, 4548, 2 }, kind = "object", name = "LUC2_GT_MAIN_SKULL_BOTTOM_WATER_KEY" },
        { id = 571, kind = "item" },
      },
      requires = {
        { id = 571, name = "Water orb" },
      },
      text = "Use the water orb on the recessed block just to the south, in the skeleton's mouth.",
    },
    usePinkDyeOnLanternLens = {
      id = "usePinkDyeOnLanternLens",
      requires = {
        { id = 6955, name = "Pink dye" },
        { id = 4542, name = "Lantern lens" },
      },
      text = "Use the pink dye on a lantern lens.",
    },
    useRestoreOnSilif = {
      id = "useRestoreOnSilif",
      highlights = {
        { coords = { 4134, 4790, 2 }, kind = "tile" },
        { id = 131, kind = "item" },
      },
      requires = {
        { id = 131, name = "Restore potion" },
      },
      text = "Use a restore potion on Silif.",
    },
    useRuneOnDoor = {
      id = "useRuneOnDoor",
      highlights = {
        { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 554, kind = "item" },
          },
          requires = {
            { id = 554, name = "Fire rune" },
          },
          text = "Use a fire rune on the old battered door.",
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 556, kind = "item" },
          },
          requires = {
            { id = 556, name = "Air rune" },
          },
          text = "Use a air rune on the old battered door.",
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 557, kind = "item" },
          },
          requires = {
            { id = 557, name = "Earth rune" },
          },
          text = "Use a earth rune on the old battered door.",
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 555, kind = "item" },
          },
          requires = {
            { id = 555, name = "Water rune" },
          },
          text = "Use a water rune on the old battered door.",
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 558, kind = "item" },
          },
          requires = {
            { id = 558, name = "Mind rune" },
          },
          text = "Use a mind rune on the old battered door.",
        },
      },
      text = "Inspect the old battered door, and then use the rune that stylistically appears in the 'Restricted access' warning on the door.",
    },
    useSerumOnSpy = {
      id = "useSerumOnSpy",
      dialog = { "Yes." },
      highlights = {
        { coords = { 2989, 3344, 0 }, kind = "tile" },
      },
      requires = {
        { id = 14488, name = "Super truth serum" },
        { id = 973, name = "Charcoal" },
        { id = 970, name = "Papyrus" },
      },
      text = "Use the super truth serum on the shady stranger in the cell near Thaerisk.",
    },
    useSnapdragonOnSerum = {
      id = "useSnapdragonOnSerum",
      requires = {
        { id = 14487, name = "Enriched snapdragon" },
        { id = 6952, name = "Truth serum" },
      },
      text = "Use the enriched snapdragon on the serum.",
    },
    useSpadeOnEarthRocks = {
      id = "useSpadeOnEarthRocks",
      dialog = { "Yes." },
      highlights = {
        {
          coords = { 4056, 4602, 0 },
          kind = "object",
          name = "LUC2_GUTHIX_TEMPLE_BRAZIER_BURIED_EARTH",
        },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Use a spade on the rocks in the north-west of the area.",
    },
    useSpadeOnFireRocks = {
      id = "useSpadeOnFireRocks",
      dialog = { "Yes." },
      highlights = {
        { coords = { 4072, 4604, 0 }, kind = "object", name = "LUC2_GUTHIX_TEMPLE_BRAZIER_BURIED_FIRE" },
        { id = 952, kind = "item" },
      },
      requires = {
        { id = 952, name = "Spade" },
      },
      text = "Use a spade on the rocks in the north-east of the area.",
    },
    useWaterBlockOnRecess = {
      id = "useWaterBlockOnRecess",
      highlights = {
        { coords = { 4137, 5071, 0 }, kind = "object", name = "LUC2_GT_TUNNEL_LOCK_EMPTY_WATER" },
      },
      requires = {
        { name = "Water block" },
      },
      text = "Use the water block on the recess.",
    },
    useWeights = {
      id = "useWeights",
      highlights = {
        { coords = { 4182, 4956, 1 }, kind = "object", name = "LUC2_MOV_STATUE_ATLAS_MULTI" },
      },
      requires = {
        { name = "Weights" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 4179, 4947, 1 }, kind = "object", name = "LUC2_MOVARIO_BASE_PAINTING_WALL_CLICK" },
          },
          text = "Cross over the broken wall into the north room.",
        },
      },
      text = "Use all your weights on the statue in the north-east of the room.",
    },
    useWesternSolidDoor = {
      id = "useWesternSolidDoor",
      highlights = {
        { coords = { 4096, 4791, 2 }, kind = "object", name = "LUC2_DWT_DOOR_STRONG_INNER" },
      },
      substeps = {
        { id = "enterCatacombShortcut" },
      },
      text = "Continue through the catacomb until you reach some solid doors in the north-west. Enter the west door.",
    },
    waitForBroavToGetTrapped = {
      id = "waitForBroavToGetTrapped",
      highlights = {
        { coords = { 2499, 2910, 0 }, kind = "object", name = "WGS_PIT_TRAP_SET_BAITED" },
      },
      text = "Wait for the broav to fall into the trap.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "killAssassins",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToThaerisk",
          when = {
            { box = { 2898, 3448, 2917, 3452, 1 } },
          },
        },
        { id = "goUpLadderNextToIvy", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "talkToThaeriskAgain",
          when = {
            { box = { 2898, 3448, 2917, 3452, 1 } },
          },
        },
        { id = "goUpLadderNextToIvy", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "talkToHuntingExpert",
          when = {
            { gte = 4, varbit = "WGS_WASHERMAN" },
          },
        },
        { id = "talkToLaunderer", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          id = "returnBroavToHuntingExpert",
          when = {
            { has = 14459 },
          },
        },
        {
          id = "retrieveBroav",
          when = {
            { eq = 4, varbit = "WGS_PIT_TRAP_BROAV" },
          },
        },
        {
          id = "waitForBroavToGetTrapped",
          when = {
            { gte = 2, varbit = "WGS_PIT_TRAP_BROAV" },
          },
        },
        {
          id = "useFungusOnTrap",
          when = {
            { eq = 1, varbit = "WGS_PIT_TRAP_BROAV" },
          },
        },
        { id = "setupTrap", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          id = "useDirtyShirtOnBroav",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { box = { 2516, 3246, 2522, 3252, 0 } },
              },
            },
          },
        },
        {
          id = "dropBroav",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 14533 },
                  },
                },
                { UNSUPPORTED = true },
                { box = { 2516, 3246, 2522, 3252, 0 } },
              },
            },
          },
        },
        {
          id = "goToBrokenTable",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 14533 },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToLaunderer",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { has = 14533 },
              },
            },
          },
        },
        { ["goto"] = "goTrapBroav", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "useDirtyShirtOnBroav",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { box = { 2516, 3246, 2522, 3252, 0 } },
              },
            },
          },
        },
        {
          id = "dropBroav",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 14533 },
                  },
                },
                { UNSUPPORTED = true },
                { box = { 2516, 3246, 2522, 3252, 0 } },
              },
            },
          },
        },
        {
          id = "goToBrokenTable",
          when = {
            {
              all = {
                {
                  any = {
                    { UNSUPPORTED = true },
                    { has = 14533 },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToLaunderer",
          when = {
            {
              any = {
                { UNSUPPORTED = true },
                { has = 14533 },
              },
            },
          },
        },
        { ["goto"] = "goTrapBroav", when = {} },
      },
      trackerValue = 7,
    },
    { id = "searchBrokenTable", trackerValue = 8 },
    { id = "enterMovarioBase", trackerValue = 9 },
    {
      rules = {
        {
          id = "inspectDoor",
          when = {
            { box = { 4207, 4973, 4214, 4986, 0 } },
          },
        },
        {
          id = "climbDownMovarioFirstRoom",
          when = {
            {
              all = {
                { box = { 4097, 4931, 4156, 4988, 0 } },
                { eq = 1, varbit = "WGS_MOVARIO_RUNE_CHEST" },
              },
            },
          },
        },
        {
          id = "claimRunes",
          when = {
            { box = { 4097, 4931, 4156, 4988, 0 } },
          },
        },
        { id = "enterMovarioBase", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 556, kind = "item" },
          },
          requires = {
            { id = 556, name = "Air rune" },
          },
          text = "Use a air rune on the old battered door.",
          when = {
            {
              all = {
                { box = { 4207, 4973, 4214, 4986, 0 } },
                {
                  all = {
                    { widget = { "1" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 555, kind = "item" },
          },
          requires = {
            { id = 555, name = "Water rune" },
          },
          text = "Use a water rune on the old battered door.",
          when = {
            {
              all = {
                { box = { 4207, 4973, 4214, 4986, 0 } },
                {
                  all = {
                    { widget = { "3" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 557, kind = "item" },
          },
          requires = {
            { id = 557, name = "Earth rune" },
          },
          text = "Use a earth rune on the old battered door.",
          when = {
            {
              all = {
                { box = { 4207, 4973, 4214, 4986, 0 } },
                {
                  all = {
                    { widget = { "2" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 554, kind = "item" },
          },
          requires = {
            { id = 554, name = "Fire rune" },
          },
          text = "Use a fire rune on the old battered door.",
          when = {
            {
              all = {
                { box = { 4207, 4973, 4214, 4986, 0 } },
                {
                  all = {
                    { widget = { "0" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4210, 4974, 0 }, kind = "object", name = "LUC2_MOVARIO_RUNEDOOR_MULTI" },
            { id = 558, kind = "item" },
          },
          requires = {
            { id = 558, name = "Mind rune" },
          },
          text = "Use a mind rune on the old battered door.",
          when = {
            {
              all = {
                { box = { 4207, 4973, 4214, 4986, 0 } },
                {
                  all = {
                    { widget = { "4" } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "inspectDoor",
          when = {
            { box = { 4207, 4973, 4214, 4986, 0 } },
          },
        },
        { ["goto"] = "goDoDoorPuzzle", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "enterDoorToLibrary",
          when = {
            { box = { 4207, 4973, 4214, 4986, 0 } },
          },
        },
        { ["goto"] = "goDoDoorPuzzle", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 4181, 4959, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_1" },
          },
          text = "Search the east-facing bookcase in the east of the room.",
          when = {
            {
              all = {
                { box = { 4166, 4946, 4190, 4968, 0 } },
                { eq = 1, varbit = "WGS_WIRE_FLOOR_SECTION_1" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4174, 4957, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_2" },
          },
          text = "Search the west-facing bookcase in the west of the room.",
          when = {
            {
              all = {
                { box = { 4166, 4946, 4190, 4968, 0 } },
                { eq = 1, varbit = "WGS_WIRE_FLOOR_SECTION_2" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4172, 4950, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_3" },
          },
          text = "Search the southern bookcase in the west of the room.",
          when = {
            {
              all = {
                { box = { 4166, 4946, 4190, 4968, 0 } },
                { eq = 1, varbit = "WGS_WIRE_FLOOR_SECTION_3" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4169, 4953, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_4" },
          },
          text = "Search the most western bookcase on the north end of the west wall of the room.",
          when = {
            {
              all = {
                { box = { 4166, 4946, 4190, 4968, 0 } },
                { eq = 1, varbit = "WGS_WIRE_FLOOR_SECTION_4" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4169, 4961, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_5" },
          },
          text = "Search the most western bookcase on the south end of the west wall of the room.",
          when = {
            {
              all = {
                { box = { 4166, 4946, 4190, 4968, 0 } },
                { eq = 1, varbit = "WGS_WIRE_FLOOR_SECTION_5" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4175, 4964, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_6" },
          },
          text = "Search the northern bookcase in the room.",
          when = {
            {
              all = {
                { box = { 4166, 4946, 4190, 4968, 0 } },
                { eq = 1, varbit = "WGS_WIRE_FLOOR_SECTION_6" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4187, 4962, 0 }, kind = "object", name = "LUC2_MOV_BOOKCASE_WIRE_PUZZLE_7" },
          },
          text = "Search the eastern bookcase in the room.",
          when = {
            {
              all = {
                { box = { 4166, 4946, 4190, 4968, 0 } },
                { eq = 1, varbit = "WGS_WIRE_FLOOR_SECTION_7" },
              },
            },
          },
        },
        { ["goto"] = "enterLibrary", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "useKeyOnBookcase",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { gte = 19, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "searchWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { has = 40944 },
              },
            },
          },
        },
        {
          id = "pickupWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
              },
            },
          },
        },
        {
          id = "searchDesk",
          when = {
            { box = { 4169, 4942, 4189, 4962, 1 } },
          },
        },
        { ["goto"] = "goUpToF1Movario", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          id = "useKeyOnBookcase",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { gte = 19, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "searchWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { has = 40944 },
              },
            },
          },
        },
        {
          id = "pickupWasteBasket",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
              },
            },
          },
        },
        {
          id = "searchDesk",
          when = {
            { box = { 4169, 4942, 4189, 4962, 1 } },
          },
        },
        { ["goto"] = "goUpToF1Movario", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          id = "searchBed",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
                { gte = 19, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goDownToF1MovarioBase",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
              },
            },
          },
        },
        { ["goto"] = "goUpToF2Movario", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          id = "searchBed",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
                { gte = 19, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goDownToF1MovarioBase",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
              },
            },
          },
        },
        { ["goto"] = "goUpToF2Movario", when = {} },
      },
      trackerValue = 17,
    },
    {
      rules = {
        {
          id = "useKeyOnChest",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
                { gte = 19, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goDownToF1MovarioBase",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
              },
            },
          },
        },
        { ["goto"] = "goUpToF2Movario", when = {} },
      },
      trackerValue = 18,
    },
    {
      rules = {
        {
          id = "getNotesFromChest",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
                { eq = 1, varbit = "WGS_BEDCHEST_TRAP_DISABLED" },
              },
            },
          },
        },
        {
          id = "searchChestForTraps",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
              },
            },
          },
        },
        {
          id = "goDownToF1MovarioBase",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
              },
            },
          },
        },
        { ["goto"] = "goUpToF2Movario", when = {} },
      },
      trackerValue = 19,
    },
    {
      rules = {
        {
          id = "getNotesFromChest",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
              },
            },
          },
        },
        { ["goto"] = "goUpToF2Movario", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToThaeriskWithNotes",
          when = {
            {
              all = {
                { box = { 2898, 3448, 2917, 3452, 1 } },
                { has = 14464 },
                { has = 14465 },
              },
            },
          },
        },
        {
          ["goto"] = "solveWeightPuzzle",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { has = 14465 },
                { eq = 1, varbit = "WGS_MOVED_PAINTING" },
              },
            },
          },
        },
        {
          id = "goDownFromHiddenRoom",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
                { has = 14465 },
              },
            },
          },
        },
        {
          id = "inspectPainting",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14464 },
                { has = 14465 },
              },
            },
          },
        },
        {
          id = "searchDesk",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
                { has = 14465 },
              },
            },
          },
        },
        {
          id = "getNotesFromChest",
          when = {
            {
              all = {
                { box = { 4172, 4953, 4180, 4958, 2 } },
              },
            },
          },
        },
        {
          id = "climbUpHiddenStaircase",
          when = {
            {
              all = {
                { box = { 4169, 4942, 4189, 4962, 1 } },
              },
            },
          },
        },
        {
          id = "goUpToThaeriskWithNotes",
          when = {
            {
              all = {
                { has = 14464 },
                { has = 14465 },
              },
            },
          },
        },
        { ["goto"] = "goUpFromLibrary", when = {} },
      },
      trackerValue = 21,
    },
    {
      rules = {
        {
          id = "talkToThaeriskWithoutNotes",
          when = {
            { box = { 2898, 3448, 2917, 3452, 1 } },
          },
        },
        { id = "goUpToThaeriskWithoutNotes", when = {} },
      },
      trackerValue = 22,
    },
    { id = "killMercenaries", trackerValue = 23 },
    { id = "killMercenaries", trackerValue = 24 },
    { id = "talkToIdria", trackerValue = 25 },
    { id = "talkToAkrisae", trackerValue = 26 },
    { id = "talkToAkrisae", trackerValue = 27 },
    { id = "talkToAkrisae", trackerValue = 28 },
    { id = "talkToAkrisae", trackerValue = 29 },
    {
      rules = {
        {
          id = "useOrbOnShadyStranger",
          when = {
            { eq = 1, varbit = "WGS_DRAYNOR_TELEPORT_USED" },
          },
        },
        { id = "talkToAkrisaeForTeleport", when = {} },
      },
      trackerValue = 30,
    },
    { id = "talkToAkrisaeAfterOrb", trackerValue = 31 },
    { id = "talkToAkrisaeAfterOrb", trackerValue = 32 },
    { id = "talkToAkrisaeAfterOrb", trackerValue = 33 },
    { id = "talkToAkrisaeAfterOrb", trackerValue = 34 },
    {
      rules = {
        {
          id = "talkToBetty",
          when = {
            {
              any = {
                { box = { 2911, 3188, 3137, 3308, 0 } },
                {
                  all = {
                    { eq = 1, varbit = "WGS_SNAPDRAGON_SEED_GIVEN" },
                    { eq = 1, varbit = "WGS_SARIM_TELEPORT_USED" },
                  },
                },
              },
            },
          },
        },
        {
          id = "getSarimTeleport",
          when = {
            { eq = 1, varbit = "WGS_SNAPDRAGON_SEED_GIVEN" },
          },
        },
        { id = "buySnapdragonSeed", when = {} },
      },
      trackerValue = 35,
    },
    {
      rules = {
        {
          id = "useLensOnCounter",
          when = {
            {
              all = {
                { has = 6956 },
                { box = { 3016, 3259, 3016, 3259, 0 } },
              },
            },
          },
        },
        {
          id = "standInDoorway",
          when = {
            { has = 6956 },
          },
        },
        {
          id = "usePinkDyeOnLanternLens",
          when = {
            { has = 6955 },
          },
        },
        { id = "talkToBettyForDye", when = {} },
      },
      trackerValue = 36,
    },
    { id = "searchCounterForSeed", trackerValue = 37 },
    {
      rules = {
        {
          dialog = { "Yes." },
          highlights = {
            { coords = { 2962, 3338, 3 }, kind = "object", name = "WGS_RICH_SNAPDRAGON_PATCH_WEEDED" },
            { id = 14506, kind = "item" },
          },
          requires = {
            { id = 14506, name = "Enriched snapdragon seed" },
            { id = 5343, name = "Seed dibber (only if not done barb training)" },
          },
          text = "Plant the enriched snapdragon seed in the herb patch on the top floor of the west side of the White Knights' Castle.",
          when = {
            {
              all = {
                { eq = 1, varbit = "WGS_THAERISK_FARM_CHAT" },
                { box = { 2954, 3327, 2998, 3353, 3 } },
              },
            },
          },
        },
        {
          ["goto"] = "goPlantSnapdragon",
          when = {
            { eq = 1, varbit = "WGS_THAERISK_FARM_CHAT" },
          },
        },
        { id = "talkToThaeriskWithSeed", when = {} },
      },
      trackerValue = 38,
    },
    {
      rules = {
        {
          id = "goFromF3ToF2WhiteKnight",
          when = {
            { box = { 2954, 3327, 2998, 3353, 3 } },
          },
        },
        {
          id = "goFromF2ToF1WhiteKnight",
          when = {
            { box = { 2954, 3327, 2998, 3353, 2 } },
          },
        },
        {
          id = "goFromF1ToF0WhiteKnight",
          when = {
            { box = { 2954, 3327, 2998, 3353, 1 } },
          },
        },
        { id = "talkToIdriaAfterPlanting", when = {} },
      },
      trackerValue = 39,
    },
    {
      rules = {
        {
          id = "contactCyrisus",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "WGS_CYRISUS_RECRUIT" },
              },
            },
          },
        },
        {
          id = "contactTurael",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "WGS_TURAEL_RECRUIT" },
              },
            },
          },
        },
        {
          id = "contactMazchna",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "WGS_MAZCHNA_RECRUIT" },
              },
            },
          },
        },
        {
          id = "contactDuradel",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 0, varbit = "WGS_DURADEL_RECRUIT" },
              },
            },
          },
        },
        { id = "activeLunars", when = {} },
      },
      trackerValue = 40,
    },
    {
      id = "goHarvestSnapdragon",
      rules = {
        {
          highlights = {
            { coords = { 2962, 3338, 3 }, kind = "object", name = "WGS_RICH_SNAPDRAGON_HERB_FULLYGROWN" },
          },
          text = "",
          when = {
            { box = { 2954, 3327, 2998, 3353, 3 } },
          },
        },
        { ["goto"] = "goToF3WhiteKnight", when = {} },
      },
      text = "Go back onto the normal spellbook, then go harvest the enriched snapdragon in the herb patch on the top floor of the west side of the White Knights' Castle.",
      trackerValue = 41,
    },
    {
      rules = {
        {
          id = "useSerumOnSpy",
          when = {
            {
              all = {
                { box = { 2988, 3344, 2990, 3346, 0 } },
                { has = 14488 },
                { has = 973 },
                { has = 970 },
              },
            },
          },
        },
        {
          id = "enterJailCell",
          when = {
            {
              all = {
                { has = 14488 },
                { has = 973 },
                { has = 970 },
              },
            },
          },
        },
        {
          id = "searchDrawersForCharcoalAndPapyrus",
          when = {
            { has = 14488 },
          },
        },
        {
          id = "useSnapdragonOnSerum",
          when = {
            { has = 6952 },
          },
        },
        {
          id = "goFromF3ToF2WhiteKnightThaerisk",
          when = {
            { box = { 2954, 3327, 2998, 3353, 3 } },
          },
        },
        {
          id = "goFromF2ToF1WhiteKnightThaerisk",
          when = {
            { box = { 2954, 3327, 2998, 3353, 2 } },
          },
        },
        {
          id = "goFromF1ToF0WhiteKnightThaerisk",
          when = {
            { box = { 2954, 3327, 2998, 3353, 1 } },
          },
        },
        { id = "talkToThaeriskWithSnapdragon", when = {} },
      },
      trackerValue = 42,
    },
    {
      rules = {
        {
          id = "useSerumOnSpy",
          when = {
            {
              all = {
                { box = { 2988, 3344, 2990, 3346, 0 } },
                { has = 14488 },
                { has = 973 },
                { has = 970 },
              },
            },
          },
        },
        {
          id = "enterJailCell",
          when = {
            {
              all = {
                { has = 14488 },
                { has = 973 },
                { has = 970 },
              },
            },
          },
        },
        {
          id = "searchDrawersForCharcoalAndPapyrus",
          when = {
            { has = 14488 },
          },
        },
        {
          id = "useSnapdragonOnSerum",
          when = {
            { has = 6952 },
          },
        },
        {
          id = "goFromF3ToF2WhiteKnightThaerisk",
          when = {
            { box = { 2954, 3327, 2998, 3353, 3 } },
          },
        },
        {
          id = "goFromF2ToF1WhiteKnightThaerisk",
          when = {
            { box = { 2954, 3327, 2998, 3353, 2 } },
          },
        },
        {
          id = "goFromF1ToF0WhiteKnightThaerisk",
          when = {
            { box = { 2954, 3327, 2998, 3353, 1 } },
          },
        },
        { id = "talkToThaeriskWithSnapdragon", when = {} },
      },
      trackerValue = 43,
    },
    {
      rules = {
        {
          id = "giveSketchToIdria",
          when = {
            { has = 14489 },
          },
        },
        {
          id = "talkToSpy",
          when = {
            {
              all = {
                { has = 970 },
                { has = 973 },
              },
            },
          },
        },
        { id = "searchDrawersForCharcoalAndPapyrus", when = {} },
      },
      trackerValue = 44,
    },
    {
      rules = {
        {
          id = "giveSketchToIdria",
          when = {
            { has = 14489 },
          },
        },
        {
          id = "talkToSpy",
          when = {
            {
              all = {
                { has = 970 },
                { has = 973 },
              },
            },
          },
        },
        { id = "searchDrawersForCharcoalAndPapyrus", when = {} },
      },
      trackerValue = 410,
    },
    {
      rules = {
        {
          id = "giveSketchToIdria",
          when = {
            { has = 14489 },
          },
        },
        {
          id = "talkToSpy",
          when = {
            {
              all = {
                { has = 970 },
                { has = 973 },
              },
            },
          },
        },
        { id = "searchDrawersForCharcoalAndPapyrus", when = {} },
      },
      trackerValue = 420,
    },
    { id = "talkToIdriaAfterSketch", trackerValue = 430 },
    {
      rules = {
        {
          id = "talkToGhommal",
          when = {
            { eq = 0, varbit = "WGS_GHOMMAL_RECRUIT" },
          },
        },
        {
          id = "talkToHarrallak",
          when = {
            { eq = 0, varbit = "WGS_HARRALLAK_RECRUIT" },
          },
        },
        {
          id = "talkToSloane",
          when = {
            {
              all = {
                { eq = 0, varbit = "WGS_SLOANE_RECRUIT" },
                { box = { 2835, 3531, 3878, 3558, 1 } },
              },
            },
          },
        },
        { id = "goToF1WarriorsGuild", when = {} },
      },
      trackerValue = 440,
    },
    { id = "talkToAkrisaeAfterRecruitment", trackerValue = 450 },
    { id = "talkToAkrisaeAfterRecruitment", trackerValue = 460 },
    {
      rules = {
        {
          id = "inspectCarvedTile",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 465,
    },
    {
      rules = {
        {
          id = "castChargedOrbOnTile",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 470,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 480,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 490,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 500,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 510,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 520,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 530,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 540,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 550,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 560,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 570,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 580,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 590,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 595,
    },
    {
      rules = {
        {
          id = "plantOrbOnSurok",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { gte = 597, varbit = "WGS" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4145, 4850, 2 }, kind = "tile" },
          },
          text = "Defeat Surok. Read the sidebar for more details.",
          when = {
            { box = { 4126, 4840, 4151, 4861, 2 } },
          },
        },
        {
          id = "searchWardrobeForEliteArmour",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 0, varbit = "WGS_DARKSQUALL_ELITE_ARMOUR_TAKEN" },
              },
            },
          },
        },
        {
          id = "searchWardrobeForSquallRobes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "searchKeyRack",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_KEY_RACK_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLawAndDeathRune",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "searchDeskForLobster",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
              },
            },
          },
        },
        {
          id = "climbUpCatacombLadder",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToSilifAtMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { gte = 580, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "goNearMap",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "leaveSolidDoor",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          text = "Equip either a full set of elite black knight or the squall outfit.",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                {
                  any = {
                    {
                      all = {
                        { has = 14494 },
                        { has = 14492 },
                        { has = 14490 },
                      },
                    },
                    {
                      all = {
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                        { UNSUPPORTED = true },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          id = "killKnightsForEliteArmour",
          when = {
            { box = { 4108, 4839, 4148, 4859, 1 } },
          },
        },
        {
          id = "enterNorthernSolidDoorAgain",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                {
                  any = {
                    { UNSUPPORTED = true },
                    { gte = 580, varbit = "WGS" },
                  },
                },
              },
            },
          },
        },
        {
          id = "talkToSilifToFollow",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 550, varbit = "WGS" },
              },
            },
          },
        },
        {
          id = "giveSilifEliteArmour",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_POTION" },
              },
            },
          },
        },
        {
          id = "useRestoreOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                { eq = 1, varbit = "WGS_SILIF_GIVEN_FOOD" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "useLobsterOnSilif",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { gte = 520, varbit = "WGS" },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_SUPPLIES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "openSilifsCell",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { has = 14496 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_WARDROBE_VIS" },
                },
                { has = 14494 },
                { has = 14492 },
                { has = 14490 },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 597,
    },
    { id = "talkToAkrisaeAfterSurok", trackerValue = 600 },
    { id = "talkToAkrisaeAfterSurok", trackerValue = 610 },
    {
      rules = {
        {
          id = "enterCellWithRobesOn",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "talkToSilifForRobes", when = {} },
      },
      trackerValue = 620,
    },
    {
      rules = {
        {
          id = "jumpToLedge",
          when = {
            {
              all = {
                { box = { 2942, 3815, 2958, 3829, 1 } },
              },
            },
          },
        },
        {
          id = "climbIceWall",
          when = {
            {
              all = {
                { box = { 2893, 3777, 2943, 3854, 0 } },
              },
            },
          },
        },
        {
          id = "activateStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4135, 4848, 4138, 4851, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          id = "standAtTeleportSpot",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          requires = {
            { id = 563, name = "Law rune" },
            { id = 560, name = "Death rune" },
          },
          text = "Get a death rune and a law rune.",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "goDownForOrbAndRunes",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
              },
            },
          },
        },
        {
          id = "takeStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "takeRunes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "goUpToUseTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 630,
    },
    {
      rules = {
        {
          id = "jumpToLedge",
          when = {
            {
              all = {
                { box = { 2942, 3815, 2958, 3829, 1 } },
              },
            },
          },
        },
        {
          id = "climbIceWall",
          when = {
            {
              all = {
                { box = { 2893, 3777, 2943, 3854, 0 } },
              },
            },
          },
        },
        {
          id = "activateStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4135, 4848, 4138, 4851, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          id = "standAtTeleportSpot",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          requires = {
            { id = 563, name = "Law rune" },
            { id = 560, name = "Death rune" },
          },
          text = "Get a death rune and a law rune.",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "goDownForOrbAndRunes",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
              },
            },
          },
        },
        {
          id = "takeStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "takeRunes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "goUpToUseTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 640,
    },
    {
      rules = {
        {
          id = "jumpToLedge",
          when = {
            {
              all = {
                { box = { 2942, 3815, 2958, 3829, 1 } },
              },
            },
          },
        },
        {
          id = "climbIceWall",
          when = {
            {
              all = {
                { box = { 2893, 3777, 2943, 3854, 0 } },
              },
            },
          },
        },
        {
          id = "activateStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4135, 4848, 4138, 4851, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          id = "standAtTeleportSpot",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          requires = {
            { id = 563, name = "Law rune" },
            { id = 560, name = "Death rune" },
          },
          text = "Get a death rune and a law rune.",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "goDownForOrbAndRunes",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
              },
            },
          },
        },
        {
          id = "takeStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "takeRunes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "goUpToUseTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 650,
    },
    {
      rules = {
        {
          id = "jumpToLedge",
          when = {
            {
              all = {
                { box = { 2942, 3815, 2958, 3829, 1 } },
              },
            },
          },
        },
        {
          id = "climbIceWall",
          when = {
            {
              all = {
                { box = { 2893, 3777, 2943, 3854, 0 } },
              },
            },
          },
        },
        {
          id = "activateStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4135, 4848, 4138, 4851, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          id = "standAtTeleportSpot",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                { has = 560 },
                { has = 563 },
              },
            },
          },
        },
        {
          requires = {
            { id = 563, name = "Law rune" },
            { id = 560, name = "Death rune" },
          },
          text = "Get a death rune and a law rune.",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
                { has = 14534 },
                {
                  ["not"] = { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
                },
              },
            },
          },
        },
        {
          id = "goDownForOrbAndRunes",
          when = {
            {
              all = {
                { box = { 4126, 4840, 4151, 4861, 2 } },
              },
            },
          },
        },
        {
          id = "takeStrangeTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_LUCIEN_ORB_OWNED" },
              },
            },
          },
        },
        {
          id = "takeRunes",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
                { eq = 1, varbit = "WGS_PLAYER_DISGUISED" },
                { eq = 0, varbit = "WGS_DARKSQUALL_RUNES_VIS" },
              },
            },
          },
        },
        {
          id = "goUpToUseTeleorb",
          when = {
            {
              all = {
                { box = { 4108, 4839, 4148, 4859, 1 } },
              },
            },
          },
        },
        {
          id = "enterNorthernSolidDoor",
          when = {
            {
              all = {
                { box = { 4090, 4730, 4160, 4810, 2 } },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "enterCatacombShortcut",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "DWT_SHORTCUT_UNLOCKED" },
              },
            },
          },
        },
        {
          id = "useWesternSolidDoor",
          when = {
            { box = { 4090, 4730, 4160, 4810, 2 } },
          },
        },
        {
          id = "climbWallInCatacombs",
          when = {
            {
              any = {
                { box = { 4090, 4699, 4119, 4752, 1 } },
                { box = { 4118, 4712, 4140, 4727, 1 } },
              },
            },
          },
        },
        {
          id = "jumpBridge",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "enterCatacombs",
          when = {
            { box = { 1862, 4230, 1873, 4247, 0 } },
          },
        },
        {
          id = "climbDownBlackKnightBasement",
          when = {
            { box = { 3015, 3517, 3016, 3519, 0 } },
          },
        },
        {
          id = "pushHiddenWall",
          when = {
            {
              any = {
                { box = { 3008, 3513, 3012, 3518, 0 } },
                { box = { 3013, 3515, 3019, 3516, 0 } },
                { box = { 3019, 3513, 3019, 3518, 0 } },
              },
            },
          },
        },
        { id = "enterBlackKnightFortress", when = {} },
      },
      trackerValue = 660,
    },
    { id = "talkToIdriaAfterChapel", trackerValue = 670 },
    { id = "talkToIdriaAfterChapel", trackerValue = 680 },
    {
      rules = {
        {
          id = "talkToMovario",
          when = {
            { box = { 3205, 9484, 3263, 9537, 0 } },
          },
        },
        { id = "teleportToJuna", when = {} },
      },
      trackerValue = 690,
    },
    {
      rules = {
        {
          id = "talkToMovario",
          when = {
            { box = { 3205, 9484, 3263, 9537, 0 } },
          },
        },
        { id = "teleportToJuna", when = {} },
      },
      trackerValue = 700,
    },
    {
      rules = {
        {
          id = "useLitSapphireLanternOnLightCreature",
          when = {
            { box = { 3205, 9484, 3263, 9537, 0 } },
          },
        },
        { id = "teleportToJuna", when = {} },
      },
      trackerValue = 710,
    },
    {
      rules = {
        {
          id = "touchCube",
          when = {
            {
              all = {
                { box = { 4055, 4546, 4072, 4556, 2 } },
                { eq = 15, varbit = "WGS_ELEMENTAL_KEYS_PLACED_CHECK" },
              },
            },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            {
              all = {
                { box = { 4058, 4552, 4070, 4558, 1 } },
                { eq = 15, varbit = "WGS_ELEMENTAL_KEYS_PLACED_CHECK" },
              },
            },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 15, varbit = "WGS_ELEMENTAL_KEYS_PLACED_CHECK" },
              },
            },
          },
        },
        {
          id = "useFireBlockOnRecess",
          when = {
            {
              all = {
                { box = { 4055, 4546, 4072, 4556, 2 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                { eq = 0, varbit = "WGS_FIRE_KEY_USED" },
              },
            },
          },
        },
        {
          id = "climbWallNextToSkullF1ToF2",
          when = {
            {
              all = {
                { box = { 4058, 4552, 4070, 4558, 1 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                { eq = 0, varbit = "WGS_FIRE_KEY_USED" },
              },
            },
          },
        },
        {
          id = "climbWallNextToSkullF0ToF1",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                { eq = 0, varbit = "WGS_FIRE_KEY_USED" },
              },
            },
          },
        },
        {
          id = "climbDownFromSkullF2ToF1",
          when = {
            {
              all = {
                { box = { 4055, 4546, 4072, 4556, 2 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
              },
            },
          },
        },
        {
          id = "climbDownFromSkullF1ToF0",
          when = {
            {
              all = {
                { box = { 4058, 4552, 4070, 4558, 1 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
              },
            },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            {
              all = {
                { box = { 4107, 5095, 4119, 5116, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                { eq = 1, varbit = "WGS_AIR_KEY_USED" },
              },
            },
          },
        },
        {
          id = "useAirBlockOnRecess",
          when = {
            {
              all = {
                { box = { 4107, 5095, 4119, 5116, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
              },
            },
          },
        },
        {
          id = "enterWestCavity",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                {
                  ["not"] = { eq = 1, varbit = "WGS_AIR_KEY_USED" },
                },
              },
            },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            {
              all = {
                { box = { 4142, 5090, 4152, 5105, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                { eq = 1, varbit = "WGS_EARTH_KEY_USED" },
              },
            },
          },
        },
        {
          id = "useEarthBlockOnRecess",
          when = {
            {
              all = {
                { box = { 4142, 5090, 4152, 5105, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
              },
            },
          },
        },
        {
          id = "enterMiddleCavity",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                {
                  ["not"] = { eq = 1, varbit = "WGS_EARTH_KEY_USED" },
                },
              },
            },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            {
              all = {
                { box = { 4119, 5065, 4145, 5080, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                { eq = 1, varbit = "WGS_WATER_KEY_USED" },
              },
            },
          },
        },
        {
          id = "useWaterBlockOnRecess",
          when = {
            {
              all = {
                { box = { 4119, 5065, 4145, 5080, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
              },
            },
          },
        },
        {
          id = "enterEastCavity",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 1, varbit = "WGS_AIR_ORB_USED" },
                {
                  ["not"] = { eq = 1, varbit = "WGS_WATER_KEY_USED" },
                },
              },
            },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            {
              all = {
                { box = { 4107, 5095, 4119, 5116, 0 } },
              },
            },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            {
              all = {
                { box = { 4142, 5090, 4152, 5105, 0 } },
              },
            },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            {
              all = {
                { box = { 4119, 5065, 4145, 5080, 0 } },
              },
            },
          },
        },
        {
          id = "climbDownFromSkullF2ToF1",
          when = {
            {
              all = {
                { box = { 4055, 4546, 4072, 4556, 2 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                {
                  any = {
                    { eq = 0, varbit = "WGS_AIR_ORB_USED" },
                    { eq = 0, varbit = "WGS_FIRE_ORB_USED" },
                    { eq = 0, varbit = "WGS_EARTH_ORB_USED" },
                  },
                },
              },
            },
          },
        },
        {
          id = "climbDownFromSkullF1ToF0",
          when = {
            {
              all = {
                { box = { 4058, 4552, 4070, 4558, 1 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                {
                  any = {
                    { eq = 0, varbit = "WGS_AIR_ORB_USED" },
                    { eq = 0, varbit = "WGS_FIRE_ORB_USED" },
                    { eq = 0, varbit = "WGS_EARTH_ORB_USED" },
                  },
                },
              },
            },
          },
        },
        {
          id = "useOrbOnAirRecessedBlock",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                { eq = 0, varbit = "WGS_AIR_ORB_USED" },
              },
            },
          },
        },
        {
          id = "useOrbOnFireRecessedBlock",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                { eq = 0, varbit = "WGS_FIRE_ORB_USED" },
              },
            },
          },
        },
        {
          id = "useOrbOnEarthRecessedBlock",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                { eq = 0, varbit = "WGS_EARTH_ORB_USED" },
              },
            },
          },
        },
        {
          id = "useOrbOnWaterRecessedBlock",
          when = {
            {
              all = {
                { box = { 4055, 4546, 4072, 4556, 2 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                { eq = 0, varbit = "WGS_WATER_ORB_USED" },
              },
            },
          },
        },
        {
          id = "climbWallNextToSkullF1ToF2",
          when = {
            {
              all = {
                { box = { 4058, 4552, 4070, 4558, 1 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                { eq = 0, varbit = "WGS_WATER_ORB_USED" },
              },
            },
          },
        },
        {
          id = "climbWallNextToSkullF0ToF1",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { eq = 2, varbit = "WGS_FIRE_BRAZIER" },
                { eq = 0, varbit = "WGS_WATER_ORB_USED" },
              },
            },
          },
        },
        {
          id = "useSpadeOnFireRocks",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { has = 952 },
                { has = 2347 },
                { has = 1755 },
                { eq = 0, varbit = "WGS_FIRE_BRAZIER" },
              },
            },
          },
        },
        {
          id = "useChiselOnFireBrazier",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { has = 952 },
                { has = 2347 },
                { has = 1755 },
                { eq = 1, varbit = "WGS_FIRE_BRAZIER" },
              },
            },
          },
        },
        {
          id = "useSpadeOnEarthRocks",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { has = 952 },
                { has = 2347 },
                { has = 1755 },
                { eq = 0, varbit = "WGS_EARTH_BRAZIER" },
              },
            },
          },
        },
        {
          id = "useChiselOnEarthBrazier",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { has = 952 },
                { has = 2347 },
                { has = 1755 },
                { eq = 1, varbit = "WGS_EARTH_BRAZIER" },
              },
            },
          },
        },
        {
          id = "useChiselOnAirBrazier",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { has = 952 },
                { has = 2347 },
                { has = 1755 },
                { eq = 0, varbit = "WGS_AIR_BRAZIER" },
              },
            },
          },
        },
        {
          id = "useChiselOnWaterBrazier",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { has = 952 },
                { has = 2347 },
                { has = 1755 },
                { eq = 0, varbit = "WGS_WATER_BRAZIER" },
              },
            },
          },
        },
        {
          id = "searchRemainsForHammerAndChisel",
          when = {
            {
              all = {
                { box = { 4040, 4550, 4078, 4613, 0 } },
                { has = 952 },
              },
            },
          },
        },
        {
          id = "searchRemainsForSpade",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 740,
    },
    {
      rules = {
        {
          text = "Use the matching potion ingredients on each statue around the area, then use all the dolmens on the stone table in the middle. You can get ingredients by using your druid pouch on the druid spirits around the area.",
          when = {
            {
              all = {
                { box = { 4025, 4350, 4160, 4480, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4091, 4439, 0 }, kind = "tile" },
          },
          requires = {
            { id = 2963, name = "Silver sickle (b)" },
          },
          text = "Cast bloom near any of the roots for items to fill your druid pouch with.",
          when = {
            {
              all = {
                { box = { 4025, 4350, 4160, 4480, 0 } },
                { has = 2957 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4078, 4441, 0 }, kind = "object", name = "LUC2_SKELETAL_DRUID_CORPSE" },
          },
          text = "Search the skeleton north of the stone table.",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 760,
    },
    {
      rules = {
        {
          text = "Use the matching potion ingredients on each statue around the area, then use all the dolmens on the stone table in the middle. You can get ingredients by using your druid pouch on the druid spirits around the area.",
          when = {
            {
              all = {
                { box = { 4025, 4350, 4160, 4480, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4091, 4439, 0 }, kind = "tile" },
          },
          requires = {
            { id = 2963, name = "Silver sickle (b)" },
          },
          text = "Cast bloom near any of the roots for items to fill your druid pouch with.",
          when = {
            {
              all = {
                { box = { 4025, 4350, 4160, 4480, 0 } },
                { has = 2957 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 4078, 4441, 0 }, kind = "object", name = "LUC2_SKELETAL_DRUID_CORPSE" },
          },
          text = "Search the skeleton north of the stone table.",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 770,
    },
    {
      rules = {
        {
          id = "approachStoneOfJas",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 780,
    },
    {
      rules = {
        {
          id = "fightBalanceElemental",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 800,
    },
    {
      rules = {
        {
          id = "touchStone",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 840,
    },
    {
      rules = {
        {
          id = "talkToMovarioAtStone",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 860,
    },
    {
      rules = {
        {
          id = "talkToMovarioAtStone",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 870,
    },
    {
      rules = {
        {
          id = "fightTormentedDemons",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        {
          id = "climbUpToCubeF0ToF1",
          when = {
            { box = { 4040, 4550, 4078, 4613, 0 } },
          },
        },
        {
          id = "climbUpToCubeF1ToF2",
          when = {
            { box = { 4058, 4552, 4070, 4558, 1 } },
          },
        },
        {
          id = "enterSkull",
          when = {
            { box = { 4055, 4546, 4072, 4556, 2 } },
          },
        },
        {
          id = "leaveEarthRecess",
          when = {
            { box = { 4142, 5090, 4152, 5105, 0 } },
          },
        },
        {
          id = "leaveWaterRecess",
          when = {
            { box = { 4119, 5065, 4145, 5080, 0 } },
          },
        },
        {
          id = "leaveAirRecess",
          when = {
            { box = { 4107, 5095, 4119, 5116, 0 } },
          },
        },
        { ["goto"] = "goIntoAbyss", when = {} },
      },
      trackerValue = 880,
    },
    {
      rules = {
        {
          id = "teleportWithIdria",
          when = {
            { box = { 4025, 4350, 4160, 4480, 0 } },
          },
        },
        { id = "finishQuest", when = {} },
      },
      trackerValue = 890,
    },
  },
  spec = "1.0",
}
