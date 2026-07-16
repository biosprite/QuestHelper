return {
  id = "mountain_daughter",
  title = "Mountain Daughter",
  members = true,
  questPoints = 0,
  tracker = { start = 0, var = "MDAUGHTER_VAR" },
  recommended = {
    items = {
      { name = "Slayer ring for teleports" },
      { id = -1, name = "Combat gear for The Kendal fight", quantity = -1 },
    },
  },
  rewards = {
    questPoints = 0,
    experience = {},
    other = { "2 Quest Points", "1000 Attack XP", "2000 Prayer XP", "1 x A Bearhead", "Access to the Mountain Camp" },
  },
  sections = {
    {
      requirements = {
        { id = 954, name = "Rope" },
        { id = 960, name = "Any plank" },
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
      steps = { "enterCamp", "talkToHamal" },
      name = "Speak to Hamal",
    },
    {
      steps = {
        "digUpMud",
        "pickupPole",
        "rubMudIntoTree",
        "climbTree",
        "poleVaultRocks",
        "plankRocks",
        "listenToSpirit",
      },
      name = "Go to the centre of the lake",
    },
    { steps = { "talkToHamalAfterSpirit", "talkToJokul" }, name = "Find out how to help" },
    {
      steps = { "talkToSvidi", "speakToBrundt", "getRockFragment", "returnToBrundt", "returnToSvidi" },
      name = "Making peace with Rellekka",
    },
    {
      requirements = {
        { id = 9084, name = "A staff or a pole" },
        { id = 960, name = "Any plank" },
        {
          name = "Any axe",
          oneOf = {
            { id = 1351, name = "Bronze hatchet" },
            { id = 1349, name = "Iron hatchet" },
            { id = 1353, name = "Steel hatchet" },
            { id = 1361, name = "Black hatchet" },
            { id = 1355, name = "Mithril hatchet" },
            { id = 1357, name = "Adamant hatchet" },
            { id = 1359, name = "Rune hatchet" },
            { id = 6739, name = "Dragon hatchet" },
            { id = 32645, name = "Crystal hatchet" },
            { id = 14108, name = "Sacred clay hatchet" },
            { id = 14100, name = "Volatile clay hatchet" },
            { id = 13661, name = "Inferno adze" },
          },
        },
        { id = 4486, name = "White pearl seed" },
      },
      steps = { "step_1" },
      name = "Prepare for a fight",
    },
    { steps = { "returnToHamalAboutDiplomacy" }, name = "Tell Hamal about your success" },
    { steps = { "returnToSpirit" }, name = "Tell Asleif about your success" },
    { steps = { "enterCave", "talkToKendal", "grabCorpse" }, name = "Find Asleif's corpse" },
    { steps = { "bringCorpseToHamal" }, name = "Bring Asleif's corpse to Hamal" },
    {
      steps = { "collectRocks", "speakRagnar", "buryCorpseOnIsland", "createCairn" },
      name = "Bury Asleif",
    },
  },
  stepDefs = {
    bringCorpseToHamal = {
      id = "bringCorpseToHamal",
      dialog = { "But he's not a god!", "I will." },
      highlights = {
        { coords = { 2810, 3672, 0 }, kind = "npc", name = "MDAUGHTER_HAMAL" },
      },
      requires = {
        { id = 4488, name = "Corpse of woman" },
      },
      text = "Bring the corpse to Hamal.",
    },
    buryCorpseOnIsland = {
      id = "buryCorpseOnIsland",
      highlights = {
        { coords = { 2782, 3694, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4488, name = "Corpse of woman" },
        { id = 9084, name = "A staff or a pole" },
        { id = 960, name = "Any plank" },
      },
      text = "Return to the centre of the lake and bury the corpse.",
    },
    climbTree = {
      id = "climbTree",
      highlights = {
        { coords = { 2772, 3681, 0 }, kind = "object", name = "MDAUGHTER_LAKE_TREE" },
      },
      requires = {
        { id = 9084, name = "A staff or a pole" },
        { id = 960, name = "Any plank" },
      },
      text = "Climb the Tall Tree on the lake north of the camp.",
    },
    collectRocks = {
      id = "collectRocks",
      requires = {
        { id = 4492, name = "Muddy rock", quantity = 5 },
      },
      text = "Collect 5 Muddy Rocks from around the camp.",
    },
    createCairn = {
      id = "createCairn",
      highlights = {
        { coords = { 2783, 3694, 0 }, kind = "object", name = "MDAUGHTER_BURIALMOUND" },
        { id = 4492, kind = "item" },
      },
      requires = {
        { id = 4492, name = "Muddy rock", quantity = 5 },
      },
      text = "Use the Muddy rocks on the Burial Mound at the centre of the Mountain Camp's lake.",
    },
    digUpMud = {
      id = "digUpMud",
      highlights = {
        { coords = { 2805, 3661, 0 }, kind = "object", name = "MDAUGHTER_ROOTS_1" },
      },
      text = "Head south of Hamal's tent and dig some mud from the mud pond.",
    },
    enterCamp = {
      id = "enterCamp",
      highlights = {
        { coords = { 2766, 3667, 0 }, kind = "object", name = "MDAUGHTER_CLIFF_BOULDER" },
        { id = 954, kind = "item" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Use your rope on the boulder outside the Mountain Camp east of Rellekka.",
    },
    enterCampOverRocks = {
      id = "enterCampOverRocks",
      highlights = {
        { coords = { 2760, 3658, 0 }, kind = "object", name = "MDAUGHTER_ROCKSLIDE" },
      },
      requires = {
        { id = 954, name = "Rope" },
      },
      text = "Return to the Mountain Camp.",
    },
    enterCave = {
      id = "enterCave",
      highlights = {
        { coords = { 2809, 3703, 0 }, kind = "object", name = "MDAUGHTER_CAVEENTRANCE" },
        { coords = { 2802, 3703, 0 }, kind = "tile" },
        { coords = { 2807, 3703, 0 }, kind = "tile" },
      },
      requires = {
        { name = "Any axe" },
      },
      text = "Cut through the trees north east of the lake and enter the cave there. Bring combat gear.",
    },
    getRockFragment = {
      id = "getRockFragment",
      highlights = {
        { coords = { 2799, 3660, 0 }, kind = "object", name = "MDAUGHTER_ANCIENT_ROCK" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Use a pickaxe on the Ancient Rock in the Mountain Camp.",
    },
    grabCorpse = {
      id = "grabCorpse",
      highlights = {
        { coords = { 2784, 10078, 0 }, kind = "tile" },
      },
      text = "Pick up the Corpse of Woman.",
    },
    killKendal = {
      id = "killKendal",
      highlights = {
        { coords = { 2788, 10081, 0 }, kind = "npc", name = "MDAUGHTER_BEARMAN" },
      },
      text = "Kill the kendal.",
    },
    listenToSpirit = {
      id = "listenToSpirit",
      dialog = {
        "Hello! Who are you?",
        "So what exactly do you want from me?",
        "That sounds like something I can do.",
        "I'll get right on it.",
      },
      highlights = {
        { coords = { 2781, 3689, 0 }, kind = "object", name = "MDAUGHTER_SULPHAR_GAS" },
      },
      text = "Listen to the Shining Pool.",
    },
    pickupPole = {
      id = "pickupPole",
      highlights = {
        { coords = { 2813, 3685, 0 }, kind = "tile" },
      },
      requires = {
        { id = 9084, name = "A staff or a pole" },
      },
      text = "Pick up the pole north of Hamal's tent.",
    },
    plankRocks = {
      id = "plankRocks",
      highlights = {
        { coords = { 2775, 3691, 0 }, kind = "object", name = "MDAUGHTER_FLATSTONE1" },
        { id = 960, kind = "item" },
      },
      requires = {
        { id = 960, name = "Any plank" },
      },
      text = "Use a plank on the flat stone.",
    },
    poleVaultRocks = {
      id = "poleVaultRocks",
      highlights = {
        { coords = { 2773, 3688, 0 }, kind = "object", name = "MDAUGHTER_POLEROCKS" },
      },
      requires = {
        { id = 9084, name = "A staff or a pole" },
        { id = 960, name = "Any plank" },
      },
      text = "Use your pole or a staff on the clump of rocks.",
    },
    returnToBrundt = {
      id = "returnToBrundt",
      dialog = { "Ask about the mountain camp." },
      highlights = {
        { coords = { 2658, 3669, 0 }, kind = "tile" },
      },
      requires = {
        { id = 4487, name = "Half a rock" },
      },
      text = "Return to Brundt the Chieftain in the Rellekka's longhall.",
    },
    returnToHamalAboutDiplomacy = {
      id = "returnToHamalAboutDiplomacy",
      dialog = { "About the people of Rellekka..." },
      highlights = {
        { coords = { 2810, 3672, 0 }, kind = "npc", name = "MDAUGHTER_HAMAL" },
      },
      requires = {
        { id = 4486, name = "White pearl seed" },
      },
      substeps = {
        { id = "returnToHamalAboutFood" },
      },
      text = "Return to Hamal the Chieftain in the Mountain Camp.",
    },
    returnToHamalAboutFood = {
      id = "returnToHamalAboutFood",
      dialog = { "About your food supplies..." },
      highlights = {
        { coords = { 2810, 3672, 0 }, kind = "npc", name = "MDAUGHTER_HAMAL" },
      },
      requires = {
        { id = 4486, name = "White pearl seed" },
      },
      text = "Return to Hamal the Chieftain in the Mountain Camp.",
    },
    returnToSpirit = {
      id = "returnToSpirit",
      highlights = {
        { coords = { 2781, 3689, 0 }, kind = "object", name = "MDAUGHTER_SULPHAR_GAS" },
      },
      requires = {
        { id = 9084, name = "A staff or a pole" },
        { id = 960, name = "Any plank" },
      },
      text = "Return to the centre of the pool north of the Mountain Camp and listen to it.",
    },
    returnToSvidi = {
      id = "returnToSvidi",
      highlights = {
        { coords = { 2717, 3666, 0 }, kind = "npc", name = "MDAUGHTER_SVIDI" },
      },
      requires = {
        { name = "Safety Guarantee" },
      },
      text = "Return to Svidi who roams in the forest east of Rellekka.",
    },
    rubMudIntoTree = {
      id = "rubMudIntoTree",
      highlights = {
        { coords = { 2772, 3681, 0 }, kind = "object", name = "MDAUGHTER_LAKE_TREE" },
        { id = 12558, kind = "item" },
      },
      requires = {
        { id = 12558, name = "Mud" },
        { id = 9084, name = "A staff or a pole" },
        { id = 960, name = "Any plank" },
      },
      text = "Use mud on the Tall Tree on the lake north of the camp, and then climb it.",
    },
    speakRagnar = {
      id = "speakRagnar",
      dialog = { "Thank you. I will make sure she's given a proper burial now." },
      highlights = {
        { coords = { 2766, 3676, 0 }, kind = "npc", name = "MDAUGHTER_RAGNAR" },
      },
      requires = {
        { id = 4488, name = "Corpse of woman" },
        { id = 4492, name = "Muddy rock", quantity = 5 },
      },
      text = "Speak to Ragnar.",
    },
    speakToBrundt = {
      id = "speakToBrundt",
      dialog = { "Ask about the mountain camp.", "Did it look pretty?" },
      highlights = {
        { coords = { 2658, 3669, 0 }, kind = "tile" },
      },
      requires = {
        { id = 954, name = "Rope" },
        { name = "Any pickaxe" },
        { name = "Any axe" },
        { id = 960, name = "Any plank" },
        { id = 9084, name = "A staff or a pole" },
        { name = "Almost any gloves" },
      },
      text = "Speak to Brundt the Chieftain in the Rellekka's longhall.",
    },
    step_1 = { id = "step_1", text = "Prepare to fight The Kendal (level 70)" },
    talkToHamal = {
      id = "talkToHamal",
      dialog = { "Why is everyone so hostile?", "So what are you doing up here?", "I will search for her!" },
      highlights = {
        { coords = { 2810, 3672, 0 }, kind = "npc", name = "MDAUGHTER_HAMAL" },
      },
      requires = {
        { id = 954, name = "Rope" },
        { name = "Any pickaxe" },
        { name = "Any axe" },
        { id = 960, name = "Any plank" },
        { id = 9084, name = "A staff or a pole" },
        { name = "Almost any gloves" },
      },
      text = "Speak to Hamal the Chieftain in the Mountain Camp.",
    },
    talkToHamalAfterSpirit = {
      id = "talkToHamalAfterSpirit",
      dialog = { "About the people of Rellekka..." },
      highlights = {
        { coords = { 2810, 3672, 0 }, kind = "npc", name = "MDAUGHTER_HAMAL" },
      },
      requires = {
        { id = 954, name = "Rope" },
        { name = "Any pickaxe" },
        { name = "Any axe" },
        { id = 960, name = "Any plank" },
        { id = 9084, name = "A staff or a pole" },
        { name = "Almost any gloves" },
      },
      text = "Speak to Hamal the Chieftain in the Mountain Camp.",
    },
    talkToJokul = {
      id = "talkToJokul",
      highlights = {
        { coords = { 2812, 3680, 0 }, kind = "npc", name = "MDAUGHTER_JOKUL" },
      },
      text = "Speak to Jokul north of Hamal's tent.",
    },
    talkToKendal = {
      id = "talkToKendal",
      dialog = {
        "It's just me, no one special.",
        "You mean a sacrifice?",
        "You look like a man in a bearsuit!",
        "Can I see that corpse?",
        "I humbly request to be given the remains.",
        "I will kill you myself!",
      },
      highlights = {
        { coords = { 2788, 10081, 0 }, kind = "npc", name = "MDAUGHTER_BEARMAN" },
      },
      substeps = {
        { id = "killKendal" },
      },
      text = "Speak to the Kendal, then kill him.",
    },
    talkToSvidi = {
      id = "talkToSvidi",
      dialog = { "Can't I persuade you to go in there somehow?" },
      highlights = {
        { coords = { 2717, 3666, 0 }, kind = "npc", name = "MDAUGHTER_SVIDI" },
      },
      requires = {
        { name = "Any pickaxe" },
      },
      text = "Speak to Svidi who roams in the forest east of Rellekka.",
    },
  },
  steps = {
    {
      rules = {
        {
          id = "talkToHamal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterCamp", when = {} },
      },
      trackerValue = 0,
    },
    {
      rules = {
        {
          id = "listenToSpirit",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "plankRocks",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "poleVaultRocks",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "climbTree",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { eq = 1, varbit = "MDAUGHTER_MUD_VAR" },
              },
            },
          },
        },
        {
          id = "rubMudIntoTree",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 12558 },
                { has = { 9084, 1381, 1381 } },
              },
            },
          },
        },
        {
          id = "pickupPole",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
                { has = 12558 },
              },
            },
          },
        },
        {
          id = "digUpMud",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterCampOverRocks", when = {} },
      },
      trackerValue = 10,
    },
    {
      rules = {
        {
          id = "returnToSpirit",
          when = {
            {
              all = {
                { eq = 1, varbit = "MDAUGHTER_HAMAL_RELATIONS_DONE" },
                { eq = 20, varbit = "MDAUGHTER_FOOD_VAR" },
              },
            },
          },
        },
        {
          id = "returnToHamalAboutDiplomacy",
          when = {
            {
              all = {
                { eq = 60, varbit = "MDAUGHTER_RELATIONS_VAR" },
                { eq = 20, varbit = "MDAUGHTER_FOOD_VAR" },
              },
            },
          },
        },
        {
          id = "returnToHamalAboutFood",
          when = {
            {
              all = {
                { eq = 60, varbit = "MDAUGHTER_RELATIONS_VAR" },
                { has = 4486 },
              },
            },
          },
        },
        {
          requires = {
            { id = 4485, name = "White pearl" },
          },
          text = "Eat the White Pearl.",
          when = {
            {
              all = {
                { eq = 60, varbit = "MDAUGHTER_RELATIONS_VAR" },
                { has = 4485 },
              },
            },
          },
        },
        {
          highlights = {
            { coords = { 2849, 3497, 0 }, kind = "object", name = "MDAUGHTER_WHITE_PEARL_BUSH" },
          },
          requires = {
            { name = "Almost any gloves" },
          },
          text = "Go to the top of White Wolf Mountain and pick the Thorny Bushes whilst wearing gloves.",
          when = {
            { eq = 60, varbit = "MDAUGHTER_RELATIONS_VAR" },
          },
        },
        {
          id = "returnToSvidi",
          when = {
            { eq = 50, varbit = "MDAUGHTER_RELATIONS_VAR" },
          },
        },
        {
          id = "returnToBrundt",
          when = {
            { eq = 40, varbit = "MDAUGHTER_RELATIONS_VAR" },
          },
        },
        {
          id = "getRockFragment",
          when = {
            { eq = 30, varbit = "MDAUGHTER_RELATIONS_VAR" },
          },
        },
        {
          id = "speakToBrundt",
          when = {
            { eq = 20, varbit = "MDAUGHTER_RELATIONS_VAR" },
          },
        },
        {
          id = "talkToSvidi",
          when = {
            { eq = 10, varbit = "MDAUGHTER_RELATIONS_VAR" },
          },
        },
        {
          id = "talkToJokul",
          when = {
            { eq = 10, varbit = "MDAUGHTER_RELATIONS_VAR" },
          },
        },
        {
          dialog = { "Yes." },
          highlights = {
            { coords = { 2777, 3691, 0 }, kind = "object", name = "MDAUGHTER_FLATSTONE2" },
            { id = 960, kind = "item" },
          },
          requires = {
            { id = 960, name = "Any plank" },
          },
          text = "Use a plank on the flat stone to return to shore.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToHamalAfterSpirit",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterCampOverRocks", when = {} },
      },
      trackerValue = 20,
    },
    {
      rules = {
        {
          highlights = {
            { coords = { 2777, 3691, 0 }, kind = "object", name = "MDAUGHTER_FLATSTONE2" },
          },
          text = "Attempt to jump across the flat stone WITHOUT a plank to return to the north shore.",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToKendal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 30,
    },
    {
      rules = {
        {
          id = "killKendal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        {
          id = "talkToKendal",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 40,
    },
    {
      rules = {
        {
          id = "bringCorpseToHamal",
          when = {
            { has = 4488 },
          },
        },
        {
          id = "grabCorpse",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterCave", when = {} },
      },
      trackerValue = 50,
    },
    {
      rules = {
        {
          id = "createCairn",
          when = {
            { eq = 1, varbit = "MDAUGHTER_BURIAL_STATE" },
          },
        },
        {
          id = "buryCorpseOnIsland",
          when = {
            { has = 4489 },
          },
        },
        {
          id = "speakRagnar",
          when = {
            { has = 4492, quantity = 5 },
          },
        },
        {
          id = "collectRocks",
          when = {
            {
              all = {
                { UNSUPPORTED = true },
              },
            },
          },
        },
        { id = "enterCampOverRocks", when = {} },
      },
      trackerValue = 60,
    },
  },
  spec = "1.0",
}
