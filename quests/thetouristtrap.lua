return {
  id = "the_tourist_trap",
  title = "The Tourist Trap",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "TOURTRAP_QIP_VAR" },
  requirements = {
    skills = {
      { boostable = true, level = 10, skill = "Fletching" },
      { boostable = true, level = 20, skill = "Smithing" },
    },
  },
  itemsRequired = {
    { id = 1833, name = "Desert shirt" },
    { id = 1835, name = "Desert robe" },
    { id = 1837, name = "Desert boots" },
    { id = 2349, name = "Bronze bars", quantity = 3 },
    { id = 2347, name = "Hammer" },
    { id = 314, name = "Feather", quantity = 50 },
  },
  recommended = {
    items = {
      { id = -1, name = "Combat gear", quantity = -1 },
      { id = 1831, name = "Waterskins", quantity = -1 },
      { id = 946, name = "Knife" },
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
      { id = 995, name = "Coins", quantity = 100 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "2 x 4,650 Exp. Lamps (Agility, Fletching, Smithing or Thieving)", "Ability to smith darts." },
  },
  sections = {
    {
      requirements = {
        { id = 1833, name = "Desert shirt" },
        { id = 1835, name = "Desert robe" },
        { id = 1837, name = "Desert boots" },
        { id = 2349, name = "Bronze bars", quantity = 3 },
        { id = 2347, name = "Hammer" },
        { id = 314, name = "Feather", quantity = 50 },
      },
      steps = { "talkToIrena", "talkToCaptain", "enterCamp", "talkToSlave", "enterMine", "talkToGuard" },
      name = "Investigating the trap",
    },
    {
      requirements = {
        { id = 2349, name = "Bronze bars", quantity = 3 },
        { id = 2347, name = "Hammer" },
        { id = 314, name = "Feather", quantity = 50 },
      },
      steps = {
        "talkToShabim",
        "enterCampForTask",
        "goUpToSiad",
        "searchBookcase",
        "talkToSiad",
        "searchChest",
        "returnToShabim",
        "useAnvil",
        "useFeatherOnTip",
        "bringPrototypeToShabim",
      },
      name = "Helping out",
    },
    {
      requirements = {
        { id = 1844, name = "Slave shirt" },
        { id = 1845, name = "Slave robe" },
        { id = 1846, name = "Slave boots" },
      },
      steps = {
        "enterCampWithPineapple",
        "enterMineWithPineapple",
        "talkToGuardWithPineapple",
        "enterDeepMine",
        "getBarrel",
        "enterMineCart",
        "useBarrelOnAna",
        "useBarrelOnMineCart",
        "returnInMineCart",
        "searchBarrelsForAna",
        "sendAnaUp",
        "leaveDeepMine",
        "operateWinch",
        "searchWinchBarrel",
        "useBarrelOnCart",
        "talkToDriver",
        "returnToIrena",
        "talkToAna",
        "talkToIrenaToFinish",
      },
      name = "Freeing Ana",
    },
  },
  shared = {
    escapeJailSteps = {
      rules = {
        {
          highlights = {
            { coords = { 3273, 3039, 0 }, kind = "object", name = "TOURTRAP_QIP_CLIFFTOP_CLIMBDOWN" },
          },
          text = "Climb down the west of the cliff.",
          when = {
            { box = { 3273, 3035, 3278, 3039, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3278, 3037, 0 }, kind = "object", name = "TOURTRAP_QIP_CLIFFTOP_CLIMBUP" },
          },
          text = "Climb the cliff.",
          when = {
            { box = { 3279, 3037, 3281, 3038, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3281, 3037, 0 }, kind = "object", name = "TOURTRAP_QIP_CLIMB_ROCK_1" },
          },
          text = "Climb the rocks to escape.",
          when = {
            { box = { 3282, 3032, 3283, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3283, 3034, 0 }, kind = "object", name = "TOURTRAP_QIP_CELL_BARS_MULTI" },
          },
          text = "Bend the cell window and escape through it.",
          when = {},
        },
      },
    },
  },
  stepDefs = {
    bringPrototypeToShabim = {
      id = "bringPrototypeToShabim",
      highlights = {
        { coords = { 3171, 3028, 0 }, kind = "npc", name = "AL_SHABIM" },
      },
      requires = {
        { id = 1849, name = "Prototype dart" },
      },
      text = "Bring the prototype dart to Al Shabim.",
    },
    enterCamp = {
      id = "enterCamp",
      highlights = {
        { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
      },
      requires = {
        { id = 1833, name = "Desert shirt" },
        { id = 1835, name = "Desert robe" },
        { id = 1837, name = "Desert boots" },
      },
      text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
    },
    enterCampForTask = {
      id = "enterCampForTask",
      highlights = {
        { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
      },
      requires = {
        { id = 1852, name = "Bedabin key" },
      },
      text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
    },
    enterCampWithPineapple = {
      id = "enterCampWithPineapple",
      highlights = {
        { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
      },
      requires = {
        { id = 1851, name = "Tenti pineapple" },
        { id = 1844, name = "Slave shirt" },
        { id = 1845, name = "Slave robe" },
        { id = 1846, name = "Slave boots" },
      },
      text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
    },
    enterDeepMine = {
      id = "enterDeepMine",
      highlights = {
        { coords = { 3281, 9414, 0 }, kind = "object", name = "THMINECAVER" },
      },
      text = "Enter the deeper mines.",
    },
    enterMine = {
      id = "enterMine",
      highlights = {
        { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
      },
      requires = {
        { id = 1844, name = "Slave shirt" },
        { id = 1845, name = "Slave robe" },
        { id = 1846, name = "Slave boots" },
      },
      text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
    },
    enterMineCart = {
      id = "enterMineCart",
      dialog = { "Yes, of course." },
      highlights = {
        { coords = { 3303, 9417, 0 }, kind = "object", name = "TOURISTTRAP_MINECART" },
      },
      requires = {
        { id = 3216, name = "Barrel" },
      },
      text = "Right-click search the mine cart to ride it to the next room.",
    },
    enterMineWithPineapple = {
      id = "enterMineWithPineapple",
      highlights = {
        { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
      },
      requires = {
        { id = 1844, name = "Slave shirt" },
        { id = 1845, name = "Slave robe" },
        { id = 1846, name = "Slave boots" },
        { id = 1851, name = "Tenti pineapple" },
      },
      text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
    },
    getBarrel = {
      id = "getBarrel",
      dialog = { "Yeah, cool!" },
      highlights = {
        { coords = { 3303, 9418, 0 }, kind = "object", name = "THMINEBARREL_EMPTY" },
      },
      text = "Right-click search the barrel next to the mine cart for a barrel.",
    },
    goUpToSiad = {
      id = "goUpToSiad",
      highlights = {
        { coords = { 3290, 3036, 0 }, kind = "object", name = "TOURTRAP_QIP_LADDER" },
      },
      requires = {
        { id = 1852, name = "Bedabin key" },
      },
      text = "Climb up the ladder in the building in the camp.",
    },
    leaveCamp = {
      id = "leaveCamp",
      highlights = {
        { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
      },
      text = "UNEQUIP THE SLAVE CLOTHES and leave the camp.",
    },
    leaveDeepMine = {
      id = "leaveDeepMine",
      highlights = {
        { coords = { 3283, 9415, 0 }, kind = "object", name = "THMINECAVER" },
      },
      substeps = {
        { id = "leaveMineForAna" },
      },
      text = "Return to the surface. If Ana was captured again, search the barrel next to the mine cart for her.",
    },
    leaveMine = {
      id = "leaveMine",
      dialog = { "Yes sir, we understand each other perfectly." },
      highlights = {
        { coords = { 3278, 9426, 0 }, kind = "object", name = "THTTMINEEXITL" },
      },
      text = "Return to the surface.",
    },
    leaveMineForAna = {
      id = "leaveMineForAna",
      highlights = {
        { coords = { 3278, 9426, 0 }, kind = "object", name = "THTTMINEEXITL" },
      },
      text = "Return to the surface.",
    },
    operateWinch = {
      id = "operateWinch",
      highlights = {
        { coords = { 3279, 3018, 0 }, kind = "object", name = "TOURTRAP_QIP_ROPEPULLTHINGY" },
      },
      text = "Right-click operate the winch in the south west of the camp.",
    },
    returnInMineCart = {
      id = "returnInMineCart",
      dialog = { "Yes, of course." },
      highlights = {
        { coords = { 3318, 9430, 0 }, kind = "object", name = "TOURISTTRAP_MINECART" },
      },
      text = "Return in the mine cart you came in on.",
    },
    returnToIrena = {
      id = "returnToIrena",
      highlights = {
        { coords = { 3304, 3112, 0 }, kind = "npc", name = "IRENA" },
      },
      requires = {
        { id = 1842, name = "Ana in a barrel" },
      },
      text = "Bring Ana to Irena south of the Shantay Pass.",
    },
    returnToShabim = {
      id = "returnToShabim",
      dialog = { "Yes, I'm very interested.", "Yes, I'm kind of curious." },
      highlights = {
        { coords = { 3171, 3028, 0 }, kind = "npc", name = "AL_SHABIM" },
      },
      requires = {
        { id = 1850, name = "Technical plans" },
        { id = 2349, name = "Bronze bar" },
        { id = 2347, name = "Hammer" },
        { id = 314, name = "Feather", quantity = 50 },
      },
      text = "Return to Al Shabim in the Bedabin Camp with the plans.",
    },
    searchBarrelsForAna = {
      id = "searchBarrelsForAna",
      highlights = {
        { coords = { 3303, 9418, 0 }, kind = "object", name = "THMINEBARREL_EMPTY" },
      },
      text = "Right-click search the barrel next to the mine cart for Ana.",
    },
    searchBookcase = {
      id = "searchBookcase",
      highlights = {
        { coords = { 3284, 3033, 1 }, kind = "object", name = "CAPT_SIAD_BOOKCASE" },
      },
      text = "Search the south west bookcase.",
    },
    searchChest = {
      id = "searchChest",
      dialog = {
        "I wanted to have a chat?",
        "You seem to have a lot of books!",
        "So, you're interested in sailing?",
        "I could tell by the cut of your jib.",
      },
      highlights = {
        { coords = { 3292, 3033, 1 }, kind = "object", name = "CAPTAIN_SIADS_CHEST_CLOSED" },
      },
      text = "Search the chest.",
    },
    searchWinchBarrel = {
      id = "searchWinchBarrel",
      highlights = {
        { coords = { 3278, 3017, 0 }, kind = "object", name = "TOURTRAP_QIP_ANABARREL_WINCHSIDE_MULTI" },
      },
      text = "Right-click search the barrel west of the winch. If it's empty, operate the winch again.",
    },
    sendAnaUp = {
      id = "sendAnaUp",
      dialog = { "Yes please.", "I said you were very gregarious!" },
      highlights = {
        { coords = { 3292, 9423, 0 }, kind = "object", name = "TOURTRAP_QIP_ROPEPULLTHINGY2" },
      },
      text = "Right-click use the winch bucket to send Ana to the surface.",
    },
    talkToAna = {
      id = "talkToAna",
      highlights = {
        { coords = { 3302, 3110, 0 }, kind = "npc", name = "ANA" },
      },
      text = "Talk to Ana outside the Shantay Pass.",
    },
    talkToCaptain = {
      id = "talkToCaptain",
      dialog = {
        "Wow! A real captain!",
        "I'd love to work for a tough guy like you!",
        "Can't I do something for a strong Captain like you?",
        "Sorry Sir, I don't think I can do that.",
        "It's a funny captain who can't fight his own battles!",
      },
      highlights = {
        { coords = { 3271, 3029, 0 }, kind = "npc", name = "DESERTMININGCAPTAIN" },
      },
      requires = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      text = "Talk to the Mercenary Captain outside the Desert Mining Camp. When he attacks you, kill him for a key.",
    },
    talkToDriver = {
      id = "talkToDriver",
      dialog = {
        "Nice cart.",
        "One wagon wheel says to the other, 'I'll see you around'.",
        "'One good turn deserves another'",
        "Fired... no, shot perhaps!",
        "In for a penny in for a pound.",
        "Well, you see, it's like this...",
        "Prison riot in ten minutes, get your cart out of here!",
        "You can't leave me here, I'll get killed!",
        "Yes, I'll get on.",
      },
      highlights = {
        { coords = { 3287, 3021, 0 }, kind = "npc", name = "MINING_CART_DRIVER" },
      },
      text = "Talk to the Mine Cart Driver to escape. Once he's agreed to take you, right-click search the wooden cart to escape.",
    },
    talkToGuard = {
      id = "talkToGuard",
      dialog = {
        "I'd like to mine in a different area.",
        "Yes sir, you're quite right sir.",
        "Yes sir, we understand each other perfectly.",
      },
      highlights = {
        { coords = { 3278, 9415, 0 }, kind = "npc", name = "TOURTRAP_QIP_DESERT_MINING_GUARD_STILL_2" },
      },
      requires = {
        { id = 1844, name = "Slave shirt" },
        { id = 1845, name = "Slave robe" },
        { id = 1846, name = "Slave boots" },
      },
      text = "Follow the cave around and talk to a guard guarding the deeper cave.",
    },
    talkToGuardWithPineapple = {
      id = "talkToGuardWithPineapple",
      highlights = {
        { coords = { 3278, 9415, 0 }, kind = "npc", name = "TOURTRAP_QIP_DESERT_MINING_GUARD_STILL_2" },
      },
      requires = {
        { id = 1844, name = "Slave shirt" },
        { id = 1845, name = "Slave robe" },
        { id = 1846, name = "Slave boots" },
        { id = 1851, name = "Tenti pineapple" },
      },
      text = "Follow the cave around and talk to a guard guarding the deeper cave.",
    },
    talkToIrena = {
      id = "talkToIrena",
      dialog = {
        "What's the matter?",
        "Is there a reward if I get her back?",
        "I'll look for your daughter.",
        "Okay Irena, calm down. I'll get your daughter back for you.",
        "Yes, I'll go on this quest!",
      },
      highlights = {
        { coords = { 3304, 3112, 0 }, kind = "npc", name = "IRENA" },
      },
      text = "Talk to Irena south of the Shantay Pass.",
    },
    talkToIrenaToFinish = {
      id = "talkToIrenaToFinish",
      highlights = {
        { coords = { 3304, 3112, 0 }, kind = "npc", name = "TOURTRAP_QIP_IRENA_HAPPY" },
      },
      text = "Talk to Irena south of the Shantay Pass to finish the quest!",
    },
    talkToShabim = {
      id = "talkToShabim",
      dialog = { "I am looking for a pineapple.", "Yes, I'm interested." },
      highlights = {
        { coords = { 3171, 3028, 0 }, kind = "npc", name = "AL_SHABIM" },
      },
      substeps = {
        { id = "leaveMine" },
        { id = "leaveCamp" },
      },
      text = "Talk to Al Shabim in the Bedabin Camp.",
    },
    talkToSiad = {
      id = "talkToSiad",
      dialog = {
        "I wanted to have a chat?",
        "You seem to have a lot of books!",
        "So, you're interested in sailing?",
        "I could tell by the cut of your jib.",
      },
      highlights = {
        { coords = { 3292, 3032, 1 }, kind = "npc", name = "CAPT_SIAD" },
      },
      requires = {
        { id = 1852, name = "Bedabin key" },
      },
      text = "Talk to Captain Siad about sailing to distract him.",
    },
    talkToSlave = {
      id = "talkToSlave",
      dialog = {
        "I've just arrived.",
        "Okay, you caught me out.",
        "Oh yes, that sounds interesting.",
        "What's that then?",
        "I can try to undo them for you.",
        "It's funny you should say that...",
        "Yeah, okay, let's give it a go.",
        "Yes, I'll trade.",
      },
      highlights = {
        { coords = { 3302, 3027, 0 }, kind = "npc", name = "MINING_SLAVE_MALE" },
      },
      requires = {
        { id = 1833, name = "Desert shirt" },
        { id = 1835, name = "Desert robe" },
        { id = 1837, name = "Desert boots" },
      },
      text = "Talk to the Male Slave to the east to trade your desert robes for his slave robes.",
    },
    useAnvil = {
      id = "useAnvil",
      dialog = { "Yes. I'd like to try." },
      highlights = {
        { coords = { 3171, 3048, 0 }, kind = "object", name = "EXPERIMENTAL_ANVIL" },
        { id = 2349, kind = "item" },
      },
      requires = {
        { id = 1850, name = "Technical plans" },
        { id = 2349, name = "Bronze bar" },
        { id = 2347, name = "Hammer" },
        { id = 314, name = "Feather", quantity = 50 },
      },
      text = "Enter the north tent and attempt to make a prototype dart tip on the anvil. Bring all 3 bars with you for this.",
    },
    useBarrelOnAna = {
      id = "useBarrelOnAna",
      highlights = {
        { coords = { 3297, 9464, 0 }, kind = "npc", name = "ANA" },
        { id = 3216, kind = "item" },
      },
      requires = {
        { id = 3216, name = "Barrel" },
      },
      text = "Follow the path west then north until you find Ana. Use the barrel on her.",
    },
    useBarrelOnCart = {
      id = "useBarrelOnCart",
      highlights = {
        { coords = { 3288, 3024, 0 }, kind = "object", name = "TOURTRAP_QIP_MULTI_FLATBACK_CART" },
        { id = 1842, kind = "item" },
      },
      requires = {
        { id = 1842, name = "Ana in a barrel" },
      },
      text = "Use Ana on the cart in the middle of the camp.",
    },
    useBarrelOnMineCart = {
      id = "useBarrelOnMineCart",
      highlights = {
        { coords = { 3318, 9430, 0 }, kind = "object", name = "TOURISTTRAP_MINECART" },
        { id = 1842, kind = "item" },
      },
      requires = {
        { id = 1842, name = "Ana in a barrel" },
      },
      text = "Use Ana on the mine cart you came in on.",
    },
    useFeatherOnTip = {
      id = "useFeatherOnTip",
      requires = {
        { id = 1853, name = "Prototype dart tip" },
        { id = 314, name = "Feather", quantity = 50 },
      },
      text = "Add 10 feathers to the prototype dart tip.",
    },
  },
  steps = {
    { id = "talkToIrena", trackerValue = 0 },
    { id = "talkToCaptain", trackerValue = 1 },
    { id = "talkToCaptain", trackerValue = 2 },
    { id = "talkToCaptain", trackerValue = 3 },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSlave",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        { id = "enterCamp", when = {} },
      },
      trackerValue = 4,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSlave",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        { id = "enterCamp", when = {} },
      },
      trackerValue = 5,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSlave",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        { id = "enterCamp", when = {} },
      },
      trackerValue = 6,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToSlave",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        { id = "enterCamp", when = {} },
      },
      trackerValue = 7,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToGuard",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        { id = "enterCamp", when = {} },
      },
      trackerValue = 8,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToGuard",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          id = "enterMine",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        { id = "enterCamp", when = {} },
      },
      trackerValue = 9,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "leaveCamp",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          id = "leaveMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        { id = "talkToShabim", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "returnToShabim",
          when = {
            { has = 1850 },
          },
        },
        {
          id = "searchChest",
          when = {
            {
              all = {
                { box = { 3284, 3031, 3293, 3037, 1 } },
                {
                  all = {
                    {
                      widget = { "the captain starts rambling on about his days as a salty sea dog. he looks quite distracted..." },
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToSiad",
          when = {
            {
              all = {
                { box = { 3284, 3031, 3293, 3037, 1 } },
                {
                  all = {
                    { widget = { "you notice several books on the subject of sailing." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { box = { 3284, 3031, 3293, 3037, 1 } },
          },
        },
        {
          id = "goUpToSiad",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          id = "leaveMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        { id = "enterCampForTask", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "returnToShabim",
          when = {
            { has = 1850 },
          },
        },
        {
          id = "searchChest",
          when = {
            {
              all = {
                { box = { 3284, 3031, 3293, 3037, 1 } },
                {
                  all = {
                    {
                      widget = { "the captain starts rambling on about his days as a salty sea dog. he looks quite distracted..." },
                    },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "talkToSiad",
          when = {
            {
              all = {
                { box = { 3284, 3031, 3293, 3037, 1 } },
                {
                  all = {
                    { widget = { "you notice several books on the subject of sailing." } },
                  },
                  once = true,
                },
              },
            },
          },
        },
        {
          id = "searchBookcase",
          when = {
            { box = { 3284, 3031, 3293, 3037, 1 } },
          },
        },
        {
          id = "goUpToSiad",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          id = "leaveMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        { id = "enterCampForTask", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "bringPrototypeToShabim",
          when = {
            { has = 1849 },
          },
        },
        {
          id = "useFeatherOnTip",
          when = {
            { has = 1853 },
          },
        },
        { id = "useAnvil", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "bringPrototypeToShabim",
          when = {
            { has = 1849 },
          },
        },
        {
          id = "useFeatherOnTip",
          when = {
            { has = 1853 },
          },
        },
        { id = "useAnvil", when = {} },
      },
      trackerValue = 14,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "bringPrototypeToShabim",
          when = {
            { has = 1849 },
          },
        },
        {
          id = "useFeatherOnTip",
          when = {
            { has = 1853 },
          },
        },
        { id = "useAnvil", when = {} },
      },
      trackerValue = 15,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToGuardWithPineapple",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          id = "enterMineWithPineapple",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        { id = "enterCampWithPineapple", when = {} },
      },
      trackerValue = 16,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 17,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 18,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 19,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 21,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 22,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 23,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 24,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 25,
    },
    {
      rules = {
        {
          ["goto"] = "escapeJailSteps",
          when = {
            {
              any = {
                { box = { 3284, 3031, 3287, 3037, 0 } },
                { box = { 3282, 3032, 3283, 3037, 0 } },
                { box = { 3279, 3037, 3281, 3038, 0 } },
                { box = { 3273, 3035, 3278, 3039, 0 } },
              },
            },
          },
        },
        {
          id = "talkToAna",
          when = {
            {
              all = {
                { eq = 1, varbit = "TOURTRAP_ANA_VISIBLE_SHANTY_PASS" },
              },
            },
          },
        },
        {
          id = "talkToDriver",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_FLATBACK_CART_ANA" },
              },
            },
          },
        },
        {
          id = "useBarrelOnCart",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "searchWinchBarrel",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_WINCHSIDE_BARREL" },
              },
            },
          },
        },
        {
          id = "operateWinch",
          when = {
            {
              all = {
                { box = { 3274, 3014, 3305, 3037, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "leaveMineForAna",
          when = {
            {
              all = {
                { box = { 3266, 9410, 3282, 9466, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "sendAnaUp",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "leaveDeepMine",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { gte = 22, varbit = "DESERTRESCUE" },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "searchBarrelsForAna",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 1842 },
              },
            },
          },
        },
        {
          id = "returnInMineCart",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { eq = 1, varbit = "TOURTRAP_QIP_ANA_STATE" },
              },
            },
          },
        },
        {
          id = "useBarrelOnAna",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 3315, 9416, 3326, 9470, 0 } },
                    { box = { 3293, 9429, 3314, 9470, 0 } },
                  },
                },
                { has = 3216 },
              },
            },
          },
        },
        {
          id = "enterMineCart",
          when = {
            {
              all = {
                { box = { 3283, 9409, 3314, 9427, 0 } },
                { has = 3216 },
              },
            },
          },
        },
        {
          text = "Mine 15 rocks to be able to leave.",
          when = {
            { box = { 3283, 9427, 3292, 9454, 0 } },
          },
        },
        {
          id = "returnToIrena",
          when = {
            { has = 1842 },
          },
        },
        {
          id = "getBarrel",
          when = {
            { box = { 3282, 9408, 3326, 9470, 0 } },
          },
        },
        {
          id = "enterDeepMine",
          when = {
            { box = { 3266, 9410, 3282, 9466, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3301, 3036, 0 }, kind = "object", name = "THTTMINEENTRANCEL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "Equip the slave clothes, and enter the mine door in the north east of the camp.",
          when = {
            { box = { 3274, 3014, 3305, 3037, 0 } },
          },
        },
        {
          highlights = {
            { coords = { 3273, 3029, 0 }, kind = "object", name = "MININGCAMPGATECLOSEDL" },
          },
          requires = {
            { id = 1844, name = "Slave shirt" },
            { id = 1845, name = "Slave robe" },
            { id = 1846, name = "Slave boots" },
          },
          text = "UNEQUIP ALL COMBAT GEAR and enter the camp.",
          when = {},
        },
      },
      trackerValue = 26,
    },
    { id = "talkToIrenaToFinish", trackerValue = 27 },
    { id = "talkToIrenaToFinish", trackerValue = 28 },
    { id = "talkToIrenaToFinish", trackerValue = 29 },
  },
  spec = "1.0",
}
