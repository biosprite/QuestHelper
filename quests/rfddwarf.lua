return {
  id = "r_f_d_dwarf",
  title = "R F D Dwarf",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "HUNDRED_DWARF" },
  requirements = {
    other = {
      { text = "(VarbitRequirement — unsupported)" },
    },
    quests = {
      { title = "Fishing Contest" },
    },
  },
  itemsRequired = {
    { id = 995, name = "Coins", quantity = 320 },
    { id = 1927, name = "Bucket of milk" },
    { id = 1933, name = "Pot of flour" },
    { id = 1944, name = "Egg" },
    { id = 1921, name = "Bowl of water" },
    { id = 1905, name = "Asgarnian ale", quantity = 4 },
    { name = "Ice gloves/smiths gloves(i)/normal gloves/telekinetic grab" },
  },
  recommended = {
    items = {
      { id = 14759, name = "Teleport to Falador", quantity = 2 },
      { name = "Teleport to Lumbridge" },
      { id = 11762, name = "Teleport to Taverley" },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1000 Cooking XP",
      "1000 Slayer XP",
      "1 x A Dwarven Rock Cake",
      "Increased access to the Culinaromancer's Chest",
    },
  },
  sections = {
    {
      requirements = {
        { id = 995, name = "Coins", quantity = 320 },
        { id = 1927, name = "Bucket of milk" },
        { id = 1933, name = "Pot of flour" },
        { id = 1944, name = "Egg" },
        { id = 1921, name = "Bowl of water" },
        { id = 1905, name = "Asgarnian ale", quantity = 4 },
        { name = "Ice gloves/smiths gloves(i)/normal gloves/telekinetic grab" },
      },
      steps = {
        "inspectDwarf",
        "talkToKaylee",
        "makeAle",
        "enterTunnels",
        "talkToOldDwarf",
        "talkToOldDwarfMore",
        "pickUpRockCake",
        "coolRockCakeSidebar",
        "useRockCakeOnDwarf",
      },
      name = "Saving the Dwarf",
    },
  },
  stepDefs = {
    coolRockCakeSidebar = {
      id = "coolRockCakeSidebar",
      highlights = {
        { coords = { 3008, 3471, 0 }, kind = "npc", name = "GODWARS_ICEFIEND_1" },
      },
      requires = {
        { id = 7509, name = "Dwarven rock cake" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 3008, 3471, 0 }, kind = "npc", name = "GODWARS_ICEFIEND_1" },
          },
          requires = {
            { id = 7509, name = "Dwarven rock cake" },
          },
          text = "Kill an icefiend to cool the rock cake.",
        },
      },
      text = "If you didn't pick up the rock cake with ice gloves, kill an icefiend to cool the rock cake.",
    },
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect the dwarf.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go use the dwarven rock cake on the dwarf.",
    },
    enterTunnels = {
      id = "enterTunnels",
      highlights = {
        { coords = { 2877, 3481, 0 }, kind = "object", name = "TUNNELSTAIRSTOP2" },
      },
      requires = {
        { id = 7508, name = "Asgoldian ale", quantity = 4 },
        { id = 1927, name = "Bucket of milk" },
        { id = 1933, name = "Pot of flour" },
        { id = 1944, name = "Egg" },
        { id = 1921, name = "Bowl of water" },
        { name = "Ice gloves/smiths gloves(i)/normal gloves/telekinetic grab" },
      },
      text = "Enter the tunnel under White Wolf Mountain.",
    },
    inspectDwarf = {
      id = "inspectDwarf",
      highlights = {
        { coords = { 1862, 5321, 0 }, kind = "object", name = "HUNDRED_DWARF_AMBASSADOR_BASE" },
      },
      substeps = {
        { id = "enterDiningRoom" },
      },
      text = "Inspect the dwarf.",
    },
    makeAle = {
      id = "makeAle",
      requires = {
        { id = 995, name = "Coin" },
        { id = 1905, name = "Asgarnian ale" },
      },
      text = "Add coins to asgarnian ale to make 4 asgoldian ale. You can buy ale from Kaylee for 3gp each.",
    },
    pickUpRockCake = {
      id = "pickUpRockCake",
      requires = {
        { id = 7509, name = "Dwarven rock cake" },
      },
      text = "Pick up the dwarven rock cake. If you have ice gloves, wear them to pick it up. Otherwise, wear other gloves or telegrab it. If it despawns you'll need to bring Rohak more ingredients.",
    },
    talkToKaylee = {
      id = "talkToKaylee",
      dialog = { "What can you tell me about dwarves and ale?", "I could offer you some in return, how about 200 gold?" },
      highlights = {
        { coords = { 2957, 3371, 0 }, kind = "npc", name = "RISINGSUN_BARMAID2" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 320 },
      },
      text = "Talk to Kaylee in the pub in Falador.",
    },
    talkToOldDwarf = {
      id = "talkToOldDwarf",
      highlights = {
        { coords = { 2865, 9877, 0 }, kind = "npc", name = "HUNDRED_DWARF_DAD" },
        { kind = "npc", name = "HUNDRED_DWARF_DAD_ROHAK" },
        { kind = "npc", name = "HUNDRED_DWARF_DAD_DRUNK" },
      },
      requires = {
        { id = 7508, name = "Asgoldian ale", quantity = 4 },
      },
      text = "Keep talking to the dwarf until he's drunk and agrees to make the rock cake.",
    },
    talkToOldDwarfMore = {
      id = "talkToOldDwarfMore",
      highlights = {
        { coords = { 2865, 9876, 0 }, kind = "npc", name = "HUNDRED_DWARF_DAD_DRUNK" },
      },
      requires = {
        { id = 995, name = "Coins", quantity = 100 },
        { id = 1927, name = "Bucket of milk" },
        { id = 1933, name = "Pot of flour" },
        { id = 1944, name = "Egg" },
        { id = 1921, name = "Bowl of water" },
      },
      substeps = {
        { id = "talkToOldDwarfWithIngredients" },
      },
      text = "Talk to Rohak more.",
    },
    talkToOldDwarfWithIngredients = {
      id = "talkToOldDwarfWithIngredients",
      highlights = {
        { coords = { 2865, 9876, 0 }, kind = "npc", name = "HUNDRED_DWARF_DAD_DRUNK" },
      },
      requires = {
        { id = 1927, name = "Bucket of milk" },
        { id = 1933, name = "Pot of flour" },
        { id = 1944, name = "Egg" },
        { id = 1921, name = "Bowl of water" },
      },
      text = "Talk to Rohak more.",
    },
    useRockCakeOnDwarf = {
      id = "useRockCakeOnDwarf",
      highlights = {
        { coords = { 1862, 5321, 0 }, kind = "object", name = "HUNDRED_DWARF_AMBASSADOR_BASE" },
        { id = 7509, kind = "item" },
      },
      requires = {
        { id = 7509, name = "Dwarven rock cake" },
      },
      substeps = {
        { id = "enterDiningRoomAgain" },
      },
      text = "Use the dwarven rock cake on the dwarf.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "inspectDwarf",
          when = {
            { box = { 1856, 5313, 1870, 5333, 0 } },
          },
        },
        { id = "enterDiningRoom", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "talkToOldDwarf",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7508, quantity = 4 },
                    { eq = 1, varbit = "HUNDRED_DWARF_DRUNK" },
                  },
                },
                { box = { 2815, 9859, 2879, 9885, 0 } },
              },
            },
          },
        },
        {
          id = "enterTunnels",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7508, quantity = 4 },
                    { eq = 1, varbit = "HUNDRED_DWARF_DRUNK" },
                  },
                },
              },
            },
          },
        },
        {
          id = "makeAle",
          when = {
            { eq = 1, varbit = "HUNDRED_DWARF_BEER" },
          },
        },
        { id = "talkToKaylee", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToOldDwarf",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7508, quantity = 4 },
                    { eq = 1, varbit = "HUNDRED_DWARF_DRUNK" },
                  },
                },
                { box = { 2815, 9859, 2879, 9885, 0 } },
              },
            },
          },
        },
        {
          id = "enterTunnels",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 7508, quantity = 4 },
                    { eq = 1, varbit = "HUNDRED_DWARF_DRUNK" },
                  },
                },
              },
            },
          },
        },
        {
          id = "makeAle",
          when = {
            { eq = 1, varbit = "HUNDRED_DWARF_BEER" },
          },
        },
        { id = "talkToKaylee", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          id = "talkToOldDwarfMore",
          when = {
            { box = { 2815, 9859, 2879, 9885, 0 } },
          },
        },
        { id = "enterTunnels", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "talkToOldDwarfWithIngredients",
          when = {
            { box = { 2815, 9859, 2879, 9885, 0 } },
          },
        },
        { id = "enterTunnels", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "useRockCakeOnDwarf",
          when = {
            {
              all = {
                { has = 7509 },
                { box = { 1856, 5313, 1870, 5333, 0 } },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            { has = 7509 },
          },
        },
        {
          highlights = {
            { coords = { 3008, 3471, 0 }, kind = "npc", name = "GODWARS_ICEFIEND_1" },
          },
          requires = {
            { id = 7509, name = "Dwarven rock cake" },
          },
          text = "Kill an icefiend to cool the rock cake.",
          when = {
            { has = 7509 },
          },
        },
        { id = "pickUpRockCake", when = {} },
      },
      trackerValue = 50,
    },
  },
  spec = "1.0",
}
