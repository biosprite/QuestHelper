return {
  id = "dragon_slayer",
  title = "Dragon Slayer",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DRAGONQUEST" },
  enemies = {
    { name = "Zombie rats (level 3)" },
    { name = "Ghosts (level 19)" },
    { name = "Skeletons (level 22)" },
    { name = "Zombies (level 24)" },
    { name = "Melzar the Mad (level 43)" },
    { name = "Lesser demon (level 82) (safespottable)" },
    { name = "Elvarg (level 83)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "18650 Strength XP",
      "18650 Defence XP",
      "The ability to equip a Green D'hide Body, Rune Platebody & Dragon Platebody",
      "Access to Crandor",
      "Access to the Corsair Cove Resource Area.",
      "Ability to receive dragons as a slayer task.",
    },
  },
  sections = {
    { steps = { "startQuest", "talkToOziach", "returnToGuildmaster" }, name = "Starting off" },
    {
      requirements = {
        { id = 950, name = "Silk" },
        { id = 301, name = "Lobster pot" },
        { id = 1791, name = "Unfired bowl" },
        { id = 1907, name = "Wizard's mind bomb" },
      },
      steps = {
        "talkToOracle",
        "goIntoDwarvenMine",
        "useSilkOnDoor",
        "usePotOnDoor",
        "useUnfiredBowlOnDoor",
        "useMindBombOnDoor",
        "searchThalzarChest",
      },
      name = "Thalzar's map piece",
    },
    {
      requirements = {
        { name = "Either 33 Magic for Telegrab and a ranged/mage weapon, or 10,000 coins" },
      },
      steps = { "optionsForLozarPiece" },
      name = "Lozar's map piece",
    },
    {
      requirements = {
        { id = 1542, name = "Maze key" },
        { id = -1, name = "Combat equipment", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      steps = {
        "enterMelzarsMaze",
        "killRat",
        "openRedDoor",
        "goUpRatLadder",
        "killGhost",
        "openOrangeDoor",
        "goUpGhostLadder",
        "killSkeleton",
        "openYellowDoor",
        "goDownSkeletonLadder",
        "goDownLadderRoomLadder",
        "goDownBasementEntryLadder",
        "killZombie",
        "openBlueDoor",
        "killMelzar",
        "openMagntaDoor",
        "killLesserDemon",
        "openGreenDoor",
        "openMelzarChest",
      },
      name = "Melzar's map piece",
    },
    { steps = { "getShield" }, name = "Get an anti-dragon shield" },
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Planks", quantity = 3 },
        { id = 1539, name = "Steel nails", quantity = 90 },
        { id = 995, name = "Coins", quantity = 2000 },
      },
      steps = { "talkToKlarense", "boardShip1", "goDownShipLadder", "repairShip" },
      name = "Get a boat",
    },
    { steps = { "repairMap", "talkToNed" }, name = "Get a captain ready" },
    {
      requirements = {
        { id = -1, name = "Combat equipment", quantity = -1 },
        { id = 1540, name = "Anti-dragon shield" },
        { name = "Food", quantity = -1 },
      },
      steps = { "boardShipToGo", "enterCrandorHole", "unlockShortcut", "returnThroughShortcut", "enterElvargArea", "killElvarg" },
      name = "Slaying Elvarg",
    },
    { steps = { "finishQuest" }, name = "Finish the quest" },
  },
  shared = {
    askQuestions = {
      rules = {
        {
          id = "askAboutLozar",
          when = {
            {
              all = {
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "askAboutThalzar",
          when = {
            {
              all = {
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "askAboutMelzar",
          when = {
            {
              all = {
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "askAboutShield",
          when = {
            { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
          },
        },
        { id = "returnToGuildmaster", when = {} },
      },
    },
    getBoat = {
      rules = {
        {
          id = "repairShip3",
          when = {
            {
              all = {
                { eq = 3, varbit = "DRAGONQUEST" },
                { box = { 3041, 9639, 3050, 9641, 1 } },
                { eq = 1, varbit = "DRAGONSLAYER_SHIP_TWOTHIRD_FIXED" },
              },
            },
          },
        },
        {
          id = "repairShip2",
          when = {
            {
              all = {
                { eq = 3, varbit = "DRAGONQUEST" },
                { box = { 3041, 9639, 3050, 9641, 1 } },
                { eq = 1, varbit = "DRAGONSLAYER_SHIP_ONETHIRD_FIXED" },
              },
            },
          },
        },
        {
          id = "repairShip",
          when = {
            {
              all = {
                { eq = 3, varbit = "DRAGONQUEST" },
                { box = { 3041, 9639, 3050, 9641, 1 } },
              },
            },
          },
        },
        {
          id = "goDownShipLadder",
          when = {
            {
              all = {
                { eq = 3, varbit = "DRAGONQUEST" },
                { box = { 3041, 3207, 3050, 3209, 1 } },
              },
            },
          },
        },
        {
          id = "boardShip3",
          when = {
            {
              all = {
                { eq = 3, varbit = "DRAGONQUEST" },
                { eq = 1, varbit = "DRAGONSLAYER_SHIP_TWOTHIRD_FIXED" },
              },
            },
          },
        },
        {
          id = "boardShip2",
          when = {
            {
              all = {
                { eq = 3, varbit = "DRAGONQUEST" },
                { eq = 1, varbit = "DRAGONSLAYER_SHIP_ONETHIRD_FIXED" },
              },
            },
          },
        },
        {
          id = "boardShip1",
          when = {
            {
              all = {
                { eq = 3, varbit = "DRAGONQUEST" },
              },
            },
          },
        },
        { id = "talkToKlarense", when = {} },
      },
    },
    getCaptain = {
      rules = {
        {
          id = "talkToNed",
          when = {
            { has = 1538 },
          },
        },
        { id = "repairMap", when = {} },
      },
    },
    getLozarPiece = {
      rules = {
        { id = "optionsForLozarPiece", when = {} },
      },
    },
    getMelzarPiece = {
      rules = {
        {
          id = "openMelzarChest",
          when = {
            {
              any = {
                { box = { 2924, 9656, 2942, 9656, 0 } },
                { box = { 2926, 9657, 2942, 9657, 0 } },
              },
            },
          },
        },
        {
          id = "openGreenDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2924, 9652, 2933, 9655, 0 } },
                    { box = { 2933, 9647, 2934, 9658, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killLesserDemon",
          when = {
            {
              any = {
                { box = { 2924, 9652, 2933, 9655, 0 } },
                { box = { 2933, 9647, 2934, 9658, 0 } },
              },
            },
          },
        },
        {
          id = "openMagntaDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2927, 9643, 2930, 9651, 0 } },
                    { box = { 2931, 9646, 2931, 9651, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killMelzar",
          when = {
            {
              any = {
                { box = { 2927, 9643, 2930, 9651, 0 } },
                { box = { 2931, 9646, 2931, 9651, 0 } },
              },
            },
          },
        },
        {
          id = "openBlueDoor",
          when = {
            {
              all = {
                { box = { 2931, 9639, 2933, 9644, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killZombie",
          when = {
            { box = { 2931, 9639, 2933, 9644, 0 } },
          },
        },
        {
          id = "goDownBasementEntryLadder",
          when = {
            {
              any = {
                { box = { 2937, 3237, 2940, 3245, 0 } },
                { box = { 2932, 3240, 2936, 3242, 0 } },
              },
            },
          },
        },
        {
          id = "goDownLadderRoomLadder",
          when = {
            { box = { 2937, 3237, 2940, 3241, 1 } },
          },
        },
        {
          id = "goDownSkeletonLadder",
          when = {
            {
              any = {
                { box = { 2922, 3239, 2925, 3249, 2 } },
                { box = { 2926, 3237, 2940, 3241, 2 } },
                { box = { 2936, 3242, 2940, 3243, 2 } },
              },
            },
          },
        },
        {
          id = "openYellowDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2922, 3250, 2932, 3252, 2 } },
                    { box = { 2921, 3253, 2935, 3257, 2 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killSkeleton",
          when = {
            {
              any = {
                { box = { 2922, 3250, 2932, 3252, 2 } },
                { box = { 2921, 3253, 2935, 3257, 2 } },
              },
            },
          },
        },
        {
          id = "goUpGhostLadder",
          when = {
            {
              any = {
                { box = { 2931, 3252, 2936, 3254, 1 } },
                { box = { 2933, 3255, 2936, 3256, 1 } },
              },
            },
          },
        },
        {
          id = "openOrangeDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2926, 3247, 2930, 3257, 1 } },
                    { box = { 2921, 3250, 2925, 3257, 1 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killGhost",
          when = {
            {
              any = {
                { box = { 2926, 3247, 2930, 3257, 1 } },
                { box = { 2921, 3250, 2925, 3257, 1 } },
              },
            },
          },
        },
        {
          id = "goUpRatLadder",
          when = {
            {
              any = {
                { box = { 2922, 3251, 2925, 3255, 0 } },
                { box = { 2923, 3255, 2929, 3257, 0 } },
              },
            },
          },
        },
        {
          id = "openRedDoor",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2926, 3243, 2937, 3254, 0 } },
                    { box = { 2930, 3255, 2937, 3257, 0 } },
                    { box = { 2938, 3246, 2940, 3250, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "killRat",
          when = {
            {
              any = {
                { box = { 2926, 3243, 2937, 3254, 0 } },
                { box = { 2930, 3255, 2937, 3257, 0 } },
                { box = { 2938, 3246, 2940, 3250, 0 } },
              },
            },
          },
        },
        { id = "enterMelzarsMaze", when = {} },
      },
    },
    getShieldSteps = {
      rules = {
        {
          id = "getShield",
          when = {
            { box = { 3203, 3206, 3217, 3231, 1 } },
          },
        },
        { id = "goUpToDukeHoracio", when = {} },
      },
    },
    getThalzarPiece = {
      rules = {
        {
          id = "searchThalzarChest2",
          when = {
            {
              all = {
                { bit = 17, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 18, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 19, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 20, eq = 1, var = "DRAGONQUESTVAR" },
                { box = { 2960, 9696, 3062, 9854, 0 } },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "searchThalzarChest",
          when = {
            {
              all = {
                { bit = 17, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 18, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 19, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 20, eq = 1, var = "DRAGONQUESTVAR" },
                { box = { 2960, 9696, 3062, 9854, 0 } },
              },
            },
          },
        },
        {
          id = "useMindBombOnDoor",
          when = {
            {
              all = {
                { box = { 2960, 9696, 3062, 9854, 0 } },
                { bit = 17, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 19, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 18, eq = 1, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "useUnfiredBowlOnDoor",
          when = {
            {
              all = {
                { box = { 2960, 9696, 3062, 9854, 0 } },
                { bit = 17, eq = 1, var = "DRAGONQUESTVAR" },
                { bit = 19, eq = 1, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "usePotOnDoor",
          when = {
            {
              all = {
                { box = { 2960, 9696, 3062, 9854, 0 } },
                { bit = 17, eq = 1, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "useSilkOnDoor",
          when = {
            {
              all = {
                { eq = 1, varbit = "DRAGONSLAYER_SECRET_TOLD" },
                { box = { 2960, 9696, 3062, 9854, 0 } },
              },
            },
          },
        },
        {
          id = "goIntoDwarvenMine",
          when = {
            { eq = 1, varbit = "DRAGONSLAYER_SECRET_TOLD" },
          },
        },
        { id = "talkToOracle", when = {} },
      },
    },
  },
  stepDefs = {
    askAboutLozar = {
      id = "askAboutLozar",
      dialog = {
        "About my quest to kill the dragon...",
        "I talked to Oziach...",
        "How can I find the route to Crandor?",
        "Where is Lozar's map piece?",
      },
      highlights = {
        { coords = { 3190, 3360, 0 }, kind = "npc", name = "GUILDMASTER" },
      },
      text = "Return to the Guildmaster and ask him all the available questions.",
    },
    askAboutMelzar = {
      id = "askAboutMelzar",
      dialog = {
        "About my quest to kill the dragon...",
        "I talked to Oziach...",
        "How can I find the route to Crandor?",
        "Where is Melzar's map piece?",
      },
      highlights = {
        { coords = { 3190, 3360, 0 }, kind = "npc", name = "GUILDMASTER" },
      },
      text = "Return to the Guildmaster and ask him all the available questions.",
    },
    askAboutShield = {
      id = "askAboutShield",
      dialog = { "About my quest to kill the dragon...", "I talked to Oziach...", "How can I protect myself from the dragon's breath?" },
      highlights = {
        { coords = { 3190, 3360, 0 }, kind = "npc", name = "GUILDMASTER" },
      },
      text = "Return to the Guildmaster and ask him all the available questions.",
    },
    askAboutThalzar = {
      id = "askAboutThalzar",
      dialog = {
        "About my quest to kill the dragon...",
        "I talked to Oziach...",
        "How can I find the route to Crandor?",
        "Where is Thalzar's map piece?",
      },
      highlights = {
        { coords = { 3190, 3360, 0 }, kind = "npc", name = "GUILDMASTER" },
      },
      text = "Return to the Guildmaster and ask him all the available questions.",
    },
    boardShip1 = {
      id = "boardShip1",
      highlights = {
        { coords = { 3047, 3205, 0 }, kind = "object", name = "DRAGONSHIPGANGPLANK_ON" },
      },
      requires = {
        { name = "Steel nails", quantity = 90 },
        { id = 960, name = "Planks", quantity = 3 },
        { id = 2347, name = "Hammer" },
      },
      substeps = {
        { id = "boardShip2" },
        { id = "boardShip3" },
      },
      text = "Board your new ship.",
    },
    boardShip2 = {
      id = "boardShip2",
      highlights = {
        { coords = { 3047, 3205, 0 }, kind = "object", name = "DRAGONSHIPGANGPLANK_ON" },
      },
      requires = {
        { name = "Steel nails", quantity = 60 },
        { id = 960, name = "Planks", quantity = 2 },
        { id = 2347, name = "Hammer" },
      },
      text = "Board your new ship.",
    },
    boardShip3 = {
      id = "boardShip3",
      highlights = {
        { coords = { 3047, 3205, 0 }, kind = "object", name = "DRAGONSHIPGANGPLANK_ON" },
      },
      requires = {
        { name = "Steel nails", quantity = 30 },
        { id = 960, name = "Plank" },
        { id = 2347, name = "Hammer" },
      },
      text = "Board your new ship.",
    },
    boardShipToGo = {
      id = "boardShipToGo",
      highlights = {
        { coords = { 3047, 3205, 0 }, kind = "object", name = "DRAGONSHIPGANGPLANK_ON" },
      },
      requires = {
        { id = 1540, name = "Anti-dragon shield" },
        { id = -1, name = "Combat equipment", quantity = -1 },
      },
      substeps = {
        { id = "talkToNedOnShip" },
      },
      text = "Prepare to fight Elvarg (level 83). When you're ready, go board your boat in Port Sarim and talk to Ned.",
    },
    enterCrandorHole = {
      id = "enterCrandorHole",
      highlights = {
        { coords = { 2834, 3256, 0 }, kind = "object", name = "DRAGON_SLAYER_QIP_RUIN_ENTRANCE" },
      },
      text = "Go to the center of the island and go down the hole.",
    },
    enterElvargArea = {
      id = "enterElvargArea",
      highlights = {
        { coords = { 2846, 9635, 0 }, kind = "object", name = "DRAGON_SLAYER_QIP_STALAGTITE_JUMP" },
      },
      requires = {
        { id = 1540, name = "Anti-dragon shield" },
      },
      substeps = {
        { id = "goDownIntoKaramjaVolcano" },
        { id = "repairShipAgainAndSail" },
      },
      text = "Enter Elvarg's area and kill her.",
    },
    enterMelzarsMaze = {
      id = "enterMelzarsMaze",
      dialog = {
        "About my quest to kill the dragon...",
        "I talked to Oziach...",
        "How can I find the route to Crandor?",
        "Where is Melzar's map piece?",
      },
      highlights = {
        { coords = { 2941, 3248, 0 }, kind = "object", name = "MELZARDOOR" },
      },
      requires = {
        { id = 1542, name = "Maze key" },
      },
      text = "Enter Melzar's Maze north of Rimmington. Be prepared to fight multiple monsters up to a level 82 lesser demon.",
    },
    finishQuest = {
      id = "finishQuest",
      highlights = {
        { coords = { 3068, 3517, 0 }, kind = "npc", name = "OZIACH" },
      },
      text = "Talk to Oziach in his house in north western Edgeville to finish the quest.",
    },
    getShield = {
      id = "getShield",
      dialog = {
        "I seek a shield that will protect me from dragonbreath.",
        "Elvarg, the dragon of Crandor island!",
        "Yes",
        "So, are you going to give me the shield or not?",
      },
      highlights = {
        { coords = { 3210, 3220, 1 }, kind = "npc", name = "DUKE_OF_LUMBRIDGE" },
      },
      substeps = {
        { id = "goUpToDukeHoracio" },
      },
      text = "Talk to Duke Horacio on the first floor of Lumbridge castle for the anti-dragon shield if you don't have one.",
    },
    goDownBasementEntryLadder = {
      id = "goDownBasementEntryLadder",
      highlights = {
        { coords = { 2932, 3240, 0 }, kind = "object", name = "FUNLADDERTOP" },
      },
      text = "Climb down the ladder into the basement.",
    },
    goDownIntoKaramjaVolcano = {
      id = "goDownIntoKaramjaVolcano",
      highlights = {
        { coords = { 2857, 3169, 0 }, kind = "object", name = "VOLCANO_ENTRANCE" },
      },
      requires = {
        { id = 1540, name = "Anti-dragon shield" },
        { id = -1, name = "Combat equipment", quantity = -1 },
      },
      text = "Prepare to fight Elvarg again, and go to the Karamja volcano and enter it.",
    },
    goDownLadderRoomLadder = {
      id = "goDownLadderRoomLadder",
      highlights = {
        { coords = { 2937, 3240, 1 }, kind = "object", name = "LADDERTOP" },
      },
      text = "Climb down again.",
    },
    goDownShipLadder = {
      id = "goDownShipLadder",
      highlights = {
        { coords = { 3049, 3208, 1 }, kind = "object", name = "DRAGONSHIPLADDERTOP" },
      },
      text = "Go down into the ship's hull.",
    },
    goDownSkeletonLadder = {
      id = "goDownSkeletonLadder",
      highlights = {
        { coords = { 2940, 3240, 2 }, kind = "object", name = "LADDERTOP" },
      },
      text = "Climb down the ladder.",
    },
    goIntoDwarvenMine = {
      id = "goIntoDwarvenMine",
      highlights = {
        { coords = { 3019, 3450, 0 }, kind = "object", name = "FAI_DWARF_TRAPDOOR_DOWN" },
      },
      requires = {
        { id = 950, name = "Silk" },
        { id = 301, name = "Lobster pot" },
        { id = 1907, name = "Wizard's mind bomb" },
        { id = 1791, name = "Unfired bowl" },
      },
      text = "Go down the ladder in the dwarven camp to the south into the Dwarven Mines.",
    },
    goUpGhostLadder = {
      id = "goUpGhostLadder",
      highlights = {
        { coords = { 2934, 3254, 1 }, kind = "object", name = "LADDER" },
      },
      text = "Climb up the ladder.",
    },
    goUpRatLadder = {
      id = "goUpRatLadder",
      highlights = {
        { coords = { 2928, 3256, 0 }, kind = "object", name = "LADDER" },
      },
      text = "Climb up the ladder.",
    },
    goUpToDukeHoracio = {
      id = "goUpToDukeHoracio",
      highlights = {
        { coords = { 3205, 3208, 0 }, kind = "object", name = "SPIRALSTAIRS" },
      },
      text = "Talk to Duke Horacio on the first floor of Lumbridge castle for the anti-dragon shield if you don't have one.",
    },
    killElvarg = {
      id = "killElvarg",
      highlights = {
        { coords = { 2855, 9637, 0 }, kind = "npc", name = "ELVARG" },
      },
      text = "Kill Elvarg.",
    },
    killGhost = {
      id = "killGhost",
      highlights = {
        { coords = { 2927, 3253, 1 }, kind = "npc", name = "DRAGONSLAYER_GHOST_1_KEY" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Kill the marked ghost for a key.",
    },
    killLesserDemon = {
      id = "killLesserDemon",
      highlights = {
        { coords = { 2936, 9652, 0 }, kind = "npc", name = "DRAGONSLAYER_DEMON" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Kill the lesser demon. You can safe spot it from the spot east of the magenta door.",
    },
    killMelzar = {
      id = "killMelzar",
      highlights = {
        { coords = { 2929, 9649, 0 }, kind = "npc", name = "MELZAR_THE_MAD" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Kill Melzar the Mad for a magenta key.",
    },
    killRat = {
      id = "killRat",
      highlights = {
        { coords = { 2933, 3250, 0 }, kind = "npc", name = "DRAGONSLAYER_GIANTRAT_1_KEY" },
      },
      text = "Kill the marked zombie rat for a key.",
    },
    killSkeleton = {
      id = "killSkeleton",
      highlights = {
        { coords = { 2927, 3253, 2 }, kind = "npc", name = "DRAGONSLAYER_SKELETON_1_KEY" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Kill the marked skeleton for a key",
    },
    killZombie = {
      id = "killZombie",
      highlights = {
        { coords = { 2932, 9643, 0 }, kind = "npc", name = "DRAGONSLAYER_ZOMBIE_1_KEY" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Kill the marked zombie for a key",
    },
    openBlueDoor = {
      id = "openBlueDoor",
      highlights = {
        { coords = { 2931, 9644, 0 }, kind = "object", name = "BLUEDOOR" },
      },
      text = "Go through the blue door in the north west corner.",
    },
    openGreenDoor = {
      id = "openGreenDoor",
      highlights = {
        { coords = { 2936, 9655, 0 }, kind = "object", name = "GREENDOOR" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Go through the green door.",
    },
    openMagntaDoor = {
      id = "openMagntaDoor",
      highlights = {
        { coords = { 2929, 9652, 0 }, kind = "object", name = "MAGENTADOOR" },
      },
      text = "Go through the magenta door.",
    },
    openMelzarChest = {
      id = "openMelzarChest",
      highlights = {
        { coords = { 2935, 9657, 0 }, kind = "object", name = "FUNCHESTSHUT" },
      },
      text = "Open the chest and get Melzar's map part.",
    },
    openOrangeDoor = {
      id = "openOrangeDoor",
      highlights = {
        { coords = { 2931, 3253, 1 }, kind = "object", name = "ORANGEDOOR" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Go through second yellow door from the north.",
    },
    openRedDoor = {
      id = "openRedDoor",
      highlights = {
        { coords = { 2926, 3253, 0 }, kind = "object", name = "REDDOOR" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Go through the north west red door",
    },
    openYellowDoor = {
      id = "openYellowDoor",
      highlights = {
        { coords = { 2924, 3249, 2 }, kind = "object", name = "YELLOWDOOR" },
      },
      requires = {
        { name = "Key" },
      },
      text = "Go through south west yellow door.",
    },
    optionsForLozarPiece = {
      id = "optionsForLozarPiece",
      dialog = {
        "I believe you've got a piece of a map that I need.",
        "I suppose I could pay you for the map piece...",
        "Alright then, 10,000 it is.",
      },
      highlights = {
        { coords = { 3015, 3195, 0 }, kind = "npc", name = "WORMBRAIN" },
      },
      text = "Go to Port Sarim Jail. You can either pay Wormbrain there 10,000 coins for Lozar's map piece, or kill him with ranged/mage and telegrab it with level 33 magic.",
    },
    repairMap = {
      id = "repairMap",
      requires = {
        { name = "Map part" },
        { name = "Map part" },
        { name = "Map part" },
      },
      text = "Use the three map parts together to repair the map.",
    },
    repairShip = {
      id = "repairShip",
      highlights = {
        { coords = { 3047, 9639, 1 }, kind = "object", name = "DRAGONSLAYER_SHIPHOLE" },
      },
      requires = {
        { name = "Steel nails", quantity = 90 },
        { id = 960, name = "Planks", quantity = 3 },
        { id = 2347, name = "Hammer" },
      },
      substeps = {
        { id = "repairShip2" },
        { id = "repairShip3" },
      },
      text = "Repair the hole in the hull 3 times.",
    },
    repairShip2 = {
      id = "repairShip2",
      highlights = {
        { coords = { 3047, 9639, 1 }, kind = "object", name = "DRAGONSLAYER_SHIPHOLE" },
      },
      requires = {
        { name = "Steel nails", quantity = 60 },
        { id = 960, name = "Planks", quantity = 2 },
        { id = 2347, name = "Hammer" },
      },
      text = "Repair the hole in the hull 2 more times.",
    },
    repairShip3 = {
      id = "repairShip3",
      highlights = {
        { coords = { 3047, 9639, 1 }, kind = "object", name = "DRAGONSLAYER_SHIPHOLE" },
      },
      requires = {
        { name = "Steel nails", quantity = 30 },
        { id = 960, name = "Plank" },
        { id = 2347, name = "Hammer" },
      },
      text = "Repair the hole in the hull 1 more time.",
    },
    repairShipAgainAndSail = {
      id = "repairShipAgainAndSail",
      requires = {
        { id = 960, name = "Planks", quantity = 3 },
        { name = "Steel nails", quantity = 90 },
        { id = 2347, name = "Hammer" },
      },
      text = "As you did not unlock the shortcut, you will need to repair your ship again and sail to Crandor.",
    },
    returnThroughShortcut = {
      id = "returnThroughShortcut",
      highlights = {
        { coords = { 2836, 9600, 0 }, kind = "object", name = "DRAGONSECRETDOOR" },
      },
      text = "Return back through the shortcut.",
    },
    returnToGuildmaster = {
      id = "returnToGuildmaster",
      dialog = { "About my quest to kill the dragon...", "I talked to Oziach...", "Where can I find the right ship?" },
      highlights = {
        { coords = { 3190, 3360, 0 }, kind = "npc", name = "GUILDMASTER" },
      },
      substeps = {
        { id = "askAboutShield" },
        { id = "askAboutMelzar" },
        { id = "askAboutLozar" },
        { id = "askAboutThalzar" },
      },
      text = "Return to the Guildmaster and ask him all the available questions.",
    },
    searchThalzarChest = {
      id = "searchThalzarChest",
      highlights = {
        { coords = { 3057, 9841, 0 }, kind = "object", name = "ORACLECHESTSHUT" },
      },
      substeps = {
        { id = "searchThalzarChest2" },
      },
      text = "Search the chest for Thalzar's map piece.",
    },
    searchThalzarChest2 = {
      id = "searchThalzarChest2",
      highlights = {
        { coords = { 3057, 9841, 0 }, kind = "object", name = "ORACLECHESTOPEN" },
      },
      text = "Search the chest for Thalzar's map piece.",
    },
    startQuest = {
      id = "startQuest",
      dialog = { "Can I have a quest?" },
      highlights = {
        { coords = { 3190, 3360, 0 }, kind = "npc", name = "GUILDMASTER" },
      },
      text = "Talk to the Guildmaster in the Champions' Guild, south of Varrock.",
    },
    talkToKlarense = {
      id = "talkToKlarense",
      dialog = { "I'd like to buy her.", "Yep, sounds good." },
      highlights = {
        { coords = { 3044, 3203, 0 }, kind = "npc", name = "KLARENSE" },
      },
      requires = {
        { id = 960, name = "Planks", quantity = 3 },
        { name = "Steel nails", quantity = 90 },
        { id = 2347, name = "Hammer" },
        { id = 995, name = "Coins", quantity = 2000 },
      },
      text = "Talk to Klarense on the south Port Sarim docks and buy his boat.",
    },
    talkToNed = {
      id = "talkToNed",
      dialog = { "You're a sailor? Could you take me to Crandor?" },
      highlights = {
        { coords = { 3098, 3257, 0 }, kind = "npc", name = "NED" },
      },
      requires = {
        { id = 1538, name = "Crandor map" },
      },
      text = "Bring Ned your map and ask him to be your captain.",
    },
    talkToNedOnShip = {
      id = "talkToNedOnShip",
      dialog = { "Yes, let's go!" },
      highlights = {
        { coords = { 3048, 3208, 1 }, kind = "npc", name = "NED" },
      },
      text = "Talk to Ned to go to Crandor.",
    },
    talkToOracle = {
      id = "talkToOracle",
      dialog = { "I seek a piece of the map to the island of Crandor." },
      highlights = {
        { coords = { 3014, 3501, 0 }, kind = "npc", name = "ORACLE" },
      },
      requires = {
        { id = 950, name = "Silk" },
        { id = 301, name = "Lobster pot" },
        { id = 1907, name = "Wizard's mind bomb" },
        { id = 1791, name = "Unfired bowl" },
      },
      text = "Talk to the Oracle on top of Ice Mountain.",
    },
    talkToOziach = {
      id = "talkToOziach",
      dialog = {
        "Can you sell me a rune platebody?",
        "The Guildmaster of the Champions' Guild told me.",
        "I thought you were going to give me a quest.",
        "A dragon, that sounds like fun.",
      },
      highlights = {
        { coords = { 3068, 3517, 0 }, kind = "npc", name = "OZIACH" },
      },
      text = "Talk to Oziach in his house in north western Edgeville.",
    },
    unlockShortcut = {
      id = "unlockShortcut",
      highlights = {
        { coords = { 2836, 9600, 0 }, kind = "object", name = "DRAGONSECRETDOOR" },
      },
      text = "Go all the way south and through the wall to unlock the shortcut to return here if needed.",
    },
    useMindBombOnDoor = {
      id = "useMindBombOnDoor",
      highlights = {
        { coords = { 3050, 9840, 0 }, kind = "object", name = "DRAGON_SLAYER_QIP_MAGIC_DOOR" },
        { id = 1907, kind = "item" },
      },
      requires = {
        { id = 301, name = "Lobster pot" },
        { id = 1907, name = "Wizard's mind bomb" },
        { id = 1791, name = "Unfired bowl" },
      },
      text = "Go to the north east of the Dwarven Mines and use the wizard's mind bomb on the magic door (BE CAREFUL NOT TO DRINK IT).",
    },
    usePotOnDoor = {
      id = "usePotOnDoor",
      highlights = {
        { coords = { 3050, 9840, 0 }, kind = "object", name = "DRAGON_SLAYER_QIP_MAGIC_DOOR" },
        { id = 301, kind = "item" },
      },
      requires = {
        { id = 301, name = "Lobster pot" },
        { id = 1907, name = "Wizard's mind bomb" },
        { id = 1791, name = "Unfired bowl" },
      },
      text = "Go to the north east of the Dwarven Mines and use the lobster pot on the magic door.",
    },
    useSilkOnDoor = {
      id = "useSilkOnDoor",
      highlights = {
        { coords = { 3050, 9840, 0 }, kind = "object", name = "DRAGON_SLAYER_QIP_MAGIC_DOOR" },
        { id = 950, kind = "item" },
      },
      requires = {
        { id = 950, name = "Silk" },
        { id = 301, name = "Lobster pot" },
        { id = 1907, name = "Wizard's mind bomb" },
        { id = 1791, name = "Unfired bowl" },
      },
      text = "Go to the north east of the Dwarven Mines and use the silk on the magic door.",
    },
    useUnfiredBowlOnDoor = {
      id = "useUnfiredBowlOnDoor",
      highlights = {
        { coords = { 3050, 9840, 0 }, kind = "object", name = "DRAGON_SLAYER_QIP_MAGIC_DOOR" },
        { id = 1791, kind = "item" },
      },
      requires = {
        { id = 1907, name = "Wizard's mind bomb" },
        { id = 1791, name = "Unfired bowl" },
      },
      text = "Go to the north east of the Dwarven Mines and use the unfired bowl on the magic door.",
    },
  },
  steps = {
    { id = "startQuest", trackerValue = 0 },
    { id = "talkToOziach", trackerValue = 1 },
    {
      rules = {
        {
          ["goto"] = "getCaptain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                { has = 1540 },
                { eq = 1, varbit = "DRAGONSLAYER_SHIP_FULLYFIXED" },
              },
            },
          },
        },
        {
          ["goto"] = "getBoat",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                { has = 1540 },
              },
            },
          },
        },
        {
          ["goto"] = "getShieldSteps",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          ["goto"] = "getMelzarPiece",
          when = {
            {
              any = {
                { box = { 2922, 3237, 2942, 9658, 0 } },
                { box = { 1, 2, 2920, 9639, 0 } },
                {
                  all = {
                    {
                      any = {
                        { has = 1538 },
                        { UNSUPPORTED = true },
                      },
                    },
                    {
                      any = {
                        { has = 1538 },
                        { UNSUPPORTED = true },
                      },
                    },
                    { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "getLozarPiece",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          ["goto"] = "getThalzarPiece",
          when = {
            {
              all = {
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        { ["goto"] = "askQuestions", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          ["goto"] = "getCaptain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                { has = 1540 },
                { eq = 1, varbit = "DRAGONSLAYER_SHIP_FULLYFIXED" },
              },
            },
          },
        },
        {
          ["goto"] = "getBoat",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                { has = 1540 },
              },
            },
          },
        },
        {
          ["goto"] = "getShieldSteps",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          ["goto"] = "getMelzarPiece",
          when = {
            {
              any = {
                { box = { 2922, 3237, 2942, 9658, 0 } },
                { box = { 1, 2, 2920, 9639, 0 } },
                {
                  all = {
                    {
                      any = {
                        { has = 1538 },
                        { UNSUPPORTED = true },
                      },
                    },
                    {
                      any = {
                        { has = 1538 },
                        { UNSUPPORTED = true },
                      },
                    },
                    { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "getLozarPiece",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          ["goto"] = "getThalzarPiece",
          when = {
            {
              all = {
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        { ["goto"] = "askQuestions", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          ["goto"] = "getCaptain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                { has = 1540 },
                { eq = 1, varbit = "DRAGONSLAYER_SHIP_FULLYFIXED" },
              },
            },
          },
        },
        {
          ["goto"] = "getBoat",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                { has = 1540 },
              },
            },
          },
        },
        {
          ["goto"] = "getShieldSteps",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          ["goto"] = "getMelzarPiece",
          when = {
            {
              any = {
                { box = { 2922, 3237, 2942, 9658, 0 } },
                { box = { 1, 2, 2920, 9639, 0 } },
                {
                  all = {
                    {
                      any = {
                        { has = 1538 },
                        { UNSUPPORTED = true },
                      },
                    },
                    {
                      any = {
                        { has = 1538 },
                        { UNSUPPORTED = true },
                      },
                    },
                    { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                    { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
                  },
                },
              },
            },
          },
        },
        {
          ["goto"] = "getLozarPiece",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 1538 },
                    { UNSUPPORTED = true },
                  },
                },
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          ["goto"] = "getThalzarPiece",
          when = {
            {
              all = {
                { bit = 14, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 15, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 11, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 12, eq = 0, var = "DRAGONQUESTVAR" },
                { bit = 13, eq = 0, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        { ["goto"] = "askQuestions", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          id = "talkToNedOnShip",
          when = {
            { box = { 3041, 3207, 3050, 3209, 1 } },
          },
        },
        { id = "boardShipToGo", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          id = "killElvarg",
          when = {
            { box = { 2846, 9625, 2867, 9651, 0 } },
          },
        },
        {
          id = "enterElvargArea",
          when = {
            {
              all = {
                { box = { 2821, 9600, 2872, 9663, 0 } },
                { bit = 6, eq = 1, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "returnThroughShortcut",
          when = {
            {
              all = {
                { box = { 2827, 9547, 2867, 9599, 0 } },
                { bit = 6, eq = 1, var = "DRAGONQUESTVAR" },
              },
            },
          },
        },
        {
          id = "unlockShortcut",
          when = {
            { box = { 2821, 9600, 2872, 9663, 0 } },
          },
        },
        {
          id = "enterCrandorHole",
          when = {
            { box = { 2810, 3228, 2867, 3312, 0 } },
          },
        },
        {
          id = "goDownIntoKaramjaVolcano",
          when = {
            { bit = 6, eq = 1, var = "DRAGONQUESTVAR" },
          },
        },
        { id = "repairShipAgainAndSail", when = {} },
      },
      trackerValue = 8,
    },
    { id = "finishQuest", trackerValue = 9 },
  },
  spec = "1.0",
}
