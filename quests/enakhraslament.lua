return {
  id = "enakhras_lament",
  title = "Enakhras Lament",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "ENAKH_VARBITS" },
  requirements = {
    skills = {
      { level = 50, skill = "Crafting" },
      { boostable = true, level = 45, skill = "Firemaking" },
      { level = 43, skill = "Prayer" },
      { level = 39, skill = "Magic" },
    },
  },
  itemsRequired = {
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
    { id = 1755, name = "Chisel" },
    { id = 1761, name = "Soft clay" },
    { oneOf = { { id = 2309, name = "Bread" }, { id = 1891, name = "cake" } }, name = "Bread or cake" },
    { id = 590, name = "Tinderbox" },
    { id = 1511, name = "Logs" },
    { id = 1521, name = "Oak logs" },
    { id = 1519, name = "Willow logs" },
    { id = 1517, name = "Maple logs" },
    { id = 36, name = "Candle" },
    { id = 453, name = "Coal" },
    { id = -1, name = "Runes to cast Fire Bolt or stronger", quantity = -1 },
    { id = -1, name = "Runes to cast Wind Bolt or stronger", quantity = -1 },
    { id = -1, name = "Runes for crumble undead spell", quantity = -1 },
    { id = 6983, name = "Granite (5kg)", quantity = 2 },
    { id = -1, name = "52 kg of sandstone", quantity = -1 },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "7000 Crafting XP", "7000 Mining XP", "7000 Firemaking XP", "7000 Magic XP", "1 x Akthanakos's Camulet" },
  },
  sections = {
    { steps = { "topStep" }, name = "Starting off" },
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
        { id = 1755, name = "Chisel" },
        { id = 1761, name = "Soft clay" },
        { id = 2309, name = "Bread or cake" },
        { id = 590, name = "Tinderbox" },
        { id = 1511, name = "Logs" },
        { id = 1521, name = "Oak logs" },
        { id = 1519, name = "Willow logs" },
        { id = 1517, name = "Maple logs" },
        { id = 36, name = "Candle" },
        { id = 453, name = "Coal" },
        { id = -1, name = "Runes to cast Fire Bolt or stronger", quantity = -1 },
        { id = -1, name = "Runes to cast Wind Bolt or stronger", quantity = -1 },
        { id = 557, name = "Earth rune", quantity = 2 },
        { id = 556, name = "Air rune", quantity = 2 },
        { id = 562, name = "Chaos rune" },
      },
      steps = {
        "bringLazim32Sandstone",
        "useChiselOn32Sandstone",
        "placeBase",
        "talkToLazimAboutBody",
        "bringLazim20Sandstone",
        "useChiselOn20Sandstone",
        "placeBody",
        "chiselStatue",
        "talkToLazimToChooseHead",
        "getGranite",
        "craftHead",
        "giveLazimHead",
      },
      name = "Craft a statue",
    },
    {
      steps = {
        "talkToLazimInTemple",
        "cutOffLimb",
        "takeM",
        "enterDoor1",
        "enterDoor2",
        "enterMDoor",
        "goUpToPuzzles",
      },
      name = "Explore the ground floor",
    },
    {
      steps = {
        "useSoftClayOnPedestal",
        "useChiselOnGranite",
        "useStoneHeadOnPedestal",
        "useBread",
        "castFireSpell",
        "castAirSpell",
        "useLog",
        "useOakLog",
        "useWillowLog",
        "useMapleLog",
        "useCandle",
        "useCoal",
      },
      name = "Solve the puzzles",
    },
    {
      steps = {
        "passBarrier",
        "goUpFromPuzzleRoom",
        "castCrumbleUndead",
        "goDownToFinalRoom",
        "protectThenTalk",
        "repairWall",
        "talkToAkthankos",
      },
      name = "Free Akthankos",
    },
  },
  stepDefs = {
    bringLazim20Sandstone = {
      id = "bringLazim20Sandstone",
      dialog = {
        "I'll do it right away!",
        "Yes, I have more stone.",
        "Here's a large 10 kg block.",
        "Here's a medium 5 kg block.",
        "Here's a small 2 kg block.",
        "Here's a tiny 1 kg block.",
      },
      highlights = {
        { coords = { 3190, 2925, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      text = "Get 20kg of sandstone and give it to Lazim. This can be done in batches, and you can mine some nearby.",
    },
    bringLazim32Sandstone = {
      id = "bringLazim32Sandstone",
      dialog = {
        "Okay, I'll get on with it.",
        "Yes, I have more stone.",
        "Here's a large 10 kg block.",
        "Here's a medium 5 kg block.",
        "Here's a small 2 kg block.",
        "Here's a tiny 1 kg block.",
      },
      highlights = {
        { coords = { 3190, 2925, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      text = "Get 32kg of sandstone and give it to Lazim. This can be done in batches, and you can mine some nearby.",
    },
    castAirSpell = {
      id = "castAirSpell",
      highlights = {
        { coords = { 3116, 9323, 1 }, kind = "npc", name = "ENAKH_DUMMY_FURNACE" },
      },
      requires = {
        { id = -1, name = "Runes to cast Wind Bolt or stronger", quantity = -1 },
      },
      text = "Cast an air spell on the furnace.",
    },
    castCrumbleUndead = {
      id = "castCrumbleUndead",
      highlights = {
        { coords = { 3104, 9307, 2 }, kind = "npc", name = "ENAKH_BONEGUARD" },
      },
      requires = {
        { id = 557, name = "Earth rune", quantity = 2 },
        { id = 562, name = "Chaos rune" },
      },
      text = "Cast crumble undead on the Boneguard. Make sure you take off any armour or weapons which give you a negative magic attack bonus or else you might splash.",
    },
    castFireSpell = {
      id = "castFireSpell",
      highlights = {
        { coords = { 3092, 9308, 1 }, kind = "npc", name = "ENAKH_DUMMY_FOUNTAIN" },
      },
      requires = {
        { id = -1, name = "Runes to cast Fire Bolt or stronger", quantity = -1 },
      },
      text = "Cast a fire spell on the frozen fountain.",
    },
    chiselStatue = {
      id = "chiselStatue",
      highlights = {
        { coords = { 3190, 2926, 0 }, kind = "object", name = "ENAKH_STATUE_EAST_MULTILOC" },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Use a chisel on the headless statue.",
    },
    craftHead = {
      id = "craftHead",
      requires = {
        { id = 1755, name = "Chisel" },
        { id = 6983, name = "Granite (5kg)" },
      },
      text = "Use a chisel on a piece of granite 5kg, and choose the head you decided on to craft.",
    },
    cutOffLimb = {
      id = "cutOffLimb",
      dialog = {
        "Remove the statue's left arm",
        "Remove the statue's right arm",
        "Remove the statue's left leg",
        "Remove the statue's right leg",
      },
      highlights = {
        { coords = { 3130, 9326, 0 }, kind = "object", name = "ENAKH_FALLEN_STATUE_EAST_MULTILOC" },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Use a chisel on the fallen statue to get all its limbs.",
    },
    enterDoor1 = {
      id = "enterDoor1",
      highlights = {
        { coords = { 3126, 9337, 0 }, kind = "object", name = "ENAKH_DOOR_RIGHT_ARM" },
        { id = 6998, kind = "item" },
      },
      requires = {
        { id = 6998, name = "Stone right arm" },
      },
      text = "Enter the right arm door.",
    },
    enterDoor2 = {
      id = "enterDoor2",
      highlights = {
        { coords = { 3079, 9334, 0 }, kind = "object", name = "ENAKH_DOOR_LEFT_LEG" },
        { id = 6999, kind = "item" },
      },
      requires = {
        { id = 6999, name = "Stone left leg" },
      },
      text = "Enter the left leg door.",
    },
    enterMDoor = {
      id = "enterMDoor",
      highlights = {
        { coords = { 3097, 9312, 0 }, kind = "object", name = "ENAKH_DOOR_M_SIGIL" },
      },
      requires = {
        { id = 6994, name = "M sigil" },
      },
      text = "Enter the door with an M.",
    },
    enterTemple = {
      id = "enterTemple",
      highlights = {
        { coords = { 3194, 2925, 0 }, kind = "object", name = "ENAKH_SECRET_BOULDER_MULTILOC_E" },
      },
      text = "Enter the temple south of the Bandit's Camp.",
    },
    enterTempleDownLadder = {
      id = "enterTempleDownLadder",
      highlights = {
        { coords = { 3127, 9329, 1 }, kind = "object", name = "ENAKH_TEMPLE_LADDERDOWN" },
      },
      text = "Enter the temple south of the Bandit's Camp.",
    },
    getGranite = {
      id = "getGranite",
      highlights = {
        { coords = { 3190, 2925, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      requires = {
        { id = 6983, name = "Granite (5kg)", quantity = 2 },
      },
      text = "Get 2 x granite (5kg). You can mine some nearby.",
    },
    giveLazimHead = {
      id = "giveLazimHead",
      highlights = {
        { coords = { 3190, 2925, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      requires = {
        { name = "Stone head" },
      },
      text = "Give Lazim the head.",
    },
    goDownToFinalRoom = {
      id = "goDownToFinalRoom",
      highlights = {
        { coords = { 3105, 9300, 2 }, kind = "object", name = "ENAKH_TEMPLE_PILLAR_LADDER_TOP" },
      },
      text = "Climb down the stone ladder past the Boneguard.",
    },
    goUpFromPuzzleRoom = {
      id = "goUpFromPuzzleRoom",
      highlights = {
        { coords = { 3104, 9332, 1 }, kind = "object", name = "ENAKH_TEMPLE_LADDERUP" },
      },
      text = "Go up the ladder.",
    },
    goUpToPuzzles = {
      id = "goUpToPuzzles",
      highlights = {
        { coords = { 3104, 9309, 0 }, kind = "object", name = "ENAKH_TEMPLE_LADDERUP" },
      },
      text = "Open the central room's doors using the metal letters. Go up the ladder in the central room.",
    },
    passBarrier = {
      id = "passBarrier",
      highlights = {
        { coords = { 3104, 9319, 1 }, kind = "object", name = "ENAKH_MAGIC_WALL" },
      },
      substeps = {
        { id = "goUpFromPuzzleRoom" },
      },
      text = "Pass through the magic barrier and go up the ladder.",
    },
    placeBase = {
      id = "placeBase",
      highlights = {
        { coords = { 3190, 2926, 0 }, kind = "object", name = "ENAKH_STATUE_EAST_MULTILOC" },
      },
      requires = {
        { id = 6988, name = "Sandstone base" },
      },
      text = "Place the base on the flat ground nearby.",
    },
    placeBody = {
      id = "placeBody",
      highlights = {
        { coords = { 3190, 2926, 0 }, kind = "object", name = "ENAKH_STATUE_EAST_MULTILOC" },
      },
      requires = {
        { id = 6987, name = "Sandstone body" },
      },
      text = "Place the body on the sandstone base.",
    },
    protectThenTalk = {
      id = "protectThenTalk",
      highlights = {
        { coords = { 3105, 9297, 1 }, kind = "npc", name = "ENAKH_AKTHANAKOS_BONEGUARD" },
      },
      text = "Put on Protect from Melee, then talk to the Boneguard.",
    },
    repairWall = {
      id = "repairWall",
      dialog = { "Of course, I'll help you out.", "Okay, I'll start building." },
      highlights = {
        { coords = { 3107, 9291, 1 }, kind = "object", name = "ENAKH_LARGEWALL_L_MULTILOC" },
        { id = 6975, kind = "item" },
      },
      requires = {
        { id = 6975, name = "Sandstone (5kg)" },
      },
      substeps = {
        { id = "useChiselOnWall" },
      },
      text = "Take sandstone from the nearby rubble, and use it to repair the south wall. For each piece added, use a chisel on the wall.",
    },
    takeM = {
      id = "takeM",
      highlights = {
        { coords = { 3128, 9319, 0 }, kind = "object", name = "ENAKH_PEDESTAL_SIGIL_M" },
      },
      text = "Take the M sigil from the pedestal in the room.",
    },
    talkToAkthankos = {
      id = "talkToAkthankos",
      highlights = {
        { coords = { 3105, 9297, 1 }, kind = "npc", name = "ENAKH_AKTHANAKOS_BONEGUARD" },
        { kind = "npc", name = "ENAKH_AKTHANAKOS_FREED" },
      },
      text = "Talk to the Boneguard to finish the quest.",
    },
    talkToLazimAboutBody = {
      id = "talkToLazimAboutBody",
      dialog = { "I'll do it right away!" },
      highlights = {
        { coords = { 3190, 2925, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      text = "Talk to Lazim again.",
    },
    talkToLazimInTemple = {
      id = "talkToLazimInTemple",
      highlights = {
        { coords = { 3127, 9324, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      text = "Talk to Lazim in the temple.",
    },
    talkToLazimToChooseHead = {
      id = "talkToLazimToChooseHead",
      highlights = {
        { coords = { 3190, 2925, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      text = "Talk to Lazim and choose the head you'd like the statue to have.",
    },
    topStep = {
      id = "topStep",
      dialog = { "Yes.", "Of course!" },
      highlights = {
        { coords = { 3190, 2925, 0 }, kind = "npc", name = "ENAKH_LAZIM" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Before you begin, ensure that you have enough prayer points to use Protect from Melee for around five seconds (you will need this later in the temple). Talk to Lazim in the quarry south of the Bandit Camp.",
    },
    useBread = {
      id = "useBread",
      highlights = {
        { coords = { 3091, 9324, 1 }, kind = "npc", name = "ENAKH_PENTYN" },
      },
      requires = {
        { id = 2309, name = "Bread or cake" },
      },
      text = "Right-click use bread or cake on Pentyn.",
    },
    useCandle = {
      id = "useCandle",
      highlights = {
        { coords = { 3116, 9309, 1 }, kind = "object", name = "ENAKH_BRAZIER_5_MULTILOC" },
        { id = 36, kind = "item" },
      },
      requires = {
        { id = 36, name = "Candle" },
      },
      text = "Use a candle on the north brazier.",
    },
    useChiselOn20Sandstone = {
      id = "useChiselOn20Sandstone",
      requires = {
        { id = 1755, name = "Chisel" },
        { name = "Sandstone 20kg" },
      },
      text = "Use a chisel on the sandstone 20kg.",
    },
    useChiselOn32Sandstone = {
      id = "useChiselOn32Sandstone",
      requires = {
        { id = 1755, name = "Chisel" },
        { name = "Sandstone 32kg" },
      },
      text = "Use a chisel on the sandstone 32kg.",
    },
    useChiselOnGranite = {
      id = "useChiselOnGranite",
      requires = {
        { id = 6983, name = "Granite (5kg)" },
        { id = 1755, name = "Chisel" },
      },
      text = "Use a chisel on granite (5kg).",
    },
    useChiselOnWall = {
      id = "useChiselOnWall",
      dialog = { "Of course, I'll help you out.", "Okay, I'll start building." },
      highlights = {
        { coords = { 3107, 9291, 1 }, kind = "object", name = "ENAKH_LARGEWALL_L_MULTILOC" },
        { id = 1755, kind = "item" },
      },
      requires = {
        { id = 1755, name = "Chisel" },
      },
      text = "Use a chisel on the wall.",
    },
    useCoal = {
      id = "useCoal",
      highlights = {
        { coords = { 3118, 9309, 1 }, kind = "object", name = "ENAKH_BRAZIER_6_MULTILOC" },
        { id = 453, kind = "item" },
      },
      requires = {
        { id = 453, name = "Coal" },
      },
      text = "Use coal on the north east brazier.",
    },
    useLog = {
      id = "useLog",
      highlights = {
        { coords = { 3114, 9306, 1 }, kind = "object", name = "ENAKH_BRAZIER_1_MULTILOC" },
        { id = 1511, kind = "item" },
      },
      requires = {
        { id = 1511, name = "Logs" },
      },
      text = "Use a normal log on the south west brazier.",
    },
    useMapleLog = {
      id = "useMapleLog",
      highlights = {
        { coords = { 3114, 9309, 1 }, kind = "object", name = "ENAKH_BRAZIER_4_MULTILOC" },
        { id = 1517, kind = "item" },
      },
      requires = {
        { id = 1517, name = "Maple logs" },
      },
      text = "Use a maple log on the north west brazier.",
    },
    useOakLog = {
      id = "useOakLog",
      highlights = {
        { coords = { 3116, 9306, 1 }, kind = "object", name = "ENAKH_BRAZIER_2_MULTILOC" },
        { id = 1521, kind = "item" },
      },
      requires = {
        { id = 1521, name = "Oak logs" },
      },
      text = "Use an oak log on the south brazier.",
    },
    useSoftClayOnPedestal = {
      id = "useSoftClayOnPedestal",
      highlights = {
        { coords = { 3104, 9312, 1 }, kind = "object", name = "ENAKH_PEDESTAL_MULTILOC" },
      },
      requires = {
        { id = 1761, name = "Soft clay" },
      },
      text = "Use soft clay on the pedestal.",
    },
    useStoneHeadOnPedestal = {
      id = "useStoneHeadOnPedestal",
      highlights = {
        { coords = { 3104, 9312, 1 }, kind = "object", name = "ENAKH_PEDESTAL_MULTILOC" },
      },
      requires = {
        { name = "Stone head" },
      },
      text = "Use the camel stone head on the pedestal.",
    },
    useWillowLog = {
      id = "useWillowLog",
      highlights = {
        { coords = { 3118, 9306, 1 }, kind = "object", name = "ENAKH_BRAZIER_3_MULTILOC" },
        { id = 1519, kind = "item" },
      },
      requires = {
        { id = 1519, name = "Willow logs" },
      },
      text = "Use a willow log on the south east brazier.",
    },
  },
  steps = {
    { id = "topStep", trackerValue = 0 },
    {
      rules = {
        {
          id = "giveLazimHead",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 6983 },
              },
            },
          },
        },
        {
          id = "craftHead",
          when = {
            {
              all = {
                { has = 6983, quantity = 2 },
                { eq = 1, varbit = "ENAKH_LAZIM_STATUE_HEAD_BLURB" },
              },
            },
          },
        },
        {
          id = "getGranite",
          when = {
            { eq = 1, varbit = "ENAKH_LAZIM_STATUE_HEAD_BLURB" },
          },
        },
        {
          id = "talkToLazimToChooseHead",
          when = {
            { eq = 3, varbit = "ENAKH_STATUE_MULTIVAR" },
          },
        },
        {
          id = "chiselStatue",
          when = {
            { eq = 2, varbit = "ENAKH_STATUE_MULTIVAR" },
          },
        },
        {
          id = "placeBody",
          when = {
            { has = 6987 },
          },
        },
        {
          id = "useChiselOn20Sandstone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "bringLazim20Sandstone",
          when = {
            { eq = 1, varbit = "ENAKH_LAZIM_STATUE_BODY_BLURB" },
          },
        },
        {
          id = "talkToLazimAboutBody",
          when = {
            { eq = 1, varbit = "ENAKH_STATUE_MULTIVAR" },
          },
        },
        {
          id = "placeBase",
          when = {
            { has = 6988 },
          },
        },
        {
          id = "useChiselOn32Sandstone",
          when = {
            { UNSUPPORTED = true },
          },
        },
        { id = "bringLazim32Sandstone", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "useStoneHeadOnPedestal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 3086, 9305, 3121, 9326, 1 } },
              },
            },
          },
        },
        {
          id = "useChiselOnGranite",
          when = {
            { has = 7001 },
          },
        },
        {
          id = "useSoftClayOnPedestal",
          when = {
            { box = { 3086, 9305, 3121, 9326, 1 } },
          },
        },
        {
          id = "goUpToPuzzles",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { eq = 1, varbit = "ENAKH_RIGHT_ARMLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_LEGLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_ARMLOCK" },
                { eq = 1, varbit = "ENAKH_RIGHT_LEGLOCK" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3129, 9290, 0 }, kind = "object", name = "ENAKH_DOOR_RIGHT_LEG" },
            { id = 7000, kind = "item" },
          },
          requires = {
            { id = 7000, name = "Stone right leg" },
          },
          text = "Enter the right leg door.",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { eq = 1, varbit = "ENAKH_RIGHT_ARMLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_LEGLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_ARMLOCK" },
                { has = 6995 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3111, 9288, 0 }, kind = "object", name = "ENAKH_PEDESTAL_SIGIL_R" },
          },
          text = "Take the R sigil from the pedestal in the south room.",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { eq = 1, varbit = "ENAKH_RIGHT_ARMLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_LEGLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_ARMLOCK" },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3082, 9287, 0 }, kind = "object", name = "ENAKH_DOOR_LEFT_ARM" },
            { id = 6997, kind = "item" },
          },
          requires = {
            { id = 6997, name = "Stone left arm" },
          },
          text = "Enter the left arm door.",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { eq = 1, varbit = "ENAKH_RIGHT_ARMLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_LEGLOCK" },
                { has = 6996 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3080, 9305, 0 }, kind = "object", name = "ENAKH_PEDESTAL_SIGIL_K" },
          },
          text = "Take the K sigil from the pedestal in the west room.",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { eq = 1, varbit = "ENAKH_RIGHT_ARMLOCK" },
                { eq = 1, varbit = "ENAKH_LEFT_LEGLOCK" },
              },
            },
          },
        },
        {
          id = "enterDoor2",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { eq = 1, varbit = "ENAKH_RIGHT_ARMLOCK" },
                { has = 6993 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 3097, 9336, 0 }, kind = "object", name = "ENAKH_PEDESTAL_SIGIL_Z" },
          },
          text = "Take the Z sigil from the pedestal in the north room.",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { eq = 1, varbit = "ENAKH_RIGHT_ARMLOCK" },
              },
            },
          },
        },
        {
          id = "enterDoor1",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
                { has = 6994 },
              },
            },
          },
        },
        {
          id = "takeM",
          when = {
            {
              all = {
                { eq = 63, varbit = "ENAKH_FALLEN_STATUE_MULTIVAR" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "cutOffLimb",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_LAZIM_REALLYAMAGE" },
                { box = { 3074, 9282, 3133, 9341, 0 } },
              },
            },
          },
        },
        {
          id = "talkToLazimInTemple",
          when = {
            { box = { 3074, 9282, 3133, 9341, 0 } },
          },
        },
        {
          id = "enterTempleDownLadder",
          when = {
            { box = { 3124, 9328, 3128, 9330, 1 } },
          },
        },
        { id = "enterTemple", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "useCoal",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
                { eq = 1, varbit = "ENAKH_ICE_ROOM" },
                { eq = 1, varbit = "ENAKH_SMOKE_ROOM" },
                { eq = 1, varbit = "ENAKH_BRAZIER_1_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_2_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_3_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_4_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_5_MULTIVAR" },
              },
            },
          },
        },
        {
          id = "useCandle",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
                { eq = 1, varbit = "ENAKH_ICE_ROOM" },
                { eq = 1, varbit = "ENAKH_SMOKE_ROOM" },
                { eq = 1, varbit = "ENAKH_BRAZIER_1_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_2_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_3_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_4_MULTIVAR" },
              },
            },
          },
        },
        {
          id = "useMapleLog",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
                { eq = 1, varbit = "ENAKH_ICE_ROOM" },
                { eq = 1, varbit = "ENAKH_SMOKE_ROOM" },
                { eq = 1, varbit = "ENAKH_BRAZIER_1_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_2_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_3_MULTIVAR" },
              },
            },
          },
        },
        {
          id = "useWillowLog",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
                { eq = 1, varbit = "ENAKH_ICE_ROOM" },
                { eq = 1, varbit = "ENAKH_SMOKE_ROOM" },
                { eq = 1, varbit = "ENAKH_BRAZIER_1_MULTIVAR" },
                { eq = 1, varbit = "ENAKH_BRAZIER_2_MULTIVAR" },
              },
            },
          },
        },
        {
          id = "useOakLog",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
                { eq = 1, varbit = "ENAKH_ICE_ROOM" },
                { eq = 1, varbit = "ENAKH_SMOKE_ROOM" },
                { eq = 1, varbit = "ENAKH_BRAZIER_1_MULTIVAR" },
              },
            },
          },
        },
        {
          id = "useLog",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
                { eq = 1, varbit = "ENAKH_ICE_ROOM" },
                { eq = 1, varbit = "ENAKH_SMOKE_ROOM" },
              },
            },
          },
        },
        {
          id = "castAirSpell",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
                { eq = 1, varbit = "ENAKH_ICE_ROOM" },
              },
            },
          },
        },
        {
          id = "castFireSpell",
          when = {
            {
              all = {
                { eq = 1, varbit = "ENAKH_BLOOD_ROOM" },
                { box = { 3086, 9305, 3121, 9326, 1 } },
              },
            },
          },
        },
        {
          id = "useBread",
          when = {
            { box = { 3086, 9305, 3121, 9326, 1 } },
          },
        },
        {
          id = "goUpToPuzzles",
          when = {
            { box = { 3074, 9282, 3133, 9341, 0 } },
          },
        },
        {
          id = "enterTempleDownLadder",
          when = {
            { box = { 3124, 9328, 3128, 9330, 1 } },
          },
        },
        { id = "enterTemple", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "castCrumbleUndead",
          when = {
            { box = { 3097, 9299, 3113, 9334, 2 } },
          },
        },
        {
          id = "goUpFromPuzzleRoom",
          when = {
            { box = { 2095, 9319, 3112, 9335, 1 } },
          },
        },
        {
          id = "passBarrier",
          when = {
            { box = { 3086, 9305, 3121, 9326, 1 } },
          },
        },
        {
          id = "goUpToPuzzles",
          when = {
            { box = { 3074, 9282, 3133, 9341, 0 } },
          },
        },
        {
          id = "enterTempleDownLadder",
          when = {
            { box = { 3124, 9328, 3128, 9330, 1 } },
          },
        },
        { id = "enterTemple", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "protectThenTalk",
          when = {
            { box = { 3096, 9291, 3112, 9302, 1 } },
          },
        },
        {
          id = "goDownToFinalRoom",
          when = {
            { box = { 3097, 9299, 3113, 9334, 2 } },
          },
        },
        {
          id = "goUpFromPuzzleRoom",
          when = {
            { box = { 2095, 9319, 3112, 9335, 1 } },
          },
        },
        {
          id = "passBarrier",
          when = {
            { box = { 3086, 9305, 3121, 9326, 1 } },
          },
        },
        {
          id = "goUpToPuzzles",
          when = {
            { box = { 3074, 9282, 3133, 9341, 0 } },
          },
        },
        {
          id = "enterTempleDownLadder",
          when = {
            { box = { 3124, 9328, 3128, 9330, 1 } },
          },
        },
        { id = "enterTemple", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "useChiselOnWall",
          when = {
            {
              all = {
                { box = { 3096, 9291, 3112, 9302, 1 } },
                { eq = 1, varbit = "ENAKH_LARGEWALL_NEEDS_TRIMMING" },
              },
            },
          },
        },
        {
          id = "talkToAkthankos",
          when = {
            {
              all = {
                { box = { 3096, 9291, 3112, 9302, 1 } },
                { eq = 3, varbit = "ENAKH_LARGEWALL_MULTIVAR" },
              },
            },
          },
        },
        {
          id = "repairWall",
          when = {
            { box = { 3096, 9291, 3112, 9302, 1 } },
          },
        },
        {
          id = "goDownToFinalRoom",
          when = {
            { box = { 3097, 9299, 3113, 9334, 2 } },
          },
        },
        {
          id = "goUpFromPuzzleRoom",
          when = {
            { box = { 2095, 9319, 3112, 9335, 1 } },
          },
        },
        {
          id = "passBarrier",
          when = {
            { box = { 3086, 9305, 3121, 9326, 1 } },
          },
        },
        {
          id = "goUpToPuzzles",
          when = {
            { box = { 3074, 9282, 3133, 9341, 0 } },
          },
        },
        {
          id = "enterTempleDownLadder",
          when = {
            { box = { 3124, 9328, 3128, 9330, 1 } },
          },
        },
        { id = "enterTemple", when = {} },
      },
      trackerValue = 60,
    },
  },
  spec = "1.0",
}
