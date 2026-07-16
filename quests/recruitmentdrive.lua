return {
  id = "recruitment_drive",
  title = "Recruitment Drive",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "RECRUITMENTDRIVE" },
  requirements = {
    quests = {
      { title = "Black Knights Fortress" },
      { title = "Druidic Ritual" },
    },
  },
  enemies = {
    { name = "Sir Leye (level 20) with no items" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1000 Prayer XP",
      "1000 Agility XP",
      "1000 Herblore XP",
      "1 x Initiate Helm",
      "3000 x Coins",
      "Ability to respawn in Falador",
      "Access to Initiate Armor",
    },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting out" },
    {
      requirements = {
        { name = "(NoItemRequirement — unsupported)" },
      },
      steps = { "talkToSirTiffy" },
      name = "Start the testing",
    },
    { steps = { "talkToSirTinley", "doNothingStep", "leaveSirTinleyRoom" }, name = "Sir Tinley" },
    { steps = { "pwMsHynnTerprett", "leaveMsHynnTerprettRoom" }, name = "Ms. Hynn Terprett" },
    { steps = { "talkToSirKuam", "killSirLeye", "leaveSirKuamRoom" }, name = "Sir Kuam Ferentse" },
    {
      steps = {
        "pwSirSpishyusStep",
        "moveChickenOnRightToLeft",
        "moveFoxOnRightToLeft",
        "moveChickenOnLeftToRight",
        "moveGrainOnRightToLeft",
        "moveChickenOnRightToLeftAgain",
        "leaveSirSpishyusRoom",
      },
      name = "Sir Spishyus",
    },
    {
      steps = { "talkToSirRenItchood", "tryOpenDoor", "enterDoorCode", "leaveRoom" },
      name = "Sir Ren Itchood",
    },
    {
      steps = {
        "pwMissCheeversStep",
        "getMagnet",
        "getTwoVials",
        "getCupricSulfate",
        "getGypsum",
        "getSodiumChloride",
        "getWire",
        "getTin",
        "getShears",
        "getChisel",
        "getNitrousOxide",
        "getTinOrePowder",
        "getCupricOrePowder",
        "getThreeVials",
        "getKnife",
        "getMetalSpade",
        "useSpadeOnBunsenBurner",
        "useSpadeHeadOnDoor",
        "useCupricSulfateOnDoor",
        "useVialOfLiquidOnDoor",
        "openDoor",
        "useVialOfLiquidOnCakeTin",
        "useGypsumOnTin",
        "useTinOnKey",
        "useCupricOrePowderOnTin",
        "useTinOrePowderOnTin",
        "useTinOnBunsenBurner",
        "useEquipmentOnTin",
        "leaveMissCheeversRoom",
      },
      name = "Miss Cheevers",
    },
    { steps = { "pwLadyTableStep", "leaveLadyTableRoom" }, name = "Lady Table" },
  },
  shared = {
    cLadyTableStep = {
      rules = {
        {
          id = "leaveLadyTableRoom",
          when = {
            { eq = 1, varbit = "RD_ROOM2_COMPLETE" },
          },
        },
        { id = "pwLadyTableStep", when = {} },
      },
    },
    cMissCheevers = {
      rules = {
        {
          id = "leaveMissCheeversRoom",
          when = {
            {
              all = {
                { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
                { UNSUPPORTED = true },
                { eq = 1, varbit = "RD_ROOM6_COMPLETE" },
              },
            },
          },
        },
        { ["goto"] = "pwMissCheeversStep", when = {} },
      },
    },
    cSirSpishyus = {
      rules = {
        {
          id = "leaveSirSpishyusRoom",
          when = {
            { eq = 1, varbit = "RD_ROOM1_COMPLETE" },
          },
        },
        { ["goto"] = "pwSirSpishyusStep", when = {} },
      },
    },
    msHynnTerprettStep = {
      rules = {
        {
          id = "leaveMsHynnTerprettRoom",
          when = {
            { eq = 1, varbit = "RD_ROOM7_COMPLETE" },
          },
        },
        { id = "pwMsHynnTerprett", when = {} },
      },
    },
    pwMissCheeversStep = {
      rules = {
        {
          id = "useEquipmentOnTin",
          when = {
            {
              all = {
                { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useTinOnBunsenBurner",
          when = {
            {
              all = {
                { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useTinOrePowderOnTin",
          when = {
            {
              all = {
                { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useCupricOrePowderOnTin",
          when = {
            {
              all = {
                { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useTinOnKey",
          when = {
            {
              all = {
                { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "useGypsumOnTin",
          when = {
            {
              all = {
                { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
                { eq = 1, varbit = "RD_WATER_IN_TIN" },
              },
            },
          },
        },
        {
          id = "useVialOfLiquidOnCakeTin",
          when = {
            { eq = 3, varbit = "RD_ROOM6_STONE_DOOR" },
          },
        },
        {
          id = "openDoor",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "RD_SPARE_WATER" },
                { UNSUPPORTED = true },
                { has = 592 },
                { eq = 2, varbit = "RD_ROOM6_STONE_DOOR" },
              },
            },
          },
        },
        {
          id = "useVialOfLiquidOnDoor",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "RD_SPARE_WATER" },
                { UNSUPPORTED = true },
                { has = 592 },
                { eq = 1, varbit = "RD_REACT_ON_SPADE" },
              },
            },
          },
        },
        {
          id = "useCupricSulfateOnDoor",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "RD_SPARE_WATER" },
                { UNSUPPORTED = true },
                { has = 592 },
                { eq = 1, varbit = "RD_ROOM6_STONE_DOOR" },
              },
            },
          },
        },
        {
          id = "useSpadeHeadOnDoor",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "RD_SPARE_WATER" },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { has = 592 },
              },
            },
          },
        },
        {
          id = "useSpadeOnBunsenBurner",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "RD_SPARE_WATER" },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getMetalSpade",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "RD_SPARE_WATER" },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getKnife",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { eq = 3, varbit = "RD_SPARE_WATER" },
              },
            },
          },
        },
        {
          id = "getThreeVials",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getCupricOrePowder",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getTinOrePowder",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getNitrousOxide",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getChisel",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getShears",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getTin",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getWire",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getSodiumChloride",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getGypsum",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "getCupricSulfate",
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
        {
          id = "getTwoVials",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "getMagnet", when = {} },
      },
    },
    pwSirSpishyusStep = {
      rules = {
        {
          id = "moveChickenOnRightToLeft",
          when = {
            {
              all = {
                { eq = 0, varbit = "RD_CHICKLEFT" },
                { eq = 0, varbit = "RD_FOXLEFT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveChickenToLeft",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKLEFT" },
                { eq = 0, varbit = "RD_CHICKRIGHT" },
                { eq = 0, varbit = "RD_FOXLEFT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
                {
                  ["not"] = { box = { 2472, 4968, 2479, 4976, 0 } },
                },
              },
            },
          },
        },
        {
          id = "dropChickenWest",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKLEFT" },
                { eq = 0, varbit = "RD_CHICKRIGHT" },
                { eq = 0, varbit = "RD_FOXLEFT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveToEastSide1",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKRIGHT" },
                { eq = 0, varbit = "RD_FOXLEFT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
                { box = { 2472, 4968, 2479, 4976, 0 } },
              },
            },
          },
        },
        {
          id = "moveFoxOnRightToLeft",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKRIGHT" },
                { eq = 0, varbit = "RD_FOXLEFT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveFoxToWest",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKRIGHT" },
                { eq = 0, varbit = "RD_FOXRIGHT" },
                { eq = 1, varbit = "RD_FOXLEFT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
                {
                  ["not"] = { box = { 2472, 4968, 2479, 4976, 0 } },
                },
              },
            },
          },
        },
        {
          id = "dropFoxWest",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKRIGHT" },
                { eq = 0, varbit = "RD_FOXRIGHT" },
                { eq = 1, varbit = "RD_FOXLEFT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveChickenOnLeftToRight",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKRIGHT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveChickenToRight",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKLEFT" },
                { eq = 0, varbit = "RD_CHICKRIGHT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
                { box = { 2472, 4968, 2479, 4976, 0 } },
              },
            },
          },
        },
        {
          id = "dropChickenEast",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKLEFT" },
                { eq = 0, varbit = "RD_CHICKRIGHT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveGrainOnRightToLeft",
          when = {
            {
              all = {
                { eq = 0, varbit = "RD_CHICKLEFT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 0, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveGrainToLeft",
          when = {
            {
              all = {
                { eq = 0, varbit = "RD_CHICKLEFT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 0, varbit = "RD_GRAINRIGHT" },
                { eq = 1, varbit = "RD_GRAINLEFT" },
                {
                  ["not"] = { box = { 2472, 4968, 2479, 4976, 0 } },
                },
              },
            },
          },
        },
        {
          id = "dropGrainWest",
          when = {
            {
              all = {
                { eq = 0, varbit = "RD_CHICKLEFT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 0, varbit = "RD_GRAINRIGHT" },
                { eq = 1, varbit = "RD_GRAINLEFT" },
              },
            },
          },
        },
        {
          id = "moveToEastSide2",
          when = {
            {
              all = {
                { eq = 0, varbit = "RD_CHICKLEFT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 1, varbit = "RD_GRAINRIGHT" },
                { box = { 2472, 4968, 2479, 4976, 0 } },
              },
            },
          },
        },
        {
          id = "moveChickenOnRightToLeftAgain",
          when = {
            {
              all = {
                { eq = 0, varbit = "RD_CHICKLEFT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 1, varbit = "RD_GRAINRIGHT" },
              },
            },
          },
        },
        {
          id = "moveChickenToLeftAgain",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKLEFT" },
                { eq = 0, varbit = "RD_CHICKRIGHT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 1, varbit = "RD_GRAINRIGHT" },
                {
                  ["not"] = { box = { 2472, 4968, 2479, 4976, 0 } },
                },
              },
            },
          },
        },
        {
          id = "dropChickenWest2",
          when = {
            {
              all = {
                { eq = 1, varbit = "RD_CHICKLEFT" },
                { eq = 0, varbit = "RD_CHICKRIGHT" },
                { eq = 1, varbit = "RD_FOXRIGHT" },
                { eq = 1, varbit = "RD_GRAINRIGHT" },
              },
            },
          },
        },
        { id = "moveChickenOnRightToLeft", when = {} },
      },
      text = "Solve Sir Spishyus' riddle.",
    },
    sirKuamStep = {
      rules = {
        {
          id = "leaveSirKuamRoom",
          when = {
            { eq = 1, varbit = "RD_ROOM3_COMPLETE" },
          },
        },
        {
          id = "killSirLeye",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "talkToSirKuam", when = {} },
      },
    },
    sirRenStep = {
      rules = {
        {
          id = "leaveRoom",
          when = {
            { eq = 1, varbit = "RD_ROOM5_COMPLETE" },
          },
        },
        {
          id = "enterDoorCode",
          when = {
            { widget = { "combination lock door" } },
          },
        },
        { id = "tryOpenDoor", when = {} },
      },
    },
    sirTinleyStep = {
      rules = {
        {
          id = "leaveSirTinleyRoom",
          when = {
            { eq = 1, varbit = "RD_ROOM4_COMPLETE" },
          },
        },
        {
          id = "doNothingStep",
          when = {
            { gte = 1, varbit = "RD_TEMPLOCK_2" },
          },
        },
        { id = "talkToSirTinley", when = {} },
      },
    },
  },
  stepDefs = {
    climbDownSecondFloorStaircase = {
      id = "climbDownSecondFloorStaircase",
      highlights = {
        { coords = { 2960, 3339, 2 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Climb down the stairs from the second floor.",
    },
    climbDownfirstFloorStaircase = {
      id = "climbDownfirstFloorStaircase",
      highlights = {
        { coords = { 2955, 3338, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRSTOP" },
      },
      text = "Climb down the stairs from the first floor.",
    },
    doNothingStep = {
      id = "doNothingStep",
      text = "Press Continue and do nothing. Sir Tinley will eventually talk to you and let you pass.",
    },
    dropChickenEast = { id = "dropChickenEast", text = "Drop the Chicken on the east side from your equipped items." },
    dropChickenWest = { id = "dropChickenWest", text = "Drop the Chicken on the west side from your equipped items." },
    dropChickenWest2 = {
      id = "dropChickenWest2",
      text = "Drop the Chicken on the west side from your equipped items.",
    },
    dropFoxWest = { id = "dropFoxWest", text = "Drop the Fox on the west side from your equipped items." },
    dropGrainWest = { id = "dropGrainWest", text = "Drop the Grain on the west side from your equipped items." },
    enterDoorCode = {
      id = "enterDoorCode",
      text = "Solve the door combination lock using the hints from Sir Ren Itchood.",
    },
    getChisel = {
      id = "getChisel",
      highlights = {
        { coords = { 2476, 4937, 0 }, kind = "object", name = "RD_LARGE_CRATES" },
      },
      text = "Get a Chisel from the crate.",
    },
    getCupricOrePowder = {
      id = "getCupricOrePowder",
      dialog = { "YES" },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_7" },
      },
      text = "Get Cupric Ore Powder from the Shelves.",
    },
    getCupricSulfate = {
      id = "getCupricSulfate",
      dialog = { "YES" },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_2" },
      },
      text = "Get Cupric Sulfate from the shelves.",
    },
    getGypsum = {
      id = "getGypsum",
      dialog = { "YES" },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_3" },
      },
      text = "Get Gypsum from the shelves.",
    },
    getKnife = {
      id = "getKnife",
      highlights = {
        { kind = "object", name = "RD_BOOKSHELF_OLD_TALL3" },
      },
      text = "Get a Knife from the old bookshelf.",
    },
    getMagnet = {
      id = "getMagnet",
      highlights = {
        { kind = "object", name = "RD_BOOKSHELF_OLD_TALL" },
      },
      text = "Get the magnet from the old bookshelf.",
    },
    getMetalSpade = {
      id = "getMetalSpade",
      requires = {
        { name = "Metal Spade" },
      },
      text = "Get the metal spade off the table",
    },
    getNitrousOxide = {
      id = "getNitrousOxide",
      dialog = { "YES" },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_5" },
      },
      text = "Get Nitrous Oxide from the Shelves.",
    },
    getShears = {
      id = "getShears",
      highlights = {
        { kind = "object", name = "RD_CHEST_CLOSED" },
        { kind = "object", name = "RD_CHEST_OPEN" },
      },
      text = "Get Shears from the chest.",
    },
    getSodiumChloride = {
      id = "getSodiumChloride",
      dialog = { "YES" },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_4" },
      },
      text = "Get Sodium Chloride from the shelves.",
    },
    getThreeVials = {
      id = "getThreeVials",
      dialog = { "Take all three vials" },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_8" },
      },
      text = "Get Three Vials Of Liquid from the Shelves.",
    },
    getTin = {
      id = "getTin",
      highlights = {
        { coords = { 2476, 4943, 0 }, kind = "object", name = "RD_LARGE_CRATE" },
      },
      text = "Get Tin from the crate.",
    },
    getTinOrePowder = {
      id = "getTinOrePowder",
      dialog = { "YES" },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_6" },
      },
      text = "Get Tin Ore Powder from the Shelves.",
    },
    getTwoVials = {
      id = "getTwoVials",
      dialog = { "Take both vials." },
      highlights = {
        { kind = "object", name = "RD_SHELVES_CHEMICALS_1" },
      },
      text = "Get two vials from the shelves",
    },
    getWire = {
      id = "getWire",
      highlights = {
        { coords = { 2475, 4943, 0 }, kind = "object", name = "RD_SMALL_CRATES" },
      },
      text = "Get Wire from the crate.",
    },
    killSirLeye = {
      id = "killSirLeye",
      highlights = {
        { kind = "npc", name = "RD_COMBAT_NPC_ROOM_3" },
      },
      text = "Defeat Sir Leye to win this challenge. Only a female character can land the final blow; as a male, escape with Home Teleport.",
    },
    leaveLadyTableRoom = {
      id = "leaveLadyTableRoom",
      highlights = {
        { kind = "object", name = "RD_ROOM2_EXITDOOR" },
      },
      text = "Leave through the door to enter the portal and continue.",
    },
    leaveMissCheeversRoom = {
      id = "leaveMissCheeversRoom",
      highlights = {
        { coords = { 2478, 4940, 0 }, kind = "object", name = "RD_ROOM6_EXITDOOR" },
      },
      text = "Leave the room by the second door to enter the portal.",
    },
    leaveMsHynnTerprettRoom = {
      id = "leaveMsHynnTerprettRoom",
      highlights = {
        { kind = "object", name = "RD_ROOM7_EXITDOOR" },
      },
      text = "Leave through the door to enter the portal and continue.",
    },
    leaveRoom = {
      id = "leaveRoom",
      highlights = {
        { kind = "object", name = "RD_ROOM5_EXITDOOR" },
      },
      text = "Leave through the door to enter the portal and continue.",
    },
    leaveSirKuamRoom = {
      id = "leaveSirKuamRoom",
      highlights = {
        { kind = "object", name = "RD_ROOM3_EXITDOOR" },
      },
      text = "Leave through the portal to continue.",
    },
    leaveSirSpishyusRoom = {
      id = "leaveSirSpishyusRoom",
      highlights = {
        { kind = "object", name = "RD_ROOM1_EXITDOOR" },
      },
      text = "Leave through the portal to continue.",
    },
    leaveSirTinleyRoom = {
      id = "leaveSirTinleyRoom",
      highlights = {
        { kind = "object", name = "RD_ROOM4_EXITDOOR" },
      },
      text = "Leave through the portal to continue.",
    },
    moveChickenOnLeftToRight = {
      id = "moveChickenOnLeftToRight",
      highlights = {
        { coords = { 2473, 4970, 0 }, kind = "object", name = "RD_ROOM2_CHICKEN_MULTI_RIGHT" },
      },
      substeps = {
        { id = "moveChickenToRight" },
        { id = "dropChickenEast" },
      },
      text = "Pick up the Chicken on the west and move it to the east side by crossing the bridge",
    },
    moveChickenOnRightToLeft = {
      id = "moveChickenOnRightToLeft",
      highlights = {
        { coords = { 2487, 4974, 0 }, kind = "object", name = "RD_ROOM2_CHICKEN_MULTI" },
      },
      substeps = {
        { id = "moveChickenToLeft" },
        { id = "dropChickenWest" },
      },
      text = "Pick up the Chicken on the east and move it to the west side by crossing the bridge",
    },
    moveChickenOnRightToLeftAgain = {
      id = "moveChickenOnRightToLeftAgain",
      highlights = {
        { coords = { 2487, 4974, 0 }, kind = "object", name = "RD_ROOM2_CHICKEN_MULTI" },
      },
      substeps = {
        { id = "moveChickenToLeftAgain" },
        { id = "moveToEastSide2" },
        { id = "dropChickenWest2" },
      },
      text = "Pick up the Chicken on the east and move it to the west side by crossing the bridge",
    },
    moveChickenToLeft = {
      id = "moveChickenToLeft",
      highlights = {
        { coords = { 2483, 4972, 0 }, kind = "object", name = "RD_BRIDGE_LEFT" },
      },
      text = "Cross the bridge to the west and drop the Chicken from your equipped items.",
    },
    moveChickenToLeftAgain = {
      id = "moveChickenToLeftAgain",
      highlights = {
        { coords = { 2483, 4972, 0 }, kind = "object", name = "RD_BRIDGE_LEFT" },
      },
      text = "Cross the bridge to the west and drop the Chicken from your equipped items.",
    },
    moveChickenToRight = {
      id = "moveChickenToRight",
      highlights = {
        { coords = { 2477, 4972, 0 }, kind = "object", name = "RD_BRIDGE_RIGHT" },
      },
      text = "Cross the bridge to the east and drop the Chicken from your equipped items.",
    },
    moveFoxOnRightToLeft = {
      id = "moveFoxOnRightToLeft",
      highlights = {
        { coords = { 2485, 4974, 0 }, kind = "object", name = "RD_ROOM2_FOX_MULTI" },
      },
      substeps = {
        { id = "moveFoxToWest" },
        { id = "moveToEastSide1" },
        { id = "dropFoxWest" },
      },
      text = "Pick up the Fox on the east and move it to the west side by crossing the bridge",
    },
    moveFoxToWest = {
      id = "moveFoxToWest",
      highlights = {
        { coords = { 2483, 4972, 0 }, kind = "object", name = "RD_BRIDGE_LEFT" },
      },
      text = "Cross the bridge to the west and drop the Fox from your equipped items.",
    },
    moveGrainOnRightToLeft = {
      id = "moveGrainOnRightToLeft",
      highlights = {
        { coords = { 2486, 4974, 0 }, kind = "object", name = "RD_ROOM2_GRAIN_MULTI" },
      },
      substeps = {
        { id = "moveGrainToLeft" },
        { id = "dropGrainWest" },
      },
      text = "Pick up the Grain on the east and move it to the west side by crossing the bridge",
    },
    moveGrainToLeft = {
      id = "moveGrainToLeft",
      highlights = {
        { coords = { 2483, 4972, 0 }, kind = "object", name = "RD_BRIDGE_LEFT" },
      },
      text = "Cross the bridge to the west and drop the Grain from your equipped items.",
    },
    moveToEastSide1 = {
      id = "moveToEastSide1",
      highlights = {
        { coords = { 2477, 4972, 0 }, kind = "object", name = "RD_BRIDGE_RIGHT" },
      },
      text = "Cross the bridge to the east side.",
    },
    moveToEastSide2 = {
      id = "moveToEastSide2",
      highlights = {
        { coords = { 2477, 4972, 0 }, kind = "object", name = "RD_BRIDGE_RIGHT" },
      },
      text = "Cross the bridge to the east side.",
    },
    openDoor = {
      id = "openDoor",
      highlights = {
        { kind = "object", name = "RD_STONE_DOOR" },
      },
      text = "Open the door.",
    },
    pwLadyTableStep = {
      id = "pwLadyTableStep",
      highlights = {
        { kind = "object", name = "RD_1G" },
        { kind = "object", name = "RD_1S" },
        { kind = "object", name = "RD_1B" },
        { kind = "object", name = "RD_2G" },
        { kind = "object", name = "RD_2S" },
        { kind = "object", name = "RD_2B" },
        { kind = "object", name = "RD_3G" },
        { kind = "object", name = "RD_3S" },
        { kind = "object", name = "RD_3B" },
        { kind = "object", name = "RD_4G" },
        { kind = "object", name = "RD_4B" },
      },
      text = "Click the missing statue once it appears.",
    },
    pwMsHynnTerprett = {
      id = "pwMsHynnTerprett",
      dialog = { "The wolves.", "Bucket A (32 degrees)", "The number of false statements here is three.", "Zero." },
      highlights = {
        { kind = "npc", name = "RD_OBSERVER_ROOM_7" },
      },
      text = "Talk to Ms Hynn Terprett and answer the riddle.",
    },
    talkToSirKuam = {
      id = "talkToSirKuam",
      highlights = {
        { kind = "npc", name = "RD_OBSERVER_ROOM_3" },
      },
      text = "Talk to Sir Kuam Ferentse to have him spawn Sir Leye.",
    },
    talkToSirRenItchood = {
      id = "talkToSirRenItchood",
      dialog = { "Can I have the clue for the door?" },
      highlights = {
        { kind = "npc", name = "RD_OBSERVER_ROOM_5" },
      },
      text = "Talk to Sir Ren Itchood to receive the clue.",
    },
    talkToSirTiffy = {
      id = "talkToSirTiffy",
      dialog = { "Yes, let's go!" },
      highlights = {
        { coords = { 2997, 3373, 0 }, kind = "npc", name = "RD_TELEPORTER_GUY" },
      },
      substeps = {
        { id = "climbDownfirstFloorStaircase" },
        { id = "climbDownSecondFloorStaircase" },
      },
      text = "Talk to Sir Tiffy Cashien in Falador Park.",
    },
    talkToSirTinley = {
      id = "talkToSirTinley",
      highlights = {
        { kind = "npc", name = "RD_OBSERVER_ROOM_4" },
      },
      substeps = {
        { id = "doNothingStep" },
      },
      text = "Talk to Sir Tinley. Once you have pressed continue do not do anything or you will fail.",
    },
    topStep = {
      id = "topStep",
      rules = {
        {
          highlights = {
            { coords = { 2961, 3339, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
          },
          text = "Climb up the stairs to talk to Sir Amik Varze.",
          when = {
            { box = { 2954, 3335, 2966, 3343, 1 } },
          },
        },
        {
          dialog = { "Yes." },
          highlights = {
            { kind = "npc", name = "SIR_AMIK_VARZE" },
          },
          text = "",
          when = {
            { box = { 2955, 3334, 2964, 3342, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2955, 3339, 0 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
          },
          text = "Climb up the stairs to the first floor on the Falador Castle.",
          when = {},
        },
      },
      text = "Talk to Sir Amik Varze.",
    },
    tryOpenDoor = {
      id = "tryOpenDoor",
      highlights = {
        { kind = "object", name = "RD_ROOM5_EXITDOOR" },
      },
      text = "Open the door to be prompted to enter a code.",
    },
    useCupricOrePowderOnTin = {
      id = "useCupricOrePowderOnTin",
      requires = {
        { name = "Tin" },
        { name = "Cupric Ore Powder" },
      },
      text = "Use Tin on the cupric ore powder in your inventory.",
    },
    useCupricSulfateOnDoor = {
      id = "useCupricSulfateOnDoor",
      highlights = {
        { kind = "object", name = "RD_STONE_DOOR" },
      },
      requires = {
        { name = "Cupric Sulfate" },
      },
      text = "Use Cupric Sulfate in your inventory on the door.",
    },
    useEquipmentOnTin = {
      id = "useEquipmentOnTin",
      requires = {
        { name = "Tin" },
        { name = "Chisel" },
        { name = "Knife" },
        { name = "Bronze Wire" },
      },
      text = "Use your chisel, knife or bronze wires on your tin in your inventory.",
    },
    useGypsumOnTin = {
      id = "useGypsumOnTin",
      requires = {
        { name = "Gypsum" },
        { name = "Tin" },
      },
      text = "Use a vial of Gypsum on the tin in your inventory.",
    },
    useSpadeHeadOnDoor = {
      id = "useSpadeHeadOnDoor",
      highlights = {
        { kind = "object", name = "RD_STONE_DOOR" },
      },
      requires = {
        { name = "Metal Spade" },
      },
      text = "Use the spade in your inventory on the door.",
    },
    useSpadeOnBunsenBurner = {
      id = "useSpadeOnBunsenBurner",
      highlights = {
        { kind = "object", name = "RD_WOODEN_TABLE_BUNSEN_BURNER" },
      },
      requires = {
        { name = "Metal Spade" },
      },
      text = "Use the spade in your inventory on the bunsen burner",
    },
    useTinOnBunsenBurner = {
      id = "useTinOnBunsenBurner",
      highlights = {
        { kind = "object", name = "RD_WOODEN_TABLE_BUNSEN_BURNER" },
      },
      requires = {
        { name = "Tin" },
      },
      text = "Use your tin with the bunsen burner to create a bronze key.",
    },
    useTinOnKey = {
      id = "useTinOnKey",
      highlights = {
        { kind = "object", name = "RD_KEY_CHAINED" },
      },
      requires = {
        { name = "Tin" },
      },
      text = "Use tin full with Gypsum on the key on the ground.",
    },
    useTinOrePowderOnTin = {
      id = "useTinOrePowderOnTin",
      requires = {
        { name = "Tin" },
        { name = "Tin Ore Powder" },
      },
      text = "Use Tin on the tin ore powder in your inventory.",
    },
    useVialOfLiquidOnCakeTin = {
      id = "useVialOfLiquidOnCakeTin",
      requires = {
        { name = "Tin" },
        { name = "Vial of Liquid" },
      },
      text = "Use a vial of liquid on the tin in your inventory.",
    },
    useVialOfLiquidOnDoor = {
      id = "useVialOfLiquidOnDoor",
      highlights = {
        { kind = "object", name = "RD_STONE_DOOR" },
      },
      requires = {
        { name = "Vial of Liquid" },
      },
      text = "Use vial of liquid in your inventory on the door.",
    },
  },
  steps = {
    {
      id = "topStep",
      rules = {
        {
          highlights = {
            { coords = { 2961, 3339, 1 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
          },
          text = "Climb up the stairs to talk to Sir Amik Varze.",
          when = {
            { box = { 2954, 3335, 2966, 3343, 1 } },
          },
        },
        {
          dialog = { "Yes." },
          highlights = {
            { kind = "npc", name = "SIR_AMIK_VARZE" },
          },
          text = "",
          when = {
            { box = { 2955, 3334, 2964, 3342, 2 } },
          },
        },
        {
          highlights = {
            { coords = { 2955, 3339, 0 }, kind = "object", name = "FAI_FALADOR_CASTLE_SPIRALSTAIRS" },
          },
          text = "Climb up the stairs to the first floor on the Falador Castle.",
          when = {},
        },
      },
      text = "Talk to Sir Amik Varze.",
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "climbDownSecondFloorStaircase",
          when = {
            { box = { 2955, 3334, 2964, 3342, 2 } },
          },
        },
        {
          id = "climbDownfirstFloorStaircase",
          when = {
            { box = { 2954, 3335, 2966, 3343, 1 } },
          },
        },
        {
          ["goto"] = "cMissCheevers",
          when = {
            { box = { 2466, 4936, 2480, 4947, 0 } },
          },
        },
        {
          ["goto"] = "sirTinleyStep",
          when = {
            { box = { 2471, 4954, 2481, 4960, 0 } },
          },
        },
        {
          ["goto"] = "msHynnTerprettStep",
          when = {
            { box = { 2446, 4934, 2457, 4946, 0 } },
          },
        },
        {
          ["goto"] = "sirRenStep",
          when = {
            { box = { 2438, 4952, 2448, 4962, 0 } },
          },
        },
        {
          ["goto"] = "cLadyTableStep",
          when = {
            { box = { 2445, 4974, 2461, 4987, 0 } },
          },
        },
        {
          ["goto"] = "cSirSpishyus",
          when = {
            { box = { 2469, 4968, 2492, 4980, 0 } },
          },
        },
        {
          ["goto"] = "sirKuamStep",
          when = {
            { box = { 2453, 4958, 2466, 4970, 0 } },
          },
        },
        { id = "talkToSirTiffy", when = {} },
      },
      trackerValue = 1,
    },
  },
  spec = "1.0",
}
