return {
  id = "r_f_d_lumbridge_guide",
  title = "R F D Lumbridge Guide",
  members = true,
  questPoints = 0,
  requirements = {
    quests = {
      { title = "Big Chompy Bird Hunting" },
      { title = "Biohazard" },
      { title = "Demon Slayer" },
      { title = "Murder Mystery" },
      { title = "Nature Spirit" },
      { title = "Witchs House" },
    },
    skills = {
      { boostable = true, level = 40, skill = "Cooking" },
    },
  },
  itemsRequired = {
    { id = 1927, name = "Bucket of milk" },
    { id = 1944, name = "Egg" },
    { id = 1933, name = "Pot of flour" },
    { id = 1887, name = "Cake tin" },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "1 Quest Point", "2500 Cooking XP", "2500 Magic XP", "Increased access to the Culinaromancer's Chest" },
  },
  sections = {
    {
      requirements = {
        { id = 1927, name = "Bucket of milk" },
        { id = 1944, name = "Egg" },
        { id = 1933, name = "Pot of flour" },
        { id = 1887, name = "Cake tin" },
      },
      steps = { "inspectLumbridgeGuide", "goUpToTraiborn", "talkToTraiborn", "mixIngredients", "cookCake", "useCakeOnLumbridgeGuide" },
      name = "Saving the Guide",
    },
  },
  shared = {
    talkToTraiborn = {
      rules = {
        {
          dialog = { "Three" },
          highlights = {
            { coords = { 3112, 3162, 1 }, kind = "npc", name = "TRAIBORN" },
          },
          text = "Answer Traiborn: how many weapons were you shown? Answer 'Three'.",
          when = {
            { widget = { "how many weapons were you shown?" } },
          },
        },
        {
          dialog = { "Two" },
          highlights = {
            { coords = { 3112, 3162, 1 }, kind = "npc", name = "TRAIBORN" },
          },
          text = "Answer Traiborn: how many types of rune were there? Answer 'Two'.",
          when = {
            { widget = { "how many types of rune were there?" } },
          },
        },
        {
          dialog = {
            "Ask about helping the Lumbridge Guide.",
            "Okay. Let's start!",
            "Okay. I'm ready!",
            "Quiz me!",
            "Unferth",
            "Gertrude",
            "King Lathas",
            "Pirate Pete",
            "Islwyn",
            "Hetty",
            "Observatory Professor Gronigen",
            "Ali Morrisane",
            "Velorina",
            "Reldo",
            "Bandit camp",
            "Flour, Eggs and milk",
            "20",
            "Sand, bucket, soda ash, glass blowing pipe",
            "16",
            "North to South",
            "46",
            "2",
            "Keep Le Faye",
            "Dark Wizards'",
            "Catherby",
            "Legends'",
            "Trout",
            "Mind Talisman",
            "Guthix Prayer Book, Magic Logs, Pike",
          },
          highlights = {
            { coords = { 3112, 3162, 1 }, kind = "npc", name = "TRAIBORN" },
          },
          text = "Talk to Traiborn and answer his quiz to enchant the egg, flour and milk.",
          when = {},
        },
      },
    },
  },
  stepDefs = {
    cookCake = {
      id = "cookCake",
      requires = {
        { id = 7543, name = "Raw guide cake" },
      },
      text = "Cook the Guidance Cake.",
    },
    enterDiningRoom = {
      id = "enterDiningRoom",
      highlights = {
        { coords = { 3213, 3221, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOUBLEDOORL" },
      },
      text = "Go inspect the Lumbridge Guide in the Lumbridge Castle dining room.",
    },
    enterDiningRoomAgain = {
      id = "enterDiningRoomAgain",
      highlights = {
        { coords = { 3207, 3217, 0 }, kind = "object", name = "HUNDRED_LUMBRIDGE_DOOR" },
      },
      requires = {
        { name = "Guidance cake" },
      },
      text = "Use the Guidance Cake on the Lumbridge Guide to finish the quest.",
    },
    goUpToTraiborn = {
      id = "goUpToTraiborn",
      dialog = { "Wizards' Tower" },
      highlights = {
        { coords = { 3104, 3160, 0 }, kind = "object", name = "FAI_WIZTOWER_SPIRALSTAIRS" },
      },
      requires = {
        { id = 1944, name = "Egg" },
        { id = 1933, name = "Pot of flour" },
        { id = 1927, name = "Bucket of milk" },
        { id = 1887, name = "Cake tin" },
      },
      text = "Go talk to Traiborn in the Wizards' Tower.",
    },
    inspectLumbridgeGuide = {
      id = "inspectLumbridgeGuide",
      dialog = { "Yes, I'm sure I can make a cake." },
      highlights = {
        { coords = { 1865, 5325, 0 }, kind = "object", name = "HUNDRED_GUIDE_BASE" },
      },
      substeps = {
        { id = "enterDiningRoom" },
      },
      text = "Inspect the Lumbridge Sage in the Lumbridge Castle dining room.",
    },
    mixIngredients = {
      id = "mixIngredients",
      requires = {
        { id = 7544, name = "Enchanted egg" },
        { id = 7546, name = "Enchanted flour" },
        { id = 7545, name = "Enchanted milk" },
        { id = 1887, name = "Cake tin" },
      },
      text = "Talk to Traiborn for the enchanted ingredients, then mix them in a tin.",
    },
    useCakeOnLumbridgeGuide = {
      id = "useCakeOnLumbridgeGuide",
      highlights = {
        { coords = { 1865, 5325, 0 }, kind = "object", name = "HUNDRED_GUIDE_BASE" },
      },
      requires = {
        { name = "Guidance cake" },
      },
      substeps = {
        { id = "enterDiningRoomAgain" },
      },
      text = "Use the Guidance Cake on the Lumbridge Guide to finish the quest.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "inspectLumbridgeGuide",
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
          ["goto"] = "talkToTraiborn",
          when = {
            {
              any = {
                { box = { 3100, 3152, 3117, 3168, 1 } },
                { box = { 2579, 4625, 2579, 4625, 0 } },
              },
            },
          },
        },
        { id = "goUpToTraiborn", when = {} },
      },
      trackerValue = 1,
    },
    {
      rules = {
        {
          ["goto"] = "talkToTraiborn",
          when = {
            {
              any = {
                { box = { 3100, 3152, 3117, 3168, 1 } },
                { box = { 2579, 4625, 2579, 4625, 0 } },
              },
            },
          },
        },
        { id = "goUpToTraiborn", when = {} },
      },
      trackerValue = 2,
    },
    {
      rules = {
        {
          id = "useCakeOnLumbridgeGuide",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1856, 5313, 1870, 5333, 0 } },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "cookCake",
          when = {
            { has = 7543 },
          },
        },
        { id = "mixIngredients", when = {} },
      },
      trackerValue = 3,
    },
    {
      rules = {
        {
          id = "useCakeOnLumbridgeGuide",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { box = { 1856, 5313, 1870, 5333, 0 } },
              },
            },
          },
        },
        {
          id = "enterDiningRoomAgain",
          when = {
            { UNSUPPORTED = true },
          },
        },
        {
          id = "cookCake",
          when = {
            { has = 7543 },
          },
        },
        { id = "mixIngredients", when = {} },
      },
      trackerValue = 4,
    },
  },
  spec = "1.0",
}
