return {
  id = "desert_treasure",
  title = "Desert Treasure",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "DESERTTREASUREMAIN" },
  requirements = {
    other = {
      { text = "(ComplexRequirement — unsupported)" },
    },
    quests = {
      { title = "The Dig Site" },
      { title = "Temple Of Ikov" },
      { title = "The Tourist Trap" },
      { title = "Troll Stronghold" },
      { title = "Priest In Peril" },
      { title = "Waterfall Quest" },
    },
    skills = {
      { level = 53, skill = "Thieving" },
      { level = 50, skill = "Magic" },
      { boostable = true, level = 50, skill = "Firemaking" },
    },
  },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 650 },
    { id = 1513, name = "Magic logs (can be noted)", quantity = 12 },
    { id = 2353, name = "Steel bar (can be noted)", quantity = 6 },
    { id = 1775, name = "Molten glass (can be noted)", quantity = 6 },
    { id = 592, name = "Ashes" },
    { id = 973, name = "Charcoal" },
    { id = 565, name = "Blood rune" },
    { id = 526, name = "Bones" },
    { id = 2355, name = "Silver bar" },
    { id = 4668, name = "Garlic powder" },
    { id = 2007, name = "Spice" },
    { id = 1895, name = "Cake" },
    { id = 3107, name = "Spiked boots" },
    { id = 18788, name = "Climbing boots" },
    { id = 4164, name = "Facemask (or other face covering)" },
    { id = 590, name = "Tinderbox" },
    { name = "Ice gloves/smiths gloves(i)" },
    { id = 1523, name = "Many lockpicks", quantity = -1 },
  },
  recommended = {
    items = {
      { id = -1, name = "Decent combat gear", quantity = -1 },
      { name = "Food", quantity = -1 },
      { id = 143, name = "Prayer potions" },
      { name = "Energy/Stamina potions" },
      { id = 131, name = "Restore potions" },
      { id = 14806, name = "Digsite pendant/teleport" },
      { name = "Teleport to Bedabin Camp. Fairy Ring (BIQ), Camulet", quantity = 2 },
      { id = 19475, name = "Teleport to Pollnivneach. Pollnivneach house teleport" },
      {
        id = 3867,
        name = "Teleport to the Waterfall. Skills necklace (Fishing Guild [1]), Games necklace (Barbarian Outpost [2])",
        quantity = 2,
      },
      { name = "Teleport to Bandit Camp (desert). Fairy Ring (BIQ), Camulet", quantity = 2 },
      { name = "Teleport to Canifis. Fairy Ring (CKS), Fenkenstrain's teleport", quantity = 3 },
      {
        name = "Teleport to Draynor Village. Amulet of Glory (Draynor Village [3]), Draynor Manor Teleport",
      },
      { name = "Teleport to Trollheim. Trollheim teleport, Ghommal's hilt (any tier)" },
      { id = 19475, name = "Teleport to Jaldraocht Pyramid. Camulet, Pollnivneach house teleport" },
    },
  },
  enemies = {
    { name = "Dessous (level 139)" },
    { name = "Kamil (level 154)" },
    { name = "Fareed (level 167)" },
    { name = "Damis (level 103, then level 174 in second phase)" },
    { name = "5 ice trolls (level 120-124)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "3 Quest Points",
      "20000 Magic XP",
      "1 x Ring of Visibility",
      "Ability to use Ancient Magicks.",
      "Ability to purchase an Ancient Staff.",
      "Access to Smoke Dungeon.",
    },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 650 },
        { id = 592, name = "Ashes" },
        { id = 565, name = "Blood rune" },
        { id = 526, name = "Bones" },
        { id = 973, name = "Charcoal" },
        { id = 1775, name = "Molten glass (can be noted)", quantity = 6 },
        { id = 1513, name = "Magic logs (can be noted)", quantity = 12 },
        { id = 2353, name = "Steel bar (can be noted)", quantity = 6 },
      },
      recommended = {
        { id = 14806, name = "Digsite pendant/teleport" },
        { name = "Teleport to Bedabin Camp. Fairy Ring (BIQ), Camulet" },
      },
      steps = {
        "talkToArchaeologist",
        "talkToExpert",
        "talkToExpertAgain",
        "bringTranslationToArchaeologist",
        "talkToArchaeologistAgainAfterTranslation",
        "buyDrink",
        "talkToBartender",
        "talkToEblis",
        "bringItemsToEblis",
      },
      name = "Starting off",
    },
    {
      requirements = {
        { name = "Facemask (or other face covering)" },
        { id = 590, name = "Tinderbox" },
        { name = "Ice gloves/smiths gloves(i)" },
        { id = -1, name = "Water spells or melee gear", quantity = -1 },
        { name = "Energy/Stamina potions" },
      },
      recommended = {
        { id = 19475, name = "Teleport to Pollnivneach. Pollnivneach house teleport" },
      },
      steps = { "enterSmokeDungeon", "lightTorch1", "openChest", "useWarmKey", "killFareed" },
      name = "Smoke diamond",
    },
    {
      requirements = {
        { id = 1523, name = "Many lockpicks", quantity = -1 },
        { id = 179, name = "Antipoisons" },
        { id = -1, name = "Decent combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      recommended = {
        {
          id = 3867,
          name = "Teleport to the Waterfall. Skills necklace (Fishing Guild [1]), Games necklace (Barbarian Outpost [2])",
          quantity = 2,
        },
        { name = "Teleport to Bandit Camp (desert). Fairy Ring (BIQ), Camulet" },
      },
      steps = {
        "talkToRasolo",
        "getCross",
        "returnCross",
        "enterShadowDungeon",
        "waitForDamis",
        "killDamis1",
        "pickUpShadowDiamond",
      },
      name = "Shadow diamond",
    },
    {
      requirements = {
        { id = 2355, name = "Silver bar" },
        { id = 2007, name = "Spice" },
        { id = 4668, name = "Garlic powder" },
        { id = -1, name = "Decent combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
      },
      recommended = {
        { name = "Teleport to Canifis. Fairy Ring (CKS), Fenkenstrain's teleport", quantity = 3 },
        {
          name = "Teleport to Draynor Village. Amulet of Glory (Draynor Village [3]), Draynor Manor Teleport",
        },
      },
      steps = {
        "talkToMalak",
        "askAboutKillingDessous",
        "talkToRuantun",
        "blessPot",
        "talkToMalakWithPot",
        "addPowder",
        "addSpice",
        "usePotOnGrave",
        "killDessous",
        "talkToMalakForDiamond",
      },
      name = "Blood diamond",
    },
    {
      requirements = {
        { id = 1895, name = "Cake" },
        { id = 3107, name = "Spiked boots" },
        { id = -1, name = "Decent combat gear", quantity = -1 },
        { name = "Food", quantity = -1 },
        { id = 131, name = "Restore potions" },
        { id = 143, name = "Prayer potions" },
        { name = "Energy/Stamina potions" },
        { id = -1, name = "Fire spells", quantity = -1 },
      },
      recommended = {
        { name = "Teleport to Trollheim. Trollheim teleport, Ghommal's hilt (any tier)" },
      },
      steps = {
        "giveCakeToTroll",
        "talkToChildTroll",
        "enterIceGate",
        "killIceTrolls",
        "enterTrollCave",
        "killKamil",
        "climbOnToLedge",
        "goThroughPathGate",
        "breakIce1",
        "breakIce2",
        "talkToTrolls",
        "talkToChildTrollAfterFreeing",
      },
      name = "Ice diamond",
    },
    {
      requirements = {
        { id = 4672, name = "Smoke diamond" },
        { id = 4673, name = "Shadow diamond" },
        { id = 4670, name = "Blood diamond" },
        { id = 4671, name = "Ice diamond" },
      },
      recommended = {
        { id = 19475, name = "Teleport to Jaldraocht Pyramid. Camulet, Pollnivneach house teleport" },
        { name = "Energy/Stamina potions" },
        { name = "Food", quantity = -1 },
        { id = 143, name = "Prayer potions" },
        { id = 179, name = "Antipoisons" },
      },
      steps = { "placeBlood", "enterPyramid", "goDownFromFirstFloor", "enterMiddleOfPyramid", "talkToAzz" },
      name = "Freeing Azzanadra",
    },
  },
  shared = {
    getBloodDiamond = {
      rules = {
        {
          id = "talkToMalakForDiamond",
          when = {
            { eq = 3, varbit = "FDVW_SUBQUEST" },
          },
        },
        {
          id = "killDessous",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "usePotOnGrave",
          when = {
            { has = 4659 },
          },
        },
        {
          id = "addSpice",
          when = {
            { has = 4659 },
          },
        },
        {
          id = "addPowderToFinish",
          when = {
            { has = 4659 },
          },
        },
        {
          id = "addPowder",
          when = {
            { has = 4659 },
          },
        },
        {
          id = "talkToMalakWithPot",
          when = {
            { has = 4659 },
          },
        },
        {
          id = "blessPot",
          when = {
            { has = 1806 },
          },
        },
        {
          id = "talkToRuantun",
          when = {
            {
              all = {
                { eq = 2, varbit = "FDVW_SUBQUEST" },
                { box = { 3078, 9641, 3129, 9699, 0 } },
              },
            },
          },
        },
        {
          id = "enterSewer",
          when = {
            { eq = 2, varbit = "FDVW_SUBQUEST" },
          },
        },
        {
          id = "askAboutKillingDessous",
          when = {
            { eq = 1, varbit = "FDVW_SUBQUEST" },
          },
        },
        { id = "talkToMalak", when = {} },
      },
    },
    getIceDiamond = {
      rules = {
        {
          id = "talkToTrolls",
          when = {
            {
              all = {
                { box = { 2823, 3807, 2855, 3812, 2 } },
                { eq = 4, varbit = "FD_ICEWARRIOR_SUBQUEST" },
              },
            },
          },
        },
        {
          id = "talkToChildTrollAfterFreeing",
          when = {
            {
              all = {
                { eq = 4, varbit = "FD_ICEWARRIOR_SUBQUEST" },
              },
            },
          },
        },
        {
          id = "breakIce2",
          when = {
            {
              all = {
                { box = { 2823, 3807, 2855, 3812, 2 } },
                { gte = 3, varbit = "FD_ICEWARRIOR_SUBQUEST" },
                { eq = 1, varbit = "FD_ICEWARRIOR_DADFREE" },
              },
            },
          },
        },
        {
          id = "breakIce1",
          when = {
            {
              all = {
                { box = { 2823, 3807, 2855, 3812, 2 } },
                { gte = 3, varbit = "FD_ICEWARRIOR_SUBQUEST" },
              },
            },
          },
        },
        {
          id = "goThroughPathGate",
          when = {
            {
              all = {
                { box = { 2830, 3785, 2870, 3825, 1 } },
                { gte = 3, varbit = "FD_ICEWARRIOR_SUBQUEST" },
              },
            },
          },
        },
        {
          id = "climbOnToLedge",
          when = {
            {
              all = {
                {
                  any = {
                    { box = { 2872, 3714, 2903, 3771, 0 } },
                    { box = { 2817, 3748, 2892, 3869, 0 } },
                  },
                },
                { gte = 3, varbit = "FD_ICEWARRIOR_SUBQUEST" },
              },
            },
          },
        },
        {
          id = "killKamil",
          when = {
            {
              any = {
                { box = { 2872, 3714, 2903, 3771, 0 } },
                { box = { 2817, 3748, 2892, 3869, 0 } },
              },
            },
          },
        },
        {
          id = "enterTrollCave",
          when = {
            {
              all = {
                { eq = 5, varbit = "FD_ICEWARRIOR_TROLLSKILLED" },
                { box = { 2839, 3716, 2868, 3741, 0 } },
              },
            },
          },
        },
        {
          id = "killIceTrolls",
          when = {
            { box = { 2839, 3716, 2868, 3741, 0 } },
          },
        },
        {
          id = "enterIceGate",
          when = {
            { gte = 2, varbit = "FD_ICEWARRIOR_SUBQUEST" },
          },
        },
        {
          id = "talkToChildTroll",
          when = {
            { eq = 1, varbit = "FD_ICEWARRIOR_SUBQUEST" },
          },
        },
        { id = "giveCakeToTroll", when = {} },
      },
    },
    getShadowDiamond = {
      rules = {
        {
          id = "killDamis2",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "killDamis1",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "waitForDamis",
          when = {
            { box = { 2624, 5051, 2757, 5125, 0 } },
          },
        },
        {
          id = "enterShadowDungeon",
          when = {
            { gte = 3, varbit = "FD_SHADOWWARRIOR_QUEST" },
          },
        },
        {
          id = "returnCross",
          when = {
            { eq = 1, varbit = "FD_BANDITCHEST_DISARMED" },
          },
        },
        {
          id = "getCross",
          when = {
            { eq = 2, varbit = "FD_SHADOWWARRIOR_QUEST" },
          },
        },
        { id = "talkToRasolo", when = {} },
      },
    },
    getSmokeDiamond = {
      rules = {
        {
          id = "killFareed",
          when = {
            {
              all = {
                { box = { 3305, 9360, 3326, 9393, 0 } },
              },
            },
          },
        },
        {
          id = "enterFareedRoom",
          when = {
            {
              all = {
                { box = { 3199, 9345, 3328, 9412, 0 } },
                { eq = 1, varbit = "FD_FIREWARGATE" },
              },
            },
          },
        },
        {
          id = "useWarmKey",
          when = {
            {
              all = {
                { box = { 3199, 9345, 3328, 9412, 0 } },
                { has = 4656 },
              },
            },
          },
        },
        {
          id = "openChest",
          when = {
            {
              all = {
                { box = { 3199, 9345, 3328, 9412, 0 } },
                { eq = 1, varbit = "FD_TORCH_COUNT1" },
                { eq = 1, varbit = "FD_TORCH_COUNT2" },
                { eq = 1, varbit = "FD_TORCH_COUNT4" },
                { eq = 1, varbit = "FD_TORCH_COUNT3" },
              },
            },
          },
        },
        {
          id = "lightTorch4",
          when = {
            {
              all = {
                { box = { 3199, 9345, 3328, 9412, 0 } },
                { eq = 1, varbit = "FD_TORCH_COUNT1" },
                { eq = 1, varbit = "FD_TORCH_COUNT2" },
                { eq = 1, varbit = "FD_TORCH_COUNT4" },
              },
            },
          },
        },
        {
          id = "lightTorch3",
          when = {
            {
              all = {
                { box = { 3199, 9345, 3328, 9412, 0 } },
                { eq = 1, varbit = "FD_TORCH_COUNT1" },
                { eq = 1, varbit = "FD_TORCH_COUNT2" },
              },
            },
          },
        },
        {
          id = "lightTorch2",
          when = {
            {
              all = {
                { box = { 3199, 9345, 3328, 9412, 0 } },
                { eq = 1, varbit = "FD_TORCH_COUNT1" },
              },
            },
          },
        },
        {
          id = "lightTorch1",
          when = {
            { box = { 3199, 9345, 3328, 9412, 0 } },
          },
        },
        { id = "enterSmokeDungeon", when = {} },
      },
    },
    pickUpDiamonds = {
      rules = {
        { id = "pickUpShadowDiamond", when = {} },
      },
    },
  },
  stepDefs = {
    addPowder = {
      id = "addPowder",
      requires = {
        { id = 4659, name = "Blessed pot" },
        { id = 4668, name = "Garlic powder" },
      },
      substeps = {
        { id = "addPowderToFinish" },
      },
      text = "Add the garlic powder to the blessed pot.",
    },
    addPowderToFinish = {
      id = "addPowderToFinish",
      requires = {
        { id = 4659, name = "Blessed pot" },
        { id = 4668, name = "Garlic powder" },
      },
      text = "Add the garlic powder to the blessed pot.",
    },
    addSpice = {
      id = "addSpice",
      requires = {
        { id = 4659, name = "Blessed pot" },
        { id = 2007, name = "Spice" },
      },
      text = "Use the spice on the blessed pot.",
    },
    askAboutKillingDessous = {
      id = "askAboutKillingDessous",
      dialog = { "How can I kill Dessous?" },
      highlights = {
        { coords = { 3496, 3479, 0 }, kind = "npc", name = "FOURDIAMONDS_VAMPIRE_LORD" },
      },
      text = "Ask Malek in the pub in Canifis how to kill Dessous.",
    },
    blessPot = {
      id = "blessPot",
      highlights = {
        { coords = { 2851, 3350, 0 }, kind = "npc", name = "HIGH_PRIEST_OF_ENTRANA" },
      },
      requires = {
        { id = 1806, name = "Silver pot" },
      },
      text = "Travel to Entrana with the silver pot and have the High Priest enchant it.",
    },
    breakIce1 = {
      id = "breakIce1",
      highlights = {
        { coords = { 2826, 3808, 2 }, kind = "npc", name = "FD_TROLLBLOCK1" },
      },
      requires = {
        { id = -1, name = "Fire spells", quantity = -1 },
      },
      text = "Break the ice surrounding the trolls at the end of the path. Fire spells are effective for this.",
    },
    breakIce2 = {
      id = "breakIce2",
      highlights = {
        { coords = { 2826, 3812, 2 }, kind = "npc", name = "FD_TROLLBLOCK2" },
      },
      requires = {
        { id = -1, name = "Fire spells", quantity = -1 },
      },
      text = "Break the ice surrounding the trolls at the end of the path. Fire spells are effective for this.",
    },
    bringItemsToEblis = {
      id = "bringItemsToEblis",
      highlights = {
        { coords = { 3184, 2989, 0 }, kind = "npc", name = "FD_ELDER_VILLAGE" },
      },
      requires = {
        { id = 592, name = "Ashes" },
        { id = 565, name = "Blood rune" },
        { id = 526, name = "Bones" },
        { id = 973, name = "Charcoal" },
        { id = 1775, name = "Molten glass (can be noted)", quantity = 6 },
        { id = 1513, name = "Magic logs (can be noted)", quantity = 12 },
        { id = 2353, name = "Steel bar (can be noted)", quantity = 6 },
      },
      text = "Use the items on Eblis in the east of the Bandit Camp. Items can be noted.",
    },
    bringTranslationToArchaeologist = {
      id = "bringTranslationToArchaeologist",
      dialog = { "Don't read book" },
      highlights = {
        { coords = { 3177, 3043, 0 }, kind = "npc", name = "FOURDIAMONDS_INDIANA" },
      },
      requires = {
        { id = 4655, name = "Translation" },
      },
      text = "Bring the translation to the Archaeologist in the Bedabin Camp.",
    },
    buyDrink = {
      id = "buyDrink",
      dialog = { "Buy a drink", "Buy a beer" },
      highlights = {
        { coords = { 3159, 2978, 0 }, kind = "npc", name = "FOURDIAMONDS_BARTENDER" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 650 },
      },
      text = "Unequip any god-related items you have on, or else you'll be attacked by bandits. Go buy a drink from the pub in the Bandit Camp, then talk to the Bartender again.",
    },
    climbOnToLedge = {
      id = "climbOnToLedge",
      highlights = {
        { coords = { 2837, 3804, 0 }, kind = "object", name = "TROLLRESCUE_BLANKMODEL" },
      },
      requires = {
        { id = 3107, name = "Spiked boots" },
      },
      text = "Equip the spiked boots, then continue along the path until you reach an ice ledge. Climb up it.",
    },
    enterFareedRoom = {
      id = "enterFareedRoom",
      highlights = {
        { coords = { 3305, 9376, 0 }, kind = "object", name = "FD_FW_METALGATECLOSED_R" },
      },
      requires = {
        { name = "Ice gloves/smiths gloves(i)" },
        { id = -1, name = "Water spells or melee gear", quantity = -1 },
      },
      text = "Enter the gate in the east of the dungeon. Be prepared to fight Fareed. If you aren't wearing ice gloves he'll unequip your weapon.",
    },
    enterIceGate = {
      id = "enterIceGate",
      highlights = {
        { coords = { 2838, 3740, 0 }, kind = "object", name = "ICEGATE_LEFT" },
      },
      requires = {
        { id = -1, name = "Fire spells", quantity = -1 },
        { id = 3107, name = "Spiked boots" },
      },
      text = "Enter the ice gate east of the troll child. Make sure you're prepared for combat, and your stats to be continually drained.",
    },
    enterMiddleOfPyramid = {
      id = "enterMiddleOfPyramid",
      highlights = {
        { coords = { 3234, 9324, 0 }, kind = "object", name = "DT_ANCIENT_TEMPLE_DOOR_OPEN" },
      },
      text = "Enter the central room of the bottom floor.",
    },
    enterPyramid = {
      id = "enterPyramid",
      highlights = {
        { coords = { 3233, 2897, 0 }, kind = "object", name = "DESERT_LADDERTOP" },
      },
      requires = {
        { name = "Energy/Stamina potions" },
        { name = "Food", quantity = -1 },
        { id = 179, name = "Antipoisons" },
      },
      text = "Bring any energy/stamina potions you have, some food, and enter the pyramid south east of the Bandit Camp.",
    },
    enterSewer = {
      id = "enterSewer",
      dialog = { "Actually, I don't need to know anything." },
      highlights = {
        { coords = { 3084, 3272, 0 }, kind = "object", name = "VAMPIRE_TRAP1" },
        { kind = "object", name = "VAMPIRE_TRAP2" },
      },
      requires = {
        { id = 2355, name = "Silver bar" },
      },
      text = "Bring a silver bar to Ruantun in Draynor Sewer.",
    },
    enterShadowDungeon = {
      id = "enterShadowDungeon",
      highlights = {
        { coords = { 2547, 3421, 0 }, kind = "object", name = "FD_SHADOWLADDER1" },
      },
      requires = {
        { id = 4657, name = "Ring of visibility" },
      },
      text = "Equip the Ring of Visibility, then go down the ladder in the area east of Rasolo. It's recommended you bring combat gear to safe spot Damis.",
    },
    enterSmokeDungeon = {
      id = "enterSmokeDungeon",
      highlights = {
        { coords = { 3310, 2962, 0 }, kind = "object", name = "SWORD_HAUNTED_WELL" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
        { name = "Facemask (or other face covering)" },
        { name = "Ice gloves/smiths gloves(i)" },
        { id = -1, name = "Water spells or melee gear", quantity = -1 },
      },
      text = "Enter the smokey well west of Pollnivneach. You'll need to run a lot, so bring energy/stamina potions if you can.",
    },
    enterTrollCave = {
      id = "enterTrollCave",
      highlights = {
        { coords = { 2869, 3719, 0 }, kind = "object", name = "TROLLRESCUE_TROLL_CAVE_ENTRANCE" },
      },
      text = "Continue along the path through the cave to the east.",
    },
    getCross = {
      id = "getCross",
      highlights = {
        { coords = { 3169, 2967, 0 }, kind = "object", name = "FD_BANDIT_SHUTCHEST" },
      },
      requires = {
        { id = 1523, name = "Many lockpicks", quantity = -1 },
        { id = 179, name = "Antipoisons" },
      },
      text = "Bring antipoison, food, and as many lockpicks as you can to the Bandit Camp, and try opening the chest in the south of the Bandit Camp. Keep trying until you succeed.",
    },
    giveCakeToTroll = {
      id = "giveCakeToTroll",
      highlights = {
        { coords = { 2835, 3740, 0 }, kind = "npc", name = "FOURDIAMONDS_TROLL_CHILD_CRYING" },
        { id = 1895, kind = "item" },
      },
      requires = {
        { id = 1895, name = "Cake" },
        { id = 18788, name = "Climbing boots" },
        { id = 3107, name = "Spiked boots" },
      },
      text = "Use a cake on the Troll Child north of Trollheim.",
    },
    goDownFromFirstFloor = {
      id = "goDownFromFirstFloor",
      highlights = {
        { coords = { 2909, 4964, 3 }, kind = "object", name = "DESERT_LADDERTOP3_2" },
      },
      substeps = {
        { id = "goDownFromSecondFloor" },
        { id = "goDownFromThirdFloor" },
      },
      text = "Go down to the bottom of the pyramid. You may randomly fall out of the pyramid as you traverse it and need to start again.",
    },
    goDownFromSecondFloor = {
      id = "goDownFromSecondFloor",
      highlights = {
        { coords = { 2846, 4973, 2 }, kind = "object", name = "DESERT_LADDERTOP2_1" },
      },
      text = "Go down to the bottom of the pyramid.",
    },
    goDownFromThirdFloor = {
      id = "goDownFromThirdFloor",
      highlights = {
        { coords = { 2784, 4941, 1 }, kind = "object", name = "DESERT_LADDERTOP1_0" },
      },
      text = "Go down to the bottom of the pyramid.",
    },
    goThroughPathGate = {
      id = "goThroughPathGate",
      highlights = {
        { coords = { 2854, 3811, 1 }, kind = "object", name = "ICEGATE_RIGHT_SMALL" },
      },
      text = "Follow the Ice Path up to the top and enter the gate there.",
    },
    killDamis1 = {
      id = "killDamis1",
      highlights = {
        { coords = { 2745, 5115, 0 }, kind = "npc", name = "FD_DAMIS_NORMAL" },
      },
      substeps = {
        { id = "killDamis2" },
      },
      text = "Kill both phases of Damis. You can safespot him by attacking a bat and keeping the bat between the two of you.",
    },
    killDamis2 = {
      id = "killDamis2",
      highlights = {
        { coords = { 2745, 5115, 0 }, kind = "npc", name = "FD_DAMIS_TOUGHER" },
      },
      text = "Kill both phases of Damis. You can safespot him by attacking a bat and keeping the bat between the two of you.",
    },
    killDessous = {
      id = "killDessous",
      highlights = {
        { coords = { 3570, 3403, 0 }, kind = "npc", name = "BLOODDIAMOND_VAMPIREWARRIOR" },
      },
      text = "Kill Dessous.",
    },
    killFareed = {
      id = "killFareed",
      highlights = {
        { coords = { 3315, 9375, 0 }, kind = "npc", name = "FIREDIAMOND_FIREWARRIOR" },
      },
      requires = {
        { name = "Ice gloves/smiths gloves(i)" },
        { id = -1, name = "Water spells or melee gear", quantity = -1 },
      },
      text = "Kill Fareed. Either use melee with ice gloves, or water spells.",
    },
    killIceTrolls = {
      id = "killIceTrolls",
      highlights = {
        { coords = { 2854, 3733, 0 }, kind = "npc", name = "TROLLRESCUE_ICETROLL_MELEE1" },
        { kind = "npc", name = "TROLLRESCUE_ICETROLL_MELEE2" },
        { kind = "npc", name = "TROLLRESCUE_ICETROLL_MELEE3" },
        { kind = "npc", name = "TROLLRESCUE_ICETROLL_MELEE4" },
        { kind = "npc", name = "TROLLRESCUE_ICETROLL_MELEE5" },
        { kind = "npc", name = "TROLLRESCUE_ICETROLL_MELEE6" },
        { kind = "npc", name = "TROLLRESCUE_ICETROLL_MELEE7" },
      },
      text = "Kill 5 ice trolls.",
    },
    killKamil = {
      id = "killKamil",
      highlights = {
        { coords = { 2863, 3757, 0 }, kind = "npc", name = "ICEDIAMOND_ICEWARRIOR" },
      },
      requires = {
        { id = -1, name = "Fire spells", quantity = -1 },
      },
      text = "Continue along the path until you find Kamil. Kill him with fire spells. Get into melee distance and protect from melee.",
    },
    lightTorch1 = {
      id = "lightTorch1",
      highlights = {
        { coords = { 3323, 9398, 0 }, kind = "object", name = "_4D_STANDING_TORCH1" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      substeps = {
        { id = "lightTorch2" },
        { id = "lightTorch3" },
        { id = "lightTorch4" },
      },
      text = "Light all the torches in the corners of the dungeon. This is timed, so try to do it as fast as possible. Start with the north east torch, and work your way to the south west.",
    },
    lightTorch2 = {
      id = "lightTorch2",
      highlights = {
        { coords = { 3321, 9355, 0 }, kind = "object", name = "_4D_STANDING_TORCH2" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light all the torches in the corners of the dungeon.",
    },
    lightTorch3 = {
      id = "lightTorch3",
      highlights = {
        { coords = { 3207, 9395, 0 }, kind = "object", name = "_4D_STANDING_TORCH4" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light all the torches in the corners of the dungeon.",
    },
    lightTorch4 = {
      id = "lightTorch4",
      highlights = {
        { coords = { 3204, 9350, 0 }, kind = "object", name = "_4D_STANDING_TORCH3" },
        { id = 590, kind = "item" },
      },
      requires = {
        { id = 590, name = "Tinderbox" },
      },
      text = "Light all the torches in the corners of the dungeon.",
    },
    openChest = {
      id = "openChest",
      highlights = {
        { coords = { 3248, 9364, 0 }, kind = "object", name = "FD_FIREDUNGEON_SHUTCHEST" },
      },
      text = "Open the chest in the middle of the dungeon.",
    },
    pickUpShadowDiamond = {
      id = "pickUpShadowDiamond",
      requires = {
        { id = 4673, name = "Shadow diamond" },
      },
      text = "Pick up the shadow diamond.",
    },
    placeBlood = {
      id = "placeBlood",
      highlights = {
        { coords = { 3221, 2910, 0 }, kind = "object", name = "DESERT_TREASURE_OBLIX1" },
        { id = 4670, kind = "item" },
      },
      requires = {
        { id = 4670, name = "Blood diamond" },
        { id = 4672, name = "Smoke diamond" },
        { id = 4671, name = "Ice diamond" },
        { id = 4673, name = "Shadow diamond" },
      },
      substeps = {
        { id = "placeSmoke" },
        { id = "placeShadow" },
        { id = "placeIce" },
      },
      text = "Place all the diamonds in the obelisks around the pyramid south east of the Bandit Camp. Note a mysterious stranger can appear and attack you whilst you're holding the diamonds.",
    },
    placeIce = {
      id = "placeIce",
      highlights = {
        { coords = { 3245, 2886, 0 }, kind = "object", name = "DESERT_TREASURE_OBLIX3" },
        { id = 4671, kind = "item" },
      },
      requires = {
        { id = 4671, name = "Ice diamond" },
        { id = 4673, name = "Shadow diamond" },
      },
      text = "Place all the diamonds in the obelisks around the pyramid south east of the Bandit Camp. Note a mysterious stranger can appear and attack you whilst you're holding the diamonds.",
    },
    placeShadow = {
      id = "placeShadow",
      highlights = {
        { coords = { 3221, 2886, 0 }, kind = "object", name = "DESERT_TREASURE_OBLIX4" },
        { id = 4673, kind = "item" },
      },
      requires = {
        { id = 4673, name = "Shadow diamond" },
      },
      text = "Place all the diamonds in the obelisks around the pyramid south east of the Bandit Camp. Note a mysterious stranger can appear and attack you whilst you're holding the diamonds.",
    },
    placeSmoke = {
      id = "placeSmoke",
      highlights = {
        { coords = { 3245, 2910, 0 }, kind = "object", name = "DESERT_TREASURE_OBLIX2" },
        { id = 4672, kind = "item" },
      },
      requires = {
        { id = 4672, name = "Smoke diamond" },
        { id = 4671, name = "Ice diamond" },
        { id = 4673, name = "Shadow diamond" },
      },
      text = "Place all the diamonds in the obelisks around the pyramid south east of the Bandit Camp. Note a mysterious stranger can appear and attack you whilst you're holding the diamonds.",
    },
    returnCross = {
      id = "returnCross",
      highlights = {
        { coords = { 2531, 3420, 0 }, kind = "npc", name = "SHADOW_WARRIOR_RASOOL" },
      },
      requires = {
        { id = 4674, name = "Gilded cross" },
      },
      text = "Return the cross to Rasolo south of Baxtorian Falls.",
    },
    talkToArchaeologist = {
      id = "talkToArchaeologist",
      dialog = { "Do you have any quests?", "Yes.", "Yes, I'll help you." },
      highlights = {
        { coords = { 3177, 3043, 0 }, kind = "npc", name = "FOURDIAMONDS_INDIANA" },
      },
      text = "Talk to the Archaeologist in the Bedabin Camp. You can use the flying carpet service from the Shantay Pass to get here.",
    },
    talkToArchaeologistAgainAfterTranslation = {
      id = "talkToArchaeologistAgainAfterTranslation",
      dialog = { "Help him" },
      highlights = {
        { coords = { 3177, 3043, 0 }, kind = "npc", name = "FOURDIAMONDS_INDIANA" },
      },
      text = "Talk to the Archaeologist again.",
    },
    talkToAzz = {
      id = "talkToAzz",
      highlights = {
        { coords = { 3232, 9317, 0 }, kind = "npc", name = "AZZANADRA_REAL" },
      },
      text = "Talk to Azzanadra to finish the quest!",
    },
    talkToBartender = {
      id = "talkToBartender",
      dialog = { "I heard about four diamonds..." },
      highlights = {
        { coords = { 3159, 2978, 0 }, kind = "npc", name = "FOURDIAMONDS_BARTENDER" },
      },
      text = "Talk to the bartender in the Bandit Camp again.",
    },
    talkToChildTroll = {
      id = "talkToChildTroll",
      dialog = { "Yes" },
      highlights = {
        { coords = { 2835, 3740, 0 }, kind = "npc", name = "FOURDIAMONDS_TROLL_CHILD_OKAY" },
      },
      text = "Talk to the Troll Child north of Trollheim.",
    },
    talkToChildTrollAfterFreeing = {
      id = "talkToChildTrollAfterFreeing",
      highlights = {
        { coords = { 2835, 3740, 0 }, kind = "npc", name = "FOURDIAMONDS_TROLL_CHILD_OKAY" },
      },
      text = "Talk to the Troll Child north of Trollheim to get the ice diamond.",
    },
    talkToEblis = {
      id = "talkToEblis",
      dialog = { "Tell me of The four diamonds of Azzanadra", "Yes" },
      highlights = {
        { coords = { 3184, 2989, 0 }, kind = "npc", name = "FD_ELDER_VILLAGE" },
      },
      text = "Talk to Eblis in the east of the Bandit Camp.",
    },
    talkToExpert = {
      id = "talkToExpert",
      dialog = { "Ask about the Desert Treasure quest." },
      highlights = {
        { coords = { 3359, 3334, 0 }, kind = "npc", name = "ARCHAEOLOGICAL_EXPERT" },
      },
      requires = {
        { id = 4654, name = "Etchings" },
      },
      text = "Talk to the Terry Balando in the Exam Centre found south-east of Varrock, directly south of the Digsite.",
    },
    talkToExpertAgain = {
      id = "talkToExpertAgain",
      dialog = { "Ask about the Desert Treasure quest." },
      highlights = {
        { coords = { 3359, 3334, 0 }, kind = "npc", name = "ARCHAEOLOGICAL_EXPERT" },
      },
      text = "Talk to the Terry Balando again.",
    },
    talkToMalak = {
      id = "talkToMalak",
      dialog = { "I am looking for a special Diamond...", "Yes" },
      highlights = {
        { coords = { 3496, 3479, 0 }, kind = "npc", name = "FOURDIAMONDS_VAMPIRE_LORD" },
      },
      text = "Talk to Malak in the pub in Canifis.",
    },
    talkToMalakForDiamond = {
      id = "talkToMalakForDiamond",
      highlights = {
        { coords = { 3496, 3479, 0 }, kind = "npc", name = "FOURDIAMONDS_VAMPIRE_LORD" },
      },
      text = "Return to Malak in Canifis to get the Blood Diamond.",
    },
    talkToMalakWithPot = {
      id = "talkToMalakWithPot",
      highlights = {
        { coords = { 3496, 3479, 0 }, kind = "npc", name = "FOURDIAMONDS_VAMPIRE_LORD" },
      },
      requires = {
        { id = 4659, name = "Blessed pot" },
      },
      text = "Bring the blessed pot to Malak in the pub in Canifis. He'll bite you for a small bit of damage.",
    },
    talkToRasolo = {
      id = "talkToRasolo",
      dialog = { "Yes", "Ask about the Diamonds of Azzanadra" },
      highlights = {
        { coords = { 2531, 3420, 0 }, kind = "npc", name = "SHADOW_WARRIOR_RASOOL" },
      },
      text = "Talk to Rasolo south of Baxtorian Falls.",
    },
    talkToRuantun = {
      id = "talkToRuantun",
      highlights = {
        { coords = { 3112, 9690, 0 }, kind = "npc", name = "MALAK" },
      },
      requires = {
        { id = 2355, name = "Silver bar" },
      },
      substeps = {
        { id = "enterSewer" },
      },
      text = "Bring a silver bar to Ruantun in Draynor Sewer.",
    },
    talkToTrolls = {
      id = "talkToTrolls",
      highlights = {
        { coords = { 2826, 3812, 2 }, kind = "npc", name = "FD_TROLL_MUM" },
      },
      text = "Talk to the troll parents at the end of the Ice Path.",
    },
    usePotOnGrave = {
      id = "usePotOnGrave",
      highlights = {
        { coords = { 3570, 3402, 0 }, kind = "object", name = "VAMPIRE_BIG_GRAVE_NOBLOOD" },
        { id = 4659, kind = "item" },
      },
      requires = {
        { id = 4659, name = "Blessed pot" },
      },
      text = "Use the blessed pot on the vampyre tomb in the graveyard south east of Canifis. Be prepared to fight Dessous.",
    },
    useWarmKey = {
      id = "useWarmKey",
      highlights = {
        { coords = { 3305, 9376, 0 }, kind = "object", name = "FD_FW_METALGATECLOSED_R" },
        { id = 4656, kind = "item" },
      },
      requires = {
        { id = 4656, name = "Warm key" },
        { name = "Ice gloves/smiths gloves(i)" },
        { id = -1, name = "Water spells or melee gear", quantity = -1 },
      },
      substeps = {
        { id = "enterFareedRoom" },
      },
      text = "Use the warm key on the gate in the east of the dungeon. Be prepared to fight Fareed. If you aren't wearing ice gloves he'll unequip your weapon.",
    },
    waitForDamis = {
      id = "waitForDamis",
      highlights = {
        { coords = { 2745, 5115, 0 }, kind = "tile" },
      },
      text = "Go to the far eastern room of the dungeon, and wait for Damis to spawn.",
    },
  },
  steps = {
    { id = "talkToArchaeologist", trackerValue = 0 },
    { id = "talkToExpert", trackerValue = 1 },
    { id = "talkToExpertAgain", trackerValue = 2 },
    { id = "talkToExpertAgain", trackerValue = 3 },
    { id = "bringTranslationToArchaeologist", trackerValue = 4 },
    { id = "talkToArchaeologistAgainAfterTranslation", trackerValue = 5 },
    { id = "buyDrink", trackerValue = 6 },
    { id = "talkToBartender", trackerValue = 7 },
    { id = "talkToEblis", trackerValue = 8 },
    { id = "bringItemsToEblis", trackerValue = 9 },
    {
      highlights = {
        { coords = { 3214, 2954, 0 }, kind = "npc", name = "FD_ELDER_BY_MIRRORS" },
      },
      text = "Talk to Eblis at the mirrors south east of the Bandit Camp.",
      trackerValue = 10,
    },
    {
      rules = {
        {
          ["goto"] = "pickUpDiamonds",
          when = {
            {
              any = {
                { npc = 4673 },
              },
            },
          },
        },
        {
          ["goto"] = "getIceDiamond",
          when = {
            {
              all = {
                {
                  all = {
                    { has = 4672 },
                  },
                  once = true,
                },
                { eq = 5, varbit = "FD_SHADOWWARRIOR_QUEST" },
                { eq = 4, varbit = "FDVW_SUBQUEST" },
              },
            },
          },
        },
        {
          ["goto"] = "getBloodDiamond",
          when = {
            {
              all = {
                {
                  all = {
                    { has = 4672 },
                  },
                  once = true,
                },
                { eq = 5, varbit = "FD_SHADOWWARRIOR_QUEST" },
              },
            },
          },
        },
        {
          ["goto"] = "getShadowDiamond",
          when = {
            { eq = 1, varbit = "FD_KILLED_FIREWARRIOR" },
          },
        },
        { ["goto"] = "getSmokeDiamond", when = {} },
      },
      trackerValue = 11,
    },
    {
      rules = {
        {
          id = "placeShadow",
          when = {
            {
              all = {
                { eq = 1, varbit = "FD_COLUMN_BLOOD" },
                { eq = 1, varbit = "FD_COLUMN_FIRE" },
                { eq = 1, varbit = "FD_COLUMN_ICE" },
              },
            },
          },
        },
        {
          id = "placeIce",
          when = {
            {
              all = {
                { eq = 1, varbit = "FD_COLUMN_BLOOD" },
                { eq = 1, varbit = "FD_COLUMN_FIRE" },
              },
            },
          },
        },
        {
          id = "placeSmoke",
          when = {
            { eq = 1, varbit = "FD_COLUMN_BLOOD" },
          },
        },
        { id = "placeBlood", when = {} },
      },
      trackerValue = 12,
    },
    {
      rules = {
        {
          id = "talkToAzz",
          when = {
            { box = { 3227, 9310, 3239, 9323, 0 } },
          },
        },
        {
          id = "enterMiddleOfPyramid",
          when = {
            { box = { 3186, 9269, 3266, 9339, 0 } },
          },
        },
        {
          id = "goDownFromThirdFloor",
          when = {
            { box = { 2758, 4935, 2811, 4980, 1 } },
          },
        },
        {
          id = "goDownFromSecondFloor",
          when = {
            { box = { 2823, 4936, 2874, 4977, 2 } },
          },
        },
        {
          id = "goDownFromFirstFloor",
          when = {
            { box = { 2893, 4944, 2931, 4973, 3 } },
          },
        },
        { id = "enterPyramid", when = {} },
      },
      trackerValue = 13,
    },
    {
      rules = {
        {
          id = "talkToAzz",
          when = {
            { box = { 3227, 9310, 3239, 9323, 0 } },
          },
        },
        {
          id = "enterMiddleOfPyramid",
          when = {
            { box = { 3186, 9269, 3266, 9339, 0 } },
          },
        },
        {
          id = "goDownFromThirdFloor",
          when = {
            { box = { 2758, 4935, 2811, 4980, 1 } },
          },
        },
        {
          id = "goDownFromSecondFloor",
          when = {
            { box = { 2823, 4936, 2874, 4977, 2 } },
          },
        },
        {
          id = "goDownFromFirstFloor",
          when = {
            { box = { 2893, 4944, 2931, 4973, 3 } },
          },
        },
        { id = "enterPyramid", when = {} },
      },
      trackerValue = 14,
    },
  },
  spec = "1.0",
}
