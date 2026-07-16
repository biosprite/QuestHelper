return {
  id = "darkness_of_hallowvale",
  title = "Darkness Of Hallowvale",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MYREQUE_3_MAIN_VAR" },
  requirements = {
    quests = {
      { title = "In Aid Of The Myreque" },
    },
    skills = {
      { level = 5, skill = "Construction" },
      { level = 20, skill = "Mining" },
      { level = 22, skill = "Thieving" },
      { level = 26, skill = "Agility" },
      { level = 32, skill = "Crafting" },
      { level = 33, skill = "Magic" },
      { level = 40, skill = "Strength" },
    },
  },
  itemsRequired = {
    { id = 2347, name = "Hammer" },
    { id = 960, name = "Plank", quantity = 2 },
    { id = 56392, name = "Nails", quantity = 8 },
    { id = 946, name = "Knife" },
  },
  recommended = {
    items = {
      { id = 563, name = "Law rune" },
      { id = 556, name = "Air rune" },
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
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "2 Quest Points",
      "7000 Agility XP",
      "6000 Thieving XP",
      "2000 Construction XP",
      "3 x 2,000 Experience Tomes (Any skill over level 30).",
    },
  },
  sections = {
    {
      requirements = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 2 },
        { name = "Nails", quantity = 8 },
        { id = 946, name = "Knife" },
      },
      steps = {
        "startQuest",
        "leavePubBasement",
        "usePlankOnBoat",
        "usePlankOnChute",
        "pushBoat",
        "boardBoat",
        "kickBoard",
        "climbDownBoard",
        "talkToCitizen",
        "talkToRal",
        "goTravelToMyrequeBase",
        "pressDecoratedWall",
        "enterRug",
        "talkToVertida",
        "talkToVeliafAfterContact",
      },
      name = "Infiltrating Meiyerditch",
    },
    {
      steps = { "talkToDrezelAfterVeliaf", "searchBushes", "talkToDrezelAfterBushes", "talkToRoald", "talkToVeliafAfterDrezel" },
      name = "Murder at Paterdomus",
    },
    {
      requirements = {
        { id = 946, name = "Knife" },
      },
      steps = {
        "returnToMeiyerditch",
        "goToSafalaan",
        "goSketchNorth",
        "goSketchWest",
        "goSketchSouth",
        "tankVanstrom",
        "goTalkToSarius",
        "goFinishSouthSketch",
        "goOpenFireplace",
        "useKnifeOnPortrait",
        "readMessage",
        "returnToSafalaanInBaseNoSketches",
      },
      name = "Mapping Castle Drakan",
    },
    {
      requirements = {
        { id = 946, name = "Knife" },
        { id = 563, name = "Law rune" },
        { id = 556, name = "Air rune" },
      },
      steps = { "useKnifeOnTapestry", "useKeyOnStatue", "goDownToLab", "telegrabBook", "bringSafalaanBook", "bringMessageToVeliafToFinish" },
      name = "Investigate the lab",
    },
  },
  shared = {
    bringSafalaanBook = {
      rules = {
        {
          id = "talkToSafalaanInBase",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3637, 9697, 0 }, kind = "object", name = "MYQ3_LAB_STAIRS_UP" },
          },
          text = "Leave the lab.",
          when = {
            { box = { 3623, 9681, 3639, 9702, 0 } },
          },
        },
        {
          id = "enterRug",
          when = {
            { gte = 1, varbit = "MYQ3_HIDEOUT_TRAPDOOR" },
          },
        },
        { id = "returnToMeiyBase", when = {} },
      },
      text = "Return to Safalaan with the Haemalchemy book.",
    },
    getToNorthMeiy = {
      rules = {
        {
          id = "climbOverBrokenWall",
          when = {
            { box = { 3489, 3231, 3491, 3232, 0 } },
          },
        },
        {
          dialog = { "Do you have a spare pick?" },
          highlights = {
            { coords = { 2389, 4624, 2 }, kind = "npc", name = "SANG_MYQ3_MINE_GUARD_JUVINATE_MALE" },
          },
          requires = {
            { name = "Any pickaxe" },
          },
          text = "Mine Daeyalt ore from the walls and put them into the mine carts. If you have no pickaxe, talk to a miner to obtain a bronze one. Once you've mined 15, talk to the vampyres to leave.",
          when = {
            { box = { 2376, 4616, 2399, 4638, 2 } },
          },
        },
        {
          dialog = { "Send me to the mines.", "Send me to the mines! (Do a bit of menial work)" },
          highlights = {
            { coords = { 3615, 3263, 0 }, kind = "npc", name = "SANG_MYQ3_FEMALE_WALK_VYREWATCH_1" },
            { kind = "npc", name = "SANG_MYQ3_FEMALE_WALK_VYREWATCH_2" },
            { kind = "npc", name = "SANG_MYQ3_FEMALE_WALK_VYREWATCH_3" },
            { kind = "npc", name = "SANG_MYQ3_FEMALE_WALK_VYREWATCH_4" },
          },
          text = "Talk to a Vyrewatch to be sent to the mines.",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { id = "boardBoat", when = {} },
      },
    },
    goFinishSouthSketch = {
      rules = {
        {
          highlights = {
            { coords = { 3572, 3331, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Finish sketching the south side of Castle Drakan.",
    },
    goOpenFireplace = {
      rules = {
        {
          highlights = {
            { coords = { 3627, 3253, 0 }, kind = "object", name = "MYQ3_FIREPLACE_LOOSE_TILE" },
            { id = 946, kind = "item" },
          },
          text = "",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        { ["goto"] = "getToNorthMeiy", when = {} },
      },
      text = "Go use a knife on the fireplace near the Meiyerditch Myreque base.",
    },
    goToBurghPubBasement = {
      rules = {
        {
          id = "enterBurghPubBasement",
          when = {
            { box = { 3489, 3231, 3491, 3232, 0 } },
          },
        },
        { id = "climbOverBrokenWall", when = {} },
      },
    },
    navigateWalls = {
      rules = {
        {
          highlights = {
            {
              coords = { 3595, 3310, 1 },
              kind = "object",
              name = "DARKM_OUTER_WALL_3H_MEYERDITCH_WALL_SHORTCUT_BOTTOM",
            },
          },
          text = "Climb up the wall to the north.",
          when = {
            {
              any = {
                { box = { 3587, 3252, 3588, 3289, 1 } },
                { box = { 3589, 3258, 3604, 3310, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3588, 3259, 2 }, kind = "object", name = "MYQ3_LADDER_DOWN_2" },
          },
          text = "Climb down the ladder to the north.",
          when = {
            { box = { 3587, 3252, 3588, 3259, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 3588, 3251, 1 }, kind = "object", name = "MYQ3_LADDER_UP_2" },
          },
          text = "Climb up the ladder to the north.",
          when = {
            {
              any = {
                { box = { 3585, 3215, 3592, 3257, 1 } },
                { box = { 3593, 3229, 3613, 3243, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3593, 3230, 0 }, kind = "object", name = "MYQ3_LADDER_UP" },
          },
          text = "Go through the barricade and up the ladder to the north.",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3588, 3205, 3590, 3233, 0 } },
                    { box = { 3591, 3230, 3593, 3234, 0 } },
                    { box = { 3591, 3211, 3591, 3216, 0 } },
                  },
                },
                {
                  all = {
                    { widget = { "a mechanical click." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3592, 3211, 0 }, kind = "object", name = "MYQ3_SECRET_ROCK_BARRICADE_UNLOCK" },
          },
          text = "Search the rocky surface nearby.",
          when = {
            {
              any = {
                { box = { 3588, 3205, 3590, 3233, 0 } },
                { box = { 3591, 3230, 3593, 3234, 0 } },
                { box = { 3591, 3211, 3591, 3216, 0 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3595, 3204, 1 }, kind = "object", name = "AREA_SANGUINE_GHETTO_LADDER_DOWN" },
          },
          text = "Climb down the ladder.",
          when = {
            { box = { 3594, 3198, 3608, 3216, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 3588, 3210, 1 }, kind = "object", name = "MYQ3_LADDER_DOWN" },
          },
          text = "Climb down the ladder to the north.",
          when = {
            {
              any = {
                { box = { 3586, 3160, 3611, 3192, 1 } },
                { box = { 3587, 3193, 3592, 3212, 1 } },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3589, 3173, 0 }, kind = "object", name = "MIEYERDITCH_WALL_UNDERBOARDS_MULTI_LOC" },
          },
          text = "Climb up to the floor in the wall to the south west.",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { id = "boardBoat", when = {} },
      },
    },
    returnToSafalaanInBase = {
      rules = {
        { ["goto"] = "returnToSafalaanInBaseNoSketches", when = {} },
      },
    },
    returnToSafalaanInBaseNoSketches = {
      rules = {
        {
          id = "talkToSafalaanInBase",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        {
          id = "enterRug",
          when = {
            { gte = 1, varbit = "MYQ3_HIDEOUT_TRAPDOOR" },
          },
        },
        {
          id = "returnToMeiyBase",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { has = 9651 },
              },
            },
          },
        },
        {
          id = "inspectPortrait",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { gte = 1, varbit = "MYQ3_STATUE_KEY_PAINTING_STATE" },
              },
            },
          },
        },
        {
          id = "useKnifeOnPortrait",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        { ["goto"] = "getToNorthMeiy", when = {} },
      },
      text = "Return to Safalaan in the Meiyerditch Myreque base.",
    },
    travelToLab = {
      rules = {
        { ["goto"] = "getToNorthMeiy", when = {} },
      },
      text = "Travel to the labs in Meiyerditch.",
    },
  },
  stepDefs = {
    boardBoat = {
      id = "boardBoat",
      highlights = {
        { coords = { 3523, 3170, 0 }, kind = "object", name = "SANG_BOAT_WATER_MULTILOC" },
      },
      text = "Board the boat.",
    },
    bringMessageToVeliafToFinish = {
      id = "bringMessageToVeliafToFinish",
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Bring the letter to Veliaf in the Myreque base under Burgh de Rott to complete the quest.",
    },
    climbDownBoard = {
      id = "climbDownBoard",
      highlights = {
        { coords = { 3589, 3173, 1 }, kind = "object", name = "MEIYERDITCH_WALL_FLOORBOARDS_MULTI_LOC" },
      },
      text = "Climb down the floorboard.",
    },
    climbOverBrokenWall = {
      id = "climbOverBrokenWall",
      highlights = {
        { coords = { 3491, 3230, 0 }, kind = "object", name = "BURGH_INN_CLIMB_OVER" },
      },
      text = "",
    },
    enterBurghPubBasement = {
      id = "enterBurghPubBasement",
      highlights = {
        { coords = { 3490, 3232, 0 }, kind = "object", name = "BURGH_INN_TRAPDOOR_MULTILOC" },
      },
      text = "",
    },
    enterRug = {
      id = "enterRug",
      highlights = {
        { coords = { 3639, 3249, 0 }, kind = "object", name = "SANG_MYREQUE_HIDEOUT_TRAPDOOR_MULTILOC" },
      },
      text = "Open the rug and enter the trapdoor.",
    },
    goDownToLab = {
      id = "goDownToLab",
      highlights = {
        { coords = { 3643, 3305, 0 }, kind = "object", name = "MYQ3_LAB_STAIRS_DOWN" },
      },
      text = "Go down the staircase to the lab.",
    },
    goSketchNorth = {
      id = "goSketchNorth",
      rules = {
        {
          highlights = {
            { coords = { 3556, 3379, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Sketch the north side of Castle Drakan by using the charcoal on some papyrus.",
    },
    goSketchSouth = {
      id = "goSketchSouth",
      rules = {
        {
          id = "tankVanstrom",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3583, 3311, 3605, 3400, 0 } },
                    { box = { 3520, 3331, 3582, 3387, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3572, 3331, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Sketch the south side of Castle Drakan. Be prepared to tank some hits from Vanstrom Klause.",
    },
    goSketchWest = {
      id = "goSketchWest",
      rules = {
        {
          highlights = {
            { coords = { 3522, 3357, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Sketch the west side of Castle Drakan by using the charcoal on some papyrus.",
    },
    goTalkToSarius = {
      id = "goTalkToSarius",
      rules = {
        {
          highlights = {
            { coords = { 3572, 3331, 0 }, kind = "npc", name = "MYQ3_SARIUS_GUILE" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Talk to Sarius on the walls around Castle Drakan.",
    },
    goToSafalaan = {
      id = "goToSafalaan",
      dialog = { "Okay, lead the way." },
      rules = {
        {
          highlights = {
            { coords = { 3585, 3331, 0 }, kind = "npc", name = "MYREQUE_PT3_SAFALAAN" },
          },
          text = "Talk to Safalaan on the walls.",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Climb along the western wall until you reach Safalaan.",
    },
    goTravelToMyrequeBase = {
      id = "goTravelToMyrequeBase",
      rules = {
        {
          highlights = {
            {
              coords = { 3640, 3253, 0 },
              kind = "object",
              name = "AREA_SANGUINE_MYREQUE_SECRET_WALL_CLOSED",
            },
            { id = 946, kind = "item" },
          },
          text = "Use a knife on the wall you eventually reach.",
          when = {
            { eq = 2, varbit = "MYQ3_AGIL_LADDERTOP_WALL" },
          },
        },
        {
          highlights = {
            { coords = { 3629, 3240, 1 }, kind = "object", name = "MYQ3_AGIL_33_LADDER_FLOOR_MULTI" },
          },
          text = "Repair the ladder downstairs.",
          when = {
            { has = 9655 },
          },
        },
        {
          highlights = {
            { coords = { 3625, 3240, 2 }, kind = "object", name = "MYQ3_AGIL_32_LADDER_WALL_MULTI" },
          },
          text = "Continue until you reach a wall with a ladder piece, and take it.",
          when = {
            {
              any = {
                { has = 2409 },
                { eq = 1, varbit = "MYQ3_AGIL_GHETTO_LOCKED_DOOR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3608, 3222, 0 }, kind = "object", name = "MYQ3_GHETTO_POTS_SEARCH" },
          },
          text = "Follow the path to the Meiyerditch Myreque base. When you reach some pots, search them for a key to open the door.",
          when = {},
        },
      },
      text = "Follow the path to the Meiyerditch Myreque base.",
    },
    inspectPortrait = {
      id = "inspectPortrait",
      highlights = {
        { coords = { 3627, 3248, 0 }, kind = "object", name = "MYQ3_STATUE_PAINTING_MULTI" },
      },
      text = "Inspect the portrait south of the fireplace.",
    },
    kickBoard = {
      id = "kickBoard",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3589, 3173, 1 }, kind = "object", name = "MEIYERDITCH_WALL_FLOORBOARDS_MULTI_LOC" },
      },
      text = "Climb up the walls and search the marked floor.",
    },
    leaveDrezelToBushes = {
      id = "leaveDrezelToBushes",
      highlights = {
        { coords = { 3405, 9907, 0 }, kind = "object", name = "LADDER_FROM_CELLAR" },
      },
      text = "Go up the west ladder.",
    },
    leavePubBasement = {
      id = "leavePubBasement",
      highlights = {
        { coords = { 3490, 9632, 0 }, kind = "object", name = "BURGH_INN_BASEMENT_LADDERUP" },
      },
      text = "Leave the Myreque base.",
    },
    pressDecoratedWall = {
      id = "pressDecoratedWall",
      highlights = {
        { coords = { 3638, 3251, 0 }, kind = "object", name = "SANG_MYREQUE_HIDEOUT_SYMBOL_MULTI" },
      },
      text = "Press the decorated wall.",
    },
    pushBoat = {
      id = "pushBoat",
      highlights = {
        { coords = { 3524, 3178, 0 }, kind = "object", name = "SANG_BOAT_BROKEN_MULTILOC" },
      },
      text = "Push the boat.",
    },
    readMessage = {
      id = "readMessage",
      requires = {
        { name = "Message" },
      },
      text = "Read the message.",
    },
    returnToMeiyBase = {
      id = "returnToMeiyBase",
      highlights = {
        { coords = { 3638, 3251, 0 }, kind = "object", name = "SANG_MYREQUE_HIDEOUT_SYMBOL_MULTI" },
      },
      text = "Press the decorated wall to unlock the base's entrance.",
    },
    returnToMeiyerditch = {
      id = "returnToMeiyerditch",
      rules = {
        {
          id = "talkToVertida",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        {
          id = "enterRug",
          when = {
            { gte = 1, varbit = "MYQ3_HIDEOUT_TRAPDOOR" },
          },
        },
        {
          id = "returnToMeiyBase",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        { ["goto"] = "getToNorthMeiy", when = {} },
      },
      text = "Return to the Meiyerditch Myreque base.",
    },
    searchBushes = {
      id = "searchBushes",
      highlights = {
        { coords = { 3390, 3480, 0 }, kind = "object", name = "MYQ_PT3_CUTSCENE_WEREWOLF_BUSH" },
      },
      substeps = {
        { id = "leaveDrezelToBushes" },
      },
      text = "Search the bushes west of Paterdomus.",
    },
    startQuest = {
      id = "startQuest",
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Talk to Veliaf in the Myreque base under Burgh de Rott.",
    },
    talkToCitizen = {
      id = "talkToCitizen",
      dialog = {
        "(whisper) Do you know about the Myreque?",
        "(whisper) I really need to meet the Myreque.",
        "How can Old Man Ral help me?",
      },
      highlights = {
        { coords = { 3601, 3189, 0 }, kind = "npc", name = "MYQ3_CITIZEN_MALE_OLD_1" },
        { kind = "npc", name = "MYQ3_CITIZEN_MALE_OLD_2" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN1" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN2" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN3" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN4" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN5" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN6" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN7" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_CITIZEN8" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_LOOKING_OUT1" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_LOOKING_OUT2" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_HUDDLED1" },
        { kind = "npc", name = "MYREQUE_PT3_MALE_HUDDLED2" },
      },
      text = "Talk to a Meiyerditch citizen.",
    },
    talkToDrezel = {
      id = "talkToDrezel",
      highlights = {
        { coords = { 3439, 9896, 0 }, kind = "npc", name = "PRIESTPERILTRAPPEDMONK" },
      },
      text = "",
    },
    talkToDrezelAfterBushes = {
      id = "talkToDrezelAfterBushes",
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3405, 3507, 0 }, kind = "object", name = "TRAPDOOR" },
          },
          text = "",
          when = {},
        },
      },
      text = "Return to Drezel.",
    },
    talkToDrezelAfterVeliaf = {
      id = "talkToDrezelAfterVeliaf",
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3422, 3485, 0 }, kind = "object", name = "PIPEASTSIDETRAPDOOR" },
            { kind = "object", name = "PIPEASTSIDETRAPDOOR_OPEN" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to Drezel under the Paterdomus Temple.",
    },
    talkToRal = {
      id = "talkToRal",
      dialog = { "Someone said you could help me.", "Old Man Ral, the sage of Sanguinesti." },
      highlights = {
        { coords = { 3604, 3208, 0 }, kind = "npc", name = "SANGUINESTI_OLD_MAN_RAL" },
      },
      text = "Talk to Old Man Ral in south western Meiyerditch.",
    },
    talkToRoald = {
      id = "talkToRoald",
      dialog = { "Talk to the king about Morytania.", "What should I do now?", "Yes thanks. I'll accept the free teleport." },
      highlights = {
        { coords = { 3222, 3473, 0 }, kind = "npc", name = "KING_ROALD_CUTSCENE" },
      },
      text = "Talk to King Roald in Varrock Castle.",
    },
    talkToSafalaanInBase = {
      id = "talkToSafalaanInBase",
      highlights = {
        { coords = { 3627, 9644, 0 }, kind = "npc", name = "MYREQUE_PT3_SAFALAAN" },
      },
      text = "Talk to Safalaan in the north room.",
    },
    talkToVeliaf = {
      id = "talkToVeliaf",
      dialog = { "Is there something I can do to help out?", "Yes." },
      highlights = {
        { coords = { 3494, 9628, 0 }, kind = "tile" },
      },
      text = "",
    },
    talkToVeliafAfterContact = {
      id = "talkToVeliafAfterContact",
      dialog = { "What should I do now?" },
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Bring the message to Veliaf in the Myreque base under Burgh de Rott.",
    },
    talkToVeliafAfterDrezel = {
      id = "talkToVeliafAfterDrezel",
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Return to Veliaf in the Myreque base under Burgh de Rott.",
    },
    talkToVertida = {
      id = "talkToVertida",
      highlights = {
        { coords = { 3627, 9644, 0 }, kind = "tile" },
      },
      text = "Talk to Vertida in the north room.",
    },
    tankVanstrom = {
      id = "tankVanstrom",
      highlights = {
        { coords = { 3572, 3331, 0 }, kind = "npc", name = "MYQ3_VANSTROM_KLAUSE_VAMPYRE_ATTACK" },
        { kind = "npc", name = "MYQ3_VANSTROM_KLAUSE_GROUNDED_VAMPIRE_STATE" },
      },
      text = "Tank Vanstrom for 5 hits or use Protect from Melee.",
    },
    telegrabBook = {
      id = "telegrabBook",
      highlights = {
        { coords = { 3624, 9690, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Haemalchemy volume 1" },
        { id = 563, name = "Law rune" },
        { id = 556, name = "Air rune" },
      },
      text = "Telegrab the Haemalchemy book.",
    },
    useKeyOnStatue = {
      id = "useKeyOnStatue",
      highlights = {
        { coords = { 3641, 3304, 0 }, kind = "object", name = "MYQ3_LAB_VAMP_STATUE_MULTI" },
        { id = 9651, kind = "item" },
      },
      requires = {
        { id = 9651, name = "Large ornate key" },
      },
      text = "Use the ornate key on the nearby statue.",
    },
    useKnifeOnPortrait = {
      id = "useKnifeOnPortrait",
      highlights = {
        { coords = { 3627, 3248, 0 }, kind = "object", name = "MYQ3_STATUE_PAINTING_MULTI" },
        { id = 946, kind = "item" },
      },
      substeps = {
        { id = "inspectPortrait" },
      },
      text = "Use a knife on the portrait south of the fireplace.",
    },
    useKnifeOnTapestry = {
      id = "useKnifeOnTapestry",
      highlights = {
        { coords = { 3638, 3304, 0 }, kind = "object", name = "MYQ3_LAB_TAPESTRY_MULTI" },
        { id = 946, kind = "item" },
      },
      requires = {
        { id = 946, name = "Knife" },
      },
      text = "Slash the tapestry in the building in north east Meiyerditch.",
    },
    usePlankOnBoat = {
      id = "usePlankOnBoat",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3524, 3178, 0 }, kind = "object", name = "SANG_BOAT_BROKEN_MULTILOC" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank", quantity = 2 },
        { name = "Nails", quantity = 8 },
      },
      text = "Fix the boat in south Burgh de Rott.",
    },
    usePlankOnChute = {
      id = "usePlankOnChute",
      dialog = { "Yes." },
      highlights = {
        { coords = { 3523, 3175, 0 }, kind = "object", name = "SANG_BOATHOUSE_CHUTE_BROKEN_MULTILOC" },
      },
      requires = {
        { id = 2347, name = "Hammer" },
        { id = 960, name = "Plank" },
        { name = "Nails", quantity = 4 },
      },
      text = "Fix the boat chute.",
    },
  },
  steps = {
    {
      id = "startQuest",
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Talk to Veliaf in the Myreque base under Burgh de Rott.",
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "leavePubBasement",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        {
          id = "climbOverBrokenWall",
          when = {
            { box = { 3489, 3231, 3491, 3232, 0 } },
          },
        },
        { id = "usePlankOnBoat", when = {} },
      },
      trackerValue = 10,
    },
    { id = "usePlankOnChute", trackerValue = 20 },
    {
      rules = {
        {
          id = "climbDownBoard",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3586, 3160, 3611, 3192, 1 } },
                    { box = { 3587, 3193, 3592, 3212, 1 } },
                  },
                },
                { eq = 1, varbit = "MYQ3_WALL_FLOORBOARDS_DOWN" },
              },
            },
          },
        },
        {
          id = "kickBoard",
          when = {
            {
              any = {
                { box = { 3586, 3160, 3611, 3192, 1 } },
                { box = { 3587, 3193, 3592, 3212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToCitizen",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        {
          id = "boardBoat",
          when = {
            { eq = 1, varbit = "MYQ3_SEA_BOAT_VISIBLE" },
          },
        },
        { id = "pushBoat", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "climbDownBoard",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3586, 3160, 3611, 3192, 1 } },
                    { box = { 3587, 3193, 3592, 3212, 1 } },
                  },
                },
                { eq = 1, varbit = "MYQ3_WALL_FLOORBOARDS_DOWN" },
              },
            },
          },
        },
        {
          id = "kickBoard",
          when = {
            {
              any = {
                { box = { 3586, 3160, 3611, 3192, 1 } },
                { box = { 3587, 3193, 3592, 3212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToCitizen",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        {
          id = "boardBoat",
          when = {
            { eq = 1, varbit = "MYQ3_SEA_BOAT_VISIBLE" },
          },
        },
        { id = "pushBoat", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "climbDownBoard",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3586, 3160, 3611, 3192, 1 } },
                    { box = { 3587, 3193, 3592, 3212, 1 } },
                  },
                },
                { eq = 1, varbit = "MYQ3_WALL_FLOORBOARDS_DOWN" },
              },
            },
          },
        },
        {
          id = "kickBoard",
          when = {
            {
              any = {
                { box = { 3586, 3160, 3611, 3192, 1 } },
                { box = { 3587, 3193, 3592, 3212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToCitizen",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        {
          id = "boardBoat",
          when = {
            { eq = 1, varbit = "MYQ3_SEA_BOAT_VISIBLE" },
          },
        },
        { id = "pushBoat", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "climbDownBoard",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3586, 3160, 3611, 3192, 1 } },
                    { box = { 3587, 3193, 3592, 3212, 1 } },
                  },
                },
                { eq = 1, varbit = "MYQ3_WALL_FLOORBOARDS_DOWN" },
              },
            },
          },
        },
        {
          id = "kickBoard",
          when = {
            {
              any = {
                { box = { 3586, 3160, 3611, 3192, 1 } },
                { box = { 3587, 3193, 3592, 3212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToCitizen",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        {
          id = "boardBoat",
          when = {
            { eq = 1, varbit = "MYQ3_SEA_BOAT_VISIBLE" },
          },
        },
        { id = "pushBoat", when = {} },
      },
      trackerValue = 52,
    },
    {
      rules = {
        {
          id = "climbDownBoard",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3586, 3160, 3611, 3192, 1 } },
                    { box = { 3587, 3193, 3592, 3212, 1 } },
                  },
                },
                { eq = 1, varbit = "MYQ3_WALL_FLOORBOARDS_DOWN" },
              },
            },
          },
        },
        {
          id = "kickBoard",
          when = {
            {
              any = {
                { box = { 3586, 3160, 3611, 3192, 1 } },
                { box = { 3587, 3193, 3592, 3212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToCitizen",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        {
          id = "boardBoat",
          when = {
            { eq = 1, varbit = "MYQ3_SEA_BOAT_VISIBLE" },
          },
        },
        { id = "pushBoat", when = {} },
      },
      trackerValue = 54,
    },
    {
      rules = {
        {
          id = "climbDownBoard",
          when = {
            {
              any = {
                { box = { 3586, 3160, 3611, 3192, 1 } },
                { box = { 3587, 3193, 3592, 3212, 1 } },
              },
            },
          },
        },
        {
          id = "talkToRal",
          when = {
            {
              any = {
                { box = { 3586, 3157, 3643, 3330, 0 } },
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        {
          id = "boardBoat",
          when = {
            { eq = 1, varbit = "MYQ3_SEA_BOAT_VISIBLE" },
          },
        },
        { id = "pushBoat", when = {} },
      },
      trackerValue = 60,
    },
    {
      id = "goTravelToMyrequeBase",
      rules = {
        {
          highlights = {
            {
              coords = { 3640, 3253, 0 },
              kind = "object",
              name = "AREA_SANGUINE_MYREQUE_SECRET_WALL_CLOSED",
            },
            { id = 946, kind = "item" },
          },
          text = "Use a knife on the wall you eventually reach.",
          when = {
            { eq = 2, varbit = "MYQ3_AGIL_LADDERTOP_WALL" },
          },
        },
        {
          highlights = {
            { coords = { 3629, 3240, 1 }, kind = "object", name = "MYQ3_AGIL_33_LADDER_FLOOR_MULTI" },
          },
          text = "Repair the ladder downstairs.",
          when = {
            { has = 9655 },
          },
        },
        {
          highlights = {
            { coords = { 3625, 3240, 2 }, kind = "object", name = "MYQ3_AGIL_32_LADDER_WALL_MULTI" },
          },
          text = "Continue until you reach a wall with a ladder piece, and take it.",
          when = {
            {
              any = {
                { has = 2409 },
                { eq = 1, varbit = "MYQ3_AGIL_GHETTO_LOCKED_DOOR" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3608, 3222, 0 }, kind = "object", name = "MYQ3_GHETTO_POTS_SEARCH" },
          },
          text = "Follow the path to the Meiyerditch Myreque base. When you reach some pots, search them for a key to open the door.",
          when = {},
        },
      },
      text = "Follow the path to the Meiyerditch Myreque base.",
      trackerValue = 65,
    },
    {
      rules = {
        {
          id = "talkToVertida",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        {
          id = "enterRug",
          when = {
            { gte = 1, varbit = "MYQ3_HIDEOUT_TRAPDOOR" },
          },
        },
        { id = "pressDecoratedWall", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "talkToVertida",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        {
          id = "enterRug",
          when = {
            { gte = 1, varbit = "MYQ3_HIDEOUT_TRAPDOOR" },
          },
        },
        { id = "pressDecoratedWall", when = {} },
      },
      trackerValue = 80,
    },
    {
      id = "talkToVeliafAfterContact",
      dialog = { "What should I do now?" },
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Bring the message to Veliaf in the Myreque base under Burgh de Rott.",
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { id = "enterBurghPubBasement", when = {} },
      },
      text = "Talk to Veliaf in the Myreque base under Burgh de Rott.",
      trackerValue = 100,
    },
    {
      id = "talkToDrezelAfterVeliaf",
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3422, 3485, 0 }, kind = "object", name = "PIPEASTSIDETRAPDOOR" },
            { kind = "object", name = "PIPEASTSIDETRAPDOOR_OPEN" },
          },
          text = "",
          when = {},
        },
      },
      text = "Talk to Drezel under the Paterdomus Temple.",
      trackerValue = 110,
    },
    {
      rules = {
        {
          id = "leaveDrezelToBushes",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        { id = "searchBushes", when = {} },
      },
      trackerValue = 120,
    },
    {
      id = "talkToDrezelAfterBushes",
      rules = {
        {
          id = "talkToDrezel",
          when = {
            { box = { 3402, 9880, 3443, 9907, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3405, 3507, 0 }, kind = "object", name = "TRAPDOOR" },
          },
          text = "",
          when = {},
        },
      },
      text = "Return to Drezel.",
      trackerValue = 130,
    },
    { id = "talkToRoald", trackerValue = 135 },
    { id = "talkToRoald", trackerValue = 140 },
    { id = "talkToRoald", trackerValue = 150 },
    { id = "talkToRoald", trackerValue = 160 },
    {
      id = "talkToVeliafAfterDrezel",
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Return to Veliaf in the Myreque base under Burgh de Rott.",
      trackerValue = 170,
    },
    {
      id = "returnToMeiyerditch",
      rules = {
        {
          id = "talkToVertida",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        {
          id = "enterRug",
          when = {
            { gte = 1, varbit = "MYQ3_HIDEOUT_TRAPDOOR" },
          },
        },
        {
          id = "returnToMeiyBase",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        { ["goto"] = "getToNorthMeiy", when = {} },
      },
      text = "Return to the Meiyerditch Myreque base.",
      trackerValue = 180,
    },
    {
      id = "goToSafalaan",
      dialog = { "Okay, lead the way." },
      rules = {
        {
          highlights = {
            { coords = { 3585, 3331, 0 }, kind = "npc", name = "MYREQUE_PT3_SAFALAAN" },
          },
          text = "Talk to Safalaan on the walls.",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Climb along the western wall until you reach Safalaan.",
      trackerValue = 190,
    },
    {
      id = "goToSafalaan",
      dialog = { "Okay, lead the way." },
      rules = {
        {
          highlights = {
            { coords = { 3585, 3331, 0 }, kind = "npc", name = "MYREQUE_PT3_SAFALAAN" },
          },
          text = "Talk to Safalaan on the walls.",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Climb along the western wall until you reach Safalaan.",
      trackerValue = 195,
    },
    {
      id = "goSketchNorth",
      rules = {
        {
          highlights = {
            { coords = { 3556, 3379, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Sketch the north side of Castle Drakan by using the charcoal on some papyrus.",
      trackerValue = 200,
    },
    {
      id = "goSketchWest",
      rules = {
        {
          highlights = {
            { coords = { 3522, 3357, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Sketch the west side of Castle Drakan by using the charcoal on some papyrus.",
      trackerValue = 210,
    },
    {
      id = "goSketchSouth",
      rules = {
        {
          id = "tankVanstrom",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3583, 3311, 3605, 3400, 0 } },
                    { box = { 3520, 3331, 3582, 3387, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3572, 3331, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Sketch the south side of Castle Drakan. Be prepared to tank some hits from Vanstrom Klause.",
      trackerValue = 220,
    },
    {
      id = "goSketchSouth",
      rules = {
        {
          id = "tankVanstrom",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3583, 3311, 3605, 3400, 0 } },
                    { box = { 3520, 3331, 3582, 3387, 0 } },
                  },
                },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3572, 3331, 0 }, kind = "tile" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Sketch the south side of Castle Drakan. Be prepared to tank some hits from Vanstrom Klause.",
      trackerValue = 230,
    },
    {
      id = "goTalkToSarius",
      rules = {
        {
          highlights = {
            { coords = { 3572, 3331, 0 }, kind = "npc", name = "MYQ3_SARIUS_GUILE" },
          },
          text = "",
          when = {
            {
              any = {
                { box = { 3583, 3311, 3605, 3400, 0 } },
                { box = { 3520, 3331, 3582, 3387, 0 } },
              },
            },
          },
        },
        { ["goto"] = "navigateWalls", when = {} },
      },
      text = "Talk to Sarius on the walls around Castle Drakan.",
      trackerValue = 240,
    },
    {
      rules = {
        {
          ["goto"] = "goOpenFireplace",
          when = {
            {
              all = {
                { has = 9646 },
                { has = 9647 },
                { has = 9648 },
              },
            },
          },
        },
        { ["goto"] = "goFinishSouthSketch", when = {} },
      },
      trackerValue = 250,
    },
    {
      rules = {
        {
          ["goto"] = "returnToSafalaanInBaseNoSketches",
          when = {
            { eq = 1, varbit = "MYQ3_SKETCHES_GIVEN" },
          },
        },
        { ["goto"] = "returnToSafalaanInBase", when = {} },
      },
      trackerValue = 260,
    },
    {
      rules = {
        {
          id = "useKeyOnStatue",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { has = 9651 },
                { eq = 1, varbit = "MYQ3_TAPESTRY_STATE" },
              },
            },
          },
        },
        {
          id = "useKnifeOnTapestry",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { has = 9651 },
              },
            },
          },
        },
        {
          id = "inspectPortrait",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { gte = 1, varbit = "MYQ3_STATUE_KEY_PAINTING_STATE" },
              },
            },
          },
        },
        {
          id = "useKnifeOnPortrait",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        {
          highlights = {
            {
              coords = { 3626, 9617, 0 },
              kind = "object",
              name = "AREA_SANGUINE_MYREQUE_HIDEOUT_LADDER_UP",
            },
          },
          text = "Go up to the surface.",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        { ["goto"] = "travelToLab", when = {} },
      },
      trackerValue = 270,
    },
    {
      rules = {
        {
          id = "useKeyOnStatue",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { has = 9651 },
                { eq = 1, varbit = "MYQ3_TAPESTRY_STATE" },
              },
            },
          },
        },
        {
          id = "useKnifeOnTapestry",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { has = 9651 },
              },
            },
          },
        },
        {
          id = "inspectPortrait",
          when = {
            {
              all = {
                { box = { 3595, 3240, 3644, 3328, 0 } },
                { gte = 1, varbit = "MYQ3_STATUE_KEY_PAINTING_STATE" },
              },
            },
          },
        },
        {
          id = "useKnifeOnPortrait",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        {
          highlights = {
            {
              coords = { 3626, 9617, 0 },
              kind = "object",
              name = "AREA_SANGUINE_MYREQUE_HIDEOUT_LADDER_UP",
            },
          },
          text = "Go up to the surface.",
          when = {
            { box = { 3616, 9616, 3640, 9647, 0 } },
          },
        },
        { ["goto"] = "travelToLab", when = {} },
      },
      trackerValue = 280,
    },
    {
      rules = {
        {
          ["goto"] = "bringSafalaanBook",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "telegrabBook",
          when = {
            {
              all = {
                { box = { 3623, 9681, 3639, 9702, 0 } },
                {
                  any = {
                    { eq = 1, varbit = "MYQ3_RUNECASE_SEARCHED" },
                    {
                      all = {
                        { has = 563 },
                        { has = 556 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3629, 9695, 0 }, kind = "object", name = "MYQ3_BROKEN_RUNE_CASE" },
          },
          text = "Search the broken rune case.",
          when = {
            { box = { 3623, 9681, 3639, 9702, 0 } },
          },
        },
        {
          id = "goDownToLab",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        { ["goto"] = "travelToLab", when = {} },
      },
      trackerValue = 290,
    },
    {
      rules = {
        {
          ["goto"] = "bringSafalaanBook",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "telegrabBook",
          when = {
            {
              all = {
                { box = { 3623, 9681, 3639, 9702, 0 } },
                {
                  any = {
                    { eq = 1, varbit = "MYQ3_RUNECASE_SEARCHED" },
                    {
                      all = {
                        { has = 563 },
                        { has = 556 },
                      },
                    },
                  },
                },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3629, 9695, 0 }, kind = "object", name = "MYQ3_BROKEN_RUNE_CASE" },
          },
          text = "Search the broken rune case.",
          when = {
            { box = { 3623, 9681, 3639, 9702, 0 } },
          },
        },
        {
          id = "goDownToLab",
          when = {
            { box = { 3595, 3240, 3644, 3328, 0 } },
          },
        },
        { ["goto"] = "travelToLab", when = {} },
      },
      trackerValue = 300,
    },
    {
      id = "bringMessageToVeliafToFinish",
      rules = {
        {
          id = "talkToVeliaf",
          when = {
            { box = { 3489, 9622, 3500, 9632, 0 } },
          },
        },
        { ["goto"] = "goToBurghPubBasement", when = {} },
      },
      text = "Bring the letter to Veliaf in the Myreque base under Burgh de Rott to complete the quest.",
      trackerValue = 310,
    },
  },
  spec = "1.0",
}
