return {
  id = "r_f_d_pirate_pete",
  title = "R F D Pirate Pete",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "_100_PIRATE_QUEST" },
  requirements = {
    skills = {
      { level = 31, skill = "Cooking" },
    },
  },
  itemsRequired = {
    { id = 6667, name = "Empty fishbowl" },
    { id = 1733, name = "Needle" },
    { id = 1794, name = "Bronze wire", quantity = 3 },
    { id = 233, name = "Pestle and mortar" },
    { id = 341, name = "Raw cod (more if you burn cake)" },
    { id = 2309, name = "Bread (more if you burn cake)" },
    { id = 946, name = "Knife" },
  },
  enemies = {
    { name = "5 Mudskippers (level 30/31)" },
    { name = "Crab (level 21/23)" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = {
      "1 Quest Point",
      "1000 Cooking XP",
      "1000 Crafting XP",
      "1000 Fishing XP",
      "1000 Smithing XP",
      "1 x Diving Apparatus",
      "Access to the Mogre Camp",
      "Increased access to the Culinaromancer's Chest",
    },
  },
  sections = {
    {
      requirements = {
        { id = 6667, name = "Empty fishbowl" },
      },
      steps = { "inspectPete", "talkToCook", "talkToMurphy", "talkToMurphyAgain" },
      name = "Starting off",
    },
    {
      requirements = {
        { id = 7534, name = "Fishbowl helmet" },
        { id = 7535, name = "Diving apparatus" },
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 1733, name = "Needle" },
        { id = -1, name = "Empty inventory slots at minimum", quantity = 6 },
        { name = "Weight less than 27kg" },
      },
      recommended = {
        { id = -1, name = "Combat gear", quantity = -1 },
      },
      steps = {
        "goDiving",
        "pickKelp",
        "talkToNung",
        "pickUpRocks",
        "enterCave",
        "killMudksippers5",
        "returnToNung",
        "giveNungWire",
        "killCrab",
        "climbAnchor",
      },
      name = "Get Crab and Kelp",
    },
    {
      requirements = {
        { id = 233, name = "Pestle and mortar" },
        { id = 946, name = "Knife" },
        { id = 341, name = "Raw cod (more if you burn cake)" },
        { id = 2309, name = "Bread (more if you burn cake)" },
        { id = 7518, name = "Crab meat" },
        { id = 34732, name = "Kelp" },
      },
      steps = {
        "grindCrab",
        "grindKelp",
        "usePestleOnCod",
        "useKnifeOnBread",
        "talkToCookAgain",
        "useCrabOnKelp",
        "cookCake",
        "useCakeOnPete",
      },
      name = "Saving Pete",
    },
  },
  stepDefs = {
    climbAnchor = {
      id = "climbAnchor",
      highlights = {
        { coords = { 2963, 9477, 1 }, kind = "object", name = "ANCHOR_MIDDLE" },
      },
      text = "Climb the anchor to the south to return to the surface.",
    },
    cookCake = {
      id = "cookCake",
      requires = {
        { id = 7529, name = "Raw fishcake" },
      },
      text = "Cook the fishcake. It's possible to burn it.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        {
          coords = { 2950, 9516, 1 },
          kind = "object",
          name = "SEABED2_CAVEWALL_MUDSKIPPER_CAVEENTRANCER",
        },
      },
      text = "Enter the underwater cave entrance.",
    },
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect Pirate Pete.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3207, 3217, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOOR" },
      },
      requires = {
        { id = 7530, name = "Cooked fishcake" },
      },
      text = "Go give the fishcake to Pirate Pete to finish the quest.",
    },
    giveNungWire = {
      id = "giveNungWire",
      highlights = {
        { coords = { 2971, 9513, 1 }, kind = "npc", name = "_100_PIRATE_MOGRE_NUNG" },
      },
      requires = {
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 1733, name = "Needle" },
      },
      text = "Bring bronze wire and a needle to Nung.",
    },
    goDiving = {
      id = "goDiving",
      dialog = { "Talk about Recipe for Disaster.", "Yes, Let's go diving.", "Talk about Recipe for Disaster.", "Yes, Let's go diving." },
      highlights = {
        { coords = { 2664, 3160, 0 }, kind = "npc", name = "MURPHY" },
      },
      requires = {
        { id = 7535, name = "Diving apparatus" },
        { id = 7534, name = "Fishbowl helmet" },
        { id = 1794, name = "Bronze wire", quantity = 3 },
        { id = 1733, name = "Needle" },
      },
      text = "Talk to Murphy again to go diving.",
    },
    grindCrab = {
      id = "grindCrab",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 7518, name = "Crab meat" },
      },
      text = "Grind the crab meat.",
    },
    grindKelp = {
      id = "grindKelp",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 34732, name = "Kelp" },
      },
      text = "Grind the kelp.",
    },
    inspectPete = {
      id = "inspectPete",
      highlights = {
        { coords = { 1862, 5323, 0 }, kind = "object", name = "HUNDRED_PIRATE_BASE" },
      },
      substeps = {
        { id = "enterDiningRoom" },
      },
      text = "Inspect Pirate Pete.",
    },
    killCrab = {
      id = "killCrab",
      highlights = {
        { coords = { 2977, 9518, 1 }, kind = "npc", name = "HUNDRED_PIRATE_GIANT_CRAB_2" },
      },
      requires = {
        { id = 7518, name = "Crab meat" },
      },
      substeps = {
        { id = "pickUpRocksAgain" },
      },
      text = "Kill the crabs for some crab meat. Get 2-3 to be safe.",
    },
    killMudksippers5 = {
      id = "killMudksippers5",
      highlights = {
        { coords = { 2951, 9526, 1 }, kind = "npc", name = "HUNDRED_PIRATE_GIANT_MUDSKIPPER" },
        { kind = "npc", name = "HUNDRED_PIRATE_GIANT_MUDSKIPPER_2" },
      },
      requires = {
        { id = 7532, name = "Mudskipper hide", quantity = 5 },
      },
      text = "Kill mudskippers for 5 hides.",
    },
    pickKelp = {
      id = "pickKelp",
      highlights = {
        { coords = { 2966, 9490, 1 }, kind = "object", name = "KELP_PICKINGPOINT" },
      },
      text = "Pick some kelp. Get 3 or so in case you burn a fishcake or two.",
    },
    pickUpRocks = {
      id = "pickUpRocks",
      highlights = {
        { coords = { 2950, 9511, 1 }, kind = "tile" },
      },
      requires = {
        { name = "Rock", quantity = 5 },
      },
      text = "Pick up 5 rocks in the west of the area.",
    },
    pickUpRocksAgain = {
      id = "pickUpRocksAgain",
      highlights = {
        { coords = { 2950, 9511, 1 }, kind = "tile" },
      },
      requires = {
        { name = "Rock", quantity = 5 },
      },
      text = "Pick up 5 rocks so you can kill the crabs.",
    },
    returnToNung = {
      id = "returnToNung",
      highlights = {
        { coords = { 2971, 9513, 1 }, kind = "npc", name = "_100_PIRATE_MOGRE_NUNG" },
      },
      requires = {
        { id = 7532, name = "Mudskipper hide", quantity = 5 },
      },
      substeps = {
        { id = "talkToNungAgain" },
      },
      text = "Bring the hides to Nung.",
    },
    talkToCook = {
      id = "talkToCook",
      dialog = {
        "Protecting the Pirate",
        "Where do I get Ground Cod?",
        "Where do I get Ground Kelp?",
        "Where do I get Ground Giant Crab Meat?",
        "Where do I get Breadcrumbs?",
      },
      highlights = {
        { coords = { 3209, 3215, 0 }, kind = "npc", name = "COOK" },
      },
      substeps = {
        {
          highlights = {
            { coords = { 1861, 5316, 0 }, kind = "object", name = "HUNDRED_PORTAL_DOOR1" },
          },
          text = "Talk to the Lumbridge Cook.",
        },
      },
      text = "Talk to the Lumbridge Cook and ask him all the options about Pirate Pete.",
    },
    talkToCookAgain = {
      id = "talkToCookAgain",
      dialog = { "Protecting the Pirate" },
      highlights = {
        { coords = { 3209, 3215, 0 }, kind = "npc", name = "COOK" },
      },
      requires = {
        { id = 7528, name = "Ground cod" },
        { id = 7527, name = "Ground crab meat" },
        { id = 7517, name = "Ground kelp" },
        { id = 7515, name = "Breadcrumbs" },
      },
      text = "Talk to the Lumbridge Cook about Pirate Pete again.",
    },
    talkToMurphy = {
      id = "talkToMurphy",
      dialog = { "Talk about Recipe for Disaster." },
      highlights = {
        { coords = { 2664, 3160, 0 }, kind = "npc", name = "MURPHY" },
      },
      requires = {
        { id = 6667, name = "Empty fishbowl" },
      },
      text = "Talk to Murphy in Port Khazard.",
    },
    talkToMurphyAgain = {
      id = "talkToMurphyAgain",
      dialog = { "Talk about Recipe for Disaster." },
      highlights = {
        { coords = { 2664, 3160, 0 }, kind = "npc", name = "MURPHY" },
      },
      requires = {
        { id = 6667, name = "Empty fishbowl" },
      },
      text = "Talk to Murphy again.",
    },
    talkToNung = {
      id = "talkToNung",
      highlights = {
        { coords = { 2971, 9513, 1 }, kind = "npc", name = "_100_PIRATE_MOGRE_NUNG" },
      },
      text = "Talk to Nung in the north of the area.",
    },
    talkToNungAgain = {
      id = "talkToNungAgain",
      highlights = {
        { coords = { 2971, 9513, 1 }, kind = "npc", name = "_100_PIRATE_MOGRE_NUNG" },
      },
      text = "Talk to Nung again.",
    },
    useCakeOnPete = {
      id = "useCakeOnPete",
      highlights = {
        { coords = { 1862, 5323, 0 }, kind = "object", name = "HUNDRED_PIRATE_BASE" },
        { id = 7530, kind = "item" },
      },
      requires = {
        { id = 7530, name = "Cooked fishcake" },
      },
      substeps = {
        { id = "enterDiningRoomAgain" },
      },
      text = "Give the fishcake to Pirate Pete to finish the quest. BE CAREFUL NOT TO EAT IT.",
    },
    useCrabOnKelp = {
      id = "useCrabOnKelp",
      requires = {
        { id = 7527, name = "Ground crab meat" },
        { id = 7517, name = "Ground kelp" },
        { id = 7528, name = "Ground cod" },
        { id = 7515, name = "Breadcrumbs" },
      },
      text = "Use the ingredients together to make the cake.",
    },
    useKnifeOnBread = {
      id = "useKnifeOnBread",
      requires = {
        { id = 946, name = "Knife" },
        { id = 2309, name = "Bread (more if you burn cake)" },
      },
      text = "Slice the bread to make BREADCRUMBS.",
    },
    usePestleOnCod = {
      id = "usePestleOnCod",
      requires = {
        { id = 233, name = "Pestle and mortar" },
        { id = 341, name = "Raw cod (more if you burn cake)" },
      },
      text = "Grind the raw cod.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "inspectPete",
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
          id = "talkToMurphy",
          when = {
            { eq = 1, varbit = "HUNDRED_PIRATE_MEAT_INTRO" },
          },
        },
        { id = "talkToCook", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "talkToMurphy",
          when = {
            { eq = 1, varbit = "HUNDRED_PIRATE_MEAT_INTRO" },
          },
        },
        { id = "talkToCook", when = {} },
      },
      trackerValue = 20,
    },
    { id = "talkToMurphyAgain", trackerValue = 30 },
    {
      rules = {
        {
          id = "talkToNung",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "pickKelp",
          when = {
            { box = { 2944, 9472, 3007, 9534, 1 } },
          },
        },
        { id = "goDiving", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "returnToNung",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
                { has = 7532, quantity = 5 },
              },
            },
          },
        },
        {
          id = "killMudksippers5",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
                { eq = 1, varbit = "HUNDRED_PIRATE_UNDERWATER_ONFLOOR" },
              },
            },
          },
        },
        {
          id = "enterCave",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
                { eq = 5, varbit = "HUNDRED_PIRATE_ROCKS" },
              },
            },
          },
        },
        {
          id = "pickUpRocks",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "pickKelp",
          when = {
            { box = { 2944, 9472, 3007, 9534, 1 } },
          },
        },
        { id = "goDiving", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "talkToNungAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "pickKelp",
          when = {
            { box = { 2944, 9472, 3007, 9534, 1 } },
          },
        },
        { id = "goDiving", when = {} },
      },
      trackerValue = 60,
    },
    {
      rules = {
        {
          id = "giveNungWire",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "pickKelp",
          when = {
            { box = { 2944, 9472, 3007, 9534, 1 } },
          },
        },
        { id = "goDiving", when = {} },
      },
      trackerValue = 70,
    },
    {
      rules = {
        {
          id = "useCakeOnPete",
          when = {
            {
              all = {
                { has = 7530 },
                { box = { 1856, 5313, 1870, 5333, 0 } },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            {
              all = {
                { has = 7530 },
              },
            },
          },
        },
        {
          id = "cookCake",
          when = {
            {
              all = {
                { has = 7529 },
              },
            },
          },
        },
        {
          id = "climbAnchor",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                {
                  any = {
                    { has = 7518 },
                    { has = 7527 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "killCrab",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
                { eq = 5, varbit = "HUNDRED_PIRATE_ROCKS" },
              },
            },
          },
        },
        {
          id = "pickUpRocksAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "talkToCookAgain",
          when = {
            {
              all = {
                { has = 7517 },
                { has = 7527 },
                { has = 7528 },
                { has = 7515 },
              },
            },
          },
        },
        {
          id = "useKnifeOnBread",
          when = {
            {
              all = {
                { has = 7517 },
                { has = 7527 },
                { has = 7528 },
              },
            },
          },
        },
        {
          id = "usePestleOnCod",
          when = {
            {
              all = {
                { has = 7517 },
                { has = 7527 },
              },
            },
          },
        },
        {
          id = "grindKelp",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { has = 7527 },
              },
            },
          },
        },
        {
          id = "grindCrab",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                {
                  any = {
                    { has = 7518 },
                    { has = 7527 },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickKelp",
          when = {
            { box = { 2944, 9472, 3007, 9534, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2664, 3160, 0 }, kind = "npc", name = "MURPHY" },
          },
          requires = {
            { id = 7535, name = "Diving apparatus" },
            { id = 7534, name = "Fishbowl helmet" },
          },
          text = "Talk to Murphy again to go diving.",
          when = {},
        },
      },
      trackerValue = 80,
    },
    {
      rules = {
        {
          id = "useCakeOnPete",
          when = {
            {
              all = {
                { has = 7530 },
                { box = { 1856, 5313, 1870, 5333, 0 } },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            {
              all = {
                { has = 7530 },
              },
            },
          },
        },
        {
          id = "cookCake",
          when = {
            {
              all = {
                { has = 7529 },
              },
            },
          },
        },
        {
          id = "climbAnchor",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                {
                  any = {
                    { has = 7518 },
                    { has = 7527 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "killCrab",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
                { eq = 5, varbit = "HUNDRED_PIRATE_ROCKS" },
              },
            },
          },
        },
        {
          id = "pickUpRocksAgain",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { box = { 2944, 9472, 3007, 9534, 1 } },
              },
            },
          },
        },
        {
          id = "talkToCookAgain",
          when = {
            {
              all = {
                { has = 7517 },
                { has = 7527 },
                { has = 7528 },
                { has = 7515 },
              },
            },
          },
        },
        {
          id = "useKnifeOnBread",
          when = {
            {
              all = {
                { has = 7517 },
                { has = 7527 },
                { has = 7528 },
              },
            },
          },
        },
        {
          id = "usePestleOnCod",
          when = {
            {
              all = {
                { has = 7517 },
                { has = 7527 },
              },
            },
          },
        },
        {
          id = "grindKelp",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                { has = 7527 },
              },
            },
          },
        },
        {
          id = "grindCrab",
          when = {
            {
              all = {
                {
                  any = {
                    { has = 34732 },
                    { has = 7517 },
                  },
                },
                {
                  any = {
                    { has = 7518 },
                    { has = 7527 },
                  },
                },
              },
            },
          },
        },
        {
          id = "pickKelp",
          when = {
            { box = { 2944, 9472, 3007, 9534, 1 } },
          },
        },
        {
          highlights = {
            { coords = { 2664, 3160, 0 }, kind = "npc", name = "MURPHY" },
          },
          requires = {
            { id = 7535, name = "Diving apparatus" },
            { id = 7534, name = "Fishbowl helmet" },
          },
          text = "Talk to Murphy again to go diving.",
          when = {},
        },
      },
      trackerValue = 90,
    },
    {
      rules = {
        {
          id = "useCakeOnPete",
          when = {
            {
              all = {
                { has = 7530 },
                { box = { 1856, 5313, 1870, 5333, 0 } },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            {
              all = {
                { has = 7530 },
              },
            },
          },
        },
        {
          id = "cookCake",
          when = {
            {
              all = {
                { has = 7529 },
              },
            },
          },
        },
        { id = "useCrabOnKelp", when = {} },
      },
      trackerValue = 100,
    },
  },
  spec = "1.0",
}
